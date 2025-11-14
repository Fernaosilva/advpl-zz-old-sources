#include "rwmake.ch"

User Function CRWSD101()

SetPrvt("CCRWALIAS,NCRWORDER,NCRWRECNO,NCRWORDERC7,NCRWRECNOC7,NCRWORDERB1")
SetPrvt("NCRWRECNOB1,NCRWORDERD1,NCRWRECNOD1,CCRWRET,NCRWCONT,NCRWPEDIDO")
SetPrvt("NCRWITEMPC,NCRWCOD,CPEDIDO,CITEMPC,CCOD,")

/*/
    ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
    ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
    ±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
    ±±³PROGRAMA  ³ CRWSD101 ³ A.Marion (Paiom)    ³ Data ³ 29/11/99 ³±±
    ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
    ±±³Descri‡Æo ³ Disparado pelo gatilho no campo D1_COD seq. 002  ³±±
    ±±³          ³ Atualiza o campo D1_CDESCRI                      ³±±
    ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
    ±±³ Uso      ³ Compras                                          ³±±
    ±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
	±±³	Ewerton    ³03/07/02³      ³ Conversão para AP6.		    ³±±
    ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
    ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
cCRWAlias := Alias()
nCRWOrder := IndexOrd()
nCRWRecno := Recno()

DbSelectArea("SC7")
nCRWOrderC7 := IndexOrd()
nCRWRecnoC7 := Recno()

DbSelectArea("SB1")
nCRWOrderB1 := IndexOrd()
nCRWRecnoB1 := Recno()

DbSelectArea("SD1")
nCRWOrderD1 := IndexOrd()
nCRWRecnoD1 := Recno()

cCRWRet := ""

For nCRWCont := 1 to Len(aHeader)

    If AllTrim(aHeader[nCRWCont][2]) == "D1_PEDIDO"
       nCRWPedido := nCRWCont
    Endif

    If AllTrim(aHeader[nCRWCont][2]) == "D1_ITEMPC"
       nCRWItemPC := nCRWCont
    Endif

    If AllTrim(aHeader[nCRWCont][2]) == "D1_COD"
       nCRWCod := nCRWCont
    Endif

Next

cPedido := aCols[n,nCRWPedido]
cItemPC := aCols[n,nCRWItemPC]
cCod    := aCols[n,nCRWCod]

If Empty(cPedido)

   DbSelectArea("SB1")
   DbSetOrder(1)
   DbSeek(xFilial("SB1") + cCOD)
   cCRWRet := SB1->B1_DESC

Else
   
   DbSelectArea("SC7")
   DbSetOrder(1)
   DbSeek(xFilial("SC7") + cPedido + cItemPC)
   cCRWRet := SC7->C7_DESCRI        

Endif

DbSelectArea("SB1")
DbSetOrder(nCRWOrderB1)
DbGoTo(nCRWRecnoB1)

DbSelectArea("SC7")
DbSetOrder(nCRWOrderC7)
DbGoTo(nCRWRecnoC7)

DbSelectArea("SD1")
DbSetOrder(nCRWOrderD1)
DbGoTo(nCRWRecnoD1)

DbSelectArea(cCRWAlias)
DbSetOrder(nCRWOrder)
DbGoTo(nCRWRecno)

Return(cCRWRet)       