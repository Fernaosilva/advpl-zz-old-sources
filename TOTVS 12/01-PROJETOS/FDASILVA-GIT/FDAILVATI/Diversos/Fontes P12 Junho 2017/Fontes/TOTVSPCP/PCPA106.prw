#INCLUDE "PROTHEUS.CH"
#INCLUDE "PCPA106.CH"
#INCLUDE "FWCOMMAND.CH"
#DEFINE PULALINHA CHR(13)+CHR(10)
//------------------------------------------------------------
Function PCPA106()
	Local oBrowse
	Local lError := .F.
	Local aCampos := {}
	Private aCoors     := FWGetDialogSize( oMainWnd )
	Private aTempDisp  := { }
	Private aTempSelec := { }
	Private oBrwAtrSel, oBrowseTmp, oBrwAtrDis, oBrwTmpSel, oSayEsq, oSayDir
	Private lGestEmp := fIsCorpManage()
	Private aSM0Emp := PCPA106GEM(@lError,.F.)

	If lError
		Return Nil
	EndIf

	oBrowse := FWMBrowse():New()
	oBrowse:SetAlias('SOO')
	oBrowse:SetMenuDef( 'PCPA106' )
	oBrowse:SetDescription( STR0001 )//"Cadastro de Empresas"
	oBrowse:SetOnlyFields(PCP106CMPS())	
	oBrowse:Activate()
Return Nil

//------------------------------------------------------------
Static Function MenuDef()
	Private aRotina := {}

	aAdd( aRotina, { STR0002, 'PCPA106CTL(2)'  , 0, 2, 0, Nil } ) //'Visualizar'
	aAdd( aRotina, { STR0003, 'PCPA106CTL(3)'  , 0, 3, 0, Nil } ) //'Incluir'
	aAdd( aRotina, { STR0004, 'PCPA106CTL(4)'  , 0, 4, 0, Nil } ) //'Alterar'
	aAdd( aRotina, { STR0005, 'PCPA106CTL(5)'  , 0, 5, 0, Nil } ) //'Excluir'
	aAdd( aRotina, { STR0006, 'VIEWDEF.PCPA106', 0, 8, 0, Nil } ) //'Imprimir'
	If fIsCorpManage()
		aAdd( aRotina, { STR0059, 'PCPA106TES(2)', 0, 2, 0, Nil } ) //'TES'
	EndIf
	aAdd( aRotina, { STR0067, 'PCP106DMRP()', 0, 2, 0, Nil } ) //'Limpar tabelas MRP' 

Return aRotina
//---------------------------------------------------------------------------------------------
Static Function ModelDef()
	Local oStruSOO := FWFormStruct( 1, 'SOO')
	Local oModel

	oModel := MPFormModel():New('PCPA106')
	oModel:AddFields( 'SOOMASTER', /*cOwner*/, oStruSOO )
	oModel:SetPrimaryKey({"OO_CDEPCZ", "OO_EMPRCZ", "OO_ UNIDCZ", "OO_CDESCZ"})

Return oModel
//------------------------------------------------------------
//Formulário Principal da PCPA106
//------------------------------------------------------------
Function PCPA106CTL(nOp)
	Local nWidth    := 0
	Local nHeight   := 0
	Local nLinIni   := 0
	Local nColIni   := 0
	Local nI        := 0
	Local aTam      := {}
	Local aCampos   := {}
	Local aButtons  := {}
	Local nRecNo    := 0
	Local oPnlMst, oPnlDetE, oPnlDetC, oPnlDetD
	Local nOpca

	Private oBRVerd   := LoadBitmap(GetResources(),'BR_VERDE')
	Private oBRVerm   := LoadBitmap(GetResources(),'BR_VERMELHO')
	Private nOpcao := nOp
	Private oEnch
	Private oBtn
	Private cFilePai := ""

	nLinIni := 0
	nColIni := 5
	nHeight := aCoors[3]
	nWidth  := aCoors[4]

	DEFINE MSDIALOG oDlg FROM nLinIni, 0 TO nHeight, nWidth TITLE STR0001 PIXEL//Dialog de alocação

	nWidth  := nWidth*0.50

	//Cria o painel superior (campos mestre)
	oPnlMst := tPanel():Create(oDlg, nLinIni, nColIni,,,,,,/*CLR_RED*/,nWidth,/*nHeight*/)
	oPnlMst:Align := CONTROL_ALIGN_ALLCLIENT

	If nOp == 3
		nRecNo := Nil
	Else
		nRecNo := SOO->(RecNo())
	EndIf

	nCalcHeight := Round((nHeight*0.1)/2, 0)
	nCalcWidth  := Round(nWidth * 0.15, 0)

	aAdd(aTam, nLinIni)
	aAdd(aTam, nColIni)
	aAdd(aTam, nCalcWidth)
	aAdd(aTam, nCalcHeight)

	aCampos := PCP106CMPS()

	//Joga os campos da tabela pra memória
	If nOp == 3
		RegtoMemory("SOO",.T.)
		//Cria o enchoice dos campos superiores.
		oEnch := MsMGet():New("SOO",nRecNo,nOp,,,,aCampos,aTam,,,,,,oPnlMst,,,.F.)
		oEnch:oBox:Align := CONTROL_ALIGN_TOP

		//@ 12,23 BUTTON oBtn PROMPT "?"  SIZE 10,11 ACTION {||lReturn := DialogEmp(),If(lReturn[1],If(lReturn[2],Nil,DlgAlert(STR0042)),DlgAlert(STR0007))} OF oPnlMst PIXEL //"Empresa já cadastrada como empresa centralizada" - "Já existe um registro com essa empresa/filial."
	Else
		RegtoMemory("SOO",.F.)
		//Cria o enchoice dos campos superiores.
		oEnch := MsMGet():New("SOO",nRecNo,nOp,,,,aCampos,aTam,,,,,,oPnlMst,,,.F.)
		oEnch:oBox:Align := CONTROL_ALIGN_TOP
		oEnch:Disable()
	EndIf

	carregaDado()

	nCalcLinIni := nCalcWidth + 5
	nCalcHeight := Round(nHeight * 0.45, 0)
	nCalcWidth  := Round(nWidth * 0.43, 0)
	nCalcColIni := nColIni

	//cria o grupo de campos para os templates disponíveis
	oGroupD := TGroup():New(nCalcLinIni, nCalcColIni, nCalcHeight, nCalcWidth, STR0008, oPnlMst,,,.T.)//"Empresas Disponíveis"

	nCalcWidth  := Round(nWidth * 0.40, 0)
	nCalcHeight := Round(nHeight * 0.27, 0)
	nCalcColIni := nCalcColIni + 5
	nCalcLinIni := nCalcLinIni + 10

	//cria o painel para os templates disponíveis
	oPnlDetE := tPanel():Create(oPnlMst, nCalcLinIni, nCalcColIni,,,,,,/*CLR_BLUE*/, nCalcWidth, nCalcHeight)

	//cria as grids do template disponível
	nCalcHeight := Round(nHeight * 0.28, 0)
	criaGridD(oPnlDetE, nCalcLinIni, nCalcColIni, nCalcWidth, nCalcHeight)

	//cria o painel para os botões de controle.
	nCalcColIni := nCalcColIni+nCalcWidth + 15
	nCalcWidth  := Round(nWidth  * 0.10, 0)
	nCalcHeight := Round(nHeight * 0.15, 0)
	If(nCalcHeight < 160, nCalcHeight := 160, Nil)
	oPnlDetC := tPanel():Create(oPnlMst, nCalcLinIni, nCalcColIni,,,,,,/*CLR_YELLOW*/, nCalcWidth, nCalcHeight)

	//cria os botões de controle
	criaBotoes(oPnlDetC)

	nCalcLinIni := aTam[3] + 5 //nCalcWidth + 5
	nCalcColIni := nCalcColIni+nCalcWidth + 5
	nCalcHeight := Round(nHeight * 0.45, 0)
	nCalcWidth  := Round(nWidth  * retVersion(0.98, 0.98, 0.98), 0)

	//cria o grupo de campos para os templates selecionados
	oGroupS := TGroup():New(nCalcLinIni, nCalcColIni, nCalcHeight, nCalcWidth, STR0009,oPnlMst,,,.T.)

	nCalcWidth  := Round(nWidth  * 0.40, 0)
	nCalcHeight := Round(nHeight * 0.27, 0)
	nCalcColIni := nCalcColIni + 5
	nCalcLinIni := nCalcLinIni + 10

	oPnlDetD := tPanel():Create(oPnlMst, nCalcLinIni, nCalcColIni,,,,,, /*CLR_BLUE*/, nCalcWidth, nCalcHeight)

	//cria as grids dos templates selecioados
	nCalcHeight := Round(nHeight * 0.28, 0)
	criaGridS(oPnlDetD,nCalcLinIni,nCalcColIni,nCalcWidth,nCalcHeight)

	bConfClk := {|| nOpca := 1, If(PCPA106CFR(oDlg, nOp),oDlg:End(),Nil)}
	bCancClk := {|| nOpca := 2,oDlg:End()}

	If lGestEmp
		aAdd(aButtons,{'PROJETPMS',{|| PCPA106TES(nOpcao)},STR0059}) // TES
	EndIf

	ACTIVATE MSDIALOG oDlg On Init EnchoiceBar(oDlg,bConfClk,bCancClk,,aButtons) CENTERED

Return .T.
//---------------------------------------------------------------------------------------------
//Corrige o valor pelo tamanho do field
//---------------------------------------------------------------------------------------------
Static Function CorValFld(cValue,cField)
Return AllTrim(cValue) + Space(TamSX3(cField)[1] - Len(AllTrim(cValue)))
//---------------------------------------------------------------------------------------------
//Preenche os grids conforme o cadastro
//---------------------------------------------------------------------------------------------
Static Function carregaDado()
	Local nI, nX
	Local aInfFilial := {}
	Local cLayout    := ""
	Local nTamEmp    := 0
	Local nTamUnid   := 0
	Local nTamFil    := 0
	
	aTempDisp := {}

	If lGestEmp
		For nI := 1 To Len(aSM0Emp)
			aInfFilial := FwArrFilAtu(aSM0Emp[nI,2],aSM0Emp[nI,3])
			If Len(aInfFilial) > 0
				aAdd(aTempDisp,{aSM0Emp[nI,1],aSM0Emp[nI,2],aInfFilial[SM0_DESCGRP],;
									 aInfFilial[SM0_EMPRESA],aInfFilial[SM0_DESCEMP],;
									 aInfFilial[SM0_UNIDNEG],aInfFilial[SM0_DESCUN],;
									 aInfFilial[SM0_FILIAL],aInfFilial[SM0_NOMRED]})
			EndIf
		Next nI
	Else
		aTempDisp := aClone(aSM0Emp)
	EndIf
	If lGestEmp
		aTempSelec  := {{'','','','','','','','','',0}}
	Else
		aTempSelec  := {{'','','','','',0}}
	EndIf

	For nI := 1 To Len(aTempDisp)
		If lGestEmp
			If AllTrim(aTempDisp[nI][2])+AllTrim(aTempDisp[nI][4])+AllTrim(aTempDisp[nI,6])+AllTrim(aTempDisp[nI,8]) == AllTrim(M->OO_CDEPCZ)+AllTrim(M->OO_EMPRCZ)+AllTrim(M->OO_UNIDCZ)+AllTrim(M->OO_CDESCZ)
				cFilePai := aTempDisp[nI][1]
			EndIf
		Else
			If AllTrim(aTempDisp[nI][2])+AllTrim(aTempDisp[nI][3]) == AllTrim(M->OO_CDEPCZ)+AllTrim(M->OO_CDESCZ)
				cFilePai := aTempDisp[nI][1]
			EndIf
		EndIf
	Next

	dbSelectArea("SOP")
	If lGestEmp
		SOP->(dbSetOrder(3))
		If SOP->(dbSeek(xFilial("SOP")+CorValFld(M->OO_CDEPCZ,"OP_CDEPCZ")+CorValFld(M->OO_EMPRCZ,"OP_EMPRCZ")+CorValFld(M->OO_UNIDCZ,"OP_UNIDCZ")+CorValFld(M->OO_CDESCZ,"OP_CDESCZ")))
		    aDel(aTempSelec,1)
		    aSize(aTempSelec, Len(aTempSelec)-1)
		EndIf

		While !SOP->(Eof()) .And. AllTrim(SOP->OP_FILIAL)+AllTrim(SOP->OP_CDEPCZ)+AllTrim(SOP->OP_EMPRCZ)+AllTrim(SOP->OP_UNIDCZ)+AllTrim(SOP->OP_CDESCZ) == ;
										  AllTrim(xFilial("SOP"))+AllTrim(M->OO_CDEPCZ)+AllTrim(M->OO_EMPRCZ)+AllTrim(M->OO_UNIDCZ)+AllTrim(M->OO_CDESCZ)

			 cLayout := FWSM0Layout(SOP->OP_CDEPGR)
         
         nTamEmp  := 0
         nTamUnid := 0
         nTamFil  := 0
			 For nX := 1 To Len(cLayout)
			    If SubStr(cLayout,nX,1) == "E"
			       nTamEmp++
			    ElseIf SubStr(cLayout,nX,1) == "U"
			       nTamUnid++
			    ElseIf SubStr(cLayout,nX,1) == "F"
			       nTamFil++
			    EndIf
			 Next nX
			 
		    aInfFilial := FwArrFilAtu(SOP->OP_CDEPGR, PadR(SOP->OP_EMPRGR,nTamEmp) + PadR(SOP->OP_UNIDGR,nTamUnid) + PadR(SOP->OP_CDESGR,nTamFil) )
		    
		    If Len(aInfFilial) > 0 
			    aAdd(aTempSelec,{'',SOP->OP_CDEPGR, aInfFilial[SM0_DESCGRP], ;
			    	               aInfFilial[SM0_EMPRESA],aInfFilial[SM0_DESCEMP],;
					               aInfFilial[SM0_UNIDNEG],aInfFilial[SM0_DESCUN],;
					               aInfFilial[SM0_FILIAL],aInfFilial[SM0_NOMRED],SOP->OP_NRPYGR})
			    nI := 1
			    While nI <= Len(aTempDisp)
					If AllTrim(aTempDisp[nI][2]) == AllTrim(SOP->OP_CDEPGR) .And. AllTrim(aTempDisp[nI][4]) == AllTrim(SOP->OP_EMPRGR) .And. ;
					   AllTrim(aTempDisp[nI][6]) == AllTrim(SOP->OP_UNIDGR) .And. AllTrim(aTempDisp[nI][8]) == AllTrim(SOP->OP_CDESGR)
					    nX := Len(aTempSelec)
					    aTempSelec[nX][1] := aTempDisp[nI][1]
					    aDel(aTempDisp,nI)
					    aSize(aTempDisp, Len(aTempDisp)-1)
					    Exit
					EndIf
					nI++
			    End
		    EndIf

		    SOP->(dbSkip())
		End
	Else
		SOP->(dbSetOrder(1))
		If SOP->(dbSeek(xFilial("SOP")+CorValFld(M->OO_CDEPCZ,"OP_CDEPCZ")+CorValFld(M->OO_CDESCZ,"OP_CDESCZ")))
		    aDel(aTempSelec,1)
		    aSize(aTempSelec, Len(aTempSelec)-1)
		EndIf

		While !SOP->(Eof()) .And. AllTrim(SOP->OP_FILIAL)+AllTrim(SOP->OP_CDEPCZ)+AllTrim(SOP->OP_CDESCZ) == AllTrim(xFilial("SOP"))+AllTrim(M->OO_CDEPCZ)+AllTrim(M->OO_CDESCZ)

		    aAdd(aTempSelec,{'',SOP->OP_CDEPGR,SOP->OP_CDESGR,'','',SOP->OP_NRPYGR})
		    nI := 1
		    While nI <= Len(aTempDisp)
				If AllTrim(aTempDisp[nI][2]) == AllTrim(SOP->OP_CDEPGR) .And. AllTrim(aTempDisp[nI][3]) == AllTrim(SOP->OP_CDESGR)
				    nX := Len(aTempSelec)
				    aTempSelec[nX][1] := aTempDisp[nI][1]
				    aTempSelec[nX][4] := aTempDisp[nI][4]
				    aTempSelec[nX][5] := aTempDisp[nI][5]
				    aDel(aTempDisp,nI)
				    aSize(aTempDisp, Len(aTempDisp)-1)
				    Exit
				EndIf
				nI++
		    End

		    SOP->(dbSkip())
		End
	EndIf

	If lGestEmp
		aSort(aTempSelec, , , { | x,y | x[10] < y[10] } )
	Else
		aSort(aTempSelec, , , { | x,y | x[6] < y[6] } )
	EndIf

	If Len(aTempDisp) == 0
	    If lGestEmp
	    	aTempDisp := {{'','','','','','','','',''}}
	    Else
	    	aTempDisp := {{'','','','',''}}
	    EndIf
	EndIf
Return Nil
//---------------------------------------------------------------------------------------------
//Validação do formulário principal
//---------------------------------------------------------------------------------------------
Function PCPA106CFR(oDlg, nOp)
	Local nI
	Local nX := 0
	Local aEmp		 := aClone(aSM0Emp)
	Local cGrupBkp   := ""
	Local lDifGrup   := .F.
	Local lAchou	 := .F.
	Local cLayout    := ""

	dbSelectArea("SOP")

	For nI := 1 To oBrwTmpSel:nLen
	    If lGestEmp
		    If !lDifGrup .And. (AllTrim(cGrupBkp) != AllTrim(aTempSelec[nI][2]) .Or. AllTrim(aTempSelec[nI][2]) != AllTrim(M->OO_CDEPCZ) )
		    	If nI == 1 .And. AllTrim(aTempSelec[nI][2]) == AllTrim(M->OO_CDEPCZ)
		    		cGrupBkp := aTempSelec[nI][2]
		    	Else
		    		lDifGrup := .T.
		    	EndIf
		    EndIf
		    If AllTrim(M->OO_CDEPCZ) == AllTrim(aTempSelec[nI][2]) .And. AllTrim(M->OO_EMPRCZ) == AllTrim(aTempSelec[nI][4]) .And.;
		       AllTrim(M->OO_UNIDCZ) == AllTrim(aTempSelec[nI][6]) .And. AllTrim(M->OO_CDESCZ) == AllTrim(aTempSelec[nI][8])
		        DlgAlert(STR0030)//"Não é permitido informar como empresa centralizada o mesmo conteúdo da empresa centralizadora."
		        Return .F.
		    EndIf

		    SOP->(dbSetOrder(4))

		    If SOP->(dbSeek(xFilial("SOP")+CorValFld(aTempSelec[nI][2],"OP_CDEPGR")+CorValFld(aTempSelec[nI][4],"OP_EMPRGR")+CorValFld(aTempSelec[nI][6],"OP_UNIDGR")+CorValFld(aTempSelec[nI][8],"OP_CDESGR")))
		        If AllTrim(M->OO_CDEPCZ)+AllTrim(M->OO_EMPRCZ)+AllTrim(M->OO_UNIDCZ)+AllTrim(M->OO_CDESCZ) != ;
		           AllTrim(SOP->OP_CDEPCZ)+AllTrim(SOP->OP_EMPRCZ)+AllTrim(SOP->OP_UNIDCZ)+AllTrim(SOP->OP_CDESCZ)
		            DlgAlert(STR0031 + " " + AllTrim(aTempSelec[nI][3]) + " " + STR0032 + " " + AllTrim(aTempSelec[nI][9]) + " " + STR0033)//"A empresa" x "filial" y "já está contida por outra empresa."
		            Return .F.
		        EndIf
		    EndIf

		    SOP->(dbSetOrder(3))
		    If SOP->(dbSeek(xFilial("SOP")+CorValFld(aTempSelec[nI][2],"OP_CDEPCZ")+CorValFld(aTempSelec[nI][4],"OP_EMPRCZ")+CorValFld(aTempSelec[nI][6],"OP_UNIDCZ")+CorValFld(aTempSelec[nI][8],"OP_CDESCZ")))
		        DlgAlert(STR0031+" "+AllTrim(aTempSelec[nI][3])+" "+STR0032+" " + AllTrim(aTempSelec[nI][9]) + " " + STR0034)//"A empresa" x "filial" y "esta cadastrada como empresa centralizadora."
		        Return .F.
		    EndIf
		Else
			If AllTrim(M->OO_CDEPCZ) == AllTrim(aTempSelec[nI][2]) .And. AllTrim(M->OO_CDESCZ) == AllTrim(aTempSelec[nI][3])
		        DlgAlert(STR0030)//"Não é permitido informar como empresa centralizada o mesmo conteúdo da empresa centralizadora."
		        Return .F.
		    EndIf

		    SOP->(dbSetOrder(2))

		    If SOP->(dbSeek(xFilial("SOP")+CorValFld(aTempSelec[nI][2],"OP_CDEPGR")+CorValFld(aTempSelec[nI][3],"OP_CDESGR")))
		        If AllTrim(M->OO_CDEPCZ)+AllTrim(M->OO_CDESCZ) != AllTrim(SOP->OP_CDEPCZ)+AllTrim(SOP->OP_CDESCZ)
		            DlgAlert(STR0031 + " " + AllTrim(aTempSelec[nI][4]) + " " + STR0032 + " " + AllTrim(aTempSelec[nI][5]) + " " + STR0033)//"A empresa" x "filial" y "já está contida por outra empresa."
		            Return .F.
		        EndIf
		    EndIf

		    SOP->(dbSetOrder(1))

		    If SOP->(dbSeek(xFilial("SOP")+CorValFld(aTempSelec[nI][2],"OP_CDEPCZ")+CorValFld(aTempSelec[nI][3],"OP_CDESCZ")))
		        DlgAlert(STR0031+" "+AllTrim(aTempSelec[nI][4])+" "+STR0032+" " + AllTrim(aTempSelec[nI][5]) + " " + STR0034)//"A empresa" x "filial" y "esta cadastrada como empresa centralizadora."
		        Return .F.
		    EndIf
		EndIf
	Next

	For nI := 1 To Len(aEmp)
	    If lGestEmp
		    cLayout  := FWSM0Layout(M->OO_CDEPCZ)
         nTamEmp  := 0
         nTamUnid := 0
         nTamFil  := 0
		    For nX := 1 To Len(cLayout)
		       If SubStr(cLayout,nX,1) == "E"
		          nTamEmp++
		       ElseIf SubStr(cLayout,nX,1) == "U"
		          nTamUnid++
		       ElseIf SubStr(cLayout,nX,1) == "F"
		          nTamFil++
		       EndIf
		    Next nX
		    
		    
		    If AllTrim(aEmp[nI][2])+PadR(aEmp[nI][3],nTamEmp+nTamUnid+nTamFil) == ;
		       AllTrim(M->OO_CDEPCZ)+PadR(M->OO_EMPRCZ,nTamEmp)+PadR(M->OO_UNIDCZ,nTamUnid)+PadR(M->OO_CDESCZ,nTamFil)
		        lAchou := .T.
		        Exit
		    EndIf
		Else
			If AllTrim(aEmp[nI][2]) == AllTrim(M->OO_CDEPCZ) .And. AllTrim(aEmp[nI][3]) == AllTrim(M->OO_CDESCZ)
		        lAchou := .T.
		        Exit
		    EndIf
		EndIf
	Next

	If !lAchou
	    DlgAlert(STR0010)//'Código informado não corresponde a nenhuma empresa'
	    Return .F.
	EndIf

	If nOp == 2
	    Return .T.
	EndIf

	If lGestEmp
		If Empty(M->OO_CDEPCZ)
			DlgAlert(STR0011)//'Informe os campos obrigatórios'
	    	Return .F.
		EndIf
		cLayout := FWSM0Layout(M->OO_CDEPCZ)
		If AT("U",cLayout) > 0 .And. Empty(M->OO_UNIDCZ)
			DlgAlert(STR0011)//'Informe os campos obrigatórios'
	    	Return .F.
		EndIf
		If AT("E",cLayout) > 0 .And. Empty(M->OO_EMPRCZ)
			DlgAlert(STR0011)//'Informe os campos obrigatórios'
	    	Return .F.
		EndIf
		If AT("F",cLayout) > 0 .And. Empty(M->OO_CDESCZ)
			DlgAlert(STR0011)//'Informe os campos obrigatórios'
	    	Return .F.
		EndIf
	Else
		If Empty(M->OO_CDEPCZ) .Or. Empty(M->OO_CDESCZ)
		    DlgAlert(STR0011)//'Informe os campos obrigatórios'
		    Return .F.
		EndIf
	EndIf

	If nOp != 5 .And. nOp != 4 //diferente de alteração e exclusão
	    If FindEmp(,,.T.)
			DlgAlert(STR0012)//'Já existe um registro para esta empresa e filial'
	        Return .F.
	    ElseIf FindEmpCen(,,.T.)
			DlgAlert(STR0042)//"Empresa já cadastrada como empresa centralizada"
	        Return .F.
	    EndIf
	EndIf

	If lGestEmp .And. !lDifGrup .And. (!Empty(M->OO_TE) .Or. !Empty(M->OO_TS))
		If !validTes()
			DlgAlert(STR0063) //"Atenção! Existem inconsistências com o TES informado, favor verificar."
			Return .F.
		EndIf

	EndIf

	If nOp == 3 //Inclusão
	    inserir()
	EndIf

	If nOp == 4 //Alteração
	    alterar()
	EndIf

	If nOp == 5 //Exclusão
	    excluir()
	EndIf

Return .T.
//---------------------------------------------------------------------------------------------
//Verifica se o TES de entrada ou saida está cadastrado em todas as filiais centralizadas.
//---------------------------------------------------------------------------------------------
Static Function validTes(cTipo)
	Local cBkpFilial := cFilAnt
	Local aDocTE     := {}
	Local aDocTS     := {}
	Local nI         := {}
	Local lRet       := .T.

	Default cTipo := "ALL"

	dbSelectArea("SF4")
	SF4->(dbSetOrder(1))
	cFilAnt := AllTrim(M->OO_EMPRCZ)+AllTrim(M->OO_UNIDCZ)+AllTrim(M->OO_CDESCZ)

	//Verifica se os campos OO_TE e OO_TS existem na empresa centralizadora
	If cTipo == "ALL" .Or. cTipo == "E"
		If !Empty(M->OO_TE)
			If !SF4->(dbSeek(xFilial("SF4")+M->OO_TE))
				aAdd(aDocTE,{AllTrim(M->OO_CDEPCZ),AllTrim(M->OO_EMPRCZ)+AllTrim(M->OO_UNIDCZ)+AllTrim(M->OO_CDESCZ)})
			EndIf
		EndIf
	EndIf
	If cTipo == "ALL" .Or. cTipo == "S"
		If !Empty(M->OO_TS)
			If !SF4->(dbSeek(xFilial("SF4")+M->OO_TS))
				aAdd(aDocTS,{AllTrim(M->OO_CDEPCZ),AllTrim(M->OO_EMPRCZ)+AllTrim(M->OO_UNIDCZ)+AllTrim(M->OO_CDESCZ)})
			EndIf
		EndIf
	EndIf

	//Verifica se os campos OO_TE e OO_TS existem nas empresas centralizadas
	For nI := 1 To oBrwTmpSel:nLen
		cFilAnt := AllTrim(aTempSelec[nI][4])+AllTrim(aTempSelec[nI][6])+AllTrim(aTempSelec[nI][8])
		If cTipo == "ALL" .Or. cTipo == "E"
			If !Empty(M->OO_TE)
				If !SF4->(dbSeek(xFilial("SF4")+M->OO_TE))
					aAdd(aDocTE,{AllTrim(aTempSelec[nI][2]),AllTrim(aTempSelec[nI][4])+AllTrim(aTempSelec[nI][6])+AllTrim(aTempSelec[nI][8])})
				EndIf
			EndIf
		EndIf
		If cTipo == "ALL" .Or. cTipo == "S"
			If !Empty(M->OO_TS)
				If !SF4->(dbSeek(xFilial("SF4")+M->OO_TS))
					aAdd(aDocTS,{AllTrim(aTempSelec[nI][2]),AllTrim(aTempSelec[nI][4])+AllTrim(aTempSelec[nI][6])+AllTrim(aTempSelec[nI][8])})
				EndIf
			EndIf
		EndIf
	Next nI
	cFilAnt := cBkpFilial
	If Len(aDocTS) > 0 .Or. Len(aDocTE) > 0
		lRet := .F.
		If cTipo == "S"
			If Len(aDocTS) > 1
				cMsg := STR0061 + CHR(10) //"TES não cadastrado para as filiais: "
			Else
				cMsg := STR0062 + CHR(10) //"TES não cadastrado para a filial: "
			EndIf
			For nI := 1 To Len(aDocTS)
				cNomFil := FWFilialName(cEmpAnt,aDocTS[nI,2])
				If nI == Len(aDocTS)
					cMsg += aDocTS[nI,2] + " - " + AllTrim(cNomFil) + "." + CHR(10)
				Else
					cMsg += aDocTS[nI,2] + " - " + AllTrim(cNomFil) + ";" + CHR(10)
				EndIf
			Next nI
		EndIf

		If cTipo == "E"
			If Len(aDocTE) > 1
				cMsg := STR0061 + CHR(10) //"TES não cadastrado para as filiais: "
			Else
				cMsg := STR0062 + CHR(10) //"TES não cadastrado para a filial: "
			EndIf
			For nI := 1 To Len(aDocTE)
				cNomFil := FWFilialName(cEmpAnt,aDocTE[nI,2])
				If nI == Len(aDocTE)
					cMsg += aDocTE[nI,2] + " - " + AllTrim(cNomFil) + "." + CHR(10)
				Else
					cMsg += aDocTE[nI,2] + " - " + AllTrim(cNomFil) + ";" + CHR(10)
				EndIf
			Next nI
		EndIf
		If cTipo != "ALL"
			Aviso(STR0059,cMsg,{"OK"},3)
		EndIf
	Else
		If cTipo != "ALL"
			Aviso(STR0059,STR0060,{"OK"},1) //
		EndIf
	EndIf

Return lRet
//---------------------------------------------------------------------------------------------
//Verifica se a empresa e filial informada são centralizadoras.
//---------------------------------------------------------------------------------------------
Static Function FindEmp(cEmpPar,cFilPar,lDefault)
	Local lRet        := .F.
	Local aFilial     := {}
	Local cLayout     := ""
	Local nI          := 0
	Local nTamEmp     := 0
	Local nTamUnid    := 0
	Local nTamFil     := 0
	Default cEmpPar   := M->OO_CDEPCZ
	Default cFilPar   := M->OO_CDESCZ
	Default lDefault  := .F.

	cLayout := FWSM0Layout(cEmpPar)

	For nI := 1 To Len(cLayout)
		If SubStr(cLayout,nI,1) == "E"
			nTamEmp++
		ElseIf SubStr(cLayout,nI,1) == "U"
			nTamUnid++
		ElseIf SubStr(cLayout,nI,1) == "F"
			nTamFil++
		EndIf
	Next nI

	If cFilPar == M->OO_CDESCZ
		cFilPar := Padr(cFilPar,nTamFil+nTamUnid+nTamEmp)
	EndIf

	If lDefault .And. lGestEmp
		cFilPar := PadR(M->OO_EMPRCZ,nTamEmp)+Padr(M->OO_UNIDCZ,nTamUnid)+Padr(M->OO_CDESCZ,nTamFil)
	EndIf

	dbSelectArea("SOO")
	If lGestEmp
		aFilial := FwArrFilAtu(cEmpPar,cFilPar)
		If Len(aFilial) > 0 
			SOO->(dbSetOrder(2))
			If SOO->( dbSeek(xFilial("SOO")+CorValFld(cEmpPar,"OO_CDEPCZ")+CorValFld(aFilial[SM0_EMPRESA],"OO_EMPRCZ")+CorValFld(aFilial[SM0_UNIDNEG],"OO_UNIDCZ")+CorValFld(aFilial[SM0_FILIAL],"OO_CDESCZ")) )
			    lRet := .T.
			EndIf
		EndIf
	Else
		SOO->(dbSetOrder(1))
		If SOO->( dbSeek(xFilial("SOO")+CorValFld(cEmpPar,"OO_CDEPCZ")+CorValFld(cFilPar,"OO_CDESCZ")) )
		    lRet := .T.
		EndIf
	EndIf
Return lRet
//---------------------------------------------------------------------------------------------
//Verifica se a empresa e filial informada são centralizadas.
//---------------------------------------------------------------------------------------------
Static Function FindEmpCen(cEmpPar,cFilPar,lDefault)
	Local lRet        := .F.
	Local aFilial     := {}
	Local cLayout     := ""
	Local nI          := 0
	Local nTamEmp     := 0
	Local nTamUnid    := 0
	Local nTamFil     := 0
	Default cEmpPar   := M->OO_CDEPCZ
	Default cFilPar   := M->OO_CDESCZ
	Default lDefault  := .F.
	
	cLayout := FWSM0Layout(cEmpPar)

	For nI := 1 To Len(cLayout)
		If SubStr(cLayout,nI,1) == "E"
			nTamEmp++
		ElseIf SubStr(cLayout,nI,1) == "U"
			nTamUnid++
		ElseIf SubStr(cLayout,nI,1) == "F"
			nTamFil++
		EndIf
	Next nI

	If cFilPar == M->OO_CDESCZ
		cFilPar := Padr(cFilPar,nTamFil+nTamUnid+nTamEmp)
	EndIf
	
	If lDefault .And. lGestEmp
		cFilPar := PadR(M->OO_EMPRCZ,nTamEmp)+Padr(M->OO_UNIDCZ,nTamUnid)+Padr(M->OO_CDESCZ,nTamFil)
	EndIf

	If lGestEmp
		aFilial := FwArrFilAtu(cEmpPar,cFilPar)
		If Len(aFilial) > 0
			dbSelectArea("SOP")
			SOP->(dbSetOrder(4))
			If SOP->( dbSeek(xFilial("SOP")+CorValFld(cEmpPar,"OP_CDEPGR")+CorValFld(aFilial[SM0_EMPRESA],"OP_EMPRGR")+CorValFld(aFilial[SM0_UNIDNEG],"OP_UNIDGR")+CorValFld(aFilial[SM0_FILIAL],"OP_CDESGR")) )
	
				If Alltrim(M->OO_CDEPCZ)+Alltrim(M->OO_EMPRCZ)+Alltrim(M->OO_UNIDCZ)+Alltrim(M->OO_CDESCZ) != Alltrim(SOP->OP_CDEPCZ)+Alltrim(SOP->OP_EMPRCZ)+Alltrim(SOP->OP_UNIDCZ)+Alltrim(SOP->OP_CDESCZ)
			    	lRet := .T.
				EndIf
	
			EndIf
		EndIf
	Else
		dbSelectArea("SOP")
		SOP->(dbSetOrder(2))
		If SOP->( dbSeek(xFilial("SOP")+CorValFld(cEmpPar,"OP_CDEPGR")+CorValFld(cFilPar,"OP_CDESGR")) )

			If Alltrim(M->OO_CDEPCZ)+Alltrim(M->OO_CDESCZ) != Alltrim(SOP->OP_CDEPCZ)+Alltrim(SOP->OP_CDESCZ)
		    	lRet := .T.
		    EndIf

		EndIf
	EndIf
Return lRet
//---------------------------------------------------------------------------------------------
//Insere as informações de empresa centralizadora.
//---------------------------------------------------------------------------------------------
Static Function inserir()

	RecLock("SOO",.T.)
	SOO->OO_FILIAL := xFilial("SOO")
	SOO->OO_CDEPCZ := M->OO_CDEPCZ
	SOO->OO_CDESCZ := M->OO_CDESCZ
	If lGestEmp
		SOO->OO_EMPRCZ := M->OO_EMPRCZ
		SOO->OO_UNIDCZ := M->OO_UNIDCZ
		SOO->OO_TS     := M->OO_TS
		SOO->OO_TE     := M->OO_TE
	EndIf
	SOO->(dbUnlock())

	execInsere()
Return Nil
//---------------------------------------------------------------------------------------------
//Insere as informações das empresas centralizadas.
//---------------------------------------------------------------------------------------------
Static Function execInsere()
	Local nI

	For nI := 1 To oBrwTmpSel:nLen
	    If !Empty(aTempSelec[nI][2])
			RecLock("SOP",.T.)
			SOP->OP_FILIAL  := xFilial("SOP")
			SOP->OP_CDEPCZ  := M->OO_CDEPCZ
			SOP->OP_CDESCZ  := M->OO_CDESCZ
			If lGestEmp
				SOP->OP_EMPRCZ  := M->OO_EMPRCZ
				SOP->OP_UNIDCZ  := M->OO_UNIDCZ
				SOP->OP_CDEPGR  := aTempSelec[nI][2]
				SOP->OP_EMPRGR  := aTempSelec[nI][4]
				SOP->OP_UNIDGR  := aTempSelec[nI][6]
				SOP->OP_CDESGR  := aTempSelec[nI][8]
			Else
				SOP->OP_CDEPGR  := aTempSelec[nI][2]
				SOP->OP_CDESGR  := aTempSelec[nI][3]
			EndIf
			SOP->OP_NRPYGR  := nI
			SOP->(dbUnlock())
	    EndIf
	Next
Return Nil
//---------------------------------------------------------------------------------------------
//Altera as empresas centralizadas.
//---------------------------------------------------------------------------------------------
Static Function alterar()

	If lGestEmp
		dbSelectArea("SOO")
		SOO->(dbSetOrder(2))
		If SOO->( dbSeek(xFilial("SOO")+CorValFld(M->OO_CDEPCZ,"OO_CDEPCZ")+CorValFld(M->OO_EMPRCZ,"OO_EMPRCZ")+CorValFld(M->OO_UNIDCZ,"OO_UNIDCZ")+CorValFld(M->OO_CDESCZ,"OO_CDESCZ")) )
			RecLock("SOO",.F.)
				SOO->OO_TE := M->OO_TE
				SOO->OO_TS := M->OO_TS
			MsUnLock()
		EndIf
	EndIf
	execExclui()
	execInsere()

Return Nil
//---------------------------------------------------------------------------------------------
//Exclui as empresas centralizadas.
//---------------------------------------------------------------------------------------------
Static Function execExclui()

	dbSelectArea("SOP")
	If lGestEmp
		SOP->(dbSetOrder(3))

		If SOP->(dbSeek(xFilial("SOP")+CorValFld(M->OO_CDEPCZ,"OP_CDEPCZ")+CorValFld(M->OO_EMPRCZ,"OP_EMPRCZ")+CorValFld(M->OO_UNIDCZ,"OP_UNIDCZ")+CorValFld(M->OO_CDESCZ,"OP_CDESCZ")))
		    While AllTrim(SOP->OP_FILIAL)+AllTrim(OP_CDEPCZ)+AllTrim(OO_EMPRCZ)+AllTrim(OO_UNIDCZ)+AllTrim(OO_CDESCZ) == ;
		          AllTrim(xFilial("SOP"))+AllTrim(M->OO_CDEPCZ)+AllTrim(M->OO_EMPRCZ)+AllTrim(M->OO_UNIDCZ)+AllTrim(M->OO_CDESCZ)
				RecLock("SOP",.F.)
				SOP->(dbDelete())
				SOP->(dbUnlock())
				SOP->(dbSkip())
		    End
		EndIf
	Else
		SOP->(dbSetOrder(1))

		If SOP->(dbSeek(xFilial("SOP")+CorValFld(M->OO_CDEPCZ,"OP_CDEPCZ")+CorValFld(M->OO_CDESCZ,"OP_CDESCZ")))
		    While AllTrim(SOP->OP_FILIAL)+AllTrim(OP_CDEPCZ)+AllTrim(OO_CDESCZ) == AllTrim(xFilial("SOP"))+AllTrim(M->OO_CDEPCZ)+AllTrim(M->OO_CDESCZ)
				RecLock("SOP",.F.)
				SOP->(dbDelete())
				SOP->(dbUnlock())
				SOP->(dbSkip())
		    End
		EndIf
	EndIf

Return Nil
//---------------------------------------------------------------------------------------------
//Exclui a empresa centralizadora.
//---------------------------------------------------------------------------------------------
Static Function excluir()

	If lGestEmp
		dbSelectArea("SOO")
		SOO->(dbSetOrder(2))
		If SOO->( dbSeek(xFilial("SOO")+CorValFld(M->OO_CDEPCZ,"OO_CDEPCZ")+CorValFld(M->OO_EMPRCZ,"OO_EMPRCZ")+CorValFld(M->OO_UNIDCZ,"OO_UNIDCZ")+CorValFld(M->OO_CDESCZ,"OO_CDESCZ")) )
		    RecLock("SOO",.F.)
		    SOO->(dbDelete())
		    SOO->(dbUnlock())

		    execExclui()
		EndIf
	Else
		dbSelectArea("SOO")
		SOO->(dbSetOrder(1))
		If SOO->( dbSeek(xFilial("SOO")+CorValFld(M->OO_CDEPCZ,"OO_CDEPCZ")+CorValFld(M->OO_CDESCZ,"OO_CDESCZ")) )
		    RecLock("SOO",.F.)
		    SOO->(dbDelete())
		    SOO->(dbUnlock())

		    execExclui()
		EndIf
	EndIf

Return Nil
//---------------------------------------------------------------------------------------------
//Apresenta mensagem em uma Dialog
//---------------------------------------------------------------------------------------------
Static Function DlgAlert(cMsg)
	DEFINE MSDIALOG oDlgAlert TITLE "PCPA106" FROM 0,0 TO 150,350 PIXEL

	@ 015,005 SAY oMsg VAR cMsg OF oDlgAlert SIZE 165,70 FONT (TFont():New('Arial', nil, -12, .T.,)) PIXEL

	@ 60,73 BUTTON oBtn PROMPT "OK"  SIZE 30,11 ACTION {||oDlgAlert:End()} OF oDlgAlert PIXEL

	ACTIVATE MSDIALOG oDlgAlert CENTER
Return Nil
//---------------------------------------------------------------------------------------------
//Cria o grid com as empresas disponíveis no arquivo SM0.
//---------------------------------------------------------------------------------------------
Static Function criaGridD(oPanel,nLinIni,nColIni,nWidth,nHeight)

	Local aHeaders  := {}
	Local aColSizes := {}
   Local oFont
   Local oPnlDscE

   DEFINE FONT oFont NAME "Arial" SIZE 0, -10
   If lGestEmp
	   oPnlDscE := tPanel():Create(oPanel, nLinIni, nColIni,,,,,,/*CLR_RED*/,nWidth,10)
		oPnlDscE:Align := CONTROL_ALIGN_BOTTOM

		oSayEsq := TSay():New(01,01,{||' a'},oPnlDscE,,oFont,,,,.T.,,,200,20)
	EndIf

	//array carregado antes da chamada desta função. (função cargaDados() )
	If Len(aTempDisp) < 1
	    If lGestEmp
	    	aTempDisp := {{'','','','','','','','',''}}
	    Else
	    	aTempDisp := {{'','','','',''}}
	    EndIf
	EndIf

   If lGestEmp
      aHeaders  := {" ",STR0053,STR0054,STR0013,STR0015,STR0058,STR0056,STR0014,STR0016}
      				  //"Grupo","Desc Grupo","Empresa","Desc Empresa","Unid. Negócio","Desc Unid. Negócio","Filial","Desc Filial"
      aColSizes := {60,30}
   Else
      aHeaders  := {" ",STR0013,STR0014,STR0015,STR0016}
                     //"Empresa","Filial","Desc Empresa","Desc Filial"
      aColSizes := {60,100}
   EndIf

	//Browse dos templates disponíveis
	oBrowseTmp := TWBrowse():New(0,0,nWidth,nHeight,,aHeaders,aColSizes,oPanel,,,,,,,,,,,,.F.,,.T.,,.F.,,.T.,.F.)
	oBrowseTmp:Align := CONTROL_ALIGN_ALLCLIENT
	oBrowseTmp:SetArray(aTempDisp)
	If lGestEmp
		oBrowseTmp:bChange      := {|| setText(oSayEsq,oBrowseTmp:nAt,aTempDisp,.F.)}
	EndIf
	oBrowseTmp:bLDblClick   := {|| If (AllTrim(aTempDisp[oBrowseTmp:nAT,1]) == AllTrim(cFilePai), DlgAlert(STR0017), DlgAlert(STR0018) ) }//"Esta empresa/filial não está registrada como grupo de empresas do MRP, porém ainda esta integrada com a empresa centralizadora." - "Esta empresa/filial não está registrada no grupo MRP e não está integrada com a empresa centralizadora."
	If lGestEmp
		oBrowseTmp:bLine        := {||{ If (AllTrim(aTempDisp[oBrowseTmp:nAT,1]) == AllTrim(cFilePai), oBRVerd, oBRVerm ),;
			                             aTempDisp[oBrowseTmp:nAt,2],;
			                             aTempDisp[oBrowseTmp:nAt,3],;
			                             aTempDisp[oBrowseTmp:nAt,4],;
			                             aTempDisp[oBrowseTmp:nAt,5],;
			                             aTempDisp[oBrowseTmp:nAt,6],;
			                             aTempDisp[oBrowseTmp:nAt,7],;
			                             aTempDisp[oBrowseTmp:nAt,8],;
			                             aTempDisp[oBrowseTmp:nAt,9]}}
   Else
   	oBrowseTmp:bLine        := {||{ If (AllTrim(aTempDisp[oBrowseTmp:nAT,1]) == AllTrim(cFilePai), oBRVerd, oBRVerm ),;
			                             aTempDisp[oBrowseTmp:nAt,2],;
			                             aTempDisp[oBrowseTmp:nAt,3],;
			                             aTempDisp[oBrowseTmp:nAt,4],;
			                             aTempDisp[oBrowseTmp:nAt,5]}}
   EndIf

Return .T.
//---------------------------------------------------------------------------------------------
//Seta o texto para o Label com os códigos do Grupo/Empresa/Unidade/Filial
//---------------------------------------------------------------------------------------------
Static Function setText(oSay,nLinha,aDados,lPrioridad)
	Local cTexto := ""

	cTexto := STR0053+": " + AllTrim(aDados[nLinha,2]) + ;
	          " "+STR0013+": " + AllTrim(aDados[nLinha,4]) + ;
	          STR0057 + AllTrim(aDados[nLinha,6]) + ;
	          " "+STR0014+": " + AllTrim(aDados[nLinha,8])
	If lPrioridad
		cTexto += " "+AllTrim(STR0019)+": " + AllTrim(Str(nLinha))
	EndIf

	oSay:SetText(cTexto)
	oSay:CtrlRefresh()
Return .T.
//---------------------------------------------------------------------------------------------
//Cria o grid para as empresas selecionadas para serem gravadas na tabela SOP.
//---------------------------------------------------------------------------------------------
Static Function criaGridS(oPanel,nLinIni,nColIni,nWidth,nHeight)
   Local oFont
   Local aHeaders  := {}
   Local aColSizes := {}

   If lGestEmp
   	aHeaders  := aHeaders  := {" ",STR0053,STR0054,STR0013,STR0015,STR0055,STR0056,STR0014,STR0016,STR0019}
   								 //"Grupo","Desc Grupo","Empresa","Desc Empresa","Unid. Negócio","Desc Unid. Negócio","Filial","Desc Filial","Prioridade"
   	aColSizes := {40,30}
   Else
   	aHeaders  := {" ",STR0013,STR0014,STR0015,STR0016, STR0019}
   	aColSizes := {40,40,40,40,40,40}
   EndIf

   DEFINE FONT oFont NAME "Arial" SIZE 0, -10
   If lGestEmp
	   oPnlDscD := tPanel():Create(oPanel, nLinIni, nColIni,,,,,,/*CLR_RED*/,nWidth,10)
		oPnlDscD:Align := CONTROL_ALIGN_BOTTOM

		oSayDir := TSay():New(01,01,{||' a'},oPnlDscD,,oFont,,,,.T.,,,200,20)
	EndIf

	//array carregado antes da chamada desta função. (função cargaDados() )
	If Len(aTempSelec) < 1
	    If lGestEmp
	    	aTempSelec:={{'','','','','','','','','',0}}
	    Else
	    	aTempSelec:={{'','','','','',0}}
	    EndIf
	EndIf

	//Browse dos templates selecionados
	oBrwTmpSel := TWBrowse():New(0,0,nWidth,(nHeight),,aHeaders,aColSizes,oPanel,,,,,,,,,,,,.F.,,.T.,,.F.,,.T.,.F.)//"Empresa" - "Filial" - "Desc Empresa" - "Desc Filial" - "Prioridade"
	oBrwTmpSel:Align := CONTROL_ALIGN_ALLCLIENT
	oBrwTmpSel:SetArray(aTempSelec)
	oBrwTmpSel:bLDblClick   := {|| If (AllTrim(aTempSelec[oBrwTmpSel:nAt,1]) == AllTrim(cFilePai),DlgAlert(STR0020),DlgAlert(STR0021)) }//"Esta empresa/filial esta integrada e pronta para utilização do MRP." - "Esta empresa/filial esta registrada porém ainda não foi integrada com a empresa/filial centralizadora."
	If lGestEmp
		oBrwTmpSel:bChange      := {|| setText(oSayDir,oBrwTmpSel:nAt,aTempSelec,.T.)}
		oBrwTmpSel:bLine := {||{ If (AllTrim(aTempSelec[oBrwTmpSel:nAt][1]) == AllTrim(cFilePai), oBRVerd, oBRVerm ),;
			                      aTempSelec[oBrwTmpSel:nAt][2],;
			                      aTempSelec[oBrwTmpSel:nAt][3],;
			                      aTempSelec[oBrwTmpSel:nAt][4],;
			                      aTempSelec[oBrwTmpSel:nAt][5],;
			                      aTempSelec[oBrwTmpSel:nAt][6],;
			                      aTempSelec[oBrwTmpSel:nAt][7],;
			                      aTempSelec[oBrwTmpSel:nAt][8],;
			                      aTempSelec[oBrwTmpSel:nAt][9],;
			                      oBrwTmpSel:nAt }}
	Else
	   oBrwTmpSel:bLine := {||{ If (AllTrim(aTempSelec[oBrwTmpSel:nAt][1]) == AllTrim(cFilePai), oBRVerd, oBRVerm ),aTempSelec[oBrwTmpSel:nAt][2],aTempSelec[oBrwTmpSel:nAt][3],aTempSelec[oBrwTmpSel:nAt][4],aTempSelec[oBrwTmpSel:nAt][5],oBrwTmpSel:nAt }}
	EndIf
Return .T.
//---------------------------------------------------------------------------------------------
//Cria os botões centrais que definem os itens selecionados.
//---------------------------------------------------------------------------------------------
Static Function criaBotoes(oPanel)
	Local nColuna := ((aCoors[4]*0.07)/2)

	@ 45, nColuna BTNBMP oBtUp01 Resource "RIGHT"  Size 29,29 Pixel Of oPanel Noborder Pixel Action moveSel('ADD',@aTempSelec, @aTempDisp, @oBrowseTmp, @oBrwTmpSel)
	oBtUp01:cToolTip := STR0022 // "Adicionar selecionado"
	@ 80, nColuna BTNBMP oBtUp02 Resource "LEFT"   Size 29,29 Pixel Of oPanel Noborder Pixel Action moveSel('RMV',@aTempSelec, @aTempDisp, @oBrowseTmp, @oBrwTmpSel)
	oBtUp02:cToolTip := STR0023 //"Remover selecionado"
	@ 115,nColuna BTNBMP oBtUp03 Resource "PGNEXT" Size 29,29 Pixel Of oPanel Noborder Pixel Action moveSel('ADDALL',@aTempSelec, @aTempDisp, @oBrowseTmp, @oBrwTmpSel)
	oBtUp03:cToolTip := STR0024 //"Adicionar todos"
	@ 150,nColuna BTNBMP oBtUp04 Resource "PGPREV" Size 29,29 Pixel Of oPanel Noborder Pixel Action moveSel('RMVALL',@aTempSelec, @aTempDisp, @oBrowseTmp, @oBrwTmpSel)
	oBtUp04:cToolTip := STR0025 //"Remover todos"


	//Prioridade
	oGroupPrio:= TGroup():New(100,10,145,47,STR0019,oPanel,,,.T.)

	@ 215,nColuna BTNBMP oBtUp05 Resource "UP" Size 29,29 Pixel Of oGroupPrio Noborder Pixel Action trocaNivel(-1) When {|| nOpcao == 3 .Or. nOpcao == 4}
	oBtUp05:cToolTip := STR0026 //"Sobe Prioridade"
	@ 250,nColuna BTNBMP oBtUp06 Resource "DOWN" Size 29,29 Pixel Of oGroupPrio Noborder Pixel Action trocaNivel(1) When {|| nOpcao == 3 .Or. nOpcao == 4}
	oBtUp06:cToolTip := STR0027 //"Desce Prioridade"
Return .T.
//---------------------------------------------------------------------------------------------
Static Function trocaNivel(nPos)
	Local nX := oBrwTmpSel:nAt
	Local nY := oBrwTmpSel:nAt + nPos
	Local aTemp := aClone(aTempSelec[nX])

	If nY == 0 .Or. nY > oBrwTmpSel:nLen
	    Return Nil
	EndIf

	aTempSelec[nX] := aTempSelec[nY]
	aTempSelec[nY] := aTemp

	oBrwTmpSel:Refresh()
	If lGestEmp
		setText(oSayDir,oBrwTmpSel:nAt,aTempSelec,.T.)
	EndIf
Return Nil
//---------------------------------------------------------------------------------------------
Static Function moveSel(cMove,aTempSelec, aTempDisp, oBrowseTmp, oBrwTmpSel)
	Local cLayout  := ""
	Local nI       := 1
	Local nY       := 0
	Local nTamEmp  := 0
	Local nTamUnid := 0
	Local nTamFil  := 0
	
	If nOpcao != 3 .AND. nOpcao != 4
	    Return .T.
	EndIf

	If cMove == 'RMVALL' .OR. cMove == 'RMV'
	    If Len(aTempSelec) < 1
			Return .T.
	    EndIf
	Else
	    If Len(aTempDisp) < 1
	          Return .T.
	    EndIf
	EndIf

	Do Case
	    Case cMove == 'RMVALL'
	    	While( Len(aTempSelec) > 0 )
			    If aTempSelec[1][2] != ""
					aAdd(aTempDisp,aTempSelec[1])
					aDel(aTempSelec,1)
					aSize(aTempSelec, Len(aTempSelec)-1)
			    Else
					If Len(aTempSelec) == 1
						Exit
					EndIf
			    EndIf
			End
	    Case cMove == 'ADDALL'
	    	cLenArray := Len(aTempDisp)
			While nI <= cLenArray
				If aTempDisp[nI][2] != ""
			    	cLayout  := FWSM0Layout(aTempDisp[nI][2])
					nTamEmp  := 0
					nTamUnid := 0
					nTamFil  := 0
					For nY := 1 To Len(cLayout)
						If SubStr(cLayout,nY,1) == "E"
							nTamEmp++
						ElseIf SubStr(cLayout,nY,1) == "U"
							nTamUnid++
						ElseIf SubStr(cLayout,nY,1) == "F"
							nTamFil++
						EndIf
					Next nY
			    	If lGestEmp
				    	If FindEmp(aTempDisp[nI][2],;
				    	           PadR(aTempDisp[nI][4],nTamEmp)+;
				    	           PadR(aTempDisp[nI][6],nTamUnid)+;
				    	           PadR(aTempDisp[nI][8],nTamFil))
				    		DlgAlert(STR0031+" "+AllTrim(aTempDisp[nI][2])+" "+STR0032+" "+AllTrim(aTempDisp[nI][8])+" "+STR0043)
				    		nI++
				    	ElseIf FindEmpCen(aTempDisp[nI][2],;
				    	                  PadR(aTempDisp[nI][4],nTamEmp)+;
				    	                  PadR(aTempDisp[nI][6],nTamUnid)+;
				    	                  PadR(aTempDisp[nI][8],nTamFil))
				    		DlgAlert(STR0031+" "+AllTrim(aTempDisp[nI][2])+" "+STR0032+" "+AllTrim(aTempDisp[nI][8])+" "+STR0044)
				    		nI++
						ElseIf AllTrim(aTempDisp[nI][2]) != AllTrim(M->OO_CDEPCZ) .Or. AllTrim(aTempDisp[nI][4]) != AllTrim(M->OO_EMPRCZ) .Or.;
							    AllTrim(aTempDisp[nI][6]) != AllTrim(M->OO_UNIDCZ) .Or. AllTrim(aTempDisp[nI][8]) != AllTrim(M->OO_CDESCZ)
							aAdd(aTempSelec,aTempDisp[nI])
							aDel(aTempDisp,nI)
							aSize(aTempDisp, Len(aTempDisp)-1)
							cLenArray--
						Else
							nI++
						EndIf
					Else
						If FindEmp(aTempDisp[nI][2],aTempDisp[nI][3])
				    		DlgAlert(STR0031+" "+AllTrim(aTempDisp[nI][2])+" "+STR0032+" "+AllTrim(aTempDisp[nI][3])+" "+STR0043)
				    		nI++
				    	ElseIf FindEmpCen(aTempDisp[nI][2],aTempDisp[nI][3])
				    		DlgAlert(STR0031+" "+AllTrim(aTempDisp[nI][2])+" "+STR0032+" "+AllTrim(aTempDisp[nI][3])+" "+STR0044)
				    		nI++
						ElseIf AllTrim(aTempDisp[nI][2]) != AllTrim(M->OO_CDEPCZ) .Or. AllTrim(aTempDisp[nI][3]) != AllTrim(M->OO_CDESCZ)
							aAdd(aTempSelec,aTempDisp[nI])
							aDel(aTempDisp,nI)
							aSize(aTempDisp, Len(aTempDisp)-1)
							cLenArray--
						Else
							nI++
						EndIf
					EndIf
				Else
					If Len(aTempDisp) == 1
						Exit
					EndIf
				EndIf
			End
	    Case cMove == 'ADD'
			If aTempDisp[oBrowseTmp:nAt][2] != ""
				cLayout  := FWSM0Layout(aTempDisp[nI][2])
				nTamEmp  := 0
				nTamUnid := 0
				nTamFil  := 0
				For nY := 1 To Len(cLayout)
					If SubStr(cLayout,nY,1) == "E"
						nTamEmp++
					ElseIf SubStr(cLayout,nY,1) == "U"
						nTamUnid++
					ElseIf SubStr(cLayout,nY,1) == "F"
						nTamFil++
					EndIf
				Next nY
				If lGestEmp
					If FindEmp(aTempDisp[oBrowseTmp:nAt][2], ;
					           PadR(aTempDisp[oBrowseTmp:nAt][4],nTamEmp)+;
					           PadR(aTempDisp[oBrowseTmp:nAt][6],nTamUnid)+;
					           PadR(aTempDisp[oBrowseTmp:nAt][8],nTamFil))
						DlgAlert(STR0031+" "+AllTrim(aTempDisp[oBrowseTmp:nAt][2])+" "+STR0032+" "+AllTrim(aTempDisp[oBrowseTmp:nAt][8])+" "+STR0043)
					ElseIf FindEmpCen(aTempDisp[oBrowseTmp:nAt][2],;
					                  PadR(aTempDisp[oBrowseTmp:nAt][4],nTamEmp)+;
					                  PadR(aTempDisp[oBrowseTmp:nAt][6],nTamUnid)+;
					                  PadR(aTempDisp[oBrowseTmp:nAt][8],nTamFil))
						DlgAlert(STR0031+" "+AllTrim(aTempDisp[oBrowseTmp:nAt][2])+" "+STR0032+" "+AllTrim(aTempDisp[oBrowseTmp:nAt][8])+" "+STR0044)
					Else
						aAdd(aTempSelec,aTempDisp[oBrowseTmp:nAt])
						aDel(aTempDisp, oBrowseTmp:nAt)
						aSize(aTempDisp, Len(aTempDisp)-1)
					EndIf
				Else
					If FindEmp(aTempDisp[oBrowseTmp:nAt][2],aTempDisp[oBrowseTmp:nAt][3])
						DlgAlert(STR0031+" "+AllTrim(aTempDisp[oBrowseTmp:nAt][2])+" "+STR0032+" "+AllTrim(aTempDisp[oBrowseTmp:nAt][3])+" "+STR0043)
					ElseIf FindEmpCen(aTempDisp[oBrowseTmp:nAt][2],aTempDisp[oBrowseTmp:nAt][3])
						DlgAlert(STR0031+" "+AllTrim(aTempDisp[oBrowseTmp:nAt][2])+" "+STR0032+" "+AllTrim(aTempDisp[oBrowseTmp:nAt][3])+" "+STR0044)
					Else
						aAdd(aTempSelec,aTempDisp[oBrowseTmp:nAt])
						aDel(aTempDisp, oBrowseTmp:nAt)
						aSize(aTempDisp, Len(aTempDisp)-1)
					EndIf
				EndIf
			EndIf
	    Case cMove == 'RMV'
			If aTempSelec[oBrwTmpSel:nAt][2] != ""
				aAdd(aTempDisp,aTempSelec[oBrwTmpSel:nAt])
				aDel(aTempSelec, oBrwTmpSel:nAt)
				aSize(aTempSelec, Len(aTempSelec)-1)
			EndIf
	End Case
	If Len(aTempSelec) > 0
	    If aTempSelec[1,2] == ''
			aDel(aTempSelec,1)
			aSize(aTempSelec, Len(aTempSelec)-1)
	    EndIf
	EndIf
	If Len(aTempDisp) > 0
	    If aTempDisp[1,2] == ''
			aDel(aTempDisp,1)
			aSize(aTempDisp, Len(aTempDisp)-1)
	    EndIf
	EndIf

	If Len(aTempSelec) == 0
		If lGestEmp
			aAdd(aTempSelec,{'','','','','','','','','',0})
		Else
         aAdd(aTempSelec,{'','','','','',0})
		EndIf
	EndIf
	If Len(aTempDisp) == 0
		If lGestEmp
			aAdd(aTempDisp,{'','','','','','','','',''})
		Else
			aAdd(aTempDisp,{'','','','',''})
		EndIf
	EndIf

	oBrowseTmp:Refresh()
	If lGestEmp
		setText(oSayEsq,oBrowseTmp:nAt,aTempDisp,.F.)
	EndIf

	oBrwTmpSel:Refresh()
	If lGestEmp
		setText(oSayDir,oBrwTmpSel:nAt,aTempSelec,.T.)
	EndIf
Return .T.
//------------------------------------------------------------
//Preenche as informações de cabeçalho através da Array
//------------------------------------------------------------
Static Function PreencheCab(aInfo)
      cFilePai          := aInfo[1]
      M->OO_CDEPCZ      := aInfo[2]
      M->OO_CDESCZ      := aInfo[3]
      M->OO_DSEPCZ      := aInfo[4]
      M->OO_DSESCZ      := aInfo[5]
      If lGestEmp
         M->OO_EMPRCZ := aInfo[6]
         M->OO_UNIDCZ := aInfo[7]
         M->OO_DSEMPR := aInfo[8]
         M->OO_DSUNID := aInfo[9]
      EndIf
      oEnch:Refresh()
      oBrowseTmp:Refresh()
	   oBrwTmpSel:Refresh()
Return Nil

//------------------------------------------------------------
//
//------------------------------------------------------------
Static Function DlgEmpOK(oDlg,oLbx,aCpos)
	Local cLayout  := ""
	Local nTamEmp  := 0
	Local nTamUnid := 0
	Local nTamFil  := 0
	Local nI       := 0
	Local aRet := {}

   If lGestEmp
	   aRet := {oLbx:aArray[oLbx:nAt,1],oLbx:aArray[oLbx:nAt,2],oLbx:aArray[oLbx:nAt,3], aCpos[oLbx:nAt,4], aCpos[oLbx:nAt,5],;
		         aCpos[oLbx:nAt,6], aCpos[oLbx:nAt,7], aCpos[oLbx:nAt,8], aCpos[oLbx:nAt,9]}
	Else
      aRet := {oLbx:aArray[oLbx:nAt,1],oLbx:aArray[oLbx:nAt,2],oLbx:aArray[oLbx:nAt,3], aCpos[oLbx:nAt,4], aCpos[oLbx:nAt,5]}
	EndIf

	oDlg:End()

	If lGestEmp
		cLayout := FWSM0Layout(oLbx:aArray[oLbx:nAt,2])

		For nI := 1 To Len(cLayout)
			If SubStr(cLayout,nI,1) == "E"
				nTamEmp++
			ElseIf SubStr(cLayout,nI,1) == "U"
				nTamUnid++
			ElseIf SubStr(cLayout,nI,1) == "F"
				nTamFil++
			EndIf
		Next nI
		
		If FindEmp(oLbx:aArray[oLbx:nAt,2],;
		           PadR(oLbx:aArray[oLbx:nAt,6],nTamEmp)+;
		           PadR(oLbx:aArray[oLbx:nAt,7],nTamUnid)+;
		           PadR(oLbx:aArray[oLbx:nAt,3],nTamFil))
			lRet[1] := .F.
		ElseIf FindEmpCen(oLbx:aArray[oLbx:nAt,2],;
		                  PadR(oLbx:aArray[oLbx:nAt,6],nTamEmp)+;
		                  PadR(oLbx:aArray[oLbx:nAt,7],nTamUnid)+;
		                  PadR(oLbx:aArray[oLbx:nAt,3],nTamFil))
			lRet[2] := .F.
		Else
			PreencheCab(aRet)
		EndIf
	Else
		If FindEmp(oLbx:aArray[oLbx:nAt,2],oLbx:aArray[oLbx:nAt,3])
			lRet[1] := .F.
		ElseIf FindEmpCen(oLbx:aArray[oLbx:nAt,2],oLbx:aArray[oLbx:nAt,3])
			lRet[2] := .F.
		Else
			PreencheCab(aRet)
		EndIf
	EndIf


Return Nil

//------------------------------------------------------------
/*Apresenta Dialog com todas empresas do arquivo SM0 para
seleção no cabeçalho*/
//------------------------------------------------------------
Static Function DialogEmp()
      //Local aRet        := {}
      Local aCpos      := aClone(aSM0Emp)
      Local aGroups    := FWAllGrpCompany()
      Local aFiliais   := {}
      Local aInfFilial := {}
      Local nI         := 0
      Local nZ         := 0
      Local nPos       := 0
      Local nTamanho   := 0
      Local oDlg
      Local oLbx

      Private lRet := {.T.,.T.}

      If lGestEmp
         nTamanho := 900
      Else
         nTamanho := 500
      EndIf

      DEFINE MSDIALOG oDlg TITLE STR0028 FROM 0,0 TO 240,nTamanho PIXEL//"Empresas"

      If lGestEmp
         @ 10,10 LISTBOX oLbx FIELDS HEADER STR0053,STR0054,STR0013,STR0015,STR0055,STR0056,STR0014,STR0016  SIZE 440,95 OF oDlg PIXEL
         									//"Grupo","Desc grupo","Empresa","Desc empresa","Unidade negócio","Desc unidade negócio","Filial","Desc filial"
      	aCpos := {}
      	For nI := 1 To Len(aGroups)
      		aFiliais := FWAllFilial(,,aGroups[nI],.F.)

      		For nZ := 1 To Len(aFiliais)
      			nPos := aScan(aSM0Emp,{|x| x[2] == aGroups[nI] .And. x[3] == aFiliais[nZ] })
      			If nPos > 0
      				cArquivo := aSM0Emp[nPos,1]
      			Else
      				cArquivo := ""
      			EndIf
      			aInfFilial := FwArrFilAtu(aGroups[nI],aFiliais[nZ])
      			If Len(aInfFilial) > 0
	      			aAdd(aCpos,{cArquivo,aGroups[nI],aInfFilial[SM0_FILIAL],aInfFilial[SM0_DESCGRP],aInfFilial[SM0_NOMRED],;
	      				         aInfFilial[SM0_EMPRESA],aInfFilial[SM0_UNIDNEG],aInfFilial[SM0_DESCEMP],aInfFilial[SM0_DESCUN]})
	      		EndIf
      		Next nZ
      	Next nI

      Else
      	@ 10,10 LISTBOX oLbx FIELDS HEADER STR0013,STR0014,STR0015,STR0016  SIZE 230,95 OF oDlg PIXEL//"Empresa", "Filial", "Desc Empresa", "Desc Filial"
      EndIf

      oLbx:SetArray( aCpos )
      If lGestEmp
      	oLbx:bLine     := {|| {aCpos[oLbx:nAt,2], aCpos[oLbx:nAt,4], aCpos[oLbx:nAt,6], aCpos[oLbx:nAt,8],;
      		                    aCpos[oLbx:nAt,7], aCpos[oLbx:nAt,9], aCpos[oLbx:nAt,3], aCpos[oLbx:nAt,5] }}
      Else
      	oLbx:bLine     := {|| {aCpos[oLbx:nAt,2], aCpos[oLbx:nAt,3], aCpos[oLbx:nAt,4], aCpos[oLbx:nAt,5]}}
      EndIf
      oLbx:bLDblClick := {|| DlgEmpOK(oDlg,oLbx,aCpos)  }

      DEFINE SBUTTON FROM 107,213 TYPE 1 ACTION ( DlgEmpOK(oDlg,oLbx,aCpos) )  ENABLE OF oDlg
      ACTIVATE MSDIALOG oDlg CENTER
Return lRet
//------------------------------------------------------------
//PCPA106VHF - Valida Fields do Header
//------------------------------------------------------------
Function PCPA106VHF()
	Local lFind := .F.
	Local lRet  := .T.
	Local aInfo := {}
	Local nI
	Local nTamEmp  := 0
	Local nTamUnid := 0
	Local nTamFil  := 0
	Local nX       := 0
	Local cLayout  := ""

	If lGestEmp .And. !Empty(M->OO_CDEPCZ)
		cLayout := FWSM0Layout(M->OO_CDEPCZ)
	EndIf

	IF Empty(M->OO_CDEPCZ)
		M->OO_DSEPCZ := CriaVar("OO_DSEPCZ",.F.)
		M->OO_EMPRCZ := CriaVar("OO_EMPRCZ",.F.)
		M->OO_DSEMPR := CriaVar("OO_DSEMPR",.F.)
		M->OO_UNIDCZ := CriaVar("OO_UNIDCZ",.F.)
		M->OO_DSUNID := CriaVar("OO_DSUNID",.F.)
		M->OO_CDESCZ := CriaVar("OO_CDESCZ",.F.)
		M->OO_DSESCZ := CriaVar("OO_DSESCZ",.F.)
	Else
		If Empty(M->OO_EMPRCZ) .And. lGestEmp .And. AT("E",cLayout) > 0
			M->OO_DSEMPR := CriaVar("OO_DSEMPR",.F.)
			M->OO_UNIDCZ := CriaVar("OO_UNIDCZ",.F.)
			M->OO_DSUNID := CriaVar("OO_DSUNID",.F.)
			M->OO_CDESCZ := CriaVar("OO_CDESCZ",.F.)
			M->OO_DSESCZ := CriaVar("OO_DSESCZ",.F.)
		Else
			If Empty(M->OO_UNIDCZ) .And. lGestEmp .And. AT("U",cLayout) > 0
				M->OO_DSUNID := CriaVar("OO_DSUNID",.F.)
				M->OO_CDESCZ := CriaVar("OO_CDESCZ",.F.)
				M->OO_DSESCZ := CriaVar("OO_DSESCZ",.F.)
			Else
				If Empty(M->OO_CDESCZ)
					M->OO_DSESCZ := CriaVar("OO_DSESCZ",.F.)
				EndIf
			EndIf
		EndIf
	EndIf

	cLayout := FWSM0Layout(M->OO_CDEPCZ)
				
	nTamEmp  := 0
	nTamUnid := 0
	nTamFil  := 0
	
	For nX := 1 To Len(cLayout)
		If SubStr(cLayout,nX,1) == "E"
			nTamEmp++
		ElseIf SubStr(cLayout,nX,1) == "U"
			nTamUnid++
		ElseIf SubStr(cLayout,nX,1) == "F"
			nTamFil++
		EndIf
	Next nX

	aInfo := GetInfoEmp(M->OO_CDEPCZ,PadR(M->OO_EMPRCZ,nTamEmp),PadR(M->OO_UNIDCZ,nTamUnid),PadR(M->OO_CDESCZ,nTamFil))

	For nI := 1 To Len(aSM0Emp)
	    If lGestEmp
		    If AllTrim(M->OO_CDEPCZ) == AllTrim(aSM0Emp[nI][2]) .And. ;
		       Padr(M->OO_EMPRCZ,nTamEmp)+PadR(M->OO_UNIDCZ,nTamUnid)+PadR(M->OO_CDESCZ,nTamFil) == PadR(aSM0Emp[nI][3],nTamEmp+nTamUnid+nTamFil)
				cFilePai := aSM0Emp[nI][1]
				lFind := .T.
		    EndIf
		Else
			If AllTrim(M->OO_CDEPCZ) == AllTrim(aSM0Emp[nI][2]) .And. AllTrim(M->OO_CDESCZ) == AllTrim(aSM0Emp[nI][3])
				cFilePai := aSM0Emp[nI][1]
				lFind := .T.
		    EndIf
		EndIf
	Next

	If !lFind
	    cFilePai := ''
	EndIf

	oBrowseTmp:Refresh()
	oBrwTmpSel:Refresh()



	//Grupo
	If !Empty(aInfo[1])
		M->OO_CDEPCZ  := aInfo[1]
	Else
		If !Empty(M->OO_CDEPCZ)
			DlgAlert(STR0052) //"Grupo de empresas inválido."
			lRet := .F.
		EndIf
	EndIf
	M->OO_DSEPCZ := aInfo[2]

	If lGestEmp .And. lRet
		//Empresa
		If AT("E",cLayout) > 0 .And. !Empty(M->OO_CDEPCZ)
			If !Empty(aInfo[3])
				M->OO_EMPRCZ := aInfo[3]
			Else
				If !Empty(M->OO_EMPRCZ)
					DlgAlert(STR0051) //"Empresa inválida."
					lRet := .F.
				EndIf
			EndIf
			M->OO_DSEMPR := aInfo[4]
		EndIf

		//Unidade de negócio
		If lRet .And. AT("U",cLayout) > 0 .And. !Empty(M->OO_CDEPCZ) .And. !Empty(M->OO_EMPRCZ)
			If !Empty(aInfo[5])
				M->OO_UNIDCZ := aInfo[5]
			Else
				If !Empty(M->OO_UNIDCZ)
					DlgAlert(STR0050) //"Unidade de negócio inválida."
					lRet := .F.
				EndIf
			EndIf
			M->OO_DSUNID := aInfo[6]
		EndIf
	EndIf

	//Filial
	If lRet
		If (lGestEmp .And. !Empty(M->OO_CDEPCZ) .And. ;
		    ( AT("E",cLayout) == 0 .Or. ( AT("E",cLayout) > 0 .And. !Empty(M->OO_EMPRCZ) ) ) .And. ;
		    ( AT("U",cLayout) == 0 .Or. ( AT("U",cLayout) > 0 .And. !Empty(M->OO_UNIDCZ) ) ) )  .Or. ;
		   ( !lGestEmp .And. !Empty(M->OO_CDEPCZ) )
			If !Empty(aInfo[7])
			    M->OO_CDESCZ  := aInfo[7]
			Else
				If !Empty(M->OO_CDESCZ)
					DlgAlert(STR0049) //"Filial inválida."
					lRet := .F.
				EndIf
			EndIf
			M->OO_DSESCZ := aInfo[8]
		EndIf
	EndIf

	If lRet
		If !Empty(M->OO_CDEPCZ) .And. !Empty(M->OO_CDESCZ) .And. ;
		   ((lGestEmp .And. (AT("E",cLayout) == 0 .Or. (AT("E",cLayout) > 0 .And. !Empty(M->OO_EMPRCZ))) .And. ;
		     (AT("U",cLayout) == 0 .Or. (AT("U",cLayout) > 0 .And. !Empty(M->OO_UNIDCZ)))) .Or. !lGestEmp)
			If lGestEmp
				cLayout := FWSM0Layout(M->OO_CDEPCZ)
				
				nTamEmp  := 0
				nTamUnid := 0
				nTamFil  := 0
				
				For nX := 1 To Len(cLayout)
					If SubStr(cLayout,nX,1) == "E"
						nTamEmp++
					ElseIf SubStr(cLayout,nX,1) == "U"
						nTamUnid++
					ElseIf SubStr(cLayout,nX,1) == "F"
						nTamFil++
					EndIf
				Next nX
				
				If FindEmp(M->OO_CDEPCZ,;
				           PadR(M->OO_EMPRCZ,nTamEmp)+;
				           PadR(M->OO_UNIDCZ,nTamUnid)+;
				           PadR(M->OO_CDESCZ,nTamFil))
				    DlgAlert(STR0007)
				    lRet := .F.
				ElseIf FindEmpCen(M->OO_CDEPCZ,;
				                  PadR(M->OO_EMPRCZ,nTamEmp)+;
				                  PadR(M->OO_UNIDCZ,nTamUnid)+;
				                  PadR(M->OO_CDESCZ,nTamFil))
					DlgAlert(STR0042)//"Empresa já cadastrada como empresa centralizada"
					lRet := .F.
				EndIf
			Else
				If FindEmp(M->OO_CDEPCZ,M->OO_CDESCZ)
				    DlgAlert(STR0007)
				    lRet := .F.
				ElseIf FindEmpCen(M->OO_CDEPCZ,M->OO_CDESCZ)
					DlgAlert(STR0042)//"Empresa já cadastrada como empresa centralizada"
					lRet := .F.
				EndIf
			EndIf
		EndIf
	EndIf

Return lRet
//------------------------------------------------------------
//Retorna todas empresas disponiveis no SM0
//------------------------------------------------------------
/*
	Retorno: aEmpresas[1] - Código do grupo de empresas
			 aEmpresas[2] - Descrição do grupo de empresas
			 aEmpresas[3] - Código da empresa
			 aEmpresas[4] - Descrição da empresa
			 aEmpresas[5] - Código da unidade de negócio
			 aEmpresas[6] - Descrição da unidade de negócio
			 aEmpresas[7] - Código da filial
			 aEmpresas[8] - Descrição da filial
*/
Static Function GetInfoEmp(cGrupo,cEmpresa,cUnid,cFil)
   Local aEmpresas   := {}
   Local aAllCompany := {}
   Local aAllUnit    := {}
   Local aInfFilial  := {}
   Local lFind       := .F.
   Local nI          := 0
   Local cLayout     := ""
   Local cLayoutGrp  := ""
   Local nY          := 0
   Local nX          := 0
   Local nTamEmp     := 0
   Local nTamUnid    := 0
   Local nTamFil     := 0

   //Verifica o grupo de empresas
   SM0->(dbGotop())
   While !SM0->(EOF())
      If !SM0->(Deleted())
         If AllTrim(SM0->M0_CODIGO) == AllTrim(cGrupo)
            aAdd(aEmpresas, AllTrim(SM0->M0_CODIGO))
            aAdd(aEmpresas, AllTrim(SM0->M0_NOME))
            lFind := .T.
            Exit
         EndIf
      EndIf
      SM0->(dbSkip())
   End
   If !lFind
   	aAdd(aEmpresas,"")
   	aAdd(aEmpresas,"")
   EndIf
   //Se estiver com gestão de empresas, verifica a Empresa e Unidade de negócio
   If lGestEmp
      cLayout := FWSM0Layout(cGrupo)
   	//Verifica a Empresa
   	If lFind
   	  If AT("E",cLayout) > 0
      		lFind := .F.
      		aAllCompany := FWAllCompany(cGrupo)
      		For nI := 1 To Len(aAllCompany)
      			If AllTrim(aAllCompany[nI]) == AllTrim(cEmpresa)
      				lFind := .T.
      				aAdd(aEmpresas, AllTrim(aAllCompany[nI]))
               	aAdd(aEmpresas, AllTrim(FWCompanyName(cGrupo,aAllCompany[nI])))
      				Exit
      			EndIf
      		Next nI
      	Else
      	  aAdd(aEmpresas,"")
          aAdd(aEmpresas,"")
      	EndIf
   	EndIf
   	If !lFind
	   	aAdd(aEmpresas,"")
	   	aAdd(aEmpresas,"")
	   EndIf
	   //Verifica a Unidade de negócio
   	If lFind
   	  If AT("U",cLayout) > 0
      		lFind := .F.
      		aAllUnit := FWAllUnitBusiness(cEmpresa,cGrupo)
      		cLayoutGrp := FWSM0Layout(cGrupo)
      		
      		nTamEmp  := 0
      		nTamUnid := 0
      		nTamFil  := 0

				For nY := 1 To Len(cLayoutGrp)
					If SubStr(cLayoutGrp,nY,1) == "E"
						nTamEmp++
					ElseIf SubStr(cLayoutGrp,nY,1) == "U"
						nTamUnid++
					ElseIf SubStr(cLayoutGrp,nY,1) == "F"
						nTamFil++
					EndIf
				Next nY
      		For nI := 1 To Len(aAllUnit)
      			If AllTrim(aAllUnit[nI]) == AllTrim(cUnid)
      				lFind := .T.
      				aAdd(aEmpresas, AllTrim(aAllUnit[nI]))
               	aAdd(aEmpresas, AllTrim(FWUnitName(cGrupo,PadR(cEmpresa,nTamEmp)+PadR(aAllUnit[nI],nTamUnid))))
               	Exit
      			EndIf
      		Next nI
      	Else
      	  aAdd(aEmpresas,"")
          aAdd(aEmpresas,"")
      	EndIf
   	EndIf
   	If !lFind
	   	aAdd(aEmpresas,"")
	   	aAdd(aEmpresas,"")
	   EndIf
	Else
		aAdd(aEmpresas,"")
	   aAdd(aEmpresas,"")
	   aAdd(aEmpresas,"")
	   aAdd(aEmpresas,"")
   EndIf

   //Verifica a Filial
   If lFind
      lFind := .F.
      If lGestEmp
      	cLayout := FWSM0Layout(cGrupo)
			
			nTamEmp  := 0
			nTamUnid := 0
			nTamFil  := 0
			
			For nX := 1 To Len(cLayout)
				If SubStr(cLayout,nX,1) == "E"
					nTamEmp++
				ElseIf SubStr(cLayout,nX,1) == "U"
					nTamUnid++
				ElseIf SubStr(cLayout,nX,1) == "F"
					nTamFil++
				EndIf
			Next nX
			
      	cFil := PadR(cEmpresa,nTamEmp)+PadR(cUnid,nTamUnid)+PadR(cFil,nTamFil)
      EndIf
      SM0->(dbGotop())
      While !SM0->(EOF())
         If !SM0->(Deleted())
            If AllTrim(SM0->M0_CODIGO) == AllTrim(cGrupo) .And. AllTrim(SM0->M0_CODFIL) == AllTrim(cFil)
               aInfFilial := FwArrFilAtu(cGrupo,cFil)
               If Len(aInfFilial) > 0
	               aAdd(aEmpresas, AllTrim(aInfFilial[SM0_FILIAL]))
	               aAdd(aEmpresas, AllTrim(SM0->M0_FILIAL))
	               lFind := .T.
	               Exit
	            EndIf
            EndIf
         EndIf
         SM0->(dbSkip())
      End

      If !lFind
         aAdd(aEmpresas,"")
         aAdd(aEmpresas,"")
      EndIf
   Else
      aAdd(aEmpresas,"")
      aAdd(aEmpresas,"")
   EndIf
Return aEmpresas
//-------------------------------------------------------------------------
//Coleta todas informações de todas empresas
// lError - Enviada por referência. Retorna se houve erro durante processo
// lMrp - Indica se o processo vai ser iniciado pelo MRP.
//-------------------------------------------------------------------------
Function PCPA106GEM(lError,lMrp)
	Local aEmpresas := {}
	Local lError    := .F.
	Local cMsg      := ""
	
	//O processamento desta função foi alterado para Job, pois
	//quando o ambiente possuia mais de um grupo de empresas, 
	//estava apresentando erros na abertura do programa PCPA106;
	StartJob("a106JOBGEM",GetEnvServer(),.T.,cEmpAnt,cFilAnt,lError,lMrp)
	GetGlbVars("JOBGEM",@aEmpresas,@lError,@cMsg)
	ClearGlbValue("JOBGEM")
	If lError .And. !Empty(cMsg)
		DlgAlert( cMsg )
	EndIf
	
Return aEmpresas

Function a106JOBGEM(cEmp,cFil,lError,lMrp)
	Local aEmpresas   := {}
	Local nTamEmp     := 0
	Local nTamUni     := 0
	Local nTamFil     := 0
	Local cAux        := ""
	Local cMsg        := ""

	RpcSetType(3)
	RpcSetEnv(cEmp,cFil)

	SM0->(dbGotop())
	While !SM0->(EOF())
		If !SM0->(Deleted())
			cAux  := If(Empty(SM0->M0_LEIAUTE),"FF",SM0->M0_LEIAUTE)
			nTamEmp     := 0
			nTamUni     := 0
			nTamFil     := 0

			While !Empty(cAux)
				If Substr(cAux,1,1)     == "E"
					nTamEmp++
				ElseIf Substr(cAux,1,1) == "U"
					nTamUni++
				ElseIf Substr(cAux,1,1) == "F"
					nTamFil++
				EndIf
				cAux := Substr(cAux,2)
			End
			aAdd(aEmpresas, {'',SM0->M0_CODIGO,SM0->M0_CODFIL,AllTrim(SM0->M0_NOME),AllTrim(SM0->M0_FILIAL)})
		EndIf
		SM0->(dbSkip())
	End

	lError := !VerificaInteg(@aEmpresas,lMrp,@cMsg)
	
	PutGlbVars("JOBGEM",aEmpresas,lError,cMsg)
Return

//------------------------------------------------------------
//Monta array com informação de empresa removendo as repetidas
//------------------------------------------------------------
Static Function GetDistEmp(aEmpresas)
      Local nI, nJ
      Local lAchou
      Local aEmp := {}

      For nI := 1 To Len(aEmpresas)
            lAchou := .F.
            If !Empty(aEmpresas[nI][2])

                  For nJ := 1 To Len(aEmp)
                        If AllTrim(aEmp[nJ][1]) == AllTrim(aEmpresas[nI][2])
                             lAchou := .T.
                             Exit
                        EndIf
                  Next

                  If !lAchou
                        aAdd(aEmp,{aEmpresas[nI][2],aEmpresas[nI][3]})
                  EndIf

            EndIf
      Next
Return aEmp
//------------------------------------------------------------
/*Coleta somente as empresas referentes ao grupo do MRP. Se
não possuir grupo, retorna true e continua o processo normal*/
//------------------------------------------------------------
Static Function GetGEMRP(cEmpresaX,cFilialX,aGEMrp)

	Local aFilInf := {}

	aGEMrp      := {}
	cSeek := ""

	dbSelectArea("SX2")
	If SX2->(dbSeek("SOP"))
		dbSelectArea("SOP")
		If fIsCorpManage()
			aFilInf := FwArrFilAtu(cEmpresaX,cFilialX)
			If Len(aFilInf) < 1
				Return .F.
			EndIf
			SOP->(dbSetOrder(3))
			If SOP->(dbSeek(xFilial("SOP")+CorValFld(cEmpresaX,"OP_CDEPCZ")+CorValFld(aFilInf[SM0_EMPRESA],"OP_EMPRCZ")+CorValFld(aFilInf[SM0_UNIDNEG],"OP_UNIDCZ")+CorValFld(aFilInf[SM0_FILIAL],"OP_CDESCZ")))
				cSeek := AllTrim(xFilial("SOP"))+AllTrim(cEmpresaX)+AllTrim(aFilInf[SM0_EMPRESA])+AllTrim(aFilInf[SM0_UNIDNEG])+AllTrim(aFilInf[SM0_FILIAL])
				While AllTrim(SOP->OP_FILIAL)+AllTrim(SOP->OP_CDEPCZ)+AllTrim(SOP->OP_EMPRCZ)+AllTrim(SOP->OP_UNIDCZ)+AllTrim(SOP->OP_CDESCZ) == cSeek
					aAdd(aGEMrp,{OP_CDEPCZ,AllTrim(OP_EMPRCZ)+AllTrim(OP_UNIDCZ)+AllTrim(OP_CDESCZ),OP_CDEPGR,AllTrim(OP_EMPRGR)+AllTrim(OP_UNIDGR)+AllTrim(OP_CDESGR)})
					SOP->(dbSkip())
				End
				Return .F.
			Else
				SOP->(dbSetOrder(4))
				If SOP->(dbSeek(xFilial("SOP")+CorValFld(cEmpresaX,"OP_CDEPGR")+CorValFld(aFilInf[SM0_EMPRESA],"OP_CDESGR")+CorValFld(aFilInf[SM0_UNIDNEG],"OP_UNIDGR")+CorValFld(aFilInf[SM0_FILIAL],"OP_CDESGR")))

					cSeek := SOP->OP_FILIAL+OP_CDEPCZ+OP_EMPRCZ+OP_UNIDCZ+OP_CDESCZ

					SOP->(dbSetOrder(3))
					SOP->(dbSeek(cSeek))

					While SOP->OP_FILIAL+OP_CDEPCZ+OP_EMPRCZ+OP_UNIDCZ+OP_CDESCZ == cSeek
						aAdd(aGEMrp,{OP_CDEPCZ,AllTrim(OP_EMPRCZ)+AllTrim(OP_UNIDCZ)+AllTrim(OP_CDESCZ),OP_CDEPGR,AllTrim(OP_EMPRGR)+AllTrim(OP_UNIDGR)+AllTrim(OP_CDESGR)})
						SOP->(dbSkip())
					End
					Return .F.
				Else
					Return .T.
				EndIf
			EndIf
		Else
			SOP->(dbSetOrder(1))
			If SOP->(dbSeek(xFilial("SOP")+CorValFld(cEmpresaX,"OP_CDEPCZ")+CorValFld(cFilialX,"OP_CDESCZ")))
				cSeek := AllTrim(xFilial("SOP"))+AllTrim(cEmpresaX)+AllTrim(cFilialX)
				While AllTrim(SOP->OP_FILIAL)+AllTrim(SOP->OP_CDEPCZ)+AllTrim(SOP->OP_CDESCZ) == cSeek
					aAdd(aGEMrp,{OP_CDEPCZ,OP_CDESCZ,OP_CDEPGR,OP_CDESGR})
					SOP->(dbSkip())
				End
				Return .F.
			Else
				SOP->(dbSetOrder(2))
				If SOP->(dbSeek(xFilial("SOP")+CorValFld(cEmpresaX,"OP_CDEPGR")+CorValFld(cFilialX,"OP_CDESGR")))

					cSeek := SOP->OP_FILIAL+OP_CDEPCZ+OP_CDESCZ

					SOP->(dbSetOrder(1))
					SOP->(dbSeek(cSeek))

					While SOP->OP_FILIAL+OP_CDEPCZ+OP_CDESCZ == cSeek
						aAdd(aGEMrp,{OP_CDEPCZ,OP_CDESCZ,OP_CDEPGR,OP_CDESGR})
						SOP->(dbSkip())
					End
					Return .F.
				Else
					Return .T.
				EndIf
			EndIf
		EndIf
	Else
		Return .T.
	EndIf

Return .F.
//------------------------------------------------------------
/*Filtra a array de empresas utilizando somente as empresas do
grupo de empresas MRP*/
//------------------------------------------------------------
Static Function RegeraEmp(aMrp,aEmpresas)
	Local nI := 1
	Local nJ
	Local cGrupoEMP := ""
	Local cGrupoMRP := ""
	Local lAchou := .F.

	While nI <= Len(aEmpresas)
		//For nI := 1 To Len(aEmpresas)
		lAchou := .F.
		cGrupoEMP := AllTrim(aEmpresas[nI][2])+AllTrim(aEmpresas[nI][3])
		For nJ := 1 To Len(aMrp)
			cGrupoMRP := AllTrim(aMrp[nJ][3])+AllTrim(aMrp[nJ][4])
			If cGrupoEMP == cGrupoMRP
			    lAchou := .T.
			    Exit
			EndIf
		Next

		If cGrupoEMP == AllTrim(aMrp[1][1])+AllTrim(aMrp[1][2])
			lAchou := .T.
		EndIf

		If !lAchou
			aDel(aEmpresas,nI)
			aSize(aEmpresas,Len(aEmpresas)-1)
		Else
			nI++
		EndIf

		//conout("tamanho empresas:"+Str(Len(aEmpresas)))
		//conout("nI:"+Str(nI))
	End

Return Nil

//------------------------------------------------------------
/*Verifica se a tabela existe e esta compartilhada*/
//------------------------------------------------------------
Static Function VerifTabl(cEmpX,cTab,aTab,cMsg)
	Local lRet := .T.

	aTab := {}
	If SX2->(dbSeek(cTab))
	    aAdd(aTab,{cEmpX,SX2->X2_ARQUIVO})
	    If AllTrim(SX2->X2_MODO) == "E" .Or. AllTrim(X2_MODOUN) == "E" .Or. AllTrim(X2_MODOEMP) == "E"
			//DlgAlert( STR0031 + " " + cEmpX + " " + STR0035 + " " + cTab +  " " + STR0036)//"A empresa" x "não esta usando a tabela" x "compartilhada."
			cMsg := STR0031 + " " + cEmpX + " " + STR0035 + " " + cTab +  " " + STR0036 //"A empresa" x "não esta usando a tabela" x "compartilhada."
			lRet := .F.
	    EndIf
	Else
	    aAdd(aTab,{cEmpX,""})
	    //DlgAlert( STR0031 + " " + cEmpX + " " + STR0037 + " " + cTab +  ". " + STR0038  )//"A empresa" x "não possui tabela" x ". Atualize o dicionário."
	    cMsg := STR0031 + " " + cEmpX + " " + STR0037 + " " + cTab +  ". " + STR0038 //"A empresa" x "não possui tabela" x ". Atualize o dicionário."
	    lRet := .F.
	EndIf

Return lRet
//------------------------------------------------------------
/*Verifica compartilhamento entre tabelas*/
//------------------------------------------------------------
Static Function VerifComp(cTabela,aTab,cMsg)
	Local cTab := aTab[1][1]
	Local cArq := aTab[1][2]
	Local lRet := .T.
	Local nI

	For nI := 1 To Len(aTab)
	    If cArq != aTab[nI][2]
			lRet := .F.
			//DlgAlert( STR0031 + " " + aTab[nI][1] + " " + STR0040 + " " + cTabela + " " + STR0041 + " " + cTab + ". " + STR0039 )//"A empresa" x "possui divergência no prefixo na tabela" X "quando comparado com a empresa" Y ". Atualize o prefixo de todas empresas para utilizar este cadastro."
			cMsg := STR0031 + " " + aTab[nI][1] + " " + STR0040 + " " + cTabela + " " + STR0041 + " " + cTab + ". " + STR0039 //"A empresa" x "possui divergência no prefixo na tabela" X "quando comparado com a empresa" Y ". Atualize o prefixo de todas empresas para utilizar este cadastro."
			Exit
	    EndIf
	Next

Return lRet
//------------------------------------------------------------
/*Coleta informações das empresas para posteriormente verificar
se estão integradas entre si*/
//------------------------------------------------------------
Static Function VerificaInteg(aEmpresas,lMrp,cMsg)
	Local nI, nJ
	Local lRet  := .T.
	Local lFail := .F.
	Local aTabSOO,aTabSOP,aTabSOQ,aTabSOR,aTabSOS,aTabSOT,aTabSOU,aTabSOV,aTabSB1,aTabSGI
	Local cEmpAtual   := cEmpAnt
	Local cFilAtual   := cFilAnt
	Local aDistEmp, aMrp

	If lMrp
		If GetGEMRP(cEmpAtual,cFilAtual,@aMrp)
			Return .T.
		Else
			RegeraEmp(aMrp,@aEmpresas)
		EndIf
	EndIf

	aDistEmp := GetDistEmp(aEmpresas)

	For nI := 1 To Len(aDistEmp)
		//RpcClearEnv()
		//RpcSetType(3)
		//RpcSetEnv(aDistEmp[nI][1], aDistEmp[nI][2])
		A107AltEmp(aDistEmp[nI][1], aDistEmp[nI][2])

		dbSelectArea("SX2")

		lFail := .F.

		//Valida exclusividade de tabelas e impede se for pelo proceso MRP
		//-----------------------------------------------------------------
		If !lFail
			SX2->(dbSeek("SB1"))
			For nJ := 1 To Len(aEmpresas)
				//If AllTrim(SuperGetMV("MV_ARQPROD", .F., "SB1",aEmpresas[nJ][3])) == "SBZ"
				//	aEmpresas[nJ][1] := SX2->X2_ARQUIVO+aEmpresas[nJ][2]+aEmpresas[nJ][3]
				//	lFail:= .T.
				//EndIf
	
				If AllTrim(aEmpresas[nJ][2]) == AllTrim(aDistEmp[nI][1])
					aEmpresas[nJ][1] := SX2->X2_ARQUIVO

					//Se a tabela SB1 estiver exclusiva, não será possivel utiliza-la no MRP
					If AllTrim(SX2->X2_MODO) == "E" .Or. AllTrim(SX2->X2_MODOUN) == "E" .Or. AllTrim(SX2->X2_MODOEMP) == "E"
						//PrintVar(aEmpresas[nJ][2] + " " + AllTrim(SX2->X2_MODO) + " " + AllTrim(SX2->X2_MODOUN) + " " + AllTrim(SX2->X2_MODOEMP))
						aEmpresas[nJ][1] := SX2->X2_ARQUIVO+aEmpresas[nJ][2]+aEmpresas[nJ][3]
						lFail:= .T.
					EndIf
				EndIf
			Next
		EndIf

		If lMrp .And. lFail
			lRet := .F.
		EndIf

		//-----------------------------------------------------------------

		If !VerifTabl(aDistEmp[nI][1],"SOO",@aTabSOO,@cMsg)
			lRet := .F.
			Exit
		EndIf

		If !VerifTabl(aDistEmp[nI][1],"SOP",@aTabSOP,@cMsg)
			lRet := .F.
			Exit
		EndIf

		If !VerifTabl(aDistEmp[nI][1],"SOQ",@aTabSOQ,@cMsg)
			lRet := .F.
			Exit
		EndIf

		If !VerifTabl(aDistEmp[nI][1],"SOR",@aTabSOR,@cMsg)
			lRet := .F.
			Exit
		EndIf

		If !VerifTabl(aDistEmp[nI][1],"SOS",@aTabSOS,@cMsg)
			lRet := .F.
			Exit
		EndIf

		If !VerifTabl(aDistEmp[nI][1],"SOT",@aTabSOT,@cMsg)
			lRet := .F.
			Exit
		EndIf

		If !VerifTabl(aDistEmp[nI][1],"SOU",@aTabSOU,@cMsg)
			lRet := .F.
			Exit
		EndIf

		If !VerifTabl(aDistEmp[nI][1],"SOV",@aTabSOV,@cMsg)
			lRet := .F.
			Exit
		EndIf
		
		If lMrp
			If !VerifTabl(aDistEmp[nI][1],"SB1",@aTabSB1,@cMsg)
				lRet := .F.
				Exit
			EndIf
			If !VerifTabl(aDistEmp[nI][1],"SGI",@aTabSGI,@cMsg)
				lRet := .F.
				Exit
			EndIf
		EndIf
	Next

	//PrintVar(aEmpresas)

	If lRet .And. !VerifComp("SOO",aTabSOO,@cMsg)
	    lRet := .F.
	EndIf

	If lRet .And. !VerifComp("SOP",aTabSOP,@cMsg)
	    lRet := .F.
	EndIf

	If lRet .And. !VerifComp("SOQ",aTabSOQ,@cMsg)
	    lRet := .F.
	EndIf

	If lRet .And. !VerifComp("SOR",aTabSOR,@cMsg)
	    lRet := .F.
	EndIf

	If lRet .And. !VerifComp("SOS",aTabSOS,@cMsg)
	    lRet := .F.
	EndIf

	If lRet .And. !VerifComp("SOT",aTabSOT,@cMsg)
	    lRet := .F.
	EndIf

	If lRet .And. !VerifComp("SOU",aTabSOU,@cMsg)
	    lRet := .F.
	EndIf

	If lRet .And. !VerifComp("SOV",aTabSOV,@cMsg)
	    lRet := .F.
	EndIf
	
	If lMrp
		If lRet .And. !VerifComp("SB1",aTabSB1,@cMsg)
			lRet := .F.
		EndIf
		If lRet .And. !VerifComp("SGI",aTabSGI,@cMsg)
			lRet := .F.
		EndIf
	EndIf

	//RpcClearEnv()
	//RpcSetType(3)
	//RpcSetEnv(cEmpAtual, cFilAtual)
	A107AltEmp(cEmpAtual, cFilAtual)

Return lRet
//----------------------------------------------
Static Function PrintVar(xVar,nNivel)
	Local nI
	Default nNivel := 0

	If nNivel == 0
		conout(" ")
		conout("[PrintVar]")
	EndIf

	If ValType(xVar) == "A"
		conout(Space(nNivel*2)+"array(")
		For nI := 1 To Len(xVar)
			PrintVar(xVar[nI],nNivel+1)
		Next
		conout(Space(nNivel*2)+")")
	Else
		If ValType(xVar) == "N"
			xVar := AllTrim(Str(xVar))
			conout(Space(nNivel*2)+xVar)
		Else
			conout(Space(nNivel*2)+"'"+xVar+"'")
		EndIf
	EndIf
Return .T.

/*-------------------------------------------------------------------*/
/*/{Protheus.doc} PCPA106ZOM
Função de zoom (F3) para o campo Empresa deste programa.

@author Lucas Konrad França
@since 09/07/2015
@version P12
/*/
/*-------------------------------------------------------------------*/
Function PCPA106ZOM()
   Local aReturn := {}
   If nOpcao == 3
	   aReturn := DialogEmp()
	   If aReturn[1]
	   	If !aReturn[2]
		      DlgAlert(STR0042)
		   EndIf
	   Else
	      DlgAlert(STR0007)
	   EndIf
	EndIf
Return .T.

/*-------------------------------------------------------------------*/
/*/{Protheus.doc} PCPA106DEN
Retorna a descrição dos campos para exibição em tela.

@param cCampo -> Campo que irá receber a descrição

@author Lucas Konrad França
@since 13/07/2015
@version P12
/*/
/*-------------------------------------------------------------------*/
Function PCPA106DEN(cCampo)
	Local cDescricao := ""
	Local nTamEmp  := 0
	Local nTamUnid := 0
	Local nTamFil  := 0
	Local nX       := 0
	Local cLayout  := ""
	
	If !Empty(SOO->OO_CDEPCZ)
		cLayout := FWSM0Layout(SOO->OO_CDEPCZ)
	EndIf
         
   nTamEmp  := 0
   nTamUnid := 0
   nTamFil  := 0
	 For nX := 1 To Len(cLayout)
	    If SubStr(cLayout,nX,1) == "E"
	       nTamEmp++
	    ElseIf SubStr(cLayout,nX,1) == "U"
	       nTamUnid++
	    ElseIf SubStr(cLayout,nX,1) == "F"
	       nTamFil++
	    EndIf
	 Next nX

	Do Case
		Case AllTrim(cCampo) == "OO_DSEPCZ"
			If !Empty(SOO->OO_CDEPCZ)
				cDescricao := FWGrpName(SOO->OO_CDEPCZ)
			EndIf
		Case AllTrim(cCampo) == "OO_DSEMPR"
			If !Empty(SOO->OO_CDEPCZ) .And. !Empty(SOO->OO_EMPRCZ)
				cDescricao := FWCompanyName(SOO->OO_CDEPCZ,PadR(SOO->OO_EMPRCZ,nTamEmp))
			EndIf
		Case AllTrim(cCampo) == "OO_DSUNID"
			If !Empty(SOO->OO_CDEPCZ) .And. !Empty(SOO->OO_EMPRCZ) .And. !Empty(SOO->OO_UNIDCZ)
				cDescricao := FWUnitName(SOO->OO_CDEPCZ,;
				                         PadR(SOO->OO_EMPRCZ,nTamEmp)+;
				                         PadR(SOO->OO_UNIDCZ,nTamUnid))
			EndIf
		Case AllTrim(cCampo) == "OO_DSESCZ"
			If (lGestEmp .And. !Empty(SOO->OO_CDEPCZ) .And. !Empty(SOO->OO_EMPRCZ) .And. !Empty(SOO->OO_UNIDCZ) .And. !Empty(SOO->OO_CDESCZ)) .Or. ;
			   (!lGestEmp .And. !Empty(SOO->OO_CDEPCZ) .And. !Empty(SOO->OO_CDESCZ))
				IF lGestEmp
					cDescricao := FWFilialName(SOO->OO_CDEPCZ,;
					                           PadR(SOO->OO_EMPRCZ,nTamEmp)+;
					                           PadR(SOO->OO_UNIDCZ,nTamUnid)+;
					                           PadR(SOO->OO_CDESCZ,nTamFil))
				Else
					cDescricao := FWFilialName(SOO->OO_CDEPCZ,SOO->OO_CDESCZ)
				EndIf
			EndIf
	End Case

Return cDescricao

/*-------------------------------------------------------------------*/
/*/{Protheus.doc} PCPA106TES
Exibe tela de manutenção dos campos OO_TS e OO_TE

@param nOpc -> Ação que está sendo realizada.

@author Lucas Konrad França
@since 13/07/2015
@version P12
/*/
/*-------------------------------------------------------------------*/
Function PCPA106TES(nOpc)
	Local oDlgTes, oTesEntr, oTesSaid
	Local nI         := 0
	Local lDifGrup   := .F.
	Local cGrupBkp   := ""
	Local nWidthTela := 0
	Local nPosBtnCnl := 0
	Local nPosBtnOk  := 0

	Private cTesSaid := ""
	Private cTesEntr := ""

	If nOpc == 2
		cTesSaid := SOO->OO_TS
		cTesEntr := SOO->OO_TE
	Else
		cTesSaid := M->OO_TS
		cTesEntr := M->OO_TE
	EndIf

	For nI := 1 To Len(aTempSelec)
		If !lDifGrup .And. (AllTrim(cGrupBkp) != AllTrim(aTempSelec[nI][2]) .Or. AllTrim(aTempSelec[nI][2]) != AllTrim(M->OO_CDEPCZ) )
         If nI == 1 .And. AllTrim(aTempSelec[nI][2]) == AllTrim(M->OO_CDEPCZ)
            cGrupBkp := aTempSelec[nI][2]
			Else
				lDifGrup := .T.
			EndIf
		EndIf
	Next nI

	If nOpc != 3 .And. nOpc != 4
		lDifGrup := .T.
	EndIf

	If lDifGrup
		nWidthTela := 180
		nPosBtnOk  := 24
		nPosBtnCnl := 54
	Else
		nWidthTela := 250
		nPosBtnOk  := 66
		nPosBtnCnl := 96
	EndIf

	DEFINE MSDIALOG oDlgTes TITLE STR0048 FROM 0,0 TO 95,nWidthTela PIXEL //"TES Entrada/Saída"

	@ 05,05 Say STR0047 Of oDlgTes Pixel //"TES Entrada:"
   @ 03,41 MSGET oTesEntr VAR cTesEntr SIZE 40,8 OF oDlgTes PIXEL NO BORDER F3 "SF4" VALID valTes(cTesEntr,"E") WHEN (nOpc == 3 .Or. nOpc == 4) PICTURE "@!"
   If !lDifGrup
   	@ 03,85 BUTTON STR0045/*"Validar"*/ SIZE 37,10 PIXEL OF oDlgTes ACTION validTes("E")
   EndIf

   @ 18,05 Say STR0046 Of oDlgTes Pixel //"TES Saida:"
   @ 16,41 MSGET oTesSaid VAR cTesSaid SIZE 40,8 OF oDlgTes PIXEL NO BORDER F3 "SF4" VALID valTes(cTesSaid,"S") WHEN (nOpc == 3 .Or. nOpc == 4) PICTURE "@!"
   If !lDifGrup
   	@ 16,85 BUTTON STR0045/*"Validar"*/ SIZE 37,10 PIXEL OF oDlgTes ACTION validTes("S")
   EndIf

   DEFINE SBUTTON FROM 30,nPosBtnOk  TYPE 1 ACTION (confirmTes(cTesEntr,cTesSaid,oDlgTes,nOpc)) ENABLE OF oDlgTes
   DEFINE SBUTTON FROM 30,nPosBtnCnl TYPE 2 ACTION (oDlgTes:End()) ENABLE OF oDlgTes

   ACTIVATE DIALOG oDlgTes CENTERED

Return Nil

/*-------------------------------------------------------------------*/
/*/{Protheus.doc} valTes
Faz a validação do campo TES

@param cTes -> Código do TES
@param cOperacao -> TES 'E'ntrada ou 'S'aida

@author Lucas Konrad França
@since 13/07/2015
@version P12
/*/
/*-------------------------------------------------------------------*/
Static Function valTes(cTes,cOperacao)
	Local lRet := .T.
	If !Empty(cTes)
		If !ExistCPO("SF4",cTes)
			lRet := .F.
		EndIf
		If lRet
			If !MaAvalTes(cOperacao,cTes)
				lRet := .F.
			EndIf
		EndIf
	EndIf
	If lRet
		If cOperacao == "E"
			M->OO_TE := cTes
		Else
			M->OO_TS := cTes
		EndIf
	EndIf
Return lRet

/*-------------------------------------------------------------------*/
/*/{Protheus.doc} confirmTes
Faz a confirmação do campo TES

@param cTes -> Código do TES
@param cOperacao -> TES 'E'ntrada ou 'S'aida

@author Lucas Konrad França
@since 13/07/2015
@version P12
/*/
/*-------------------------------------------------------------------*/
Static Function confirmTes(cTesE,cTesS,oDlgTes,nOpc)
	If nOpc == 3 .Or. nOpc == 4
		If !valTes(cTesE,"E")
			Return .F.
		EndIf
		If !valTes(cTesS,"S")
			Return .F.
		EndIf
		M->OO_TS := cTesS
		M->OO_TE := cTesE
	EndIf
	oDlgTes:End()
Return .T.

/*-------------------------------------------------------------------*/
/*/{Protheus.doc} delTabMrp
Limpa as tabelas de processamento do MRP

@author Lucas Konrad França
@since 27/07/2016
@version P12
/*/
/*-------------------------------------------------------------------*/
Function PCP106DMRP()
Local cDelete := ""

If MSGYESNO(STR0065, STR0066) //"Deseja excluir todos os registros do processamento do MRP?" # "Atenção" 
	cDelete := " DELETE FROM "+RetSqlName("SOQ")
	cDelete += " WHERE OQ_FILIAL = '"+xFilial("SOQ")+"' "
	TCSQLExec(cDelete)
	
	cDelete := " DELETE FROM "+RetSqlName("SOR")
	cDelete += " WHERE OR_FILIAL = '"+xFilial("SOR")+"' "
	TCSQLExec(cDelete)
	
	cDelete := " DELETE FROM "+RetSqlName("SOS")
	cDelete += " WHERE OS_FILIAL = '"+xFilial("SOS")+"' "
	TCSQLExec(cDelete)
	
	cDelete := " DELETE FROM "+RetSqlName("SOT")
	cDelete += " WHERE OT_FILIAL = '"+xFilial("SOT")+"' "
	TCSQLExec(cDelete)
	
	cDelete := " DELETE FROM "+RetSqlName("SOV")
	cDelete += " WHERE OV_FILIAL = '"+xFilial("SOV")+"' "
	TCSQLExec(cDelete)
	
	MSGINFO(STR0064,"") //"Exclusão efetuada com sucesso"
EndIf

Return .T.

/*-------------------------------------------------------------------*/
/*/{Protheus.doc} PCP106CMPS
Retorna os campos que deverão ser exibidos

@author Samantha Preima
@since 17/01/2017
@version P12
/*/
/*-------------------------------------------------------------------*/
Static Function PCP106CMPS()
Local aCampos := {}

dbSelectArea("SX3")
SX3->(dbSetOrder(1))
If SX3->(dbSeek("SOO"))
	While SX3->(!Eof()) .And. SX3->(x3_arquivo) == "SOO"
		If X3USO(SX3->x3_usado)
			If (!lGestEmp .And. !AllTrim(SX3->x3_campo) $ "OO_EMPRCZ|OO_UNIDCZ|OO_TS|OO_TE|OO_DSEMPR|OO_DSUNID") .Or. (lGestEmp .And. !AllTrim(SX3->x3_campo) $ "OO_TS|OO_TE")
				aAdd(aCampos,ALLTRIM(SX3->x3_campo))
			EndIf
		EndIf
		SX3->(dbSkip())
	EndDo
EndIf

Return aCampos