#Include 'Protheus.ch'
#include "error.ch"
#include "ISAMQry.ch"

Static __Error := {}

Function SmTry()

Return Try__()

Static Function Try__()

aAdd(__Error, {ErrorBlock({|oError| TryBegin(oError) }), nil, .T.})

Return

Function SmCatch()

Return Catch__()

Static Function Catch__()
Local oRet
Local oJson

If !Empty(__Error)
	oRet := aTail(__Error)[2]

	If ValType(oRet) == "O"
		ErrorBlock(aTail(__Error)[1])
		aTail(__Error)[3] := .F.
	
		If FWJsonDeserialize(oRet:Description, @oJson, 1, .F.) .and. ValType(oJson) == "O"
			oRet:args := oJson
			If smAttIsOf(oJson, "DESCRIPTION")
				oRet:Description := oJson:Description
			ElseIf smAttIsOf(oJson, "ERROR")
				oRet:Description := oJson:Error
			Endif
		EndIf
	EndIf
EndIf

Return oRet

Function smAttIsOf(oJson, cProperty)
Local lRet

If !SmSafeExec("AttIsMemberOf", {oJson, cProperty}, @lRet)
	lRet := .F.
EndIf

Return lRet

Function SmEndTry()

Return EndTry__()

Static Function EndTry__()
If aTail(__Error)[3]
	ErrorBlock(aTail(__Error)[1])
EndIf

aSize(aTail(__Error), 0)
aSize(__Error, Len(__Error) - 1)

Return

Static Function TryBegin(oError)
Local lRet := .F.

If oError:GenCode == EG_NOALIAS .And. ErrChkfile(oError:Operation)
	lRet := .T.
Else
	remCaughts()
	aTail(__Error)[2] := oError
	break
Endif

Return lRet

Function IsUserError(oError)

Return (oError:GenCode == 56)

Static Function remCaughts()

//Isso trata chamadas de throw executadas dentro de catchs, para não deixar nada na pilha de controle
While Len(__Error) > 0 .And. !aTail(__Error)[3]
	aSize(__Error, Len(__Error) - 1)
End

Return

Function SmTrtMsgErr(oErr)

Return IIF(IsUserError(oErr), oErr:Description, oErr:ErrorStack)

Function SmErrType(oErr)
Local cRet := "UNKNOWN"
If ValType(oErr:ARGS) == "O"
	If smAttIsOf(oErr:ARGS, "TYPE")
		cRet := oErr:ARGS:TYPE
	ElseIf !Empty(oErr:ARGS[#"TYPE"])
		cRet := oErr:ARGS[#"TYPE"]
	Endif
EndIf

Return cRet

Function SmJsException(cError, cType, cField, cItem)
Local cRet := '{'

cRet += ',"Message":' + SmTrimJson(cError)

If Empty(cType)
	cRet += ',"Type":' + SmTrimJson(cType)
EndIf

If Empty(cField)
	cRet += ',"Field":' + SmTrimJson(cField)
EndIf

If Empty(cItem)
	cRet += ',"Item":' + SmTrimJson(cItem)
EndIf

cret += '}'

Return cRet