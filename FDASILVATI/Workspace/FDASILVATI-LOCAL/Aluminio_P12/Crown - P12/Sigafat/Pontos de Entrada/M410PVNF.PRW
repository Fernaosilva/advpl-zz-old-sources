#include "rwmake.ch"   

User Function M410PVNF()    

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o     M410PVNF  ³ Autor ³ Alex Borges             ³ Data ³21/08/2014   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o  ³ PE para validação. Executado antes de geração de NF's          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso       ³ Crown                                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges³21/08/2014³ Chamado 298106. Não permitir faturar um pedido com  ³±±
±±³           ³          ³emissao ao mes anterior.                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß 
*/

_aAreaSC5 := SC5->(GetArea())
_aAreaSC6 := SC6->(GetArea())
lRet      := .T.

If Alltrim(FunName()) == "MATA461" 
	cFil  := SC5->C5_FILIAL
	cNum  := SC5->C5_NUM
	
	dbSelectArea("SC6")
	dbSetOrder(1)
	If dbSeek(cFil+cNum)
		While (!eof()) .AND. cFil = SC6->C6_FILIAL .AND. cNum = SC6->C6_NUM
			IF SC6->C6_PRODUTO >= '402098000' .AND. SC6->C6_PRODUTO <= '402098999'
			  lRet := .T.
			Else                                      
			  If ctod("01/"+substr(dtoc(SC5->C5_EMISSAO),4,8)) < ctod("01/"+substr(dtoc(ddatabase),4,8))
			     MsgInfo("Pedido gerado em meses anteriores do mes corrente, solicitar outro pedido para comercial.", "Informacao")
			     lRet := .F.
			     Exit
			  Endif    
			Endif
			SC6->(dbSkip())
	    EndDo
	EndIf
EndIf

RestArea(_aAreaSC5)
RestArea(_aAreaSC6)

Return lRet
