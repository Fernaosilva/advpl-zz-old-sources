#include "Protheus.ch"
User Function MYFINAL()
Local cStr, cStr1, lLogOff, lLogin

cStr    := PARAMIXB[1]
cStr1   := PARAMIXB[2]
lLogOff := PARAMIXB[3]
lLogin  := PARAMIXB[4]

If !lLogOff .And. !lLogin .And. !IsInCallStack("APSDU") .And. !IsInCallStack("MPSDU")
    MsgStop("O programa executou uma ação inesperada e será fechado. Verifique a mensagem de erro:"+CRLF+cStr+CRLF+cStr1)
    UserException(	" * * * * * * * * * * * * * * * * * * * * * * * * * * * * * *" +CRLF+;
					" * * * * * * * * * * * * * * * * * * * * * * * * * * * * * *" +CRLF+;
					" * * ATENÇÃO!!! FINAL EXECUTADO INESPERADAMENTE !!!! * * * *" +CRLF+;
					" * * * * * * * * * * * * * * * * * * * * * * * * * * * * * *" +CRLF+;
					" * * * * * * * * * * * * * * * * * * * * * * * * * * * * * *" +CRLF+;
                    cStr+CRLF+cStr1+;
                    " * * * * * * * * * * * * * * * * * * * * * * * * * * * * * *" )
EndIf

Return .T.