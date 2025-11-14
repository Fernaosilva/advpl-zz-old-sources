/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TDCVV003  ³ Autor ³ANTONIO CORDEIRO       ³ Data ³JULHO/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida digitacao do codigo do Motorista                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Template Combustiveis Veiculos                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

#include "rwmake.ch"

Template Function TDCVV003()
Local _aArea  := GetArea()
Local cMens   := ""
Local lRet    := .T.
CHKTEMPLATE("DCLVEI")
IF GETMV("MV_T_MOPE")=="S" .AND. LBY->LBY_VENCTO < DDATABASE 
   cMens:=" Curso Mope do Motorista Vencido"+CHR(13)
   lRet:=.F.
ENDIF
IF GETMV("MV_T_EXMED")=="S" .AND. LBY->LBY_DTVALE < DDATABASE 
   cMens:=" Exame medico Motorista vencido"+CHR(13)
   lRet:=.F.
ENDIF
IF GETMV("MV_T_VISTO")=="S"
   IF LBY->LBY_DTVIST < DDATABASE
      cMens:=" Motorista com Data de Vistoria Vencida"+CHR(13)
      lRet:=.F.
   ENDIF
   IF ! EMPTY(LBY->LBY_ITEMDE)
      cMens:=" Motorista com Itens em Desacordo"+CHR(13)
      lRet:=.F.
   ENDIF
ENDIF
IF ! lRet
	MsgBox(cMens,"informacao","INFO")
ENDIF
RestArea(_aArea)
Return(lRet)


