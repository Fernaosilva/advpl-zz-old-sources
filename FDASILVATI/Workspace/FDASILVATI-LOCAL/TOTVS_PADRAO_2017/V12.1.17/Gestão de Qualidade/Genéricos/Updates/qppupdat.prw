#INCLUDE "QPPUPDAT.CH"
#INCLUDE "PROTHEUS.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao	  ³ QPPUPDAT   ³ Autor ³ Robson Ramiro Oliv ³ Data ³ 16/03/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descricao ³ Funcao responsavel em atualizar o campos alterados 710x811³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		  ³ QUALITY                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function QPPUPDAT()

If Type("_Upd101")<>"U" .And. !_Upd101 //-- Executa apenas se estiver vindo da versão 811 
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Caracteristicas QK2     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	DbSelectArea("QK2")
	DbSetOrder(0)
	DbGoTop()
	
	UpDSet01(RecCount())
	
	Do While !Eof()
		UpDInc01(OemToAnsi(STR0001), .T.) //"QK2 - Atualizando Caracteristicas da Peca..."
		RecLock("QK2",.F.)
		QK2->QK2_ITEM := StrZero(Val(QK2->QK2_ITEM),Len(QK2->QK2_ITEM))
		MsUnlock()
		DbSkip()
	Enddo
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Capabilidade QKA        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	DbSelectArea("QKA")
	If FieldPos("QKA_SEQ") > 0
		DbSetOrder(0)
		DbGoTop()
		
		UpDSet01(RecCount())
		
		Do While !Eof()
			UpDInc01(OemToAnsi(STR0002), .T.) //"QKA/QKB - Atualizando Capabilidade e Resultados dimensionais..."
			RecLock("QKA",.F.)
			QKA->QKA_SEQ	:= StrZero(Val(QKA->QKA_SEQ),	Len(QKA->QKA_SEQ))
			MsUnlock()
			DbSkip()
		Enddo
	Endif	
	
	DbSelectArea("QKB")
	DbSetOrder(0)
	DbGoTop()
	
	UpDSet01(RecCount())
	
	Do While !Eof()
		UpDInc01(OemToAnsi(STR0002), .T.) //"QKA/QKB - Atualizando Capabilidade e Resultados dimensionais..."
		RecLock("QKB",.F.)
		QKB->QKB_ITEM := StrZero(Val(QKB->QKB_ITEM),Len(QKB->QKB_ITEM))
		If FieldPos("QKB_SEQ") > 0
			QKB->QKB_SEQ	:= StrZero(Val(QKB->QKB_SEQ),	Len(QKB->QKB_SEQ))
		Endif
		MsUnlock()
		DbSkip()
	Enddo
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ensaio Desempenho QKC   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	DbSelectArea("QKC")
	DbSetOrder(0)
	DbGoTop()
	
	UpDSet01(RecCount())
	
	Do While !Eof()
		UpDInc01(OemToAnsi(STR0003), .T.) //"QKC - Atualizando Ensaio Desempenho..."
		RecLock("QKC",.F.)
		QKC->QKC_ITEM := StrZero(Val(QKC->QKC_ITEM),Len(QKC->QKC_ITEM))
		If FieldPos("QKC_SEQ") > 0
			QKC->QKC_SEQ	:= StrZero(Val(QKC->QKC_SEQ),	Len(QKC->QKC_SEQ))
		Endif
		MsUnlock()
		DbSkip()
	Enddo
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Ensaio Material QKD     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	DbSelectArea("QKD")
	DbSetOrder(0)
	DbGoTop()
	
	UpDSet01(RecCount())
	
	Do While !Eof()
		UpDInc01(OemToAnsi(STR0004), .T.) //"QKD - Atualizando Ensaio Material..."
		RecLock("QKD",.F.)
		QKD->QKD_ITEM := StrZero(Val(QKD->QKD_ITEM),Len(QKD->QKD_ITEM))
		If FieldPos("QKD_SEQ") > 0
			QKD->QKD_SEQ	:= StrZero(Val(QKD->QKD_SEQ),	Len(QKD->QKD_SEQ))
		Endif
		MsUnlock()
		DbSkip()
	Enddo
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Itens do Plano de Controle QKM     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	DbSelectArea("QKM")
	DbSetOrder(0)
	DbGoTop()
	
	UpDSet01(RecCount())
	
	Do While !Eof()
		UpDInc01(OemToAnsi(STR0005), .T.) //"QKM - Atualizando Itens do Plano de Controle..."
		RecLock("QKM",.F.)
		QKM->QKM_ITEM := StrZero(Val(QKM->QKM_ITEM),Len(QKM->QKM_ITEM))
		MsUnlock()
		DbSkip()
	Enddo
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Operacoes QKK           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	DbSelectArea("QKK")
	DbSetOrder(0)
	DbGoTop()
	
	UpDSet01(RecCount())
	
	Do While !Eof()
		UpDInc01(OemToAnsi(STR0006), .T.) //"QKK - Atualizando Cadastro de Operacoes..."
	
		RecLock("QKK",.F.)
		QKK->QKK_ITEM := StrZero(Val(QKK->QKK_ITEM),Len(QKK->QKK_ITEM))
		MsUnlock()
	
		DbSkip()
	Enddo
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Fluxo do Processo QKN ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	DbSelectArea("QKN")
	DbSetOrder(0)
	DbGoTop()
	
	UpDSet01(RecCount())
	
	Do While !Eof()
		UpDInc01(OemToAnsi(STR0007), .T.) //"QKN - Atualizando Fluxo do Processo..."
		RecLock("QKN",.F.)
		QKN->QKN_ITEM	:= StrZero(Val(QKN->QKN_ITEM),	Len(QKN->QKN_ITEM))
		QKN->QKN_SEQ	:= StrZero(Val(QKN->QKN_SEQ),	Len(QKN->QKN_SEQ))
		MsUnlock()
		DbSkip()
	Enddo    
	
	DbSelectArea("QK8")
	DbSetOrder(0)
	DbGoTop()
	
	UpDSet01(RecCount())
	
	Do While !Eof()
		UpDInc01(OemToAnsi("QK8 - Atualizando Fluxo do Processo..."), .T.) //"QK8 - Atualizando Fluxo do Processo..."
		RecLock("QK8",.F.)
		QK8->QK8_SEQ	:= StrZero(Val(QK8->QK8_SEQ),LEN(QK8->QK8_SEQ))
		MsUnlock()
		DbSkip()
	Enddo
EndIf 
Return .T.