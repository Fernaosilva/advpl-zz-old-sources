#INCLUDE "JURA120.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "FWMVCDEF.CH"

#Define COD    1
#Define CODPAI 2
#Define DESC   3
#Define RAIZ   4
#Define USADO  5
#Define TIPO   6

#DEFINE INCLUIR    1
#DEFINE ALTERAR    2
#DEFINE EXCLUIR    3
#DEFINE SALVAR     4
#DEFINE CANCELAR   5
#DEFINE OK 				 6
#DEFINE VISUALIZAR 1

Function JURA120()
Local oDlg, oBtnInc, oBtnAlt, oBtnDel, oBtnSav, oBtnCan, oBtOk, oView, oTree
Local aSize := FwGetDialogSize(oMainWnd)
Local aBtnBar
Local lContinua := .F.

If lContinua 

	Private cCodAtual

	DEFINE MSDIALOG oDlg TITLE STR0011 FROM aSize[1], aSize[2] TO aSize[3], aSize[4] OF oDlg PIXEL Style DS_MODALFRAME // "Grupos de Revisores de TS"
		oPnlT := tPanel():New(0,0,"",oDlg,,,,,,0,25)
		oPnlA := tPanel():New(0,0,"",oDlg,,,,,,0,0)
		
		oPnlT:Align := CONTROL_ALIGN_TOP
		oPnlA:Align := CONTROL_ALIGN_ALLCLIENT

		oPnlT:ReadClientCoors(.T.,.T.)
		oPnlA:ReadClientCoors(.T.,.T.)
		
		oSpl := tSplitter():Create(oPnlA)
		oSpl:setOrient(2)
		oSpl:SetOpaqueResize(.T.)
		oSpl:Align := CONTROL_ALIGN_ALLCLIENT

		oPnlFldL := tPanel():New(0,0,"",oSpl,,,,,,100,0,,.T.)
		oPnlFldA := tPanel():New(0,0,"",oSpl,,,,,,0,0,,.T.)

		oPnlFldL:Align := CONTROL_ALIGN_LEFT
		oPnlFldA:Align := CONTROL_ALIGN_ALLCLIENT

		oPnlFldL:ReadClientCoors(.T.,.T.)
		oPnlFldA:ReadClientCoors(.T.,.T.)
		
		//**************************************   Tree  **************************************************
		oTree := DbTree():New( 0, 0, 0, 0, oPnlFldL,,, .T. )
		oTree:Align 	   := CONTROL_ALIGN_ALLCLIENT
		oTree:BCHANGE 	 := {|| }
		oTree:BLDBLCLICK := {|| }
		oTree:BLCLICKED  := {|| SetNTM(oTree, oView, aCods), cCodAtual := NTM->NTM_COD}

		aCods := AtuTree(oTree)
		SetNTM(oTree, , aCods)
		oView := CriaViewNTM(oPnlFldA)
		//*************************************  Fim Tree  ************************************************

		//************************************   oPnlFldA  ************************************************
			
		//***********************************  Fim oPnlFldA  **********************************************

		//**************************************  Botões  *************************************************
		aBtnBar := Array(6)
		Define BUTTONBAR oBar SIZE 25,25 TOP OF oPnlT
	  DEFINE BUTTON aBtnBar[INCLUIR]  RESOURCE "ADICIONAR_001" OF oBar ACTION oView := Acao(oView, oPnlFldA, OP_INCLUIR, @aBtnBar, oTree) TOOLTIP STR0003 // "Incluir"
	  DEFINE BUTTON aBtnBar[ALTERAR]  RESOURCE "ALTERA.PNG" 	 OF oBar ACTION oView := Acao(oView, oPnlFldA, OP_ALTERAR, @aBtnBar, oTree) TOOLTIP STR0004 // "Alterar"
	  DEFINE BUTTON aBtnBar[EXCLUIR]  RESOURCE "EXCLUIR.PNG" 	 OF oBar ACTION oView := Acao(oView, oPnlFldA, OP_EXCLUIR, @aBtnBar, oTree) TOOLTIP STR0005 // "Excluir"
		DEFINE BUTTON aBtnBar[SALVAR]   RESOURCE "OK.PNG"    		 OF oBar ACTION oView := Salvar(oView, oPnlFldA, @aBtnBar, oTree, @aCods)   TOOLTIP STR0015 When .F. // OK
		DEFINE BUTTON aBtnBar[CANCELAR] RESOURCE "CANCEL.PNG"    OF oBar ACTION oView := Acao(oView, oPnlFldA, VISUALIZAR, @aBtnBar, oTree) TOOLTIP STR0016 When .F. // Cancelar
	  DEFINE BUTTON aBtnBar[OK]       RESOURCE "FINAL.PNG" 	   OF oBar ACTION Eval({||oDlg:End()}) 											 					 				TOOLTIP STR0007 // "Sair"
		//************************************  Fim Botões  ************************************************

	ACTIVATE MSDIALOG oDlg CENTER 
	
Else 
	MsgInfo(STR0020)
EndIf

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} BtnsAlteracao(lAlteracao, aBtnBar)
Função utilizada para controlar os botões de ação.
Uso Geral.

@Param	lAlteracao	Indica se esta em alteração.
@Param	aBtnBar			Array com todos os botões da barra de botões.

@author Felipe Bonvicini Conti
@since 16/03/11
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function BtnsAlteracao(lAlteracao, aBtnBar)

	aBtnBar[INCLUIR]:bWhen  := {|| !(lAlteracao)}
	aBtnBar[ALTERAR]:bWhen  := {|| !(lAlteracao)}
	aBtnBar[EXCLUIR]:bWhen  := {|| !(lAlteracao)}
	aBtnBar[SALVAR]:bWhen   := {|| lAlteracao}
	aBtnBar[CANCELAR]:bWhen := {|| lAlteracao}

	aBtnBar[INCLUIR]:Refresh()
	aBtnBar[ALTERAR]:Refresh()
	aBtnBar[EXCLUIR]:Refresh()
	aBtnBar[SALVAR]:Refresh()
	aBtnBar[CANCELAR]:Refresh()

Return NIL

Static Function AtuTree(oTree)
Local aArea   := GetArea()
Local cResQRY := GetNextAlias()
Local cQry    := ""
Local aCods   := {}
Local nI      := 0
Local nPrimeiro
  
	oTree:Reset()
	oTree:BeginUpdate()

	cQry := " SELECT NTM.NTM_COD, NTM.NTM_CGPAI, NTM.NTM_DESC, 'Grupo' TP " + CRLF
	cQry += "   FROM " + RetSqlName("NTM") + " NTM " + CRLF
	cQry += "  WHERE NTM.D_E_L_E_T_ = ' ' " + CRLF
	cQry += "    AND NTM.NTM_FILIAL = '" + xFilial("NTL") + "' " + CRLF
	cQry += "  UNION ALL " + CRLF
	cQry += " SELECT NTL.NTL_CPART, NTM.NTM_COD, RTRIM(NTM.NTM_DESC) + ' - ' + RD0.RD0_NOME, 'Part' TP " + CRLF
	cQry += "   FROM " + RetSqlName("NTM") + " NTM JOIN " + RetSqlName("NTL") + " NTL " + CRLF
	cQry += " 										ON NTM.NTM_COD = NTL.NTL_CGRUPO " + CRLF
	cQry += " 				   				 AND NTL.D_E_L_E_T_ = ' ' " + CRLF
	cQry += " 				   				 AND NTL.NTL_FILIAL = '" + xFilial("NTL") + "' " + CRLF
	cQry += " 			      			JOIN " + RetSqlName("RD0") + " RD0 " + CRLF
	cQry += " 									  ON NTL.NTL_CPART = RD0.RD0_CODIGO " + CRLF
	cQry += " 				   				 AND NTL.D_E_L_E_T_ = ' ' " + CRLF
	cQry += " 				   				 AND NTL.NTL_FILIAL = '" + xFilial("NTL") + "' " + CRLF
	cQry += "  WHERE NTM.D_E_L_E_T_ = ' ' " + CRLF
	cQry += "    AND NTM.NTM_FILIAL = '" + xFilial("NTL") + "' "

	cQry := ChangeQuery(cQry)
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),cResQRY,.T.,.T.)

	While !(cResQRY)->(EOF())
		
		nI += 1

		aAdd(aCods, { (cResQRY)->NTM_COD, (cResQRY)->NTM_CGPAI, AllTrim((cResQRY)->NTM_DESC), .F., .F., AllTrim((cResQRY)->TP) } )

		If (AllTrim((cResQRY)->NTM_COD) == (cResQRY)->NTM_CGPAI) .And. (cResQRY)->TP == 'Grupo'
		  oTree:AddItem((cResQRY)->NTM_DESC,(cResQRY)->NTM_COD,"ENABLE_MDI","ENABLE_MDI",,,1)
		  aCods[nI][RAIZ]  := .T.
		  aCods[nI][USADO] := .T.
		  nPrimeiro := nI
		EndIf
		
		(cResQRY)->(dbSkip())
	End

	For nI := 1 To LEN(aCods)
		IF !aCods[nI][USADO] .And. !aCods[nI][RAIZ] .And. oTree:TreeSeek(aCods[nI][CODPAI])
	    oTree:AddItem(aCods[nI][DESC],aCods[nI][COD],"ENABLE_MDI","ENABLE_MDI",,,2)
	    oTree:ChangePrompt(aCods[nI][DESC], aCods[nI][COD])
	    aCods[nI][USADO] := .T.
		EndIF
	Next

  oTree:TreeSeek(aCods[nPrimeiro][COD]) // Retorna ao primeiro nível

	oTree:EndUpdate()

	dbSelectArea(cResQRY)
	(cResQRY)->(dbCloseArea())
	RestArea(aArea)

Return aCods

Static Function Modeldef()
Local oModel     := NIL
Local oStructNTM := FWFormStruct( 1, "NTM" )

	oModel:= MPFormModel():New( "JURA120", /*Pre-Validacao*/, /*Pos-Validacao*/, /*Commit*/,/*Cancel*/)
	oModel:AddFields( "NTMMASTER", NIL, oStructNTM, /*Pre-Validacao*/, /*Pos-Validacao*/ )
	oModel:SetDescription( STR0012 ) // "Modelo de Dados Grupos de Revisores de TS"
	oModel:GetModel( "NTMMASTER" ):SetDescription( STR0013 ) // "Dados Grupos de Revisores de TS"

	JurSetRules( oModel, "NTMMASTER",, "NTM",,  )

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View de dados do Grupos de Revisores de TS

@author Felipe Bonvicini Conti
@since 17/06/09
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oView
Local oModel  := ModelDef()
Local oStructNTM           
Local nPos

	nPos := aScan(oModel:Cargo,{|x|x[1] == "FUNNAME"})                    
	oModel:Cargo[npos][2] := FunName()

	oStructNTM := FWFormStruct(2, "NTM")
	JurSetAgrp( 'NTM',, oStructNTM )
	
	oView := FWFormView():New()
	oView:SetModel(oModel)
	oView:AddField( "JURA144_NTM", oStructNTM, "NTMMASTER" )
	oView:CreateHorizontalBox( "FORMFIELD" , 100,,,, )
	oView:SetOwnerView( "JURA144_NTM" , "FORMFIELD" )
	oView:SetDescription( STR0014 ) // "Grupos de Revisores de TS"
	oView:SetUseCursor(.F.)

Return oView

Static Function SetNTM(oTree, oView, aCods)

	oTree:Disable()
	NTM->(DBSetOrder(1))
	NTM->( dbSeek( xFilial("NTM") + GetCargo(oTree, aCods) ) )
	If oView != Nil
		oView:DeActivate(.T.)
		oView:Activate()
	Endif
	oTree:Enable()

Return Nil

Static Function CriaViewNTM(oPanel, nAcao)
Local oView := ViewDef()

Default nAcao := VISUALIZAR

	oView:SetOperation(nAcao)
	oView:SetOwner(oPanel)
	oView:Activate()

Return oView

Static Function Acao(oView, oPanel, nAcao, aBtnBar, oTree)
Local oViewNew

	oView:DeActivate()
	oViewNew := CriaViewNTM(oPanel, nAcao)

	BtnsAlteracao( nAcao != VISUALIZAR, aBtnBar )
	
	If nAcao == VISUALIZAR
		oTree:Enable()
	Else
		oTree:Disable()
	endIF

Return oViewNew

Static Function Salvar(oView, oPanel, aBtnBar, oTree, aCods)
Local oModel   := oView:GetModel()
Local oViewNew := oView
Local lRet     := .T.
Local lPai     := .F.
Local cCod

	If !(oModel:GetOperation() == OP_EXCLUIR) .And. FwFldGet("NTM_COD") == FwFldGet("NTM_CGPAI") .And. TemRaiz(aCods)
		Alert(STR0017) // "Já existe um grupo raiz!"
	Else

		If oModel:GetOperation() == OP_EXCLUIR

			If EPai(aCods, FwFldGet("NTM_COD"))
				lPai := .T.
				cCod := FwFldGet("NTM_COD")
				If !MsgYesNo(STR0018) // "Este é um grupo pai, ao ser excluído irá excluir os filhos automaticamente. Continuar?"
					lRet := .F.
				EndIf
			EndIf

			//lRet := MsgYesNo(STR0019) // "Confirma a exclusão?"

		EndIf

		If lRet

			If lRet := oModel:VldData()
				lRet := oModel:CommitData()
			EndIf

			If lRet .And. lPai
				lRet := DelFilhos(oModel, GetFilhos(aCods, cCod))
			EndIf

			If !lRet
				//Alert(AToC(oModel:GetErrorMessage(), CRLF))
				ApMsgInfo(AToC(oModel:GetErrorMessage(), CRLF))
			Else
				oViewNew := Acao(oView, oPanel, VISUALIZAR, @aBtnBar, oTree)
				If oModel:GetOperation() == OP_EXCLUIR .Or. oModel:GetOperation() == OP_INCLUIR
					aCods := AtuTree(oTree)
				EndIf
				SetNTM(oTree, oViewNew, aCods)
			EndIf

		EndIF

	EndIF

Return oViewNew

Static Function TemRaiz(aCods)
Local lRet := .F.
Local nI

	For nI := 1 to LEN(aCods)
		If aCods[nI][RAIZ]
			lRet := .T.
			Exit
		EndIF
	Next

Return lRet

Static Function EPai(aCods, cCod)
Local lRet := .F.
Local nI

	For nI := 1 to LEN(aCods)
		If aCods[nI][CODPAI] == cCod
			lRet := .T.
			Exit
		EndIF
	Next

Return lRet
/*
Static function GetFilhos(aCods, cCod)
Local aRet := {}
Local nI

	For nI := 1 to LEN(aCods)
		If aCods[nI][CODPAI] == cCod
			aAdd(aRet, GetFilhos(aCods, aCods[nI][COD])
		EndIF
	Next

Return aRet
*/
Static Function GetFilhos(aCods, cCod)
Local cRet := ""
Local nI

	For nI := 1 to Len(aCods)
	
	  If aCods[nI][CODPAI] == cCod
		  cRet += aCods[nI][COD]
			cRet += ","+GetFilhos(aCods, aCods[nI][COD])
		EndIf
	
	Next

Return cRet

Static Function DelFilhos(oModel, cFilhos)
Local lRet := .T.
Local nI	
Local aFilhos := StrToArray(cFilhos, ",")

	If !Empty(aFilhos)

		NTM->(DBSetOrder(1))
		NTM->(dbGoTop())
		For nI := 1 to LEN(aFilhos)

			oModel:Deactivate(.T.)
	  	If NTM->(dbSeek(xFilial('NTM') + aFilhos[nI]))

				oModel:SetOperation(OP_EXCLUIR)
				oModel:Activate()
				If lRet := oModel:VldData()
					lRet := oModel:CommitData()
				EndIf

			EndIf

		Next

	EndIf

Return lRet

Static Function GetCargo(oTree, aCods)
Local cCargo := oTree:GetCargo()
Local cRet   := ""
Local nI

	For nI := 1 to LEN(aCods)
	  If aCods[nI][COD] == cCargo
			
			Do Case
			Case aCods[nI][TIPO] == "Grupo"
				cRet := cCargo
			Case aCods[nI][TIPO] == "Part"
				cRet := aCods[nI][CODPAI]
			End Case

			Exit

	  EndIf
	Next

Return cRet