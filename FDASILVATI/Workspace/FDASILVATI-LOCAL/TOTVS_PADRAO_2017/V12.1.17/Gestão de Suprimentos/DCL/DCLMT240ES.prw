#INCLUDE "rwmake.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} MT240EST
validação de estoque negativo apos estono do movimento interno

@author taniel.silva
@return _lRet
@since 24/09/2014
@version P11
/*/
//-------------------------------------------------------------------
Static Function MT240EST()
Local _aArea        := GetArea()
Local _aAreaSD3     := SD3->(GetArea())
Local _lRet			:= .T.

// Verifica se o saldo em estoque ficara negativo
If _lRet .And. ((M->D3_TM > "500" .And. IsInCallStack("A240Inclui")) .Or. (M->D3_TM < "501" .And. IsInCallStack("A240Estorn")))
	_lRet := ValEstDcl(M->D3_COD,M->D3_LOCAL,M->D3_QUANT,M->D3_EMISSAO,3)
EndIf	

SD3->(RestArea(_aAreaSD3))
RestArea(_aArea)

Return(_lRet)