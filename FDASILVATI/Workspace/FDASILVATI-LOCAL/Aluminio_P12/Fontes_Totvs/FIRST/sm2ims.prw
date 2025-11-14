/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³sm2IMS    ³ Autor ³ Julio Cesar           ³ Data ³ 22/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ CALCULO IMPOSTO IMESI - ENTRADA                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ sm2IMS(ExpC1,ExpN1,ExpA1)     		                      ³±±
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

FUNCTION SM2IMS(cCalculo,nItem,aInfo)

Local cImp, xRet, nOrdSFC, nRegSFC
Local nBase := 0, nAliq := 0, lAliq := .F., lIsento := .F., cAux
Local aArea  := GetArea()
Local cGrp
Local nVlFicto	:=	0


dbSelectArea("SFG")     // verificando as excecoes fiscais
dbSetOrder(3)

cImp := aInfo[1]

SB1->(DbSeek(xFilial("SB1")+MaFisRet(nItem,"IT_PRODUTO")))

xRet := 0
cGrp := Alltrim(SB1->B1_GRTRIB)

If dbSeek(xFilial("SFG")+cImp)
   While !Eof() .And. SFG->FG_IMPOSTO == cImp .And. !lAliq .And. SFG->FG_FILIAL == xFilial("SFG") 
         cAux := Alltrim(SFG->FG_GRUPO)
         If cAux != ""
            lAliq := (cAux==cGrp)
         EndIf
         If lAliq
            If !( lIsento := (SFG->FG_TIPO=="1") )
               nAliq := SFG->FG_ALIQ
            EndIf
         EndIf
         dbSkip()
   Enddo
EndIf

nVlFicto	:=	SB1->B1_VLFICTO

If !lIsento
	If cCalculo == "B"
  		If nVlFicto > 0
        	nBase := MaFisRet(nItem,"IT_QUANT") * nVlFicto
        Else
       		nBase := MaFisRet(nItem,"IT_VALMERC") + MaFisRet(nItem,"IT_FRETE") + MaFisRet(nItem,"IT_DESPESA")+MaFisRet(nItem,"IT_SEGURO")
            //Tira os descontos se for pelo liquido
   	        nOrdSFC := (SFC->(IndexOrd()))
       	    nRegSFC := (SFC->(Recno()))
            SFC->(DbSetOrder(2))
   	        If (SFC->(DbSeek(xFilial("SFC")+MaFisRet(nItem,"IT_TES") + cImp)))
       	    	If SFC->FC_LIQUIDO == "1"
           	    	nBase -= If(SFC->FC_CALCULO=="2",MaFisRet(nItem,"NF_DESCONTO"),MaFisRet(nItem,"IT_DESCONTO"))
                EndIf   
   	        EndIf
       	    SFC->(DbSetOrder(nOrdSFC))
            SFC->(DbGoto(nRegSFC))
    	EndIf
	EndIf
EndIf

Do Case
	Case cCalculo == "B"
    	xRet := nBase
	Case cCalculo == "A"
    	xRet := nALiq
 	Case cCalculo == "V"
    	nBase := MaFisRet(nItem,"IT_BASEIV"+aInfo[2])
        nAliq := MaFisRet(nItem,"IT_ALIQIV"+aInfo[2])
        xRet  := (nAliq * nBase)/100
EndCase

RestArea(aArea)

Return(xRet)