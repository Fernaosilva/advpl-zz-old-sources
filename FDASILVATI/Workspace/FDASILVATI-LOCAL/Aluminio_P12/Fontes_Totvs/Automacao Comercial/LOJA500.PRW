#include "protheus.ch"
#include "loja500.ch"
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funci¢n   ³ LOJA500   ³ Autor ³ Fernando Machima      ³ Data ³ 25/11/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descrip.  ³ Capacidade Restante da impressora Hasar                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ HASAR (Loc. Argentina)                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametro ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ACTUALIZACIONES EFECTUADAS DESDE LA CODIFICACION INICIAL       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador  ³ Data   ³         Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³             ³        ³                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function LOJA500()

LOCAL nTotal, nUsado, nResto
LOCAL aRet  := {}
LOCAL oDlgMF

If !lFiscal
	//Para Consultar a quantidade de Registros da Impressora fiscal, deve-se
	//estar cadastrado como usu rio fiscal e com os parƒmetros da impressora corretos.
	//Aten‡„o
	MsgStop(Oemtoansi(STR0007)+;
	Oemtoansi(STR0008),;
	Oemtoansi(STR0009))
	Return .F.
EndIf

If !MsgYesNo(OemToAnsi(STR0001)) //"Deseja Consultar a quantidade de Registros?"
   Return
EndIf

IFCapacity(nHdlECF, @aRet)

nTotal := Val( aRet[3] )
nUsado := Val( aRet[4] )
nResto := nTotal - nUsado

//"Estado de Memoria Fiscal "		
DEFINE MSDIALOG oDlgMF FROM 39,85 TO 220,600 TITLE OemToAnsi(STR0002) PIXEL OF oMainWnd

@ 7, 4 TO 80, 135 LABEL STR0003 OF oDlgMF  PIXEL   //" Quantidade de Registros "						

@ 20,10  SAY OemToAnsi(STR0004) SIZE 50, 8 OF oDlgMF PIXEL  //"Total de Registros" 
@ 40,10  SAY OemToAnsi(STR0005) SIZE 50, 8 OF oDlgMF PIXEL  //"Registros Usados"
@ 60,10  SAY OemToAnsi(STR0006) SIZE 70, 8 OF oDlgMF PIXEL  //"Registros Disponiveis"						

@ 20,080 MSGET nTotal  Picture "@E 9999" Size 45,10 OF oDlgMF PIXEL WHEN .F.
@ 40,080 MSGET nUsado  Picture "@E 9999" Size 45,10 OF oDlgMF PIXEL WHEN .F.
@ 60,080 MSGET nResto  Picture "@E 9999" Size 45,10 OF oDlgMF PIXEL WHEN .F.

DEFINE SBUTTON FROM 10, 145 TYPE 1;
ACTION oDlgMF:End() ENABLE OF oDlgMF

ACTIVATE MSDIALOG oDlgMF CENTERED

Return .T.
