#include 'protheus.ch'
#include 'parmtype.ch'

//-------------------------------------------------------------------
/*/{Protheus.doc} MTA010MNU
Responsável por inserir novas opções no menu do Cadastro de Produtos (MATA010) através da variável do tipo array aRotina.
@author  
@since   13/08/2019
@version P12 V1.17
/*/
//-------------------------------------------------------------------
User Function MTA010MNU()
    AAdd(aRotina, {"Especificação", "U_PRDESP01", 0, 2, 0, NIL})
Return