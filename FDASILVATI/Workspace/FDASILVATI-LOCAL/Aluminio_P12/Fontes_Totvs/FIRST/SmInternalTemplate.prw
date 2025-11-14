#Include 'Protheus.ch'
#Include 'SDIC.ch'

#DEFINE TAMLIMIT 300000

/*/{Protheus.doc} SmArrTemplate
Execta o preenchimento de uma tabela a partir de um array na memória, caso a tabela
esteja vazia no escopo da filial atual.

O array deve ser bidimensional e a primeira linha deve ser o nome dos campos que serão preenchidos,
as linhas seguintes o valor correspondente em 

@param cTable, character, Tabela a preencher
@param aTemp, array, registros a incluir (primeira linha é nome dos campos)
@param lForce, boolean, se é para incluir os registros mesmo que haja registro na filial atual (padrão: .f.)

@author thiago.santos
@since 25/05/2016
@version 1.0
/*/
Function SmArrTemplate(cTable, aTemp, lForce, lMSAPP_)
Local lRet := .T.
Local aArea
Local lFirstLine
Local lFilial
Local lMSDT
Local lMSAPP   := .F.
Local cMSDT
Local nJ
Local nK
Local cRecno
Local nCampos
Local nLen
#IFDEF TOP
Local cSQL := ""
Local cData := ""
Local nRowCount := 0
Local nSQLSize
Local cType
Local cLine
#ENDIF
Default lForce := .F.
Default lMSAPP_ := .F.

If Len(aTemp) > 1 .And. (lForce .Or. SmCanTemplate(cTable))
	aArea := GetArea()
	ChkFile(cTable)
	lFilial := SmHasFilial(cTable, aTemp)
	lMSDT   := HasCp(cTable, "MSDT")
	If lMSAPP_
		lMSAPP  := HasCp(cTable, "MSAPPI") .And. HasCp(cTable, "MSAPPA")
		lMSAPP  := lMSAPP .And. HasCp(cTable, "MSUSRI") .And. HasCp(cTable, "MSUSRA")
	EndIf
	cMSDT := SmDateTime()
	If SMSQLVersion()[1] == "MSSQL" .And. SMSQLVersion()[2] >= "2012"
		cSQL := "INSERT INTO " + cTable + "(R_E_C_N_O_"
		If lFilial
			cSQL += "," + GetFilial(cTable)
		EndIf
		If lMSDT
			cSQL += "," + _cp(cTable, "MSDT")
		EndIf
		If lMSAPP
			cSQL += "," + _cp(cTable, "MSAPPI")
			cSQL += "," + _cp(cTable, "MSAPPA")
			cSQL += "," + _cp(cTable, "MSUSRI")
			cSQL += "," + _cp(cTable, "MSUSRA")
		EndIf
	
		For nJ := 1 To Len(aTemp[1])
			If _normal(cTable, aTemp[1, nJ])
				//
				cSQL += "," + aTemp[1, nJ]
			EndIf
		Next
		nCampos := Len(aTemp[1])
		cSQL += ")VALUES"
		nJ := 1
		Begin Transaction
			cRecno := _recno(cTable)
			cData := ""
			lFirstLine := .T.
			nRowCount := 0
			While nJ <= Len(aTemp)
				nJ++
				nSQLSize := Len(cData)
				For nJ := nJ To Len(aTemp)
					nRowCount++
					cLine := cSQL + "(" + cRecno + "1"
					If lFilial
						cLine += ",'" + xFilial(cTable) + "'"
					EndIf,
					If lMSDT .Or. lMSAPP
						cLine += "," + SmCtrlValues(cMSDT, lMSDT, lMSAPP)
					EndIf
	
					nLen := Min(Len(aTemp[nJ]), nCampos)
					For nK := 1 To nLen
						If _normal(cTable, aTemp[1, nK])
							//
							cType := TypeSX3(aTemp[1, nK], cTable)
							If cType == "C"
								aTemp[nJ, nK] := Left(RTrim(aTemp[nJ, nK]), TamSX3(aTemp[1, nK])[1])
							EndIf
							If cType $ "CM" .And. FWGetAcento()
								aTemp[nJ, nK] := SmNoAcento(aTemp[nJ, nK])
							EndIf
							If cType == "M"
								cLine += ",CAST(" + Any2BDStr(aTemp[nJ, nK], CHR(13), CHR(10), "'", "''", "true", "false") + " AS VARBINARY(MAX))"
							Else
								cLine += "," + Any2BDStr(aTemp[nJ, nK], CHR(13), CHR(10), "'", "''", "true", "false")
							EndIf
						EndIf
					Next
					cLine += ")"
					If nSQLSize + Len(cLine) + IIF(lFirstLine, 0, 1) > TAMLIMIT .Or. nRowCount > 1000
						Exit
					Endif
					If lFirstLine
						lFirstLine := .F.
					Else
						cData += ";"
						nSQLSize++
					EndIf
					cData += cLine
					nSQLSize += Len(cLine)
				Next
				If !SmSQlRun(cData, cTable)
					DISARMTRANSACTION()
					ConOut("Template não executado para " + ctable)
					lRet := .F.
					Exit
				EndIf
				//Já começa com a última linha
				cData := cLine
				lFirstLine := .F.
				nRowCount := 1
			EndDo
		End Transaction
		TCRefresh(cTable)
	Else
		ConOut("******************** INTERNAL TEMPLATE *************************")
		ConOut("*** Processando template para " + ctable)
		For nK := 2 To Len(aTemp)
			RecLock(cTable, .T.)
			If lFilial
				SmField(GetFilial(cTable), xFilial(cTable))
			EndIf
			If lMSDT
				SmField(_cp(cTable, "MSDT"), cMSDT)
			EndIf
			For nJ := 1 To Len(aTemp[1])
				SmField(aTemp[1, nJ], aTemp[nK, nJ])
			Next
			MSUnlock()
		Next
		ConOut("**************** END INTERNAL TEMPLATE *************************")
	EndIf
	RestArea(aArea)
Else
	lRet := .F.
EndIf
FWFreeobj(aTemp)

Return lRet

/*/{Protheus.doc} SmCanTemplate
Checa se a tabela tem registros para o escopo da filial atual.
O escopo muda de acordo com a centralização da filial ou com o fato dela ter
ou não filial

@author thiago.santos
@since 25/05/2016
@version 1.0
/*/
Function SmCanTemplate(cTable)
Local aArea := GetArea()
Local lRet

ChkFile(cTable)
dbSelectArea(cTable)
dbSetOrder(1)
lRet := !dbSeek(IIF(SmHasFilial(cTable), xFilial(cTable), ""))

RestArea(aArea)

Return lRet

Static Function HasCP(cTable, cField)
Local lRet := !Empty(FieldDic(FPrefix(cTable) + "_" + cField, SD_FSIZE, cTable))

Return lRet

Static Function GetFilial(cTable)

Return FPrefix(cTable) + "_FILIAL"

Static Function _cp(cTable, cField)

Return FPrefix(cTable) + "_" + cField

/*/{Protheus.doc} SmTemplUP
Um controle de UP feito por filial, para ser usado em operações especiais dos sm*template,
que precisem ser executadas apenas uma vez, uma vez por filial ou uma vez por empresa 

@param cTable, character, Tabela base da execução
@param cKey, character, Chave única da execução
@param nType, boolean, Se é único por filial (1, padrão), por empresa (2) ou por ambiente (0)

@author thiago.santos
@since 27/10/2016
@version 1.0
/*/
Function SmTemplUP(cTable, cKey, nType)
Local cRet := cTable + "_" + cKey

Default nType := 1

If nType == 1
	cRet += "_" + xFilial(cTable)
EndIf

If !Empty(SmSysGet(cRet)) //Já executou
	cRet := ""
ElseIf FWBeginCritical(cRet) //Tenta bloquear
	If !Empty(SmSysGet(cRet)) //Durante a tentativa de bloqueio, alguém já pode ter processado a up
		FWEndCritical(cRet) //Tira o bloqueio se alguém já processou
		cRet := ""
	EndIf
EndIf

Return cRet

/*/{Protheus.doc} SmTemplUPSave
Salva o controle de UP de template.

@param cKey, character, retorno de SmTemplUp

@author thiago.santos
@since 27/10/2016
@version 1.0
/*/
Function SmTemplUPSave(cKey)

If !Empty(cKey)
	If Empty(SmSysGet(cKey)) //Já executou
		SmSysSet(cKey, "***")
	EndIf
	FWEndCritical(cKey) //Tira o bloqueio
EndIf

Return

/*/{Protheus.doc} SmPrepTempl
Prepara template, removendo linhas com registros que já existem

@param cKey, character, retorno de SmTemplUp

@author thiago.santos
@since 27/10/2016
@version 1.0
/*/
Function SmPrepTempl(cTable, aTempl, aPesq)
Local nSelect := Select()
Local cWhere := SmSubRegFil(cTable, xFilial(cTable))
Local lAux   := .F.
Local lLin
Local nI, nJ
Local nLen, nLen2

cWhere += " and ("
nLen := Len(aTempl)
For nI := 2 to nLen
	If lAux
		cWhere += " or ("
	Else
		cWhere += "("
		lAux := .T.
	EndIf
	lLin := .F.
	nLen2 := Len(aPesq)
	For nJ := 1 to nLen2
		If lLin
			cWhere += " and "
		Else
			lLin := .T.
		EndIf
		cWhere += aPesq[nJ, 1] + " = " + Any2DbStr(aTempl[nI, aPesq[nJ, 2]])
	Next
	cWhere += ")"
Next nI
cWhere += ")"

SmSqlExec("SELECT * FROM " + cTable + " WHERE " + cWhere, cTable)
While !Eof()
	nPos := aScan(aTempl, {|a| _eq(aPesq, a) })
	If nPos > 0
		aDel(aTempl, nPos)
		nLen--
		aSize(aTempl, nLen)
	EndIf
	dbSkip()
EndDo
DbCloseArea()
DbSelectArea(nSelect)

Return

Static Function _eq(aPesq, aLin)
Local lRet       := .F.
Local nI
Local nLen := Len(aPesq)

For nI := 1 to nLen
	If ValType(aLin[aPesq[nI, 2]]) == "C"
		lRet := SmField(aPesq[nI, 1]) == aLin[aPesq[nI, 2]]
	Else
		lRet := RTrim(SmField(aPesq[nI, 1])) == Rtrim(aLin[aPesq[nI, 2]])
	EndIf
	If !lRet
		//Se um é diferente, já não é igual
		Exit
	EndIf
Next

Return lRet

Static Function _normal(cTable, cField)

Return cField != _cp(cTable, "MSDT") ;
		.And. cField != _cp(cTable, "MSAPPI") ;
		.And. cField != _cp(cTable, "MSAPPA") ;
		.And. cField != _cp(cTable, "MSUSRI") ;
		.And. cField != _cp(cTable, "MSUSRA")

Static Function _recno(cTable)

Return "ISNULL((SELECT MAX(R_E_C_N_O_) FROM " + cTable + "),0)+"