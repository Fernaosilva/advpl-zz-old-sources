#include "rwmake.ch"

User Function CRWSC301()

SetPrvt("CCRWALIAS,NCRWORDER,NCRWRECNO,NCRWORDERC3,NCRWRECNOC3,NCRWCONT")
SetPrvt("NCRWDATPRF,NCRWDATPRI,DDATPRF,DDATPRI,DCRWRET,")

/*/
    ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
    ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
    ±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
    ±±³PROGRAMA  ³ CRWSC301 ³ A.Marion (Paiom)    ³ Data ³ 27/09/00 ³±±
    ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
    ±±³Descri‡Æo ³ Disparado pelo gatilho no campo C3_DATPRF seq.001³±±
    ±±³          ³ Valida a data de final do contrato de parceria.  ³±±
    ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
    ±±³ Uso      ³ Compras                                          ³±±
    ±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
	±±³Ewerton     ³02/07/02³      ³ Conversão AP6.	    			³±±
    ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
    ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

cCRWAlias := Alias()
nCRWOrder := IndexOrd()
nCRWRecno := Recno()

DbSelectArea("SC3")
nCRWOrderC3 := IndexOrd()
nCRWRecnoC3 := Recno()

For nCRWCont := 1 to Len(aHeader)
    If AllTrim(aHeader[nCRWCont][2]) == "C3_DATPRF"
       nCRWDatPrf := nCRWCont
    Endif
    If AllTrim(aHeader[nCRWCont][2]) == "C3_DATPRI"
       nCRWDatPri := nCRWCont
    Endif
Next

dDatPrf := aCols[n,nCRWDatPrf]
dDatPri := aCols[n,nCRWDatPri]

If dDatPrf < dDatPri
   Alert("Dt. Final e INFERIOR a Dt. Inicial do Contrato. Favor verificar.")
   dCRWRet := CTOD("00/00/00")
Else
   dCRWRet := dDatPrf
Endif

DbSelectArea("SC3")
DbSetOrder(nCRWOrderC3)
DbGoTo(nCRWRecnoC3)

DbSelectArea(cCRWAlias)
DbSetOrder(nCRWOrder)
DbGoTo(nCRWRecno)

Return(dCRWRet)