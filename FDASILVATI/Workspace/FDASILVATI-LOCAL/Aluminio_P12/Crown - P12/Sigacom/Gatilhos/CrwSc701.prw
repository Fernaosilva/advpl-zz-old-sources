#include "rwmake.ch"

User Function Crwsc701()

SetPrvt("CCRWALIAS,NCRWORDER,NCRWRECNO,NCRWORDERC7,NCRWRECNOC7,NCRWORDERC1")
SetPrvt("NCRWRECNOC1,NCRWCONT,NCRWNUMSC,NCRWITEMSC,NCRWDATPRF,CNUMSC")
SetPrvt("CITEMSC,DDATPRF,DCRWRET,")

/*/
    ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
    ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
    ±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
    ±±³PROGRAMA  ³ CRWSC701 ³ A.Marion (Paiom)    ³ Data ³ 01/12/99 ³±±
    ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
    ±±³Descri‡Æo ³ Disparado pelo gatilho no campo C7_DATPRF seq.001³±±
    ±±³          ³ Valida a data de entrega do Pedido de compra com ³±±
    ±±³          ³ a data de entrega da SC (C1_DATPRF).             ³±±
    ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
    ±±³ Uso      ³ Compras                                          ³±±
    ±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
    ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
    ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
/*
Alteracao: Na validacao da data do pedido de compra com a solicitacao de compra foi
           incluido mais um teste (!l120Auto) para nao dar essa mensagem quando for
           rotina automatica pois, nesse processo, nao havera PC e SC.
Analista:  Joaquim Novaes - Microsiga/Campinas
Data:      08/08/03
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

For nCRWCont := 1 to Len(aHeader)

    If AllTrim(aHeader[nCRWCont][2]) == "C7_NUMSC"
       nCRWNumSC := nCRWCont
    Endif

    If AllTrim(aHeader[nCRWCont][2]) == "C7_ITEMSC"
       nCRWItemSC := nCRWCont
    Endif

    If AllTrim(aHeader[nCRWCont][2]) == "C7_DATPRF"
       nCRWDatPrf := nCRWCont
    Endif

Next

cNumSC  := aCols[n,nCRWNumSC]
cItemSC := aCols[n,nCRWItemSC]
dDatPrf := aCols[n,nCRWDatPrf]

dCRWRet := dDatPrf

DbSelectArea("SC1")
DbSetOrder(1)
DbSeek(xFilial("SC1") + cNumSC + cItemSC)

If dDatPrf > SC1->C1_DATPRF .AND. !l120auto //!l120Auto incluido por Joaquim - Microsiga em 08/08/03
   Alert("Dt. Entrega do PC e MAIOR que a Dt. Entrega da SC.")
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

Return(dCRWRet)