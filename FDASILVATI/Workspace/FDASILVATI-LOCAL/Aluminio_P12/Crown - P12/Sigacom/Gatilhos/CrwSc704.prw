#include "rwmake.ch"

User Function CRWSC704()        

SetPrvt("CCRWALIAS,CCRWORDER,CCRWRECNO,NCRWORDERC7,NCRWRECNOC7,NCRWRET")
SetPrvt("NCRWCONT,NCRWVLUS,NCRWCOTA,NVLUS,NCOTA,")

/*/
 ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
 ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
 ±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
 ±±³ExecBlock ³ CRWSC704 ³ A. Marion (Paiom)       ³ Data   ³ 29/05/2000 ³±±
 ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
 ±±³Descri‡…o ³ ExecBlock disparado pelo gatilho no C7_CRWVLUS.          ³±±
 ±±³          ³ Utilizado para atualizar campo C7_PRECO quando PC em US$.³±±
 ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
 ±±³Uso       ³ Compras (Pedido de Compras)                              ³±±
 ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
 ±±³Ewerton     ³02/07/02³      ³ Conversão AP6.    			    	 ³±±
 ±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
/*/

cCRWAlias := Alias()
cCRWOrder := IndexOrd()
cCRWRecno := Recno()

DbSelectArea("SC7")
nCRWOrderC7 := IndexOrd()
nCRWRecnoC7 := Recno()

nCRWRet := 0

For nCRWCont := 1 to Len(aHeader)

    If AllTrim(aHeader[nCRWCont][2]) == "C7_CRWVLUS"
       nCRWVlUS := nCRWCont
    Endif

    If AllTrim(aHeader[nCRWCont][2]) == "C7_CRWCOTA"
       nCRWCota := nCRWCont
    Endif

Next

nVlUS  := aCols[n,nCRWVlUS]
nCota  := aCols[n,nCRWCota]

If nCota == 0
   Alert("Cotacao do Dolar invalida!!! Favor verificar.")
   nCRWRet := 0
Else
   nCRWRet := nVlUs * nCota
Endif

DbSelectArea("SC7")
DbSetOrder(nCRWOrderC7)
DbGoTo(nCRWRecnoC7)

DbSelectArea(cCRWAlias)
DbSetOrder(cCRWOrder)
DbGoTo(cCRWRecno)

Return(nCRWRet)