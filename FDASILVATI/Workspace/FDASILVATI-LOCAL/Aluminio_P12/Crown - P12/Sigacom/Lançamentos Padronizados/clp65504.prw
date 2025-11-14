#include "rwmake.ch"        // incluido pelo assistente de conversao do AP6 IDE em 31/10/02

User Function CLP65504()        // incluido pelo assistente de conversao do AP6 IDE em 31/10/02

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Declaracao de variaveis utilizadas no programa atraves da funcao    Ё
//Ё SetPrvt, que criara somente as variaveis definidas pelo usuario,    Ё
//Ё identificando as variaveis publicas do sistema utilizadas no codigo Ё
//Ё Incluido pelo assistente de conversao do AP6 IDE                    Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

SetPrvt("NAREA,NINDEX,NRECNO,NVALOR,CTIPO,")

/*/
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤└o    Ё CLP65504   Ё Autor Ё Luciano Barra         Ё Data Ё 01/07/98 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Lancamento Padrao 655/04                                     Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁUltil.    Ё Trata Importacao IPI GERAL                                   Ё╠╠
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

If SA2->A2_COD <> "000069"
   If SD1->D1_TES <> "019"
      If SD1->D1_TES <> "084"  //Marion 17/11/00
         If SF1->F1_TIPO=="D"
            cTipo := SA1->A1_TIPO
         Else
            cTipo := SA2->A2_TIPO
         EndIf

         If cTipo <> "X"
            If SD1->D1_TES <> "059"
               If Subs(SD1->D1_CF,2,2) <> "99" .And. !Empty(SF4->F4_IPI_REC)
                  nValor := SD1->D1_VALIPI
               Endif
            Endif
         EndIf
      Endif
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
