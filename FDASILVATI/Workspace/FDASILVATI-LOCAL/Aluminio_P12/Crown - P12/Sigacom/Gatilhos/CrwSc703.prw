#include "rwmake.ch"

User Function CRWSC703()

SetPrvt("CCRWALIAS,CCRWORDER,CCRWRECNO,NCRWORDERC1,NCRWRECNOC1,NCRWORDERC7")
SetPrvt("NCRWRECNOC7,NCRWRET,NCRWCONT,NCRWNUMSC,NCRWITEMSC,NCRWPRECO")
SetPrvt("NCRWPRODUTO,NCRWVLUS,CNUMSC,CITEMSC,NPRECO,NVLUS")
SetPrvt("CPRODUTO,CCRWSOLICIT,CCRWTXT,NCONT,")

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA  ³ CRWSC703 ³ A.Marion (Paiom)    ³ Data ³ 02/08/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡Æo ³ Disparado pelo gatilho no campo C7_PRECO seq.002 ³±±
±±³          ³ Trata Sc com varios solicitantes.                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Compras                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Ewerton     ³02/07/02³      ³ Conversão AP6.    			    ³±±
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
cCRWOrder := IndexOrd()
cCRWRecno := Recno()

DbSelectArea("SC1")
nCRWOrderC1 := IndexOrd()
nCRWRecnoC1 := Recno()

DbSelectArea("SC7")
nCRWOrderC7 := IndexOrd()
nCRWRecnoC7 := Recno()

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
	
	If AllTrim(aHeader[nCRWCont][2]) == "C7_PRODUTO"
		nCRWProduto := nCRWCont
	Endif
	
	If AllTrim(aHeader[nCRWCont][2]) == "C7_CRWVLUS"
		nCRWVlus := nCRWCont
	Endif
	
Next

cNumSC   := aCols[n,nCRWNumSC]
cItemSC  := aCols[n,nCRWItemSC]
nPreco   := aCols[n,nCRWPreco]
nVlus    := aCols[n,nCRWVlus]
cProduto := aCols[n,nCRWProduto]
                                   
// Trata pedido de compra Frete
If Substr(cProduto,1,4) <> "9000" .AND. !l120auto //!l120Auto incluido por Joaquim - Microsiga em 08/08/03
	
	DbSelectArea("SC1")
	DbSetOrder(1)
	If dbSeek(XFILIAL("SC1") + CNUMSC + CITEMSC)
		
		cCRWSolicit := SC1->C1_SOLICIT
		Verifica()
		
	Else
		
		cCRWtxt := "SC nao encontrada. Favor Verificar."
		Alert(cCRWtxt)
		nCRWRet := 0
		
	Endif
	
Else
	
	If ALLTRIM(SX7->X7_CAMPO) == "C7_PRECO"
		nCRWRet := nPreco
	ElseIf ALLTRIM(SX7->X7_CAMPO) == "C7_CRWVLUS"
		nCRWRet := nVlus
	Endif
	
Endif

DbSelectArea("SC1")
DbSetOrder(nCRWOrderC1)
DbGoTo(nCRWRecnoC1)

DbSelectArea("SC7")
DbSetOrder(nCRWOrderC7)
DbGoTo(nCRWRecnoC7)

DbSelectArea(cCRWAlias)
DbSetOrder(cCRWOrder)
DbGoTo(cCRWRecno)

Return(nCRWRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA  ³ CRWSC703 ³ A.Marion (Paiom)    ³ Data ³ 02/08/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡Æo ³ Disparado pelo gatilho no campo C7_PRECO seq.002 ³±±
±±³          ³ Trata Sc com varios solicitantes.                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Compras                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Ewerton     ³02/07/02³      ³ Conversão AP6.    			    ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Verifica()

For nCont := 1 to Len(aCols)
	
	If aCols[nCont,Len(aHeader)+1] == .F.
		
		cNumSC  := aCols[nCont,nCRWNumSC]
		cItemSC := aCols[nCont,nCRWItemSC]
		DbSelectArea("SC1")
		DbSetOrder(1)
		If dbSeek(XFILIAL("SC1") + CNUMSC + CITEMSC)
			If SC1->C1_SOLICIT <> CCRWSOLICIT
				cCRWtxt := "Nao e permitido varios Solicitantes num mesmo PC. Favor Verificar."
				Alert(cCRWtxt)
				nCRWRet := 0
				Exit
			Else
				If ALLTRIM(SX7->X7_CAMPO) == "C7_PRECO"
					nCRWRet := nPreco
				ElseIf ALLTRIM(SX7->X7_CAMPO) == "C7_CRWVLUS"
					nCRWRet := nVlus
				Endif
			Endif
		Else
			cCRWtxt := "SC nao encontrada. Favor Verificar."
			Alert(cCRWtxt)
			nCRWRet := 0
		Endif
		
	EndIf
	
Next

Return