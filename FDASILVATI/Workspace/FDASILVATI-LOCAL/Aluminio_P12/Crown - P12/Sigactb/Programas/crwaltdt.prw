#INCLUDE "CRC.CH"
#include "rwmake.ch"

User Function CRWALTDT()

local odDatafin
local oBotaoOk
local oBotaSair 

//Alex Borges - 11/09/15 - Chamado 330166 
Private _aComboBx1 := {"Sim","Nao"}
Private _cComboBx1 

SetPrvt("SDATAFIS,NOPC")

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ CRWALTDT ³ Autor ³ Adriano Marion        ³ Data ³ 27/06/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Programa utilizado para alterar as datas no sx6.           ³±±
±±³          ³ MV_DATAFIN                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SigaCon                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges    ³11/09/15³Chamado 330166. Acrescentar o parametro       ³±±
±±³               ³        ³MV_BXDTFIN.                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

private oDlgDATA

private dDatafin   := GetMv("MV_DATAFIN")
private cPerm := GetMv("MV_BXDTFIN") //Alex Borges - 11/09/15 - Chamado 330166

//Alex Borges - 11/09/15 - Chamado 330166 
If cPerm = "1" 
	_cComboBx1 := "Sim"
Else
	_cComboBx1 := "Nao"
EndIf

DbSelectArea("SX6")
DbSetOrder(1)

DEFINE MSDIALOG oDlgDATA FROM 50, 10 TO 63, 57 TITLE OemToAnsi("Alteracao de Datas Financeiras")
@ 012,010 SAY    'MV_DATAFIN (Data limite operacoes financeiras) ' OF oDlgDATA PIXEL SIZE 120 ,9
@ 012,130 MSGET odDatafin VAR dDatafin OF oDlgDATA PIXEL SIZE 40,9 Picture "99/99/99"
@ 025,010 SAY    'MV_BXDTFIN (Permite baixa com data menor que ' OF oDlgDATA PIXEL SIZE 120 ,9 //Alex Borges - 11/09/15 - Chamado 330166
@ 032,010 SAY    '                        MV_DATAFIN ? ).' OF oDlgDATA PIXEL SIZE 120 ,9
@ 025,130 ComboBox _cComboBx1 Items _aComboBx1 Size 040,09 PIXEL OF oDlgDATA
@ 062,080 BUTTON oBotaoOk   prompt "Ok"      size 40,11 font oDlgDATA:oFont ACTION Exec_Alt()   of oDlgDATA PIXEL
@ 062,128 BUTTON oBotaoSair prompt "Cancela" size 40,11 font oDlgDATA:oFont ACTION Close(oDlgDATA) of oDlgDATA PIXEL
ACTIVATE MSDIALOG oDlgDATA  CENTERED

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³ Exec_Alt ³ Autor ³ Adriano Marion        ³ Data ³ 27/06/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Programa utilizado para alterar as datas no sx6.           ³±±
±±³          ³ MV_DATAFIN                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alteracao ³ Autor        |                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ 30/09/08 ³Katia Bugov   | Alteração do fonte para retirar o parametro ³±±
±±³          ³              | Fiscal e data fin, criando novo fonte       ³±±
±±³          ³              | por questao de acessos e seguranca          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ 11/09/15 ³Alex Borges   | Chamado 330166. Altera o parametro MV_BXDTFIN±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function Exec_alt()

PutMv("MV_DATAFIN",dDatafin) 

//Alex Borges - 11/09/15 - Chamado 330166 
_cPerm := ""
If _cComboBx1 =="Sim"
   _cPerm :="1"
Else
   _cPerm :="2"
EndIf
PutMv("MV_BXDTFIN",_cPerm) 

Close(oDlgDATA)
      
Return