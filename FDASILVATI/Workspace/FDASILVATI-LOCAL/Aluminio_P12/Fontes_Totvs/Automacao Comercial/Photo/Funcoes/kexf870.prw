#INCLUDE "RWMAKE.CH"
#INCLUDE "KEXF870.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MT100LOK  ºAutor  ³Marcos Farineli     º Data ³  11/08/00   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Ponto de entrada no MATA100 - traz as quantidades originais º±±
±±º          ³dos pedidos de compra para a variavel D1_QTDPC no Acols     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico KODAK EXPRESS                                   º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function KEXF870(lRet)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Checa existencia do ponto de entrada de customizacoes (compatibilizacao com o ERP)			³
//³ caso esse ponto exista em algum cliente com ERP, sera necessario renomear o ponto usado	³
//³ no erp para K + ponto padrao. Assim, ele sera executado apos as rotinas do KRMS.			³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local lKMT100TOK := ExistBlock("KMT100TOK")
Local nProduto,nPedido,nQuant,nQtdPC,nItemPC,nI,nK,aArea
Local lRetorno  := IIf(cPaisLoc == "BRA",lRet,.T.)
Public lAvisado

aArea := GetArea()

//If lKEXA350 == Nil
//	Public lKEXA350 := .F.
//ElseIf lKEXA350 .and. Alltrim(FunName()) # "MATA103"
//	lKEXA350 := .F.
//EndIf
//If lCanc350 == Nil .or. lCanc350 == .F.
//	lCanc350 := .T.
//EndIf	

If Alltrim(FunName()) == "MATA100" .or. Alltrim(FunName()) == "MATA103"
	
	If lAvisado == Nil
		Public lAvisado := .F.
	EndIf
	
	If !lAvisado
	
		nQtdPC  := ASCAN(aHeader,{|x| Alltrim(x[2]) == "D1_QTDPC"})
		nQuant  := ASCAN(aHeader,{|x| Alltrim(x[2]) == "D1_QUANT"})
		nPedido := ASCAN(aHeader,{|x| Alltrim(x[2]) == "D1_PEDIDO"})
		nItemPc := ASCAN(aHeader,{|x| Alltrim(x[2]) == "D1_ITEMPC"})
		nProduto:= ASCAN(aHeader,{|x| Alltrim(x[2]) == "D1_COD"})

		DbSelectArea("SC7")
		DbSetOrder(4)
		For nI := 1 to Len(aCols)
			If (!Empty(aCols[nI,nProduto]) .and. !Empty(aCols[nI,nPedido]).and. aCols[nI,Len(aHeader)+1]==.F.)
				If DbSeek(xFilial("SD1")+aCols[nI,nProduto]+aCols[nI,nPedido])
					aCols[nI,nQtdPC] := SC7->C7_QUANT
				EndIf
			EndIf
		Next nI
		
		For nK := 1 to Len(aCols)
			If (!Empty(aCols[nK,nProduto]) .and. !Empty(aCols[nK,nPedido]).and. aCols[nK,Len(aHeader)+1]==.F.)
				If aCols[nK,nQtdPC] # aCols[nK,nQuant]
					MsgBox(STR001,STR002,"INFO")
				EndIf
			EndIf
		Next nK
	
		lAvisado := .T.
		
	EndIf
EndIf

RestArea(aArea)

If lKMT100TOK
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ o ponto de entrada de customizacoes de erp sera³
    //³ executado. 									   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   Return(KMT100TOK())
EndIf

Return (lRetorno)