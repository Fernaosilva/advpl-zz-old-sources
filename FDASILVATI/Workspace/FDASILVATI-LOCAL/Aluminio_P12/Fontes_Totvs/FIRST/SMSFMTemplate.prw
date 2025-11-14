#Include 'Protheus.ch'

Function SmSFMTemplate()
Local oLic     := SmGetLicense()
Local aTemplate
Local cUp

#IFDEF TOP

	If !Empty(cUp := SmTemplUP("SFM", "20161027"))
		If oLic:nProdId == 18 .And. !oLic:Fly01Module({"APP GESTÃO"}) //Se não tem appgestão, limpar TES Inteligente
			SmSQLRun("DELETE FROM SFM")
		EndIf
		SmTemplUPSave(cUp)
	EndIf
	If SmCanTemplate("SFM")
		aTemplate := template(oLic)
		If !Empty(aTemplate)
			SmArrTemplate("SFM", aTemplate)
		Endif
	EndIf
#ENDIF

Return

Static Function template(oLic)
Local aRet     := {}

Local cSQLDef := "SELECT TOP 1 F4_COD FROM SF4 WHERE " + smSubRegFil("SF4", xFilial("SF4"))
Local cSQLEst := cSQLDef + " and F4_ESTOQUE = '1' and F4_DUPLIC = '1'"
Local cSQLSim := cSQLDef + " and F4_ESTOQUE = '2' and F4_DUPLIC = '1'"
Local cSQLEnt := " and F4_TIPO = '1'"
Local cSQLSai := " and F4_TIPO = '2'"
If oLic:nProdId == 18 .and. (Select("SF4") > 0 .Or. ChkFile("SF4"))
	smSQLExec("SELECT ";
		+	"("  + cSQLEst + cSQLSai + " and F4_ICM = '2' and F4_IPI = '2') SMNOIMP" ;
		+	",(" + cSQLSim + cSQLSai + " and F4_ICM = '2' and F4_IPI = '2') SNNOIMP" ;
		+	",(" + cSQLEst + cSQLEnt + " and F4_ICM = '2' and F4_IPI = '2') EMNOIMP" ;
		+	",(" + cSQLSim + cSQLEnt + " and F4_ICM = '2' and F4_IPI = '2') ENNOIMP" ;
		)
	If SmHasResult()
		aAdd(aRet,{'FM_TIPO','FM_TE','FM_TS'})
		If !Empty(SMNOIMP) .or. !Empty(EMNOIMP)
			aAdd(aRet,{"01", EMNOIMP, SMNOIMP})
		EndIf
		If !Empty(SNNOIMP) .or. !Empty(ENNOIMP)
			aAdd(aRet,{"02", ENNOIMP, SNNOIMP})
			aAdd(aRet,{"07", ENNOIMP, SNNOIMP})
		EndIf
	EndIf
	dbCloseArea()
EndIf

Return IIF(Len(aRet) > 1, aRet, {})