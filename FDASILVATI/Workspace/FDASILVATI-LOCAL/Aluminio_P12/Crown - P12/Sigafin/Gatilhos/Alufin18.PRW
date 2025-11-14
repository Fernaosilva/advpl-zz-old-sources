#include "rwmake.ch"
#INCLUDE "PROTHEUS.CH"
User Function Alufin18()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ Alufin18 ³ Autor ³ Alberto               ³ Data ³16.11.2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Programa para forcar o preenchimento do campo tipo de      ³±±
±±³          ³ importacao quando o titulo estiver sendo incluido pelo EIC ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Local _aComboBx1	 := {"Consumo","Materia Prima","Ativo"}
Local _cComboBx1
Private _cTipoImp:= " "
// Variaveis Private da Funcao
Private _oDlg				// Dialog Principal
// Variaveis que definem a Acao do Formulario
//Private VISUAL := .F.                        
//Private INCLUI := .F.                        
//Private ALTERA := .F.                        
//Private DELETA := .F.                        

DEFINE MSDIALOG _oDlg TITLE "Tipo de importação" FROM 257,204 TO 352,548 PIXEL

	// Cria Componentes Padroes do Sistema
	@ 012,028 Say "Tipo de importação:" Size 049,010 COLOR CLR_BLACK PIXEL OF _oDlg
	@ 012,079 ComboBox _cComboBx1 Items _aComboBx1 Size 072,010 PIXEL OF _oDlg
	DEFINE SBUTTON FROM 031,113 TYPE 1 ENABLE OF _oDlg ACTION Close(_oDlg)

ACTIVATE MSDIALOG _oDlg CENTERED 

If _cComboBx1 =="Consumo"
   _cTipoImp :="C"
Elseif _cComboBx1 =="Materia Prima"   
   _cTipoImp :="M"
Elseif _cComboBx1 =="Ativo"   
   _cTipoImp :="A"
Endif
Return(_cTipoImp)