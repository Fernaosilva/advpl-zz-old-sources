/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ SD1100E  ºAutor  ³                    º Data ³             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ APAGAR DADOS DA NFE NO ROMANEIO DE ENTRADA        (MATA100)º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Apagar dados da NFE no romaneio                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
O registro no SD1 ja se encontra travado (Lock).
Sera executado uma vez para cada item da Nota de Entrada que esta sendo
excluida.
*/
Template Function SD1100E()
LOCAL aArea := GetArea()
LOCAL aAreaSF1  := SF1->(GetArea())
LOCAL aAreaSE2  := SE2->(GetArea())
LOCAL aAreaSA2  := SA2->(GetArea())

// MAD - 29/07/04
LOCAL aAreaSD1  := SD1->(GetArea()) 
LOCAL aAreaLBT  := {}
LOCAL aAreaSB1  := SB1->(GetArea())
//

LOCAL cChaveSF1 := SD1->D1_NFORI+substr(SuperGETMV("MV_FIXSER",.F.,'AFX'),1,3)+SD1->D1_FORNECE+SD1->D1_LOJA
LOCAL nQtdSaca
LOCAL nValRef

If HasTemplate("COL") .And. ( Type("l103Auto") == "U" .Or. !l103Auto ) 

	aAreaLBT  := LBT->(GetArea())
	IF SD1->D1_TIPO=="N"
		DbSelectArea("LBT")
		DbSetOrder(2) // LBT_FILIAL+LBT_NUMNOT+LBT_DATA
		DbSeek(xFilial("LBT")+SD1->D1_DOC)
		WHILE !eof() .AND. xFilial("LBT")==LBT->LBT_FILIAL .AND. SD1->D1_DOC==LBT_NUMNOTA
			IF SD1->D1_FORNECE+SD1->D1_LOJA+SD1->D1_SERIE==LBT->LBT_FORNECE+LBT->LBT_LOJA+LBT->LBT_SERNOT
				RecLock("LBT",.F.)
				LBT->LBT_STATUS  := 'RM'
				LBT->LBT_NUMNOTA := ""
				LBT->LBT_SERNOT  := ""
				LBT->LBT_VALOR   := 0
				MsUnlock()
			ENDIF
			DbSkip()
		END
	ENDIF
	RestArea(aArea)
	
	dbSelectArea("SA2")
	dbsetorder(1)
	dbSeek(xFilial("SA2")+SF1->F1_FORNECE+SF1->F1_LOJA)
	
	// TRATAMENTO DE TITULO PROVISORIO, QUANDO DA EXCLUSAO DE NOTA COMPLEMENTAR
	IF SF1->F1_TIPO=="C"
		
		// Posiciona item da NF a fixar
		DbSelectArea("SF1")
		DbSetOrder(1) //D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD+D1_ITEM
		
		IF DbSeek(xFilial("SF1")+cChaveSF1)
			
			// Posiciona Produto
			DbSelectArea("SB1")
			DbSeek(xFilial("SB1")+SD1->D1_COD)
			// converte para SEGUNDA unidade, POIS A MOEDA ESTÁ NA SEGUNDA UNIDADE (SACA)
			IF SB1->B1_CONV<>0
				IF SB1->B1_TIPCONV=="M"
					nQtdSaca := (SD1->D1_QTDCOMP*SB1->B1_CONV)
				ELSE
					nQtdSaca := (SD1->D1_QTDCOMP/SB1->B1_CONV)
				ENDIF
			ENDIF
			
			// Atualiza titulo provisorio
			DbSelectArea("SE2")
			DbSetOrder(6) //E2_FILIAL+E2_FORNECE+E2_LOJA+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO
			IF DbSeek(xFilial("SE2")+SF1->F1_FORNECE+SF1->F1_LOJA+SF1->F1_PREFIXO+SF1->F1_DUPL)
				nValRef := SE2->E2_SALDO+(nQtdSaca) // VALOR A ATUALIZAR
				RecLock("SE2",.F.)
				SE2->E2_SALDO	:= SE2->E2_SALDO+(nQtdSaca)
				MsUnlock()
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Atualiza saldo do fornecedor                        ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nMoeda 	 := Int(Val(GetMv("MV_MCUSTO")))
				nMoedSE2 := SE2->E2_MOEDA
				dDtEmiss := SE2->E2_EMISSAO
	
	   		    DbSelectArea("SA2") // MAD - 29/07/04
				RecLock("SA2",.F.)
				SA2->A2_SALDUP -= Round(NoRound(xMoeda(nValRef,SE2->E2_MOEDA,1,SE2->E2_EMISSAO,3),3),2)
				SA2->A2_SALDUPM-= Round(NoRound(xMoeda(nValRef,SE2->E2_MOEDA,nMoeda,SE2->E2_EMISSAO,3),3),2)
				MsUnlock()
				
			ENDIF
		ENDIF
		
	ENDIF
	
	// MAD - 29/07/04
	RestArea(aAreaSD1) 
	RestArea(aAreaLBT)
	RestArea(aAreaSB1)
	//
	
	RestArea(aAreaSF1)
	RestArea(aAreaSE2)
	RestArea(aAreaSA2)
	RestArea(aArea)
	
EndIf
Return Nil