/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ GQREENTR ³ Autor ³ Irina Sanches Pires    ³ Data ³ 26.02.04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Ponto de entrada apos a gravacao do SF3                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³ Gravar a data de entrada efetiva do produto para geracao dos ±±
±±³          ³ Livros Fiscais de Entrada.                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³13/03/04  ³ Gravar a Data de Entrada efetiva do produto                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

#include "rwmake.ch"

Template Function GQREENTR()

SetPrvt("CMSDALIAS,NMSDINDEX,NMSDRECNO")

cMsdAlias := Alias()
nMsdIndex := IndexOrd()
nMsdRecno := Recno()

//************************************************************************//
//busca o SF3 para efetuar a alteração no campo F3_VALCONT                //
//************************************************************************//
dbSelectArea("SF3")
cSF3Alias := Alias()
nSF3Index := IndexOrd()
nSF3Recno := Recno()
dbSetOrder(4)
dbSeek(xFilial("SF3")+SF1->F1_FORNECE+SF1->F1_LOJA+SF1->F1_DOC+SF1->F1_SERIE)
while SF3->F3_FILIAL == SF1->F1_FILIAL .and. SF3->F3_CLIEFOR == SF1->F1_FORNECE .and.;
	SF3->F3_LOJA   == SF1->F1_LOJA   .and. SF3->F3_NFISCAL == SF1->F1_DOC     .and.;
	SF3->F3_SERIE  == SF1->F1_SERIE
	reclock("SF3",.F.)
	SF3->F3_ENTRADA :=  SF1->F1_DTDIGIT
	msUnlock()    
	dbSkip()
	Loop
end

DbSelectArea(cSF3Alias)
DbSetOrder(nSF3Index)
DbGoto(nSF3Recno)

DbSelectArea(cMsdAlias)
DbSetOrder(nMsdIndex)
DbGoTo(nMsdRecno)

Return()