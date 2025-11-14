/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³sm4IVE    ³ Autor ³ Julio Cesar           ³ Data ³ 22/02/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Calculo do IVA - Exportacao                                 ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ sm4IVE(ExpC1,ExpN1,ExpA1)			                      ³±±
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
FUNCTION SM4IVE(cCalculo,nItem,aInfo)

Local xRet
Local cImp
Local cAux
Local nI
Local nOrdSFC
Local nRegSFC
Local nBase := 0
Local nAliq := 0
Local lAliq := .F.
Local lIsento := .F.
Local aArea    := GetArea()
Local aImpRef  := {}
Local aImpVal  := {}

dbSelectArea("SFG")     // verificando as excecoes fiscais
dbSetOrder(3)

cImp:=aInfo[1]

SB1->(DbSeek(xFilial("SB1")+MaFisRet(nItem,"IT_PRODUTO")))

xRet:=0
cGrp:=Alltrim(SB1->B1_CODGRP)

if dbseek(xFilial("SFG")+cImp)
	while SFG->FG_FILIAL == xFilial("SFG") .And. FG_IMPOSTO == cImp .and. !lAliq
		cAux:=Alltrim(FG_GRUPO)
		if cAux!=""
			lAliq:=(cAux==cGrp)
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
    If cCalculo=="A"
	   If !lAliq
		  DbSelectarea("SFB")    // busca a aliquota padrao
		  If dbseek(xFilial("SFB")+cImp)
			  nAliq:=SFB->FB_ALIQ
		  Endif
	   Endif
    EndIf
	If cCalculo=="B"
		nBase:=MaFisRet(nItem,"IT_VALMERC")+MaFisRet(nItem,"IT_FRETE")+MaFisRet(nItem,"IT_DESPESA")+MaFisRet(nItem,"IT_SEGURO")
		//Tira os descontos se for pelo liquido
		nOrdSFC:=(SFC->(IndexOrd()))
		nRegSFC:=(SFC->(Recno()))
		SFC->(DbSetOrder(2))
		If (SFC->(DbSeek(xFilial("SFC")+MaFisRet(nItem,"IT_TES")+cImp)))
		    cImpIncid  := Alltrim(SFC->FC_INCIMP)		
			If SFC->FC_LIQUIDO=="1"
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
Endif

Do Case
	Case cCalculo=="B"
		xRet:=nBase
	Case cCalculo=="A"
		xRet:=nAliq
	Case cCalculo=="V"
		nBase:=MaFisRet(nItem,"IT_BASEIV"+aInfo[2])
		nAliq:=MaFisRet(nItem,"IT_ALIQIV"+aInfo[2])
		xRet:=(nAliq * nBase)/100
EndCase

RestArea(aArea)

Return(xRet)