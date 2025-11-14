/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³¦¦Funçào    ³SM2SUNI   ³ Autor ³ JULIO CESAR            ³ Data ³ 21/10/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³¦¦Descriçào ³ Programa que Calcula o Suntuario Incluido (Mexico)          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		   ³ Generico                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR    ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³                ³        ³      ³                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

*/
Function SM2SUNI(cCalculo,nItem,aInfo)

Local aArea   := GetArea()
Local lImpDep :=.F.
Local lCalcLiq:=.F.
Local lIsento := .F.
Local lAliq   := .F.
Local cAux    
Local cImp    := ""
Local cTes    := ""
Local cGrp    := ""
Local nBase   := 0
Local nAliq   := 0
Local nAliqAux:= 0
Local nOrdSFC
Local nRegSFC
Local xRet    := 0
Private cFilSFG := ""
Private cFilSFC := ""

dbSelectArea("SFG")     
dbSetOrder(3)

cImp  := aInfo[1]
SB1->(DbSeek(xFilial("SB1")+MaFisRet(nItem,"IT_PRODUTO")))
cTes  := MaFisRet(nItem,"IT_TES")

cGrp  := Alltrim(SB1->B1_CODGRP)

If DbSeek(xFilial("SFG")+cFil+cImp)
	cFilSFG := xFilial("SFG")
	While SFG->FG_FILIAL == cFilSFG .And. FG_IMPOSTO == cImp .And. !lAliq
		cAux  := Alltrim(FG_GRUPO)
		If cAux!=""
			lAliq  := (cAux==cGrp)
		Endif
		cAux:=Alltrim(FG_ATIVIDA)
		If cAux!=""
			lAliq := (cAux==Alltrim(SA1->A1_ATIVIDA))
		Endif
		If lAliq
			If !(lIsento:=(FG_TIPO=="1"))
				nAliq:=FG_ALIQ
			Endif
		Endif
		dbskip()
	Enddo
Endif

If !lIsento
	If !lAliq
		DbSelectArea("SFB")    // busca a aliquota padrao
		If DbSeek(xFilial("SFB")+cImp)
			nAliq := SFB->FB_ALIQ
		EndIf
	EndIf
	nBase := MaFisRet(nItem,"IT_VALMERC")+MaFisRet(nItem,"IT_FRETE")+MaFisRet(nItem,"IT_DESPESA")+MaFisRet(nItem,"IT_SEGURO")
Endif

//Verifica se eh um imposto "dependente" de outro, pois caso seja eh necessario
//acertar o valor da base para que os impostos da amarracao possuam a mesma
//base de calculo.
If cImp $ GetMV("MV_IMPSDEP",,"")
	nOrdSFC:=(SFC->(IndexOrd()))
	nRegSFC:=(SFC->(Recno()))
	SFC->(DbSetOrder(2))
	If (SFC->(DbSeek(xFilial("SFC")+cTes)))
		cFilSFC := xFilial("SFC")
		While SFC->FC_FILIAL == cFilSFC .And. !Eof() .And. cTes == SFC->FC_TES
			If (SFC->FC_IMPOSTO <> cImp) .And. (SFC->FC_IMPOSTO $ GetMV("MV_IMPSDEP",,"")) .And.;
			   (SFC->FC_INCNOTA == "3") 
				lImpDep := .T.
				dbSelectArea("SFB")    // busca a aliquota padrao
   				dbSetOrder(1)
				If dbSeek(xFilial("SFB")+SFC->FC_IMPOSTO)
					nAliqAux += SFB->FB_ALIQ
				Endif	   
			ElseIf (SFC->FC_IMPOSTO == cImp)
				lCalcLiq := .T.
				If SFC->FC_LIQUIDO=="1"
					nBase -= If(SFC->FC_CALCULO=="2",MaFisRet(nItem,"NF_DESCONTO"),MaFisRet(nItem,"IT_DESCONTO"))
				EndIf
			EndIf
			SFC->(dbSkip())
		End
	EndIf                     
	SFC->(DbSetOrder(nOrdSFC))
	SFC->(DbGoto(nRegSFC))
            
	If lImpDep
		nAliqAux += nAliq
    	nBase    := Round(nBase /(1+(nAliqAux/100)),2)		
  	EndIf
EndIf

//Caso seja um imposto "dependente" o tratamento de desconto ja foi realizado.
If !lCalcLiq
   nOrdSFC:=(SFC->(IndexOrd()))
   nRegSFC:=(SFC->(Recno()))

   SFC->(DbSetOrder(2))
   If (SFC->(DbSeek(xFilial("SFC")+cTes+cImp)))
      If SFC->FC_LIQUIDO=="1"
		 nBase-=If(SFC->FC_CALCULO=="2",MaFisRet(nItem,"NF_DESCONTO"),MaFisRet(nItem,"IT_DESCONTO"))
      Endif
   Endif
   SFC->(DbSetOrder(nOrdSFC))
   SFC->(DbGoto(nRegSFC))
EndIf

//Caso seja um imposto "dependente" a forma de calculo eh diferente, nao sendo
//feita pela diferenca...
If !lImpDep
   nImp:=nBase-Round(nBase /(1+(nAliq/100)),nDecs)
   nBase-=nImp
Else
   nImp:=Round(nBase * (nAliq/100),nDecs)	
EndIf
	
Do Case
   Case cCalculo=="B"
      xRet:=nBase
   Case cCalculo=="A"
      xRet:=nAliq
   Case cCalculo=="V"
      xRet:=nImp
EndCase

RestArea( aArea )

Return( xRet )
