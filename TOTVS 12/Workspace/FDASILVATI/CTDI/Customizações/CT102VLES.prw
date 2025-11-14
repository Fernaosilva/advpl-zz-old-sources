#include 'protheus.ch'
#include 'parmtype.ch'

user function CT102VLES()
Local lRet:= .F.
If MsgYesNo ("Deseja prosseguir com o estorno?","Estorno") 
lRet:= .T. 
Else 
lRet:= .F. 
Alert ("Estorno não permitido!") 
EndIf
Return lRet