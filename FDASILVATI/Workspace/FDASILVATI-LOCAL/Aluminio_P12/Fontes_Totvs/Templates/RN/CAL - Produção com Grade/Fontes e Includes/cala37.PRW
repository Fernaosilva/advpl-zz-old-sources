#INCLUDE "cala37.ch"

#include "rwmake.ch"
#INCLUDE "TOPCONN.CH"

/*
Data:     22/07/03
Funcao:   CALA37
Autor:    Fernando Roquete
Descricao:Alteracao da Materia Prima  na Ficha Tecnica
*/

Template Function CALA37()

CHKTEMPLATE("CAL")

_CodProd := Space(09)
_MPOri   := Space(15)
_MPDest  := Space(15)
_SOri    := Space(10)
_SDest   := Space(10)


@ 200,1 TO 425,350 DIALOG oDlg TITLE STR0001 //"Alteracao da MP na Ficha Tecnica"
@ 03,10 TO 110,170
@ 10,20 SAY STR0002 //"Cod Produto"
@ 10,70 GET _CodProd SIZE 60,15 F3 "L42"
@ 25,20 SAY STR0003 //"Setor De"
@ 25,70 GET _SOri   SIZE 40,15 F3 "LF0"
@ 40,20 SAY STR0004 //"Setor Ate"
@ 40,70 GET _SDest  SIZE 40,15 F3 "LF0"
@ 55,20 SAY STR0005 //"Cod MP Original"
@ 55,70 GET _MPOri   SIZE 60,15 F3 "L38"
@ 70,20 SAY STR0006 //"Cod MP Nova"
@ 70,70 GET _MPDest  SIZE 60,15 F3 "L38"

@ 90,110 BMPBUTTON TYPE 01 ACTION Continua()
@ 90,140 BMPBUTTON TYPE 02 ACTION Close(oDlg)
Activate Dialog oDlg Centered
Return


Static Function Continua()
Processa({|| RunProc()})
Return

Static Function RunProc()

If MsgYesNo(OemtoAnsi(STR0007)) //"Confirma Alteracao da Materia Prima"
	cQuery1 := "UPDATE "+RetSqlName("LAL")+"  SET LAL_COD='" +_MPDest+"'"
	cQuery1 := cQuery1 + "  WHERE LAL_FILIAL  ='" +XFILIAL("LAL")+"'  AND "
	cQuery1 := cQuery1 + "        LAL_CODREF  = '"+_CodProd+"'        AND "
	cQuery1 := cQuery1 + "        LAL_COD     = '"+_MPOri+"'          AND "
	cQuery1 := cQuery1 + "        LAL_COMPON  BETWEEN '" + _SOri + "' AND '" + _SDest+ "' AND "
	cQuery1 := cQuery1 + "        D_E_L_E_T_<>'*'  "
	TCSQLExec(cQuery1)
	
	cQuery1 := "UPDATE "+RetSqlName("LAK")+"  SET LAK_MP='" +_MPDest+"'"
	cQuery1 := cQuery1 + "  WHERE LAK_FILIAL  ='" +XFILIAL("LAK")+"'  AND "
	cQuery1 := cQuery1 + "        LAK_CODREF  = '"+_CodProd+"'        AND "
	cQuery1 := cQuery1 + "        LAK_MP      = '"+_MPOri+"'          AND "
	cQuery1 := cQuery1 + "        LAK_COMPON  BETWEEN '" + _SOri + "' AND '" + _SDest+ "' AND "
	cQuery1 := cQuery1 + "      D_E_L_E_T_<>'*'  "
	TCSQLExec(cQuery1)
	
	MSGSTOP("ALTERACAO OK")
	
Endif

Return
