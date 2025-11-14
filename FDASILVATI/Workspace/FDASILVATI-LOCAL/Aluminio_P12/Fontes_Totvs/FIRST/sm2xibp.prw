#include "PROTHEUS.CH"

#DEFINE _NOMIMPOST 01
#DEFINE _ALIQUOTA  02
#DEFINE _BASECALC  03
#DEFINE _IMPUESTO  04
#DEFINE _TES_CFO   10
#DEFINE _RATEOFRET 11
#DEFINE _IMPFLETE  12
#DEFINE _RATEODESP 13
#DEFINE _IMPGASTOS 14
#DEFINE _VLRTOTAL  3
#DEFINE _FLETE     4
#DEFINE _GASTOS    5

Static aFiscal
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³sm2xibp   ³ Autor ³ Julio Cesar           ³ Data ³ 22/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Programa que Calcula Percepcion de Ing.Brutos misma ZFiscal³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ sm2xibp(ExpC1,ExpN1,ExpA1) 			                      ³±±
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

Function SM2XIBP(cCalculo,nItem,aInfo)
        
LOCAL aArea       := GetArea()
LOCAL _cProcName  := ""
LOCAL _cZonClSIGA := ""
LOCAL _lAgente    := .T.
LOCAL _lCalcular  := .T.
LOCAL _lEsLegal   := .T.
LOCAL _nAlicuota  := 0
LOCAL _nValorMin  := 0
LOCAL _nReducir   := 0
LOCAL nOrdSFC     := 0
LOCAL nRegSFC     := 0
LOCAL nBase       := 0
LOCAL xRet        := 0

xRet       := 0
_cProcName := "SM2XIBP"
_cZonClSIGA:= "CF"                                    // Impuesto de Capital Federal
_lAgente   := (Substr(GETMV("MV_AGENTE"),5,1)=="1") //  Agente Percepcion IB?

If aFiscal == Nil
   aFiscal    := ExecBlock("IMPGENER",.F.,.F.,{{cCalculo,nItem,aInfo}, _cProcName, _lAgente,_cZonClSIGA},.T.)
EndIf

_lCalcular :=  aFiscal[1]
_lEsLegal  :=  aFiscal[2]
_nAlicuota :=  aFiscal[3]
_nValorMin :=  aFiscal[4]
_nReducir  :=  aFiscal[5]

If _lCalcular .And. _lEsLegal
	Do Case
		Case cCalculo=="A"
			xRet:=_nAlicuota
		Case cCalculo=="B"
			nBase:=MaFisRet(nItem,"IT_VALMERC")+MaFisRet(nItem,"IT_FRETE")+MaFisRet(nItem,"IT_DESPESA")+MaFisRet(nItem,"IT_SEGURO")
			//Tira os descontos se for pelo liquido
			nOrdSFC:=(SFC->(IndexOrd()))
			nRegSFC:=(SFC->(Recno()))
			SFC->(DbSetOrder(2))
			If (SFC->(DbSeek(xFilial("SFC")+MaFisRet(nItem,"IT_TES")+aInfo[1])))
				If SFC->FC_LIQUIDO=="1"
					nBase-= MaFisRet(nItem,"IT_DESCONTO")
				Endif
			Endif
			SFC->(DbSetOrder(nOrdSFC))
			SFC->(DbGoto(nRegSFC))
			xRet	:=	nBase
			MaFisAlt('NF_MINIV'+aInfo[2],_nValorMin,nItem)
		Case cCalculo=="V"
			nOrdSFC:=(SFC->(IndexOrd()))
			nRegSFC:=(SFC->(Recno()))
			SFC->(DbSetOrder(2))
			If (SFC->(DbSeek(xFilial("SFC")+MaFisRet(nItem,"IT_TES")+aInfo[1])))
				If SFC->FC_CALCULO=="2"
					If MaFisRet(,'NF_BASEIV'+aInfo[2])+MaFisRet(nItem,'IT_BASEIV'+aInfo[2]) >  MaFisRet(,"NF_MINIV"+aInfo[2])
						xRet	:=	(MaFisRet(,'NF_BASEIV'+aInfo[2])+	MaFisRet(nItem,'IT_BASEIV'+aInfo[2]));
						*((MaFisRet(nItem,'IT_ALIQIV'+aInfo[2])	)/100) * _nReducir
					Endif
				ELSE
					If MaFisRet(nItem,'IT_BASEIV'+aInfo[2]) >  _nValorMin
						xRet	:=	(MaFisRet(nItem,'IT_BASEIV'+aInfo[2]))*((MaFisRet(nItem,'IT_ALIQIV'+aInfo[2])	)/100) * _nReducir
					Endif
				Endif
			Endif
			SFC->(DbSetOrder(nOrdSFC))
			SFC->(DbGoto(nRegSFC))
	Endcase
EndIf

If cCalculo == "V"
	aFiscal :=	Nil
Endif	

RestArea(aArea)

Return( xRet )