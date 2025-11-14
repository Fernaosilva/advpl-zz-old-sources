#include "rwmake.ch"

User Function CRWSC801()

SetPrvt("CCRWALIAS,CCRWORDER,CCRWRECNO,NCRWORDERC8,NCRWRECNOC8,NCRWRET")
SetPrvt("NCRWCONT,NCRWVLUS,NCRWCOTA,NVLUS,NCOTA,")

/*/
 ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
 ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
 ±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
 ±±³ExecBlock ³ CRWSC801 ³ A. Marion (Paiom)       ³ Data   ³ 30/06/2000 ³±±
 ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
 ±±³Descri‡…o ³ ExecBlock disparado pelo gatilho no C8_CRWVLUS.          ³±±
 ±±³          ³ Utilizado para atualizar campo C8_PRECO.                 ³±±
 ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
 ±±³Uso       ³ Compras (Atualiza Cotacao)                               ³±±
 ±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
 ±±³Ewerton     ³02/07/02³      ³ Conversão AP6.    			    	 ³±±
 ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
 ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

cCRWAlias := Alias()
cCRWOrder := IndexOrd()
cCRWRecno := Recno()

DbSelectArea("SC8")
nCRWOrderC8 := IndexOrd()
nCRWRecnoC8 := Recno()

nCRWRet := 0

For nCRWCont := 1 to Len(aHeader)

    If AllTrim(aHeader[nCRWCont][2]) == "C8_CRWVLUS"
       nCRWVlUS := nCRWCont
    Endif

    If AllTrim(aHeader[nCRWCont][2]) == "C8_CRWCOTA"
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

DbSelectArea("SC8")
DbSetOrder(nCRWOrderC8)
DbGoTo(nCRWRecnoC8)

DbSelectArea(cCRWAlias)
DbSetOrder(cCRWOrder)
DbGoTo(cCRWRecno)

Return(nCRWRet)