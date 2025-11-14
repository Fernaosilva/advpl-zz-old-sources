#Include "Protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ A100Del  ³Autor  ³ Julio Cesar        ³ Data ³ 30/09/2004  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ 1.Trata a exclusao da NF, caso se trate de uma a Fixar     ³±±
±±³			 ³ 2.Consiste se o titulo provisorio da NF A FIXAR pode ser   ³±±
±±³ 		 ³ excluido								 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ lExpL1 := ExecTemplate("A100DEL",.F.,.F.)			 	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Retorna .F. se a NF A FIXAR nao pode ser excluida, C.C. .T.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ MATA103 - Template COL_GRA                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function A100Del()

Local lRet    	:= .T.   
Local cSerFix	:= SuperGetMV("MV_FIXSER",.F.,"AFX")
LOCAL aAreaAtu 	:= GetArea()
LOCAL aAreaSF1  := {}
LOCAL aAreaSE2  := {}
Local cChaveSF1
Local cTipo 	:= "PR"+Space(TamSx3("E2_TIPO")[1] - 2)
Local nRecSF1   := 0
                              
//Usuario selecionou a opcao de exclusao
If HasTemplate("COL") .And. !( Type("l103Auto") <>"U" .And. l103Auto )
	If SF1->F1_SERIE == cSerFix
		MsgInfo("Não Exclua NFE com Série = "+cSerFix+". Cancele a operação e selecione outra NFE.","Atenção!") 
		lRet := .F.
	EndIf          
	
	IF lRet .And. (SF1->F1_TIPO == "N")

		nRecSF1 := SF1->(RecNo())
		// Monta chave p/ Nota A FIXAR
		cChaveSF1:= SF1->F1_DOC+cSerFix+SF1->F1_FORNECE+SF1->F1_LOJA
		dbSelectArea("SF1")
		aAreaSF1 := GetArea()
		dbSetOrder(1) 
		If dbSeek(xFilial("SF1")+cChaveSF1)
	
			// Retorna o ponteiro do arquivo SF1 para a nota selecionada pelo usuario		
			SF1->(dbGoTo(nRecSF1))
			
			// Verifica titulo provisorio 
			dbSelectArea("SE2")
			aAreaSE2 := GetArea()
			dbSetOrder(1)
			If dbSeek(xFilial("SE2")+cSerFix+SF1->F1_DOC+Space(TamSX3("E2_PARCELA")[1])+cTipo+SF1->F1_FORNECE+SF1->F1_LOJA)
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica se o titulo nao esta em bordero                          ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !Empty(SE2->E2_NUMBOR)
					Help("",1,"FA050BORD")
					lRet := .F. 
				EndIf
		
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica se titulo ja foi baixado total ou parcialmente			  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lRet .And. !Empty(SE2->E2_BAIXA)
					Help(" ",1,"FA050BAIXA")
					lRet := .F. 
				EndIf

				If lRet .And. SE2->E2_VALOR != SE2->E2_SALDO
					Help(" ",1,"BAIXAPARC")
					lRet := .F. 
				EndIf

			EndIf
		EndIf    

		// Restaura as area original do arquivo SF1
		If !Empty(aAreaSF1)
			RestArea(aAreaSF1)
		EndIf

		// Restaura as area original do arquivo SE2
		If !Empty(aAreaSE2)
			RestArea(aAreaSE2)
		EndIf 

		// Restaura area original
		RestArea(aAreaAtu) 

	EndIf    
EndIf

Return(lRet)