#INCLUDE "RWMAKE.CH"

Function KEXF980(lConFrete,lConImp,nOper)

Local aAreaSD1 := GetArea()
Local aAreaSF4 := SF4->(GetArea())
Local aAreaSB2 := SB2->(GetArea())
Local aAreaPC4 := PC4->(GetArea())
Local aAreaSB1 := SB1->(GetArea())

Local lKSD1100I := ExistBlock("KSD1100I")
//
// chamada ao ponto de entrada do KRMS, para integracao com ERP
// sergio morilo, 26/05/01
//

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Como o SD1 esta posicionado, basta checar se existe o registro ³
//³na tabela PC4, antes de efetuar conversao em cada registro     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

nQtdAnt := SD1->D1_QUANT
nTotAnt := SD1->D1_TOTAL
nVunAnt := SD1->D1_VUNIT
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Ajusta as quantidades e o custo de entrada do material  ³
//³no SD1 para garantir um recalculo correto no custo medio³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//Para Localizacoes eh feito no LOCXPE11
If cPaisLoc == "BRA"
	DbSelectArea("PC4")
	DbSetOrder(1)
	If DbSeek(xFilial()+SD1->D1_COD+SD1->D1_UM)		//Verifica se o produto possue conversao
		DbSelectArea("SD1")
		RecLock("SD1",.F.)
		Replace SD1->D1_UM    with PC4->PC4_SEGUM
		Replace SD1->D1_QUANT with IIF(PC4->PC4_TPCONV =="M",nQtdAnt*PC4->PC4_FATCON,nQtdAnt/PC4->PC4_FATCON)
		Replace SD1->D1_VUNIT with (nTotAnt/SD1->D1_QUANT)
		MsUnlock()
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Ajusta o saldo do SB2³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("SB2")
		DbSetOrder(1)
		If DbSeek(xFilial()+SD1->D1_COD+SD1->D1_LOCAL)
			nQatuAnt := SB2->B2_QATU
			nVatuAnt := SB2->B2_VATU1
			RecLock("SB2",.F.)
			Replace SB2->B2_QATU with (nQatuAnt-nQtdAnt+SD1->D1_QUANT)
			Replace SB2->B2_CM1  with (nVatuAnt/SB2->B2_QATU)
			MsUnlock()
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Ajusta ultimo preco de compra (B1_UPRC) ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("SB1")
		DbsetOrder(1)
		If DbSeek(xFilial("SB1")+SD1->D1_COD)
			RecLock("SB1",.F.)
			SB1->B1_UPRC := SD1->D1_VUNIT
			MsUnlock()
		EndIf
	EndIf
EndIf



/* 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³		 Programador : Ronaldo - Data : 16/04/2001                         ³
//³ Retirado porque o parametro mv_par01 nao e utilizado por esta rotina e  ³
//³ a validacao do TES ja e feita no recebimento de materiais.				    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If Empty(SD1->D1_TES) .or. Empty(SD1->D1_CF) // Incluido porque o sistema nao captura corretamente o aCols
	DbSelectArea("SF4")
	DbSetOrder(1)
	If DbSeek(xFilial()+mv_par01)
		RecLock("SD1")
		Replace SD1->D1_TES with mv_par01
		Replace SD1->D1_CF  with SF4->F4_CF
		MsUnlock()
	EndIf
EndIf
*/
RestArea(aAreaSD1)
RestArea(aAreaSF4)
RestArea(aAreaSB2)
RestArea(aAreaPC4)
RestArea(aAreaSB1)

If lKSD1100I                                  
   //
   // o ponto de entrada de customizacoes de erp sera
   // executado. sergio morilo, 26/05/01
   //
   KSD1100I()
EndIf

Return
