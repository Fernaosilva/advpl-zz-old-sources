#INCLUDE "rwmake.ch"
#include 'Protheus.ch'
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMT250TOK  บ Autor ณ Roberto Zaniboni   บ Data ณ  08/02/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Codigo gerado pelo AP6 IDE.                                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6 IDE                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
User Function SC7_Estru
// Variaveis Locais da Funcao
Local cProdu	:= Space(15)
Local cDescr	:= Space(50)
Local nQuant	:= 0
local lExec		:= .f.

// Variaveis Private da Funcao
Private _oDlg				// Dialog Principal

DEFINE MSDIALOG _oDlg TITLE "Estrutura de Produto" FROM 178,181 TO 338,671 PIXEL

	// Cria as Groups do Sistema
	@ 005,004 TO 072,241 LABEL "" PIXEL OF _oDlg

	// Cria Componentes Padroes do Sistema
	@ C(016),C(042) MsGet cProdu f3 'SB1' Size 060,009 COLOR CLR_BLACK PIXEL OF _oDlg
	@ C(019),C(018) Say "Produto:" Size C(022),C(008) COLOR CLR_BLACK PIXEL OF _oDlg
	@ C(029),C(042) MsGet cDescr Size C(193),C(009) COLOR CLR_BLACK PIXEL OF _oDlg
	@ C(032),C(013) Say "Descri็ใo:" Size C(027),C(008) COLOR CLR_BLACK PIXEL OF _oDlg
	@ C(043),C(042) MsGet nQuant picture '999,999' Size C(060),C(009) COLOR CLR_BLACK PIXEL OF _oDlg
	@ C(045),C(009) Say "Quantidade: " Size C(032),C(008) COLOR CLR_BLACK PIXEL OF _oDlg
	@ C(065),C(197) Button "Sair" Size C(037),C(012) PIXEL OF _oDlg Action(_oDlg:end())
	@ C(066),C(150) Button "Confirmar" Size C(037),C(012) PIXEL OF _oDlg Action(_oDlg:end())

ACTIVATE MSDIALOG _oDlg CENTERED 

return