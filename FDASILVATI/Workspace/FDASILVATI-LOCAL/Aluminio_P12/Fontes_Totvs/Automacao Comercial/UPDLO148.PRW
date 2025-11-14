#INCLUDE "PROTHEUS.CH"
#INCLUDE "UPDLO148.CH"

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
/*/{Protheus.doc} UPDLO148
Função de update de dicionários para compatibilização

@author TOTVS Protheus
@since  10/10/2014
@obs    Gerado por EXPORDIC - V.4.22.10.7 EFS / Upd. V.4.19.12 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
User Function UPDLO148( cEmpAmb, cFilAmb )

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
					MsgStop( STR0010, "UPDLO148" ) //"Atualização Realizada."
				Else
					MsgStop( STR0011, "UPDLO148" ) //"Atualização não Realizada."
				EndIf
				dbCloseAll()
			Else
				If lOk
					Final( STR0012 ) //"Atualização Concluída."
				Else
					Final( STR0011 ) //"Atualização não Realizada."
				EndIf
			EndIf

		Else
			MsgStop( STR0011, "UPDLO148" ) //"Atualização não Realizada."

		EndIf

	Else
		MsgStop( STR0011, "UPDLO148" ) //"Atualização não Realizada."

	EndIf

EndIf

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSTProc
Função de processamento da gravação dos arquivos

@author TOTVS Protheus
@since  10/10/2014
@obs    Gerado por EXPORDIC - V.4.22.10.7 EFS / Upd. V.4.19.12 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSTProc( lEnd, aMarcadas, lAuto )
Local   aInfo     := {}
Local   aRecnoSM0 := {}
Local   cAux      := ""
Local   cFile     := ""
Local   cFileLog  := ""
Local   cMask     := STR0013 + "(*.TXT)|*.txt|" //"Arquivos Texto"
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
Local 	 aSX3		 := {}
Local   aEtrutSX3 := {}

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
				MsgStop( STR0014 + aRecnoSM0[nI][2] + STR0015 ) //"Atualização da empresa "###" não efetuada."
				Exit
			EndIf

			SM0->( dbGoTo( aRecnoSM0[nI][1] ) )

			RpcSetType( 3 )
			RpcSetEnv( SM0->M0_CODIGO, SM0->M0_CODFIL )

			lMsFinalAuto := .F.
			lMsHelpAuto  := .F.

			AutoGrLog( Replicate( "-", 128 ) )
			AutoGrLog( Replicate( " ", 128 ) )
			AutoGrLog( STR0016 ) //"LOG DA ATUALIZAÇÃO DOS DICIONÁRIOS"
			AutoGrLog( Replicate( " ", 128 ) )
			AutoGrLog( Replicate( "-", 128 ) )
			AutoGrLog( " " )
			AutoGrLog( STR0017 ) //" Dados Ambiente"
			AutoGrLog( " --------------------" )
			AutoGrLog( STR0018 + cEmpAnt + "/" + cFilAnt ) //" Empresa / Filial...: "
			AutoGrLog( STR0019 + Capital( AllTrim( GetAdvFVal( "SM0", "M0_NOMECOM", cEmpAnt + cFilAnt, 1, "" ) ) ) ) //" Nome Empresa.......: "
			AutoGrLog( STR0020 + Capital( AllTrim( GetAdvFVal( "SM0", "M0_FILIAL" , cEmpAnt + cFilAnt, 1, "" ) ) ) ) //" Nome Filial........: "
			AutoGrLog( STR0021 + DtoC( dDataBase ) ) //" DataBase...........: "
			AutoGrLog( STR0022 + DtoC( Date() )  + " / " + Time() ) //" Data / Hora Ínicio.: "
			AutoGrLog( STR0023 + GetEnvServer()  ) //" Environment........: "
			AutoGrLog( STR0024 + GetSrvProfString( STR0025, "" ) ) //" StartPath..........: "###"StartPath"
			AutoGrLog( STR0026 + GetSrvProfString( STR0066 , "" ) ) //" RootPath...........: "###"RootPath"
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
				AutoGrLog( STR0023 + aInfo[nPos][6] ) //" Environment........: "
				AutoGrLog( STR0034 + AllTrim( StrTran( StrTran( aInfo[nPos][7], Chr( 13 ), "" ), Chr( 10 ), "" ) ) ) //" Conexão............: "
			EndIf
			AutoGrLog( Replicate( "-", 128 ) )
			AutoGrLog( " " )

			If !lAuto
				AutoGrLog( Replicate( "-", 128 ) )
				AutoGrLog( STR0035 + SM0->M0_CODIGO + "/" + SM0->M0_NOME + CRLF ) //"Empresa : "
			EndIf

			oProcess:SetRegua1( 8 )

			//------------------------------------
			// Atualiza o dicionário SX2
			//------------------------------------
			oProcess:IncRegua1( STR0036 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionário de arquivos"
			FSAtuSX2()

			//------------------------------------
			// Atualiza o dicionário SX3
			//------------------------------------
			FSAtuSX3(@aSX3, @aEtrutSX3)

			//------------------------------------
			// Atualiza o dicionário SIX
			//------------------------------------
			oProcess:IncRegua1( STR0037 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionário de índices"
			FSAtuSIX()

			//------------------------------------
			// Atualiza o dicionário SX7
			//------------------------------------
			oProcess:IncRegua1( STR0415 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )//"Dicionário de gatilhos"
			FSAtuSX7()
			
			
			oProcess:IncRegua1( STR0038 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionário de dados"
			oProcess:IncRegua2( STR0039 ) //"Atualizando campos/índices"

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
					MsgStop( STR0040 + aArqUpd[nX] + STR0041, STR0042 ) //"Ocorreu um erro desconhecido durante a atualização da tabela : "###". Verifique a integridade do dicionário e da tabela."###"ATENÇÃO"
					AutoGrLog( STR0043 + aArqUpd[nX] ) //"Ocorreu um erro desconhecido durante a atualização da estrutura da tabela : "
				EndIf

				If cTopBuild >= "20090811" .AND. TcInternal( 89 ) == "CLOB_SUPPORTED"
					TcInternal( 25, "OFF" )
				EndIf

			Next nX

			//------------------------------------
			// Atualiza o dicionário SX6
			//------------------------------------
			oProcess:IncRegua1( STR0044 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionário de parâmetros"
			FSAtuSX6()


			//------------------------------------
			// Atualiza o dicionário SXB
			//------------------------------------
			oProcess:IncRegua1( STR0045 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionário de consultas padrão"
			FSAtuSXB()

			//------------------------------------
			// Atualiza os helps
			//------------------------------------
			oProcess:IncRegua1( STR0046 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Helps de Campo"
			FSAtuHlp(aSX3, aEtrutSX3)

			AutoGrLog( Replicate( "-", 128 ) )
			AutoGrLog( STR0047 + DtoC( Date() ) + " / " + Time() ) //" Data / Hora Final.: "
			AutoGrLog( Replicate( "-", 128 ) )

			RpcClearEnv()

		Next nI

		If !lAuto

			cTexto := LeLog()

			Define Font oFont Name "Mono AS" Size 5, 12

			Define MsDialog oDlg Title STR0048 From 3, 0 to 340, 417 Pixel //"Atualização concluida."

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
@since  10/10/2014
@obs    Gerado por EXPORDIC - V.4.22.10.7 EFS / Upd. V.4.19.12 EFS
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

AutoGrLog( STR0049 + " SX2" + CRLF ) //"Ínicio da Atualização"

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
// Tabela MGM
//
aAdd( aSX2, { ;
	"MGM"																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	"MGM"+cEmpr																, ; //X2_ARQUIVO
	STR0050										, ; //X2_NOME //"EC CIASHOP RESULT SINCRONIZACA"
	STR0050										, ; //X2_NOMESPA
	STR0050										, ; //X2_NOMEENG
	"C"																		, ; //X2_MODO
	""																		, ; //X2_TTS
	""																		, ; //X2_ROTINA
	""																		, ; //X2_PYME
	""																		, ; //X2_UNICO
	""																		, ; //X2_DISPLAY
	""																		, ; //X2_SYSOBJ
	""																		, ; //X2_USROBJ
	""																		, ; //X2_POSLGT
	"C"																		, ; //X2_MODOEMP
	"C"																		, ; //X2_MODOUN
	0																		} ) //X2_MODULO

//
// Tabela MGN
//
aAdd( aSX2, { ;
	"MGN"																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	"MGN"+cEmpr																, ; //X2_ARQUIVO
	STR0051											, ; //X2_NOME //"EC CIASHOP LOG SINCR PRODUTOS"
	STR0051											, ; //X2_NOMESPA
	STR0051											, ; //X2_NOMEENG
	"C"																		, ; //X2_MODO
	""																		, ; //X2_TTS
	""																		, ; //X2_ROTINA
	""																		, ; //X2_PYME
	""																		, ; //X2_UNICO
	""																		, ; //X2_DISPLAY
	""																		, ; //X2_SYSOBJ
	""																		, ; //X2_USROBJ
	""																		, ; //X2_POSLGT
	"C"																		, ; //X2_MODOEMP
	"C"																		, ; //X2_MODOUN
	0																		} ) //X2_MODULO

//
// Tabela MGO
//
aAdd( aSX2, { ;
	"MGO"																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	"MGO"+cEmpr																, ; //X2_ARQUIVO
	STR0053										, ; //X2_NOME //"EC CIASHOP LOG SINCR CATEGORIA"
	STR0053										, ; //X2_NOMESPA
	STR0053										, ; //X2_NOMEENG
	"C"																		, ; //X2_MODO
	""																		, ; //X2_TTS
	""																		, ; //X2_ROTINA
	""																		, ; //X2_PYME
	""																		, ; //X2_UNICO
	""																		, ; //X2_DISPLAY
	""																		, ; //X2_SYSOBJ
	""																		, ; //X2_USROBJ
	""																		, ; //X2_POSLGT
	"C"																		, ; //X2_MODOEMP
	"C"																		, ; //X2_MODOUN
	0																		} ) //X2_MODULO

//
// Tabela MGP
//
aAdd( aSX2, { ;
	"MGP"																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	"MGP"+cEmpr																, ; //X2_ARQUIVO
	STR0054										, ; //X2_NOME //"EC CIASHOP LOG SINCR CAT X PRD"
	STR0054										, ; //X2_NOMESPA
	STR0054										, ; //X2_NOMEENG
	"C"																		, ; //X2_MODO
	""																		, ; //X2_TTS
	""																		, ; //X2_ROTINA
	""																		, ; //X2_PYME
	""																		, ; //X2_UNICO
	""																		, ; //X2_DISPLAY
	""																		, ; //X2_SYSOBJ
	""																		, ; //X2_USROBJ
	""																		, ; //X2_POSLGT
	"C"																		, ; //X2_MODOEMP
	"C"																		, ; //X2_MODOUN
	0																		} ) //X2_MODULO

//
// Tabela MGQ
//
aAdd( aSX2, { ;
	"MGQ"																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	"MGQ"+cEmpr																, ; //X2_ARQUIVO
	STR0055										, ; //X2_NOME //"EC CIASHOP LOG SINCR CARACTERI"
	STR0055										, ; //X2_NOMESPA
	STR0055										, ; //X2_NOMEENG
	"C"																		, ; //X2_MODO
	""																		, ; //X2_TTS
	""																		, ; //X2_ROTINA
	""																		, ; //X2_PYME
	""																		, ; //X2_UNICO
	""																		, ; //X2_DISPLAY
	""																		, ; //X2_SYSOBJ
	""																		, ; //X2_USROBJ
	""																		, ; //X2_POSLGT
	"C"																		, ; //X2_MODOEMP
	"C"																		, ; //X2_MODOUN
	0																		} ) //X2_MODULO

//
// Tabela MGR
//
aAdd( aSX2, { ;
	"MGR"																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	"MGR"+cEmpr																, ; //X2_ARQUIVO
	STR0056											, ; //X2_NOME //"EC CIASHOP LOG SINCR ESTOQUE"
	STR0056											, ; //X2_NOMESPA
	STR0056											, ; //X2_NOMEENG
	"C"																		, ; //X2_MODO
	""																		, ; //X2_TTS
	""																		, ; //X2_ROTINA
	""																		, ; //X2_PYME
	""																		, ; //X2_UNICO
	""																		, ; //X2_DISPLAY
	""																		, ; //X2_SYSOBJ
	""																		, ; //X2_USROBJ
	""																		, ; //X2_POSLGT
	"C"																		, ; //X2_MODOEMP
	"C"																		, ; //X2_MODOUN
	0																		} ) //X2_MODULO

//
// Tabela MGS
//
aAdd( aSX2, { ;
	"MGS"																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	"MGS"+cEmpr																, ; //X2_ARQUIVO
	STR0057										, ; //X2_NOME //"EC CIASHOP LOG SINCR COMPRADOR"
	STR0057										, ; //X2_NOMESPA
	STR0057										, ; //X2_NOMEENG
	"C"																		, ; //X2_MODO
	""																		, ; //X2_TTS
	""																		, ; //X2_ROTINA
	""																		, ; //X2_PYME
	""																		, ; //X2_UNICO
	""																		, ; //X2_DISPLAY
	""																		, ; //X2_SYSOBJ
	""																		, ; //X2_USROBJ
	""																		, ; //X2_POSLGT
	"C"																		, ; //X2_MODOEMP
	"C"																		, ; //X2_MODOUN
	0																		} ) //X2_MODULO


//
// Tabela MGT
//
aAdd( aSX2, { ;
	"MGT"																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	"MGT"+cEmpr																, ; //X2_ARQUIVO
	STR0058												, ; //X2_NOME //"EC CIASHOP LOG SINCR STAT PED"
	STR0058											, ; //X2_NOMESPA
	STR0058												, ; //X2_NOMEENG
	"C"																		, ; //X2_MODO
	""																		, ; //X2_TTS
	""																		, ; //X2_ROTINA
	""																		, ; //X2_PYME
	""																		, ; //X2_UNICO
	""																		, ; //X2_DISPLAY
	""																		, ; //X2_SYSOBJ
	""																		, ; //X2_USROBJ
	""																		, ; //X2_POSLGT
	"C"																		, ; //X2_MODOEMP
	"C"																		, ; //X2_MODOUN
	0																		} ) //X2_MODULO

//
// Tabela MGU
//
aAdd( aSX2, { ;
	"MGU"																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	"MGU"+cEmpr																, ; //X2_ARQUIVO
	STR0059											, ; //X2_NOME //"EC CIASHOP LOG SINCR PEDIDOS"
	STR0059											, ; //X2_NOMESPA
	STR0059											, ; //X2_NOMEENG
	"C"																		, ; //X2_MODO
	""																		, ; //X2_TTS
	""																		, ; //X2_ROTINA
	""																		, ; //X2_PYME
	""																		, ; //X2_UNICO
	""																		, ; //X2_DISPLAY
	""																		, ; //X2_SYSOBJ
	""																		, ; //X2_USROBJ
	""																		, ; //X2_POSLGT
	"C"																		, ; //X2_MODOEMP
	"C"																		, ; //X2_MODOUN
	0																		} ) //X2_MODULO

//
// Tabela MGT
//
aAdd( aSX2, { ;
	"MGV"																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	"MGV"+cEmpr																, ; //X2_ARQUIVO
	STR0060													, ; //X2_NOME //"EC CIASHOP METODOS PAGAMENTO"
	STR0060													, ; //X2_NOMESPA
	STR0060													, ; //X2_NOMEENG
	"C"																		, ; //X2_MODO
	""																		, ; //X2_TTS
	""																		, ; //X2_ROTINA
	""																		, ; //X2_PYME
	"MGV_FILIAL+MGV_METODO+STR(MGV_PARCEL)"																		, ; //X2_UNICO
	""																		, ; //X2_DISPLAY
	""																		, ; //X2_SYSOBJ
	""																		, ; //X2_USROBJ
	""																		, ; //X2_POSLGT
	"C"																		, ; //X2_MODOEMP
	"C"																		, ; //X2_MODOUN
	0																		} ) //X2_MODULO

//
// Tabela MH6
//
aAdd( aSX2, { ;
	"MH6"																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	"MH6"+cEmpr																, ; //X2_ARQUIVO
	STR0378													, ; //X2_NOME //"TOKEN ACESSO LOJAS NO CIASHOP"
	STR0378													, ; //X2_NOMESPA
	STR0378													, ; //X2_NOMEENG
	"E"																		, ; //X2_MODO
	""																		, ; //X2_TTS
	""																		, ; //X2_ROTINA
	""																		, ; //X2_PYME
	""																		, ; //X2_UNICO
	""																		, ; //X2_DISPLAY
	""																		, ; //X2_SYSOBJ
	""																		, ; //X2_USROBJ
	""																		, ; //X2_POSLGT
	"E"																		, ; //X2_MODOEMP
	"E"																		, ; //X2_MODOUN
	0																		} ) //X2_MODULO

//
// Tabela MH8
//
aAdd( aSX2, { ;
	"MH8"																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	"MH8"+cEmpr																, ; //X2_ARQUIVO
	STR0379													, ; //X2_NOME //"EC CIASHOP LOG STA.PED.CAN.APR"
	STR0379													, ; //X2_NOMESPA
	STR0379													, ; //X2_NOMEENG
	"E"																		, ; //X2_MODO
	""																		, ; //X2_TTS
	""																		, ; //X2_ROTINA
	""																		, ; //X2_PYME
	""																		, ; //X2_UNICO
	""																		, ; //X2_DISPLAY
	""																		, ; //X2_SYSOBJ
	""																		, ; //X2_USROBJ
	""																		, ; //X2_POSLGT
	"E"																		, ; //X2_MODOEMP
	"E"																		, ; //X2_MODOUN
	0																		} ) //X2_MODULO
	
//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSX2 ) )

dbSelectArea( "SX2" )
dbSetOrder( 1 )

For nI := 1 To Len( aSX2 )

	oProcess:IncRegua2( STR0061 ) //"Atualizando Arquivos (SX2)..."

	If !SX2->( dbSeek( aSX2[nI][1] ) )

		If !( aSX2[nI][1] $ cAlias )
			cAlias += aSX2[nI][1] + "/"
			AutoGrLog( STR0062 + aSX2[nI][1] ) //"Foi incluída a tabela "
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

			AutoGrLog( STR0063 + aSX2[nI][1] ) //"Foi alterada a chave única da tabela "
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

AutoGrLog( CRLF + STR0064 + " SX2" + CRLF + Replicate( "-", 128 ) + CRLF ) //"Final da Atualização"

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX3
Função de processamento da gravação do SX3 - Campos

@author TOTVS Protheus
@since  10/10/2014
@obs    Gerado por EXPORDIC - V.4.22.10.7 EFS / Upd. V.4.19.12 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX3(aSX3, aEtrutSX3)
Local aEstrut   	:= {}
Local cAlias    	:= ""
Local cAliasAtu 	:= ""
Local cMsg      	:= ""
Local cSeqAtu   	:= ""
Local cX3Campo  	:= ""
Local cX3Dado   	:= ""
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
Local nPosVld   	:= 0
Local nSeqAtu   	:= 0
Local nTamSeek  	:= Len( SX3->X3_CAMPO )
Local cTexto		:= ""
Local cFolderEC 	:= PastaEC(@cTexto)
Local nPosTitle 	:= 0
Local nPosTitlSP	:= 0
Local nPosTitlEn	:= 0
Local nPosTit		:= 0
Local nTamArmz		:= TamDom("024", 2)
Local cOrdem 		:= ""

Default aSX3      := {}
Default aEtrutSX3    := {}

AutoGrLog (cTexto)

AutoGrLog( STR0049 + " SX3" + CRLF ) //"Ínicio da Atualização"

aEstrut := { { "X3_ARQUIVO", 0 }, { "X3_ORDEM"  , 0 }, { "X3_CAMPO"  , 0 }, { "X3_TIPO"   , 0 }, { "X3_TAMANHO", 0 }, { "X3_DECIMAL", 0 }, { "X3_TITULO" , 0 }, ;
             { "X3_TITSPA" , 0 }, { "X3_TITENG" , 0 }, { "X3_DESCRIC", 0 }, { "X3_DESCSPA", 0 }, { "X3_DESCENG", 0 }, { "X3_PICTURE", 0 }, { "X3_VALID"  , 0 }, ;
             { "X3_USADO"  , 0 }, { "X3_RELACAO", 0 }, { "X3_F3"     , 0 }, { "X3_NIVEL"  , 0 }, { "X3_RESERV" , 0 }, { "X3_CHECK"  , 0 }, { "X3_TRIGGER", 0 }, ;
             { "X3_PROPRI" , 0 }, { "X3_BROWSE" , 0 }, { "X3_VISUAL" , 0 }, { "X3_CONTEXT", 0 }, { "X3_OBRIGAT", 0 }, { "X3_VLDUSER", 0 }, { "X3_CBOX"   , 0 }, ;
             { "X3_CBOXSPA", 0 }, { "X3_CBOXENG", 0 }, { "X3_PICTVAR", 0 }, { "X3_WHEN"   , 0 }, { "X3_INIBRW" , 0 }, { "X3_GRPSXG" , 0 }, { "X3_FOLDER" , 0 }, ;
             { "X3_CONDSQL", 0 }, { "X3_CHKSQL" , 0 }, { "X3_IDXSRV" , 0 }, { "X3_ORTOGRA", 0 }, { "X3_TELA"   , 0 }, { "X3_POSLGT" , 0 }, { "X3_IDXFLD" , 0 }, ;
             { "X3_AGRUP"  , 0 }, { "X3_PYME"   , 0 } }

aEval( aEstrut, { |x| x[2] := SX3->( FieldPos( x[1] ) ) } )

aEtrutSX3 := aClone(aEstrut)

//
// Campos Tabela SB0
//
aAdd( aSX3, { ;
	"SB0"																	, ; //X3_ARQUIVO
	"S1"																	, ; //X3_ORDEM
	"B0_ECTITU"																, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0068															, ; //X3_TITULO //"Descr. E-com"
	STR0068																, ; //X3_TITSPA
	STR0068																, ; //X3_TITENG
	STR0069													, ; //X3_DESCRIC //"Descricao E-commerce"
	STR0069													, ; //X3_DESCSPA
	STR0069													, ; //X3_DESCENG
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME



aAdd( aSX3, { ;
	"SB0"																	, ; //X3_ARQUIVO
	"R8"																	, ; //X3_ORDEM
	"B0_ECIMGFI"															, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	90																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0065															, ; //X3_TITULO //"Imagem Prod"
	STR0065															, ; //X3_TITSPA
	STR0065															, ; //X3_TITENG
	STR0065															, ; //X3_DESCRIC
	STR0065															, ; //X3_DESCSPA
	STR0065															, ; //X3_DESCENG
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME



aAdd( aSX3, { ;
	"SB0"																	, ; //X3_ARQUIVO
	"S0"																	, ; //X3_ORDEM
	"B0_ECPAIAN"																, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0067																	, ; //X3_TITULO 	//"Pai Ant"
	STR0067																	, ; //X3_TITSPA		//"Pai Ant"
	STR0067																	, ; //X3_TITENG		//"Pai Ant"
	STR0067																	, ; //X3_DESCRIC	//"Pai Ant"
	STR0067																	, ; //X3_DESCSPA	//"Pai Ant"
	STR0067																	, ; //X3_DESCENG	//"Pai Ant"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	"SB1PAI"																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME


aAdd( aSX3, { ;
	"SB5"																	, ; //X3_ARQUIVO
	"S2"																	, ; //X3_ORDEM
	"B5_ECIMGFI"															, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	90																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0065															, ; //X3_TITULO //"Imagem Prod"
	STR0065															, ; //X3_TITSPA
	STR0065															, ; //X3_TITENG
	STR0065															, ; //X3_DESCRIC //"Imagem Prod"
	STR0065															, ; //X3_DESCSPA
	STR0065															, ; //X3_DESCENG
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	cFolderEC																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME



aAdd( aSX3, { ;
	"SB5"																	, ; //X3_ARQUIVO
	"S3"																	, ; //X3_ORDEM
	"B5_ECPCHAV"																, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	254																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0070																	, ; //X3_TITULO		//"Palavra Chav"
	STR0070																	, ; //X3_TITSPA		//"Palavra Chav"
	STR0070																	, ; //X3_TITENG		//"Palavra Chav"
	STR0071																	, ; //X3_DESCRIC	//"Palavra Chave"
	STR0071																	, ; //X3_DESCSPA	//"Palavra Chave"
	STR0071																	, ; //X3_DESCENG	//"Palavra Chave"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	cFolderEC																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"SB5"																	, ; //X3_ARQUIVO
	"S4"																	, ; //X3_ORDEM
	"B5_ECCUBAG"															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	9																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0072																	, ; //X3_TITULO		//"Cubagem C3"
	STR0072																	, ; //X3_TITSPA		//"Cubagem C3"
	STR0072																	, ; //X3_TITENG		//"Cubagem C3"
	STR0072																	, ; //X3_DESCRIC	//"Cubagem C3"
	STR0072																	, ; //X3_DESCSPA	//"Cubagem C3"
	STR0072																	, ; //X3_DESCENG	//"Cubagem C3"
	"@E 999,999,999"														, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	cFolderEC																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"SB5"																	, ; //X3_ARQUIVO
	"S5"																	, ; //X3_ORDEM
	"B5_ECDTLAN"																, ; //X3_CAMPO
	"D"																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0073																	, ; //X3_TITULO		//"Data Lancam."
	STR0073																	, ; //X3_TITSPA		//"Data Lancam."
	STR0073																	, ; //X3_TITENG		//"Data Lancam."
	STR0073																	, ; //X3_DESCRIC	//"Data Lancam."
	STR0073																	, ; //X3_DESCSPA	//"Data Lancam."
	STR0073																	, ; //X3_DESCENG	//"Data Lancam."
	""																		, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	cFolderEC																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME




aAdd( aSX3, { ;
	"SB5"																	, ; //X3_ARQUIVO
	"S6"																	, ; //X3_ORDEM
	"B5_ECAPRES"															, ; //X3_CAMPO
	"M"																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0074																	, ; //X3_TITULO		//"Apresentacao"
	STR0074																	, ; //X3_TITSPA		//"Apresentacao"
	STR0074																	, ; //X3_TITENG		//"Apresentacao"
	STR0074																	, ; //X3_DESCRIC	//"Apresentacao"
	STR0074																	, ; //X3_DESCSPA	//"Apresentacao"
	STR0074																	, ; //X3_DESCENG	//"Apresentacao"
	""																		, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	cFolderEC																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME


aAdd( aSX3, { ;
	"SB5"																	, ; //X3_ARQUIVO
	"S7"																	, ; //X3_ORDEM
	"B5_ECBENFI"															, ; //X3_CAMPO
	"M"																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0075																	, ; //X3_TITULO		//"Beneficio"
	STR0075																	, ; //X3_TITSPA		//"Beneficio"
	STR0075																	, ; //X3_TITENG		//"Beneficio"
	STR0075																	, ; //X3_DESCRIC	//"Beneficio"
	STR0075																	, ; //X3_DESCSPA	//"Beneficio"
	STR0075																	, ; //X3_DESCENG	//"Beneficio"
	""																		, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	cFolderEC																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"SB5"																	, ; //X3_ARQUIVO
	"S8"																	, ; //X3_ORDEM
	"B5_ECINDIC"															, ; //X3_CAMPO
	"M"																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0076																	, ; //X3_TITULO		//"Indicacao"
	STR0076																	, ; //X3_TITSPA		//"Indicacao"
	STR0076																	, ; //X3_TITENG		//"Indicacao"
	STR0076																	, ; //X3_DESCRIC	//"Indicacao"
	STR0076																	, ; //X3_DESCSPA	//"Indicacao"
	STR0076																	, ; //X3_DESCENG	//"Indicacao"
	""																		, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	cFolderEC																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"SB5"																	, ; //X3_ARQUIVO
	"S9"																	, ; //X3_ORDEM
	"B5_ECDTEX2"																, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0077																, ; //X3_TITULO		//"Dt Export2"
	STR0077																, ; //X3_TITSPA		//"Dt Export2"
	STR0077																, ; //X3_TITENG		//"Dt Export2"
	STR0229																, ; //X3_DESCRIC	//"Data da Exportacao Interm"
	STR0229																, ; //X3_DESCSPA	//"Data da Exportacao Interm"
	STR0229																, ; //X3_DESCENG	//"Data da Exportacao Interm"
	""																		, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"V"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	cFolderEC																		, ; //X3_FOLDER
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"SB5"																	, ; //X3_ARQUIVO
	"SA"																	, ; //X3_ORDEM
	"B5_ECSEQ2"																, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0078																, ; //X3_TITULO		//"Seq Export2"
	STR0078																, ; //X3_TITSPA		//"Seq Export2"
	STR0078																, ; //X3_TITENG		//"Seq Export2"
	STR0230																, ; //X3_DESCRIC		//""Seq Export Intermediaria"
	STR0230																, ; //X3_DESCSPA		//""Seq Export Intermediaria"
	STR0230																, ; //X3_DESCENG		//""Seq Export Intermediaria"
	""																		, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"V"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	cFolderEC																		, ; //X3_FOLDER
	""										})




//
// Campos Tabela SC5
//
aAdd( aSX3, { ;
	"SC5"																	, ; //X3_ARQUIVO
	"A5"																	, ; //X3_ORDEM
	"C5_PEDECOM"															, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0079																, ; //X3_TITULO		//"Ped E-Com."
	STR0079																, ; //X3_TITSPA		//"Ped E-Com."
	STR0079																, ; //X3_TITENG		//"Ped E-Com."
	STR0080																, ; //X3_DESCRIC		//"Ped E-Commerce"
	STR0080																, ; //X3_DESCSPA		//"Ped E-Commerce"
	STR0080																, ; //X3_DESCENG		//"Ped E-Commerce"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"V"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"SC5"																	, ; //X3_ARQUIVO
	"A6"																	, ; //X3_ORDEM
	"C5_STATUS"																, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0081																, ; //X3_TITULO		//"Status Ecom."
	STR0081																, ; //X3_TITSPA		//"Status Ecom."
	STR0081																, ; //X3_TITENG		//"Status Ecom."
	STR0082																, ; //X3_DESCRIC		//"Status E-Commerce"
	STR0082																, ; //X3_DESCSPA		//"Status E-Commerce"
	STR0082																, ; //X3_DESCENG		//"Status E-Commerce"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"V"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	STR0083, ; //X3_CBOX //"00=Gerado;05=Em analise;10=Pagamento confirmado;15=Embalado;21=Parcialmente enviado;30=Enviado;90=cancelado;91=Devolvido"
	STR0083																		, ; //X3_CBOXSPA
	STR0083																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"SC5"																	, ; //X3_ARQUIVO
	"A7"																	, ; //X3_ORDEM
	"C5_RASTR"																, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	20																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0231																, ; //X3_TITULO		//"Rastr."
	STR0231																, ; //X3_TITSPA		//"Rastr."
	STR0231																, ; //X3_TITENG		//"Rastr."
	STR0231																, ; //X3_DESCRIC		//"Rastr."
	STR0231																, ; //X3_DESCSPA		//"Rastr."
	STR0231																, ; //X3_DESCENG		//"Rastr."
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"SC5"																	, ; //X3_ARQUIVO
	"A8"																	, ; //X3_ORDEM
	"C5_VOLTAPS"															, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0084																, ; //X3_TITULO 		//"Volta Passo"
	STR0084																, ; //X3_TITSPA		//"Volta Passo"
	STR0084																, ; //X3_TITENG		//"Volta Passo"
	STR0084																, ; //X3_DESCRIC		//"Volta Passo"
	STR0084																, ; //X3_DESCSPA		//"Volta Passo"
	STR0084																, ; //X3_DESCENG		//"Volta Passo"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	"'2'"																	, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"V"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	STR0085															, ; //X3_CBOX //"1=Sim;2=Nao"
	STR0085																		, ; //X3_CBOXSPA
	STR0085																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

//
// Campos Tabela MGM
//
aAdd( aSX3, { ;
	"MGM"																	, ; //X3_ARQUIVO
	"01"																	, ; //X3_ORDEM
	"MGM_FILIAL"																, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	FWGETTAMFILIAL																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0086																, ; //X3_TITULO	//"Filial"
	STR0087																, ; //X3_TITSPA	//"Sucursal"
	STR0088																, ; //X3_TITENG	//"Branch"
	STR0089																, ; //X3_DESCRIC	//"Filial do Sistema"
	STR0087																, ; //X3_DESCSPA	//"Sucursal"
	STR0090																, ; //X3_DESCENG	//"Branch of the System"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	""																		, ; //X3_VISUAL
	""																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	"033"																	, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	""																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	""																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MGM"																	, ; //X3_ARQUIVO
	"02"																	, ; //X3_ORDEM
	"MGM_SERVIC"															, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0091																, ; //X3_TITULO		//"Servico"
	STR0091																, ; //X3_TITSPA		//"Servico"
	STR0091																, ; //X3_TITENG		//"Servico"
	STR0091																, ; //X3_DESCRIC		//"Servico"
	STR0091																, ; //X3_DESCSPA		//"Servico"
	STR0091																, ; //X3_DESCENG		//"Servico"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	"S"																		, ; //X3_BROWSE
	"V"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MGM"																	, ; //X3_ARQUIVO
	"03"																	, ; //X3_ORDEM
	"MGM_SEQ"																, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0092																, ; //X3_TITULO		//"Sequencia"
	STR0092																, ; //X3_TITSPA		//"Sequencia"
	STR0092																, ; //X3_TITENG		//"Sequencia"
	STR0092																, ; //X3_DESCRIC		//"Sequencia"
	STR0092																, ; //X3_DESCSPA		//"Sequencia"
	STR0092																, ; //X3_DESCENG		//"Sequencia"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	"S"																		, ; //X3_BROWSE
	"V"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MGM"																	, ; //X3_ARQUIVO
	"04"																	, ; //X3_ORDEM
	"MGM_DATA"																, ; //X3_CAMPO
	"D"																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0232																, ; //X3_TITULO		//"Data"
	STR0232																, ; //X3_TITSPA		//"Data"
	STR0232																, ; //X3_TITENG		//"Data"
	STR0232																, ; //X3_DESCRIC		//"Data"
	STR0232																, ; //X3_DESCSPA		//"Data"
	STR0232																, ; //X3_DESCENG		//"Data"
	""																		, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	"S"																		, ; //X3_BROWSE
	"V"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MGM"																	, ; //X3_ARQUIVO
	"05"																	, ; //X3_ORDEM
	"MGM_HORAIN"															, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0093																, ; //X3_TITULO		//"Hora Inicial"
	STR0093																, ; //X3_TITSPA		//"Hora Inicial"
	STR0093																, ; //X3_TITENG		//"Hora Inicial"
	STR0093																, ; //X3_DESCRIC		//"Hora Inicial"
	STR0093																, ; //X3_DESCSPA		//"Hora Inicial"
	STR0093																, ; //X3_DESCENG		//"Hora Inicial"
	"99:99:99"																, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	"S"																		, ; //X3_BROWSE
	"V"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MGM"																	, ; //X3_ARQUIVO
	"06"																	, ; //X3_ORDEM
	"MGM_HORAFI"															, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0094																, ; //X3_TITULO		//"Hora Final"
	STR0094																, ; //X3_TITSPA		//"Hora Final"
	STR0094																, ; //X3_TITENG		//"Hora Final"
	STR0094																, ; //X3_DESCRIC		//"Hora Final"
	STR0094																, ; //X3_DESCSPA		//"Hora Final"
	STR0094																, ; //X3_DESCENG		//"Hora Final"
	"99:99:99"																, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	"S"																		, ; //X3_BROWSE
	"V"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MGM"																	, ; //X3_ARQUIVO
	"07"																	, ; //X3_ORDEM
	"MGM_RESULT"																, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0095																, ; //X3_TITULO	//"Resultado"
	STR0095																, ; //X3_TITSPA	//"Resultado"
	STR0095																, ; //X3_TITENG	//"Resultado"
	STR0095																, ; //X3_DESCRIC	//"Resultado"
	STR0095																, ; //X3_DESCSPA	//"Resultado"
	STR0095																, ; //X3_DESCENG	//"Resultado"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	"S"																		, ; //X3_BROWSE
	"V"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	STR0052														, ; //"1=Sucesso;2=Erro"X3_CBOX
	STR0052																		, ; //"1=Sucesso;2=Erro"X3_CBOXSPA
	STR0052																		, ; //"1=Sucesso;2=Erro"X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MGM"																	, ; //X3_ARQUIVO
	"08"																	, ; //X3_ORDEM
	"MGM_XMLENV"																, ; //X3_CAMPO
	"M"																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0096																, ; //X3_TITULO		//"XML Envio"
	STR0096																, ; //X3_TITSPA		//"XML Envio"
	STR0096																, ; //X3_TITENG		//"XML Envio"
	STR0096																, ; //X3_DESCRIC		//"XML Envio"
	STR0096																, ; //X3_DESCSPA		//"XML Envio"
	STR0096																, ; //X3_DESCENG		//"XML Envio"
	""																		, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	"S"																		, ; //X3_BROWSE
	"V"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MGM"																	, ; //X3_ARQUIVO
	"09"																	, ; //X3_ORDEM
	"MGM_XMLRET"																, ; //X3_CAMPO
	"M"																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0097																, ; //X3_TITULO 		//"XML Retorno"
	STR0097																, ; //X3_TITSPA		//"XML Retorno"
	STR0097																, ; //X3_TITENG		//"XML Retorno"
	STR0097																, ; //X3_DESCRIC		//"XML Retorno"
	STR0097																, ; //X3_DESCSPA		//"XML Retorno"
	STR0097																, ; //X3_DESCENG		//"XML Retorno"
	""																		, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	"S"																		, ; //X3_BROWSE
	"V"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

//
// Campos Tabela MGN
//
aAdd( aSX3, { ;
	"MGN"																	, ; //X3_ARQUIVO
	"01"																	, ; //X3_ORDEM
	"MGN_FILIAL"																, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	FWGETTAMFILIAL																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0086																, ; //X3_TITULO		//"Filial"
	STR0087																, ; //X3_TITSPA		//"Sucursal"
	STR0088																, ; //X3_TITENG		//"Branch"
	STR0089																, ; //X3_DESCRIC		//"Filial do Sistema"
	STR0087																, ; //X3_DESCSPA		//"Sucursal"
	STR0090																, ; //X3_DESCENG		//"Branch of the System"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	""																		, ; //X3_VISUAL
	""																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	"033"																	, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	""																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	""																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MGN"																	, ; //X3_ARQUIVO
	"02"																	, ; //X3_ORDEM
	"MGN_SEQ"																, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0092																, ; //X3_TITULO		//"Sequencia"
	STR0092																, ; //X3_TITSPA		//"Sequencia"
	STR0092																, ; //X3_TITENG		//"Sequencia"
	STR0092																, ; //X3_DESCRIC		//"Sequencia"
	STR0092																, ; //X3_DESCSPA		//"Sequencia"
	STR0092																, ; //X3_DESCENG		//"Sequencia"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"V"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MGN"																	, ; //X3_ARQUIVO
	"03"																	, ; //X3_ORDEM
	"MGN_CODIGO"																, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0098																, ; //X3_TITULO		//"Codigo"
	STR0098																, ; //X3_TITSPA		//"Codigo"
	STR0098																, ; //X3_TITENG		//"Codigo"
	STR0098																, ; //X3_DESCRIC		//"Codigo"
	STR0098																, ; //X3_DESCSPA		//"Codigo"
	STR0098																, ; //X3_DESCENG		//"Codigo"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"V"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	"030"																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MGN"																	, ; //X3_ARQUIVO
	"04"																	, ; //X3_ORDEM
	"MGN_DESC"																, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0099																, ; //X3_TITULO		//"Descricao"
	STR0099																, ; //X3_TITSPA		//"Descricao"
	STR0099																, ; //X3_TITENG		//"Descricao"
	STR0099																, ; //X3_DESCRIC		//"Descricao"
	STR0099																, ; //X3_DESCSPA		//"Descricao"
	STR0099																, ; //X3_DESCENG		//"Descricao"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"V"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MGN"																	, ; //X3_ARQUIVO
	"05"																	, ; //X3_ORDEM
	"MGN_PESOBR"															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	11																		, ; //X3_TAMANHO
	4																		, ; //X3_DECIMAL
	STR0233																, ; //X3_TITULO		//"Peso Bruto"
	STR0233																, ; //X3_TITSPA		//"Peso Bruto"
	STR0233																, ; //X3_TITENG		//"Peso Bruto"
	STR0233																, ; //X3_DESCRIC		//"Peso Bruto"
	STR0233																, ; //X3_DESCSPA		//"Peso Bruto"
	STR0233																, ; //X3_DESCENG		//"Peso Bruto"
	"@E 999,999.9999"														, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"V"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MGN"																	, ; //X3_ARQUIVO
	"06"																	, ; //X3_ORDEM
	"MGN_BLQECO"															, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0100																, ; //X3_TITULO		//"Blq ECommerc"
	STR0100																, ; //X3_TITSPA		//"Blq ECommerc"
	STR0100																, ; //X3_TITENG		//"Blq ECommerc"
	STR0100																, ; //X3_DESCRIC		//"Blq ECommerc"
	STR0100																, ; //X3_DESCSPA		//"Blq ECommerc"
	STR0100																, ; //X3_DESCENG		//"Blq ECommerc"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MGN"																	, ; //X3_ARQUIVO
	"07"																	, ; //X3_ORDEM
	"MGN_PCHAVE"																, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	255																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0101																, ; //X3_TITULO		//"Palavr Chave"
	STR0101																, ; //X3_TITSPA		//"Palavr Chave"
	STR0101																, ; //X3_TITENG		//"Palavr Chave"
	STR0101																, ; //X3_DESCRIC		//"Palavr Chave"
	STR0101																, ; //X3_DESCSPA		//"Palavr Chave"
	STR0101																, ; //X3_DESCENG		//"Palavr Chave"
	""																		, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MGN"																	, ; //X3_ARQUIVO
	"08"																	, ; //X3_ORDEM
	"MGN_CUBAGE"															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	9																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0072																, ; //X3_TITULO		//"Cubagem C3"
	STR0072													, ; //X3_TITSPA		//"Cubagem C3"
	STR0072													, ; //X3_TITENG		//"Cubagem C3"
	STR0072																, ; //X3_DESCRIC		//"Cubagem C3"
	STR0072																, ; //X3_DESCSPA		//"Cubagem C3"
	STR0072																, ; //X3_DESCENG		//"Cubagem C3"
	"@E 999,999,999"														, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MGN"																	, ; //X3_ARQUIVO
	"09"																	, ; //X3_ORDEM
	"MGN_DTLANC"																, ; //X3_CAMPO
	"D"																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0073																, ; //X3_TITULO		//"Data Lancam."
	STR0073																, ; //X3_TITSPA		//"Data Lancam."
	STR0073																, ; //X3_TITENG		//"Data Lancam."
	STR0073																, ; //X3_DESCRIC		//"Data Lancam."
	STR0073																, ; //X3_DESCSPA		//"Data Lancam."		
	STR0073																, ; //X3_DESCENG		//"Data Lancam."
	STR0073																, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MGN"																	, ; //X3_ARQUIVO
	"10"																	, ; //X3_ORDEM
	"MGN_PRCPRO"																, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	9																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	STR0102																, ; //X3_TITULO 		//"Preco Promoc"
	STR0102																, ; //X3_TITSPA		//"Preco Promoc"
	STR0102																, ; //X3_TITENG		//"Preco Promoc"
	STR0102																, ; //X3_DESCRIC		//"Preco Promoc"
	STR0102																, ; //X3_DESCSPA		//"Preco Promoc"
	STR0102																, ; //X3_DESCENG		//"Preco Promoc"
	"@E 999,999.99"														, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MGN"																	, ; //X3_ARQUIVO
	"11"																	, ; //X3_ORDEM
	"MGN_BREDES"															, ; //X3_CAMPO
	"M"																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0103																, ; //X3_TITULO		//"Breve Desc 1"
	STR0103																, ; //X3_TITSPA		//"Breve Desc 1"	
	STR0103																, ; //X3_TITENG		//"Breve Desc 1"
	STR0103																, ; //X3_DESCRIC		//"Breve Desc 1"
	STR0103																, ; //X3_DESCSPA		//"Breve Desc 1"
	STR0103																, ; //X3_DESCENG		//"Breve Desc 1"
	""																		, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME


aAdd( aSX3, { ;
	"MGN"																	, ; //X3_ARQUIVO
	"12"																	, ; //X3_ORDEM
	"MGN_VLRDES"																, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	12																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	STR0104																, ; //X3_TITULO		//"Valor Desc"
	STR0104																, ; //X3_TITSPA		//"Valor Desc"	
	STR0104																, ; //X3_TITENG		//"Valor Desc"
	STR0104																, ; //X3_DESCRIC		//"Valor Desc"
	STR0104																, ; //X3_DESCSPA		//"Valor Desc"
	STR0104																, ; //X3_DESCENG		//"Valor Desc"
	"@E 9,999,999,99"														, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MGN"																	, ; //X3_ARQUIVO
	"13"																	, ; //X3_ORDEM
	"MGN_EORDEM"																, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	5																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0105																, ; //X3_TITULO		//"Ordem Ecomm"
	STR0105																, ; //X3_TITSPA		//"Ordem Ecomm"
	STR0105																, ; //X3_TITENG		//"Ordem Ecomm"
	STR0106																, ; //X3_DESCRIC		//"Ordem Ecommerce"
	STR0106																, ; //X3_DESCSPA		//"Ordem Ecommerce"
	STR0106																, ; //X3_DESCENG		//"Ordem Ecommerce"
	"@!"																	, ; //X3_PICTURE	
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MGN"																	, ; //X3_ARQUIVO
	"14"																	, ; //X3_ORDEM
	"MGN_IMGFIL"															, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	90																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0107																, ; //X3_TITULO		//"Imagem"
	STR0107																, ; //X3_TITSPA		//"Imagem"
	STR0107																, ; //X3_TITENG		//"Imagem"
	STR0107																, ; //X3_DESCRIC		//"Imagem"
	STR0107																, ; //X3_DESCSPA		//"Imagem"
	STR0107																, ; //X3_DESCENG		//"Imagem"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MGN"																	, ; //X3_ARQUIVO
	"15"																	, ; //X3_ORDEM
	"MGN_VARDES"															, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	55																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0108																, ; //X3_TITULO		//"Descr Variante"
	STR0108																, ; //X3_TITSPA		//"Descr Variante"
	STR0108																, ; //X3_TITENG		//"Descr Variante"
	STR0108																, ; //X3_DESCRIC		//"Descr Variante"
	STR0108																, ; //X3_DESCSPA		//"Descr Variante"
	STR0108																, ; //X3_DESCENG		//"Descr Variante"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MGN"																	, ; //X3_ARQUIVO
	"16"																	, ; //X3_ORDEM
	"MGN_VARIAN"															, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0109																, ; //X3_TITULO		//"Valor Variante"
	STR0109																, ; //X3_TITSPA		//"Valor Variante"
	STR0109																, ; //X3_TITENG		//"Valor Variante"
	STR0109																, ; //X3_DESCRIC		//"Valor Variante"
	STR0109																, ; //X3_DESCSPA		//"Valor Variante"
	STR0109																, ; //X3_DESCENG		//"Valor Variante"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MGN"																	, ; //X3_ARQUIVO
	"17"																	, ; //X3_ORDEM
	"MGN_VARDE2"															, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	55																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0110																, ; //X3_TITULO		//"Desc Var 2"
	STR0110													, ; //X3_TITSPA		//"Desc Var 2"
	STR0110													, ; //X3_TITENG		//"Desc Var 2"
	STR0111																, ; //X3_DESCRIC		//"Descr Variante 2"
	STR0111											, ; //X3_DESCSPA		//"Descr Variante 2"
	STR0111											, ; //X3_DESCENG		//"Descr Variante 2"
	"@!"																	, ; //X3_PICTURE		
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MGN"																	, ; //X3_ARQUIVO
	"18"																	, ; //X3_ORDEM
	"MGN_VARIA2"															, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0112																, ; //X3_TITULO		//"Vlr Varia 2"
	STR0112																, ; //X3_TITSPA		//"Vlr Varia 2"
	STR0112																, ; //X3_TITENG		//"Vlr Varia 2"
	STR0113																, ; //X3_DESCRIC		//"Valor Variante 2"
	STR0113																, ; //X3_DESCSPA		//"Valor Variante 2"
	STR0113																, ; //X3_DESCENG		//"Valor Variante 2"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME


//
// Campos Tabela MGO
//
aAdd( aSX3, { ;
	"MGO"																	, ; //X3_ARQUIVO
	"01"																	, ; //X3_ORDEM
	"MGO_FILIAL"																, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	FWGETTAMFILIAL																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0086																, ; //X3_TITULO 		//"Filial"
	STR0087																, ; //X3_TITSPA 		//"Sucursal"
	STR0088																, ; //X3_TITENG 		//"Branch"
	STR0089																, ; //X3_DESCRIC		//"Filial do Sistema"
	STR0087																, ; //X3_DESCSPA 		//"Sucursal"
	STR0090																, ; //X3_DESCENG 		//"Branch of the System"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	""																		, ; //X3_VISUAL
	""																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	"033"																	, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	""																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	""																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MGO"																	, ; //X3_ARQUIVO
	"02"																	, ; //X3_ORDEM
	"MGO_SEQ"																, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0092																, ; //X3_TITULO		//"Sequencia"
	STR0092																, ; //X3_TITSPA		//"Sequencia"
	STR0092																, ; //X3_TITENG		//"Sequencia"
	STR0092																, ; //X3_DESCRIC		//"Sequencia"
	STR0092																, ; //X3_DESCSPA		//"Sequencia"
	STR0092																, ; //X3_DESCENG		//"Sequencia"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"V"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MGO"																	, ; //X3_ARQUIVO
	"03"																	, ; //X3_ORDEM
	"MGO_CODIGO"																, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0234																, ; //X3_TITULO		//"Codigo"
	STR0234																, ; //X3_TITSPA		//"Codigo"
	STR0234																, ; //X3_TITENG		//"Codigo"
	STR0234																, ; //X3_DESCRIC		//"Codigo"
	STR0234																, ; //X3_DESCSPA		//"Codigo"
	STR0234																, ; //X3_DESCENG		//"Codigo"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"V"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MGO"																	, ; //X3_ARQUIVO
	"04"																	, ; //X3_ORDEM
	"MGO_DESC"																, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	30																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0099																, ; //X3_TITULO		//"Descricao"
	STR0099																, ; //X3_TITSPA		//"Descricao"
	STR0099																, ; //X3_TITENG		//"Descricao"
	STR0099																, ; //X3_DESCRIC		//"Descricao"
	STR0099																, ; //X3_DESCSPA		//"Descricao"
	STR0099																, ; //X3_DESCENG		//"Descricao"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"V"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MGO"																	, ; //X3_ARQUIVO
	"05"																	, ; //X3_ORDEM
	"MGO_CODPAI"																, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0114																, ; //X3_TITULO		//"Cat Superior"
	STR0114																, ; //X3_TITSPA		//"Cat Superior"
	STR0114																, ; //X3_TITENG		//"Cat Superior"
	STR0114																, ; //X3_DESCRIC		//"Cat Superior"
	STR0114																, ; //X3_DESCSPA		//"Cat Superior"
	STR0114																, ; //X3_DESCENG		//"Cat Superior"
	"@!"																	, ; //X3_PICTURE	
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"V"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MGO"																	, ; //X3_ARQUIVO
	"06"																	, ; //X3_ORDEM
	"MGO_SIT"																, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0235																, ; //X3_TITULO		//"Situacao"
	STR0235																, ; //X3_TITSPA		//"Situacao"
	STR0235																, ; //X3_TITENG		//"Situacao"
	STR0235																, ; //X3_DESCRIC		//"Situacao"
	STR0235																, ; //X3_DESCSPA		//"Situacao"
	STR0235																, ; //X3_DESCENG		//"Situacao"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MGO"																	, ; //X3_ARQUIVO
	"07"																	, ; //X3_ORDEM
	"MGO_NIVEL"																, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0115																, ; //X3_TITULO		//"Nivel Cat."
	STR0115																, ; //X3_TITSPA		//"Nivel Cat."
	STR0115																, ; //X3_TITENG		//"Nivel Cat."
	STR0116																, ; //X3_DESCRIC		//"Nivel da Categoria"
	STR0116																, ; //X3_DESCSPA		//"Nivel da Categoria"
	STR0116																, ; //X3_DESCENG		//"Nivel da Categoria"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

//
// Campos Tabela MGP
//
aAdd( aSX3, { ;
	"MGP"																	, ; //X3_ARQUIVO
	"01"																	, ; //X3_ORDEM
	"MGP_FILIAL"																, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	FWGETTAMFILIAL																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0086																, ; //X3_TITULO		//"Filial"
	STR0087																, ; //X3_TITSPA		//"Sucursal"
	STR0088																, ; //X3_TITENG		//"Branch"
	STR0089																, ; //X3_DESCRIC		//"Filial do Sistema"
	STR0087																, ; //X3_DESCSPA		//"Sucursal"
	STR0090																, ; //X3_DESCENG		//"Branch of the System"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	""																		, ; //X3_VISUAL
	""																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	"033"																	, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	""																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	""																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MGP"																	, ; //X3_ARQUIVO
	"02"																	, ; //X3_ORDEM
	"MGP_SEQ"																, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0092																, ; //X3_TITULO		//"Sequencia"
	STR0092																, ; //X3_TITSPA		//"Sequencia"
	STR0092																, ; //X3_TITENG		//"Sequencia"
	STR0092																, ; //X3_DESCRIC		//"Sequencia"
	STR0092																, ; //X3_DESCSPA		//"Sequencia"
	STR0092																, ; //X3_DESCENG		//"Sequencia"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"V"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MGP"																	, ; //X3_ARQUIVO
	"03"																	, ; //X3_ORDEM
	"MGP_CODPAI"																, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0117																, ; //X3_TITULO		//"Cod. Pai"
	STR0117																, ; //X3_TITSPA		//"Cod. Pai"
	STR0117																, ; //X3_TITENG		//"Cod. Pai"
	STR0118																, ; //X3_DESCRIC		//"Codigo produto Pai"
	STR0118																, ; //X3_DESCSPA		//"Codigo produto Pai"
	STR0118																, ; //X3_DESCENG		//"Codigo produto Pai"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	"030"																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MGP"																	, ; //X3_ARQUIVO
	"04"																	, ; //X3_ORDEM
	"MGP_PRODUT"															, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0119																, ; //X3_TITULO		//"Produto"
	STR0119																, ; //X3_TITSPA		//"Produto"
	STR0119																, ; //X3_TITENG		//"Produto"
	STR0119																, ; //X3_DESCRIC		//"Produto"
	STR0119																, ; //X3_DESCSPA		//"Produto"
	STR0119																, ; //X3_DESCENG		//"Produto"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"V"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	"030"																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MGP"																	, ; //X3_ARQUIVO
	"05"																	, ; //X3_ORDEM
	"MGP_CATEG"																, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0120																, ; //X3_TITULO		//"Categoria"
	STR0120																, ; //X3_TITSPA		//"Categoria"
	STR0120																, ; //X3_TITENG		//"Categoria"
	STR0120																, ; //X3_DESCRIC		//"Categoria"
	STR0120																, ; //X3_DESCSPA		//"Categoria"
	STR0120																, ; //X3_DESCENG		//"Categoria"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"V"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MGP"																	, ; //X3_ARQUIVO
	"06"																	, ; //X3_ORDEM
	"MGP_OP"																	, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0121																, ; //X3_TITULO		//"Operacao"
	STR0121																, ; //X3_TITSPA		//"Operacao"
	STR0121																, ; //X3_TITENG		//"Operacao"
	STR0121																, ; //X3_DESCRIC		//"Operacao"
	STR0121																, ; //X3_DESCSPA		//"Operacao"
	STR0121																, ; //X3_DESCENG		//"Operacao"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

//
// Campos Tabela MGQ
//
aAdd( aSX3, { ;
	"MGQ"																	, ; //X3_ARQUIVO
	"01"																	, ; //X3_ORDEM
	"MGQ_FILIAL"																, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	FWGETTAMFILIAL																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0086																, ; //X3_TITULO //"Filial"
	STR0087																, ; //X3_TITSPA //"Sucursal"
	STR0088																, ; //X3_TITENG //"Branch"
	STR0089																, ; //X3_DESCRIC //"Filial do Sistema"
	STR0087																, ; //X3_DESCSPA //"Sucursal"
	STR0090																, ; //X3_DESCENG //"Branch of the System"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	""																		, ; //X3_VISUAL
	""																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	"033"																	, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	""																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	""																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MGQ"																	, ; //X3_ARQUIVO
	"02"																	, ; //X3_ORDEM
	"MGQ_SEQ"																, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0092																, ; //X3_TITULO		//"Sequencia"
	STR0092																, ; //X3_TITSPA 		//"Sequencia"
	STR0092																, ; //X3_TITENG 		//"Sequencia"
	STR0092																, ; //X3_DESCRIC		//"Sequencia"
	STR0092																, ; //X3_DESCSPA		//"Sequencia"
	STR0092																, ; //X3_DESCENG		//"Sequencia"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MGQ"																	, ; //X3_ARQUIVO
	"03"																	, ; //X3_ORDEM
	"MGQ_PRODUT"															, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0119																, ; //X3_TITULO		//"Produto"
	STR0119																, ; //X3_TITSPA		//"Produto"
	STR0119																, ; //X3_TITENG		//"Produto"
	STR0119																, ; //X3_DESCRIC		//"Produto"
	STR0119																, ; //X3_DESCSPA		//"Produto"
	STR0119																, ; //X3_DESCENG		//"Produto"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	"030"																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MGQ"																	, ; //X3_ARQUIVO
	"04"																	, ; //X3_ORDEM
	"MGQ_CARAC"																, ; //X3_CAMPO
	"M"																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0122																, ; //X3_TITULO	//"Caracteristi"
	STR0122																, ; //X3_TITSPA	//"Caracteristi"
	STR0122																, ; //X3_TITENG	//"Caracteristi"
	STR0236																, ; //X3_DESCRIC	//"Caracteristica"
	STR0236																, ; //X3_DESCSPA	//"Caracteristica"
	STR0236																, ; //X3_DESCENG	//"Caracteristica"
	""																		, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MGQ"																	, ; //X3_ARQUIVO
	"05"																	, ; //X3_ORDEM
	"MGQ_APRESE"															, ; //X3_CAMPO
	"M"																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0074																, ; //X3_TITULO		//"Apresentacao"
	STR0074																, ; //X3_TITSPA		//"Apresentacao"
	STR0074																, ; //X3_TITENG		//"Apresentacao"
	STR0074																, ; //X3_DESCRIC		//"Apresentacao"
	STR0074																, ; //X3_DESCSPA		//"Apresentacao"
	STR0074																, ; //X3_DESCENG		//"Apresentacao"
	""																		, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MGQ"																	, ; //X3_ARQUIVO
	"06"																	, ; //X3_ORDEM
	"MGQ_BENEFI"															, ; //X3_CAMPO
	"M"																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0075																, ; //X3_TITULO		//"Beneficio"
	STR0075																, ; //X3_TITSPA		//"Beneficio"
	STR0075																, ; //X3_TITENG		//"Beneficio"
	STR0075																, ; //X3_DESCRIC		//"Beneficio"
	STR0075																, ; //X3_DESCSPA		//"Beneficio"
	STR0075																, ; //X3_DESCENG		//"Beneficio"
	""																		, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MGQ"																	, ; //X3_ARQUIVO
	"07"																	, ; //X3_ORDEM
	"MGQ_INDICA"															, ; //X3_CAMPO
	"M"																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0076																, ; //X3_TITULO		//"Indicacao"
	STR0076																, ; //X3_TITSPA		//"Indicacao"
	STR0076																, ; //X3_TITENG		//"Indicacao"
	STR0076																, ; //X3_DESCRIC		//"Indicacao"
	STR0076																, ; //X3_DESCSPA		//"Indicacao"
	STR0076																, ; //X3_DESCENG		//"Indicacao"
	""																		, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

//
// Campos Tabela MGR
//
//
// Campos Tabela MGR
//
aAdd( aSX3, { ;
	"MGR"																	, ; //X3_ARQUIVO
	"01"																	, ; //X3_ORDEM
	"MGR_FILIAL"																, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	FWGETTAMFILIAL																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0086																, ; //X3_TITULO		//"Filial"
	STR0087																, ; //X3_TITSPA		//"Sucursal"
	STR0088																, ; //X3_TITENG		//"Branch"
	STR0089																, ; //X3_DESCRIC		//"Filial do Sistema"
	STR0087																, ; //X3_DESCSPA		//"Sucursal"
	STR0090																, ; //X3_DESCENG		//"Branch of the System"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	""																		, ; //X3_VISUAL
	""																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	"033"																	, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	""																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	""																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME



aAdd( aSX3, { ;
	"MGR"																	, ; //X3_ARQUIVO
	"02"																	, ; //X3_ORDEM
	"MGR_SEQ"																, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0092																, ; //X3_TITULO 		//"Sequencia"
	STR0092																, ; //X3_TITSPA		//"Sequencia"
	STR0092																, ; //X3_TITENG		//"Sequencia"
	STR0092																, ; //X3_DESCRIC		//"Sequencia"
	STR0092																, ; //X3_DESCSPA		//"Sequencia"
	STR0092																, ; //X3_DESCENG		//"Sequencia"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MGR"																	, ; //X3_ARQUIVO
	"03"																	, ; //X3_ORDEM
	"MGR_PRODUT"															, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0119																, ; //X3_TITULO		//"Produto"
	STR0119																, ; //X3_TITSPA		//"Produto"
	STR0119																, ; //X3_TITENG		//"Produto"
	STR0119																, ; //X3_DESCRIC		//"Produto"
	STR0119																, ; //X3_DESCSPA		//"Produto"
	STR0119																, ; //X3_DESCENG		//"Produto"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	"030"																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MGR"																	, ; //X3_ARQUIVO
	"04"																	, ; //X3_ORDEM
	"MGR_QTDE"																, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	14																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	STR0123																, ; //X3_TITULO		//"Qtde Estoque"
	STR0123																, ; //X3_TITSPA		//"Qtde Estoque"
	STR0123																, ; //X3_TITENG		//"Qtde Estoque"
	STR0123																, ; //X3_DESCRIC		//"Qtde Estoque"
	STR0123																, ; //X3_DESCSPA		//"Qtde Estoque"
	STR0123																, ; //X3_DESCENG		//"Qtde Estoque"
	"@E 99,999,999,999.99"												, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MGR"																	, ; //X3_ARQUIVO
	"05"																	, ; //X3_ORDEM
	"MGR_PRECO"																, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	9																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	STR0124																, ; //X3_TITULO		//"Preco"
	STR0124																, ; //X3_TITSPA		//"Preco"
	STR0124																, ; //X3_TITENG		//"Preco"
	STR0124																, ; //X3_DESCRIC		//"Preco"
	STR0124																, ; //X3_DESCSPA		//"Preco"
	STR0124																, ; //X3_DESCENG		//"Preco"
	"@E 999,999.99"														, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MGR"																	, ; //X3_ARQUIVO
	"06"																	, ; //X3_ORDEM
	"MGR_VLRPRO"																, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	9																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	STR0416																, ; //X3_TITULO		//"Valor Promoc"
	STR0416																, ; //X3_TITSPA		//"Valor Promoc"
	STR0416																, ; //X3_TITENG		//"Valor Promoc"
	STR0417																, ; //X3_DESCRIC		//"Valor Promocional"
	STR0417																, ; //X3_DESCSPA		//"Valor Promocional"
	STR0417																, ; //X3_DESCENG		//"Valor Promocional"
	"@E 999,999.99"														, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MGR"																	, ; //X3_ARQUIVO
	"07"																	, ; //X3_ORDEM
	"MGR_PROINI"																, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0418																, ; //X3_TITULO		//"Inic Promoca"
	STR0418																, ; //X3_TITSPA		//"Inic Promoca"
	STR0418																, ; //X3_TITENG		//"Inic Promoca"
	STR0419															, ; //X3_DESCRIC		//"Início da Promocao"	
	STR0419																, ; //X3_DESCSPA		//"Início da Promocao"	
	STR0419																, ; //X3_DESCENG		//"Início da Promocao"	
	""														, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MGR"																	, ; //X3_ARQUIVO
	"08"																	, ; //X3_ORDEM
	"MGR_PROFIN"																, ; //X3_CAMPO
	'D'																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0420															, ; //X3_TITULO		//"Final Promo"
	STR0420																, ; //X3_TITSPA		//"Final Promo"
	STR0420																, ; //X3_TITENG		//"Final Promo"
	STR0421																, ; //X3_DESCRIC		//""Final da Promocao"
	STR0421																, ; //X3_DESCSPA		//"Final da Promocao"
	STR0421																, ; //X3_DESCENG		//"Final da Promocao"
	""														, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MGR"																	, ; //X3_ARQUIVO
	"09"																	, ; //X3_ORDEM
	"MGR_FILARM"																, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	FWGETTAMFILIAL																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0422																, ; //X3_TITULO		//"Fil Armz"	
	STR0422																, ; //X3_TITSPA		//"Fil Armz"	
	STR0422																, ; //X3_TITENG		//"Fil Armz"	
	STR0423																, ; //X3_DESCRIC		//"Filial do Armazem"
	STR0423																, ; //X3_DESCSPA		//"Filial do Armazem"
	STR0423																, ; //X3_DESCENG		//"Filial do Armazem"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	"033"																	, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	""																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	""																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME


aAdd( aSX3, { ;
	"MGR"																	, ; //X3_ARQUIVO
	"10"																	, ; //X3_ORDEM
	"MGR_ARMAZE"																, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	nTamArmz																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0424															, ; //X3_TITULO		//"Cód Armz"	
	STR0424																, ; //X3_TITSPA		//"Cód Armz"	
	STR0424																, ; //X3_TITENG		//"Cód Armz"	
	STR0425																, ; //X3_DESCRIC		//"Código do Armazem"
	STR0425																, ; //X3_DESCSPA		//"Código do Armazem"
	STR0425																, ; //X3_DESCENG		//"Código do Armazem"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	""																		, ; //X3_VISUAL
	""																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	"024"																	, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	""																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	""																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MGR"																	, ; //X3_ARQUIVO
	"11"																	, ; //X3_ORDEM
	"MGR_ARMECO"																, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	FWGETTAMFILIAL+nTamArmz																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0426																, ; //X3_TITULO		//"Armazem EC"
	STR0426																, ; //X3_TITSPA		//"Armazem EC"
	STR0426																, ; //X3_TITENG		//"Armazem EC"
	STR0427																, ; //X3_DESCRIC		//"Armazem E-commerce"
	STR0427																, ; //X3_DESCSPA		//"Armazem E-commerce"
	STR0427																, ; //X3_DESCENG		//"Armazem E-commerce"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	""																		, ; //X3_VISUAL
	""																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																	, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	""																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	""																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME



//
// Campos Tabela MGS
//
aAdd( aSX3, { ;
	"MGS"																	, ; //X3_ARQUIVO
	"01"																	, ; //X3_ORDEM
	"MGS_FILIAL"																, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	FWGETTAMFILIAL																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0086																, ; //X3_TITULO		//"Filial"
	STR0087																, ; //X3_TITSPA 		//"Sucursal"
	STR0088																, ; //X3_TITENG 		//"Branch"
	STR0089																, ; //X3_DESCRIC 		//"Filial do Sistema"
	STR0087																, ; //X3_DESCSPA 		//"Sucursal"
	STR0090																, ; //X3_DESCENG 		//"Branch of the System"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	""																		, ; //X3_VISUAL
	""																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	"033"																	, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	""																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	""																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MGS"																	, ; //X3_ARQUIVO
	"02"																	, ; //X3_ORDEM
	"MGS_SEQ"																, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0092																, ; //X3_TITULO		//"Sequencia"
	STR0092																, ; //X3_TITSPA		//"Sequencia"
	STR0092																, ; //X3_TITENG		//"Sequencia"
	STR0092																, ; //X3_DESCRIC		//"Sequencia"
	STR0092																, ; //X3_DESCSPA		//"Sequencia"
	STR0092																, ; //X3_DESCENG		//"Sequencia"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MGS"																	, ; //X3_ARQUIVO
	"03"																	, ; //X3_ORDEM
	"MGS_CLIENT"															, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0125																, ; //X3_TITULO		//"Cliente"
	STR0125																, ; //X3_TITSPA		//"Cliente"
	STR0125																, ; //X3_TITENG		//"Cliente"
	STR0125																, ; //X3_DESCRIC		//"Cliente"
	STR0125																, ; //X3_DESCSPA		//"Cliente"
	STR0125																, ; //X3_DESCENG		//"Cliente"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	"001"																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MGS"																	, ; //X3_ARQUIVO
	"04"																	, ; //X3_ORDEM
	"MGS_NOME"																, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	40																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0126																, ; //X3_TITULO		//"Nome"
	STR0126																, ; //X3_TITSPA		//"Nome"
	STR0126																, ; //X3_TITENG		//"Nome"
	STR0126																, ; //X3_DESCRIC		//"Nome"
	STR0126																, ; //X3_DESCSPA		//"Nome"
	STR0126																, ; //X3_DESCENG		//"Nome"
	"@!"																	, ; //X3_PICTURE		
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MGS"																	, ; //X3_ARQUIVO
	"05"																	, ; //X3_ORDEM
	"MGS_CPF"																, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	14																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0127																, ; //X3_TITULO		//"CPF"
	STR0127																, ; //X3_TITSPA		//"CPF"
	STR0127																, ; //X3_TITENG		//"CPF"
	STR0127																, ; //X3_DESCRIC		//"CPF"
	STR0127																, ; //X3_DESCSPA		//"CPF"
	STR0127																, ; //X3_DESCENG		//"CPF"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MGS"																	, ; //X3_ARQUIVO
	"06"																	, ; //X3_ORDEM
	"MGS_CONFIR"															, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0128																, ; //X3_TITULO		//"Cliente Conf"
	STR0128																, ; //X3_TITSPA		//"Cliente Conf"
	STR0128																, ; //X3_TITENG		//"Cliente Conf"
	STR0128																, ; //X3_DESCRIC		//"Cliente Conf"
	STR0128																, ; //X3_DESCSPA		//"Cliente Conf"
	STR0128																, ; //X3_DESCENG		//"Cliente Conf"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME


//
// Campos Tabela MGT
//
aAdd( aSX3, { ;
	"MGT"																	, ; //X3_ARQUIVO
	"01"																	, ; //X3_ORDEM
	"MGT_FILIAL"																, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	FWGETTAMFILIAL																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0086																, ; //X3_TITULO 		//"Filial"
	STR0087																, ; //X3_TITSPA 		//"Sucursal"
	STR0088																, ; //X3_TITENG 		//"Branch"
	STR0089																, ; //X3_DESCRIC 		//"Filial do Sistema"
	STR0087																, ; //X3_DESCSPA 		//"Sucursal"
	STR0090																, ; //X3_DESCENG		//"Branch of the System"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	""																		, ; //X3_VISUAL
	""																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	"033"																	, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	""																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	""																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MGT"																	, ; //X3_ARQUIVO
	"02"																	, ; //X3_ORDEM
	"MGT_SEQ"																, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0092																, ; //X3_TITULO		//"Sequencia"
	STR0092																, ; //X3_TITSPA		//"Sequencia"
	STR0092																, ; //X3_TITENG		//"Sequencia"
	STR0092																, ; //X3_DESCRIC		//"Sequencia"
	STR0092																, ; //X3_DESCSPA		//"Sequencia"
	STR0092																, ; //X3_DESCENG		//"Sequencia"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MGT"																	, ; //X3_ARQUIVO
	"03"																	, ; //X3_ORDEM
	"MGT_PEDIDO"																, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0129																, ; //X3_TITULO		//"Pedido"
	STR0129																, ; //X3_TITSPA		//"Pedido"
	STR0129																, ; //X3_TITENG		//"Pedido"
	STR0129																, ; //X3_DESCRIC		//"Pedido"
	STR0129																, ; //X3_DESCSPA		//"Pedido"
	STR0129																, ; //X3_DESCENG		//"Pedido"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MGT"																	, ; //X3_ARQUIVO
	"04"																	, ; //X3_ORDEM
	"MGT_STATUS"																, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0130																, ; //X3_TITULO		//"Status"
	STR0130																, ; //X3_TITSPA		//"Status"
	STR0130																, ; //X3_TITENG		//"Status"
	STR0130																, ; //X3_DESCRIC		//"Status"
	STR0130																, ; //X3_DESCSPA		//"Status"
	STR0130																, ; //X3_DESCENG		//"Status"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MGT"																	, ; //X3_ARQUIVO
	"05"																	, ; //X3_ORDEM
	"MGT_RASTR"																, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	20																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0131																, ; //X3_TITULO		//"Rastr."
	STR0131																, ; //X3_TITSPA		//"Rastr."
	STR0131																, ; //X3_TITENG		//"Rastr."
	STR0131																, ; //X3_DESCRIC		//"Rastr."
	STR0131																, ; //X3_DESCSPA		//"Rastr."
	STR0131																, ; //X3_DESCENG		//"Rastr."
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MGT"																	, ; //X3_ARQUIVO
	"06"																	, ; //X3_ORDEM
	"MGT_PEDECO"															, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0132																, ; //X3_TITULO		//"Ped ECom."
	STR0132																, ; //X3_TITSPA		//"Ped ECom."
	STR0132																, ; //X3_TITENG		//"Ped ECom."
	STR0132																, ; //X3_DESCRIC		//"Ped ECom."
	STR0132																, ; //X3_DESCSPA		//"Ped ECom."
	STR0132																, ; //X3_DESCENG		//"Ped ECom."
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MGT"																	, ; //X3_ARQUIVO
	"07"																	, ; //X3_ORDEM
	"MGT_METENT"																, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0133																, ; //X3_TITULO		//"Met. Entrega"
	STR0133																, ; //X3_TITSPA		//"Met. Entrega"
	STR0133																, ; //X3_TITENG		//"Met. Entrega"
	STR0133																, ; //X3_DESCRIC		//"Met. Entrega"
	STR0133																, ; //X3_DESCSPA		//"Met. Entrega"
	STR0133																, ; //X3_DESCENG		//"Met. Entrega"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"V"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME
																

//
// Campos Tabela MGU
//
aAdd( aSX3, { ;
	"MGU"																	, ; //X3_ARQUIVO
	"01"																	, ; //X3_ORDEM
	"MGU_FILIAL"																, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	FWGETTAMFILIAL																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0086																, ; //X3_TITULO		//"Filial"
	STR0087																, ; //X3_TITSPA		//"Sucursal"
	STR0088																, ; //X3_TITENG		//"Branch"
	STR0089																, ; //X3_DESCRIC		//"Filial do Sistema"
	STR0087																, ; //X3_DESCSPA		//"Sucursal"
	STR0090																, ; //X3_DESCENG		//"Branch of the System"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	""																		, ; //X3_VISUAL
	""																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	"033"																	, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	""																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	""																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MGU"																	, ; //X3_ARQUIVO
	"02"																	, ; //X3_ORDEM
	"MGU_SEQ"																, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0092																, ; //X3_TITULO		//"Sequencia"
	STR0092																, ; //X3_TITSPA		//"Sequencia"
	STR0092																, ; //X3_TITENG		//"Sequencia"
	STR0092																, ; //X3_DESCRIC		//"Sequencia"
	STR0092																, ; //X3_DESCSPA		//"Sequencia"
	STR0092																, ; //X3_DESCENG		//"Sequencia"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MGU"																	, ; //X3_ARQUIVO
	"03"																	, ; //X3_ORDEM
	"MGU_PEDECO"															, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0134																, ; //X3_TITULO		//"N.Ped.E-Comm"
	STR0134																, ; //X3_TITSPA		//"N.Ped.E-Comm"
	STR0134																, ; //X3_TITENG		//"N.Ped.E-Comm"
	STR0134																, ; //X3_DESCRIC		//"N.Ped.E-Comm"
	STR0134																, ; //X3_DESCSPA		//"N.Ped.E-Comm"
	STR0134																, ; //X3_DESCENG		//"N.Ped.E-Comm"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MGU"																	, ; //X3_ARQUIVO
	"04"																	, ; //X3_ORDEM
	"MGU_NOMENT"																, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	40																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0135																, ; //X3_TITULO		//"Nome Entrega"
	STR0135																, ; //X3_TITSPA		//"Nome Entrega"
	STR0135																, ; //X3_TITENG		//"Nome Entrega"
	STR0135																, ; //X3_DESCRIC		//"Nome Entrega"
	STR0135																, ; //X3_DESCSPA		//"Nome Entrega"
	STR0135																, ; //X3_DESCENG		//"Nome Entrega"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MGU"																	, ; //X3_ARQUIVO
	"05"																	, ; //X3_ORDEM
	"MGU_CODCLI"																, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0125																, ; //X3_TITULO		//"Cliente"
	STR0125																, ; //X3_TITSPA		//"Cliente"
	STR0125																, ; //X3_TITENG		//"Cliente"
	STR0125																, ; //X3_DESCRIC		//"Cliente"
	STR0125																, ; //X3_DESCSPA		//"Cliente"		
	STR0125																, ; //X3_DESCENG		//"Cliente"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	"001"																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MGU"																	, ; //X3_ARQUIVO
	"06"																	, ; //X3_ORDEM
	"MGU_TOTAL"																, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	12																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	STR0136																, ; //X3_TITULO		//"Total"
	STR0136																, ; //X3_TITSPA		//"Total"
	STR0136																, ; //X3_TITENG		//"Total"
	STR0136																, ; //X3_DESCRIC		//"Total"
	STR0136																, ; //X3_DESCSPA		//"Total"
	STR0136																, ; //X3_DESCENG		//"Total"
	"@E 999,999,999.99"													, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MGU"																	, ; //X3_ARQUIVO
	"07"																	, ; //X3_ORDEM
	"MGU_FRETE"																, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	12																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	STR0137																, ; //X3_TITULO		//"Frete"
	STR0137																, ; //X3_TITSPA		//"Frete"
	STR0137																, ; //X3_TITENG		//"Frete"
	STR0137																, ; //X3_DESCRIC		//"Frete"
	STR0137																, ; //X3_DESCSPA		//"Frete"
	STR0137																, ; //X3_DESCENG		//"Frete"
	"@E 999,999,999.99"													, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MGU"																	, ; //X3_ARQUIVO
	"08"																	, ; //X3_ORDEM
	"MGU_METENT"															, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0133																, ; //X3_TITULO		//"Met. Entrega"
	STR0133																, ; //X3_TITSPA		//"Met. Entrega"
	STR0133																, ; //X3_TITENG		//"Met. Entrega"
	STR0133																, ; //X3_DESCRIC		//"Met. Entrega"
	STR0133																, ; //X3_DESCSPA		//"Met. Entrega"
	STR0133																, ; //X3_DESCENG		//"Met. Entrega"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MGU"																	, ; //X3_ARQUIVO
	"09"																	, ; //X3_ORDEM
	"MGU_METPGT"															, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0138																, ; //X3_TITULO		//"Met. Pgto"
	STR0138																, ; //X3_TITSPA		//"Met. Pgto"
	STR0138																, ; //X3_TITENG		//"Met. Pgto"
	STR0138																, ; //X3_DESCRIC		//"Met. Pgto"
	STR0138																, ; //X3_DESCSPA		//"Met. Pgto"
	STR0138																, ; //X3_DESCENG		//"Met. Pgto"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MGU"																	, ; //X3_ARQUIVO
	"10"																	, ; //X3_ORDEM
	"MGU_NUMPAR"															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0139																, ; //X3_TITULO		//"Num. Parc."
	STR0139																, ; //X3_TITSPA		//"Num. Parc."
	STR0139																, ; //X3_TITENG		//"Num. Parc."
	STR0139																, ; //X3_DESCRIC		//"Num. Parc."
	STR0139																, ; //X3_DESCSPA		//"Num. Parc."
	STR0139																, ; //X3_DESCENG		//"Num. Parc."
	"@E 999"																, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MGU"																	, ; //X3_ARQUIVO
	"11"																	, ; //X3_ORDEM
	"MGU_CONFIR"															, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0140																, ; //X3_TITULO		//"Pedido Conf"
	STR0140																, ; //X3_TITSPA		//"Pedido Conf"
	STR0140																, ; //X3_TITENG		//"Pedido Conf"
	STR0140																, ; //X3_DESCRIC		//"Pedido Conf"
	STR0140																, ; //X3_DESCSPA		//"Pedido Conf"
	STR0140																, ; //X3_DESCENG		//"Pedido Conf"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MGU"																	, ; //X3_ARQUIVO
	"12"																	, ; //X3_ORDEM
	"MGU_MOTERR"															, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0141																, ; //X3_TITULO		//"Motivo Erro"
	STR0141																, ; //X3_TITSPA		//"Motivo Erro"
	STR0141																, ; //X3_TITENG		//"Motivo Erro"
	STR0141																, ; //X3_DESCRIC		//"Motivo Erro"
	STR0141																, ; //X3_DESCSPA		//"Motivo Erro"
	STR0141																, ; //X3_DESCENG		//"Motivo Erro"
	"@!"																	, ; //X3_PICTURE		//"Motivo Erro"
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME


aAdd( aSX3, { ;
	"MGU"																	, ; //X3_ARQUIVO
	"13"																	, ; //X3_ORDEM
	"MGU_FILPED"																, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	FWGETTAMFILIAL																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0428																, ; //X3_TITULO		//"Fil Ped EC"
	STR0428																, ; //X3_TITSPA		//"Fil Ped EC"
	STR0428																, ; //X3_TITENG		//"Fil Ped EC"
	STR0429																, ; //X3_DESCRIC		//"Filial do Pedido e-comm"
	STR0429																, ; //X3_DESCSPA		//"Filial do Pedido e-comm"
	STR0429																, ; //X3_DESCENG		//"Filial do Pedido e-comm"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	""																		, ; //X3_VISUAL
	""																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	"033"																	, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	""																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	""																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

//
// Campos Tabela MGU
//
aAdd( aSX3, { ;
	"MGV"																	, ; //X3_ARQUIVO
	"01"																	, ; //X3_ORDEM
	"MGV_FILIAL"																, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	FWGETTAMFILIAL																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0086																, ; //X3_TITULO		//"Filial"
	STR0087																, ; //X3_TITSPA		//"Sucursal"
	STR0088																, ; //X3_TITENG		//"Branch"
	STR0089																, ; //X3_DESCRIC		//"Filial do Sistema"
	STR0087																, ; //X3_DESCSPA		//"Sucursal"
	STR0090																, ; //X3_DESCENG		//"Branch of the System"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	""																		, ; //X3_VISUAL
	""																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	"033"																	, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	""																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	""																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MGV"																	, ; //X3_ARQUIVO
	"02"																	, ; //X3_ORDEM
	"MGV_METODO"																, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0142																, ; //X3_TITULO		//"Metodo Pgto"
	STR0142																, ; //X3_TITSPA		//"Metodo Pgto"
	STR0142																, ; //X3_TITENG		//"Metodo Pgto"
	STR0142																, ; //X3_DESCRIC		//"Metodo Pgto"
	STR0142																, ; //X3_DESCSPA		//"Metodo Pgto"
	STR0142																, ; //X3_DESCENG		//"Metodo Pgto"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	"S"																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	"€"																		, ; //X3_OBRIGAT
	""														, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MGV"																	, ; //X3_ARQUIVO
	"04"																	, ; //X3_ORDEM
	"MGV_DESCR"																, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	50																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0099																, ; //X3_TITULO 		//"Descricao"
	STR0099																, ; //X3_TITSPA		//"Descricao"
	STR0099																, ; //X3_TITENG		//"Descricao"
	STR0099																, ; //X3_DESCRIC		//"Descricao"
	STR0099																, ; //X3_DESCSPA		//"Descricao"
	STR0099																, ; //X3_DESCENG		//"Descricao"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	"S"																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	"€"																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MGV"																	, ; //X3_ARQUIVO
	"05"																	, ; //X3_ORDEM
	"MGV_CONDPG"																, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0143																, ; //X3_TITULO		//"Cond. Pgto"	
	STR0143																, ; //X3_TITSPA		//"Cond. Pgto"
	STR0143																, ; //X3_TITENG		//"Cond. Pgto"
	STR0144																, ; //X3_DESCRIC		//"Condição de Pagamento"
	STR0144																, ; //X3_DESCSPA		//"Condição de Pagamento"		
	STR0144																, ; //X3_DESCENG		//"Condição de Pagamento"
	"@!"																	, ; //X3_PICTURE
	"ExistCpo('SE4')"																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	"SE4"																	, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	"S"																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	"€"																		, ; //X3_OBRIGAT
	""														, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME


aAdd( aSX3, { ;
	"MGV"																	, ; //X3_ARQUIVO
	"07"																	, ; //X3_ORDEM
	"MGV_SITPED"																, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0145																, ; //X3_TITULO		//"Sit. Pedido"
	STR0145																, ; //X3_TITSPA		//"Sit. Pedido"
	STR0145																, ; //X3_TITENG		//"Sit. Pedido"
	STR0145																, ; //X3_DESCRIC		//"Sit. Pedido"
	STR0145																, ; //X3_DESCSPA		//"Sit. Pedido"
	STR0145																, ; //X3_DESCENG		//"Sit. Pedido"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	"'2'"																	, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	"N"																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	"€"																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	STR0146												, ; //X3_CBOX //"2=Bloqueado;1=Liberado"
	STR0146																		, ; //X3_CBOXSPA
	STR0146																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	"'2'"																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MGV"																	, ; //X3_ARQUIVO
	"06"																	, ; //X3_ORDEM
	"MGV_ADMFIN"																, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0147																, ; //X3_TITULO //"Adm. Financ."
	STR0147															, ; //X3_TITSPA
	STR0147															, ; //X3_TITENG
	STR0147																			, ; //X3_DESCRIC
	STR0147																			, ; //X3_DESCSPA
	STR0147																			, ; //X3_DESCENG
	"@!"																	, ; //X3_PICTURE
	"ExistCpo('SAE')"																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	"SAE"																	, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""														, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME


aAdd( aSX3, { ;
	'MGV'																	, ; //X3_ARQUIVO
	'03'																	, ; //X3_ORDEM
	'MGV_PARCEL'															, ; //X3_CAMPO
	'N'																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0237																, ; //'Parcelas.'X3_TITULO
	STR0237															, ; //'Parcelas.'X3_TITSPA
	STR0237															, ; //'Parcelas.'X3_TITENG
	STR0157											, ; //'Quantidade de Parcelas'	X3_DESCRIC
	STR0157												, ; //'Quantidade de Parcelas'	X3_DESCSPA
	STR0157											, ; //'Quantidade de Parcelas'	X3_DESCENG
	'999'																	, ; //'Quantidade de Parcelas'	X3_PICTURE
	'M->MGV_PARCEL > 0'															, ; //X3_VALID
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
	''															, ; //X3_VLDUSER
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
	'N'																		, ; //X3_IDXFLD
	''																		, ; //X3_AGRUP
	''		} ) //X3_PYME

//
// Campos Tabela MGN
//
aAdd( aSX3, { ;
	 'MGN'																	, ; //X3_ARQUIVO
	 '19'																	, ; //X3_ORDEM
	 'MGN_ECCOMP'															, ; //X3_CAMPO
	 'N'																	, ; //X3_TIPO
	 10																	, ; //X3_TAMANHO
	 2																		, ; //X3_DECIMAL
	 STR0328														, ; //X3_TITULO "Comprimento"
	 STR0328															, ; //X3_TITSPA
	 STR0328															, ; //X3_TITENG
	 STR0328															, ; //X3_DESCRIC
	 STR0328															, ; //X3_DESCSPA
	 STR0328															, ; //X3_DESCENG
	 '@E 9,999,999.99'													, ; //X3_PICTURE
	 ''																	, ; //X3_VALID
	 Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	 ''																	, ; //X3_RELACAO
	 ''																	, ; //X3_F3
	 0																		, ; //X3_NIVEL
	 Chr(254) + Chr(192)													, ; //X3_RESERV
	 ''																	, ; //X3_CHECK
	 ''																	, ; //X3_TRIGGER
	 'S'																	, ; //X3_PROPRI
	 'S'																	, ; //X3_BROWSE
	 'V'																	, ; //X3_VISUAL
	 'R'																	, ; //X3_CONTEXT
	 ''																	, ; //X3_OBRIGAT
	 ''																	, ; //X3_VLDUSER
	 ''																	, ; //X3_CBOX
	 ''																	, ; //X3_CBOXSPA
	 ''																	, ; //X3_CBOXENG
	 ''																	, ; //X3_PICTVAR
	 ''																	, ; //X3_WHEN
	 ''																	, ; //X3_INIBRW
	 ''																	, ; //X3_GRPSXG
	 ''																	, ; //X3_FOLDER
	 ''																	, ; //X3_CONDSQL
	 ''																	, ; //X3_CHKSQL
	 ''																	, ; //X3_IDXSRV
	 'N'																	, ; //X3_ORTOGRA
	 ''																	, ; //X3_TELA
	 ''																	, ; //X3_POSLGT
	 'N'																	, ; //X3_IDXFLD
	 ''																	, ; //X3_AGRUP
	 ''																	} ) //X3_PYME
aAdd( aSX3, { ;
	 'MGN'																	, ; //X3_ARQUIVO
	 '20'																	, ; //X3_ORDEM
	 'MGN_ECLARG'															, ; //X3_CAMPO
	 'N'																	, ; //X3_TIPO
	 10																	, ; //X3_TAMANHO
	 2																		, ; //X3_DECIMAL
	 STR0329															, ; //X3_TITULO //"Largura"	
	 STR0329																, ; //X3_TITSPA
	 STR0329																, ; //X3_TITENG
	 STR0329																, ; //X3_DESCRIC
	 STR0329																, ; //X3_DESCSPA
	 STR0329																, ; //X3_DESCENG
	 '@E 9,999,999.99'														, ; //X3_PICTURE
	 ''																	, ; //X3_VALID
	 Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	cHr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	 ''																	, ; //X3_RELACAO
	 ''																	, ; //X3_F3
	 0																		, ; //X3_NIVEL
	 Chr(254) + Chr(192)													, ; //X3_RESERV
	 ''																	, ; //X3_CHECK
	 ''																	, ; //X3_TRIGGER
	 'S'																	, ; //X3_PROPRI
	 'S'																	, ; //X3_BROWSE
	 'V'																	, ; //X3_VISUAL
	 'R'																	, ; //X3_CONTEXT
	 ''																	, ; //X3_OBRIGAT
	 ''																	, ; //X3_VLDUSER
	 ''																	, ; //X3_CBOX
	 ''																	, ; //X3_CBOXSPA
	 ''																	, ; //X3_CBOXENG
	 ''																	, ; //X3_PICTVAR
	 ''																	, ; //X3_WHEN
	 ''																	, ; //X3_INIBRW
	 ''																	, ; //X3_GRPSXG
	 ''																	, ; //X3_FOLDER
	 ''																	, ; //X3_CONDSQL
	 ''																	, ; //X3_CHKSQL
	 ''																	, ; //X3_IDXSRV
	 'N'																	, ; //X3_ORTOGRA
	 ''																	, ; //X3_TELA
	 ''																	, ; //X3_POSLGT
	 'N'																	, ; //X3_IDXFLD
	 ''																	, ; //X3_AGRUP
	 ''																	} ) //X3_PYME
aAdd( aSX3, { ;
	 'MGN'																	, ; //X3_ARQUIVO
	 '21'																	, ; //X3_ORDEM
	 'MGN_ECPROF'															, ; //X3_CAMPO
	 'N'																	, ; //X3_TIPO
	 10																	, ; //X3_TAMANHO
	 2																		, ; //X3_DECIMAL
	 STR0330															, ; //X3_TITULO "Prof/Altura"
	 STR0330															, ; //X3_TITSPA
	 STR0330															, ; //X3_TITENG
	 STR0331													, ; //X3_DESCRIC "Profundidade/Altura"
	 STR0331													, ; //X3_DESCSPA
	 STR0331												, ; //X3_DESCENG
	 '@E 9,999,999.99'														, ; //X3_PICTURE
	 ''																	, ; //X3_VALID
	 Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	 ''																	, ; //X3_RELACAO
	 ''																	, ; //X3_F3
	 0																		, ; //X3_NIVEL
	 Chr(254) + Chr(192)													, ; //X3_RESERV
	 ''																	, ; //X3_CHECK
	 ''																	, ; //X3_TRIGGER
	 'S'																	, ; //X3_PROPRI
	 'S'																	, ; //X3_BROWSE
	 'A'																	, ; //X3_VISUAL
	 'R'																	, ; //X3_CONTEXT
	 ''																	, ; //X3_OBRIGAT
	 ''																	, ; //X3_VLDUSER
	 ''																	, ; //X3_CBOX
	 ''																	, ; //X3_CBOXSPA
	 ''																	, ; //X3_CBOXENG
	 ''																	, ; //X3_PICTVAR
	 ''																	, ; //X3_WHEN
	 ''																	, ; //X3_INIBRW
	 ''																	, ; //X3_GRPSXG
	 ''																	, ; //X3_FOLDER
	 ''																	, ; //X3_CONDSQL
	 ''																	, ; //X3_CHKSQL
	 ''																	, ; //X3_IDXSRV
	 'N'																	, ; //X3_ORTOGRA
	 ''																	, ; //X3_TELA
	 ''																	, ; //X3_POSLGT
	 'N'																	, ; //X3_IDXFLD
	 ''																	, ; //X3_AGRUP
	 ''																	} ) //X3_PYME
aAdd( aSX3, { ;
	 'MGN'																	, ; //X3_ARQUIVO
	 '22'																	, ; //X3_ORDEM
	 'MGN_MOTERR'															, ; //X3_CAMPO
	 'C'																	, ; //X3_TIPO
	 2																		, ; //X3_TAMANHO
	 0																		, ; //X3_DECIMAL
	 STR0332															, ; //X3_TITULO 'Cod. Erro'
	 STR0332														, ; //X3_TITSPA
	 STR0332															, ; //X3_TITENG
	 STR0333													, ; //X3_DESCRIC "Codigo do Erro"	
	 STR0333														, ; //X3_DESCSPA
	 STR0333													, ; //X3_DESCENG
	 '@!'																	, ; //X3_PICTURE
	 ''																	, ; //X3_VALID
	 Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	 ''																	, ; //X3_RELACAO
	 ''																	, ; //X3_F3
	 0																		, ; //X3_NIVEL
	 Chr(254) + Chr(192)													, ; //X3_RESERV
	 ''																	, ; //X3_CHECK
	 ''																	, ; //X3_TRIGGER
	 'S'																	, ; //X3_PROPRI
	 'S'																	, ; //X3_BROWSE
	 'V'																	, ; //X3_VISUAL
	 'R'																	, ; //X3_CONTEXT
	 ''																	, ; //X3_OBRIGAT
	 ''																	, ; //X3_VLDUSER
	 ''																	, ; //X3_CBOX
	 ''																	, ; //X3_CBOXSPA
	 ''																	, ; //X3_CBOXENG
	 ''																	, ; //X3_PICTVAR
	 ''																	, ; //X3_WHEN
	 ''																	, ; //X3_INIBRW
	 ''																	, ; //X3_GRPSXG
	 ''																	, ; //X3_FOLDER
	 ''																	, ; //X3_CONDSQL
	 ''																	, ; //X3_CHKSQL
	 ''																	, ; //X3_IDXSRV
	 'N'																	, ; //X3_ORTOGRA
	 ''																	, ; //X3_TELA
	 '2'																	, ; //X3_POSLGT
	 'N'																	, ; //X3_IDXFLD
	 ''																	, ; //X3_AGRUP
	 ''																	} ) //X3_PYME
aAdd( aSX3, { ;
	 'MGN'																	, ; //X3_ARQUIVO
	 '23'																	, ; //X3_ORDEM
	 'MGN_DESERR'															, ; //X3_CAMPO
	 'C'																	, ; //X3_TIPO
	 100																	, ; //X3_TAMANHO
	 0																		, ; //X3_DECIMAL
	 STR0334															, ; //X3_TITULO "Desc Erro"
	 STR0334															, ; //X3_TITSPA
	 STR0334															, ; //X3_TITENG
	 STR0334														, ; //X3_DESCRIC
	 STR0334															, ; //X3_DESCSPA
	 STR0334															, ; //X3_DESCENG
	 ''																	, ; //X3_PICTURE
	 ''																	, ; //X3_VALID
	 Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	 '""'																	, ; //X3_RELACAO
	 ''																	, ; //X3_F3
	 0																		, ; //X3_NIVEL
	 Chr(254) + Chr(192)													, ; //X3_RESERV
	 ''																	, ; //X3_CHECK
	 ''																	, ; //X3_TRIGGER
	 'S'																	, ; //X3_PROPRI
	 'S'																	, ; //X3_BROWSE
	 'V'																	, ; //X3_VISUAL
	 'V'																	, ; //X3_CONTEXT
	 ''																	, ; //X3_OBRIGAT
	 ''																	, ; //X3_VLDUSER
	 ''																	, ; //X3_CBOX
	 ''																	, ; //X3_CBOXSPA
	 ''																	, ; //X3_CBOXENG
	 ''																	, ; //X3_PICTVAR
	 ''																	, ; //X3_WHEN
	 'LJ900ADE(MGN->MGN_MOTERR)'											, ; //X3_INIBRW
	 ''																	, ; //X3_GRPSXG
	 ''																	, ; //X3_FOLDER
	 ''																	, ; //X3_CONDSQL
	 ''																	, ; //X3_CHKSQL
	 ''																	, ; //X3_IDXSRV
	 'N'																	, ; //X3_ORTOGRA
	 ''																	, ; //X3_TELA
	 '2'																	, ; //X3_POSLGT
	 'N'																	, ; //X3_IDXFLD
	 ''																	, ; //X3_AGRUP
	 ''																	} ) //X3_PYME
//
// Campos Tabela MGU
//
aAdd( aSX3, { ;
	 'MGU'																	, ; //X3_ARQUIVO
	 '13'																	, ; //X3_ORDEM
	 'MGU_DESERR'															, ; //X3_CAMPO
	 'C'																	, ; //X3_TIPO
	 100																	, ; //X3_TAMANHO
	 0																		, ; //X3_DECIMAL
	 STR0334															, ; //X3_TITULO 'Desc Erro'
	 STR0334															, ; //X3_TITSPA
	 STR0334															, ; //X3_TITENG
	 STR0335												, ; //X3_DESCRIC "Descricao do Erro"	
	 STR0335													, ; //X3_DESCSPA
	 STR0335													, ; //X3_DESCENG
	 ''																	, ; //X3_PICTURE
	 ''																	, ; //X3_VALID
	 Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	 ''																	, ; //X3_RELACAO
	 ''																	, ; //X3_F3
	 0																		, ; //X3_NIVEL
	 Chr(254) + Chr(192)													, ; //X3_RESERV
	 ''																	, ; //X3_CHECK
	 ''																	, ; //X3_TRIGGER
	 'S'																	, ; //X3_PROPRI
	 'S'																	, ; //X3_BROWSE
	 'V'																	, ; //X3_VISUAL
	 'V'																	, ; //X3_CONTEXT
	 ''																	, ; //X3_OBRIGAT
	 ''																	, ; //X3_VLDUSER
	 ''																	, ; //X3_CBOX
	 ''																	, ; //X3_CBOXSPA
	 ''																	, ; //X3_CBOXENG
	 ''																	, ; //X3_PICTVAR
	 ''																	, ; //X3_WHEN
	 'Lj903DErr(MGU->MGU_MOTERR)'											, ; //X3_INIBRW
	 ''																	, ; //X3_GRPSXG
	 ''																	, ; //X3_FOLDER
	 ''																	, ; //X3_CONDSQL
	 ''																	, ; //X3_CHKSQL
	 ''																	, ; //X3_IDXSRV
	 'N'																	, ; //X3_ORTOGRA
	 ''																	, ; //X3_TELA
	 ''																	, ; //X3_POSLGT
	 'N'																	, ; //X3_IDXFLD
	 ''																	, ; //X3_AGRUP
	 ''																	} ) //X3_PYME
//
// Campos Tabela SB0
//
aAdd( aSX3, { ;
	 'SB0'																	, ; //X3_ARQUIVO
	 '35'																	, ; //X3_ORDEM
	 'B0_ECPROFU'															, ; //X3_CAMPO
	 'N'																	, ; //X3_TIPO
	 10																	, ; //X3_TAMANHO
	 2																		, ; //X3_DECIMAL
	 STR0336															, ; //X3_TITULO //"Profundidade"
	 STR0336															, ; //X3_TITSPA
	 STR0336															, ; //X3_TITENG
	 STR0337												, ; //X3_DESCRIC "Profundidade em metros"
	 STR0337												, ; //X3_DESCSPA
	 STR0337												, ; //X3_DESCENG
	 '@E 9,999,999.99'														, ; //X3_PICTURE
	 ''																	, ; //X3_VALID
	 Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	 ''																	, ; //X3_RELACAO
	 ''																	, ; //X3_F3
	 0																		, ; //X3_NIVEL
	 Chr(254) + Chr(192)													, ; //X3_RESERV
	 ''																	, ; //X3_CHECK
	 ''																	, ; //X3_TRIGGER
	 'S'																	, ; //X3_PROPRI
	 'N'																	, ; //X3_BROWSE
	 'A'																	, ; //X3_VISUAL
	 'R'																	, ; //X3_CONTEXT
	 ''																	, ; //X3_OBRIGAT
	 ''																	, ; //X3_VLDUSER
	 ''																	, ; //X3_CBOX
	 ''																	, ; //X3_CBOXSPA
	 ''																	, ; //X3_CBOXENG
	 ''																	, ; //X3_PICTVAR
	 ''																	, ; //X3_WHEN
	 ''																	, ; //X3_INIBRW
	 ''																	, ; //X3_GRPSXG
	 ''																	, ; //X3_FOLDER
	 ''																	, ; //X3_CONDSQL
	 ''																	, ; //X3_CHKSQL
	 ''																	, ; //X3_IDXSRV
	 'N'																	, ; //X3_ORTOGRA
	 ''																	, ; //X3_TELA
	 ''																	, ; //X3_POSLGT
	 'N'																	, ; //X3_IDXFLD
	''																	, ; //X3_AGRUP
	 ''																	} ) //X3_PYME
aAdd( aSX3, { ;
	 'SB0'																	, ; //X3_ARQUIVO
	 '36'																	, ; //X3_ORDEM
	 'B0_ECCOMP'															, ; //X3_CAMPO
	 'N'																	, ; //X3_TIPO
	 10																	, ; //X3_TAMANHO
	 2																		, ; //X3_DECIMAL
	 STR0328															, ; //X3_TITULO 'Comprimento'
	 STR0328															, ; //X3_TITSPA
	 STR0328															, ; //X3_TITENG
	 STR0339												, ; //X3_DESCRIC //"Comprimento em metros"
	 STR0339											, ; //X3_DESCSPA
	 STR0339											, ; //X3_DESCENG
	 '@E 9,999,999.99'														, ; //X3_PICTURE
	 ''																	, ; //X3_VALID
	 Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	 ''																	, ; //X3_RELACAO
	 ''																	, ; //X3_F3
	 0																		, ; //X3_NIVEL
	 Chr(254) + Chr(192)													, ; //X3_RESERV
	 ''																	, ; //X3_CHECK
	 ''																	, ; //X3_TRIGGER
	 'S'																	, ; //X3_PROPRI
	 'N'																	, ; //X3_BROWSE
	 'A'																	, ; //X3_VISUAL
	 'R'																	, ; //X3_CONTEXT
	 ''																	, ; //X3_OBRIGAT
	 ''																	, ; //X3_VLDUSER
	 ''																	, ; //X3_CBOX
	 ''																	, ; //X3_CBOXSPA
	 ''																	, ; //X3_CBOXENG
	 ''																	, ; //X3_PICTVAR
	 ''																	, ; //X3_WHEN
	 ''																	, ; //X3_INIBRW
	 ''																	, ; //X3_GRPSXG
	 ''																	, ; //X3_FOLDER
	 ''																	, ; //X3_CONDSQL
	 ''																	, ; //X3_CHKSQL
	 ''																	, ; //X3_IDXSRV
	 'N'																	, ; //X3_ORTOGRA
	 ''																	, ; //X3_TELA
	 ''																	, ; //X3_POSLGT
	 'N'																	, ; //X3_IDXFLD
	 ''																	, ; //X3_AGRUP
	 ''																	} ) //X3_PYME
aAdd( aSX3, { ;
    'SB0'																	, ; //X3_ARQUIVO
	 '37'																	, ; //X3_ORDEM
	 'B0_ECLARGU'															, ; //X3_CAMPO
	 'N'																	, ; //X3_TIPO
	 10																	, ; //X3_TAMANHO
	 2																		, ; //X3_DECIMAL
	 STR0329															, ; //X3_TITULO //"Largura"	
	 STR0329																, ; //X3_TITSPA
	 STR0329																, ; //X3_TITENG
	 STR0340													, ; //X3_DESCRIC
	 STR0340													, ; //X3_DESCSPA
	 STR0340													, ; //X3_DESCENG
	 '@E 9,999,999.99'														, ; //X3_PICTURE
	 ''																	, ; //X3_VALID
	 Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	 ''																	, ; //X3_RELACAO
	 ''																	, ; //X3_F3
	 0																		, ; //X3_NIVEL
	 Chr(254) + Chr(192)													, ; //X3_RESERV
	 ''																	, ; //X3_CHECK
	 ''																	, ; //X3_TRIGGER
	 'S'																	, ; //X3_PROPRI
	 'N'																	, ; //X3_BROWSE
	 'A'																	, ; //X3_VISUAL
	 'R'																	, ; //X3_CONTEXT
	 ''																	, ; //X3_OBRIGAT
	 ''																	, ; //X3_VLDUSER
	 ''																	, ; //X3_CBOX
	 ''																	, ; //X3_CBOXSPA
	 ''																	, ; //X3_CBOXENG
	 ''																	, ; //X3_PICTVAR
	 ''																	, ; //X3_WHEN
	 ''																	, ; //X3_INIBRW
	 ''																	, ; //X3_GRPSXG
	 ''																	, ; //X3_FOLDER
	 ''																	, ; //X3_CONDSQL
	 ''																	, ; //X3_CHKSQL
	 ''																	, ; //X3_IDXSRV
	 'N'																	, ; //X3_ORTOGRA
	 ''																	, ; //X3_TELA
	 ''																	, ; //X3_POSLGT
	 'N'																	, ; //X3_IDXFLD
	 ''																	, ; //X3_AGRUP
	 ''																	} ) //X3_PYME
//Campos Tabela SA4

//
// Tabela SA4
//
aAdd( aSX3, { ;
	'SA4'																	, ; //X3_ARQUIVO
	'33'																	, ; //X3_ORDEM
	'A4_ECSERVI'															, ; //X3_CAMPO
	'C'																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0461																	, ; //X3_TITULO        //'Cod. e-Comme'
	STR0461																	, ; //X3_TITSPA
	STR0461																	, ; //X3_TITENG
	STR0462																	, ; //X3_DESCRIC		//'Cod. e-Commerce'
	STR0462																	, ; //X3_DESCSPA
	STR0462																	, ; //X3_DESCENG
	''																		, ; //X3_PICTURE
	'', ; //X3_VALID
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
// Campos Tabela SB5
//
aAdd( aSX3, { ;
	 'SB5'																	, ; //X3_ARQUIVO
	 'D3'																	, ; //X3_ORDEM
	 'B5_ECCOMP'															, ; //X3_CAMPO
	 'N'																	, ; //X3_TIPO
	 10																	, ; //X3_TAMANHO
	 2																		, ; //X3_DECIMAL
	 STR0328															, ; //X3_TITULO //'Comprimento'
	 STR0328															, ; //X3_TITSPA
	 STR0328															, ; //X3_TITENG
	 STR0339												, ; //X3_DESCRIC 'Comprimento em metros'	
	 STR0339												, ; //X3_DESCSPA
	 STR0339											, ; //X3_DESCENG
	 '@E 9,999,999.99'														, ; //X3_PICTURE
	 ''																	, ; //X3_VALID
	 Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	 ''																	, ; //X3_RELACAO
	 ''																	, ; //X3_F3
	 0																		, ; //X3_NIVEL
	 Chr(254) + Chr(192)													, ; //X3_RESERV
	 ''																	, ; //X3_CHECK
	 ''																	, ; //X3_TRIGGER
	 'S'																	, ; //X3_PROPRI
	 'N'																	, ; //X3_BROWSE
	 'A'																	, ; //X3_VISUAL
	 'R'																	, ; //X3_CONTEXT
	 ''																	, ; //X3_OBRIGAT
	 ''																	, ; //X3_VLDUSER
	 ''																	, ; //X3_CBOX
	 ''																	, ; //X3_CBOXSPA
	 ''																	, ; //X3_CBOXENG
	 ''																	, ; //X3_PICTVAR
	 ''																	, ; //X3_WHEN
	 ''																	, ; //X3_INIBRW
	 ''																	, ; //X3_GRPSXG
	 cFolderEC																		, ; //X3_FOLDER
	 ''																	, ; //X3_CONDSQL
	 ''																	, ; //X3_CHKSQL
	 ''																	, ; //X3_IDXSRV
	 'N'																	, ; //X3_ORTOGRA
	 ''																	, ; //X3_TELA
	 ''																	, ; //X3_POSLGT
	 'N'																	, ; //X3_IDXFLD
	 ''																	, ; //X3_AGRUP
	 ''																	} ) //X3_PYME
aAdd( aSX3, { ;
	 'SB5'																	, ; //X3_ARQUIVO
	 'D3'																	, ; //X3_ORDEM
	 'B5_ECLARGU'															, ; //X3_CAMPO
	 'N'																	, ; //X3_TIPO
	 10																	, ; //X3_TAMANHO
	 2																		, ; //X3_DECIMAL
	 STR0329																, ; //X3_TITULO //'Largura'
	 STR0329															, ; //X3_TITSPA
	 STR0329															, ; //X3_TITENG
	 STR0340												, ; //X3_DESCRIC 'Largura em metros'
	 STR0340												, ; //X3_DESCSPA
	 STR0340													, ; //X3_DESCENG
	 '@E 9,999,999.99'														, ; //X3_PICTURE
	 ''																	, ; //X3_VALID
	 Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	 Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	 Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	 ''																	, ; //X3_RELACAO
	 ''																	, ; //X3_F3
	 0																		, ; //X3_NIVEL
	 Chr(254) + Chr(192)													, ; //X3_RESERV
	 ''																	, ; //X3_CHECK
	 ''																	, ; //X3_TRIGGER
	 'S'																	, ; //X3_PROPRI
	 'N'																	, ; //X3_BROWSE
	 'A'																	, ; //X3_VISUAL
	 'R'																	, ; //X3_CONTEXT
	 ''																	, ; //X3_OBRIGAT
	 ''																	, ; //X3_VLDUSER
	 ''																	, ; //X3_CBOX
	 ''																	, ; //X3_CBOXSPA
	 ''																	, ; //X3_CBOXENG
	 ''																	, ; //X3_PICTVAR
	 ''																	, ; //X3_WHEN
	 ''																	, ; //X3_INIBRW
	 ''																	, ; //X3_GRPSXG
	 cFolderEC																		, ; //X3_FOLDER
	''																	, ; //X3_CONDSQL
	 ''																	, ; //X3_CHKSQL
	 ''																	, ; //X3_IDXSRV
	 'N'																	, ; //X3_ORTOGRA
	 ''																	, ; //X3_TELA
	 ''																	, ; //X3_POSLGT
	 'N'																	, ; //X3_IDXFLD
	 ''																	, ; //X3_AGRUP
	 ''																	} ) //X3_PYME
	 
//
// Tabela SLJ
//
//Busca ordem para o campo
// cPosCpo := FSGetOrdSX3("SLJ")
	
DbSelectArea("SX3")
SX3->(DbSetOrder(1))
SX3->(DbSeek("SLJ"))
While SX3->(!Eof()) .AND. SX3->X3_ARQUIVO == "SLJ"
	cOrdem  := SX3->X3_ORDEM
	SX3->(DbSkip())
End
	
// incrementa ordem
cOrdem  := Soma1(cOrdem)
	 
aAdd( aSX3, { ;
	"SLJ"																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	"LJ_TOKEN"																, ; //X3_CAMPO
	"M"																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0388																, ; //X3_TITULO		//"Chave Token"
	STR0388																, ; //X3_TITSPA		//"Chave Token"
	STR0388																, ; //X3_TITENG		//"Chave Token"
	STR0389																, ; //X3_DESCRIC		//"Chave Token CiaShop"
	STR0389																, ; //X3_DESCSPA		//"Chave Token CiaShop"
	STR0389																, ; //X3_DESCENG		//"Chave Token CiaShop"
	""																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

// incrementa ordem
cOrdem  := Soma1(cOrdem)
	 
aAdd( aSX3, { ;
	"SLJ"																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	"LJ_ECFLAG"																, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	1																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0430																, ; //X3_TITULO		//e-commerce
	STR0430													, ; //X3_TITSPA		//""e-commerce"
	STR0430															, ; //X3_TITENG		//"e-commerce"
	STR0431																, ; //X3_DESCRIC		//"e-commerce Status"
	STR0431																, ; //X3_DESCSPA		//"e-commerce Status"
	STR0431																, ; //X3_DESCENG		//"e-commerce Status"
	""																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"A"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	STR0432																		, ; //X3_CBOX "1=Ativo;2=Inativo"
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	'SuperGetMv("MV_LJECOMO",,.F.)'																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

// incrementa ordem
cOrdem  := Soma1(cOrdem)
	 
aAdd( aSX3, { ;
	"SLJ"																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	"LJ_ECDTEX"																, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0433																, ; //X3_TITULO		//"Data Exp"
	STR0433																, ; //X3_TITSPA		//"Data Exp"
	STR0433																, ; //X3_TITENG		//"Data Exp"
	STR0434															, ; //X3_DESCRIC		//"Data de Exportacao"	
	STR0434																, ; //X3_DESCSPA		//"Data de Exportacao"	
	STR0434																, ; //X3_DESCENG		//"Data de Exportacao"	
	""																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"V"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

// incrementa ordem
cOrdem  := Soma1(cOrdem)
	 
aAdd( aSX3, { ;
	"SLJ"																	, ; //X3_ARQUIVO
	cOrdem																	, ; //X3_ORDEM
	"LJ_ECIDFIL"																, ; //X3_CAMPO
	"N"																		, ; //X3_TIPO
	5																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0435																, ; //X3_TITULO		//"Cod Fil EC"
	STR0435																, ; //X3_TITSPA		//"Cod Fil EC"
	STR0435															, ; //X3_TITENG		//"Cod Fil EC"
	STR0436															, ; //X3_DESCRIC		//"Cod Filial e-commerce"	
	STR0436														, ; //X3_DESCSPA		//"Cod Filial e-commerce"	
	STR0436															, ; //X3_DESCENG		//"Cod Filial e-commerce"	
	"99999"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	"V"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME
	
//
// Campos Tabela MH6
//
aAdd( aSX3, { ;
	"MH6"																	, ; //X3_ARQUIVO
	"01"																	, ; //X3_ORDEM
	"MH6_FILIAL"																, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	FWGETTAMFILIAL																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0086																, ; //X3_TITULO	//"Filial"
	STR0087																, ; //X3_TITSPA	//"Sucursal"
	STR0088																, ; //X3_TITENG	//"Branch"
	STR0089																, ; //X3_DESCRIC	//"Filial do Sistema"
	STR0087																, ; //X3_DESCSPA	//"Sucursal"
	STR0090																, ; //X3_DESCENG	//"Branch of the System"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	""																		, ; //X3_VISUAL
	""																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	"033"																	, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	""																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	""																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MH6"																	, ; //X3_ARQUIVO
	"01"																	, ; //X3_ORDEM
	"MH6_NUM"																, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	"Numero"																, ; //X3_TITULO	//"Filial"
	"Numero"																, ; //X3_TITSPA	//"Sucursal"
	"Numero"																, ; //X3_TITENG	//"Branch"
	"Numero do Pedido"														, ; //X3_DESCRIC	//"Filial do Sistema"
	"Numero do Pedido"														, ; //X3_DESCSPA	//"Sucursal"
	"Numero do Pedido"														, ; //X3_DESCENG	//"Branch of the System"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	"S"																		, ; //X3_BROWSE
	"V"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME
	

aAdd( aSX3, { ;
	"MH6"																	, ; //X3_ARQUIVO
	"02"																	, ; //X3_ORDEM
	"MH6_PDECOM"															, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0079																, ; //X3_TITULO		//"Ped E-Com."
	STR0079																, ; //X3_TITSPA		//"Ped E-Com."
	STR0079																, ; //X3_TITENG		//"Ped E-Com."
	STR0080																, ; //X3_DESCRIC		//"Ped E-Commerce"
	STR0080																, ; //X3_DESCSPA		//"Ped E-Commerce"
	STR0080																, ; //X3_DESCENG		//"Ped E-Commerce"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	"S"																		, ; //X3_BROWSE
	"V"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MH6"																	, ; //X3_ARQUIVO
	"03"																	, ; //X3_ORDEM
	"MH6_STATUS"															, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0081																, ; //X3_TITULO		//"Ecom Status"
	STR0081																, ; //X3_TITSPA		//"Ecom Status"
	STR0081																, ; //X3_TITENG		//"Ecom Status"
	STR0082																, ; //X3_DESCRIC		//"E-Commerce Status"
	STR0082																, ; //X3_DESCSPA		//"E-Commerce Status"
	STR0082																, ; //X3_DESCENG		//"E-Commerce Status"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	"S"																		, ; //X3_BROWSE
	"V"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MH6"																	, ; //X3_ARQUIVO
	"04"																	, ; //X3_ORDEM
	"MH6_RASTRE"															, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	40																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0131																, ; //X3_TITULO		//"Rastr."
	STR0131																, ; //X3_TITSPA		//"Rastr."
	STR0131																, ; //X3_TITENG		//"Rastr."
	STR0131																, ; //X3_DESCRIC		//"Rastr."
	STR0131																, ; //X3_DESCSPA		//"Rastr."
	STR0131																, ; //X3_DESCENG		//"Rastr."
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	"S"																		, ; //X3_BROWSE
	"V"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME
	
aAdd( aSX3, { ;
	"MH6"																	, ; //X3_ARQUIVO
	"05"																	, ; //X3_ORDEM
	"MH6_PEDORI"															, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	6																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0382																, ; //X3_TITULO		//"E-com.Ped.Or"
	STR0382																, ; //X3_TITSPA		//"E-com.Ped.Or"
	STR0382																, ; //X3_TITENG		//"E-com.Ped.Or"
	STR0383																, ; //X3_DESCRIC		//"E-commerce Pedido Origem"
	STR0383																, ; //X3_DESCSPA		//"E-commerce Pedido Origem"
	STR0383																, ; //X3_DESCENG		//"E-commerce Pedido Origem"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	"S"																		, ; //X3_BROWSE
	"V"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME
	
aAdd( aSX3, { ;
	"MH6"																	, ; //X3_ARQUIVO
	"06"																	, ; //X3_ORDEM
	"MH6_CANORI"															, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	35																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0384																, ; //X3_TITULO		//"E-Com.Ca.Ori"
	STR0384																, ; //X3_TITSPA		//"E-Com.Ca.Ori"
	STR0384																, ; //X3_TITENG		//"E-Com.Ca.Ori"
	STR0385																, ; //X3_DESCRIC		//"E-Commerce Canal Origem"
	STR0385																, ; //X3_DESCSPA		//"E-Commerce Canal Origem"
	STR0385																, ; //X3_DESCENG		//"E-Commerce Canal Origem"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	"S"																		, ; //X3_BROWSE
	"V"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MH6"																	, ; //X3_ARQUIVO
	"07"																	, ; //X3_ORDEM
	"MH6_HRRAST"															, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0390																, ; //X3_TITULO		//"Hr Rastreio"
	STR0390																, ; //X3_TITSPA		//"Hr Rastreio"
	STR0390																, ; //X3_TITENG		//"Hr Rastreio"
	STR0391																, ; //X3_DESCRIC		//"Hora de Rastreio"
	STR0391																, ; //X3_DESCSPA		//"Hora de Rastreio"
	STR0391																, ; //X3_DESCENG		//"Hora de Rastreio"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	"S"																		, ; //X3_BROWSE
	"V"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MH6"																	, ; //X3_ARQUIVO
	"08"																	, ; //X3_ORDEM
	"MH6_DTRAST"															, ; //X3_CAMPO
	"D"																		, ; //X3_TIPO
	8																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0390																, ; //X3_TITULO		//"Dt Rastreio"
	STR0390																, ; //X3_TITSPA		//"Dt Rastreio"
	STR0390																, ; //X3_TITENG		//"Dt Rastreio"
	STR0391																, ; //X3_DESCRIC		//"Dt de Rastreio"
	STR0391																, ; //X3_DESCSPA		//"Dt de Rastreio"
	STR0391																, ; //X3_DESCENG		//"Dt de Rastreio"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	"S"																		, ; //X3_BROWSE
	"V"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME
	
	//
// Campos Tabela MH8
//
aAdd( aSX3, { ;
	"MH8"																	, ; //X3_ARQUIVO
	"01"																	, ; //X3_ORDEM
	"MH8_FILIAL"																, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	FWGETTAMFILIAL																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0086																, ; //X3_TITULO	//"Filial"
	STR0087																, ; //X3_TITSPA	//"Sucursal"
	STR0088																, ; //X3_TITENG	//"Branch"
	STR0089																, ; //X3_DESCRIC	//"Filial do Sistema"
	STR0087																, ; //X3_DESCSPA	//"Sucursal"
	STR0090																, ; //X3_DESCENG	//"Branch of the System"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	1																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	'N'																		, ; //X3_BROWSE
	""																		, ; //X3_VISUAL
	""																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	"033"																	, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	""																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	""																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MH8"																	, ; //X3_ARQUIVO
	"02"																	, ; //X3_ORDEM
	"MH8_SEQ"																, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0092																, ; //X3_TITULO		//"Sequencia"
	STR0092																, ; //X3_TITSPA		//"Sequencia"
	STR0092																, ; //X3_TITENG		//"Sequencia"
	STR0092																, ; //X3_DESCRIC		//"Sequencia"
	STR0092																, ; //X3_DESCSPA		//"Sequencia"
	STR0092																, ; //X3_DESCENG		//"Sequencia"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	"S"																		, ; //X3_BROWSE
	"V"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME
	
aAdd( aSX3, { ;
	"MH8"																	, ; //X3_ARQUIVO
	"03"																	, ; //X3_ORDEM
	"MH8_NUM"																, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0129																, ; //X3_TITULO		//"Pedido"
	STR0129																, ; //X3_TITSPA		//"Pedido"
	STR0129																, ; //X3_TITENG		//"Pedido"
	STR0129																, ; //X3_DESCRIC		//"Pedido"
	STR0129																, ; //X3_DESCSPA		//"Pedido"
	STR0129																, ; //X3_DESCENG		//"Pedido"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	"S"																		, ; //X3_BROWSE
	"V"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MH8"																	, ; //X3_ARQUIVO
	"04"																	, ; //X3_ORDEM
	"MH8_PEDECO"																, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0079																, ; //X3_TITULO		//"Ped E-Com."
	STR0079																, ; //X3_TITSPA		//"Ped E-Com."
	STR0079																, ; //X3_TITENG		//"Ped E-Com."
	STR0080																, ; //X3_DESCRIC		//"Ped E-Commerce"
	STR0080																, ; //X3_DESCSPA		//"Ped E-Commerce"
	STR0080																, ; //X3_DESCENG		//"Ped E-Commerce"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	"S"																		, ; //X3_BROWSE
	"V"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MH8"																	, ; //X3_ARQUIVO
	"05"																	, ; //X3_ORDEM
	"MH8_DOCPED"																, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0394																, ; //X3_TITULO		//"Ped E-Com."
	STR0394																, ; //X3_TITSPA		//"Ped E-Com."
	STR0394																, ; //X3_TITENG		//"Ped E-Com."
	STR0394																, ; //X3_DESCRIC		//"Ped E-Commerce"
	STR0394																, ; //X3_DESCSPA		//"Ped E-Commerce"
	STR0394																, ; //X3_DESCENG		//"Ped E-Commerce"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	"S"																		, ; //X3_BROWSE
	"V"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MH8"																	, ; //X3_ARQUIVO
	"06"																	, ; //X3_ORDEM
	"MH8_SERPED"																, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	3																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0395																, ; //X3_TITULO		//"Serie NF"
	STR0395																, ; //X3_TITSPA		//"Serie NF"
	STR0395																, ; //X3_TITENG		//"Serie NF"
	STR0395																, ; //X3_DESCRIC		//"Serie NF"
	STR0395																, ; //X3_DESCSPA		//"Serie NF"
	STR0395																, ; //X3_DESCENG		//"Serie NF"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	"S"																		, ; //X3_BROWSE
	"V"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MH8"																	, ; //X3_ARQUIVO
	"07"																	, ; //X3_ORDEM
	"MH8_ORCAME"																, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	10																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0396																, ; //X3_TITULO		//"Nr Orcamento"
	STR0396																, ; //X3_TITSPA		//"Nr Orcamento"
	STR0396																, ; //X3_TITENG		//"Nr Orcamento"
	STR0396																, ; //X3_DESCRIC		//"Nr Orcamento"
	STR0396																, ; //X3_DESCSPA		//"Nr Orcamento"
	STR0396																, ; //X3_DESCENG		//"Nr Orcamento"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	"S"																		, ; //X3_BROWSE
	"V"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MH8"																	, ; //X3_ARQUIVO
	"08"																	, ; //X3_ORDEM
	"MH8_PRODUT"																, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	15																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0119																, ; //X3_TITULO		//"Produto"
	STR0119																, ; //X3_TITSPA		//"Produto"
	STR0119																, ; //X3_TITENG		//"Produto"
	STR0119																, ; //X3_DESCRIC		//"Produto"
	STR0119																, ; //X3_DESCSPA		//"Produto"
	STR0119																, ; //X3_DESCENG		//"Produto"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	"S"																		, ; //X3_BROWSE
	"V"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MH8"																	, ; //X3_ARQUIVO
	"09"																	, ; //X3_ORDEM
	"MH8_STAPRO"																, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0130																, ; //X3_TITULO		//"Status"
	STR0130																, ; //X3_TITSPA		//"Status"
	STR0130																, ; //X3_TITENG		//"Status"
	STR0130																, ; //X3_DESCRIC		//"Status"
	STR0130																, ; //X3_DESCSPA		//"Status"
	STR0130																, ; //X3_DESCENG		//"Status"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	"S"																		, ; //X3_BROWSE
	"V"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MH8"																	, ; //X3_ARQUIVO
	"10"																	, ; //X3_ORDEM
	"MH8_STACIA"															, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0397																, ; //X3_TITULO		//"Stat CiaShop"
	STR0397																, ; //X3_TITSPA		//"Stat CiaShop"
	STR0397																, ; //X3_TITENG		//"Stat CiaShop"
	STR0397																, ; //X3_DESCRIC		//"Stat CiaShop"
	STR0397																, ; //X3_DESCSPA		//"Stat CiaShop"
	STR0397																, ; //X3_DESCENG		//"Stat CiaShop"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	"S"																		, ; //X3_BROWSE
	"V"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MH8"																	, ; //X3_ARQUIVO
	"11"																	, ; //X3_ORDEM
	"MH8_MOTIVO"															, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	2																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0398																, ; //X3_TITULO		//"Mot.Err.Suce"
	STR0398																, ; //X3_TITSPA		//"Mot.Err.Suce"
	STR0398																, ; //X3_TITENG		//"Mot.Err.Suce"
	STR0398																, ; //X3_DESCRIC		//"Mot.Err.Suce"
	STR0398																, ; //X3_DESCSPA		//"Mot.Err.Suce"
	STR0398																, ; //X3_DESCENG		//"Mot.Err.Suce"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	"S"																		, ; //X3_BROWSE
	"V"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

aAdd( aSX3, { ;
	"MH8"																	, ; //X3_ARQUIVO
	"12"																	, ; //X3_ORDEM
	"MH8_DESMOT"															, ; //X3_CAMPO
	"C"																		, ; //X3_TIPO
	100																		, ; //X3_TAMANHO
	0																		, ; //X3_DECIMAL
	STR0399																, ; //X3_TITULO		//"Mot.Err.Suce"
	STR0399																, ; //X3_TITSPA		//"Mot.Err.Suce"
	STR0399																, ; //X3_TITENG		//"Mot.Err.Suce"
	STR0399																, ; //X3_DESCRIC		//"Mot.Err.Suce"
	STR0399																, ; //X3_DESCSPA		//"Mot.Err.Suce"
	STR0399																, ; //X3_DESCENG		//"Mot.Err.Suce"
	"@!"																	, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	"S"																		, ; //X3_BROWSE
	"V"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

//SL2/SLR


aAdd( aSX3, { ;
	"SLR"																	, ; //X3_ARQUIVO
	"ZZ"																	, ; //X3_ORDEM
	"LR_ECVALOR"															, ; //X3_CAMPO
	"N"																		, ; //X3_TIPO
	12																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	STR0455																    , ; //X3_TITULO		//"EC Vlr Item"
	STR0455																    , ; //X3_TITSPA		//"EC Vlr Item"
	STR0455															        , ; //X3_TITENG		//"EC Vlr Item"
	STR0456																    , ; //X3_DESCRIC	//"Vlr Item Venda e-commerce"
	STR0456																    , ; //X3_DESCSPA	//"Vlr Item Venda e-commerce"
	STR0456																	, ; //X3_DESCENG	//"Vlr Item Venda e-commerce"
	"@E 999,999,999.99"														, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	"N"																		, ; //X3_BROWSE
	"V"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME

//SL2
aAdd( aSX3, { ;
	"SL2"																	, ; //X3_ARQUIVO
	"ZZ"																	, ; //X3_ORDEM
	"L2_ECVALOR"															, ; //X3_CAMPO
	"N"																		, ; //X3_TIPO
	12																		, ; //X3_TAMANHO
	2																		, ; //X3_DECIMAL
	STR0455																    , ; //X3_TITULO		//"EC Vlr Item"
	STR0455																    , ; //X3_TITSPA		//"EC Vlr Item"
	STR0455															        , ; //X3_TITENG		//"EC Vlr Item"
	STR0456																    , ; //X3_DESCRIC	//"Vlr Item Venda e-commerce"
	STR0456																    , ; //X3_DESCSPA	//"Vlr Item Venda e-commerce"
	STR0456																	, ; //X3_DESCENG	//"Vlr Item Venda e-commerce"
	"@E 999,999,999.99"														, ; //X3_PICTURE
	""																		, ; //X3_VALID
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
	Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)					, ; //X3_USADO
	""																		, ; //X3_RELACAO
	""																		, ; //X3_F3
	0																		, ; //X3_NIVEL
	Chr(254) + Chr(192)														, ; //X3_RESERV
	""																		, ; //X3_CHECK
	""																		, ; //X3_TRIGGER
	"S"																		, ; //X3_PROPRI
	"N"																		, ; //X3_BROWSE
	"V"																		, ; //X3_VISUAL
	"R"																		, ; //X3_CONTEXT
	""																		, ; //X3_OBRIGAT
	""																		, ; //X3_VLDUSER
	""																		, ; //X3_CBOX
	""																		, ; //X3_CBOXSPA
	""																		, ; //X3_CBOXENG
	""																		, ; //X3_PICTVAR
	""																		, ; //X3_WHEN
	""																		, ; //X3_INIBRW
	""																		, ; //X3_GRPSXG
	""																		, ; //X3_FOLDER
	""																		, ; //X3_CONDSQL
	""																		, ; //X3_CHKSQL
	""																		, ; //X3_IDXSRV
	'N'																		, ; //X3_ORTOGRA
	""																		, ; //X3_TELA
	""																		, ; //X3_POSLGT
	'N'																		, ; //X3_IDXFLD
	""																		, ; //X3_AGRUP
	""																		} ) //X3_PYME
	
//
// Atualizando dicionário
//
nPosArq := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_ARQUIVO" } )
nPosOrd := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_ORDEM"   } )
nPosCpo := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_CAMPO"   } )
nPosTam := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_TAMANHO" } )
nPosSXG := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_GRPSXG"  } )
nPosVld := aScan( aEstrut, { |x| AllTrim( x[1] ) == "X3_VALID"   } )
nPosTitle := aScan(aEstrut, { |e| e[1] == "X3_DESCRIC"})
nPosTitlSP := aScan(aEstrut, { |e| e[1] == "X3_DESCSPA"})
nPosTitlEn := aScan(aEstrut, { |e| e[1] == "X3_DESCENG"})
nPosTit := aScan(aEstrut, { |e| e[1] == "X3_TITULO"})


aSort( aSX3,,, { |x,y| x[nPosArq]+x[nPosOrd]+x[nPosCpo] < y[nPosArq]+y[nPosOrd]+y[nPosCpo] } )

 
//Ajusta a Descricao, baseado no título
aEval( aSX3, { |e| IIF(Empty(e[nPosTitle]),( e[nPosTitle]:= e[nPosTit], e[nPosTitlSP]:= e[nPosTit] , e[nPosTitlEn]:= e[nPosTit]), )})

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
				AutoGrLog( STR0148 + aSX3[nI][nPosCpo] + STR0149 + ; //"O tamanho do campo "###" NÃO atualizado e foi mantido em ["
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
			
			If ( SX3->X3_ARQUIVO == cAliasAtu )
				cSeqAtu := SX3->X3_ORDEM
			Else
				SX3->(dbSkip( -1 ))	
				cSeqAtu := SX3->X3_ORDEM
			EndIf
			
		EndIf

		If	cSeqAtu <> "ZZ"
			nSeqAtu := Val( RetAsc( cSeqAtu, 3, .F. ) )
			nSeqAtu++ 
			cSeqAtu := RetAsc( Str( nSeqAtu ), 2, .T. )
		Endif
		
		aSX3[nI][nPosOrd] := cSeqAtu

		RecLock( "SX3", .T. )
		For nJ := 1 To Len( aSX3[nI] )
			If aEstrut[nJ][2] > 0
				SX3->( FieldPut( FieldPos( aEstrut[nJ][1] ), aSX3[nI][nJ] ) )

			EndIf
		Next nJ

		dbCommit()
		MsUnLock()

		AutoGrLog( STR0150 + aSX3[nI][nPosCpo] ) //"Criado campo "

	ElseIf SX3->(Found()) .AND.  RTrim(SX3->X3_CAMPO) $  "A4_ECSERVI|MGT_METENT|MGU_METENT"
		RecLock( "SX3", .F. )
		If aSX3[nI][nPosTam] > SX3->X3_TAMANHO			
			SX3->X3_TAMANHO := aSX3[nI][nPosTam]
			AutoGrLog( STR0459 + aSX3[nI][nPosCpo] )  //"Atualizado o TAMANHO do campo "
		EndIf
		If RTrim(SX3->X3_CAMPO) == "A4_ECSERVI"  .AND. !Empty(SX3->X3_VALID)
			SX3->X3_VALID := 'If(!Empty(M->A4_ECSERVI), (M->A4_ECSERVI:=StrZero(Val(M->A4_ECSERVI),TamSx3("A4_ECSERVI")[1]),.T.), .T.)'
			AutoGrLog( STR0460 + aSX3[nI][nPosCpo] ) //"Atualizado o VALID do campo "
		EndIf
		SX3->(dbCommit())
		SX3->(MsUnLock())
		
	
	EndIf

	oProcess:IncRegua2( STR0151 ) //"Atualizando Campos de Tabelas (SX3)..."

Next nI

AutoGrLog( CRLF + STR0064 + " SX3" + CRLF + Replicate( "-", 128 ) + CRLF ) //"Final da Atualização"

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSIX
Função de processamento da gravação do SIX - Indices

@author TOTVS Protheus
@since  10/10/2014
@obs    Gerado por EXPORDIC - V.4.22.10.7 EFS / Upd. V.4.19.12 EFS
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

AutoGrLog( STR0049 + " SIX" + CRLF ) //"Ínicio da Atualização"

aEstrut := { "INDICE" , "ORDEM" , "CHAVE", "DESCRICAO", "DESCSPA"  , ;
             "DESCENG", "PROPRI", "F3"   , "NICKNAME" , "SHOWPESQ" }

//
// Tabela MGM
//
aAdd( aSIX, { ;
	"MGM"																	, ; //INDICE
	"1"																		, ; //ORDEM
	"MGM_FILIAL+MGM_SERVIC+MGM_SEQ"											, ; //CHAVE
	STR0152														, ; //DESCRICAO //"Servico+Sequencia"
	STR0152														, ; //DESCSPA
	STR0152														, ; //DESCENG
	"S"																		, ; //PROPRI
	""																		, ; //F3
	""																		, ; //NICKNAME
	"S"																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	"MGM"																	, ; //INDICE
	"2"																		, ; //ORDEM
	"MGM_FILIAL+MGM_SEQ"														, ; //CHAVE
	STR0092																, ; //DESCRICAO //"Sequencia"
	STR0092																, ; //DESCSPA
	STR0092																, ; //DESCENG
	"S"																		, ; //PROPRI
	""																		, ; //F3
	""																		, ; //NICKNAME
	"S"																		} ) //SHOWPESQ

//
// Tabela MGN
//
aAdd( aSIX, { ;
	"MGN"																	, ; //INDICE
	"1"																		, ; //ORDEM
	"MGN_FILIAL+MGN_SEQ+MGN_CODIGO"											, ; //CHAVE
	STR0153														, ; //DESCRICAO //"Sequencia+Codigo"
	STR0153														, ; //DESCSPA
	STR0153														, ; //DESCENG
	"S"																		, ; //PROPRI
	""																		, ; //F3
	""																		, ; //NICKNAME
	"S"																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	"MGN"																	, ; //INDICE
	"2"																		, ; //ORDEM
	"MGN_FILIAL+MGN_CODIGO+MGN_SEQ"											, ; //CHAVE
	STR0154														, ; //DESCRICAO //"Codigo+Sequencia"
	STR0154														, ; //DESCSPA
	STR0154														, ; //DESCENG
	"S"																		, ; //PROPRI
	""																		, ; //F3
	""																		, ; //NICKNAME
	"S"																		} ) //SHOWPESQ

//
// Tabela MGO
//
aAdd( aSIX, { ;
	"MGO"																	, ; //INDICE
	"1"																		, ; //ORDEM
	"MGO_FILIAL+MGO_SEQ+MGO_CODIGO"											, ; //CHAVE
	STR0153														, ; //DESCRICAO //"Sequencia+Codigo"
	STR0153														, ; //DESCSPA
	STR0153														, ; //DESCENG
	"S"																		, ; //PROPRI
	""																		, ; //F3
	""																		, ; //NICKNAME
	"S"																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	"MGO"																	, ; //INDICE
	"2"																		, ; //ORDEM
	"MGO_FILIAL+MGO_CODIGO+MGO_SEQ"											, ; //CHAVE
	STR0154														, ; //DESCRICAO //"Codigo+Sequencia"
	STR0154														, ; //DESCSPA
	STR0154														, ; //DESCENG
	"S"																		, ; //PROPRI
	""																		, ; //F3
	""																		, ; //NICKNAME
	"S"																		} ) //SHOWPESQ

//
// Tabela MGP
//
aAdd( aSIX, { ;
	"MGP"																	, ; //INDICE
	"1"																		, ; //ORDEM
	"MGP_FILIAL+MGP_SEQ+MGP_PRODUT"											, ; //CHAVE
	STR0155														, ; //DESCRICAO //"Sequencia+Produto"
	STR0155														, ; //DESCSPA
	STR0155														, ; //DESCENG
	"S"																		, ; //PROPRI
	""																		, ; //F3
	""																		, ; //NICKNAME
	"S"																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	"MGP"																	, ; //INDICE
	"2"																		, ; //ORDEM
	"MGP_FILIAL+MGP_PRODUT+MGP_SEQ"											, ; //CHAVE
	STR0156														, ; //DESCRICAO //"Produto+Sequencia"
	STR0156														, ; //DESCSPA
	STR0156														, ; //DESCENG
	"S"																		, ; //PROPRI
	""																		, ; //F3
	""																		, ; //NICKNAME
	"S"																		} ) //SHOWPESQ

//
// Tabela MGQ
//
aAdd( aSIX, { ;
	"MGQ"																	, ; //INDICE
	"1"																		, ; //ORDEM
	"MGQ_FILIAL+MGQ_SEQ+MGQ_PRODUT"											, ; //CHAVE
	STR0155														, ; //DESCRICAO //"Sequencia+Produto"
	STR0155														, ; //DESCSPA
	STR0155														, ; //DESCENG
	"S"																		, ; //PROPRI
	""																		, ; //F3
	""																		, ; //NICKNAME
	"S"																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	"MGQ"																	, ; //INDICE
	"2"																		, ; //ORDEM
	"MGQ_FILIAL+MGQ_PRODUT+MGQ_SEQ"											, ; //CHAVE
	STR0156														, ; //DESCRICAO //"Produto+Sequencia"
	STR0156															, ; //DESCSPA
	STR0156														, ; //DESCENG //"Produto+Sequencia"
	"S"																		, ; //PROPRI
	""																		, ; //F3
	""																		, ; //NICKNAME
	"S"																		} ) //SHOWPESQ

//
// Tabela MGR
//
aAdd( aSIX, { ;
	"MGR"																	, ; //INDICE //"MGR"
	"1"																		, ; //ORDEM
	"MGR_FILIAL+MGR_SEQ+MGR_PRODUT"											, ; //CHAVE
	STR0155														, ; //DESCRICAO //"Sequencia+Produto"
	STR0155															, ; //DESCSPA
	STR0155															, ; //DESCENG
	"S"																		, ; //PROPRI
	""																		, ; //F3
	""																		, ; //NICKNAME
	"S"																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	"MGR"																	, ; //INDICE
	"2"																		, ; //ORDEM
	"MGR_FILIAL+MGR_PRODUT+MGR_SEQ"											, ; //CHAVE
	STR0156														, ; //DESCRICAO //"Produto+Sequencia"
	STR0156															, ; //DESCSPA
	STR0156															, ; //DESCENG
	"S"																		, ; //PROPRI
	""																		, ; //F3
	""																		, ; //NICKNAME
	"S"																		} ) //SHOWPESQ

//
// Tabela MGS
//
aAdd( aSIX, { ;
	"MGS"																	, ; //INDICE
	"1"																		, ; //ORDEM
	"MGS_FILIAL+MGS_SEQ+MGS_CLIENT"											, ; //CHAVE
	STR0158														, ; //DESCRICAO //"Sequencia+Cliente"
	STR0158															, ; //DESCSPA
	STR0158															, ; //DESCENG
	"S"																		, ; //PROPRI
	""																		, ; //F3
	""																		, ; //NICKNAME
	"S"																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	"MGS"																	, ; //INDICE
	"2"																		, ; //ORDEM
	"MGS_FILIAL+MGS_CLIENT+MGS_SEQ"											, ; //CHAVE
	STR0159														, ; //DESCRICAO //"Cliente+Sequencia"
	STR0159															, ; //DESCSPA
	STR0159															, ; //DESCENG
	"S"																		, ; //PROPRI
	""																		, ; //F3
	""																		, ; //NICKNAME
	"S"																		} ) //SHOWPESQ

//
// Tabela MGT
//
aAdd( aSIX, { ;
	"MGT"																	, ; //INDICE
	"1"																		, ; //ORDEM
	"MGT_FILIAL+MGT_SEQ+MGT_PEDIDO"											, ; //CHAVE
	STR0160														, ; //DESCRICAO //"Sequencia+Pedido"
	STR0160														, ; //DESCSPA
	STR0160														, ; //DESCENG
	"S"																		, ; //PROPRI
	""																		, ; //F3
	""																		, ; //NICKNAME
	"S"																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	"MGT"																	, ; //INDICE
	"2"																		, ; //ORDEM
	"MGT_FILIAL+MGT_PEDIDO+MGT_SEQ"											, ; //CHAVE
	STR0161														, ; //DESCRICAO //"Pedido+Sequencia"
	STR0161														, ; //DESCSPA
	STR0161														, ; //DESCENG
	"S"																		, ; //PROPRI
	""																		, ; //F3
	""																		, ; //NICKNAME
	"S"																		} ) //SHOWPESQ

//
// Tabela MGU
//
aAdd( aSIX, { ;
	"MGU"																	, ; //INDICE
	"1"																		, ; //ORDEM
	"MGU_FILIAL+MGU_SEQ+MGU_PEDECO"											, ; //CHAVE
	STR0162												, ; //DESCRICAO //"Sequencia+N.Ped.E-Comm"
	STR0162												, ; //DESCSPA
	STR0162												, ; //DESCENG
	"S"																		, ; //PROPRI
	""																		, ; //F3
	""																		, ; //NICKNAME
	"S"																		} ) //SHOWPESQ

aAdd( aSIX, { ;
	"MGU"																	, ; //INDICE
	"2"																		, ; //ORDEM
	"MGU_FILIAL+MGU_PEDECO+MGU_SEQ"											, ; //CHAVE
	STR0163												, ; //DESCRICAO //"N.Ped.E-Comm+Sequencia"
	STR0163													, ; //DESCSPA
	STR0163													, ; //DESCENG
	"S"																		, ; //PROPRI
	""																		, ; //F3
	""																		, ; //NICKNAME
	"S"																		} ) //SHOWPESQ

//
// Tabela MGT
//
aAdd( aSIX, { ;
	"MGV"																	, ; //INDICE
	"1"																		, ; //ORDEM
	"MGV_FILIAL+MGV_METODO+STR(MGV_PARCEL)"													, ; //CHAVE
	STR0142															, ; //DESCRICAO //"Metodo Pgto"
	STR0142															, ; //DESCSPA
	STR0142															, ; //DESCENG
	"S"																		, ; //PROPRI
	""																		, ; //F3
	""																		, ; //NICKNAME
	"S"																		} ) //SHOWPESQ
	
aAdd( aSIX, { ;
	"MGV"																	, ; //INDICE
	"2"																		, ; //ORDEM
	"MGV_FILIAL+MGV_CONDPG"													, ; //CHAVE
	STR0164															, ; //DESCRICAO //"Condicao"
	STR0164																, ; //DESCSPA
	STR0164																, ; //DESCENG
	"S"																		, ; //PROPRI
	""																		, ; //F3
	""																		, ; //NICKNAME
	"S"	} ) 

aAdd( aSIX, { ;
	"MH6"																	, ; //INDICE
	"1"																		, ; //ORDEM
	"MH6_FILIAL+MH6_PDECOM"													, ; //CHAVE
	STR0400															, ; //DESCRICAO //"Filial+Ped E-Com."
	STR0400																, ; //DESCSPA
	STR0400																, ; //DESCENG
	"S"																		, ; //PROPRI
	""																		, ; //F3
	""																		, ; //NICKNAME
	"S"	} ) 

aAdd( aSIX, { ;
	"MH6"																	, ; //INDICE
	"2"																		, ; //ORDEM
	"MH6_FILIAL+MH6_PEDORI"													, ; //CHAVE
	STR0402															, ; //DESCRICAO //"Filial+Ped E-Com."
	STR0402																, ; //DESCSPA
	STR0402																, ; //DESCENG
	"S"																		, ; //PROPRI
	""																		, ; //F3
	""																		, ; //NICKNAME
	"S"	} ) 

aAdd( aSIX, { ;
	"MH8"																	, ; //INDICE
	"1"																		, ; //ORDEM
	"MH8_FILIAL+MH8_SEQ"													, ; //CHAVE
	STR0401															, ; //DESCRICAO //"Filial+Ped E-Com."
	STR0401																, ; //DESCSPA
	STR0401																, ; //DESCENG
	"S"																		, ; //PROPRI
	""																		, ; //F3
	""																		, ; //NICKNAME
	"S"	} ) 
	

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
		AutoGrLog( STR0165 + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] ) //"Índice criado "
	Else
		lAlt := .T.
		aAdd( aArqUpd, aSIX[nI][1] )
		If !StrTran( Upper( AllTrim( CHAVE )       ), " ", "" ) == ;
		    StrTran( Upper( AllTrim( aSIX[nI][3] ) ), " ", "" )
			AutoGrLog( STR0166 + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] ) //"Chave do índice alterado "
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

	oProcess:IncRegua2( STR0167 ) //"Atualizando índices..."

Next nI

AutoGrLog( CRLF + STR0064 + " SIX" + CRLF + Replicate( "-", 128 ) + CRLF ) //"Final da Atualização"

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX6
Função de processamento da gravação do SX6 - Parâmetros

@author TOTVS Protheus
@since  10/10/2014
@obs    Gerado por EXPORDIC - V.4.22.10.7 EFS / Upd. V.4.19.12 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX6()
Local	aEstrut	:= {}
Local	aSX6		:= {}
Local	cAlias		:= ""
Local	cMsg		:= ""
Local	lContinua	:= .T.
Local	lReclock	:= .T.
Local	lTodosNao	:= .F.
Local	lTodosSim	:= .F.
Local	nI			:= 0
Local	nJ			:= 0
Local	nOpcA		:= 0
Local	nTamFil	:= Len( SX6->X6_FIL )
Local	nTamVar	:= Len( SX6->X6_VAR )

AutoGrLog( STR0049 + " SX6" + CRLF ) //"Ínicio da Atualização"

aEstrut := { "X6_FIL"    , "X6_VAR"    , "X6_TIPO"   , "X6_DESCRIC", "X6_DSCSPA" , "X6_DSCENG" , "X6_DESC1"  , ;
             "X6_DSCSPA1", "X6_DSCENG1", "X6_DESC2"  , "X6_DSCSPA2", "X6_DSCENG2", "X6_CONTEUD", "X6_CONTSPA", ;
             "X6_CONTENG", "X6_PROPRI" , "X6_VALID"  , "X6_INIT"   , "X6_DEFPOR" , "X6_DEFSPA" , "X6_DEFENG" , ;
             "X6_PYME"   }

aAdd( aSX6, { ;
	"  "																	, ; //X6_FIL
	"MV_LJECOMH"																, ; //X6_VAR
	"C"																		, ; //X6_TIPO
	STR0168																, ; //X6_DESCRIC		//"Usuário WebService CiaShop"
	STR0168																, ; //X6_DSCSPA		//"Usuário WebService CiaShop"	
	STR0168																, ; //X6_DSCENG		//"Usuário WebService CiaShop"
	""																		, ; //X6_DESC1
	""																		, ; //X6_DSCSPA1
	""																		, ; //X6_DSCENG1
	""																		, ; //X6_DESC2
	""																		, ; //X6_DSCSPA2
	""																		, ; //X6_DSCENG2
	"ECOMMERCE"																	, ; //X6_CONTEUD
	"ECOMMERCE"																	, ; //X6_CONTSPA
	"ECOMMERCE"																	, ; //X6_CONTENG
	"S"																		, ; //X6_PROPRI
	""																		, ; //X6_VALID
	""																		, ; //X6_INIT
	"ECOMMERCE"																	, ; //X6_DEFPOR
	"ECOMMERCE"																	, ; //X6_DEFSPA
	"ECOMMERCE"																	, ; //X6_DEFENG
	"S"																		} ) //X6_PYME

aAdd( aSX6, { ;
	"  "																	, ; //X6_FIL
	"MV_LJECOMI"																, ; //X6_VAR
	"C"																		, ; //X6_TIPO
	STR0169																, ; //X6_DESCRIC		//"Senha WebService CiaShop"
	STR0169																, ; //X6_DSCSPA		//"Senha WebService CiaShop"
	STR0169																, ; //X6_DSCENG		//"Senha WebService CiaShop"
	""																		, ; //X6_DESC1
	""																		, ; //X6_DSCSPA1
	""																		, ; //X6_DSCENG1
	""																		, ; //X6_DESC2
	""																		, ; //X6_DSCSPA2
	""																		, ; //X6_DSCENG2
	"ECOMMERCE"																	, ; //X6_CONTEUD
	"ECOMMERCE"																	, ; //X6_CONTSPA
	"ECOMMERCE"																	, ; //X6_CONTENG
	"S"																		, ; //X6_PROPRI
	""																		, ; //X6_VALID
	""																		, ; //X6_INIT
	"ECOMMERCE"																	, ; //X6_DEFPOR
	"ECOMMERCE"																	, ; //X6_DEFSPA
	"ECOMMERCE"																	, ; //X6_DEFENG
	"S"																		} ) //X6_PYME
	
aAdd( aSX6, { ;
	"  "																	, ; //X6_FIL
	"MV_LJECOMK"																, ; //X6_VAR
	"C"																		, ; //X6_TIPO
	STR0170																, ; //X6_DESCRIC		//"URL WebService CiaShop"
	STR0170																, ; //X6_DSCSPA		//"URL WebService CiaShop"
	STR0170																, ; //X6_DSCENG		//"URL WebService CiaShop"
	""																		, ; //X6_DESC1
	""																		, ; //X6_DSCSPA1
	""																		, ; //X6_DSCENG1
	""																		, ; //X6_DESC2
	""																		, ; //X6_DSCSPA2
	""																		, ; //X6_DSCENG2
	"https://www.url.com.br/url/ws/"																	, ; //X6_CONTEUD
	"https://www.url.com.br/url/ws/"																	, ; //X6_CONTSPA
	"https://www.url.com.br/url/ws/"																	, ; //X6_CONTENG
	"S"																		, ; //X6_PROPRI
	""																		, ; //X6_VALID
	""																		, ; //X6_INIT
	"https://www.url.com.br/url/ws/"																	, ; //X6_DEFPOR
	"https://www.url.com.br/url/ws/"																	, ; //X6_DEFSPA
	"https://www.url.com.br/url/ws/"																	, ; //X6_DEFENG
	"S"																		} ) //X6_PYME

aAdd( aSX6, { ;
	"  "																	, ; //X6_FIL
	"MV_LJECOMQ"																, ; //X6_VAR
	"C"																		, ; //X6_TIPO
	STR0171																, ; //X6_DESCRIC		//"Tabela de Preço Padrão"
	STR0171																, ; //X6_DSCSPA		//"Tabela de Preço Padrão"
	STR0171																, ; //X6_DSCENG		//"Tabela de Preço Padrão"
	""																		, ; //X6_DESC1
	""																		, ; //X6_DSCSPA1
	""																		, ; //X6_DSCENG1
	""																		, ; //X6_DESC2
	""																		, ; //X6_DSCSPA2
	""																		, ; //X6_DSCENG2
	"001"																	, ; //X6_CONTEUD
	"001"																	, ; //X6_CONTSPA
	"001"																	, ; //X6_CONTENG
	"S"																		, ; //X6_PROPRI
	""																		, ; //X6_VALID
	""																		, ; //X6_INIT
	"001"																	, ; //X6_DEFPOR
	"001"																	, ; //X6_DEFSPA
	"001"																	, ; //X6_DEFENG
	"S"																		} ) //X6_PYME
	
aAdd( aSX6, { ;
	"  "																	, ; //X6_FIL
	"MV_LJECOML"																, ; //X6_VAR
	"C"																		, ; //X6_TIPO
	STR0172																, ; //X6_DESCRIC		//"Tabela de Preço Promocao"
	STR0172																, ; //X6_DSCSPA		//"Tabela de Preço Promocao"
	STR0172																, ; //X6_DSCENG		//"Tabela de Preço Promocao"
	""																		, ; //X6_DESC1
	""																		, ; //X6_DSCSPA1
	""																		, ; //X6_DSCENG1
	""																		, ; //X6_DESC2
	""																		, ; //X6_DSCSPA2
	""																		, ; //X6_DSCENG2
	""																	, ; //X6_CONTEUD
	""																	, ; //X6_CONTSPA
	""																	, ; //X6_CONTENG
	"S"																		, ; //X6_PROPRI
	""																		, ; //X6_VALID
	""																		, ; //X6_INIT
	""																	, ; //X6_DEFPOR
	""																	, ; //X6_DEFSPA
	""																	, ; //X6_DEFENG
	"S"																		} ) //X6_PYME
	
aAdd( aSX6, { ;
	"  "																	, ; //X6_FIL
	"MV_LJECOMO"																, ; //X6_VAR
	"L"																		, ; //X6_TIPO
	STR0173																, ; //X6_DESCRIC //"E-Commerce CiaShop"
	STR0173																, ; //X6_DSCSPA	//"E-Commerce CiaShop"
	STR0173																, ; //X6_DSCENG	//"E-Commerce CiaShop"
	""																		, ; //X6_DESC1
	""																		, ; //X6_DSCSPA1
	""																		, ; //X6_DSCENG1
	""																		, ; //X6_DESC2
	""																		, ; //X6_DSCSPA2
	""																		, ; //X6_DSCENG2
	".F."																	, ; //X6_CONTEUD
	".F."																	, ; //X6_CONTSPA
	".F."																	, ; //X6_CONTENG
	"S"																		, ; //X6_PROPRI
	""																		, ; //X6_VALID
	""																		, ; //X6_INIT
	".F."																	, ; //X6_DEFPOR
	".F."																	, ; //X6_DEFSPA
	".F."																	, ; //X6_DEFENG
	"S"																		} ) //X6_PYME



aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_LJATIPI'															, ; //X6_VAR
	'L'																		, ; //X6_TIPO
	STR0338				, ; //X6_DESCRIC "Define se a diferenca do IPI embutido pelo calcula"	
	STR0338																		, ; //X6_DSCSPA
	STR0338																		, ; //X6_DSCENG
	STR0341						, ; //X6_DESC1
	STR0341																		, ; //X6_DSCSPA1
	STR0341																		, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'.F.'																		, ; //X6_CONTEUD
	''																		, ; //X6_CONTSPA
	''																		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	''																		, ; //X6_VALID
	''																		, ; //X6_INIT
	''																		, ; //X6_DEFPOR
	''																		, ; //X6_DEFSPA
	''																		, ; //X6_DEFENG
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_LJDTIPI'															, ; //X6_VAR
	'L'																		, ; //X6_TIPO
	STR0342				, ; //X6_DESCRIC "Define se a diferenca do IPI embutido pelo calcula"	
	STR0342																		, ; //X6_DSCSPA
	STR0342																		, ; //X6_DSCENG
	STR0343					, ; //X6_DESC1 "do devera ser lancado como desconto no total da NF"
	STR0343																		, ; //X6_DSCSPA1
	STR0343																		, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'F'																		, ; //X6_CONTEUD
	''																		, ; //X6_CONTSPA
	''																		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	''																		, ; //X6_VALID
	''																		, ; //X6_INIT
	''																		, ; //X6_DEFPOR
	''																		, ; //X6_DEFSPA
	''																		, ; //X6_DEFENG
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_LJECMM1'															, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	STR0344					, ; //X6_DESCRIC "Selecao amarazen, onde 0 - Cad Produto, 1 - Param"	
	STR0344																		, ; //X6_DSCSPA
	STR0344																		, ; //X6_DSCENG
	STR0345 				, ; //X6_DESC1 "MV_LJECOMG, 2 - Saldo descrescente, 3 - Saldo cres"	
	STR0345																		, ; //X6_DSCSPA1
	STR0345																		, ; //X6_DSCENG1
	STR0346																, ; //X6_DESC2 "cente."
	STR0346																		, ; //X6_DSCSPA2 
	STR0346																		, ; //X6_DSCENG2
	'0'																		, ; //X6_CONTEUD
	''																		, ; //X6_CONTSPA
	''																		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	''																		, ; //X6_VALID
	''																		, ; //X6_INIT
	''																		, ; //X6_DEFPOR
	''																		, ; //X6_DEFSPA
	''																		, ; //X6_DEFENG
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_LJECOM0'															, ; //X6_VAR
	'L'																		, ; //X6_TIPO
	STR0347				, ; //X6_DESCRIC "Realiza reserva e-commerce? Este parametro funcio-"	
	STR0347																		, ; //X6_DSCSPA
	STR0347																		, ; //X6_DSCENG
	STR0348					, ; //X6_DESC1 "na caso o parameto MV_RESAUT esteja desabilitado"	
	STR0348																		, ; //X6_DSCSPA1
	STR0348																		, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'.F.'																		, ; //X6_CONTEUD
	''																		, ; //X6_CONTSPA
	''																		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	''																		, ; //X6_VALID
	''																		, ; //X6_INIT
	''																		, ; //X6_DEFPOR
	''																		, ; //X6_DEFSPA
	''																		, ; //X6_DEFENG
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_LJECOMG'															, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	STR0349					, ; //X6_DESCRIC "Armazens para apuracao do saldo disponivel. Sepa-"	
	STR0349																		, ; //X6_DSCSPA
	STR0349																		, ; //X6_DSCENG
	STR0350						, ; //X6_DESC1 "rar por virgulas, branco (apura todos armazens)."
	STR0350																		, ; //X6_DSCSPA1
	STR0350																		, ; //X6_DSCENG1
	STR0351														, ; //X6_DESC2 "Exemplo 01,02,05"
	STR0351																		, ; //X6_DSCSPA2
	STR0351																		, ; //X6_DSCENG2
	''																		, ; //X6_CONTEUD
	''																		, ; //X6_CONTSPA
	''																		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	''																		, ; //X6_VALID
	''																		, ; //X6_INIT
	''																		, ; //X6_DEFPOR
	''																		, ; //X6_DEFSPA
	''																		, ; //X6_DEFENG
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_LJECOMV'															, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	STR0352					, ; //X6_DESCRIC "Tipo da Operacao a ser pesquisa na TES Inteligente"
	STR0352																		, ; //X6_DSCSPA
	STR0352																		, ; //X6_DSCENG
	STR0353				, ; //X6_DESC1 "onde 1º corresponde a venda para pessoa fisica e o"	
	STR0353																		, ; //X6_DSCSPA1
	STR0353																		, ; //X6_DSCENG1
	STR0354											, ; //X6_DESC2 "2º para pessoa juridica."	
	STR0354																		, ; //X6_DSCSPA2
	STR0354																		, ; //X6_DSCENG2
	'03,01'																	, ; //X6_CONTEUD
	''																		, ; //X6_CONTSPA
	''																		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	''																		, ; //X6_VALID
	''																		, ; //X6_INIT
	''																		, ; //X6_DEFPOR
	''																		, ; //X6_DEFSPA
	''																		, ; //X6_DEFENG
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_LJIPENP'															, ; //X6_VAR
	'L'																		, ; //X6_TIPO
	STR0355				, ; //X6_DESCRIC "Define se valor IPI devera ser abatido no valor de"	
	STR0355																		, ; //X6_DSCSPA
	STR0355																		, ; //X6_DSCENG
	STR0356													, ; //X6_DESC1 "venda do produto."	
	STR0356																		, ; //X6_DSCSPA1
	STR0356																		, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'.F.'																		, ; //X6_CONTEUD
	''																		, ; //X6_CONTSPA
	''																		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	''																		, ; //X6_VALID
	''																		, ; //X6_INIT
	''																		, ; //X6_DEFPOR
	''																		, ; //X6_DEFSPA
	''																		, ; //X6_DEFENG
	''																		} ) //X6_PYME


aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_LJECMM1'															, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	STR0370					, ; //X6_DESCRIC "Selecao amarazen, onde 0 - Cad Produto, 1 - Param "
	STR0370																		, ; //X6_DSCSPA
	STR0370																		, ; //X6_DSCENG
	STR0371			, ; //X6_DESC1 "MV_LJECOMG, 2 - Saldo descrescente, 3 - Saldo cres"                                                                                                                                                                                                                                                                                                                                                                                                                                                                	
	STR0371																		, ; //X6_DSCSPA1
	STR0371																		, ; //X6_DSCENG1
	STR0372											, ; //X6_DESC2 "cente."
	STR0372																		, ; //X6_DSCSPA2
	STR0372																		, ; //X6_DSCENG2
	'0'																	, ; //X6_CONTEUD
	''																		, ; //X6_CONTSPA
	''																		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	''																		, ; //X6_VALID
	''																		, ; //X6_INIT
	''																		, ; //X6_DEFPOR
	''																		, ; //X6_DEFSPA
	''																		, ; //X6_DEFENG
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_LJECMM2'															, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	STR0373					, ; //X6_DESCRIC Tipo de Operacao de Revenda para pessoa juridica  
	STR0373																		, ; //X6_DSCSPA
	STR0373																		, ; //X6_DSCENG
	""			, ; //X6_DESC1 "MV_LJECOMG, 2 - Saldo descrescente, 3 - Saldo cres"                                                                                                                                                                                                                                                                                                                                                                                                                                                                	
	""																		, ; //X6_DSCSPA1
	""																		, ; //X6_DSCENG1
	""											, ; //X6_DESC2 "cente."
	""																		, ; //X6_DSCSPA2
	""																		, ; //X6_DSCENG2
	''																	, ; //X6_CONTEUD
	''																		, ; //X6_CONTSPA
	''																		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	''																		, ; //X6_VALID
	''																		, ; //X6_INIT
	''																		, ; //X6_DEFPOR
	''																		, ; //X6_DEFSPA
	''																		, ; //X6_DEFENG
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_LJECLPE'															, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	STR0374					, ; //X6_DESCRIC "Local de estoque padrao para a venda e-commerce   "
	STR0374																		, ; //X6_DSCSPA
	STR0374																		, ; //X6_DSCENG
	""			, ; //X6_DESC1 "MV_LJECOMG, 2 - Saldo descrescente, 3 - Saldo cres"                                                                                                                                                                                                                                                                                                                                                                                                                                                                	
	""																		, ; //X6_DSCSPA1
	""																		, ; //X6_DSCENG1
	""											, ; //X6_DESC2 "cente."
	""																		, ; //X6_DSCSPA2
	""																		, ; //X6_DSCENG2
	''																	, ; //X6_CONTEUD
	''																		, ; //X6_CONTSPA
	''																		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	''																		, ; //X6_VALID
	''																		, ; //X6_INIT
	''																		, ; //X6_DEFPOR
	''																		, ; //X6_DEFSPA
	''																		, ; //X6_DEFENG
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_LJECDIR'															, ; //X6_VAR
	'N'																		, ; //X6_TIPO
	STR0403					, ; //X6_DESCRIC "Local de estoque padrao para a venda e-commerce   "
	STR0403																		, ; //X6_DSCSPA
	STR0403																		, ; //X6_DSCENG
	STR0404					, ; //X6_DESC1 "MV_LJECOMG, 2 - Saldo descrescente, 3 - Saldo cres"                                                                                                                                                                                                                                                                                                                                                                                                                                                                	
	STR0404																		, ; //X6_DSCSPA1
	STR0404																		, ; //X6_DSCENG1
	STR0405											, ; //X6_DESC2 "cente."
	STR0405																		, ; //X6_DSCSPA2
	STR0405																		, ; //X6_DSCENG2
	'0'																	, ; //X6_CONTEUD
	'0'																		, ; //X6_CONTSPA
	'0'																		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	''																		, ; //X6_VALID
	''																		, ; //X6_INIT
	''																		, ; //X6_DEFPOR
	''																		, ; //X6_DEFSPA
	''																		, ; //X6_DEFENG
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_LJECURL'															, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	STR0413																, ; //X6_DESCRIC "Endereco Url dos dados da NFe E-commerce CiaShop"
	STR0413																, ; //X6_DSCSPA
	STR0413																, ; //X6_DSCENG
	""																		, ; //X6_DESC1 "MV_LJECOMG, 2 - Saldo descrescente, 3 - Saldo cres"                                                                                                                                                                                                                                                                                                                                                                                                                                                                	
	""																		, ; //X6_DSCSPA1
	""																		, ; //X6_DSCENG1
	""																		, ; //X6_DESC2 "cente."
	""																		, ; //X6_DSCSPA2
	""																		, ; //X6_DSCENG2
	'http://testeurlnfe.com.br'											, ; //X6_CONTEUD
	''																		, ; //X6_CONTSPA
	''																		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	''																		, ; //X6_VALID
	''																		, ; //X6_INIT
	''																		, ; //X6_DEFPOR
	''																		, ; //X6_DEFSPA
	''																		, ; //X6_DEFENG
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_LJECDNF'															, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	STR0414																	, ; //X6_DESCRIC "Endereco Url dos dados da NFe E-commerce CiaShop"
	STR0414																	, ; //X6_DSCSPA
	STR0414																	, ; //X6_DSCENG
	""																		, ; //X6_DESC1 "MV_LJECOMG, 2 - Saldo descrescente, 3 - Saldo cres"                                                                                                                                                                                                                                                                                                                                                                                                                                                                	
	""																		, ; //X6_DSCSPA1
	""																		, ; //X6_DSCENG1
	""																		, ; //X6_DESC2 "cente."
	""																		, ; //X6_DSCSPA2
	""																		, ; //X6_DSCENG2
	'http://testeurldanfe.com.br'											, ; //X6_CONTEUD
	''																		, ; //X6_CONTSPA
	''																		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	''																		, ; //X6_VALID
	''																		, ; //X6_INIT
	''																		, ; //X6_DEFPOR
	''																		, ; //X6_DEFSPA
	''																		, ; //X6_DEFENG
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_LJECST1'															, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	STR0451																	, ; //X6_DESCRIC "Endereco Url dos dados da NFe E-commerce CiaShop"
	""																		, ; //X6_DSCSPA
	""																		, ; //X6_DSCENG
	STR0452																	, ; //X6_DESC1 "MV_LJECOMG, 2 - Saldo descrescente, 3 - Saldo cres"                                                                                                                                                                                                                                                                                                                                                                                                                                                                	
	""																		, ; //X6_DSCSPA1
	""																		, ; //X6_DSCENG1
	""																		, ; //X6_DESC2 "cente."
	""																		, ; //X6_DSCSPA2
	""																		, ; //X6_DSCENG2
	"30"																	, ; //X6_CONTEUD
	"30"																	, ; //X6_CONTSPA
	"30"																	, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	''																		, ; //X6_VALID
	''																		, ; //X6_INIT
	''																		, ; //X6_DEFPOR
	''																		, ; //X6_DEFSPA
	''																		, ; //X6_DEFENG
	''																		} ) //X6_PYME

aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_LJECO01'															, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	"e-mail para recebimento do problema ocorrido na in"					, ; //X6_DESCRIC 
	"e-mail para recebimento do problema ocorrido na in"					, ; //X6_DSCSPA
	"e-mail para recebimento do problema ocorrido na in"					, ; //X6_DSCENG
	"tegracao do Protheus x Ciashop."										, ; //X6_DESC1                                                                                                                                                                                                                                                                                                                                                                                                                                                                 	
	"tegracao do Protheus x Ciashop."										, ; //X6_DSCSPA1
	"tegracao do Protheus x Ciashop."										, ; //X6_DSCENG1
	""																		, ; //X6_DESC2 "cente."
	""																		, ; //X6_DSCSPA2
	""																		, ; //X6_DSCENG2
	""																		, ; //X6_CONTEUD
	""																		, ; //X6_CONTSPA
	""																		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	''																		, ; //X6_VALID
	''																		, ; //X6_INIT
	''																		, ; //X6_DEFPOR
	''																		, ; //X6_DEFSPA
	''																		, ; //X6_DEFENG
	''																		} ) //X6_PYME


aAdd( aSX6, { ;
	'  '																	, ; //X6_FIL
	'MV_LJECMMA'															, ; //X6_VAR
	'L'																		, ; //X6_TIPO
	STR0457																	, ; //X6_DESCRIC "Ajusta o valor do IPI para venda e-commerce."
	STR0457																	, ; //X6_DSCSPA "Ajusta o valor do IPI para venda e-commerce."
	STR0457																	, ; //X6_DSCENG "Ajusta o valor do IPI para venda e-commerce."
	""																		, ; //X6_DESC1                                                                                                                                                                                                                                                                                                                                                                                                                                                                 	
	""																		, ; //X6_DSCSPA1
	""																		, ; //X6_DSCENG1
	""																		, ; //X6_DESC2 "cente."
	""																		, ; //X6_DSCSPA2
	""																		, ; //X6_DSCENG2
	".F."																		, ; //X6_CONTEUD
	""																		, ; //X6_CONTSPA
	""																		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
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
		AutoGrLog( STR0174 + aSX6[nI][1] + aSX6[nI][2] + STR0175 + AllTrim( aSX6[nI][13] ) + "]" ) //"Foi incluído o parâmetro "###" Conteúdo ["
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

	oProcess:IncRegua2( STR0176 ) //"Atualizando Arquivos (SX6)..."

Next nI

AutoGrLog( CRLF + STR0064 + " SX6" + CRLF + Replicate( "-", 128 ) + CRLF ) //"Final da Atualização"

Return NIL




AutoGrLog( CRLF + STR0064 + " SXA" + CRLF + Replicate( "-", 128 ) + CRLF ) //"Final da Atualização"

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSXB
Função de processamento da gravação do SXB - Consultas Padrao

@author TOTVS Protheus
@since  10/10/2014
@obs    Gerado por EXPORDIC - V.4.22.10.7 EFS / Upd. V.4.19.12 EFS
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

AutoGrLog( STR0049 + " SXB" + CRLF ) //"Ínicio da Atualização"

aEstrut := { "XB_ALIAS"  , "XB_TIPO"   , "XB_SEQ"    , "XB_COLUNA" , "XB_DESCRI" , "XB_DESCSPA", "XB_DESCENG", ;
             "XB_WCONTEM", "XB_CONTEM" }


//
// Consulta MGT
//
aAdd( aSXB, { ;
	"MGV"																	, ; //XB_ALIAS
	"1"																		, ; //XB_TIPO
	"01"																	, ; //XB_SEQ
	"DB"																	, ; //XB_COLUNA
	STR0177																, ; //XB_DESCRI		//"METODOS DE PAGAMENTO"
	STR0177																, ; //XB_DESCSPA		//"METODOS DE PAGAMENTO"
	STR0177																, ; //XB_DESCENG		//"METODOS DE PAGAMENTO"
	""																		, ; //XB_WCONTEM
	"MGV"																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	"MGV"																	, ; //XB_ALIAS
	"2"																		, ; //XB_TIPO
	"01"																	, ; //XB_SEQ
	"01"																	, ; //XB_COLUNA
	STR0142																, ; //XB_DESCRI		//"Metodo Pgto"  
	STR0142																, ; //XB_DESCSPA		//"Metodo Pgto" 
	STR0142																, ; //XB_DESCENG		//"Metodo Pgto" 
	""																		, ; //XB_WCONTEM
	""																		} ) //XB_CONTEM

aAdd( aSXB, { ;
	"MGV"																	, ; //XB_ALIAS
	"3"																		, ; //XB_TIPO
	"01"																	, ; //XB_SEQ
	"01"																	, ; //XB_COLUNA
	STR0178																, ; //XB_DESCRI		//"Cadastra Novo"
	STR0179																, ; //XB_DESCSPA		//"Incluye Nuevo"
	STR0180																, ; //XB_DESCENG		//"Add New"
	""																		, ; //XB_WCONTEM
	"01"																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	"MGV"																	, ; //XB_ALIAS
	"4"																		, ; //XB_TIPO
	"01"																	, ; //XB_SEQ
	"01"																	, ; //XB_COLUNA
	STR0142																, ; //XB_DESCRI		//"Metodo Pgto"
	STR0142																, ; //XB_DESCSPA		//"Metodo Pgto"
	STR0142																, ; //XB_DESCENG		//"Metodo Pgto"
	""																		, ; //XB_WCONTEM
	"MGV_METODO"																} ) //XB_CONTEM

aAdd( aSXB, { ;
	"MGV"																	, ; //XB_ALIAS
	"4"																		, ; //XB_TIPO
	"01"																	, ; //XB_SEQ
	"02"																	, ; //XB_COLUNA
	STR0099																, ; //XB_DESCRI		//"Descricao"
	STR0099																, ; //XB_DESCSPA		//"Descricao"
	STR0099																, ; //XB_DESCENG		//"Descricao"
	""																		, ; //XB_WCONTEM
	"MGV_DESCR"																} ) //XB_CONTEM

aAdd( aSXB, { ;
	"MGV"																	, ; //XB_ALIAS
	"5"																		, ; //XB_TIPO
	"01"																	, ; //XB_SEQ
	""																		, ; //XB_COLUNA
	""																		, ; //XB_DESCRI
	""																		, ; //XB_DESCSPA
	""																		, ; //XB_DESCENG
	""																		, ; //XB_WCONTEM
	"MGV->MGV_METODO"														} ) //XB_CONTEM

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
				AutoGrLog( STR0181 + aSXB[nI][1] ) //"Foi incluída a consulta padrão "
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

					cMsg := STR0182 + aSXB[nI][1] + STR0183 + SXB->( FieldName( nJ ) ) + ; //"A consulta padrão "###" está com o "
					STR0184 + CRLF + ; //" com o conteúdo"
					"[" + RTrim( AllToChar( SXB->( FieldGet( nJ ) ) ) ) + "]" + CRLF + ;
					STR0185 + CRLF + ; //", e este é diferente do conteúdo"
					"[" + RTrim( AllToChar( aSXB[nI][nJ] ) ) + "]" + CRLF +;
					STR0186 //"Deseja substituir ? "

					If      lTodosSim
						nOpcA := 1
					ElseIf  lTodosNao
						nOpcA := 2
					Else
						nOpcA := Aviso( STR0001, cMsg, { STR0187, STR0188, STR0189, STR0190 }, 3, STR0191 ) //"ATUALIZAÇÃO DE DICIONÁRIOS E TABELAS"###"Sim"###"Não"###"Sim p/Todos"###"Não p/Todos"###"Diferença de conteúdo - SXB"
						lTodosSim := ( nOpcA == 3 )
						lTodosNao := ( nOpcA == 4 )

						If lTodosSim
							nOpcA := 1
							lTodosSim := MsgNoYes( STR0192 + CRLF + STR0193 ) //"Foi selecionada a opção de REALIZAR TODAS alterações no SXB e NÃO MOSTRAR mais a tela de aviso."###"Confirma a ação [Sim p/Todos] ?"
						EndIf

						If lTodosNao
							nOpcA := 2
							lTodosNao := MsgNoYes( STR0194 + CRLF + STR0195 ) //"Foi selecionada a opção de NÃO REALIZAR nenhuma alteração no SXB que esteja diferente da base e NÃO MOSTRAR mais a tela de aviso."###"Confirma esta ação [Não p/Todos]?"
						EndIf

					EndIf

					If nOpcA == 1
						RecLock( "SXB", .F. )
						FieldPut( FieldPos( aEstrut[nJ] ), aSXB[nI][nJ] )
						dbCommit()
						MsUnLock()

							If !( aSXB[nI][1] $ cAlias )
								cAlias += aSXB[nI][1] + "/"
								AutoGrLog( STR0196 + aSXB[nI][1] ) //"Foi alterada a consulta padrão "
							EndIf

					EndIf

				EndIf

			Next

		EndIf

	EndIf

	oProcess:IncRegua2( STR0197 ) //"Atualizando Consultas Padrões (SXB)..."

Next nI

AutoGrLog( CRLF + STR0064 + " SXB" + CRLF + Replicate( "-", 128 ) + CRLF ) //"Final da Atualização"

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuHlp
Função de processamento da gravação dos Helps de Campos

@author TOTVS Protheus
@since  10/10/2014
@obs    Gerado por EXPORDIC - V.4.22.10.7 EFS / Upd. V.4.19.12 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuHlp(aSX3, aEtrutSX3)
Local aHlpPor   := {}
Local aHlpEng   := {}
Local aHlpSpa   := {}
Local aHlpAtu := {}
Local nPosTitle := 0
Local nPosCampo := 0
Local nC := 0   
Local cCampo := ""  
Local cTexto := ""

Default aSX3 := {}
Default aEtrutSX3 := 0


AutoGrLog( STR0049 + " " + STR0198 + CRLF ) //"Ínicio da Atualização"###"Helps de Campos"

oProcess:IncRegua2( STR0239 )        // "Atualizando Helps de Campos ..."

aHlpPor := {} 
cCampo := "MGM_FILIAL"    
cTexto := STR0238 // "Informar o Código da Filial do Sistema"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo " 

aHlpPor := {} 
cCampo := "MGM_SERVIC"    
cTexto := STR0240 //"Informar o código da rotina executada"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGM_SEQ"    
cTexto := STR0241 //"Informar a sequência de execução da rotina"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGM_DATA"    
cTexto := STR0242 //"Informar a data de execução da rotina"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGM_HORAIN"    
cTexto := STR0243 //"Informar a hora inicial de execução da rotina"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGM_HORAFI"    
cTexto := STR0244 //"Informar a hora final de execução da rotina"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGM_RESULT"    
cTexto := STR0245 //"Informar o resultado da execução da rotina, onde 1=Sucesso; 2=Erro"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "


aHlpPor := {} 
cCampo := "MGM_XMLENV"    
cTexto := STR0246 //"Informar o XML enviado no WebService da rotina"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGM_XMLRET"    
cTexto := STR0247 //"Informar o XML de retorno no WebService da rotina"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGN_FILIAL"    
cTexto := STR0238 //"Informar o Código da Filial do Sistema"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGN_SEQ"    
cTexto := STR0248 //"Informar a sequencia de execução da rotina"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGN_CODIGO"    
cTexto := STR0249 //"Informar o código do produto"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGN_DESC"    
cTexto := STR0250 //"Informar a descrição do produto"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGN_PESOBR"    
cTexto :=  STR0251 //"Informar o peso bruto do produto"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGN_BLQECO"    
cTexto := STR0252 //"Informar se o produto está bloqueado no e-commerce"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGN_PCHAVE"    
cTexto := STR0253 //"Informar a palavra-chave do produto"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGN_CUBAGE"    
cTexto := STR0254 //"Informar a Cubagem em C3"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGN_DTLANC"    
cTexto := STR0255 //"Informar a data de lançamento do produto"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGN_PRCPRO"    
cTexto :=  STR0256 //"Informar o Preço Promocional do produto"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGN_BREDES"    
cTexto := STR0257 //"Informar uma breve descrição do produto"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGN_EORDEM"    
cTexto :=  STR0258 // "Informar a ordem do produto"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGN_IMGFIL"    
cTexto := STR0259 // "Informar o nome do arquivo de imagem"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGN_VARDES"    
cTexto := STR0260 // "Informar a descrição da variante 1"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGN_VARIAN"    
cTexto :=  STR0261 // "Informar o valor da variante 1"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGN_VARDE2"    
cTexto :=  STR0262 //"Informar a descrição da variante 2"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGN_VARIA2"    
cTexto :=  STR0263 // "Informar o valor da variante 2"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGO_FILIAL"    
cTexto := STR0238 //"Informar o Código da Filial do Sistema"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGO_SEQ"    
cTexto :=  STR0264 // "Informar a sequência de execução da rotina"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGO_CODIGO"    
cTexto :=  STR0265 // "Informar o código da categoria"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "


aHlpPor := {} 
cCampo := "MGO_DESC"    
cTexto := STR0266 // "Informar a descrição da categoria"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGO_CODPAI"    
cTexto := STR0267 //"Informar o código da categoria superior (pai)"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGO_SIT"    
cTexto := STR0268 //"Informar a situação da categoria"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGO_NIVEL"    
cTexto :=  STR0269 // "Informar o nível da categoria"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGP_FILIAL"    
cTexto := STR0238 //"Informar o código da Filial do Sistema"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGP_SEQ"    
cTexto := STR0270 //"Informar a sequência de execução da rotina"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGP_CODPAI"    
cTexto := STR0271 //"Informar o código do Produto-Pai"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGP_PRODUT"    
cTexto := STR0272// "Informar o código do produto"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGP_CATEG"    
cTexto := STR0273 //"Informar o código da categoria"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGP_OP"    
cTexto :=  STR0274 // "Informar o código da operação"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGQ_FILIAL"    
cTexto := STR0238 //"Informar o Código da Filial do Sistema"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGQ_SEQ"    
cTexto := STR0275// "Informar a sequência de execução da rotina"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGQ_PRODUT"    
cTexto := STR0276 // "Informar o código do produto"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGQ_CARAC"    
cTexto := STR0277 // "Informar o texto da Característica do produto"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGQ_APRESE"    
cTexto := STR0278 //"Informar o texto da Apresentação do Produto"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGQ_BENEFI"    
cTexto := STR0279 //"Informar o texto do benefício do produto"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGQ_INDICA"    
cTexto :=  STR0280 //"Informar o texto de Indicação do produto"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGR_FILIAL"    
cTexto := STR0238 //"Informar o Código da Filial do Sistema"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGR_SEQ"    
cTexto := STR0281 //"Informar a sequência de execução da rotina"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGR_PRODUT"    
cTexto := STR0282 //"Informar o código do produto"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGR_QTDE"    
cTexto := STR0283 // "Informar a quantidade em estoque do produto"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGR_PRECO"    
cTexto := STR0284 // "Informar o preço do produto"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGS_FILIAL"    
cTexto := STR0238 //"Informar o Código da Filial do Sistema"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGS_SEQ"    
cTexto := STR0285 //"Informar a sequência de execução da rotina"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGS_CLIENT"    
cTexto :=  STR0286 // "Informar o código do Cliente"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGS_NOME"    
cTexto := STR0287 //"Informar o nome do Cliente"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGS_CPF"    
cTexto :=  STR0288 // "Informar o CPF/CNPJ do Cliente"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGS_CONFIR"    
cTexto := STR0289 //"Informar se foi enviada para o site a confirmação do cadastro do cliente"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGT_FILIAL"    
cTexto := STR0238 //"Informar o Código da Filial do Sistema"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGT_SEQ"    
cTexto :=  STR0290 // "Informar a sequencia de execução da rotina"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGT_PEDIDO"    
cTexto := STR0291 //"Informar o código do Pedido"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGT_STATUS"    
cTexto :=  STR0292 //"Informar o status do Pedido"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGT_RASTR"    
cTexto := STR0293 // "Informar o código de rastreio do Pedido"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGT_PEDECO"    
cTexto :=  STR0294 // "Informar o código CiaShop do Pedido"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGT_METENT"    
cTexto :=  STR0295 // "Informar o Método de Entrega do Pedido."                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGU_FILIAL"    
cTexto := STR0238 //"Informar o código da Filial do Sistema"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGU_SEQ"    
cTexto := STR0296 // "Informar a sequencia de execução da rotina"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGU_PEDECO"    
cTexto :=  STR0297 //"Informar o código do pedido e-commerce"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGU_NOMENT"    
cTexto := STR0298 //"Informar o nome de entrega do pedido"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGU_CODCLI"    
cTexto := STR0299 // "Informar o código do cliente"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGU_TOTAL"    
cTexto :=  STR0300 // "Informar o total do pedido"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGU_FRETE"    
cTexto :=  STR0301 // "Informar o valor do frete do pedido"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGU_METENT"    
cTexto :=  STR0302 // "Informar o código do método de entrega do e-commerce Ciashop"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGU_METPGT"    
cTexto := STR0303 // "Informar o código do meio de pagamento CiaShop do pedido"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGU_NUMPAR"    
cTexto := STR0304 // "Informar o número de parcelas do pedido"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGU_CONFIR"    
cTexto :=  STR0305 // "Informar se foi ou não enviada a confirmação do pedido"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGU_FILPED"    
cTexto :=  STR0437 // "Informa a filial do Pedio e-commerce. Caso seja a filial corrente e/ou tenha varias filiais para o pedido, o conteúdo será em branco"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGU_MOTERR"    
cTexto :=  STR0306 // "Informar o código de erro da sincronização de Pedido"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGV_FILIAL"    
cTexto := STR0238 //"Informar o Código da Filial do Sistema"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGV_METODO"    
cTexto := STR0307 // "Informar o código da condição de pagamento do e-commerce (atributo COD_PG  da tag RECEIPT_DETAILS)."                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGV_PARCEL"    
cTexto := STR0308 // "Informar a quantidade de parcelas associada ao método de pagamento "                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGV_DESCR"    
cTexto := STR0309 // "Informar a descrição do método cadastrado"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGV_CONDPG"    
cTexto := STR0310 // "Informar a condição de pagamento do ERP (SE4)."                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGV_ADMFIN"    
cTexto :=  STR0311 // "Informar o código da Administradora Financeira"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGV_SITPED"    
cTexto := STR0312 // "Informar se o Pedido de Venda Gerado será gerado liberado - Valor 1 ou com bloqueio de crédito - Valor 2."                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "B0_ECIMGFI"    
cTexto := STR0313 //  "Informar o nome do arquivo de imagem do produto-filho."                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "B0_ECPAIAN"    
cTexto := STR0314 // "Informar este campo para enviar o XML de exclusão do relacionamento Produto X Variante "                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "B0_ECTITU"    
cTexto := STR0315 //"Informar a descrição do produto-filho."                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "B5_ECIMGFI"    
cTexto := STR0316 //  "Informar o nome do arquivo de imagem da variante associada ao produto."                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "B5_ECPCHAV"    
cTexto :=  STR0317 // "Informar palava-chave do produto."                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "


aHlpPor := {} 
cCampo := "B5_ECCUBAG"    
cTexto := STR0318 //"Informar a cubagem do produto em C3"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "B5_ECDTLAN"    
cTexto := STR0319 // "Informar a data de lançamento do produto."                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "


aHlpPor := {} 
cCampo := "B5_ECAPRES"    
cTexto := STR0320 // "Informar o valor do folder (Apresentação) da descrição de produto no site."                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "B5_ECBENFI"    
cTexto := STR0321 // "Informar o valor do folder (Benefício) da descrição de Produto no site."                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "


aHlpPor := {} 
cCampo := "B5_ECINDIC"    
cTexto := STR0322 // "Informar o valor do folder (Indicação) da descrição de Produto no site."                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "B5_ECSEQ2"    
cTexto := STR0323 // "Informar Seq Export Intermediaria das características de produto"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "


aHlpPor := {} 
cCampo := "B5_ECDTEX2"    
cTexto := STR0324 // "Informar Data da Exportacao Interm das características de produto"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "C5_PEDECOM"    
cTexto := STR0325 //"Código do Pedido no e-commerce CiaShop"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "


aHlpPor := {} 
cCampo := "C5_STATUS"    
cTexto := STR0326 //"Status da Integração do e-commerce CiaShop"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "C5_RASTR"    
cTexto := STR0327 // "Código de rastreio do pedido e-commerce"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

//
// Helps Tabela MGN
//

aHlpPor := {} 
aAdd( aHlpPor, STR0357 ) //"Comprimento do Produto enviado"
aAdd( aHlpPor, STR0358 ) //"para o e-commerce"
cCampo := "MGN_ECCOMP"
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "



aHlpPor := {}
aAdd( aHlpPor, STR0359 ) //"Largura do Produto enviado"
aAdd( aHlpPor, STR0358 ) //"para o e-commerce"
cCampo := "MGN_ECLARG"
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0360 ) //"Profundidade/Altura do Produto enviado"
aAdd( aHlpPor, STR0358 ) //"para o e-commerce"
cCampo := "MGN_ECPROF"
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0361 ) //"Código do erro gerado pela rotina de"
aAdd( aHlpPor, STR0362 ) //"envio"
cCampo := "MGN_MOTERR"
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0363 ) //"Visualização da Descrição do Erro"
cCampo := "MGN_DESERR"
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

//
// Helps Tabela MGU
//
aHlpPor := {}
aAdd( aHlpPor, STR0364) //"Retorno da Descrição do Erro" 
cCampo := "MGU_DESERR"
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

//
// Helps Tabela SB0
//
aHlpPor := {}
aAdd( aHlpPor, STR0365 ) //"Informar a Profundidade/Altura do"
aAdd( aHlpPor, STR0366 ) //"produto e-commerce em metros"
cCampo := "B0_ECPROFU"
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0367 ) //"Informar o comprimento do produto"
aAdd( aHlpPor, STR0368 ) //"e-commerce em metros"
cCampo := "B0_ECCOMP"
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0369 ) //"Informar a largura do produto"
aAdd( aHlpPor, STR0368 ) //"e-commerce em metros"
cCampo := "B0_ECLARGU"
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

//
// Helps Tabela SB5
//
aHlpPor := {}
aAdd( aHlpPor, STR0367 ) //"Informar o comprimento do produto"
aAdd( aHlpPor, STR0368 ) //"e-commerce em metros
cCampo := "B5_ECCOMP"
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {}
aAdd( aHlpPor, STR0369 ) //"Informar a largura do produto"
aAdd( aHlpPor, STR0368 ) //"e-commerce em metros"
cCampo := "B5_ECLARGU"
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

//
// Helps Tabela SLJ
//

HlpPor := {} 
cCampo := "LJ_TOKEN"    
cTexto := STR0407 //"Chave de acesso aos dados no site da loja no CiaShop."                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

//
// Helps Tabela MH6
//

aHlpPor := {} 
cCampo := "MH6_FILIAL"    
cTexto := STR0238 //"Informar o Código da Filial do Sistema"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MH6_PDECOM"    
cTexto := STR0325 //"Código do Pedido no e-commerce CiaShop"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MH6_STATUS"    
cTexto := STR0326 //"Status da Integração do e-commerce CiaShop"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MH6_RASTRE"    
cTexto := STR0327 //"Código de rastreio do pedido e-commerce"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MH6_PEDORI"    
cTexto := STR0408 //"Código do Pedido Origem no e-commerce CiaShop"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MH6_CANORI"    
cTexto := STR0409 //"Nome do canal de Origem do pedido no e-commerce CiaShop. Ex.: Lojas Americanas"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MH6_HRRAST"    
cTexto := STR0412 //"Hora de envio do código do rastreio do pedido de venda CiaShop"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MH6_DTRAST"    
cTexto := STR0411 //"Data de envio do código do rastreio do pedido de venda CiaShop"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

//
// Helps Tabela MH8
//

aHlpPor := {} 
cCampo := "MH8_FILIAL"    
cTexto := STR0238 //"Informar o Código da Filial do Sistema"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MH8_SEQ"    
cTexto :=  STR0290 // "Informar a sequencia de execução da rotina"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MH8_NUM"    
cTexto :=  STR0291 // "Informar o código do Pedido"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MH8_PEDECO"    
cTexto :=  STR0325 //"Código do Pedido no e-commerce CiaShop"                                  
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MH8_DOCPED"    
cTexto :=  STR0394 //"Nota Fiscal"                                  
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MH8_SERPED"    
cTexto :=  STR0395 //"Serie NF"                                  
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MH8_ORCAME"    
cTexto :=  STR0396 //"Nr Orcamento"                                  
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MH8_PRODUT"    
cTexto :=  STR0119 //"Produto"                                  
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MH8_STAPRO"    
cTexto :=  STR0397 //"Stat CiaShop"                                  
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MH8_STACIA"    
cTexto :=  STR0397 //"Stat CiaShop"                                  
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MH8_MOTIVO"    
cTexto :=  STR0398 //"Mot.Err.Suce"                                  
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MH8_DESMOT"    
cTexto :=  STR0399 //"Descr.Mot.ES"                                  
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "


//
// Helps Tabela MGR
//
aHlpPor := {} 
cCampo := "MGR_ARMAZE"    
cTexto :=  STR0438 //"Informar o código do armazém"                                 
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "


aHlpPor := {} 
cCampo := "MGR_ARMECO"    
cTexto :=  STR0439//"Informar o código do armazém e-commerce"                                  
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGR_FILARM"    
cTexto :=  STR0440//"Informar a filial do armazém"                                   
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "


aHlpPor := {} 
cCampo := "MGR_VLRPRO"    
cTexto :=  STR0441 //"Informar o preço promocional"                                 
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGR_PROINI"    
cTexto :=  STR0442 //"Informar data inicial do preço promocional" //"                                  
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "MGR_PROFIN"    
cTexto :=  STR0443 //"Informar data final do preço promocional"                                 
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

//
// Helps Tabela MGU
//

aHlpPor := {} 
cCampo := "MGU_FILPED"    
cTexto :=  STR0444 //"Informa a filial do Pedio e-commerce. Caso seja a filial corrente e/ou tenha varias filiais para o pedido, o conteúdo será em branco"                                
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

//
// Helps Tabela SLJ
//

aHlpPor := {} 
cCampo := "LJ_ECFLAG"    
cTexto :=  STR0445 //"Informa se o cadastro de Filiais e locais de estoque serao integrado para o e-commerce CiaShop"                                 
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "


aHlpPor := {} 
cCampo := "LJ_ECDTEX"    
cTexto :=  STR0446 //"Data de exportação do registro"                                 
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo " 


aHlpPor := {} 
cCampo := "LJ_ECIDFIL"    
cTexto :=  STR0447 //"Informa o código da filial para o e-commerce"                                  
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

//SL2/SLR
aHlpPor := {} 
cCampo := "L2_ECVALOR"    
cTexto :=  STR0458 //"Valor Total do Item da venda e-commerce, quando for informada a funcionalidade de ajuste no valor do IPI na venda"                                  
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "

aHlpPor := {} 
cCampo := "LR_ECVALOR"    
cTexto :=  STR0458 //"Valor Total do Item da venda e-commerce, quando for informada a funcionalidade de ajuste no valor do IPI na venda"                                  
aHlpPor := FormataHelp(cTexto) 
PutHelp( "P"+ cCampo, aHlpPor, {}, {}, .T. )
AutoGrLog( STR0199 + cCampo ) //"Atualizado o Help do campo "



AutoGrLog( CRLF + STR0064 + " " + STR0198 + CRLF + Replicate( "-", 128 ) + CRLF ) //"Final da Atualização"###"Helps de Campos"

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

oDlg:cToolTip := STR0200 //"Tela para Múltiplas Seleções de Empresas/Filiais"

oDlg:cTitle   := STR0201 //"Selecione a(s) Empresa(s) para Atualização"

@ 10, 10 Listbox  oLbx Var  cVar Fields Header " ", " ", STR0202 Size 178, 095 Of oDlg Pixel //"Empresa"
oLbx:SetArray(  aVetor )
oLbx:bLine := {|| {IIf( aVetor[oLbx:nAt, 1], oOk, oNo ), ;
aVetor[oLbx:nAt, 2], ;
aVetor[oLbx:nAt, 4]}}
oLbx:BlDblClick := { || aVetor[oLbx:nAt, 1] := !aVetor[oLbx:nAt, 1], VerTodos( aVetor, @lChk, oChkMar ), oChkMar:Refresh(), oLbx:Refresh()}
oLbx:cToolTip   :=  oDlg:cTitle
oLbx:lHScroll   := .F. // NoScroll

@ 112, 10 CheckBox oChkMar Var  lChk Prompt STR0203 Message STR0204+ CRLF + STR0203 Size 40, 007 Pixel Of oDlg; //"Todos"###"Marca / Desmarca"###"Todos"
on Click MarcaTodos( lChk, @aVetor, oLbx )

// Marca/Desmarca por mascara
@ 113, 51 Say   oSay Prompt STR0202 Size  40, 08 Of oDlg Pixel //"Empresa"
@ 112, 80 MSGet oMascEmp Var  cMascEmp Size  05, 05 Pixel Picture "@!"  Valid (  cMascEmp := StrTran( cMascEmp, " ", "?" ), oMascEmp:Refresh(), .T. ) ;
Message STR0205  Of oDlg //"Máscara Empresa ( ?? )"
oSay:cToolTip := oMascEmp:cToolTip

@ 128, 10 Button oButInv    Prompt STR0206  Size 32, 12 Pixel Action ( InvSelecao( @aVetor, oLbx, @lChk, oChkMar ), VerTodos( aVetor, @lChk, oChkMar ) ) ; //"&Inverter"
Message STR0207 Of oDlg //"Inverter Seleção"
oButInv:SetCss( CSSBOTAO )
@ 128, 50 Button oButMarc   Prompt STR0208    Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .T. ), VerTodos( aVetor, @lChk, oChkMar ) ) ; //"&Marcar"
Message STR0209 + CRLF + STR0210    Of oDlg //"Marcar usando"###"máscara ( ?? )"
oButMarc:SetCss( CSSBOTAO )
@ 128, 80 Button oButDMar   Prompt STR0211 Size 32, 12 Pixel Action ( MarcaMas( oLbx, aVetor, cMascEmp, .F. ), VerTodos( aVetor, @lChk, oChkMar ) ) ; //"&Desmarcar"
Message STR0212 + CRLF + STR0210 Of oDlg //"Desmarcar usando"###"máscara ( ?? )"
oButDMar:SetCss( CSSBOTAO )
@ 112, 157  Button oButOk   Prompt STR0213  Size 32, 12 Pixel Action (  RetSelecao( @aRet, aVetor ), oDlg:End()  ) ; //"Processar"
Message STR0214 + CRLF + STR0215 Of oDlg //"Confirma a seleção e efetua"###"o processamento"
oButOk:SetCss( CSSBOTAO )
@ 128, 157  Button oButCanc Prompt STR0216   Size 32, 12 Pixel Action ( IIf( lTeveMarc, aRet :=  aMarcadas, .T. ), oDlg:End() ) ; //"Cancelar"
Message STR0217 + CRLF + STR0218 Of oDlg //"Cancela o processamento"###"e abandona a aplicação"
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
@since  10/10/2014
@obs    Gerado por EXPORDIC - V.4.22.10.7 EFS / Upd. V.4.19.12 EFS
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
	MsgStop( STR0219 + ; //"Não foi possível a abertura da tabela "
	IIf( lShared, STR0220, STR0221 ), STR0042 ) //"de empresas (SM0)."###"de empresas (SM0) de forma exclusiva."###"ATENÇÃO"
EndIf

Return lOpen


//--------------------------------------------------------------------
/*/{Protheus.doc} LeLog
Função de leitura do LOG gerado com limitacao de string

@author TOTVS Protheus
@since  10/10/2014
@obs    Gerado por EXPORDIC - V.4.22.10.7 EFS / Upd. V.4.19.12 EFS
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
		cRet += STR0222 + CRLF //"Tamanho de exibição maxima do LOG alcançado."
		cRet += STR0223 + cFile + CRLF //"LOG Completo no arquivo "
		cRet += Replicate( "=" , 128 ) + CRLF
		Exit
	EndIf

	FT_FSKIP()
End

FT_FUSE()

Return cRet


/////////////////////////////////////////////////////////////////////////////


Static Function PastaEC( cTexto, aSXA  ) 
Local aEstrut   := {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local cSeqAtu	:= "" //Soma atual
Local lInclui   := .T.

Default cTexto 	:= ""
Default aSXA 	:= {}

cTexto  += STR0224 + " SXA" + CRLF + CRLF //"Inicio da Atualizacao" //"Inicio da Atualizacao"

aEstrut := { "XA_ALIAS",  "XA_ORDEM", "XA_DESCRIC", "XA_DESCSPA", "XA_DESCENG", "XA_PROPRI" }

//
// Tabela SB5
//
aAdd( aSXA, { ;
	"SB5"																	, ; //XA_ALIAS
	"8"																		, ; //XA_ORDEM
	STR0225																, ; //XA_DESCRIC		//"E-Commerce"
	STR0225																, ; //XA_DESCSPA		//"E-Commerce"
	STR0225																, ; //XA_DESCENG		//"E-Commerce"
	"S"																		, ; //XA_PROPRI
	"8"} ) 

//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSXA ) )

DbSelectArea( "SXA" )
DbSetOrder( 1 )

For nI := 1 To Len( aSXA )
	
	If SXA->( DbSeek( aSXA[nI][1] + aSXA[nI][2] )  .AND. !(Upper(AllTrim(XA_DESCRIC)) == Upper(AllTrim( aSXA[nI][3]))) )
    	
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
	
		cTexto += STR0226 + aSXA[nI][1] + "/" + aSXA[nI][2]  + CRLF //"Foi incluída a pasta " //"Foi incluída a pasta "

	EndIf
	oProcess:IncRegua2( STR0227 ) //"Atualizando Arquivos (SXA)..." //"Atualizando Arquivos (SXA)..."

Next nI

cTexto += CRLF + STR0228 + " SXA" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualizacao" //"Final da Atualizacao"

Return cSeqAtu


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FormataHelpºAutor  ³Vendas Clientes       º Data ³  09/01/2015 º±±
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
/*/{Protheus.doc} FSAtuSX7
Função de processamento da gravação do SX7 - Gatilhos

@author TOTVS Protheus
@since  13/12/2016
@obs    Gerado por EXPORDIC - V.5.1.0.0 EFS / Upd. V.4.20.15 EFS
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

AutoGrLog( "Ínicio da Atualização" + " SX7" + CRLF )

aEstrut := { "X7_CAMPO", "X7_SEQUENC", "X7_REGRA", "X7_CDOMIN", "X7_TIPO", "X7_SEEK", ;
             "X7_ALIAS", "X7_ORDEM"  , "X7_CHAVE", "X7_PROPRI", "X7_CONDIC" }

//
// Campo LJ_ECFLAG
//
aAdd( aSX7, { ;
	'LJ_ECFLAG'																, ; //X7_CAMPO
	'001'																	, ; //X7_SEQUENC
	'SuperGetMv("MV_LJECOMG", , "")'										, ; //X7_REGRA
	'LJ_LOCAL'																, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'N'																		, ; //X7_SEEK
	''																		, ; //X7_ALIAS
	0																		, ; //X7_ORDEM
	''																		, ; //X7_CHAVE
	'S'																		, ; //X7_PROPRI
	'LJ080ECLOC()'															} ) //X7_CONDIC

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
			AutoGrLog( STR0448 + aSX7[nI][1] + "/" + aSX7[nI][2] )//"Foi incluído o gatilho "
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
	oProcess:IncRegua2( STR0449 )//"Atualizando Arquivos (SX7)..."

Next nI

RestArea( aAreaSX3 )

AutoGrLog( CRLF + STR0450 + " SX7" + CRLF + Replicate( "-", 128 ) + CRLF )//"Final da Atualização"

Return NIL

//--------------------------------------------------------------------
/*/{Protheus.doc} TamDom
Função de retorno do tamanho do domínio

@author TOTVS Protheus
@since  13/12/2016
@obs    
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function TamDom(cDom, nDef)
Local aAreaSXG := SXG->(GetArea())

Default nDef := 0
	//
	// Verifica se o campo faz parte de um grupo e ajusta tamanho
	//
If SXG->( MSSeek( cDom ) )
		nDef := SXG->XG_SIZE
EndIf
 
 RestArea(aAreaSXG)
 
 Return nDef
 