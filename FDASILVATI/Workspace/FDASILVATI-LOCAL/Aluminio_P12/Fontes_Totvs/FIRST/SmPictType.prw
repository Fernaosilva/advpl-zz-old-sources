#Include 'Protheus.ch'

Function SmPictType(cPicture)
Local cRet := "none"

If cPicture == "@R 99999-999"
	cRet := "CEP"
ElseIf cPicture == "@E 999.99"
	cRet := "decimal6_2"
ElseIf cPicture == "@E 99.99"
	cRet := "percentual"
ElseIf cPicture == "@E 999,999,999.99"
	cRet := "decimal12_2"
ElseIf cPicture == "@E 99,999,999.99999"
	cRet := "decimal14_5"
ElseIf cPicture == "@E 99,999,999,999.99999"
	cRet := "decimal17_5"
ElseIf cPicture == "99999.99"
	cRet := "decimal8_2"
ElseIf cPicture == "@E 999,999.9999"
	cRet := "decimal11_4"
ElseIf cPicture == "@E 999,999,999,999.99"
	cRet := "decimal15_2"
EndIf


Return cRet