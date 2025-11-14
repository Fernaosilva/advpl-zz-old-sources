#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "ISAMQry.CH"


WSRESTFUL subtitleInfo DESCRIPTION "API para retornar faturamento total (notas nao canceladas)" PATH "/first/api/v1/subTitleInfo" MODULE "000"
WSDATA code as STRING OPTIONAL

WSMETHOD GET DESCRIPTION "Retorna informações de legenda de um resource" ; //"Cria um novo recurso (Role)"
				WSSYNTAX "/first/api/v1/subTitleInfo?"
				

END WSRESTFUL

WSMETHOD GET WSSERVICE subtitleInfo
Local lRet := .T.
Local cId  := ::aUrlParms
Local aLayout
Local aSubInfo
Local cJson := ""
Local aLegenda
Local nI
Local lFirst := .T.

::SetContentType("application/json") //Seta o contenttype

#IFDEF TOP
TRY
	If Len(cId) != 1
		SMTHROW TYPE "INVALIDREQUEST" ERROR "Deve ser informado o id da entidade (subtitleInfo/{resourceName})"
	Endif

	cId := cId[1]
	aLayout := SmJsonLayout(cId, "GET")
	aLayout := aLayout[1]

	aSubInfo := .aLayout[#"subtitleInfo"]

	If Empty(aSubInfo)
		SMTHROW TYPE "NOTFOUND" ERROR "Não há informações de legenda para " + cId
	Endif

	cJson += '{'
	cJson +=	'"property":' + SmTrimJson( .aSubInfo[#"property"])
	cJson +=	',"values":['

	aLegenda := .aSubInfo[#"method"]
	
	If Empty(aLegenda)
		SMTHROW TYPE "INVALIDLAYOUT" ERROR "Propriedade method não informada em subtitleInfo"
	EndIf
	
	If !FindFunction(aLegenda)
		SMTHROW TYPE "INVALIDLAYOUT" ERROR "Função não encontrada: " + aLegenda
	EndIf

	aLegenda += '("' + .aLayout[#"table"] + '",,, 3)'
	
	aLegenda := &aLegenda

	For nI := 1 To Len(aLegenda)
		If !Empty(::code) .and. !SmContains(cvaltoChar(nI), ::code, ",")
			Loop
		EndIf
		If lFirst
			lFirst := .F.
		Else
			cJson += ","
		EndIf
		cJson += '{'
		cJson += '"code":' + cValToChar(nI)
		cJson += ',"bitmap":"' + Encode64(GetApoRes(aLegenda[nI, Len(aLegenda[nI]) - 1]+".png")) + '"' //Penúltima posição contém o nome da imagem
		cJson += ',"description":' + SmTrimJson(aLegenda[nI, Len(aLegenda[nI])])
		cJson += '}'
	Next

	cJson += ']}'

	::SetResponse(cJson)
	FWFreeObj(aLayout)
	FWFreeObj(aLegenda)
CATCH TO oErr
	SmIntError(@oErr, @lRet)
ENDTRY

#ELSE
	SetRestFault(500, "Not implemented for non SQL environments", .T.)
#ENDIF
	
Return lRet

Function SmSubTitle(uRetorno, aLegenda, nTipo)
Local uRet       := 0
Local nX

If Empty(nTipo)
	uRet := uRetorno
ElseIf nTipo == 3
	uRet := aLegenda
Else
	For nX := 1 to Len(uRetorno)
		If IIF(ValType(uRetorno[nX,1]) == "B", Eval(uRetorno[nX,1]), &(uRetorno[nX,1]))
			uRet := nX
			Exit
		Endif
	Next
EndIf

Return uRet