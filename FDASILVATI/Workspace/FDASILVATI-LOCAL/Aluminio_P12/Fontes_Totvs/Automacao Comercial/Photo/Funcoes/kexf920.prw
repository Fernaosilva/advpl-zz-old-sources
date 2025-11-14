#include "RWMAKE.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ KEXF920  บAutor  ณRonaldo Ricardo     บ Data ณ  10/07/02   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Ponto de entrada apos a liberacao dos itens do pedido de   บฑฑ
ฑฑบ          ณ venda para gravar o numero do envelope, porque na alteracaoบฑฑ
ฑฑบ          ณ do pedido o SC9 e apagado.								  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Especifico KODAK 			                        	  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function KEXF920()

Local _cNumPed := Space(6)
Local _aArea   := GetArea()
Local _aAreaSC6:= SC6->(GetArea())
Local _aAreaSC9:= SC9->(GetArea())
Local lKMTA410T:= ExistBlock("KMTA410T")

_cNumPed := SC5->C5_NUM

DbSelectArea("SC6")
DbSetOrder(1)
If DbSeek(xFilial("SC6")+_cNumPed)
	
	While !SC6->(Eof()) .And. SC6->C6_FILIAL == xFilial("SC6") .And. SC6->C6_NUM == _cNumPed
		
		If !Empty(SC6->C6_ENVELO)
			DbSelectArea("SC9")
			DbSetOrder(1)
			If DbSeek(xFilial("SC9")+SC6->C6_NUM+SC6->C6_ITEM)
				RecLock("SC9",.F.)
				SC9->C9_ENVELO := SC6->C6_ENVELO
				MsUnLock()
			EndIf
		EndIf
		
		DbSelectArea("SC6")
		DbSkip()
		
	End
	
EndIf



RestArea(_aAreaSC6)
RestArea(_aAreaSC9)
RestArea(_aArea)

If lKMTA410T
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณo ponto de entrada de customizacoes de erp sera ณ
	//ณ executado. 									   		  ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	KMTA410T()
EndIf

Return