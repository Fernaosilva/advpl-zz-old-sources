#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'

/*/{Protheus.doc} GFEA086
Apuração Período - Programa utilizado para fechamento de negociações por franquias e cotas

@author Alan Victor Lamb
@since 18/10/2013
@version 1.0
/*/
Function GFEA086()
	Local aSize 		:= MsAdvSize()
	Private cFilDe, cFilAte, dCriaDe, dCriaAte, dLibDe, dLibAte, dRetDe, dRetAte
	Private oDialog, oBrwRom, oBrwVei, cCdTrp
	Private aRoms 	  := {}
	Private aRomsApur  := {}
	Private cAliApur
	
	If !GFEVerComp("U_GFE11I22","Para utilizar este programa é necessário executar o compatibilizador U_GFE11I22")
		Return Nil
	EndIf	
	
	If	Pergunte('GFEA086', .T.)
		cFilDe		:= MV_PAR01
		cFilAte	:= MV_PAR02
		dCriaDe	:= MV_PAR03
		dCriaAte	:= MV_PAR04
		dLibDe		:= MV_PAR05
		dLibAte	:= MV_PAR06
		dRetDe		:= MV_PAR07
		dRetAte	:= MV_PAR08
	Else
		Return
	EndIf
	
	oDialog := MSDialog():New(aSize[1], aSize[2], aSize[6], aSize[5], "Apuração Período",,,,, CLR_BLACK, CLR_WHITE,,, .T.)
	oDialog:Activate(,,,.T.,,,{|| Iniciar() })
	
	If !Empty(cAliApur)
		GFEDelTab(cAliApur)
	EndIf
	
Return Nil

Static Function Iniciar()
	Local nCount		:= 0
	Local aColsRom	:= {{'GWN_NRROM','GWN_NRROM'}, ;
							{'GWN_DTIMPL','GWN_DTIMPL'}, ;
							{'GWN_DTSAI','GWN_DTSAI'}, ;
							{'GWN_DTRET','GWN_DTRET'}, ;
							{'GWN_CDTPVC','GWN_CDTPVC'},;
							{'GWN_PLACAD','GWN_PLACAD'},;
							{'GWN_FECHAM',"GFEFldInfo('GWN_FECHAM',GWN_FECHAM,2)"}, ;
							{'GWN_SIT',"GFEFldInfo('GWN_SIT',GWN_SIT,2)"},;
							{'GWN_CALC',"GFEFldInfo('GWN_CALC',GWN_CALC,2)"}}
	Local aEmits
	Local oFWLayer, oTree, oTmp, oPanelBot, oQuit
	Local oPnlRom, oPnlRes
	Local aFieldsVei, oColumn
	
	Processa({|| aEmits 	:= CarregaEmit() },'Aguarde', 'Carregando transportadores')
	
	If Len(aEmits) == 0
		MsgInfo('Não há transportadores com frota dedicada cadastrados.' + CRLF + 'Não é necessário realizar o fechamento.','Aviso')
		Return
	EndIf
	
	cCdTrp := aEmits[1][1]
	
	CriaTab()
	
	CursorWait()
	
	oFWLayer := FWLayer():New()
	oFWLayer:Init(oDialog,.F.)
	oFWLayer:AddLine('LINE',100,.F.)
	oFWLayer:AddCollumn('COLL',25,.T.,'LINE')
	oFWLayer:AddCollumn('COLR',75,.T.,'LINE')
	
	oFWLayer:AddWindow('COLL','WNDTRP','Transportadores',100,.F.,.F.,/*bAction*/,'LINE',/*bGotFocus*/)
	
	oPanelBot		 	:= tPanel():New(0,0,"",oFWLayer:GetWinPanel('COLL','WNDTRP','LINE'),,,,,RGB(239,243,247),000,015)
	oPanelBot:Align	:= CONTROL_ALIGN_BOTTOM
	
	oQuit := THButton():New(0, 0, "Parâmetros Romaneios", oPanelBot, {|| GFEA086001_Parametros() }, , , , )
	oQuit:Align := CONTROL_ALIGN_RIGHT
	oQuit:SetColor(RGB(002,070,112),)
	
	oTree := dbTree():New(0, 0, 0, 0, oFWLayer:GetWinPanel('COLL','WNDTRP','LINE'), {|oTree| TreeChange(oTree)},, .T.)
	oTree:BeginUpdate()
	
		oTree:Align := CONTROL_ALIGN_ALLCLIENT
	
		For nCount := 1 To Len(aEmits)
			oTree:AddItem(PadR(aEmits[nCount][2], 100), PadR(aEmits[nCount][1],TamSX3("GU3_CDEMIT")[1]), 'CARGA','',,,1)				
		Next nCount
	
	oTree:EndUpdate()
	
	oTmp := oFWLayer:GetColPanel('COLR','LINE')
	
	oFWLayer := FWLayer():New()
	oFWLayer:Init(oTmp,.F.)
	
	oFWLayer:AddLine('LINET',50,.F.)
	oFWLayer:AddCollumn('COLT',100,.T.,'LINET')
	oFWLayer:AddLine('LINEB',50,.F.)
	oFWLayer:AddCollumn('COLB',100,.T.,'LINEB')
	
	oPnlRom := oFWLayer:GetColPanel('COLT','LINET')
	oPnlVei := oFWLayer:GetColPanel('COLB','LINEB')
	
	//
	// Browse Veículos
	//
	aFieldsVei := {;
		{"Placa"				,"GU8_PLACA"	,"C",TamSX3("GU8_PLACA")[1]		,0,PESQPICT("GU8", "GU8_PLACA")	,1,10},;
		{"Cod Veículo"			,"GU8_CDVEIC"	,"C",TamSX3("GU8_CDVEIC")[1]	,0,""							,1,10},;
		{"Tipo Veículo"			,"GU8_CDTPVC"	,"C",TamSX3("GU8_CDTPVC")[1]	,0,""							,1,10},;
		{"Tabela"				,"GV9_NRTAB"	,"C",TamSX3("GV9_NRTAB")[1]		,0,""							,1,10},;
		{"Negociação"			,"GV9_NRNEG"	,"C",TamSX3("GV9_NRNEG")[1]		,0,""							,1,10},;
		{"Operação"				,"GV9_DSTPOP"	,"C",TamSX3("GV9_DSTPOP")[1]	,0,""							,1,10},;
		{"Qtde Romaneios"		,"QTD_ROM"		,"N",10							,0,""							,1,10},;
		{"Cota Não Ating"		,"COTANATING"	,"N",TamSX3("GV7_QTCOTA")[1]	,0,""							,1,10},;
		{"Valor Cota"			,"VALCOTA"		,"N",10							,2,PESQPICT("GV7", "GV7_VLALUG"),1,10},;
		{"Valor Locação"		,"GV7_VLALUG"	,"N",TamSX3("GV7_VLALUG")[1]	,2,PESQPICT("GV7", "GV7_VLALUG"),1,10},;
		{"Percurso Total"		,"DISTANCIA"	,"N",10							,0,""							,1,10},;
		{"Franquia" 			,"GV7_FRQKM"	,"N",TamSX3("GV7_FRQKM")[1]		,0,""							,1,10},;
		{"Excedente"			,"EXCEDEN"		,"N",TamSX3("GV7_FRQKM")[1]		,0,""							,1,10},;
		{"Frete Calculado"		,"FRETOT"		,"N",10							,2,PESQPICT("GV7", "GV7_VLALUG"),1,10},;
		{"Frete Fechamento"		,"VLRFECH"		,"N",10							,2,PESQPICT("GV7", "GV7_VLALUG"),1,10},;
		{"Emitente"				,"GV9_CDEMIT"	,"N",TamSX3("GV9_CDEMIT")[1]	,2,""							,1,10};
	}
	
	oBrwVei := CriaBrowse(cAliApur, oPnlVei, 'Veículos', '',,'2')
	oBrwVei:AddButton("Gerar Cálculo", {|| GFEA086006() },,3,,.F.)
	oBrwVei:AddButton("Desfazer apuração", {|| GFEA086007() },,5,,.F.)
	oBrwVei:AddButton("Consultar Negociação", {|| GFEA086005() },,4,,.F.)
	oBrwVei:ForceQuitButton(.T.)
		
	For nCount := 1 To Len(aFieldsVei)
		
		oColumn := FWBrwColumn():New()
		oColumn:SetTitle(aFieldsVei[nCount][1])
		oColumn:SetData(&("{|| (cAliApur)->" + aFieldsVei[nCount][2] + "}"))
		oColumn:SetType(aFieldsVei[nCount][3])
		oColumn:SetDecimal(aFieldsVei[nCount][5])
		oColumn:SetPicture(aFieldsVei[nCount][6])
		oColumn:SetAlign(aFieldsVei[nCount][7])
		oColumn:SetSize(aFieldsVei[nCount][8])
		
		oBrwVei:SetColumns({oColumn})
									     
	Next nCount
	
	oBrwVei:Activate()
	
	//
	// Browse Romaneios
	//
	oBrwRom := CriaBrowse('GWN', oPnlRom, 'Romaneios', 'GFEA086', .T., '1')
	oBrwRom:SetFilterDefault(FiltroRomaneios())
	oBrwRom:Activate()
	
	If !Empty(aColsRom)
		
		For nCount := 1 To Len(oBrwRom:oBrowse:aColumns)
		
			oBrwRom:oBrowse:aColumns[nCount]:SetDelete(.T.)
					
		Next nCount
		
		oBrwRom:AddMarkColumns({|| MkColBMark() }, {|| MkColClick() }, {|| })
			
		For nCount := 1 To Len(aColsRom)
		
			oColumn := FWBrwColumn():New()
			oColumn:SetData( &("{|| "+aColsRom[nCount][2]+"}") )
			oColumn:SetTitle( X3COLTI(aColsRom[nCount][1]) )
			oColumn:SetOrder(nCount+1)
			oBrwRom:SetColumns({oColumn})
			
		Next nCount
		
	EndIf
	
	oBrwRom:oBrowse:UpdateBrowse()
		
	CursorArrow()
	
Return

Static Function MkColBMark()
	Local lRet := 'LBNO'
	
	If Type('aRoms') == 'A'
		
		If aScan(aRoms,{|x| x[1] == GWN->GWN_FILIAL .And. x[2] == GWN->GWN_NRROM }) > 0
			lRet := 'LBOK'	
		EndIf
		
	EndIf
	
Return lRet

Static Function MkColClick()
	Local lRet := .T.
	Local aAreaGWF, aAreaGWG, aAreaGV7
	Local cNrTab, cNrNeg, cCdFxTpvc, cCdTpOp
	
	If !(cAliApur)->(Eof())
		MsgStop('Existe uma apuração realizada para os romaneios selecionados. ' + CRLF + ;
				 'Desfaça a apuração ou gere os cálculos para poder marcar outros romaneios.', 'Aviso')
		lRet := .F.
	EndIf
	
	If lRet .And. GWN->GWN_CALC $ '2;4'
		MsgStop('Para ser considerado na apuração do período, ' + CRLF + ' o romaneio deve ter sido calculado.', 'Aviso')
		lRet := .F.
	EndIf
	
	If lRet .And. GWN->GWN_SIT $ '1;2'
		MsgStop('Só podem ser considerados na apuração do período romaneios liberados ou encerrados.', 'Aviso')
		lRet := .F.
	EndIf
	
	If lRet
		
		//
		// Validação para verificar se o romaneio tem a data de retorno informada,
		// obrigatório quando a negociação for por franquia (km)
		//
		
		dbSelectArea("GWF")
		aAreaGWF := GWF->(GetArea())
		GWF->(dbSetOrder(4))
		
		dbSelectArea("GWG")
		aAreaGWG := GWG->(GetArea())
		GWG->( dbSetOrder(1) )
		
		dbSelectArea("GV7")
		aAreaGV7 := GV7->(GetArea())
		GV7->(dbSetOrder(1))
		
		If GWF->(dbSeek(GWN->GWN_FILIAL+GWN->GWN_NRROM))
			
			While !GWF->(Eof()) .And. ;
					GWF->GWF_FILIAL == GWN->GWN_FILIAL .And. ; 
					GWF->GWF_NRROM == GWN->GWN_NRROM
				
				If GWF->GWF_TPCALC == '1'
					dbSelectArea("GWG")
					GWG->( dbSetOrder(1) )
					If GWG->( dbSeek(GWF->GWF_FILIAL + GWF->GWF_NRCALC) )
						
						dbSelectArea("GVA")
						dbSetOrder(01)
						if dbSeek(xFilial("GVA")+GWG->GWG_CDEMIT+GWG->GWG_NRTAB)
										
							If (GVA->GVA_TPTAB == "1") //Tabela de Normal
								cNrTab		:= GWG->GWG_NRTAB
							Else
								cNrTab		:= GVA->GVA_TABVIN
							EndIf
						Else
							cNrTab		:= GWG->GWG_NRTAB
						EndIf
						cNrNeg		:= GWG->GWG_NRNEG
						cCdFxTpvc	:= GWG->GWG_CDFXTV
						cCdTpOp		:= GWG->GWG_CDTPOP
						
						dbSelectArea("GV7")
						GV7->(dbSetOrder(1))
						If GV7->(dbSeek(xFilial("GV7")+GWG->GWG_CDEMIT+GWG->GWG_NRTAB+GWG->GWG_NRNEG+GWG->GWG_CDFXTV))
							
							If (GV7->GV7_FRQKM > 0 .Or. GV7->GV7_VLKMEX > 0) .And. Empty(GWN->GWN_DTRET)
							
								MsgStop('Este romaneio utiliza negociação por franquia. ' + CRLF + 'Só pode ser selecionado para apuração após ser informada sua data de retorno.', 'Aviso')
								lRet := .F.
								
							EndIf
							
							Exit
							
						EndIf
							
					EndIf
					
				EndIf
				dbSelectArea("GWF")
				GWF->( dbSkip() )
				
			EndDo
			
		EndIf
		
		RestArea(aAreaGWF)
		RestArea(aAreaGWG)
		RestArea(aAreaGV7)
		
	EndIf
	
	If lRet
		If aScan(aRoms,{|x| x[1] == GWN->GWN_FILIAL .And. x[2] == GWN->GWN_NRROM }) == 0
			aAdd(aRoms, { GWN->GWN_FILIAL, GWN->GWN_NRROM, GWN->GWN_PLACAD, cNrTab, cNrNeg, cCdFxTpvc, cCdTpOp })
		Else
			aDel(aRoms,aScan(aRoms,{|x| x[1] == GWN->GWN_FILIAL .And. x[2] == GWN->GWN_NRROM }))
			aSize(aRoms, Len(aRoms) - 1)
		EndIf
	EndIf
	
Return lRet

Static Function FiltroRomaneios()
	Local cFiltro := " ( GWN_CALC $ '2;4' .OR. GWN_FECHAM == '2' )"
	
	//Romaneios com “Apuração Período” (GWN_FECHAM) igual a “2=Pendente” e os Romaneios com pendência de cálculo (GWN_CALC)
	cFiltro += " .AND. GWN_CDTRP = '" + cCdTrp + "' "
	
	//Parâmetros: Filial (de e até)
	cFiltro += " .AND. GWN_FILIAL >= '" + cFilDe + "' "
	cFiltro += " .AND. GWN_FILIAL <= '" + cFilAte + "' "
	
	// Data Criação (de e até)	
	cFiltro += " .AND. GWN_DTIMPL >= '" + DTOS(dCriaDe) + "' "
	cFiltro += " .AND. GWN_DTIMPL <= '" + DTOS(dCriaAte) + "' "
	
	// Data Liberação (de e até)
	cFiltro += " .AND. GWN_DTSAI >= '" + DTOS(dLibDe) + "' "
	cFiltro += " .AND. GWN_DTSAI <= '" + DTOS(dLibAte) + "' "
	
	//Data de Retorno (de e até)
	If !Empty(dRetDe)
		cFiltro += " .AND. GWN_DTRET >= '" + DTOS(dRetDe) + "' "
	EndIf
	
	If !Empty(dRetAte)
		cFiltro += " .AND. GWN_DTRET <= '" + DTOS(dRetAte) + "' "
	EndIf
	
Return cFiltro

Function GFEA086001_Parametros()
	
	If Len(aRoms) == 0 .Or. MsgYesNo('Ao informar novos parâmetros sua seleção atual será perdida. '+CRLF+'Confirma esta ação?', 'Atenção')
		If Pergunte('GFEA086', .T.)
		
			cFilDe		:= MV_PAR01 
			cFilAte	:= MV_PAR02
			dCriaDe	:= MV_PAR03
			dCriaAte	:= MV_PAR04
			dLibDe		:= MV_PAR05
			dLibAte	:= MV_PAR06
			dRetDe		:= MV_PAR07
			dRetAte	:= MV_PAR08
			
			Atualiza(,,.T.,.T.)
			oBrwRom:SetFilterDefault(FiltroRomaneios())
			Atualiza()
		EndIf
	EndIf
	
Return

Function GFEA086002_ConsultarRomaneio()
	FWExecView('Visualizar','GFEC050',MODEL_OPERATION_VIEW,,{||.T.})
Return

Function GFEA086003_RetirarPendencia()
	Local nPos
	Local lRet := .T.
	
	If !(cAliApur)->(Eof())
		MsgStop('Existe uma apuração realizada para os romaneios selecionados. ' + CRLF + ;
				 'Desfaça a apuração ou gere os cálculos para poder retirar pendências dos romaneios.', 'Aviso')
		lRet := .F.
	EndIf
	
	If lRet .And. MsgYesNo('Deseja retirar a pendência do romaneio selecionado?' + CRLF + 'Esta ação não gera cálculo de fechamento.','Retirar pendência')
		
		RecLock('GWN',.F.)
			GWN->GWN_FECHAM := '4'
		MsUnlock()
		
		nPos := aScan(aRoms, {|x| x[1] == GWN->GWN_FILIAL .And. x[2] == GWN->GWN_NRROM })
		
		If nPos > 0
			aDel(aRoms, nPos)
			aSize(aRoms, Len(aRoms) - 1)
				
			nPos := aScan(aRomsApur, {|x| x[1] == GWN->GWN_FILIAL .And. x[2] == GWN->GWN_NRROM })
			
			If nPos > 0
				aDel(aRomsApur, nPos)
				aSize(aRomsApur, Len(aRomsApur) - 1)
			EndIf
			
		EndIf
		
		oBrwRom:SetFilterDefault(FiltroRomaneios())
		Atualiza()
	EndIf
	
	Atualiza()
Return

Function GFEA086004_ApurarDados()
	
	If Empty(aRoms) .Or. Len(aRoms) == 0
		MsgStop("Deve ser selecionado pelo menos um romaneio para realizar a apuração do período", "Apurar dados")
		Return
	EndIf
	
	aRomsApur := aRoms
	
	Processa({|| CarregaDados(),Atualiza(.F.,) }, "Aguarde", "Realizando apuração dos dados")
	
Return

Static Function CriaTab()
	Local aFields, aIndices, aStruct, nCount
	
	aFields := {;
	{"RECNO"	,"C",10,0},;
	{"GU8_CDVEIC"	,"C",TamSX3("GU8_CDVEIC")[1],0},;
	{"GU8_CDTPVC"	,"C",TamSX3("GU8_CDTPVC")[1],0},;
	{"GU8_PLACA"	,"C",TamSX3("GU8_PLACA")[1]	,0},;
	{"GV9_NRTAB"	,"C",TamSX3("GV9_NRTAB")[1]	,0},;
	{"GV9_NRNEG" 	,"C",TamSX3("GV9_NRNEG")[1] ,0},;
	{"GV9_CDTPOP"	,"C",TamSX3("GV9_CDTPOP")[1],0},;
	{"GV9_CDCLFR"	,"C",TamSX3("GV9_CDCLFR")[1],0},;
	{"GV7_QTCOTA"	,"N",TamSX3("GV7_QTCOTA")[1],0},;
	{"GV7_CDFXTV"	,"C",TamSX3("GV7_CDFXTV")[1],0},;
	{"GV7_CDTPVC"	,"C",TamSX3("GV7_CDTPVC")[1],0},;
	{"COTANATING"	,"N",TamSX3("GV7_QTCOTA")[1],0},;
	{"GV7_VLALUG"	,"N",TamSX3("GV7_VLALUG")[1],TamSX3("GV7_VLALUG")[2]},;
	{"GV7_FRQKM"	,"N",TamSX3("GV7_FRQKM")[1] ,0},;
	{"GV7_VLKMEX" ,"N",TamSX3("GV7_VLKMEX")[1],TamSX3("GV7_VLKMEX")[2]},;
	{"FRETOT" 		,"N",10						,2},;
	{"FREAVG" 		,"N",10						,2},;
	{"VALCOTA"		,"N",10						,2},;
	{"DISTANCIA"	,"N",TamSX3("GWN_HODSAI")[1],0},;
	{"EXCEDEN"		,"N",TamSX3("GWN_HODSAI")[1],0},;
	{"QTD_ROM"		,"N",10,0},;
	{"VLRFECH"		,"N",10,2},;
	{"GV9_DSTPOP"	,"C",TamSX3("GV9_DSTPOP")[1],0},;
	{"GV9_CDEMIT"	,"C",TamSX3("GV9_CDEMIT")[1],0} ;
	}
	
	aIndices 	:= {"RECNO+GU8_PLACA"}
	aStruct 	:= {}
	
	For nCount := 1 To Len(aFields)
		aADD(aStruct,{aFields[nCount][1],; // Nome do campo
						aFields[nCount][2],; // Tipo
						aFields[nCount][3],;	// Tamanho
						aFields[nCount][4]}) // Decimal
	Next nCount
	
	cAliApur := GFECriaTab({aStruct,aIndices})
Return cAliApur

Static Function CarregaDados()
	Local cQuery, nCount, cTmp, cRoms
	
	cRoms := ""
	
	For nCount := 1 To Len(aRomsApur)
		
		If nCount > 1
			cRoms += ","
		EndIf
		
		cRoms += "'" + aRomsApur[nCount][1] + aRomsApur[nCount][2] + "'"
		
	Next nCount
	
	dbSelectArea(cAliApur)
	ZAP
	
	If !Empty(cRoms)
	
		cQuery := ""
		cQuery += "		SELECT GU8_CDVEIC, "
		cQuery += "		       GWN_CDTPVC GU8_CDTPVC, "
		cQuery += "		       GU8_PLACA, "
		cQuery += "		       GV9_NRTAB, "
		cQuery += "		       GV9_CDEMIT, "
		cQuery += "		       GV9_NRNEG,"
		cQuery += "		       GV9_CDTPOP,"
		cQuery += "		       GV9_CDCLFR,"
		cQuery += "			   GV7_QTCOTA,"
		cQuery += "			   GV7_VLALUG,"
		cQuery += "			   GV7_FRQKM,"
		cQuery += "			   GV7_VLKMEX,"
		cQuery += "			   GV7_CDFXTV,"
		cQuery += "			   GV7_CDTPVC,"
		cQuery += "			   SUM(GWI_VLFRET)+SUM(GWF_VLAJUS) FRETOT,"
		cQuery += "			   AVG(GWI_VLFRET)+AVG(GWF_VLAJUS) FREAVG,"
		cQuery += "			   SUM(CASE "
		cQuery += "			       WHEN GWN_DTRET != '' AND GWN_HODRET > GWN_HODSAI"
		cQuery += "			       THEN GWN_HODRET - GWN_HODSAI "
		cQuery += "			       WHEN GWN_DTRET != '' AND GWN_HODRET < GWN_HODSAI"
		cQuery += "			       THEN (GWN_HODRET+1000000)-GWN_HODSAI "
		cQuery += "			       ELSE 0"
		cQuery += "			       END) DISTANCIA,"
		cQuery += "			   COUNT(GWN_NRROM) QTD_ROM"
		cQuery += "		 FROM "+RetSQLName("GWN")+" GWN "
		cQuery += "		LEFT JOIN "+RetSQLName("GU8")+" GU8 ON GU8.GU8_PLACA = GWN.GWN_PLACAD "
		cQuery += "		 				      					AND GU8.D_E_L_E_T_ = ''"
		cQuery += "		 INNER JOIN "+RetSQLName("GWF")+" GWF ON GWF.GWF_FILIAL = GWN.GWN_FILIAL"
		cQuery += "		 					  AND GWF.GWF_NRROM = GWN.GWN_NRROM"
		cQuery += "		 					  AND GWF.GWF_TPCALC = '1'"
		cQuery += "			      			  AND GWF.D_E_L_E_T_ = ''"
		cQuery += "		 INNER JOIN "+RetSQLName("GWG")+" GWG ON GWG.GWG_FILIAL = GWF.GWF_FILIAL"
		cQuery += "	     					  AND GWG.GWG_NRCALC = GWF.GWF_NRCALC"
		cQuery += "	     					  AND GWG.D_E_L_E_T_ = ''"
		cQuery += "	     					  AND GWG.R_E_C_N_O_ = (SELECT MIN(R_E_C_N_O_)" 
 		cQuery += "	     					  			               FROM " + RetSQLName("GWG")
 		cQuery += "	     					  			              WHERE GWG_FILIAL = GWF.GWF_FILIAL "
 		cQuery += "	     					  			                AND GWG_NRCALC = GWF.GWF_NRCALC" 
 		cQuery += "	     					  			                AND D_E_L_E_T_ = '')"
		cQuery += "	     INNER JOIN ("
		cQuery += "	     	SELECT GWI_FILIAL, GWI_NRCALC, SUM(GWI_VLFRET) GWI_VLFRET"
		cQuery += "	     	  FROM "+RetSQLName("GWI")
		cQuery += "	     	 WHERE GWI_TOTFRE = '1' AND D_E_L_E_T_ = ''"
		cQuery += "	     	 GROUP BY GWI_FILIAL, GWI_NRCALC"
		cQuery += "	     	 "
		cQuery += "	     ) GWI ON GWI.GWI_FILIAL = GWF.GWF_FILIAL"
		cQuery += "	     					  AND GWI.GWI_NRCALC = GWF.GWF_NRCALC"
		cQuery += "      INNER JOIN "+RetSQLName("GVA")+" GVA ON GVA.GVA_CDEMIT = GWG.GWG_CDEMIT AND GVA.GVA_NRTAB = GWG.GWG_NRTAB AND GVA.D_E_L_E_T_ = ' ' "
		cQuery += "	     INNER JOIN "+RetSQLName("GV9")+" GV9 ON GV9.GV9_CDEMIT = (CASE GVA_TPTAB WHEN '1' THEN GWG.GWG_CDEMIT ELSE GVA.GVA_EMIVIN END) "
		cQuery += "		 					  AND GV9.GV9_NRTAB  = (CASE GVA_TPTAB WHEN '1' THEN GWG.GWG_NRTAB  ELSE GVA.GVA_TABVIN END) "
		cQuery += "		 					  AND GV9.GV9_NRNEG  = GWG.GWG_NRNEG"
		cQuery += "		 					  AND GV9.D_E_L_E_T_ = ''"
		cQuery += "		 					  AND GV9.GV9_TPLOTA = '3'"
		cQuery += "		 INNER JOIN "+RetSQLName("GV7")+" GV7 ON GV7.GV7_FILIAL = GV9.GV9_FILIAL"
		cQuery += "		 					  AND GV7.GV7_CDEMIT = GV9.GV9_CDEMIT"
		cQuery += "		 					  AND GV7.GV7_NRTAB  = GV9.GV9_NRTAB"
		cQuery += "		 					  AND GV7.GV7_NRNEG  = GV9.GV9_NRNEG"
		cQuery += "		 					  AND GV7.GV7_CDTPVC = GWG.GWG_CDTPVC"
		cQuery += "		 					  AND GV7.D_E_L_E_T_ = ''"
		cQuery += "		 WHERE GWN.D_E_L_E_T_ = ''"
		cQuery += "		   AND GWN.GWN_FILIAL || GWN.GWN_NRROM IN ("+cRoms+") "
		cQuery += "		 GROUP BY GU8_CDVEIC, GWN_CDTPVC, GU8_PLACA, GV9_CDEMIT, GV9_NRTAB, GV9_NRNEG, GV7_CDFXTV, "
		cQuery += "		       GV9_CDTPOP, GV7_QTCOTA, GV7_VLALUG, GV7_FRQKM, GV7_VLKMEX, GV9_CDCLFR, GV7_CDTPVC "
		
		cTmp := GetNextAlias()
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cTmp,.F.,.T.)
		dbSelectArea(cTmp)
		(cTmp)->(dbGoTop())
		
		nCount := 1
		
		While (cTmp)->(!Eof())
			RecLock(cAliApur,.T.)
				(cAliApur)->RECNO		  := StrZero(nCount,10)
				nCount++
				(cAliApur)->GU8_CDVEIC := (cTmp)->GU8_CDVEIC
				(cAliApur)->GU8_CDTPVC := (cTmp)->GU8_CDTPVC
				(cAliApur)->GU8_PLACA  := (cTmp)->GU8_PLACA
				(cAliApur)->GV9_NRTAB  := (cTmp)->GV9_NRTAB
				(cAliApur)->GV9_CDEMIT := (cTmp)->GV9_CDEMIT
				(cAliApur)->GV9_NRNEG  := (cTmp)->GV9_NRNEG
				(cAliApur)->GV9_CDTPOP := (cTmp)->GV9_CDTPOP
				(cAliApur)->GV9_CDCLFR := (cTmp)->GV9_CDCLFR
				(cAliApur)->GV7_QTCOTA := (cTmp)->GV7_QTCOTA
				(cAliApur)->GV7_VLALUG := (cTmp)->GV7_VLALUG
				(cAliApur)->GV7_FRQKM  := (cTmp)->GV7_FRQKM
				(cAliApur)->GV7_CDFXTV := (cTmp)->GV7_CDFXTV
				(cAliApur)->GV7_VLKMEX := (cTmp)->GV7_VLKMEX
				(cAliApur)->GV7_CDTPVC := (cTmp)->GV7_CDTPVC
				(cAliApur)->FRETOT 	  := (cTmp)->FRETOT
				(cAliApur)->FREAVG 	  := (cTmp)->FREAVG
				(cAliApur)->DISTANCIA  := (cTmp)->DISTANCIA
				(cAliApur)->QTD_ROM	  := (cTmp)->QTD_ROM
				(cAliApur)->VLRFECH    := 0
				(cAliApur)->GV9_DSTPOP := Posicione("GV4",1,xFilial("GV4")+(cTmp)->GV9_CDTPOP,"GV4_DSTPOP")
				(cAliApur)->EXCEDEN	  := 0
				(cAliApur)->COTANATING := 0
				(cAliApur)->VALCOTA	  := 0
				
				// Cálculo do valor de fechamento por cotas
				If (cTmp)->GV7_QTCOTA > 0
					
					// Somente calcula se a cota de viagens não foi atingida
					If (cTmp)->GV7_QTCOTA > (cTmp)->QTD_ROM
						(cAliApur)->COTANATING := (cTmp)->GV7_QTCOTA - (cTmp)->QTD_ROM
						(cAliApur)->VLRFECH 	  := (cTmp)->FREAVG * ((cTmp)->GV7_QTCOTA - (cTmp)->QTD_ROM)
						(cAliApur)->VALCOTA	  := (cTmp)->FREAVG
					EndIf
					
				Else // Cálculo do valor de fechamento por franquia/locação/km excedente
					 
					// Frete Calculado,Frete Fechamento,Val Calculo 
					
					lLocacao := (cTmp)->GV7_VLALUG > 0
					lFranquia := (cTmp)->GV7_FRQKM > 0
					lExcedente := (cTmp)->GV7_VLKMEX > 0
					
					nFech := 0
					nFech := (cTmp)->GV7_VLALUG - (cTmp)->FRETOT
					
					If lFranquia .Or. lExcedente
						
						If lExcedente
							(cAliApur)->EXCEDEN := (cTmp)->DISTANCIA - (cTmp)->GV7_FRQKM
						EndIf
						
						If !lLocacao .And. lFranquia .And. lExcedente .And. (cAliApur)->EXCEDEN > 0
							nFech := (cAliApur)->EXCEDEN * (cTmp)->GV7_VLKMEX
						Else
							nFech := nFech + ( (cAliApur)->EXCEDEN * (cTmp)->GV7_VLKMEX )
						EndIf
						
					EndIf
					
					(cAliApur)->VLRFECH := nFech
					
					/*
					// Valor do aluguel - valor pago
					(cAliApur)->VLRFECH := (cTmp)->GV7_VLALUG - (cTmp)->FRETOT
					
					// Se excedeu a franquia
					If ((cTmp)->GV7_FRQKM > 0.Or. (cTmp)->GV7_VLKMEX > 0) .And. (cTmp)->DISTANCIA > (cTmp)->GV7_FRQKM
						(cAliApur)->EXCEDEN := (cTmp)->DISTANCIA - (cTmp)->GV7_FRQKM
						
						If (cTmp)->GV7_VLALUG > 0 .Or. (cTmp)->GV7_FRQKM > 0
							(cAliApur)->VLRFECH := (cAliApur)->VLRFECH + ( (cAliApur)->EXCEDEN * (cTmp)->GV7_VLKMEX )
						Else
							// Somente calcula o excedente	
							(cAliApur)->VLRFECH := ( (cAliApur)->EXCEDEN * (cTmp)->GV7_VLKMEX )
						EndIf
						
					EndIf
					*/
					If (cAliApur)->VLRFECH < 0
						(cAliApur)->VLRFECH := 0
					EndIf
					 
				EndIf
				
			MsUnlock(cAliApur)
			(cTmp)->(dbSkip())
		EndDo
		
		(cTmp)->(dbCloseArea())
	
	EndIf
	
Return

/*Static Function ValFranquia()
	Local lLocacao, lFranquia, lExcedente
	Local nFrech
	
	lLocacao := (cTmp)->GV7_VLALUG > 0
	lFranquia := (cTmp)->GV7_FRQKM > 0
	lExcedente := (cTmp)->GV7_VLKMEX > 0
	
	nFech := 0
	nFech := (cTmp)->GV7_VLALUG - (cTmp)->FRETOT
	
	If lFranquia .Or. lExcedente
		
		If lExcedente
			(cAliApur)->EXCEDEN := (cTmp)->DISTANCIA - (cTmp)->GV7_FRQKM
		EndIf
		
		If !lLocacao .And. lFranquia .And. lExcedente .And. (cAliApur)->EXCEDEN > 0
			nFech := (cAliApur)->EXCEDEN * (cTmp)->GV7_VLKMEX
		Else
			nFech := nFech + ( (cAliApur)->EXCEDEN * (cTmp)->GV7_VLKMEX )
		EndIf
		
	EndIf
	
	(cAliApur)->VLRFECH := nFech
Return nFrech*/

Function GFEA086005_ConsultarNegociacao()
	Private cTB_CDEMIT
	Private cTB_NRTAB
	
	cTB_CDEMIT := (cAliApur)->GV9_CDEMIT //PadR(cCdTrp, TamSX3("GU3_CDEMIT")[1])
	cTB_NRTAB  := (cAliApur)->GV9_NRTAB
	
	dbSelectArea("GV9")
	GV9->( dbSetOrder(1) )
	GV9->( dbSeek(xFilial("GV9") + cTB_CDEMIT + (cAliApur)->GV9_NRTAB + (cAliApur)->GV9_NRNEG) )
	
	FWExecView('Visualizar','GFEA061A',MODEL_OPERATION_VIEW,,{||.T.})
Return

Function GFEA086006_GerarCalculo()
	Local nCount 		:= 0
	Local aRomsCalc	:= {}
	Local aCalc		
	Local lFech		:= .F.
	Local aRet			:= {}
	
	For nCount := 1 To Len(aRomsApur)
			
		If AllTrim(aRomsApur[nCount][3]) == AllTrim((cAliApur)->GU8_PLACA) .And. ;
			AllTrim(aRomsApur[nCount][4]) == AllTrim((cAliApur)->GV9_NRTAB) .And. ;
			AllTrim(aRomsApur[nCount][5]) == AllTrim((cAliApur)->GV9_NRNEG) .And. ;
			AllTrim(aRomsApur[nCount][6]) == AllTrim((cAliApur)->GV7_CDFXTV)
			 
			aAdd(aRomsCalc, aRomsApur[nCount] )
			
		EndIf 
		
	Next nCount
	
	If !Empty(aRomsCalc) .And. Len(aRomsCalc) > 0
		
		If (cAliApur)->VLRFECH > 0
		
			aRet := Confirma(aRomsCalc)
			
			If aRet[1]
				Processa({|| aRet := Calcular(aRomsCalc, aRet[2] /*aCalc*/) }, 'Realizando cálculo de fechamento','Aguarde')	
				lFech := .T.
				
				If Len(aRet) > 0
				
					MsgInfo("Foi gerado o cálculo número " + aRet[2], 'Informações fechamento')
				
				EndIf
				
			EndIf
				
		Else
			
			If MsgYesNo("Como não há valor de fechamento os romaneios terão sua situação fechamento alteradas para 'Efetuada' sem a geração de um cálculo." + CRLF + "Confirma esta ação?", 'Aviso')
				lFech := .T.
			EndIf
			
		EndIf
		
	Else
		MsgInfo("Nenhum romaneio marcado para cálculo","Atenção")
	EndIf
	
	If lFech
		
		dbSelectArea("GWN")
		GWN->( dbSetOrder(1) )
		aAreaGWN := GWN->(GetArea())
		
		// Alterar situação de fechamento dos romaneio
		For nCount := 1 To Len(aRomsCalc)
			
			If GWN->(dbSeek(aRomsCalc[nCount][1]+aRomsCalc[nCount][2]))
				
				RecLock("GWN",.F.)
					GWN->GWN_FECHAM := '3'
					GWN->GWN_DTFECH := DDATABASE
				MsUnlock()
				
			EndIf
					
		Next nCount
		
		RestArea(aAreaGWN)
		
		For nCount := 1 To Len(aRomsCalc)
			aDel(aRomsApur, aScan(aRomsApur, {|x| x[1] == aRomsCalc[nCount][1] .And. x[2] == aRomsCalc[nCount][2] }))
			aSize(aRomsApur, Len(aRomsApur) - 1)
		Next nCount
		
		RecLock(cAliApur, .F.)
			(cAliApur)->( dbDelete() )
		MsUnlock(cAliApur)
		
		(cAliApur)->( dbSkip() )
		
		oBrwRom:SetFilterDefault(FiltroRomaneios())
		Atualiza()
		
	EndIf
	
Return

Function GFEA086007_DesfazerApuracao()
	
	If MsgYesNo('Deseja desfazer a apuração?' + CRLF + 'Para realizar uma nova apuração do período, selecione os romaneios e clique em "Apurar Dados"')
		dbSelectArea(cAliApur)
		ZAP
		
		aRomsApur := {}
		Atualiza()	
	EndIf
	
Return 



Static Function MenuDef()
	Local aRotina := {}
	
	// Operation 3 (Inclusão) - Quando o browse está sem registros, 
	// é o único tipo de "Operation" que ele aceita como ação relacionada
	//ADD OPTION aRotina TITLE 'Parâmetros'  		ACTION 'GFEA086001'	OPERATION 3 ACCESS 0 
	ADD OPTION aRotina TITLE 'Consultar Romaneio'	ACTION 'GFEA086002'	OPERATION 2 ACCESS 0  
	ADD OPTION aRotina TITLE 'Retirar Pendência'	ACTION 'GFEA086003'	OPERATION 2 ACCESS 0 
	ADD OPTION aRotina TITLE 'Apurar Dados'		ACTION 'GFEA086004'	OPERATION 2 ACCESS 0
	 
Return aRotina

Static Function TreeChange(oTree)
	
	CursorWait()
	
	cCdTrp := oTree:GetCargo()
	
	oBrwRom:SetFilterDefault(FiltroRomaneios())
	Atualiza(,,.T.,.T.)
	
	CursorArrow()
	
Return Nil

Static Function CriaBrowse(cAli, oOwner, cDescription, cMenuDef, lMark, profId)
	Local oBrowse
	Default lMark := .F.
	
	If lMark
		oBrowse := FWMarkBrowse():New()
	Else
		oBrowse := FWMBrowse():New()
	EndIf
	
	oBrowse:SetOwner(oOwner)
	oBrowse:SetAlias(cAli)
	oBrowse:SetDescription(cDescription)
	oBrowse:DisableDetails()
	oBrowse:SetLocate()
	oBrowse:SetProfileID(profId)
	oBrowse:SetAmbiente(.F.)
	oBrowse:SetWalkthru(.F.)
	oBrowse:SetMenuDef(cMenuDef)
	oBrowse:SetFixedBrowse(.T.)
	
Return oBrowse

Static Function CarregaEmit()
	Local aEmits := {}
	
	dbSelectArea('GU3')
	GU3->( dbSetOrder(5) )
	
	// Transportador
	
	If GU3->( dbSeek(xFilial('GU3')+'1') )
		
		While GU3->(!Eof()) .And. GU3->GU3_TRANSP == '1'
		
			If GU3->GU3_DEDIC == '1'
				aAdd(aEmits, { AllTrim(GU3->GU3_CDEMIT), AllTrim(GU3->GU3_CDEMIT) + '-' + AllTrim(GU3->GU3_NMEMIT) })				
			EndIf
			
			GU3->( dbSkip() )
			
		EndDo
		
	EndIf
	
	// Autonomo
	
	GU3->( dbSetOrder(6) )
	
	If GU3->( dbSeek(xFilial('GU3')+'1') )
		
		While GU3->(!Eof()) .And. GU3->GU3_AUTON == '1'
		
			If GU3->GU3_DEDIC == '1'
				
				If aScan(aEmits, {|x| x[1] == AllTrim(GU3->GU3_CDEMIT)}) == 0
					aAdd(aEmits, { AllTrim(GU3->GU3_CDEMIT), AllTrim(GU3->GU3_CDEMIT) + '-' + AllTrim(GU3->GU3_NMEMIT) })
				EndIf				
				
			EndIf
			
			GU3->( dbSkip() )
			
		EndDo
		
	EndIf
	
	aSort(aEmits,,,{|x,y| x[1] < y[1]})
	
Return aEmits

Static Function X3COLTI(cCampo)
	dbSelectArea("SX3")
	SX3->( dbSetOrder(2) )
	
	If SX3->( dbSeek(cCampo) )
		Return X3TITULO()		
	EndIf
Return ''

//
// Retorna array com dados do primeiro cálculo normal encontrado para o romaneio informado
//
// aCalc := { ;
//				GWF->GWF_FILIAL, ;
//				GWF->GWF_NRCALC, ;
//				GWF->GWF_FINCAL, ;
//				GWF->GWF_TPTRIB, ; // TIPO TRIBUTAÇÃO
//				GWF->GWF_PCISS, ;  // % ISS
//				GWF->GWF_PCICMS, ; // % ICMS APLICADO
//				GWF->GWF_PCREIC, ; // % REDUÇÃO ICMS
//				GWF->GWF_CRDICM, ;
//				GWF->GWF_CRDPC, ;
//				GWF->GWF_ADICIS ;
//				GWF->GWF_TPFRET ;
//				VLPIS
//				VLCOFINS
//				VLIMPOSTO
//				GWF_EMIPAG
//				GWF_IMPOST
//			}
Static Function CalcRom(cFilRom, cNrRom, nVlFrete)
	Local aCalc 		:= {}
	Local aAreaGWF 	:= GWF->(GetArea())
	Local nVlPis, nVlCofins, nVlImposto
	Local nPcIcms, nPcIss
	
	GWF->( dbSetOrder(4) )
	
	If GWF->( dbSeek( cFilRom + cNrRom ) )
		
		While !GWF->(Eof()) .And. ;
				GWF->GWF_FILIAL == cFilRom .And. ;
				GWF->GWF_NRROM  == cNrRom
			
			If GWF->GWF_TPCALC == '1'
				
				aCalc := { ;
					GWF->GWF_FILIAL, ;
					GWF->GWF_NRCALC, ;
					GWF->GWF_FINCAL, ;
					GWF->GWF_TPTRIB, ; // TIPO TRIBUTAÇÃO
					GWF->GWF_PCISS, ;  // % ISS
					GWF->GWF_PCICMS, ; // % ICMS APLICADO
					GWF->GWF_PCREIC, ; // % REDUÇÃO ICMS
					GWF->GWF_CRDICM, ;
					GWF->GWF_CRDPC, ;
					GWF->GWF_ADICIS, ;
					GWF->GWF_TPFRET ;
				}
				
				Exit
				
			EndIf
			
			GWF->( dbSkip() )
		EndDo
		
	EndIf
	
	If aCalc[5] > 0 // Calcula ISS
	
		nPcIss := aCalc[5]
		nVlImposto	:= nVlFrete * nPcIss / 100
	
	ElseIf aCalc[6] > 0 // Calcula ICMS
	
		nPcIcms := aCalc[6]
		nVlImposto := nVlFrete * nPcIcms / 100
		
		//Redução na base ICMS
		If aCalc[7] > 0
			
			nFatRed := 1 - aCalc[7]/100
			nVlImposto := (nVlFrete * nFatRed) * nPcIcms / 100
			
		EndIf
		
	EndIf
	
	nVlPis    := Round(nVlFrete * (GetMv("MV_PCPIS") /100 ),2)
	nVlCofins := Round(nVlFrete * (GetMv("MV_PCCOFI") /100 ),2)
	
	nVlImposto := If(Empty(nVlImposto), 0, nVlImposto)
	
	aAdd(aCalc, nVlPis)
	aAdd(aCalc, nVlCofins)
	aAdd(aCalc, nVlImposto)
	
	aAdd(aCalc, GWF->GWF_EMIPAG)
	aAdd(aCalc, GWF->GWF_IMPOST)
	
	RestArea( aAreaGWF )
Return aCalc

Static Function CalcBase(aCalc)
	Local aAreaGWN := GWN->(GetArea())
	Local aAreaGWF := GWF->(GetArea())
	
	GWF->(dbSetOrder(1))
	GWF->(dbSeek(aCalc[1]+aCalc[2]))
	
	FWExecView('Visualizar','GFEC080',MODEL_OPERATION_VIEW,,{||.T.})
		
	RestArea(aAreaGWN)
	RestArea(aAreaGWF)
Return 

Static Function Confirma(aRomaneios)
	Local oDlg
	Local nAlt      		:= 300
	Local nLrg      		:= 890
	Local cDsTransp 		:= ""
	Local cTpCalc   		:= "Complementar Valor"
	Local cTpFret   		:= ""
	Local cTpTrib   		:= ""
	Local cTpImp			:= ""
	Local cAdIcms   		:= ""
	Local cBaseNrCa 		:= ''
	Local cBaseFili 		:= ''
	Local lRet 			:= .F.
	Local aRet				:= {.F.,}
	Local aCalc 			:= CalcRom( aRomaneios[1][1], aRomaneios[1][2], (cAliApur)->VLRFECH )
	Local nVlFrete 		:= (cAliApur)->VLRFECH
	Local aButtons 		:= {}
	Local aImpost 		:= StrTokArr(Posicione("SX3",2,"GWF_IMPOST","X3_CBOX"),';')
	Local aTrib   		:= StrTokArr(Posicione("SX3",2,"GWF_TPTRIB","X3_CBOX"),';')
	Local aCredPC			:= StrTokArr(Posicione("SX3",2,"GWF_CRDPC","X3_CBOX"),';')
	Local aCredImp		:= StrTokArr(Posicione("SX3",2,"GWF_CRDICM","X3_CBOX"),';')
	Local aFechamento 	:= {}
	Private nBaseICMS 	:= nVlFrete
	Private nBaseISS 		:= nVlFrete
	Private nBasePIS 		:= nVlFrete
	Private cCredPC		:= aCalc[9]
	Private cCredImp		:= aCalc[8]
	Private nRedIcms  	:= 0
	Private nPcIcms   	:= 0
	Private nPcIss    	:= 0
	Private nVlPis    	:= 0
	Private nVlIcms   	:= 0
	Private nVlIss    	:= 0
	Private nVlCofins 	:= 0
	
	aAdd(aButtons, {'',{|| CalcBase(aCalc) },'Cons Calc Base'})
	
	nVlPis 		:= aCalc[12]
	nVlCofins  	:= aCalc[13]
	
	If aCalc[5] > 0
		nVlIss  	:= aCalc[14]
	Else
		nVlIcms  	:= aCalc[14]
	EndIf
	
	nRedIcms	:= aCalc[7]
	nPcIcms	:= aCalc[6]
	nPcIss		:= aCalc[5]
	cTpImp 	:= aCalc[16]
	
	//--------------------------
	// Montagem da tela
	//--------------------------
	Define MsDialog oDlg Title "Confirmação de cálculo de fechamento" From 00,00 To nAlt,nLrg Of oMainWnd Color CLR_BLACK,RGB(225,225,225) Pixel //"Confirmação Frete Combinado"
		oDlg:lEscClose := .F.
		
		oFWLayer := FWLayer():New()
		oFWLayer:Init(oDlg,.F.)
		oFWLayer:AddLine('LINET',001,.F.)
		oFWLayer:AddLine('LINE',098,.F.)
		oFWLayer:AddLine('LINEB',001,.F.)
		oFWLayer:AddCollumn('COL',100,.T.,'LINE')
		oPnlA := oFWLayer:GetColPanel('COL','LINE')
		
		oFont12c := TFont():New('Arial',,-12,,.T.)

		cDsTransp := AllTrim(Posicione("GU3",1,xFilial("GU3")+cCdTrp,"GU3_NMEMIT"))

		If aCalc[11] == "1"
			cTpFret := "CIF" //
		ElseIf aCalc[11] == "2"
			cTpFret := "CIF Redesp." //
		ElseIf aCalc[11] == "3"
			cTpFret := "FOB" //
		ElseIf aCalc[11] == "4"
			cTpFret := "FOB Redesp." //
		ElseIf aCalc[11] == "5"
			cTpFret := "Consignado" //
		ElseIf aCalc[11] == "6"
			cTpFret := "Consignado Redesp." //
		EndIf
		
		cTpTrib := aCalc[4]

		cAdIcms := "Não"
		
		// Mostrar cálculo base
		cBaseNrCa := aCalc[2]
		cBaseFili := aCalc[1]
		
		//---------------------------------------------------------------------------------------
		@ 12,25  Say "Transportador: "   Of oPnlA COLOR CLR_BLACK Pixel
		@ 10,62  MSGET cCdTrp 	 Picture "@!" Of oPnlA When .F.   Pixel
		@10,116  MSGET cDsTransp Picture "@!" Of oPnlA When .F.   Pixel
		//---------------------------------------------------------------------------------------
		@ 27,31  Say "Tipo Cálculo: " 	 Of oPnlA COLOR CLR_BLACK Pixel 
		@ 25,62  MSGET cTpCalc   Picture "@!" Size 59,10    Of oPnlA When .F.   Pixel
		//---------------------------------------------------------------------------------------
		@ 42,16  Say "Valor Fechamento: " Of oPnlA COLOR CLR_BLACK Pixel //
		@ 40,62  MSGET nVlFrete  Picture "@E 999,999,999.99" Of oPnlA When .F.   Pixel
		
		//---------------------------------------------------------------------------------------
		@ 57,30  Say "Tipo Imposto: " Of oPnlA COLOR CLR_BLACK Pixel //
		@ 55,62  COMBOBOX cTpImp ITEMS aImpost SIZE 59,10 Of oPnlA When .T. Pixel
		
		// 2,4 - não aceita impostos
		// 1,3,5,6,7 - alerta se não informar
		
		//---------------------------------------------------------------------------------------
		@ 57,155  Say "Tipo Tribut.: " Of oPnlA COLOR CLR_BLACK Pixel //
		@ 55,184  COMBOBOX cTpTrib ITEMS aTrib SIZE 59,10 Of oPnlA When .T. Pixel
		
		
		
		//---------------------------------------------------------------------------------------
		@ 72,17  Say "Redução de ICMS: " Of oPnlA COLOR CLR_BLACK Pixel	//
		@ 70,62  MSGET nRedIcms  Picture "@E 99.99" Of oPnlA Valid Positivo() When {|| nRedIcms := If(cTpImp == "1" .And. cTpTrib $ '1;3;5;6;7',nRedIcms,0),cTpImp == "1" .And. cTpTrib $ '1;3;5;6;7' }   Pixel
		//---------------------------------------------------------------------------------------
		@ 87,34  Say "Base ICMS: " 		 Of oPnlA COLOR CLR_BLACK Pixel	//
		@ 85,62  MSGET nBaseICMS  Picture "@E 999,999,999.99" Valid Positivo() Of oPnlA When {|| nBaseICMS := If(cTpImp == "1" .And. cTpTrib $ '1;3;5;6;7',nBaseICMS,0),cTpImp == "1" .And. cTpTrib $ '1;3;5;6;7' }   Pixel
		//---------------------------------------------------------------------------------------
		@ 102,38  Say "Base ISS: " 		 Of oPnlA COLOR CLR_BLACK Pixel	//
		@ 100,62  MSGET nBaseISS   Picture "@E 999,999,999.99" Valid Positivo() Of oPnlA When {|| nBaseISS := If(cTpImp == "2" .And. cTpTrib $ '1;3;5;6;7',nBaseISS,0),cTpImp == "2" .And. cTpTrib $ '1;3;5;6;7' }   Pixel
		//---------------------------------------------------------------------------------------
		
		
		@ 27,150  Say "Tipo de Frete: "   	   Of oPnlA COLOR CLR_BLACK Pixel //
		@ 25,184  MSGET cTpFret  Picture "@!" Size 59,10 Of oPnlA When .F.   Pixel
		//---------------------------------------------------------------------------------------
		@ 42,157  Say "Valor Total: " 	 	   Of oPnlA COLOR CLR_BLACK Pixel //
		@ 40,184  MSGET nVlFrete Picture "@E 999,999,999.99" Of oPnlA When .F.   Pixel
		
		//@ 55,184  MSGET cTpTrib   Picture "@!" Size 59,10 Of oPnlA When .F.   Pixel
		//---------------------------------------------------------------------------------------
		@ 72,132  Say "Adic. ICMS/ISS Frete: " Of oPnlA COLOR CLR_BLACK Pixel //
		@ 70,184  MSGET cAdIcms  Picture "@!" Size 59,10 Of oPnlA When .F.   Pixel
		//---------------------------------------------------------------------------------------
		@ 87,149  Say "Alíquota ICMS: "        Of oPnlA COLOR CLR_BLACK Pixel //
		@ 85,184  MSGET nPcIcms  Picture "@E 99.99" Of oPnlA Valid Positivo() When {|| nPcIcms := If(cTpImp == "1" .And. cTpTrib $ '1;3;5;6;7',nPcIcms,0),cTpImp == "1" .And. cTpTrib $ '1;3;5;6;7' }  Pixel
		//---------------------------------------------------------------------------------------
		@ 102,153  Say "Alíquota ISS: "         Of oPnlA COLOR CLR_BLACK Pixel //
		@ 100,184  MSGET nPcIss   Picture "@E 99.99" Of oPnlA Valid Positivo() When {|| nPcIss := If(cTpImp == "2" .And. cTpTrib $ '1;3;5;6;7',nPcIss,0),cTpImp == "2" .And. cTpTrib $ '1;3;5;6;7' }   Pixel
		
		@ 117,21 Say "Base PIS/Cofins: " Of oPnlA COLOR CLR_BLACK Pixel	//
		@ 115,62 MSGET nBasePIS   Picture "@E 999,999,999.99" Of oPnlA When .T.   Pixel
				
		//---------------------------------------------------------------------------------------
		@ 117,160 Say "Valor PIS: " 		   Of oPnlA COLOR CLR_BLACK Pixel //
		@ 115,184 MSGET nVlPis   Picture "@E 999,999,999.99" Of oPnlA When {|| CalcPIS(nBasePIS), .F. }   Pixel
		
		@ 27,251  Say "Calc base: " Of oPnlA COLOR CLR_BLACK Pixel //
		@ 25,280  MSGET cBaseNrCa   Picture "@!" Size 59,10 Of oPnlA When .F.   Pixel
		//---------------------------------------------------------------------------------------
		@ 42,251  Say "Fil. Calc: " Of oPnlA COLOR CLR_BLACK Pixel //
		@ 40,280  MSGET cBaseFili   Picture "@!" Size 59,10 Of oPnlA When .F.   Pixel
	
		
		//---------------------------------------------------------------------------------------
		@ 87,251  Say "Valor ICMS: "   Of oPnlA COLOR CLR_BLACK Pixel //
		@ 85,280  MSGET nVlIcms   Picture "@E 999,999,999.99" Of oPnlA When {|| nVlIcms := CalcICMS(nBaseICMS, nPcIcms, nRedIcms, cTpImp, cTpTrib) , .F. }   Pixel
		//---------------------------------------------------------------------------------------
		@ 102,256  Say "Valor ISS: "    Of oPnlA COLOR CLR_BLACK Pixel //
		@ 100,280  MSGET nVlIss    Picture "@E 999,999,999.99" Of oPnlA When {|| nVlISS := CalcISS(nBaseISS, nPcIss, cTpImp, cTpTrib) , .F. }   Pixel
		//---------------------------------------------------------------------------------------
		@ 117,248 Say "Valor Cofins: " Of oPnlA COLOR CLR_BLACK Pixel //
		@ 115,280 MSGET nVlCofins Picture "@E 999,999,999.99" Of oPnlA When {|| CalcCOFINS(nBasePIS), .F. }   Pixel
		
		
		@ 87,357  Say "Cred ICMS: " Of oPnlA COLOR CLR_BLACK Pixel //
		@ 85,385  COMBOBOX cCredImp ITEMS aCredImp SIZE 59,10 Of oPnlA When .T. Pixel
		
		@ 117,345  Say "Cred Pis/Cofins: " Of oPnlA COLOR CLR_BLACK Pixel //
		@ 115,385  COMBOBOX cCredPC ITEMS aCredPC SIZE 59,10 Of oPnlA When .T. Pixel
		
		CursorArrow()
		
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||lRet := .T. ,oDlg:End()},{||lRet := .F.  ,oDlg:End(),},,aButtons) CENTERED
	
	If lRet
	
		// aCalc := { ;
		//				GWF->GWF_FILIAL, ;
		//				GWF->GWF_NRCALC, ;
		//				GWF->GWF_FINCAL, ;
		//				GWF->GWF_TPTRIB, ; // TIPO TRIBUTAÇÃO
		//				GWF->GWF_PCISS, ;  // % ISS
		//				GWF->GWF_PCICMS, ; // % ICMS APLICADO
		//				GWF->GWF_PCREIC, ; // % REDUÇÃO ICMS
		//				GWF->GWF_CRDICM, ;
		//				GWF->GWF_CRDPC, ;
		//				GWF->GWF_ADICIS ;
		//				GWF->GWF_TPFRET ;
		//				VLPIS
		//				VLCOFINS
		//				VLIMPOSTO
		//				GWF_EMIPAG
		//				GWF_IMPOST
		//				base Imposto
		//				base pis
		//			}
			
		aFechamento := Array(18)
		aFechamento[1] := aCalc[1]
		aFechamento[2] := aCalc[2]
		aFechamento[3] := aCalc[3]
		aFechamento[4] := cTpTrib
		aFechamento[5] := If(cTpImp == "2", nPcIss, 0)
		aFechamento[6] := If(cTpImp == "1", nPcIcms, 0)
		aFechamento[7] := If(cTpImp == "1", nRedIcms, 0)
		aFechamento[8] := cCredImp
		aFechamento[9] := cCredPc
		aFechamento[10] := aCalc[10]
		aFechamento[11] := aCalc[11]
		aFechamento[12] := nVlPis
		aFechamento[13] := nVlCofins
		aFechamento[14] := If(cTpImp == "1", nVlIcms, nVlIss) 
		aFechamento[15] := aCalc[15]
		aFechamento[16] := cTpImp
		aFechamento[17] := If(cTpImp=="1",nBaseICMS,nBasePIS)
		aFechamento[18] := nBasePIS
		
		aRet[1] := .T.
		aRet[2] := aFechamento
	EndIf
	
Return aRet

Static Function CalcICMS(nBase, nPct, nPctRed, cTpImp, cTpTrib)
	Local nRet := 0
	Local nFatRed
	
	If cTpImp == '1'
		nRet := nBase * nPct / 100
		
		//Redução na base ICMS
		If nPctRed > 0
			nFatRed := 1 - nPctRed / 100
			nRet := (nBase * nFatRed) * nPct / 100
		EndIf
	EndIf
Return nRet

Static Function CalcISS(nBase, nPct, cTpImp, cTpTrib)
	Local nRet := 0
	
	If cTpImp == '2'
		nRet	:= nBase * nPct / 100
	EndIf
Return nRet

Static Function CalcPIS(nBase)
	Local nRet := 0
	nRet := Round(nBase * (GetMv("MV_PCPIS") /100 ),2)
Return nRet

Static Function CalcCOFINS(nBase)
	Local nRet := 0
	nRet := Round(nBase * (GetMv("MV_PCCOFI") /100 ),2)
Return nRet

Static Function Calcular(aRomaneios, aCalc)
	Local nNovoNrCalc
	Local nCount 		:= 0
	Local cCFEXCD, cCFALUG, cCFCOTA
	Local cCdEmit	:= PadR(cCdTrp, TamSX3("GU3_CDEMIT")[1])
	Local nQtItem, nQtPeso, nValMer, nPes3, nQtM3
	Local lAdd := .F.
	//Local aCalc := {}
	Local aAreaGWN
	Local cLog, aRet
	
	// aCalc := { ;
	//				GWF->GWF_FILIAL, ;
	//				GWF->GWF_NRCALC, ;
	//				GWF->GWF_FINCAL, ;
	//				GWF->GWF_TPTRIB, ; // TIPO TRIBUTAÇÃO
	//				GWF->GWF_PCISS, ;  // % ISS
	//				GWF->GWF_PCICMS, ; // % ICMS APLICADO
	//				GWF->GWF_PCREIC, ; // % REDUÇÃO ICMS
	//				GWF->GWF_CRDICM, ;
	//				GWF->GWF_CRDPC, ;
	//				GWF->GWF_ADICIS ;
	//				GWF->GWF_TPFRET ;
	//				VLPIS
	//				VLCOFINS
	//				VLIMPOSTO
	//				GWF_EMIPAG
	//				GWF_IMPOST
	//				base Imposto
	//				base pis
	//			}
	
	aRet := {}
	
	// Gera cálculos somente se o valor do fechamento for > 0
	If (cAliApur)->VLRFECH > 0
		
		nNovoNrCalc := GETSXENUM("GWF","GWF_NRCALC")	
		//aCalc := CalcRom( aRomaneios[1][1], aRomaneios[1][2], (cAliApur)->VLRFECH ) 
		aRet := { xFilial("GWF"), nNovoNrCalc }
		
		dbSelectArea("GWF")
		GWF->( dbSetOrder(1) )
		
		If !GWF->( dbSeek(xFilial("GWF")+nNovoNrCalc) )
			
			RecLock("GWF",.T.)
											
				GWF->GWF_FILIAL  	:= xFilial("GWF")
				GWF->GWF_NRCALC  	:= nNovoNrCalc
				GWF->GWF_DTCRIA  	:= DDATABASE
				GWF->GWF_HRCRIA  	:= TIME()
				GWF->GWF_USUCRI  	:= cUserName
				GWF->GWF_TRANSP  	:= cCdEmit
				GWF->GWF_AGRUP   	:= '2' // 2-Não
				GWF->GWF_ORIGEM  	:= '3' // 3-APURAÇÃO PERÍODO
				GWF->GWF_TPCALC  	:= '2' // 2-COMPL VALOR
				GWF->GWF_IDFRVI	:= '2'
				GWF->GWF_SEQTRE		:= '01'
				
				GWF->GWF_EMIPAG	:= aCalc[15]
				GWF->GWF_IMPOST	:= aCalc[16]
				
				//
				// Dados copiados do cálculo normal do primeiro romaneio
				//
				GWF->GWF_FINCAL	:= aCalc[3]
				GWF->GWF_TPTRIB	:= aCalc[4]
				GWF->GWF_PCISS	:= aCalc[5]
				GWF->GWF_PCICMS	:= aCalc[6]
				GWF->GWF_PCREIC	:= aCalc[7]
				GWF->GWF_CRDICM	:= aCalc[8]
				GWF->GWF_CRDPC	:= aCalc[9]
				GWF->GWF_ADICIS	:= aCalc[10]
				GWF->GWF_TPFRET  	:= aCalc[11]
				
				//
				GWF->GWF_BAPICO  := aCalc[18]
				GWF->GWF_VLPIS   := aCalc[12]
				GWF->GWF_VLCOFI  := aCalc[13]
				
				GWF->GWF_BASICM  := 0				
				GWF->GWF_VLICMS  := 0
				GWF->GWF_BASISS  := 0
				GWF->GWF_VLISS   := 0
				
				If aCalc[5] > 0
					GWF->GWF_BASISS  := aCalc[17]
					GWF->GWF_VLISS   := aCalc[14]
				Else
					GWF->GWF_BASICM  := aCalc[17]				
					GWF->GWF_VLICMS  := aCalc[14]
				EndIf
				
				cRoms := ''
				
				For nCount := 1 To Len(aRomaneios)
					If nCount > 1
						cRoms += ','
					EndIf
					
					cRoms += aRomaneios[nCount][1] + '/' + aRomaneios[nCount][2]
				Next nCount
				
				cLog := "Calculo realizado pelo programa de fechamento." + CRLF
				cLog += "----------------------------------------------" + CRLF
				cLog += "Romaneios (filial/nr romaneio): " + CRLF + cRoms + CRLF
				cLog += "Cálculo base utilizado (filial/nr calc): " + CRLF 
				cLog += aCalc[1] + "/" + aCalc[2] + CRLF
				cLog += "----------------------------------------------" + CRLF
				
				If (cAliApur)->GV7_QTCOTA > 0
					cLog += "Neg. Cotas" + CRLF
					cLog += "Cotas contratadas: " + Str((cAliApur)->GV7_QTCOTA) + CRLF
					cLog += "Qtd não utilizada: " + Str((cAliApur)->QTD_ROM) + CRLF
					cLog += "Val médio serviço: " + Str((cAliApur)->FREAVG) + CRLF
					cLog += "Total Fech Cotas: " + Str((cAliApur)->VLRFECH) + CRLF
				Else
				
					nSaldo := (cAliApur)->FRETOT
					
					If (cAliApur)->GV7_VLALUG > 0
					
						cLog += "Neg. Locação" + CRLF
						cLog += "Valor aluguel: " + Str((cAliApur)->GV7_VLALUG) + CRLF
						cLog += "Valor já pago: " + Str((cAliApur)->FRETOT) + CRLF
						
						If (cAliApur)->GV7_VLALUG > (cAliApur)->FRETOT
							cLog += "Vl comp locação: " + Str((cAliApur)->GV7_VLALUG - (cAliApur)->FRETOT) + CRLF
							nSaldo := 0
						Else
							cLog   := "** Não gera componente locação **" + CRLF
							nSaldo := (cAliApur)->FRETOT - (cAliApur)->GV7_VLALUG 
						EndIf
						
						If nSaldo > 0
							cLog += "Saldo Vl Pago: " + Str(nSaldo) + CRLF
						EndIf
						
					EndIf
					
				    If (cAliApur)->GV7_FRQKM > 0 .Or. (cAliApur)->GV7_VLKMEX > 0
					
						cLog += "Neg. Franquia Km" + CRLF
						
						cLog += "Franquia contratada: " + Str((cAliApur)->GV7_FRQKM) + CRLF
						cLog += "Franquia utilizada: " + Str((cAliApur)->DISTANCIA) + CRLF
						
						If (cAliApur)->DISTANCIA > (cAliApur)->GV7_FRQKM
							
							cLog += "Km Excedente: " + Str((cAliApur)->DISTANCIA - (cAliApur)->GV7_FRQKM) + CRLF
							cLog += "Valor x Km: " + Str((cAliApur)->GV7_VLKMEX) + CRLF
							
							If (cAliApur)->GV7_VLALUG <= 0 .And. (cAliApur)->GV7_FRQKM > 0
								nExcedente := ((cAliApur)->DISTANCIA - (cAliApur)->GV7_FRQKM) * (cAliApur)->GV7_VLKMEX	
							Else
								If nSaldo > 0
									cLog += "Saldo Vl Pago: " + Str(nSaldo) + CRLF			
								EndIf
								
								nExcedente := ((cAliApur)->DISTANCIA - (cAliApur)->GV7_FRQKM) * (cAliApur)->GV7_VLKMEX - nSaldo
							EndIf
							
							cLog += "Vl comp franquia: " + Str(nExcedente) + CRLF
							
						Else
							cLog += "** Não houve excedente de km ** " + CRLF
						EndIf
						
					EndIf
					
				EndIf
				
				GWF->GWF_OBS     		:= cLog //"Cálculo realizado pelo programa de fechamento"
				
			MsUnLock("GWF")
			
			lAdd := .T.
			
		EndIf
		
		//
		// Relacionar doctos de carga
		//
		If lAdd
		
			nQtPeso := 0
			nQtItem := 0
			nValMer := 0
			nPes3	 := 0 
			nQtM3	 := 0 
			
			For nCount := 1 To Len(aRomaneios)
				
				dbSelectArea("GW1")
				GW1->(dbSetOrder(9))
				If GW1->(dbSeek(aRomaneios[nCount][1] + aRomaneios[nCount][2]))
					
					While !GW1->(Eof()) .And. ;
							GW1->GW1_FILIAL == aRomaneios[nCount][1] .And. ;
							GW1->GW1_NRROM == aRomaneios[nCount][2]
						
						dbSelectArea("GWH")
						GWH->( dbSetOrder(1) )
						If !GWH->( dbSeek(xFilial("GWH")+nNovoNrCalc+GW1->GW1_CDTPDC+GW1->GW1_EMISDC+GW1->GW1_SERDC+GW1->GW1_NRDC) )
					    	RecLock("GWH",.T.)								
								GWH->GWH_FILIAL  := xFilial("GWH")
								GWH->GWH_NRCALC  := nNovoNrCalc
								GWH->GWH_NRDC    := GW1->GW1_NRDC           
								GWH->GWH_EMISDC  := GW1->GW1_EMISDC
								GWH->GWH_SERDC   := GW1->GW1_SERDC   			
								GWH->GWH_CDTPDC  := GW1->GW1_CDTPDC				
							MsUnLock("GWH")
						EndIf
						
						dbSelectArea("GW8")
						GW8->(dbSetOrder(1))
						If GW8->(dbSeek(GW1->GW1_FILIAL+GW1->GW1_CDTPDC+GW1->GW1_EMISDC+GW1->GW1_SERDC+GW1->GW1_NRDC))
							
							While !GW8->(Eof()) .And. ;
									GW8->GW8_FILIAL == GW1->GW1_FILIAL .And. ; 
									GW8->GW8_CDTPDC == GW1->GW1_CDTPDC .And. ;
									GW8->GW8_EMISDC == GW8->GW8_EMISDC .And. ;
									GW8->GW8_SERDC == GW1->GW1_SERDC .And. ;
									GW8->GW8_NRDC == GW1->GW1_NRDC
									
								nQtPeso += GW8->GW8_PESOR
								nQtItem += GW8->GW8_QTDE
								nValMer += GW8->GW8_VALOR
								nPes3	 += GW8->GW8_PESOC 
								nQtM3	 += GW8->GW8_VOLUME
								
								GW8->( dbSkip() )
							EndDo
						EndIf
						
						GW1->(dbSkip())
					EndDo
					
				EndIf 
					
			Next nCount
			
			//
			// Consultar qual o componente
			//
			
			cCFEXCD := Posicione("GV9",1,xFilial("GV9")+cCdEmit+(cAliApur)->GV9_NRTAB+(cAliApur)->GV9_NRNEG,"GV9_CFEXCD") // componente para excedente
			cCFALUG := Posicione("GV9",1,xFilial("GV9")+cCdEmit+(cAliApur)->GV9_NRTAB+(cAliApur)->GV9_NRNEG,"GV9_CFALUG") // componente para locação
			cCFCOTA := Posicione("GV9",1,xFilial("GV9")+cCdEmit+(cAliApur)->GV9_NRTAB+(cAliApur)->GV9_NRNEG,"GV9_CFCOTA") // componente para cota
				 
			If (cAliApur)->GV7_QTCOTA > 0 // Negociação por cotas
			
				RecLock("GWI",.T.)
					GWI->GWI_FILIAL   := xFilial("GWI")  
					GWI->GWI_NRCALC   := nNovoNrCalc
					GWI->GWI_CDCOMP   := cCFCOTA
					GWI->GWI_CDCLFR   := (cAliApur)->GV9_CDCLFR
					GWI->GWI_CDTPOP   := (cAliApur)->GV9_CDTPOP
					GWI->GWI_VLFRETE  := (cAliApur)->VLRFECH 
					GWI->GWI_TOTFRE   := "1"
					GWI->GWI_QTCALC   := (cAliApur)->GV7_QTCOTA - (cAliApur)->QTD_ROM // qtd cotas
					GWI->GWI_BASICM	:= Posicione("GUY",1,xFilial("GUY")+cCdEmit+(cAliApur)->GV9_NRTAB+(cAliApur)->GV9_NRNEG+cCFCOTA,"GUY_BAPICO")
					GWI->GWI_BASPIS	:= Posicione("GUY",1,xFilial("GUY")+cCdEmit+(cAliApur)->GV9_NRTAB+(cAliApur)->GV9_NRNEG+cCFCOTA,"GUY_BASIMP")
					GWI->GWI_IDMIN	:= '2'
				MsUnLock("GWI")
				
			Else // Negociação por franquia
				
				nSaldo := (cAliApur)->FRETOT 
				
				// Locação
				If (cAliApur)->GV7_VLALUG > 0 // Negociação tem locação
					
					// Só cria o componente se o valor da locação for maior do que o valor já calculado
					If (cAliApur)->GV7_VLALUG > (cAliApur)->FRETOT
					
						RecLock("GWI",.T.)
							GWI->GWI_FILIAL   := xFilial("GWI")  
							GWI->GWI_NRCALC   := nNovoNrCalc
							GWI->GWI_CDCOMP   := cCFALUG
							GWI->GWI_CDCLFR   := (cAliApur)->GV9_CDCLFR
							GWI->GWI_CDTPOP   := (cAliApur)->GV9_CDTPOP
							GWI->GWI_VLFRETE  := (cAliApur)->GV7_VLALUG - (cAliApur)->FRETOT
							GWI->GWI_TOTFRE   := "1"
							GWI->GWI_BASICM	:= Posicione("GUY",1,xFilial("GUY")+cCdEmit+(cAliApur)->GV9_NRTAB+(cAliApur)->GV9_NRNEG+cCFALUG,"GUY_BAPICO")
							GWI->GWI_BASPIS	:= Posicione("GUY",1,xFilial("GUY")+cCdEmit+(cAliApur)->GV9_NRTAB+(cAliApur)->GV9_NRNEG+cCFALUG,"GUY_BASIMP")
							GWI->GWI_QTCALC   := 1
							GWI->GWI_IDMIN	:= '2'
						MsUnLock("GWI")
						
						nSaldo := 0
					Else
						// Diminiu do saldo o valor já pago na locação
						nSaldo := (cAliApur)->FRETOT - (cAliApur)->GV7_VLALUG 
					EndIf
				EndIf
				
				//Excedente franquia
				If ( (cAliApur)->GV7_FRQKM > 0 .Or. (cAliApur)->GV7_VLKMEX > 0 ) .And. (cAliApur)->DISTANCIA > (cAliApur)->GV7_FRQKM
					
					If (cAliApur)->GV7_VLALUG <= 0 .And. (cAliApur)->GV7_FRQKM > 0
						nExcedente := ((cAliApur)->DISTANCIA - (cAliApur)->GV7_FRQKM) * (cAliApur)->GV7_VLKMEX	
					Else
						nExcedente := ((cAliApur)->DISTANCIA - (cAliApur)->GV7_FRQKM) * (cAliApur)->GV7_VLKMEX - nSaldo
					EndIf
					
					If cCFEXCD == cCFALUG .And. GWI->(dbSeek(xFilial("GWI")+nNovoNrCalc+(cAliApur)->GV9_CDCLFR+(cAliApur)->GV9_CDTPOP+cCFEXCD))
						RecLock("GWI",.F.)
							GWI->GWI_VLFRETE	:= GWI->GWI_VLFRETE + nExcedente
					Else
						RecLock("GWI",.T.)
							GWI->GWI_FILIAL   := xFilial("GWI")  
							GWI->GWI_NRCALC   := nNovoNrCalc
							GWI->GWI_CDCOMP   := cCFEXCD
							GWI->GWI_CDCLFR   := (cAliApur)->GV9_CDCLFR
							GWI->GWI_CDTPOP 	:= (cAliApur)->GV9_CDTPOP
							GWI->GWI_TOTFRE 	:= "1"
							GWI->GWI_BASICM	:= Posicione("GUY",1,xFilial("GUY")+cCdEmit+(cAliApur)->GV9_NRTAB+(cAliApur)->GV9_NRNEG+cCFEXCD,"GUY_BAPICO")
							GWI->GWI_BASPIS	:= Posicione("GUY",1,xFilial("GUY")+cCdEmit+(cAliApur)->GV9_NRTAB+(cAliApur)->GV9_NRNEG+cCFEXCD,"GUY_BASIMP")
							GWI->GWI_QTCALC	:= (cAliApur)->DISTANCIA - (cAliApur)->GV7_FRQKM
							GWI->GWI_IDMIN	:= '2'
							GWI->GWI_VLFRETE	:= nExcedente
					EndIf
					
					MsUnLock("GWI")
					
				EndIf
				
			EndIf
			
			dbSelectArea("GWG")
			GWG->( dbSetOrder(1) )
			If !GWG->( dbSeek(xFilial("GWG") + nNovoNrCalc + (cAliApur)->GV9_CDCLFR + (cAliApur)->GV9_CDTPOP ) )
		    	RecLock("GWG",.T.)
		    		GWG->GWG_FILIAL := xFilial("GWG")
					GWG->GWG_NRCALC := nNovoNrCalc								
					GWG->GWG_CDEMIT := cCdEmit  
					GWG->GWG_DTVALI := Posicione("GV9",1,xFilial("GV9")+cCdEmit+(cAliApur)->GV9_NRTAB+(cAliApur)->GV9_NRNEG,"GV9_DTVALI")
					GWG->GWG_NRTAB  := (cAliApur)->GV9_NRTAB   
					GWG->GWG_NRNEG  := (cAliApur)->GV9_NRNEG
					GWG->GWG_CDTPOP := (cAliApur)->GV9_CDTPOP
					GWG->GWG_CDCLFR := (cAliApur)->GV9_CDCLFR
					GWG->GWG_CDTPVC := (cAliApur)->GV7_CDTPVC
					GWG->GWG_CDFXTV := (cAliApur)->GV7_CDFXTV
					GWG->GWG_QTPESO := nQtPeso
					GWG->GWG_QTITEM := nQtItem
					GWG->GWG_VLMERC := nValMer
					GWG->GWG_PESCUB := nPes3
					GWG->GWG_QTM3   := nQtM3			
				MsUnLock("GWG")
			EndIf
			
			ConfirmSX8()
			
			// Rateio contabil
			aRetRateio := GFERatCal(.F., nNovoNrCalc)
			//If aRetRateio[1] == .F.
			// 	GFEMsgErro("Não foi possível gerar movimentos contábeis para o cálculo: " + nNovoNrCalc)
			//EndIf
			
		EndIf
		
	EndIf
	
Return aRet

Static Function Atualiza(lRom, lVei, lDesmarca, lCarrega)
	Default lRom := .T.
	Default lVei := .T.
	Default lDesmarca := .F.
	Default lCarrega  := .F.
	
	If lDesmarca
		aRoms := {}
	EndIf
	
	If lCarrega
		If lDesmarca
			aRomsApur := {}
		EndIf
		
		CarregaDados()
	EndIf
	
	If lVei
		oBrwVei:UpdateBrowse()
	EndIf
	
	If lRom
		oBrwRom:Refresh()
	EndIf
	
Return