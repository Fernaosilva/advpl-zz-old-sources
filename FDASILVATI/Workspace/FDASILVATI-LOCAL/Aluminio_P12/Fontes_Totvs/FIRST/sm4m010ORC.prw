#INCLUDE "PROTHEUS.CH"

Function SM4M010ORC(cAlias, nReg, nOpc)

Return SM4M010(cAlias, nReg, nOpc)

Static Function Menudef()

Return StaticCall(SM4M010, MENUDEF, .T., .F.)