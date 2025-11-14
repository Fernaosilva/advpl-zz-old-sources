#include "rwmake.ch"
#INCLUDE "PROTHEUS.CH"
User Function Alufin19()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ Alufin19 ³ Autor ³ Alberto               ³ Data ³16.11.2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Programa para forcar o preenchimento do campo e2_hist na   ³±±
±±³          ³ inclusao dos titulos de importacao.                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Local  _oHist
Public _cHist:= SPACE(250)
// Variaveis Private da Funcao
Private _oDlg				// Dialog Principal
// Variaveis que definem a Acao do Formulario
//Private VISUAL := .F.                        
//Private INCLUI := .F.                        
//Private ALTERA := .F.                        
//Private DELETA := .F.                        

_cHist := M->E2_HIST+SPACE(250-LEN(M->E2_HIST))

DEFINE MSDIALOG _oDlg TITLE "Historico titulo" FROM 257,204 TO 352,1000 PIXEL

	// Cria Componentes Padroes do Sistema
	@ 012,005 Say "Historico:" Size 049,010 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 012,040 MsGet _oHist Var _cHist Picture "@S100" Size 350,10 COLOR CLR_BLACK  PIXEL OF _oDlg
//	@ 012,060 GET _cHist   Picture "@S40"
	DEFINE SBUTTON FROM 031,113 TYPE 1 ENABLE OF _oDlg ACTION Close(_oDlg)

ACTIVATE MSDIALOG _oDlg CENTERED 

Return(_cHist)