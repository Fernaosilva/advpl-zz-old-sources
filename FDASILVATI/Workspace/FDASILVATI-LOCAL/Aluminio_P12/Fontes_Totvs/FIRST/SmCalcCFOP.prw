#INCLUDE "PROTHEUS.CH"
#INCLUDE "ISAMQry.CH"


Main Function tstCalcCFOP()

MsgInfo("1101 SP RJ: " + SmCalcCFOP("1101", "", "SP", "RJ"))

MsgInfo("1101 RJ RJ: " + SmCalcCFOP("1101", "", "RJ", "RJ"))

MsgInfo("1101 EX RJ: " + SmCalcCFOP("1101", "", "EX", "RJ"))

MsgInfo("5101 SP RJ: " + SmCalcCFOP("5101", "", "SP", "RJ"))

MsgInfo("5101 RJ RJ: " + SmCalcCFOP("5101", "", "RJ", "RJ"))

MsgInfo("5101 EX RJ: " + SmCalcCFOP("5101", "", "EX", "RJ"))

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} SmCalcCFOP

Calcula o CFOP correto baseado em um CFOP base, e uma UF

@param cCfo, character, CFOP
@param cIE, character, IE
@param cUF, character, UF
@param cUFEmp, character, UF da filial atual
@param cTpComp, character, tipo de complemento (padrão "")

@return  character, o CFOP resultante
@author thiago.santos
@since 15/12/2016
@version 1.0
/*/
//-------------------------------------------------------------------
FUNCTION SmCalcCFOP(cCfoNorm, cCfoDevol, cTipoNF, cIE, cUF, cUFEmp, cTpComp)
Local cCfo      := IIF(cTipoNF != "2" .Or. Empty(cCfoDevol), cCfoNorm, cCfoDevol)
Local lInscrito
Local cRestoCfo
Local cRetCF

If Empty(cIE) .And. Empty(cUF)
	cRetCF := cCfo
ElseIf cPaisLoc !="BRA"
	cRetCF := Alltrim(cCfo)
ElseIf SubStr(cCfo,1,3) == "999" .Or. SubStr(cCfo,1,3) == "000" .Or. SubStr(cCfo,1,4) $ "1601#1602#5601#5602"
	cRetCF := cCfo
Else
	Default cTpComp := ""
	lInscrito := !(Empty(cIE).Or."ISENT" $ Upper(cIE))
	cRestoCfo := SubStr(cCfo, 2)
	If Left(cCfo, 4) <= "5000"
		If cUF == "EX"
			cRetCF := "3"
		ElseIf cUF == cUFEmp
			cRetCF := "1"
		Else
			cRetCF := "2"
		EndIf
	Else
		If cUF == cUFEmp
			cRetCF := "5"
		ElseIf cUF == "EX"
			cRetCF := "7"
		Else
			cRetCF := "6"
		EndIf
	
		If (Empty(cIE) .Or. "ISENT" $ Upper(cIE)) .And. cRetCF != "7"
			If AllTrim( cRestoCfo ) == "102"
				//Caso seja operacao interestadual para nao inscritos
				//altera o final do CFO de 102 para 108				
				cRestoCfo := Padr("108", Len(cRestoCfo))
			ElseIf AllTrim( cRestoCfo ) == "101"
				//Caso seja operacao interestadual para nao inscritos
				//altera o final do CFO de 101 para 107				
				cRestoCfo := Padr("107", Len(cRestoCfo))
			EndIf
		EndIf
	EndIf

	//Tratamento para Complemento de Frete
	If cTpComp == "F"
		cRetCF += IIf(SubStr(cCfo,2,3)$"351/352/353/354/355/356",SubStr(cCfo,2,3),"352")
	Else
		cRetCF += cRestoCfo
	EndIf
EndIf

// Ajuste do CFO para fora do estado quando for 4 digitos
If Left(cRetCf,4) == "6405"
	cRetCf := Padr("6404", Len(cCfo))
Endif

Return cRetCf