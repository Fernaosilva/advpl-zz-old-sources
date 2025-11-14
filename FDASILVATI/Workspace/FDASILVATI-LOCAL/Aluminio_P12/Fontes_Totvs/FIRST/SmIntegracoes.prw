#Include 'Protheus.ch'
#Include 'ISAMQry.ch'

#xTranslate FILEIMPORT => "/SYSTEM/LibControl/LastImport.json"

#DEFINE SEMAFORO "smimporting.lck"
static lExporting := .F.
static lLaterStock := .F.

Function SmIsImporting()

Return !FWAddSemaphore(SEMAFORO, .T.)

Function SmSetImporting(lNewValue)
Local lRet := .T.

If lNewValue
	lRet := FWAddSemaphore(SEMAFORO)
Else
	FWDelSemaphore(SEMAFORO)
EndIf

Return lRet

Function SmLaterStock(cTable, lReset)

If !Empty(lReset)
	lLaterStock := .F.
ElseIf !Empty(cTable)
	lLaterStock := lLaterStock .Or. SmContains(Upper(cTable), "SB1,SB2,SC5,SC6,SF2,SD2", ",")
EndIf

Return lLaterStock

Function SmIsExporting()

Return lExporting

Function SmSetExporting(lNewValue)

Return lExporting := lNewValue

Function SmlastImport(cName, cData, lCheck)
Local cJson := Nvl(SmSysGet(FILEIMPORT), "")
Local cData2
Local aData
Local cError
Local oJson
Local uRet
Default lCheck := .F.

If SmJson2Obj(cJson, @oJson, @cError)
	If !Empty(cData)
		oJson[#cName] := cData
		SmSysSet(FILEIMPORT, SmObj2Json(oJson))
	Else
		aData := oJson[#cName]
	
		If lCheck
			If Empty(aData)
				uRet := .T.
			Else
				cData2 := SmJSONDate(DATE(),, TIME())
				aData := SmAddSecs(aData, 30)
				uRet := SmCompDt(aData, cData2) < 0
			EndIf
		Else
			uRet := aData
		EndIf
	EndIf
ElseIf !Empty(cData)
	If ValType(cData) == "C"
		SmSysSet(FILEIMPORT, '{"' + cName + '":"' + cData + '"}')
	Else
		SmSysSet(FILEIMPORT, '{"' + cName + '":' + SmObj2Json(cData) + '}')
	EndIf
ElseIf lCheck
	uRet := .T.
EndIf

Return uRet

#xTranslate  FILE_FIL_UMOVME => "\system\libcontrol\FilialuMovMe.json"
Function SmuMovFil()
Local oJsonFilial := SmRestBuff("SMINTEGRACOES_OJSONFILIAL")
Local cJson := FILE_FIL_UMOVME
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
		SmSysSet(FILE_FIL_UMOVME, SmObj2Json(oJsonFilial))
	EndIf
	SmRestBuff("SMINTEGRACOES_OJSONFILIAL", oJsonFilial)
EndIf

Return oJsonFilial