#Include 'Protheus.ch'

//--------------------------------------------------------------------
/*/{Protheus.doc} TURATUSXA
Função de atualização da tabela SXA

@author TOTVS Protheus
@since  22/09/2017
@version 1.0
/*/
//--------------------------------------------------------------------
Function TURATUSXA()

	Local aEstrut   := {}
	Local aSXA      := {}
	Local nI        := 0
	Local nJ        := 0
	Local nPosAgr   := 0

	aEstrut := { "XA_ALIAS"  , "XA_ORDEM"  , "XA_DESCRIC", "XA_DESCSPA", "XA_DESCENG", "XA_AGRUP"  , "XA_TIPO"   , ;
             "XA_PROPRI" }
    
	//G3D - Cartão Turismo
	aAdd( aSXA, { ;
		'G3D'																	, ; //XA_ALIAS
		'1'																		, ; //XA_ORDEM
		'Principal'																, ; //XA_DESCRIC
		'Principal'																, ; //XA_DESCSPA
		'Main'																	, ; //XA_DESCENG
		'001'																	, ; //XA_AGRUP
		'2'																		, ; //XA_TIPO
		'S'																		} ) //XA_PROPRI
	
	aAdd( aSXA, { ;
		'G3D'																	, ; //XA_ALIAS
		'2'																		, ; //XA_ORDEM
		'Seg. de Negócio'														, ; //XA_DESCRIC
		'Seg. de Negocio'														, ; //XA_DESCSPA
		'Business Sequence'														, ; //XA_DESCENG
		'002'																	, ; //XA_AGRUP
		'2'																		, ; //XA_TIPO
		'S'																		} ) //XA_PROPRI
	
	//G3F - Entidades Adicionais
	aAdd( aSXA, { ;
		'G3F'																	, ; //XA_ALIAS
		'1'																		, ; //XA_ORDEM
		'PRINCIPAL'																, ; //XA_DESCRIC
		'PRINCIPAL'																, ; //XA_DESCSPA
		'MAIN'																	, ; //XA_DESCENG
		'001'																	, ; //XA_AGRUP
		'2'																		, ; //XA_TIPO
		'S'																		} ) //XA_PROPRI
	
	aAdd( aSXA, { ;
		'G3F'																	, ; //XA_ALIAS
		'2'																		, ; //XA_ORDEM
		'SEG. NEGÓCIO'															, ; //XA_DESCRIC
		'SEG. NEGOCIO'															, ; //XA_DESCSPA
		'BUSINESS SEG.'															, ; //XA_DESCENG
		'002'																	, ; //XA_AGRUP
		'2'																		, ; //XA_TIPO
		'S'																		} ) //XA_PROPRI
	
	//G3J - Cartões de Clientes
	aAdd( aSXA, { ;
		'G3J'																	, ; //XA_ALIAS
		'1'																		, ; //XA_ORDEM
		'PRINCIPAL'																, ; //XA_DESCRIC
		'PRINCIPAL'																, ; //XA_DESCSPA
		'MAIN'																	, ; //XA_DESCENG
		'001'																	, ; //XA_AGRUP
		'2'																		, ; //XA_TIPO
		'S'																		} ) //XA_PROPRI
	
	aAdd( aSXA, { ;
		'G3J'																	, ; //XA_ALIAS
		'2'																		, ; //XA_ORDEM
		'SEG.NEGÓCIOS'															, ; //XA_DESCRIC
		'SEG.NEGOCIOS'															, ; //XA_DESCSPA
		'BUSINESS SAFETY'														, ; //XA_DESCENG
		'002'																	, ; //XA_AGRUP
		'2'																		, ; //XA_TIPO
		'S'																		} ) //XA_PROPRI
	
	//G6A - Param Fis. Fin Receita - CAB
	aAdd( aSXA, { ;
		'G6A'																	, ; //XA_ALIAS
		'1'																		, ; //XA_ORDEM
		'Principal'																, ; //XA_DESCRIC
		'Principal'																, ; //XA_DESCSPA
		'Main'																	, ; //XA_DESCENG
		'001'																	, ; //XA_AGRUP
		'1'																		, ; //XA_TIPO
		'S'																		} ) //XA_PROPRI
	
	aAdd( aSXA, { ;
		'G6A'																	, ; //XA_ALIAS
		'2'																		, ; //XA_ORDEM
		'Segmento de Negócio'													, ; //XA_DESCRIC
		'Segmento de negocio'													, ; //XA_DESCSPA
		'Business Segment'														, ; //XA_DESCENG
		'002'																	, ; //XA_AGRUP
		'2'																		, ; //XA_TIPO
		'S'																		} ) //XA_PROPRI
	
	nPosAgr := aScan( aEstrut, { |x| AllTrim( x ) == "XA_AGRUP" } )
	
	//Atualizando dicionário
	dbSelectArea( "SXA" )
	dbSetOrder( 1 )
	
	For nI := 1 To Len( aSXA )
	
		If SXA->( dbSeek( aSXA[nI][1] + aSXA[nI][2] ) )
	
			While !SXA->( EOF() ).AND.  SXA->( XA_ALIAS + XA_ORDEM ) == aSXA[nI][1] + aSXA[nI][2]
	
				If SXA->XA_AGRUP == aSXA[nI][nPosAgr]
					
					RecLock( "SXA", .F. )
					
					For nJ := 1 To Len( aSXA[nI] )

						If FieldPos( aEstrut[nJ] ) > 0 .AND. Alltrim(AllToChar(SXA->( FieldGet( nJ ) ))) <> Alltrim(AllToChar(aSXA[nI][nJ]))
							FieldPut( FieldPos( aEstrut[nJ] ), aSXA[nI][nJ] )
						EndIf

					Next nJ

					dbCommit()
					MsUnLock()

				EndIf
	
				SXA->( dbSkip() )
	
			End
	
		Else
	
			RecLock( "SXA", .T. )
			
			For nJ := 1 To Len( aSXA[nI] )
			
				If FieldPos( aEstrut[nJ] ) > 0
					FieldPut( FieldPos( aEstrut[nJ] ), aSXA[nI][nJ] )
				EndIf
			
			Next nJ
			
			DBCommit()
			MsUnLock()
	
		EndIf
	
	Next nI
        
 	//Liberação memória dos arrays conforme boas práticas FrameWork	
	aSize(aEstrut,0)
	aSize(aSXA,0)
	
	aEstrut 	:= NIL
	aSXA		:= NIL        

Return NIL