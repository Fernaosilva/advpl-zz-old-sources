#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#Include 'ISAMQry.ch'

WSRESTFUL PaymentConditionCalc DESCRIPTION "API para retornar faturamento total (notas nao canceladas)" PATH "/first/api/v1/paymentConditionCalc" MODULE "000"
WSDATA total AS STRING
WSDATA conditionId AS STRING
WSDATA conditionType AS STRING
WSDATA conditionParameters AS STRING
WSDATA conditionDays AS STRING
WSDATA ipiValue AS STRING OPTIONAL
WSDATA baseDate AS STRING OPTIONAL
WSDATA icmsST AS STRING OPTIONAL
WSDATA currency AS STRING OPTIONAL

WSMETHOD GET DESCRIPTION "Retorna totalizadores por entidade" PATH "" PRODUCES APPLICATION_JSON
				

END WSRESTFUL

WSMETHOD GET WSRECEIVE total, condition, ipiValue, baseDate, icmsST WSREST PaymentConditionCalc
Local oErr
Local lRet      := .T.
Local aRet
Local nValue
Local nIpiValue := 0
Local dBaseDate
Local nIcmsST   := 0
Local nI
Local nTotDup := 0
Local aE6
Local nParcela
Local nMoeda
Local nDF
TRY
	
	If Empty(::total)
		SMTHROW TYPE "INVALIDREQUEST" ERROR "total é obrigatório"
	ElseIf Empty(nValue := Val(::total))
		SMTHROW TYPE "INVALIDREQUEST" ERROR "total inválido"
	EndIf
	
	If Empty(::conditionType) .And. Empty(::conditionParameters)
		If Empty(::conditionId)
			SMTHROW TYPE "INVALIDREQUEST" ERROR "conditionId ou o par conditionType e conditionParameters é obrigatório"
		EndIf

		dbSelectArea("SE6")
		dbSetOrder(1)
		If !SMSeek(xFilial("SE6") + ::conditionId)
			SMTHROW TYPE "INVALIDREQUEST" ERROR "conditionId inválido"
		EndIf
	
		If !Empty(::ipiValue) .And. Empty(nIpiValue := Val(::ipiValue))
			SMTHROW TYPE "INVALIDREQUEST" ERROR "ipiValue inválido"
		EndIf
	ElseIf Empty(::conditionType)
		SMTHROW TYPE "INVALIDREQUEST" ERROR "conditionParameters deve ser informado em conjunto com conditionType"
	ElseIf Empty(::conditionParameters)
		SMTHROW TYPE "INVALIDREQUEST" ERROR "conditionType deve ser informado em conjunto com conditionParameters"
	Else
		aE6 := {"", ::conditionParameters, ::conditionType, IIF(Empty(::conditionDays), "1", ::conditionDays)}
	EndIf

	If Empty(::BaseDate)
		dBaseDate := Date()
	ElseIf Empty(dBaseDate := STOD(Left(::BaseDate, 8)))
		SMTHROW TYPE "INVALIDREQUEST" ERROR "baseDate inválido"
	EndIf

	If !Empty(::IcmsST) .And. Empty(nIcmsST := Val(::IcmsST))
		SMTHROW TYPE "INVALIDREQUEST" ERROR "icmsST inválido"
	EndIf

	If Empty(::currency)
		nMoeda := 1
	ElseIf !BetWeen(nMoeda := Val(::currency), 1, 5)
		SMTHROW TYPE "INVALIDREQUEST" ERROR "currency inválido"
	EndIf
	
	
	aRet := Condicao(nValue, ::conditionId, nIpiValue, dBaseDate, nIcmsST, nil, aE6)
	nValue := xMoeda(nValue, 1, nMoeda, dBaseDate)

	::SetResponse(;
		'{' ;
		+	'"bills":[')

	nDF := SmJsDateFormat(2)
	If !Empty(aRet)
		cParcela:= IIF(Len(aRet)>1,"01","  ")
		For nI := 1 To Len(aRet)

			If nI == Len(aRet)
				nParcela := nValue - nTotDup
			Else
				nParcela := xMoeda(aRet[nI][2], 1, nMoeda, dBaseDate)
				nTotDup += nParcela
			EndIf
	
			::SetResponse(;
				IIF(nI > 1, ',{', '{') ;
				+	'"dueId":"' + cParcela + '"' ;
				+	',"dueDate":' + SmTrimJson(aRet[nI, 1]);
				+	',"value":' + SmTrimJson(nParcela);
				+'}')
	
			cParcela := IIF(cParcela=="  ","01", SmParcela(cParcela))
		Next
	EndIf
	SmJsDateFormat(nDF)
	::SetResponse(']}')
CATCH TO oErr
	SmRestError(self, @lRet, oErr)
ENDTRY


Return lRet