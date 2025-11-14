#include "rwmake.ch"
/*/
    ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
    ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
    ±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
    ±±³PROGRAMA  ³ ALUGFE02 ³ Alberto             ³ Data ³ 03/09/14 ³±±
    ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
    ±±³Descri‡Æo ³ inicializador browse campos de tarife GFE.       ³±±
    ±±³          ³ Valida a data de final do contrato de parceria.  ³±±
    ±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
    ±±³ Uso      ³ Compras                                          ³±±
    ±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
	±±³            ³        ³      ³                    			³±±
    ±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
    ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function ALUGFE02(_cCampo)

cCRWAlias := Alias()
nCRWOrder := IndexOrd()
nCRWRecno := Recno()
DbSelectArea("GV6")
nCRWOrderC3 := IndexOrd()
nCRWRecnoC3 := Recno()

_nRet  := 0

If _cCampo = "GV6_A_PEDA"
   Dbselectarea("GV1")
   Dbseek(XFILIAL("GV6")+GV6->GV6_CDEMIT+GV6->GV6_NRTAB+GV6->GV6_NRNEG+GV6->GV6_CDFXTV+GV6->GV6_NRROTA)
   While !eof() .and. XFILIAL("GV1")+GV6->GV6_CDEMIT+GV6->GV6_NRTAB+GV6->GV6_NRNEG+GV6->GV6_CDFXTV+GV6->GV6_NRROTA = GV1->GV1_FILIAL+GV1->GV1_CDEMIT+GV1->GV1_NRTAB+GV1->GV1_NRNEG+GV1->GV1_CDFXTV+GV1->GV1_NRROTA
	   If ALLTRIM(GV1->GV1_CDCOMP) = "PEDAGIO"
          	 _nRet := GV1->GV1_VLFIXN
	   Endif 
	   dbskip()
	Enddo
Elseif _cCampo ="GV6_A_GRIS"
   Dbselectarea("GV1")
   Dbseek(XFILIAL("GV6")+GV6->GV6_CDEMIT+GV6->GV6_NRTAB+GV6->GV6_NRNEG+GV6->GV6_CDFXTV+GV6->GV6_NRROTA)
   While !eof() .and. XFILIAL("GV1")+GV6->GV6_CDEMIT+GV6->GV6_NRTAB+GV6->GV6_NRNEG+GV6->GV6_CDFXTV+GV6->GV6_NRROTA = GV1->GV1_FILIAL+GV1->GV1_CDEMIT+GV1->GV1_NRTAB+GV1->GV1_NRNEG+GV1->GV1_CDFXTV+GV1->GV1_NRROTA
	   If ALLTRIM(GV1->GV1_CDCOMP) = "GRIS"
          	 _nRet := GV1->GV1_PCNORM
	   Endif 
	   dbskip()
	Enddo
Elseif _cCampo ="GV6_A_FRET"
   Dbselectarea("GV1")
   Dbseek(XFILIAL("GV6")+GV6->GV6_CDEMIT+GV6->GV6_NRTAB+GV6->GV6_NRNEG+GV6->GV6_CDFXTV+GV6->GV6_NRROTA)
   While !eof() .and. XFILIAL("GV1")+GV6->GV6_CDEMIT+GV6->GV6_NRTAB+GV6->GV6_NRNEG+GV6->GV6_CDFXTV+GV6->GV6_NRROTA = GV1->GV1_FILIAL+GV1->GV1_CDEMIT+GV1->GV1_NRTAB+GV1->GV1_NRNEG+GV1->GV1_CDFXTV+GV1->GV1_NRROTA
	   If SUBSTR(ALLTRIM(GV1->GV1_CDCOMP),1,5) = "FRETE"
          	 _nRet := GV1->GV1_VLFIXN
	   Endif 
	   dbskip()
	Enddo
Elseif _cCampo ="GV6_A_BAF"
   Dbselectarea("GV1")
   Dbseek(XFILIAL("GV6")+GV6->GV6_CDEMIT+GV6->GV6_NRTAB+GV6->GV6_NRNEG+GV6->GV6_CDFXTV+GV6->GV6_NRROTA)
   While !eof() .and. XFILIAL("GV1")+GV6->GV6_CDEMIT+GV6->GV6_NRTAB+GV6->GV6_NRNEG+GV6->GV6_CDFXTV+GV6->GV6_NRROTA = GV1->GV1_FILIAL+GV1->GV1_CDEMIT+GV1->GV1_NRTAB+GV1->GV1_NRNEG+GV1->GV1_CDFXTV+GV1->GV1_NRROTA
	   If ALLTRIM(GV1->GV1_CDCOMP)= "BAF"
          	 _nRet := GV1->GV1_VLFIXN
	   Endif 
	   dbskip()
	Enddo
Elseif _cCampo ="GV6_A_THCD"
   Dbselectarea("GV1")
   Dbseek(XFILIAL("GV6")+GV6->GV6_CDEMIT+GV6->GV6_NRTAB+GV6->GV6_NRNEG+GV6->GV6_CDFXTV+GV6->GV6_NRROTA)
   While !eof() .and. XFILIAL("GV1")+GV6->GV6_CDEMIT+GV6->GV6_NRTAB+GV6->GV6_NRNEG+GV6->GV6_CDFXTV+GV6->GV6_NRROTA = GV1->GV1_FILIAL+GV1->GV1_CDEMIT+GV1->GV1_NRTAB+GV1->GV1_NRNEG+GV1->GV1_CDFXTV+GV1->GV1_NRROTA
	   If ALLTRIM(GV1->GV1_CDCOMP)= "THC DESTINO"
          	 _nRet := GV1->GV1_VLFIXN
	   Endif 
	   dbskip()
	Enddo
Elseif _cCampo ="GV6_A_THCO"
   Dbselectarea("GV1")
   Dbseek(XFILIAL("GV6")+GV6->GV6_CDEMIT+GV6->GV6_NRTAB+GV6->GV6_NRNEG+GV6->GV6_CDFXTV+GV6->GV6_NRROTA)
   While !eof() .and. XFILIAL("GV1")+GV6->GV6_CDEMIT+GV6->GV6_NRTAB+GV6->GV6_NRNEG+GV6->GV6_CDFXTV+GV6->GV6_NRROTA = GV1->GV1_FILIAL+GV1->GV1_CDEMIT+GV1->GV1_NRTAB+GV1->GV1_NRNEG+GV1->GV1_CDFXTV+GV1->GV1_NRROTA
	   If ALLTRIM(GV1->GV1_CDCOMP)= "THC ORIGEM"
          	 _nRet := GV1->GV1_VLFIXN
	   Endif 
	   dbskip()
	Enddo
Endif

DbSelectArea("GV1")
DbSetOrder(nCRWOrderC3)
DbGoTo(nCRWRecnoC3)

DbSelectArea(cCRWAlias)
DbSetOrder(nCRWOrder)
DbGoTo(nCRWRecno)

Return(_nRet)