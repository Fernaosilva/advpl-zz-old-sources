#INCLUDE "rwmake.ch"
#include "Protheus.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณALUFIS32  บ Autor ณAlex Borges         บ Data ณ  23/02/15   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Programa que altera os parametros referente a inutiliza็ใo บฑฑ
ฑฑบ          ณ de nota fiscal.                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

User Function ALUFIS32()
Local aAreaAnt := GetArea() 
Local nOpc := 0

Static oDlg

_cCliente := GETMV("MV_INUTCLI")
_cProd    := GETMV("MV_INUTPRO")
_cTes     := GETMV("MV_INUTTES")

DEFINE MSDIALOG oDlg TITLE "Parโmetros - Inutiliza็ใo de NF-e" FROM 000, 000  TO 160, 260 COLORS 0, 16777215 PIXEL
    @ 013, 006 SAY "C๓d. Cliente"   SIZE 033, 007 OF oDlg COLORS 0, 16777215 PIXEL
    @ 027, 006 SAY "Cod. Produto "  SIZE 048, 007 OF oDlg COLORS 0, 16777215 PIXEL
    @ 040, 006 SAY "Cod. TES"       SIZE 048, 007 OF oDlg COLORS 0, 16777215 PIXEL
    @ 013, 060 MSGET _cCliente      SIZE 060, 010 OF oDlg COLORS 0, 16777215 PIXEL
    @ 026, 060 MSGET _cProd         SIZE 060, 010 OF oDlg COLORS 0, 16777215 PIXEL VALID ExistCpo("SB1") F3 "SB1" 
    @ 039, 060 MSGET _cTes          SIZE 060, 010 OF oDlg COLORS 0, 16777215 PIXEL VALID ExistCpo("SF4") F3 "SF4" 
    @ 055, 032 BUTTON OemToAnsi("&Confirma")     SIZE 037, 012 ACTION ( nOpc := 1, oDlg:End()) OF oDlg PIXEL
    @ 055, 081 BUTTON OemToAnsi("&Cancela")      SIZE 037, 012 ACTION ( nOpc := 0, oDlg:End()) OF oDlg PIXEL
ACTIVATE MSDIALOG oDlg CENTERED                                                                                               
                                           
If nOpc == 1                                       
	PutMv("MV_INUTCLI",	_cCliente) 
	PutMv("MV_INUTPRO",	_cProd) 
	PutMv("MV_INUTTES",	_cTes) 
Endif	

RestArea(aAreaAnt)

Return 