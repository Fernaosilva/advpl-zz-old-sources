#include "rwmake.ch"

User Function CLP61004()        

SetPrvt("NAREA,NINDEX,NRECNO,NVALOR,")

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ CRLP61004  ³ Autor ³ Luciano Barra	  ³ Data ³ 01/07/98 	³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Lancamento Padra 610/04					    				³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ultil.    ³ Trata Exportacao IPI					    					³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Pedro	 13/06/00  Valid. tambem para Devol. para nao duplicar LP do IPI³±± 
±±³		   lancamento do IPI e realizado pelo LP 610-13						³±±
±±³	Ewerton    ³03/07/02³      ³ Conversão para AP6.		  			    ³±±
±±³	Alberto    ³16/02/07³      ³ Incluido tratamento para TES 681           ³±±
±±³	RicardoLima³27/06/14³330399³ retirado trecho: Subst(SD2->D2_CF,2,3)<>"949"³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Sava areas abertas						 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nArea  := Select()
nIndex := IndexOrd()
nRecno := Recno()
nValor := 0

//If SD2->D2_TIPO<>"B"  //............Pedro 13/06/00
If !SD2->D2_TIPO$"BD"
   If SA1->A1_TIPO <> "X" .And. SF4->F4_CODIGO <> "521"
      If Subst(SD2->D2_CF,2,3)<>"552" .AND. Subst(SD2->D2_CF,2,3)<>"901" ; // Ricardo Lima - 14/09/2015
          .And. SF4->F4_CODIGO <> "595"; // Donizete 14/02/03.
          .And. SF4->F4_CODIGO <> "681" // Donizete 14/02/03.
	 nValor := SD2->D2_VALIPI
      EndIf
   EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura areas utilizadas					 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

dbSelectArea(Alias(nArea))
dbSetOrder(nIndex)
Go nRecno

Return(nValor)
