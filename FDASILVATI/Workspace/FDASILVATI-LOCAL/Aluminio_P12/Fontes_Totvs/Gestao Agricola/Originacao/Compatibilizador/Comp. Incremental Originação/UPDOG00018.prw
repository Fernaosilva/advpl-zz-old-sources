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

Function UPDOG00018()
	Local 	nx :=	0
	Local   cTCBuild  := "TCGetBuild"
	Local 	cUpdate	  := "UPDATE: UPDOG00018"
		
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
    Local cTexto     := ""
    Local lTodosNao  := .F.
    Local lTodosSim  := .F.
    Local nI         := 0
    Local nJ         := 0
    Local nOpcA      := 0
    Local nPosArq    := 1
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

	aEstrut := { "X3_ARQUIVO",  "X3_ORDEM",		"X3_CAMPO",		"X3_TIPO",		"X3_TAMANHO",	"X3_DECIMAL",	"X3_TITULO",;
	             "X3_TITSPA",	"X3_TITENG", 	"X3_DESCRIC",	"X3_DESCSPA", 	"X3_DESCENG",	"X3_PICTURE",	"X3_VALID", ;
	             "X3_USADO" ,	"X3_RELACAO",	"X3_F3",		"X3_NIVEL",		"X3_RESERV",	"X3_CHECK",		"X3_TRIGGER",;
	             "X3_PROPRI",	"X3_BROWSE" , 	"X3_VISUAL",	"X3_CONTEXT",	"X3_OBRIGAT",	"X3_VLDUSER", 	"X3_CBOX",;
	             "X3_CBOXSPA",	"X3_CBOXENG", 	"X3_PICTVAR",	"X3_WHEN",		"X3_INIBRW",	"X3_GRPSXG",	"X3_FOLDER",;
	             "X3_CONDSQL",	"X3_CHKSQL",	"X3_IDXSRV",	"X3_ORTOGRA",	"X3_TELA",		"X3_POSLGT", 	"X3_IDXFLD",;
	             "X3_AGRUP"  ,	"X3_PYME"}

    aPergunt := {"X3_TAMANHO","X3_DECIMAL","X3_RELACAO","X3_F3","X3_CBOX","X3_WHEN","X3_INIBRW","X3_FOLDER"}

//===========================================================================
	/*-----------------------------------
    | NNJ - Itens da Tabela de Desconto |
    -----------------------------------*/
	aAdd( aSX3, { ;
	{'NNJ'																	, .T. }, ; //X3_ARQUIVO
	{''																		, .T. }, ; //X3_ORDEM
	{'NNJ_TIPRES'															, .T. }, ; //X3_CAMPO
	{'C'																	, .T. }, ; //X3_TIPO
	{1																		, .T. }, ; //X3_TAMANHO
	{0																		, .T. }, ; //X3_DECIMAL
	{'Tipo Result.'															, .T. }, ; //X3_TITULO
	{'Tipo Result.'															, .T. }, ; //X3_TITSPA
	{'Tipo Result.'															, .T. }, ; //X3_TITENG
	{'Tipo do Resultado'													, .T. }, ; //X3_DESCRIC
	{'Tipo do Resultado'													, .T. }, ; //X3_DESCSPA
	{'Tipo do Resultado'													, .T. }, ; //X3_DESCENG
	{'@!'																	, .T. }, ; //X3_PICTURE
	{''																		, .T. }, ; //X3_VALID
	{cUsadoObr																, .T. }, ; //X3_USADO
	{"'P'"																	, .T. }, ; //X3_RELACAO
	{''																		, .T. }, ; //X3_F3
	{1																		, .T. }, ; //X3_NIVEL
	{cReservObr																, .T. }, ; //X3_RESERV
	{''																		, .T. }, ; //X3_CHECK
	{''																		, .T. }, ; //X3_TRIGGER
	{'S'																	, .T. }, ; //X3_PROPRI
	{'N'																	, .T. }, ; //X3_BROWSE
	{'A'																	, .T. }, ; //X3_VISUAL
	{'R'																	, .T. }, ; //X3_CONTEXT
	{''																		, .T. }, ; //X3_OBRIGAT
	{''																		, .T. }, ; //X3_VLDUSER
	{'F=Faixa;P=Percentual'													, .T. }, ; //X3_CBOX
	{'F=Faixa;P=Percentual'													, .T. }, ; //X3_CBOXSPA
	{'F=Faixa;P=Percentual'													, .T. }, ; //X3_CBOXENG
	{''																		, .T. }, ; //X3_PICTVAR
	{''																		, .T. }, ; //X3_WHEN
	{''																		, .T. }, ; //X3_INIBRW
	{''																		, .T. }, ; //X3_GRPSXG
	{''																		, .T. }, ; //X3_FOLDER
	{''																		, .T. }, ; //X3_CONDSQL
	{''																		, .T. }, ; //X3_CHKSQL
	{''																		, .T. }, ; //X3_IDXSRV
	{'N'																	, .T. }, ; //X3_ORTOGRA
	{''																		, .T. }, ; //X3_TELA
	{''																		, .T. }, ; //X3_POSLGT
	{'N'																	, .T. }, ; //X3_IDXFLD
	{''																		, .T. }, ; //X3_AGRUP
	{'S'																	, .T. }} ) //X3_PYME

    /*--------------------------------------
    | NNK - SubItens da Tabela de Desconto |
    --------------------------------------*/
   	aAdd( aSX3, { ;
	{'NNK'																	, .T. }, ; //X3_ARQUIVO
	{''																		, .T. }, ; //X3_ORDEM
	{'NNK_PERINI'															, .T. }, ; //X3_CAMPO
	{'N'																	, .T. }, ; //X3_TIPO
	{8																		, .T. }, ; //X3_TAMANHO
	{2																		, .T. }, ; //X3_DECIMAL
	{'Inicial'																, .T. }, ; //X3_TITULO
	{'Inicial'																, .T. }, ; //X3_TITSPA
	{'Inicial'																, .T. }, ; //X3_TITENG
	{'Valor Inicial'														, .T. }, ; //X3_DESCRIC
	{'Valor Inicial'														, .T. }, ; //X3_DESCSPA
	{'Valor Inicial'														, .T. }, ; //X3_DESCENG
	{'@E 99,999.99'															, .T. }, ; //X3_PICTURE
	{'AGRA035DES()'															, .T. }, ; //X3_VALID
	{cUsadoOpc																, .T. }, ; //X3_USADO
	{''																		, .T. }, ; //X3_RELACAO
	{''																		, .T. }, ; //X3_F3
	{1																		, .T. }, ; //X3_NIVEL
	{cReservOpc																, .T. }, ; //X3_RESERV
	{''																		, .T. }, ; //X3_CHECK
	{''																		, .T. }, ; //X3_TRIGGER
	{'S'																	, .T. }, ; //X3_PROPRI
	{'S'																	, .T. }, ; //X3_BROWSE
	{'A'																	, .T. }, ; //X3_VISUAL
	{'R'																	, .T. }, ; //X3_CONTEXT
	{''																		, .T. }, ; //X3_OBRIGAT
	{''																		, .T. }, ; //X3_VLDUSER
	{''																		, .T. }, ; //X3_CBOX
	{''																		, .T. }, ; //X3_CBOXSPA
	{''																		, .T. }, ; //X3_CBOXENG
	{''																		, .T. }, ; //X3_PICTVAR
	{''																		, .T. }, ; //X3_WHEN
	{''																		, .T. }, ; //X3_INIBRW
	{''																		, .T. }, ; //X3_GRPSXG
	{''																		, .T. }, ; //X3_FOLDER
	{''																		, .T. }, ; //X3_CONDSQL
	{''																		, .T. }, ; //X3_CHKSQL
	{''																		, .T. }, ; //X3_IDXSRV
	{'N'																	, .T. }, ; //X3_ORTOGRA
	{''																		, .T. }, ; //X3_TELA
	{'1'																	, .T. }, ; //X3_POSLGT
	{'N'																	, .T. }, ; //X3_IDXFLD
	{''																		, .T. }, ; //X3_AGRUP
	{'S'																	, .T. }} ) //X3_PYME
    
 	aAdd( aSX3, { ;
	{'NNK'																	, .T. }, ; //X3_ARQUIVO
	{''																		, .T. }, ; //X3_ORDEM
	{'NNK_PERFIM'															, .T. }, ; //X3_CAMPO
	{'N'																	, .T. }, ; //X3_TIPO
	{8																		, .T. }, ; //X3_TAMANHO
	{2																		, .T. }, ; //X3_DECIMAL
	{'Final'																, .T. }, ; //X3_TITULO
	{'Final'																, .T. }, ; //X3_TITSPA
	{'Final'																, .T. }, ; //X3_TITENG
	{'Valor Final'															, .T. }, ; //X3_DESCRIC
	{'Valor Final'															, .T. }, ; //X3_DESCSPA
	{'Valor Final'															, .T. }, ; //X3_DESCENG
	{'@E 99,999.99'															, .T. }, ; //X3_PICTURE
	{'AGRA035DES()'															, .T. }, ; //X3_VALID
	{cUsadoOpc																, .T. }, ; //X3_USADO
	{''																		, .T. }, ; //X3_RELACAO
	{''																		, .T. }, ; //X3_F3
	{1																		, .T. }, ; //X3_NIVEL
	{cReservOpc																, .T. }, ; //X3_RESERV
	{''																		, .T. }, ; //X3_CHECK
	{''																		, .T. }, ; //X3_TRIGGER
	{'S'																	, .T. }, ; //X3_PROPRI
	{'S'																	, .T. }, ; //X3_BROWSE
	{'A'																	, .T. }, ; //X3_VISUAL
	{'R'																	, .T. }, ; //X3_CONTEXT
	{''																		, .T. }, ; //X3_OBRIGAT
	{''																		, .T. }, ; //X3_VLDUSER
	{''																		, .T. }, ; //X3_CBOX
	{''																		, .T. }, ; //X3_CBOXSPA
	{''																		, .T. }, ; //X3_CBOXENG
	{''																		, .T. }, ; //X3_PICTVAR
	{''																		, .T. }, ; //X3_WHEN
	{''																		, .T. }, ; //X3_INIBRW
	{''																		, .T. }, ; //X3_GRPSXG
	{''																		, .T. }, ; //X3_FOLDER
	{''																		, .T. }, ; //X3_CONDSQL
	{''																		, .T. }, ; //X3_CHKSQL
	{''																		, .T. }, ; //X3_IDXSRV
	{'N'																	, .T. }, ; //X3_ORTOGRA
	{''																		, .T. }, ; //X3_TELA
	{'1'																	, .T. }, ; //X3_POSLGT
	{'N'																	, .T. }, ; //X3_IDXFLD
	{''																		, .T. }, ; //X3_AGRUP
	{'S'																	, .T. }} ) //X3_PYME

    /*--------------------------------------
    | NJK - Classificações do Romaneio     |
    --------------------------------------*/
 	aAdd( aSX3, { ;
	{'NJK'																	, .T. }, ; //X3_ARQUIVO
	{''																		, .T. }, ; //X3_ORDEM
	{'NJK_PERDES'															, .T. }, ; //X3_CAMPO
	{'N'																	, .T. }, ; //X3_TIPO
	{8																		, .T. }, ; //X3_TAMANHO
	{2																		, .T. }, ; //X3_DECIMAL
	{'Resultado'															, .T. }, ; //X3_TITULO
	{'Resultado'															, .T. }, ; //X3_TITSPA
	{'Resultado'															, .T. }, ; //X3_TITENG
	{'Resultado Classificacao'												, .T. }, ; //X3_DESCRIC
	{'Resultado Classificacao'												, .T. }, ; //X3_DESCSPA
	{'Resultado Classificacao'												, .T. }, ; //X3_DESCENG
	{'@E 99,999.99'															, .T. }, ; //X3_PICTURE
	{'OGA250DES().AND.OGA250ATUG()'											, .T. }, ; //X3_VALID
	{cUsadoOpc																, .T. }, ; //X3_USADO
	{''																		, .T. }, ; //X3_RELACAO
	{'NNKC'																	, .T. }, ; //X3_F3
	{1																		, .T. }, ; //X3_NIVEL
	{cReservOpc																, .T. }, ; //X3_RESERV
	{''																		, .T. }, ; //X3_CHECK
	{'S'																	, .T. }, ; //X3_TRIGGER
	{'S'																	, .T. }, ; //X3_PROPRI
	{'S'																	, .T. }, ; //X3_BROWSE
	{'A'																	, .T. }, ; //X3_VISUAL
	{'R'																	, .T. }, ; //X3_CONTEXT
	{''																		, .T. }, ; //X3_OBRIGAT
	{''																		, .T. }, ; //X3_VLDUSER
	{''																		, .T. }, ; //X3_CBOX
	{''																		, .T. }, ; //X3_CBOXSPA
	{''																		, .T. }, ; //X3_CBOXENG
	{''																		, .T. }, ; //X3_PICTVAR
	{''																		, .T. }, ; //X3_WHEN
	{''																		, .T. }, ; //X3_INIBRW
	{''																		, .T. }, ; //X3_GRPSXG
	{''																		, .T. }, ; //X3_FOLDER
	{''																		, .T. }, ; //X3_CONDSQL
	{''																		, .T. }, ; //X3_CHKSQL
	{''																		, .T. }, ; //X3_IDXSRV
	{'N'																	, .T. }, ; //X3_ORTOGRA
	{''																		, .T. }, ; //X3_TELA
	{''																		, .T. }, ; //X3_POSLGT
	{'N'																	, .T. }, ; //X3_IDXFLD
	{''																		, .T. }, ; //X3_AGRUP
	{'S'																	, .T. }} ) //X3_PYME

    /*--------------------------------------
    | NJB - Controle de Reseva			   |
    --------------------------------------*/
 	aAdd( aSX3, { ;
	{'NJB'																	, .F. }, ; //X3_ARQUIVO
	{''																		, .F. }, ; //X3_ORDEM
	{'NJB_PMDEX1'															, .F. }, ; //X3_CAMPO
	{'N'																	, .F. }, ; //X3_TIPO
	{8																		, .T. }, ; //X3_TAMANHO
	{2																		, .T. }, ; //X3_DECIMAL
	{'Med.Exame1'															, .F. }, ; //X3_TITULO
	{'Med.Exame1'															, .F. }, ; //X3_TITSPA
	{'Med.Exame1'															, .F. }, ; //X3_TITENG
	{'Média Exame 1'														, .F. }, ; //X3_DESCRIC
	{'Média Exame 1'														, .F. }, ; //X3_DESCSPA
	{'Média Exame 1'														, .F. }, ; //X3_DESCENG
	{'@E 99,999.99'															, .T. }, ; //X3_PICTURE
	{'Positivo()'															, .F. }, ; //X3_VALID
	{cUsadoOpc																, .F. }, ; //X3_USADO
	{''																		, .F. }, ; //X3_RELACAO
	{''																		, .F. }, ; //X3_F3
	{1																		, .F. }, ; //X3_NIVEL
	{cReservOpc																, .F. }, ; //X3_RESERV
	{''																		, .F. }, ; //X3_CHECK
	{'S'																	, .F. }, ; //X3_TRIGGER
	{'S'																	, .F. }, ; //X3_PROPRI
	{'S'																	, .F. }, ; //X3_BROWSE
	{'A'																	, .F. }, ; //X3_VISUAL
	{'R'																	, .F. }, ; //X3_CONTEXT
	{''																		, .F. }, ; //X3_OBRIGAT
	{''																		, .F. }, ; //X3_VLDUSER
	{''																		, .F. }, ; //X3_CBOX
	{''																		, .F. }, ; //X3_CBOXSPA
	{''																		, .F. }, ; //X3_CBOXENG
	{''																		, .F. }, ; //X3_PICTVAR
	{'OG200lWarr()'															, .F. }, ; //X3_WHEN
	{''																		, .F. }, ; //X3_INIBRW
	{''																		, .F. }, ; //X3_GRPSXG
	{'3'																	, .F. }, ; //X3_FOLDER
	{''																		, .F. }, ; //X3_CONDSQL
	{''																		, .F. }, ; //X3_CHKSQL
	{''																		, .F. }, ; //X3_IDXSRV
	{'N'																	, .F. }, ; //X3_ORTOGRA
	{''																		, .F. }, ; //X3_TELA
	{''																		, .F. }, ; //X3_POSLGT
	{'N'																	, .F. }, ; //X3_IDXFLD
	{ '002'																	, .F. }, ; //X3_AGRUP
	{'S'																	, .F. }} ) //X3_PYME

 	aAdd( aSX3, { ;
	{'NJB'																	, .F. }, ; //X3_ARQUIVO
	{''																		, .F. }, ; //X3_ORDEM
	{'NJB_PMDEX2'															, .F. }, ; //X3_CAMPO
	{'N'																	, .F. }, ; //X3_TIPO
	{8																		, .T. }, ; //X3_TAMANHO
	{2																		, .T. }, ; //X3_DECIMAL
	{'Med.Exame2'															, .F. }, ; //X3_TITULO
	{'Med.Exame2'															, .F. }, ; //X3_TITSPA
	{'Med.Exame2'															, .F. }, ; //X3_TITENG
	{'Média Exame 2'														, .F. }, ; //X3_DESCRIC
	{'Média Exame 2'														, .F. }, ; //X3_DESCSPA
	{'Média Exame 2'														, .F. }, ; //X3_DESCENG
	{'@E 99,999.99'															, .T. }, ; //X3_PICTURE
	{'Positivo()'															, .F. }, ; //X3_VALID
	{cUsadoOpc																, .F. }, ; //X3_USADO
	{''																		, .F. }, ; //X3_RELACAO
	{''																		, .F. }, ; //X3_F3
	{1																		, .F. }, ; //X3_NIVEL
	{cReservOpc																, .F. }, ; //X3_RESERV
	{''																		, .F. }, ; //X3_CHECK
	{'S'																	, .F. }, ; //X3_TRIGGER
	{'S'																	, .F. }, ; //X3_PROPRI
	{'S'																	, .F. }, ; //X3_BROWSE
	{'A'																	, .F. }, ; //X3_VISUAL
	{'R'																	, .F. }, ; //X3_CONTEXT
	{''																		, .F. }, ; //X3_OBRIGAT
	{''																		, .F. }, ; //X3_VLDUSER
	{''																		, .F. }, ; //X3_CBOX
	{''																		, .F. }, ; //X3_CBOXSPA
	{''																		, .F. }, ; //X3_CBOXENG
	{''																		, .F. }, ; //X3_PICTVAR
	{'OG200lWarr()'															, .F. }, ; //X3_WHEN
	{''																		, .F. }, ; //X3_INIBRW
	{''																		, .F. }, ; //X3_GRPSXG
	{'3'																	, .F. }, ; //X3_FOLDER
	{''																		, .F. }, ; //X3_CONDSQL
	{''																		, .F. }, ; //X3_CHKSQL
	{''																		, .F. }, ; //X3_IDXSRV
	{'N'																	, .F. }, ; //X3_ORTOGRA
	{''																		, .F. }, ; //X3_TELA
	{''																		, .F. }, ; //X3_POSLGT
	{'N'																	, .F. }, ; //X3_IDXFLD
	{ '003'																	, .F. }, ; //X3_AGRUP
	{'S'																	, .F. }} ) //X3_PYME

 	aAdd( aSX3, { ;
	{'NJB'																	, .F. }, ; //X3_ARQUIVO
	{''																		, .F. }, ; //X3_ORDEM
	{'NJB_PMDEX3'															, .F. }, ; //X3_CAMPO
	{'N'																	, .F. }, ; //X3_TIPO
	{8																		, .T. }, ; //X3_TAMANHO
	{2																		, .T. }, ; //X3_DECIMAL
	{'Med.Exame3'															, .F. }, ; //X3_TITULO
	{'Med.Exame3'															, .F. }, ; //X3_TITSPA
	{'Med.Exame3'															, .F. }, ; //X3_TITENG
	{'Média Exame 3'														, .F. }, ; //X3_DESCRIC
	{'Média Exame 3'														, .F. }, ; //X3_DESCSPA
	{'Média Exame 3'														, .F. }, ; //X3_DESCENG
	{'@E 99,999.99'															, .T. }, ; //X3_PICTURE
	{'Positivo()'															, .F. }, ; //X3_VALID
	{cUsadoOpc																, .F. }, ; //X3_USADO
	{''																		, .F. }, ; //X3_RELACAO
	{''																		, .F. }, ; //X3_F3
	{1																		, .F. }, ; //X3_NIVEL
	{cReservOpc																, .F. }, ; //X3_RESERV
	{''																		, .F. }, ; //X3_CHECK
	{'S'																	, .F. }, ; //X3_TRIGGER
	{'S'																	, .F. }, ; //X3_PROPRI
	{'S'																	, .F. }, ; //X3_BROWSE
	{'A'																	, .F. }, ; //X3_VISUAL
	{'R'																	, .F. }, ; //X3_CONTEXT
	{''																		, .F. }, ; //X3_OBRIGAT
	{''																		, .F. }, ; //X3_VLDUSER
	{''																		, .F. }, ; //X3_CBOX
	{''																		, .F. }, ; //X3_CBOXSPA
	{''																		, .F. }, ; //X3_CBOXENG
	{''																		, .F. }, ; //X3_PICTVAR
	{'OG200lWarr()'															, .F. }, ; //X3_WHEN
	{''																		, .F. }, ; //X3_INIBRW
	{''																		, .F. }, ; //X3_GRPSXG
	{'3'																	, .F. }, ; //X3_FOLDER
	{''																		, .F. }, ; //X3_CONDSQL
	{''																		, .F. }, ; //X3_CHKSQL
	{''																		, .F. }, ; //X3_IDXSRV
	{'N'																	, .F. }, ; //X3_ORTOGRA
	{''																		, .F. }, ; //X3_TELA
	{''																		, .F. }, ; //X3_POSLGT
	{'N'																	, .F. }, ; //X3_IDXFLD
	{ '004'																	, .F. }, ; //X3_AGRUP
	{'S'																	, .F. }} ) //X3_PYME
	
 	aAdd( aSX3, { ;
	{'NJB'																	, .F. }, ; //X3_ARQUIVO
	{''																		, .F. }, ; //X3_ORDEM
	{'NJB_PMDEX4'															, .F. }, ; //X3_CAMPO
	{'N'																	, .F. }, ; //X3_TIPO
	{8																		, .T. }, ; //X3_TAMANHO
	{2																		, .T. }, ; //X3_DECIMAL
	{'Med.Exame4'															, .F. }, ; //X3_TITULO
	{'Med.Exame4'															, .F. }, ; //X3_TITSPA
	{'Med.Exame4'															, .F. }, ; //X3_TITENG
	{'Média Exame 4'														, .F. }, ; //X3_DESCRIC
	{'Média Exame 4'														, .F. }, ; //X3_DESCSPA
	{'Média Exame 4'														, .F. }, ; //X3_DESCENG
	{'@E 99,999.99'															, .T. }, ; //X3_PICTURE
	{'Positivo()'															, .F. }, ; //X3_VALID
	{cUsadoOpc																, .F. }, ; //X3_USADO
	{''																		, .F. }, ; //X3_RELACAO
	{''																		, .F. }, ; //X3_F3
	{1																		, .F. }, ; //X3_NIVEL
	{cReservOpc																, .F. }, ; //X3_RESERV
	{''																		, .F. }, ; //X3_CHECK
	{'S'																	, .F. }, ; //X3_TRIGGER
	{'S'																	, .F. }, ; //X3_PROPRI
	{'S'																	, .F. }, ; //X3_BROWSE
	{'A'																	, .F. }, ; //X3_VISUAL
	{'R'																	, .F. }, ; //X3_CONTEXT
	{''																		, .F. }, ; //X3_OBRIGAT
	{''																		, .F. }, ; //X3_VLDUSER
	{''																		, .F. }, ; //X3_CBOX
	{''																		, .F. }, ; //X3_CBOXSPA
	{''																		, .F. }, ; //X3_CBOXENG
	{''																		, .F. }, ; //X3_PICTVAR
	{'OG200lWarr()'															, .F. }, ; //X3_WHEN
	{''																		, .F. }, ; //X3_INIBRW
	{''																		, .F. }, ; //X3_GRPSXG
	{'3'																	, .F. }, ; //X3_FOLDER
	{''																		, .F. }, ; //X3_CONDSQL
	{''																		, .F. }, ; //X3_CHKSQL
	{''																		, .F. }, ; //X3_IDXSRV
	{'N'																	, .F. }, ; //X3_ORTOGRA
	{''																		, .F. }, ; //X3_TELA
	{''																		, .F. }, ; //X3_POSLGT
	{'N'																	, .F. }, ; //X3_IDXFLD
	{'005'																		, .F. }, ; //X3_AGRUP
	{'S'																	, .F. }} ) //X3_PYME

    /*------------------------------------------
    | NPP - Itens do Romaneio Entrada - legado |
    ------------------------------------------*/
 	aAdd( aSX3, { ;
	{'NPP'																	, .T. }, ; //X3_ARQUIVO
	{''																		, .T. }, ; //X3_ORDEM
	{'NPP_PERDES'															, .T. }, ; //X3_CAMPO
	{'N'																	, .T. }, ; //X3_TIPO
	{8																		, .T. }, ; //X3_TAMANHO
	{2																		, .T. }, ; //X3_DECIMAL
	{'Per Desconto'															, .T. }, ; //X3_TITULO
	{'Per Desconto'															, .T. }, ; //X3_TITSPA
	{'Per Desconto'															, .T. }, ; //X3_TITENG
	{'Percentual de Desconto'												, .T. }, ; //X3_DESCRIC
	{'Percentual de Desconto'												, .T. }, ; //X3_DESCSPA
	{'Percentual de Desconto'												, .T. }, ; //X3_DESCENG
	{'@E 99,999.99'															, .T. }, ; //X3_PICTURE
	{''																		, .T. }, ; //X3_VALID
	{cUsadoOpc																, .T. }, ; //X3_USADO
	{''																		, .T. }, ; //X3_RELACAO
	{''																		, .T. }, ; //X3_F3
	{1																		, .T. }, ; //X3_NIVEL
	{cReservOpc																, .T. }, ; //X3_RESERV
	{''																		, .T. }, ; //X3_CHECK
	{'S'																	, .T. }, ; //X3_TRIGGER
	{'S'																	, .T. }, ; //X3_PROPRI
	{'S'																	, .T. }, ; //X3_BROWSE
	{'A'																	, .T. }, ; //X3_VISUAL
	{'R'																	, .T. }, ; //X3_CONTEXT
	{''																		, .T. }, ; //X3_OBRIGAT
	{''																		, .T. }, ; //X3_VLDUSER
	{''																		, .T. }, ; //X3_CBOX
	{''																		, .T. }, ; //X3_CBOXSPA
	{''																		, .T. }, ; //X3_CBOXENG
	{''																		, .T. }, ; //X3_PICTVAR
	{''																		, .T. }, ; //X3_WHEN
	{''																		, .T. }, ; //X3_INIBRW
	{''																		, .T. }, ; //X3_GRPSXG
	{''																		, .T. }, ; //X3_FOLDER
	{''																		, .T. }, ; //X3_CONDSQL
	{''																		, .T. }, ; //X3_CHKSQL
	{''																		, .T. }, ; //X3_IDXSRV
	{'N'																	, .T. }, ; //X3_ORTOGRA
	{''																		, .T. }, ; //X3_TELA
	{''																		, .T. }, ; //X3_POSLGT
	{'N'																	, .T. }, ; //X3_IDXFLD
	{''																		, .T. }, ; //X3_AGRUP
	{'S'																	, .T. }} ) //X3_PYME

    /*------------------------------------------
    | NPS - Itens do Romaneio Saída - legado |
    ------------------------------------------*/
 	aAdd( aSX3, { ;
	{'NPS'																	, .T. }, ; //X3_ARQUIVO
	{''																		, .T. }, ; //X3_ORDEM
	{'NPS_PERDES'															, .T. }, ; //X3_CAMPO
	{'N'																	, .T. }, ; //X3_TIPO
	{8																		, .T. }, ; //X3_TAMANHO
	{2																		, .T. }, ; //X3_DECIMAL
	{'Per Desconto'															, .T. }, ; //X3_TITULO
	{'Per Desconto'															, .T. }, ; //X3_TITSPA
	{'Per Desconto'															, .T. }, ; //X3_TITENG
	{'Percentual de Desconto'												, .T. }, ; //X3_DESCRIC
	{'Percentual de Desconto'												, .T. }, ; //X3_DESCSPA
	{'Percentual de Desconto'												, .T. }, ; //X3_DESCENG
	{'@E 99,999.99'															, .T. }, ; //X3_PICTURE
	{''																		, .T. }, ; //X3_VALID
	{cUsadoOpc																, .T. }, ; //X3_USADO
	{''																		, .T. }, ; //X3_RELACAO
	{''																		, .T. }, ; //X3_F3
	{1																		, .T. }, ; //X3_NIVEL
	{cReservOpc																, .T. }, ; //X3_RESERV
	{''																		, .T. }, ; //X3_CHECK
	{'S'																	, .T. }, ; //X3_TRIGGER
	{'S'																	, .T. }, ; //X3_PROPRI
	{'S'																	, .T. }, ; //X3_BROWSE
	{'A'																	, .T. }, ; //X3_VISUAL
	{'R'																	, .T. }, ; //X3_CONTEXT
	{''																		, .T. }, ; //X3_OBRIGAT
	{''																		, .T. }, ; //X3_VLDUSER
	{''																		, .T. }, ; //X3_CBOX
	{''																		, .T. }, ; //X3_CBOXSPA
	{''																		, .T. }, ; //X3_CBOXENG
	{''																		, .T. }, ; //X3_PICTVAR
	{''																		, .T. }, ; //X3_WHEN
	{''																		, .T. }, ; //X3_INIBRW
	{''																		, .T. }, ; //X3_GRPSXG
	{''																		, .T. }, ; //X3_FOLDER
	{''																		, .T. }, ; //X3_CONDSQL
	{''																		, .T. }, ; //X3_CHKSQL
	{''																		, .T. }, ; //X3_IDXSRV
	{'N'																	, .T. }, ; //X3_ORTOGRA
	{''																		, .T. }, ; //X3_TELA
	{''																		, .T. }, ; //X3_POSLGT
	{'N'																	, .T. }, ; //X3_IDXFLD
	{''																		, .T. }, ; //X3_AGRUP
	{'S'																	, .T. }} ) //X3_PYME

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
    
    If .not. ( AliasInDic( aSX3[nI][nPosArq][1] ) )
	   Loop
	EndIF
    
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
    
            nPosTam := aScan( aEstrut, { |x| AllTrim( x ) == "X3_TAMANHO"   } )
            nPosDec := aScan( aEstrut, { |x| AllTrim( x ) == "X3_DECIMAL"   } )
            nPosRel := aScan( aEstrut, { |x| AllTrim( x ) == "X3_RELACAO"   } )
            nPosPes := aScan( aEstrut, { |x| AllTrim( x ) == "X3_F3"        } )
            nPosBox := aScan( aEstrut, { |x| AllTrim( x ) == "X3_CBOX"      } )
            nPosWhe := aScan( aEstrut, { |x| AllTrim( x ) == "X3_WHEN"      } )
            nPosIni := aScan( aEstrut, { |x| AllTrim( x ) == "X3_INIBRW"    } )
            nPosFol := aScan( aEstrut, { |x| AllTrim( x ) == "X3_FOLDER"    } )
    
        //
        // Verifica todos os campos
        //
            For nJ := 1 To Len( aSX3[nI] )
                
                nOpcA := 1

                If aEstrut[nJ] == SX3->( FieldName( nj ) ) .AND. ;
                        PadR( StrTran( AllToChar( SX3->( FieldGet( nJ ) ) ), " ", "" ), 250 )     <> ;
                        PadR( StrTran( AllToChar( aSX3[nI][nJ][1] )           , " ", "" ), 250 ) .AND. ;
                        AllTrim( SX3->( FieldName( nJ ) ) ) <> "X3_ORDEM"
                        
                        IF ! aSX3[nI][nJ][2]  //  vERIFICA SE .T. aJUSTA SE .F. NÃO aJUSTA
                           Loop
                        EndIF
                        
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
                        cMsg += "[  " + RTrim( AllToChar( aSX3[nI][nJ][1] ) ) + "  ]" + CRLF +  "Deseja substituir ? "
    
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
    If dbseek("")   //INFORMAR CAMPO PARA ALTERAÇÃO DA ORDEM
        cOrdTro := SX3->X3_ORDEM
        
        //INFORMAR ORDEM ANTERIOR PARA ALTERAR NA POSIÇÃO SEGUINTE EX: 02 IRÁ ALTERAR A POSICAO 03
        cOrdNov := ""
        
        If cOrdTro <> cOrdNov
            AGRALORDSX3(SX3->X3_ARQUIVO,cOrdTro,cOrdNov)
        EndIf
    EndIf
*/
//===========================================================================

    cTexto += CRLF + "Final da Atualização" + " SX3" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualização"

    AutoGrLog( cTexto  + CRLF + Replicate( "-", 128 ) + CRLF )

Return NIL