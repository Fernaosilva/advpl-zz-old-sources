#include "rwmake.ch"

User Function CLP65501()

SetPrvt("NAREA,NINDEX,NRECNO,NVALOR,CTIPO,")

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ CLP65501   ³ Autor ³ Luciano Barra         ³ Data ³ 01/07/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Lancamento Padrao 655/01                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ultil.    ³ Trata Importacao COMPRAS/ESTOQUE                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³	Ewerton    ³03/07/02³      ³ Conversão para AP6.		  				³±±
±±³	Marion     ³17/07/07³      ³ Projeto CEMA       		  				³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Sava areas abertas                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nArea  := Select()
nIndex := IndexOrd()
nRecno := Recno()
nValor := 0

If SA2->A2_COD <> "000069" .AND. SD1->D1_TES<>"007"
   If SD1->D1_TES <> "019"
      If SD1->D1_TES <> "084"  //Marion 17/11/00
         If SF1->F1_TIPO=="D"
            cTipo := SA1->A1_TIPO
         Else
            cTipo := SA2->A2_TIPO
         EndIf

         If cTipo <> "X"
            If SF1->F1_TIPO == "D"
               nValor := SD1->D1_TOTAL
            Else
               If Subs(SD1->D1_CF,2,3) <> "949" .And. !Empty(SF4->F4_ICM_REC)
                  //If SD1->D1_TES == "059"
                  nValor := SD1->D1_TOTAL-SD1->D1_VALICM  //-SD1->D1_VALIPI
                  //Else
                  //   nValor := SD1->D1_QUANT*SB1->B1_CUSTD
                  //EndIf
               Else 
                  nValor :=  SD1->D1_TOTAL-SD1->D1_VALDESC
               Endif
            Endif
         EndIf
      Endif
   EndIf
EndIf

If SD1->D1_TES == "007"
   nValor := SD1->D1_TOTAL + SD1->D1_ValIPI - SD1->D1_ValICM
EndIf
If SD1->D1_TES == "025"
   nValor := SD1->D1_TOTAL 
EndIf

If SD1->D1_TES == "026"
   nValor := SD1->D1_TOTAL - SD1->D1_VALICM
EndIf

//*** ALTERADO POR MARCOS CÉSAR - CONCEITO EMPRESA/FILIAL ***//
*-------------------------------------------*
* Alterado por Marion em 17/07/07 - Projeto CEMA *
*-------------------------------------------*
//If (SM0->M0_CODIGO=="02" .AND. SM0->M0_CODFIL == "02") .AND. SF4->F4_IPI=="S" //If SM0->M0_CODIGO=="22" .AND. SF4->F4_IPI=="S" 
If (SM0->M0_CODIGO=="01" .AND. SM0->M0_CODFIL == "03") .AND. SF4->F4_IPI=="S" //If SM0->M0_CODIGO=="22" .AND. SF4->F4_IPI=="S"
*-------------------------------------------*
   nValor := SD1->D1_TOTAL + SD1->D1_VALIPI
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura areas utilizadas                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

dbSelectArea(Alias(nArea))
dbSetOrder(nIndex)
Go nRecno

Return(nValor)        