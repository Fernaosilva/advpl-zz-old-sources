#include "rwmake.ch"

User Function Crwsc706()

SetPrvt("CCRWALIAS,NCRWORDER,NCRWRECNO,NCRWORDERC7,NCRWRECNOC7,NCRWCONT")
SetPrvt("NCRWPRODUTO,NCRWCC,NCRWPRECO,CPRODUTO,CCC,NPRECO")
SetPrvt("NCRWRET,CCRWMV,CCRWMV2,")

/*/
    ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
    ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
    ±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
    ±±³PROGRAMA  ³ CRWSC706 ³ A.Marion (Paiom)    ³ Data ³ 29/12/00 ³±±
    ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
    ±±³Descri‡Æo ³ Disparado pelo gatilho no campo C7_PRECO         ³±±
    ±±³          ³ Valida Centro de Custo por produto.              ³±±
    ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
    ±±³ Uso      ³ Compras                                          ³±±
    ±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
    ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
    ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

cCRWAlias := Alias()
nCRWOrder := IndexOrd()
nCRWRecno := Recno()

DbSelectArea("SC7")
nCRWOrderC7 := IndexOrd()
nCRWRecnoC7 := Recno()

For nCRWCont := 1 to Len(aHeader)

    If AllTrim(aHeader[nCRWCont][2]) == "C7_PRODUTO"
       nCRWProduto := nCRWCont
    Endif
    If AllTrim(aHeader[nCRWCont][2]) == "C7_CC"
       nCRWCC := nCRWCont
    Endif
    If AllTrim(aHeader[nCRWCont][2]) == "C7_PRECO"
       nCRWPreco := nCRWCont
    Endif

Next

cProduto := aCols[n,nCRWProduto]
cCC      := aCols[n,nCRWCC]
nPreco   := aCols[n,nCRWPreco]
nCRWRet  := nPreco

If SubStr(cProduto,1,2) $ "51/52/91"

   cCRWMv  := "MV_CRWCC" + SubStr(cProduto,1,2)
   cCRWMv2 := GetMv(cCRWMv)

   If SubStr(cCC,1,1) <> ALLTRIM(SX6->X6_CONTEUD)
      Alert("Centro de Custo invalido. Favor verificar.")
      nCRWRet := 0
   Endif

Endif

DbSelectArea("SC7")
DbSetOrder(nCRWOrderC7)
DbGoTo(nCRWRecnoC7)

DbSelectArea(cCRWAlias)
DbSetOrder(nCRWOrder)
DbGoTo(nCRWRecno)

Return(nCRWRet)