#INCLUDE "CRC.CH"
#include "rwmake.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ AluCTB28 ³ Autor ³ Luis Alberto          ³ Data ³ 25/01/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Programa utilizado para alterar o parametro MV_CONTBAT     ³±±
±±³          ³ antes da importacao dos lancamentos da folha de pagamento  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alteracao ³ Autor        |                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function AluCtb28()

local ocContBat
local oBotaoOk
local oBotaSair 

SetPrvt("NOPC")


private oDlgDATA

private _cContBat := GetMv("MV_CONTBAT")

DbSelectArea("SX6")
DbSetOrder(1)

DEFINE MSDIALOG oDlgDATA FROM 50, 10 TO 63, 70 TITLE OemToAnsi("Contabilizacao arquivo TXT")
@ 012,010 SAY    'Este programa tem o objetivo de alterar o parametro MV_CONTBAT,se necessario, ' OF oDlgDATA PIXEL SIZE 200 ,9
@ 019,010 SAY    'antes de processar a contabilizacao txt,porque alguns lancamentos da folha ' OF oDlgDATA PIXEL SIZE 200 ,9
@ 026,010 SAY    'superam 999 linhas e o debito e credito do documento pode nao bater. ' OF oDlgDATA PIXEL SIZE 200 ,9
@ 033,010 SAY    'Parameto MV_CONTBAT quando preenchido com "S",nao permite confirmar a ' OF oDlgDATA PIXEL SIZE 200 ,9
@ 040,010 SAY    'inclusao de um Lancamento Contabil quando o documento nao bater, caso' OF oDlgDATA PIXEL SIZE 200 ,9
@ 047,010 SAY    'contrario sera somente emitido um aviso.)' OF oDlgDATA PIXEL SIZE 200 ,9
@ 057,010 SAY    'MV_CONTBAT (S/N)= ' OF oDlgDATA PIXEL SIZE 120 ,9
@ 057,60  MSGET ocContBat VAR _cContBat OF oDlgDATA PIXEL SIZE 10,9 Picture "!"   Valid _cContBat $ 'SN'
@ 075,080 BUTTON oBotaoOk   prompt "Ok"      size 40,11 font oDlgDATA:oFont ACTION Exec_Alt()   of oDlgDATA PIXEL
@ 075,128 BUTTON oBotaoSair prompt "Cancela" size 40,11 font oDlgDATA:oFont ACTION Close(oDlgDATA) of oDlgDATA PIXEL
ACTIVATE MSDIALOG oDlgDATA  CENTERED

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ Exec_Alt ³ Autor ³ Luis Alberto          ³ Data ³ 25/01/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Programa utilizado para alterar as datas no sx6.           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alteracao ³ Autor        |                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function Exec_alt()

PutMv("MV_CONTBAT",_cContBat) 
CTBA500()  //Chama o programa de contabilizacao TXT
PutMv("MV_CONTBAT","S") //Retorna o conteudo para "S"


Close(oDlgDATA)
      
Return