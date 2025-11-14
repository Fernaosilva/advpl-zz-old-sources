#Include 'Protheus.ch'
#Include 'ISAMQry.ch'
#INCLUDE "FWMVCDEF.CH"

/*/{Protheus.doc} SmVldSF4
Validação da SF4

@param cField, character, campo a validar. Padrão é o retorno do ReadVar()
@param uValue, undefined, valor a validar. Padrão é o valor de cField
@return boolean, se o campo é válido

@author thiago.santos
@since 06/10/2016
@version 1.0 
/*/
Function SmVldSF4(cField, uValue)
Local lRet := .T.
Local oModel := FWModelActive()
Local nOper
Local oSF4
Local cValor
If cField == nil
	cField := ReadVar()
	cField := SubStr(cField, at(">", cField) + 1)
EndIf

//As validações abaixo só valem para o MVC
If ValType(oModel) == "O" .and. oModel:GetId() == "SM2A050MVC"
	oSF4   := oModel:GetModel("SF4MASTER")
	Default uValue := oSF4:GetValue(cField)
	nOper  := oModel:GetOperation()
	If cField == "F4_TIPO"
		If nOper == MODEL_OPERATION_INSERT
			If Empty(M->F4_COD) .Or. ((uValue == "1") == (M->F4_COD > "500"))
				cValor := SmNextF4Cod(uValue)
				If Empty(cValor)
					lRet := .F.
				Else
					oSF4:LoadValue("F4_COD", cValor)
					If (uValue == "1") == (Left(M->F4_CF,1) >= "5")
						oSF4:SetValue("F4_CF", Space(Len(M->F4_CF)))
					EndIf
				EndIf
			EndIf
		EndIf
	ElseIf SmContains(cField, "F4_DUPLIC,F4_ESTOQUE,F4_PODER3", ",")
		lRet := SmCanDel(.T.,{	{"SC6", 7, .T.},;
						{"SD2", 15, .T.},;
						{"SD1", 16, .T.},;
						{"SC8", 7, .T.},;
						{"SFM", 2, .T.},;
						{"SFM", 3, .T.} }, M->F4_COD, "SF4",, "operationDenied" ;
		,	"O campo não pode ser alterado porque este registro já foi usado na seguinte tabela: ";
		,	"Insira uma nova TES. A opção de Copiar pode ser usada para este fim")
	EndIf
EndIf

Return lRet

/*/{Protheus.doc} SmNextF4Cod
Retorna o próximo código para TES ou tipo de movimento interno

@param cTipo, character, Tipo do movimento (1 entrada, 2 saída)
@param cTab, character, Nome da tabela
@param cCampo, character, campo chave

@return character, próximo código

@author thiago.santos
@since 19/10/2016
@version 1.0 
/*/
Function SmNextF4Cod(cTipo, cTab, cCampo)
Local cRet

Default cTab   := "SF4"
Default cCampo := "F4_COD"

If cTipo == "1"
	cRet := cCampo + " <= '500'"
Else
	cRet := cCampo + " > '500'"
EndIf

#IFDEF TOP
	cRet := SmSQLGet(cTab, "MAX(" + cCampo + ")", cRet)
#ELSE
	cRet += " .and. " + FPrefix(cTab) + '_FILIAL == ?xFilial("' + cTab + '")?"

	cRet := XSELECT #(SmField(cCampo)) ;
				FROM (TAB &cTab ;
					WHERE &cRet ;
					ORDER -1) TOP 1
#ENDIF

If Empty(cRet)
	cRet := IIF(cTipo == "1", "001", "501")
Else
	cRet := Soma1(cRet)
EndIf

If cTipo == "1" .And. cRet == "501"
	SmHelp(2, "operationDenied", "Código máximo para registros de entrada já atingido!", "", "F4_TIPO")
	cRet := " "
ElseIf cTipo == "2" .And. cRet == "001"
	SmHelp(2, "operationDenied", "Código máximo para registros de saída já atingido!", "", "F4_TIPO")
	cRet := " "
EndIf

Return cRet