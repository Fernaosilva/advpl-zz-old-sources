#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "ISAMQry.CH"
#INCLUDE "SDIC.CH"

WSRESTFUL firstModules DESCRIPTION "first" PATH "/first/api/v1/modules" 

WSMETHOD GET DESCRIPTION "get" PATH "";
	PRODUCES APPLICATION_JSON

END WSRESTFUL

WSMETHOD GET WSREST firstModules
Local aApis := getResArray("GET*.json")
Local cApi
Local aModules := GetAliasDic()
Local aLay
Local aL
Local cMod
Local aUnknown := {}
Local aTabModes := {}
Local aProc := {}
Local __CLASSLIST
Local aMod
Local nI
Local nJ

aMod := .Array(#)
.aMod[#"module"] := "000"
.aMod[#"description"] := "Cadastro"
.aMod[#"resources"] := {}
aAdd(aTabModes, aMod)

For nI := 1 to Len(aModules)
	aMod := .Array(#)
	.aMod[#"module"] := aModules[nI, 1]
	.aMod[#"description"] := aModules[nI, 2]
	.aMod[#"resources"] := {}
	aAdd(aTabModes, aMod)
Next

__CLASSLIST := ChdClsArr( "WSRESTFUL" )
For nI := 1 To Len(__CLASSLIST)
	If __CLASSLIST[nI] != 'WSWADL'
		oRest := WSClassNew(__CLASSLIST[nI])
		cPath := oRest:GetBasePath()
		If Left(cPath,  13) == "FIRST/API/V1/"
			nJ := oRest:DESCRIPTION_MODULE
			cApi := SubStr(oRest:DESCRIPTION_PATH, rat("/", oRest:DESCRIPTION_PATH) + 1)
			If !Empty(cApi) .And. !SmContains(Upper(cApi), "MODULES,RESOURCESTRUCT", ",")
				If Empty(nJ)
					aAdd(aUnknown, cApi)
				Else
					nJ := Val(nJ) + 1
					aMod := aTabModes[nJ]
					aAdd(.aMod[#"resources"], RESTJSON(cApi, oRest, __CLASSLIST[nI]))
				Endif
			EndIf
			aAdd(aProc, Upper(cApi))
			FreeObj(oRest)
		Endif
	EndIf
Next

For nI := 1 To Len(aApis)
	cApi := Left(aApis[nI], rat(".", aApis[nI]) - 1)
	cApi := SubStr(cApi, 4)
	If aScan(aProc, {|cL| cL == Upper(cApi) }) == 0
		aLay := SmJsonlayout(cApi, "GET")
		aL := aLay[1]
		cMod := Module(.aL[#"table"], .aL[#"module"])
		aMod := aTabModes[Val(cMod) + 1]
		aAdd(.aMod[#"resources"], FIRSTAPIJSON(aL))
	EndIf
Next

aMod := .Array(#)
.aMod[#"modules"] := atabModes

If !Empty(aUnknown)
	.aMod[#"unknown"] := aUnknown
EndIf

::SetResponse(SmAS2Json(aMod))

FWFreeObj(aMod)

Return .T.

Static Function Module(cAlias, cRet)
Local aModules := GetAliasDic()
Local nPos

If Empty(cRet)
	nPos     := aScan(aModules, {|aL| cAlias $ aL[4] })
	
	If nPos == 0
		cRet := "000"
	Else
		cRet := aModules[nPos, 1]
	EndIf
EndIf

Return cRet

Static Function RESTJSON(cApi, oRest, cClassname)
Local aRet := .Array(#)
Local aMethods := {}
Local aRESTMethods := {}
Local nY

.aRet[#"name"] := cApi
.aRet[#"methods"] := aRESTMethods
.aRet[#"description"] := oRest:DESCRIPTION__
nY := at("_", cClassname)
cClassname := subStr(cClassname, nY + 1)
aMethods := RestLoadMethod(cClassname)
If ValType(aMethods) != "A"
	ConOut(cAPI)
EndIf
cAPI := oRest:GetBasepath()
For nY := 1 To Len(aMethods)
	cMethod := If((nAt := At('_', aMethods[nY][1])) == 0, aMethods[nY][1], Subs(aMethods[nY][1],1,nAt-1))
	If aScan(aMethods, cMethod) == 0
		aAdd(aRESTMethods, cMethod)
	EndIf
Next nY

FWFreeObj(aMethods)

Return aRet

Static Function FIRSTAPIJSON(aL)
Local cApi := .aL[#"class"]
Local cMVC
Local aMVC
Local aRet := .Array(#)
Local aMethods := {}

TRY
	aMVC := SmJsonLayout(cApi, "MVC")
CATCH
	aMVC := nil
ENDTRY

.aRet[#"name"] := cApi
.aRet[#"methods"] := aMethods
.aRet[#"description"] := SmTbName(.aRet[#"table"])
If Empty(aMVC)
	aAdd(aMethods, "GET")
Else
	aMVC := aMVC[1]
	If Empty(cMVC := .aMVC[#"operation"])
		aAdd(aMethods, {"GET", "POST", "PUT", "DELETE"})
	Else
		aMethods := StrToKArr(cMVC, ",")
		aEVal(aMethods, {|c, i| aMethods[i] := Upper(c)})
	EndIf
	FWFreeObj(aMVC)
EndIf

Return aRet