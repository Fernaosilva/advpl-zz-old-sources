#include "Protheus.ch"

/*/{Protheus.doc} SmDbConc
	Concatena todos os valores que que batem com a chave
@author thiago.santos
@since 01/09/2015
@version 1.0
		
@param cTabela, character, alias da tabela a processar
@param nIndice, integer, índice a utilizar
@param cFiltro, character, Chave de índice a comparar
@param cExpr, character, Expressão advpl a processar e somar

@return numeric, a soma do processamento de cExpr

/*/
Function SmdbConc(cTabela, nIndice, cFiltro, cExpr, lFilial, cSep)
Local aAreas
Local cRet       := ""
Local cKey       := ""
Local nX         := 0
Default cSep     := ","
Default lFilial  := .T.

If lFilial
	cKey := xFilial(ctabela)+cFiltro
Else
	cKey := cFiltro
EndIf

#IFDEF TOP
	aAreas     := GetAreas({ cTabela }, .T.)
	dbSelectArea(cTabela)
	dbSetOrder(nIndice)
	cKey := SmSeekFilter(cKey)
	ApplyFilter(cKey)
	While !Eof()
#ELSE
	aAreas     := GetAreas({ cTabela })
	dbSelectArea(cTabela)
	dbSetOrder(nIndice)
	dbSeek(cKey)

	While !Eof() .And. &(IndexKey()) = cKey
#ENDIF
		If nX > 0
			cRet += cSep
		EndIf
		cRet += &cExpr
		(cTabela)->(dbSkip())
		nX++
	End
	RestAreas(aAreas)

Return cRet