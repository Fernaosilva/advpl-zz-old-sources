#Include "PROTHEUS.CH"  
#Include "DLGA030.CH"
#INCLUDE "FWMVCDEF.CH"
/*
+---------+--------------------------------------------------------------------+
|Função   | DLGA030 - Cadastro de Sequencia de Abastecimento                   |
+---------+--------------------------------------------------------------------+
|Autor    | Jackson Patrick Werka                                              |
+---------+--------------------------------------------------------------------+
|Data     | 05/12/2000                 |Revisão  | 21/08/2014                  |
+---------+--------------------------------------------------------------------+
|Objetivo | Este programa tem por objetivo cadastrar as informações relativas  |
|         | a sequencia de abastecimento dos produtos, ou seja, a forma como   |
|         | os produtos são endereçados e expedidos.                           |
+---------+--------------------------------------------------------------------+
*/
Function DLGA030()
   AjustaSX3()
Return WMSA030()

Static Function AjustaSX3()

SX3->(DbSetOrder(2))
If SX3->(DbSeek('DC3_DESEST'))
   RecLock('SX3')
   SX3->X3_RELACAO := '' //StaticCall(WMSA030,GetDesField,A,B)'
   SX3->(MsUnlock())
EndIf

If SX3->(DbSeek('DC3_DESNOR'))
   RecLock('SX3')
   SX3->X3_RELACAO := '' //StaticCall(WMSA030,GetDesField,A,B)'
   SX3->(MsUnlock())
EndIf

If SX3->(DbSeek('DC3_TPESTR'))
   RecLock('SX3')
   SX3->X3_WHEN  := '' //StaticCall(WMSA030,WhenField,A,B)'
   SX3->X3_VALID := '' //StaticCall(WMSA030,ValidField,A,B,C)'
   SX3->(MsUnlock())
EndIf

If SX3->(DbSeek('DC3_TPESTR'))
   RecLock('SX3')
   SX3->X3_WHEN  := '' //StaticCall(WMSA030,WhenField,A,B)'
   SX3->X3_VALID := '' //StaticCall(WMSA030,ValidField,A,B,C)'
   SX3->(MsUnlock())
EndIf

If SX3->(DbSeek('DC3_TIPREP'))
   RecLock('SX3')
   SX3->X3_WHEN  := '' //StaticCall(WMSA030,WhenField,A,B)'
   SX3->(MsUnlock())
EndIf

If SX3->(DbSeek('DC3_PERREP'))
   RecLock('SX3')
   SX3->X3_WHEN  := '' //StaticCall(WMSA030,WhenField,A,B)'
   SX3->(MsUnlock())
EndIf

If SX3->(DbSeek('DC3_PERAPM'))
   RecLock('SX3')
   SX3->X3_WHEN  := '' //StaticCall(WMSA030,WhenField,A,B)'
   SX3->(MsUnlock())
EndIf

If SX3->(DbSeek('DC3_REABAS'))
   RecLock('SX3')
   SX3->X3_VALID := '' //StaticCall(WMSA030,ValidField,A,B,C)'
   SX3->(MsUnlock())
EndIf

Return