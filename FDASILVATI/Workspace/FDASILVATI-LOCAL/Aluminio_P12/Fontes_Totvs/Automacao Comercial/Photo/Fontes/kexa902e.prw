#INCLUDE "KEXA902E.ch"
#include "PROTHEUS.CH"
#include "FILEIO.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณKEXA902E  บAutor  ณRonaldo Ricardo     บ Data ณ  10/03/03   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณSub-menu para selecionar entre captacao/estorno ou precifi- บฑฑ
ฑฑบ          ณcacao/estorno.                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAP5 - KRMS - MICROTERMINAL VERSAO DLL                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function KEXA902E(_cTipo)

Local _cOp

TerCBuffer()

While .T.
	
	_cOp := SubMenu(_cTipo)
	
	If TerEsc()
		Exit
	Endif
	
	If _cTipo == "C"
		If AllTrim(Upper(_cOp)) == "C"
			KEXA902A()
		ElseIf AllTrim(Upper(_cOp)) == "E"
			KEXA902F("R")
		Else
			NaoDisp()
		EndIf
	Else
		If AllTrim(Upper(_cOp)) == "P"
			KEXA902B()
		ElseIf AllTrim(Upper(_cOp)) == "E"
			KEXA902F("P")
		Else
			NaoDisp()
		EndIf
	EndIf
	_cOp := " "
	
End

Return nil
**************************
Static Function NaoDisp()

TerCls()
TerCBuffer()
TerSay(00,00,STR0001) //"Opcao nao disponivel..."
TerInkey(0)

Return nil
**************************
Static Function SubMenu(_cTp)

Local cOpcao := Space(01)

TerCls()
TerCBuffer()

If _cTp == "C"
	TerSay(00,00,STR0002) //"Captacao  Estorno"
Else
	TerSay(00,00,STR0003) //"Precificacao  Estorno"
EndIf

While !(Alltrim(Upper(cOpcao)) $ "CPE")
	If TerEsc()
		Exit
	Endif
	cOpcao := TerInkey(0)
End

Return cOpcao