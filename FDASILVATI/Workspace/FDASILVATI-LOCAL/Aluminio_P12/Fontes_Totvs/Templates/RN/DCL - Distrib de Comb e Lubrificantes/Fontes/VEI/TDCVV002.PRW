/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TDCVV002  ³ Autor ³ANTONIO CORDEIRO       ³ Data ³JULHO/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida digitacao de Placa2 Carreta                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Template Combustiveis Veiculos                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

#include "rwmake.ch"

Template Function TDCVV002()
Local _aArea  := GetArea()
Local cMens   := ""
Local lRet    := .T.
Local cTipo1  := ""
CHKTEMPLATE("DCLVEI")

DBSELECTAREA("LBW")
DBSETORDER(1)
LBW->(DBSEEK(XFILIAL()+M->C5_PLACA1))
cTipo1 := LBW->LBW_TIPO
// VALIDA PLACA TRUCK/CARRETA
IF EMPTY(M->C5_PLACA1)
	cMens+="Placa Truck/Cavalo Deve ser informada"+chr(13)
	lRet    := .F.
ELSEIF ! LBW->(DBSEEK(XFILIAL()+M->C5_PLACA2))
	cMens+="Placa Informada Nao cadastrada"+chr(13)
	lRet    := .F.
ELSEIF LBW->LBW_TIPO == "CV"
	cMens+="Placa Deve Pertencer Carreta ou Truck "+CHR(13)
	lRet    := .F.
ELSEIF cTipo1 == "TR" .AND. M->C5_PLACA1<>M->C5_PLACA2
	cMens+="Se Primeira Placa For Truck  -> Segunda Placa deve ser a mesma "+CHR(13)
	lRet    := .F.
ELSEIF cTipo1 == "CV" .AND. LBW->LBW_TIPO <> "CR"
	cMens+="Se Primeira Placa For veiculo Cavalo  -> Segunda deve Ser carreta "+CHR(13)
	lRet    := .F.
ELSE
	IF ! EMPTY(LBW->LBW_ITEMDE)
	   IF LBW->LBW_DTLIMI >= DDATABASE .and. !empty(LBW->LBW_DTLIMI) 
			cMens+="Carreta com Itens Pendentes - Data Limite : "+ substr(DTOS(LBW->LBW_DTLIMI),7,2)+"/"+substr(DTOS(LBW->LBW_DTLIMI),5,2)+"/"+substr(DTOS(LBW->LBW_DTLIMI),1,4)+CHR(13)
            lRet    := .T.
	   ELSE
		cMens+="Carreta com Vistoria Pendente"+CHR(13)
		lRet    := .F.
	ENDIF
	ENDIF
	IF LBW->LBW_PRXVIS < DDATABASE
		cMens+="Carreta com Vistoria Vencida"+CHR(13)
		lRet    := .F.
	ENDIF
	IF LBW->LBW_VLAFER < DDATABASE
		cMens+="Carreta com Data da Afericao Vencida"+CHR(13)
		lRet    := .F.
	ENDIF
ENDIF
IF ! lRet
	MsgBox(cMens,"informacao","INFO")
    IF cTipo1 <> "TR"
       M->C5_PLACA2:=SPACE(7)
    ELSE
       M->C5_PLACA2:=M->C5_PLACA1
    ENDIF
    lRet:=.T.
ELSEIF !empty(cMens)
	MsgBox(cMens,"informacao","INFO")
ENDIF
RestArea(_aArea)
Return(lRet)


