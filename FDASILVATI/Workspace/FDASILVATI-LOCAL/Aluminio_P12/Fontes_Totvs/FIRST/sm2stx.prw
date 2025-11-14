#include "PROTHEUS.CH"        

#DEFINE _NOMEIMP   01 
#DEFINE _ALIQUOTA  02
#DEFINE _BASECALC  03
#DEFINE _IMPUESTO  04
#DEFINE _RATEOFRET 11
#DEFINE _IVAFLETE  12
#DEFINE _RATEODESP 13
#DEFINE _IVAGASTOS 14
#DEFINE _VLRTOTAL  3
#DEFINE _FLETE     4
#DEFINE _GASTOS    5

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³sm2STx    ³ Autor ³ Julio Cesar           ³ Data ³ 22/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Calculo do "Sales Tax" - EUA                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ sm2STx(ExpC1,ExpN1,ExpA1)     		                      ³±±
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

Function SM2STX(cCalculo,nItem,aInfo)

Local lRet     := .F.
Local lCalcula := .F.
Local cAgeRet
Local cImp,xRet
Local nBase 	 := 0, nAliq := 0
Local nOrdSFC    := 0
Local nRegSFC    := 0
Local cZonNum    := ""
Local cEstado    := ""
Private cFilSFG  := ""

SA1->(DbSeek(xFilial("SA1")+MaFisRet(,"NF_CODCLIFOR")))                                 
cImp     := aInfo[1]
cZonNum  := AllTrim(SA1->A1_CODZON) // Codigo ref. FG_NUM                 
cAgeRet  := SA1->A1_RETIVA
cEstado  := SA1->A1_EST

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se e agente de retencao    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lCalcula := (cAgeRet=="1")  // sim

If lCalcula
	//Verifica na SFG se existe ZonFis correspondente para:
	// * Calculo de Imposto;
	// * Obtencao de Aliquota;
	dbSelectArea("SFB")
	dbSetOrder(1)
	If dbSeek(xFilial("SFB")+cImp)
		If SFB->FB_TABELA == "2"
	       nAliq  := SFB->FB_ALIQ
	       lRet := .T.
	   	Else   
	   	   dbSelectArea("SFG")
	   	   DbSetOrder(1)
	   	   DbSeek(xFilial("SFG")+cImp)	   			
	   	   cFilSFG := xFilial("SFG")
	       While SFG->FG_FILIAL == cFilSFG .And. !EOF() .And. SFG->FG_IMPOSTO == cImp .And. !lRet
	       	  If AllTrim(SFG->FG_NUM) == cZonNum  .And. SFG->FG_ZONFIS == cEstado
		         nAliq  := SFG->FG_ALIQ // Alicuota de Zona Fiscal 
	        	 lRet := .T.
	      	  Endif
	      	  DbSkip()
	      	Enddo     
	   	Endif             
	   	If lRet 
  	    	nBase:=MaFisRet(nItem,"IT_VALMERC")+MaFisRet(nItem,"IT_FRETE")+MaFisRet(nItem,"IT_DESPESA")+MaFisRet(nItem,"IT_SEGURO")
	   	    If cCalculo $ "B|V"	   	     
                nOrdSFC:=(SFC->(IndexOrd()))
                nRegSFC:=(SFC->(Recno()))
                SFC->(DbSetOrder(2))
                If (SFC->(DbSeek(xFilial("SFC")+MaFisRet(nItem,"IT_TES")+cImp)))
                   If SFC->FC_LIQUIDO=="1"
                      nBase -= If(SFC->FC_CALCULO=="2",MaFisRet(nItem,"NF_DESCONTO"),MaFisRet(nItem,"IT_DESCONTO"))
                   Endif   
                Endif   
                SFC->(DbSetOrder(nOrdSFC))
                SFC->(DbGoto(nRegSFC))		        		        	   	                     
            EndIf                     	    	
	   	    Do Case
		    	Case cCalculo=="B"
                	xRet:=nBase
       		    Case cCalculo=="A"
		             xRet:=nALiq
		        Case cCalculo=="V"
           		     xRet:=(nAliq * nBase)/100
			EndCase
	   Endif   
	Endif
EndIf
	

Return( xRet )