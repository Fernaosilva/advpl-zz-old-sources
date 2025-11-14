#INCLUDE "rwmake.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ALUFIS02    ³Autor ³ Luis Alberto        ³ Data ³ 13/09/07  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Ajustar o valor da in86 desconsiderando os itens de         ³±±
±±³          ³embalagem referentes a 5.via.                               ³±±
±±³          ³Esse programa e acionado  no arquivo de configuracao        ³±±
±±³          ³INNFSAID.INI que e utilizado no programa 'Instr.Normativas' ³±±
±±³          ³no modulo fiscal.                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
USER Function ALUFIS02(_nValor,_cDoc,_cSerie)

_aArea    := GetArea()
_cTES5Via := GetMv("CE_TESEMB")

Dbselectarea("SD2")
_aAreaSD2  := GetArea()
Dbsetorder(3)
Dbseek(xfilial("SD2")+_cDoc+_cSerie)
Do while !eof() .and. xfilial("SD2")+_cDoc+_cSerie == SD2->D2_FILIAL+SD2->D2_DOC+SD2->D2_SERIE
	// Se o TES for referente a 5.via o sistema abate o valor do item do valor total
	If SD2->D2_TES $ _cTES5Via
		_nValor := _nValor - SD2->D2_TOTAL
	Endif
	dbskip()
Enddo
RestArea(_aAreaSD2)
RestArea(_aArea)

Return (_nValor)
