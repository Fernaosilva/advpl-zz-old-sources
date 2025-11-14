#Include 'Protheus.ch'
#include 'ISAMQry.ch'
#INCLUDE "FWMVCDEF.CH"

Function SmImpPool(lInterface, bFilter, lAsync, lWait)
Local lRet := .T.
Default lAsync := .F.

If lAsync
	Default lWait := .T.
	StartJob("LcImpPool", GetEnvServer(), lWait, lInterface, nil, cEmpAnt, SubStr(cFilAnt, 3))
Else
	lRet := LcImpPool(lInterface, bFilter)
EndIf

Return lRet

Function LcImpPool(lInterface, bFilter, cEmpSync, cFilSync)
Local oLic    := SmGetLicense()
Local oLogger := Logger():New()
Local lRet    := .T.
Default lInterface := .T.

If  ValType(cEmpSync) != "U"
	SmEnvIni(cEmpSync, cFilSync, "IMPCIASHOP" /*cFunName*/, "Administrador  " /*cUser*/)
EndIf

If oLic:HasCiaShop()
	If !lInterface
		ConOut("Processando integração ciashop")
	EndIf
	If lInterface
		FwMSGRun(	, {|| lRet := ImpPool(lInterface, oLogger) } ;
					, "Integrando com serviço da Ciashop. Por favor aguarde...")
		oLogger:Show()
	Else
		lRet := ImpPool(lInterface, oLogger, bFilter)
	EndIf
	If !lInterface
		ConOut("Finalizada integração com ciashop")
	EndIf
ElseIf !lInterface
	ConOut("Não há integração com ciashop") 
EndIf

Return lRet

Static Function ImpPool(lInterface, oLogger, bFilter)
ImpPoolInt(lInterface, oLogger, bFilter)

//Para gravar os dados recolhidos na intermediária
Return SmImpPostGrv(lInterface, oLogger)

Static Function ImpPoolInt(lInterface, oLogger, bFilter)
Local oCiaShop := SmGetCiaShop()
Local lContinue := .T.
Local lRet      := .T.
Local lFound
Local bCondition
Local bKey
Local nIndex
Local cMethod
Local aExpand
Local aError
Local nCount
Local oErr
Local aRet
Local cTable
Local cClass
Local aQueryL
Local aQuery
Local aLayout
Local nI, nY
Default lInterface := .T.
Private jsonPage := 1
Private minUpdatedAt
Default bFilter := {|| .T. }

TRY
	aLayout := SmLayCiaShop(2) //Obtendo layouts de importação	
CATCH TO oErr
	lRet := .F.
	oLogger:Put("Erro layout", IIF(IsUserError(oErr), oErr:Description, oErr:ErrorStack))
ENDTRY

If !Empty(aLayout)
	For nI := 1 To Len(aLayout)
 		If SmContains("post", aLayout[nI][#"operation"], ",") .And. Eval(bFilter, aLayout[nI])
			TRY
				cClass  := aLayout[nI][#"class"]
				cTable  := aLayout[nI][#"table"]
				aQueryL := aLayout[nI][#"count"]
				bKey    := aLayout[nI][#"key"]
				bCondition := aLayout[nI][#"condition"]
				Default bCondition := " .T. "
				bCondition := &("{|aContent, cOper| " + bCondition + "}")
				bKey    := &("{|aContent| " + bKey + "}")
				nIndex  := aLayout[nI][#"index"]
				If Empty(aQueryL)
					THROW "Layout " + cValToChar(nI) + " não tem count configurado"
				EndIf
				cMethod := aQueryL[#"method"]
				minUpdatedAt := RdDIntCShop(cClass)
				Default minUpdatedAt := STOD("20150119")
				//
				aQuery := SmCShopJson(aQueryL[#"parameters"], cTable, "")
				aQuery := SmPrJSNEE(aQueryL[#"parameters"], cTable, "")
				
				If !lInterface
					ConOut("[CIASHOP] Count de " + cClass + ": ")
					ConOut(SmObj2Json(aQuery))
				EndIf
				nCount := oCiaShop:PostObject(cClass, cMethod, aQuery, @aError, "COUNT")
				If !Empty(aError)
					THROW SmMsgError(aError)					
				EndIf

				If nCount > 0
					aQueryL := aLayout[nI][#"query"]
					If Empty(aQueryL)
						THROW "Layout " + cValToChar(nI) + " não tem query configurado"
					EndIf
		
					cMethod := aQueryL[#"method"]
					aExpand := aQueryL[#"expand"]
					//Montando JSON de consulta
					jsonPage := 1 //Para solicitar várias páginas
					lContinue := .T.
					While nCount > 0
						aQuery := SmPrJSNEE(aQueryL[#"parameters"], cTable, "")
						If !lInterface
							ConOut("[CIASHOP] Query de " + cClass + ": ")
							ConOut(SmObj2Json(aQuery))
						EndIf
						aRet := oCiaShop:PostObject(cClass, cMethod, aQuery, @aError, "GETLIST")
						If !Empty(aError)
							THROW SmMsgError(aError)							
						EndIf
						If Len(aRet) == 0 //Se retornou zero, é porque acabou
							nCount := 0
						Else
							For nY := 1 To Len(aRet)
								(cTable)->(dbSetOrder(nIndex))
								lFound := (cTable)->(dbSeek(Eval(bKey, aRet[nY])))
								If lFound
									//Ignoro se updatedAt bater, eu ignoro pois já recebi a atualização
									If Alltrim((cTable)->(&(FPrefix(cTable)+"_CSHPUTC"))) >= SmJSONDate(aRet[nY][#"updatedAt"])
										Loop
									EndIf
								EndIf
								If !Eval(bCondition, aRet[nY], IIF(lFound, "put", "post"))
									Loop
								EndIf
								Expand(aExpand, aRet[nY], oCiaShop)
								SmProcImp(nI, aRet[nY], cClass)
								If lFound
									RecLock(cTable, .F.)
									(ctable)->(&(FPrefix(cTable)+"_CSHPUTC")) := SmJSONDate(aRet[nY][#'updatedAt'])
									(ctable)->(MSUnlock())
								EndIf
								aRet[nY]:Finalize()
							Next
							nCount -= Len(aRet)
							jsonPage++ //Pedir próxima página
						EndIf
					End
					WtDIntCShop(cClass, SmAddSecs(minUpdatedAt, 1))
				ElseIf !lInterface
					ConOut("Não foi recebido nada de " + cClass)
				EndIf
			CATCH TO oErr
				lRet := .F.
				If lInterface
					oLogger:Put("Error", SmTrtMsgErr(oErr))
				Else
					ConOut("Erro importação ciashop: " + SmTrtMsgErr(oErr))
				EndIf
			ENDTRY
		EndIf
	Next
	aSize(aLayout, 0)
EndIf

SmlastImport("CIASHOP", SmJsonDate(date(),, time()))
FreeObj(oCiaShop)

Return lRet

Static Function Expand(aExpand, aRet, oCiaShop)
Local nCount     := 1
Local lFirst     := .T.
Local aRes
Local aError
Local cMethod
Local cKey
Local cType
Local cClass
Local aQuery
Local nI
Private aContent := aRet //Para poder ficar disponível nas macros do layout
Private jsonPage := 1

If !Empty(aExpand)
	For nI := 1 To Len(aExpand:aKeys)
		cClass := aExpand:aValues[nI][#"class"]
		cTable := aExpand:aValues[nI][#"table"]
		aQuery := aExpand:aValues[nI][#"count"]
		If !Empty(aQuery)
			cMethod := aQuery[#"method"]
			aQuery := SmPrJSNEE(aQuery[#"parameters"], cTable, "")
			
			nCount := oCiaShop:PostObject(cClass, cMethod, aQuery, @aError, "COUNT")
			If !Empty(aError)
				THROW SmMsgError(aError)				
			EndIf
		Else
			nCount := 1
		EndIf
		cType   := aExpand:aValues[nI][#"type"]
		Default cType := "GETLIST"
		cType   := Upper(cType)
		cKey    := aExpand:aKeys[nI]
		cMethod := aExpand:aValues[nI][#"method"]
		aQuery  := aExpand:aValues[nI][#"parameters"]
		lFirst := .T.
		While nCount > 0
			aQuery  := SmPrJSNEE(aQuery, cTable, "")
			aRes := oCiaShop:PostObject(cClass, cMethod, aQuery, @aError, cType)
			If !Empty(aError)
				THROW SmMsgError(aError)				
			EndIf
			If lFirst
				aRet[#cKey] := aRes
				If ValType(aRes) != "A" //Caso o retorno não seja lista, não é preciso solicitar de novo
					Exit
				EndIf
				nCount -= Len(aRes)
				If Len(aRes) == 0 //Se o resultado não retornou nada, não é preciso solicitar novamente
					Exit
				EndIf
				jsonPage++ //Alteração para solicitar a próxima página
				lFirst := .F.
			Else
				SmArrJoin(aRet[#cKey], aRes)
			EndIf
		End
	Next
EndIf

Return

Function SmProcImp(nLayout, aRet, cClass)
Local aAreas := GetAreas({"SZY"})
Local cId    := cValtoChar(aRet[#"id"])
Local dData := DATE()
Local cHora := TIME()
Local aUpdAt

aUpdAt := aRet[#"UpdatedAt"]
If Empty(aUpdAt)
	THROW "O registro não possui o campo UpdatedAt (" + SmObj2Json(aRet) + ")" 
EndIf

//Cancelando registros anteriores deste id
While dbSeek(xFilial("SZY") + Padr(cClass, Len(SZY->ZY_CLASSE)) + Padr(cId, Len(SZY->ZY_ID)) + "1")
	RECLOCK("SZY", .F.)
	SZY->ZY_STATUS  := "4" //Cancelado automático
	MSUNLOCK()
End

//Cancelando registros com erro anteriores deste id
While dbSeek(xFilial("SZY") + Padr(cClass, Len(SZY->ZY_CLASSE)) + Padr(cId, Len(SZY->ZY_ID)) + "9")
	RECLOCK("SZY", .F.)
	SZY->ZY_STATUS  := "4" //Cancelado automático
	MSUNLOCK()
End

SmLogCSImp(cClass, cId, nLayout, SmObj2Json(aRet), dData, cHora)

If SmCompDt(minUpdatedAt, aUpdAt) < 0
	minUpdatedAt := aUpdAt
EndIf
RestAreas(aAreas)
Return

Function SmLogCSImp(cClass, cId, nLayout, cContent, dData, cHora, cStatus)
Local cCodigo := SmGetSequencia("SZY", "ZY_CODIGO", 2)
Default dData := DATE()
Default cHora := TIME()
Default cStatus := "1"
DbSelectArea("SZY")
dbSetOrder(4)

RECLOCK("SZY", .T.)
SZY->ZY_FILIAL := xFilial("SZY")
SZY->ZY_STATUS  := cStatus
SZY->ZY_CODIGO  := cCodigo
SZY->ZY_LAYOUT  := nLayout
SZY->ZY_ID      := cId
SZY->ZY_CLASSE  := cClass
SZY->ZY_CONTENT := cContent
SZY->ZY_TPOPER  := "post"
SZY->ZY_DATA    := dData
SZY->ZY_HORA    := cHora

MSUNLOCK()

Return