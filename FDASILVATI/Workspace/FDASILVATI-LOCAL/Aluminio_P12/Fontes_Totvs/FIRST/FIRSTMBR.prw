#Include 'Protheus.ch'

Function MbrFunName(cFunName)
Local cRet      := ""
cFunName := Upper(cFunName)

Do case
	Case cFunName == "M010VISU"
		cRet := "SM1M010"
	Case cFunName == "M1A010AXP"
		cRet := "SM1A010"
	Case cFunName == "M4M010PED"
		cRet := "SM4M010"
	Case cFunName == "M4M010ORC"
		cRet := "SM4M010"
EndCase

Return cRet

Function SmOpcDesc(nOpc)
Local cDesc

If nOpc == 1
	cDesc := "Visualizar"
ElseIf nOpc == 3
	cDesc := "Incluir"
ElseIf nOpc == 4
	cDesc := "Alterar"
ElseIf nOpc == 5
	cDesc := "Excluir"
EndIf

Return cDesc