#include "Protheus.ch"
/*/{Protheus.doc} SmSeekFilter
	Retorna um filtro equivalente à chave para dbSeek
@author thiago.santos
@since 01/09/2015
@version 1.0
		
@param cSeek, character, Chave de índice a comparar
@param cTabela, character, alias da tabela a processar

@return numeric, a soma do processamento de cExpr

/*/
Function SmSeekFilter(cSeek, cTabela, nIndex)
Local cRet        := ""
Local nPos        := 1
Local nSize       := 0
Local aKey        := {}
Local nI          := 0
Local aArea      := {}
Default cTabela := Alias()
Default nIndex := (cTabela)->(IndexOrd())

aArea := GetArea(cTabela)

aKey := StrToKArr((cTabela)->(IndexKey(nIndex)), "+")

For nI := 1 To Len(aKey)
	If !Empty(cRet) .And. nPos < Len(cSeek)+1
		cRet += " .And. "
	EndIf
	If Left(aKey[nI], 5) == "DTOS("
		nSize := 8
	Else
		nSize := (cTabela)->(Len(&(aKey[nI])))
	EndIf
	If nPos < Len(cSeek)+1
		cRet += Comparison(aKey[nI], SubStr(cSeek, nPos, nSize), nSize)
		nPos += nSize
	EndIf
Next



RestArea(aArea)
Return cRet

Static Function Comparison(cField, cValue, nSize)
Local cRet       := ""

If !Empty(cValue)
	If Len(cValue) < nSize
		cRet := I18N("SubStr(#1,1, #2) == '#3'",{cField, Len(cValue), cValue})
	Else
		cRet := cField + " == '" + cValue + "'"
	EndIf
EndIf

Return cRet