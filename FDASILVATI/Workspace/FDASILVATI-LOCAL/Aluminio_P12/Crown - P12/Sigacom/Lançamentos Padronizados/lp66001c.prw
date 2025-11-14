#include "rwmake.ch"  

User Function Lp66001c()

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Declaracao de variaveis utilizadas no programa atraves da funcao    Ё
//Ё SetPrvt, que criara somente as variaveis definidas pelo usuario,    Ё
//Ё identificando as variaveis publicas do sistema utilizadas no codigo Ё
//Ё Incluido pelo assistente de conversao do AP6 IDE                    Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

SetPrvt("NAREA,NINDEX,NRECNO,NVALOR,NCONTA,")

/*/
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤└o    Ё LP66001C   Ё Autor Ё Eduardo Arcieri       Ё Data Ё 20/05/02 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Lancamento Padrao 660/01 - CONTA CONTABIL                    Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁUltil.    Ё Trata Conta Contabil para TES 141 e 120 - consignacao        Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
INCLUIDO CENTRO DE CUSTO CONFORME PLANO DE CONTAS DE 2001

/*/

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Sava areas abertas                                           Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nArea  := Select()
nIndex := IndexOrd()
nRecno := Recno()
nValor := 0
nconta := " "

DbSelectArea("SD1")       // *** Felipe em 17/01/2006 -> SD1 nao estava vindo posicionado na primeira NF
DbSetOrder(1)
If DbSeek(xFilial("SD1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA)

//If SD1->D1_TES == "141" .OR. SD1->D1_TES == "120"
	If SD1->D1_TES == "247"  // *** Felipe em 06/12/2005 -> Novos Tes
	   nConta := "2170100"
	Else
	   nConta := "1140301"
	Endif

EndIf

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Restaura areas utilizadas                                    Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

dbSelectArea(Alias(nArea))
dbSetOrder(nIndex)
Go nRecno

Return(nConta)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё                          F I M                               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
