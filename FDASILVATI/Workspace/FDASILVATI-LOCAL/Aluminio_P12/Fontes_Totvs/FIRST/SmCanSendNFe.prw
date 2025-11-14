#Include 'Protheus.ch'

Function SmCanSendNFe(cAlias)
Local cPref := FPrefix(cAlias)
Local lRet  := .F.

If (cAlias)->(&(cPref+"_STATUS != '2'"))
	If (cAlias)->(&(cPref+"_ESPECIE == 'SPED '"))
		lRet := (cAlias)->(&("(Empty(" + cPref + "_FIMP) .Or. " + cPref ;
				+ "_FIMP != 'S')"+IIF(cAlias == "SF1", " .And. " + cPref + "_FORMUL == '1'", "")))
	ElseIf cAlias == "SF2" .And. (cAlias)->(&(cPref+"_ESPECIE == 'RPS  '"))
		lRet := (cAlias)->(&("Empty(" + cPref + "_FIMP) .Or. " + cPref ;
				+ "_FIMP != 'S'"))
	EndIf
Endif

Return lRet