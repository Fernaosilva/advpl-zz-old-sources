#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "ISAMQry.CH"

/*/{Protheus.doc} API TestStruct
@author Jefferson Dias
@since 06/06/2017
@description API para geração de casos de testes a serem importados via Postman
/*/

WSRESTFUL TestStruct DESCRIPTION "API base para testes" PATH "/first/api/v1/TestStruct" MODULE "005" 
	WSDATA idUrlParam as string

	WSMETHOD GET DESCRIPTION "Consulta estrutura de APIs" PATH "" ;
				PRODUCES APPLICATION_JSON

END WSRESTFUL

WSMETHOD GET WSREST TestStruct

Return SmActionREST(self, "", { "SmGetTestStruct", {} }, .F. /*Não precisa do conteudo/corpo*/)

Function SmGetTestStruct()
Local aTests := getResArray("TEST*.json")
Local nLen   := Len(aTests)
Local cJson  := '{ "collection": ['
Local oJson
Local cJsonAux
Local aRequests
Local oRequest
Local nI
Local nK
Local nLen2

For nI := 1 to nLen
	If nI > 1
		cJson += ','
	EndIf
	cJsonAux := GetApoRes(aTests[nI])
	If !SmJson2Obj(cJsonAux, @oJson)
		SMTHROW TYPE "SERVERERROR" ERROR "Layout " + aTests[nI] + " não é um json válido"
	EndIf
	cJson += '{"folder":' + SmTrimJson(oJson[#"folder"])
	cJson += ',"requests":['
	nLen2 := Len(aRequests := oJson[#"requests"])
	For nK := 1 To nLen2
        oRequest := aRequests[nK]
        If nK == 1
		    cJsonAux := '{"resource":"'
        Else
            cJsonAux := ',{"resource":"'
        EndIf
        cJsonAux += oRequest[#"resource"]
        cJsonAux += '","method":"' + oRequest[#"method"]
        cJsonAux += '","queryStringParams":"' + NVL(oRequest[#"queryStringParams"], "")
		cJsonAux += '","body":'
		If ValType(oRequest[#"body"]) == "A"
			cJsonAux += SmObj2Json(oRequest[#"body"])
		Else
			cJsonAux += _convJson(oRequest[#"body"])
		EndIf
        cJsonAux += ',"tests":' + SmTrimJson(oRequest[#"tests"])
        cJsonAux += "}"
        cJson += cJsonAux
	Next
    cJson += "]}"
Next

cJson += ']}'

ConOut(cJson)
SmRestResponse(cJson)

Return .T.

Static Function _convJson(oBody)
Local nLen := Len(oBody:aKeys)
Local lFirst := .T.
Local cValType
Local cKey
Local uValue
Local nI
Local cRet  := "["
Local cJson

For nI := 1 To nLen
    cKey := oBody:aKeys[nI]
    uValue := oBody:aValues[nI]
    If lFirst
        lFirst := .F.
        cJson := '{"field":"'
    Else
        cJson := ',{"field":"'
    EndIf
    cJson += cKey + '","value":'
    cValType := ValType(uValue)
    If cValType == "C"
        cJson += SmTrimJson(uValue)
        cJson += ',"valueType":"S"}'
    Else
        cJson += SmTrimJson(uValue)
        cJson += '","valueType":"'
        If ValType(uValor) == "N" .And. uValor != int(uValor)
            cJson += 'F"}'
        ElseIf cValType == "L"
            cJson += 'B"}'
        Else
            cJson += cValType + '"}'
        EndIf
    EndIf
    cRet += cJson
Next
cRet += "]"

Return cRet

/*/ MODELO DE JSON
{
   "resource":"Person",
   "requests":[
      {
         "method":"GET",
         "queryStringParams":null,
         "body":null
      },
      {
         "method":"POST",
         "queryStringParams":null,
         "body":"{OBJ_JSON_PERSON}"
      },
      {
         "method":"PUT",
         "queryStringParams":"/personId=1&ABC=123",
         "body":"{OBJ_JSON_PERSON}"
      },
      {
         "method":"DELETE",
         "queryStringParams":"/personId=1&ABC=123",
         "body":null
      }
   ]
}
/*/