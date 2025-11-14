/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ SM4SUN	³ Autor ³ MARCELLO GABRIEL     ³ Data ³ 08.08.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Calculo de imposto sobre venda de bens ou servicos sultuosos³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Generico                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
FUNCTION SM4SUN(cCalculo,nItem,aInfo)
Local lAliq  :=  .F.
Local lIsento  :=  .F.
Local cImp
Local cAux
Local cDbf  :=  Alias()   
Local cImpIncid
Local nOrdSFC
Local nRegSFC
Local nBase  :=  0
Local nAliq  :=  0
Local nOrd  :=  IndexOrd()
Local nI   
Local xRet
Local aImpRef := {}
Local aImpVal := {}

dbSelectArea("SFG")     // verificando as excecoes fiscais
dbSetOrder(3)

cImp:=aInfo[1]
SB1->(DbSeek(xFilial("SB1")+MaFisRet(nItem,"IT_PRODUTO")))
xRet  :=  0
cImpIncid  :=  ""
cGrp  :=  Alltrim(SB1->B1_CODGRP)

If Dbseek(xFilial("SFG")+cImp)
	While FG_IMPOSTO == cImp .And. !lAliq .And. FG_FILIAL == xFilial("SFG")
		cAux  :=  Alltrim(FG_GRUPO)
		If cAux != ""
			lAliq := (cAux==cGrp)
		Endif
		cAux  :=  Alltrim(FG_ATIVIDA)
		If cAux!=""
			lAliq:=(cAux==Alltrim(SA1->A1_ATIVIDA))
		Endif
		If lAliq
			If !(lIsento := (FG_TIPO=="1"))
				nAliq := FG_ALIQ
			Endif
		Endif
		Dbskip()
	Enddo
Endif
If !lIsento
	If !lAliq .And. cCalculo=="A"
		Dbselectarea("SFB")    // busca a aliquota padrao
		If dbseek(xFilial("SFB")+cImp)
			nAliq := SFB->FB_ALIQ
		Endif
	Endif
	If cCalculo=="B"
	   nBase:=MaFisRet(nItem,"IT_VALMERC")+MaFisRet(nItem,"IT_FRETE")+MaFisRet(nItem,"IT_DESPESA")+MaFisRet(nItem,"IT_SEGURO")
	   //Tira os descontos se for pelo liquido
	   nOrdSFC := (SFC->(IndexOrd()))
	   nRegSFC := (SFC->(Recno()))
	   SFC->(DbSetOrder(2))
	   If (SFC->(DbSeek(xFilial("SFC")+MaFisRet(nItem,"IT_TES")+cImp)))
	      cImpIncid := Alltrim(SFC->FC_INCIMP)
		  If SFC->FC_LIQUIDO == "1"
			 nBase-=If(SFC->FC_CALCULO=="2",MaFisRet(nItem,"NF_DESCONTO"),MaFisRet(nItem,"IT_DESCONTO"))
	      Endif
	   Endif
	   SFC->(DbSetOrder(nOrdSFC))
	   SFC->(DbGoto(nRegSFC))
       //+---------------------------------------------------------------+
	   //¦ Soma a Base de Cálculo os Impostos Incidentes                 ¦
	   //+---------------------------------------------------------------+
	   If !Empty(cImpIncid)
	      aImpRef := MaFisRet(nItem,"IT_DESCIV")
		  aImpVal := MaFisRet(nItem,"IT_VALIMP")
		  For nI:=1 to Len(aImpRef)
		     If !Empty(aImpRef[nI])
			    If Trim(aImpRef[nI][1])$cImpIncid
				   nBase+=aImpVal[nI]
				Endif
			 Endif
		  Next
	   Endif
	Endif
Endif
Do Case
   Case cCalculo=="B"
      xRet  :=  nBase
   Case cCalculo=="A"
      xRet  :=  nAliq
   Case cCalculo=="V"
      nBase  := MaFisRet(nItem,"IT_BASEIV"+aInfo[2])
      nAliq  := MaFisRet(nItem,"IT_ALIQIV"+aInfo[2])
	  xRet   := (nAliq * nBase)/100
EndCase
dbSelectarea(cDbf)
dbSetOrder(nOrd)
Return(xRet)