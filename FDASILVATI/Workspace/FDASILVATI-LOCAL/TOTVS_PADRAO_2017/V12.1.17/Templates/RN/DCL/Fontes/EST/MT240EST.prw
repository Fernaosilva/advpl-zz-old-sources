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

Local _aArea		:= GetArea()
Local _aAreaSD3	:= SD3->(GetArea())
Local _lRet		:= .T.
Local _cTm			:= IIf(ValType(M->D3_TM) 		== "C",M->D3_TM		,SD3->D3_TM)
Local _cCod		:= IIf(ValType(M->D3_COD) 		== "C",M->D3_COD		,SD3->D3_COD)
Local _cLocal		:= IIf(ValType(M->D3_LOCAL) 	== "C",M->D3_LOCAL	,SD3->D3_LOCAL)
Local _nQuant		:= IIf(ValType(M->D3_QUANT) 	== "C",M->D3_QUANT	,SD3->D3_QUANT)
Local _dEmissao	:= IIf(ValType(M->D3_EMISSAO)	== "C",M->D3_EMISSAO	,SD3->D3_EMISSAO)

If HasTemplate("DCLEST") .And. ;
	SD3->(FieldPos('D3_X_TMT')) > 0 .And. ;
	SD3->(FieldPos('D3_X_NF'))  > 0 .And. ;
	SD3->(FieldPos('D3_X_TQ'))  > 0
	
	// Verifica se o saldo em estoque ficara negativo
	If _lRet .And. ((_cTm > "500" .And. IsInCallStack("A240Inclui")) .Or. (_cTm < "501" .And. IsInCallStack("A240Estorn")))
		_lRet := T_ValEstDcl(_cCod,_cLocal,_nQuant,_dEmissao,3)
	EndIf	

EndIf

SD3->(RestArea(_aAreaSD3))
RestArea(_aArea)

Return(_lRet)