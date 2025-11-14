#include "rwmake.ch"        // incluido pelo assistente de conversao do AP6 IDE em 04/11/02

User Function Crwabat()        // incluido pelo assistente de conversao do AP6 IDE em 04/11/02

SetPrvt("CCCALIAS,NCCORDER,NCCRECNO,NCCORDERSE2,NCCRECNOSE2,NRET")
SetPrvt("CFORNECE,CLOJA,CPREFIXO,CNUM,CPARCELA,CMOEDA")

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ExecBlock ³ CRWABAT  ³ Autor ³ Pedro (SigaCampinas)  ³ Data ³18/08/1999³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡Æo ³Este programa acumula o valor do abatimento dos titulos no  ³±±
±±³          ³momento da gera‡Æo do arquivo CNAB a pagar.                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SigaFIN                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Luis I.  ³ Alteracao valor abatimento valor titulo - valor saldo      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
cCCAlias := Alias()
nCCOrder := IndexOrd()
nCCRecno := Recno()

DbSelectArea("SE2")
nCCOrderSE2 := IndexOrd()
nCCRecnoSE2 := Recno()

nRet := 0
cFornece := SE2->E2_FORNECE
cLoja    := SE2->E2_LOJA
cPrefixo := SE2->E2_PREFIXO
cNum     := SE2->E2_NUM
cParcela := SE2->E2_PARCELA
cMoeda   := SE2->E2_MOEDA

DBSelectArea("SE2")
DBSetOrder(6)
DBSeek(xFilial()+SE2->E2_FORNECE+SE2->E2_LOJA+SE2->E2_PREFIXO+SE2->E2_NUM+SE2->E2_PARCELA)  &&........... Luis I.    09/11/99


//nRet := CalcAbat(cPrefixo,cNum,cParcela,cMoeda,"P")   && 09/11/99  Luis Ignacio
nRet := SE2->E2_VALOR - SE2->E2_SALDO

DbSelectArea("SE2")
DbSetOrder(nCCOrderSE2)
DbGoTo(nCCRecnoSE2)

DbSelectArea(cCCAlias)
DbSetOrder(nCCOrder)
DbGoTo(nCCRecno)

nRet := StrZero((nRet*100),13)
// Substituido pelo assistente de conversao do AP6 IDE em 04/11/02 ==> __Return(nRet)
Return(nRet)        // incluido pelo assistente de conversao do AP6 IDE em 04/11/02
