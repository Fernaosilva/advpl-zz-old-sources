#Include 'Protheus.ch'
#include 'ISAMQry.ch'

Function SmExpPost(cTable, aRecno, lInterface, oLogger, lIntegr)
Local oLic    := SmGetLicense()
Local lRet    := .T.
Default lInterface := .T.
Default oLogger := Logger():new()

If oLic:HasCiaShop(,, .T.)
	If lInterface
		FwMSGRun(, {|| lRet := SmGrvCSExp(cTable, aRecno, oLogger, @lIntegr) }, "Exportando registro(s)...")
		FwMSGRun(, {|| lRet := SmPostEnv(oLogger) .And. lRet }, "Enviando registro(s)...")
		oLogger:Show()
	Else
		lRet := SmGrvCSExp(cTable, aRecno, oLogger, @lIntegr)
		lRet := SmPostEnv(oLogger) .And. lRet
	EndIf
EndIf

Return lRet

Function SmGrvCSExp(cTable, aRecno, oLogger, lIntegr)
Local lOk        := .T.
Local aRecnos    := {}
Local aRecs
Local cMsExp     := FPrefix(cTable) + "_MSEXP"
Local aLayout
Local nI, nJ
Local oErr
Default oLogger := Logger():New()
Default lIntegr := .F.

TRY
	aLayout :=	SmLayCiaShop(1)
CATCH TO oErr
	oLogger:Put("Loja virtual: Erros", oErr:Description)
	lOk := .F.
ENDTRY

If !Empty(aLayout)
	For nI := 1 to Len(aLayout)
		TRY
			If Upper(aLayout[nI][#"table"]) == Upper(cTable)
				aRecs := IncInt(aLayout[nI], aRecno, oLogger, nI)
				aAdd(aRecnos, aRecs)
				lIntegr := Len(aRecs) > 0 .Or. lIntegr
			EndIf
		CATCH TO oErr
			lOk := .F.
			oLogger:Put("Loja virtual: Erros", "Registro " + (cTable)->(&(IndexKey(1))) + CRLF ;
							+	"Motivo: " + SmTrtMsgErr(oErr))
		ENDTRY
	Next

//O código abaixo não será necessário, pois a função Sm010Integra marcará os registros como enviados
/*
	//Marcando registros para os quais foi gerado intermediária
	dbSelectArea(cTable)
	For nI := 1 To Len(aRecnos)
		For nJ := 1 To Len(aRecnos[nI])
			If Empty(&cMsExp)
				dbGoto(aRecnos[nI, nJ])
				RecLock(cTable, .F.)
				(cTable)->(&cMsExp) := DTOS(DATE())
				MSUnlock()
			EndIf
		Next
	Next
*/
	
EndIf

Return lOk

Static Function IncInt(oLayout, aRecno, oLogger, nLayout)
Local cTable  := oLayout[#"table"]
Local aAreas  := GetAreas({cTable}, .T.)
Local cCond   := UnquotTran(oLayout[#"filter"])
Local bFor    := oLayout[#"for"]
Local nIndex  := oLayout[#"index"]
Local cType   := oLayout[#"type"]
Local aPost   := nil
Local aParam  := oLayout[#"parameters"]
Local aQuery  := oLayout[#"query"]
Local aMyRecs
Local cGetMethod
Local cMethod
Local cCodigo
Local cValType
Local aRet := {}
Local aAux
Local oErr
Local nI, nK

bFor := IIF(Empty(bFor), {||.T.}, &("{||" + bFor + "}"))

If Empty(aRecno)
	//Escolhendo os registros que serão enviados, caso os mesmos já não estejam especificados
	aRecno := aMyRecs := {}
	set deleted off
	dbSelectArea(cTable)
	dbSetOrder(nIndex)
	ApplyFilter(cCond)
	While !((cTable)->(Eof()))
		If (cTable)->(Eval(bFor))
			aAdd(aRecno, (cTable)->(Recno()))
		EndIf
		(cTable)->(dbSkip())
	End
	set deleted on
Else
	aMyRecs := aClone(aRecno)
EndIf

For nI := 1 To Len(aMyRecs)
	
	dbSelectArea(cTable)
	dbGoto(aMyRecs[nI])
	
	If &cCond. .And. Eval(bFor) .And. softLock(cTable)
		TRY
			SmLogCSExp(cTable, (cTable)->(&(IndexKey(1))), nLayout)
		CATCH TO oErr
			aMyRecs[nI] := 0 //Ignora registros onde ocorreu erro para gravar na intermediária
			THROW oErr:ErrorStack
		ENDTRY
	Else
		aMyRecs[nI] := 0 //Ignora registros que não atendem a condição
	EndIf
Next

RestAreas(aAreas)

SmArrRem(aMyRecs, {|nItem| nItem == 0})
Return aMyRecs

Function SmLogCSExp(cTable, cChave, nLayout)
Local aAreas := GetAreas({"SZX"})
Local cCodigo

cCodigo := SmGetSequencia("SZX", "ZX_CODIGO", 2)
DbSelectArea("SZX")

RECLOCK("SZX", .T.)
SZX->ZX_FILIAL := xFilial("SZX")
SZX->ZX_STATUS  := "1" //Status 1 - Pendente envio, 2 - Sucesso, 9 - Erro...
SZX->ZX_CODIGO  := cCodigo
SZX->ZX_TABELA  := cTable
SZX->ZX_CHAVE   := cChave
SZX->ZX_DATA    := DATE()
SZX->ZX_HORA    := TIME()
SZX->ZX_LAYOUT  := nLayout
MSUNLOCK()

RestAreas(aAreas)
Return

Function SmGetSequencia(cTabela, cCampo, nIndex)
Local cFilVal := FPrefix(cTabela) + "_FILIAL"
Local cReturn := XSELECT #( &cCampo ) FROM (TAB &cTabela WHERE &(cFilVal + " == '" + xFilial(cTabela) + "'") ORDER -nIndex) TOP 1

If Empty(cReturn)
	cReturn := Padl(1, Len((cTabela)->(&cCampo)), "0")
Else
	cReturn := Padl(Int(Val(cReturn) + 1), Len((cTabela)->(&cCampo)), "0")
EndIf

Return cReturn