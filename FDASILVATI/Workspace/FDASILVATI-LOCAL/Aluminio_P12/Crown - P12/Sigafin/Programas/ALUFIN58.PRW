#Include "PROTHEUS.CH"
#INCLUDE 'RWMAKE.CH'

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao      ³ ALUFIN58 ³ Autor ³ Ricardo Lima        ³ Data ³ 19/05/17 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao   ³ Programa utilizado para alterar os parametros MV_RISCO*  ³±±
±±³            ³ Chamado: 364473                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso         ³ SigaFin                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³chamado³Motivo da Alteracao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³       ³                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function ALUFIN58()

Local oButton1
Local oButton2
Local oGet1
Local oGet2
Local oGet3
Local oGroup1
Local oSay1
Local oSay2
Local oSay3
Local oSay4

Static oDlg

Private cGet1 := STRZERO(GetMv("MV_RISCOB"),4)
Private cGet2 := STRZERO(GetMv("MV_RISCOC"),4)
Private cGet3 := STRZERO(GetMv("MV_RISCOD"),4)

  DEFINE MSDIALOG oDlg TITLE "Alteração de Tolerancia de Atraso" FROM 000, 000  TO 245, 500 COLORS 0, 16777215 PIXEL

    @ 006, 006 GROUP oGroup1 TO 092, 242 PROMPT "Parametros  - Dias de Atraso de Pagamentos" OF oDlg COLOR 0, 16777215 PIXEL
    @ 020, 012 SAY oSay1 PROMPT "Risco B" SIZE 025, 010 OF oDlg COLORS 0, 16777215 PIXEL
    @ 035, 012 SAY oSay2 PROMPT "Risco C" SIZE 025, 007 OF oDlg COLORS 0, 16777215 PIXEL
    @ 050, 012 SAY oSay3 PROMPT "Risco D" SIZE 025, 007 OF oDlg COLORS 0, 16777215 PIXEL
    @ 017, 045 MSGET oGet1 VAR cGet1 SIZE 041, 010 OF oDlg COLORS 0, 16777215 PIXEL
    @ 032, 045 MSGET oGet2 VAR cGet2 SIZE 041, 010 OF oDlg COLORS 0, 16777215 PIXEL
    @ 047, 045 MSGET oGet3 VAR cGet3 SIZE 041, 010 OF oDlg COLORS 0, 16777215 PIXEL
    @ 020, 097 SAY oSay4 PROMPT "Dias de Tolerancia para Titulos em Atraso" SIZE 130, 007 OF oDlg COLORS 0, 16777215 PIXEL
    if __cuserid $ GetMv("CE_USRPER")
     @ 100, 148 BUTTON oButton1 PROMPT "Confirma" SIZE 037, 012 ACTION Exec_Alt() OF oDlg PIXEL
    endif
    @ 100, 204 BUTTON oButton2 PROMPT "Cancela" SIZE 037, 012 ACTION Close(oDlg) OF oDlg PIXEL

  ACTIVATE MSDIALOG oDlg CENTERED
    
Return


Static Function Exec_alt()

PutMv("MV_RISCOB",cGet1)                                      
PutMv("MV_RISCOC",cGet2)
PutMv("MV_RISCOD",cGet3)
                                         
Close(oDlg)
      
Return 