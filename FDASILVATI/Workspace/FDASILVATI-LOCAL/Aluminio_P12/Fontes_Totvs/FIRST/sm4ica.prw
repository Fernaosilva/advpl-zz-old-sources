#include "PROTHEUS.CH"

#DEFINE _NOMEIMP   01
#DEFINE _ALIQUOTA  02
#DEFINE _BASECALC  03
#DEFINE _IMPUESTO  04
#DEFINE _VLRTOTAL  3
#DEFINE _FLETE     4
#DEFINE _GASTOS    5
//Posicoes  do terceiro array recebido nos impostos a traves da matxfis...
#DEFINE X_IMPOSTO    01 //Nome do imposto
#DEFINE X_NUMIMP     02 //Sufixo do imposto

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³sm4ica    ³ Autor ³ Julio Cesar           ³ Data ³ 22/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Programa que Calcula ICA - Imposto Industria y Comercio     ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³sm4ica(ExpC1,ExpN1,ExpA1)	                                  ³±±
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
Function SM4ICA(cCalculo,nItem,aInfo)

Local cImp   := aInfo[X_IMPOSTO]
Local aArea  := GetArea()
Local xRet   := 0
Local nAliq
Local cZonFis := ""
Local cCFO   := ""
Local lRet   := .F.
Local lRetCF := .T.  
Local nBase  := 1
Local cRetICA := ""

SF4->(DbSeek(xFilial("SF4")+MaFisRet(nItem,"IT_TES")))
cCFO := SF4->F4_CF
SA1->(DbSeek(xFilial("SA1")+MaFisRet(,"NF_CODCLIFOR")))
cTipoCliFor:= SA1->A1_TIPO
cRetICA    := SA1->A1_RETICA
cZonfis    := SA1->A1_EST
cCodICA    := SA1->A1_CODICA

//Verifica na SFG se existe ZonFis correspondente para:
// * Calculo de Imposto;
// * Obtencao de Aliquota;
// * Faixa de Imposto De/Ate.
If cTipoCliFor == "3"
	lRetCF := .F.
Else
	lRetCF := .T.
Endif

If lRetCF
	If cRetICA == "1"
		lRet := .T.
	Else
		lRet := .F.
	Endif
Endif
If lRet
	dbSelectArea("SFB")
	dbSetOrder(1)
	If dbSeek(xFilial("SFB")+cImp)
		If cCalculo$"AB"
			If SFB->FB_TABELA == "2"
				nAliq:=SFB->FB_ALIQ
				nBase := 1
			Else
				dbSelectArea("SFG")
				dbSetOrder(5)
				If dbseek(xFilial("SFG")+cImp+cCFO+cZonfis)
					While SFG->FG_FILIAL == xFilial("SFG") .And. !Eof()
						If SFG->FG_COD_TAB == cCodIca
							nAliq   := SFG->FG_ALIQ  // Alicuota de Zona Fiscal
							nBase   := ( SFG->FG_PERC / 100 )
							lRet := .T.
							Exit
						Else
							lRet := .F.
						EndIf
						dbSkip()
					EndDo
				Else
					nBase   := 1
					nAliq   := 1
					lRet    := .T.
				Endif
			Endif
		Endif
		If lRet
			Do Case
				Case cCalculo=="B"
					xRet:=MaFisRet(nItem,"IT_VALMERC")+MaFisRet(nItem,"IT_FRETE")+MaFisRet(nItem,"IT_DESPESA")
					//Tira os descontos se for pelo liquido
					nOrdSFC:=(SFC->(IndexOrd()))
					nRegSFC:=(SFC->(Recno()))
					SFC->(DbSetOrder(2))
					If (SFC->(DbSeek(xFilial("SFC")+MaFisRet(nItem,"IT_TES")+aInfo[X_IMPOSTO])))
						If SFC->FC_LIQUIDO=="1"
							xRet-=If(SFC->FC_CALCULO=="2",MaFisRet(nItem,"NF_DESCONTO"),MaFisRet(nItem,"IT_DESCONTO"))
						Endif
					Endif
					SFC->(DbSetOrder(nOrdSFC))
					SFC->(DbGoto(nRegSFC))
					xRet:=xRet*nBase
				Case cCalculo=="A"
					xRet:=nAliq
				Case cCalculo=="V"
					nBase:=MaFisRet(nItem,"IT_BASEIV"+aInfo[X_NUMIMP])
					nAliq:=MaFisRet(nItem,"IT_ALIQIV"+aInfo[X_NUMIMP])
					If !Empty(cCodIca)
						xRet:=round(nBase * ( nAliq/1000) ,2)
					Else
						xRet:=round(nBase * ( nAliq/100) ,2)
					Endif
			EndCase
		Endif
	Endif
Endif

RestArea(aArea)

Return( xRet )