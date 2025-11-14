#include 'Protheus.ch'

Function SmSM4Template()
Local lSimples  := GetMV("MV_SIMPLES", .F., "N") == "S"

If lSimples .AND. FindMsgPdr()
	AddFormula()
EndIf

Return


Static Function FindMsgPdr()
Local lRet := .F.
Local aArea := GetArea()

DbSelectArea("SM4")
DbSetOrder(1)
DbGoTop()
ApplyFilter("M4_FILIAL == '" + xFilial("SM4") + "' .And. UPPER('MsgSimples(') $ UPPER(M4_FORMULA)")

lRet := EOF()

DbClearFilter()

RestArea(aArea)
Return lRet


Static Function AddFormula()
Local aArea := GetArea()
Local cCodigo := ""

DbSelectArea("SM4")
DbSetOrder(1)
ApplyFilter("M4_FILIAL == '" + xFilial("SM4") + "'")
DbGoBottom()
cCodigo := ProximoCodigo(Alltrim(SM4->M4_CODIGO))
If !EMPTY(cCodigo)
	RecLock("SM4",.T.)
	SM4->M4_FILIAL 	:= xFilial("SM4")
	SM4->M4_CODIGO 	:= cCodigo
	SM4->M4_DESCR  	:= "MSG PADRAO SIMPLES NACIONAL"
	SM4->M4_FORMULA	:= "MsgSimples()"
	MsUnLock()
EndIf

RestArea(aArea)
Return

Static Function ProximoCodigo(cCod)
Local cRet := ""
DEFAULT cCod := "000"

If isNumeric(cCod) .AND. cCod != "999"
	cRet := STRZERO(VAL(cCod) + 1,3)
EndIf

Return cRet