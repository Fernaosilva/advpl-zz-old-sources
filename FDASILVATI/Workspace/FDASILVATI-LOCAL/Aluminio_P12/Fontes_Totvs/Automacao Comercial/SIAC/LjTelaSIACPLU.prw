#Include "PROTHEUS.CH"
#Include "LJTELASIACPLU.CH"


//--------------------------------------------------------
/*/{Protheus.doc} LjTelaSIACPLU
Interface de sincronizacao de produtos com SIAC
@author  Vendas & CRM
@version P11.5
@since   27/06/2012
/*/
//--------------------------------------------------------
Function LjTelaSIACPLU()
	Local oFont 	:= TFont():New("Verdana",,020,,.T.,,,,,.F.,.F.)	// Objeto de formatacao da fonte
	Local oSay		:= Nil											// Objeto de texto da tela
	Local oSBtnEnd	:= Nil											// Botão Cancelar
	Static oDlg														// Objeto de tela de dialogo
	
	DEFINE MSDIALOG oDlg TITLE STR0001 FROM 000, 000  TO 400, 400 PIXEL	// "Sincronização de Produtos"
	    DEFINE SBUTTON oSBtnParam	FROM 168, 050 TYPE 05 OF oDlg ENABLE ACTION Pergunte("LJTELASIAC",.T.)
	    DEFINE SBUTTON oSBtnOk 		FROM 168, 088 TYPE 01 OF oDlg ENABLE ACTION ValidOpc(1)
	    DEFINE SBUTTON oSBtnEnd 	FROM 168, 126 TYPE 02 OF oDlg ENABLE ACTION oDlg:End()
	    @ 059, 042 SAY oSay PROMPT STR0001 SIZE 120, 009 OF oDlg FONT oFont PIXEL	// "Sincronização de Produtos"
	ACTIVATE MSDIALOG oDlg CENTERED
Return      


//--------------------------------------------------------
/*/{Protheus.doc} ValidOpc
Valida se os parametros da interface foram preenchidos
@param   nOpc		Opcao selecionada (fixo 1 por enquanto)
@author  Vendas & CRM
@version P11.5
@since   27/06/2012
/*/
//--------------------------------------------------------
Static Function ValidOpc(nOpc)
	Default nOpc := 1

	If nOpc == 1
		If !Empty(MV_PAR01) .OR. !Empty(MV_PAR02) .OR. !Empty(MV_PAR03)
			oDlg:End()
			Processa( {|| LJSIACPLU() }, STR0002, STR0003,.F.)	//"Processando Produtos"	#"Aguarde"			
		Else
			Alert(STR0004)	// "Por favor, confirme os parâmetros antes de continuar"
		EndIf
	EndIf
Return
