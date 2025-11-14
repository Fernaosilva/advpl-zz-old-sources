#include "rwmake.ch"        // incluido pelo assistente de conversao do AP6 IDE em 31/10/02

User Function CLP61007()        // incluido pelo assistente de conversao do AP6 IDE em 31/10/02

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Declaracao de variaveis utilizadas no programa atraves da funcao    Ё
//Ё SetPrvt, que criara somente as variaveis definidas pelo usuario,    Ё
//Ё identificando as variaveis publicas do sistema utilizadas no codigo Ё
//Ё Incluido pelo assistente de conversao do AP6 IDE                    Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

SetPrvt("NAREA,NINDEX,NRECNO,NVALOR,")

/*/
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤└o    Ё CRLP61007  Ё Autor Ё Luciano Barra         Ё Data Ё 01/07/98 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Lancamento Padra 610/07                                      Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁUltil.    Ё Trata Exportacao ICMS                                        Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Sava areas abertas                                           Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nArea  := Select()
nIndex := IndexOrd()
nRecno := Recno()
nValor := 0

If SD2->D2_TIPO<>"B"
   If SA1->A1_TIPO <> "X" .And. SF4->F4_CODIGO == "521"
      If Subst(SD2->D2_CF,2,2)<>"99".AND. Subst(SD2->D2_CF,2,2)<>"92" .AND. Subst(SD2->D2_CF,2,2)<>"93"
         nValor := SD2->D2_VALICM
      EndIf
   EndIf
EndIf

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Restaura areas utilizadas                                    Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

dbSelectArea(Alias(nArea))
dbSetOrder(nIndex)
Go nRecno

// Substituido pelo assistente de conversao do AP6 IDE em 31/10/02 ==> __Return(nValor)
Return(nValor)        // incluido pelo assistente de conversao do AP6 IDE em 31/10/02

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё                          F I M                               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды








