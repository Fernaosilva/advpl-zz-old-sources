#include "PROTHEUS.CH"

#DEFINE _NOMEIMP   01 //xRet
#DEFINE _ALIQUOTA  02
#DEFINE _BASECALC  03
#DEFINE _IMPUESTO  04
#DEFINE _RATEOFRET 11
#DEFINE _IVAFLETE  12
#DEFINE _RATEODESP 13
#DEFINE _IVAGASTOS 14
#DEFINE _QUANTITY  1 //aItemInfo
#DEFINE _VLRTOTAL  3
#DEFINE _FLETE     4
#DEFINE _GASTOS    5
//Posicoes  do terceiro array recebido nos impostos a traves da matxfis...
#DEFINE X_IMPOSTO    01 //Nome do imposto
#DEFINE X_NUMIMP     02 //Sufixo do imposto

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³sm2ACE    ³ Autor ³ Julio Cesar           ³ Data ³ 22/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Calculo do Imposto do oleo (aceite) - Porto Rico           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ sm2ACE(ExpC1,ExpN1,ExpA1)     		                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 => Informa a funcao o que tem que ser calculado      ³±± 
±±³          ³          "A" -> Aliquota                                   ³±± 
±±³          ³          "B" -> Base                                       ³±±
±±³          ³          "V" -> Valor                                      ³±± 
±±³          ³ ExpN1 => Qual o item que esta tendo o imposto calculado.   ³±±  
±±³          ³ ExpA1 => Informacoes genercias sobre o produto e os        ³±± 
±±³          ³          impostos incidentes sobre o mesmo.                ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SmallERP  												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function SM2ACE(cCalculo,nItem,aInfo)

Local nAliqIVA
Local aArea		:= GetArea()
Local aItemINFO
Local xRet:=0
Local cArq,cCpo,nFator,nOrdArq

cArq   := "SB1"
cCpo   := "B1_CONVACE"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ No calculo do imposto eh necessario dividir a base de calculo por 42 pois ³
//³ a unidade de medida para o calculo do imposto eh o barril.                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Do Case
	Case cCalculo=="A"
		SFB->(DBseek(xFilial("SFB")+aInfo[X_IMPOSTO]))
		xRet:=SFB->FB_ALIQ
	Case cCalculo=="B"
		xRet:=1
		DbSelectArea(cArq)
		nOrdArq:=IndexOrd()
		DbSetOrder(1)
		DbSeek(xFilial(cArq)+MaFisRet(nItem,"IT_PRODUTO"))
		If !Empty(&cCpo)
		   xRet:=&cCpo
		Endif
		DbSetOrder(nOrdArq)
		xRet:=Round((MaFisRet(nItem,"IT_QUANT") * xRet)/42,2)
	Case cCalculo=="V"
		nAliqIVA:=MaFisRet(nItem,"IT_ALIQIV"+aInfo[X_NUMIMP])
		xRet:=MaFisRet(nItem,"IT_BASEIV"+aInfo[X_NUMIMP])
		xRet:=Round(xRet*(nAliqIVA/100),2)
EndCase

RestArea(aArea)

Return( xRet )