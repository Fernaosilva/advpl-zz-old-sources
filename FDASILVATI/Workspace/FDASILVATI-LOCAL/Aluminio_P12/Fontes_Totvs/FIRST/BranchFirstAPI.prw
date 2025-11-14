#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "ISAMQry.CH"
#INCLUDE "FWMVCDEF.CH"

WSRESTFUL BranchFirstAPI DESCRIPTION "API para edição e consulta de filiais" PATH "first/api/v1/branch" MODULE "005"

WSDATA max as STRING OPTIONAL
WSDATA page as STRING OPTIONAL
WSDATA active as STRING OPTIONAL

WSMETHOD GET DESCRIPTION "Consulta a filial" ; //"Cria um novo recurso (Role)"
				WSSYNTAX "/branch/* || /branch?"

WSMETHOD PUT DESCRIPTION "Altera a filial" ; //"Cria um novo recurso (Role)"
				WSSYNTAX "/branch/{id}"

WSMETHOD POST DESCRIPTION "Altera a filial" ; //"Cria um novo recurso (Role)"
				WSSYNTAX "/branch"

END WSRESTFUL

WSMETHOD GET WSRECEIVE max,page,active WSSERVICE BranchFirstAPI
Local lRet := .F.
Local aFiliais := {}
LOcal nLen     := Len(::aUrlParms)
Local nTop
Local nPage
Local nOffset
Local oErr
Local nCount

::SetContentType("application/json") //Seta o contenttype

#IFDEF TOP

TRY
	EmpSetted()

	If nLen > 0
		aFiliais := GetBranch(0, 10, ::aUrlParms[1],, ::active)
		If lRet := (Len(aFiliais) > 0)
			::SetResponse(GetJson(aFiliais))
		Else
			SetRestFault(404)
		EndIf
	Else
		lRet := .T.
		nTop := IIF(Empty(::max), 10, Val(::max))
		nPage := IIF(Empty(::page), 1, Val(::page))
		nOffset := (nPage - 1) * nTop
		
		aFiliais := GetBranch(nOffSet, nTop,, @nCount, ::active)
		nTop := nTop +  nOffset //Para validação de hasNext

		::SetResponse(	'{"total":' + cValTochar(nCount) ;
						+ 	',"hasNext":' + IIF(!Empty(nTop) .And. nTop < nCount, 'true', 'false') ;
						+	',"syncing":' + IIF(SmIsImporting(), "true", "false") ;
						+	',"lines":[')
			
		
		cJson := GetJson(aFiliais)
		
		::SetResponse(cJson)
		
		::SetResponse(']}')
		HTTPSetStatus(200, "OK")
	EndIf
	FWFreeObj(aFiliais)

CATCH TO oErr
	SmRestError(self,, @oErr)
ENDTRY


#ELSE
	SetRestFault(500, "Not implemented for non SQL environments", .T.)
#ENDIF

Return lRet


WSMETHOD PUT WSRECEIVE max,page WSSERVICE BranchFirstAPI

EmpSetted()

Return AtuXX2(self, MODEL_OPERATION_UPDATE)

WSMETHOD POST WSRECEIVE max,page WSSERVICE BranchFirstAPI

EmpSetted()

Return AtuXX2(self, MODEL_OPERATION_INSERT)

Static Function AtuXX2(self, nOper)
Local oModel
Local oModelXX1
Local oModelXX2
Local cJson    := ::GetContent()
Local nLen     := Len(::aUrlParms)
Local lRet     := .F.
Local cFilBkp
Local cId
Local nI
Local oJson
Local cError
Local oErr

oModel := FwLoadModel("FWCADFIL")
oModelXX1 := oModel:GetModel( "FWCADFIL_XX1" )
oModelXX2 := oModel:GetModel( "FWCADFIL_XX2" )

::SetContentType("application/json") //Seta o contenttype

#IFDEF TOP

TRY

	If nOper == MODEL_OPERATION_INSERT
		If nLen > 0
			SMTHROW TYPE "NOTFOUND" ERROR "Requisição não encontrada"
		EndIf
	ElseIf nOper == MODEL_OPERATION_UPDATE .Or. nOper == MODEL_OPERATION_DELETE
		If nLen == 0
			SMTHROW TYPE "NOTFOUND" ERROR "Requisição não encontrada"
		EndIf
	EndIf

	dbSelectArea("XX1")
	dbSetOrder(1)
	If !dbSeek(cEmpAnt)
		SMTHROW TYPE "NOTFOUND" ERROR "Registro de empresa não encontrado"
	EndIf


	If Empty(cJson)
		If nOper != MODEL_OPERATION_DELETE
			SMTHROW TYPE "INVALIDCONTENT" ERROR "Conteúdo da requisição em branco"
		EndIf
	ElseIf !SmJson2Obj(cJSON, @oJSON, @cError)
		SMTHROW TYPE "INVALIDCONTENT" ERROR "Conteúdo da requisição inválido"
	EndIf

	oModel:SetOperation(MODEL_OPERATION_UPDATE)
	oModel:Activate()
	If nOper == MODEL_OPERATION_UPDATE .or. nOper == MODEL_OPERATION_DELETE
		cId := ::aUrlParms[1]
	Else
		cId := oJson[#"id"]
	EndIf
	For nI := 1 To oModelXX2:GetQTDLine()
		If oModelXX2:GetValue("XX2_CODFIL", nI) == cId
			If nOper == MODEL_OPERATION_INSERT
				SMTHROW TYPE "INVALIDREQUEST" ERROR "Já existe filial com código '" + cId + "'"
			EndIf
			oModelXX2:GoLine(nI)
			Exit
		EndIf
	Next
	If nOper == MODEL_OPERATION_INSERT
		oModelXX2:AddLine()
	Else
		If nI > oModelXX2:GetQTDLine()
			SMTHROW TYPE "NOTFOUND" ERROR "Registro não encontrado"
		Endif
	EndIf

	If nOper == MODEL_OPERATION_DELETE
		If oModelXX2:DeleteLine()
			SMTHROW TYPE "MVCERROR" ERROR GetError(oModel)
		EndIf
		If oModel:VldData()
			oModel:CommitData()
			lRet := .T.
		Else
			SMTHROW TYPE "MVCERROR" ERROR GetError(oModel)
			lRet := .F.
		EndIf
	Else
		If ValType(oJSON[#"id"]) != "U" .And. nOper == MODEL_OPERATION_UPDATE .And. oJSON[#"id"] != oModelXX2:GetValue("XX2_CODFIL")
			SMTHROW TYPE "INVALIDREQUEST" ERROR "Não é permitido alterar o código da filial!"
		EndIf
		If ValType(oJSON[#"active"]) == "C" .And. oJSON[#"active"] == "2" .And. oModelXX2:GetLine() == 1 .And. cEmpAnt == "01"
			SMTHROW TYPE "INVALIDREQUEST" ERROR "Não é permitido inativar a primeira filial da empresa!"
		EndIf

		If nOper == MODEL_OPERATION_INSERT
			If !Empty(cId := oJson[#"id"])
				cId := Alltrim(cId)
				If Len(cId) < Len(XX1->XX2_CODFIL)
					cId := Padl(cId, Len(XX1->XX2_CODFIL), "0")
				EndIf
				SetValue(oModel, oModelXX2, "XX2_CODFIL", cId, "id")
			Else
				SetValue(oModel, oModelXX2, "XX2_CODFIL", cId := GetNewId(oMOdelXX2), "id")
			EndIf
		EndIf


		SetValue(oModel, oModelXX1, "XX1_DESC", oJson[#"name"], "name")
		SetValue(oModel, oModelXX1, "XX1_ENDERE", oJson[#"address"], "address")
		SetValue(oModel, oModelXX1, "XX1_CNPJ", oJson[#"cnpj"], "cnpj")
		SetValue(oModel, oModelXX1, "XX1_TEL", oJson[#"phone"], "phone")
		SetValue(oModel, oModelXX2, "XX2_DSCFIL", oJson[#"name"], "name")
		SetValue(oModel, oModelXX2, "XX2_DSCFIL", oJson[#"name"], "name")
		SetValue(oModel, oModelXX2, "XX2_FANTAS", oJson[#"tradingName"], "tradingName")
		SetValue(oModel, oModelXX2, "XX2_ENDERE", oJson[#"address"], "address")
		SetValue(oModel, oModelXX2, "XX2_BAIRRO", oJson[#"neighborhood"], "neighborhood")
		SetValue(oModel, oModelXX2, "XX2_CIDADE", oJson[#"city"], "city")
		SetValue(oModel, oModelXX2, "XX2_EST", oJson[#"state"], "state")
		If !Empty(oJson[#"state"]) .And. nOper == MODEL_OPERATION_UPDATE .And. !PutMV("MV_ESTADO", oJson[#"state"])
			SMTHROW TYPE "ERROR" ERROR "Não foi possível atualizar o Estado emitente"
		EndIf
		SetValue(oModel, oModelXX2, "XX2_CEP", oJson[#"zipcode"], "zipcode")
		SetValue(oModel, oModelXX2, "XX2_TEL", oJson[#"phone"], "phone")
		SetValue(oModel, oModelXX2, "XX2_FAX", oJson[#"fax"], "fax")
		SetValue(oModel, oModelXX2, "XX2_CNPJ", oJson[#"cnpj"], "cnpj")
		SetValue(oModel, oModelXX2, "XX2_TPINSC", oJson[#"stateInscriptionType"], "stateInscriptionType")
		SetValue(oModel, oModelXX2, "XX2_INSCR", oJson[#"stateInscription"], "stateInscription")
		SetValue(oModel, oModelXX2, "XX2_MAIL", oJson[#"email"], "email")
		SetValue(oModel, oModelXX2, "XX2_CODMUN", oJson[#"ibgeCityCode"], "ibgeCityCode")
		SetValue(oModel, oModelXX2, "XX2_INSMUN", oJson[#"municipalInscription"], "municipalInscription")
		SetValue(oModel, oModelXX2, "XX2_NIRE", oJson[#"nire"], "nire")
		SetValue(oModel, oModelXX2, "XX2_DTNIRE", oJson[#"nireDate"], "nireDate")
		SetValue(oModel, oModelXX2, "XX2_CNAE", oJson[#"cnae"], "cnae")
		SetValue(oModel, oModelXX2, "XX2_ACCESS", oJson[#"active"], "active")
	
		If oModel:VldData()
			oModel:CommitData()
			If !Empty(oJson[#"simplesNacional"])
				If !(oJson[#"simplesNacional"] $ "SN")
					SMTHROW TYPE "MVCERROR" ERROR "Valor inválido para 'simplesNacional'"
				EndIf
				cFilBkp := cFilAnt
				cFilAnt := cEmpAnt + cId
				NewMv("MV_SIMPLES", oJson[#"simplesNacional"], "C", ;
							"Empresa optante pelo SIMPLES (S-SIM/N-NAO)",;	// PORTUGUES
							"Empresa optante pelo SIMPLES (S-SIM/N-NAO)",;	// ESPANHOL
							"Empresa optante pelo SIMPLES (S-SIM/N-NAO)",;	// INGLES
							.T.)
				cFilAnt := cFilBkp
			EndIf
			lRet := .T.
		Else
			SMTHROW TYPE "MVCERROR" ERROR GetError(oModel)
			lRet := .F.
		EndIf
	EndIf

	cJson := 	'{"url":' + SmTrimJson(SmUrlBase("branch") + "/branch/" + cId) ;
			+	',"id":' + SmTrimJson(cId) + '}'

	::SetResponse(cJson)

	HTTPSetStatus(200, "OK")

CATCH TO oErr
	ConOut(oErr:ErrorStack)
	SmIntError(@oErr, @lRet)
ENDTRY


#ELSE
	SetRestFault(500, "Not implemented for non SQL environments", .T.)
#ENDIF

Return lRet

Static Function GetJson(aFiliais, self)
Local nX
Local cJson := ''
Local cFilBkp := cFilAnt

For nX := 1 To Len(aFiliais)
	cFilAnt := cEmpAnt + aFiliais[nx][1]
	If nX > 1
		cJson += ","
	EndIf
	cJson += '{'
	cJson += '"pk":' + SmTrimJson(aFiliais[nx][1])
	cJson += ',"id":' + SmTrimJson(aFiliais[nx][1])
	cJson += ',"name":' + SmTrimJson(aFiliais[nx][2])
	cJson += ',"tradingName":' + SmTrimJson(aFiliais[nx][22])
	cJson += ',"address":' + SmTrimJson(aFiliais[nx][4])
	cJson += ',"city":' + SmTrimJson(aFiliais[nx][7])
	cJson += ',"state":' + SmTrimJson(aFiliais[nx][8])
	cJson += ',"zipcode":' + SmTrimJson(aFiliais[nx][10])
	cJson += ',"neighborhood":' + SmTrimJson(aFiliais[nx][9])
	cJson += ',"phone":' + SmTrimJson(aFiliais[nx][6])
	cJson += ',"fax":' + SmTrimJson(aFiliais[nx][20])
	cJson += ',"cnpj":' + SmTrimJson(aFiliais[nx][5])
	cJson += ',"stateInscriptionType":' + SmTrimJson(aFiliais[nx][23])
	cJson += ',"stateInscription":' + SmTrimJson(aFiliais[nx][11])
	cJson += ',"email":' + SmTrimJson(aFiliais[nx][12])
	cJson += ',"ibgeCityCode":' + SmTrimJson(aFiliais[nx][16])
	cJson += ',"municipalInscription":' + SmTrimJson(aFiliais[nx][15])	
	cJson += ',"nire":' + SmTrimJson(aFiliais[nx][17])
	cJson += ',"nireDate":' + SmTrimJson(DTOS(aFiliais[nx][18]))
	cJson += ',"cnae":' + SmTrimJson(aFiliais[nx][19])
	cJson += ',"active":' + SmTrimJson(aFiliais[nx][21])
	cJson += ',"simplesNacional":' + SmTrimJson(GetMV("MV_SIMPLES", .F., .F.))
	cJson += ',"nfseReady":' + SmTrimJson(IIF(Empty(TipoNFE(aFiliais[nx][16])),"2","1"))
	cJson += '}'
Next
cFilAnt := cFilBkp

Return cJson

Static Function SetValue(oModel, oModelXX2, cCampo, uValor, cKey)
Local cType := ValType(uValor)
Local cMsg
If cType != "U" .And. smCompMVC(oModelXX2:GetValue(cCampo), @uValor, cKey)
	If !oModelXX2:SetValue(cCampo, uValor)
		cMsg := SmErrMVCREST(oModel,, cKey)
		cMsg := TrocaCampo(cMsg)
		SMTHROW TYPE "MVCERROR" ERROR cMsg
	EndIf
EndIf

Return

Static Function TrocaCampo(cMsg)

cMsg := StrTran(cMsg, "XX1_DESC", "name")
cMsg := StrTran(cMsg, "XX2_DSCFIL", "name")
cMsg := StrTran(cMsg, "XX2_CNPJ", "cnpj")
cMsg := StrTran(cMsg, "XX2_CIDADE","city")
cMsg := StrTran(cMsg, "XX2_EST","state")
cMsg := StrTran(cMsg, "XX2_BAIRRO","neighborhood")


Return cMsg

Static Function GetError(oModel)
Local aError := oModel:GetErrorMessage()
Local cRet   := SmErrMVCREST(oModel)

cRet := TrocaCampo(cRet)

Return cRet

Static Function GetBranch(nOffset, nTop, cFilId, nTotal, cActive)
Local aFiliais := {}
Local cEmp
Default cFilId := ""

cEmp := cEmpAnt + cFilId

nTotal := 0
dbSelectArea("XX2")
dbSetOrder(1)   
dbGoTop()		
If dbSeek(cEmp)
	While !Eof() .And. Left(XX2_GRUPO+XX2_CODFIL, Len(cEmp)) == cEmp
		If Empty(cActive) .Or. XX2_ACCESS == cActive
			nTotal++
			If nOffset > 0
				nOffset--
			ElseIf Len(aFiliais) < nTop
				Aadd(aFiliais,{XX2_CODFIL, XX2_DSCFIL, XX2_PAIS, XX2_ENDERE, XX2_CNPJ,;
					XX2_TEL, XX2_CIDADE, XX2_EST, XX2_BAIRRO, XX2_CEP, XX2_INSCR, XX2_MAIL,;
					XX2_FANTAS, XX2_TPINSC, XX2_INSMUN, XX2_CODMUN, XX2_NIRE, XX2_DTNIRE, XX2_CNAE, ;
					XX2_FAX, XX2_ACCESS, XX2_FANTAS, XX2_TPINSC})
			EndIf
		EndIf
		dbSkip()
	End
EndIf

Return aFiliais

Static Function GetNewId(oModelXX2)
Local nLen := oModelXX2:GetQTDLine()
Local cMax
Local nI

For nI := 1 To nLen
	If Empty(cMax) .Or. cMax < oModelXX2:GetValue("XX2_CODFIL", nI)
		cMax := oModelXX2:GetValue("XX2_CODFIL", nI)
	Endif
Next

If Empty(cMax)
	cMax := Padl("0", Len(XX2->XX2_CODFIL), "0")
EndIf

Return Soma1(cMax)

Static Function EmpSetted()

If Type("cEmpAnt") == "U" .Or. Empty(cEmpAnt)
	SMTHROW TYPE "INVALIDREQUEST" ERROR "Empresa não informada! Este serviço necessita ao menos da empresa informada no Tenantid"
EndIf

Return