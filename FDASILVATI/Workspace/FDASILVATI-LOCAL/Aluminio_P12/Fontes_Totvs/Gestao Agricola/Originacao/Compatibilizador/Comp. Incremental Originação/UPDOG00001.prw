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

Function UPDOG00001()
	Local 	nx :=	0
	Local   cTCBuild  := "TCGetBuild"
	Local   cUpdate	  := "UPDATE: UPDOG00001"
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
	oProcess:IncRegua1( "Dicionário de índices" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + "..."  )
	FSAtuSIX()

	oProcess:IncRegua1( "Dicionário de dados" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + "..."  )
	oProcess:IncRegua2( "Atualizando campos/índices ... ")
	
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

	//------------------------------------
	// Atualiza o dicionário SX7
	//------------------------------------
	oProcess:IncRegua1( "Dicionário de gatilhos" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + "..." )
	FSAtuSX7()
	
	AutoGrLog( Replicate( "-", 128 ) )
	AutoGrLog( " Data / Hora Final.: " + DtoC( Date() ) + " / " + Time() )
	AutoGrLog( Replicate( "-", 128 ) )
			
Return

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

	aEstrut := {"X3_ARQUIVO", "X3_ORDEM"  , "X3_CAMPO"  , "X3_TIPO"   , "X3_TAMANHO", "X3_DECIMAL", ;
				"X3_TITULO" , "X3_TITSPA" , "X3_TITENG" , "X3_DESCRIC", "X3_DESCSPA", "X3_DESCENG", ;
				"X3_PICTURE", "X3_VALID"  , "X3_USADO"  , "X3_RELACAO", "X3_F3"     , "X3_NIVEL"  , ;
				"X3_RESERV" , "X3_CHECK"  , "X3_TRIGGER", "X3_PROPRI" , "X3_BROWSE" , "X3_VISUAL" , ;
				"X3_CONTEXT", "X3_OBRIGAT", "X3_VLDUSER", "X3_CBOX"   , "X3_CBOXSPA", "X3_CBOXENG", ;
				"X3_PICTVAR", "X3_WHEN"   , "X3_INIBRW" , "X3_GRPSXG" , "X3_FOLDER" , "X3_PYME"   }

	aPergunt := {"X3_TAMANHO","X3_DECIMAL","X3_RELACAO","X3_F3","X3_CBOX","X3_WHEN","X3_INIBRW","X3_FOLDER"}

// --- ATENÇÃO ---
// Coloque .F. na 2a. posição de cada elemento do array, para os dados do SX3
// que não serão atualizados quando o campo já existir.
// ---- RETIRAR ESSE COMENTARIO CASO NAO SEJA NECESSARIO INFORMAR PARAMETROS DE .T. OU .F. NO ARRAY 

//--------------------
// Campos Tabela NJF
//--------------------
	aAdd( aSX3, { ;
	{ 'NJF'																	, .F. }, ; //X3_ARQUIVO
	{ ''																	, .F. }, ; //X3_ORDEM		//NUNCA ATUALIZA
	{ 'NJF_STATUS'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO		//SEMPRE ATUALIZA
	{ 1																		, .F. }, ; //X3_TAMANHO	*	//Altera somente pelo GRUPO (SXG) ou programa atualizador
	{ 0																		, .F. }, ; //X3_DECIMAL *
	{ 'Status'																, .F. }, ; //X3_TITULO		//NUNCA ATUALIZA
	{ 'Status'																, .T. }, ; //X3_TITSPA		//SEMPRE ATUALIZA
	{ 'Status'																, .T. }, ; //X3_TITENG		//SEMPRE ATUALIZA
	{ 'Status da Amostra'													, .T. }, ; //X3_DESCRIC		//SEMPRE ATUALIZA
	{ 'Status da Amostra'													, .T. }, ; //X3_DESCSPA		//SEMPRE ATUALIZA
	{ 'Status da Amostra'													, .T. }, ; //X3_DESCENG		//SEMPRE ATUALIZA
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ "Pertence('012345')"													, .T. }, ; //X3_VALID		//SEMPRE ATUALIZA
	{ cUsadoNao																, .F. }, ; //X3_USADO		//Se o cliente não pode alterar, o programa atualizador sobrepoe
	{ ''																	, .F. }, ; //X3_RELACAO	*	//Atualiza se o valor no dicionário destino estiver vazio. Ou seja, não sobrepõe valores já cadastrados
	{ ''																	, .F. }, ; //X3_F3		*	//Atualiza se o valor do novo dicionário NÃO estiver vazio. Ou seja, não "limpa" valores já   cadastrados
	{ 1																		, .F. }, ; //X3_NIVEL
	{ cReservOpc															, .T. }, ; //X3_RESERV		//SEMPRE ATUALIZA
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER		//Atualiza caso o novo valor seja "S", ou seja, não limpa gatilho que já é disparado
	{ 'S'																	, .T. }, ; //X3_PROPRI		//SEMPRE ATUALIZA
	{ 'N'																	, .F. }, ; //X3_BROWSE		//NUNCA ATUALIZA
	{ 'V'																	, .F. }, ; //X3_VISUAL		//NUNCA ATUALIZA
	{ 'R'																	, .F. }, ; //X3_CONTEXT
	{ ''																	, .F. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER		//Atualiza se o valor no dicionário destino estiver vazio. Ou seja, não sobrepõe valores já cadastrados
	{ '0=Amostra;1=Classificada;2=Vinculada;3=Liberada;4=Reprovada;5=Cancelada', .T. }, ; //X3_CBOX *	//Atualiza se o valor do novo dicionário NÃO estiver vazio. Ou seja, não "limpa" valores já cadastrados
	{ '0=Amostra;1=Classificada;2=Vinculada;3=Liberada;4=Reprovada;5=Cancelada', .T. }, ; //X3_CBOXSPA	//Atualiza se o valor do novo dicionário NÃO estiver vazio. Ou seja, não "limpa" valores já cadastrados
	{ '0=Amostra;1=Classificada;2=Vinculada;3=Liberada;4=Reprovada;5=Cancelada', .T. }, ; //X3_CBOXENG	//Atualiza se o valor do novo dicionário NÃO estiver vazio. Ou seja, não "limpa" valores já cadastrados
	{ ''																	, .F. }, ; //X3_PICTVAR		//Atualiza se o valor do novo dicionário NÃO estiver vazio. Ou seja, não "limpa" valores já cadastrados
	{ ''																	, .F. }, ; //X3_WHEN 	* 	//Atualiza se o valor do novo dicionário NÃO estiver vazio. Ou seja, não "limpa" valores já cadastrados
	{ ''																	, .F. }, ; //X3_INIBRW	*	//Atualiza se o valor do novo dicionário NÃO estiver vazio. Ou seja, não "limpa" valores já cadastrados
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ '1'																	, .T. }, ; //X3_FOLDER	*	//SEMPRE ATUALIZA
	{ 'N'																	, .T. }} ) //X3_PYME		//SEMPRE ATUALIZA

	aAdd( aSX3, { ;
	{ 'NJF'																	, .F. }, ; //X3_ARQUIVO
	{ ''																	, .F. }, ; //X3_ORDEM
	{ 'NJF_TIPAMO'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 3																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Tip. Amost.'															, .F. }, ; //X3_TITULO
	{ 'Tip. Amost.'															, .T. }, ; //X3_TITSPA
	{ 'Tip. Amost.'															, .T. }, ; //X3_TITENG
	{ 'Tipo da Amostra'														, .T. }, ; //X3_DESCRIC
	{ 'Tipo da Amostra'														, .T. }, ; //X3_DESCSPA
	{ 'Tipo da Amostra'														, .T. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ "NaoVazio().AND.ExistChav('NKI',M->NJF_TIPAMO)"						, .T. }, ; //X3_VALID
	{ cUsadoObr																, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ 'NKI'																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ cReservObr															, .T. }, ; //X3_RESERV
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
	{ 'NJF'																	, .F. }, ; //X3_ARQUIVO
	{ ''																	, .F. }, ; //X3_ORDEM
	{ 'NJF_ITMAUT'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 3																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Item Aut.'															, .F. }, ; //X3_TITULO
	{ 'Item Aut.'															, .T. }, ; //X3_TITSPA
	{ 'Item Aut.'															, .T. }, ; //X3_TITENG
	{ 'Item de Autorização'													, .T. }, ; //X3_DESCRIC
	{ 'Item de Autorização'													, .T. }, ; //X3_DESCSPA
	{ 'Item de Autorização'													, .T. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ "ExistCpo('NJP')"														, .T. }, ; //X3_VALID
	{ cUsadoOpc																, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ cReservOpc															, .T. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ 'S'																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .F. }, ; //X3_BROWSE
	{ 'V'																	, .F. }, ; //X3_VISUAL
	{ 'R'																	, .F. }, ; //X3_CONTEXT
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
	{ 'NJF'																	, .F. }, ; //X3_ARQUIVO
	{ ''																	, .F. }, ; //X3_ORDEM
	{ 'NJF_TIPAUT'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 1																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Tip. Auto.'															, .F. }, ; //X3_TITULO
	{ 'Tip. Auto.'															, .T. }, ; //X3_TITSPA
	{ 'Tip. Auto.'															, .T. }, ; //X3_TITENG
	{ 'Tipo de Autorização'													, .T. }, ; //X3_DESCRIC
	{ 'Tipo de Autorização'													, .T. }, ; //X3_DESCSPA
	{ 'Tipo de Autorização'													, .T. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ "Pertence('ES')"														, .T. }, ; //X3_VALID
	{ cUsadoOpc																, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ cReservOpc															, .T. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ 'S'																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .F. }, ; //X3_BROWSE
	{ 'R'																	, .F. }, ; //X3_VISUAL
	{ 'A'																	, .F. }, ; //X3_CONTEXT
	{ ''																	, .F. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ 'E=Entrada;S=Saida'													, .T. }, ; //X3_CBOX
	{ 'E=Entrada;S=Saida' 													, .T. }, ; //X3_CBOXSPA
	{ 'E=Entrada;S=Saida'													, .T. }, ; //X3_CBOXENG
	{ ''																	, .F. }, ; //X3_PICTVAR
	{ ''																	, .F. }, ; //X3_WHEN
	{ ''																	, .F. }, ; //X3_INIBRW
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ '1'																	, .T. }, ; //X3_FOLDER
	{ 'N'																	, .T. }} ) //X3_PYME

	aAdd( aSX3, { ;
	{ 'NJF'																	, .F. }, ; //X3_ARQUIVO
	{ ''																	, .F. }, ; //X3_ORDEM
	{ 'NJF_QTDAUT'															, .F. }, ; //X3_CAMPO
	{ 'N'																	, .T. }, ; //X3_TIPO
	{ 12																	, .F. }, ; //X3_TAMANHO
	{ 2																		, .F. }, ; //X3_DECIMAL
	{ 'Qt. Autoriz.'														, .F. }, ; //X3_TITULO
	{ 'Qt. Autoriz.'														, .T. }, ; //X3_TITSPA
	{ 'Qt. Autoriz.'														, .T. }, ; //X3_TITENG
	{ 'Quantidade da Autorizada'											, .T. }, ; //X3_DESCRIC
	{ 'Quantidade da Autorizada'											, .T. }, ; //X3_DESCSPA
	{ 'Quantidade da Autorizada'											, .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99'													, .T. }, ; //X3_PICTURE
	{ "POSITIVO()"															, .T. }, ; //X3_VALID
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
	{ 'NJF'																	, .F. }, ; //X3_ARQUIVO
	{ ''																	, .F. }, ; //X3_ORDEM
	{ 'NJF_LIBCTR'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 1																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Lib. Ctr.'															, .F. }, ; //X3_TITULO
	{ 'Lib. Ctr.'															, .F. }, ; //X3_TITSPA
	{ 'Lib. Ctr.'															, .F. }, ; //X3_TITENG
	{ 'Libera Contrato'														, .F. }, ; //X3_DESCRIC
	{ 'Libera Contrato'														, .F. }, ; //X3_DESCSPA
	{ 'Libera Contrato'														, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ "Pertence('01')"														, .F. }, ; //X3_VALID
	{ cUsadoNao																, .T. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ cReservOpc															, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ 'S'																	, .F. }, ; //X3_PROPRI
	{ 'S'																	, .F. }, ; //X3_BROWSE
	{ 'V'																	, .T. }, ; //X3_VISUAL
	{ ''																	, .F. }, ; //X3_CONTEXT
	{ ''																	, .F. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .F. }, ; //X3_CBOX
	{ '' 																	, .F. }, ; //X3_CBOXSPA
	{ ''																	, .F. }, ; //X3_CBOXENG
	{ ''																	, .F. }, ; //X3_PICTVAR
	{ ''																	, .F. }, ; //X3_WHEN
	{ ''																	, .F. }, ; //X3_INIBRW
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ '1'																	, .F. }, ; //X3_FOLDER
	{ 'N'																	, .F. }} ) //X3_PYME
	
	aAdd( aSX3, { ;
	{ 'NJF'																	, .F. }, ; //X3_ARQUIVO
	{ ''																	, .F. }, ; //X3_ORDEM
	{ 'NJF_SEMENT'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .F. }, ; //X3_TIPO
	{ 1																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Semente'																, .F. }, ; //X3_TITULO
	{ 'Semente'																, .F. }, ; //X3_TITSPA
	{ 'Semente'																, .F. }, ; //X3_TITENG
	{ 'Produto para Semente'												, .F. }, ; //X3_DESCRIC
	{ 'Produto para Semente'												, .F. }, ; //X3_DESCSPA
	{ 'Produto para Semente'												, .F. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ "Pertence('12')"														, .F. }, ; //X3_VALID
	{ cUsadoOpc																, .T. }, ; //X3_USADO
	{ '"2"'																	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ cReservOpc															, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ 'S'																	, .F. }, ; //X3_PROPRI
	{ 'N'																	, .F. }, ; //X3_BROWSE
	{ 'A'																	, .T. }, ; //X3_VISUAL
	{ 'R'																	, .F. }, ; //X3_CONTEXT
	{ ''																	, .F. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ '1=Sim;2=Nao'															, .F. }, ; //X3_CBOX
	{ '1=Sim;2=Nao' 														, .F. }, ; //X3_CBOXSPA
	{ '1=Sim;2=Nao'															, .F. }, ; //X3_CBOXENG
	{ ''																	, .F. }, ; //X3_PICTVAR
	{ ''																	, .F. }, ; //X3_WHEN
	{ ''																	, .F. }, ; //X3_INIBRW
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ '1'																	, .F. }, ; //X3_FOLDER
	{ 'N'																	, .F. }} ) //X3_PYME
	
	aAdd( aSX3, { ;
	{ 'NJF'																	, .F. }, ; //X3_ARQUIVO
	{ ''																	, .F. }, ; //X3_ORDEM
	{ 'NJF_QTDAMO'															, .F. }, ; //X3_CAMPO
	{ 'N'																	, .F. }, ; //X3_TIPO
	{ 12																	, .F. }, ; //X3_TAMANHO
	{ 2																		, .F. }, ; //X3_DECIMAL
	{ 'Qt. Amosta'															, .T. }, ; //X3_TITULO
	{ 'Qt. Amosta'															, .T. }, ; //X3_TITSPA
	{ 'Qt. Amosta'															, .T. }, ; //X3_TITENG
	{ 'Quantidade da Amostra'												, .T. }, ; //X3_DESCRIC
	{ 'Quantidade da Amostra'												, .T. }, ; //X3_DESCSPA
	{ 'Quantidade da Amostra'												, .T. }, ; //X3_DESCENG
	{ '@E 999,999,999.99'													, .T. }, ; //X3_PICTURE
	{ "POSITIVO()"															, .T. }, ; //X3_VALID
	{ cUsadoOpc																, .T. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ cReservOpc															, .F. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ 'S'																	, .F. }, ; //X3_PROPRI
	{ 'S'																	, .F. }, ; //X3_BROWSE
	{ ''																	, .T. }, ; //X3_VISUAL
	{ ''																	, .F. }, ; //X3_CONTEXT
	{ ''																	, .F. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .F. }, ; //X3_CBOX
	{ '' 																	, .F. }, ; //X3_CBOXSPA
	{ '1'																	, .F. }, ; //X3_CBOXENG
	{ ''																	, .F. }, ; //X3_PICTVAR
	{ ''																	, .F. }, ; //X3_WHEN
	{ ''																	, .F. }, ; //X3_INIBRW
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ '1'																	, .F. }, ; //X3_FOLDER
	{ 'N'																	, .F. }} ) //X3_PYME

	//--------------------
	// Campos Tabela NNI
	//--------------------
	aAdd( aSX3, { ;
	{ 'NNI'																	, .F. }, ; //X3_ARQUIVO
	{ ''																	, .F. }, ; //X3_ORDEM
	{ 'NNI_CODPRO'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 15																	, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Cod. Produto'														, .F. }, ; //X3_TITULO
	{ 'Cod. Produto'														, .T. }, ; //X3_TITSPA
	{ 'Cod. Produto'														, .T. }, ; //X3_TITENG
	{ 'Codigo do Produto'													, .T. }, ; //X3_DESCRIC
	{ 'Codigo do Produto'													, .T. }, ; //X3_DESCSPA
	{ 'Codigo do Produto'													, .T. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ "Vazio().OR.ExistCpo('SB1')"											, .T. }, ; //X3_VALID
	{ cUsadoOpc																, .F. }, ; //X3_USADO
	{ ''																	, .F. }, ; //X3_RELACAO
	{ 'SB1'																	, .F. }, ; //X3_F3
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
	{ 'NNI'																	, .F. }, ; //X3_ARQUIVO
	{ ''																	, .F. }, ; //X3_ORDEM		//NUNCA ATUALIZA
	{ 'NNI_PRODGR'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO		//SEMPRE ATUALIZA
	{ 4																		, .F. }, ; //X3_TAMANHO		//Altera somente pelo GRUPO (SXG) ou programa atualizador
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Grp. Produto'														, .T. }, ; //X3_TITULO		//NUNCA ATUALIZA
	{ 'Grp. Produto'														, .T. }, ; //X3_TITSPA		//SEMPRE ATUALIZA
	{ 'Grp. Produto'														, .T. }, ; //X3_TITENG		//SEMPRE ATUALIZA
	{ 'Grupo de Produto'													, .T. }, ; //X3_DESCRIC		//SEMPRE ATUALIZA
	{ 'Grupo de Produto'													, .T. }, ; //X3_DESCSPA		//SEMPRE ATUALIZA
	{ 'Grupo de Produto'													, .T. }, ; //X3_DESCENG		//SEMPRE ATUALIZA
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ "Vazio() .or. ExistCpo('SBM')"										, .T. }, ; //X3_VALID		//SEMPRE ATUALIZA
	{ cUsadoObr																, .F. }, ; //X3_USADO		//Se o cliente não pode alterar, o programa atualizador sobrepoe
	{ ''																	, .F. }, ; //X3_RELACAO		//Atualiza se o valor no dicionário destino estiver vazio. Ou seja, não sobrepõe valores já cadastrados
	{ 'SBM'																	, .F. }, ; //X3_F3			//Atualiza se o valor do novo dicionário NÃO estiver vazio. Ou seja, não "limpa" valores já   cadastrados
	{ 1																		, .F. }, ; //X3_NIVEL
	{ cReservObr															, .T. }, ; //X3_RESERV		//SEMPRE ATUALIZA
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER		//Atualiza caso o novo valor seja "S", ou seja, não limpa gatilho que já é disparado
	{ 'S'																	, .T. }, ; //X3_PROPRI		//SEMPRE ATUALIZA
	{ 'S'																	, .F. }, ; //X3_BROWSE		//NUNCA ATUALIZA
	{ 'A'																	, .F. }, ; //X3_VISUAL		//NUNCA ATUALIZA
	{ 'R'																	, .F. }, ; //X3_CONTEXT
	{ ''																	, .F. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER		//Atualiza se o valor no dicionário destino estiver vazio. Ou seja, não sobrepõe valores já cadastrados
	{ ''																	, .T. }, ; //X3_CBOX		//Atualiza se o valor do novo dicionário NÃO estiver vazio. Ou seja, não "limpa" valores já cadastrados
	{ '' 																	, .T. }, ; //X3_CBOXSPA		//Atualiza se o valor do novo dicionário NÃO estiver vazio. Ou seja, não "limpa" valores já cadastrados
	{ ''																	, .T. }, ; //X3_CBOXENG		//Atualiza se o valor do novo dicionário NÃO estiver vazio. Ou seja, não "limpa" valores já cadastrados
	{ ''																	, .F. }, ; //X3_PICTVAR		//Atualiza se o valor do novo dicionário NÃO estiver vazio. Ou seja, não "limpa" valores já cadastrados
	{ ''																	, .F. }, ; //X3_WHEN		//Atualiza se o valor do novo dicionário NÃO estiver vazio. Ou seja, não "limpa" valores já cadastrados
	{ ''																	, .F. }, ; //X3_INIBRW		//Atualiza se o valor do novo dicionário NÃO estiver vazio. Ou seja, não "limpa" valores já cadastrados
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ '1'																	, .T. }, ; //X3_FOLDER		//SEMPRE ATUALIZA
	{ 'N'																	, .T. }} ) //X3_PYME		//SEMPRE ATUALIZA

	aAdd( aSX3, { ;
	{ 'NNI'																	, .F. }, ; //X3_ARQUIVO
	{ ''																	, .F. }, ; //X3_ORDEM
	{ 'NNI_QLDANA'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 1																		, .F. }, ; //X3_TAMANHO
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Blq.Qlidade?'														, .F. }, ; //X3_TITULO
	{ 'Blq.Qlidade?'														, .T. }, ; //X3_TITSPA
	{ 'Blq.Qlidade?'														, .T. }, ; //X3_TITENG
	{ 'Blq.Qlidade?'														, .T. }, ; //X3_DESCRIC
	{ 'Blq.Qlidade?'														, .T. }, ; //X3_DESCSPA
	{ 'Blq.Qlidade?'														, .T. }, ; //X3_DESCENG
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ "Pertence('1234')"													, .T. }, ; //X3_VALID
	{ cUsadoOpc																, .F. }, ; //X3_USADO
	{ '1'																	, .F. }, ; //X3_RELACAO
	{ ''																	, .F. }, ; //X3_F3
	{ 1																		, .F. }, ; //X3_NIVEL
	{ cReservOpc															, .T. }, ; //X3_RESERV
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER
	{ 'S'																	, .T. }, ; //X3_PROPRI
	{ 'N'																	, .F. }, ; //X3_BROWSE
	{ 'R'																	, .F. }, ; //X3_VISUAL
	{ 'A'																	, .F. }, ; //X3_CONTEXT
	{ ''																	, .F. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ '1=Não;2=Entrada;3=Saída;4=Entrada/Saída'								, .T. }, ; //X3_CBOX
	{ '1=Não;2=Entrada;3=Saída;4=Entrada/Saída' 							, .T. }, ; //X3_CBOXSPA
	{ '1=Não;2=Entrada;3=Saída;4=Entrada/Saída'								, .T. }, ; //X3_CBOXENG
	{ ''																	, .F. }, ; //X3_PICTVAR
	{ ''																	, .F. }, ; //X3_WHEN
	{ ''																	, .F. }, ; //X3_INIBRW
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ '1'																	, .T. }, ; //X3_FOLDER
	{ 'N'																	, .T. }} ) //X3_PYME

	//--------------------
	// Campos Tabela NNK
	//--------------------
	aAdd( aSX3, { ;
	{ 'NNK'																	, .F. }, ; //X3_ARQUIVO
	{ ''																	, .F. }, ; //X3_ORDEM		//NUNCA ATUALIZA
	{ 'NNK_PROALT'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO		//SEMPRE ATUALIZA
	{ 15																	, .F. }, ; //X3_TAMANHO		//Altera somente pelo GRUPO (SXG) ou programa atualizador
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Produto Alt'															, .F. }, ; //X3_TITULO		//NUNCA ATUALIZA
	{ 'Produto Alt'															, .T. }, ; //X3_TITSPA		//SEMPRE ATUALIZA
	{ 'Produto Alt'															, .T. }, ; //X3_TITENG		//SEMPRE ATUALIZA
	{ 'Produto Alternativo'													, .T. }, ; //X3_DESCRIC		//SEMPRE ATUALIZA
	{ 'Produto Alternativo'													, .T. }, ; //X3_DESCSPA		//SEMPRE ATUALIZA
	{ 'Produto Alternativo'													, .T. }, ; //X3_DESCENG		//SEMPRE ATUALIZA
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ "Vazio().or.ExistCpo('SB1') .and. AGRA035PRAT()"						, .T. }, ; //X3_VALID		//SEMPRE ATUALIZA
	{ cUsadoOpc																, .F. }, ; //X3_USADO		//Se o cliente não pode alterar, o programa atualizador sobrepoe
	{ ""																	, .F. }, ; //X3_RELACAO		//Atualiza se o valor no dicionário destino estiver vazio. Ou seja, não sobrepõe valores já cadastrados
	{ 'SB1'																	, .F. }, ; //X3_F3			//Atualiza se o valor do novo dicionário NÃO estiver vazio. Ou seja, não "limpa" valores já   cadastrados
	{ 1																		, .F. }, ; //X3_NIVEL
	{ cReservOpc															, .T. }, ; //X3_RESERV		//SEMPRE ATUALIZA
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER		//Atualiza caso o novo valor seja "S", ou seja, não limpa gatilho que já é disparado
	{ 'S'																	, .T. }, ; //X3_PROPRI		//SEMPRE ATUALIZA
	{ 'N'																	, .F. }, ; //X3_BROWSE		//NUNCA ATUALIZA
	{ 'A'																	, .F. }, ; //X3_VISUAL		//NUNCA ATUALIZA
	{ 'R'																	, .F. }, ; //X3_CONTEXT
	{ ''																	, .F. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER		//Atualiza se o valor no dicionário destino estiver vazio. Ou seja, não sobrepõe valores já cadastrados
	{ ''																	, .T. }, ; //X3_CBOX		//Atualiza se o valor do novo dicionário NÃO estiver vazio. Ou seja, não "limpa" valores já cadastrados
	{ '' 																	, .T. }, ; //X3_CBOXSPA		//Atualiza se o valor do novo dicionário NÃO estiver vazio. Ou seja, não "limpa" valores já cadastrados
	{ ''																	, .T. }, ; //X3_CBOXENG		//Atualiza se o valor do novo dicionário NÃO estiver vazio. Ou seja, não "limpa" valores já cadastrados
	{ ''																	, .F. }, ; //X3_PICTVAR		//Atualiza se o valor do novo dicionário NÃO estiver vazio. Ou seja, não "limpa" valores já cadastrados
	{ "If(type('lNNKPROALT')!='U',lNNKPROALT,.T.)"							, .F. }, ; //X3_WHEN		//Atualiza se o valor do novo dicionário NÃO estiver vazio. Ou seja, não "limpa" valores já cadastrados
	{ ''																	, .F. }, ; //X3_INIBRW		//Atualiza se o valor do novo dicionário NÃO estiver vazio. Ou seja, não "limpa" valores já cadastrados
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ '1'																	, .T. }, ; //X3_FOLDER		//SEMPRE ATUALIZA
	{ 'N'																	, .T. }} ) //X3_PYME		//SEMPRE ATUALIZA

//--------------------
// Campos Tabela NJJ
//--------------------
	aAdd( aSX3, { ;
	{ 'NJJ'																	, .F. }, ; //X3_ARQUIVO
	{ ''																	, .F. }, ; //X3_ORDEM		//NUNCA ATUALIZA
	{ 'NJJ_CODCTR'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO		//SEMPRE ATUALIZA
	{ 6																		, .F. }, ; //X3_TAMANHO		//Altera somente pelo GRUPO (SXG) ou programa atualizador
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Contrato'															, .F. }, ; //X3_TITULO		//NUNCA ATUALIZA
	{ 'Contrato'															, .T. }, ; //X3_TITSPA		//SEMPRE ATUALIZA
	{ 'Contrato'															, .T. }, ; //X3_TITENG		//SEMPRE ATUALIZA
	{ 'Codigo do Contrato'													, .T. }, ; //X3_DESCRIC		//SEMPRE ATUALIZA
	{ 'Codigo do Contrato'													, .T. }, ; //X3_DESCSPA		//SEMPRE ATUALIZA
	{ 'Codigo do Contrato'													, .T. }, ; //X3_DESCENG		//SEMPRE ATUALIZA
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ "Vazio().Or.(ExistCpo('NJR',M->NJJ_CODCTR) .and. OGA250CT1())"		, .T. }, ; //X3_VALID		//SEMPRE ATUALIZA
	{ cUsadoOpc																, .F. }, ; //X3_USADO		//Se o cliente não pode alterar, o programa atualizador sobrepoe
	{ ""																	, .F. }, ; //X3_RELACAO		//Atualiza se o valor no dicionário destino estiver vazio. Ou seja, não sobrepõe valores já cadastrados
	{ 'NJJ001'	 															, .F. }, ; //X3_F3			//Atualiza se o valor do novo dicionário NÃO estiver vazio. Ou seja, não "limpa" valores já   cadastrados
	{ 1																		, .F. }, ; //X3_NIVEL
	{ cReservOpc															, .T. }, ; //X3_RESERV		//SEMPRE ATUALIZA
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER		//Atualiza caso o novo valor seja "S", ou seja, não limpa gatilho que já é disparado
	{ 'S'																	, .T. }, ; //X3_PROPRI		//SEMPRE ATUALIZA
	{ 'S'																	, .F. }, ; //X3_BROWSE		//NUNCA ATUALIZA
	{ 'A'																	, .F. }, ; //X3_VISUAL		//NUNCA ATUALIZA
	{ 'R'																	, .F. }, ; //X3_CONTEXT
	{ ''																	, .F. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER		//Atualiza se o valor no dicionário destino estiver vazio. Ou seja, não sobrepõe valores já cadastrados
	{ ''																	, .T. }, ; //X3_CBOX		//Atualiza se o valor do novo dicionário NÃO estiver vazio. Ou seja, não "limpa" valores já cadastrados
	{ '' 																	, .T. }, ; //X3_CBOXSPA		//Atualiza se o valor do novo dicionário NÃO estiver vazio. Ou seja, não "limpa" valores já cadastrados
	{ ''																	, .T. }, ; //X3_CBOXENG		//Atualiza se o valor do novo dicionário NÃO estiver vazio. Ou seja, não "limpa" valores já cadastrados
	{ ''																	, .F. }, ; //X3_PICTVAR		//Atualiza se o valor do novo dicionário NÃO estiver vazio. Ou seja, não "limpa" valores já cadastrados
	{ ""																	, .F. }, ; //X3_WHEN		//Atualiza se o valor do novo dicionário NÃO estiver vazio. Ou seja, não "limpa" valores já cadastrados
	{ ''																	, .F. }, ; //X3_INIBRW		//Atualiza se o valor do novo dicionário NÃO estiver vazio. Ou seja, não "limpa" valores já cadastrados
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ '1'																	, .T. }, ; //X3_FOLDER		//SEMPRE ATUALIZA
	{ 'N'																	, .T. }} ) //X3_PYME		//SEMPRE ATUALIZA

//--------------------
// Campos Tabela NK3
//--------------------
	aAdd( aSX3, { ;
	{ 'NK3'																	, .F. }, ; //X3_ARQUIVO
	{ ''																	, .F. }, ; //X3_ORDEM		//NUNCA ATUALIZA
	{ 'NK3_DESPRO'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO		//SEMPRE ATUALIZA
	{ TamSX3("B1_DESC")[1]													, .F. }, ; //X3_TAMANHO		//Altera somente pelo GRUPO (SXG) ou programa atualizador
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Desc. Produt'														, .F. }, ; //X3_TITULO		//NUNCA ATUALIZA
	{ 'Desc. Produt'														, .T. }, ; //X3_TITSPA		//SEMPRE ATUALIZA
	{ 'Desc. Produt'														, .T. }, ; //X3_TITENG		//SEMPRE ATUALIZA
	{ 'Descricao do Produto'												, .T. }, ; //X3_DESCRIC		//SEMPRE ATUALIZA
	{ 'Descricao do Produto'												, .T. }, ; //X3_DESCSPA		//SEMPRE ATUALIZA
	{ 'Descricao do Produto'												, .T. }, ; //X3_DESCENG		//SEMPRE ATUALIZA
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ ""																	, .T. }, ; //X3_VALID		//SEMPRE ATUALIZA
	{ cUsadoOpc																, .F. }, ; //X3_USADO		//Se o cliente não pode alterar, o programa atualizador sobrepoe
	{ "POSICIONE('SB1',1,XFILIAL('SB1')+NK3->NK3_CODPRO,'B1_DESC')"			, .F. }, ; //X3_RELACAO		//Atualiza se o valor no dicionário destino estiver vazio. Ou seja, não sobrepõe valores já cadastrados
	{ ''		 															, .F. }, ; //X3_F3			//Atualiza se o valor do novo dicionário NÃO estiver vazio. Ou seja, não "limpa" valores já   cadastrados
	{ 1																		, .F. }, ; //X3_NIVEL
	{ cReservOpc															, .T. }, ; //X3_RESERV		//SEMPRE ATUALIZA
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER		//Atualiza caso o novo valor seja "S", ou seja, não limpa gatilho que já é disparado
	{ 'S'																	, .T. }, ; //X3_PROPRI		//SEMPRE ATUALIZA
	{ 'S'																	, .F. }, ; //X3_BROWSE		//NUNCA ATUALIZA
	{ 'V'																	, .F. }, ; //X3_VISUAL		//NUNCA ATUALIZA
	{ 'V'																	, .F. }, ; //X3_CONTEXT
	{ ''																	, .F. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER		//Atualiza se o valor no dicionário destino estiver vazio. Ou seja, não sobrepõe valores já cadastrados
	{ ''																	, .T. }, ; //X3_CBOX		//Atualiza se o valor do novo dicionário NÃO estiver vazio. Ou seja, não "limpa" valores já cadastrados
	{ '' 																	, .T. }, ; //X3_CBOXSPA		//Atualiza se o valor do novo dicionário NÃO estiver vazio. Ou seja, não "limpa" valores já cadastrados
	{ ''																	, .T. }, ; //X3_CBOXENG		//Atualiza se o valor do novo dicionário NÃO estiver vazio. Ou seja, não "limpa" valores já cadastrados
	{ ''																	, .F. }, ; //X3_PICTVAR		//Atualiza se o valor do novo dicionário NÃO estiver vazio. Ou seja, não "limpa" valores já cadastrados
	{ ""																	, .F. }, ; //X3_WHEN		//Atualiza se o valor do novo dicionário NÃO estiver vazio. Ou seja, não "limpa" valores já cadastrados
	{ "POSICIONE('SB1',1,XFILIAL('SB1')+NK3->NK3_CODPRO,'B1_DESC')"			, .F. }, ; //X3_INIBRW		//Atualiza se o valor do novo dicionário NÃO estiver vazio. Ou seja, não "limpa" valores já cadastrados
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ '1'																	, .T. }, ; //X3_FOLDER		//SEMPRE ATUALIZA
	{ 'N'																	, .T. }} ) //X3_PYME		//SEMPRE ATUALIZA
	
//--------------------
// Campos Tabela NJG
//--------------------
	aAdd( aSX3, { ;
	{ 'NJG'																	, .F. }, ; //X3_ARQUIVO
	{ ''																	, .F. }, ; //X3_ORDEM		//NUNCA ATUALIZA
	{ 'NJG_DESRES'															, .F. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO		//SEMPRE ATUALIZA
	{ 40																	, .T. }, ; //X3_TAMANHO		//Altera somente pelo GRUPO (SXG) ou programa atualizador
	{ 0																		, .F. }, ; //X3_DECIMAL
	{ 'Des Resultado'														, .F. }, ; //X3_TITULO		//NUNCA ATUALIZA
	{ 'Des Resultado'														, .T. }, ; //X3_TITSPA		//SEMPRE ATUALIZA
	{ 'Des Resultado'														, .T. }, ; //X3_TITENG		//SEMPRE ATUALIZA
	{ 'Descrição Resultado'													, .T. }, ; //X3_DESCRIC		//SEMPRE ATUALIZA
	{ 'Descrição Resultado'													, .T. }, ; //X3_DESCSPA		//SEMPRE ATUALIZA
	{ 'Descrição Resultado'													, .T. }, ; //X3_DESCENG		//SEMPRE ATUALIZA
	{ '@!'																	, .F. }, ; //X3_PICTURE
	{ ""																	, .T. }, ; //X3_VALID		//SEMPRE ATUALIZA
	{ cUsadoOpc																, .F. }, ; //X3_USADO		//Se o cliente não pode alterar, o programa atualizador sobrepoe
	{ "If(Inclui,' ',Posicione('NNK',1,xFilial('NNK')+NJG->(NJG_CODDES+NJG_ITEM),'NNK_DESRES'))", .T. }, ; //X3_RELACAO		//Atualiza se o valor no dicionário destino estiver vazio. Ou seja, não sobrepõe valores já cadastrados
	{ ''		 															, .F. }, ; //X3_F3			//Atualiza se o valor do novo dicionário NÃO estiver vazio. Ou seja, não "limpa" valores já   cadastrados
	{ 1																		, .F. }, ; //X3_NIVEL
	{ cReservOpc															, .T. }, ; //X3_RESERV		//SEMPRE ATUALIZA
	{ ''																	, .F. }, ; //X3_CHECK
	{ ''																	, .F. }, ; //X3_TRIGGER		//Atualiza caso o novo valor seja "S", ou seja, não limpa gatilho que já é disparado
	{ 'S'																	, .T. }, ; //X3_PROPRI		//SEMPRE ATUALIZA
	{ 'S'																	, .F. }, ; //X3_BROWSE		//NUNCA ATUALIZA
	{ 'V'																	, .F. }, ; //X3_VISUAL		//NUNCA ATUALIZA
	{ 'V'																	, .F. }, ; //X3_CONTEXT
	{ ''																	, .F. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER		//Atualiza se o valor no dicionário destino estiver vazio. Ou seja, não sobrepõe valores já cadastrados
	{ ''																	, .T. }, ; //X3_CBOX		//Atualiza se o valor do novo dicionário NÃO estiver vazio. Ou seja, não "limpa" valores já cadastrados
	{ '' 																	, .T. }, ; //X3_CBOXSPA		//Atualiza se o valor do novo dicionário NÃO estiver vazio. Ou seja, não "limpa" valores já cadastrados
	{ ''																	, .T. }, ; //X3_CBOXENG		//Atualiza se o valor do novo dicionário NÃO estiver vazio. Ou seja, não "limpa" valores já cadastrados
	{ ''																	, .F. }, ; //X3_PICTVAR		//Atualiza se o valor do novo dicionário NÃO estiver vazio. Ou seja, não "limpa" valores já cadastrados
	{ ""																	, .F. }, ; //X3_WHEN		//Atualiza se o valor do novo dicionário NÃO estiver vazio. Ou seja, não "limpa" valores já cadastrados
	{ "Posicione('NNK',1,xFilial('NNK')+NJG->(NJG_CODDES+M->NJG_ITEM),'NNK_DESRES')", .T. }, ; //X3_INIBRW		//Atualiza se o valor do novo dicionário NÃO estiver vazio. Ou seja, não "limpa" valores já cadastrados
	{ ''																	, .F. }, ; //X3_GRPSXG
	{ '1'																	, .T. }, ; //X3_FOLDER		//SEMPRE ATUALIZA
	{ 'N'																	, .T. }} ) //X3_PYME		//SEMPRE ATUALIZA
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
			//
			// Se o campo estiver diferente da estrutura (VERIFICA CAMPO COM .F. OU .T.
			//  					
				//If aSX3[nI][nJ][2]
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
				//EndIf
			Next

		EndIf

		oProcess:IncRegua2( "Atualizando Campos de Tabelas (SX3)..." ) //"Atualizando Campos de Tabelas (SX3)..."

	Next nI

	/************************************************************
	  FUNÇÃO PARA ALTERAR ORDEM DOS CAMPOS QUANDO NECESSARIO 
	  INSERÇÃO MANUALMENTE - PARA CADA TABELA 
 	  Parâmetros: cOrdTro  - Ordem do campo a ser trocado                            
	              cOrdNov  - Ordem do campo a ser inserido(logo após)                 


	************************************************************/
	dbselectarea("SX3")
	dbsetorder(2)
	If dbseek("NJF_TIPAMO")	//INFORMAR CAMPO PARA ALTERAÇÃO DA ORDEM
		cOrdTro := SX3->X3_ORDEM
		
		//INFORMAR ORDEM ANTERIOR PARA ALTERAR NA POSIÇÃO SEGUINTE EX: 02 IRÁ ALTERAR A POSICAO 03
		cOrdNov	:= "02"
	 	
		If cOrdTro <> cOrdNov
			AGRALORDSX3(SX3->X3_ARQUIVO,cOrdTro,cOrdNov)
		EndIf
	EndIf

	cTexto += CRLF + "Final da Atualização" + " SX3" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualização"

	
	dbselectarea("SX3")
	dbsetorder(2)
	If dbseek("NJF_UM1PRO")	//INFORMAR CAMPO PARA ALTERAÇÃO DA ORDEM
		cOrdTro := SX3->X3_ORDEM
		cOrdNov	:= "16"
		If cOrdTro <> cOrdNov
			AGRALORDSX3(SX3->X3_ARQUIVO,cOrdTro,cOrdNov)
		EndIf
	EndIf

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

//--------------------
// Indices Tabela NJF
//--------------------
	aAdd( aSIX, { ;
	'NJF'																	, ; //INDICE
	'4'																		, ; //ORDEM
	'NJF_FILIAL+NJF_TIPAMO'													, ; //CHAVE
	'Tipo Amostra'															, ; //DESCRICAO
	'Tipo Amostra'															, ; //DESCSPA
	'Tipo Amostra'															, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

	aAdd( aSIX, { ;
	'NJF'																	, ; //INDICE
	'5'																		, ; //ORDEM
	'NJF_FILIAL+NJF_CODCTR+NJF_ITMAUT'										, ; //CHAVE
	'Contrato+ Amostra'														, ; //DESCRICAO
	'Contrato+ Amostra'														, ; //DESCSPA
	'Contrato+ Amostra'														, ; //DESCENG
	'S'																		, ; //PROPRI
	''																		, ; //F3
	''																		, ; //NICKNAME
	'S'																		} ) //SHOWPESQ

	aAdd( aSIX, { ;
	'NNI'																	, ; //INDICE
	'4'																		, ; //ORDEM
	'NNI_FILIAL+NNI_PRODGR+NNI_CODPRO'										, ; //CHAVE
	'Grupo+Produto'															, ; //DESCRICAO
	'Grupo+Produto'															, ; //DESCSPA
	'Grupo+Produto'															, ; //DESCENG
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
	
	aAdd( aSX6, { ;
	''																		, ; //X6_FIL
	'MV_AGRDES'																, ; //X6_VAR
	'C'																		, ; //X6_TIPO
	'Para 1 = Codigo do produto e obrigatorio.'								, ; //X6_DESCRIC
	'Para 1 = Codigo do produto e obrigatorio.'								, ; //X6_DSCSPA
	'Para 1 = Codigo do produto e obrigatorio.'								, ; //X6_DSCENG
	'Para 2 = Codigo do produto nao e obrigatorio.'							, ; //X6_DESC1
	'Para 2 = Codigo do produto nao e obrigatorio.'							, ; //X6_DSCSPA1
	'Para 2 = Codigo do produto nao e obrigatorio.'							, ; //X6_DSCENG1
	''																		, ; //X6_DESC2
	''																		, ; //X6_DSCSPA2
	''																		, ; //X6_DSCENG2
	'2'																		, ; //X6_CONTEUD
	'2'																		, ; //X6_CONTSPA
	'2'																		, ; //X6_CONTENG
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

/*/{Protheus.doc} FSAtuSX7
Função de processamento da gravação do SX7 - Gatilhos

@author TOTVS Protheus
@since  20/01/2015
@obs    Gerado por EXPORDIC - V.4.22.10.7 EFS / Upd. V.4.19.12 EFS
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
// Campo NJF_CODPRO
//
	aAdd( aSX7, { ;
	'NJF_CODPRO'															, ; //X7_CAMPO
	'003'																	, ; //X7_SEQUENC
	"IF(SB5->B5_SEMENTE == '1','1','2')"									, ; //X7_REGRA
	'NJF_SEMENT'															, ; //X7_CDOMIN
	'P'																		, ; //X7_TIPO
	'S'																		, ; //X7_SEEK
	'SB5'																	, ; //X7_ALIAS
	1																		, ; //X7_ORDEM
	"xFilial('SB5')+M->NJF_CODPRO"											, ; //X7_CHAVE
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
	
	//Para deletar gatilhos
	cCGat := "NJF_CODPRO"				//Campo gatilho
	cSGat := "004"						//Sequencia gatilho
	cCond := "SX7->X7_SEQUENC = '004'"	//Condição para exclusao
	If dbSeek(cCGat+cSGat)
		AGRDELWHILE("SX7",cCGat+cSGat,1,.F.,.T.,cCond)
		AutoGrLog( "Foi deletado o gatilho " + cCGat + "/" + cSGat )
	EndIf
	
	For nI := 1 To Len( aSX7 )

		If !SX7->( dbSeek( PadR( aSX7[nI][1], nTamSeek ) + aSX7[nI][2] ) )

			If !( aSX7[nI][1] $ cAlias )
				cAlias += aSX7[nI][1] + "/"
				AutoGrLog( "Foi incluído o gatilho " + aSX7[nI][1] + "/" + aSX7[nI][2] )
			EndIf

			RecLock( "SX7", .T. )
		Else

			If !( aSX7[nI][1] $ cAlias )
				cAlias += aSX7[nI][1] + "/"
				AutoGrLog( "Foi alterado o gatilho " + aSX7[nI][1] + "/" + aSX7[nI][2] )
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

		If SX3->( dbSeek( SX7->X7_CAMPO ) )
			RecLock( "SX3", .F. )
			SX3->X3_TRIGGER := "S"
			MsUnLock()
		EndIf

		oProcess:IncRegua2( "Atualizando Arquivos (SX7)..." )

	Next nI

	RestArea( aAreaSX3 )

	AutoGrLog( CRLF + "Final da Atualização" + " SX7" + CRLF + Replicate( "-", 128 ) + CRLF )

Return NIL