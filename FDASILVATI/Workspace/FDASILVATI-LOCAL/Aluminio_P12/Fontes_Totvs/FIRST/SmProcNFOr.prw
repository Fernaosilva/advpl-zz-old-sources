#include "Protheus.ch"

/*/{Protheus.doc} SmProcNFOr
	Retorna mensagem com as informações solicitadas do item da NF de origem
@author paulo.barbosa
@since 04/09/2015
@version 1.0

@param cExpr, character, expressão de busca nos itens de origem
@param cAliasOri, character, Alias dos itens de origem. Deve-se utilizar "SD1" ou "SD2"

@return a soma do processamento de cExpr

/*/
Function SmProcNFOr(cExpr, cAliasOri)
Local aItens    := {}
Local cRet      := ""
Local cAux      := ""
Local nX        := 0
Local aArea     := {}

Default cAliasOri  := "SD1"
Private cNumItem   := "" //Definido como private para que seja possível acessá-lo por formulas


If cAliasOri == "SD1"
	aItens := Split(SmDbConc("SD2", 1, SF2->(F2_DOC+F2_SERIE+F2_PESSOA+F2_TIPO), "IIF(!EMPTY(SD2->D2_NFORI),D2_CODPROD+D2_NFORI+D2_SERIORI+D2_PESSOA+D2_ITEMORI+D2_ITEM,'')",,";"))
Else
	aItens := Split(SmDbConc("SD1", 1, SF1->(F1_DOC+F1_SERIE+F1_PESSOA+F1_TIPO), "IIF(!EMPTY(SD1->D1_NFORI),D1_CODPROD+D1_NFORI+D1_SERIORI+D1_PESSOA+D1_ITEMORI+D1_ITEM,'')",,";"))
EndIf

aArea := GetArea(cAliasOri)

For nX := 1 to Len(aItens)
	cNumItem := strzero(nX, 2)
	cRet += IIF(!EMPTY(aItens[nX]), Posicione(cAliasOri, 2, aItens[nX], cExpr) + CRLF, '')
Next nX

restArea(aArea)

Return cRet