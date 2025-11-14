#Include 'Protheus.ch'

User Function CTBA101HI()

Local lHist := .F. 

If MsgYesNo("Deseja editar histórico?","Atenção") 
	lHist := .T. 
Else 
	lHist := .F. 
EndIf 

Return lHist