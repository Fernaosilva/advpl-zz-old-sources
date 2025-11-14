#include 'protheus.ch'
#include 'parmtype.ch'

user function MT710EXP()

Local cProd    := ParamIxb[1] 
Local cOpc     := ParamIxb[2] 
Local cRevisao := ParamIxb[3] 
Local nQuant   := ParamIxb[4] 
local lRet := .T. 

If cProd = "DA0001"
	lRet:= .F.
EndIf
	
// Validações do usuário
Return lRet	
