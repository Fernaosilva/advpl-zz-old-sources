#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
                                                                                                                        
#DEFINE _nVERSAO 01 //Versao do fonte

//-------------------------------------------------------------------
/*/{Protheus.doc} MNTA386
Rotina para atualizacao de custos das ordens de serviço via integracao
com backoffice de outro sistema.

@author Felipe Nathan Welter
@since 26/02/2013
@version P11
/*/
//-------------------------------------------------------------------
Function MNTA386()
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Armazena variaveis p/ devolucao (NGRIGHTCLICK)                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Local aNGBEGINPRM := NGBEGINPRM(_nVERSAO)
	
	Local nX
	Local aFLDSTJ, aFLDSTL
	Local cArqTrabSTJ, cIndSTJA
	Local cArqTrabSTL, cIndSTLA
	
	Private aDBFSTJ, aDBFSTL, aFieldsSTJ, aFieldsSTL, cTRBSTJ, cTRBSTL
	Private oMainDlg, oFWLayer, oPnlSTJ, oWinINF, oPnlInf, oBlackPnl
	Private oMarkSTJ, oBrwSTL, oRlcSTJSTL
	Private aCoors  := FWGetDialogSize( oMainWnd )
	
	
	Private cCadastro := ''  //em uso no NGCAD01
	
	//-----------------------------------------------------------
	//Valida se pode executar a rotina
	//-----------------------------------------------------------
	If AllTrim(GetNewPar("MV_NGINTER","N")) != "M"
		ShowHelpDlg("ATENCAO", {"A rotina de atualização de custos só pode ser executada se o ambiente estiver configurado"+Space(01)+;
										"para trabalhar com integração via mensagem única."},1,;
									  {"Habilite o parâmetero MV_NGINTER para trabalhar com a integração."},1)
		Return .F.
	EndIf
	
	//-----------------------------------------------------------
	//Monta estruturas de dados
	//-----------------------------------------------------------
	
	//STJ
	aDBFSTJ := {}; aFLDSTJ := {}
	aFieldsSTJ := {"TJ_ORDEM","TJ_PLANO","TJ_CODBEM","TJ_SERVICO","TJ_DTORIGI","TJ_CODAREA","TJ_DTMRFIM",;
						 "TJ_CUSTMDO","TJ_CUSTMAT","TJ_CUSTMAA","TJ_CUSTMAS","TJ_CUSTTER"}
	
	dbSelectArea("SX3")
	dbSetOrder(02)
	For nX := 1 To Len(aFieldsSTJ)
		If dbSeek(aFieldsSTJ[nX])
			aAdd(aDBFSTJ,{SX3->X3_CAMPO,SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
			If !(aFieldsSTJ[nX] $ "TJ_CUSTMDO/TJ_CUSTMAT/TJ_CUSTMAA/TJ_CUSTMAS/TJ_CUSTTER")
				aAdd(aFLDSTJ,{SX3->X3_TITULO,SX3->X3_CAMPO,SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_PICTURE})
			EndIf
		EndIf
	Next nX
	
	aAdd(aDBFSTJ,{"RECNO","N",15,0})
	aAdd(aDBFSTJ,{"OK","C",1,0})
	aAdd(aDBFSTJ,{"CUSTO","N",9,3})
	aAdd(aFLDSTJ,{"Custo","CUSTO","N",9,3,"@E 999,999.99 "})	
	
	//STL	
	aDBFSTL := {}; aFLDSTL := {}
	aFieldsSTL := {"TL_ORDEM","TL_TAREFA","TL_TIPOREG","TL_CODIGO","TL_SEQRELA","TL_CUSTO","TL_QUANTID","TL_UNIDADE"}
	//seqrela
	dbSelectArea("SX3")
	dbSetOrder(02)
	For nX := 1 To Len(aFieldsSTL)
		If dbSeek(aFieldsSTL[nX])
			If aFieldsSTL[nX] == "TL_TIPOREG"
				aAdd(aDBFSTL,{SX3->X3_CAMPO,SX3->X3_TIPO,15,SX3->X3_DECIMAL})
			Else
				aAdd(aDBFSTL,{SX3->X3_CAMPO,SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
			EndIf
			If aFieldsSTL[nX] == "TL_TIPOREG"
				aAdd(aFLDSTL,{SX3->X3_TITULO,SX3->X3_CAMPO,SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_PICTURE})
			ElseIf !(aFieldsSTL[nX] $ "TL_ORDEM/TL_SEQRELA")
				aAdd(aFLDSTL,{SX3->X3_TITULO,SX3->X3_CAMPO,SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_PICTURE})
			EndIf
		EndIf
	Next nX
	
	aAdd(aDBFSTL,{"RECNO","N",15,0})
	
	//-----------------------------------------------------------
	//Cria arquivos temporarios
	//-----------------------------------------------------------
	
	//STJ
	cArqTrabSTJ := CriaTrab(aDBFSTJ)
	cTRBSTJ := GetNextAlias()
	dbUseArea(.T.,,cArqTrabSTJ,(cTRBSTJ),.F.)
	cIndSTJA := Left(cArqTrabSTJ,7)+"A"
	IndRegua(cTRBSTJ,cIndSTJA,"TJ_ORDEM",,,"Selecionando Registros...")
	dbClearIndex()
	dbSetIndex(cIndSTJA + OrdBagExt())
	
	//STL
	cArqTrabSTL := CriaTrab(aDBFSTL)
	cTRBSTL := GetNextAlias()
	dbUseArea(.T.,,cArqTrabSTL,(cTRBSTL),.F.)
	cIndSTLA := Left(cArqTrabSTL,7)+"A"
	IndRegua(cTRBSTL,cIndSTLA,"TL_ORDEM+TL_TIPOREG+TL_CODIGO+TL_SEQRELA",,,"Selecionando Registros...")	
	dbClearIndex()
	dbSetIndex(cIndSTLA + OrdBagExt())
		
	//-----------------------------------------------------------
	//Grava registros para os browses
	//-----------------------------------------------------------
	fGravaDados()
	
	//-----------------------------------------------------------
	//Criacao dos objetos de tela
	//-----------------------------------------------------------	
	
	oBlackPnl := TPanel():New(0,0,,oMainWnd,,,,,SetTransparentColor(CLR_BLACK,70),aCoors[3],aCoors[4],.F.,.F.)
	oBlackPnl:Hide()
	
	Define MsDialog oMainDlg Title 'Atualização de Custos das Ordens de Serviço' From aCoors[1], aCoors[2] To aCoors[3], aCoors[4] Pixel
		
		// Cria o container onde serão colocados os browses
		oFWLayer := FWLayer():New()
		oFWLayer:Init( oMainDlg, .F., .T. )
		
		// Define Paineis
		oFWLayer:AddLine('UP',60, .F.)
		oFWLayer:AddCollumn( 'ALL', 100, .F., 'UP')
		oFWLayer:AddLine('DOWN',40, .F.)
		oFWLayer:AddCollumn( 'LEFT',  60, .F., 'DOWN')
		oFWLayer:AddCollumn( 'RIGHT', 40, .F., 'DOWN')
		oFWLayer:addWindow( 'RIGHT', 'WINDOW1', 'Custos', 100, .F., .F., Nil, 'DOWN' )
		oPnlSTJ := oFWLayer:getColPanel( 'ALL', 'UP')
		oPnlSTL := oFWLayer:getColPanel( 'LEFT',  'DOWN')
		oWinINF := oFWLayer:getWinPanel( 'RIGHT' , 'WINDOW1', 'DOWN')
			oPnlInf := TPanel():New(00,00,,oWinINF,,,,,Nil,100,100,.F.,.F.)
			oPnlInf:Align := CONTROL_ALIGN_ALLCLIENT
		
		//Cria MarkBrowse de OS
		oMarkSTJ := FWMarkBrowse():New()
		oMarkSTJ:SetOwner(oPnlSTJ)
		oMarkSTJ:SetDescription('Ordens de Serviço Faturadas')
		oMarkSTJ:SetMenuDef("MNTA386")
		oMarkSTJ:SetAlias(cTRBSTJ)
		oMarkSTJ:SetTemporary(.T.)
		oMarkSTJ:DisableReport()
		//oMarkSTJ:SetSemaphore(.T.)
		oMarkSTJ:SetFields(aFLDSTJ)
		oMarkSTJ:SetFieldMark( 'OK' )
		oMarkSTJ:SetAllMark( { || oMarkSTJ:AllMark() } )
		oMarkSTJ:SetChange({ || oPnlInf:FreeChildren(), fGraficoSTL(@oPnlInf) } )
		oMarkSTJ:Activate()
		
		//Cria Browse de Insumos
		oBrwSTL:= FWMBrowse():New()
		oBrwSTL:SetOwner( oPnlSTL )
		oBrwSTL:SetDescription( 'Insumos' )
		oBrwSTL:SetMenuDef( '' )
		oBrwSTL:SetTemporary(.T.)
		oBrwSTL:SetAlias(cTRBSTL)
		oBrwSTL:SetFields(aFLDSTL)
		oBrwSTL:addLegend("Val((cTRBSTL)->TL_SEQRELA) == 0","GRAY",'Previsto')
		oBrwSTL:addLegend("Val((cTRBSTL)->TL_SEQRELA) > 0","GREEN",'Realizado')
		oBrwSTL:DisableReport()
		oBrwSTL:DisableDetails()
		oBrwSTL:SetProfileID( '2' )
		oBrwSTL:SetDoubleClick({|x| SetAltera(.F.), SetInclui(.F.),STL->(dbGoTo((cTRBSTL)->RECNO)), NGCAD01("STL",RecNo(),2)})
		oBrwSTL:Activate()
		
		// Relacionamento entre os Browses
		oRlcSTJSTL:= FWBrwRelation():New()
		oRlcSTJSTL:AddRelation( oMarkSTJ  , oBrwSTL , { { 'TL_ORDEM' , 'TJ_ORDEM' } } )
		oRlcSTJSTL:Activate()
		
	Activate MsDialog oMainDlg Center
	
	
	//-----------------------------------------------------------
	//Apaga arquivos temporarios
	//-----------------------------------------------------------	
	dbSelectarea(cTRBSTJ)
	USE
	FErase(cArqTrabSTJ + GetDbExtension())
	FErase(cIndSTJA + OrdBagExt())
	
	dbSelectarea(cTRBSTL)
	USE
	FErase(cArqTrabSTL + GetDbExtension())
	FErase(cIndSTLA + OrdBagExt())
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Devolve variaveis armazenadas (NGRIGHTCLICK)                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	NGRETURNPRM(aNGBEGINPRM)
	
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} fGravaDados
Funcao que grava ordens de servico e insumos para os browses, ou atualiza
uma determinada OS.

@param cOrdem ordem de servico para atualizar (def: '')
@author Felipe Nathan Welter
@since 01/03/2013
@version P11
/*/
//-------------------------------------------------------------------
Static Function fGravaDados(cOrdem)
	
	Local cQuery, nX
	Local cNGSEREF := Alltrim(GETMV("MV_NGSEREF"))
	Local cNGSECON := Alltrim(GETMV("MV_NGSECON"))
	Default cOrdem := ''
	
	//caso seja atualizacao de uma OS, apaga os registros da STJ e STL
	If !Empty(cOrdem)
	
		//apaga STJ
		dbSelectArea(cTRBSTJ)
		If dbSeek(cOrdem)
			RecLock((cTRBSTJ),.F.)
			(cTRBSTJ)->(dbDelete())
			MsUnLock(cTRBSTJ)
		EndIf
		
		//apaga STL
		dbSelectArea(cTRBSTL)
		dbSeek(cOrdem)
		While (cTRBSTL)->TL_ORDEM == cOrdem
			RecLock((cTRBSTL),.F.)
			(cTRBSTL)->(dbDelete())
			MsUnLock(cTRBSTL)
			(cTRBSTL)->(dbSkip())
		EndDo
	EndIf
	
	//STJ
	#IFDEF TOP
	 	cQuery := " SELECT "
	 	For nX := 1 To Len(aFieldsSTJ)
		 	cQuery += aFieldsSTJ[nX]+", "
	 	Next nX
		cQuery += " '' AS OK,"
		cQuery += " R_E_C_N_O_ AS RECNO,"
	 	cQuery += "        TJ_CUSTMDO + TJ_CUSTMAT + TJ_CUSTMAA + TJ_CUSTMAS + TJ_CUSTTER AS CUSTO"
	 	cQuery += " FROM "+RetSqlName("STJ")+" STJ "
	 	cQuery += " WHERE "
	 	cQuery += "  STJ.TJ_FILIAL = "+ValToSql(xFilial("STJ")) + " AND "
	 	cQuery += "  STJ.TJ_TERMINO = 'S' AND STJ.TJ_SITUACA = 'L' AND "
	 	cQuery += "  STJ.TJ_SERVICO NOT IN ("+ValToSql(cNGSEREF)+","+ValToSql(cNGSECON)+") AND"
	 	cQuery += "  STJ.TJ_FATURA = '1' AND (STJ.TJ_APROPRI = '2' OR STJ.TJ_APROPRI = '') AND"
	 	cQuery += "  STJ.TJ_DTORIGI > "+DTOS(GetMv("MV_ULMES"))+" AND "
	 	If !Empty(cOrdem)
		 	cQuery += "  STJ.TJ_ORDEM = "+ValToSql(cOrdem)+" AND "
		EndIf
	 	cQuery += "  STJ.D_E_L_E_T_ <> '*' "
		SqlToTRB(cQuery,aDBFSTJ,cTRBSTJ)
	#ELSE
		dbSelectArea("STJ")
		dbSetOrder(01)
		dbSeek(xFilial("STJ")+If(Empty(cOrdem),'',cOrdem))
		While STJ->(!Eof()) .And. STJ->TJ_FILIAL == xFilial("STJ") .And. If(Empty(cOrdem),.T.,STJ->TJ_ORDEM == cOrdem)
			If STJ->TJ_TERMINO == 'S' .And. STJ->TJ_SITUACA == 'L' .And.;
					AllTrim(STJ->TJ_SERVICO) != cNGSEREF .And. AllTrim(STJ->TJ_SERVICO) != cNGSECON .And.;
					STJ->TJ_FATURA == '1' .And. (Empty(STJ->TJ_APROPRI) .Or. STJ->TJ_APROPRI == '2') .And.;
					STJ->TJ_DTORIGI > GetMv("MV_ULMES")
				RecLock(cTRBSTJ,.T.)
			 	For nX := 1 To Len(aFieldsSTJ)
				 	&("(cTRBSTJ)->"+aFieldsSTJ[nX]) := &("STJ->"+aFieldsSTJ[nX])
			 	Next nX
			 	(cTRBSTJ)->CUSTO := STJ->(TJ_CUSTMDO + TJ_CUSTMAT + TJ_CUSTMAA + TJ_CUSTMAS + TJ_CUSTTER)
			 	(cTRBSTJ)->RECNO := STJ->(RecNo())
				(cTRBSTJ)->(MsUnLock())
			EndIf
			STJ->(dbSkip())
		EndDo
	#ENDIF
	
	//STL
	dbSelectArea(cTRBSTJ)
	If(Empty(cOrdem),dbGoTop(),dbSeek(cOrdem))
	While (cTRBSTJ)->(!Eof()) .And. If(Empty(cOrdem),.T.,(cTRBSTJ)->TJ_ORDEM == cOrdem)
		dbSelectArea("STL")
		dbSetOrder(01)
		dbSeek(xFilial("STL")+(cTRBSTJ)->TJ_ORDEM)
		While STL->(!Eof()) .And. (cTRBSTJ)->TJ_ORDEM == STL->TL_ORDEM
			RecLock(cTRBSTL,.T.)
		 	For nX := 1 To Len(aFieldsSTL)
		 		If aFieldsSTL[nX] == "TL_TIPOREG"
		 			(cTRBSTL)->TL_TIPOREG := NGRETSX3BOX("TL_TIPOREG",STL->TL_TIPOREG) 
				Else
				 	&("(cTRBSTL)->"+aFieldsSTL[nX]) := &("STL->"+aFieldsSTL[nX])
				EndIf
		 	Next nX
		 	(cTRBSTL)->RECNO := STL->(RecNo())
			(cTRBSTL)->(MsUnLock())
			STL->(dbSkip())
		EndDo
		(cTRBSTJ)->(dbSkip())
	EndDo

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} fGraficoSTL
Funcao que monta grafico de custos em painel.

@param oPanel painel para montagem (usar como referencia)
@author Felipe Nathan Welter
@since 01/03/2013
@version P11
/*/
//-------------------------------------------------------------------
Static Function fGraficoSTL(oPanel)
	
	//Cria Grafico em Barras
	oFWChrtSTL := FWChartFactory():New()
	oFWChrtSTL := oFWChrtSTL:getInstance( BARCHART ) // BARCHART(0) para barras
	oFWChrtSTL:init( oPanel )
	oFWChrtSTL:SetTitle("Custos dos Insumos", CONTROL_ALIGN_LEFT)
	oFWChrtSTL:setLegend( CONTROL_ALIGN_BOTTOM )
	oFWChrtSTL:setMask(MV_SIMB1+" *@*")
	oFWChrtSTL:setPicture("@E 999,999,999.99")
	
	oFWChrtSTL:addSerie(NGRETTITULO("TJ_CUSTMDO"),(cTRBSTJ)->TJ_CUSTMDO)
	oFWChrtSTL:addSerie(NGRETTITULO("TJ_CUSTMAT"),(cTRBSTJ)->TJ_CUSTMAT)
	oFWChrtSTL:addSerie(NGRETTITULO("TJ_CUSTMAA"),(cTRBSTJ)->TJ_CUSTMAA)
	oFWChrtSTL:addSerie(NGRETTITULO("TJ_CUSTMAS"),(cTRBSTJ)->TJ_CUSTMAS)
	oFWChrtSTL:addSerie(NGRETTITULO("TJ_CUSTTER"),(cTRBSTJ)->TJ_CUSTTER)
	
	//Controi o Grafico
	oFWChrtSTL:build()

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} MNTA386ATU
Carrega e atualiza os custos dos insumos a partir do backoffice.

@author Felipe Nathan Welter
@since 26/02/2013
@version P11
/*/
//-------------------------------------------------------------------
Function MNTA386ATU()
	
	Local aArea    := GetArea()
	Local aAreacSTJ:= (cTRBSTJ)->(GetArea())
	Local cMarca   := oMarkSTJ:Mark()
	Local lInverte := oMarkSTJ:IsInvert()
	Local lRet     := .F.
	Local nQtd     := 0
	
	(cTRBSTJ)->( dbGoTop() )
	While (cTRBSTJ)->(!Eof())
		If oMarkSTJ:IsMark(cMarca)
			
			//atualiza o custo da OS
			lRet := NGMUAtuCus((cTRBSTJ)->TJ_ORDEM,.T.)
			
			//repassa a gravacao
			If lRet
				fGravaDados((cTRBSTJ)->TJ_ORDEM)
				nQtd++
			EndIf
			
		EndIf
		(cTRBSTJ)->( dbSkip() )
	End
	
	If nQtd > 0
		MsgInfo('Ordens de serviço atualizadas.'+CRLF+'Total de registros: '+cValToChar(nQtd),'Atualização de Custos')
	Else
		MsgInfo('Nenhum item foi marcado para atualização.','Atualização de Custos')
	EndIf
	
	(cTRBSTJ)->(RestArea(aAreacSTJ))
	oMarkSTJ:OnChange()
	oMarkSTJ:Refresh()
	oBrwSTL:Refresh()
	
	RestArea( aArea )
	
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Opcoes do menu.

@author Felipe Nathan Welter
@since 26/02/2013
@version P11
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
	Local aRotina := {}
	
	ADD OPTION aRotina TITLE 'Atualização de Custos' ACTION ;
		"MsgRun('Aguarde integração com backoffice...','Atualização de Custos', {|| MNTA386ATU() })" ;
	OPERATION 2 ACCESS 0
	
Return aRotina

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Montagem do Model.

@author Felipe Nathan Welter
@since 26/02/2013
@version P11
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Montagem da View.

@author Felipe Nathan Welter
@since 26/02/2013
@version P11
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Return Nil
