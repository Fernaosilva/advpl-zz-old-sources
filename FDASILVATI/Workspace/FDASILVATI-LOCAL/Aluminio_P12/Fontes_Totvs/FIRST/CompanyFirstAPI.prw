#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "ISAMQry.CH"
#INCLUDE "FWMVCDEF.CH"

WSRESTFUL CompanyFirstAPI DESCRIPTION "API para edição e consulta de empresas" PATH "first/api/v1/company" MODULE "005"

WSDATA max as STRING OPTIONAL
WSDATA page as STRING OPTIONAL

WSMETHOD GET DESCRIPTION "Consulta a filial" ; //"Cria um novo recurso (Role)"
				WSSYNTAX "/first/api/v1/company/* || /first/api/v1/company?"

WSMETHOD PUT DESCRIPTION "Altera a filial" ; //"Cria um novo recurso (Role)"
				WSSYNTAX "/first/api/v1/company/{id}"

WSMETHOD POST DESCRIPTION "Altera a filial" ; //"Cria um novo recurso (Role)"
				WSSYNTAX "/first/api/v1/company"

END WSRESTFUL

WSMETHOD GET WSRECEIVE max,page WSSERVICE CompanyFirstAPI
Local lRet := .F.
Local aFiliais := {}
LOcal nLen     := Len(::aUrlParms)
Local nTop
Local nPage
Local nOffset
Local oErr
Local nCount

FWOpenCadFil()
::SetContentType("application/json") //Seta o contenttype

#IFDEF TOP

TRY
	If nLen > 0
		aFiliais := GetBranch(0, 10, ::aUrlParms[1])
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
		
		aFiliais := GetBranch(nOffSet, nTop,, @nCount)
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


WSMETHOD PUT WSRECEIVE max,page WSSERVICE CompanyFirstAPI


Return AtuXX2(self, MODEL_OPERATION_UPDATE)

WSMETHOD POST WSRECEIVE max,page WSSERVICE CompanyFirstAPI


Return AtuXX2(self, MODEL_OPERATION_INSERT)

Static Function AtuXX2(self, nOper)
Local oModel
Local oModelXX1
Local oModelXX2
Local cJson    := ::GetContent()
Local nLen     := Len(::aUrlParms)
Local lRet     := .F.
Local oJson
Local cError
Local oErr
Local cId
Local nI

FWOpenCadFil()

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
		dbSelectArea("XX1")
		dbSetOrder(1)
		If !dbSeek(::aUrlParms[1])
			SMTHROW TYPE "NOTFOUND" ERROR "Registro não encontrado"
		EndIf
		cId := XX1_GRUPO
	EndIf


	If Empty(cJson)
		If nOper != MODEL_OPERATION_DELETE
			SMTHROW TYPE "INVALIDCONTENT" ERROR "Conteúdo da requisição em branco"
		EndIf
	ElseIf !SmJson2Obj(cJSON, @oJSON, @cError)
		SMTHROW TYPE "INVALIDCONTENT" ERROR "Conteúdo da requisição inválido"
	EndIf

	oModel:SetOperation(nOper)
	oModel:Activate()

	If nOper == MODEL_OPERATION_DELETE
		If oModel:VldData()
			oModel:CommitData()
			lRet := .T.
		Else
			SMTHROW TYPE "MVCERROR" ERROR GetError(oModel)
			lRet := .F.
		EndIf
	Else
		If nOper == MODEL_OPERATION_INSERT
			If !Empty(cId := oJson[#"id"])
				cId := Alltrim(cId)
				If Len(cId) < Len(XX1->XX1_GRUPO)
					cId := Padl(cId, Len(XX1->XX1_GRUPO), "0")
				EndIf
				SetValue(oModel, oModelXX1, "XX1_GRUPO", cId, "id")
			Else
				SetValue(oModel, oModelXX1, "XX1_GRUPO", cId := GetNewId(oModelXX1), "id")	
			EndIf
			SetValue(oModel, oModelXX2, "XX2_CODFIL", Padl("1", Len(XX2->XX2_CODFIL), "0"), "id")
		ElseIf ValType(oJSON[#"id"]) != "U" .And. oJSON[#"id"] != oModelXX2:GetValue("XX2_CODFIL")
			SMTHROW TYPE "INVALIDREQUEST" ERROR "Não é permitido alterar o código da empresa!"
		EndIf

		SetValue(oModel, oModelXX1, "XX1_DESC", oJson[#"name"], "name")
		SetValue(oModel, oModelXX1, "XX1_ENDERE", oJson[#"address"], "address")
		SetValue(oModel, oModelXX1, "XX1_CNPJ", oJson[#"cnpj"], "cnpj")
		SetValue(oModel, oModelXX1, "XX1_TEL", oJson[#"phone"], "phone")
		SetValue(oModel, oModelXX2, "XX2_DSCFIL", oJson[#"name"], "name")
		SetValue(oModel, oModelXX2, "XX2_FANTAS", oJson[#"tradingName"], "tradingName")
		SetValue(oModel, oModelXX2, "XX2_ENDERE", oJson[#"address"], "address")
		SetValue(oModel, oModelXX2, "XX2_BAIRRO", oJson[#"neighborhood"], "neighborhood")
		SetValue(oModel, oModelXX2, "XX2_CIDADE", oJson[#"city"], "city")
		SetValue(oModel, oModelXX2, "XX2_EST", oJson[#"state"], "state")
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
		
		If ValType(oJson[#"active"]) == "C"
			If oJson[#"active"] == "2"
				For nI := 1 To oModelXX2:GetQTDLine()
					oModelXX2:SetLine(nI)
					SetValue(oModel, oModelXX2, "XX2_ACCESS", "2", "active")
				Next
			Else
				SetValue(oModel, oModelXX2, "XX2_ACCESS", oJson[#"active"], "active")
			EndIf
		EndIf
	
		If oModel:VldData()
			oModel:CommitData()
			lRet := .T.
		Else
			SMTHROW TYPE "MVCERROR" ERROR GetError(oModel)
			lRet := .F.
		EndIf
	EndIf

	cJson := 	'{"url":' + SmTrimJson(SmUrlBase("company") + "/company/" + cId) ;
			+	',"code":' + SmTrimJson(cId) + '}'

	::SetResponse(cJson)

	HTTPSetStatus(200, "OK")

	If lRet .And. nOper == MODEL_OPERATION_INSERT
		//cSmEmpresa, cSmFilial, lJob, aDados, aRet, lAcelerador
		StartJob("SmchkVer", FWEnvServer(), .F., cId, "01", .F.,,, .T.)
	EndIf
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

For nX := 1 To Len(aFiliais)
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
	cJson += '}'
Next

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

Static Function GetBranch(nOffset, nTop, cEmpId, nTotal, cActive)
Local aFiliais   := {}
Local cEmp
Local cEmprAnt
Local lActive
Default cEmpId := ""

cEmp := cEmpId
nTotal := 0

dbSelectArea("XX2")
dbSetOrder(1)   
dbGoTop()		
If Empty(cEmp) .or. dbSeek(cEmp)

	While !Eof() .And. Left(XX2_GRUPO+XX2_CODFIL, Len(cEmp)) == cEmp
		If (Empty(cEmprAnt) .Or. cEmprAnt != XX2_GRUPO)
			If !Empty(cActive)
				lActive := XSELECT #(.T.) ;
								FROM (TAB XX2 ;
									WHERE XX2_GRUPO == ?XX2_GRUPO? ;
										.And. XX2_ACCESS == ?cActive?) ;
							PARAMS {{"cActive", cActive}} TOP 1
				If !Empty(lActive)
					dbSkip()
					Loop
				EndIf
			EndIf
			cEmprAnt := XX2_GRUPO
			nTotal++
			If nOffSet > 0
				nOffSet--
			ElseIf Len(aFiliais) < nTop
				Aadd(aFiliais,{XX2_GRUPO, XX2_DSCFIL, XX2_PAIS, XX2_ENDERE, XX2_CNPJ,;
					XX2_TEL, XX2_CIDADE, XX2_EST, XX2_BAIRRO, XX2_CEP, XX2_INSCR, XX2_MAIL,;
					XX2_FANTAS, XX2_TPINSC, XX2_INSMUN, XX2_CODMUN, XX2_NIRE, XX2_DTNIRE, XX2_CNAE, ;
					XX2_FAX, XX2_ACCESS, XX2_FANTAS, XX2_TPINSC})
			EndIf
		EndIf
		dbSkip()
	End
EndIf

Return aFiliais

Static Function GetNewId(oModelXX1)
Local cMax

cMax := XSELECT #(XX1_GRUPO) FROM (TAB XX1 ORDER -1) TOP 1

If Empty(cMax)
	cMax := Padl("0", Len(XX1->XX1_GRUPO), "0")
EndIf

Return Soma1(cMax)