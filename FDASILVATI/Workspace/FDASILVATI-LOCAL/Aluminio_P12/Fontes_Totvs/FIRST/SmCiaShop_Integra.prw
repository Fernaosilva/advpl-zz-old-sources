#Include 'Protheus.ch'
#Include 'ISAMQry.ch'

Function SmCiaShopExp(cTabela, aRecno)
Local oLogger := Logger():New()
Local cMessage

SmExpPost(cTabela, aRecno, oLogger)
cMessage := oLogger:ToString()
If !Empty(cMessage)
	Alert(cMessage)
Else
	SmPostEnv(,, oLogger)
	cMessage := oLogger:ToString()
	If !Empty(cMessage)
		Alert(cMessage)
	EndIf
EndIf

Return


Function SmLayCiaShop(nType, nIndex)
Local cLayout
Local aLayout
Local cError0
Local nPos
Local aLayExp
Local aLayImp

cError := ""

If (nType == 1 .And. Empty(aLayExp)) .Or. ;
	(nType == 2 .And. Empty(aLayImp))
	//
	cLayout := {"ciashopexp.json", "ciashopimp.json"}

	If Empty(cLayout)
		THROW "Layout de importação/exportação não encontrado! Contate o suporte"
	EndIf

	cLayout := GetApoRes(cLayout[nType])

	If Empty(cLayout)
		THROW "Arquivo de layout vazio ou inacessível! Verifique o parâmetro MV_CIASHOP"
	EndIf

	If !SmJson2Obj(cLayout, @aLayout, @cError0)
		THROW cError0
	EndIf

	If ValType(aLayout) != "A"
		THROW "Arquivo de layout inválido! É necessário definir uma array-json" 
	EndIf
	If nType == 1
		aLayExp := aLayout
	Else
		aLayImp := aLayout
	EndIf
ElseIf nType == 1
	aLayout := aLayExp
Else
	aLayout := aLayImp
EndIf

If !Empty(nIndex)
	aLayout := aLayout[nIndex]
Endif

Return aLayout

Function SmGetCiaShop()
Local oCiaShop := SmCiaShop():New()

Return oCiaShop

#xTranslate  FILE_SYNC_CIASHOP => "\system\libcontrol\lastSyncCiaShop.json"
Function RdDIntCShop(cClass)
Local cJson := FILE_SYNC_CIASHOP
Local aData
Local oJson
Local cError

cJson := SmSysGet(cJson)
If cJson != nil
	If !SmJson2Obj(cJson, @oJson, @cError)
		THROW cError
	EndIf
	aData := oJson[#cClass]
EndIf

Return aData

Function WtDIntCShop(cClass, aData)
Local cJson := FILE_SYNC_CIASHOP
Local oJson
Local cError

cJson := SmSysGet(cJson)
If cJson != nil
	If !SmJson2Obj(cJson, @oJson, @cError)
		THROW cError
	EndIf
Else
	oJson := Array(#)
EndIf
oJson[#cClass] := aData

SmSysSet(FILE_SYNC_CIASHOP, SmObj2Json(oJson))

Return

Function SmMsgError(aError)
Local cCodigo := aError[1]
Local cError  := aError[2]
Local cRet
cRet := cCodigo
If !Empty(cError)
	cRet := cCodigo + " " + cError
EndIf

Return cRet

Function SmCshopAdr(cCustomerId, aAddress, cTipo)
Local cPessoa := SmTPosicione('SA1', 14, cCustomerId, 'A1_PESSOA')
Local cEnd    := Padr(SmcShopEnd(aAddress), Len(SA2->A2_END))
Local cBai    := Padr(SmcShopBai(aAddress), Len(SA2->A2_BAIRRO))
Local cMun    := Padr(SmcShopCty(aAddress), Len(SA2->A2_MUN))
Local cEst    := Padr(SmcShopEst(aAddress), Len(SA2->A2_EST))
Local cCep    := Padr(Justchars(aAddress[#"zipCode"], "0123456789"), Len(SA2->A2_CEP))
Local aModel
Local oModel
Local cRet    := ""
Default cTipo := "2"

//TODO - Avaliar depois se a melhor aborgadem é sempre incluir endereço alternativo
If  !(SA1->(A1_END == cEnd ;
					.And. A1_BAIRRO == cBai ;
					.And. A1_MUN == cMun ;
					.And. A1_EST == cEst ;
					.And. A1_CEP == cCep))
	DbSelectArea("SA2")
	DBSetOrder(1)
	DbGoTop()
	MsSeek(xFilial("SA2")+cPessoa,.T.)
	While SA2->(!EOF()) .And. A2_PESSOA == cPessoa ;
							.And. A2_END == cEnd ;
							.And. A2_BAIRRO == cBai ;
							.And. A2_MUN == cMun ;
							.And. A2_EST == cEst ;
							.And. A2_TIPO == cTipo ;
							.And. A2_CEP == cCep ;
							
		IF SA2->A2_SEQUEN > cRet
			cRet := SA2->A2_SEQUEN
		EndIf
		
		SA2->(DbSkip())
	End
		
	If Empty(cRet)
		aModel := {{ "SA2MASTER", {{{ ;
				{"A2_PESSOA", cPessoa} ;
			,	{"A2_TIPO", cTipo} ;
			,	{"A2_END", cEnd} ;
			,	{"A2_BAIRRO", cBai} ;
			,	{"A2_MUN", cMun} ;
			,	{"A2_EST", cEst} ;
			,	{"A2_CEP", cCep} ;
		}}}}}
		oModel := FWLoadModel("SMMVCSA2")
		oModel:SetOperation(3)  //Inclusão
		oModel:Activate()
	
		SmArr2MVC(aModel, oModel)
	
		If !oModel:VldData()
			THROW SMErrorMVC(oModel)
		EndIf
		oModel:CommitData()
	
		cRet := SA2->A2_SEQUEN
		If Empty(cRet)
			THROW "Não foi possível obter o endereço para " + cPessoa
		EndIf
	EndIf
EndIf

Return cRet

Function SmCshopEnd(aContent)
Local cRet

cRet := aContent:get('street')
cRet += ', ' + aContent:get('streetNumber')
If !Empty(aContent:get('streetComplement'))
	cRet += ', ' + aContent:get('streetComplement')
EndIf

Return Upper(SmNoAcento(cRet))

Function SmCShopBai(aContent)

Return Upper(SmNoAcento(aContent:get('district')))

Function SmCShopCty(aContent)

Return SmNoAcento(Upper(aContent:get('City')))

Function SmCShopEst(aContent)

Return Upper(SmNoAcento(aContent:get('State')))

Function SmCShopSt(cStatus)
Local cRet := "0"
cStatus := upper(Alltrim(cStatus))

If cStatus ==  "RESERVED"
	cRet := "0"
ElseIf cStatus ==  "CONFIRMED"
	cRet := "1"
ElseIf  cStatus ==  "SENTTOANALYSIS"
	cRet := "2"
ElseIf  cStatus ==  "PAYMENTAPPROVED"
	cRet := "3"
ElseIf  cStatus ==  "PARTIALLYSHIPPED"
	cRet := "4"
ElseIf  cStatus ==  "SHIPPED"
	cRet := "5"
ElseIf  cStatus ==  "CANCELLED"
	cRet := "6"
EndIf

Return cRet

#xTranslate  FILE_FIL_CIASHOP => "\system\libcontrol\FilialCiaShop.json"
Static oJsonFilial

Function SmCShopFil()
Local cJson := FILE_FIL_CIASHOP
Local cError

If Empty(oJsonFilial)
	cJson := SmSysGet(cJson)
	If cJson != nil
		If !SmJson2Obj(cJson, @oJsonFilial, @cError)
			THROW cError
		EndIf
	Else
		oJsonFilial := Array(#)
		oJsonFilial[#"empresa"] := "01"
		oJsonFilial[#"filial"] := "01"
		SmSysSet(FILE_FIL_CIASHOP, SmObj2Json(oJsonFilial))
	EndIf
EndIf

Return oJsonFilial

Function HasCShop()
Local oRet := SmTokenCShop()

Return !Empty(oRet) .And. !Empty(oRet[#"token"])

#DEFINE TOKENFILE "\system\libControl\tokenkey.dat"

Function SmTokenCShop(cNewToken, nDepid, cUrl)
Local oLicense    := SmGetLicense()
Local cJSON       := SmSysGet(TOKENFILE, .T.)
Local cDir        := "\system\libControl\"
Local oRet
Local oJson
Local cError

If !Empty(cJson)
	
	If !SmJson2Obj(cJSON, @oJson, @cError)
		FErase(TOKENFILE)
		THROW "Erro ao ler o arquivo de tokens: " + cError
	EndIf

ElseIf !Empty(cNewToken) .Or. !Empty(cUrl)
	oJson := Array(#)
Endif

If !Empty(cNewToken) .Or. !Empty(cUrl)

	If Empty(oJson[#"ciashop"])
		oJson[#"ciashop"] := Array(#)
	Endif

	If !Empty(cNewToken)
	oJson[#"ciashop", "token"] := cNewtoken
	EndIf
	If valType(nDepid) == "C"
		nDepid := int(Val(nDepid))
	EndIf
	If valType(nDepid) == "N"
		oJson[#"ciashop", "departmentId"] := nDepid
	EndIf
	If valType(cUrl) == "C"
		oJson[#"ciashop", "url"] := cUrl
	Endif

	cJson := SmObj2Json(oJson)

	If !SmSysSet(cDir + "tokenkey.dat", cJson, .T.)
		THROW "Não foi possível salvar o arquivo de Token"
	EndIf
EndIf

If ValType(oJson) == "O"
	oRet := oJson[#"ciashop"]
EndIf

Return oRet