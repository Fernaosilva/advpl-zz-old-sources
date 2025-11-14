#include "rwmake.ch"

User Function CRWCLFIS()

SetPrvt("CCRWALIAS,NCRWORDER,NCRWRECNO,NCRWORDERC6,NCRWRECNOC6,NCRWCONT")
SetPrvt("NCRWProduto,NCRWTes,cProduto,cTes,cCRWRet")

/*/
    ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
    ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
    ±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
    ±±³PROGRAMA  ³ CRWCLFIS ³ A.Marion (Paiom)    ³ Data ³ 13/08/03 ³±±
    ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
    ±±³Descri‡Æo ³ Disparado pelo gatilho no campo C6_PRODUTO/C6_TES ±±
    ±±³          ³ Atualiza C6_CLASFIS.  ³±±
    ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
    ±±³ Uso      ³ SIGAFAT                                          ³±±
    ±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
    ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

cCRWAlias := Alias()
nCRWOrder := IndexOrd()
nCRWRecno := Recno()

DbSelectArea("SC6")
nCRWOrderC6 := IndexOrd()
nCRWRecnoC6 := Recno()

For nCRWCont := 1 to Len(aHeader)
    If AllTrim(aHeader[nCRWCont][2]) == "C6_PRODUTO"
       nCRWProduto := nCRWCont
    Endif
    If AllTrim(aHeader[nCRWCont][2]) == "C6_TES"
       nCRWTes := nCRWCont
    Endif
Next

cProduto := aCols[n,nCRWProduto]
cTes     := aCols[n,nCRWTes]

DbSelectArea("SB1")
DbSetOrder(1)
DbSeek(xFilial("SB1") + cProduto)

DbSelectArea("SF4")
DbSetOrder(1)
DbSeek(xFilial("SF4") + cTes)

cCRWRet := SubStr(SB1->B1_ORIGEM,1,1) + SubStr(SF4->F4_SITTRIB,1,2)

DbSelectArea("SC6")
DbSetOrder(nCRWOrderC6)
DbGoTo(nCRWRecnoC6)

DbSelectArea(cCRWAlias)
DbSetOrder(nCRWOrder)
DbGoTo(nCRWRecno)

Return(cCRWRet)