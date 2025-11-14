#Include "Rwmake.ch"
#include "KEXF390.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKEXF390  บ Autor ณKelly Christine     บ Data ณ18/11/2000   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Ponto de Entrada que Atualiza na Matriz AITENSPA2 os Itens บฑฑ
ฑฑบ          ณ que foram cancelados.                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ KODAK	                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function KEXF390( nItem , cCodProd )
                                        
Local _nX, _nP
Local _nItPos := nItem + 1

//Marca que este Item foi Deletado para ser apagado no KEXFA30
aItensPA2[nItem][8] := "S"

//Verifica se e'um brinde para deixar livre na finalizacao da venda
If !Empty(aItensPA2[nItem][10])
	aItensPA2[nItem][9] := "S"
EndIf

For _nX := 1 To Len(aItensPA2)
	If aItensPA2[_nX,10] == cCodProd+StrZero(nItem,3) .And. aItensPA2[_nX,8] # "S"
	
		aItensPA2[_nX,9] := "D"		//marca que este item e'um brinde que deverแ ser excluido 
									//para nao permitir fechar a venda sem exclui-lo
		MsgAlert(OemToAnsi(STR0001)+StrZero(_nX,3),OemtoAnsi(STR0002))
		//"ษ necessแrio excluir tamb้m o brinde no item : " ### "Atencใo" 
		Exit
	EndIf
Next _nX

Return