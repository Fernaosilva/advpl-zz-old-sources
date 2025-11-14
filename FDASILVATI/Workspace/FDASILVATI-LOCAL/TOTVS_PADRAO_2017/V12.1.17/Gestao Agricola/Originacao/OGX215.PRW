#include "protheus.ch"


/** {Protheus.doc} OGX215
Rotina chamada através do Ponto de Entrada em cada ação do Pedido de Venda ( MATA410 )
Autoriza todas as funcinalidades ( Incluir/ Alterar/ Excluir/ Copias )

@author: 	Equipe Agroindustria
@since: 	08/06/2010
@Uso: 		SIGAAGR - Originação de Grãos
@Alterado por: Marcelo R. Ferrari
@Alterado em: 21/08/2014
**/

//Programa Original: ARMXPE11
Function OGX215()
Local lRetorno 	:= .t.
Local aAreaAtu 	:= GetArea()

NJM->( dbSetOrder( 3 ) )
If NJM->( dbSeek( xFilial( "SC5" ) + SC5->( C5_NUM ) ) )

	NJM->( RecLock( "NJM", .f. ) )
	NJM->( NJM_PEDIDO ) := Space( TamSX3( "NJM_PEDIDO" )[1] )
	NJM->( MsUnLock() )

EndIf

RestArea( aAreaAtu )
Return( lRetorno )