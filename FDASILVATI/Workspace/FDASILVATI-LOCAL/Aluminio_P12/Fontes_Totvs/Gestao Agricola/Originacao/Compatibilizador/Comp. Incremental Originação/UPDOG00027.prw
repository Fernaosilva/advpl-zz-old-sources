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

Function UPDOG00027()
	Local 	nx :=	0
	Local   cTCBuild  := "TCGetBuild"
	Local 	cUpdate	  := "UPDATE: UPDOG00027"
		
    //------------------------------------
    // ***********************************
    // #### INFORMAR O NOME DO UPDATE ####
    // ***********************************
    //------------------------------------  
    AutoGrLog( cUpdate )
     
    //------------------------------------
    // Atualiza o dicionário SX1
    //------------------------------------
    oProcess:IncRegua1( "Dicionário de Perguntas" + " - " + SM0->M0_CODIGO + " " + SM0->M0_NOME + "..." )   
    FsAtuSX1()

	AutoGrLog( Replicate( "-", 128 ) )
	AutoGrLog( " Data / Hora Final.: " + DtoC( Date() ) + " / " + Time() )
	AutoGrLog( Replicate( "-", 128 ) )			
Return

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
				 "X1_DEFENG5", "X1_CNT05"  , "X1_F3"     , "X1_PYME"   , "X1_GRPSXG" , "X1_HELP"   , "X1_PICTURE", "X1_IDFIL" }
             

	//Perguntes OGA480
	Aadd(aSx1,{ "OGX010"		,;		//X1_GRUPO
				'01'			,;		//X1_ORDEM
				'Exibir Contratos Sem Saldo ? '	,;		//X1_PERGUNT
				'Exibir Contratos Sem Saldo ? '	,;		//X1_PERSPA
				'Exibir Contratos Sem Saldo ? '	,;		//X1_PERENG
				'MV_CH1'		,;		//X1_VARIAVL
				'N'				,;		//X1_TIPO
		        01 				,;		//X1_TAMANHO
		        0				,;		//X1_DECIMAL
		        1				,;		//X1_PRESEL
		        'C'				,;		//X1_GSC
		        ''				,;		//X1_VALID
		        'MV_CH1'		,;		//X1_VAR01
		        'Sim'			,;		//X1_DEF01
				''				,;		//X1_DEFSPA1
				''				,;		//X1_DEFENG1
				'1'				,;		//X1_CNT01
				'' 				,;		//X1_VAR02
				'Nao'			,;		//X1_DEF02
				''				,;		//X1_DEFSPA2
				''				,;		//X1_DEFENG2
				'' 				,;		//X1_CNT02
				''				,;		//X1_VAR03
				''				,;		//X1_DEF03
				''				,;		//X1_DEFSPA3
				''				,;		//X1_DEFENG3
				''				,;		//X1_CNT03
				''				,;		//X1_VAR04
				''				,;		//X1_DEF04
				''				,;		//X1_DEFSPA4
				''				,;		//X1_DEFENG4
				''				,;		//X1_CNT04
				''				,;		//X1_VAR05
				''				,;		//X1_DEF05
				''				,;		//X1_DEFSPA5
				''				,;		//X1_DEFENG5
				''				,;		//X1_CNT05
				'FOR'			,;		//X1_F3
				''				,;		//X1_PYME
				''				,;		//X1_GRPSXG
				''				,;		//X1_HELP
				''				,;		//X1_PICTURE 
				''				})		//X1_IDFIL
		aHelpPor:={}
		aHelpSpa:={}
		aHelpEng:={}
		Aadd(aHelpPor,'Filtrar titulos por fornecedor.')
		Aadd(aHelpPor,'')
		Aadd(aHelpSpa,'Filtrar titulos por fornecedor')
		Aadd(aHelpEng,'Filtrar titulos por fornecedor')
		PutSX1Help("OGA4801.",aHelpPor, aHelpEng, aHelpSpa)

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