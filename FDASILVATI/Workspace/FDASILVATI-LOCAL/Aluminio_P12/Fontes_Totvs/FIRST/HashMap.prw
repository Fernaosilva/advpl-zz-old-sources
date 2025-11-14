#include 'totvs.ch'
#include 'ISAMQRY.ch'

/*/{Protheus.doc} HashGetter
Classe para obtenção de dados do tipo chave-valor estáticos, isto é, que
não são modificados ao longo do uso da classe

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
CLASS HashGetter

DATA aValues

METHOD New(aValues) CONSTRUCTOR
METHOD Get(uKey)
METHOD IsKeyEqual(uKey, uValue)
METHOD Put(uKey, uValue) //Método abstrato, para implementação de métodos aritméticos
METHOD Sum(uKey, uValue)
METHOD Minus(uKey, uValue)
METHOD Multiply(uKey, uValue)
METHOD Divide(uKey, uValue)
METHOD Power(uKey, uValue)
METHOD GetIndex(uKey) //Implementar para definir regra de mapeamento chave-valor
METHOD Size()
METHOD Finalize()
ENDCLASS

/*/{Protheus.doc} New
Construtor

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
METHOD New(aValues) CLASS HashGetter
Default aValues := {}

self:aValues := aValues

Return

/*/{Protheus.doc} Get
Retorna o valor para a chave solicitada, ou nulo caso o par não exista

@param uKey, undefined, Chave a procurar

@return undefined, O valor correspondente à chave procurada

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
METHOD Get(uKey) CLASS HashGetter
Local uRet       := nil
Local nPos

If uKey != nil .And. !Empty((nPos := self:GetIndex(uKey)))
	uRet := GetFromArr(self:aValues, nPos)
EndIf

Return uRet

/*/{Protheus.doc} IsKeyEqual
Determina se o valor da chave é igual ao valor informado.

@param uKey, undefined, Chave a procurar
@param uValue, undefined, Valor a comparar

@return boolean, se o valor da chave não é nulo e é igual a uValue

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
METHOD IsKeyEqual(uKey, uValue) CLASS HashGetter
Local cType       := ValType(uValue)
Local lRet        := .F.
Local uValue0

If cType != "U" .And. cType == ValType(uValue0 := self:Get(uKey))
	lRet := (uValue == uValue0)
EndIf

Return lRet
/*/{Protheus.doc} Sum
Soma o valor informado ao valor correspondente a uKey

@param uKey, undefined, Chave a procurar
@param uValue, undefined, Valor a somar

@return undefined, o valor resultante

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
METHOD Sum(uKey, uValue) CLASS HashGetter

Return self:Put(uKey, self:Get(uKey) + uValue)

/*/{Protheus.doc} Minus
Subtrai o valor informado do valor correspondente a uKey

@param uKey, undefined, Chave a procurar
@param uValue, undefined, Valor a subrair

@return undefined, o valor resultante

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
METHOD Minus(uKey, uValue) CLASS HashGetter

Return self:Put(uKey, self:Get(uKey) - uValue)

/*/{Protheus.doc} Multiply
Multiplica o valor informado com o valor correspondente a uKey

@param uKey, undefined, Chave a procurar
@param uValue, undefined, Valor a multiplicar

@return undefined, o valor resultante

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
METHOD Multiply(uKey, uValue) CLASS HashGetter

Return self:Put(uKey, self:Get(uKey) * uValue)

/*/{Protheus.doc} Divide
Divide o valor informado pelo correspondente a uKey

@param uKey, undefined, Chave a procurar
@param uValue, undefined, o divisor

@return undefined, o valor resultante

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
METHOD Divide(uKey, uValue) CLASS HashGetter

Return self:Put(uKey, self:Get(uKey) / uValue)

/*/{Protheus.doc} Power
Eleva o correspondente a uKey pelo valor informado

@param uKey, undefined, Chave a procurar
@param uValue, undefined, a potência

@return undefined, o valor resultante

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
METHOD Power(uKey, uValue) CLASS HashGetter

Return self:Put(uKey, self:Get(uKey) ^ uValue)

/*/{Protheus.doc} Size
Retorna a quantidade de values do HashGetter

@return integer, quantidade de pares
@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
METHOD Size() CLASS HashGetter

Return Len(self:aValues)

/*/{Protheus.doc} Finalize
Finaliza o objeto

@return integer, quantidade de pares
@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
METHOD Finalize() CLASS HashGetter
Local nI

For nI := 1 To Len(self:aValues)
	If ValType(self:aValues[nI]) == "O"
		TRY
			self:aValues[nI]:Finalize()
		CATCH
		ENDTRY
	EndIf
Next

aSize(self:aValues, 0)
FreeObj(self)

Return

CLASS HashGetterArrayMap FROM HashGetter
DATA tHashMap
DATA aKeys
DATA Size
DATA lCaseSensitive
METHOD New(aKeys, aValues) CONSTRUCTOR
METHOD GetIndex(uKey) //Implementar para definir regra de mapeamento chave-valor
METHOD Size()
METHOD Set(cKey, uValue)
METHOD SetPairs(aKV)
METHOD Finalize()

ENDCLASS

/*/{Protheus.doc} New
Construtor

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
METHOD New(aKeys, aValues) CLASS HashGetterArrayMap
Local nI
Default aKeys := {}
Default aValues := Array(Len(aKeys))
_Super:New(aValues)

self:lCaseSensitive := .F.
self:aKeys := aKeys
self:Size := Len(aKeys)

self:tHashMap := GetTHM()
If ValType(self:tHashMap) == "O"
	For nI := 1 To self:Size
		self:tHashMap:Set(Lower(aKeys[nI]), nI)
	Next
EndIf

Return

/*/{Protheus.doc} GetIndex
Retorna o índice da chave procurada

@param uKey, undefined, Chave a procurar

@return integer, O valor correspondente à chave procurada

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
METHOD GetIndex(uKey) CLASS HashGetterArrayMap
Local nRet
Local uComp

If ValType(self:tHashMap) == "O"
	If uKey == nil .Or. !self:tHashMap:Get(Lower(uKey), @nRet)
		nRet := 0
	EndIf
ElseIf self:lCaseSensitive
	nRet := aScan(self:aKeys, uKey)
Else
	uComp := IIf(Valtype(uKey) == "C", Lower(uKey), uKey)
	nRet := aScan(self:aKeys, {|uPos| IIF(ValType(uPos) == "C", Lower(uPos) == uComp, uPos == uComp)})
EndIf

Return nRet

METHOD Size() CLASS HashGetterArrayMap

Return Len(self:aKeys)

/*/{Protheus.doc} Set
Seta o valor de uma chave na array

@param uKey, undefined, chave
@param uValue, undefined, valor

@return boolean, se a chave existe

@author thiago.santos
@since 21/11/2013
@version 1.0
/*/
METHOD Set(uKey, uValue) CLASS HashGetterArrayMap
Local nIndex := self:GetIndex(uKey)

If nIndex > 0
	 If Len(self:aValues) < nIndex
	 	aSize(self:aValues, nIndex)
	 EndIf
	 self:aValues[nIndex] := uValue
EndIf

Return nIndex

/*/{Protheus.doc} SetPairs
Seta vários pares de chave e valor

@param aKV, array, pares de chave e valor

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
METHOD SetPairs(aKV) CLASS HashGetterArrayMap

aEval(aKV, {|aItem| self:Set(aItem[1], aItem[2]) })

Return

/*/{Protheus.doc} Finalize
Finaliza o objeto

@return integer, quantidade de pares
@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
METHOD Finalize() CLASS HashGetterArrayMap
aSize(self:aKeys, 0)
If self:tHashMap != nil
	FWFreeObj(self:tHashMap)
EndIf

_Super:Finalize()

Return

//------------------------------------------ -------------------------
/*/{Protheus.doc} HashMap
Classe para controlar estruturas de dados do tipo chave-valor

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
CLASS HashMap FROM HashGetterArrayMap

DATA aKeys
DATA aValues
DATA Size

METHOD New(aKeys, aValues) CONSTRUCTOR
METHOD Put(uKey, uValue)
METHOD AddPair(uKey, uValue)
METHOD Remove(uKey)
METHOD Size()
METHOD Pack()
METHOD Clear()
ENDCLASS

/*/{Protheus.doc} New
Construtor

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
METHOD New(aKeys, aValues) CLASS HashMap
_Super:New(aKeys, aValues)

Return

/*/{Protheus.doc} Put
Insere, atualiza ou apaga um par chave-valor.

@param uKey, undefined, Chave
@param uValue, undefined, Valor. Para excluir uma chave, o valor deve ser nulo.
			Do contrário, ela é inserida ou atualizada

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
METHOD Put(uKey, uValue) CLASS HashMap
Local nPos

If uKey != nil
	If (nPos := self:GetIndex(uKey)) > 0
		self:aValues[nPos] := uValue
		If uValue == nil
			self:Size--
		EndIf
	Else
		If uValue != nil
			self:Size++
		EndIf
		If (nPos := self:GetIndex(nil)) > 0
			self:aKeys[nPos] := uKey
			self:aValues[nPos] := uValue
		Else
			self:AddPair(uKey, uValue)
		EndIf
	EndIf
EndIf

Return uValue

/*/{Protheus.doc} AddPair
Insere um par chave-valor.

@param uKey, undefined, Chave
@param uValue, undefined, Valor. Para excluir uma chave, o valor deve ser nulo.
			Do contrário, ela é inserida ou atualizada

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
METHOD AddPair(uKey, uValue) CLASS HashMap

aAdd(self:aKeys, uKey)
aAdd(self:aValues, uValue)

If ValType(self:tHashMap) == "O"
	self:tHashMap:Set(Lower(uKey), Len(self:aKeys))
EndIf

Return

/*/{Protheus.doc} Remove
Remove o par correspondente à chave especificada

@param uKey, undefined, Chave

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
METHOD Remove(uKey) CLASS HashMap
Return self:Put(uKey, nil)

/*/{Protheus.doc} Size
Retorna a quantidade de pares do hashmap

@return integer, quantidade de pares
@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
METHOD Size() CLASS HashMap
Return self:Size

/*/{Protheus.doc} Pack
Compacta a estrutura de chave-valor, removendo elementos nulos

@return Quantidade de elementos após o processamento
@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
METHOD Pack() CLASS HashMap
Local nI         := 1
Local nLen       := Len(self:aKeys)

While nI <= nLen
	If self:aKeys[nI] == nil .Or. self:aValues[nI] == nil
		aDel(self:aKeys, nI)
		aDel(self:aValues, nI)
		nLen--
	Else
		nI++
	EndIf
End

aSize(self:aKeys, nLen)
aSize(self:aValues, nLen)
self:Size := nLen

Return nLen

/*/{Protheus.doc} Clear
Finaliza a classe, limpando todo o esquema de chaves

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
METHOD Clear() CLASS HashMap

aSize(self:aKeys, 0)
aSize(self:aValues, 0)
self:Size := 0

Return

CLASS FilialHash FROM HashGetter

METHOD New() CONSTRUCTOR
METHOD GetIndex(uKey)

ENDCLASS

/*/{Protheus.doc} New
Construtor

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
METHOD New() CLASS FilialHash
_Super:New(FWFilManut( cFilAnt )[3,1])

Return

/*/{Protheus.doc} GetIndex
Retorna o índice da chave procurada

@param uKey, undefined, Chave a procurar

@return integer, O valor correspondente à chave procurada

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
METHOD GetIndex(uKey) CLASS FilialHash
Local nRet       := 0

DO CASE
	CASE uKey == "EMPRESA"
		nRet := 1
	CASE uKey == "NOME"
		nRet := 1
	CASE uKey == "FANTASIA"
		nRet := 14
	CASE uKey == "FILIAL"
		nRet := 2
	CASE uKey == "CNPJ"
		nRet := 4
	CASE uKey == "RUA"
		nRet := 3
	CASE uKey == "ENDERECO"
		nRet := 3
	CASE uKey == "BAIRRO"
		nRet := 9
	CASE uKey == "CIDADE"
		nRet := 7
	CASE uKey == "MUNICIPIO"
		nRet := 7
	CASE uKey == "ESTADO" .Or. uKey == "UF"
		nRet := 8	
	CASE uKey == "CEP"
		nRet := 10
	CASE uKey == "CODIGO DO MUNICIPIO"
		nRet := 16
	CASE uKey == "TELEFONE"
		nRet := 5
	CASE uKey == "IE"
		nRet := 11
	CASE uKey == "IM"
		nRet := 15
ENDCASE

Return nRet

/*/{Protheus.doc} HeaderHashMap
HashMap para manipulação de aHeader e aCols provenientes de objetos MVC ou de um MSGetDados
	
@author thiago.santos
@since 28/10/2013
@version 1.0
/*/
CLASS HeaderHashMap FROM HashGetterArrayMap
DATA cPrefix

METHOD New(aKeys, aValues, cPrefix) CONSTRUCTOR
METHOD IsDeleted()
METHOD GetName(cField)
METHOD ResetVal()
ENDCLASS

/*/{Protheus.doc} New
Construtor

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
METHOD New(aFields, aValues, cPrefix) CLASS HeaderHashMap
Local aKeys := {}
Local nLen := Len(aFields)
Local nI

For nI := 1 To nLen
	aAdd(aKeys, Lower(SubStr(aFields[nI, 2], At("_", aFields[nI, 2]) + 1)))
Next

Default cPrefix := Upper(SubStr(aKeys[1],1, At("_", aKeys[1])))
_Super:New(aKeys, aValues)

Self:cPrefix := cPrefix
Return

/*/{Protheus.doc} IsDeleted
Determina se a linha está deletada
	
@author thiago.santos
@since 28/10/2013
@version 1.0
/*/
METHOD IsDeleted() CLASS HeaderHashMap

Return aTail(self:aValues)

/*/{Protheus.doc} GetName
Determina se a linha está deletada
	
@author thiago.santos
@since 28/10/2013
@version 1.0

@param cField, character, nome do campo sem prefixo
/*/
METHOD GetName(cField) CLASS HeaderHashMap
Return self:cPrefix+cField

/*/{Protheus.doc} MemHashMap
HashMap para tratar variáveis com prefixo em memória
	
@author thiago.santos
@since 28/10/2013
@version 1.0
/*/

METHOD ResetVal() CLASS HeaderHashMap

self:aValues := Array(Len(self:aKeys)+1)
aTail(self:aValues) := .F.

Return

CLASS MemHashMap FROM HashGetter
DATA cPrefix

METHOD New(cAlias) CONSTRUCTOR
METHOD Get(cField)
METHOD Put(cField, uValue)
METHOD GetName(cField)
ENDCLASS

/*/{Protheus.doc} New
Construtor

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
METHOD New(cAlias) CLASS MemHashMap
_Super:New()
self:cPrefix := FPrefix(cAlias)

Return

/*/{Protheus.doc} Get
Retorna o valor para a chave solicitada, ou nulo caso o par não exista

@param uKey, undefined, Chave a procurar

@return undefined, O valor correspondente à chave procurada

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
METHOD Get(cField) CLASS MemHashMap
Local cName      := self:GetName(cField)
Local uRet
If Type(cName) != "U"
	uRet := M->(&(cName))
EndIf

Return uRet

/*/{Protheus.doc} Put
Insere, atualiza ou apaga um par chave-valor.

@param uKey, undefined, Chave
@param uValue, undefined, Valor. Para excluir uma chave, o valor deve ser nulo.
			Do contrário, ela é inserida ou atualizada

@author thiago.santos
@since 13/07/2013
@version 1.0
/*/
METHOD Put(cField, uValue) CLASS MemHashMap

Return M->(&(self:GetName(cField)) := uValue)

/*/{Protheus.doc} GetName
Determina se a linha está deletada
	
@author thiago.santos
@since 28/10/2013
@version 1.0

@param cField, character, nome do campo sem prefixo
/*/
METHOD GetName(cField) CLASS MemHashMap

Return self:cPrefix+"_"+cField

/*/{Protheus.doc} GetFromArr
Retorna a posição de uma solicitada em uma rray
	
@author thiago.santos
@since 29/05/2014
@version 1.0
		
@param aFrom, array, array de origem
@param uPos, undefined, a posição a retornar. Pode ser um número ou um array contendo uma referência multidimensional

@return undefined, valor da posição solicitada
/*/
Function GetFromArr(aFrom, uPos)
Local uRet
Local nI

If ValType(uPos) == "A"
	uRet := aFrom[uPos[1]]
	For nI := 2 To Len(uPos)
		uRet := uRet[uPos[nI]]
	Next
Else
	uRet := aFrom[uPos]
EndIf

Return uRet

/*/{Protheus.doc} PutInArr
Adiciona um valor em uma posição arbitrária da array
	
@author thiago.santos
@since 28/10/2013
@version 1.0

@param aIn, array, array que receberá o valor
@param uPos, undefined, posição. Pode ser numérico, ou um array para informar uma posição multidimensional
@param uValue, undefined, valor a adicionar
/*/
Function PutInArr(aIn, uPos, uValue)
Local uRet
Local nI

If ValType(uPos) == "A"
	If Len(uPos) > 1
		uRet := SafeArrPos(aIn, uPos[1], {})
		For nI := 2 To Len(uPos)-1
			uRet := SafeArrPos(uRet, uPos[nI], {})
		Next
		SafeArrPos(uRet, aTail(uPos), uValue)
	Else
		SafeArrPos(uRet, aTail(uPos), uValue)
	EndIf
Else
	SafeArrPos(uRet, uPos, uValue)
EndIf

Return uValue

/*/{Protheus.doc} SafeArrPos
Força a atribuição de um valor à posição determinada da array, criando até a mesma caso não exista
	
@author thiago.santos
@since 28/10/2013
@version 1.0

@param aArr, array, Array que receberá o valor
@param nPos, numeric, posição que receberá o valor
@param uValor, undefined, valor a adicionar
/*/
Static Function SafeArrPos(aArr, nPos, uValor) 

If Len(aArr) < nPos
	aSize(aArr, nPos)
EndIf

If ValType(aArr[nPos]) == "U"
	aArr[nPos] := uValor
EndIf

Return

/*/{Protheus.doc} SmBiDim2HM
Transforma uma array bidimensional em um HashMap
	
@author thiago.santos
@since 02/06/2014
@version 1.0
		
@param aBDimen, array, array bidimensional a tratar

@return object, hashmap gerado
/*/
Function SmDiBim2HM(aBDimen)
Local oRet := HashMap():New()
Local nI

For nI := 1 To Len(aBDimen)
	If Len(aBDimen[nI]) > 1
		oRet:Put(aBDimen[nI, 1], aBDimen[nI, 2])
	EndIf
Next

Return oRet

Function GetTHM()

Return IIF(FindFunction("FWHashMap"), FWHashMap(), nil)