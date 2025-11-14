#include "Protheus.ch"

User Function CRWSCRB0()

Local _cRetorno
Local _AreaAtu := GetArea()
Local _AreaSC7 := SC7->(GetArea())
Local _AreaSC1 := SC1->(GetArea())

LOCAL 	_XPTO := 1

_cRetorno := " "

DbSelectArea("SC7")
DbSetOrder(1)
DbSeek( xFilial("SC7") + Alltrim(SCR->CR_NUM) , .T. )

If SC7->C7_TIPO == 1
   If Empty(SC7->C7_NUMSC)
      _cRetorno := SC7->C7_CRWSOLI
   Else
      DbSelectArea("SC1")
      DbSetOrder(1)
      DbSeek(xFilial("SC1")+SC7->C7_NUMSC)
      _cRetorno := SC1->C1_SOLICIT
   Endif
ElseIf SC7->C7_TIPO == 2
   _cRetorno := SC7->C7_CRWSOLI
Endif

RestArea(_AreaSC1)
RestArea(_AreaSC7)
RestArea(_AreaAtu)

Return(_cRetorno)
//Return("TESTE")