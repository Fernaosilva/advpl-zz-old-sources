/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ MSD2520  ºAutor  ³                    º Data ³             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ EXCLUI MOVIMENTO DE DEVOLUCAO DE GRAOS   (MATA520)         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Excluir movimentacao de dedolucao de graos (saida)         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

*/
Template Function MSD2520()

Local aAreaAtu := GetArea()
Local aAreaLEW := {}

If HasTemplate("COL")

	If Posicione("SB1",1,xFilial("SB1")+SD2->D2_COD,"B1_GRAO")$"1|3"
		dbSelectArea("LEW")
		aAreaLEW := GetArea()
		dbSetOrder(1)
		If MsSeek(xFilial("LEW")+SD2->D2_DOC+SD2->D2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA+SD2->D2_COD)
			Whi
		EndIf
	EndIf	
		
	
	If SD2->D2_TIPO == "B"
		DbSelectArea("LBT")
		DbSetOrder(4) // LBT_FILIAL+LBT_NFSAID+LBT_DATA
		DbSeek(xFilial("LBT")+SD2->D2_DOC)
		While !Eof() .And. (xFilial("LBT") == LBT->LBT_FILIAL) .And. (SD2->D2_DOC == LBT->LBT_NFSAID)
			If SD2->D2_CLIENTE+SD2->D2_LOJA+SD2->D2_SERIE == LBT->LBT_FORNECE+LBT->LBT_LOJA+LBT->LBT_SESAID
				RecLock("LBT",.F.)
				DbDelete()
				MsUnlock()
			ENDIF
			DbSkip()
		END
		
	Endif     
	// Restaura a area original
	RestArea(aAreaAtu)
EndIf	

Return Nil