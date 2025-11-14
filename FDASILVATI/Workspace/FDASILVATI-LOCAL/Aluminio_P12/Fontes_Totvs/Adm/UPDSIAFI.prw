#INCLUDE "PROTHEUS.CH"
#INCLUDE "UPDSIAFI.CH"

#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )
#DEFINE LAST_UPDATED "06/11/2014"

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
/*/{Protheus.doc} UPDSIAFI
Função de update de dicionários para compatibilização do requisito de
integração com o SIAFI

@author Pedro Alencar
@since  06/11/2014
@obs Gerado por EXPORDIC - V.4.22.10.7 EFS / Upd. V.4.19.12 EFS
@version P11.80
/*/
//--------------------------------------------------------------------
User Function UPDSIAFI( cEmpAmb, cFilAmb )
	Local   aSay      := {}
	Local   aButton   := {}
	Local   aMarcadas := {}
	Local   cTitulo   := STR0001 //"ATUALIZAÇÃO DE DICIONÁRIOS E TABELAS"
	Local   cDesc1    := STR0002 //"Esta rotina tem como função fazer  a atualização  dos dicionários do Sistema ( SX?/SIX )"
	Local   cDesc2    := STR0003 //"Este processo deve ser executado em modo EXCLUSIVO, ou seja não podem haver outros"
	Local   cDesc3    := STR0004 //"usuários  ou  jobs utilizando  o sistema.  É EXTREMAMENTE recomendavél  que  se  faça um"
	Local   cDesc4    := STR0005 //"BACKUP  dos DICIONÁRIOS  e da  BASE DE DADOS antes desta atualização, para que, "
	Local   cDesc5    := STR0006 //"caso ocorram eventuais falhas, esse backup possa ser restaurado."
	Local   cDesc6    := STR0024 //"Data de atualização: "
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
	
	//Mensagens de Tela Inicial
	aAdd( aSay, cDesc1 )
	aAdd( aSay, cDesc2 )
	aAdd( aSay, cDesc3 )
	aAdd( aSay, cDesc4 )
	aAdd( aSay, cDesc5 )
	aAdd( aSay, cDesc6 + LAST_UPDATED )
	
	//Botoes Tela Inicial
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
						MsgStop( STR0010, "UPDSIAFI" ) //"Atualização Concluída."
					Else
						MsgStop( STR0011, "UPDSIAFI" ) //"Atualização não Realizada."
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
				MsgStop( STR0011, "UPDSIAFI" ) //"Atualização não Realizada."
			EndIf
		Else
			MsgStop( STR0011, "UPDSIAFI" ) //"Atualização não Realizada."
		EndIf
	EndIf
Return NIL

//--------------------------------------------------------------------
/*/{Protheus.doc} FSTProc
Função de processamento da gravação dos arquivos

@author Pedro Alencar
@since 06/11/2014
@obs Gerado por EXPORDIC - V.4.22.10.7 EFS / Upd. V.4.19.12 EFS
@version P11.80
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
			//Só adiciona no aRecnoSM0 se a empresa for diferente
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
	
				//Alteração física dos arquivos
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
				// Atualiza o dicionário SXB
				//------------------------------------
				oProcess:IncRegua1( STR0027 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionário de consultas padrão"
				FSAtuSXB()
	
				//------------------------------------
				// Atualiza o dicionário SX5
				//------------------------------------
				oProcess:IncRegua1( STR0028 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionário de tabelas sistema"
				FSAtuSX5()
	
				//------------------------------------
				// Atualiza o dicionário SX9
				//------------------------------------
				oProcess:IncRegua1( STR0029 + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." ) //"Dicionário de relacionamentos"
				FSAtuSX9()
	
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

@author Pedro Alencar
@since 06/11/2014
@obs Gerado por EXPORDIC - V.4.22.10.7 EFS / Upd. V.4.19.12 EFS
@version P11.80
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
	
	AutoGrLog( STR0055 + " SX2" + CRLF ) //"Ínicio da Atualização"
	
	aEstrut := { "X2_CHAVE"  , "X2_PATH"   , "X2_ARQUIVO", "X2_NOME"   , "X2_NOMESPA", "X2_NOMEENG", "X2_MODO"   , ;
	             "X2_TTS"    , "X2_ROTINA" , "X2_PYME"   , "X2_UNICO"  , "X2_DISPLAY", "X2_SYSOBJ" , "X2_USROBJ" , ;
	             "X2_POSLGT" , "X2_CLOB"   , "X2_AUTREC" , "X2_MODOEMP", "X2_MODOUN" , "X2_MODULO" }
	
	dbSelectArea( "SX2" )
	SX2->( dbSetOrder( 1 ) )
	SX2->( dbGoTop() )
	cPath := SX2->X2_PATH
	cPath := IIf( Right( AllTrim( cPath ), 1 ) <> "\", PadR( AllTrim( cPath ) + "\", Len( cPath ) ), cPath )
	cEmpr := Substr( SX2->X2_ARQUIVO, 4 )
	
	//Tabela FV3
	aAdd( aSX2, { ;
		'FV3'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'FV3'+cEmpr															, ; //X2_ARQUIVO
		'Situações do Documento Hábil'										, ; //X2_NOME
		'Situaciones doc.comp.financ.'										, ; //X2_NOMESPA
		'Fin Clear Doc Status'												, ; //X2_NOMEENG
		'E'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'FV3_FILIAL+FV3_TIPODC+FV3_SECAO+FV3_SITUAC'						, ; //X2_UNICO
		''																		, ; //X2_DISPLAY
		''																		, ; //X2_SYSOBJ
		''																		, ; //X2_USROBJ
		'1'																		, ; //X2_POSLGT
		'2'																		, ; //X2_CLOB
		'2'																		, ; //X2_AUTREC
		'E'																		, ; //X2_MODOEMP
		'E'																		, ; //X2_MODOUN
		6																		} ) //X2_MODULO
	
	// Tabela FV4
	aAdd( aSX2, { ;
		'FV4'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'FV4'+cEmpr															, ; //X2_ARQUIVO
		'Itens do Cadastro de Situações'									, ; //X2_NOME
		'Items Archivo de situaciones'										, ; //X2_NOMESPA
		'Status File Items'													, ; //X2_NOMEENG
		'E'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'FV4_FILIAL+FV4_TIPODC+FV4_SECAO+FV4_SITUAC+FV4_IDCAMP'			, ; //X2_UNICO
		''																		, ; //X2_DISPLAY
		''																		, ; //X2_SYSOBJ
		''																		, ; //X2_USROBJ
		'1'																		, ; //X2_POSLGT
		'2'																		, ; //X2_CLOB
		'2'																		, ; //X2_AUTREC
		'E'																		, ; //X2_MODOEMP
		'E'																		, ; //X2_MODOUN
		6																		} ) //X2_MODULO
	
	//Tabela FVH
	aAdd( aSX2, { ;
		'FVH'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'FVH'+cEmpr															, ; //X2_ARQUIVO
		'Tipo de Documento X Seção'											, ; //X2_NOME
		'Tipo de documento X Seccion'										, ; //X2_NOMESPA
		'Document Tp x Section'												, ; //X2_NOMEENG
		'E'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'FVH_FILIAL+FVH_TIPODC+FVH_SECAO'									, ; //X2_UNICO
		''																		, ; //X2_DISPLAY
		''																		, ; //X2_SYSOBJ
		''																		, ; //X2_USROBJ
		'1'																		, ; //X2_POSLGT
		'2'																		, ; //X2_CLOB
		'2'																		, ; //X2_AUTREC
		'E'																		, ; //X2_MODOEMP
		'E'																		, ; //X2_MODOUN
		6																		} ) //X2_MODULO
	
	//Tabela FVJ
	aAdd( aSX2, { ;
		'FVJ'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'FVJ'+cEmpr															, ; //X2_ARQUIVO
		'Situação do Documento Hábil'										, ; //X2_NOME
		'Situacion doc.comp.financ.'										, ; //X2_NOMESPA
		'Fin Clear Doc Status'												, ; //X2_NOMEENG
		'E'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'FVJ_FILIAL+FVJ_ID'													, ; //X2_UNICO
		''																		, ; //X2_DISPLAY
		''																		, ; //X2_SYSOBJ
		''																		, ; //X2_USROBJ
		'1'																		, ; //X2_POSLGT
		'2'																		, ; //X2_CLOB
		'2'																		, ; //X2_AUTREC
		'E'																		, ; //X2_MODOEMP
		'E'																		, ; //X2_MODOUN
		6																		} ) //X2_MODULO
	
	//Tabela FVK
	aAdd( aSX2, { ;
		'FVK'																	, ; //X2_CHAVE
		cPath																	, ; //X2_PATH
		'FVK'+cEmpr															, ; //X2_ARQUIVO
		'Seção X Situação'													, ; //X2_NOME
		'Seccion VS Situacion'												, ; //X2_NOMESPA
		'Section X Status'													, ; //X2_NOMEENG
		'E'																		, ; //X2_MODO
		''																		, ; //X2_TTS
		''																		, ; //X2_ROTINA
		'S'																		, ; //X2_PYME
		'FVK_FILIAL+FVK_SECAO+FVK_SITUAC'									, ; //X2_UNICO
		''																		, ; //X2_DISPLAY
		''																		, ; //X2_SYSOBJ
		''																		, ; //X2_USROBJ
		'1'																		, ; //X2_POSLGT
		'2'																		, ; //X2_CLOB
		'2'																		, ; //X2_AUTREC
		'E'																		, ; //X2_MODOEMP
		'E'																		, ; //X2_MODOUN
		6																		} ) //X2_MODULO
	
	//Atualizando dicionário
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
		EndIf
	Next nI
	
	AutoGrLog( CRLF + STR0060 + " SX2" + CRLF + Replicate( "-", 128 ) + CRLF ) //"Final da Atualização"
Return NIL

//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX3
Função de processamento da gravação do SX3 - Campos

@author Pedro Alencar
@since 06/11/2014
@obs Gerado por EXPORDIC - V.4.22.10.7 EFS / Upd. V.4.19.12 EFS
@version P11.80
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX3() 
	Local aEstrut   := {}
	Local aSX3      := {}
	Local cAlias    := ""
	Local cAliasAtu := ""
	Local cSeqAtu   := ""
	Local cX3Campo  := ""
	Local cX3Dado   := ""
	Local nI        := 0
	Local nJ        := 0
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
	             { "X3_AGRUP"  , 0 }, { "X3_MODAL"  , 0 }, { "X3_PYME"   , 0 } }
	
	aEval( aEstrut, { |x| x[2] := SX3->( FieldPos( x[1] ) ) } )
	
	//Campos Tabela FV3
	aAdd( aSX3, { ;
		'FV3'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'FV3_FILIAL'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Filial'																, ; //X3_TITULO
		'Sucursal'																, ; //X3_TITSPA
		'Branch'																, ; //X3_TITENG
		'Filial do Sistema'													, ; //X3_DESCRIC
		'Sucursal del sistema'												, ; //X3_DESCSPA
		'System Branch'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)				, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)													, ; //X3_RESERV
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
		'033'																	, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'FV3'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'FV3_TIPODC'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tipo Doc.'															, ; //X3_TITULO
		'Tipo Doc.'															, ; //X3_TITSPA
		'Doc Type'																, ; //X3_TITENG
		'Tipo de Documento Hábil'											, ; //X3_DESCRIC
		'Tipo de doc.comp. financ.'											, ; //X3_DESCSPA
		'Tp Fin Clear Doc'	      											, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'ExistCpo("SX5","NL"+M->FV3_TIPODC)'								, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(133) + Chr(128)													, ; //X3_RESERV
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
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'FV3'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'FV3_NTIPDC'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		55																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Desc. Tipo'															, ; //X3_TITULO
		'Desc. Tipo'															, ; //X3_TITSPA
		'Tp Descr'																, ; //X3_TITENG
		'Descrição Tipo Documento'											, ; //X3_DESCRIC
		'Descripcion Tipo Document'											, ; //X3_DESCSPA
		'Document Tp Description'											, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
		"IIF(!INCLUI,POSICIONE('SX5', 1, xFilial('SX5') + 'NL' + FV3->FV3_TIPODC, 'X5_DESCRI'),'')", ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)													, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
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
		"POSICIONE('SX5', 1, xFilial('SX5') + 'NL' + FV3->FV3_TIPODC, 'X5_DESCRI')"	, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'FV3'																	, ; //X3_ARQUIVO
		'04'																	, ; //X3_ORDEM
		'FV3_SECAO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Seção/Aba'															, ; //X3_TITULO
		'Seccion/Sola'														, ; //X3_TITSPA
		'Sect/Tab'																, ; //X3_TITENG
		'Seção/Aba'															, ; //X3_DESCRIC
		'Seccion/Solapa'														, ; //X3_DESCSPA
		'Section/Tab'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'ExistCpo("SX5","NV"+M->FV3_SECAO)'								, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(133) + Chr(128)													, ; //X3_RESERV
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
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'FV3'																	, ; //X3_ARQUIVO
		'05'																	, ; //X3_ORDEM
		'FV3_NSECAO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		55																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Desc.Seção'															, ; //X3_TITULO
		'Desc.Seccion'														, ; //X3_TITSPA
		'Section Desc'														, ; //X3_TITENG
		'Descrição da Seção'													, ; //X3_DESCRIC
		'Descripcion de la seccion'											, ; //X3_DESCSPA
		'Section Description'												, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
		"IIF(!INCLUI,POSICIONE('SX5', 1, xFilial('SX5') + 'NV' + FV3->FV3_SECAO, 'X5_DESCRI'),'')", ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)													, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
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
		"POSICIONE('SX5', 1, xFilial('SX5') + 'NV' + FV3->FV3_SECAO, 'X5_DESCRI')"	, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'FV3'																	, ; //X3_ARQUIVO
		'06'																	, ; //X3_ORDEM
		'FV3_SITUAC'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Situação'																, ; //X3_TITULO
		'Situacion'															, ; //X3_TITSPA
		'Status'																, ; //X3_TITENG
		'Situação do DH'														, ; //X3_DESCRIC
		'Situacion del DCF'													, ; //X3_DESCSPA
		'FCD Status'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'ExistCpo("FVJ", M->FV3_SITUAC)'									, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(133) + Chr(128)													, ; //X3_RESERV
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
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'FV3'																	, ; //X3_ARQUIVO
		'07'																	, ; //X3_ORDEM
		'FV3_NSITUA'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		100																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Desc.Situa.'															, ; //X3_TITULO
		'Desc.Situa.'															, ; //X3_TITSPA
		'Status Descr'														, ; //X3_TITENG
		'Descrição da Situação'												, ; //X3_DESCRIC
		'Descripcion de la Situac.'											, ; //X3_DESCSPA
		'Status Description'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
		"Iif( !INCLUI, Posicione( 'FVJ', 1, xFilial('FVJ') + FV3->FV3_SITUAC, 'FVJ_DESCRI'), '' )", ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)													, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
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
		"Posicione( 'FVJ', 1, xFilial('FVJ') + FV3->FV3_SITUAC, 'FVJ_DESCRI')"		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	//Campos Tabela FV4
	aAdd( aSX3, { ;
		'FV4'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'FV4_FILIAL'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Filial'																, ; //X3_TITULO
		'Sucursal'																, ; //X3_TITSPA
		'Branch'																, ; //X3_TITENG
		'Filial do Sistema'													, ; //X3_DESCRIC
		'Sucursal del sistema'												, ; //X3_DESCSPA
		'System Branch'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)				, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)													, ; //X3_RESERV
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
		'033'																	, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'FV4'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'FV4_TIPODC'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tipo Doc.'															, ; //X3_TITULO
		'Tipo Doc.'															, ; //X3_TITSPA
		'Doc Tp'																, ; //X3_TITENG
		'Tipo de Documento Hábil'											, ; //X3_DESCRIC
		'Tipo de doc.comp. financ.'											, ; //X3_DESCSPA
		'Tp Fin Clear Doc'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)				, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)													, ; //X3_RESERV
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'FV4'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'FV4_SECAO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Seção/Aba'															, ; //X3_TITULO
		'Seccion/Sola'														, ; //X3_TITSPA
		'Sect/Tab'																, ; //X3_TITENG
		'Seção/Aba'															, ; //X3_DESCRIC
		'Seccion/Solapa'														, ; //X3_DESCSPA
		'Section/Tab'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)				, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)													, ; //X3_RESERV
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'FV4'																	, ; //X3_ARQUIVO
		'04'																	, ; //X3_ORDEM
		'FV4_SITUAC'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Situação'																, ; //X3_TITULO
		'Situacion'															, ; //X3_TITSPA
		'Status'																, ; //X3_TITENG
		'Situação do DH'														, ; //X3_DESCRIC
		'Situacion del DCF'													, ; //X3_DESCSPA
		'FCD Status'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)				, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)													, ; //X3_RESERV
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'FV4'																	, ; //X3_ARQUIVO
		'05'																	, ; //X3_ORDEM
		'FV4_IDCAMP'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		10																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Id. Campo'															, ; //X3_TITULO
		'Id. Campo'															, ; //X3_TITSPA
		'Field Id'																, ; //X3_TITENG
		'Id. Campo'															, ; //X3_DESCRIC
		'Id. Campo'															, ; //X3_DESCSPA
		'Field Id'																, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(133) + Chr(128)													, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		'V'																		, ; //X3_VISUAL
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'FV4'																	, ; //X3_ARQUIVO
		'06'																	, ; //X3_ORDEM
		'FV4_DSCAMP'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		30																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Descrição'															, ; //X3_TITULO
		'Descripcion'															, ; //X3_TITSPA
		'Description'															, ; //X3_TITENG
		'Descrição do Campo'													, ; //X3_DESCRIC
		'Descripcion del campo'												, ; //X3_DESCSPA
		'Field Description'													, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(133) + Chr(128)													, ; //X3_RESERV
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'FV4'																	, ; //X3_ARQUIVO
		'07'																	, ; //X3_ORDEM
		'FV4_TPCAMP'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tipo Campo'															, ; //X3_TITULO
		'Tipo campo'															, ; //X3_TITSPA
		'Field Tp'																, ; //X3_TITENG
		'Tipo de Campo'														, ; //X3_DESCRIC
		'Tipo de campo'														, ; //X3_DESCSPA
		'Field Type'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'Pertence("1234")'													, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(133) + Chr(128)													, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		'1=Caracter;2=Numérico;3=Lógico;4=Data;'							, ; //X3_CBOX
		'1=Caracter;2=Numerico;3=Logico;4=Fecha;'							, ; //X3_CBOXSPA
		'1=Character;2=Numeric;3=Logic;4=Date;'							, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'FV4'																	, ; //X3_ARQUIVO
		'08'																	, ; //X3_ORDEM
		'FV4_TAMCAM'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		3																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tamanho'																, ; //X3_TITULO
		'Tamano'																, ; //X3_TITSPA
		'Size'																	, ; //X3_TITENG
		'Tamanho do Campo'													, ; //X3_DESCRIC
		'Tamano del campo'													, ; //X3_DESCSPA
		'Field Size'															, ; //X3_DESCENG
		'999'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(133) + Chr(128)													, ; //X3_RESERV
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'FV4'																	, ; //X3_ARQUIVO
		'09'																	, ; //X3_ORDEM
		'FV4_DECCAM'															, ; //X3_CAMPO
		'N'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Decimal'																, ; //X3_TITULO
		'Decimal'																, ; //X3_TITSPA
		'Decimal'																, ; //X3_TITENG
		'Decimal do Campo'													, ; //X3_DESCRIC
		'Decimal del campo'													, ; //X3_DESCSPA
		'Field Decimal'														, ; //X3_DESCENG
		'9'																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)													, ; //X3_RESERV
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'FV4'																	, ; //X3_ARQUIVO
		'10'																	, ; //X3_ORDEM
		'FV4_OBGCAM'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Obrigatório'															, ; //X3_TITULO
		'Obligatorio'															, ; //X3_TITSPA
		'Mandatory'															, ; //X3_TITENG
		'Campo obrigatório?'													, ; //X3_DESCRIC
		'¿Campo obligatorio?'												, ; //X3_DESCSPA
		'Mandatory field?'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'Pertence("12")'														, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(133) + Chr(128)													, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		'1=Sim;2=Nao'															, ; //X3_CBOX
		'1=Si;2=No;'															, ; //X3_CBOXSPA
		'1=Yes;2=No'															, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'FV4'																	, ; //X3_ARQUIVO
		'11'																	, ; //X3_ORDEM
		'FV4_CSPCAM'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Cons. Padrão'														, ; //X3_TITULO
		'Cons. Estand'														, ; //X3_TITSPA
		'Stand Query'															, ; //X3_TITENG
		'Consulta Padrão'														, ; //X3_DESCRIC
		'Consulta estandar'													, ; //X3_DESCSPA
		'Standard Query'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)													, ; //X3_RESERV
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'FV4'																	, ; //X3_ARQUIVO
		'12'																	, ; //X3_ORDEM
		'FV4_PICCAM'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		45																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Picture'																, ; //X3_TITULO
		'Picture'																, ; //X3_TITSPA
		'Picture'																, ; //X3_TITENG
		'Picture do Campo'													, ; //X3_DESCRIC
		'Picture del campo'													, ; //X3_DESCSPA
		'Field Picture'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)													, ; //X3_RESERV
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'FV4'																	, ; //X3_ARQUIVO
		'13'																	, ; //X3_ORDEM
		'FV4_OPCOES'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		100																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Opções'																, ; //X3_TITULO
		'Opciones'																, ; //X3_TITSPA
		'Options'																, ; //X3_TITENG
		'Opções do Campo'														, ; //X3_DESCRIC
		'Opciones del campo'													, ; //X3_DESCSPA
		'Field Options'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)													, ; //X3_RESERV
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'FV4'																	, ; //X3_ARQUIVO
		'14'																	, ; //X3_ORDEM
		'FV4_STATUS'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		1																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Ativo ?'																, ; //X3_TITULO
		'¿Activo?'																, ; //X3_TITSPA
		'Active?'																, ; //X3_TITENG
		'Campo Ativo?'														, ; //X3_DESCRIC
		'¿Campo activo?'														, ; //X3_DESCSPA
		'Active Field?'														, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'Pertence("12")'														, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(133) + Chr(128)													, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		''																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		'1=Sim;2=Nao'															, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		''																		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'FV4'																	, ; //X3_ARQUIVO
		'15'																	, ; //X3_ORDEM
		'FV4_TAGXML'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		30																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tag XML'																, ; //X3_TITULO
		'Tag XML'																, ; //X3_TITSPA
		'XML Tag'																, ; //X3_TITENG
		'Tag para o XML'														, ; //X3_DESCRIC
		'Tag para el XML'														, ; //X3_DESCSPA
		'Tag for XML'															, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(133) + Chr(128)													, ; //X3_RESERV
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
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	//Campos Tabela FVH
	aAdd( aSX3, { ;
		'FVH'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'FVH_FILIAL'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Filial'																, ; //X3_TITULO
		'Sucursal'																, ; //X3_TITSPA
		'Branch'																, ; //X3_TITENG
		'Filial do Sistema'													, ; //X3_DESCRIC
		'Sucursal del sistema'												, ; //X3_DESCSPA
		'System Branch'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)				, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)													, ; //X3_RESERV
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
		'033'																	, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'FVH'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'FVH_TIPODC'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Tipo Doc.'															, ; //X3_TITULO
		'Tipo Doc.'															, ; //X3_TITSPA
		'Doc Tp'																, ; //X3_TITENG
		'Tipo de Documento Hábil'											, ; //X3_DESCRIC
		'Tipo de doc.comp. financ.'											, ; //X3_DESCSPA
		'Tp Fin Clear Doc'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'ExistCpo("SX5","NL"+M->FVH_TIPODC)'								, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''  																	, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(133) + Chr(128)													, ; //X3_RESERV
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'FVH'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'FVH_NTIPDC'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		55																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Desc. Tipo'															, ; //X3_TITULO
		'Desc. Tipo'															, ; //X3_TITSPA
		'Tp Descr'																, ; //X3_TITENG
		'Descrição Tipo Documento'											, ; //X3_DESCRIC
		'Descripcion tipo Docum.'											, ; //X3_DESCSPA
		'Document Type Description'											, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
		"IIF(!INCLUI,POSICIONE('SX5', 1, xFilial('SX5') + 'NL' + FVH->FVH_TIPODC, 'X5_DESCRI'),'')", ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)													, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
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
		"POSICIONE('SX5', 1, xFilial('SX5') + 'NL' + FVH->FVH_TIPODC, 'X5_DESCRI')"	, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'FVH'																	, ; //X3_ARQUIVO
		'04'																	, ; //X3_ORDEM
		'FVH_SECAO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Seção/Aba'															, ; //X3_TITULO
		'Seccion/Sola'														, ; //X3_TITSPA
		'Sect/Tab'																, ; //X3_TITENG
		'Seção/Aba'															, ; //X3_DESCRIC
		'Seccion/Solapa'														, ; //X3_DESCSPA
		'Section/Tab'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'ExistCpo("SX5","NV"+M->FVH_SECAO)'								, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''  																	, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(133) + Chr(128)													, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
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
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'FVH'																	, ; //X3_ARQUIVO
		'05'																	, ; //X3_ORDEM
		'FVH_NSECAO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		55																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Desc.Seção'															, ; //X3_TITULO
		'Desc.Seccion'														, ; //X3_TITSPA
		'Section Desc'														, ; //X3_TITENG
		'Descrição da Seção'													, ; //X3_DESCRIC
		'Descripcion de la seccion'											, ; //X3_DESCSPA
		'Section Description'												, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
		"IIF(INCLUI,POSICIONE('SX5', 1, xFilial('SX5') + 'NV' + FVH->FVH_SECAO, 'X5_DESCRI'),'')", ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)													, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
		''																		, ; //X3_BROWSE
		''																		, ; //X3_VISUAL
		'V'																		, ; //X3_CONTEXT
		''																		, ; //X3_OBRIGAT
		''																		, ; //X3_VLDUSER
		''																		, ; //X3_CBOX
		''																		, ; //X3_CBOXSPA
		''																		, ; //X3_CBOXENG
		''																		, ; //X3_PICTVAR
		''																		, ; //X3_WHEN
		"POSICIONE('SX5', 1, xFilial('SX5') + 'NV' + FVH->FVH_SECAO, 'X5_DESCRI')"	, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME

	//Campos Tabela FVJ
	aAdd( aSX3, { ;
		'FVJ'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'FVJ_FILIAL'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Filial'																, ; //X3_TITULO
		'Sucursal'																, ; //X3_TITSPA
		'Branch'																, ; //X3_TITENG
		'Filial do Sistema'													, ; //X3_DESCRIC
		'Sucursal del sistema'												, ; //X3_DESCSPA
		'System Branch'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)				, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)													, ; //X3_RESERV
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
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'FVJ'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'FVJ_ID'																, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Situac. Doc.'														, ; //X3_TITULO
		'Situac. Doc.'														, ; //X3_TITSPA
		'Doc Status'															, ; //X3_TITENG
		'Situação do Doc. Hábil'												, ; //X3_DESCRIC
		'Situac.doc.comp.financ.'											, ; //X3_DESCSPA
		'Status Fin Clear Doc'												, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'ExistChav("FVJ")'													, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(176)				, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(133) + Chr(128)													, ; //X3_RESERV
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
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'FVJ'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'FVJ_DESCRI'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		100																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Desc.Situac.'														, ; //X3_TITULO
		'Desc.Situac.'														, ; //X3_TITSPA
		'Status Desc'															, ; //X3_TITENG
		'Descrição da Situação'												, ; //X3_DESCRIC
		'Descripcion de la situac.'											, ; //X3_DESCSPA
		'Status Description'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(133) + Chr(128)													, ; //X3_RESERV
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
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	//Campos Tabela FVK
	aAdd( aSX3, { ;
		'FVK'																	, ; //X3_ARQUIVO
		'01'																	, ; //X3_ORDEM
		'FVK_FILIAL'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		8																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Filial'																, ; //X3_TITULO
		'Sucursal'																, ; //X3_TITSPA
		'Branch'																, ; //X3_TITENG
		'Filial do Sistema'													, ; //X3_DESCRIC
		'Sucursal del sistema'												, ; //X3_DESCSPA
		'System Branch'														, ; //X3_DESCENG
		''																		, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128)				, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(128) + Chr(128)													, ; //X3_RESERV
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
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'FVK'																	, ; //X3_ARQUIVO
		'02'																	, ; //X3_ORDEM
		'FVK_SECAO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Seção/Aba'															, ; //X3_TITULO
		'Seccion/Sol'															, ; //X3_TITSPA
		'Section/Tab'															, ; //X3_TITENG
		'Seção/Aba'															, ; //X3_DESCRIC
		'Seccion/Solapa'														, ; //X3_DESCSPA
		'Section/Tab'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'ExistCpo("SX5", "NV"+M->FVK_SECAO)'								, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(133) + Chr(128)													, ; //X3_RESERV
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
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'FVK'																	, ; //X3_ARQUIVO
		'03'																	, ; //X3_ORDEM
		'FVK_NSECAO'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		55																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Desc.Seção'															, ; //X3_TITULO
		'Desc.Seccion'														, ; //X3_TITSPA
		'Section Desc'														, ; //X3_TITENG
		'Descrição da Seção'													, ; //X3_DESCRIC
		'Descripcion de la seccion'											, ; //X3_DESCSPA
		'Section Description'												, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
		"Iif( !INCLUI, Posicione( 'SX5', 1, xFilial('SX5') + 'NV' + M->FVK_SECAO, 'X5_DESCRI'),'')", ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)													, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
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
		"Posicione ( 'SX5', 1, xFilial('SX5') + 'NV' + M->FVK_SECAO, 'X5_DESCRI')"	, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'FVK'																	, ; //X3_ARQUIVO
		'04'																	, ; //X3_ORDEM
		'FVK_SITUAC'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		6																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Situação'																, ; //X3_TITULO
		'Situacion'															, ; //X3_TITSPA
		'Status'																, ; //X3_TITENG
		'Situação do DH'														, ; //X3_DESCRIC
		'Situacion del DCF'													, ; //X3_DESCSPA
		'FCD Status'															, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		'ExistCpo("FVJ", M->FVK_SITUAC)'									, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
		''																		, ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(133) + Chr(128)													, ; //X3_RESERV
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
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	aAdd( aSX3, { ;
		'FVK'																	, ; //X3_ARQUIVO
		'05'																	, ; //X3_ORDEM
		'FVK_NSITUA'															, ; //X3_CAMPO
		'C'																		, ; //X3_TIPO
		100																		, ; //X3_TAMANHO
		0																		, ; //X3_DECIMAL
		'Desc.Situa.'															, ; //X3_TITULO
		'Desc.Situa.'															, ; //X3_TITSPA
		'Status Descr'														, ; //X3_TITENG
		'Descrição da Situação'												, ; //X3_DESCRIC
		'Descripcion de la situac.'											, ; //X3_DESCSPA
		'Status Description'													, ; //X3_DESCENG
		'@!'																	, ; //X3_PICTURE
		''																		, ; //X3_VALID
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(128) + ;
		Chr(128) + Chr(128) + Chr(128) + Chr(128) + Chr(160)				, ; //X3_USADO
		"Iif( !INCLUI, Posicione( 'FVJ', 1, xFilial('FVJ') + FVK->FVK_SITUAC, 'FVJ_DESCRI'), '' )", ; //X3_RELACAO
		''																		, ; //X3_F3
		1																		, ; //X3_NIVEL
		Chr(132) + Chr(128)													, ; //X3_RESERV
		''																		, ; //X3_CHECK
		''																		, ; //X3_TRIGGER
		''																		, ; //X3_PROPRI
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
		"Posicione( 'FVJ', 1, xFilial('FVJ') + FVK->FVK_SITUAC, 'FVJ_DESCRI')"		, ; //X3_INIBRW
		''																		, ; //X3_GRPSXG
		''																		, ; //X3_FOLDER
		''																		, ; //X3_CONDSQL
		''																		, ; //X3_CHKSQL
		'N'																		, ; //X3_IDXSRV
		''																		, ; //X3_ORTOGRA
		''																		, ; //X3_TELA
		'1'																		, ; //X3_POSLGT
		'N'																		, ; //X3_IDXFLD
		''																		, ; //X3_AGRUP
		'N'																		, ; //X3_MODAL
		'S'																		} ) //X3_PYME
	
	//Atualizando dicionário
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
		//Verifica se o campo faz parte de um grupo e ajusta tamanho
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
			//Busca ultima ocorrencia do alias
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
				If     nJ == nPosOrd  //Ordem
					SX3->( FieldPut( FieldPos( aEstrut[nJ][1] ), cSeqAtu ) )
	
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

@author Pedro Alencar
@since 06/11/2014
@obs Gerado por EXPORDIC - V.4.22.10.7 EFS / Upd. V.4.19.12 EFS
@version P11.80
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
	
	//Tabela FV3
	aAdd( aSIX, { ;
		'FV3'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'FV3_FILIAL+FV3_TIPODC+FV3_SECAO+FV3_SITUAC'						, ; //CHAVE
		'Tipo Doc. + Seção/Aba + Situação'									, ; //DESCRICAO
		'Tipo Doc. + Seccion/Sola + Situacion'								, ; //DESCSPA
		'Doc Tp + Sect/Tab + Status'										, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//Tabela FV4
	aAdd( aSIX, { ;
		'FV4'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'FV4_FILIAL+FV4_TIPODC+FV4_SECAO+FV4_SITUAC+FV4_IDCAMP'			, ; //CHAVE
		'Tipo Doc. + Seção/Aba + Situação + Id. Campo'					, ; //DESCRICAO
		'Tipo Doc. + Seccion/Sola + Situacion + Id. Campo'				, ; //DESCSPA
		'Doc Tp + Sect/Tab + Status + Field Id'							, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//Tabela FVH
	aAdd( aSIX, { ;
		'FVH'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'FVH_FILIAL+FVH_TIPODC+FVH_SECAO'									, ; //CHAVE
		'Tipo Doc. + Seção/Aba'												, ; //DESCRICAO
		'Tipo Doc. + Seccion/Sola'											, ; //DESCSPA
		'Doc Tp + Sect/Tab'													, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//Tabela FVJ 
	aAdd( aSIX, { ;
		'FVJ'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'FVJ_FILIAL+FVJ_ID'													, ; //CHAVE
		'Situac. Doc.'														, ; //DESCRICAO
		'Situac. Doc.'														, ; //DESCSPA
		'Doc Status'															, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//Tabela FVK
	aAdd( aSIX, { ;
		'FVK'																	, ; //INDICE
		'1'																		, ; //ORDEM
		'FVK_FILIAL+FVK_SECAO+FVK_SITUAC'									, ; //CHAVE
		'Seção/Aba + Situação'												, ; //DESCRICAO
		'Seccion/Sola + Situacion'											, ; //DESCSPA
		'Section/Tab + Status'												, ; //DESCENG
		'S'																		, ; //PROPRI
		''																		, ; //F3
		''																		, ; //NICKNAME
		'S'																		} ) //SHOWPESQ
	
	//Atualizando dicionário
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
				lDelInd := .T. //Se for alteração precisa apagar o indice do banco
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
/*/{Protheus.doc} FSAtuSXB
Função de processamento da gravação do SXB - Consultas Padrao

@author Pedro Alencar
@since 06/11/2014
@obs Gerado por EXPORDIC - V.4.22.10.7 EFS / Upd. V.4.19.12 EFS
@version P11.80
/*/
//--------------------------------------------------------------------
Static Function FSAtuSXB()
	Local aEstrut   := {}
	Local aSXB      := {}
	Local cAlias    := ""
	Local nI        := 0
	Local nJ        := 0
	
	AutoGrLog( STR0055 + " SXB" + CRLF ) //"Ínicio da Atualização"
	
	aEstrut := { "XB_ALIAS"  , "XB_TIPO"   , "XB_SEQ"    , "XB_COLUNA" , "XB_DESCRI" , "XB_DESCSPA", "XB_DESCENG", ;
	             "XB_WCONTEM", "XB_CONTEM" }
	
	//Consulta FVJ
	aAdd( aSXB, { 'FVJ', '1', '01', 'DB', 'Situação DH', 'Situacion DCF', 'FCD Status', '', 'FVJ' } )	
	aAdd( aSXB, { 'FVJ', '2', '01', '01', 'Situac. Doc.', 'Situac. Doc.', 'Doc. Status', '', '' } )
	aAdd( aSXB, { 'FVJ', '4', '01', '01', 'Situac. Doc.', 'Situac. Doc.', 'Doc. Status', '', 'FVJ_ID' } )
	aAdd( aSXB, { 'FVJ', '4', '01', '02', 'Desc.Situac.', 'Desc.Situac.', 'Status Desc.', '', 'FVJ_DESCRI' } )
	aAdd( aSXB, { 'FVJ', '5', '01', '', '', '', '', '', 'FVJ->FVJ_ID' } )
	aAdd( aSXB, { 'FVJ', '6', '01', '', '', '', '', '', '#FiltraFVJ()' } )

	//Atualizando dicionário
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
				//Verifica todos os campos
				For nJ := 1 To Len( aSXB[nI] )
					//Se o campo estiver diferente da estrutura
					If aEstrut[nJ] == SXB->( FieldName( nJ ) ) .AND. ;
						!StrTran( AllToChar( SXB->( FieldGet( nJ ) ) ), " ", "" ) == ;
						 StrTran( AllToChar( aSXB[nI][nJ]            ), " ", "" )
	
						RecLock( "SXB", .F. )
						FieldPut( FieldPos( aEstrut[nJ] ), aSXB[nI][nJ] )
						dbCommit()
						MsUnLock()
	
						If !( aSXB[nI][1] $ cAlias )
							cAlias += aSXB[nI][1] + "/"
							AutoGrLog( STR0095 + aSXB[nI][1] ) //"Foi alterada a consulta padrão "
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
/*/{Protheus.doc} FSAtuSX5
Função de processamento da gravação do SX5 - Indices

@author Pedro Alencar
@since 06/11/2014
@obs Gerado por EXPORDIC - V.4.22.10.7 EFS / Upd. V.4.19.12 EFS
@version P11.80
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

	//Tabela 00	
	aAdd( aSX5, { '  ', '00', 'NL', 'Tipo de Documento', 'Tipo de documento', 'Document Type' } )
	aAdd( aSX5, { '  ', '00', 'NV', 'Seção Documento Hábil', 'Seccion doc.comp.financ.', 'Fin Clear Doc Section' } )
	
	//Tabela NL
	aAdd( aSX5, { '  ', 'NL', 'DT', 'Documento de Devolução / Recolhimento', 'Documento de devolucion / Pago', 'Payment/Return Document' } )		
	aAdd( aSX5, { '  ', 'NL', 'FL', 'Folha de Pagamento', 'Planilla de haberes', 'Payroll' } )	
	aAdd( aSX5, { '  ', 'NL', 'NP', 'Nota de Pagamento', 'Factura de pago', 'Payment Invoice' } )
	aAdd( aSX5, { '  ', 'NL', 'PC', 'Processo Administrativo', 'Proceso administrativo', 'Administrative Process' } )
	aAdd( aSX5, { '  ', 'NL', 'RB', 'Reembolso de Despesa', 'Reembolso de gasto', 'Expense Reimbursement' } )	
	aAdd( aSX5, { '  ', 'NL', 'RP', 'Recibo de Pagamento', 'Recibo de pago', 'Payment Receipt' } )
	aAdd( aSX5, { '  ', 'NL', 'SF', 'Suprimentos de Fundos', 'Suministros de fondos', 'Funds Supplies' } ) 
	aAdd( aSX5, { '  ', 'NL', 'TF', 'Transferências Financeiras', 'Transferencias financieras', 'Financial Transfers' } )
			
	//Tabela NV
	aAdd( aSX5, { '  ', 'NV', '000001', 'DADOS BÁSICOS', 'DATOS BASICOS', 'BASIC DATA' } )
	aAdd( aSX5, { '  ', 'NV', '000002', 'PRINCIPAL COM ORÇAMENTO', 'CAPITAL CON PRESUPUESTO', 'PRINCIPAL WITH ESTIMATE' } )
	aAdd( aSX5, { '  ', 'NV', '000003', 'PRINCIPAL SEM ORÇAMENTO', 'CAPITAL SIN PRESUPUESTO', 'PRINCIPAL WITHOUT ESTIMATE' } )
	aAdd( aSX5, { '  ', 'NV', '000004', 'CRÉDITO', 'CREDITO', 'CREDIT' } )
	aAdd( aSX5, { '  ', 'NV', '000005', 'OUTROS LANÇAMENTOS', 'OTROS REGISTROS', 'OTHER ENTRIES' } )
	aAdd( aSX5, { '  ', 'NV', '000006', 'DEDUÇÃO', 'DEDUCCION', 'DEDUCTION' } )
	aAdd( aSX5, { '  ', 'NV', '000007', 'ENCARGOS', 'CARGAS', 'CHARGES' } )
	aAdd( aSX5, { '  ', 'NV', '000008', 'DESPESA A ANULAR', 'GASTO P ANULAR', 'EXPENSE TO BE VOIDED' } )
	aAdd( aSX5, { '  ', 'NV', '000009', 'COMPENSAÇÃO', 'COMPENSACION', 'COMPENSATION' } )
	aAdd( aSX5, { '  ', 'NV', '000010', 'DADOS DE PAGAMENTO', 'DATOS DE PAGO', 'PAYMENT DATA' } )
	
	//Atualizando dicionário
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
/*/{Protheus.doc} FSAtuSX9
Função de processamento da gravação do SX9 - Relacionamento

@author Pedro Alencar
@since 06/11/2014
@obs Gerado por EXPORDIC - V.4.22.10.7 EFS / Upd. V.4.19.12 EFS
@version P11.80
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX9()
	Local aEstrut   := {}
	Local aSX9      := {}
	Local cAlias    := ""
	Local nI        := 0
	Local nJ        := 0
	Local nTamSeek  := Len( SX9->X9_DOM )
	
	AutoGrLog( STR0055 + " SX9" + CRLF ) //"Ínicio da Atualização"
	
	aEstrut := { "X9_DOM"    , "X9_IDENT"  , "X9_CDOM"   , "X9_EXPDOM" , "X9_EXPCDOM", "X9_PROPRI" , "X9_LIGDOM" , ;
	             "X9_LIGCDOM", "X9_CONDSQL", "X9_USEFIL" , "X9_VINFIL" , "X9_CHVFOR" , "X9_ENABLE" }
	
	//Domínio FVJ
	aAdd( aSX9, { 'FVJ', '001', 'FV3', 'FVJ_ID', 'FV3_SITUAC', 'S', '1', 'N', '', 'S', 'S', 'S', 'S' } )	
	aAdd( aSX9, { 'FVJ', '002', 'FV4', 'FVJ_ID', 'FV4_SITUAC', 'S', '1', 'N', '', 'S', 'S', 'S', 'S' } )	
	aAdd( aSX9, { 'FVJ', '003', 'FVK', 'FVJ_ID', 'FVK_SITUAC', 'S', '1', 'N', '', 'S', 'S', 'S', 'S' } )
	
	//Domínio SX5
	aAdd( aSX9, { 'SX5', '003', 'FV3', 'X5_TABELA+X5_CHAVE', "'NV' + FV3_SECAO", 'S', '1', 'N', '', 'S', 'S', 'S', 'S' } )
	aAdd( aSX9, { 'SX5', '005', 'FV4', 'X5_TABELA+X5_CHAVE', "'NV' + FV4_SECAO", 'S', '1', 'N', '', 'S', 'S', 'S', 'S' } )
	aAdd( aSX9, { 'SX5', '008', 'FVH', 'X5_TABELA+X5_CHAVE', "'NV' + FVH_SECAO", 'S', '1', 'N', '', 'S', 'S', 'S', 'S' } )
	aAdd( aSX9, { 'SX5', '009', 'FVK', 'X5_TABELA+X5_CHAVE', "'NV' + FVK_SECAO", 'S', '1', 'N', '', 'S', 'S', 'S', 'S' } )
		
	//Atualizando dicionário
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
	
			AutoGrLog( STR0113 + aSX9[nI][1] + "/" + aSX9[nI][3] ) //"Foi incluído o relacionamento "
			oProcess:IncRegua2( STR0114 ) //"Atualizando Arquivos (SX9)..."
		EndIf
	Next nI
	
	AutoGrLog( CRLF + STR0060 + " SX9" + CRLF + Replicate( "-", 128 ) + CRLF ) //"Final da Atualização"
Return NIL

//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuHlp
Função de processamento da gravação dos Helps de Campos

@author Pedro Alencar
@since 06/11/2014
@obs Gerado por EXPORDIC - V.4.22.10.7 EFS / Upd. V.4.19.12 EFS
@version P11.80
/*/
//--------------------------------------------------------------------
Static Function FSAtuHlp()
	Local aHlpPor := {}
	Local aHlpEng := {}
	Local aHlpSpa := {}
	
	AutoGrLog( STR0055 + " " + STR0137 + CRLF ) //"Ínicio da Atualização"###"Helps de Campos"
		
	oProcess:IncRegua2( STR0115 ) //"Atualizando Helps de Campos ..."
	
	//================
	//Helps Tabela FV3
	//================
	
	//FV3_FILIAL
	aHlpPor := { 'Filial do sistema' }
	aHlpSpa := { 'Sucursal del sistema' }
	aHlpEng := { 'System branch' }	
	
	PutHelp( "PFV3_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
	AutoGrLog( STR0116 + "FV3_FILIAL" ) //"Atualizado o Help do campo "
	
	//FV3_TIPODC
	aHlpPor := { 'Código de identificação do tipo de', 'documento hábil a ser manipulado no', ;
		          'cadastro de documento hábil.' }
	aHlpSpa := { 'Codigo de identificacion del tipo de documento', 'de compensación financiera que se', ;
		          'manejara en el archivo de documento de', 'compensación financiera.' }
	aHlpEng := { 'Identification code of finantial clearing', 'document type to be handled in finantial', ; 
		          'clearing document register.' }
	
	PutHelp( "PFV3_TIPODC", aHlpPor, aHlpEng, aHlpSpa, .T. )
	AutoGrLog( STR0116 + "FV3_TIPODC" ) //"Atualizado o Help do campo "
	
	//FV3_NTIPDC
	aHlpPor := { 'Descrição do tipo de documento hábil a', 'ser manipulado no cadastro de documento', ;
		          'hábil.' }
	aHlpSpa := { 'Descripcion del tipo de documento de compensación', 'financiera que se manejara en el archivo', ;
		          'de documento de compensación financiera.' }
	aHlpEng := { 'Description of finantial clearing document', 'type to be handled in finantial', ;
		          'clearing document register.' }
	
	PutHelp( "PFV3_NTIPDC", aHlpPor, aHlpEng, aHlpSpa, .T. )
	AutoGrLog( STR0116 + "FV3_NTIPDC" ) //"Atualizado o Help do campo "
	
	//FV3_SECAO
	aHlpPor := { 'Seção/Aba do cadastro do documento hábil', 'que define em qual parte do formulário', ;
		          'um campo será exibido no documento', 'hábil.' }
	aHlpSpa := { 'Seccion/Solapa del archivo del documento de', 'compensación financiera que define en', ;
		          'que parte del formulario se mostrara un', 'campo en el documento de compensación financiera.' }
	aHlpEng := { 'Section/Tab of finantial clearing document', 'register which defines where on a form a field', ;
		          'is displayed in the finantial clearing', 'document.' }
	
	PutHelp( "PFV3_SECAO ", aHlpPor, aHlpEng, aHlpSpa, .T. )
	AutoGrLog( STR0116 + "FV3_SECAO" ) //"Atualizado o Help do campo "
	
	//FV3_NSECAO
	aHlpPor := { 'Descrição da Seção/Aba do cadastro do', 'documento hábil que define em qual parte', ; 
	             'do formulário um campo será exibido no', 'documento hábil.' }
	aHlpSpa := { 'Descripcion de la seccion/Solapa del archivo del', 'documento de compensación financiera que', ;
		          'define en que parte del formulario', 'se mostrara un campo en el documento', ;
		          'de compensación financiera.' }
	aHlpEng := { 'Description of Section/Tab of finantial', 'clearing document register which defines where', ;
		          'on a form a field is displayed in the', 'finantial clearing document.' }
	
	PutHelp( "PFV3_NSECAO", aHlpPor, aHlpEng, aHlpSpa, .T. )
	AutoGrLog( STR0116 + "FV3_NSECAO" ) //"Atualizado o Help do campo "
	
	//FV3_SITUAC
	aHlpPor := { 'Situação que define o comportamento do', 'documento hábil.' }
	aHlpSpa := { 'Situacion que define el comportamiento del', 'documento de compensación financiera.' }
	aHlpEng := { 'Status which defines finantial clearing', 'document behavior.' }
	
	PutHelp( "PFV3_SITUAC", aHlpPor, aHlpEng, aHlpSpa, .T. )
	AutoGrLog( STR0116 + "FV3_SITUAC" ) //"Atualizado o Help do campo "
	
	//FV3_NSITUA
	aHlpPor := { 'Descrição da Situação que define o', 'comportamento do documento hábil.' }
	aHlpSpa := { 'Descripcion de la situacion que define el', 'comportamiento del documento de', ;
		          'compensación financiera.' }
	aHlpEng := { 'Description of Status which defines', 'finantial clearing document behavior.' }
	
	PutHelp( "PFV3_NSITUA", aHlpPor, aHlpEng, aHlpSpa, .T. )
	AutoGrLog( STR0116 + "FV3_NSITUA" ) //"Atualizado o Help do campo "
	
	//================
	//Helps Tabela FV4
	//================
	
	//FV4_FILIAL
	aHlpPor := { 'Filial do sistema' }
	aHlpSpa := { 'Sucursal del sistema' }
	aHlpEng := { 'System branch' }
	
	PutHelp( "PFV4_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
	AutoGrLog( STR0116 + "FV4_FILIAL" ) //"Atualizado o Help do campo "
	
	//FV4_TIPODC
	aHlpPor := { 'Código de identificação do tipo de', 'documento hábil a ser manipulado no', ;
		          'cadastro de documento hábil.' }
	aHlpSpa := { 'Codigo de identificacion del tipo de documento', 'de compensación financiera que se manejara', ;
		          'en el archivo de documento de compensación', 'financiera.' }
	aHlpEng := { 'Identification code of finantial clearing', 'document type to be handled in finantial', ;
		          'clearing document register.' }
	
	PutHelp( "PFV4_TIPODC", aHlpPor, aHlpEng, aHlpSpa, .T. )
	AutoGrLog( STR0116 + "FV4_TIPODC" ) //"Atualizado o Help do campo "
	
	//FV4_SECAO
	aHlpPor := { 'Seção/Aba do cadastro do documento hábil', 'que define em qual parte do formulário', ;
	             'um campo será exibido no documento', 'hábil.' }
	aHlpSpa := { 'Seccion/Solapa del archivo del documento', 'de compensación financiera que define en', ;
		          'que parte del formulario se mostrara un', 'campo en el documento de compensación', 'financiera.' }
	aHlpEng := { 'Section/Tab of finantial clearing document', 'register which defines where on a form', ;
		          'a field is displayed in the finantial', 'clearing document.' }
	
	PutHelp( "PFV4_SECAO ", aHlpPor, aHlpEng, aHlpSpa, .T. )
	AutoGrLog( STR0116 + "FV4_SECAO" ) //"Atualizado o Help do campo "
	
	//FV4_SITUAC
	aHlpPor := { 'Situação que define o comportamento do', 'documento hábil.' }
	aHlpSpa := { 'Situacion que define el comportamiento del', 'documento de compensación financiera.' }
	aHlpEng := { 'Status which defines finantial clearing', 'document behavior.' }
	
	PutHelp( "PFV4_SITUAC", aHlpPor, aHlpEng, aHlpSpa, .T. )
	AutoGrLog( STR0116 + "FV4_SITUAC" ) //"Atualizado o Help do campo "
	
	//FV4_IDCAMP
	aHlpPor := { 'Código identificador do campo do', 'formulário do cadastro de situações do', ;
	             'documento hábil.' }
	aHlpSpa := { 'Codigo identificador del campo del formulario del', 'archivo de situaciones del documento', ;
		          'de compensación financiera.' }
	aHlpEng := { 'identifier code of field of finantial clearing', 'document status register form.' }
	
	PutHelp( "PFV4_IDCAMP", aHlpPor, aHlpEng, aHlpSpa, .T. )
	AutoGrLog( STR0116 + "FV4_IDCAMP" ) //"Atualizado o Help do campo "
	
	//FV4_DSCAMP
	aHlpPor := { 'Descrição que será exibida no título do', 'campo no formulário do cadastro do', ;
	 	   		   'documento hábil.' }
	aHlpSpa := { 'Descripcion que se mostrara en el titulo del', 'campo en el formulario del archivo del', ;
		          'documento de compensación financiera.' }
	aHlpEng := { 'Description to be displayed in the title of the form', 'field of the finantial clearing', ;
		          'document register.' }
	
	PutHelp( "PFV4_DSCAMP", aHlpPor, aHlpEng, aHlpSpa, .T. )
	AutoGrLog( STR0116 + "FV4_DSCAMP" ) //"Atualizado o Help do campo "
	
	//FV4_TPCAMP
	aHlpPor := { 'Definição do tipo de dado que será', 'armazenado para este campo que está', ;
	             'sendo criado para ser exibido no', 'formulário do cadastro de documento', ;
	             'hábil.' }
	aHlpSpa := { 'Definicion del tipo de dato que se almacenara', 'para este campo que se esta creando para', ;
		          'mostrarse en el formulario del archivo de', 'documento de compensación financiera.' }
	aHlpEng := { 'Definition of the datum type to be stored for this', 'field created to be shown on the', ;
		          'finantial clearing document', 'register form.' }
	
	PutHelp( "PFV4_TPCAMP", aHlpPor, aHlpEng, aHlpSpa, .T. )
	AutoGrLog( STR0116 + "FV4_TPCAMP" ) //"Atualizado o Help do campo "
	
	//FV4_TAMCAM
	aHlpPor := { 'Definição do tamanho do dado que será', 'armazenado para este campo que está', ;
	             'sendo criado para ser exibido no', 'formulário do cadastro de documento', 'hábil.' }
	aHlpSpa := { 'Definicion del tamano del dato que se', 'almacenara para este campo que se esta', ;
		          'creando para mostrase en el formulario del', 'archivo de documento de compensación', 'financiera.' }
	aHlpEng := { 'Definition of the datum size to be stored for this', 'field created to be shown on the', ;
		          'finantial clearing document register', 'form.' }
	
	PutHelp( "PFV4_TAMCAM", aHlpPor, aHlpEng, aHlpSpa, .T. )
	AutoGrLog( STR0116 + "FV4_TAMCAM" ) //"Atualizado o Help do campo "
	
	//FV4_DECCAM
	aHlpPor := { 'Definição do tamanho do decimal do dado', 'quando o campo é do tipo numérico, que', ;
	             'será armazenado para este campo que está', 'sendo criado para ser exibido no', ;
	             'formulário do cadastro de documento', 'hábil.' }
	aHlpSpa := { 'Definicion del tamano del decimal del dato si el', 'campo es del tipo numerico, que se almacenara', ;
		          'para este campo que se esta creando para', 'mostrarse en el formulario del archivo de', ;
		          'documento de compensación financiera.' }
	aHlpEng := { 'Definition of the datum decimal size when the', 'field is of numeric type, to be stored for this field', ;
	             'created to be shown on the finantial', 'clearing document register form.' }
	
	PutHelp( "PFV4_DECCAM", aHlpPor, aHlpEng, aHlpSpa, .T. )
	AutoGrLog( STR0116 + "FV4_DECCAM" ) //"Atualizado o Help do campo "
	
	//FV4_OBGCAM
	aHlpPor := { 'Definição se o campo que está sendo', 'criado para ser exibido no formulário do', ;
	             'cadastro de documento hábil será', 'obrigatório.' }
	aHlpSpa := { 'Define si el campo que se esta creando para', 'mostrase en el formulario del archivo de', ;
		          'documento de compensación financiera', 'sera obligatorio.' }
	aHlpEng := { 'Definition whether the field created to be shown', 'on the finantial clearing document', ; 
		          'register form is required.' }
	
	PutHelp( "PFV4_OBGCAM", aHlpPor, aHlpEng, aHlpSpa, .T. )
	AutoGrLog( STR0116 + "FV4_OBGCAM" ) //"Atualizado o Help do campo "
	
	//FV4_CSPCAM
	aHlpPor := { 'Definição da consulta padrão que será', 'utilizada para seleção do dado que será', ;
	             'armazenado para este campo que está', 'sendo criado para ser exibido no', ;
	             'formulário do cadastro de documento', 'hábil.' }
	aHlpSpa := { 'Definicion de la consulta estandar que se', 'utilizara para seleccion del dato que se', ;
		          'almacenara para este campo que se esta', 'creando para mostrarse en el formulario del', ;
		          'archivo de documento de compensación', 'financiera.' }
	aHlpEng := { 'Definition of the default query used to select the', 'datum to be stored for this field created to be', ;
		          'shown on the finantial clearing', 'document register form.' }
	
	PutHelp( "PFV4_CSPCAM", aHlpPor, aHlpEng, aHlpSpa, .T. )
	AutoGrLog( STR0116 + "FV4_CSPCAM" ) //"Atualizado o Help do campo "
	
	//FV4_PICCAM
	aHlpPor := { 'Definição da picture que será utilizada', 'para formatar o dado na sua digitação no', ;
	             'campo, e que será armazenado para este', 'campo que está sendo criado para ser', ;
	             'exibido no formulário do cadastro de', 'documento hábil.' }
	aHlpSpa := { 'Definicion de la picture que se utilizara para', 'formatear el dato en su digitacion en el campo y', ;
		          'que se almacenara para este campo que se', 'esta creando para mostrarse en el formulario', ;
		          'del archivo de documento de compensación', 'financiera.' }
	aHlpEng := { 'Definition of the picture used to format the datum', 'when typed in the field, to be stored for this fiel', ;
		          'created to be shown on the finantial', 'clearing document register form.' }
	
	PutHelp( "PFV4_PICCAM", aHlpPor, aHlpEng, aHlpSpa, .T. )
	AutoGrLog( STR0116 + "FV4_PICCAM" ) //"Atualizado o Help do campo "
	
	//FV4_OPCOES
	aHlpPor := { 'Definição das opções do combobox que', 'será utilizado para formatar o dado na', ;
	             'sua sele]ção no campo, e que será', 'armazenado para este campo que está', ;
	             'sendo criado para ser exibido no', 'formulário do cadastro de documento', 'hábil.' }
	aHlpSpa := { 'Definicion de las opciones del combobox que se', 'utilizara para formatear el dato en su seleccion', ;
		          'en el campo y que se almacenara para este', 'campo que se esta creando para mostrarse en', ;
		          'el formulario del archivo de documento', 'de compensación financiera.' }
	aHlpEng := { 'Definition of the combobox options used to', 'format the datum when selected in the field, to', ;
		          'be stored for this field created to be shown on', 'the finantial clearing document', 'register form.' }
	
	PutHelp( "PFV4_OPCOES", aHlpPor, aHlpEng, aHlpSpa, .T. )
	AutoGrLog( STR0116 + "FV4_OPCOES" ) //"Atualizado o Help do campo "
	
	//FV4_STATUS
	aHlpPor := { 'Definição se o campo está ativo e se', 'será exibido no formulário do cadastro', ;
	             'de documento hábil.' }
	aHlpSpa := { 'Define si el campo esta activo y si se mostrara', 'en el formulario del archivo de documento de', ;
		          'compensación financiera.' }
	aHlpEng := { 'Definition whether the field is active and will be', 'shown on the finantial clearing document', ;
		          'register form.' }
	
	PutHelp( "PFV4_STATUS", aHlpPor, aHlpEng, aHlpSpa, .T. )
	AutoGrLog( STR0116 + "FV4_STATUS" ) //"Atualizado o Help do campo "
	
	//FV4_TAGXML
	aHlpPor := { 'Tag que será utilizada para passar o', 'valor do campo no XML.' }
	aHlpSpa := { 'Tag que se utilizara para informar el valor del', 'campo en el XML.' }
	aHlpEng := { 'Tag to be used to transfer field value in XML.' }
	
	PutHelp( "PFV4_TAGXML", aHlpPor, aHlpEng, aHlpSpa, .T. )
	AutoGrLog( STR0116 + "FV4_TAGXML" ) //"Atualizado o Help do campo "
	
	//================
	//Helps Tabela FVH
	//================
	
	//FVH_FILIAL
	aHlpPor := { 'Filial do sistema' }
	aHlpSpa := { 'Sucursal del sistema' }
	aHlpEng := { 'System branch' }
	
	PutHelp( "PFVH_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
	AutoGrLog( STR0116 + "FVH_FILIAL" ) //"Atualizado o Help do campo "
	
	//FVH_TIPODC
	aHlpPor := { 'Código de identificação do tipo de', 'documento hábil a ser manipulado no', ;
		          'cadastro de documento hábil.' }
	aHlpSpa := { 'Codigo de identificacion del tipo de documento', 'de compensación financiera que se', ;
		          'manejara en el archivo de documento', 'de compensación financiera.' }
	aHlpEng := { 'Identification code of finantial', 'clearing document type to be handled', ;
		          'in finantial clearing document', 'register.' }
	
	PutHelp( "PFVH_TIPODC", aHlpPor, aHlpEng, aHlpSpa, .T. )
	AutoGrLog( STR0116 + "FVH_TIPODC" ) //"Atualizado o Help do campo "
	
	//FVH_NTIPDC
	aHlpPor := { 'Descrição do tipo de documento hábil a', 'ser manipulado no cadastro de documento', 'hábil.' }
	aHlpSpa := { 'Descripcion del tipo de documento de', 'compensación financiera que se manejara', ;
		          'en el archivo de documento de', 'compensación financiera.' }
	aHlpEng := { 'Description of finantial clearing', 'document type to be handled in finantial', ;
		          'clearing document register.' }
	
	PutHelp( "PFVH_NTIPDC", aHlpPor, aHlpEng, aHlpSpa, .T. )
	AutoGrLog( STR0116 + "FVH_NTIPDC" ) //"Atualizado o Help do campo "
	
	//FVH_SECAO
	aHlpPor := { 'Seção/Aba do cadastro do documento hábil', 'que define em qual parte do formulário', ;
	             'um campo será exibido no documento', 'hábil.' }
	aHlpSpa := { 'Seccion/Solapa del archivo del documento de', 'compensación financiera que define en', ;
		          'que parte del formulario se mostrara un', 'campo en el documento de compensación', 'financiera.' }
	aHlpEng := { 'Section/Tab of finantial clearing', 'document register which defines where', ;
		          'on a form a field is displayed in the', 'finantial clearing document.' }
	
	PutHelp( "PFVH_SECAO ", aHlpPor, aHlpEng, aHlpSpa, .T. )
	AutoGrLog( STR0116 + "FVH_SECAO" ) //"Atualizado o Help do campo "
	
	//FVH_NSECAO
	aHlpPor := { 'Descrição da Seção/Aba do cadastro do', 'documento hábil que define em qual parte', ;
	             'do formulário um campo será exibido no', 'documento hábil.' }
	aHlpSpa := { 'Descripcion de la seccion/Solapa del archivo del', 'documento de compensación financiera que', ;
		          'define en que parte del formulario se', 'mostrara un campo en el documento', ;
		           'de compensación financiera.' }
	aHlpEng := { 'Description of Section/Tab of finantial', 'clearing document register which', ;
		          'defines where on a form a field is', 'displayed in the finantial clearing', 'document.' }
	
	PutHelp( "PFVH_NSECAO", aHlpPor, aHlpEng, aHlpSpa, .T. )
	AutoGrLog( STR0116 + "FVH_NSECAO" ) //"Atualizado o Help do campo "
	
	//================
	//Helps Tabela FVJ
	//================
		
	//FVJ_FILIAL
	aHlpPor := { 'Filial do sistema' }
	aHlpSpa := { 'Sucursal del sistema' }
	aHlpEng := { 'System branch' }
	
	PutHelp( "PFVJ_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
	AutoGrLog( STR0116 + "FVJ_FILIAL" ) //"Atualizado o Help do campo "
	
	//FVJ_ID
	aHlpPor := { 'Código de identificação da situação que', 'define o comportamento do documento', 'hábil.' }
	aHlpSpa := { 'Codigo de identificacion de la situacion que', 'define el comportamiento del documento', ;
		          'de compensación financiera.' }
	aHlpEng := { 'Identification code of status that defines', 'finantial clearing document behavior.' }
	
	PutHelp( "PFVJ_ID    ", aHlpPor, aHlpEng, aHlpSpa, .T. )
	AutoGrLog( STR0116 + "FVJ_ID" ) //"Atualizado o Help do campo "
	
	//FVJ_DESCRI
	aHlpPor := { 'Descrição da Situação que define o', 'comportamento do documento hábil.' }
	aHlpSpa := { 'Descripcion de la situacion que define el', 'comportamiento del documento de', ;
		          'compensación financiera.' }
	aHlpEng := { 'Status Description that defines finantial', 'clearing document behavior.' }
	
	PutHelp( "PFVJ_DESCRI", aHlpPor, aHlpEng, aHlpSpa, .T. )
	AutoGrLog( STR0116 + "FVJ_DESCRI" ) //"Atualizado o Help do campo "
	
	//================
	//Helps Tabela FVK
	//================
	
	//FVK_FILIAL
	aHlpPor := { 'Filial do sistema' }
	aHlpSpa := { 'Sucursal del sistema' }
	aHlpEng := { 'System branch' }
	
	PutHelp( "PFVK_FILIAL", aHlpPor, aHlpEng, aHlpSpa, .T. )
	AutoGrLog( STR0116 + "FVK_FILIAL" ) //"Atualizado o Help do campo "
	
	//FVK_SECAO
	aHlpPor := { 'Seção/Aba do cadastro do documento hábil', 'que define em qual parte do formulário', ;
	             'um campo será exibido no documento', 'hábil.' }
	aHlpSpa := { 'Seccion/Solapa del archivo del documento de', 'compensación financiera que define en', ;
		          'que parte del formulario un campo se', 'exhibira en el documento de compensación', 'financiera.' }
	aHlpEng := { 'Section/Tab of finantial clearing document', 'registration that defines in what part', ;
		          'of the form a field is displayed in', 'finantial clearing document.' }
	
	PutHelp( "PFVK_SECAO ", aHlpPor, aHlpEng, aHlpSpa, .T. )
	AutoGrLog( STR0116 + "FVK_SECAO" ) //"Atualizado o Help do campo "
	
	//FVK_NSECAO
	aHlpPor := { 'Descrição da Seção/Aba do cadastro do', 'documento hábil que define em qual parte', ;
	             'do formulário um campo será exibido no', 'documento hábil.' }
	aHlpSpa := { 'Descripcion de la Seccion/Solapa del archivo del', 'documento de compensación financiera que', ;
		          'define en que parte del formulario un', 'campo se exhibira en el documento', ;
		          'de compensación financiera.' }
	aHlpEng := { 'Section/Tab Description of finantial', 'clearing document registration that', ;
		          'defines in which part of the form a', 'field is displayed in finantial clearing', 'document.' }
	
	PutHelp( "PFVK_NSECAO", aHlpPor, aHlpEng, aHlpSpa, .T. )
	AutoGrLog( STR0116 + "FVK_NSECAO" ) //"Atualizado o Help do campo "
	
	//FVK_SITUAC
	aHlpPor := { 'Situação que define o comportamento do', 'documento hábil.' }
	aHlpSpa := { 'Situacion que define el comportamiento', 'del documento de compensación financiera.' }
	aHlpEng := { 'Status that defines finantial clearing', 'document behavior.' }
	
	PutHelp( "PFVK_SITUAC", aHlpPor, aHlpEng, aHlpSpa, .T. )
	AutoGrLog( STR0116 + "FVK_SITUAC" ) //"Atualizado o Help do campo "
	
	//FVK_NSITUA
	aHlpPor := { 'Descrição da Situação que define o', 'comportamento do documento hábil.' }
	aHlpSpa := { 'Descripcion de la Situacion que define el', 'comportamiento del documento de', ;
		          'compensación financiera.' }
	aHlpEng := { 'Status Description that defines', 'finantial clearing document behavior.' }
	
	PutHelp( "PFVK_NSITUA", aHlpPor, aHlpEng, aHlpSpa, .T. )
	AutoGrLog( STR0116 + "FVK_NSITUA" ) //"Atualizado o Help do campo "
	
	AutoGrLog( CRLF + STR0060 + " " + STR0137 + CRLF + Replicate( "-", 128 ) + CRLF ) //"Final da Atualização"###"Helps de Campos"
Return {}

//--------------------------------------------------------------------
/*/{Protheus.doc} EscEmpresa
Função genérica para escolha de Empresa, montada pelo SM0

@return aRet, Vetor contendo as seleções feitas.
         Se não for marcada nenhuma, o vetor volta vazio.

@author Pedro Alencar
@since 06/11/2014
@obs Gerado por EXPORDIC - V.4.22.10.7 EFS / Upd. V.4.19.12 EFS
@version P11.80
/*/
//--------------------------------------------------------------------
Static Function EscEmpresa()
	//---------------------------------------------
	// Parâmetro  aMarcadas
	// Vetor com Empresas/Filiais pré marcadas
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

@param lMarca, Contéudo para marca .T./.F.
@param aVetor, Vetor do ListBox
@param oLbx, Objeto do ListBox

@author Pedro Alencar
@since 06/11/2014
@obs Gerado por EXPORDIC - V.4.22.10.7 EFS / Upd. V.4.19.12 EFS
@version P11.80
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

@param aVetor, Vetor do ListBox
@param oLbx, Objeto do ListBox

@author Pedro Alencar
@since 06/11/2014
@obs Gerado por EXPORDIC - V.4.22.10.7 EFS / Upd. V.4.19.12 EFS
@version P11.80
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

@param aRet, Array que terá o retorno das seleções (é alterado internamente)
@param aVetor, Vetor do ListBox

@author Pedro Alencar
@since 06/11/2014
@obs Gerado por EXPORDIC - V.4.22.10.7 EFS / Upd. V.4.19.12 EFS
@version P11.80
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

@param oLbx, Objeto do ListBox
@param aVetor, Vetor do ListBox
@param cMascEmp, Campo com a máscara (???)
@param lMarDes, Marca a ser atribuída .T./.F.

@author Pedro Alencar
@since 06/11/2014
@obs Gerado por EXPORDIC - V.4.22.10.7 EFS / Upd. V.4.19.12 EFS
@version P11.80
/*/
//--------------------------------------------------------------------
Static Function MarcaMas( oLbx, aVetor, cMascEmp, lMarDes )
	Local cPos1 := SubStr( cMascEmp, 1, 1 )
	Local cPos2 := SubStr( cMascEmp, 2, 1 )
	Local nPos := oLbx:nAt
	Local nZ := 0
	
	For nZ := 1 To Len( aVetor )
		If cPos1 == "?" .OR. SubStr( aVetor[nZ][2], 1, 1 ) == cPos1
			If cPos2 == "?" .OR. SubStr( aVetor[nZ][2], 2, 1 ) == cPos2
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

@param aVetor, Vetor do ListBox
@param lChk, Marca do CheckBox do marca todos (referncia)
@param oChkMar, Objeto de CheckBox do marca todos

@author Pedro Alencar
@since 06/11/2014
@obs Gerado por EXPORDIC - V.4.22.10.7 EFS / Upd. V.4.19.12 EFS
@version P11.80
/*/
//--------------------------------------------------------------------
Static Function VerTodos( aVetor, lChk, oChkMar )
	Local lTTrue := .T.
	Local nI := 0
	
	For nI := 1 To Len( aVetor )
		lTTrue := IIf( !aVetor[nI][1], .F., lTTrue )
	Next nI
	
	lChk := IIf( lTTrue, .T., .F. )
	oChkMar:Refresh()
Return NIL

//--------------------------------------------------------------------
/*/{Protheus.doc} MyOpenSM0
Função de processamento abertura do SM0 modo exclusivo

@author Pedro Alencar
@since 06/11/2014
@obs Gerado por EXPORDIC - V.4.22.10.7 EFS / Upd. V.4.19.12 EFS
@version P11.80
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
		MsgStop( STR0052 + IIf( lShared, STR0053, STR0054 ), STR0022 ) ////"Não foi possível a abertura da tabela ", "de empresas (SM0)."###"de empresas (SM0) de forma exclusiva."###"ATENÇÃO"
	EndIf
Return lOpen

//--------------------------------------------------------------------
/*/{Protheus.doc} LeLog
Função de leitura do LOG gerado com limitacao de string

@author Pedro Alencar
@since 06/11/2014
@obs Gerado por EXPORDIC - V.4.22.10.7 EFS / Upd. V.4.19.12 EFS
@version P11.80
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
			cRet += STR0025 + CRLF //"Tamanho de exibição maxima do LOG alcançado."
			cRet += STR0026 + cFile + CRLF //"LOG Completo no arquivo "
			cRet += Replicate( "=" , 128 ) + CRLF
			Exit
		EndIf
	
		FT_FSKIP()
	End
	
	FT_FUSE()
Return cRet