#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "ISAMQry.CH"

WSRESTFUL ciashopwh DESCRIPTION "API para recebimentos de webhooks da ciashop" // "API para gerenciamento de recursos"

WSMETHOD POST DESCRIPTION "Recebe uma chamada de webhook da ciashop" ; //"Cria um novo recurso (Role)"
				WSSYNTAX "/ciashopwh/{environment}/{entity}"

END WSRESTFUL

WSMETHOD POST WSSERVICE ciashopwh
Local lRet := .F.
Local nLen := Len(::AURLPARMS) //Os parâmetros de url
Local oJson


::SetContentType("application/json") //Seta o contenttype

If nLen < 2
	SetRestFault(400,"Insuficient parameters",.T.) //"Falha no parser Json"
Else//If SmJson2Obj(cJson, @oJson, @cError)
	StartJob("SmCShopWH", ::AURLPARMS[1], .F., ::AURLPARMS[2], ::GetContent()) //oJson[#"resourceId"], oJson[#"event"])
	HTTPSetStatus(200,"OK")
	lRet := .T.
/*Else
	SetRestFault(400,"Json parser failure",.T.) //"Falha no parser Json"
	::SetResponse(cError)/**/
EndIf


Return lRet

#xTranslate FILE_LOG_CIASHOP => "\system\CIASHOP.LOG"

Function SmCShopWH(cClass, cContent)
Local oLogger     := Logger():New()
Local aJson
Local cError
Local nI

If SmJson2Obj(cContent, @aJson, @cError)
	For nI := 1 To Len(aJson)
		CShopWH(cClass, aJson[nI][#"resourceId"], aJson[nI][#"event"], oLogger)
	Next
EndIf


If !oLogger:IsEmpty()
	oLogger:Save(FILE_LOG_CIASHOP)
EndIf

Return

Static Function CShopWH(cClass, nId, cEvent, oLogger)
Local oJsonFilial := SmCShopFil()
Local aLayAcpt    := {}
Local cOper
Local oCiaShop
Local aParam
Local aError
Local oRet
Local aLayout
Local oErr
Local nI
Local dData := date()
Local cHora := time()

//Inicializa meu ambiente
SmEnvIni(oJsonFilial[#"empresa"], oJsonFilial[#"filial"], "" /*cFunName*/, "Administrador  " /*cUser*/)    
oCiaShop := SmGetCiaShop()
/*
Resource	Events
orders		-created
			-statusupdated
products	-deleted
variants	-deleted
customers	-created
			-updated
*/
TRY
	cEvent := Lower(cEvent)
	cClass := Lower(cClass)
	If cEvent == "created"
		cOper := "post"
	ElseIf cEvent == "deleted"
		cOper := "delete"
	ElseIf cEvent == "updated" .Or. cEvent == "statusupdated"
		cOper := "put"
	Else
		THROW "Evento " + cEvent + " não esperado"
	EndIf
	aLayout := SmLayCiaShop(2)
	aParam := Array(#)
	aParam[#cClass + "id"] := nId
	For nI := 1 To Len(aLayout)
		If Lower(aLayout[nI][#"class"]) == cClass ;
			.And. SmConTains(cOper, aLayout[nI][#"operation"], ",")
			//
			aAdd(aLayAcpt, nI)
		EndIf
	Next
	If Len(alayApct) == 0
		THROW "Não há layout para " + cClass + " operação " + cOper
	EndIf

	oRet := oCiaShop:PostObject(cClasse, "Get" + cClasse, aParam, @aError, "GET")
	If !Empty(aError)
		THROW SmMsgError(aError)		
	EndIf

	dbSelectArea("SZY")
	//Cancelando registros anteriores deste id
	While dbSeek(xFilial("SZY") + Padr(Upper(cClass), Len(SZY->ZY_CLASSE)) + Padr(nId, Len(SZY->ZY_ID)) + "1")
		RECLOCK("SZY", .F.)
		SZY->ZY_STATUS  := "4" //Cancelado
		MSUNLOCK()
	End
	
	//Cancelando registros com erro anteriores deste id
	While dbSeek(xFilial("SZY") + Padr(Upper(cClass), Len(SZY->ZY_CLASSE)) + Padr(nId, Len(SZY->ZY_ID)) + "9")
		RECLOCK("SZY", .F.)
		SZY->ZY_STATUS  := "4" //Cancelado
		MSUNLOCK()
	End

	For nI := 1 To Len(aLayAcpt)
		SmLogCSImp(cClass, cValtoChar(nId), aLayAcpt[nI], SmObj2Json(oRet), dData, cHora)
	Next

	//Para gravar os dados recolhidos na intermediária
	SmImpPostGrv(.F., oLogger)	

CATCH TO oErr
	/////
	oLogger:Put("Erro webhook", oErr:ErrorStack)
ENDTRY

Return

Static Function SmMsgErWH(aError)
Local cCodigo := aError[1]
Local cError  := aError[2]
Local cRet

If ValType(cError) == "A"
	cError := Join(cError, CRLF, {|aLine| aLine[#"Message"]})
EndIf

cRet := cCodigo
If !Empty(cError)
	cRet := cCodigo + " " + cError
EndIf

Return cRet