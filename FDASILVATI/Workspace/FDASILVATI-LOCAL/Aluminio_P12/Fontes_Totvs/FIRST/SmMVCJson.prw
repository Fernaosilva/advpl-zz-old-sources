#Include 'Protheus.ch'
#Include 'ISAMQry.ch'
#INCLUDE "FWMVCDEF.CH"


#define MAX_SLEEP 	60
#define MAX_TRY_LOCK 10

static bEditable := {|oCurrent, cField, cSimulation| IsEditable(oCurrent, cField, cSimulation) }
Static aMVCs     := {}
static nLinSimul
static aModelREST
static __DePara

/*/{Protheus.doc} SmMVCJson
Busca o layout de tratamento mvc/rest para o modelo especificado.
	
@author thiago.santos
@since 15/08/2015
@version 1.0

@param cModel, character, modelo a ser tratado
@param cContent, character, Conteúdo da requisição
@param cOper, character, Operação (post, put ou delete)
@param aContent, object, Conteúdo da requisição já desserializado (opcional)

@return character, retorna a resposta para a requisição
/*/
Function SmMVCJson(cModel, cContent, cOper, aContent)
Local cQuery  := HTTPHeader("_QUERY_")
Local aLayout
Local cError
Local nI, nL
Local nFormat
Local uRet
Private cURLBASE := SmUrlBase(cModel) + "/" + Lower(cModel)

aLayout := SmJsonLayout(cModel, "MVC")

nL := aScan(aLayout, {|oLay| Empty(.oLay[#"operation"]) .Or. SmContains(cOper, .oLay[#"operation"])})

If nL == 0
	SMTHROW TYPE "NOLAYOUT" ERROR "Não há layout definido para esta operação"
EndIf

RESTPrepQuery()

If SIMULATION .And. __EDITABLE
	SMTHROW TYPE "INVALIDREQUEST" ERROR "Não é permitido o uso simultâneo de simulation e editable"
EndIf

SIMULATION := SIMULATION .Or. __EDITABLE //O processo é praticamente o mesmo

If cOper == "delete"
	aContent := Array(#)
ElseIf Empty(aContent)
	If Empty(cContent) .And. SIMULATION
		aContent := Array(#)
	Else
		aContent := SmGetJsonObj(cContent)
	Endif
EndIf

nFormat := SmJsDateFormat(2)
uRet := ImportJson(aLayout[nL], aContent, cOper, cContent)
SmJsDateFormat(nFormat)

Return  uRet

/*/{Protheus.doc} ImportJson
Faz o processamento do layout mvc/rest com o conteúdo recebido
	
@author thiago.santos
@since 15/08/2015
@version 1.0
		
@param oLayout, array, Layout MVC (array associativo)
@param aContent, object, Conteúdo da requisição (hashmap)
@param cOper, character, Operação (post, put ou delete)
@param cContent, character, Conteúdo recebido da requisição não parseado

@return character, o retorno da requisição
/*/
Static Function ImportJson(oLayout, aContent, cOper, cContent)
Local cMethod    := .oLayout[#"method"]
Local cTable     := .oLayout[#"table"]
Local nIndex     := .oLayout[#"index"]
Local cIdInfo    := .oLayout[#"id"]
Local cOperation := .oLayout[#"operation"]
Local aFormModel := .oLayout[#"formModel"]
Local aScope     := .oLayout[#"scope"]
Local cPreValid  := .oLayout[#"prevalid"]
Local aArea
Local aKeys
Local nI
Local cExact
Local oBkp       := aContent
Local aInsert    := {}
Local cRet
Local aOutput
LOcal nOper
Local lFound
Private true := .t.
private false := .f.
Private cStateToken
Private bTokenLoad

If ValType(cMethod) != "C"
	SMTHROW TYPE "INVALIDLAYOUT" ERROR "Especifique o método de inserção para ser usado na importação, na propriedade insertFunction do layout!"
EndIf

If ValType(cOperation) != "C"
	cOperation := "post,put,delete"
EndIf

If SmisAssocAray(aScope)
	For nI := 1 To Len(.aScope:aKeys)
		_SetOwnerPrvt(.aScope:aKeys[nI], SmCBExec(.aScope:aValues[nI], "aContent,cOper", aContent, cOper))
	Next 
EndIf

SmSkLayout(oLayout, @aKeys, cOper, cTable, nIndex)

If cOper == "post"
	nOper := MODEL_OPERATION_INSERT
ElseIf cOper == "put"
	nOper := MODEL_OPERATION_UPDATE
ElseIf cOper == "delete"
	nOper := MODEL_OPERATION_DELETE
Else
	SMTHROW TYPE "INVALIDOPERATION" ERROR "Operação '" + cOper + "' não suportada"
EndIf

If !Empty(cPreValid)
	&cPreValid.(aContent, cOper)
EndIf

If nOper != MODEL_OPERATION_INSERT .And. !SIMULATION
	If !SmJsonLock(cTable)
		SMTHROW TYPE "REGISTRYINUSE" ERROR "O registro está sendo utilizado no momento e não pode ser " + IIF(nOper == MODEL_OPERATION_UPDATE, "alterado", "excluído")
	EndIf
	cTableLock := cTable
	aArea := (cTable)->(GetArea())
EndIf

Private INCLUI := (nOper == MODEL_OPERATION_INSERT)
Private ALTERA := (nOper == MODEL_OPERATION_UPDATE)


cStateToken := aContent[#"stateToken"]
If !Empty(cStateToken)
	nSecsTst := Seconds()
	cStateToken := SmUnCompress(Decode64(cStateToken), .T., 3600)
	If !Empty(cStateToken) .And. !Empty(.oLayout[#"tokenLoad"])
		bTokenLoad := SmCB(.oLayout[#"tokenLoad"], "oModel,nOper")
	EndIf
EndIf
If Left(cMethod, 1) == "#"
	cRet := GetMVC(SubStr(cMethod, 2), nOper, aContent, oLayout)
ElseIf cMethod == "SmGenMVC"
	cRet := GetMVC(SmGenMVC(Upper(cTable)), nOper, aContent, oLayout)
ElseIf !FindFunction(cMethod)
	SMTHROW TYPE "INVALIDLAYOUT" ERROR "Função " + cMethod + "não existe"
Else
	cRet := &cMethod.(nOper, aContent, oLayout)
EndIf

If nOper != MODEL_OPERATION_INSERT
	RestArea(aArea)
EndIf

If valType(cRet) != "C" .Or. Empty(cRet)
	If Empty(cIdInfo)
		cRet := (cTable)->(GetResponse(aKeys, aFormModel, nOper))
	Else
		cRet := (cTable)->(GetResponse(aKeys, aFormModel, nOper))
	EndIf
EndIf

SmRestClear()

Return cRet

Static cTableLock
Static aStructs
Function SmMVCJsonUnlock(lClearMVC)
Local nI
Default lClearMVc := .T.

For nI := 1 To Len(aMVCs)
	aMVCs[nI, 2]:Deactivate()
Next

If lClearMVC
	FWFreeObj(aMVCs)
EndIf

FWFreeObj(aStructs)

If !Empty(cTableLock)
	(cTableLock)->(dbRUnlock())
	cTableLock := nil
EndIf

Return

/*/{Protheus.doc} SmSkLayout
Posiciona no registro da tabela necessário e monta a array com as informações de chave primária
	
@author thiago.santos
@since 15/08/2015
@version 1.0
		
@param oLayout, array, Layout MVC (array associativo)
@param aKeys, array, Array com as informações de chave primária (parâmetro de saída)
@param cOper, character, Operação (post, put ou delete)
@param cTable, character, Tabela a ser processada
@param nIndex, numeric, índice a ser usado (parâmetro de entrada/saída, padrão 1)
/*/
Function SmSkLayout(oLayout, aKeys, cOper, cTable, nIndex, lExcept, lExactKey, cKey, nKeyFields, cCondition, cPreExec)
Local nRet       := 0
Local cKeyFields
Local aId
Local cEntId
Local lFound
Local cExact
Local nI

Default lExactKey  := .oLayout[#"exactKey"]
Default cKey       := .oLayout[#"key"]
Default nKeyFields := .oLayout[#"keyFields"]
Default cCondition := .oLayout[#"condition"]
Default cPreExec   := .oLayout[#"preExecute"]
Default nIndex     := .oLayout[#"index"]
Default cOper      := "get"
Default lExcept    := .T.

If nKeyFields != 0
	If ValType(nIndex) != "N"
		nIndex := 1
	EndIf
	
	cCondition := ProcCond(cCondition)
	
	If ValType(cTable) != "C"
		SMTHROW TYPE "INVALIDLAYOUT" ERROR "Especifique a tabela para ser usada na importação, na propriedade table do layout!"
	EndIf
	
	dbSelectArea(cTable)
	dbSetOrder(nIndex)
	
	If nIndex == 0
		aKeys := {}
	Else
		Default cKeyFields := IndexKey()
		
		aKeys := StrToKArr(cKeyFields, "+")
		If !Empty(nKeyFields)
			aSize(aKeys, nKeyFields)
		EndIf
		If Right(aKeys[1], 7) == "_FILIAL"
			aDel(aKeys, 1)
			aSize(aKeys, Len(aKeys) - 1)
			If ValType(cKey) != "C" .Or. Empty(cKey)
				cKey := "xFilial('" + cTable + "') + ENTITY_ID"
			EndIf
		Else
			cKey := "ENTITY_ID"
		EndIf
	EndIf
	
	If cOper == "put"
		If Len(aKeys) > 0 .And. Empty(ENTITY_ID)
			SMTHROW TYPE "NOLAYOUT" ERROR "Operação não encontrada!"
		ElseIf nIndex > 0 .And. Len(aKeys) == 0 .And. !Empty(ENTITY_ID)
			SMTHROW TYPE "NOLAYOUT" ERROR "Operação não encontrada!"
		EndIf
	EndIf
	
	If !Empty(cPreExec)
		&cPreExec
	EndIf
	
	If SmContains(cOper, "get,put,delete", ",")
		If !Empty(ENTITY_ID)
			If Len(aKeys) > 1 //Estará em base 64 se a chave envolver mais de um campo
				ENTITY_ID := Decode64(ENTITY_ID)
			EndIf
			aId := Split(ENTITY_ID, ",")
	 
			If (nIndex == 0 .And. (Len(aId) != 1 .Or. Len(aId[1]) != 14)) .Or. (nIndex != 0 .And. Len(aKeys) != Len(aId))
				If lExcept
					SMTHROW TYPE "INVALIDREQUEST" ERROR "Id inválido!"
				EndIf
				nRet := 1
			EndIf
		ElseIf nIndex == 0
			cKey := xFilial(cTable)
			dbSetOrder(1)
			lFound := (cTable)->(SmSeek(cKey))
			dbSetorder(0)
		EndIf
	
		If nRet == 0
			If nIndex == 0
				If Len(aId) != 1
					If lExcept
						SMTHROW TYPE "INVALIDREQUEST" ERROR "Id inválido!"
					EndIf
					nRet := 1
				EndIf
				If nRet == 0
					dbGoto(Val(aId[1]))
					lFound := Recno() == Val(aId[1]) .And. !Deleted() .And. xFilial(cTable) == FieldGet(FieldPos(FPrefix(cTable) + "_FILIAL"))
				Endif
			Else
				If !Empty(ENTITY_ID)	
					
					cEntId := ""
					For nI := 1 To Len(aId)
						cEntId += Padr(aId[nI], TamSX3(aKeys[nI])[1])
					Next	
					
					cKey := SmCBExec(cKey, "ENTITY_ID", cEntId)
					
					IF !Empty(lExactKey)
						cExact := SET("EXACT")
						SET EXACT ON
					EndIf
				Else
					cKey := xFilial(cTable)
				EndIf
			
				lFound := (cTable)->(SmSeek(cKey))
				IF !Empty(lExactKey)
					SET EXACT &cExact
				EndIf
			EndIf
			
			If lFound .And. !Empty(cCondition)
				lFound := &cCondition
			EndIf
				
			If !lFound
				If lExcept
					SMTHROW TYPE "NOTFOUND" ERROR "Registro não encontrado"
				EndIf
				nRet := 2
			EndIf
		EndIf
	EndIf
EndIf

Return nRet

/*/{Protheus.doc} GetResponse
Monta a resposta da requisição
	
@author thiago.santos
@since 15/08/2015
@version 1.0
		
@param aKeys, array, Array com as informações de chave primária
@param oLayout, array, Layout MVC (array associativo)

@return character, o retorno da requisição
/*/
Static Function GetResponse(aKeys, oLayout, nOper)
Local cKey := ""
Local cRet := ""

If ValType(aKeys) == "A"
	cKey := SmTrimJson(SmRestKeyId(aKeys))

	If nOper == MODEL_OPERATION_DELETE
		cRet := '{"id":' + cKey + '}'
	Else
		cRet := cKey
	EndIf
Else
	cRet := '{"message":"OK"}'
EndIf

Return cRet


/*/{Protheus.doc} SmxIdField
Prepara um campo de chave primária para ser usado em uma url, aplicando os devidos escapes
	
@author thiago.santos
@since 15/08/2015
@version 1.0
		
@param cField, character, valor a ser tratado

@return character, o campo com escapes aplicado
/*/
Function SmxIdField(cField)

cField := Alltrim(cField)
cField := StrTran(cField, '"', '""')
If at(',', cField) > 0 .Or. at('"', cField) > 0
	cField := '"' + cField + '"'
EndIf

Return cField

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

If SmIsAssocArray(cKey) .And. Empty(cRet := .cKey[#"simulationProperty"])
	cKey := .cKey[#"value"]
EndIf

If Empty(cRet)
	nAt := at("ACONTENT:GET('", Upper(cKey))
	If nAt > 0
		cKey := SubStr(cKey, nAt+14)
		nAt := at("'", cKey)
		If nAt > 0
			cRet := Left(cKey, nAt-1)
		Endif
	EndIf
EndIf

Return cRet

/*/{Protheus.doc} GetMVC
Aplica as alterações utilizando o MVC indicado
	
@author thiago.santos
@since 15/08/2015
@version 1.0

@param cMVC, character, o fonte contendo o modeldef a utilizar
@param aInsert, array, array com as informações a serem gravadas no mvc
@param nOper, numeric, tipo da operação (consulte MODEL_OPERATION_* em FWMVCDEF.CH)
@param aFormModel, array, array associativo obtido a partir do layout, de onde aInsert foi processado

/*/ 
Static Function GetMVC(cMVC, nOper, aContent, aFormModel)
Local oModel := IIF(ValType(cMVC) == "O", cMVC, __MVC(cMVC))
Local cToken
Local nI
If ValType(oModel) != "O"
	SMTHROW TYPE "INVALIDLAYOUT" ERROR "Modelo MVC invalido: '" + cMVC + "'"
EndIf

nI := aScan(oModel:Cargo, {|a| a[1] == "FUNNAME" })
If nI > 0
	oModel:Cargo[nI, 2] := "GETMVC"
EndIf
oModel:SetOperation(nOper)

If !oModel:Activate()
	SMTHROW TYPE "MVCERROR" ERROR SmErrMVCREST(oModel,, aFormModel)
EndIf

Return SmJson2MVC(aContent, oModel,, aFormModel)

/*/{Protheus.doc} ProcJson
Retorna o objeto MVC solicitado
	
@author thiago.santos
@since 22/06/2016
@version 1.0

@param cMVC, object, nome do objeto mvc a ser carregado

@return object, objeto mvc solicitado
/*/
Static Function __MVC(cMVC)
//Primeiro, busca-se do cache. O cache é mantido em caso de processamentos em lote
Local oRet := aScan(aMVCs, {|a| a[1] == cMVC})

If oRet > 0
	oRet := aMVCs[oRet, 2]
Else
	oRet := FwLoadModel(cMVC)
	aAdd(aMVCs, {cMVC, oRet})
EndIf

Return oRet

/*/{Protheus.doc} SmJson2MVC
Função que aplicará um array de valores gerado por um layout mvc/rest no mvc informado
	
@author thiago.santos
@since 15/08/2015
@version 1.0

@param aContent, object, Conteúdo recebido
@param oModel, object, modelo MVC para ser manipulado, já previamente ativo
@param cErro, character, Título para erros, caso ocorra
@param aFormModel, array, Trecho do layout com a definição de campos, para substituição em mensagens padrão do Sistema
/*/
Function SmJson2MVC(aContent, oModel, cErro, oLayout)
Local nOper := oModel:GetOperation()
Local cSubKey := ""
Local cSimModel
Local aField
Local cModel
Local uValue
Local oSimModel
Local nI, nJ, nK
Local uRet
Local nSecs := Seconds()
Local aModel
Local nModels
Local aUniqueLines := {}
Local aFormModel   := .oLayout[#"formModel"]
Default cErro := "Problemas ao importar '" + oModel:GetDescription() + "'"

If aScan(aMVCs, {|a| a[2] == oModel }) == 0
	aAdd(aMVCs, {"", oModel})
EndIf

__DePara := aFormModel
If nOper != MODEL_OPERATION_DELETE
	If !Empty(cStateToken)
		nSecsTst := Seconds()
		oModel:LoadXMLData(cStateToken, .T.)
		If !Empty(bTokenLoad)
			Eval(bTokenLoad, oModel, nOper)
		EndIf
	EndIf
	Arr2MVC(aContent, oModel, cErro, nOper, oLayout)
EndIf
ConOut("Tempo MVC: " + cValToChar(Seconds() - nSecs))
nSecs := Seconds()

//O artifício abaixo impedirá que o MVC valide linhas duplicadas e com isso implicará em ganho de performance
aModel := oModel:GetAllSubModels()
nModels := Len(aModel)
For nI := 1 to nModels
	If aModel[nI]:ClassName() == "FWFORMGRID"
		aAdd(aUniqueLines, aModel[nI]:aUnique)
		aModel[nI]:aUnique := {}
	EndIf
Next

If !SmIsSimulation()
	If !oModel:VldData()
		SMTHROW TYPE "MVCERROR" ERROR SmErrMVCREST(oModel, cErro, aFormModel)
	EndIf

	If (oModel:lValid .And. oModel:lModify .And. oModel:lActivate) .Or. oModel:nOperation == MODEL_OPERATION_DELETE	
		uRet := oModel:CommitData()
	EndIf

	If ValType(uRet) == "L" .and. !uRet
		SMTHROW TYPE "MVCERROR" ERROR SmErrMVCREST(oModel, cErro, aFormModel)
	EndIf
Else
	cModel := .oLayout[#"model"]
	If ValType(cModel) == "A"
		cModel := cModel[1]
	Endif
	If !Empty(SIM_FIELD)
		aField := StrToKArr(SIM_FIELD, ".")
		uValue := aFormModel
		oSimModel := oModel:GetModel(cModel)
		For nI := 1 to Len(aField)
			lSubKey := .F.
			If !SmIsAssocArray(uValue)
				SMTHROW TYPE "INVALIDREQUEST" ERROR "id de simulação inválido: " + SIM_FIELD
			EndIf
			nK := Len(.uValue:aKeys)
			For nJ := 1 To nK
				uRet := .uValue:aValues[nJ]
				If SmIsAssocArray(uRet)
					If !Empty(.uRet[#"property"])
						uRet := .uRet[#"property"]
					ElseIf !Empty(.uRet[#"value"])
						uRet := GetKey2(.uRet[#"value"])
					ElseIf !Empty(.uRet[#"fields"])
						cSubKey := GetSubKey(.uRet[#"fields"], Upper(aField[nI]))
						If !Empty(cSubKey)
							Exit
						Endif
					EndIf
				Else
					uRet := GetKey2(uRet)
				EndIf
				If ValType(uRet) != "C"
					uRet := nil
				ElseIf !Empty(uRet) .And. Upper(uRet) == Upper(aField[nI])
					Exit
				EndIf
			Next
			If Empty(uRet) .Or. nJ > nK
				SMTHROW TYPE "INVALIDREQUEST" ERROR "id de simulação inválido: " + SIM_FIELD
			EndIf
			uRet := .uValue:aKeys[nJ]
			If nI < Len(aField)
				uValue := .uValue:aValues[nJ]
				If !SmIsAssocArray(uValue)
					SMTHROW TYPE "INVALIDREQUEST" ERROR "id de simulação inválido: " + SIM_FIELD
				EndIf
				uValue := .uValue[#"fields"]
				If Empty(uValue)
					SMTHROW TYPE "INVALIDREQUEST" ERROR "id de simulação inválido: " + SIM_FIELD
				EndIf
				oSimModel := oModel:GetModel(uRet)
				If Empty(oSimModel)
					SMTHROW TYPE "INVALIDREQUEST" ERROR "id de simulação inválido: " + SIM_FIELD
				EndIf
			ElseIf !Empty(cSubKey)
				uValue := .uValue:aValues[nJ]
				If !SmIsAssocArray(uValue)
					SMTHROW TYPE "INVALIDREQUEST" ERROR "id de simulação inválido: " + SIM_FIELD
				EndIf
				uValue := .uValue[#"fields"]
				If Empty(uValue)
					SMTHROW TYPE "INVALIDREQUEST" ERROR "id de simulação inválido: " + SIM_FIELD
				EndIf
				oSimModel := oModel:GetModel(uRet)
				If Empty(oSimModel)
					SMTHROW TYPE "INVALIDREQUEST" ERROR "id de simulação inválido: " + SIM_FIELD
				EndIf
				uValue := cSubKey
			Else
				uValue := uRet
			EndIf
		Next
		MafisForce(.T.)
		oSimModel:SetValue(uValue, oSimModel:GetValue(uValue), .T.)
		MafisForce(.F.)
		If oSimModel:ClassName() == "FWFORMGRID" .And. FindFunction("xFisPosterg")
			xFisPosterg(oSimModel)
		EndIf
		cSimModel := oSimModel:GetId()
	EndIf
	If Valtype(oSimModel) == "O" .And. oSimModel:ClassName() == "FWFORMGRID"
		nI := oSimModel:GetLine()
	Endif
	oModel:VldData()
	If Valtype(oSimModel) == "O" .And. oSimModel:ClassName() == "FWFORMGRID"
		oSimModel:GoLine(nI)
	Endif
	If __EDITABLE
		uRet := SmMVC2Json(oModel, aFormModel, cModel, cSimModel, bEditable)
	Else
		uRet := SmMVC2Json(oModel, aFormModel, cModel, cSimModel)
	EndIf
	If __TOKENIZE
		nSecsTst := Seconds()
		.uRet[#"stateToken"] := Encode64(SmCompress(oModel:GetXMLData(), .T., 3600))
	EndIf
	uRet := SmAS2Json(uRet)
	oModel:CancelData() //Cancela a operação
	ConOut("Tempo Simulation: " + cValToChar(Seconds() - nSecs))
EndIf
//Para não prejudicar nada que possa ocorrer depois
nK := 0
For nI := 1 to nModels
	If aModel[nI]:ClassName() == "FORMGRID"
		nK++
		aModel[nI]:aUnique := aUniqueLines[nK]
	EndIf
Next
nSecs := Seconds()

Return uRet

/*/{Protheus.doc} Arr2MVC
Função auxiliar para escrever os dados de um array no mvc, recursivamente
	
@author thiago.santos
@since 15/08/2015
@version 1.0

@param aContent, object, conteúdo recebido 
@param oModel, object, modelo MVC para ser manipulado, já previamente ativo
@param cErro, character, Título para erros, caso ocorra
@param nOper, numeric, Operação MVC sendo usada
@param aFormModel, array, Trecho do layout com a definição de campos, para substituição em mensagens padrão do Sistema
/*/
Static Function Arr2MVC(aContent, oModel, cErro, nOper, aFormModel, cIdParent)
Local nF, nL
Local nFields
Local cOperation
Local nLines
Local cAction
Local aMVCFields 
Local lFirstProc := .F.
Local cProperty
Local uAux
Local uValue
Local aUnique
Local nUnique
Local aUniVal
Local cUniVal
Local lGrid
Local lIsDel
Local lIsAdd
Local lIsUpd
Local nItens
Local nLinAnt
Local oMyModel
Local aItem
Local lForce
Local cPicture
Local lReadOnlyError
Local uExecute
Local lItemkeyError
Local cField
Local uValueAtu
Default cIdParent := .aFormModel[#"model"]

If nOper == MODEL_OPERATION_INSERT
	cOperation := "post"
Elseif nOper == MODEL_OPERATION_UPDATE
	cOperation := "put"
Else
	cOperation := "delete"
EndIf

//Verifica se é para ler uma subpropriedade do layout
cProperty    := .aFormModel[#"property"]
If cProperty != nil
	aContent := aContent[#cProperty]
EndIf
If Empty(aContent) //A propriedade não foi enviada no JSON ou está em branco. Ignorar
	Return
EndIf
//O nome do model é indicado para processamento.
oMyModel := oModel:GetModel(cIdParent)
//Processa o executeBefore, se houver
_Exec(.aFormModel[#"executeBefore"], oMyModel, oModel)

//Obtém os dados de campos para serem processados.
//Dependendo de qual nível de layout se está posicionado, a propriedade
//se chama formModel OU fields
aMVCFields := .aFormModel[#"formModel"]
Default aMVCFields := .aFormModel[#"fields"]
nFields := Len(.aMVCFields:aKeys)

//Verifica se a classe do model indicado é FWFORMGRID. Se for, é obrigatório que a propriedade
//processada seja um Array e que seja uma subpropriedade
If lGrid := (oMyModel:ClassName() == "FWFORMGRID")
	nItens  := oMyModel:GetQtdLine()
	aUnique := oMyModel:aUnique
	nUnique := Len(aUnique)
	aUniVal := Array(nUnique)
	If cProperty == nil
		SMTHROW TYPE "INVALIDLAYOUT" ERROR "Processamentos de FWFORMGRID devem ser feitos a partir de subpropriedades. Cheque o layout"
	EndIf
	If ValType(aContent) != "A"
		SMTHROW TYPE "INVALIDREQUEST" ERROR "A propriedade " + cProperty + " deve ser um array!" 
	EndIf
	nLines := Len(aContent)
Else
	//Se não for FORMGRID, então só existe uma propriedade para se processar
	//e aContent obrigatoriamente precisa ser um objeto
	If ValType(aContent) != "O"
		If Empty(cProperty)
			SMTHROW TYPE "INVALIDREQUEST" ERROR "Conteúdo enviado inválido!"
		Else
			SMTHROW TYPE "INVALIDREQUEST" ERROR "A propriedade " + cProperty + " deve ser um objeto!"
		EndIf 
	EndIf
	nLines := 1
EndIf

lFirstProc := .F.
For nL := 1 To nLines
	If !lGrid
		aItem     := aContent
	Else
		aItem     := aContent[nL]
		//Verifica as operações que devem ser feitas no item
		lIsDel := NVL(aItem[#"delete"], .F.)
		lIsAdd := NVL(aItem[#"add"], .F.)
		lIsUpd := NVL(aItem[#"update"], .F.)
		//Se nenhuma operação for setada, assume-se ADD ou UPDATE
		If !lisDel .and. !lIsUpd .And. !lIsAdd
			lIsAdd := lIsUpd := .T.
		EndIf
		If (lIsAdd .And. !lIsUpd)
			If lIsDel
				Loop
			EndIf
			If !oMyModel:IsEmpty() .And. (nOper == MODEL_OPERATION_UPDATE .Or. lFirstProc .Or. oMyModel:IsDeleted())
				If !lIsAdd .And. !lFirstProc
					If !oMyModel:DeleteLine(.T.)
						SMTHROW TYPE "MVCERROR" ERROR SmErrMVCREST(oModel, cErro, aMVCFields, oMyModel)
					EndIf
				EndIf
				nLinAnt := oMyModel:GetLine()
				If oMyModel:AddLine() == nLinAnt
					SMTHROW TYPE "MVCERROR" ERROR SmErrMVCREST(oModel, cErro, aMVCFields, oMyModel)
				EndIf
			EndIf
		Else
			//Posiciona na linha onde a chave única bate com o mvc
			cAction := PosUnique(oMyModel, aMVCFields, aItem, nItens)
			If cAction == "1"
				If lIsDel
					If !oMyModel:DeleteLine()
						SMTHROW TYPE "MVCERROR" ERROR SmErrMVCREST(oModel, cErro, aMVCFields, oMyModel)
					EndIf
				EndIf
			ElseIf (cAction == "2" .Or. lIsUpd) .And. !lIsDel
				nLinAnt := oMyModel:GetLine()
				If oMyModel:AddLine() == nLinAnt
					SMTHROW TYPE "MVCERROR" ERROR SmErrMVCREST(oModel, cErro, aMVCFields, oMyModel)
				EndIf
			ElseIf lIsDel
				Loop
			ElseIf cAction == "2"
				SMTHROW TYPE "MVCERROR" ERROR SmErrREST("Item não identificado",, aMVCFields, GetItem(oMyModel))
			Else
				SMTHROW TYPE "MVCERROR" ERROR SmErrREST(cAction,,, GetItem(oMyModel))
			EndIf
		EndIf
	EndIf
	If !lGrid .Or. !lIsDel
		If lGrid
			If oMyModel:GetId() $ "SD1DETAIL|SC8DETAIL"
				MafisForce(.T.) //Por enquanto, enquanto as otimizações de dicionário não são feitas
				//TODO: Otimizar dicionário para não ter que fazer essa merda
			EndIf
			lItemkeyError := nUnique > 0 .And. !SmIsSimulation(.T.)
			For nF := 1 To nUnique
				cField := oMyModel:aHeader[aUnique[nF], 2]
				cField := GetKey2(.aMVCFields[#cField])
				cUniVal := aItem[#cField]
				If nUnique == 1 .And. oMyModel:aHeader[aUnique[nF], 8] == "C"
					Default cUniVal := Padl("", oMyModel:aHeader[aUnique[nF], 4])
					//Se o número do item não for informado e se for feita simulação de uma linha de subitem com campo pivô, não calculamos
					If Empty(cUniVal) .And. (lItemkeyError .Or. nLines > 1)
						If Empty(aUniVal[nF])
							aUniVal[nF] := MaxValue(oMyModel, oMyModel:aHeader[aUnique[nF], 2])
						EndIf
						If Empty(aUniVal[nF])
							aUniVal[nF] := PADL("", Len(cUniVal), "0")
						EndIf
						cUniVal := Soma1(aUniVal[nF])
					EndIf
					If !Empty(cUniVal)
						lItemkeyError := .F.
						oMyModel:LdValueByPos(aUnique[nF], cUniVal)
						If Empty(aUniVal[nF]) .Or. aUniVal[nF] < cUniVal
							aUniVal[nF] := cUniVal
						EndIf
					EndIf
				ElseIf cUniVal != nil
					lItemkeyError := .F.
					If Alltrim(oMyModel:GetValue(oMyModel:aHeader[aUnique[nF], 2])) != Alltrim(cUniVal) ;
						.And. !oMyModel:SetValue(oMyModel:aHeader[aUnique[nF], 2], cUniVal, .T.)
						//
						SMTHROW TYPE "MVCERROR" ERROR SmErrMVCREST(oModel, cErro, aArr[2, nL, 1, nF, 5], IIF(lGrid, oMyModel, nil))
					EndIf
				EndIf
			Next
			If lItemKeyError
				SMTHROW TYPE "INVALIDREQUEST" ERROR SmErrMVCREST(oModel, cErro, aArr[2, nL, 1, nF, 5], IIF(lGrid, oMyModel, nil), "Problemas nos campos de identificação dos itens", "Informe os campos únicos dos itens")
			EndIf
		EndIf
		For nF := 1 To nFields
			cField := .aMVCFields:aKeys[nF]
			//Ignorar campos de controle de item e únicos
			If SmContains(cField, "ADD,DELETE,UPDATE", ",") ;
				.Or. IsUnique(lGrid, oMyModel, cField, nOper)
				Loop
			EndIf

			//Analisar meta informação do item
			uAux   := .aMVCFields:aValues[nF]
			If SmIsAssocArray(uAux)
				If NVL(.uAux[#"ignore"], .F.)
					//Ignora se ignore for true. Dã
					Loop
				ElseIf !Empty(.uAux[#"fields"])
					//Se possuir a propriedade fields, trata-se de um submodelo, por isso, faz-se uma chamada recursiva em Arr2MVC
					Arr2MVC(aItem, oModel, cErro, nOper, uAux, .aMVCFields:aKeys[nF])
					Loop
				EndIf
				//Possuir a propriedade force significa que o campo será carregado com LoadValue
				lForce := NVL(.uAux[#"force"], .F.)
				cPicture := NVL(.uAux[#"picture"], "")
				lReadOnlyError := NVL(.uAux[#"readOnlyError"], .T.)
				//Obtém o nome da propriedade do JSON
				cJKey := .uAux[#"property"]
				If cJKey == nil
					cJKey := GetKey2(.uAux[#"value"])
					uValue  := aItem[#cJKey]
				ElseIf Empty(uValue := .uAux[#"value"])
					uValue := uValue  := aItem[#cJKey]
				ElseIf Empty(aItem[#cJKey])
					Loop
				Else
					uValue := SmCBExec(uValue, "aContent,nItem,cOper", aItem[#cJKey], nL, cOperation)
				Endif
				_Exec(.uAux[#"executeBefore"], oMyModel, oModel)
				uExecute := .uAux[#"execute"]
			Else
				cJKey := GetKey2(uAux)
				Default cJKey := uAux
				uValue  := aItem[#cJKey]
				lForce := .F.
				cPicture := Nil
				lReadOnlyError := .T.
			EndIf
			
			FWHlpCpo(cJKey)
			uValue := TrtValue(uValue, cField, cPicture)
			uValueAtu := oMyModel:GetValue(cField)
			If ValType(uValue) != "U" .And. (ValType(uValueAtu) == "U" .Or. SmCompMVC(uValueAtu, @uValue, cJKey))
				If nOper == MODEL_OPERATION_UPDATE .And. !lGrid .And. aScan(oMyModel:aPrimaryKey, cField) > 0
					SMTHROW TYPE "INVALIDREQUEST" ERROR "Não é permitido alterar campos que compõem a chave primária do registro"
				EndIf
				If lForce
					oMyModel:LoadValue(cField, uValue)
				ElseIf !lReadOnlyError .And. !oMyModel:CanSetValue(cField)
					Loop
				ElseIf !oMyModel:SetValue(cField, uValue)
					SMTHROW TYPE "MVCERROR" ERROR SmErrMVCREST(oModel, cErro, cJKey, IIF(lGrid, oMyModel, nil))
				EndIf
				_Exec(uExecute)
			EndIf
			FWClrHlpCpo()
		Next
		If lGrid .And. !SmIsSimulation(.T.) .aND. !oMyModel:VldLineData()
			SMTHROW TYPE "MVCERROR" ERROR SmErrMVCREST(oModel, cErro, aMVCFields, oMyModel)
		EndIf
	EndIf
Next

_Exec(.aFormModel[#"execute"], oMyModel, oModel)

Return

/*/{Protheus.doc} TrtValue
Trata um valor para ser usado no MVC, aplicando a máscara do campo quando necessário
	
@author thiago.santos
@since 15/08/2015
@version 1.0

@param uValue, unknown, Valor a ser tratado
@param cField, character, Campo no Sistema
@param cPciture, character, Picture especificada via layout

@return unknown, valor tratado
/*/
Static Function TrtValue(uValue, cField, cPicture)
Local cType := ValType(uValue)
Local lError := .F.
Local bError
Local uNewValue

If cType == "C"	
	If ValType(cPicture) == "C"
		uValue := Transform(uValue, cPicture)
	Else
		//O campo pode não existir no dicionário (modelos montados na mão). Por isso, se der erro, só ignora
		bError := ErrorBlock({|| lError := .T. })
		uNewValue := ApplyPict(cField,, uValue, .T.)
		ErrorBlock(bError)
		If !lError
			uValue := uNewValue
		EndIf
	EndIf
EndIf

Return uValue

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

If !Empty(oMyModel) .And. oMyModel:ClassName() == "FWFORMGRID" .And. Len(oMyModel:aUnique) > 0
	cAux := oMyModel:GetValue(oMyModel:aHeader[oMyModel:aUnique[1], 2])
EndIf

Return cAux

/*/{Protheus.doc} PosUnique
Tenta posicionar na linha que precisa ser atualizada
	
@author thiago.santos
@since 15/08/2015
@version 1.0

@param oMyModel, object, modelo do tipo grid
@param aInfo, array, informação de campos e valores que serão gravados, para se tentar determinar a linha correta
@param nItens, numeric, quantidade de itens já existente

@return character, os retornos são os seguintes:
"2": Supõe-se que é inclusão, porque não há campo chave informada em aInfo
"1": Atualização, pois há campo chave em aInfo e há linha existente que bate o valor
Mensagem de 'nao encontrad': Caso haja campo chave em aInfo mas não bata com nenhum valor existente no modelo
/*/
Static Function PosUnique(oMyModel, aFormModel, aItem, nItens)
Local aUnique := oMyModel:aUnique
Local nLen    := Len(aUnique)
Local cCurrent
Local cItem   := ""
Local cRet    := ""
Local aPos    := {}
Local cAux
Local nI, nK

If oMyModel:IsEmpty() .Or. (oMyModel:GetQtdLine() == 1 .And. Len(aUnique) > 0 .And. Empty(oMyModel:aDataModel[1][MODEL_GRID_DATA][MODEL_GRIDLINE_VALUE][aUnique[1]]))
	If oMyModel:IsDeleted()
		oMyModel:UndeleteLine()
	EndIf
	cRet := "1"
ElseIf nLen == 0
	cRet := "1"
	oMyModel:GoLine(1)
Else
	For nI := 1 To nLen
		//Checa se a requisição contém a chave
		cAux := oMyModel:aHeader[aUnique[nI], 2]
		cAux := getKey2(.aFormModel[#cAux])
		cAux := aItem[#cAux]
		If cAux == nil //Se não contiver, é inclusão
			If nI > 1
				aAdd(aPos, 0)
				cItem += ","
			Else
				cRet := "2"
				Exit
			EndIf
		Else
			If !Empty(cItem)
				cItem += ","
			EndIf 
			cItem += cValtoChar(cAux)
			aAdd(aPos, cAux)
		EndIf
	Next
	
	If Empty(cRet)
		For nK := 1 To nItens
			If !oMyModel:IsDeleted(nK)
				If Empty(oMyModel:aDataModel[1][MODEL_GRID_DATA][MODEL_GRIDLINE_VALUE][aUnique[1]])
					cRet := "1"
				Else
					For nI := 1 To nLen
						cCurrent := Alltrim(oMyModel:aDataModel[nK][MODEL_GRID_DATA][MODEL_GRIDLINE_VALUE][aUnique[nI]])
						cAux := aPos[nI]
						If cAux == nil .And. nI > 1
							If SmCompMVC("", cCurrent)
								Exit
							EndIf
						ElseIf !Empty(cAux) .And. Empty(cCurrent)
							Exit
						ElseIf SmCompMVC(cAux, cCurrent)
							Exit
						EndIf
					Next
					If nI > nLen //Se processou o laço até o final, então é a chave certa para atualização
						cRet := "1"
						oMyModel:GoLine(nK)
					EndIf
				EndIf
				If !Empty(cRet)
					Exit
				EndIf
			EndIf
		Next
	EndIf
	If Empty(cRet)
		cRet := "Item '" + cItem + "' não encontrado para atualização"
	EndIf
EndIf

Return cRet

/*/{Protheus.doc} IsUnique
Determina se o campo faz parte de chave única em modelo de grid
Esta função na verdade é auxiliar e é usada para decidir se o valor do campo deve ser atualizado ou ignorado

@author thiago.santos
@since 15/08/2015
@version 1.0

@param lGrid, boolean, Determina se o modelo informado é uma grid.
@param oMyModel, object, modelo
@param cField, character, Campo a validar
@param nOper, numeric, Operação MVC

@return boolean, o retorno é true em um dos seguintes casos:
lGrid é false, isto é, oMyModel não é modelo de grid
A operação é inserção
O campo não faz parte da chave única do modelo
/*/
Static Function IsUnique(lGrid, oMyModel, cField, nOper)
Local lRet       := .F.
Local aUnique
Local nPos

If lGrid .And. nOper != MODEL_OPERATION_INSERT
	aUnique := oMyModel:aUnique
	nPos := aScan(oMyModel:aHeader, {|aHead| aHead[2] == cField})
	lRet := (aScan(aUnique, nPos) > 0)
EndIf	

Return lRet

/*/{Protheus.doc} MaxValue
Escolhe o valor máximo de determinado de um modelo de grid

@author thiago.santos
@since 15/08/2015
@version 1.0

@param oMyModel, object, modelo de grid
@param cField, character, Campo a validar

@return character, valor máximo do campo
/*/
Static Function MaxValue(oMyModel, cField)
Local nLen := oMyModel:GetQtdLine()
Local cV
Local cRet
Local nI

For nI := 1 To nLen
	cV := oMyModel:GetValue(cField, nI)
	If !oMyModel:IsDeleted(nI) .And. (Empty(cRet) .Or. cRet < cV)
		cRet := cV
	EndIf
Next

Return cRet

/*/{Protheus.doc} SmHasModel
Analisa um array gerado pelo procJson e verifica se o nome de modelo informado está presente neste array

@author thiago.santos
@since 15/08/2015
@version 1.0

@param aInput, array, Array de valores a ser gravado em um mvc
@param cModel, character, Nome do modelo a procurar

@return boolean, true se o modelo está indicado no array
/*/
Function SmHasModel(aInput, cModel)
Local nLen := Len(aInput)
Local lRet := .F.
Local nI, nK, nJ, nLen2, nLen3

For nI := 1 To nLen
	If lRet := ((ValType(aInput[nI, 1]) == "A" .And. aInput[nI, 1, 1] == cModel) ;
			.Or. (ValType(aInput[nI, 1]) == "C" .And. aInput[nI, 1] == cModel))
		Exit
	Else
		nLen2 := Len(aInput[nI, 2])
		For nK := 1 To nLen2
			nLen3 := Len(aInput[nI, 2, nK])
			For nJ := 1 To nLen3 
				If lRet := SmHasModel(aInput[nI, 2, nK, 2], cModel)
					Exit
				EndIf
			Next
			If lRet
				Exit
			EndIf
		Next
		If lRet
			Exit
		EndIf
	EndIf
Next

Return lRet

//tenta-se aplicar um lock na tabela indicada para evitar alterações conflitantes por meio do REST
Static Function SmJsonLock(cTable)
Local nTry := 1
Local lRet := .T.

While .T.
	If !(cTable)->(SimpleLock()) 
		If nTry <= MAX_TRY_LOCK
			Sleep(MAX_SLEEP)
			nTry ++
		Else	
			lRet := .F.
			Exit
		Endif
	Else
		Exit		
	Endif
End

Return lRet

/*/{Protheus.doc} SmIsSimulation
Determina se a execução se trata de um simulation

@author thiago.santos
@since 28/06/2016
@version 1.0

@param lFromField, boolean, determina se deve-se checar se o simulation tem campo pivô

@return boolean, Se a requisição é um simulation
/*/
Function SmIsSimulation(lFromField)
Local lRet := Type("SIMULATION") == "L" .And. SIMULATION
Default lFromField := .F.

If lRet .And. lFromField
	lRet := !Empty(SIM_FIELD)
EndIf

Return lRet

//Determina se o registro é editável
Static Function IsEditable(oCurrent, cField, cSimulation)
Local lRet       := .F.
Local bWhen
Local aStruct
Local cId
Local nPos

If Empty(cSimulation) .And. !Empty(nIdField := oCurrent:GetIdField(@cField))
	If Empty(aStructs)
		aStructs := {}
	EndIf
	cId  := oCurrent:GetId()
	nPos := aScan(aStructs, {|aLine| aLine[1] == cId})
	If nPos == 0
		aStruct   := oCurrent:oFormModelStruct:GetFields()
		aAdd(aStructs, {cId, aStruct})
		nPos := Len(aStructs)
	Else
		aStruct := aStructs[nPos, 2]
	EndIf

	lRet := VldWhen(oCurrent, nIdField, cField, aStruct)
EndIf

Return lRet

//Validação WHEN do campo 
Static Function VldWhen(self, nIdField, cId, aStruct)
Local lValido    := .T.
Local aRules     := ::aRules
Local xValue     := self:GetValue(cId)
Local nX

//------------------------
//Verifica se o modelo pode receber atribuicao de valores
//------------------------
If ::oFormModel:nOperation == MODEL_OPERATION_UPDATE
	lValido := !( aStruct[nIdField][MODEL_FIELD_KEY] .Or. aStruct[nIdField][MODEL_FIELD_NOUPD] )
Else
	lValido := .T.
EndIf

//------------------------------------
//Analisa se o valor do campo pode ser alterado
//------------------------------------
If lValido
	For nX := 1 To Len(aRules)
		//------------------------------------
		// Executa a pré validação.
		//------------------------------------
		If aRules[nX][MODEL_RULES_IDFIELD] == cId .And. aRules[nX][MODEL_RULES_TYPE] == 1
			lValido := !Empty(aRules[nX][MODEL_RULES_IDTARGET]:GetValue(aRules[nX][MODEL_RULES_IDFIELDTARGET]))

			If !lValido
				Exit
			EndIf
		EndIf
	Next nX
EndIf

If lValido
	If aStruct[nIdField][MODEL_FIELD_WHEN] != Nil
		lValido := Eval( aStruct[nIdField][MODEL_FIELD_WHEN] , Self, cId, xValue)
	Endif
EndIf

Return lValido

//Obtém subkey, para poder executar campo pivô de um simulation
Static Function GetSubKey(uValue, cInfo)
Local nJ
LOcal uRet

For nJ := 1 To Len(.uValue:aValues)
	uRet := .uValue:aValues[nJ]
	If SmIsAssocArray(uRet)
		If !Empty(.uRet[#"property"])
			uRet := .uRet[#"property"]
		ElseIf !Empty(.uRet[#"value"])
			uRet := GetKey2(.uRet[#"value"])
		ElseIf !Empty(.uRet[#"fields"])
			uRet := GetSubKey(.uRet[#"fields"], cInfo)
			If !Empty(uRet)
				Exit
			Endif
		EndIf
	Else
		uRet := GetKey2(uRet)
	EndIf
	If !Empty(uRet) .And. Upper(uRet) == cInfo
		uRet := .uValue:aKeys[nJ]
		Exit
	Else
		uRet := nil
	EndIf
Next

Return uRet

/*/{Protheus.doc} SmFind64
Verifica se o registro existe no banco de dados, a partir de uma chave convertida em base64.
Caso a tabela tenha algum campo MEMO que possa vir a ter conteúdo maior que 8000 caracteres, essa função não é recomendada.

@author paulo.barbosa
@since 28/06/2016
@version 1.0

@param cChave, character, chave completa a ser buscada
@param cTable, character, tabela a ser pesquisada
@param nIndex, numerico, Indice de pesquisa
@param lBase64, boolean, Informar .T. caso a chave esteja codificada em base64. Padrão .F.

@return boolean, indica se o registro foi ou não encontrado
/*/
Function SmFind64(cChave, cModel, cIdField)
Local oLayout := SmJsonLayout(cModel, "GET")
Local aKeys
Local nI := 1
Local nRet
Local lRet
Local cTable
Local nIndex
Private ENTITY_ID := cChave

oLayout := oLayout[nI]
cTable := .oLayout[#"table"]
nIndex := .oLayout[#"index"]
default nIndex := 1

nRet := SmSkLayout(oLayout, @aKeys, "put", cTable, nIndex, .F.)
If nRet == 1
	CONOUT("ID do campo " + cIdField +  " invalido")
	lRet := .F.
ElseIf nRet == 2
	CONOUT("ID do campo " + cIdField + " nao encontrado")
	lRet := .F.
EndIf

Return nRet == 0

Function SmModelRest()

Return aModelREST

/*/{Protheus.doc} RESTReadVar
Retorna o nome do campo de acordo com o nome a propriedade de retorno equivalente no REST.
Esta função só tem efeito se chamada a partir de uma execução de layout MVC

@author thiago.santos
@since 03/10/2016
@version 1.0

@param cField, character, nome do campo
@param aInput, character, propriedade fields do layout MVC. Não deve ser informado pois é usado para recursividade

@return character, o nome do campo
/*/
Function RESTReadVar(cField, aInput)
Local cRet
Local nLen
Local cValue
Local nI
Default aInput := __DePara

If !Empty(aInput)
	nLen := Len(.aInput:aKeys)
	If cField == nil
		cField := ReadVar()
		cField := SubStr(cField, at(">", cField) + 1)
	EndIf
	 
	For nI := 1 To nLen
		aAux := .aInput:aValues[nI]
		If ValType(aAux) == "C"
			cValue := .aInput:aKeys[nI]
			If cValue == cField
				cRet := GetKey2(aAux)
				Exit
			EndIf
		ElseIf SmisAssocAray(aAux)
			cValue := .aAux[#"fields"]
			If !Empty(cValue)
				cRet := RESTReadVar(cField, cValue)
				If cRet != nil
					Exit
				EndIf
			EndIf
			cValue := .aInput:aKeys[nI]
			If cValue == cField
				cValue := .aAux[#"value"]
				If !Empty(cValue)
					cRet := GetKey2(cValue)
					If !Empty(cAux := .aAux[#"property"])
						cRet := IIF(Empty(cValue), cAux, cAux + "." + cValue)
					EndIf
				Else
					cRet := .aAux[#"property"]
				EndIf
				Exit
			EndIf
		EndIf
	Next
EndIf

Return cRet

//Função auxiliar para interpretar a propriedade "condition" dos layouts MVC
Static Function ProcCond(cCondition)
Local cRet := cCondition

If !Empty(cRet)
	If !(Valtype(cRet) $ "CU")
		cRet := .cRet[#"advpl"]
	EndIf

	If ValType(cRet) == "C" .And. Left(cRet, 1) == "{" //É bloco de código
		cRet := Eval(&cRet)
	EndIf

	If ValType(cRet) == "C" .and. !Empty(cRet)
		cRet := UnquotTran(cRet)
	EndIf
EndIf

Return cRet


Static Function _Exec(uAux, oMyModel, oModel)

If ValType(uAux) == "A"
	SmSafeExec(uAux[1], SmCBExec(uAux[2], "oMyModel,oModel", oMyModel, oModel))
ElseIf uAux != nil
	SmCBExec(uAux, "oMyModel,oModel", oMyModel, oModel)
EndIf

Return