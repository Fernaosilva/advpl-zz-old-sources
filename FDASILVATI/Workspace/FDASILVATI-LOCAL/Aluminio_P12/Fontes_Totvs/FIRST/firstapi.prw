#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "ISAMQry.CH"
#INCLUDE "RESTFUL.CH"
//Nome do job de execução assíncrona da FIRST API
#DEFINE JOBNAME "ASYNCFIRSTAPI"

WSRESTFUL first DESCRIPTION "first" PATH "/first/api/v1" 
	WSDATA model as string
	WSDATA idUrlParam as string
	WSDATA order AS STRING OPTIONAL
	WSDATA max as STRING OPTIONAL
	WSDATA page as STRING OPTIONAL
	WSDATA updatedAfter as STRING OPTIONAL
	WSDATA branches as STRING OPTIONAL

	WSMETHOD GET DESCRIPTION "get" WSSYNTAX "/first/* || /first?";
		PRODUCES APPLICATION_JSON
	
	WSMETHOD POST DESCRIPTION "POST" PATH "{model}";
		PRODUCES APPLICATION_JSON

	WSMETHOD PUT DESCRIPTION "PUT" PATH "{model}/{idUrlParam}";
		PRODUCES APPLICATION_JSON

	WSMETHOD PUT putUnique DESCRIPTION "PUT" PATH "{model}";
		PRODUCES APPLICATION_JSON

	WSMETHOD DELETE DESCRIPTION "DELETE" PATH "{model}/{idUrlParam}";
		PRODUCES APPLICATION_JSON

END WSRESTFUL

WSMETHOD GET WSRECEIVE order, max, page, branches, updatedAfter WSSERVICE first

Return SmFApiGet(self)

WSMETHOD POST PATHPARAM model WSREST first

Return SmFApiMVC(self, "post")

WSMETHOD PUT PATHPARAM model, idUrlParam WSREST first

Return SmFApiMVC(self, "put")

WSMETHOD PUT putUnique PATHPARAM model WSREST first

Return SmFApiMVC(self, "put")

WSMETHOD DELETE PATHPARAM model, idUrlParam WSREST first

Return SmFApiMVC(self, "delete")

Function SmFApiGet(self, cModel)
Local nLen       := Len(::aUrlParms)
Local lRet       := .T.

TRY
	Default cModel := ::aUrlParms[1]
	::model := cModel
	If nLen < 1 .And. Empty(cModel)
		SMTHROW TYPE "NOLAYOUT" ERROR "Modelo não informado"
	EndIf

	If nLen > 1
		::idUrlParam := ::aUrlParms[2]
	EndIf
	
	Private ENTITY_ID := ::idUrlParam
	lRet := SmAPIGetJson(self, cModel, ::idUrlParam, Min(nLen, 2))
CATCH TO oErr
	SmRestClear()
	SmRestError(self, @lRet, oErr)
ENDTRY

Return lRet

Function SmFApiMVC(self, cOper, cModel, aContent, nTypeError)
Local cContent
Local oErr
Local cRet
Local lRet     := .F.

If Empty(aContent)
	cContent := ::GetContent()
EndIf

Private ENTITY_ID := ::idUrlParam
If !Empty(ENTITY_ID)
	ENTITY_ID := FwUrlDecode(ENTITY_ID)
Endif
TRY
	Default cModel := ::model
	SmRestVldBasic(self, .F.)
	cRet := SmMVCJson(cModel, cContent, cOper, aContent)
	lRet := .T.

	HTTPSetStatus(200,"OK")
	If Left(cRet, 1) == "{"
	::SetResponse(cRet)
	Else
		TRY
			SmAPIGetJson(self, cModel, SmGetJsonObj(cRet))
		CATCH
			::SetResponse('{"id":' + cRet + '}')
		ENDTRY
	EndIf
CATCH TO oErr
	cRet := SmRestError(self, @lRet, oErr, nTypeError)
	If nTypeError == 2
		::SetResponse(cRet)
	Endif
ENDTRY

SmMVCJsonUnlock()

Return lRet

WSRESTFUL firstBatch DESCRIPTION "first" PATH "/first/api/v1/batch" 
	WSDATA GUID as STRING OPTIONAL
	WSDATA idUrlParam as string
	WSDATA model as string

	WSMETHOD POST DESCRIPTION "POST" PATH "" PRODUCES APPLICATION_JSON
	WSMETHOD GET DESCRIPTION "GET" PATH "{GUID}" PRODUCES APPLICATION_JSON

END WSRESTFUL

WSMETHOD POST WSREST firstBatch
Local lRetTotal  := .T.
Local lRet       := .T.
Local lRetItem   := .T.
Local aContent   := ::GetContent()
Local cGUID      := FWUUIDV1()
Local aRegs      := {{"Z16_ENV","Z16_FILIAL","Z16_GUID","Z16_ENTITY","Z16_OPER","Z16_ITEM","Z16_DTHR","Z16_ENT_ID","Z16_DTQRY","Z16_DATA","Z16_QUANT","Z16_DEFAULT"}}
Local nTries     := 5
Local nCount     := 0
Local cSQLGUID
Local aEntries
Local aEntry
Local aItems
Local cOperation
Local nLen
Local nLenEntries
Local nI
Local nJ

TRY
	dbSelectArea("Z16")
	If FieldPos("Z16_SHA256") > 0
		aAdd(aRegs[1], "Z16_SHA256")
	EndIf
	//Validando se há erros estruturais inaceitáveis na requisição
	aContent := SmGetJsonObj(aContent)
	If Empty(aItems := aContent[#"Items"])
		SMTHROW TYPE "INVALIDREQUEST" ERROR "items não informado"
	EndIf
	If ValType(aItems) != "A"
		SMTHROW TYPE "INVALIDREQUEST" ERROR "items inválido"
	EndIf
	nLen := Len(aItems)
	For nI := 1 To nLen
		If empty(cOperation := aItems[nI][#"entity"])
			SMTHROW TYPE "INVALIDREQUEST" ERROR "entity não informado para item " + cValToChar(nI)
		EndIf
		If ValType(cOperation) != "C"
			SMTHROW TYPE "INVALIDREQUEST" ERROR "entity não é caracter para item " + cValToChar(nI)
		EndIf
		If Empty(cOperation := aItems[nI][#"operation"])
			SMTHROW TYPE "INVALIDREQUEST" ERROR "operation não informado para item " + cValToChar(nI)
		EndIf
		If ValType(cOperation) != "C"
			SMTHROW TYPE "INVALIDREQUEST" ERROR "operation não é caracter para item " + cValToChar(nI)
		EndIf
		cOperation := Lower(cOperation)
		If !SmContains(cOperation, "post,put,delete,csv", ",")
			SMTHROW TYPE "INVALIDREQUEST" ERROR "operation inválido para item " + cValTochar(nI)
		EndIf
		If Empty(aEntries := aItems[nI][#"entries"])
			SMTHROW TYPE "INVALIDREQUEST" ERROR "entries não informado para item " + cValToChar(nI)
		EndIf
		If ValType(aEntries) != "A"
			SMTHROW TYPE "INVALIDREQUEST" ERROR "entries inválido para item " + cValToChar(nI)
		Endif
		nLenEntries := Len(aEntries)
		For nJ := 1 To nLenEntries
			If Empty(cOperation := aEntries[nJ][#"itemId"]) .Or. ValType(cOperation) != "C"
				SMTHROW TYPE "INVALIDREQUEST" ERROR "itemid inválido para subitem (" + cValToChar(nI) + "," + cValToChar(nJ) + ")"
			EndIf
		Next
	Next

	cSQLGUID := "SELECT TOP 1 * FROM Z16 WHERE Z16_ENV = " + Any2DBStr(FWEnvServer()) ;
				+	" and Z16_FILIAL = " + Any2DBStr(cFilAnt) ;
				+	" and D_E_L_E_T_ = ''" ;
				+	" and Z16_GUID = "
	SmSQLExec(cSQLGUID + Any2DBStr(cGUID), "Z16")

	While SmHasResult()
		dbCloseArea()
		cGUID := FWUUIDV1()
		SmSQLExec(cSQLGUID + Any2DBStr(cGUID), "Z16")
	EndDo
	dbCloseArea()

	If lRet
		nLen := Len(aItems)
		If nLen > 0
			For nI := 1 To nLen
				nJ := nil
				::model := aItems[nI][#"entity"]
				cOperation := aItems[nI][#"operation"]
				aEntries := aItems[nI][#"entries"]
				nLenEntries := Len(aEntries)
				nCount += nLenEntries
				If nCount > 100
					SMTHROW TYPE "INVALIDREQUEST" ERROR "Limite de registros por batch atingido. Envie, no máximo, 100 registros por requisição"
				EndIf
				lRet := .T.
				For nJ := 1 To nLenEntries
					lRetItem := .T.
					aEntry := aEntries[nJ]
					AADD(aRegs,GravaEntry(aEntry, cGUID, cOperation, ::model, aRegs))
				Next
				If !lRet .and. lRetTotal
					lRetTotal := .F.
				EndIf
			Next
			//tenta incluir nTries vezes
			While nTries > 0
				lRet := SmArrTemplate("Z16", aRegs, .T., .T.)
				SmSQLExec(cSQLGUID + Any2DBStr(cGUID), "Z16")
				lRet := SmHasResult()
				dbCloseArea()
				If lRet
					Exit
				Else
					ConOut("Tentando incluir o batch de novo... " + cGUID)
					nTries--
				EndIf
			EndDo
			If !lRet
				SMTHROW TYPE "SERVERERROR" ERROR "Erro na gravação dos registros Z16"
			EndIf
			//Para garantir que há threads de segundo plano processando a Z16
			IpcGo(JOBNAME + "_P")
			IpcGo(JOBNAME)
			FWFreeObj(aRegs)
		Else
			SMTHROW TYPE "INVALIDREQUEST" ERROR "Não há dados no batch"
		EndIf
		::SetResponse('{"ID":' + FWJsonSerialize(cGUID) + '}')
		
	EndIf
CATCH TO oErr
	DisarmTransaction()
	SmRestError(self, @lRet, oErr)
ENDTRY


Return lRet

Static Function GravaEntry(aEntry, cGUID, cOperation, cEntity, aRegs)
Local dDate     := date()
Local cTime     := Time()
Local cDtHr     := ""
Local cId       := NVL(aEntry[#"id"], "")
Local aCabec    := {}
Local cJson
Local nQtd
Local aRet
Local cDefault  := ""

If cOperation == "csv"
	If Empty(aEntry[#"data"][#"md5"]) .Or. Upper(MD5(aEntry[#"data"][#"fileContent"], 2)) != Upper(aEntry[#"data"][#"md5"])
		SMTHROW TYPE "INVALIDREQUEST" ERROR "MD5 não bate com o conteúdo!"
	EndIf
	
	cJson     := decode64(aEntry[#"data"][#"fileContent"])
	nQtd      := countLine(cJson, cEntity, @aCabec)
	If !Empty(aEntry[#"defaultFields"])
		cDefault := vldDefaultFields(aEntry[#"defaultFields"], cEntity)
	EndIf
Else
	cJson     := SmObj2Json(aEntry[#"data"])
	nQtd      := 1
EndIf

cDtHr := Str(Year(dDate),4)+AllTrim(StrZero(Month(dDate),2))+AllTrim(StrZero(Day(dDate),2));
		+SUBSTR(cTime, 1, 2)+SUBSTR(cTime, 4, 2)+SUBSTR(cTime, 7, 2)


aRet := {FwEnvServer();
		,cFilAnt;
		,cGUID;
		,cEntity;
		,cOperation;
		,aEntry[#"itemId"];
		,cDtHr;
		,cId;
		,date();
		,cJson;
		,nQtd;
		,cDefault;
		}
If Len(aRegs[1]) > 10
	aAdd(aRet, NVL(SmSHA256(cId + cJson), ""))
EndIf

Return aRet

Static Function countLine(cJson, cEntity, aCabec)
Local oLayout	:= SmJsonLayout(Alltrim(cEntity), "GET")[1]
Local oFields
Local nI
Local nTam    := 0
Local lFirst  := .T.

If SmIsAssocArray(oLayout)
	oFields := .oLayout[#"fields"]
	oReader := BufferedReader():New(cJson, 0)
	
	While ! oReader:EndOfStream()
		cLinha	:= oReader:ReadLine()
		aField	:= Split(cLinha)
		
		If lFirst
			
			For nI := 1 to Len(aField)
				If aField[nI] == "id"
					Loop
				EndIf
				cField := .oFields[#aField[nI]]
				If cField == nil
					SMTHROW TYPE "INVALIDREQUEST" ERROR "Campo " + Upper(aField[nI]) + " não encontrado na entidade " + Upper(Alltrim(cEntity)) + "."
				EndIf
			Next
			lFirst := .F.
			
		Else
			nTam++
		EndIf		
		
	EndDo
	
	oReader:Close()
Else
	SMTHROW TYPE "INVALIDREQUEST" ERROR "Entidade " + Upper(Alltrim(cEntity)) + " não possui layout de GET."
EndIf

Return nTam

WSMETHOD GET PATHPARAM GUID WSREST firstBatch
Local lRet       := .T.
Local lFirst     := .T.
Local lFirstEntr := .T.
Local cResult    := ""
Local cWhere
Local nStat
Local nProc
Local nTot
Local cQuery
Local cChaveAnt
Local oErr
Local cTmp
TRY
	If Upper(::GUID) == "PENDING"
		cQuery := "SELECT Z16_ENTITY, SUM(CASE WHEN Z16_QUANT = 0 THEN 1 ELSE Z16_QUANT - Z16_QTPROC END) TOTAL FROM Z16 WHERE D_E_L_E_T_ = '' and Z16_STATUS = '0' and Z16_ENV = "
		cQuery += any2dbStr(FWENVSERVER()) + " GROUP BY Z16_ENTITY"
		
		SmSQLExec(cQuery, "Z16")
		nTot := 0
		cResult := '{"items":['
		While !EOF()
			If lFirst
				lFirst := .F.
			Else
				cResult += ','
			EndIf
			cResult += '{"entity":' + SmTrimJson(Z16_ENTITY)
			cResult += ',"pending":' + SmTrimJson(TOTAL)
			cResult += '}'
			nTot    += TOTAL
		EndDo
		cResult += '],"totalPending":' + SmTrimJson(nTot) + '}'
		dbCloseArea()
	Else
		cWhere := " WHERE D_E_L_E_T_ = '' and " +;
				"Z16_ENV = " + any2dbStr(FWENVSERVER()) + " and " +;
				"Z16_GUID = " + any2dbStr(::GUID)
		
		cQuery := "SELECT SUM(ALL (CASE WHEN Z16_STATUS != 0 THEN (CASE WHEN Z16_QUANT = 0 THEN 1 ELSE Z16_QUANT END) ELSE Z16_QUANT - Z16_QTPROC END)) PROC0," +;
				"SUM(CASE WHEN Z16_QUANT = 0 THEN 1 ELSE Z16_QUANT END) TOTAL, MAX(Z16_STATUS) STAT0 FROM  Z16" + cWhere
		
		smSQLExec(cQuery, "Z16")
		If !smhasresult() .oR. TOTAL == 0
			dbCloseArea()
			SMTHROW TYPE "NOTFOUND" ERROR "Registro não encontrado"
		Else
			nProc := PROC0
			nTot := TOTAL
			nStat := IIF(nProc != nTot, 0, STAT0)
			dbCloseArea()
			cResult := '{"status":' + cValToChar(nStat) ;
					+ ',"totalProcessed":' + cValToChar(nProc) ;
					+ ',"total":' + cValToChar(nTot) ;
					+ ', "items":'
			If nStat == 0
				cResult += 'null}'
			Else
				cQuery := "SELECT Z16_ENTITY, Z16_OPER, Z16_ITEM, R_E_C_N_O_," +;
					"IsNull(Cast(Cast(Z16_RET As VarBinary(8000)) as VarChar(8000)),'') Z16_RET," +;
					"Z16_STATUS FROM Z16" + cWhere
				
				cTmp := SmSQLExec(cQuery, "Z16")
				cResult += '['
				While !EOF()
					If lFirst
						lFirst := .F.
					Else
						cResult += ','
					EndIf
					cResult += '{"entity":' + SmTrimJson(Z16_ENTITY)
					cResult += ',"operation":' + SmTrimJson(Z16_OPER)
					cResult += ', "entries":['
					cChaveAnt := Z16_ENTITY+Z16_OPER
					lFirstEntr := .T.
					While !EOF() .And. Z16_ENTITY+Z16_OPER = cChaveAnt
						If lFirstEntr
							lFirstEntr := .F.
						Else
							cResult += ','
						EndIf
						cResult += '{"itemId":' + SmTrimJson(Z16_ITEM)
						cResult += ',"status":' + SmTrimJson(Z16_STATUS)
						If Upper(Alltrim(Z16_OPER)) == "CSV"
							Z16->(dbGoto((cTmp)->R_E_C_N_O_))
							If Z16_STATUS > 0 .And. !Empty(Z16->Z16_RET)
								cFileContent 	:= Encode64(EncodeUTF8(Alltrim(Z16_RET)))
								cResult		+= ',"return":{"fileContent":"'+ cFileContent +'","md5":"'+ MD5(cFileContent, 2) +'"}'
							Else
								cResult += ',"return":null'
							EndIf
						Else
							cResult += IIF(Z16_STATUS == 1 .And. !Empty(Z16_RET), ',"return":' +AllTrim(Z16_RET), ',"return":null')
						EndIf
						
						If Upper(Alltrim(Z16_OPER)) == "CSV" .Or. Z16_STATUS != 2 .Or. Empty(Z16_RET)
							cResult += ',"error":null'
						Else
							cResult += ',"error":' + AllTrim(Z16_RET)
						EndIf
						
						cResult += '}'
						DbSkip()
					EndDo
					cResult += ']}'
				EndDo
				cResult += ']}'
				dbCloseArea()
			EndIf
		
			If nStat != 0
				SmSQLRun("UPDATE Z16 SET Z16_DTQRY = '" + DTOS(DATE()) + "'" + cWhere, "Z16")
			EndIf
		EndIf
	EndIf
	
	::SetResponse(cResult)
CATCH TO oErr
	SmRestError(self, @lRet, oErr)
ENDTRY

Return lRet

/*/{Protheus.doc} SchedResult
Função para retornar o status e resultado do processamento de uma recorrência. Chamada via GetOrder.

@author Rafael Machado
@since 05/07/2017
/*/

Function SchedResult(aChave, nTipo)
Local aResult := SmRestBuff("PEDIDO_SCHEDULE_" + aChave[2] + aChave[4])

If aResult == nil
	dbSelectArea("Z32")
	dbgotop("Z32")
	
	If Z32->(DbSeek(Padr(aChave[1],TamSX3("Z32_ENV")[1])+Padr(aChave[2],TamSX3("Z32_FILIAL")[1])+Padr(aChave[3],TamSX3("Z32_ENTITY")[1])+aChave[4]))
		If cValtoChar(Z32->Z32_STATUS) $ ("3|4") //Erro no cliente / Erro no servidor.
			aResult:= {Z32->Z32_STATUS, Z32->Z32_RESULT}
		Else
		   aResult:= {Z32->Z32_STATUS, " "}
		EndIf
	Else
		aResult := {"0", " "}
	EndIf
	dbCloseArea("Z32")
	
	SmRestBuff("PEDIDO_SCHEDULE_" + aChave[1] + aChave[3], aResult)
EndIf

Return aResult[nTipo]

Static Function vldDefaultFields(oFields, cEntity)
Local oLayout		:= SmJsonLayout(Alltrim(cEntity), "GET")[1]
Local uValue
Local aField
Local nI
Local cJson		:= ""
Local lFirst		:= .T.
Local cFieldsOff	:= "ID|DOCUMENT|PRODUCTID|PERSONID|STATEINSCRIPTION|MUNICIPALINSCRIPTION"
Local cField
Local uField
Local cType

If ValType(oFields) == "O"
	If SmIsAssocArray(oLayout)
		aField		:= oFields:aKeys
		
		For nI := 1 to Len(aField)
			If Empty(.oLayout[#"fields"][#aField[nI]])
				SMTHROW TYPE "INVALIDREQUEST" ERROR "Campo padrão " + aField[nI] + " não existe em " + cEntity + " ou está vazio."
				lRet := .F.
			Else
				cField	:= .oLayout[#"fields"][#aField[nI]]
				
				If Upper(aField[nI]) $ cFieldsOff
					SMTHROW TYPE "INVALIDREQUEST" ERROR cFieldJson + " não pode ser um campo padrão."
				Else					
					cType := TypeSX3(cField)
					uField	:= oFields[#aField[nI]]
					If cType == "C"
						If ValType(uField) == cType
							uValue	:= SmTrimJson(uField)
						Else
							uValue	:= SmTrimJson(Str(uField))
						EndIf
					ElseIf cType == "N"
						If ValType(uField) == cType
							uValue	:= CValToChar(uField)
						Else
							uValue	:= CValToChar(Val(StrTran(StrTran(uField,".",""),",",".")))
						EndIf
					ElseIf	cType == "D"
						If ValType(uField) == cType
							uValue	:= DtoS(uField)
						Else
							uValue	:= DtoS(CtoD(StrTran(uField,"-","/")))
						EndIf
					ElseIf cType == "L"
						If ValType(uField) == cType
							uValue	:= uField
						Else
							uValue := IIF(uField == "1" .Or. uField == "S" .Or. uField $ "T", .T., .F.)
						EndIf
					Else
						SMTHROW TYPE "INVALIDREQUEST" ERROR "Tipo de dado não suportado para campo " + Upper(aField[nI])
					EndIf
				EndIf
				
				If lFirst
					lFirst := .F.
					cJson += '"' + aField[nI] + '":' + uValue
				Else
					cJson += ',"' + aField[nI] + '":' + uValue
				EndIf
			EndIf
		Next
	Else
		SMTHROW TYPE "INVALIDREQUEST" ERROR "Entidade " + Upper(Alltrim(cEntity)) + " não possui layout de GET."
	EndIf
Else
	SMTHROW TYPE "INVALIDREQUEST" ERROR "DefaultFields não é um json válido."
EndIf

Return cJson