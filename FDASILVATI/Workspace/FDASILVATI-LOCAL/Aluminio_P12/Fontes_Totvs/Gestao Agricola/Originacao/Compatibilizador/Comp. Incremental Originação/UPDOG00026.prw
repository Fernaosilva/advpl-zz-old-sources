#include 'protheus.ch'
#include 'parmtype.ch'

//------------------------------------------------------
//--- AO COPIAR VERIFICAR ALTERAÇÃO DA SX3 DESSE UPDATE.
//------------------------------------------------------
Function UPDOG00026()
	Local 	nx :=	0
	Local   cTCBuild  := "TCGetBuild"
	Local 	cUpdate	  := "UPDATE: UPDOG00026"
		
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
/*/{Protheus.doc} 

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
    
    Local UsdVrUnObr := ""
    Local ResVrUnObr := ""
    Local UsdVrUnOpc := ""
    Local ResVrUnOpc := ""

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
    Locate for X3_CAMPO = "D1_VUNIT"   // utilizado para vrs. unitarios Obrigatorios Permite alterar tamanho decimal
    UsdVrUnObr  := X3_USADO
	ResVrUnObr := X3_RESERV
    Locate for X3_CAMPO = "B1_PRV1"   // utilizado para vrs. unitarios Opcionais Permite alterar tamanho e decimal
    UsdVrUnOpc  := X3_USADO
	ResVrUnOpc := X3_RESERV	
    
    
    cTexto  += "Ínicio da Atualização" + " SX3" + CRLF + CRLF //"Ínicio da Atualização"

	aEstrut := { "X3_ARQUIVO",  "X3_ORDEM",		"X3_CAMPO",		"X3_TIPO",		"X3_TAMANHO",	"X3_DECIMAL",	"X3_TITULO",;
	             "X3_TITSPA",	"X3_TITENG", 	"X3_DESCRIC",	"X3_DESCSPA", 	"X3_DESCENG",	"X3_PICTURE",	"X3_VALID", ;
	             "X3_USADO" ,	"X3_RELACAO",	"X3_F3",		"X3_NIVEL",		"X3_RESERV",	"X3_CHECK",		"X3_TRIGGER",;
	             "X3_PROPRI",	"X3_BROWSE" , 	"X3_VISUAL",	"X3_CONTEXT",	"X3_OBRIGAT",	"X3_VLDUSER", 	"X3_CBOX",;
	             "X3_CBOXSPA",	"X3_CBOXENG", 	"X3_PICTVAR",	"X3_WHEN",		"X3_INIBRW",	"X3_GRPSXG",	"X3_FOLDER",;
	             "X3_CONDSQL",	"X3_CHKSQL",	"X3_IDXSRV",	"X3_ORTOGRA",	"X3_TELA",		"X3_POSLGT", 	"X3_IDXFLD",;
	             "X3_AGRUP"  ,	"X3_PYME"}

    aPergunt := {"X3_TAMANHO","X3_DECIMAL","X3_RELACAO","X3_F3","X3_CBOX","X3_WHEN","X3_INIBRW","X3_FOLDER"}

	//---------------------------------------
	// NN7 - Previsão Financeira do Contrato
	//---------------------------------------
	aAdd( aSX3, { ;
	{'NN7'																	, .T. }, ; //X3_ARQUIVO
	{''																		, .T. }, ; //X3_ORDEM
	{'NN7_CODFAV'															, .T. }, ; //X3_CAMPO
	{'C'																	, .T. }, ; //X3_TIPO
	{6																		, .T. }, ; //X3_TAMANHO
	{0																		, .T. }, ; //X3_DECIMAL
	{'Favorecido'															, .T. }, ; //X3_TITULO
	{'Favorecido'															, .T. }, ; //X3_TITSPA
	{'Favorecido'															, .T. }, ; //X3_TITENG
	{'Código do Favorecido'													, .T. }, ; //X3_DESCRIC
	{'Código do Favorecido'													, .T. }, ; //X3_DESCSPA
	{'Código do Favorecido'													, .T. }, ; //X3_DESCENG
	{'@!'																	, .T. }, ; //X3_PICTURE
	{''																		, .T. }, ; //X3_VALID
	{cUsadoOpc																, .T. }, ; //X3_USADO
	{''																		, .T. }, ; //X3_RELACAO
	{'NJ0'																	, .T. }, ; //X3_F3
	{0																		, .T. }, ; //X3_NIVEL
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
	{''																		, .T. }, ; //X3_POSLGT
	{'N'																	, .T. }, ; //X3_IDXFLD
	{''																		, .T. }, ; //X3_AGRUP
	{'S'																	, .T. }} ) //X3_PYME
	
	aAdd( aSX3, { ;
	{'NN7'																	, .T. }, ; //X3_ARQUIVO
	{''																		, .T. }, ; //X3_ORDEM
	{'NN7_LOJFAV'															, .T. }, ; //X3_CAMPO
	{'C'																	, .T. }, ; //X3_TIPO
	{2																		, .T. }, ; //X3_TAMANHO
	{0																		, .T. }, ; //X3_DECIMAL
	{'Loja'																	, .T. }, ; //X3_TITULO
	{'Loja'																	, .T. }, ; //X3_TITSPA
	{'Loja'																	, .T. }, ; //X3_TITENG
	{'Código da Loja'														, .T. }, ; //X3_DESCRIC
	{'Código da Loja'														, .T. }, ; //X3_DESCSPA
	{'Código da Loja'														, .T. }, ; //X3_DESCENG
	{'@!'																	, .T. }, ; //X3_PICTURE
	{"ExistCpo('NJ0',GDFieldGet('NN7_CODFAV')+GDFieldGet('NN7_LOJFAV'))"	, .T. }, ; //X3_VALID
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
	{''																		, .T. }, ; //X3_POSLGT
	{'N'																	, .T. }, ; //X3_IDXFLD
	{''																		, .T. }, ; //X3_AGRUP
	{'S'																	, .T. }} ) //X3_PYME
	
	aAdd( aSX3, { ;
	{'NN7'																	, .T. }, ; //X3_ARQUIVO
	{''																		, .T. }, ; //X3_ORDEM
	{'NN7_NOMFAV'															, .T. }, ; //X3_CAMPO
	{'C'																	, .T. }, ; //X3_TIPO
	{40																		, .T. }, ; //X3_TAMANHO
	{0																		, .T. }, ; //X3_DECIMAL
	{'Nome Fav.'															, .T. }, ; //X3_TITULO
	{'Nome Fav.'															, .T. }, ; //X3_TITSPA
	{'Nome Fav.'															, .T. }, ; //X3_TITENG
	{'Nome do Favorecido'													, .T. }, ; //X3_DESCRIC
	{'Nome do Favorecido'													, .T. }, ; //X3_DESCSPA
	{'Nome do Favorecido'													, .T. }, ; //X3_DESCENG
	{'@!'																	, .T. }, ; //X3_PICTURE
	{''																		, .T. }, ; //X3_VALID
	{cUsadoOpc																, .T. }, ; //X3_USADO
	{"IF(INCLUI,' ',POSICIONE('NJ0',1,XFILIAL('NJ0')+ NN7->(NN7_CODFAV+NN7_LOJFAV),'NJ0_NOME'))" , .T. }, ; //X3_RELACAO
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
	{"POSICIONE('NJ0',1,XFILIAL('NJ0')+ NN7->(NN7_CODFAV+NN7_LOJFAV),'NJ0_NOME')", .T. }, ; //X3_INIBRW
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

	aAdd( aSX3, { ;
	{'NN7'																	, .T. }, ; //X3_ARQUIVO
	{''																		, .T. }, ; //X3_ORDEM
	{'NN7_NLJFAV'															, .T. }, ; //X3_CAMPO
	{'C'																	, .T. }, ; //X3_TIPO
	{20																		, .T. }, ; //X3_TAMANHO
	{0																		, .T. }, ; //X3_DECIMAL
	{'Nome Loj.'															, .T. }, ; //X3_TITULO
	{'Nome Loj.'															, .T. }, ; //X3_TITSPA
	{'Nome Loj.'															, .T. }, ; //X3_TITENG
	{'Nome da Loja'															, .T. }, ; //X3_DESCRIC
	{'Nome da Loja'															, .T. }, ; //X3_DESCSPA
	{'Nome da Loja'															, .T. }, ; //X3_DESCENG
	{'@!'																	, .T. }, ; //X3_PICTURE
	{''																		, .T. }, ; //X3_VALID
	{cUsadoOpc																, .T. }, ; //X3_USADO
	{"IF(INCLUI,' ',POSICIONE('NJ0',1,XFILIAL('NJ0')+ NN7->(NN7_CODFAV+NN7_LOJFAV),'NJ0_NOMLOJ'))" , .T. }, ; //X3_RELACAO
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
	{"POSICIONE('NJ0',1,XFILIAL('NJ0')+ NN7->(NN7_CODFAV+NN7_LOJFAV),'NJ0_NOMLOJ')", .T. }, ; //X3_INIBRW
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
    
    //-----------------------------------------------
    // SE EXISTE NA SX3 IRÁ PULAR ATUALIZAÇÕES DA SX3
    // NECESSITOU-SE DA ATUALIZAÇÃO ANTES DA EXPEDIÇÃO
    // DO PROJETO QUE COMPÕE O UPD0023 
    //-----------------------------------------------
    If SX3->( dbSeek( "NN7_CODCOM" ) )
    	cTexto += CRLF + "Atualizado no UPDATE: UPDOG00023." + CRLF + CRLF
    	Exit
    EndIf
    ///-----------------------------------------------
    ///-----------------------------------------------
    
    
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

    cTexto += CRLF + "Final da Atualização" + " SX3" + CRLF + Replicate( "-", 128 ) + CRLF + CRLF //"Final da Atualização"

    AutoGrLog( cTexto  + CRLF + Replicate( "-", 128 ) + CRLF )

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
	//===========================================================================

    aAdd( aSX7, { ;
    'NN7_LOJFAV'                                                            , ; //X7_CAMPO
    '001'                          	                                        , ; //X7_SEQUENC
    'NJ0->NJ0_NOME'                                                      	, ; //X7_REGRA
    'NN7_NOMFAV'                                                            , ; //X7_CDOMIN
    'P'                                                                     , ; //X7_TIPO
    'S'                                                                     , ; //X7_SEEK
    'NJ0'                                                                   , ; //X7_ALIAS
    1                                                                       , ; //X7_ORDEM
    "xFilial('NJ0')+M->NN7_CODFAV+M->NN7_LOJFAV"                            , ; //X7_CHAVE
    'S'                                                                     , ; //X7_PROPRI
    ''                                                                      } ) //X7_CONDIC

    aAdd( aSX7, { ;
    'NN7_LOJFAV'                                                            , ; //X7_CAMPO
    '002'                          	                                        , ; //X7_SEQUENC
    'NJ0->NJ0_NOMLOJ'                                                      	, ; //X7_REGRA
    'NN7_NLJFAV'                                                            , ; //X7_CDOMIN
    'P'                                                                     , ; //X7_TIPO
    'N'                                                                     , ; //X7_SEEK
    ''                                                                  	, ; //X7_ALIAS
    0                                                                      	, ; //X7_ORDEM
    ""                            											, ; //X7_CHAVE
    'S'                                                                     , ; //X7_PROPRI
    ''                                                                      } ) //X7_CONDIC

  
	//===========================================================================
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