#include "rwmake.ch"

User Function Crwsc702()

SetPrvt("CCRWALIAS,NCRWORDER,NCRWRECNO,NCRWORDERC7,NCRWRECNOC7,NCRWORDERC1")
SetPrvt("NCRWRECNOC1,NCRWRET,NCRWCONT,NCRWNUMSC,NCRWITEMSC,NCRWPRECO")
SetPrvt("NCRWTOTAL,NCRWPRODUTO,NCRWVLUS,NCRWNUMCOT,CNUMSC,CITEMSC")
SetPrvt("CPRODUTO,NVLUS,CNUMCOT,ACOLS,")

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA  ³ CRWSC702 ³ A.Marion (Paiom)    ³ Data ³ 01/12/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡Æo ³ Disparado pelo gatilho no campo C7_PRECO seq.001 ³±±
±±³          ³ Verifica se existe SC e se a mesma esta liberada.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Compras                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
/*
Alteracao: Na validacao do preco unitario e valor em dolar foi
incluido mais um teste (!l120Auto) para nao dar essa mensagem quando for
rotina automatica pois, nesse processo, nao havera PC e SC.
Analista:  Joaquim Novaes - Microsiga/Campinas
Data:      25/08/03
*/
cCRWAlias := Alias()
nCRWOrder := IndexOrd()
nCRWRecno := Recno()

DbSelectArea("SC7")
nCRWOrderC7 := IndexOrd()
nCRWRecnoC7 := Recno()

DbSelectArea("SC1")
nCRWOrderC1 := IndexOrd()
nCRWRecnoC1 := Recno()

nCRWRet := 0

For nCRWCont := 1 to Len(aHeader)
	
	If AllTrim(aHeader[nCRWCont][2]) == "C7_NUMSC"
		nCRWNumSC := nCRWCont
	Endif
	
	If AllTrim(aHeader[nCRWCont][2]) == "C7_ITEMSC"
		nCRWItemSC := nCRWCont
	Endif
	
	If AllTrim(aHeader[nCRWCont][2]) == "C7_PRECO"
		nCRWPreco := nCRWCont
	Endif
	
	If AllTrim(aHeader[nCRWCont][2]) == "C7_TOTAL"
		nCRWTotal := nCRWCont
	Endif
	
	If AllTrim(aHeader[nCRWCont][2]) == "C7_PRODUTO"
		nCRWProduto := nCRWCont
	Endif
	
	If AllTrim(aHeader[nCRWCont][2]) == "C7_CRWVLUS"
		nCRWVlus := nCRWCont
	Endif
	
	If AllTrim(aHeader[nCRWCont][2]) == "C7_NUMCOT"
		nCRWNumCot := nCRWCont
	Endif
	
Next

cNumSC   := aCols[n,nCRWNumSC]
cItemSC  := aCols[n,nCRWItemSC]
cProduto := aCols[n,nCRWProduto]
nVlus    := aCols[n,nCRWVlus]
cNumCot  := aCols[n,nCRWNumCot]

// Trata pedido de compra Frete
If Substr(cProduto,1,4) <> "9000"  .AND. !l120auto //!l120Auto incluido por Joaquim - Microsiga em 08/08/03
	
	If Empty(cNumSC)
		
		Alert("PC sem SC. Favor selecionar a SC.")
		nCRWRet := 0
		aCols[n,nCRWTotal] := 0
		
	Else
		
		DbSelectArea("SC1")
		DbSetOrder(1)
		If DbSeek(xFilial("SC1")+cNumSC+cItemSC)
			
			If SC1->C1_LIBERAD <> "S"
			//If SC1->C1_APROV <> "L" //MIGRACAO 8.11
				Alert("SC nao liberada. Favor verificar.")
				nCRWRet := 0
				aCols[n,nCRWTotal] := 0
			Else
				If SC1->C1_CRWCOTL == "S"
					/*             If Empty(cNumCot)
					Alert("Pedido sem cotacao. Esta SC necessita de liberacao de cotacao. Favor verificar.")
					nCRWRet := 0
					aCols[n,nCRWTotal] := 0
				Else  */
					If ALLTRIM(SX7->X7_CAMPO) == "C7_PRECO"
						nCRWRet := aCols[n,nCRWPreco]
					ElseIf ALLTRIM(SX7->X7_CAMPO) == "C7_CRWVLUS"
						nCRWRet := nVlus
					Endif
				Else
					If ALLTRIM(SX7->X7_CAMPO) == "C7_PRECO"
						nCRWRet := aCols[n,nCRWPreco]
					ElseIf ALLTRIM(SX7->X7_CAMPO) == "C7_CRWVLUS"
						nCRWRet := nVlus
					Endif
				Endif
			Endif
			
		Else
			
			Alert("SC nao encontrada. Favor verificar.")
			nCRWRet := 0
			aCols[n,nCRWTotal] := 0
			
		Endif
		
	Endif
	
Else
	
	If ALLTRIM(SX7->X7_CAMPO) == "C7_PRECO"
		nCRWRet := aCols[n,nCRWPreco]
	ElseIf ALLTRIM(SX7->X7_CAMPO) == "C7_CRWVLUS"
		nCRWRet := nVlus
	Endif
	
Endif

DbSelectArea("SC7")
DbSetOrder(nCRWOrderC7)
DbGoTo(nCRWRecnoC7)

DbSelectArea("SC1")
DbSetOrder(nCRWOrderC1)
DbGoTo(nCRWRecnoC1)

DbSelectArea(cCRWAlias)
DbSetOrder(nCRWOrder)
DbGoTo(nCRWRecno)

Return(nCRWRet)
