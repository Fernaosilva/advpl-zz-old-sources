#include "rwmake.ch"

User Function CLP65502()

SetPrvt("CCCALIAS,NCCORDER,NCCRECNO,NCCORDSF1,NCCRECSF1,NCCORDSA2")
SetPrvt("NCCRECSA2,NCCORDSD1,NCCRECSD1,NCCORDSED,NCCRECSED,NCCVLR")
SetPrvt("_LCALC,_ORDSA2,_RECSA2,CTIPO,")

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ CLP65502   ³ Autor ³ Luciano Barra         ³ Data ³ 01/07/98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Lancamento Padrao 655/02                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ultil.    ³ Trata Importacao FORNECEDOR                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³	Ewerton  ³03/07/02³         Conversão para AP6. 		 			    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	Ewerton  ³03/07/02³ Utilizacao das funcoes getarea() e restarea()       ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Sava areas abertas                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//-------------------------
//Luis Alberto - 23/07/07
//-------------------------
_aArea    := GetArea()
//-------------------------

DbSelectArea("SF1")
_aAreaSF1 := GetArea()

DbSelectArea("SA2")
_aAreaSA2 := GetArea()

DbSelectArea("SD1")
_aAreaSD1 := GetArea()

DbSelectArea("SED")
_aAreaSED := GetArea()

nCCVlr   := 0
_lCalc:=.F. //Flag que determina se este lancamento e de um servico

If SD1->D1_TES <> "084"  //Marion 17/11/00
	
	If SA2->A2_COD <> "000069"
		
		DbSelectArea("SA2")
//		_OrdSA2 := IndexOrd()
//		_RecSA2 := Recno()
		
		DbSelectArea("SED")
		DbSetOrder(1)
		DbSeek(xFilial()+SA2->A2_NATUREZ)
		
		If SED->ED_CALCINS <> "S" .and.  SED->ED_CALCIRF <> "S" // Desconsi
			// dera fornecedores de servicos - Carlos 23/09/99
			_lCalc:=.T.
		Endif
		
		DbSelectArea("SA2")
//		DbSetOrder(_OrdSA2)
//		DbGoTo(_RecSA2)
		
		If SD1->D1_TES <> "019"
			
			If SF1->F1_TIPO == "D"
				cTipo := SA1->A1_TIPO
			Else
				cTipo := SA2->A2_TIPO
			EndIf
			
			If cTipo <> "X"
				If Subs(SD1->D1_CF,2,3) <> "949" .And. SF1->F1_TIPO <> "D"
					If  _lCalc==.T.
						nCCVlr := SD1->D1_TOTAL - SD1->D1_VALDESC
					Endif
					_lCalc:=.F.
				Endif
				If SD1->D1_TES == "007"
					nCCVlr := nCCVlr + SD1->D1_ValIPI
				EndIf
			EndIf
		EndIf
		
	Else
		If SD1->D1_TES == "564" && No estorno muda de 064 p/ 564
			nCCVlr := SF1->F1_CCTOT
			If nCCVlr < 0
				nCCVlr := (-1) * nCCVlr
			EndIf
		Endif
	EndIf
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura areas utilizadas                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

DbSelectArea("SA2")
RestArea(_aAreaSA2)

DbSelectArea("SD1")
RestArea(_aAreaSD1)

DbSelectArea("SF1")
RestArea(_aAreaSF1)

DbSelectArea("SED")
RestArea(_aAreaSED)

RestArea(_aArea)

Return(nCCVlr)