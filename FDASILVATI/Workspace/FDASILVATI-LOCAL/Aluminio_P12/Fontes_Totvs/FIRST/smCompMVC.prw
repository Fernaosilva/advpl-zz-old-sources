#Include 'Protheus.ch'
#Include 'ISAMQRY.ch'


/*/{Protheus.doc} smCompMVC
Compara dois valores para saber se é necessária a alteração
	
@author thiago.santos
@since 15/08/2015
@version 1.0

@param uValue1, unknown, Valor a ser tratado
@param uValue2, character, Campo no Sistema
@param cKey, character, nome da chave a ser exibida em mensagens de erro, caso ocorra
@param oMyModel, object, Nome do modelo grid para informe de item em erro, caso ocorra

@return boolean, true se os campos são diferentes
/*/
Function smCompMVC(uValue1, uValue2, cKey, oMyModel)
Local lRet       := .T.
Local cT1        := ValType(uValue1)
Local cT2        := ValType(uValue2)
Local cAux

If cT1 == "C"
	If cT1 != cT2
		SMTHROW TYPE "MVCERROR" ERROR SmErrREST("Tipo inválido", "O tipo correto é 'Caracter'", cKey, GetItem(oMyModel))
	EndIf
	lRet :=	!(SmNoAcento(Alltrim(uValue1)) == SmNoAcento(Alltrim(uValue2)))
Else
	If cT1 == "D" .And. cT2 == "C"
		cAux := StrTran(uValue2, "-", "")
		If Empty(cAux) .Or. (Len(cAux) == 8 .And. IsNumeric(cAux))
			If cAux == "00000000" .Or. Empty(cAux)
				uValue2 := STOD("")
			Else
				uValue2 := STOD(cAux)
				If uValue2 == STOD("")
					SMTHROW TYPE "MVCERROR" ERROR SmErrREST("Valor inválido", "O valor deve ser uma data no formato 'aaaaMMdd'", cKey, GetItem(oMyModel))
				EndIf
			EndIf
			cT2 := "D"
		Else
			SMTHROW TYPE "MVCERROR" ERROR SmErrREST("Valor inválido", "O valor deve ser uma data no formato 'aaaaMMdd'", cKey, GetItem(oMyModel))
		EndIf
	EndIf
	If cT1 != cT2
		SMTHROW TYPE "MVCERROR" ERROR SmErrREST("Tipo inválido", "O tipo correto é '" + GetTipo(cT1) + "'", cKey, GetItem(oMyModel))
	EndIf
	lRet :=	(uValue1 != uValue2)
EndIf

Return lRet

/*/{Protheus.doc} GetTipo
Retorna a descrição do tipo de acordo com a letra que o representa
	
@author thiago.santos
@since 15/08/2015
@version 1.0

@param cTipo, character, letra que representa o tipo

@return character, descrição do tipo
/*/
Static Function GetTipo(cTipo)
Local cRet := "Caracter"

do case
	case cTipo == "D"
		cRet := "data"
	case cTipo == "C"
		cRet := "caracter"
	case cTipo == "N"
		cRet := "numérico"
	case cTipo == "L"
		cRet := "lógico"
end case

Return cRet

/*/{Protheus.doc} GetItem
retorna a identificação do item em um modelo grid
	
@author thiago.santos
@since 15/08/2015
@version 1.0

@param oMyModel, object, modelo do tipo grid a ser tratado

@return character, a identificação do item, ie, o valor de seu campo unique
/*/
Static Function GetItem(oMyModel)
Local cAux

If !Empty(oMyModel)
	cAux := oMyModel:GetValue(oMyModel:aHeader[oMyModel:aUnique[1], 2])
EndIf

Return cAux
