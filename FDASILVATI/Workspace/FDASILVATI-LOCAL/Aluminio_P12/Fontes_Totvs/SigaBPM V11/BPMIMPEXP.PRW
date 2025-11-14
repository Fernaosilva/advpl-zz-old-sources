#INCLUDE "protheus.ch"
#INCLUDE "BPMIMPEXP.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณBPMIMPEXP บAutor  ณMarcello            บFecha ณ 03/01/2008  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRotinas para importacao e exportacao de arquivos.           บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ BPM                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function BPMImpExp()
	Local cLocalGrv := ""
	Local nOper     := 1
	Local oDlg
	Local oPnlOpc
	Local oPnlTipo
	Local oPnlBtn
	Local oBtnEnc
	Local oBtnImp
	Local oBtnExp
	Local oImpExp
	
	oDlg:=TDialog():New(30,02,500,700,STR0001,,,,,,,,,.T.,,,,700,500) 				//"BPM - Importacao/Exportacao"
		oPnlBtn := BPMBarBtn():New(oDlg,"T")
			oBtnEnc := oPnlBtn:AddBtn(STR0002,STR0003,{|| oImpExp:Free(),oDlg:End()}) //"Encerrar"###"Encerra esta operacao."
			oBtnImp := oPnlBtn:AddBtn(STR0004,STR0005,{|| oImpExp:Exportar()}) 		//"Exportar"###"Inicia o processo."
			oBtnExp := oPnlBtn:AddBtn(STR0006,STR0005,{|| oImpExp:Importar()}) 		//"Importar"###"Inicia o processo."
		oImpExp := BPMImEx():New()
			oImpExp:AdicItem(STR0007,"bpm_controles  ","ExpTxtCtrl","ImpTxtCtrl") 		//"Controles             "
			oImpExp:AdicItem(STR0008,"bpm_formularios","ExpTxtForms","ImpTxtForms") 	//"Formularios           "
			oImpExp:AdicItem(STR0009,"bpm_diagramas  ","ExpTxtProcs","ImpTxtProcs") 	//"Diagramas de processos"
			oImpExp:AdicItem(STR0010,"bpm_grupos     ","ExpTxtGrps","ImpTxtGrps") 		//"Grupos de processos   "
			oImpExp:SelecItens(oDlg)
	oDlg:Activate(,,,.T.)
Return()
/*
	Rotinas para exportacao
*/
Function ExpTxtCtrls(oImpExp)
	Local nG         := 0
	Local nPos       := 0
	Local nDel       := 0
	Local cQuery     := ""
	Local aCposNCons := {"IPM_FILIAL","R_E_C_N_O_","D_E_L_E_T_"}
	Local aEstrIPM   := {}

	DbSelectArea("IPM")
	aEstrIPM := DbStruct()
	nLenEstr := Len(aEstrIPM)
	nDel := 0
	For nG := 1 To Len(aCposNCons)
		nPos := Ascan(aEstrIPM,{|cpo| If(cpo <> Nil,AllTrim(cpo[1]) == AllTrim(aCposNCons[nG]),.F.)})
		If nPos > 0
			Adel(aEstrIPM,nPos)
			nDel++
		Endif
	Next
	nLenEstr -= nDel
	Asize(aEstrIPM,nLenEstr)
	cQuery := " where IPM_FILIAL = '" + xFilial("IPM") + "'"
	cQuery += " and D_E_L_E_T_ = ''"
	oImpExp:aAliasRegs := {"IPM"}
	oImpExp:aEstrsRegs := {aClone(aEstrIPM)}
	oImpExp:aQueryRegs := {cQuery}
Return()
/**/
Function ExpTxtProcs(oImpExp)
	Local nG         := 0
	Local nPos       := 0
	Local nDel       := 0
	Local nLenEst    := 0
	Local cQuery     := ""
	Local cProcs     := ""
	Local aCposNCons := {"IP4_FILIAL","IP5_FILIAL","IP8_FILIAL","IP9_FILIAL","IPJ_FILIAL","R_E_C_N_O_","D_E_L_E_T_"}
	Local aEstr      := {}
	Local oAcesProcs

	oImpExp:aAliasRegs := {"IP4","IP5","IP8","IP9","IPJ"}
	/*
		Estruturas
	*/
	oImpExp:aEstrsRegs := {}
	DbSelectArea("IP4")
	aEstr := DbStruct()
	nLenEst := Len(aEstr)
	nDel := 0
	For nG := 1 To Len(aCposNCons)
		nPos := Ascan(aEstr,{|cpo| If(cpo <> Nil,AllTrim(cpo[1]) == AllTrim(aCposNCons[nG]),.F.)})
		If nPos > 0
			Adel(aEstr,nPos)
			nDel++
		Endif
	Next
	Asize(aEstr,nLenEst-nDel)
	Aadd(oImpExp:aEstrsRegs,aEstr)
	/**/
	DbSelectArea("IP5")
	aEstr := DbStruct()
	nLenEst := Len(aEstr)
	nDel := 0
	For nG := 1 To Len(aCposNCons)
		nPos := Ascan(aEstr,{|cpo| If(cpo <> Nil,AllTrim(cpo[1]) == AllTrim(aCposNCons[nG]),.F.)})
		If nPos > 0
			Adel(aEstr,nPos)
			nDel++
		Endif
	Next
	nLenEst -= nDel
	Asize(aEstr,nLenEst)
	Aadd(oImpExp:aEstrsRegs,aClone(aEstr))
	/**/
	DbSelectArea("IP8")
	aEstr := DbStruct()
	nLenEst := Len(aEstr)
	nDel := 0
	For nG := 1 To Len(aCposNCons)
		nPos := Ascan(aEstr,{|cpo| If(cpo <> Nil,AllTrim(cpo[1]) == AllTrim(aCposNCons[nG]),.F.)})
		If nPos > 0
			Adel(aEstr,nPos)
			nDel++
		Endif
	Next
	nLenEst -= nDel
	Asize(aEstr,nLenEst)
	Aadd(oImpExp:aEstrsRegs,aClone(aEstr))
	/**/
	DbSelectArea("IP9")
	aEstr := DbStruct()
	nLenEst := Len(aEstr)
	nDel := 0
	For nG := 1 To Len(aCposNCons)
		nPos := Ascan(aEstr,{|cpo| If(cpo <> Nil,AllTrim(cpo[1]) == AllTrim(aCposNCons[nG]),.F.)})
		If nPos > 0
			Adel(aEstr,nPos)
			nDel++
		Endif
	Next
	nLenEst -= nDel
	Asize(aEstr,nLenEst)
	Aadd(oImpExp:aEstrsRegs,aClone(aEstr))
	/**/
	DbSelectArea("IPJ")
	aEstr := DbStruct()
	nLenEst := Len(aEstr)
	nDel := 0
	For nG := 1 To Len(aCposNCons)
		nPos := Ascan(aEstr,{|cpo| If(cpo <> Nil,AllTrim(cpo[1]) == AllTrim(aCposNCons[nG]),.F.)})
		If nPos > 0
			Adel(aEstr,nPos)
			nDel++
		Endif
	Next
	nLenEst -= nDel
	Asize(aEstr,nLenEst)
	Aadd(oImpExp:aEstrsRegs,aClone(aEstr))
	/*
		Query
	*/
	oAcesProcs := BPMAcesProc():New()
	aEstr := oAcesProcs:RetProcsUsr()
	If Empty(aEstr)
		cProcs := "('')"
	Else
		cProcs := "("
		For nG := 1 To Len(aEstr)
			If nG > 1
				cProcs += ","
			Endif
			cProcs += "'" + aEstr[nG,1] + "'"
		Next
		cProcs += ")"
	Endif
	oImpExp:aQueryRegs := {}
	cQuery := " where IP4_FILIAL = '" + xFilial("IP4") + "'"
	cQuery += " and IP4_PROC in " + cProcs
	cQuery += " and D_E_L_E_T_ = ''"
	Aadd(oImpExp:aQueryRegs,cQuery)
	/**/
	cQuery := " where IP5_FILIAL = '" + xFilial("IP5") + "'"
	cQuery += " and IP5_PROC in " + cProcs
	cQuery += " and D_E_L_E_T_ = ''"
	Aadd(oImpExp:aQueryRegs,cQuery)
	/**/
	cQuery := " where IP8_FILIAL = '" + xFilial("IP8") + "'"
	cQuery += " and IP8_PROC in " + cProcs
	cQuery += " and D_E_L_E_T_ = ''"
	Aadd(oImpExp:aQueryRegs,cQuery)
	/**/
	cQuery := " where IP9_FILIAL = '" + xFilial("IP9") + "'"
	cQuery += " and IP9_PROC in " + cProcs
	cQuery += " and D_E_L_E_T_ = ''"
	Aadd(oImpExp:aQueryRegs,cQuery)
	/**/
	cQuery := " where IPJ_FILIAL = '" + xFilial("IPJ") + "'"
	cQuery += " and IPJ_PRCPAI in " + cProcs
	cQuery += " and D_E_L_E_T_ = ''"
	Aadd(oImpExp:aQueryRegs,cQuery)
Return()
/**/
Function ExpTxtGrps(oImpExp)
	Local nG         := 0
	Local nPos       := 0
	Local nDel       := 0
	Local nLenEst    := 0
	Local cQuery     := ""
	Local aCposNCons := {"IPQ_FILIAL","IPR_FILIAL","R_E_C_N_O_","D_E_L_E_T_"}
	Local aEstr      := {}

	oImpExp:aAliasRegs := {"IPQ","IPR"}
	/*
		Estruturas
	*/
	oImpExp:aEstrsRegs := {}
	DbSelectArea("IPQ")
	aEstr := DbStruct()
	nLenEst := Len(aEstr)
	nDel := 0
	For nG := 1 To Len(aCposNCons)
		nPos := Ascan(aEstr,{|cpo| If(cpo <> Nil,AllTrim(cpo[1]) == AllTrim(aCposNCons[nG]),.F.)})
		If nPos > 0
			Adel(aEstr,nPos)
			nDel++
		Endif
	Next
	Asize(aEstr,nLenEst-nDel)
	Aadd(oImpExp:aEstrsRegs,aClone(aEstr))
	/**/
	DbSelectArea("IPR")
	aEstr := DbStruct()
	nLenEst := Len(aEstr)
	nDel := 0
	For nG := 1 To Len(aCposNCons)
		nPos := Ascan(aEstr,{|cpo| If(cpo <> Nil,AllTrim(cpo[1]) == AllTrim(aCposNCons[nG]),.F.)})
		If nPos > 0
			Adel(aEstr,nPos)
			nDel++
		Endif
	Next
	nLenEst -= nDel
	Asize(aEstr,nLenEst)
	Aadd(oImpExp:aEstrsRegs,aClone(aEstr))
	/*
		Query
	*/
	oImpExp:aQueryRegs := {}
	cQuery := " where IPQ_FILIAL = '" + xFilial("IPQ") + "'"
	cQuery += " and D_E_L_E_T_ = ''"
	Aadd(oImpExp:aQueryRegs,cQuery)
	/**/
	cQuery := " where IPR_FILIAL = '" + xFilial("IPR") + "'"
	cQuery += " and D_E_L_E_T_ = ''"
	Aadd(oImpExp:aQueryRegs,cQuery)
Return()
/**/
Function ExpTxtForms(oImpExp)
	Local nG         := 0
	Local nPos       := 0
	Local nDel       := 0
	Local nLenEst    := 0
	Local cQuery     := ""
	Local cForms     := ""
	Local aCposNCons := {"IPB_FILIAL","IPC_FILIAL","IPD_FILIAL","IPE_FILIAL","R_E_C_N_O_","D_E_L_E_T_"}
	Local aEstr      := {}
	Local oAcesForm

	oImpExp:aAliasRegs := {"IPB","IPC","IPD","IPE"}
	/*
		Estruturas
	*/
	oImpExp:aEstrsRegs := {}
	DbSelectArea("IPB")
	aEstr := DbStruct()
	nLenEst := Len(aEstr)
	nDel := 0
	For nG := 1 To Len(aCposNCons)
		nPos := Ascan(aEstr,{|cpo| If(cpo <> Nil,AllTrim(cpo[1]) == AllTrim(aCposNCons[nG]),.F.)})
		If nPos > 0
			Adel(aEstr,nPos)
			nDel++
		Endif
	Next
	Asize(aEstr,nLenEst-nDel)
	Aadd(oImpExp:aEstrsRegs,aClone(aEstr))
	/**/
	DbSelectArea("IPC")
	aEstr := DbStruct()
	nLenEst := Len(aEstr)
	nDel := 0
	For nG := 1 To Len(aCposNCons)
		nPos := Ascan(aEstr,{|cpo| If(cpo <> Nil,AllTrim(cpo[1]) == AllTrim(aCposNCons[nG]),.F.)})
		If nPos > 0
			Adel(aEstr,nPos)
			nDel++
		Endif
	Next
	nLenEst -= nDel
	Asize(aEstr,nLenEst)
	Aadd(oImpExp:aEstrsRegs,aClone(aEstr))
	/**/
	DbSelectArea("IPD")
	aEstr := DbStruct()
	nLenEst := Len(aEstr)
	nDel := 0
	For nG := 1 To Len(aCposNCons)
		nPos := Ascan(aEstr,{|cpo| If(cpo <> Nil,AllTrim(cpo[1]) == AllTrim(aCposNCons[nG]),.F.)})
		If nPos > 0
			Adel(aEstr,nPos)
			nDel++
		Endif
	Next
	nLenEst -= nDel
	Asize(aEstr,nLenEst)
	Aadd(oImpExp:aEstrsRegs,aClone(aEstr))
	/**/
	DbSelectArea("IPE")
	aEstr := DbStruct()
	nLenEst := Len(aEstr)
	nDel := 0
	For nG := 1 To Len(aCposNCons)
		nPos := Ascan(aEstr,{|cpo| If(cpo <> Nil,AllTrim(cpo[1]) == AllTrim(aCposNCons[nG]),.F.)})
		If nPos > 0
			Adel(aEstr,nPos)
			nDel++
		Endif
	Next
	nLenEst -= nDel
	Asize(aEstr,nLenEst)
	Aadd(oImpExp:aEstrsRegs,aClone(aEstr))
	/*
		Query
	*/
	oAcesForm := BPMAcesForm():New()
	aEstr := oAcesForm:RetFormsUsr()
	If Empty(aEstr)
		cForms := "('')"
	Else
		cForms := "("
		For nG := 1 To Len(aEstr)
			If nG > 1
				cForms += ","
			Endif
			cForms += "'" + aEstr[nG] + "'"
		Next
		cForms += ")"
	Endif
	oImpExp:aQueryRegs := {}
	cQuery := " where IPB_FILIAL = '" + xFilial("IPB") + "'"
	cQuery += " and IPB_CODIGO in " + cForms
	cQuery += " and D_E_L_E_T_ = ''"
	Aadd(oImpExp:aQueryRegs,cQuery)
	/**/
	cQuery := " where IPC_FILIAL = '" + xFilial("IPC") + "'"
	cQuery += " and IPC_CODIGO in " + cForms
	cQuery += " and D_E_L_E_T_ = ''"
	Aadd(oImpExp:aQueryRegs,cQuery)
	/**/
	cQuery := " where IPD_FILIAL = '" + xFilial("IPD") + "'"
	cQuery += " and IPD_CODIGO in " + cForms
	cQuery += " and D_E_L_E_T_ = ''"
	Aadd(oImpExp:aQueryRegs,cQuery)
	/**/
	cQuery := " where IPE_FILIAL = '" + xFilial("IPE") + "'"
	cQuery += " and IPE_CODIGO in " + cForms
	cQuery += " and D_E_L_E_T_ = ''"
	Aadd(oImpExp:aQueryRegs,cQuery)
Return()
/*
	Rotinas para importacao
*/
Function ImpTxtCtrls(oImpExp)
	Local lRet   := .T.
	Local nPosID := 0
	
	nPosID := Ascan(oImpExp:aCposReg,{|cpo| Upper(AllTrim(cpo[1])) == "IPM_ID"})
	If nPosID > 0
		If (IPM->(DbSeek(xFilial("IPM") + oImpExp:aCposReg[nPosID,2])))
			oImpExp:cMsgOper += "        *** " + oImpExp:aCposReg[nPosID,2] + " " + STR0011 + " ***" + CRLF //ja existe na base
			lRet := .F.
		Else
			lRet := .T.
		Endif
	Endif
	If lRet
		Aadd(oImpExp:aCposReg,{oImpExp:cAliasReg + "_FILIAL",xFilial(oImpExp:cAliasReg)})
	Endif
Return(lRet)
/**/
Function ImpTxtProcs(oImpExp)
	Local lRet     := .T.
	Local nPosProc := 0
	Local nPosVer  := 0
	Local cCpo     := ""
	
	If oImpExp:cAliasReg == "IP4"
		nPosProc := Ascan(oImpExp:aCposReg,{|cpo| Upper(AllTrim(cpo[1])) == "IP4_PROC"})
		nPosVer  := Ascan(oImpExp:aCposReg,{|cpo| Upper(AllTrim(cpo[1])) == "IP4_VRPROC"})
		If (IP4->(DbSeek(xFilial("IP4") + oImpExp:aCposReg[nPosProc,2] + oImpExp:aCposReg[nPosVer,2])))
			oImpExp:cMsgOper += "        *** " + oImpExp:aCposReg[nPosProc,2] + " / " + oImpExp:aCposReg[nPosVer,2] + " " + STR0011 + " ***" + CRLF
			If Empty(oImpExp:xCargo)
				oImpExp:xCargo := + oImpExp:aCposReg[nPosProc,2] + oImpExp:aCposReg[nPosVer,2] + "|"
			Else
				oImpExp:xCargo += oImpExp:aCposReg[nPosProc,2] + oImpExp:aCposReg[nPosVer,2] + "|"
			Endif
			lRet := .F.
		Else
			lRet := .T.
			Aadd(oImpExp:aCposReg,{oImpExp:cAliasReg + "_FILIAL",xFilial(oImpExp:cAliasReg)})
		Endif
	Else
		cCpo := oImpExp:cAliasReg + "_PROC" + "|" + oImpExp:cAliasReg + "_PRCPAI"
		nPosProc := Ascan(oImpExp:aCposReg,{|cpo| Upper(AllTrim(cpo[1])) $ cCpo})
		cCpo := oImpExp:cAliasReg + "_PROC" + "|" + oImpExp:cAliasReg + "_VERPAI"
		nPosVer  := Ascan(oImpExp:aCposReg,{|cpo| Upper(AllTrim(cpo[1])) $ cCpo})
		If !(lRet := Empty(oImpExp:xCargo))
			lRet := !((oImpExp:aCposReg[nPosProc,2] + oImpExp:aCposReg[nPosVer,2]) $ oImpExp:xCargo)
		Endif
		If lRet
			Aadd(oImpExp:aCposReg,{oImpExp:cAliasReg + "_FILIAL",xFilial(oImpExp:cAliasReg)})
		Endif
	Endif
Return(lRet)
/**/
Function ImpTxtGrps(oImpExp)
	Local lRet    := .T.
	Local nPosGrp := 0
	
	If oImpExp:cAliasReg == "IPQ"
		nPosGrp := Ascan(oImpExp:aCposReg,{|cpo| Upper(AllTrim(cpo[1])) == "IPQ_GRUPO"})
		If (IPQ->(DbSeek(xFilial("IPQ") + oImpExp:aCposReg[nPosGrp,2])))
			oImpExp:cMsgOper += "        *** " + oImpExp:aCposReg[nPosGrp,2] + " " + STR0011 + " ***" + CRLF
			If Empty(oImpExp:xCargo)
				oImpExp:xCargo := oImpExp:aCposReg[nPosGrp,2] + "|"
			Else
				oImpExp:xCargo += oImpExp:aCposReg[nPosGrp,2] + "|"
			Endif
			lRet := .F.
		Else
			lRet := .T.
			Aadd(oImpExp:aCposReg,{oImpExp:cAliasReg + "_FILIAL",xFilial(oImpExp:cAliasReg)})
		Endif
	Else
		nPosGrp := Ascan(oImpExp:aCposReg,{|cpo| Upper(AllTrim(cpo[1])) == "IPR_GRUPO"})
		If !(lRet := Empty(oImpExp:xCargo))
			lRet := !(oImpExp:aCposReg[nPosGrp,2] $ oImpExp:xCargo)
		Endif
		If lRet
			Aadd(oImpExp:aCposReg,{oImpExp:cAliasReg + "_FILIAL",xFilial(oImpExp:cAliasReg)})	
		Endif
	Endif
Return(lRet)
/**/
Function ImpTxtForms(oImpExp)
	Local lRet    := .T.
	Local nPosCod := 0
	
	If oImpExp:cAliasReg == "IPB"
		nPosCod := Ascan(oImpExp:aCposReg,{|cpo| Upper(AllTrim(cpo[1])) == "IPB_CODIGO"})
		If (IPB->(DbSeek(xFilial("IPB") + oImpExp:aCposReg[nPosCod,2])))
			oImpExp:cMsgOper += "        *** " + oImpExp:aCposReg[nPosCod,2] + " " + STR0011 + " ***" + CRLF
			If Empty(oImpExp:xCargo)
				oImpExp:xCargo := oImpExp:aCposReg[nPosCod,2] + "|"
			Else
				oImpExp:xCargo += oImpExp:aCposReg[nPosCod,2] + "|"
			Endif
			lRet := .F.
		Else
			lRet := .T.
			Aadd(oImpExp:aCposReg,{oImpExp:cAliasReg + "_FILIAL",xFilial(oImpExp:cAliasReg)})
		Endif
	Else
		nPosCod := Ascan(oImpExp:aCposReg,{|cpo| Upper(AllTrim(cpo[1])) == oImpExp:cAliasReg + "_CODIGO"})
		If !(lRet := Empty(oImpExp:xCargo))
			lRet := !(oImpExp:aCposReg[nPosCod,2] $ oImpExp:xCargo)
		Endif
		If lRet
			Aadd(oImpExp:aCposReg,{oImpExp:cAliasReg + "_FILIAL",xFilial(oImpExp:cAliasReg)})
		Endif
	Endif
Return(lRet)