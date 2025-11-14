#Include "Protheus.ch"
#Include "rwmake.ch"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao   ³ A100DEL   ³ Autor ³ Materiais     ³ Data ³25/11/2014³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Ponto de entrada A100DEL, para validar se prossegue ³±±
±±³          ³ ou nao com a exclusao do Documento de Entrada       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Template ³ DCL-EST                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Template Function A100DEL()

Local lRet     := .T.
Local aAreaSD1 := SD1->(GetArea())
Local aAreaSF4 := SF4->(GetArea())
Local cChave   := SF1->(F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA)

If HasTemplate("DCLEST")
	SD1->(DbSetOrder(1))
	If SD1->(MsSeek(xFilial("SD1")+cChave))
		While cChave == SD1->(D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA)
			If SF4->(MsSeek(xFilial("SF4")+SD1->D1_TES)) .And. SF4->F4_ESTOQUE == "S"
				lRet := T_ValEstDcl(SD1->D1_COD,SD1->D1_LOCAL,SD1->D1_QUANT,SD1->D1_DTDIGIT,1)
			EndIf
			SD1->(dbSkip())
		EndDo
	Else
		lRet := .F.
	EndIf
EndIf

RestArea(aAreaSD1)
RestArea(aAreaSF4)

Return lRet

