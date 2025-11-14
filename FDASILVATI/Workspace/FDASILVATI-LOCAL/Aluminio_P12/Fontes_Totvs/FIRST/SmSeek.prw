#INCLUDE "PROTHEUS.CH"

Static lIsRemote := (GetRemoteType() != -1)

Function SmSeek(cChave, lSoft)
Local cBuffKey
Local lRet := .T.
Default lSoft := .F.

If lisRemote
	lRet := dbSeek(cChave, lSoft)
ElseIf Empty(cBuffKey := SmRestBuff("SMSEEK_" + Alias())) .Or. !(cBuffKey == cChave) .Or. !Found() .Or. !(&(IndexKey()) = cChave)
	lRet := dbSeek(cChave, lSoft)
	If lRet
		SmRestBuff("SMSEEK_" + Alias(), cChave)
	EndIf
Endif

Return lRet