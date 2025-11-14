#Include 'Protheus.ch'
#Include 'ISAMQry.ch'

/*/{Protheus.doc} SmRestLookUp

Função para auto-documentação do REST via resourceStruct.
Ela serve para, quando um campo possuir conpad, descrever como a api deve ser consultada para
suprir esta necessidade. A estrutura de um compad é a seguinte:

{
	"Resource": "api a ser consultada",
	"Filter": [
		{
			"key": "parâmetro de querystring",
			"value": "valor a ser comparado",
			"type": "Constant ou field. Se for Field, significa que value tem um nome de campo de onde o valor deve ser obtido"
		},
		...
	],
	"Map": [
		{
			"key": "Outro campo a ser populado com a consulta",
			"value": "campo da api estrangeira de onde o valor deve ser resgatado"
		},
		...
	]
}

@param cConpad, character, código da consulta padrão
@param cField, character, campo que precisa da consulta
@param cAlias, character, tabela

@return array, nulo caso não haja consulta padrão ou um array associativo com as informações

@author thiago.santos
@since 18/10/2016
@version 1.0
/*/
Function SmRestLookUp(cConPad, cField, cAlias)
Local uRet
Local uFilter
Local uMap

If !Empty(cConPad)
	uRet := .Array(#)
	.uRet[#"Filter"] := uFilter := {}
	.uRet[#"Map"] := uMap := {}
	If DoPerson(cConpad, uRet, uFilter, uMap)
		//------------------------------------------
		//Consulta padrões de SA1
		//------------------------------------------
	ElseIf cConPad == "SB1"
		.uRet[#"Resource"] := "product"
		AddKV(uFilter, "active", "1")
	ElseIf DoCategory(cConpad, uRet, uFilter, uMap)
		//------------------------------------------
		//Consulta padrões de SED
		//------------------------------------------
	ElseIf DoTes(cConpad, uRet, uFilter, uMap)
		//------------------------------------------
		//Consulta padrões de SF4
		//------------------------------------------
	ElseIf DoCFOP(cConpad, uRet, uFilter, uMap)
		//------------------------------------------
		//Consulta padrões de SF4
		//------------------------------------------
	ElseIf cConPad == "SAC"
		.uRet[#"Resource"] := "IcmTaxStat"
	ElseIf cConPad == "X07"
		.uRet[#"Resource"] := "PISCOFTaxSit"
	ElseIf cConPad == "X09"
		.uRet[#"Resource"] := "IPITaxSit"
	ElseIf cConPad == "X70"
		.uRet[#"Resource"] := "ISSTaxSit"
	ElseIf cConPad == "X051"
		.uRet[#"Resource"] := "CSOSN"
	ElseIf cConPad == "X051"
		.uRet[#"Resource"] := "CSOSN"
	ElseIf cConPad == "SM4"
		.uRet[#"Resource"] := "Formula"
	ElseIf cConPad == "ZZ09"
		.uRet[#"Resource"] := "FrameIPI"
	ElseIf cConPad == "XX1"
		.uRet[#"Resource"] := "Company"
	ElseIf cConPad == "XX2" .Or. cConPad == "CAD"
		.uRet[#"Resource"] := "Branch"
	ElseIf cConPad == "X05"
		.uRet[#"Resource"] := "BillsTypes"
	ElseIf cConPad == "SA6"
		.uRet[#"Resource"] := "Bank"
	ElseIf cConPad == "SE41"
		.uRet[#"Resource"] := "AgreementBankBusiness"
	ElseIf cConPad == "SEO"
		.uRet[#"Resource"] := "CollectionSituation"
	ElseIf cConPad == "X16"
		.uRet[#"Resource"] := "InstructionType"
	ElseIf cConPad == "X12"
		.uRet[#"Resource"] := "Wallet"
	ElseIf cConPad == "X54"
		.uRet[#"Resource"] := "Kind"
	ElseIf cConPad == "X13"
		.uRet[#"Resource"] := "DiscountType"
	ElseIf cConPad == "X14"
		.uRet[#"Resource"] := "TypeInterest"
	ElseIf cConPad == "X15"
		.uRet[#"Resource"] := "TypePostingDate"
	ElseIf cConPad == "X10"
		.uRet[#"Resource"] := "BankCodesInProtest"
	ElseIf cConPad == "SER"
		.uRet[#"Resource"] := "Check"
	ElseIf cConPad == "Z14"
		.uRet[#"Resource"] := "PaymentForm"
	ElseIf cConPad == "SE6"
		.uRet[#"Resource"] := "PaymentCondition"
	ElseIf cConPad == "Z13"
		.uRet[#"Resource"] := "PaymentProvider"
	ElseIf cConPad == "Z12"
		.uRet[#"Resource"] := "CardBrand"
	Else
		ConOut("Consulta padrão não encontrada: " + cConPad)
		//Garantir que lixo não seja enviado caso o dicionário esteja errado
		//ou a consulta padrão ainda não esteja inclusa nesta relação
		FWFreeObj(uRet)
	EndIf
EndIf

Return uRet

//Função auxiliar para adicionar filtro
Static Function AddFilter(uAux, cKey, cValue, cType)
Default cType := "Constant"

AddKV(uAux, cKey, cValue, cType)

Return

//Função auxiliar para adicionar pares de chave e valor
Static Function AddKV(uAux, cKey, cValue, cType)
Local uAux2 := .Array(#)

.uAux2[#"Key"] := cKey
.uAux2[#"Value"] := cValue
If !Empty(cType)
	.uAux2[#"Type"] := cType
EndIf

aAdd(uAux, uAux2)

Return

//Função auxiliar para adicionar lookups de pessoa
Static Function DoPerson(cConpad, uRet, uFilter, uMap)
Local lRet       := .T.

If cConPad == "AA1"
	.uRet[#"Resource"] := "person"
ElseIf cConPad == "SAO"
	.uRet[#"Resource"] := "supplier"
	AddFilter(uFilter, "active", "1")
ElseIf cConPad == "SAV"
	.uRet[#"Resource"] := "seller"
	AddFilter(uFilter, "active", "1")
ElseIf cConPad == "SA1"
	.uRet[#"Resource"] := "person"
	AddFilter(uFilter, "active", "1")
ElseIf cConPad == "SAL"
	.uRet[#"Resource"] := "client"
	AddFilter(uFilter, "active", "1")
ElseIf cConPad == "SAE" .And. cConPad == "FEC"
	uRet := .Array(#)
	.uRet[#"Resource"] := "person"
	AddFilter(uFilter, "active", "1")
	AddFilter(uFilter, "isClient", "1")
	AddFilter(uFilter, "isSupplier", "1")
Else
	lRet := .F.
EndIf

If lRet
	AddKV(uMap, "name", "personName")
EndIf

Return lRet

//Função auxiliar para adicionar lookups de tes
Static Function DoTes(cConpad, uRet, uFilter, uMap)
Local lRet       := .T.

.uRet[#"Resource"] := "TES"
If cConPad == "SF4ENT" .Or. cConpad == "F4E"
	AddFilter(uFilter, "type", "1")
ElseIf cConPad == "SF4SAI" .Or. cConpad == "F4P" .Or. cConpad == "F4S"
	AddFilter(uFilter, "type", "2")
ElseIf cConPad == "SF4DEV"
	AddFilter(uFilter, "TESDevolTo", "Type", "field")
Else
	lRet := .F.
EndIf

Return lRet

//Função auxiliar para adicionar lookups de CFOP
Static Function DoCFOP(cConpad, uRet, uFilter, uMap)
Local lRet       := .T.

.uRet[#"Resource"] := "CFOP"
If cConPad == "SFFTES"
	AddFilter(uFilter, "flow", "Type", "field")
ElseIf cConPad == "SFFSAI"
	AddFilter(uFilter, "flow", "2")
ElseIf cConPad == "SFFENT"
	AddFilter(uFilter, "flow", "1")
Else
	lRet := .F.
EndIf

Return lRet

//Função auxiliar para adicionar lookups de Categoria
Static Function DoCategory(cConpad, uRet, uFilter, uMap)
Local lRet       := .T.

.uRet[#"Resource"] := "FinancialCategory"
If cConPad == "EDE"
	AddFilter(uFilter, "flow", "R")
ElseIf cConPad == "EDS"
	AddFilter(uFilter, "flow", "P")
ElseIf cConPad == "FES"
	AddFilter(uFilter, "flow", "operationType", "field")
ElseIf cConPad == "ED2"
	AddFilter(uFilter, "flow", "generateDuplicateCredit", "field")
Else
	lRet := .F.
EndIf

Return lRet