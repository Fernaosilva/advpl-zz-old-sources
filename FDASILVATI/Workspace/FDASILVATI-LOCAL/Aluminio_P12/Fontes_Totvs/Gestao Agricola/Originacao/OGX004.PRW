#INCLUDE "OGX004.ch"
#include "protheus.ch"
#include "fwmvcdef.ch"


/** {Protheus.doc} OGX004DESC


@param: 	cTabela - Codigo da Tabela de Desconto
@param: 	cPsSubt - Peso Subtotal para Base de Calculo
@param: 	aItens[ x, 1 ] - Codigo do Desconto da Tabela
@param: 	aItens[ x, 2 ] - Percentual de avaliação para o Desconto

@return:	aRetorno[ x, 1 ] - Codigo do Desconto
@return:	aRetorno[ x, 2 ] - Peso base para o Calculo
@return:	aRetorno[ x, 3 ] - Percentual de Avaliação
@return:	aRetorno[ x, 4 ] - Percentual de Desconto
@return:	aRetorno[ x, 5 ] - Quantidade a ser Descontada/Retida
@return:	aRetorno[ x, 6 ] - Nova Espécie
@return:	aRetorno[ x, 7 ] - Tabela alternativa

@author: 	Equipe Agroindustria
@since: 	08/06/2010
@Uso: 		OGA250 - Romaneio
*/
Function OGX004DESC( cTabela, nPsSubt, aItens )
Local aRetorno	:= {}
Local aMatriz	:= { { "", "" }, { "", "" }, { "", "" } }

Local lLinhaOK	:= .f.
Local lColOK	:= .f.
 
Local cCodDes	:= ""

Local nX		:= 0
Local nPerDes	:= 0
Local nReaDes	:= 0
Local nPsLiqu	:= nPsSubt

Local nDecPeso := SuperGetMV("MV_OGDECPS",,0)

If ValType( cTabela ) <> "C" .Or. ValType( nPsSubt ) <> "N" .Or. ValType( aItens ) <> "A"
	Return( {} )
Else
	If Empty( cTabela ) .Or. Empty( nPsSubt ) .Or. Empty( aItens )
		Return( {} )
	EndIf
EndIf

For nX := 1 to Len( aItens )
	aAdd( aRetorno, { aItens[ nX, 1 ], 0, aItens[ nX, 2 ], 0, 0, "", "" } )
Next nX

For nX := 1 to Len( aRetorno )

	cCodDes := aRetorno[ nX, 1 ]
	nPerDes := aRetorno[ nX, 3 ]
	nReaDes := 0
	
	NNJ->( dbSetOrder( 1 ) )
	NNJ->( dbSeek( FWxFilial( "NNJ" ) + cTabela + cCodDes ) )

	NNK->( dbSetOrder( 1 ) )
	NNK->( dbSeek( FWxFilial( "NNK" ) + cTabela + cCodDes ) )
	While .Not. NNK->( Eof() ) .And. NNK->( NNK_FILIAL ) == FWxFilial( "NNK" ) .And. NNK->( NNK_CODTAB ) == cTabela .And. NNK->( NNK_CODDES ) == cCodDes
		nReaDes := 0
		If NNJ->( NNJ_MATRIZ ) = "3" .And. lLinhaOK .And. lColOK
			NJZ->( dbSetORder( 1 ) )
			If NJZ->( dbSeek( FWxFilial( "NJZ" ) + cTabela + aMatriz[ 1, 1 ] + aMatriz[ 1, 2 ] + aMatriz[ 2, 1 ] + aMatriz[ 2, 2 ] ) )
				nPerDes := NJZ->( NJZ_VALOR  )
				aRetorno[ nX, 3 ] := nPerDes
			Else
				nPerDes := 0
				aRetorno[ nX, 3 ] := 0
			EndIf
		Else
			If NNJ->( NNJ_MATRIZ ) = "3"
				nPerDes := 0
				aRetorno[ nX, 3 ] := 0
			EndIf
		EndIf
		
		If NNJ->( NNJ_MATRIZ ) = "3" 
			if empty(aMatriz[ 1, 1 ]) .or. empty(aMatriz[ 2, 1 ])
				Exit
			EndIf
			nY := aScan( aItens, { | x | AllTrim( x[ 1 ] ) = AllTrim( aMatriz[ 1, 1 ] ) } ) 
			If empty(aItens[ nY, 2 ]) 
				Exit
			EndIf
			
			nY := aScan( aItens, { | x | AllTrim( x[ 1 ] ) = AllTrim( aMatriz[ 2, 1 ] ) } )
			If empty(aItens[ nY, 2 ])
				Exit
			EndIf
		EndIf 
		
		If NNK->( NNK_PERPRO ) = "S"
			If NNJ->( NNJ_MATRIZ ) = "1"; aMatriz[ 1, 1 ] := NNJ->( NNJ_CODDES ); aMatriz[ 1, 2 ] := NNK->( NNK_SEQ ); lLinhaOK := .t.; EndIf
			If NNJ->( NNJ_MATRIZ ) = "2"; aMatriz[ 2, 1 ] := NNJ->( NNJ_CODDES ); aMatriz[ 2, 2 ] := NNK->( NNK_SEQ ); lColOK := .t.; EndIf
			If nPerDes >= NNK->( NNK_PERINI ) .And. nPerDes <= NNK->( NNK_PERFIM )
				
				aRetorno[ nX, 3 ] := nPerDes
				nReaDes := nPerDes 
				aRetorno[ nX, 7 ] := NNK->( NNK_TABALT ) //Tabela Alternativa
				Exit
			EndIf
			If nPerDes > NNK->( NNK_PERFIM )
				nReaDes := nPerDes - NNK->( NNK_PERFIM )
				Exit
			EndIf
		Else
			If nPerDes >= NNK->( NNK_PERINI ) .And. nPerDes <= NNK->( NNK_PERFIM )
			    nReaDes := NNK->( NNK_PERDES )
				aRetorno[ nX, 7 ] := NNK->( NNK_TABALT ) //Tabela Alternativa
				
				If NNJ->( NNJ_MATRIZ ) = "1"; aMatriz[ 1, 1 ] := NNJ->( NNJ_CODDES ); aMatriz[ 1, 2 ] := NNK->( NNK_SEQ ); lLinhaOK := .t.; EndIf
				If NNJ->( NNJ_MATRIZ ) = "2"; aMatriz[ 2, 1 ] := NNJ->( NNJ_CODDES ); aMatriz[ 2, 2 ] := NNK->( NNK_SEQ ); lColOK := .t.; EndIf
				Exit
			EndIf
		EndIf
		NNK->( dbSkip() )

	EndDo

	aRetorno[ nX, 4 ] := nReaDes

Next nX

NNJ->( dbSetOrder( 2 ) )
NNJ->( dbSeek( xFilial( "NNJ" ) + cTabela ) )
While .Not. NNJ->( Eof() ) .And. NNJ->( NNJ_FILIAL ) = FWxFilial( "NNJ" ) .And. NNJ->( NNJ_CODTAB ) = cTabela

	nL := aScan( aRetorno, { | x | Alltrim( x[ 1 ] ) == AllTrim( NNJ->( NNJ_CODDES ) ) } )

	If nL > 0
		If NNJ->( NNJ_INCIDE ) = "A" //Incide sobre o SubTotal (PsSubt)
			aRetorno[ nL, 2 ] := nPsSubt
		EndIf
		If NNJ->( NNJ_INCIDE ) = "B" //Incide sobre o Liquido (PsLiqu)
			aRetorno[ nL, 2 ] := nPsLiqu
		EndIf

		aRetorno[ nL, 5 ] := Round( ( aRetorno[ nL, 2 ] * aRetorno[ nL, 4 ] / 100 ), nDecPeso )
		nPsLiqu -= aRetorno[ nL, 5 ]
	EndIf

	NNJ->( dbSkip() )
EndDo
NNJ->( dbSetOrder( 1 ) )

Return( aRetorno )


/** {Protheus.doc} OGX004VTAB
Valida se o usuario corrente no sistema obtido da variavel
__cUserID tem permissão para utilizar a tabela

@param: 	cTabela - Codigo da Tabela de Desconto

@return:	lRetorno - Verdadeiro ou Falso

@author: 	Equipe Agroindustria
@since: 	08/06/2010
@Uso: 		OGA250 - Romaneio
*/
Function OGX004VTAB( cTabela )
Local lRetorno	:= .t.
Local aAreaAtu	:= GetArea()
Local aAreaDXX	:= DXX->( GetArea() )

Default cTabela	:= ""

If Empty( cTabela )
	Return( .f. )
EndIf

dbSelectArea( "DXX" )
dbSetOrder( 2 ) 
If .Not. dbSeek( FWxFilial( "DXX" ) + cTabela + __cUserID )
	Help(, , STR0001, , STR0002, 1, 0 ) //"Ajuda"###"Usuario sem permissao para uso desta tabela!"
	lRetorno := .f.
EndIf

RestArea( aAreaDXX )
RestArea( aAreaAtu )
Return( lRetorno )