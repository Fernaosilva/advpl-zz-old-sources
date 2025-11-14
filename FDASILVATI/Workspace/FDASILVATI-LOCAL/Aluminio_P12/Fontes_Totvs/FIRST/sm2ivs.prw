//Posicoes  do terceiro array recebido nos impostos a traves da matxfis...
#DEFINE X_IMPOSTO    01 //Nome do imposto
#DEFINE X_NUMIMP     02 //Sufixo do imposto

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³sm2IVS    ³ Autor ³ Julio Cesar           ³ Data ³ 22/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Programa que Calcula o IVA sobre servico                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ sm2IVS(ExpC1,ExpN1,ExpA1)     		                      ³±±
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

FUNCTION SM2IVS(cCalculo,nItem,aInfo)

Local xRet     := 0
Local cImpIncid:= ""
Local cImp
Local cAux     := ""
Local nRegSFC
Local nOrdSFC
Local nBase    := 0
Local nAliq    := 0
Local nI
Local lAliq    := .F.
Local lIsento  := .F.
Local aArea    := GetArea()
Local aImpRef  := {}
Local aImpVal  := {}

cImp:=aInfo[X_IMPOSTO]
SB1->(DbSeek(xFilial("SB1")+MaFisRet(nItem,"IT_PRODUTO")))
SA1->(DbSeek(xFilial("SA1")+MaFisRet(,"NF_CODCLIFOR")))
xRet:=0

dbselectarea("SFG")     // verificando as excecoes fiscais
dbSetOrder(3)

If DbSeek(xFilial("SFG")+cImp)
   while FG_IMPOSTO == cImp .and. !lAliq .And. SFG->FG_FILIAL == xFilial("SFG")
         cAux:=Alltrim(FG_GRUPO)
         if cAux!=""
            lAliq:=(cAux==alltrim(SB1->B1_CODGRP))
         endif
         cAux:=alltrim(FG_ATIVIDA)
         if cAux!=""
            lAliq:=(cAux==alltrim(SA1->A1_ATIVIDA))
         endif
         if lAliq
            if !(lIsento:=(FG_TIPO=="1"))
               nAliq:=FG_ALIQ
            endif
         endif
         dbskip()
   enddo
endif

If !lIsento
	If !lAliq .And. cCalculo="A"
    	dbselectarea("SFB")    // busca a aliquota padrao
      	if dbseek(xFilial("SFB")+cImp)
        	nAliq:=SFB->FB_ALIQ
      	endif
   	endif
  
	If cCalculo=="B"
   		nBase:=MaFisRet(nItem,"IT_VALMERC")+MaFisRet(nItem,"IT_DESPESA")+MaFisRet(nItem,"IT_SEGURO")
     	//Tira os descontos se for pelo liquido
     	nOrdSFC:=(SFC->(IndexOrd()))
     	nRegSFC:=(SFC->(Recno()))
     	SFC->(DbSetOrder(2))
     	If (SFC->(DbSeek(xFilial("SFC")+MaFisRet(nItem,"IT_TES")+cImp)))
	        cImpIncid  := Alltrim(SFC->FC_INCIMP)     	
     		if SFC->FC_LIQUIDO=="1"
        		nBase-=If(SFC->FC_CALCULO=="2",MaFisRet(nItem,"NF_DESCONTO"),MaFisRet(nItem,"IT_DESCONTO"))
   	 		Endif   
     	Endif   
     	SFC->(DbSetOrder(nOrdSFC))
     	SFC->(DbGoto(nRegSFC))
	    If !Empty(cImpIncid)
		   aImpRef  := MaFisRet(nItem,"IT_DESCIV")
		   aImpVal  := MaFisRet(nItem,"IT_VALIMP")
		   For nI:=1 to Len(aImpRef)
		      If !Empty(aImpRef[nI])
			     If Trim(aImpRef[nI][1])$cImpIncid
				    nBase+=aImpVal[nI]
				 Endif
			   Endif
	       Next nI
	    Endif     	
	Endif   
endif

Do Case
	Case cCalculo=="B"
    	xRet:=nBase
	Case cCalculo=="A"
    	xRet:=nAliq
	Case cCalculo=="V"
    	nBase:=MaFisRet(nItem,"IT_BASEIV"+aInfo[X_NUMIMP])
        nAliq:=MaFisRet(nItem,"IT_ALIQIV"+aInfo[X_NUMIMP])
        xRet:=(nAliq * nBase)/100
EndCase

RestArea(aArea)

Return(xRet)