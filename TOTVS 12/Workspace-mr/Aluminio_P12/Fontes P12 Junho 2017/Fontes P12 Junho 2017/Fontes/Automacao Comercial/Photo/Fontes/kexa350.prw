#INCLUDE "RWMAKE.CH"

Function KEXA350()

Local nPosTES,nPosPro,nPosCF,nAnt,cTES,nI,nJ,nCont,cRet,cCF,cEst,aArea,lOk,cOper
Public lKEXA350,lCanc350,aNum350

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKEXA350   บAutor  ณMarcos Farineli     บ Data ณ  29/08/00   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Seleciona TES de para todos os produtos do aCols, de acordoบฑฑ
ฑฑบ          ณ com o pergunte e a rotina rodando no  momento              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico KODAK EXPRESS                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณGuardando posicoes de interesse na selecao do TESณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aArea := GetArea()

If (aNum350 == Nil .and. Alltrim(FunName()) # "LOJA010")
	aNUm350 := {}
   AADD(aNum350,"")
   AADD(aNum350,"")
EndIf	

If Alltrim(FunName()) == "LOJA010"      // Venda Balcao
	nPosTES  := Ascan(aHeader,{|x| Alltrim(x[2]) == "L2_TES"})
	nPosPro  := Ascan(aHeader,{|x| Alltrim(x[2]) == "L2_PRODUTO"})
	nPosCF   := Ascan(aHeader,{|x| Alltrim(x[2]) == "L2_CF"})
	cRet     := (aCols[n,nPosPro])
	cOper    := "S"
EndIf
If Alltrim(FunName()) == "LOJA920"      // Saida de Materiais
	nPosTES  := Ascan(aHeader,{|x| Alltrim(x[2]) == "D2_TES"})
	nPosPro  := Ascan(aHeader,{|x| Alltrim(x[2]) == "D2_COD"})
	nPosCF   := Ascan(aHeader,{|x| Alltrim(x[2]) == "D2_CF"})
	cRet     := (aCols[n,nPosPro])
	cOper    := "S"
EndIf                          // Recebimento de Materiais (5.07 e 5.08)
If (Alltrim(FunName()) == "MATA100" .or. Alltrim(FunName()) == "MATA103")
	nPosTES  := Ascan(aHeader,{|x| Alltrim(x[2]) == "D1_TES"})
	nPosPro  := Ascan(aHeader,{|x| Alltrim(x[2]) == "D1_COD"})
	nPosCF   := Ascan(aHeader,{|x| Alltrim(x[2]) == "D1_CF"})
	cRet     := (aCols[n,nPosPro])
	cOper    := "E"
EndIf

If Alltrim(FunName()) # "LOJA010" .and. Alltrim(FunName()) # "LOJA020" .and. Alltrim(FunName()) # "LOJA016" .and. Alltrim(FunName()) # "MATA103";
	.and. Alltrim(FunName())#"LOJA920"
    // Verificando uma nova sessao 
	If cNFiscal # (aNum350[1]) .or. Alltrim(FunName())#(aNum350[2])
		lKEXA350 := .F.
	Else
		If (lCanc350 == .F. .and. lKEXA350)
			lKEXA350 := .F.
		EndIf			
	EndIf
EndIf		
	
nCont    := 0
nAnt     := n               // Guardando a posicao do aCols presente

If lKEXA350 == Nil       // Caso nao exista o flag, inicializa como <.F.>
	Public lKEXA350 := .F.
EndIf
If lCanc350 == Nil
	Public lCanc350 := .T.
EndIf	
If (lKEXA350 .and. lCanc350)
	lKEXA350 := .F.
EndIf

If !lKEXA350 .or. (lCanc350 .and. lKEXA350)   // Caso ainda nao tenha sido executada ou tenha sido cancelada
	For nI:=1 to Len(aCols)
		If aCols[nI,len(aHeader)+1] == .F.
			nCont++
			If nI != Len(aCols)
				nAnt := nI
			EndIf
		EndIf
	Next nI
	
	If (len(aCols) == 1 .and. nCont == 1)  .or. (len(aCols)> 1 .and. nCont==1) .or. (n == nAnt .and. Empty(aCols[n,nPosTES]));
		.or. (Len(aCols) > 1 .and.!lKEXA350)
		If !lKEXA350
			lOk := .F.
			While !lOk
				Pergunte("KEX350")
				If Alltrim(FunName()) == "MATA103"
					lKEXA350 := .T.
				EndIf
				lOk := MaAvalTES(cOper,mv_par01)
			End				
		Else
			Pergunte("KEX350",.F.)
		EndIf
		aCols[n,nPosTES]:= mv_par01
		DbSelectArea("SF4")
		DbSetOrder(1)
		DbSeek(xFilial()+mv_par01)
		aCols[n,nPosCF] := SF4->F4_CF		
		
		If Alltrim(FunName()) == "MATA100"
			A100_INICF(mv_par01)
		ElseIf Alltrim(FunName()) == "LOJA010"
			LJ010TES(mv_par01)
		ElseIf Alltrim(FunName()) == "LOJA920"
			MaAvalTes("S",mv_par01)
		ElseIf Alltrim(FunName()) == "MATA103"
			MaAvalTes("E",mv_par01)			
		EndIf
		
		For nJ := 1 to Len(aCols)
			aCols[nJ,nPosTES] := mv_par01
			aCols[nJ,nPosCF]  := SF4->F4_CF
			If Alltrim(FunName()) == "MATA103"
				MaColsToFis(aHeader,aCols,nJ,"MT100",.F.)
				MaFisRecal("IT_VALMERC",nJ)
				MaFisToCols(aHeader,aCols,nJ,"MT100")
			EndIf							
		Next nJ	

	ElseIf len(aCols)> 1 .and. nCont>1
		For nJ := 1 to Len(aCols)
			aCols[nJ,nPosTES] := aCols[nAnt,nPosTES]
			aCols[nJ,nPosCF]  := aCols[nAnt,nPosCF]
			If Alltrim(FunName()) == "MATA103"
				MaColsToFis(aHeader,aCols,nJ,"MT100",.F.)
				MaFisRecal("IT_VALMERC",nJ)
				MaFisToCols(aHeader,aCols,nJ,"MT100")
			EndIf				
		Next nJ
	EndIf
	
	If (Alltrim(FunName()) # "LOJA010" .and. Alltrim(FunName()) # "LOJA020" .and. Alltrim(FunName()) # "LOJA016")
		aNum350[1] := cNFiscal
		aNum350[2]  := Alltrim(FunName())
   EndIf

   lKEXA350 	:= .T.
	lCanc350 	:= .F.
		
EndIf // lKEXA350

If Alltrim(FunName()) == "MATA103
	MaColsToFis(aHeader,aCols,n,"MT100",.F.)
	MaFisRecal("IT_VALMERC",n)
	MaFisToCols(aHeader,aCols,n,"MT100")
EndIf

RestArea(aArea)

Return(cRet)