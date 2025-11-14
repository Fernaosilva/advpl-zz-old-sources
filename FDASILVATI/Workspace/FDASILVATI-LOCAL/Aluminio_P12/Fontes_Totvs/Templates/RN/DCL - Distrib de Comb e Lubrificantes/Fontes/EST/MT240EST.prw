#include "rwmake.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} MT240EST
validação de estoque negativo apos estono do movimento interno

@author taniel.silva
@return _lRet
@since 24/09/2014
@version P11
/*/
//-------------------------------------------------------------------

Template Function MT240EST()

Local _aArea        := GetArea()
Local _aAreaSD3     := SD3->(GetArea())
Local _lRet			:= .T.

If HasTemplate("DCLEST") .And. ;
	SD3->(FieldPos('D3_X_TMT')) > 0 .And. ;
	SD3->(FieldPos('D3_X_NF'))  > 0 .And. ;
	SD3->(FieldPos('D3_X_TQ'))  > 0
	
	// Verifica se o saldo em estoque ficara negativo
	If _lRet .And. ((M->D3_TM > "500" .And. IsInCallStack("A240Inclui")) .Or. (M->D3_TM < "501" .And. IsInCallStack("A240Estorn")))
		_lRet := T_ValEstDcl(M->D3_COD,M->D3_LOCAL,M->D3_QUANT,M->D3_EMISSAO,3)
	EndIf	

EndIf

SD3->(RestArea(_aAreaSD3))
RestArea(_aArea)

Return(_lRet)