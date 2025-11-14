#Include 'Protheus.ch'
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "ISAMQRY.CH"

//-----------------------------------------------------------------------
/*/{Protheus.doc} SetValues
Função utilizada carregar um Modelo do MVC
@param oMdl, Object, Objeto do model
@param oModel, Object, Objeto do ID que será carregado
@param aInfo, array, Vetor com os dados a serem carregados
@param bErro, codeblock, Bloco de codigo a ser executado com erros
@param bOk, codeblock, Bloco de codigo a ser executado com acertos
@author Bruno Akyo Kubagawa
@since 20/08/2013
/*/
//-----------------------------------------------------------------------
Function SetValues(oMdl,oModel, aInfo, bErro, bOk)
Local oStru := oModel:GetStruct()
Local aStru := oStru:GetFields()
Local i

For i := 1 To Len(aInfo)
	If ( nPos := aScan( aStru, { |x| AllTrim( x[3] ) ==  AllTrim(aInfo[i][1]) } ) ) > 0
		If oModel:SetValue(aInfo[i][1]  , aInfo[i][2] )
			If ValType(bOk) == "B"
				FWEval(bOk, aInfo[i])
			EndIf
		Else
			aErro   := oMdl:GetErrorMessage()
			If ValType(bErro) == "B"
				FWEval(bErro, aErro)
			EndIf
		EndIf
	EndIf
Next
	
Return

/*/{Protheus.doc} SmExecView
	Chama uma tela de MVC
@author thiago.santos
@since 17/09/2013
@version 1.0
		
@param cProgram, character, Programa a chamar
@param cModel, character, MVC a carregar (padrão igual ao nome do programa)
@param nOperation, numérico, Operação a efetuar (padrão visualização)
@param cTitle, character, Título da janela (padrão visualizar)

@return ${return}, ${return_description}

@description

(long_description)

@example

(examples)

@see (links_or_references)

/*/
Function SmExecView(cProgram, cModel, nOperation, cTitle)
Local oModel
Default cModel := cProgram
Default nOperation := MODEL_OPERATION_VIEW
Default cTitle := "Visualizar"

oModel := FWLoadModel(cModel)
oModel:SetOperation(nOperation)
oModel:activate()
FWExecView(cTitle,cProgram, nOperation, , , , , , , , ,oModel) 

Return

/*/{Protheus.doc} SmMVCItPos
Retorna a posição de um item em um formgrid, de acordo com o critério passado
		
@param oFW, object, Modelo a buscar
@param uField, undefined, campo ou bloco de código de condição
@param uValue, undefined, caso uField seja o nome do campo, este será o valor a buscar

@return numeric, posição do item ou 0 caso não encontre

@author thiago.santos
@since 15/09/2016
@version 1.0
/*/
Function SmMVCItPos(oFW, uField, uValue)
Local cTipo := ValType(uField)
Local nRet := 0
Local nLen := oFW:GetQtdLine()
Local nI

For nI := 1 To nLen
	If (cTipo == "B" .And. FWEval(uField, oFW, nI)) ;
		.Or. (cTipo == "C" .And. oFW:GetValue(uField, nI) == uValue)
		//
		nRet := nI
		Exit
	EndIf
Next nI

Return nRet

/*/{Protheus.doc} SmLoadEmpty
Monta uma linha para carregamento de model em branco.
Quando um model é preenchido manualmente, é preferível usar esta função para criar a linha,
porque assim é garantido que não faltará nenhum campo segundo a estrutura do mesmo.

@param oStru, object, fwformModelStruct
@param aValues, array, array de {campo, valor} com valores a serem assumidos
@return array, carregamento em branco

@author thiago.santos
@since 19/09/2016
@version 1.0
/*/
Function SmMVCEmpty(oFW, aValues)
Local oStru   := oFW:GetStruct()
Local aCampos := oStru:GetFields()
Local nLen    := Len(aCampos)
Local aRet := {}
Local nPos
Local nI
Default aValues := {}

For nI := 1 to nLen
	nPos := aScan(aValues, {|aL| aL[1] == aCampos[nI, 3] })
	If nPos > 0
		aAdd(aRet, aValues[nPos, 2])
	ElseIf !Empty(aCampos[nI, 11])
		aAdd(aRet, FWEval(aCampos[nI, 11], oFW, aCampos[nI, 3]))
	Else
		aAdd(aRet, SmTypeDef(aCampos[nI, 4], aCampos[nI, 5], aCampos[nI, 6]))
	EndIf
Next

Return aRet

/*/{Protheus.doc} SmMVCGridSave
Função para substituir o salvamento de uma grid do MVC, por um código que execute menos operações SQL
Compatível apenas com SQL Server

@param oFW, object, fwformmodelgrid a ser persistido

@author thiago.santos
@since 09/11/2016
@version 1.0
/*/
Function SmMVCGridSave(oFW)
Local oStru   := oFW:GetStruct()
Local cTable  := oStru:GetTable()[1]
Local aCampos := oStru:GetFields()
Local nLen    := Len(aCampos)
Local aCabs   := {}
Local aLin
Local nCab
Local nFilial
Local nI, nJ, nK

aInsert := {}
For nI := 1 to nLen
	If !aCampos[nI, MODEL_FIELD_VIRTUAL]
		If Right(aCampos[nI, 3], 7) == "_FILIAL"
			nFilial := nI
		EndIf
		aAdd(aInsert, aCampos[nI, 3]) //Nome da coluna
		aAdd(aCabs, nI)
	EndIf
Next

nCab    := Len(aInsert)
aInsert := {aInsert}
nLen := oFW:GetQTDLine()
For nI := 1 To nLen
	If !Empty(nFilial) .And. Empty(oFW:aDataModel[nI, 1, 1, nFilial])
		oFW:aDataModel[nI, 1, 1, nFilial] := xFilial(cTable)
	EndIf
	aLin := {}
	For nJ := 1 to nCab
		nK := aCabs[nJ]
		aAdd(aLin, oFW:aDataModel[nI, 1, 1, nK])
	Next
	aAdd(aInsert, aLin)
Next

Return SmArrTemplate(cTable, aInsert, .T., .T.)