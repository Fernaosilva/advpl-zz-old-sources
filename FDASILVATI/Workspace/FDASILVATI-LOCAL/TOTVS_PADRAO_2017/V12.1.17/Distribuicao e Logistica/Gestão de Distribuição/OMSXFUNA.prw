#INCLUDE "PROTHEUS.CH"

Function OMSAvalSF2(aCarga,nRecnoDAK)
Local aAreaDAI   := DAI->(GetArea())
Local lGrvVeic   := .F.
Local cOmsCplInt := SuperGetMv("MV_CPLINT",.F.,"2") // Integração OMS x CPL
Local cFilSav    := cFilAnt

	// Tratamento para Filial Operador Logistico
	If	Type("cFilOpl") <> "U" .And. cFilOpl <> cFilAnt
		cFilAnt := cFilOpl
	EndIf

	If nRecnoDAK <> 0
		lGrvVeic := .T.
		If AScan(aCarga,nRecnoDAK) == 0
			AAdd(aCarga,nRecnoDAK)
		EndIf
	Else
		DAK->(DbSetOrder(1)) // DAK_FILIAL+DAK_COD+DAK_SEQCAR
		If DAK->(DbSeek(xFilial("DAK")+SC9->C9_CARGA+SC9->C9_SEQCAR))
			lGrvVeic := .T.
			If AScan(aCarga,DAK->(Recno())) == 0
				AAdd(aCarga,DAK->(Recno()))
			EndIf
		EndIf
	EndIf

	If lGrvVeic
		SF2->F2_VEICUL1 := DAK->DAK_CAMINH
		If DAK->(ColumnPos("DAK_VEIC2")) > 0
			SF2->F2_VEICUL2 := DAK->DAK_VEIC2
			SF2->F2_VEICUL3 := DAK->DAK_VEIC3
		EndIf
	EndIf

	DAI->(DbSetOrder(1)) // DAI_FILIAL+DAI_COD+DAI_SEQCAR+DAI_SEQUEN+DAI_PEDIDO
	If DAI->(DbSeek(xFilial("DAI")+SC9->C9_CARGA+SC9->C9_SEQCAR+SC9->C9_SEQENT+SC9->C9_PEDIDO))
		RecLock("DAI",.F.)
		DAI->DAI_NFISCA := SF2->F2_DOC
		SerieNfId("DAI",1,"DAI_SERIE",,,, SF2->F2_SERIE )
		DAI->(MsUnlock())
		// Se possui integração OMS x CPL
		If cOmsCplInt == "1"
			DK1->(DbSetOrder(2)) // DK1_FILIAL+DK1_FILPED+DK1_PEDIDO+DK1_ITEMPE
			DK1->(DbSeek(xFilial('DK1')+SC9->C9_FILIAL+SC9->C9_PEDIDO+SC9->C9_ITEM))
			While !DK1->(Eof()) .AND. DK1->DK1_FILPED+DK1->DK1_PEDIDO+DK1->DK1_ITEMPE == SC9->C9_FILIAL+SC9->C9_PEDIDO+SC9->C9_ITEM
				RecLock('DK1',.F.)
				DK1->DK1_NFISCA := SF2->F2_DOC
				DK1->DK1_SERIE  := SF2->F2_SERIE
				DK1->(MsUnLock())
				DK1->(DbSkip())
			EndDo
		EndIf
	EndIf

	// Tratamento para Filial Operador Logistico
	If	cFilAnt <> cFilSav
		cFilAnt := cFilSav
	EndIf

RestArea(aAreaDAI)
Return
