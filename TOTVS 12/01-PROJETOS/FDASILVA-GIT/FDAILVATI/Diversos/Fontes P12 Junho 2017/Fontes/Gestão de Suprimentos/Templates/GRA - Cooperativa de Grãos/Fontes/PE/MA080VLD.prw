#Include "RwMake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ MA080VLD ºAutor  ³ Julio Cesar        º Data ³ 23/02/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Cria a opercao, na tabela IO, qdo eh craido ou alterado    º±±
±±º          ³ algum codigo de TES.                                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Template de Cooperativa de Graos                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function MA080VLD()

Local __nOpc     := ParamIxb[1]
Local __aAreaAtu := GetArea()
Local __aAreaSX5 := {}
Local __cCodOp   := ""

If __nOpc == 3
	__cCodOp := M->F4_CODIGO  
Else 
	__cCodOp := SF4->F4_CODIGO
EndIf                      

dbSelectArea("SX5")
__aAreaSX5 := GetArea()
dbSetOrder(1)
If !MsSeek(xFilial("SX5")+"IO"+__cCodOp)
	RecLock("SX5",.T.)
	X5_FILIAL := xFilial("SX5")
	X5_TABELA := "IO"
	X5_CHAVE  := __cCodOp
Else
	RecLock("SX5",.F.)
EndIf

// Campos comuns a alteracao e inclusao
X5_DESCRI := M->F4_TEXTO
X5_DESCSPA:= M->F4_TEXTO
X5_DESCENG:= M->F4_TEXTO
MsUnLock()
                        
// Restaura a area original
RestArea(__aAreaAtu)

Return(.T.)