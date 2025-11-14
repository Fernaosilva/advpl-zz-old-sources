#include 'totvs.ch'
#include 'protheus.ch'
#include 'parmtype.ch'  
#include 'Topconn.ch'

User Function PMPVLDT()

Local dData := M->HC_DATA
Local lRet := .F.

IF Inclui
	If DateDiffMonth(DDATABASE,dData)>=5
	lRet:= .T.
	Else
	MsgAlert("Data fora do Padrão.")
	EndIF
End If

IF Altera
	If DateDiffMonth(DDATABASE,dData)>=4
	lRet:= .T.
	Else
	MsgAlert("Data fora do Padrão.")
	EndIF
End If


Return lRet
