#include 'protheus.ch'
#include 'parmtype.ch'

#DEFINE X3_USADO_EMUSO          "€€€€€€€€€€€€€€ "   //TORNA USADO POR TODOS OS MODULOS
#DEFINE X3_USADO_USADOKEY       "€€€€€€€€€€€€€€°"   //PERMITE ALTERAR SOMENTE O FORMATO E O BROWSE DO USO
#DEFINE X3_USADO_NAOUSADO       "€€€€€€€€€€€€€€€"   //TORNA NAO USADO PELOS MODULOS
#DEFINE X3_RES                  "€€"                //PERMITE ALTERAR OBRIGATORIO, BROWSE E FORMATO
#DEFINE X3_RESER                "þÀ"                //PERMITE ALTERAR ALTERAR USO E ALTERAR MODULOS
#DEFINE X3_RESER_ALTERA_TAM     "–À"                //PERMITE ALTERAR ALTERAR USO E ALTERAR MODULOS E TAMANHO DO CAMPO
#DEFINE X3_RESER_ALT_TAM_DEC    "Ü+"                //PERMITE ALTERAR ALTERAR USO E ALTERAR MODULOS E TAMANHO DO CAMPO E DECIMAL
#DEFINE X3_RESER_NUMERICO       "øÇ"                //PERMITE ALTERAR ALTERAR USO E ALTERAR MODULOS E TAMANHO DO CAMPO E DECIMAL
#DEFINE X3_RESERKEY             "ƒ€"                //PERMITE ALTERAR SOMENTE O BROWSE DO USO
#DEFINE X3_RESNAO               "›€"                //PERMITE ALTERAR SOMENTE O FORMATO E O BROWSE DO USO
#DEFINE X3_OBRIGATORIO          "Á€"                //TORNA OBRIGATORIO
#DEFINE X3_NAOOBRIGAT           "šÀ"                //TORNA NAO OBRIGATORIO

#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )

Function UPDOG00002()
	Local 	nx :=	0
	Local 	cTCBuild  := "TCGetBuild"
	Local 	cUpdate	  := "UPDATE: UPDOG00002"
    //------------------------------------
    // ***********************************
    // #### INFORMAR O NOME DO UPDATE ####
    // ***********************************
    //------------------------------------  
    AutoGrLog( cUpdate )

	//------------------------------------
	// Atualiza o dicionário SX3
	//------------------------------------
	oProcess:IncRegua1( "Dicionário de arquivos" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + "..." )
	FSAtuSX3()
	
	//------------------------------------
	// Atualiza o dicionário SIX
	//------------------------------------
	oProcess:IncRegua1( "Dicionário de índices" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + "..." )
	FSAtuSIX()

	oProcess:IncRegua1( "Dicionário de dados" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + "..." )
	oProcess:IncRegua2( "Atualizando campos/índices" )

	// Alteração física dos arquivos
	__SetX31Mode( .F. )

	If FindFunction(cTCBuild)
		cTopBuild := &cTCBuild.()
	EndIf

	For nX := 1 To Len( aArqUpd )

		If Select( aArqUpd[nX] ) > 0
			dbSelectArea( aArqUpd[nX] )
			dbCloseArea()
		EndIf

		X31UpdTable( aArqUpd[nX] )

		If __GetX31Error()
			Alert( __GetX31Trace() )
			MsgStop( "Ocorreu um erro desconhecido durante a atualização da tabela : " + aArqUpd[nX] + ". Verifique a integridade do dicionário e da tabela.", "ATENÇÃO" )
			AutoGrLog( "Ocorreu um erro desconhecido durante a atualização da estrutura da tabela : " + aArqUpd[nX] )
		EndIf

		If cTopBuild >= "20090811" .AND. TcInternal( 89 ) == "CLOB_SUPPORTED"
			TcInternal( 25, "OFF" )
		EndIf

	Next nX

	//------------------------------------
	// Atualiza o dicionário SX6
	//------------------------------------
	oProcess:IncRegua1( "Dicionário de parâmetros" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + "..." )
	FSAtuSX6()
	

	AutoGrLog( Replicate( "-", 128 ) )
	AutoGrLog( " Data / Hora Final.: " + DtoC( Date() ) + " / " + Time() )
	AutoGrLog( Replicate( "-", 128 ) )
			
return

//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX1
Funcao de processamento da gravacao do SX1 - Perguntas 

@author TOTVS Protheus
@since  26/01/2015
/*/
//--------------------------------------------------------------------
Static Function FsAtuSX1( cTexto )
	Local aEstrut   := {}
	Local aSX1      := {}
	Local cAlias    := ""
	Local nI        := 0
	Local nJ        := 0
	Local nTam1     := Len( SX1->X1_GRUPO )
	Local nTam2     := Len( SX1->X1_ORDEM )
	Local aHelpPor	:= {}
	Local aHelpEng	:= {}
	Local aHelpSpa	:= {}

	AutoGrLog( "Ínicio da Atualização" + " SX1" + CRLF )

//--------------------------------------------------------------
// Estrutura dos campos
//--------------------------------------------------------------
	aEstrut := { "X1_GRUPO"  , "X1_ORDEM"  , "X1_PERGUNT", "X1_PERSPA" , "X1_PERENG" , "X1_VARIAVL", "X1_TIPO"   , ;
		"X1_TAMANHO", "X1_DECIMAL", "X1_PRESEL" , "X1_GSC"    , "X1_VALID"  , "X1_VAR01"  , "X1_DEF01"  , ;
		"X1_DEFSPA1", "X1_DEFENG1", "X1_CNT01"  , "X1_VAR02"  , "X1_DEF02"  , "X1_DEFSPA2", "X1_DEFENG2", ;
		"X1_CNT02"  , "X1_VAR03"  , "X1_DEF03"  , "X1_DEFSPA3", "X1_DEFENG3", "X1_CNT03"  , "X1_VAR04"  , ;
		"X1_DEF04"  , "X1_DEFSPA4", "X1_DEFENG4", "X1_CNT04"  , "X1_VAR05"  , "X1_DEF05"  , "X1_DEFSPA5", ;
		"X1_DEFENG5", "X1_CNT05"  , "X1_F3"     , "X1_PYME"   , "X1_GRPSXG" , "X1_HELP"   , "X1_PICTURE", ;
		"X1_IDFIL"   }
             
/*  Exemplo 
          
//Perguntes Rateio por Fornecedor - FINA770
Aadd(aSx1,{ "F770BR",  '01','Data de Baixa De' , ' ' , '  '	,'mv_ch1','D',;
	08 ,0,0,'G','','mv_par01','',;
	'','','30/12/99','' ,'','','',;
	'' ,'','','','','','',;
	'','','','','','','',;
	'','','','','','.F770BR01.',''})	
	aHelpPor:={}
	aHelpSpa:={}
	aHelpEng:={}
	Aadd(aHelpPor,'Indica o inicio do intervalo de data')
	Aadd(aHelpPor,'de baixa a ser considerada          ')
	Aadd(aHelpSpa,'')
	Aadd(aHelpEng,'')
	PutSX1Help("P.F770BR01.",aHelpPor, aHelpEng, aHelpSpa)
	
Aadd(aSx1,{ "F770BR",  '02','Data de Baixa Até' , ' ' , '  '	,'mv_ch2','D',;
	08 ,0,0,'G','','mv_par02','',;
	'','','30/12/99','' ,'','','',;
	'' ,'','','','','','',;
	'','','','','','','',;
	'','','','','','.F770BR02.',''})	
	aHelpPor:={}
	aHelpSpa:={}
	aHelpEng:={}
	Aadd(aHelpPor,'Indica o final do intervalo de data ')
	Aadd(aHelpPor,'de baixa a ser considerada          ')
	Aadd(aHelpSpa,'')
	Aadd(aHelpEng,'')
	PutSX1Help("P.F770BR02.",aHelpPor, aHelpEng, aHelpSpa)
*/	

//-------------------------
// Atualizando dicionário
//-------------------------
	oProcess:SetRegua2( Len( aSX1 ) )

	dbSelectArea( "SX1" )
	dbSetOrder( 1 )

	For nI := 1 To Len( aSX1 )
		lContinua := .F.
		lReclock  := .F.

		If !SX1->( dbSeek( PadR( aSX1[nI][1], nTam1 ) + PadR( aSX1[nI][2], nTam2 ) ) )
			lContinua := .T.
			lReclock  := .T.
			AutoGrLog( "Pergunta Criada. Grupo/Ordem "  + aSX1[nI][1] + "/" + aSX1[nI][2] + CRLF)
		Else
			lContinua := .T.
			lReclock  := .F.
			AutoGrLog( "Pergunta Alterada. Grupo/Ordem " + aSX1[nI][1] + "/" + aSX1[nI][2] + CRLF)
		EndIf

		If lContinua
			If !( aSX1[nI][1] $ cAlias )
				cAlias += aSX1[nI][1] + "/"
			EndIf

			RecLock( "SX1", lReclock )
			For nJ := 1 To Len( aSX1[nI] )
				If FieldPos( aEstrut[nJ] ) > 0
					FieldPut( FieldPos( aEstrut[nJ] ), aSX1[nI][nJ] )
				EndIf
			Next nJ
			dbCommit()
			MsUnLock()
		EndIf

		oProcess:IncRegua2( "Atualizando Arquivos (SX1)..." )

	Next nI

	AutoGrLog( CRLF + "Final da Atualizacao" + " SX1" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF )

Return NIL

//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX2
Função de processamento da gravação do SX2 - Arquivos

@author TOTVS Protheus
@since  06/01/2015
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

	Local cModo		:= ''
	Local cModoUN 	:= ''
	Local cModoEMP	:= ''


	AutoGrLog( "Ínicio da Atualização" + " SX2" + CRLF )

	aEstrut := { "X2_CHAVE"  , "X2_PATH"   , "X2_ARQUIVO", "X2_NOME"  , "X2_NOMESPA", "X2_NOMEENG", ;
		"X2_DELET"  , "X2_MODO"   , "X2_TTS"    , "X2_ROTINA", "X2_PYME"   , "X2_UNICO"  , ;
		"X2_MODOEMP", "X2_MODOUN" , "X2_MODULO" }

	//MODO EXCLUSIVO ***
	cModo		:= "E"
	cModoUN 	:= "E"
	cModoEMP	:= "E"
	/*==============================================================================*/
/*
	dbSelectArea( "SX2" )
	SX2->( dbSetOrder( 1 ) )
	SX2->( dbGoTop() )
	cPath := SX2->X2_PATH
	cPath := IIf( Right( AllTrim( cPath ), 1 ) <> "\", PadR( AllTrim( cPath ) + "\", Len( cPath ) ), cPath )
	cEmpr := Substr( SX2->X2_ARQUIVO, 4 )

	cAlias  := "ZZ1"
	cTabela := cAlias + cGrupo + "0"
	dbGoTop()
	If dbSeek(cAlias)
		cModo   := X2_MODO
		cModoUN := X2_MODOUN
		cModoEMP:= X2_MODOEMP
	EndIf

	aAdd( aSX2, { ;
	cAlias																	, ; //X2_CHAVE
	cPath																	, ; //X2_PATH
	cAlias + cEmpr															, ; //X2_ARQUIVO
	'Tabela de Teste'														, ; //X2_NOME
	'Tabela de Teste'														, ; //X2_NOMESPA
	'Tabela de Teste'														, ; //X2_NOMEENG
	0																		, ; //X2_DELET
	cModo																	, ; //X2_MODO
	''																		, ; //X2_TTS
	''																		, ; //X2_ROTINA
	''																		, ; //X2_PYME
	''																		, ; //X2_UNICO
	cModoEMP																, ; //X2_MODOEMP
	cModoUN																	, ; //X2_MODOUN
	67																		} ) //X2_MODULO
*/	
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
				AutoGrLog( "Foi incluída a tabela " + aSX2[nI][1] )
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

				AutoGrLog( "Foi alterada a chave única da tabela " + aSX2[nI][1] )
			EndIf

		EndIf

	Next nI

	AutoGrLog( CRLF + "Final da Atualização" + " SX2" + CRLF + Replicate( "-", 128 ) + CRLF )

Return NIL

//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX3
Função de processamento da gravação do SX3 - Campos

@author TOTVS Protheus
@since  11/03/14
@obs    Gerado por EXPORDIC - V.4.19.8l EFS / Upd. V.4.16.7 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSX3()
	Local aEstrut    := {}
	Local aSX3       := {}
	Local cAlias     := ""
	Local cAliasAtu  := ""
	Local cMsg       := ""
	Local cSeqAtu    := ""
	Local cTexto	 := ""
	Local lTodosNao  := .F.
	Local lTodosSim  := .F.
	Local nI         := 0
	Local nJ         := 0
	Local nOpcA      := 0
	Local nPosArq    := 0
	Local nPosCpo    := 0
	Local nPosOrd    := 0
	Local nPosSXG    := 0
	Local nPosTam    := 0
	Local nPosVld    := 0
	Local nSeqAtu    := 0
	Local nTamSeek   := Len( SX3->X3_CAMPO )
	Local cUsadoNao  := ""
	Local cReservNao := ""
	Local cUsadoKey  := ""
	Local cReservKey := ""
	Local cUsadoObr  := ""
	Local cReservObr := ""
	Local cUsadoOpc  := ""
	Local cReservOpc := ""

	dbSelectArea("SX3")
	dbSetOrder(1)

	Locate for X3_CAMPO = "A1_FILIAL"
	cUsadoNao  := X3_USADO
	cReservNao := X3_RESERV
	Locate for X3_CAMPO = "A1_COD"
	cUsadoKey  := X3_USADO
	cReservKey := X3_RESERV
	Locate for X3_CAMPO = "A1_NOME"
	cUsadoObr  := X3_USADO
	cReservObr := X3_RESERV
	Locate for X3_CAMPO = "A1_BAIRRO"
	cUsadoOpc  := X3_USADO
	cReservOpc := X3_RESERV
	
	
	cTexto  += "Ínicio da Atualização" + " SX3" + CRLF + CRLF //"Ínicio da Atualização"

	aEstrut := { "X3_ARQUIVO", "X3_ORDEM"  , "X3_CAMPO"  , "X3_TIPO"   , "X3_TAMANHO", "X3_DECIMAL", ;
				 "X3_TITULO" , "X3_TITSPA" , "X3_TITENG" , "X3_DESCRIC", "X3_DESCSPA", "X3_DESCENG", ;
				 "X3_PICTURE", "X3_VALID"  , "X3_USADO"  , "X3_RELACAO", "X3_F3"     , "X3_NIVEL"  , ;
				 "X3_RESERV" , "X3_CHECK"  , "X3_TRIGGER", "X3_PROPRI" , "X3_BROWSE" , "X3_VISUAL" , ;
				 "X3_CONTEXT", "X3_OBRIGAT", "X3_VLDUSER", "X3_CBOX"   , "X3_CBOXSPA", "X3_CBOXENG", ;
				 "X3_PICTVAR", "X3_WHEN"   , "X3_INIBRW" , "X3_GRPSXG" , "X3_FOLDER" , "X3_PYME"   }

	aPergunt := {"X3_TAMANHO","X3_DECIMAL","X3_RELACAO","X3_F3","X3_CBOX","X3_WHEN","X3_INIBRW","X3_FOLDER"}

//===========================================================================
	/*--------------------
		TABELA NJJ
	--------------------*/
	aAdd( aSX3, { ;
	{ 'NJJ'																	, .F. }, ; //X3_ARQUIVO
	{ ''																	, .F. }, ; //X3_ORDEM
	{ 'NJJ_QPAREC'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 6																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Id. Parecer'															, .F. }, ; //X3_TITULO
	{ 'Id. Parecer'															, .T. }, ; //X3_TITSPA
	{ 'Id. Parecer'															, .T. }, ; //X3_TITENG
	{ 'Identificação Parecer'												, .T. }, ; //X3_DESCRIC
	{ 'Identificação Parecer'												, .T. }, ; //X3_DESCSPA
	{ 'Identificação Parecer'												, .T. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ ""																	, .T. }, ; //X3_VALID
	{ cUsadoOpc																, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ cReservOpc															, .T. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ 'S'																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .F. }, ; //X3_BROWSE
	{ 'R'																	, .F. }, ; //X3_VISUAL
	{ 'A'																	, .F. }, ; //X3_CONTEXT
	{ ''																	, .F. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ '' 																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .F. }, ; //X3_PICTVAR
	{ ''																	, .F. }, ; //X3_WHEN
	{ ''																	, .F. }, ; //X3_INIBRW
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ '1'																	, .T. }, ; //X3_FOLDER
	{ 'N'																	, .T. }} ) //X3_PYME

	aAdd( aSX3, { ;
	{ 'NJJ'																	, .F. }, ; //X3_ARQUIVO
	{ ''																	, .F. }, ; //X3_ORDEM
	{ 'NJJ_QUSUAR'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 40																	, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Usuário'																, .F. }, ; //X3_TITULO
	{ 'Usuário'																, .T. }, ; //X3_TITSPA
	{ 'Usuário'																, .T. }, ; //X3_TITENG
	{ 'Nome Usuário'														, .T. }, ; //X3_DESCRIC
	{ 'Nome Usuário'														, .T. }, ; //X3_DESCSPA
	{ 'Nome Usuário'														, .T. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ ""																	, .T. }, ; //X3_VALID
	{ cUsadoNao																, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ cReservNao															, .T. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ 'S'																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .F. }, ; //X3_BROWSE
	{ 'R'																	, .F. }, ; //X3_VISUAL
	{ 'A'																	, .F. }, ; //X3_CONTEXT
	{ ''																	, .F. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ '' 																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .F. }, ; //X3_PICTVAR
	{ ''																	, .F. }, ; //X3_WHEN
	{ ''																	, .F. }, ; //X3_INIBRW
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ '1'																	, .T. }, ; //X3_FOLDER
	{ 'N'																	, .T. }} ) //X3_PYME

	aAdd( aSX3, { ;
	{ 'NJJ'																	, .F. }, ; //X3_ARQUIVO
	{ ''																	, .F. }, ; //X3_ORDEM
	{ 'NJJ_LIBQLD'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 1																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Libera Qld?'															, .F. }, ; //X3_TITULO
	{ 'Libera Qld?'															, .T. }, ; //X3_TITSPA
	{ 'Libera Qld?'															, .T. }, ; //X3_TITENG
	{ 'Libera Qualidade?'													, .T. }, ; //X3_DESCRIC
	{ 'Libera Qualidade?'													, .T. }, ; //X3_DESCSPA
	{ 'Libera Qualidade?'													, .T. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ ""																	, .T. }, ; //X3_VALID
	{ cUsadoOpc																, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ cReservOpc															, .T. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ 'S'																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .F. }, ; //X3_BROWSE
	{ 'R'																	, .F. }, ; //X3_VISUAL
	{ 'A'																	, .F. }, ; //X3_CONTEXT
	{ ''																	, .F. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ '0=Nao se aplica;1=Aprovado;2=Reprovado;3=Requer Parecer'	   			, .T. }, ; //X3_CBOX
	{ '0=Nao se aplica;1=Aprovado;2=Reprovado;3=Requer Parecer'				, .T. }, ; //X3_CBOXSPA
	{ '0=Nao se aplica;1=Aprovado;2=Reprovado;3=Requer Parecer'				, .T. }, ; //X3_CBOXENG
	{ ''																	, .F. }, ; //X3_PICTVAR
	{ ''																	, .F. }, ; //X3_WHEN
	{ ''																	, .F. }, ; //X3_INIBRW
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ '1'																	, .T. }, ; //X3_FOLDER
	{ 'N'																	, .T. }} ) //X3_PYME
//===========================================================================
//
// Atualizando dicionário
//

	nPosArq := aScan( aEstrut, { |x| AllTrim( x ) == "X3_ARQUIVO" } )
	nPosOrd := aScan( aEstrut, { |x| AllTrim( x ) == "X3_ORDEM"   } )
	nPosCpo := aScan( aEstrut, { |x| AllTrim( x ) == "X3_CAMPO"   } )
	nPosTam := aScan( aEstrut, { |x| AllTrim( x ) == "X3_TAMANHO" } )
	nPosSXG := aScan( aEstrut, { |x| AllTrim( x ) == "X3_GRPSXG"  } )
	nPosVld := aScan( aEstrut, { |x| AllTrim( x ) == "X3_VALID"   } )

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
					cTexto += "O tamanho do campo " + aSX3[nI][nPosCpo][1] + " NÃO atualizado e foi mantido em [" //"O tamanho do campo "###" NÃO atualizado e foi mantido em ["
					cTexto += AllTrim( Str( SXG->XG_SIZE ) ) + "]" + CRLF
					cTexto += "   por pertencer ao grupo de campos [" + SX3->X3_GRPSXG + "]" + CRLF + CRLF //"   por pertencer ao grupo de campos ["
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
					FieldPut( FieldPos( aEstrut[nJ] ), cSeqAtu )

				ElseIf FieldPos( aEstrut[nJ] ) > 0
					FieldPut( FieldPos( aEstrut[nJ] ), aSX3[nI][nJ][1] )

				EndIf
			Next nJ

			dbCommit()
			MsUnLock()

			cTexto += "Criado o campo " + aSX3[nI][nPosCpo][1] + CRLF //"Criado o campo "

		Else

		//
		// Verifica se o campo faz parte de um grupo e ajsuta tamanho
		//
			If !Empty( SX3->X3_GRPSXG ) .AND. SX3->X3_GRPSXG <> aSX3[nI][nPosSXG][1]
				SXG->( dbSetOrder( 1 ) )
				If SXG->( MSSeek( SX3->X3_GRPSXG ) )
					If aSX3[nI][nPosTam][1] <> SXG->XG_SIZE
						aSX3[nI][nPosTam][1] := SXG->XG_SIZE
						cTexto +=  "O tamanho do campo " + aSX3[nI][nPosCpo][1] + " NÃO atualizado e foi mantido em [" //"O tamanho do campo "###" NÃO atualizado e foi mantido em ["
						cTexto += AllTrim( Str( SXG->XG_SIZE ) ) + "]"+ CRLF
						cTexto +=  "   por pertencer ao grupo de campos [" + SX3->X3_GRPSXG + "]" + CRLF + CRLF //"   por pertencer ao grupo de campos ["
					EndIf
				EndIf
			EndIf
	
			nPosTam := aScan( aEstrut, { |x| AllTrim( x ) == "X3_TAMANHO" 	} )
			nPosDec := aScan( aEstrut, { |x| AllTrim( x ) == "X3_DECIMAL"   } )
			nPosRel := aScan( aEstrut, { |x| AllTrim( x ) == "X3_RELACAO"   } )
			nPosPes := aScan( aEstrut, { |x| AllTrim( x ) == "X3_F3" 		} )
			nPosBox := aScan( aEstrut, { |x| AllTrim( x ) == "X3_CBOX"  	} )
			nPosWhe := aScan( aEstrut, { |x| AllTrim( x ) == "X3_WHEN"   	} )
			nPosIni := aScan( aEstrut, { |x| AllTrim( x ) == "X3_INIBRW"   	} )
			nPosFol := aScan( aEstrut, { |x| AllTrim( x ) == "X3_FOLDER"   	} )
	
		//
		// Verifica todos os campos
		//
			For nJ := 1 To Len( aSX3[nI] )
				
				nOpcA := 1

				If aEstrut[nJ] == SX3->( FieldName( nj ) ) .AND. ;
						PadR( StrTran( AllToChar( SX3->( FieldGet( nJ ) ) ), " ", "" ), 250 )     <> ;
						PadR( StrTran( AllToChar( aSX3[nI][nJ][1] )           , " ", "" ), 250 ) .AND. ;
						AllTrim( SX3->( FieldName( nJ ) ) ) <> "X3_ORDEM"
						
					If aEstrut[nJ] == SX3->( FieldName( nPosTam ) ) .AND.;
							PadR( StrTran( AllToChar( SX3->( FieldGet( nPosTam ) ) ), " ", "" ), 250 ) <>;
							PadR( StrTran( AllToChar( aSX3[nI][nJ][1] )             , " ", "" ), 250 ).OR.;
							aEstrut[nJ] == SX3->( FieldName( nPosDec ) ) .AND.;
							PadR( StrTran( AllToChar( SX3->( FieldGet( nPosDec ) ) ), " ", "" ), 250 ) <>;
							PadR( StrTran( AllToChar( aSX3[nI][nJ][1] )             , " ", "" ), 250 ).OR.;
							aEstrut[nJ] == SX3->( FieldName( nPosRel ) ) .AND.;
							PadR( StrTran( AllToChar( SX3->( FieldGet( nPosRel ) ) ), " ", "" ), 250 ) <>;
							PadR( StrTran( AllToChar( aSX3[nI][nJ][1] )             , " ", "" ), 250 ).OR.;
							aEstrut[nJ] == SX3->( FieldName( nPosPes ) ) .AND.;
							PadR( StrTran( AllToChar( SX3->( FieldGet( nPosPes ) ) ), " ", "" ), 250 ) <>;
							PadR( StrTran( AllToChar( aSX3[nI][nJ][1] )             , " ", "" ), 250 ).OR.;
							aEstrut[nJ] == SX3->( FieldName( nPosBox ) ) .AND.;
							PadR( StrTran( AllToChar( SX3->( FieldGet( nPosBox ) ) ), " ", "" ), 250 ) <>;
							PadR( StrTran( AllToChar( aSX3[nI][nJ][1] )             , " ", "" ), 250 ).OR.;
							aEstrut[nJ] == SX3->( FieldName( nPosWhe ) ) .AND.;
							PadR( StrTran( AllToChar( SX3->( FieldGet( nPosWhe ) ) ), " ", "" ), 250 ) <>;
							PadR( StrTran( AllToChar( aSX3[nI][nJ][1] )             , " ", "" ), 250 ).OR.;
							aEstrut[nJ] == SX3->( FieldName( nPosIni ) ) .AND.;
							PadR( StrTran( AllToChar( SX3->( FieldGet( nPosIni ) ) ), " ", "" ), 250 ) <>;
							PadR( StrTran( AllToChar( aSX3[nI][nJ][1] )             , " ", "" ), 250 ).OR.;
							aEstrut[nJ] == SX3->( FieldName( nPosFol ) ) .AND.;
							PadR( StrTran( AllToChar( SX3->( FieldGet( nPosFol ) ) ), " ", "" ), 250 ) <>;
							PadR( StrTran( AllToChar( aSX3[nI][nJ][1] )             , " ", "" ), 250 )
						   
						cMsg := "O campo " + aSX3[nI][nPosCpo][1] + " está com o " + SX3->( FieldName( nJ ) ) + " com o conteúdo" + CRLF
						cMsg += "[  " + RTrim( AllToChar( SX3->( FieldGet( nJ ) ) ) ) + "  ]" + CRLF
						cMsg += " que será substituído pelo NOVO conteúdo" + CRLF
						cMsg += "[  " + RTrim( AllToChar( aSX3[nI][nJ][1] ) ) + "  ]" + CRLF + 	"Deseja substituir ? "
	
						If  lTodosSim
							nOpcA := 1
						ElseIf  lTodosNao
							nOpcA := 2
						Else
							nOpcA := Aviso( "ATUALIZAÇÃO DE DICIONÁRIOS E TABELAS", cMsg, { "Sim", "Não", "Sim p/Todos", "Não p/Todos" }, 3, "Diferença de conteúdo - SX3" ) //"ATUALIZAÇÃO DE DICIONÁRIOS E TABELAS"###"Sim"###"Não"###"Sim p/Todos"###"Não p/Todos"###"Diferença de conteúdo - SX3"
							lTodosSim := ( nOpcA == 3 )
							lTodosNao := ( nOpcA == 4 )
	
							If lTodosSim
								nOpcA := 1
								lTodosSim := MsgNoYes( "Foi selecionada a opção de REALIZAR TODAS alterações no SX3 e NÃO MOSTRAR mais a tela de aviso." + CRLF + "Confirma a ação [Sim p/Todos] ?" ) //"Foi selecionada a opção de REALIZAR TODAS alterações no SX3 e NÃO MOSTRAR mais a tela de aviso."###"Confirma a ação [Sim p/Todos] ?"
							EndIf
	
							If lTodosNao
								nOpcA := 2
								lTodosNao := MsgNoYes( "Foi selecionada a opção de NÃO REALIZAR nenhuma alteração no SX3 que esteja diferente da base e NÃO MOSTRAR mais a tela de aviso." + CRLF + "Confirma esta ação [Não p/Todos]?" ) //"Foi selecionada a opção de NÃO REALIZAR nenhuma alteração no SX3 que esteja diferente da base e NÃO MOSTRAR mais a tela de aviso."###"Confirma esta ação [Não p/Todos]?"
							EndIf
	
						EndIf
						
					EndIf
					If nOpcA == 1
						cTexto += "Alterado o campo " + aSX3[nI][nPosCpo][1] + PadR( SX3->( FieldName( nJ ) ), 10 ) + CRLF
						cTexto += " de [  " + AllToChar( SX3->( FieldGet( nJ ) ) ) + "  ]" + CRLF
						cTexto += " para [  " + AllToChar( aSX3[nI][nJ][1] ) + "  ]" + CRLF + CRLF
						RecLock( "SX3", .F. )
						FieldPut( FieldPos( aEstrut[nJ] ), aSX3[nI][nJ][1] )
						dbCommit()
						MsUnLock()
					EndIf
				EndIf
			Next
		EndIf
		oProcess:IncRegua2( "Atualizando Campos de Tabelas (SX3)..." ) //"Atualizando Campos de Tabelas (SX3)..."

	Next nI
//===========================================================================
	/************************************************************
	  FUNÇÃO PARA ALTERAR ORDEM DOS CAMPOS QUANDO NECESSARIO 
	  INSERÇÃO MANUALMENTE - PARA CADA TABELA 
 	  Parâmetros: cOrdTro  - Ordem do campo a ser trocado                            
	              cOrdNov  - Ordem do campo a ser inserido(logo após)                 

	COMENTAR CASO NAO FOR UTILIZADO
	************************************************************/
/*
	dbselectarea("SX3")
	dbsetorder(2)
	If dbseek("")	//INFORMAR CAMPO PARA ALTERAÇÃO DA ORDEM
		cOrdTro := SX3->X3_ORDEM
		
		//INFORMAR ORDEM ANTERIOR PARA ALTERAR NA POSIÇÃO SEGUINTE EX: 02 IRÁ ALTERAR A POSICAO 03
		cOrdNov	:= ""
	 	
		If cOrdTro <> cOrdNov
			AGRALORDSX3(SX3->X3_ARQUIVO,cOrdTro,cOrdNov)
		EndIf
	EndIf
*/
//===========================================================================

	cTexto += CRLF + "Final da Atualização" + " SX3" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualização"

	AutoGrLog( cTexto  + CRLF + Replicate( "-", 128 ) + CRLF )

Return NIL

//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSIX
Função de processamento da gravação do SIX - Indices

@author TOTVS Protheus
@since  21/01/2015
@obs    Gerado por EXPORDIC - V.4.21.9.5 EFS / Upd. V.4.19.11 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSIX()
	Local aEstrut   := {}
	Local aSIX      := {}
	Local aSIXAnt	:= {}
	Local cMsg		:= ""
	Local cTexto	:= ""
	Local lAlt      := .F.
	Local lAltAnt   := .F.
	Local lDelInd   := .F.
	Local lMsgInf	:= .F.
	Local lTodosNao := .F.
	Local lTodosSim := .F.
	Local nI        := 0
	Local nJ        := 0
	Local nOpcA		:= 0
	Local nPosi		:= 0

	AutoGrLog( "Ínicio da Atualização" + " SIX" + CRLF )

	aEstrut := { "INDICE" , "ORDEM" , "CHAVE", "DESCRICAO", "DESCSPA"  , ;
		"DESCENG", "PROPRI", "F3"   , "NICKNAME" , "SHOWPESQ" }

//===========================================================================
	aAdd( aSIX, { ;
	'NJJ'														, ; //INDICE
	'3'															, ; //ORDEM
	'NJJ_FILIAL+NJJ_QPAREC'									, ; //CHAVE
	'Id. Parecer'												, ; //DESCRICAO
	'Id. Parecer'												, ; //DESCSPA
	'Id. Parecer'												, ; //DESCENG
	'S'															, ; //PROPRI
	''															, ; //F3
	''															, ; //NICKNAME
	'S'															} ) //SHOWPESQ

//===========================================================================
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
			AutoGrLog( "Índice criado " + aSIX[nI][1] + "/" + aSIX[nI][2] + " - " + aSIX[nI][3] )
			
			RecLock( "SIX", !lAlt )
			For nJ := 1 To Len( aSIX[nI] )
				If FieldPos( aEstrut[nJ] ) > 0
					FieldPut( FieldPos( aEstrut[nJ] ), aSIX[nI][nJ] )
				EndIf
			Next nJ
			MsUnLock()
			
			dbCommit()
		ElseIf !StrTran(Upper(AllTrim(CHAVE))," ","") == StrTran(Upper(AllTrim(aSIX[nI][3]))," ","")
			lAlt 	:= .T.	//Para alteração
			aAdd( aArqUpd, aSIX[nI][1] )
		//	If !StrTran(Upper(AllTrim(CHAVE))," ","") == StrTran(Upper(AllTrim(aSIX[nI][3]))," ","")
			lDelInd := .T. // Se for alteração precisa apagar o indice do banco
				
			nPosi := aScan(aSIX,{|x| x[3] == Upper(AllTrim(CHAVE))})
				
			If nPosi = 0
					//SALVA INDICE ANTERIOR PARA GRAVAR NA SEQUENCIA CORRETA
				aAdd( aSIX, { 	aSIX[nI][1] 			,;
					CVALTOCHAR(VAL(ORDEM)+1),;
					Upper(AllTrim(CHAVE))	,;
					AllTrim(DESCRICAO)		,;
					AllTrim(DESCSPA)		,;
					AllTrim(DESCENG)		,;
					AllTrim(PROPRI)			,;
					AllTrim(F3)				,;
					AllTrim(NICKNAME)		,;
					AllTrim(SHOWPESQ) 		})
			EndIf
			lAltAnt := .T.
			lMsgInf := .T.
			//EndIf
		EndIf
		
		If lMsgInf
			cMsg := "O Índice " + aSIX[nI][2] + " está com o conteúdo [  " + RTrim(Upper(AllTrim(CHAVE))) + "  ]" + CRLF
			cMsg += "que será substituído pelo NOVO conteúdo [  " + RTrim( AllToChar( aSIX[nI][3] ) ) + "  ]" + CRLF
			
			If  lTodosSim
				nOpcA := 1
			Else
				nOpcA := Aviso( "ATUALIZAÇÃO DE DICIONÁRIOS E TABELAS", cMsg, { "Continuar" }, 3, "Diferença de conteúdo - SXI" )

				If nOpcA == 1
					RecLock( "SIX", !lAlt )
					For nJ := 1 To Len( aSIX[nI] )
						If FieldPos( aEstrut[nJ] ) > 0
							FieldPut( FieldPos( aEstrut[nJ] ), aSIX[nI][nJ] )
						EndIf
					Next nJ
					MsUnLock()
					cTexto += "Alterado o índice " + aSIX[nI][2] + " para " + aSIX[nI][3] + CRLF
					
					
					nI++
					If lAltAnt
						If !SIX->( dbSeek( aSIX[nI][1] + aSIX[nI][2] ) )
							RecLock( "SIX", lAlt )
							For nJ := 1 To Len( aSIX[nI] )
								If FieldPos( aEstrut[nJ] ) > 0
									FieldPut( FieldPos( aEstrut[nJ] ), aSIX[nI][nJ] )
								EndIf
							Next nJ
							MsUnLock()
							cTexto += "Incluido o índice " + aSIX[nI][2] + " - " + aSIX[nI][3] + CRLF
						ENDiF
					Endif
										
					AutoGrLog( cTexto )
					dbCommit()
					
					If lDelInd
						TcInternal( 60, RetSqlName( aSIX[nI][1] ) + "|" + RetSqlName( aSIX[nI][1] ) + aSIX[nI][2] )
					EndIf
				EndIf
			EndIf
		EndIf

		oProcess:IncRegua2( "Atualizando índices..." )

	Next nI

	AutoGrLog( CRLF + "Final da Atualização" + " SIX" + CRLF + Replicate( "-", 128 ) + CRLF )

Return NIL


//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX6
Função de processamento da gravação do SX6 - Parâmetros

@author TOTVS Protheus
@since  21/01/2015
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


	AutoGrLog( "Ínicio da Atualização" + " SX6" + CRLF )
	
	aEstrut := { "X6_FIL"    , "X6_VAR"  , "X6_TIPO"   , "X6_DESCRIC", "X6_DSCSPA" , "X6_DSCENG" , "X6_DESC1"  , "X6_DSCSPA1",;
		         "X6_DSCENG1", "X6_DESC2", "X6_DSCSPA2", "X6_DSCENG2", "X6_CONTEUD", "X6_CONTSPA", "X6_CONTENG", "X6_PROPRI" , "X6_PYME" }

	//===========================================================================	
	aAdd( aSX6, { ;
	''																		, ; //X6_FIL
	'MV_OGQLPES'															, ; //X6_VAR
	'L'																		, ; //X6_TIPO
	'Se .T., indica que ira fazer as averiguacoes do'						, ; //X6_DESCRIC
	''																		, ; //X6_DSCSPA
	''																		, ; //X6_DSCENG
	'controle de qualidade na pesagem. Se .F., ignora'						, ; //X6_DESC1
	''																		, ; //X6_DSCSPA1
	''																		, ; //X6_DSCENG1
	'os controles do processo de qualidade na pasagem.'						, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'.F.'																	, ; //X6_CONTEUD
	''																		, ; //X6_CONTSPA
	''																		, ; //X6_CONTENG
	'S'																		, ; //X6_PROPRI
	'S'																		} ) //X6_PYME

	//===========================================================================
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
			AutoGrLog( "Foi incluído o parâmetro " + aSX6[nI][1] + aSX6[nI][2] + " Conteúdo [  " + AllTrim( aSX6[nI][13] ) + "  ]" )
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
	
		oProcess:IncRegua2( "Atualizando Arquivos (SX6)..." )
	
	Next nI
	
	AutoGrLog( CRLF + "Final da Atualização" + " SX6" + CRLF + Replicate( "-", 128 ) + CRLF )


Return NIL