#include "rwmake.ch"        // incluido pelo assistente de conversao do AP6 IDE em 04/11/02

User Function Crwsaldo()        // incluido pelo assistente de conversao do AP6 IDE em 04/11/02

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de variaveis utilizadas no programa atraves da funcao    ³
//³ SetPrvt, que criara somente as variaveis definidas pelo usuario,    ³
//³ identificando as variaveis publicas do sistema utilizadas no codigo ³
//³ Incluido pelo assistente de conversao do AP6 IDE                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SetPrvt("CCCALIAS,NCCORDER,NCCRECNO,NCCORDERSE2,NCCRECNOSE2,NRET")
SetPrvt("NABAT,CFORNECE,CLOJA,CPREFIXO,CNUM,CPARCELA")
SetPrvt("CMOEDA,NCCSALDO,")

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ExecBlock ³ CRWSALDO ³ Autor ³ Pedro (SigaCampinas)	³ Data ³18/08/1999³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡Æo ³Este programa calcula o valor autorizado para pagamento no  ³±±
±±³	     ³momento da gera‡Æo do arquivo CNAB a pagar.(Banco Boston)   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SigaFIN							  ³±±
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

nRet  := 0
nAbat := 0
cFornece := SE2->E2_FORNECE
cLoja	 := SE2->E2_LOJA
cPrefixo := SE2->E2_PREFIXO
cNum	 := SE2->E2_NUM
cParcela := SE2->E2_PARCELA
cMoeda	 := SE2->E2_MOEDA
nCCSaldo := SE2->E2_SALDO

nAbat := CalcAbat(cPrefixo,cNum,cParcela,cMoeda,"P")
nRet  := nCCSaldo - nAbat

DbSelectArea("SE2")
DbSetOrder(nCCOrderSE2)
DbGoTo(nCCRecnoSE2)

DbSelectArea(cCCAlias)
DbSetOrder(nCCOrder)
DbGoTo(nCCRecno)

nRet := StrZero((nRet*100),13)
// Substituido pelo assistente de conversao do AP6 IDE em 04/11/02 ==> __Return(nRet)
Return(nRet)        // incluido pelo assistente de conversao do AP6 IDE em 04/11/02

