#INCLUDE "M410ACDL.ch" 
#include "rwmake.ch"   


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Funcao   ³ CBM410ACDL  º Autor ³ SigaACD            º Data ³ 30/03/2006   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Faz validacao dos itens dos PV's  		    		          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SigaACD                                                     	  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CBM410ACDL()
Local aAreaSC9 := SC9->(GetArea())
Local lRet     := .T.
If	!SuperGetMV("MV_CBPE023",.F.,.F.)
	Return lRet
EndIf
If	__cInternet == "AUTOMATICO" .OR. Istelnet()
	Return lRet
EndIf

If Upper(FunName()) == "MATA410"
	SC9->(dbSetOrder(2)) //-- C9_FILIAL+C9_CLIENTE+C9_LOJA+C9_PEDIDO+C9_ITEM
	If	SC9->(dbSeek(xFilial('SC9')+SC6->(C6_CLI+C6_LOJA+C6_NUM+C6_ITEM), .F.)) .And. !Empty(SC9->C9_ORDSEP)
		CB7->(DbSetOrder(1))
		If	CB7->(DbSeek(xFilial("CB7")+SC9->C9_ORDSEP))
			MsgBox(STR0001+SC9->C9_PEDIDO+STR0002+SC9->C9_ORDSEP,STR0003,"Stop") //"A liberacao do Pedido "###" nao pode ser alterada pois o mesmo encontra-se amarrado a Ordem de Separacao "###"Atencao"
			lRet := .F.
		Else
			RecLock("SC9",.F.)
			SC9->C9_ORDSEP := ""
			SC9->(MsUnLock())
		EndIf
	EndIf
ElseIf Upper(FunName()) == "TMKA271" .And. !Inclui
	SC9->(dbSetOrder(2)) //-- C9_FILIAL+C9_CLIENTE+C9_LOJA+C9_PEDIDO+C9_ITEM
	If	SC9->(dbSeek(xFilial('SC9')+SUA->UA_CLIENTE+SUA->UA_LOJA+SUA->UA_NUMSC5+StrZero(n,2),.F.)) .And. !Empty(SC9->C9_ORDSEP)
		CB7->(DbSetOrder(1))
		If	CB7->(DbSeek(xFilial("CB7")+SC9->C9_ORDSEP))
			MsgBox(STR0001+SC9->C9_PEDIDO+STR0002+SC9->C9_ORDSEP,STR0003,"Stop") //"A liberacao do Pedido "###" nao pode ser alterada pois o mesmo encontra-se amarrado a Ordem de Separacao "###"Atencao"
			lRet := .F.
		Else
			RecLock("SC9",.F.)
			SC9->C9_ORDSEP := ""
			SC9->(MsUnLock())
		EndIf
	EndIf
EndIf
RestArea(aAreaSC9)
Return lRet
