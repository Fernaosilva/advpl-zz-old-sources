#INCLUDE "PROTHEUS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} J204FCAN
Validação para o cancelamento da fatura.
@param 	
@Return cRet    


@author Andre Lago
@since 14/10/2013
@version 1.0
/*/
//-------------------------------------------------------------------

User Function J204FCAN

Local cRet := ""

If NXA->NXA_VUADIA > 0
	cRet := "Fatura paga com utilização de adiantamento.  Contatar o Financeiro." 
EndIf

Return cRet