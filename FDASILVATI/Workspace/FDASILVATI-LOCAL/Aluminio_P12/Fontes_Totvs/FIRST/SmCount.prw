#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "ISAMQry.CH"


WSRESTFUL firstApiCount DESCRIPTION "API para retornar faturamento total (notas nao canceladas)" PATH "/first/api/v1/count" MODULE "005"
WSDATA branches AS STRING OPTIONAL
WSDATA updatedAfter AS STRING OPTIONAL

WSMETHOD POST DESCRIPTION "Retorna totalizadores por entidade" ; //"Cria um novo recurso (Role)"
				WSSYNTAX "/first/api/v1/count"
				

END WSRESTFUL

WSMETHOD POST WSRECEIVE branches WSSERVICE firstApiCount
Local lRet := .T.
Local cContent := ::GetContent()
Local lFirst   := .T.
Local aUsers   := {}
Local cNewSelect
Local aJson
Local cTmp
Local nI
Local nLen
Local oErr

::SetContentType("application/json") //Seta o contenttype

#IFDEF TOP
TRY
	aJson := SmGetJsonObj(cContent)

	//SmRestVldBasic(self, .F.)
	If ValType(aJson) != "A"
		SMTHROW TYPE "INVALIDREQUEST" ERROR "Content inválido! É preciso informar uma Array"
	EndIf

	nLen := Len(aJson)
	If nLen > 10
		SMTHROW TYPE "INVALIDREQUEST" ERROR "É permitido a solicitação apenas de 10 contadores por vez"
	EndIf

	cSelect := ""
	For nI := 1 To nLen
		cNewSelect := GetContador(self, aJson[nI], @aUsers)
		If !Empty(cSelect) .And. !Empty(cNewSelect)
			cSelect += " UNION "
		EndIf
		cSelect += cNewSelect
	Next
	cTmp := SmSqlExec(cSelect)
	dbSelectArea(cTmp)
	aStruct := dbStruct()
	::SetResponse("[")
	While !Eof()
		If lFirst
			lFirst := .F.
		Else
			::SetResponse(",")
		EndIf
		If aScan(aUsers, Alltrim(id)) > 0
			::SetResponse('{"id":' + SmTrimJson(id) ;
					+	',"value":' + SmTrimJson(UserCount()) + "}")
		Else
			::SetResponse(SmReg2Json(cTmp, aStruct))
		EndIf
		dbSkip()
	End
	aSize(aUsers, 0)
	::SetResponse("]")
	(cTmp)->(dbCloseArea())
CATCH TO oErr
	SmIntError(@oErr, @lRet)
ENDTRY

If !Empty(cTmp) .And. Select(cTmp) > 0
	(cTmp)->(dbCloseArea())
EndIf

#ELSE
	SetRestFault(500, "Not implemented for non SQL environments", .T.)
#ENDIF
	
Return lRet

Static Function GetContador(self, oJson, aUsers)
Local cRet := "SELECT "
Local cOper := oJson[#"operation"]
Local cClass := oJson[#"resource"]
Local cTable
Local cField
Local aLayout
Local aFields
Local cFirstField
Default cOper := ""

If Empty(cClass)
	SMTHROW TYPE "INVALIDREQUEST" ERROR "Resource não informado"
EndIf

If Upper(cClass) == "USER"
	If !Empty(cOper) .And. cOper != "COUNT"
		SMTHROW TYPE "INVALIDREQUEST" ERROR "A entidade User só suporta a operação COUNT"
	EndIf

	cRet += "'" + StrTran(oJson[#"id"], "'", "''") + "' as id, 0 as value"
	aAdd(aUsers, oJson[#"id"])
Else
	aLayout := SmJsonLayout(cClass, "GET")
	aLayout := aLayout[1]
	aFields := .aLayout[#"fields"]
	cTable  := .aLayout[#"table"]
	
	cOper := Upper(cOper)
	
	cRet += "'" + StrTran(oJson[#"id"], "'", "''") + "' as id,"
	If Empty(cOper) .Or. cOper == "COUNT"
		cRet += "COUNT(*) as value"
	Else
		cField := oJson[#"property"]
		If Empty(cField)
			SMTHROW TYPE "INVALIDREQUEST" ERROR "property é obrigatório para operação " + cOper
		EndIf
	
		cFirstField := .aFields[#cField]
	
		If Empty(cFirstField)
			SMTHROW TYPE "INVALIDREQUEST" ERROR "propriedade '" + cField + "' não existe no resource '" + cClass + "'"
		EndIf
	
		If cOper == "SUM"
			cRet += "SUM(" + cFirstField + ") as value"
		ElseIf cOper == "MAX"
			cRet += "MAX(" + cFirstField + ") as value"
		ElseIf cOper == "MIN"
			cRet += "MIN(" + cFirstField + ") as value"
		ElseIf cOper == "AVG"
			cRet += "AVG(" + cFirstField + ") as value"
		Else
			SMTHROW TYPE "INVALIDREQUEST" ERROR "operação inválida ou não suportada: '" + cOper + "'"
		EndIf
	EndIf
	
	cRet += " FROM " + cTable + " WHERE "
	cRet += SmProcQuery(self, aLayout, GetFilter(oJson))
EndIf

Return cRet

Static Function GetFilter(oJson)
Local aFilter := oJson[#"filter"]
Local aRet    := {}
Local nLen
Local nI

If ValType(aFilter) == "A"
	nLen    := Len(aFilter)
	For nI := 1 To nLen
		If ValType(aFilter[nI]) != "O" .Or. Empty(aFilter[nI][#"key"])
			SMTHROW TYPE "INVALIDREQUEST" ERROR "filtro inválido! O filtro deve ser um array com objetos contendo as propriedades key e value"
		EndIf
		aAdd(aRet, { aFilter[nI][#"key"], aFilter[nI][#"value"] })
	Next
EndIf

Return aRet

Static Function UserCount()
Local aUsers := FWSFAllUsers()
Local nRet := Len(aUsers)

FWFreeObj(aUsers)

Return nRet