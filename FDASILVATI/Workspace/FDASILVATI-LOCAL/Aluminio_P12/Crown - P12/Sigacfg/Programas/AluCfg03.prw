#INCLUDE "CRC.CH"
#include "rwmake.ch"

USER Function ALUCFG03()

Local odUlmes

SetPrvt("SULMES,DULMES,DULMES2")

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao      ³ AluCfg03 ³ Autor ³ Adriano Marion      ³ Data ³ 29/05/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao   ³ Programa utilizado para alterar as datas no sx6.         ³±±
±±³            ³ MV_MV_UlMes                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso         ³ SigaEst                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³chamado³Motivo da Alteracao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Cristiane   ³10/05/10³196256 ³alterei de MV_Ulmes para MV_DBlqMov      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

private oDlgDATA 

*--------------------------------------------------------*
* Alterado por Cristiane em 10/05/10 MV_Ulmes para MV_DblqMov   *
*--------------------------------------------------------*

private dUlmes := GetMv("MV_DBLQMOV")


DEFINE MSDIALOG oDlgDATA FROM 50, 10 TO 60, 57 TITLE OemToAnsi("Alteracao Data de bloqueio Estoque")
@ 012,010 SAY    'MV_DBLQMOV  (Data de bloqueio)   '  OF oDlgDATA PIXEL SIZE 120 ,9
@ 012,130 MSGET odUlmes VAR dUlmes OF oDlgDATA PIXEL SIZE 40,9 Picture "99/99/99" When .T.
@ 62,80  BUTTON oBotaoOk   prompt "Ok"      size 40,11 font oDlgDATA:oFont ACTION Exec_Alt()   of oDlgDATA PIXEL
@ 62,128 BUTTON oBotaoSair prompt "Cancela" size 40,11 font oDlgDATA:oFont ACTION Close(oDlgDATA) of oDlgDATA PIXEL
ACTIVATE MSDIALOG oDlgDATA  CENTERED

Return

Static Function Exec_alt()

PutMv("MV_DBLQMOV",dUlmes)                                      
                                                 

*--------------------------------------------------------*

Close(oDlgDATA)
      
Return    