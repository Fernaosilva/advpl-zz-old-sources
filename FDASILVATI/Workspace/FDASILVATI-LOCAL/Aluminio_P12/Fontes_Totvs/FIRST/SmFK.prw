#INCLUDE "PROTHEUS.CH"
#INCLUDE "ISAMQry.CH"

Static _init := InitCache()

Function SmMVCCanDel(oModel)

//TODO: Função que analisa o model e chama smFKCanDel para todas as tabelas manipuladas

Return .T.

Function SmFKCanDel(cTab)
Local lRet       := .T.
#IFDEF TOP
Local nSelect
Local aCanDel
Local aInfo      := FKInfo(cTab)
Local cMsg       := ""
Local nLen
Local nI
Local cWhere

Local cSQL


If !Empty(aInfo)
	nSelect    := Select()
	dbSelectArea(cTab)
	nLen := Len(aInfo)
	cSQL := ""
	For nI := 1 to nLen
		If nI > 1
			cSQL += " UNION "
		EndIf
		cSQL += "SELECT TOP 1 '" + aInfo[nI, 1] + "' FROM " + aInfo[nI, 1]
		cSQL += " WHERE " + SmSubRegFil(aInfo[nI, 1], xFilial(cTab, SmField(SmFilialField(cTab))))
		cWhere := StrTran(aInfo[nI, 3], "==", "=")
		cWhere := StrTran(cWhere, ".and.", "and")
		cWhere := StrTran(cWhere, ".or.", "or")
		cWhere := UnquotTran(cWhere,, {|x| Any2dbStr(&x)})
		cSQL += " and " + cWhere
	Next

	SmSQLExec(cSQL)
	While !Eof()
		If !Empty(cMsg)
			cMsg += CRLF
		EndIf
		cMsg += SmTbName(FieldGet(1))
		dbSkip()
	EndDo
	dbCloseArea()
	dbSelectArea(nSelect)

	If !Empty(cMsg)
		SmHelp(2, "deletionDenied", ;
				"Registro não pode ser excluído pois está sendo utilizado" ;
			,	"Entidades: " + CRLF + cMsg)
		lRet := .F.
	EndIf
EndIf
#ENDIF
Return lRet

Static Function FKInfo(cTab)
Local cKey := "FK_" + cTab
Local aRet := FWGlbCache(cKey)

If !Empty(aRet)
	SmRestBuff(cKey, aRet)
EndIf

Return aRet

Static Function InitCache()
#IFDEF TOP
If !FWGlbFlag("CACHE_FK", .T.)
	FWGlbCache("FK_SEP", { ;
			{"SE1", 21, "E1_AUTOID == ?EP_SEQUEN?"} ;
		,	{"SE2", 20, "E2_AUTOID == ?EP_SEQUEN?"} ;
	})

	FWGlbCache("FK_Z14", { ;
			{"SE1", 19, "E1_FORMAPG == ?Z14_CODIGO?"};
		,	{"SE2", 18, "E2_FORMAPG == ?Z14_CODIGO?"};
		,	{"SF2", 11, "F2_FORMAPG == ?Z14_CODIGO?"};
		,	{"Z17",	 2, "Z17_FORMPG == ?Z14_CODIGO?"} ;
	})
	FWGlbFlag("CACHE_FK")
EndIf
#ENDIF

Return .T.