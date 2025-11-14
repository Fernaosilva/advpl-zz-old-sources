/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³TDCVV001  ³ Autor ³ANTONIO CORDEIRO       ³ Data ³JULHO/2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida digitacao de Placa1 Truck/Cavalo                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Template Combustiveis Veiculos                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

#include "rwmake.ch"

Template Function TDCVV001()
Local _aArea  := GetArea()
Local cMens   := ""
Local lRet    := .T.
CHKTEMPLATE("DCLVEI")

DBSELECTAREA("LBW")
DBSETORDER(1)
IF LBW->(DBSEEK(XFILIAL()+M->C5_PLACA1))
	IF LBW->LBW_TIPO == "CR"
		cMens+="Placa Deve Pertencer a Truck ou Cavalo"+CHR(13)
        lRet    := .F.
	ELSE
		IF LBW->LBW_TIPO == "TR"
			M->C5_PLACA2:=LBW->LBW_PLACA
		ELSE
			M->C5_PLACA2:=SPACE(7)
		ENDIF
		IF ! EMPTY(LBW->LBW_ITEMDE)
		   IF LBW->LBW_DTLIMI >= DDATABASE .and. !empty(LBW->LBW_DTLIMI) 
				cMens+="Veiculo com Itens Pendentes - Data Limite : "+ substr(DTOS(LBW->LBW_DTLIMI),7,2)+"/"+substr(DTOS(LBW->LBW_DTLIMI),5,2)+"/"+substr(DTOS(LBW->LBW_DTLIMI),1,4)+CHR(13)
	            lRet    := .T.
		   ELSE
			cMens+="Veiculo com Vistoria Pendente"+CHR(13)
            lRet    := .F.
    	   ENDIF     
		ENDIF
		IF LBW->LBW_PRXVIS < DDATABASE
			cMens+="Veiculo com Vistoria Vencida"+CHR(13)
            lRet    := .F.
		ENDIF
		IF LBW->LBW_VLAFER < DDATABASE
			cMens+="Veiculo com Data da Afericao Vencida"+CHR(13)
            lRet    := .F.
		ENDIF
		cTipo1:=LBW->LBW_TIPO
	ENDIF
ELSE
	cMens+="Placa Informada Nao cadastrada"+chr(13)
    lRet    := .F.
ENDIF
IF ! lRet
	MsgBox(cMens,"Informacao","INFO")
    M->C5_PLACA1:=SPACE(7)
    lRet:=.T.
ELSEIF !empty(cMens)
	MsgBox(cMens,"informacao","INFO")
ENDIF
RestArea(_aArea)
Return(lRet)


