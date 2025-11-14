#include 'protheus.ch'
#include 'parmtype.ch'

user function CTB102ESTL()
// nopc = 5 -> exclusao// nopc = 6 -> estorno
Local nOpc := ParamIXB[1] 
Local lRet   := .T. 

If nOpc == 5	
	If Aviso("Atencao -", "Confirma exclusao de lançamento", {"Sim","Nao"} )!= 1		
		lRet := .F.	
	EndIf
elseif nOpc == 6	
	MsgInfo("Chegamos até aqui CTB102ESTL")
	If Aviso("Atencao -", "Confirma estorno de lançamento", {"Sim","Nao"} )!= 1		
		lRet := .F.	
	EndIf
EndIf 
Return( lRet )	
