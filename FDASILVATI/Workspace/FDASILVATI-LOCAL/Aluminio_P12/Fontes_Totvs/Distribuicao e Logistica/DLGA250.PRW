/*  
+---------+--------------------------------------------------------------------+
|Função   | DLGA250 - Cadastro de Produto x Zona.                              |
+---------+--------------------------------------------------------------------+
|Objetivo | Um produto pode estar em mais de uma zona. Esta amarracao          |
|         | Produto x Zona determina o fluxo de enderecamento, a medida que a  |
|         | capacidade da zona de armazenagem for esgotando.                   |
+---------+--------------------------------------------------------------------+
*/
Function DLGA250()
	AjustaSX3()
	AjustaSX7()
Return WMSA250()

Static Function AjustaSX3()
SX3->(DbSetOrder(2))
If SX3->(DbSeek('DCH_DESZON'))
	RecLock('SX3')
	SX3->X3_RELACAO := "StaticCall(WMSA250,GetDesField,A,B)"
	SX3->(MsUnlock())
EndIf
Return Nil

Static Function AjustaSX7()
SX7->(DbSetOrder(1))
If SX7->(DbSeek('DCQ_CODZON001'))
	RecLock('SX7')
	SX7->X7_CONDIC := "!Empty(M->DCH_CODZON)"
	SX7->(MsUnlock())
EndIf
Return Nil