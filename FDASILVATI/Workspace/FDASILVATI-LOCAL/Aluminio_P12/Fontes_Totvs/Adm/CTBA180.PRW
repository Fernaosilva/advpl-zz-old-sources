// 17/08/2009 -- Filial com mais de 2 caracteres

#INCLUDE "CTBA180.CH"
#INCLUDE "PROTHEUS.CH"    
#INCLUDE "FWADAPTEREAI.CH"
#INCLUDE "XMLXFUN.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³CTBA180   ³ Autor ³ Pilar S. Albaladejo   ³ Data ³ 11.07.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Manutencao dos Cadastros de Custo                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³Ctba180()                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Generico                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CTBA180()

Local oDlg
Local oRadio
Local nRadio
Local nOpca := 1
Local lCtb	:= CtbInUse()
Local cFNameAtual:= ''

While nOpca == 1 

	DEFINE MSDIALOG oDlg FROM  94,1 TO 273,293 TITLE OemToAnsi(STR0001) PIXEL // "Apropriacao de Custos"
	
	@ 10,17 Say OemToAnsi(STR0001) SIZE 150,7 OF oDlg PIXEL
	
	@ 27,07 TO 72, 140 OF oDlg  PIXEL
	
    If lCtb
		@ 35,10 Radio 	oRadio VAR nRadio;
				ITEMS RetTitle("CTT_CUSTO"),;	// "C Custo"
						RetTitle("CTD_ITEM"),;	// "Item"
						RetTitle("CTH_CLVL");	// "Classe Valor"
				3D SIZE 100,10 OF oDlg PIXEL
	Else
		@ 35,10 Radio 	oRadio VAR nRadio;
				ITEMS 	RetTitle("CTT_CUSTO"),;	// "C Custo"
					   	RetTitle("CTD_ITEM");	// "Item"
				3D SIZE 100,10 OF oDlg PIXEL
	Endif
	
	DEFINE SBUTTON FROM 75,085 TYPE 1 ENABLE OF oDlg ACTION (nOpca := 1, oDlg:End())
	DEFINE SBUTTON FROM 75,115 TYPE 2 ENABLE OF oDlg ACTION (nOpca := 0, oDlg:End())
	
	ACTIVATE MSDIALOG oDlg CENTERED ON INIT (nOpca := 0, .T.)	// Zero nOpca caso 
                                                               //	para saida com ESC

	If nOpca == 1
		cFNameAtual:= FunName()
		If nRadio == 1
			If lCtb 
			    SetRotInteg('CTBA030') 
				Ctba030()
			Else
				Cona060()
			Endif
		
		ElseIf nRadio == 2
			If lCtb
				SetRotInteg('CTBA040')			
				Ctba040()
			Else
				Cona340()
			Endif
	
		ElseIf nRadio == 3
			If lCtb
				SetRotInteg('CTBA060')			
				Ctba060()
			Else        
				Help(" ",1,"NOCTHCON")
			EndIf
		EndIf
		SetFunName(cFNameAtual)
		
		If ExistBlock("CTB180END")
			ExecBlock("CTB180END",.F.,.F.,{nRadio})
		EndIf
	
	EndIf
	
EndDo

Return        
