#Include 'Protheus.ch'
#Include 'ISAMQry.ch'
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "SDIC.CH"

Static bUnquot := {|cValue| conv2Str(cValue) }
Static __EXPAND := .F.
Static __CHILDEXP := .F.
Static __EMPTYFIELDS := .T.
Static __ORDERABLES := .F.
Static cGrouping
Static cMaxFields
Static cLastFields
Static cFirstFields
Static cMinFields
Static cAvgFields
Static cSumFields
Static cCountFields
Static nMaxApi   := Val(GetPvProfString("HTTPV11", "MAXFIRSTAPI", "50", GetAdv97()))
Static aExpands  := {}
Static aGrouping  := {}
Static aSelect    := {}
Static aParams    := {{"uQryAux", nil}} //Para facilitar filtros customizados com ?...?
Static aSQLTemps  := {}
Static aCloseCur  := {}
Static isAggreg
Static aQuery     := {}

/*/{Protheus.doc} SmAPIGetJson
Função para processamento de um layout de get/rest 
	
@author thiago.santos
@since 15/08/2015
@version 1.0
		
@param self, object, Informar o próprio objeto de REST
@param cModel, character, nome do modelo para busca do layout
@param cId, character, id único passado em parâmetro de url, se houver
@param nUrlNv, numeric, Até que valor do url param a requisição já foi processada 

@return boolean, se a requisição foi processada com sucesso
/*/
Function SmAPIGetJson(self, cModel, cId, nUrlNv)
	Local oLayout
	Local aLayout
	Local nMax
	Local nI
	Private cBASEURL := SmUrlBase(cModel)

	aLayout := SmJsonLayout(cModel, "GET")

	RESTPrepQuery()

	nI := 1 //Força o primeiro sempre, por enquanto
	oLayout := aLayout[nI]
	nMax := .oLayout[#"maxReturn"]
	If Empty(nMax) .or. nMax < nMaxAPI
		nMax := nMaxAPI
	EndIf
	SmRestVldBasic(self, Empty(cId), nMax)
Return ExecuteQuery(self, oLayout, cId, aQuery, ::Page, ::Max, ::Order, aLayout, @cModel, .T.,, nUrlNv)

/*/{Protheus.doc} ExecuteQuery
Processa o layout get/rest e responde a requisição
	
@author thiago.santos
@since 15/08/2015
@version 1.0
		
@param self, object, Informar o próprio objeto de REST
@param oLayout, array, Array associativo do layout de get/rest
@param cId, character, id único passado em parâmetro de url, se houver
@param aQuery, array, Array contendo os dados de query string a processar
@param nPage, numeric, O número de página especificado na querystring
@param nMax, numeric, O número de registros máximos especificado na querystring
@param aLayouts, array, Arrays contendo os layouts carregados com a identificação do modelo
@param cJsonName, character, nome do modelo get/rest de onde o layout foi carregado
@param nUrlNv, numeric, Até que valor do url param a requisição já foi processada 

@return boolean, se a requisição foi processada com sucesso
/*/
Static Function ExecuteQuery(self, oLayout, cId, aQuery, nPage, nMax, nOrder, aLayouts, cJsonName, lStatus, cFilter, nUrlNv)
	Local cOperation := IIF(Empty(cId), "list", "unique")
	Local cClass     := .oLayout[#"class"]
	Local cTable     := .oLayout[#"table"]
	Local nIndex     := .oLayout[#"index"]
	Local nKeyFields := .oLayout[#"keyFields"]
	Local lGrouped   := .oLayout[#"grouped"]
	Local lFirst     := .T.
	Local oAux
	Local cFrom
	Local cCount
	Local lUnique
	Local cPreExec
	Local cCondition
	Local lRet       := .T.
	Local aIndex
	Local aStruct
	Local cSelect
	Local cQuery
	Local cOrderBy
	Local cGroupBy
	Local aGroups
	Local cAux
	Local nTop
	Local nOffset
	Local nI
	Local oGetJson
	Private true := .t.
	private false := .f.
	Private ENTITY_ID := cId
	Private URLID := cId
	Private lSQLOnly := !Empty(.oLayout[#"SQLOnly"])
	Private FROMCLAUSE
	Default nIndex := 1
	Default aIndex := SetIndex(cTable, nIndex, nKeyFields)

	isAggreg  := nil
	cGrouping := AggrPar("GROUPBY", aQuery)
	cMaxFields := AggrPar("GETMAX", aQuery)
	cMinFields := AggrPar("GETMIN", aQuery)
	cAvgFields := AggrPar("GETAVG", aQuery)
	cSumFields := AggrPar("GETSUM", aQuery)
	cLastFields := AggrPar("GETLAST", aQuery)
	cFirstFields := AggrPar("GETFIRST", aQuery)
	cCountFields := AggrPar("GETCOUNT", aQuery)
	IsAggreg() //Para calcular e deixar em cache o resultado

	If !Empty(cGrouping) .And. __EXPAND
		SMTHROW TYPE "INVALIDREQUEST" ERROR "Parâmetros expand e groupby não são compatíveis"
	EndIf

	lUnique := !Empty(cId) .Or. (Len(aIndex) == 1 .And. Right(aIndex[1], 7) == "_FILIAL")
	If !Empty(nUrlNv) .And. nUrlNv < Len(::aUrlParms) .And. lUnique 
		SmSkLayout(oLayout, /*aKeys*/, /*cOper*/, @cTable, /*nIndex*/)
		aStruct := TableStruct(self, .oLayout[#"fields"], cTable, oLayout, aLayouts, @cJsonName, nUrlNv, .T., cOperation, cPrefix)

		GetJson(self, aStruct, nUrlNv, .T., aQuery, nPage, nMax, nOrder, aIndex,, cTable, cClass)
	Else
		TrtIndFields(aIndex)
		cPreExec   := .oLayout[#"preExecute"]
		If !Empty(cPreExec)
			&cPreExec
		EndIf
		cCondition := ProcCond(.oLayout[#"condition"])

		If ValType(cTable) != "C"
			SMTHROW TYPE "INVALIDLAYOUT" ERROR "Especifique a tabela para ser usada na importação, na propriedade table do layout!"
		EndIf

		cSelect  := "SELECT"
		cQuery   := ""
		cOrderBy := ""
		
		If !Empty(nPage) .And. ValType(nPage) != "N"
			nPage := Val(nPage)
		EndIf

		If Empty(nPage)
			nPage := 1
		Endif
		
		If !__CHILDEXP .And. !lUnique
			If !Empty(nMax) .And. ValType(nMax) != "N"
				nMax := Val(nMax)
			EndIf
			
			If Empty(nMax)
				nMax := 10
			EndIf
			nTop := nMax
			nOffset := (nPage - 1) * nTop
			If nTop > 0 .And. (nOffset == 0 .Or. (SMSQLVersion()[1] == "MSSQL" .And. SMSQLVersion()[2] < "2012"))
				nTop := nTop +  nOffset
				cSelect += " TOP " + cvaltochar(nTop)
			EndIf
		EndIf

		FROMCLAUSE := ProcFrom(oLayout, aQuery)
		cGroupBy   := ProcGroup(self, .oLayout[#"fields"], aIndex, lGrouped)
		If Empty(cQuery)
			cQuery := ProcSelect(.oLayout[#"fields"], cTable, aIndex, cOperation, lGrouped, cClass)
		Endif

		cQuery += " FROM " + FROMCLAUSE
		aStruct := TableStruct(self, .oLayout[#"fields"], cTable, oLayout, aLayouts, @cJsonName,, .F., cOperation) //Não carrega subitens quando consultando por filtros
		cQuery += " WHERE " + ProcQuery(self, .oLayout[#"fields"], .oLayout[#"query"], cTable, aQuery, cFilter, cCondition, aIndex, lGrouped, oLayout)

		If lUnique
			cAux := UniqueFilter(aIndex, oLayout, ENTITY_ID)
			iF !Empty(cAux)
				cQuery += " AND " + cAux
			Endif
		EndIf

		If !Empty(cGroupBy)
			cQuery += " GROUP BY " + UPPER(cGroupBy)
		EndIf

		If !lUnique
			cOrderBy := ProcOrder(nOrder, .oLayout[#"fields"], cTable, aQuery, aIndex)
	
			If !__CHILDEXP .And. !lUnique
				If nOffSet > 0
					If SMSQLVersion()[1] == "MSSQL" .And. SMSQLVersion()[2] >= "2012"
						cOrderBy += " OFFSET (" + cValToChar(nOffset) + ") ROWS"
						cOrderBy += " FETCH NEXT " + cValToChar(nTop) + " ROWS ONLY"
						nTop := nTop +  nOffset
						nOffSet := 0 //Não precisa dar skip dentro do SmrestSet
					EndIf
				EndIf
			EndIf
		EndIf

		aSize(aSelect, 0)

		If __EXPAND .And. Len(aExpands) > 0
			cFrom := SMSQLQuery(cSelect, cQuery, cOrderBy)
			cCount := SMSQLCount(cQuery)
			cQuery := "PARENT.*"
			For nI := 1 To Len(aExpands)
				oAux := aExpands[nI, 2]
				cQuery += ","
				cQuery += ProcSelect(.oAux[#"fields"], .oAux[#"table"], aExpands[nI, 3], "list", .F., .oAux[#"class"])
			Next
			cQuery += " FROM (" + cFrom + ") as PARENT"
			For nI := Len(aExpands) To 1 STEP -1 
				oAux   := aExpands[nI, 2]
				cAux   := aExpands[nI, 5]
				cQuery += " LEFT JOIN "
				cQuery += ProcFrom(oAux, aQuery, .oAux[#"class"])
				cQuery += " ON " + UnquotTran(aExpands[nI, 1], aParams, {|cInfo| cAux + "." + cInfo })
				cQuery += " AND "
				cQuery += DefFilter(self, .oAux[#"table"], .oAux[#"condition"], aExpands[nI, 3])
			Next
			cAux := ""
			For nI := 1 To Len(aExpands)
				oAux := aExpands[nI, 2]
				cAux += CustFilter(self, .oAux[#"fields"], .oAux[#"query"], .oAux[#"table"], aQuery,, .oAux[#"condition"], aExpands[nI, 3], .F., oAux, .oAux[#"class"], @lFirst)
			Next
			If !Empty(cAux)
				cQuery += " WHERE " + cAux
			EndIf
			cAux := ""
			cSelect := ""
			//For nI := 1 To Len(aExpands)
			//	ProcGroup(self, .oLayout[#"fields"], aExpands[nI, 3], .F., aExpands[nI, 4])
			//Next
			If !Empty(aGrouping)
				aGroups := StrToKArr(Upper(cGrouping), ",")
				cAux := ""
				For nI := 1 To Len(aGroups)
					nPos := aScan(aGrouping, {|aL| aL[1] == aGroups[nI]})
					If nPos > 0
						If !Empty(cAux)
							cAux += ","
						EndIf
						cAux += aGrouping[nPos, 2]
					EndIf
				Next
				If !Empty(cAux)
					cQuery += " GROUP BY " + UPPER(cAux)
				EndIf
			EndIf
			cSelect := "SELECT "
			cOrderBy := ""
		EndIf

		If lUnique
			oGetJson := SMAPIGETJSON_GETJSON():New(self, aStruct, nUrlNv, .T., aQuery, nPage, nMax, nOrder, aIndex,, cTable, cClass)
			lRet := !Empty(SmRestUnique(self, oGetJson, cSelect, cQuery, cOrderBy, lStatus, cTable))
		ElseIf __EXPAND .And. Len(aExpands) > 0
			oGetJson := SMAPIGETJSON_GETJSON():New(self, aStruct, nUrlNv, .F., aQuery, nPage, nMax, nOrder, aIndex,, cTable, cClass)
			lRet := !Empty(SmRestSet(self, oGetJson, cSelect, cQuery, cOrderBy, nOffset, nTop,, lStatus, __CHILDEXP, cCount, cTable))
		Else
			oGetJson := SMAPIGETJSON_GETJSON():New(self, aStruct, nUrlNv, .F., aQuery, nPage, nMax, nOrder, aIndex,, cTable, cClass)
			lRet := !Empty(SmRestSet(self, oGetJson, cSelect, cQuery, cOrderBy, nOffset, nTop,, lStatus, __CHILDEXP,, cTable))
		EndIf
		aSize(aExpands, 0)
	EndIf

	SmRestClear()
	
Return lRet

CLASS SMAPIGETJSON_GETJSON FROM FWCodeBlock
DATA _self
DATA aStruct
DATA nUrlNv
DATA lUnique
DATA aQuery
DATA nPage
DATA nMax
DATA nOrder
DATA aIndex
DATA cPrefix
DATA cTable
DATA cClass
DATA lPFirst
DATA aRecnos
DATA cPJson
DATA lSkipParent

METHOD New()
METHOD Proccess()

ENDCLASS

METHOD New(_self, aStruct, nUrlNv, lUnique, aQuery, nPage, nMax, nOrder, aIndex, cPrefix, cTable, cClass, lPFirst, aRecnos, cPJson, lSkipParent) CLASS SMAPIGETJSON_GETJSON
self:_self   := _self
self:aStruct := aStruct
self:nUrlNv  := nUrlNv
self:lUnique := lUnique
self:aQuery  := aQuery
self:nPage   := nPage
self:nMax    := nMax
self:nOrder  := nOrder
self:aIndex  := aIndex
self:cPrefix := cPrefix
self:cTable  := cTable
self:cClass  := cClass
self:lPFirst := lPFirst
self:aRecnos := aRecnos
self:cPJson  := cPJson
self:lSkipParent := lSkipParent
Return

METHOD Proccess() CLASS SMAPIGETJSON_GETJSON

Return GetJson(self:_self, self:aStruct, self:nUrlNv, self:lUnique, self:aQuery, self:nPage, self:nMax, self:nOrder, self:aIndex, self:cPrefix, self:cTable, self:cClass, self:lPFirst, self:aRecnos, self:cPJson, self:lSkipParent)

/*/{Protheus.doc} GetJson
Processa uma linha da requisição, resultante da consulta em banco
	
@author thiago.santos
@since 15/08/2015
@version 1.0
		
@param self, object, Informar o próprio objeto de REST
@param aStruct, array, Estrutura da resposta, carregada a partir do layout
@param nUrlNv, numeric, Até que valor do url param a requisição já foi processada
@param lUnique, boolean, Se a requisição solicitou resposta única ou não
@param aQuery, array, Array contendo os dados de query string a processar
@param nPage, numeric, O número de página especificado na querystring
@param nMax, numeric, O número de registros máximos especificado na querystring
@param nOrder, character, A ordenação especificada na querystring
@param aIndex, array, As informações de chave primária da estrutura
@param cPrefix, character, Prefixo para os campos, resultante da elementos do layout com subvalue
@param cTable, character, Tabela sendo processada 
/*/
Static Function GetJson(self, aStruct, nUrlNv, lUnique, aQuery, nPage, nMax, nOrder, aIndex, cPrefix, cTable, cClass, lPFirst, aRecnos, cPJson, lSkipParent)
	Local nlen := Len(aStruct)
	Local nParams := Len(::aUrlParms)
	Local aLastSub := {}
	Local cAliasAtu := Alias()
	Local lHasId    := (Upper(aStruct[1, 1]) == "ID")
	Local cRecno    := "_" + Right(cClass, 27) //Limite de tamanho de nome do NG
	Local nlastRecno
	Local aChildQry := {}
	Local cSubJson
	Local aRecChild := {}
	Local nSkipCount := 0
	Local nRecno
	Local lAdded    := .F.
	Local lContinue
	Local cError
	Local uAux
	Local lFirst   := .T.
	Local lCFirst  := .T.
	Local cEntity
	Local cUrlBase
	Local cUrl
	Local nUrl
	Local aArea
	Local cJson := ""
	Local cId
	Local cValue
	Local nInit
	Local nLenIdx
	Local uValue
	Local nI
	Local lChildExp
	Local lSkipped
	Private pk
	Default lPFirst := .T.

	If lUnique .And. !Empty(nUrlNv) .And. nUrlNv < nParams
		lAdded := .T.
		nUrlNv++
		cEntity := ::aUrlParms[nUrlNv]
		If nUrlNv < nParams
			nUrlNv++
			cId := ::aUrlParms[nUrlNv]
		EndIf
		If Len(aStruct[1, 2]) == 2
			If !Empty(aStruct[1, 2, 2])
				::SetContentType(UnquotTran(aStruct[1, 2, 2], aParams, {|cInfo| &cInfo }))
			EndIf
			::SetResponse(&(aStruct[1, 2, 1]))
		Else
			aArea := GetArea() //Guardar área atual. ExecuteQuery não se preocupará com isso
			ExecuteQuery(self, aStruct[1, 2, 3], cId, aQuery, nPage, nMax, nOrder, aStruct[1, 2, 5], aStruct[1, 2, 6], .F., aStruct[1, 2, 4], nUrlNv)
			RestArea(aArea)
		EndIf
	Else
		Default cPrefix := ""

		If cTable != cAliasAtu
			nRecno := (cAliasAtu)->(FieldGet(FieldPos(cRecno)))
		Else
			nRecno := Recno()
		EndIf

		If IsAggreg()
			pk := "AGGREG"
		Else
			If Empty(nRecno)
				Return .T.
			EndIf
			If aScan(aRecnos, nRecno) == 0
				If Empty(aIndex) //Keyid é o recno
					pk := StrZero(nRecno, 14)
				Else
					pk := (cAliasAtu)->(SmRestKeyId(aIndex))
				EndIf
				If Valtype(aRecnos) == "A"
					aAdd(aRecnos, nRecno)
				EndIf
			Else
				Return .T.
			EndIf
		Endif

		If ValType(pk) != nil
			If lPFirst
				lPFirst := .F.
				cJson := "{"
			Else
				cJson := ",{"
			EndIf
			If nInit == 2 .And. !Empty(self:branches) .And. !Empty(SubStr(xFilial(cTable), 3))
				cJson += '"branch":' + SmTrimJson(FieldGet(FieldPos(FPrefix(cTable) + "_FILIAL"))) + ","
				lFirst := .F.
			EndIf
	
			If !lHasId .And. Empty(cGrouping)
				cJson += '"id":' + SmTrimJson(pk)
				lFirst := .F.
			EndIf
	
			For nI := 1 To nLen
				If ValType(aStruct[nI, 2]) == "C"
					uValue := (cAliasAtu)->(TryToGet(aStruct[nI, 3], cAliasAtu))
					If (uAux := ValType(uValue)) == "U" //Campos memos não podem ser obtidos via sql
						If IsAggreg()
							Loop //Quando tem agregação por querystring, campos calculados não são retornados, apenas os retornados via sql
						Endif
						//O uso de restkeyid deve ser só feito com campos obtidos a partir de consultas sql
						//Desta forma, não é preciso usar o recno na tabela original para executá-la
						If IsKeyid(aStruct[nI, 3])
							uValue := (cAliasAtu)->(&(aStruct[nI, 3]))
						ElseIf __ORDERABLES
							Loop //Incluir apenas campos retornáveis pelo sql
						ElseIf Left(aStruct[nI, 3], 4) == "SQL#"
							uValue := (cAliasAtu)->(&(SubStr(aStruct[nI, 3], 5)))
						ElseIf  lSQLOnly
							uValue := (cAliasAtu)->(&(aStruct[nI, 3]))
						Else
							ConOut("recno usado em " + aStruct[nI, 3])
							If Empty(nlastRecno) .Or. nlastRecno != nRecno
								If Empty(nlastRecno)
									ChkFile(cTable) //Para garantir que a tabela estará aberta
								EndIf
								(cTable)->(dbGoTo(nRecno))
								nlastRecno := nRecno
							EndIf
							uAux := ValType(uValue := (cTable)->(&(aStruct[nI, 3])))
						EndIf
					EndIf
					If !__EMPTYFIELDS .And. Empty(uValue)
						Loop
					EndIf
					If !lFirst
						cJson += ","
					EndIf
					cJson += '"' + aStruct[nI, 1] + '":'
					If aStruct[nI, 2] == "L" .Or. uAux == "L"
						//Tratamento especial para booleano porque na pesquisa sql é retornado numérico no lugar
						cJson += ValueField(uValue, "L")
					ElseIf aStruct[nI, 2] == "D" .Or. uAux == "D"
						If uAux == "D"
							uValue := DTOS(uValue)
						EndIf
						cJson += SmTrimJson(uValue)
					Else
						cJson += SmTrimJson(uValue)
					EndIf
				Else
					If ValType(aStruct[nI, 2, 1]) == "A"
						If !lFirst
							cJson += ","
						EndIf
						cJson += '"' + aStruct[nI, 1] + '":'
						::SetResponse(cJson)
						cJson := ""
						GetJson(self, aStruct[nI, 2], nUrlNv, lUnique, aQuery, nPage, nMax, nOrder, aIndex, cPrefix + aStruct[nI, 1] + "_")
					ElseIf IsAggreg() .Or. (Len(aStruct[nI, 2]) > 9 .And. !Empty(aStruct[nI, 2, 10]) .And. !(cAliasAtu)->(&(aStruct[nI, 2, 10])))
						Loop
					ElseIf __EXPAND .And. !Empty(aStruct[nI, 2, 3]) //Caso precise expandir registro filho, a terceira posição conterá o layout
						If SmIsAssocArray(aStruct[nI, 2, 3])
							If !lFirst
								cJson += ","
							EndIf
							cJson += '"' + aStruct[nI, 1] + '":'
							::SetResponse(cJson) //Commitar resposta pois próximo comando fará o mesmo
							cJson := "" //Finalzação do subjson deste item
							cId := aStruct[nI, 2, 2]
							If !Empty(cId)
								cId := &cId
							EndIf
							aArea := GetArea() //Guardar área atual. ExecuteQuery não se preocupará com isso
							lChildexp := __CHILDEXP
							__CHILDEXP := .T.
							ExecuteQuery(self, aStruct[nI, 2, 3], cId, {}, 1, 10,,,, .F., IIF(Len(aStruct[nI, 2]) <= 3, nil, aStruct[nI, 2, 4]))
							__CHILDEXP := lChildexp
							RestArea(aArea)
						Else
							//Precisa deixar pra depois, pois terá que rodar o cursor e pode haver mais de um filho
							aAdd(aChildQry, {nI, .T., {}, '"' + aStruct[nI, 1] + '":['})
							Loop
						EndIf
					Else
						If !lFirst
							cJson += ","
						EndIf
						cJson += '"' + aStruct[nI, 1] + 'Url":'
						cJson += '{"url":' + SmTrimJson(UnquotTran(GetUrl(aStruct[nI, 2, 1]), aParams, {|cInfo| urlConv(cInfo) }))
						cJson += "}"
					EndIf
				EndIf
				If lFirst
					lFirst := .F.
				EndIf
			Next

			If Valtype(cSubJson) == "U" .And. Len(aChildQry) > 0
				lContinue := .T.
				dbSelectArea(cAliasAtu)
				While lContinue
					lSkipped := .F.
					For nI := 1 To Len(aChildQry)
						cSubJson := ""
						lCFirst := aChildQry[nI, 2]
						aRecChild := aChildQry[nI, 3]
						uAux := aStruct[aChildQry[nI, 1]]
						GetJson(self, uAux[2, 3],, .F., aQuery,,,, uAux[2, 5],, uAux[2, 6], uAux[2, 7], @lCFirst, aRecChild, @cSubJson, @lSkipped)
						aChildQry[nI, 2] := lCFirst
						aChildQry[nI, 3] := aRecChild
						aChildQry[nI, 4] += cSubJson
					Next
					lAdded := .T.

					lSkipParent := .T.
					If !lSkipped
						dbSkip()
					Endif

					nSkipCount++
					If lContinue := !Eof()
						lContinue := cTable != cAliasAtu .And. nRecno == (cAliasAtu)->(FieldGet(FieldPos(cRecno)))
					EndIf
				EndDo
				For nI := 1 To Len(aChildQry)
					If lFirst
						lFirst := .F.
					Else
						cJson += ","
					EndIf
					cJson += aChildQry[nI, 4] + "]"
				Next
			EndIf

			cJson += "}"
			
			If ValType(cPJson) == "C"
				cPJson := cJson
			Else
				::SetResponse(cJson)
			Endif
		EndIf
	EndIf
	If !Empty(cAliasAtu)
		dbSelectArea(cAliasAtu)
	EndIf
Return lAdded

/*/{Protheus.doc} SmUrlBase
Define a url base da requisição, para utilização em suburls
	
@author thiago.santos
@since 15/08/2015
@version 1.0
		
@param cWS, character, nome do modelo executado

@return character, a url base
/*/
Function SmUrlBase(cWS)
	Local cUrl0
	Local cUrlBase := Lower(Nvl(HttpHeader("_PATH_"), ""))
	cUrl0 := Lower(cWS)
	
	cUrlBase := Left(cUrlBase, at(cUrl0, cUrlBase) -2)
	
Return cUrlBase

/*/{Protheus.doc} GetUrl
Obtem uma suburl
	
@author thiago.santos
@since 15/08/2015
@version 1.0
		
@param cUrl, character, valor da suburl
@param cPrefix, character, url base (padrão cBASEURL, prenchida com o valor de SmUrlBase)

@return character, a suburl
/*/
Static Function GetUrl(cUrl, cPrefix)
Local cRet
Default cPrefix := ""

cRet := cPrefix

If Left(cUrl, 1) != "/"
	cRet += "/"
EndIf

cRet += cUrl

Return cRet


/*/{Protheus.doc} TableStruct
Obtem uma suburl
	
@author thiago.santos
@since 15/08/2015
@version 1.0
		
@param self, object, o próprio objeto REST
@param oFields, array, trecho do layout referente aos campos a serem processados
@param aLayout, array, layout completo
@param aLayouts, array, lista de layouts obtidas a partir do nome de modelo
@param cJsonName, character, nome do modelo de onde os layouts foram obtidos
@param nUrlNv, numeric, até que nível da url params já se foi processado
@param lUnique, boolean, se a requisição deve retornar apenas um registro
@return character, a suburl
/*/
Static Function TableStruct(self, oFields, cTable, aLayout, aLayouts, cJsonName, nUrlNv, lUnique, cOperation, cParent, cPrefix)
	Local aStruct
	Local aRet    := {}
	Local nlen    := Len(.oFields:aKeys)
	Local cParent2
	Local cCacheKey
	Local aOtherLay
	Local aLay2
	Local aIndex
	Local aLays
	Local cAux
	Local cSubJName
	Local uValue
	Local nPos
	Local nI
	Default cParent := "PARENT"

	If lUnique .And. !Empty(nUrlNv) .And. nUrlNv < Len(::aUrlParms)
		uValue := .oFields[#::aUrlParms[nUrlNv+1]]
		If Empty(uValue)
			SMTHROW TYPE "NOLAYOUT" ERROR "SUB-ENTIDADE NÃO ENCONTRADA"
		Endif
		If Empty(.uValue[#"layout"]) .Or. Upper(.uValue[#"layout"]) == cJsonName
			cAux := .uValue[#"class"]
			If Empty(cAux)
				cAux := .uValue[#"proccess"]
				If Empty(cAux)
					SMTHROW TYPE "INVALIDLAYOUT" ERROR "sublayout inválido em (propriedade " + cValtoChar(nI) + ")"
				Else
					aAdd(aRet, { ::aUrlParms[nUrlNv+1], { cAux, .uValue[#"produces"] }})
				EndIf
			Else
				subLayout(self, oFields, aRet, aExpands, uValue, aLayouts, cJsonName, nI, cParent)
			EndIf
		Else
			subLayout(self, oFields, aRet, aExpands, uValue, aLayouts, cJsonName, nI, cParent)
		EndIf
	Else
		cCacheKey := cJsonName
		If !__EXPAND
			aRet := FWGlbCache(cCacheKey + "TBSTRUCT")
		EndIf
		
		If Empty(aRet)
			aStruct := TableInfo(cTable, SD_TFIELD)
			aRet    := {}
			For nI := 1 To nLen
				uValue := .oFields:aValues[nI]
				If ValType(uValue) != "C"
					If !Empty(.uValue[#"operation"]) .And. !SmContains(cOperation, .uValue[#"operation"], ",")
						Loop //Ignora registro
					EndIf
					If !Empty(.uValue[#"SQLAlias"])
						uValue := .uValue[#"SQLAlias"]
					ElseIf !Empty(.uValue[#"value"])
						uValue := .uValue[#"value"]
						If !Empty(FieldDIC(uValue, SD_FVIRTUAL, cTable ))
							uValue := FieldDIC(uValue, SD_FINIBROW, cTable )
						EndIf
					EndIf
				ElseIf !Empty(FieldDIC(uValue, SD_FVIRTUAL, cTable )) .And. !lSQLOnly
					uValue := FieldDIC(uValue, SD_FINIBROW, cTable )
				EndIf
				If ValType(uValue) == "C"
					cAux := nil
					MySmSQLMeta(uValue, @cAux, 2)
					If !empty(cAux)
						uValue := "SQL#" + cAux
					EndIf
					uValue := Upper(uValue)
					nPos := aScan(aStruct, {|aField| aField[1] == uValue})
					aAdd(aRet, { .oFields:aKeys[nI], IIf(nPos > 0, aStruct[nPos, 2],  "U"), uValue})
				ElseIf !Empty(.uValue[#"subValues"])
					aAdd(aRet, { .oFields:aKeys[nI], TableStruct(self, .uValue[#"subValues"], cTable, aLayout, aLayouts, cJsonName, nUrlNv, lUnique) })
				Elseif Empty(aLayouts) .or. (!NVL(.uValue[#"autoLoad"], .F.) .And. !__EXPAND)
					aAdd(aRet, { .oFields:aKeys[nI], { .uValue[#"url"], .uValue[#"unique"],,,,,,,, .uValue[#"condition"]}})
				ElseIf Empty(.uValue[#"layout"])
					SMTHROW TYPE "INVALIDLAYOUT" ERROR "layout em branco"
				Else //SubLayout
					cParent2 := IIf(!Empty(cParent), cParent + "." + .oFields:aKeys[nI], .oFields:aKeys[nI])
					subLayout(self, oFields, aRet, aExpands, uValue, aLayouts, cJsonName, nI, cParent, cParent2)
				EndIf
			Next
			If TypeSX3(cAux := FPrefix(cTable) + "_MSDT") == "C"
				aAdd(aRet, { "lastUpdate", "C", cAux})
			EndIf
			If !__EXPAND
				FWGlbCache(cCacheKey + "TBSTRUCT", aRet)
			EndIf
		EndIf
		nI := 1
		nLen := Len(aRet)
		While nI <= nLen
			If !RESTHasField(aRet[nI, 1], cPrefix)
				aDel(aRet, nI)
				nLen--
			Else
				nI++
			EndIf
		EndDo
		aSize(aRet, nLen)
	EndIf
Return aRet

//Função para tratar sublayouts. Esta função é chamada quando o parâmetro EXPAND ou EXPAND=TRUE é usado
Static Function subLayout(self, oFields, aRet, aExpands, uValue, aLayouts, cJsonName, nI, cParent, cPrefix)
Local aLays
Local aIndex
Local aLay2
Local cSubJName
Local aOtherLay
Local cAux
Local nPos

If Empty(.uValue[#"layout"]) .Or. Upper(.uValue[#"layout"]) == cJsonName
	aOtherLay := aLayouts
	cSubJName := cJsonName
Else
	cSubJName := .uValue[#"layout"]
	aOtherLay := SmJsonLayout(cSubJName, "GET")
EndIf
cAux := .uValue[#"class"]
If Empty(cAux)
	nPos := 1
Else
	cAux := Upper(cAux)
	nPos := aScan(aOtherLay, {|aL| Upper(.aL[#"class"]) == cAux})
EndIf
If nPos > 0
	If !Empty(cAux := .uValue[#"sqlFilter"])
		aLays := aOtherLay[nPos]
		aIndex := SetIndex(.aLays[#"table"], .aLays[#"index"], .aLays[#"keyFields"])
		aLay2 := TableStruct(self, .aLays[#"fields"], .aLays[#"table"], aLays, aOtherLay, cSubJName,, .F., "list", .aLays[#"table"], cPrefix)
		aAdd(aRet, { .oFields:aKeys[nI], { .uValue[#"url"], .uValue[#"unique"], aLay2, cAux, aIndex, .aLays[#"table"], .aLays[#"class"], .uValue[#"condition"]}})
		aAdd(aExpands, {cAux, aLays, TrtIndFields(aIndex), Upper(.oFields:aKeys[nI]), cParent})
	Else
		aAdd(aRet, { .oFields:aKeys[nI], { .uValue[#"url"], .uValue[#"unique"], aOtherLay[nPos], .uValue[#"filter"], /*aLay2*/, /*cAux*/, /*aIndex*/, /*table*/, /*class*/, .uValue[#"condition"] }})
	EndIf
Else
	SMTHROW TYPE "INVALIDLAYOUT" ERROR "sublayout inválido em (propriedade " + cValtoChar(nI) + ")"
EndIf
aSize(aOtherLay, 0)

Return

/*/{Protheus.doc} ProcSelect
Monta os campos da cláusula SELECT
	
@author thiago.santos
@since 15/08/2015
@version 1.0
		
@param oLayout, array, layout completo
@param cTable, character, Tabela de onde os campos serão obtidos
@param aQuery, array, array com os valores de Querystring
@param aIndex, array, Informações de chave primária
@param cOperation, character, Operação executada (unique ou list)
@return character, os campos da cláusula select
/*/
Static Function ProcSelect(oLayout, cTable, aIndex, cOperation, lGrouped, cClass)
	Local lFirst := .F.
	Local cRet      := IIF(Empty(lGrouped) .and. !IsAggreg(), " " + cTable + ".R_E_C_N_O_", " MIN(" + cTable + ".R_E_C_N_O_)") + " AS _" + Right(cClass, 27)
	Local cAux
	Local nK

	cRet += FieldsSelect(@lFirst, oLayout, "", cTable, cOperation, aIndex, lGrouped)
	
	For nK := 1 To Len(aIndex)
		AddField(@lFirst, @cRet, cTable + "." + aIndex[nK], @cTable,,,,,, aIndex[nK])
	Next

	If TypeSX3(cAux := FPrefix(cTable) + "_MSDT") == "C"
		AddField(@lFirst, @cRet, cTable + "." + cAux, @cTable,,,, lGrouped,, cAux)
	EndIf

Return cRet

/*/{Protheus.doc} FieldsSelect
Função auxiliar para montagem de um campo na cláusula select
	
@author thiago.santos
@since 15/08/2015
@version 1.0
		
@param lFirst, boolean, Se é o primeiro campo a inserir
@param oLayout, object, layout sendo processado
@param cPrefix, character, Prefixo gerado por elementos do layout que contém subvalue
@param cTable, character, Nome da tabela sendo processada
@param cOperation, character, Operação executada (unique ou list)
@return character, o campo da cláusula select
/*/
Static Function FieldsSelect(lFirst, oLayout, cPrefix, cTable, cOperation, aIndex, lGrouped)
	Local oSub
	Local oSubValue
	Local cOps
	Local cField
	Local cRet       := ""
	Local nK

	For nK := 1 To Len(.oLayout:aKeys)
		If ValType(.oLayout:aValues[nK]) == "C"
			cField := Alltrim(.oLayout:aValues[nK])
			If Empty(FieldDIC(cField, SD_FVIRTUAL, cTable )) .Or. lSQLOnly
				AddField(@lFirst, @cRet, @cField, @cTable, @cPrefix, @.oLayout:aKeys[nK], aIndex, lGrouped)
			EndIf
		ElseIf SmisAssocAray(oSub := .oLayout:aValues[nK])
			If !Empty(oSubValue := .oSub[#"subValues"])
				cRet += FieldsSelect(@lFirst, oSubValue, .oLayout:aKeys[nK] + "_", cTable, cOperation, aIndex, lGrouped)
			ElseIf !Empty(cField := .oSub[#"value"]) ;
					.And. (Empty(cOps := .oSub[#"operation"]) ;
							.Or. Upper(cOps) == "SQL" ;
							.Or. SmContains(cOperation, cOps, ",") ;
					)
				//
				AddField(@lFirst, @cRet, @cField, @cTable, @cPrefix, @.oLayout:aKeys[nK], aIndex, lGrouped, .oSub[#"aggregation"], .oSub[#"SQLAlias"], .oSub[#"aggregRule"])
			EndIf
		EndIf
	Next
	
Return cRet

/*/{Protheus.doc} AddField
Mais uma função auxiliar para montagem de um campo na cláusula select
	
@author thiago.santos
@since 15/08/2015
@version 1.0
		
@param lFirst, boolean, Se é o primeiro campo a inserir
@param cRet, character, string com os campos já inseridos (parâmetro de saída)
@param cField, character, Campo a inserir
@param cPrefix, character, Prefixo gerado por elementos do layout que contém subvalue
@param cTable, character, Nome da tabela sendo processada
@param cJsonAlias, character, alias a ser utilizado no campo
/*/
Static Function AddField(lFirst, cRet, cField, cTable, cPrefix, cJsonAlias_, aIndex, lGrouped, cAggregation, cFieldAlias, cAggregRule)
	Local cType
	Local cFieldAdd
	Local lHasAlias
	Local cJsonAlias := IIF(Empty(cJsonAlias_), ".", Upper(cJsonAlias_))
	Local lAdd       := .F.

	If at("?", cField) > 0
		cField := UnquotTran(cField, aParams, bUnQuot)
	Endif

	If !Empty(cFieldAlias) //Se já vier com alias definido, assume-se que será uma expressão SQL
		cField := SmMetaQuery(cField)
	Else
		//Para conversão simples de algumas expressões
		MySmSQLMeta(@cField, @cFieldAlias)
	EndIf

	lHasAlias := !Empty(cFieldAlias)

	Default cFieldAlias := cField

	If IsAggreg()
		If SmConTains(cJsonAlias, cGrouping, ",") 
			cFieldAdd := cField
		ElseIf SmConTains(cJsonAlias, cMaxFields, ",")
			cAggregation := "MAX"
		ElseIf SmConTains(cJsonAlias, cMinFields, ",")
			cAggregation := "MIN"
		ElseIf SmConTains(cJsonAlias, cAvgFields, ",")
			cAggregation := "AVG"
		ElseIf SmConTains(cJsonAlias, cSumFields, ",")
			cAggregation := "SUM"
		ElseIf SmConTains(cJsonAlias, cCountFields, ",")
			cAggregation := "COUNT"
		ElseIf SmConTains(cJsonAlias, cLastFields, ",")
			cAggregation := "LAST"
		ElseIf SmConTains(cJsonAlias, cFirstFields, ",")
			cAggregation := "FIRST"
		Else
			Return ""
		EndIf
		If !Empty(cAggregation)
			cFieldAdd := GetAggreg(cAggregation, cField, cFieldAlias, cAggregRule, cTable, cJsonAlias_)
		EndIf
	ElseIf !Empty(lGrouped) .And. aScan(aIndex, Upper(cFieldAlias)) == 0
		Default cAggregation := "MAX"
		cFieldAdd := cAggregation + "(" + cField + ") AS " + cFieldAlias
	ElseIf lHasAlias
		cFieldAdd := cField + " AS " + cFieldAlias
	Else
		cFieldAdd := cField
	EndIf

	If aScan(aSelect, {|cF| cF == cFieldAlias}) == 0
		cType := IIF(lHasAlias, "U", MyTypeSX3(cFieldAlias))
		lAdd := (!Empty(cType) .And. cType != "M")
		
		If lAdd
			If lFirst
				lFirst := .F.
			Else
				cRet += ","
			EndIf
			
			cRet += Upper(cFieldAdd)
			aAdd(aSelect, cFieldAlias)
		EndIf
	EndIf

Return

/*/{Protheus.doc} ProcFrom
Função para montagem da cláusula from
	
@author thiago.santos
@since 15/08/2015
@version 1.0
		
@param oLayout, array, Layout sendo processado
@param cTable, character, Nome da tabela sendo processada
@param aQuery, array, array com dados da querystring informada
/*/
Static Function ProcFrom(oLayout, aQuery, cPrefix)
Local cRet      := ""
Local cTable    := .oLayout[#"table"]
Local aLQuery   := .oLayout[#"query"]
Local aLQueryFrom := .oLayout[#"queryFrom"]
Local cFrom     := .oLayout[#"fromClause"]
Local nLen      := Len(aQuery)
Local nFil, nFil2
Local cFilField
Local aFrom     := {}
Local aUQuery
LOcal cQuery
Local aUFrom
Local cQFrom
Local cAux
Local nI
Local nPos
Local cComparator

If !Empty(cFrom)
	cFrom := Upper(UnquotTran(cFrom, aParams, bUnQuot))
EndIf
Default cFrom := cTable
Default cPrefix := ""

cFrom := SmMetaQuery(cFrom, aQuery)

cRet += cFrom

If !Empty(aLQueryFrom)
	For nI := 1 To nLen
		_qryStr(aQuery[nI, 1], @cQuery, @cComparator)
		If Empty(cQuery := GetQuery(cPrefix, cQuery))
			Loop
		EndIf
		//Se a query for informada na querystring e cair em uma query definida como array associativo
		If !SmisAssocAray(aUQuery := .aLQuery[#cQuery])
			Loop
		EndIf
		If Empty(cQFrom := .aUQuery[#"from"]) //Se a cláusula from estiver informada
			Loop
		EndIf
		If (nPos := aScan(aFrom, cQFrom := Upper(cQFrom))) == 0 //Se a cláusula from ainda não foi consumida
			aAdd(aFrom, cQFrom)
			aUFrom := .aLQueryFrom[#cQFrom]
			cRet += " "
			If Valtype(aUFrom) == "C"
				cRet += "INNER JOIN " + cQFrom + " ON " + aUFrom
			Else
				cRet += IIF(Empty(cAux := .aUfrom[#"join"]), "INNER JOIN", cAux)
				cRet += " " + IIF(Empty(cAux := .aUfrom[#"table"]), cAux := cQFrom, cAux + " AS " + cQFrom)
				cRet += " ON " + .aUfrom[#"condition"]
			EndIf
			cRet += " AND " + cQFrom + ".D_E_L_E_T_ = ' ' AND "
			cFilField := FPrefix(cQFrom) + "_FILIAL"
			If Empty(FieldDIC(cFilField, SD_FVIRTUAL, cQFrom ))
				nFil := Len(Alltrim(xFilial(cFilField)))
				If nFil > 0
					cFilField2 := FPrefix(cTable) + "_FILIAL"
					//Se o campo filial existe na entidade principal, não dá pra relacionar com entidade que possui
					If !Empty(FieldDIC(cFilField, SD_FVIRTUAL, cTable ))
						SMTHROW TYPE "INVALIDLAYOUT" ERROR "A querystring " + cQFrom + " não é praticável"
					EndIf
					nFil2 := Len(Alltrim(xFilial(cFilField2)))
					If nFil2 > 0
						If nFil == nFil2
							//Se ambas forem centralizadas ou ambas decentralizdas, a relação é simples
							cRet += cQFrom + "." + cFilField + " = " + cFilField2
						ElseIf nFil == 2
							//Se a entidade principal é decentralizada, a relação é com substring
							cRet += cQFrom + "." + cFilField + " = Substring(" + cFilField2 + ",1,2)"
						Else
							//Se a entidade principal é centralizada, a relação é com substring
							cRet += "Substring(" + cQFrom + "." + cFilField + ",1,2) = " + cFilField2
						EndIf
					EndIf
				EndIf
			EndIf
		EndIf
	Next
EndIf
	
Return cRet

/*/{Protheus.doc} GetSize
Retorna o tamanho do campo na tabela
	
@author thiago.santos
@since 15/08/2015
@version 1.0
		
@param cField, character, nome do campo
@param cTable, character, nome da tabela

@return character, tamanho do campo na tabela
/*/
Static Function GetSize(cField, cTable)
Local aTam := TamSX3(cField)
Local nRet

If Empty(aTam)
	nRet := 0
	ConOut("Não encontrado no dicionário campo " + cField)
Else
	nRet := aTam[1]
EndIf

Return nRet

/*/{Protheus.doc} ValueField
Trata o valor do campo de acordo com o tipo informado, para uso em expressões sql
	
@author thiago.santos
@since 15/08/2015
@version 1.0
		
@param cField, character, nome do campo
@param cType, character, tipo do campo

@return character, campo tratado
/*/
Static Function ValueField(cvalue, cType)
	Local cRet
	
	If cType $ "NF"
		cRet := cValue
	ElseIf cType == "L"
		If ValType(cValue) == "L"
			cRet := IIF(cValue, "true", "false")
		Else
			cRet := IIF(Empty(cValue) .Or. Left(cValue, 1) $ "tTvVsSyY", "true", "false")
		EndIf
	Else
		cRet := "'" + StrTran(cValue, "'", "''") + "'"
	Endif
	
Return cRet

/*/{Protheus.doc} SmProcQuery
Processa a clásula where para retorno de lista. Esta função não é usada
pelo facilitador, mas por outros fontes que necessitam gerar filtros
seguindo o mesmo mecanismo da FIRSTAPI
	
@author thiago.santos
@since 15/08/2015
@version 1.0

@param self, object, O próprio objeto do REST		
@param oLayout, array, layout de entidade do FIRSTAPI
@param aFilter, array, filtros de querystring usados
@param cFilter, character, filtro fixo que deverá ser aplicado

@return character, cláusula where
/*/
Function SmProcQuery(self, oLayout, aFilter, cFilter)
Local nIndex := .oLayout[#"index"]
Local cTable := .oLayout[#"table"]
Local lGrouped := .oLayout[#"Grouped"]
Local nKeyFields := .oLayout[#"keyFields"]
Local aIndex
Local nI
Private cJustFields := ""
Private cExclFields := ""
Private lSQLOnly := !Empty(.oLayout[#"SQLOnly"])
Private cUpdAfter
Private cUpdBefore
	
Default nIndex := 1
aIndex := SetIndex(cTable, nIndex, nKeyFields)

TrtIndFields(aIndex)

Return ProcQuery(self, .oLayout[#"fields"], .oLayout[#"query"], ctable, aFilter, cFilter, .oLayout[#"condition"], aIndex, lGrouped, oLayout)

/*/{Protheus.doc} ProcQuery
Processa a clásula where para retorno de lista
	
@author thiago.santos
@since 15/08/2015
@version 1.0

@param self, object, O próprio objeto do REST		
@param oFields, array, Trecho do layout com a informação dos campos a retornar
@param oCondition, array, array associativo com condições de filtro
@param cTable, character, tabela onde a query ocorrerá
@param aQuery, array, parâmetros de querystring
@param cFilter, character, filtro fixo da pesquisa definido em encadeamento de layout
@param cCondition, character, filtro fixo da pesquisa definido em layout
@param aIndex, character, informações de chave primária
@return character, cláusula where
/*/
Static Function ProcQuery(self, ofields, oCondition, cTable, aQuery, cFilter, cCondition, aIndex, lGrouped, oLayout, cPrefix)
Local cRet       := DefFilter(self, cTable, cCondition, aIndex)

cRet += CustFilter(self, ofields, oCondition, cTable, aQuery, cFilter, cCondition, aIndex, lGrouped, oLayout, cPrefix)

Return cRet

Static Function DefFilter(self, cTable, cCondition, aIndex)
Local cRet       := cTable + ".D_E_L_E_T_ = ' '"

If !Empty(aIndex)
	If Right(aIndex[1], 7) == "_FILIAL" .And. !Empty(cEmpAnt)
		cRet += " AND " + SmWhereFilial(cTable, ::branches)
	EndIf
ElseIf (cTable)->(FieldPos(FPrefix(cTable) + "_FILIAL") > 0)
	cRet += " AND " + SmWhereFilial(cTable, ::branches)
EndIf

cCondition := ProcCond(cCondition)
If !Empty(cCondition)
	cRet += " and (" + cCondition + ")"
EndIf

Return cRet

//Função auxiliar da ProcQuery
Static Function CustFilter(self, ofields, oCondition, cTable, aQuery, cFilter, cCondition, aIndex, lGrouped, oLayout, cPrefix, lFirst)
	Local cRet       := ""
	Local nQuery     := Len(aQuery)
	Local lQuery     := !Empty(oCondition) .And. !Empty(.oCondition:aKeys)
	Local nCondition := IIF(lQuery, Len(.oCondition:aKeys), 0)
	Local nFields    := Len(.oFields:aKeys)
	Local aExists    := {}
	Local cOr        := Upper(SmArrPesq(aQuery, {|a| Upper(a[1]) == "CONTAINSOR" },, 2, ""))
	Local cComparator
	Local cChaveComp
	Local aGroup
	Local aValues
	Local cField
	Local cValue
	Local cQTran
	Local aTypes
	Local cType
	Local nPos
	Local nI, nJ, nOp
	Local cOp       := " and "
	Local nMax      := IIF(!Empty(cOr), 2, 1)
	Local cQryTran
	Local lContainsOr := .F.
	Local cAux
	Local lAux
	Default lFirst := .F.

	If !Empty(cFilter)
		_comb(@lFirst, @cRet, @cOp, 1)
		cRet += UnquotTran(cFilter, aParams, bUnQuot)
	EndIf

	For nI := 1 To nQuery
		_qryStr(aQuery[nI, 1], @cField, @cComparator)
		If Empty(cField := GetQuery(cPrefix, cField))
			Loop
		EndIf
		If Empty(cComparator)
			Private &cField := aQuery[nI, 2]
		EndIf
	Next

	cQTran := termFilter(lQuery, cTable, cPrefix, oCondition, oFields, aIndex, oLayout)

	If !Empty(cQTran)
		_comb(@lFirst, @cRet, @cOp, nOp, @lContainsOr)
		cRet += cQTran
	EndIf

	For nOp := 1 to nMax
		For nI := 1 To nQuery
			If nOp > 1
				If !SmContains(Upper(aQuery[nI, 1]), cOr)
					Loop
				EndIf
			Else
				If !Empty(cOr) .And. SmContains(Upper(aQuery[nI, 1]), cOr)
					Loop
				EndIf
			EndIf

			cQTran := WhereFragment(lQuery, cTable, aQuery[nI], cPrefix, oCondition, oFields, aIndex, oLayout)
			If !Empty(cQTran)
				_comb(@lFirst, @cRet, @cOp, nOp, @lContainsOr)
				cRet += cQTran
			EndIf
		Next
	Next

	If lContainsOr
		cRet += ")"
	EndIf

	If (!Empty(cUpdAfter) .Or. !Empty(cUpdBefore)) .And. TypeSX3(cValue := FPrefix(cTable) + "_MSDT") == "C"
		If !Empty(cUpdAfter)
			If IsNumeric(cUpdAfter)
				If lFirst
					lFirst := .F.
				else
					cRet += " and "
				EndIf
				cRet +=  + cValue + " > '" + cUpdAfter + "'"
			Else
				SMTHROW TYPE "INVALIDREQUEST" ERROR "Valor inválido para parâmetro updatedAfter. O valor deve ser data e hora no formato aaaaMMddhhmmss"
			EndIf
		Endif

		If !Empty(cUpdBefore)
			If IsNumeric(cUpdBefore)
				If lFirst
					lFirst := .F.
				else
					cRet += " and "
				EndIf
				cRet +=  + cValue + " <= '" + cUpdBefore + "'"
			Else
				SMTHROW TYPE "INVALIDREQUEST" ERROR "Valor inválido para parâmetro updatedBefore. O valor deve ser data e hora no formato aaaaMMddhhmmss"
			EndIf
		Endif
	EndIf

	If Empty(cPrefix)
		For nI := 1 To Len(aExists)
			cField := GetExists(self, oFields, aExists[nI], aQuery)
			If !Empty(cField)
				If lFirst
					lFirst := .F.
				else
					cRet += " and "
				EndIf
				cRet += cField
			EndIf
		Next
	EndIf

	cRet := SmMetaQuery(cRet)
Return cRet

//Função auxiliar para definir os valores reais dos filtros updatedBy e includedBy
Static Function _byValues(cValue, cField)
Local cRet := "xxx"

cValue := Upper(cValue)
If Empty(cValue) .Or. cValue == "THISAPP"
	cRet := Fly01AppId()
	cField := "_MSAPP"
Else
	cField := "_MSUSR"
	cRet := Fly01AppUser(IIF(cValue == "THISUSER", nil, cValue))
Endif

Return cRet

Static Function _comb(lFirst, cRet, cOp, nOp, lContainsOr)

If lFirst
	lFirst := .F.
Else
	cRet += cOp
	If nOp == 2 .and. cOp == " and "
		lContainsOr := .T.
		cRet += "("
		cOp := " or "
	EndIf
EndIf

Return

/*/{Protheus.doc} SmApiGetComps
Obtém comparações SQL baseadas em parâmetros de querystring e um array de de para

@param aQuery, array, Array de querystrings
@param aDePara, array, Array de de para (campo json X campo tabela)
@param cTable, character, tabela 

@return character, condição SQL gerada

@author thiago.santos
@since 18/10/2016
@version 1.0
/*/
Function SmApiGetComps(aQuery, aDePara, cTable)
Local cRet := ""
Local cField
Local cCond
Local cComparator
Local nLen := Len(aQuery)
Local lFirst := .T.
Local nI

For nI := 1 to nLen
	cComparator := nil
	_qryStr(aQuery[nI, 1], @cField, @cComparator)
	cField := Upper(cField)
	cField := SmArrPesq(aDePara, {|a| Upper(a[1]) == cField },, 2)

	If !Empty(cField)
		cCond := GetLike(aQuery[nI], cField, cTable, cComparator)

		If !Empty(cCond)
			If lFirst
				lFirst := .F.
			else
				cRet += " and "
			EndIf	

			cRet += cCond
		EndIf
	EndIf
Next

Return cRet

/*/{Protheus.doc} SmQryTest
Testa se valor está de acordo com querystring

@return boolean, resutlado do teste

@author thiago.santos
@since 18/10/2016
@version 1.0
/*/
Function SmQryTest(cParameter, cValue, aQry)
Local lRet := .T.
Local cType := ValType(cValue)
Local cValQry
Local cComp
Local aValues
Local nI
Local nLen
Local nLast
Default aQry := aQuery

If Valtype(cParameter) == "A"
	If cType != "A"
		SMTHROW TYPE "SERVERERROR" ERROR "Se cParameter for Array, cValue também deve ser (" + cValToChar(cValue) + ")"
	EndIf
	nLen := Len(cParameter)
	For nI := 1 to nLen
		lRet := SmQryTest(cParameter[nI], cValue[nI], aQry)
		If !lRet
			Exit
		EndIf
	Next
Else
	If cType == "D"
		cValue := DTOS(cValue)
	Else
		//Garantir que valor é string
		cValue := Upper(cValToChar(cValue))
	EndIf
	
	While SmApiGetQry(aQry, cParameter, @cValQry, @cComp, @nLast)
		aValues := Split(cValQry, ",")
		nLen := Len(aValues)
		lRet := .F.
		For nI := 1 To nLen
			aValues[nI] := Upper(aValues[nI])
			If cComp == "="
				lRet := (cValue == aValues[nI])
			ElseIf cComp == ">="
				lRet := (cValue >= aValues[nI])
			ElseIf cComp == "<="
				lRet := (cValue <= aValues[nI])
			ElseIf cComp == ">"
				lRet := (cValue > aValues[nI])
			ElseIf cComp == "<"
				lRet := (cValue < aValues[nI])
			ElseIf cComp == "!="
				lRet := (cValue != aValues[nI])
			ElseIf cType == "D"
				lRet := (Left(cValue, Len(aValues[nI])) == cValue)
			ElseIf cType == "C" .And. Len(cValue) > Len(aValues[nI])
				lRet := (aValues[nI] $ cValue)
			Else
				lret := (aValues[nI] == cValue)
			EndIf
		Next
	EndDo
EndIf

Return lRet

/*/{Protheus.doc} SmApiGetQry
Obtém informação de querystring especfíca

@param aQuery, array, Array de querystrings
@param cParam, array, Nome do parãmetro procurado
@param cValue, character, Valor do parâmetro. Parâmetro de saída
@param cComparator, character, comparador. Parâmetro de saída
@param nLast, integer, para controlar a posição daquerystring retonada. Certo parâmetro pode aparecer várias vezes devido a modificadores de comparação (eq, eg, etc...) por isso, essa função talvez precise ser chamada várias vezes, até retornar .F.

@return boolean, se encontrou a querystring

@author thiago.santos
@since 18/10/2016
@version 1.0
/*/
Function SmApiGetQry(aQuery, cParam, cValue, cComparator, nLast)
Local lRet   := .F.
Local cField
Local nLen := Len(aQuery)
Local nI
Default nLast := 0

cParam := Upper(cParam)
//Para definir a partir de qual parâmetro procurar
nLast++

For nI := nLast to nLen
	_qryStr(aQuery[nI, 1], @cField, @cComparator)
	If lRet := (Upper(cField) == cParam)
		cValue := aQuery[nI, 2]
		nLast := nI
		Exit
	EndIf
Next

Return lRet

/*/{Protheus.doc} GetLike
Analisa um valor de querystring e monta o filtro para o mesmo
	
@author thiago.santos
@since 15/08/2015
@version 1.0
		
@param aQuery, array, Uma parâmetro de query string ({chave, valor})
@param cField, character, nome do campo na tabela
@param cTable, character, Tabela
@param cComparator, character, comparador

@return character, filtro por filial
/*/
Static Function GetLike(aQuery, cField, cTable, cC)
	Local cType
	Local cRet       := ""
	Local aValues    := Split(aQuery[2], ",")
	Local nLen       := Len(aValues)
	Local lSQL       := lSQLOnly
	Local cComp
	Local cValue
	Local nSize
	Local nI
	
	If Empty(cC)
		cC := nil
	EndIf
	If SmisAssocAray(cField)
		If !Empty(.cField[#"SQLAlias"])
			cType := NVL(.cField[#"SQLType"], "C")
			nSize := NVL(.cField[#"SQLSize"], 0)
			cField := .cField[#"value"]
			lSQL := .T.
		Else
			SMTHROW TYPE "INVALIDREQUEST" ERROR "Query string utilizada é proibida para esta api"
		EndIf
	EndIf

	MySmSQLMeta(@cField, @cValue)
	If !Empty(cValue)
		cType := MyTypeSX3(cValue)
		If !lSQL
			nSize := GetSize(cValue, cTable)
		EndIf
		cValue := nil
	Else
		Default cType      := MyTypeSX3(cField)
		If !lSQL
			nSize := GetSize(cField, cTable)
		EndIf
	EndIf

	If nLen > 0
		If nLen > 1
			cRet := "("
		EndIf
		
		If cType == "N" .Or. cType == "F"
			For nI := 1 To nLen
				If VldNum(aQuery[1], @aValues[nI])
					If nI > 1
						cRet += IIF(Empty(cC) .Or. cC != "!=", " OR ", " AND ")
					EndIf
					cRet += cField + NVL(cC, "=") + aValues[nI]
				EndIf
			Next
		ElseIf cType == "L" //Lógico não tem porque ter múltiplas comparações
			If ValType(aQuery[2]) != "C" .Or. !SmContains(Upper(aQuery[2]), "T,TRUE,V,VERDADEIRO,S,SIM,Y,YES,1,F,FALSE,FALSO,N,NÃO,NAO,NO,0", ",")
				If lIsTermFilter
					Return nil
				Else
					SMTHROW TYPE "INVALIDREQUEST" ERROR "Valor inválido para '" + aQuery[1] + "'"
				EndIf
			EndIf
			cRet := cField + NVL(cC, "=") + IIF(Left(aQuery[2], 1) $ "tTvVsSyY1", "1", "0")
		ElseIf cType == "D"
			For nI := 1 To nLen
				If !IsNumeric(aValues[nI]) .Or. Len(aValues[nI]) > 8
					aValues[nI] := CTOD(aValues[nI])
					If !Empty(aValues[nI])
						aValues[nI] := DTOS(aValues[nI])
					EndIf

					If Empty(aValues[nI])
						If !lIsTermFilter
							SMTHROW TYPE "INVALIDREQUEST" ERROR "Valor inválido para '" + aQuery[1] + "'"
						Else
							Return nil
						EndIf
					EndIf
				EndIf
				If nI > 1
					cRet += IIF(Empty(cC) .Or. cC != "!=", " OR ", " AND ")
				EndIf
				If Len(aValues[nI]) >= 8
					cRet += cField + NVL(cC, "=") + "'" + aValues[nI] + "'"
				Else
					cComp := NVL(cC, " LIKE ")
					cRet += cField + cComp + "'" + aValues[nI] + IIF(cComp == " LIKE ", "%'", "'")
				EndIf
			Next
		Else
			For nI := 1 To nLen
				If nI > 1
					cRet += IIF(Empty(cC) .Or. cC != "!=", " OR ", " AND ")
				EndIf
				cValue := StrTran(aValues[nI], "'", "''")
				cComp := NVL(cC, IIF(!Empty(nSize) .And. Len(aValues[nI]) >= nSize, "=", " LIKE "))
				If cComp == " LIKE "
					cValue := "%" + cValue + "%"
				EndIf
				cRet += cField + cComp + Any2DBStr(cValue)
			Next
		Endif

		If nLen > 1
			cRet += ")"
		EndIf
	EndIf

	If Empty(cRet) .Or. (nLen > 1 .And. cRet == "()")
		cRet := nil
	EndIf

Return cRet

//Função auxiliar para validar se uma querystring numérica foi informada com valor aceitável
Static Function VldNum(cField, cValue)
Local lRet       := .T.
Local cChar
Local cDec
Local nI

If cValue == "." .Or. cValue == ","
	If lRet := !lIsTermFilter
		SMTHROW TYPE "INVALIDREQUEST" ERROR "Valor inválido para '" + cValue + "'"
	EndIf
EndIf

If lRet
	For nI := Len(cValue) To 1 Step -1
		cChar := SubStr(cvalue, nI, 1)
		If !(cChar $ "0123456789.,")
			If lRet := !lIsTermFilter
				SMTHROW TYPE "INVALIDREQUEST" ERROR "Valor inválido para '" + cValue + "'"
			EndIf
			Exit
		EndIf
		If cChar == "." .or. cChar == ","
			If Empty(cDec)
				cDec := cChar
			ElseIf cDec == cChar
				If lRet := !lIsTermFilter
					SMTHROW TYPE "INVALIDREQUEST" ERROR "Valor inválido para '" + cValue + "'"
				EndIf
				lRet := .F.
				Exit
			EndIf
		EndIf
	Next
	
	If !Empty(cDec)
		cChar := IIF(cDec == ".", ",", ".")
		cValue := StrTran(cValue, cChar, "")
		If cDec == ","
			cValue := StrTran(cValue, cDec, ".")
		EndIf
	EndIf
EndIf

Return lRet

/*/{Protheus.doc} ProcOrder
Processa a cláusula order
	
@author thiago.santos
@since 15/08/2015
@version 1.0
		
@param cOrder, character, o valor da ordem definido em querystring
@param oFields, array, Informações dos campos obtidas do layout
@param cTable, character, Tabela sendo pesquisada
@param aQuery, array, Todos os parâmetros de querystring
@param aIndex, array, Informações de chave primária

@return character, a cláusula order
/*/
Static function ProcOrder(cOrder, oFields, cTable, aQuery, aIndex)
	Local cRet       := ""
	Local aOrder
	Local lDesc      := .F.
	Local nInit      := IIF(!Empty(aIndex) .And. Right(aIndex[1], 7) == "_FILIAL", 2, 1)
	Local nId        := 0
	Local cId        := ""
	Local aAux
	Local nK
	
	If !Empty(cOrder)
		aOrder     := StrToKArr(cOrder, ",")
		nId        := aScan(aOrder, {|cOrd| Alltrim(Upper((StrToKArr(cOrd, " "))[1])) == "ID" })
	EndIf
	
	
	lDesc := (nId > 0 .And. Upper(Right(aOrder[nId], 5)) == " DESC")
	
	If nId > 0 .Or. Empty(cOrder)
		For nK := nInit To Len(aIndex)
			If aScan(aSelect, Upper(aIndex[nK])) > 0
				If !Empty(cId)
					cId += ","
				EndIf
				cId += aIndex[nK]
				If lDesc
					cId += " DESC"
				EndIf
			EndIf
		Next
	EndIf
	
	If nId > 0
		aOrder[nId] := cId
	EndIf
	
	If Empty(cOrder)
		cOrder := cId
	Else
		For nK := 1 To Len(aOrder)
			If nK != nId
				aAux := StrToKArr(aOrder[nK], " ")
				cId := .oFields[#aAux[1]]
				If Empty(cId)
					SMTHROW TYPE "INVALIDREQUEST" ERROR "Campo '" + aOrder[nK] + "' em order inválido'
				EndIf
				If SmIsAssocArray(cId)
					If Empty(cId := .cId[#"SQLAlias"])
						SMTHROW TYPE "INVALIDREQUEST" ERROR "Campo '" + aOrder[nK] + "' em order inválido'
					Endif
				EndIf
				If Len(aAux) > 1
					aAux[2] := Upper(aAux[2])
					If aAux[2] == "DESC"
						aOrder[nK] := cId + " " + aAux[2]
					ElseIf aAux[2] != "ASC"
						SMTHROW TYPE "INVALIDREQUEST" ERROR "Campo '" + aOrder[nK] + "' em order inválido'
					Else
						aOrder[nK] := cId
					EndIf
				Else
					aOrder[nK] := cId
				EndIf
			EndIf
		Next
		cOrder := ArrToKStr(aOrder, ",")
	EndIf
	
	If !Empty(cOrder)
		cRet := " ORDER BY " + UPPER(cOrder)
	ElseIf !IsAggreg()
		cRet := " ORDER BY " + UPPER(cTable) + ".R_E_C_N_O_"
	EndIf
	
Return cRet

/*/{Protheus.doc} SmRestClear
Processa a cláusula order
	
@author thiago.santos
@since 15/08/2015
@version 1.0
		
@param cOrder, character, o valor da ordem definido em querystring
@param oFields, array, Informações dos campos obtidas do layout
@param cTable, character, Tabela sendo pesquisada
@param aQuery, array, Todos os parâmetros de querystring
@param aIndex, array, Informações de chave primária

@return character, a cláusula order
/*/
Function SmRestClear()

__CHILDEXP := .F.
aSize(aSelect, 0)
aSize(aGrouping, 0)
aSize(aExpands, 0)
aSize(aQuery, 0)
If !Empty(aSQLTemps)
	HTTPBuff("EXEC", {|| AEval(aSQLTemps, {|aTmp| SmSQLRun("IF OBJECT_ID('" + aTmp[2] + "','U') IS NOT NULL DROP TABLE " + aTmp[2])})})
EndIf
If !Empty(aCloseCur)
	HTTPBuff("EXEC", {|| AEval(aCloseCur, {|cCur| IIF(Select(cCur) > 0, (cCur)->(dbCloseArea()), .T.)})})
EndIf
aSize(aSQLTemps, 0)
aSize(aCloseCur, 0)

Return

/*/{Protheus.doc} SmRestBuff
Função auxiliar que adiciona alguma informação temporária ao buffer do rest
na thread atual. Este buffer será limpo assim que o rest terminar de executar

@param cKey, character, chave do buffer
@param uValue, undefined, valor a armazenar. Se não informado, apenas retornará o valor previamente armazenado.

@return undefined, valor previamente armazenado ou nulo

@author thiago.santos
@since 15/08/2015
@version 1.0
/*/
Function SmRestBuff(cKey, uValue)

Return HTTPBuff(cKey, uValue)

/*/{Protheus.doc} SmHTTPBuff
Função semelhante ao SMRESTBuff, mas ela só serve para adicionar valores para serem destruídos no final da requisição HTTP

@param cKey, character, chave do buffer
@param uValue, undefined, valor a armazenar.

@author thiago.santos
@since 09/03/2017
@version 1.0
/*/
Function SmHTTPBuff(cKey, uValue)

If HTTPRequest()
	SmRestBuff(cKey, uValue)
Endif

Return

/*/{Protheus.doc} SmRestTmp
Retorna nome de temporário de banco de dados já registrado, ou
solicita que um nome seja criado. Estes nomes são feitos para serem
usados como nome de tabelas temporárias no banco, as quais o mecanismo
do FIRSTAPI garante a deleção depois que a requisição termina.
	
@author thiago.santos
@since 15/09/2016
@version 1.0
		
@param cTmp, character, nome identificador da tabela. A tabela a ser gerada terá um fator aleatório adicionado a este para garantir a unicidade da mesma entre threads
@param lAdd, boolean, Informa se a função deve apenas retornar um nome já registrado ou criar um novo.

@return character, nome da tabela temporária a ser usada ou nil, caso ela n tenha sido registrada.
/*/
Function SmRestTmp(cTmp, lAdd)
Local cRet := SmArrPesq(aSQLTemps, 1, cTmp, 2)
Default lAdd := .F.

If Empty(cRet) .And. lAdd
	cRet := cTmp + cValToChar(ThreadId()) + "_" + CriaTrab(, .F.)
	aAdd(aSQLTemps, {cTmp, cRet})
EndIf

Return cRet

/*/{Protheus.doc} SmRestCur
Função para informar ao mecanismo do REST sobre cursores que foram criados e que devem ser fechados após o final da requisição

@param cCur, character, Nome do cursor criado

@author thiago.santos
@since 10/03/2017
@version 1.0
/*/
Function SmRestCur(cCur)

aAdd(aCloseCur, cCur)

Return

/*/{Protheus.doc} SmParentKey
Função que recebe um id único do rest e o quebra em um array com o valor de cada
campo que o compõe, de acordo com a entidade informada.
	
@author thiago.santos
@since 15/09/2016
@version 1.0
		
@param cPK, character, id único
@param cParent, character, entidade do id

@return array, array com os valores dos campos que compõem o id
/*/
Function SmParentKey(cPK, cParent)
Local aParent
Local lClear := !SmisAssocAray(cParent)
Local aKeys
Local nIndex
Local cTable
Local aId
Local nMin
Local nI

If lClear .And. !Empty(cPK)
	aId := SmRestBuff(cParent + "," + cPK)
EndIf

If Empty(aId)
	If lClear
		aParent := SmJsonLayout(cParent, "GET")
		aParent := aParent[1]
	Else
		aParent := cParent
	EndIf
	nKeyFields := .aParent[#"keyFields"]
	cTable     := .aParent[#"table"]
	nIndex     := .aParent[#"index"]
	Default nIndex := 1
	aKeys := SetIndex(cTable, nIndex, nKeyFields)

	If !Empty(nKeyFields)
		aSize(aKeys, nKeyFields)
	EndIf

	If !Empty(aKeys) .And. Right(aKeys[1], 7) == "_FILIAL"
		aDel(aKeys, 1)
		aSize(aKeys, Len(aKeys) - 1)
	EndIf
	
	If Empty(cPK)
		aId := {}
		While Len(aId) < Len(aKeys)
			aAdd(aId, '')
		End
	Else
		If Len(aKeys) > 1 //Estará em base 64 se a chave envolver mais de um campo
			cPK := Decode64(cPK)
		EndIf
		aId := Split(cPK, ",")
		nMin := Min(Len(aId), Len(aKeys))
		For nI := 1 to nMin
			If TypeSX3(aKeys[nI], cTable) == "C"
				aId[nI] := Padr(aId[nI], TamSX3(aKeys[nI], cTable)[1])
			EndIf
		Next
		While Len(aId) < Len(aKeys)
			aAdd(aId, '***')
		End
	EndIf
	If lClear
		SmRestBuff(cParent + "," + NVL(cPK, ''), aId)
	EndIf
EndIf

Return aId

/*/{Protheus.doc} SmRestKeyId
Função que gera um id único para o FIRSTAPI
	
@author thiago.santos
@since 15/09/2016
@version 1.0
		
@param aFieldList, undefined, array com os campos para se gerar a chave ou nome da entidade.
@param nIndPesq, numeric, Se aFieldList for o nome da entidade, este campo deve ser informado e será o número do índice de pesquisa para localizar o registro
@param cChave, character, Se aFieldList for o nome da entidade, este campo deve ser informado e será a chave de pesquisa para localizar o registro

@return character, id único para o FIRSTAPI
/*/
Function SmRestKeyId(aFieldList, nIndPesq, cChave)
Local nLen
Local cRet := ""
Local nRecno
Local cTable
Local nInit
Local nI

If ValType(aFieldList) == "C" //Usando restkeyid via nome de layout estrangeiro
	cRet := GetLayKey(aFieldList, nIndPesq, cChave)
Else
	nLen := Len(aFieldList)

	If nlen == 0
		cRet := StrZero(IIF(FieldPos("R_E_C_N_O_") > 0, R_E_C_N_O_, Recno()), 14)
	Else
		nInit := IIF(Right(aFieldList[1], 7) == "_FILIAL", 2, 1)
		For nI := nInit To nLen
			If nI > nInit
				cRet += ","
			EndIf
			If Type(aFieldList[nI]) == "U" .And. FieldPos("R_E_C_N_O_") > 0
				nRecno := R_E_C_N_O_
				cTable := FTable(aFieldList[nI])
				(cTable)->(dbGoTo(nRecno))
				cRet += (cTable)->(SmxIdField(&(aFieldList[nI])))
			Else
				cRet += SmxIdField(&(aFieldList[nI]))
			EndIf
			// Na primeira interação, verifica a chave
			If nI == nInit .And. Empty(cRet)
				Exit
			Endif
		Next

		If nLen > nInit
			cRet := Encode64(cRet)
		EndIf
	EndIf
EndIf

Return cRet

//Tenta obter o valor de um campo de tabela. Se não conseguir retorna nil
Static Function TryToGet(cExpression, cAlias)
Local nPos      := (cAlias)->(FieldPos(cExpression))
Local uRet

If nPos > 0
	uRet   := (cAlias)->(FieldGet(nPos))
EndIf

Return uRet

//Recebe uma string macro executável, a executa e transforma o resutlado em string, para ser usado como fragmento SQL
Static Function conv2Str(cValue)
Local uRet := &cValue
Local cT := ValType(uRet)

If cT == "D"
	uRet := "'" + DTOS(uRet) + "'"
ElseIf cT == "C"
	uRet := "'" + StrTran(Rtrim(uRet), "'", "''") + "'"
ElseIf cT == "L"
	uRet := IIF(uRet, "true", "false")
ElseIf cT == "B" //Bloco de código é usado aqui para inserir fragmentos de SQL que possam envolver condicionais
	uRet := Eval(uRet)
Else
	uRet := cValToChar(uRet)
EndIf

Return uRet

//Recebe uma string macro executável, a executa e transforma o resutlado em string, para ser usado como valor de parâmetro de URL
Static Function urlConv(cValue)
Local uRet := &cValue
Local cT := ValType(uRet)

If cT == "D"
	uRet := DTOS(uRet)
ElseIf cT == "C"
	uRet := RTrim(uRet)
	If at('"', uRet) > 0 .Or. at(',', uRet) > 0
		uRet := '"' + StrTran(uRet, '"', '""') + '"'
	EndIf
	uRet := FWUrlEncode(uRet)
ElseIf cT == "L"
	uRet := IIF(uRet, "true", "false")
ElseIf cT == "B" //Bloco de código é usado aqui para inserir fragmentos de SQL que possam envolver condicionais
	uRet := Eval(uRet)
Else
	uRet := cValToChar(uRet)
EndIf

Return uRet

//Obtem o array de campos do índice da tabela, e índice solicitados
//A quantidade de campos a ser considerada também é informada
Static Function SetIndex(cTable, nIndex, nKeyFields)
Local aIndex
Default nIndex := 1

If nIndex == 0
	aIndex := {}
Else
	aIndex := TableInfo(cTable, SD_TINDEX)
	aIndex := aIndex[nIndex, 2]
	aIndex := StrtoKarr(aIndex, "+")
	If !Empty(nKeyFields)
		aSize(aIndex, nKeyFields)
	EndIf
EndIf

ChkFile(cTable)

Return aIndex

//Esta função irá gerar um id baseado na entidade de FIRSTAPI passada,
//após localizar o registro a partir do índice nIndPesq e a chave cChave
Static Function GetLayKey(cLayout, nIndPesq, cChave)
Local aLayout := SmJsonLayout(cLayout, "GET")
Local cTable
Local nIndex
Local nKeyFields
Local aIndex

aLayout := aLayout[1]

cTable := .aLayout[#"table"]
nIndex := .aLayout[#"index"]
nKeyFields := .aLayout[#"keyFields"]

dbSelectArea(cTable)
dbSetOrder(nIndPesq)

If !SMSeek(xFilial(cTable) + cChave)
	SMTHROW TYPE "INVALIDLAYOUT" ERROR "Não existe registro para a chave" + cChave + " no índice " + cValToChar(nIndPesq) + ", layout " + cLayout
EndIf

aIndex := SetIndex(cTable, nIndex, nKeyFields)

Return SmRestKeyId(aIndex)

//Cria a condição de filtro a partir do id de uma entidade do FIRSTAPI
Static Function QueryId(aIndex, cId, oLayout, cTable, cComparator)
Local cRet := ""
Local lFirst := .F.
Local nLen   := Len(aIndex)
Local aId
Local nPos
Local nI

If nLen > 0
	Default cComparator := "="
	aId := SmParentKey(cId, oLayout)
	nPos := IIF(Right(aIndex[1], 7) == "_FILIAL", 2, 1)
	If nLen != nPos
		If cComparator != "=" .And. cComparator != "!="
			SMTHROW TYPE "InvalidRequest" ERROR "O parâmetro id não suporta modificadores diferentes de eq, ni e di nesta api"
		EndIf
		cRet := "("
	EndIf
	For nI := nPos To nLen
		If lFirst
			cRet += IIF(cComparator == "=", " and ", " or ")
		Else
			lFirst := .T.
		EndIf
		cRet += cTable + "." + aIndex[nI] + cComparator + "'" + StrTran(aId[nI + 1 - nPos], "'", "''") + "'"
	Next
	If nLen != nPos
		cRet += ")"
	EndIf
ElseIf Val(cId) == 0 //A chave é recno
	SMTHROW TYPE "INVALIDREQUEST" ERROR "Id inválido!"
Else
	cRet := "R_E_C_N_O_ = " + cValToChar(Val(cId))
EndIf

Return cRet

//Retorna o valor de um parâmetro de agregação passado via querystring
Static Function AggrPar(cPar, aQuery)
Local nAt
Local cRet       := ""

nAt := aScan(aQuery, {|aP| Upper(aP[1]) == cPar})
If nAt > 0
	cRet := Upper(aQuery[nAt, 2])
EndIf

Return cRet

//Determina se a requisição atual informou alguma agregação
Static Function IsAggreg(cPrefix)

If Valtype(isAggreg) == "U"
	isAggreg := _aggreg(cPrefix, cGrouping) .Or. _aggreg(cPrefix, cMaxFields) ;
		.Or. _aggreg(cPrefix, cMinFields) .Or. _aggreg(cPrefix, cAvgFields) ;
		.Or. _aggreg(cPrefix, cSumFields) .Or. _aggreg(cPrefix, cCountFields) ;
		.Or. _aggreg(cPrefix, cLastFields) .Or. _aggreg(cPrefix, cFirstFields)
EndIf

Return isAggreg

//Função auxiliar para IsAggreg
Static Function _aggreg(cPrefix, cClause)
Local lRet       := .F.

If Empty(cPrefix)
	lRet := (!Empty(cClause) .And. at(".", cClause) == 0)
Else
	lRet := (!Empty(cClause) .And. at(Upper("," + cPrefix) + ".", "," + Upper(cClause)) > 0)
EndIf

Return lRet

//Obtém o nome do campo a ser filtrado, informado via querystring
//o intuito desta função é remover prefixos, para que a pesquisa possa
//ser feita filtrando campo de subitens também, quando expand é usado
Static Function GetQuery(cPrefix, cQuery)
Local nLen
Local cRet

If Empty(cPrefix)
	If at(".", cQuery) == 0
		cRet := cQuery
	EndIf
Else
	nLen := Len(cprefix) + 1
	If Upper(Left(cQuery, nLen)) == Upper(cPrefix) + "."
		cRet := SubStr(cQuery, nLen + 1)
	EndIf
Endif

Return cRet

//Função que gera um filtro pela chave primária da tabela
//Ela é chamada quando o id é passado na url
Static Function UniqueFilter(aIndex, oLayout, cKey)
Local cTable := .oLayout[#"table"]
Local aKey := SmParentKey(cKey, oLayout)
Local cRet := ""
Local nIni
Local nI

If Empty(aIndex)
	cRet := cTable + ".R_E_C_N_O_ = " + cValToChar(Val(aKey[1]))
Else
	nIni := IIF(Right(aIndex[1], 7) == "_FILIAL", 2, 1)
	For nI := nIni to Len(aIndex)
		If nI > nIni
			cRet += " AND "
		EndIf
		cRet += aIndex[nI] + " = '" + StrTran(aKey[nI + 1 - nIni], "'", "''") + "'"
	Next
Endif

Return cRet

//Obtém um fragmento de SQL do tipo exists, para gerar filtros
//a partir de campos de subitens
Static Function GetExists(self, oFields, cField, aQuery)
Local uValue    := .oFields[#cField]
Local cSubJName
Local aOtherLay
Local aIndex
Local aLays
Local cAux
Local nPos
Local cRet

If !Empty(uValue)
	cSubJName := .uValue[#"layout"]
	aOtherLay := SmJsonLayout(cSubJName, "GET")
	cAux := .uValue[#"class"]
	If Empty(cAux)
		nPos := 1
	Else
		cAux := Upper(cAux)
		nPos := aScan(aOtherLay, {|aL| Upper(.aL[#"class"]) == cAux})
	EndIf
	If nPos > 0
		If Empty(cAux := .uValue[#"sqlFilter"])
			cAux := .uValue[#"Filter"]
		EndIf
		aLays := aOtherLay[nPos]
		cAux := UnquotTran(cAux, aParams, {|cInfo| cInfo })
		cRet := ProcQuery(self, .aLays[#"fields"], .aLays[#"condition"], .aLays[#"table"], aQuery, cAux, .aLays[#"condition"], aIndex, .F., aLays, cField)
	EndIf

	If !Empty(cRet)
		cRet := "EXISTS (SELECT * FROM " + .aLays[#"table"] + " WHERE " + cRet + ")"
	EndIf
ElseIf cField == "PARENT" //Para ajudar a saber quais apis de entidades filhas ainda não apontam para o parent
	SMTHROW TYPE "ERROR" ERROR "Esta entidade não suporta querystring parent"
EndIf

Return cRet

//Retorna o fragmento de SQL do group by
Static Function ProcGroup(self, oFields, aIndex, lGrouped, cPrefix)
Local cRet       := ""
Local cV
Local nI

If !Empty(lGrouped)
	If Empty(aIndex)
		SMTHROW TYPE "INVALIDLAYOUT" ERROR "Não se pode usar grouped com index = 0, ie, id = recno"
	EndIf
	For nI := 1 To Len(aIndex)
		If nI > 1
			cRet += ","
		EndIf
		cRet += aIndex[nI]
	Next
ElseIf !Empty(cGrouping)
	aGroup := StrToKArr(cGrouping, ",")
	lGrouped := .F.
	For nI := 1 To Len(aGroup)
		cV := aGroup[nI]
		cV := GetQuery(cPrefix, cV)
		cV := .oFields[#cV]
		If !Empty(cV)
			addGroup(@lGrouped, @cRet, aGrouping, Upper(agroup[nI]), cV)
		EndIf 
	Next
	If !lGrouped
		SMTHROW TYPE "INVALIDREQUEST" ERROR "Parâmetro group inválido: " + cGrouping
	EndIf
EndIf

Return cRet

//Função auxiliar para controle dos agrupamento gerados por procGroup
Static Function addGroup(lGrouped, cRet, aGrouping, cGroup, cV)
Local cAux, cAux2
Local aGroup
Local nI

If IsKeyid(cV)
	nI := at("SMRESTKEYID({", Upper(cV))
	If nI > 0
		aGroup := SubStr(cV, nI + 13)
		nI := at("})", aGroup)
		If nI > 0
			aGroup := Left(aGroup, nI-1)
			aGroup := StrToKarr(aGroup, ",")
			cAux := ""
			For nI := 1 To Len(aGroup)
				If nI > 1
					cAux += ","
				EndIf
				cAux += (cAux2 := StrTran(Alltrim(aGroup[nI]), "'", ""))
				aAdd(aGrouping, {Upper(cGroup), cAux2})
			next
		EndIf
	EndIf
Else
	cAux := cV
	aAdd(aGrouping, {Upper(cGroup), cV})
Endif

If !Empty(cAux)
	If lGrouped
		cRet += ","
	Else
		lGrouped := .T.
	EndIf
	cRet += cAux
EndIf

Return

//Determina se o valor informado é para gerar um id único da FIRSTAPI
Static Function IsKeyid(cInfo)

Return "SMRESTKEYID(" $ Upper(cInfo)

Static Function MyTypeSX3(cFieldAlias)
Local cTable     := FTable(cFieldAlias)
Local cField     := cFieldAlias
Local uRet

If at("(", cField) == 0 .And. at(" ", cField) == 0 .And. at(",", cField) == 0
	While Right(cField, 1) == "_"
		cField := Left(cField, Len(cField) - 1)
	EndDo
	uRet := TypeSX3(cField, cTable)
	If lSQLOnly .And. Empty(uRet)
		uRet := "U"
	EndIf
Endif

Return uRet

//Função para tratamento de metacampos, isto é, expressões especiais
//que o facilitador transforma em SQL sem a necessidade de explicitamente
//declarar um fragmento SQL no layout (como MEMO(..), ou SUBSTRING(...))
Static Function MySmSQLMeta(uValue, cFieldAlias, nType)

If Empty(cFieldAlias)
	//É preciso adicionar algo ao alias do campo porque este mesmo campo que for tratado
	//pela SmSQLMeta pode compor a chave primária. Se SmSQLMeta mudar o campo por qualquer motivo,
	//ele pode corromper a chave. Deixando o nome de um campo tratado diferente na hora de montar o select
	//garante que os campos da chave poderão ser obtidos com seu nome original e poderão ser usados
	//no smrestkeyid
	SmSQLMeta(@uValue, @cFieldAlias,, nType, "__")
EndIf

Return

//Função auxiliar para RESTHasField
Static Function _hasF(cPrefix, cField, cClause)
Local cComp
Local lret

If Empty(cPrefix)
	cComp := cField
Else
	cComp := cPrefix + "." + cField
EndIf

lRet := SmContains(cComp, cClause, ",")
lRet := lRet .Or. Upper("," + cComp + ".") $ Upper("," + cClause)

Return lRet

/*/{Protheus.doc} RESTHasField
Função auxiliar para informar se determinado campo deve ser retornado pelo REST.
campos podem ser excluídos do resultset por meio das querystrings especiais JUSTFIELDS
e EXCLUDEFIELDS, além de que, quando parâmetros de agregação são usados, automaticamente
só os campos explicitados são retornados 
	
@author thiago.santos
@since 15/08/2015
@version 1.0
		
@param cField, character, campo
@param cPrefix, character, prefixo (entidade pai)

@return boolean, se o campo deve ser incluso no retorno
/*/
Function RESTHasField(cField, cPrefix)

Return (Empty(cJustFields) .Or. _hasF(cPrefix, cField, cJustFields)) ;
 	.and. (Empty(cExclFields) .Or. !_hasF(cPrefix, cField, cExclFields))

//Função para obter fragmento de SQL com expressão de agregação, que irá na cláusula SELECT
Static Function GetAggreg(cAggregation, cField, cFieldAlias, aAggregRule, cTable, cJsonAlias_)
//Local nI
//Local nFil
//Local nFil2
Local cRet

If !Empty(aAggregRule) .And. !Empty(cRet := .aAggregRule[#cAggregation])
	cRet := "(" + cRet
EndIf

If Empty(cRet)
	If cAggregation == "LAST" .Or. cAggregation = "FIRST"
		//TODO Criar forma performática para efetuar o LAST e o FIRST
		/*cRet := "(SELECT TOP 1 " + cField
		cRet +=		"	FROM (" + FROMCALUSE +") SUB"
		cRet +=		"	WHERE SUB.D_E_L_E_T_ = '' "
		nFil  := Len(Alltrim(xFilial(cParent)))
		nFil2 := Len(Alltrim(IIF(Empty(cValParent), xFilial(cChild), cValParent)))
		If !Empty(aGrouping)
			For nI := 1
				cRet += "SUB." + ORIG.paymentDate AND SUB.priori = ORIG.priori AND SUB.E1_FILIAL = '01  '
				cRet +=		"	ORDER BY R_E_C_N_O_ DESC) balance, 
			Next
		EndIf*/
	Else
		cRet := cAggregation + "(" + cField
	EndIf
EndIf

If Empty(cRet)
	SMTHROW TYPE "INVALIDRESQUEST" ERROR cAggregation + " não suportada para " + cJsonAlias_
Else
	cRet += ") AS " + cFieldAlias
Endif

Return cRet

//Função auxiliar para analisar uma querystring, preenchendo cField com o nome da propriedade
//e cComparator com o comparador, se informado.
//Comparadores podem ser passados na querystring adicionando "_comparador" como sufixo da propriedade.
//Os comparadores suportados são:
//"eq": Exatamente igual
//"di" ou "ne": Diferente
//"ge": Maior ou igual
//"gt": Maior
//"le": Menor ou igual
//"lt": Menor
//A comparação padrão varia de acordo com o tipo de campo:
//Para caracter: LIKE '%VALOR%' ou exatamente igual, se o valor informado for do tamanho do campo
//Para Númerico: extamente igual
//Para tipo data: LIKE 'VALOR%'
Static Function _qryStr(cQuery, cField, cComparator)
Local nJ := at("_", cQuery)

cComparator := nil
cField := cQuery
If nJ > 0
	cComparator := Upper(SubStr(cField, nJ + 1))
	If cComparator == "EQ"
		cComparator := "="
	ElseIf cComparator == "GT"
		cComparator := ">"
	ElseIf cComparator == "GE"
		cComparator := ">="
	ElseIf cComparator == "LT"
		cComparator := "<"
	ElseIf cComparator == "LE"
		cComparator := "<="
	ElseIf cComparator == "DI" .Or. cComparator == "NE"
		cComparator := "!="
	EndIf
	cField := Left(cField, nJ - 1)
EndIf

Return

//Função auxiliar para processar a propriedade "condition" dos layouts de REST
Static Function ProcCond(cCondition)
Local cRet := cCondition

If !Empty(cRet)
	If !(Valtype(cRet) $ "CU")
		cRet := .cRet[#"sql"]
	EndIf

	If ValType(cRet) == "C" .And. Left(cRet, 1) == "{" //É bloco de código
		cRet := Eval(&cRet)
	EndIf

	If ValType(cRet) == "C" .and. !Empty(cRet)
		cRet := UnquotTran(cRet,, bUnQuot)
	EndIf
EndIf

Return cRet

Static Function TrtIndFields(aIndex) //remover funções
Local nLen := Len(aIndex)
Local cField
Local nAt
Local nI

For nI := 1 to nLen
	cField := Alltrim(aIndex[nI])
	nAt := At("(", cField)
	If nAt > 0
		While nAt > 0
			cField := SubStr(cField, nAt + 1)
			nAt := rat(")", cField)
			If nAt > 0
				cField := Left(cField, nAt - 1)
			EndIf
			nAt := At("(", cField)
		End
		
		nAt := at(",", cField)
		
		If nAt > 0
			cField := Left(cField, nAt - 1)
		EndIf
		aIndex[nI] := cField
	EndIf
Next

Return aIndex

/*/{Protheus.doc} RESTPrepQuery
Prepara os parâmetros de querystring para serem analisados pelo FIRSTAPI
	
@author thiago.santos
@since 23/11/2016
@version 1.0
/*/
Function RESTPrepQuery()
Local cQuery  := HTTPHeader("_QUERY_")
Local cStack  := ProcName(1)
Local nPos
Local nI
Local aItem
Local cAux
Local cAux2
Local cUTF8

//Declara as variáveis abaixo como private, mas fazendo-as pertencer à função logo acima da pilha
_SetNamedPrvt("cJustFields", "", cStack)
_SetNamedPrvt("cExclFields", "", cStack)
_SetNamedPrvt("cUpdAfter", nil, cStack)
_SetNamedPrvt("cUpdBefore", nil, cStack)
_SetNamedPrvt("SIMULATION", .F., cStack) //Para simulação de inclusão
_SetNamedPrvt("__EDITABLE", .F., cStack) //Para simulação de inclusão
_SetNamedPrvt("SIM_FIELD", "", cStack)
_SetNamedPrvt("__TOKENIZE", .F., cStack)

__EXPAND      := .F.
__EMPTYFIELDS := .T.
__ORDERABLES  := .F.
lIsTermFilter := .F.

If Empty(cQuery)
	aQuery := {}
Else
	//----------------------------------------
	// Levanta as querystrings para comparação na tabela
	//----------------------------------------
	aQuery := StrTokArr(cQuery,"&")
	For nI := 1 To Len(aQuery)
		aItem := {}
		nPos := at("=", aQuery[nI])
		If nPos > 0
			aAdd(aItem, cAux := Upper(Left(aQuery[nI], nPos - 1)))
			cAux2 := FWURLDecode(StrTran(SubStr(aQuery[nI], nPos + 1),"+","%20"))
			cUTF8 := DecodeUTF8(cAux2)
			If cUTF8 != nil
				cAux2 := cUTF8
			EndIf
			aAdd(aItem, cAux2)
		Else
			aAdd(aItem, cAux := Upper(aQuery[nI]))
			Aadd(aItem, cAux2 := "")
		EndIf
		If cAux == "EXPAND"
			__EXPAND := (Empty(cAux2) .Or. Upper(cAux2) == "TRUE")
		ElseIf cAux == "EMPTYFIELDS"
			__EMPTYFIELDS := (Upper(cAux2) == "TRUE")
		ElseIf cAux == "ORDERABLESONLY"
			__ORDERABLES := (Empty(cAux2) .Or. Upper(cAux2) == "TRUE")
		ElseIf cAux == "UPDATEDAFTER"
			If Empty(cUpdAfter) .Or. cUpdAfter < cAux2
				cUpdAfter := cAux2
			Endif
		ElseIf cAux == "UPDATEDBEFORE"
			If Empty(cUpdBefore) .Or. cUpdBefore > cAux2
				cUpdBefore := cAux2
			Endif
		Elseif cAux == "JUSTFIELDS"
			If !Empty(cJustFields)
				cJustFields += ","
			EndIf
			cJustFields += cAux2
		Elseif cAux == "EXCLUDEFIELDS"
			If !Empty(cExclFields)
				cExclFields += ","
			EndIf
			cExclFields += cAux2
		ElseIf Upper(aItem[1]) == "SIMULATION"
			SIMULATION := .T.
			SIM_FIELD := aItem[2]
		ElseIf Upper(aItem[1]) == "EDITABLE"
			__EDITABLE := .T.
		ElseIf Upper(aItem[1]) == "TOKENIZE"
			__TOKENIZE := .T.
		EndIf
		aQuery[nI] := aItem
	Next
EndIf

cJustFields := Upper(cJustFields)
cExclFields := Upper(cExclFields)

Return

Function SmIsGetAPI()

Return !Empty(aSelect)

/*/{Protheus.doc} SmQueryString
Retorna o valor da queryString. Só funciona se a chamada vier de REST a passar pelos layouts
	
@param cQuery, character, nome do parâmetro
@param cDefault, character, valor default

@author thiago.santos
@since 24/04/2017
@version 1.0
/*/
Function SmQueryString(cQuery, cDefault)
Local cPesq := Upper(cQuery)
Local cRet := SmArrPesq(aQuery, {|a| Upper(a[1]) == cPesq},, 2, cDefault)

Return cRet


Static Function WhereFragment(lQuery, cTable, aQuery, cPrefix, oCondition, oFields, aIndex, oLayout)
Local cRet        := ""
Local cField
Local cComparator
Local cQTran
Local cQryTran
Local aTypes
Local cChaveComp
Local aValues
Local cAux
Local cV
Local nJ

_qryStr(aQuery[1], @cField, @cComparator)
If !Empty(cField)
	Private &cField := aQuery[2]
EndIf
If !Empty(cField := GetQuery(cPrefix, cField))

	If lQuery .And. !Empty(cV := .oCondition[#cField])
		If !Empty(cComparator) .And. cComparator != "="
			SMTHROW TYPE "INVALIDREQUEST" ERROR "O parâmetro " + cField + " não suporta modificador de comparação"
		EndIf
		If SmisAssocAray(cV)
			cQTran := .cV[#"value"]
			aTypes := .cV[#"types"]
			cChaveComp := .cV[#"foreignKey"]
		Else
			cChaveComp := nil
			cQTran := cV
			aTypes := nil
		EndIf
		aValues    := Split(aQuery[2], ",")
		If Len(aValues) == 1
			If !Empty(cChaveComp)
				If lIsTermFilter
					//Por enquanto, ignora ids de chave estrangeira composta no termFilter
					Return nil
				EndIf
				&cField := SmParentKey(&cField, cChaveComp)
			EndIf
			cQryTran := IIF(Left(cQTran, 3) == "{||", Eval(&(cQTran)), cQTran)
			If !Empty(cQryTran)
				cRet := UnquotTran(cQryTran, aParams, bUnQuot)
			EndIf
		Else
			For nJ := 1 to Len(aValues)
				&cField := aValues[nJ]
				If !Empty(cChaveComp)
					&cField := SmParentKey(&cField, cChaveComp)
				EndIf
				cQryTran := IIF(Left(cQTran, 3) == "{||", Eval(&(cQTran)), cQTran)
				If !Empty(cQryTran)
					cQryTran := UnquotTran(cQryTran, aParams, bUnQuot)
				EndIf
				If !Empty(cQryTran)
					cQTran := "(" + cQryTran + ")"
					If !Empty(cRet)
						cRet += IIF(Empty(cComparator) .Or. cComparator != "!=", " OR ", " AND ")
					EndIf
					cRet += cQTran
				EndIf
			Next
			&cField := aQuery[2]
		EndIf
	ElseIf !Empty(cV := .oFields[#cField])
		cRet := GetLike(aQuery, cV, cTable, cComparator)
	ElseIf UPPER(cField) == "ID"
		aValues    := Split(aQuery[2], ",")
		If Len(aValues) == 1
			cRet := QueryId(aIndex, aValues[1], oLayout, cTable, cComparator)
		Else
			For nJ := 1 to Len(aValues)
				cQTran := QueryId(aIndex, aValues[nJ], oLayout, cTable, cComparator)
				If !Empty(cQTran)
					cQTran := "(" + cQTran + ")"
					If !Empty(cRet)
						cRet += IIF(Empty(cComparator) .Or. cComparator != "!=", " OR ", " AND ")
					EndIf
					cRet += cQTran
				EndIf
			Next
		EndIf
	ElseIf UPPER(cField) == "LASTUPDATE"
		cRet := GetLike(aQuery, FPrefix(cTable) + "_MSDT", cTable, cComparator)
	ElseIf UPPER(cField) == "INCLUDEDBY" .Or. UPPER(cField) == "UPDATEDBY"
		aQuery[2] := _byValues(aQuery[2], @cAux)
		If Empty(cComparator)
			cComparator := "="
		Endif
		cRet := GetLike(aQuery, FPrefix(cTable) + cAux ;
					+ IIF(UPPER(cField) == "UPDATEDBY", "A", "I"), cTable, cComparator)
	EndIf
EndIf

If !Empty(cRet)
	cRet := "(" + cRet + ")"
EndIf

Return cRet

Static lIsTermFilter := .F.


/*/{Protheus.doc} SmIsTermFilter
Retorna se est� sendo processado um filtro aplicado de termo, isto �, pra v�rios campos de uma vez

@author thiago.santos
@since 24/06/2017
@version 1.0
/*/
Function SmIsTermFilter()

Return lIsTermFilter

Static Function termFilter(lQuery, cTable, cPrefix, oCondition, oFields, aIndex, oLayout)
Local aFilterFields
Local cQTran
Local cProperty
Local nI
Local nLen
Local cRet    := ""
Local lFirst  := .T.

If Type("termFilter") == "U" .Or. Empty(termFilter)
	Return
EndIf

If Type("termFilterFields") == "U"
	SMTHROW TYPE "INVALIDREQUEST" ERROR "O uso do parâmetro termFilter deve ser obrigatoriamente acompanhado de termFilterFields"
EndIf

aFilterFields := StrToKArr(termFilterFields, ",")
lIsTermFilter := .T.
nLen := Len(aFilterFields)
For nI := 1 to nLen
	cProperty := Upper(aFilterFields[nI])
	If cProperty == "SUBTITLECODE" //Ignorar subtitlecode pra tudo o q for termFilter
		Loop
	EndIf
	cQTran := WhereFragment(lQuery, cTable, {cProperty, termFilter}, cPrefix, oCondition, oFields, aIndex, oLayout)
	If !Empty(cQTran)
		If lFirst
			lFirst := .F.
		Else
			cRet += " or "
		EndIf
		cRet += cQTran
	EndIf
Next
lIsTermFilter := .F.

If !lFirst
	cRet := "(" + cRet + ")"
EndIf

Return cRet