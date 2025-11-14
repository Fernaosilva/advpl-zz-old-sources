#Include "Totvs.ch"
#Include "TopConn.ch"
#Include "TbiConn.ch"

USER FUNCTION MT120PCOK()
Local lOk := .T.

U_WFW120P()

If !MsgYesNo("Deseja validar este ponto de entrada MT120PCOK?")           
lOk := .F.
Endif 

Return lOk