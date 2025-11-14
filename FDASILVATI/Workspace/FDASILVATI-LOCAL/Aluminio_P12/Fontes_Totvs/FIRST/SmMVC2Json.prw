#Include 'Protheus.ch'
#Include 'ISAMQry.ch'
#INCLUDE "FWMVCDEF.CH"

static __bValue
static __cModelSim

/*/{Protheus.doc} SmMVC2Json
Função para preencher o json a partir de um objeto MVC

@param oModel, object, modelo a ser lido
@param aFormModel, array, informações do layoutMVC para fazer o de para
@param cModel, character, nome do submodelo principal
@param cModelSim, character, nome do submodelo sendo simulado
@param bValue, code block, bloco de código a ser usado por campo (opcional)

@author thiago.santos
@since 15/08/2015
@version 1.0
/*/
Function SmMVC2Json(oModel, aFormModel, cModel, cModelSim, bValue)
Local aRet
Private INCLUI := (oModel:GetOperation() == MODEL_OPERATION_INSERT)
Private ALTERA := (oModel:GetOperation() == MODEL_OPERATION_UPDATE)

__bValue := bValue
__cModelSim := cModelSim

aRet := MVC2Json(oModel:GetModel(cModel), aFormModel, oModel)
__bValue := nil
__cModelSim := nil

Return aRet

/*/{Protheus.doc} MVC2Json
Função auxiliar para preencher o json a partir de um objeto MVC
	
@param oCurrent, object, submodelo atual
@param aFormModel, array, informações do layoutMVC para fazer o de para
@param aRet, object, objeto json que terá o subretorno
@param cSimulation, character, cláusula de execução de simulação (para campos, não para submodelos)

@author thiago.santos
@since 15/08/2015
@version 1.0
/*/
Static Function MVC2Json(oCurrent, aFormModel, oModel, aRet, cSimulation, cPrefix)
Local nLen := Len(.aFormModel:aKeys)
Local nI
Local cKey
Local cJsonKey
Local oErr
Local cPrefix2

Default aRet := .Array(#)

mvc2mem(oCurrent)

For nI := 1 To nLen
	cKey := .aFormModel:aKeys[nI]
	cJsonKey := .aFormModel:aValues[nI]
	If ValType(cJsonKey) == "C" //Se for string, é campo
		cJsonKey := Getkey2(cJsonKey)
		If RESTHasField(cJsonKey, cPrefix) .And. !SmContains(cJsonKey, "delete,update,add", ",")
			If !Empty(cJsonKey)
				TRY
					GetValue(aRet, oCurrent, cJsonKey, cKey, cSimulation, oModel)
				CATCH TO oErr
					ConOut(oErr:ErrorStack)
					SMTHROW TYPE "INVALIDLAYOUT" ERROR "Campo: " + cKey + ", campo no json: " + cJsonKey + ": " + oErr:Description
				ENDTRY
			EndIf
		EndIf
	ElseIf SmisAssocArray(cJsonKey)
		SubJson(oCurrent, cJsonKey, oModel, cKey, aRet, cPrefix)
	EndIf
Next

Return aRet

Static Function SubJson(oCurrent, cJsonKey, oModel, cKey, aRet, cPrefix)
Local aSub
Local nLen
Local aSubJson
Local oSub
Local aSubArr
Local nI

If !Empty(aSub := .cJsonKey[#"fields"]) //Se estiver vazio, é sublayout
	oSub := oModel:GetModel(cKey)
	cJsonKey := .cJsonKey[#"property"] //Se tiver property definido, o modelo irá virar um array no resultado final
	If !empty(cJsonKey)
		If RESTHasField(cJsonKey, cPrefix)
			aSubArr := {}
			nLen := oSub:GetQTDLine()
			If Empty(__cModelSim) .Or. __cModelSim != oSub:GetId()
				If !(oSub:IsEmpty())
					For nI := 1 to nLen
						oSub:GoLine(nI)
						If !oSub:IsDeleted()
							aAdd(aSubArr, MVC2Json(oSub, aSub, oModel,,, _prefix(cPrefix, cJsonKey)))
						EndIf
					Next
				Endif
			Else
				aAdd(aSubArr, MVC2Json(oSub, aSub, oModel))
			EndIf
			.aRet[#cJsonKey] := aSubArr
		EndIf
	Else
		MVC2Json(oSub, aSub, oModel, aRet,, cPrefix)
	EndIf
ElseIf !Empty(aSub := .cJsonKey[#"simulationProperty"])
	If SmIsAssocArray(oSub) //Se for um campo dentro do outro, ie, subjson
		.aRet[#aSub] := aSubJson := .Array(#)
		SubJson(oCurrent, oSub, oModel, cKey, aSubJson)
	ElseIf RESTHasField(aSub, cPrefix)
		GetValue(aRet, oCurrent, aSub, cKey, .cJsonKey[#"simulation"], oModel)
	Endif
ElseIf !Empty(aSub := .cJsonKey[#"property"])
	oSub := .cJsonKey[#"value"]
	If SmIsAssocArray(oSub) //Se for um campo dentro do outro, ie, subjson
		.aRet[#aSub] := aSubJson := .Array(#)
		SubJson(oCurrent, oSub, oModel, cKey, aSubJson, cPrefix)
	ElseIf RESTHasField(aSub, cPrefix)
		GetValue(aRet, oCurrent, aSub, cKey, .cJsonKey[#"simulation"], oModel)
	Endif
ElseIf !Empty(aSub := .cJsonKey[#"value"])
	If ValType(aSub) == "C"
		aSub := Getkey2(aSub)
		If !Empty(aSub) .And. RESTHasField(aSub, cPrefix)
			GetValue(aRet, oCurrent, aSub, cKey, .cJsonKey[#"simulation"], oModel)
		EndIf
	ElseIf SmIsAssocArray(aSub)
		SubJson(oCurrent, aSub, oModel, cKey, aRet, cPrefix)
	EndIf
EndIf

Return

Static Function GetValue(aRet, oCurrent, cKey, cField, cSimulation, oModel)

If Empty(__bValue)
	If !Empty(cSimulation)
		.aRet[#cKey] := Eval(&("{|oMyModel, oModel| " + cSimulation + "}"), oCurrent, oModel)
	Else
		.aRet[#cKey] := &("M->" + cField)
	EndIf
Else
	.aRet[#cKey] := Eval(__bValue, oCurrent, cField, cSimulation)
EndIf


Return

/*/{Protheus.doc} GetKey
Retorna a chave de json para determinado campo, de acordo com o que foi especificado no layout
	
@author thiago.santos
@since 15/08/2015
@version 1.0

@param oLayout, array, array associativo do layout		
@param cField, character, campo

@return character, a chave de json equivalente ao campo
/*/
Static Function GetKey(oLayout, cField)
Local cKey := .oLayout[#cField]
Local cRet

If !Empty(cKey)
	cRet := GetKey2(cKey)
EndIf

Return cRet

/*/{Protheus.doc} GetKey2
Analisa uma expressão de layout para definir qual a chave de json que ela utiliza
	
@author thiago.santos
@since 15/08/2015
@version 1.0

@param cKey, character, valro de uma chave de layout

@return character, a chave de json tratada na expressão
/*/ 
Static Function GetKey2(cKey)
Local cRet
If ValType(cKey) == "C"
	cKey := cKey
Else
	cKey := .cKey[#"value"]
EndIf
nAt := at("ACONTENT:GET('", Upper(cKey))
If nAt > 0
	cKey := SubStr(cKey, nAt+14)
	nAt := at("'", cKey)
	If nAt > 0
		cRet := Left(cKey, nAt-1)
	Endif
EndIf

Return cRet


/*/{Protheus.doc} mvc2mem
Preenche variáveis de memória para os campos do submodelo mvc

@param oFW, object, submodelo a ser processado
@param lExisting, boolean, se as variáveis dos campos devem ser tratadas como pré-existentes (.T.) ou serem criadas (padrão, .F.)

@author thiago.santos
@since 15/08/2015
@version 1.0
/*/
Function mvc2mem(oFW, lExisting)
Local aStruct := oFW:GetStruct():GetFields()
Local nLen    := Len(aStruct)
Local aValues := oFW:GetData()
Local nVLen   := Len(aValues)
Local oModel  := oFW:GetModel()
Local cStack  := ProcName(1)
Local uVar
Local nX      := 0
Local nLine	   := 0
Default lExisting := .F.

//----------------------------------
//Variaveis de mémoria
//----------------------------------

If oModel:lActivate
	If oFW:ClassName() == "FWFORMFIELDS" //Repetido aqui por causa de performace
		For nX := 1 To nLen	
			//----------------------------------
			//Referencia as variaveis de mémoria com o modelo
			//----------------------------------
			uVar := IIF(nX <= nVLen, aValues[nX][MODEL_DATA_VALUE], nil)
			If lExisting
				&("M->" + aStruct[nX][MODEL_FIELD_IDFIELD]) := uVar
			Else
				_SetNamedPrvt(aStruct[nX][MODEL_FIELD_IDFIELD], uVar, cStack)
			Endif
		Next nX
	Else
		nLine := oFW:GetLine()
		For nX := 1 To Len(aStruct)
			//----------------------------------
			//Referencia as variaveis de mémoria com o modelo
			//----------------------------------
			uVar := IIf(Empty(aValues),FWMVCCpoInit(aStruct[nX]), aValues[nLine][MODEL_GRID_DATA][1][nX])
			If lExisting
				&("M->" + aStruct[nX][MODEL_FIELD_IDFIELD]) := uVar
			Else
				_SetNamedPrvt(aStruct[nX][MODEL_FIELD_IDFIELD], uVar, cStack)
			EndIf
		Next nX
	Endif
EndIf

Return

Static Function _prefix(cPrefix, cField)

Return IIF(Empty(cPrefix), cField, cPrefix + "." + cField)