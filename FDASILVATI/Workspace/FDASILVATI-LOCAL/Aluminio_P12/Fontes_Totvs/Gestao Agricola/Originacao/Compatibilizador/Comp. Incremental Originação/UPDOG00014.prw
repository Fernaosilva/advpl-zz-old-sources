#include 'protheus.ch'
#include 'parmtype.ch'

Function UPDOG00014() //INFORMAR O NOME NO LOG DO UPD
    Local nx :=   0
    Local cTCBuild  := "TCGetBuild"
    
    // INFORMAR O NOME DO UPDATE 
    AutoGrLog( "UPD: UPDOG00014" )
    
    // Atualiza o dicionário SX3
    oProcess:IncRegua1( "Dicionário de arquivos" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
    FSAtuSX3()
    
    // Atualiza o dicionário SIX
    oProcess:IncRegua1( "Dicionário de índices" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
    FSAtuSIX()
    
    //------------------------------------
	// Atualiza o dicionário SXB
	//------------------------------------
	oProcess:IncRegua1( "Dicionário de consultas padrão" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
	FSAtuSXB()

    oProcess:IncRegua1( "Dicionário de dados" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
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

    // Atualiza o dicionário SX6
    oProcess:IncRegua1( "Dicionário de parâmetros" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
    FSAtuSX6()
    
    // Atualiza o dicionário SX7
    oProcess:IncRegua1( "Dicionário de gatilhos" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
    FSAtuSX7()
    
    // Atualiza o dicionário SXA
    oProcess:IncRegua1( "Dicionário de Pastas" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
    FSAtuSXA()
    
    // Atualiza o dicionário SX9
    oProcess:IncRegua1( "Dicionário de Integridade" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + " ..." )
    FSAtuSX9()
    
    AutoGrLog( Replicate( "-", 128 ) )
    AutoGrLog( " Data / Hora Final.: " + DtoC( Date() ) + " / " + Time() )
    AutoGrLog( Replicate( "-", 128 ) )
return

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
    Locate for X3_CAMPO = "A1_DDI"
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


    aAdd( aSX3, { ;
    { 'NJ2'                                                                 , .T. }, ; //X3_ARQUIVO
    { ''                                                                    , .T. }, ; //X3_ORDEM
    { 'NJ2_WRRANT'                                                          , .T. }, ; //X3_CAMPO
    { 'C'                                                                   , .T. }, ; //X3_TIPO
    { 1                                                                     , .T. }, ; //X3_TAMANHO
    { 0                                                                     , .T. }, ; //X3_DECIMAL
    { 'Warrant'                                                             , .T. }, ; //X3_TITULO
    { 'Warrant'                                                             , .T. }, ; //X3_TITSPA
    { 'Warrant'                                                             , .T. }, ; //X3_TITENG
    { 'Considera Warrant'                                                   , .T. }, ; //X3_DESCRIC
    { 'Considera Warrant'                                                   , .T. }, ; //X3_DESCSPA
    { 'Considera Warrant'                                                   , .T. }, ; //X3_DESCENG
    { '@!'                                                                  , .T. }, ; //X3_PICTURE
    { 'Pertence("01")'                                                      , .T. }, ; //X3_VALID
    { cUsadoObr                                                             , .T. }, ; //X3_USADO
    { 'If(inclui,"0",NJ2->NJ2_WRRANT)'                                      , .T. }, ; //X3_RELACAO
    { ''                                                                    , .T. }, ; //X3_F3
    { 1                                                                     , .T. }, ; //X3_NIVEL
    { cReservObr                                                            , .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ 'S'																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ 'R'																	, .T. }, ; //X3_VISUAL
	{ ''																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ '0=Não;1=Sim'															, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '1'																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }, ; //X3_CONDSQL
	{ ''																	, .T. }, ; //X3_CHKSQL
	{ ''																	, .T. }, ; //X3_IDXSRV
	{ ''																	, .T. }, ; //X3_ORTOGRA
	{ ''																	, .T. }, ; //X3_TELA
	{ ''																	, .T. }, ; //X3_POSLGT
	{ ''																	, .T. }, ; //X3_IDXFLD
	{ ''																	, .T. }, ; //X3_AGRUP
	{ 'S'																	, .T. }} ) //X3_PYME
	
	aAdd( aSX3, { ;
	{ 'NJB'																	, .T. }, ; //X3_ARQUIVO
	{ ''																	, .T. }, ; //X3_ORDEM
	{ 'NJB_TIPRES'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 3																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Tip.Res.'															, .T. }, ; //X3_TITULO
	{ ''																	, .T. }, ; //X3_TITSPA
	{ ''																	, .T. }, ; //X3_TITENG
	{ 'Tipo da Reserva'														, .T. }, ; //X3_DESCRIC
	{ ''																	, .T. }, ; //X3_DESCSPA
	{ ''																	, .T. }, ; //X3_DESCENG
	{ ''																	, .T. }, ; //X3_PICTURE
	{ "ExistCpo('NJ2') .And. OG200TPWCON()"									, .T. }, ; //X3_VALID
	{ cUsadoObr																, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ 'NJ2'																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ cReservObr															, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ 'S'																	, .T. }, ; //X3_TRIGGER
	{ 'S'																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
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
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '1'																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }, ; //X3_CONDSQL
	{ ''																	, .T. }, ; //X3_CHKSQL
	{ ''																	, .T. }, ; //X3_IDXSRV
	{ ''																	, .T. }, ; //X3_ORTOGRA
	{ ''																	, .T. }, ; //X3_TELA
	{ ''																	, .T. }, ; //X3_POSLGT
	{ ''																	, .T. }, ; //X3_IDXFLD
	{ ''																	, .T. }, ; //X3_AGRUP
	{ ''																	, .T. }} ) //X3_PYME
	
	
	
    aAdd( aSX3, { ;
    { 'NJB'                                                                 , .T. }, ; //X3_ARQUIVO
    { ''                                                                    , .T. }, ; //X3_ORDEM
    { 'NJB_WRRANT'                                                          , .T. }, ; //X3_CAMPO
    { 'C'                                                                   , .T. }, ; //X3_TIPO
    { 10                                                                    , .T. }, ; //X3_TAMANHO
    { 0                                                                     , .T. }, ; //X3_DECIMAL
    { 'Nr. Warrant'                                                         , .T. }, ; //X3_TITULO
    { 'Nr. Warrant'                                                         , .T. }, ; //X3_TITSPA
    { 'Nr. Warrant'                                                         , .T. }, ; //X3_TITENG
    { 'Número Warrant'                                                      , .T. }, ; //X3_DESCRIC
    { 'Número Warrant'                                                      , .T. }, ; //X3_DESCSPA
    { 'Número Warrant'                                                      , .T. }, ; //X3_DESCENG
    { '@!'                                                                  , .T. }, ; //X3_PICTURE
    { ''                                                                    , .T. }, ; //X3_VALID
    { cUsadoOpc                                                             , .T. }, ; //X3_USADO
    { ''			                                                        , .T. }, ; //X3_RELACAO
    { ''                                                                    , .T. }, ; //X3_F3
    { 1                                                                     , .T. }, ; //X3_NIVEL
    { cReservOpc                                                            , .T. }, ; //X3_RESERV
 	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ 'S'																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ 'V'																	, .T. }, ; //X3_VISUAL
	{ ''																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '3'																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }, ; //X3_CONDSQL
	{ ''																	, .T. }, ; //X3_CHKSQL
	{ ''																	, .T. }, ; //X3_IDXSRV
	{ ''																	, .T. }, ; //X3_ORTOGRA
	{ ''																	, .T. }, ; //X3_TELA
	{ ''																	, .T. }, ; //X3_POSLGT
	{ ''																	, .T. }, ; //X3_IDXFLD
	{ '001'																	, .T. }, ; //X3_AGRUP
	{ ''																	, .T. }} ) //X3_PYME
	

aAdd( aSX3, { ;
	{ 'NJB'																	, .T. }, ; //X3_ARQUIVO
	{ '38'																	, .T. }, ; //X3_ORDEM
	{ 'NJB_VLRBAS'															, .T. }, ; //X3_CAMPO
	{ 'N'																	, .T. }, ; //X3_TIPO
	{ 14																	, .T. }, ; //X3_TAMANHO
	{ 6																		, .T. }, ; //X3_DECIMAL
	{ 'Valor Base'															, .T. }, ; //X3_TITULO
	{ ''																	, .T. }, ; //X3_TITSPA
	{ ''																	, .T. }, ; //X3_TITENG
	{ 'Valor Base'															, .T. }, ; //X3_DESCRIC
	{ ''																	, .T. }, ; //X3_DESCSPA
	{ ''																	, .T. }, ; //X3_DESCENG
	{ '@E 9,999,999.999999'													, .T. }, ; //X3_PICTURE
	{ 'Positivo()'															, .T. }, ; //X3_VALID
	{ cUsadoOPC																, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ cReservOPC															, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ 'S'																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ ''																	, .T. }, ; //X3_VISUAL
	{ ''																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ 'OG200lWarr(1)'														, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '3'																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }, ; //X3_CONDSQL
	{ ''																	, .T. }, ; //X3_CHKSQL
	{ ''																	, .T. }, ; //X3_IDXSRV
	{ ''																	, .T. }, ; //X3_ORTOGRA
	{ ''																	, .T. }, ; //X3_TELA
	{ ''																	, .T. }, ; //X3_POSLGT
	{ ''																	, .T. }, ; //X3_IDXFLD
	{ '001'																	, .T. }, ; //X3_AGRUP
	{ ''																	, .T. }} ) //X3_PYME
	
    aAdd( aSX3, { ;
    { 'NJB'                                                                 , .T. }, ; //X3_ARQUIVO
    { ''                                                                    , .T. }, ; //X3_ORDEM
    { 'NJB_CODEX1'                                                          , .T. }, ; //X3_CAMPO
    { 'C'                                                                   , .T. }, ; //X3_TIPO
    { 6                                                                     , .T. }, ; //X3_TAMANHO
    { 0                                                                     , .T. }, ; //X3_DECIMAL
    { 'Cód. Exame1'                                                         , .T. }, ; //X3_TITULO
    { 'Cód. Exame1'                                                         , .T. }, ; //X3_TITSPA
    { 'Cód. Exame1'                                                         , .T. }, ; //X3_TITENG
    { 'Código Exame1'                                                       , .T. }, ; //X3_DESCRIC
    { 'Código Exame1'                                                       , .T. }, ; //X3_DESCSPA
    { 'Código Exame1'                                                       , .T. }, ; //X3_DESCENG
    { '@!'                                                                  , .T. }, ; //X3_PICTURE
    { 'ExistCpo("NNH")'                                                     , .T. }, ; //X3_VALID
    { cUsadoOpc                                                             , .T. }, ; //X3_USADO
    { ''                                                                    , .T. }, ; //X3_RELACAO
    { 'NNH'                                                                 , .T. }, ; //X3_F3
    { 1                                                                     , .T. }, ; //X3_NIVEL
    { cReservOpc                                                            , .T. }, ; //X3_RESERV
 	{ ''																	, .T. }, ; //X3_CHECK
	{ 'S'																	, .T. }, ; //X3_TRIGGER
	{ 'S'																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ ''																	, .T. }, ; //X3_VISUAL
	{ ''																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ 'OG200lWarr()'														, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '3'																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }, ; //X3_CONDSQL
	{ ''																	, .T. }, ; //X3_CHKSQL
	{ ''																	, .T. }, ; //X3_IDXSRV
	{ ''																	, .T. }, ; //X3_ORTOGRA
	{ ''																	, .T. }, ; //X3_TELA
	{ ''																	, .T. }, ; //X3_POSLGT
	{ ''																	, .T. }, ; //X3_IDXFLD
	{ '002'																	, .T. }, ; //X3_AGRUP
	{ ''																	, .T. }} ) //X3_PYME

    
    aAdd( aSX3, { ;
    { 'NJB'                                                                 , .T. }, ; //X3_ARQUIVO
    { ''                                                                    , .T. }, ; //X3_ORDEM
    { 'NJB_DESEX1'                                                          , .T. }, ; //X3_CAMPO
    { 'C'                                                                   , .T. }, ; //X3_TIPO
    { 25                                                                    , .T. }, ; //X3_TAMANHO
    { 0                                                                     , .T. }, ; //X3_DECIMAL
    { 'Desc. Exame1'                                                        , .T. }, ; //X3_TITULO
    { 'Desc. Exame1'                                                        , .T. }, ; //X3_TITSPA
    { 'Desc. Exame1'                                                        , .T. }, ; //X3_TITENG
    { 'Descrição Exame1'                                                    , .T. }, ; //X3_DESCRIC
    { 'Descrição Exame1'                                                    , .T. }, ; //X3_DESCSPA
    { 'Descrição Exame1'                                                    , .T. }, ; //X3_DESCENG
    { '@!'                                                                  , .T. }, ; //X3_PICTURE
    { ''                                                                    , .T. }, ; //X3_VALID
    { cUsadoOpc                                                             , .T. }, ; //X3_USADO
    { 'If(INCLUI," ",POSICIONE("NNH",1,XFILIAL("NNH")+NJB->NJB_CODEX1,"NNH_DESCRI"))',.T.}, ; //X3_RELACAO
    { ''                                                                    , .T. }, ; //X3_F3
    { 1                                                                     , .T. }, ; //X3_NIVEL
    { cReservOpc                                                            , .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ 'S'																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ 'V'																	, .T. }, ; //X3_VISUAL
	{ 'V'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '3'																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }, ; //X3_CONDSQL
	{ ''																	, .T. }, ; //X3_CHKSQL
	{ ''																	, .T. }, ; //X3_IDXSRV
	{ ''																	, .T. }, ; //X3_ORTOGRA
	{ ''																	, .T. }, ; //X3_TELA
	{ ''																	, .T. }, ; //X3_POSLGT
	{ ''																	, .T. }, ; //X3_IDXFLD
	{ '002'																	, .T. }, ; //X3_AGRUP
	{ ''																	, .T. }} ) //X3_PYME
  
    aAdd( aSX3, { ;
    { 'NJB'                                                                 , .T. }, ; //X3_ARQUIVO
    { ''                                                                    , .T. }, ; //X3_ORDEM
    { 'NJB_PMDEX1'                                                          , .T. }, ; //X3_CAMPO
    { 'N'                                                                   , .T. }, ; //X3_TIPO
    { 5                                                                     , .T. }, ; //X3_TAMANHO
    { 2                                                                     , .T. }, ; //X3_DECIMAL
    { '% Med.Exame1'                                                        , .T. }, ; //X3_TITULO
    { '% Med.Exame1'                                                        , .T. }, ; //X3_TITSPA
    { '% Med.Exame1'                                                        , .T. }, ; //X3_TITENG
    { '% Média Exame 1'                                                     , .T. }, ; //X3_DESCRIC
    { '% Média Exame 1'                                                     , .T. }, ; //X3_DESCSPA
    { '% Média Exame 1'                                                     , .T. }, ; //X3_DESCENG
    { '@E 99.99'                                                            , .T. }, ; //X3_PICTURE
    { 'Positivo()'                                                          , .T. }, ; //X3_VALID
    { cUsadoOpc                                                             , .T. }, ; //X3_USADO
    { ''                                                                    , .T. }, ; //X3_RELACAO
    { ''                                                                    , .T. }, ; //X3_F3
    { 1                                                                     , .T. }, ; //X3_NIVEL
    { cReservOpc                                                            , .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ 'S'																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ ''																	, .T. }, ; //X3_VISUAL
	{ ''																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ 'OG200lWarr()'														, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '3'																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }, ; //X3_CONDSQL
	{ ''																	, .T. }, ; //X3_CHKSQL
	{ ''																	, .T. }, ; //X3_IDXSRV
	{ ''																	, .T. }, ; //X3_ORTOGRA
	{ ''																	, .T. }, ; //X3_TELA
	{ ''																	, .T. }, ; //X3_POSLGT
	{ ''																	, .T. }, ; //X3_IDXFLD
	{ '002'																	, .T. }, ; //X3_AGRUP
	{ ''																	, .T. }} ) //X3_PYME

 aAdd( aSX3, { ;
    { 'NJB'                                                                 , .T. }, ; //X3_ARQUIVO
    { ''                                                                    , .T. }, ; //X3_ORDEM
    { 'NJB_CODEX2'                                                          , .T. }, ; //X3_CAMPO
    { 'C'                                                                   , .T. }, ; //X3_TIPO
    { 6                                                                     , .T. }, ; //X3_TAMANHO
    { 0                                                                     , .T. }, ; //X3_DECIMAL
    { 'Cód. Exame2'                                                         , .T. }, ; //X3_TITULO
    { 'Cód. Exame2'                                                         , .T. }, ; //X3_TITSPA
    { 'Cód. Exame2'                                                         , .T. }, ; //X3_TITENG
    { 'Código Exame2'                                                       , .T. }, ; //X3_DESCRIC
    { 'Código Exame2'                                                       , .T. }, ; //X3_DESCSPA
    { 'Código Exame2'                                                       , .T. }, ; //X3_DESCENG
    { '@!'                                                                  , .T. }, ; //X3_PICTURE
    { 'ExistCpo("NNH")'                                                     , .T. }, ; //X3_VALID
    { cUsadoOpc                                                             , .T. }, ; //X3_USADO
    { ''                                                                    , .T. }, ; //X3_RELACAO
    { 'NNH'                                                                 , .T. }, ; //X3_F3
    { 1                                                                     , .T. }, ; //X3_NIVEL
    { cReservOpc                                                            , .T. }, ; //X3_RESERV
    { ''																	, .T. }, ; //X3_CHECK
	{ 'S'																	, .T. }, ; //X3_TRIGGER
	{ 'S'																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ ''																	, .T. }, ; //X3_VISUAL
	{ ''																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ 'OG200lWarr()'														, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '3'																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }, ; //X3_CONDSQL
	{ ''																	, .T. }, ; //X3_CHKSQL
	{ ''																	, .T. }, ; //X3_IDXSRV
	{ ''																	, .T. }, ; //X3_ORTOGRA
	{ ''																	, .T. }, ; //X3_TELA
	{ ''																	, .T. }, ; //X3_POSLGT
	{ ''																	, .T. }, ; //X3_IDXFLD
	{ '003'																	, .T. }, ; //X3_AGRUP
	{ ''																	, .T. }} ) //X3_PYME
    
    aAdd( aSX3, { ;
    { 'NJB'                                                                 , .T. }, ; //X3_ARQUIVO
    { ''                                                                    , .T. }, ; //X3_ORDEM
    { 'NJB_DESEX2'                                                          , .T. }, ; //X3_CAMPO
    { 'C'                                                                   , .T. }, ; //X3_TIPO
    { 25                                                                    , .T. }, ; //X3_TAMANHO
    { 0                                                                     , .T. }, ; //X3_DECIMAL
    { 'Desc. Exame2'                                                        , .T. }, ; //X3_TITULO
    { 'Desc. Exame2'                                                        , .T. }, ; //X3_TITSPA
    { 'Desc. Exame2'                                                        , .T. }, ; //X3_TITENG
    { 'Descrição Exame2'                                                    , .T. }, ; //X3_DESCRIC
    { 'Descrição Exame2'                                                    , .T. }, ; //X3_DESCSPA
    { 'Descrição Exame2'                                                    , .T. }, ; //X3_DESCENG
    { '@!'                                                                  , .T. }, ; //X3_PICTURE
    { ''                                                                    , .T. }, ; //X3_VALID
    { cUsadoOpc                                                             , .T. }, ; //X3_USADO
    { 'If(INCLUI," ",POSICIONE("NNH",1,XFILIAL("NNH")+NJB->NJB_CODEX2,"NNH_DESCRI"))',.T. }, ; //X3_RELACAO
    { ''                                                                    , .T. }, ; //X3_F3
    { 1                                                                     , .T. }, ; //X3_NIVEL
    { cReservOpc                                                            , .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ 'S'																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ 'V'																	, .T. }, ; //X3_VISUAL
	{ 'V'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '3'																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }, ; //X3_CONDSQL
	{ ''																	, .T. }, ; //X3_CHKSQL
	{ ''																	, .T. }, ; //X3_IDXSRV
	{ ''																	, .T. }, ; //X3_ORTOGRA
	{ ''																	, .T. }, ; //X3_TELA
	{ ''																	, .T. }, ; //X3_POSLGT
	{ ''																	, .T. }, ; //X3_IDXFLD
	{ '003'																	, .T. }, ; //X3_AGRUP
	{ ''																	, .T. }} ) //X3_PYME
    
aAdd( aSX3, { ;
	{ 'NJB'																	, .T. }, ; //X3_ARQUIVO
	{ ''																	, .T. }, ; //X3_ORDEM
	{ 'NJB_PMDEX2'															, .T. }, ; //X3_CAMPO
	{ 'N'																	, .T. }, ; //X3_TIPO
	{ 5																		, .T. }, ; //X3_TAMANHO
	{ 2																		, .T. }, ; //X3_DECIMAL
	{ '% Med.Exame2'														, .T. }, ; //X3_TITULO
	{ '% Med.Exame2'														, .T. }, ; //X3_TITSPA
	{ '% Med.Exame2'														, .T. }, ; //X3_TITENG
	{ '% Média Exame 2'														, .T. }, ; //X3_DESCRIC
	{ '% Média Exame 2'														, .T. }, ; //X3_DESCSPA
	{ '% Média Exame 2'														, .T. }, ; //X3_DESCENG
	{ '@E 99.99'															, .T. }, ; //X3_PICTURE
	{ 'Positivo()'															, .T. }, ; //X3_VALID
	{ cusadoOPC																, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ cReservOPC															, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ 'S'																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ ''																	, .T. }, ; //X3_VISUAL
	{ ''																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ 'OG200lWarr()'														, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '3'																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }, ; //X3_CONDSQL
	{ ''																	, .T. }, ; //X3_CHKSQL
	{ ''																	, .T. }, ; //X3_IDXSRV
	{ ''																	, .T. }, ; //X3_ORTOGRA
	{ ''																	, .T. }, ; //X3_TELA
	{ ''																	, .T. }, ; //X3_POSLGT
	{ ''																	, .T. }, ; //X3_IDXFLD
	{ '003'																	, .T. }, ; //X3_AGRUP
	{ ''																	, .T. }} ) //X3_PYME


    
aAdd( aSX3, { ;
	{ 'NJB'																	, .T. }, ; //X3_ARQUIVO
	{ '45'																	, .T. }, ; //X3_ORDEM
	{ 'NJB_CODEX3'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 6																		, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Cód. Exame3'															, .T. }, ; //X3_TITULO
	{ 'Cód. Exame3'															, .T. }, ; //X3_TITSPA
	{ 'Cód. Exame3'															, .T. }, ; //X3_TITENG
	{ 'Código Exame3'														, .T. }, ; //X3_DESCRIC
	{ 'Código Exame3'														, .T. }, ; //X3_DESCSPA
	{ 'Código Exame3'														, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ 'ExistCpo("NNH")'														, .T. }, ; //X3_VALID
	{ cUsadoOPC																, .T. }, ; //X3_USADO
	{ ''																	, .T. }, ; //X3_RELACAO
	{ 'NNH'																	, .T. }, ; //X3_F3
	{ 1																		, .T. }, ; //X3_NIVEL
	{ cReservOPC															, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ 'S'																	, .T. }, ; //X3_TRIGGER
	{ 'S'																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ ''																	, .T. }, ; //X3_VISUAL
	{ ''																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .F. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ 'OG200lWarr()'														, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '3'																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }, ; //X3_CONDSQL
	{ ''																	, .T. }, ; //X3_CHKSQL
	{ ''																	, .T. }, ; //X3_IDXSRV
	{ ''																	, .T. }, ; //X3_ORTOGRA
	{ ''																	, .T. }, ; //X3_TELA
	{ ''																	, .T. }, ; //X3_POSLGT
	{ ''																	, .T. }, ; //X3_IDXFLD
	{ '004'																	, .T. }, ; //X3_AGRUP
	{ ''																	, .T. }} ) //X3_PYME    
	
    aAdd( aSX3, { ;
    { 'NJB'                                                                 , .T. }, ; //X3_ARQUIVO
    { ''                                                                    , .T. }, ; //X3_ORDEM
    { 'NJB_DESEX3'                                                          , .T. }, ; //X3_CAMPO
    { 'C'                                                                   , .T. }, ; //X3_TIPO
    { 25                                                                    , .T. }, ; //X3_TAMANHO
    { 0                                                                     , .T. }, ; //X3_DECIMAL
    { 'Desc. Exame3'                                                        , .T. }, ; //X3_TITULO
    { 'Desc. Exame3'                                                        , .T. }, ; //X3_TITSPA
    { 'Desc. Exame3'                                                        , .T. }, ; //X3_TITENG
    { 'Descrição Exame3'                                                    , .T. }, ; //X3_DESCRIC
    { 'Descrição Exame3'                                                    , .T. }, ; //X3_DESCSPA
    { 'Descrição Exame3'                                                    , .T. }, ; //X3_DESCENG
    { '@!'                                                                  , .T. }, ; //X3_PICTURE
    { ''                                                                    , .T. }, ; //X3_VALID
    { cUsadoOpc                                                             , .T. }, ; //X3_USADO
    { 'If(INCLUI," ",POSICIONE("NNH",1,XFILIAL("NNH")+NJB->NJB_CODEX3,"NNH_DESCRI"))',.T. }, ; //X3_RELACAO
    { ''                                                                    , .T. }, ; //X3_F3
    { 1                                                                     , .T. }, ; //X3_NIVEL
    { cReservOpc                                                            , .T. }, ; //X3_RESERV
 	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ 'S'																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ 'V'																	, .T. }, ; //X3_VISUAL
	{ 'V'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '3'																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }, ; //X3_CONDSQL
	{ ''																	, .T. }, ; //X3_CHKSQL
	{ ''																	, .T. }, ; //X3_IDXSRV
	{ ''																	, .T. }, ; //X3_ORTOGRA
	{ ''																	, .T. }, ; //X3_TELA
	{ ''																	, .T. }, ; //X3_POSLGT
	{ ''																	, .T. }, ; //X3_IDXFLD
	{ '004'																	, .T. }, ; //X3_AGRUP
	{ ''																	, .T. }} ) //X3_PYME
    
    aAdd( aSX3, { ;
    { 'NJB'                                                                 , .T. }, ; //X3_ARQUIVO
    { ''                                                                    , .T. }, ; //X3_ORDEM
    { 'NJB_PMDEX3'                                                          , .T. }, ; //X3_CAMPO
    { 'N'                                                                   , .T. }, ; //X3_TIPO
    { 5                                                                     , .T. }, ; //X3_TAMANHO
    { 2                                                                     , .T. }, ; //X3_DECIMAL
    { '% Med.Exame3'                                                        , .T. }, ; //X3_TITULO
    { '% Med.Exame3'                                                        , .T. }, ; //X3_TITSPA
    { '% Med.Exame3'                                                        , .T. }, ; //X3_TITENG
    { '% Média Exame 3'                                                     , .T. }, ; //X3_DESCRIC
    { '% Média Exame 3'                                                     , .T. }, ; //X3_DESCSPA
    { '% Média Exame 3'                                                     , .T. }, ; //X3_DESCENG
    { '@E 99.99'                                                            , .T. }, ; //X3_PICTURE
    { 'Positivo()'                                                          , .T. }, ; //X3_VALID
    { cUsadoOpc                                                             , .T. }, ; //X3_USADO
    { ''                                                                    , .T. }, ; //X3_RELACAO
    { ''                                                                    , .T. }, ; //X3_F3
    { 1                                                                     , .T. }, ; //X3_NIVEL
    { cReservOpc                                                            , .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ 'S'																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ ''																	, .T. }, ; //X3_VISUAL
	{ ''																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ 'OG200lWarr()'														, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '3'																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }, ; //X3_CONDSQL
	{ ''																	, .T. }, ; //X3_CHKSQL
	{ ''																	, .T. }, ; //X3_IDXSRV
	{ ''																	, .T. }, ; //X3_ORTOGRA
	{ ''																	, .T. }, ; //X3_TELA
	{ ''																	, .T. }, ; //X3_POSLGT
	{ ''																	, .T. }, ; //X3_IDXFLD
	{ '004'																	, .T. }, ; //X3_AGRUP
	{ ''																	, .T. }} ) //X3_PYME
    
    aAdd( aSX3, { ;
    { 'NJB'                                                                 , .T. }, ; //X3_ARQUIVO
    { ''                                                                    , .T. }, ; //X3_ORDEM
    { 'NJB_CODEX4'                                                          , .T. }, ; //X3_CAMPO
    { 'C'                                                                   , .T. }, ; //X3_TIPO
    { 6                                                                     , .T. }, ; //X3_TAMANHO
    { 0                                                                     , .T. }, ; //X3_DECIMAL
    { 'Cód. Exame4'                                                         , .T. }, ; //X3_TITULO
    { 'Cód. Exame4'                                                         , .T. }, ; //X3_TITSPA
    { 'Cód. Exame4'                                                         , .T. }, ; //X3_TITENG
    { 'Código Exame4'                                                       , .T. }, ; //X3_DESCRIC
    { 'Código Exame4'                                                       , .T. }, ; //X3_DESCSPA
    { 'Código Exame4'                                                       , .T. }, ; //X3_DESCENG
    { '@!'                                                                  , .T. }, ; //X3_PICTURE
    { 'ExistCpo("NNH")'                                                     , .T. }, ; //X3_VALID
    { cUsadoOpc                                                             , .T. }, ; //X3_USADO
    { ''                                                                    , .T. }, ; //X3_RELACAO
    { 'NNH'                                                                 , .T. }, ; //X3_F3
    { 1                                                                     , .T. }, ; //X3_NIVEL
    { cReservOpc                                                            , .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ 'S'																	, .T. }, ; //X3_TRIGGER
	{ 'S'																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ ''																	, .T. }, ; //X3_VISUAL
	{ ''																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ 'OG200lWarr()'														, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '3'																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }, ; //X3_CONDSQL
	{ ''																	, .T. }, ; //X3_CHKSQL
	{ ''																	, .T. }, ; //X3_IDXSRV
	{ ''																	, .T. }, ; //X3_ORTOGRA
	{ ''																	, .T. }, ; //X3_TELA
	{ ''																	, .T. }, ; //X3_POSLGT
	{ ''																	, .T. }, ; //X3_IDXFLD
	{ '005'																	, .T. }, ; //X3_AGRUP
	{ ''																	, .T. }} ) //X3_PYME
    
aAdd( aSX3, { ;
	{ 'NJB'																	, .T. }, ; //X3_ARQUIVO
	{ ''																	, .T. }, ; //X3_ORDEM
	{ 'NJB_DESEX4'															, .T. }, ; //X3_CAMPO
	{ 'C'																	, .T. }, ; //X3_TIPO
	{ 25																	, .T. }, ; //X3_TAMANHO
	{ 0																		, .T. }, ; //X3_DECIMAL
	{ 'Desc. Exame4'														, .T. }, ; //X3_TITULO
	{ ''																	, .T. }, ; //X3_TITSPA
	{ ''																	, .T. }, ; //X3_TITENG
	{ 'Descrição Exame4'													, .T. }, ; //X3_DESCRIC
	{ ''																	, .T. }, ; //X3_DESCSPA
	{ ''																	, .T. }, ; //X3_DESCENG
	{ '@!'																	, .T. }, ; //X3_PICTURE
	{ ''																	, .T. }, ; //X3_VALID
	{ cUsadoOpc																, .T. }, ; //X3_USADO
	{ 'If(INCLUI," ",POSICIONE("NNH",1,XFILIAL("NNH")+NJB->NJB_CODEX4,"NNH_DESCRI"))', .T. }, ; //X3_RELACAO
	{ ''																	, .T. }, ; //X3_F3
	{ 0																		, .T. }, ; //X3_NIVEL
	{ cReservOPC															, .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ 'S'																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ 'V'																	, .T. }, ; //X3_VISUAL
	{ 'V'																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ ''																	, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '3'																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }, ; //X3_CONDSQL
	{ ''																	, .T. }, ; //X3_CHKSQL
	{ ''																	, .T. }, ; //X3_IDXSRV
	{ ''																	, .T. }, ; //X3_ORTOGRA
	{ ''																	, .T. }, ; //X3_TELA
	{ ''																	, .T. }, ; //X3_POSLGT
	{ ''																	, .T. }, ; //X3_IDXFLD
	{ '005'																	, .T. }, ; //X3_AGRUP
	{ ''																	, .T. }} ) //X3_PYME

    
    aAdd( aSX3, { ;
    { 'NJB'                                                                 , .T. }, ; //X3_ARQUIVO
    { ''                                                                    , .T. }, ; //X3_ORDEM
    { 'NJB_PMDEX4'                                                          , .T. }, ; //X3_CAMPO
    { 'N'                                                                   , .T. }, ; //X3_TIPO
    { 5                                                                     , .T. }, ; //X3_TAMANHO
    { 2                                                                     , .T. }, ; //X3_DECIMAL
    { '% Med.Exame4'                                                        , .T. }, ; //X3_TITULO
    { '% Med.Exame4'                                                        , .T. }, ; //X3_TITSPA
    { '% Med.Exame4'                                                        , .T. }, ; //X3_TITENG
    { '% Média Exame 4'                                                     , .T. }, ; //X3_DESCRIC
    { '% Média Exame 4'                                                     , .T. }, ; //X3_DESCSPA
    { '% Média Exame 4'                                                     , .T. }, ; //X3_DESCENG
    { '@E 99.99'                                                            , .T. }, ; //X3_PICTURE
    { 'Positivo()'                                                          , .T. }, ; //X3_VALID
    { cUsadoOpc                                                             , .T. }, ; //X3_USADO
    { ''                                                                    , .T. }, ; //X3_RELACAO
    { ''                                                                    , .T. }, ; //X3_F3
    { 1                                                                     , .T. }, ; //X3_NIVEL
    { cReservOpc                                                            , .T. }, ; //X3_RESERV
	{ ''																	, .T. }, ; //X3_CHECK
	{ ''																	, .T. }, ; //X3_TRIGGER
	{ 'S'																	, .T. }, ; //X3_PROPRI
	{ 'S'																	, .T. }, ; //X3_BROWSE
	{ ''																	, .T. }, ; //X3_VISUAL
	{ ''																	, .T. }, ; //X3_CONTEXT
	{ ''																	, .T. }, ; //X3_OBRIGAT
	{ ''																	, .T. }, ; //X3_VLDUSER
	{ ''																	, .T. }, ; //X3_CBOX
	{ ''																	, .T. }, ; //X3_CBOXSPA
	{ ''																	, .T. }, ; //X3_CBOXENG
	{ ''																	, .T. }, ; //X3_PICTVAR
	{ 'OG200lWarr()'															, .T. }, ; //X3_WHEN
	{ ''																	, .T. }, ; //X3_INIBRW
	{ ''																	, .T. }, ; //X3_GRPSXG
	{ '3'																	, .T. }, ; //X3_FOLDER
	{ ''																	, .T. }, ; //X3_CONDSQL
	{ ''																	, .T. }, ; //X3_CHKSQL
	{ ''																	, .T. }, ; //X3_IDXSRV
	{ ''																	, .T. }, ; //X3_ORTOGRA
	{ ''																	, .T. }, ; //X3_TELA
	{ ''																	, .T. }, ; //X3_POSLGT
	{ ''																	, .T. }, ; //X3_IDXFLD
	{ '005'																	, .T. }, ; //X3_AGRUP
	{ ''																	, .T. }} ) //X3_PYME

    
  // Atualizando dicionário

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

        Else //cAMPO JÁ EXISTE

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
                        
                        If ! aSX3[nI][nJ][2]  //  vERIFICA SE .T. aJUSTA SE .F. NÃO aJUSTA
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
    Local aSIXAnt   := {}
    Local cMsg      := ""
    Local cTexto    := ""
    Local lAlt      := .F.
    Local lAltAnt   := .F.
    Local lDelInd   := .F.
    Local lMsgInf   := .F.
    Local lTodosNao := .F.
    Local lTodosSim := .F.
    Local nI        := 0
    Local nJ        := 0
    Local nOpcA     := 0
    Local nPosi     := 0

    AutoGrLog( "Ínicio da Atualização" + " SIX" + CRLF )

    aEstrut := {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}

    aAdd(aSIX,{'NJB','5','NJB_FILIAL+NJB_WRRANT','WRRANT','WRRANT','WRRANT','S','S','',''})
    
    // Atualizando dicionário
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
            lAlt    := .T.  //Para alteração
            aAdd( aArqUpd, aSIX[nI][1] )
            lDelInd := .T. // Se for alteração precisa apagar o indice do banco
            nPosi := aScan(aSIX,{|x| x[3] == Upper(AllTrim(CHAVE))})
                
            If nPosi = 0
                    //SALVA INDICE ANTERIOR PARA GRAVAR NA SEQUENCIA CORRETA
                aAdd(aSIX,{aSIX[nI][1],CVALTOCHAR(VAL(ORDEM)+1),Upper(AllTrim(CHAVE)),AllTrim(DESCRICAO),AllTrim(DESCSPA),;
                			   AllTrim(DESCENG),AllTrim(PROPRI),AllTrim(F3),AllTrim(NICKNAME),AllTrim(SHOWPESQ)})
            EndIf
            Store .t. To lAltAnt,lMsgInf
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
    Local lContinua := .T.
    Local lReclock  := .T.
    Local nI        := 0
    Local nJ        := 0
    Local nTamFil   := Len( SX6->X6_FIL )
    Local nTamVar   := Len( SX6->X6_VAR )

    AutoGrLog( "Ínicio da Atualização" + " SX6" + CRLF )
    
    aEstrut := {"X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1",;
    					"X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI","X6_PYME"}

    aAdd(aSX6,{'','MV_OGNRWAR','C','Numero sequencial da Warrant','Numero sequencial da Warrant',;
    				  'Numero sequencial da Warrant','','','','','','','','','','S','S'})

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

    aEstrut := {"X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_PROPRI","X7_CONDIC"}
	 aAdd(aSX7,{'NJB_CODEX1','001','POSICIONE("NNH",1,XFILIAL("NNH")+M->NJB_CODEX1,"NNH_DESCRI")','NJB_DESEX1','','','',0,'','S',''})
	 aAdd(aSX7,{'NJB_CODEX2','001','POSICIONE("NNH",1,XFILIAL("NNH")+M->NJB_CODEX2,"NNH_DESCRI")','NJB_DESEX2','','','',0,'','S',''})
	 aAdd(aSX7,{'NJB_CODEX3','001','POSICIONE("NNH",1,XFILIAL("NNH")+M->NJB_CODEX3,"NNH_DESCRI")','NJB_DESEX3','','','',0,'','S',''})
	 aAdd(aSX7,{'NJB_CODEX4','001','POSICIONE("NNH",1,XFILIAL("NNH")+M->NJB_CODEX4,"NNH_DESCRI")','NJB_DESEX4','','','',0,'','S',''})
	 aAdd(aSX7,{'NJB_CODEX4','001','POSICIONE("NNH",1,XFILIAL("NNH")+M->NJB_CODEX4,"NNH_DESCRI")','NJB_DESEX4','','','',0,'','S',''})
	 
	 aAdd( aSX7, { ;
	'				NJB_TIPRES'															, ; //X7_CAMPO
					'006'																	, ; //X7_SEQUENC
					'OG200GT1VLRBAS()'														, ; //X7_REGRA
					'NJB_VLRBAS'															, ; //X7_CDOMIN
					'P'																		, ; //X7_TIPO
					'N'																		, ; //X7_SEEK
					''																		, ; //X7_ALIAS
					0																		, ; //X7_ORDEM
					''																		, ; //X7_CHAVE
					'S'																		, ; //X7_PROPRI
					''																		} ) //X7_CONDIC
// Atualizando dicionário
    oProcess:SetRegua2( Len( aSX7 ) )

    dbSelectArea( "SX3" )
    dbSetOrder( 2 )
    dbSelectArea( "SX7" )
    dbSetOrder( 1 )
 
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


/*/{Protheus.doc} FSAtuSXA
Função de processamento da gravação do SXA - Pastas

@author TOTVS Protheus
@since  25/07/2016
@obs    Gerado por EXPORDIC - V.5.1.0.0 EFS / Upd. V.4.20.15 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSXA()
Local aEstrut   := {}
Local aSXA      := {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0
Local nPosAgr   := 0
Local lAlterou  := .F.

AutoGrLog( "Ínicio da Atualização" + " SXA" + CRLF )

aEstrut := { "XA_ALIAS"  , "XA_ORDEM"  , "XA_DESCRIC", "XA_DESCSPA", "XA_DESCENG", "XA_AGRUP"  , "XA_TIPO"   , ;
             "XA_PROPRI" }


//
// Tabela NJB
//

aAdd( aSXA, { ;
	'NJB'																	, ; //XA_ALIAS
	'3'																		, ; //XA_ORDEM
	'Warrant'																, ; //XA_DESCRIC
	''																		, ; //XA_DESCSPA
	''																		, ; //XA_DESCENG
	''																		, ; //XA_AGRUP
	''																		, ; //XA_TIPO
	'S'																		} ) //XA_PROPRI

aAdd( aSXA, { ;
	'NJB'																	, ; //XA_ALIAS
	'4'																		, ; //XA_ORDEM
	'Dados Warrant'															, ; //XA_DESCRIC
	''																		, ; //XA_DESCSPA
	''																		, ; //XA_DESCENG
	'001'																	, ; //XA_AGRUP
	'2'																		, ; //XA_TIPO
	'S'																		} ) //XA_PROPRI

aAdd( aSXA, { ;
	'NJB'																	, ; //XA_ALIAS
	'5'																		, ; //XA_ORDEM
	'Exame Classificacao 1'													, ; //XA_DESCRIC
	''																		, ; //XA_DESCSPA
	''																		, ; //XA_DESCENG
	'002'																	, ; //XA_AGRUP
	'2'																		, ; //XA_TIPO
	'S'																		} ) //XA_PROPRI

aAdd( aSXA, { ;
	'NJB'																	, ; //XA_ALIAS
	'6'																		, ; //XA_ORDEM
	'Exame Classificacao 2'													, ; //XA_DESCRIC
	''																		, ; //XA_DESCSPA
	''																		, ; //XA_DESCENG
	'003'																	, ; //XA_AGRUP
	'2'																		, ; //XA_TIPO
	'S'																		} ) //XA_PROPRI

aAdd( aSXA, { ;
	'NJB'																	, ; //XA_ALIAS
	'7'																		, ; //XA_ORDEM
	'Exame Classificacao 3'													, ; //XA_DESCRIC
	''																		, ; //XA_DESCSPA
	''																		, ; //XA_DESCENG
	'004'																	, ; //XA_AGRUP
	'2'																		, ; //XA_TIPO
	'S'																		} ) //XA_PROPRI

aAdd( aSXA, { ;
	'NJB'																	, ; //XA_ALIAS
	'8'																		, ; //XA_ORDEM
	'Exame Classificacao 4'													, ; //XA_DESCRIC
	''																		, ; //XA_DESCSPA
	''																		, ; //XA_DESCENG
	'005'																	, ; //XA_AGRUP
	'2'																		, ; //XA_TIPO
	'S'																		} ) //XA_PROPRI

nPosAgr := aScan( aEstrut, { |x| AllTrim( x ) == "XA_AGRUP" } )

//
// Atualizando dicionário
//
oProcess:SetRegua2( Len( aSXA ) )

dbSelectArea( "SXA" )
dbSetOrder( 1 )

For nI := 1 To Len( aSXA )

	If SXA->( dbSeek( aSXA[nI][1] + aSXA[nI][2] ) )

		lAlterou := .F.

		While !SXA->( EOF() ).AND.  SXA->( XA_ALIAS + XA_ORDEM ) == aSXA[nI][1] + aSXA[nI][2]

			If SXA->XA_AGRUP == aSXA[nI][nPosAgr]
				RecLock( "SXA", .F. )
				For nJ := 1 To Len( aSXA[nI] )
					If FieldPos( aEstrut[nJ] ) > 0 .AND. Alltrim(AllToChar(SXA->( FieldGet( nJ ) ))) <> Alltrim(AllToChar(aSXA[nI][nJ]))
						FieldPut( FieldPos( aEstrut[nJ] ), aSXA[nI][nJ] )
						lAlterou := .T.
					EndIf
				Next nJ
				dbCommit()
				MsUnLock()
			EndIf

			SXA->( dbSkip() )

		End

		If lAlterou
			AutoGrLog( "Foi alterada a pasta " + aSXA[nI][1] + "/" + aSXA[nI][2] + "  " + aSXA[nI][3] )
		EndIf

	Else

		RecLock( "SXA", .T. )
		For nJ := 1 To Len( aSXA[nI] )
			If FieldPos( aEstrut[nJ] ) > 0
				FieldPut( FieldPos( aEstrut[nJ] ), aSXA[nI][nJ] )
			EndIf
		Next nJ
		dbCommit()
		MsUnLock()

		AutoGrLog( "Foi incluída a pasta " + aSXA[nI][1] + "/" + aSXA[nI][2] + "  " + aSXA[nI][3] )

	EndIf

oProcess:IncRegua2( "Atualizando Arquivos (SXA)..." )

Next nI

AutoGrLog( CRLF + "Final da Atualização" + " SXA" + CRLF + Replicate( "-", 128 ) + CRLF )

Return NIL

//--------------------------------------------------------------------
/*/{Protheus.doc} FSAtuSX9
Função de processamento da gravação do SX9 - Relacionamento

@author TOTVS Protheus
@since  25/10/2016
@obs    Gerado por EXPORDIC - V.5.2.1.0 EFS / Upd. V.4.20.15 EFS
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
	// Domínio NJ2
	//
	aAdd( aSX9, { ;
		'NJ2'																	, ; //X9_DOM
		'001'																	, ; //X9_IDENT
		'NJB'																	, ; //X9_CDOM
		'NJ2_TIPRES'															, ; //X9_EXPDOM
		'NJB_TIPRES'															, ; //X9_EXPCDOM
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
/*/{Protheus.doc} FSAtuSXB
Função de processamento da gravação do SXB - Consultas Padrao

@author TOTVS Protheus
@since  26/07/2016
@obs    Gerado por EXPORDIC - V.5.1.0.0 EFS / Upd. V.4.20.15 EFS
@version 1.0
/*/
//--------------------------------------------------------------------
Static Function FSAtuSXB()
Local aEstrut   := {}
Local aSXB      := {}
Local cAlias    := ""
Local nI        := 0
Local nJ        := 0

AutoGrLog( "Ínicio da Atualização" + " SXB" + CRLF )

aEstrut := { "XB_ALIAS"  , "XB_TIPO"   , "XB_SEQ"    , "XB_COLUNA" , "XB_DESCRI" , "XB_DESCSPA", "XB_DESCENG", ;
             "XB_WCONTEM", "XB_CONTEM" }


//
// Consulta OGGDOT
//
aAdd( aSXB, { ;
	'OGGDOT'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'RE'																	, ; //XB_COLUNA
	"Pasta/Arquivo"															, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SX5'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'OGGDOT'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	"OGGETDOT( ReadVar() )"													} ) //XB_CONTEM

aAdd( aSXB, { ;
	'OGGDOT'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	"M->&(ReadVar())"														} ) //XB_CONTEM
aAdd( aSXB, { ;
	'OGGDOT'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'OGA200DOC()'															} ) //XB_CONTEM
	
	
//
// Consulta OGSDIR
//
aAdd( aSXB, { ;
	'OGSDIR'																, ; //XB_ALIAS
	'1'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'RE'																	, ; //XB_COLUNA
	"Local Salvar"															, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'SX5'																	} ) //XB_CONTEM

aAdd( aSXB, { ;
	'OGSDIR'																, ; //XB_ALIAS
	'2'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	'01'																	, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	"OGSLOCAL( ReadVar() )"													} ) //XB_CONTEM

aAdd( aSXB, { ;
	'OGSDIR'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'01'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	"M->&(ReadVar())"														} ) //XB_CONTEM
aAdd( aSXB, { ;
	'OGSDIR'																, ; //XB_ALIAS
	'5'																		, ; //XB_TIPO
	'02'																	, ; //XB_SEQ
	''																		, ; //XB_COLUNA
	''																		, ; //XB_DESCRI
	''																		, ; //XB_DESCSPA
	''																		, ; //XB_DESCENG
	''																		, ; //XB_WCONTEM
	'OGA200DOC()'															} ) //XB_CONTEM		
	
	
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
				AutoGrLog( "Foi incluída a consulta padrão " + aSXB[nI][1] )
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

					RecLock( "SXB", .F. )
					FieldPut( FieldPos( aEstrut[nJ] ), aSXB[nI][nJ] )
					dbCommit()
					MsUnLock()

					If !( aSXB[nI][1] $ cAlias )
						cAlias += aSXB[nI][1] + "/"
						AutoGrLog( "Foi alterada a consulta padrão " + aSXB[nI][1] )
					EndIf

				EndIf

			Next

		EndIf

	EndIf

	oProcess:IncRegua2( "Atualizando Consultas Padrões (SXB)..." )

Next nI

AutoGrLog( CRLF + "Final da Atualização" + " SXB" + CRLF + Replicate( "-", 128 ) + CRLF )

Return NIL