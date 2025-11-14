#include "PROTHEUS.ch"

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

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³Sm2xIva   ³ Autor ³ Julio Cesar           ³ Data ³ 22/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Programa que Calcula IVA                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ Sm2xIva(ExpC1,ExpN1,ExpA1) 			                      ³±±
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

Function SM2xIVA(cCalculo,nItem,aInfo)

Local xRet     := 0
Local nOrdSFC
Local nRegSFC
Local nBase    := 0
Local _nAlicuota  := 0
Local _nValorMin  := 0
Local _nReducir   := 0
Local _cProcName  := ""
Local _cZonClSIGA := ""
Local _lAgente := .F.
Local _lExento := .F.
Local _lCalcular := .T.
Local _lEsLegal  := .T.
Local aArea    := GetArea()
Local aFiscal  := {}

xRet       :=0
_cProcName := "SM2xIVA"
//Retorna o estado de cobranca do cliente Siga
//A informacao esta na secao [SmallERP] no Ap6Srv.ini
_cZonClSIGA:= CompanyInfo("M0_LC_EST")  
_lAgente   := .F.     		  // En este impuesto el Proveedor Siempre cobra IVA.
_lExento   := .F.            // En esta empresa Siempre paga IVA Compras.

aFiscal    := ExecBlock("IMPGENER",.F.,.F.,{{cCalculo,nItem,aInfo}, _cProcName, _lAgente,_cZonClSIGA},.T.)

_lCalcular :=  aFiscal[1]
_lEsLegal  :=  aFiscal[2]
_nAlicuota :=  aFiscal[3]
_nValorMin :=  aFiscal[4]
_nReducir  :=  aFiscal[5]

// NO se tiene en cuenta el valor _lCalcular porque este impuesto SIEMPRE
// Se cobra.
IF  _lEsLegal
	nBase:=MaFisRet(nItem,"IT_VALMERC")
    //Tira os descontos se for pelo liquido
    nOrdSFC:=(SFC->(IndexOrd()))
    nRegSFC:=(SFC->(Recno()))
    SFC->(DbSetOrder(2))
   	If (SFC->(DbSeek(xFilial("SFC")+MaFisRet(nItem,"IT_TES")+aInfo[1])))
    	If SFC->FC_LIQUIDO=="1"
        	nBase-=If(SFC->FC_CALCULO=="2",MaFisRet(nItem,"NF_DESCONTO"),MaFisRet(nItem,"IT_DESCONTO"))
        Endif   
	Endif   
    SFC->(DbSetOrder(nOrdSFC))
    SFC->(DbGoto(nRegSFC))
    Do Case
    	Case cCalculo=="A"
        	xRet:=_nAlicuota
 		Case cCalculo=="B"
        	xRet:=nBase
   		Case cCalculo=="V"     
        	xRet:=round(nBase * (_nAlicuota / 100) ,2)
 	Endcase      
EndIf

RestArea(aArea)

Return( xRet )