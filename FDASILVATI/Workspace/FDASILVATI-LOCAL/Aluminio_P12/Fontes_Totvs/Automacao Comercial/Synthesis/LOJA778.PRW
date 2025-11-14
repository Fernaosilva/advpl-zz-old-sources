#INCLUDE "PROTHEUS.CH"  
#INCLUDE "LOJA778.CH"

//-------------------------------------------------------------------
/*{Protheus.doc} LOJA778
Cadastro de Marcas
@author Carlos.Gorgulho
@since 02/03/2015
@version P11.80
*/
//-------------------------------------------------------------------	

Function LOJA778()

dbSelectArea("SX5")
dbSetOrder(1)
DbSetFilter( { || X5_TABELA == 'OG' }, ' X5_TABELA == "OG"  ' )
AxCadastro("SX5","STR0001",".T.",".T.")
DbClearFilter( )  

Return