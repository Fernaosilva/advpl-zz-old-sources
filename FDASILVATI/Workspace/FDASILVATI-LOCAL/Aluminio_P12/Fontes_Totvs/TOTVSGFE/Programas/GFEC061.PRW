	#INCLUDE "GFEC061.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"

/*--------------------------------------------------------------------------------------------------
{Protheus.doc} GFEC061
Consulta de Tabela de Frete.

@sample
GFEC061()

@author Octávio Augusto Felippe de Macedo / Alan Victor Lamb
@since 06/11/09
@version 1.0
--------------------------------------------------------------------------------------------------*/


/*/{Protheus.doc} GFEPanelCss
@author Alan Victor Lamb
@since 04/09/2013
@version 1.0

@description
Classe utilizada para ser um container do objeto FWMVCWindow sem a necessidade de ser um MSDialog.
No método Show do FWMVCWindow era setada a propriedade "lEscClose" que o TPanelCss não possui, 
gerando erro de execução no programa.
/*/
Class GFEPanelCss From TPanelCss
	Data lEscClose
	Method New() Constructor
EndClass

Method New(nRow, nCol, cText, oWnd, lCentered, lPar6, nClrText, nClrBack, nWidth, nHeight, lLowered, lRaised) Class GFEPanelCss
	:New(nRow, nCol, cText, oWnd, lCentered, lPar6, nClrText, nClrBack, nWidth, nHeight, lLowered, lRaised)
	::lEscClose := .F.
Return Self

Class GFETree /*From LongNameClass*/
	Data oDlg
	Data oLayer
	Data oTree
	Data aLayer
	Data oMain
	Data aCompsAct
	Data oComp
	Data aNodes	
	Data oFWMVCWindow
	Data oView
	
	Method New() Constructor 
	Method SetNodes(aNodes)
	Method AssembleTree(aNodes, nLevel)
	Method AddMultiBrowse(aStruct, cCargo)
	Method TreeChange()
	Method Activate(lActAfter)
	Method LoadView(cView,oOwner)
EndClass

//--------------------------------------------------------------

Method New() Class GFETree
	
	Local aSize
	Local oQuit
	Local oPanelBot
	
	aSize := MsAdvSize()
	
	::aLayer     := {}
	::aCompsAct  := {}
	::oComp      := Nil
	
	::oDlg := MSDialog():New(aSize[1], aSize[2], aSize[6], aSize[5], "Consulta Tabela de Frete",,,,, CLR_BLACK, CLR_WHITE,,, .T.)
	::oDlg:lEscClose := .F.
			
		::oLayer := FWLayer():New()
		
		::oLayer:Init(::oDlg, .F.)
		
		::oLayer:AddCollumn('Col01', 30, .F.)
			
			::oLayer:AddWindow('Col01', 'Win_Tree', 'Consultas', 100, .F., .F.,{|| },,{|| })
				
				oPanelBot := tPanel():New(0,0,"",::oLayer:getWinPanel('Col01', 'Win_Tree'),,,,,RGB(239,243,247),000,015)
				oPanelBot:Align			:= CONTROL_ALIGN_BOTTOM
				
				oQuit := THButton():New(0, 0, "Sair", oPanelBot, {|| If(!Empty(::oFWMVCWindow),::oFWMVCWindow:oView:DeActivate(),),::oDlg:End() }, , , , )
				oQuit:Align := CONTROL_ALIGN_RIGHT
				oQuit:SetColor(RGB(002,070,112),)
				
				::oTree := dbTree():New(0, 0, 0, 0, ::oLayer:getWinPanel('Col01', 'Win_Tree'), {|| ::TreeChange()},, .T.)
				::oTree:Align := CONTROL_ALIGN_ALLCLIENT
			
		::oLayer:AddCollumn('Col02', 70, .F.)
		
		::oMain := ::oLayer:GetColPanel('Col02')
		
Return Self

//--------------------------------------------------------------

Method SetNodes(aNodes) Class GFETree
	
	::aNodes := aNodes
	
Return

//--------------------------------------------------------------

Method AssembleTree(aNodes, nLevel, lLoop, cParSeek) Class GFETree
	
	Local nNode
	Local cCargo
	Local cTbl
	Local aArea
	
	Default nLevel := 0
	Default lLoop  := .F.
	
	For nNode := 1 To Len(aNodes)
		
		If Len(aNodes[nNode]) < 7 .Or. Empty(aNodes[nNode][7]) .Or. &(aNodes[nNode][7][1]) 
			
			If Empty(aNodes[nNode][5]) .Or. lLoop
			
				If !Empty(aNodes[nNode][6])
					
					If !lLoop
					
						cCargo := IIf(nLevel == 0 , PadR(Str(nNode - 1), 100), cValToChar(nLevel - 1) + "." + PadR(cValToChar(nNode - 1), 100 - Len(cValToChar(nLevel - 1) + ".")))
						
					Else
						
						cCargo := "L" + cValToChar(nLevel - 1) + "." +  cValToChar(nNode - 1) + ";" + IIf(Empty(aNodes[nNode][5]), "", &( aNodes[nNode][5][3] ) )
						
					EndIf
					
					If !Empty(cParSeek)
					
						cCargo += ";" + cParSeek
						
					EndIf
					
					::oTree:AddTree(IIf(lLoop .And. !Empty(aNodes[nNode][5]), &(aNodes[nNode][1]), aNodes[nNode][1]) + Replicate(" ", 50), .T.,,, aNodes[nNode][2], aNodes[nNode][3], cCargo)
					
						::AssembleTree(aNodes[nNode][6], nLevel + 1, If(!Empty(aNodes[nNode][6][1][5]), .F., lLoop), cParSeek)
					
					::oTree:EndTree()
					
				Else
					
					If !lLoop
		
						cCargo := cValToChar(nLevel - 1) + "." + PadR(cValToChar(nNode - 1), 100 - Len(cValToChar(nLevel - 1) + "."))
						
					Else
						
						cCargo := "L" + cValToChar(nLevel - 1) + "." +  cValToChar(nNode - 1) + ";" + IIf(Empty(aNodes[nNode][5]), "", &( aNodes[nNode][5][3] ) )
						
					EndIf
					
					If !Empty(cParSeek)
						cCargo += ";" + cParSeek
					EndIf
					
					::oTree:AddTreeItem(IIf(lLoop .And. !Empty(aNodes[nNode][5]), &(aNodes[nNode][1]), aNodes[nNode][1]), aNodes[nNode][2],, cCargo)
					
				EndIf
				
				::AddMultiBrowse(aNodes[nNode][4], cCargo, lLoop)			
			
			Else
				
				cTbl := aNodes[nNode][5][1]
				
				dbSelectArea(cTbl)
				(cTbl)->( dbSetOrder(aNodes[nNode][5][2]) )
				
				If !Empty(aNodes[nNode][5][4])
					(cTbl)->( dbSeek(&(aNodes[nNode][5][4])) ) 								
				Else
					(cTbl)->( dbGoTop() )
				EndIf
				
				If (cTbl)->( Found() ) .Or. Empty(aNodes[nNode][5][4])
							
					While !(cTbl)->( Eof() ) .And. ( Empty(aNodes[nNode][5][4]) .Or. &(aNodes[nNode][5][4]) == &(aNodes[nNode][5][5]))
						
						aArea := (cTbl)->( GetArea() )
						
						::AssembleTree(aNodes, nLevel + 1, .T., (cTbl+"|"+AllTrim(Str((cTbl)->(IndexOrd())))+"|"+(cTbl)->(&(IndexKey()))))
						
						RestArea(aArea)
						
						(cTbl)->( dbSkip() )
						
					EndDo
				
				EndIf
				
			EndIf
		EndIf
	Next nNode
	
Return

//--------------------------------------------------------------

/*/{Protheus.doc} AddMultiBrowse
	
@author Octávio Augusto Felippe de Macedo / Alan Victor Lamb
@since 06/08/2013
@version 1.0

@param aStruct, Array
@param cTCargo, Caractere
@param lLoop, Lógico

@description
Método responsável pela criação do componente de exibição de um determinado nó.

/*/

Method AddMultiBrowse(aStruct, cTCargo, lLoop) Class GFETree
	
	Local oLayer
	Local oComp
	Local nHSize
	Local nVSize
	Local nLine
	Local nCol
	Local cLine
	Local cCol
	Local aFields
	Local cCargo := IIf(lLoop, SubStr(cTCargo, 1, At(";", cTCargo) - 1), cTCargo)
	Local nCount, nCount2
	Local aComps, aCoors
	Local aListFields
	
	If !Empty(aStruct)
		
		If lLoop .And. AScan(::aLayer, {|x| x[1] == cCargo}) > 0
			Return
		EndIf
		
		nVSize := 100/Len(aStruct)
		
		oLayer := FWLayer():New()
		
		oLayer:Init(::oMain, .F.)
		
		For nLine := 1 To Len(aStruct)
			
			nHSize := 100/Len(aStruct[nLine])
			
			cLine := 'Line' + StrZero(nLine, 2)
			
			oLayer:AddLine(cLine, nVSize, .F.)
			
			For nCol := 1 To Len(aStruct[nLine])
				
				cCol := 'Col' + StrZero(nCol, 2)
				
				oLayer:AddCollumn(cCol, nHSize, .F., cLine)
				
				If aStruct[nLine][nCol][3] == 1
				
					//Cria o browse
					oComp := FWMBrowse():New()
					oComp:DisableDetails()
					oComp:SetOwner(oLayer:getColPanel(cCol, cLine))
					oComp:SetDescription(aStruct[nLine][nCol][2])
					oComp:SetProfileID(cCargo)
					oComp:SetFixedBrowse(.T.)
					
					If !Empty(aStruct[nLine][nCol][4])
						
						oComp:SetFilterDefault(aStruct[nLine][nCol][4])
						
					EndIf
					
					If !Empty(aStruct[nLine][nCol][5])
						
						oComp:SetTemporary(.T.)
						oComp:SetFields(aStruct[nLine][nCol][5])
						
						If !Empty(aStruct[nLine][nCol][6])
							oComp:SetQueryIndex(aStruct[nLine][nCol][6])
						EndIf
						
						If !Empty(aStruct[nLine][nCol][7])
							oComp:SetSeek(,aStruct[nLine][nCol][7])
						EndIf
						
					EndIf
					
					oComp:SetAlias(aStruct[nLine][nCol][1])
					
				ElseIf aStruct[nLine][nCol][3] == 2
					
					//Cria o formulário msmget
					aFields := {}
					
					dbSelectArea("SX3")
					SX3->( dbSetOrder(1) )
					SX3->( dbSeek(aStruct[nLine][nCol][1]) )
					
					While !SX3->( Eof() ) .And. SX3->X3_ARQUIVO == aStruct[nLine][nCol][1]
						
						If X3Uso(SX3->X3_USADO) .And. SX3->X3_CONTEXTO == "R"
							AAdd(aFields, SX3->X3_CAMPO)
						EndIf
						
						SX3->( dbSkip() )
						
					EndDo
					
					oComp := MsmGet():New(aStruct[nLine][nCol][1],, MODEL_OPERATION_VIEW,,,, aFields, {0, 0, 0, 0},,;    
										  ,,,, oLayer:GetColPanel(cCol, cLine),,,,,.T.,,,,,,)
					
					oComp:oBox:Align := CONTROL_ALIGN_ALLCLIENT
					
				ElseIf aStruct[nLine][nCol][3] == 3
					
					// cria as pastas
					
					oComp := TFolder():New(0,0,{},,oLayer:GetColPanel(cCol, cLine),,,,.T.,,(oLayer:GetColPanel(cCol, cLine):nwidth/2),(oLayer:GetColPanel(cCol, cLine):nHeight/2))
					oComp:Align := CONTROL_ALIGN_ALLCLIENT
					
					aComps := {}
					
					For nCount := 1 To Len(aStruct[nLine][nCol][4])
						oComp:AddItem(aStruct[nLine][nCol][4][nCount][1], .F.)
						
						aAdd(aComps, { FWBrowse():New(), aStruct[nLine][nCol][4][nCount][3] } )
						
						aComps[nCount][1]:SetOwner(oComp:aDialogs[nCount])
						aComps[nCount][1]:SetAlias(aStruct[nLine][nCol][4][nCount][2])
						aComps[nCount][1]:SetFilterDefault(aStruct[nLine][nCol][4][nCount][3])
						
						If !Empty(aStruct[nLine][nCol][4][nCount][4])
							
							For nCount2 := 1 To Len(aStruct[nLine][nCol][4][nCount][4])
								aComps[nCount][1]:AddColumn(aStruct[nLine][nCol][4][nCount][4][nCount2])
							Next nCount2
							
						EndIf
						
						aComps[nCount][1]:SetDataTable()
						aComps[nCount][1]:DisableFilter()
						aComps[nCount][1]:DisableConfig()
						aComps[nCount][1]:DisableLocate()
						aComps[nCount][1]:DisableReport()
						aComps[nCount][1]:DisableSeek()
						aComps[nCount][1]:DisableSaveConfig()
												
					Next nCount
					
					oComp := { oComp, aComps }
				
				ElseIf aStruct[nLine][nCol][3] == 4
					// Execução de ViewDef
					
					oPanelCss := GFEPanelCss():New(/*nRow*/, /*nCol*/, /*cText*/, oLayer:GetColPanel(cCol, cLine), /*lCentered, lPar6, nClrText, nClrBack, nWidth, nHeight, lLowered, lRaised*/)
					oPanelCss:Align := CONTROL_ALIGN_ALLCLIENT
					//oPanelCss:SetOwner(oLayer:GetColPanel(cCol, cLine))
					
					oComp := { aStruct[nLine][nCol][4], oPanelCss }
					
					//oComp := { aStruct[nLine][nCol][4], oLayer:GetColPanel(cCol, cLine) }
					
					/*aCoors := FWGetDialogSize(oLayer:GetColPanel(cCol, cLine))
					
					oComp := FWMVCWindow():New()
					oComp:SetOwner(oLayer:GetColPanel(cCol, cLine))
					oComp:SetPos(aCoors[1],aCoors[2])
					oComp:SetSize(aCoors[3],aCoors[4])
					oComp:SetUseControlBar(.F.)
					
					oComp:SetView(FWLoadView(aStruct[nLine][nCol][4]))
					oComp:oView:SetOperation(1)
				
					// Remove as consultas padrão dos campos do formulário.
					// Se não forem removidas, dá erro de execução quando são acessadas.
					 
					aListFields := oComp:oView:GetListFields()
					For nCount := 1 To Len(aListFields)
						oComp:oView:GetViewStruct(aListFields[nCount,1]):SetProperty(aListFields[nCount,2], MVC_VIEW_LOOKUP, '')
					Next nCount
					
					oComp:Activate(,,Nil,,.F.)*/
					
				EndIf
				
				AAdd(::aCompsAct, {cCargo, oComp, aStruct[nLine][nCol], .T., lLoop})
				
			Next nCol
			
		Next nLine
		
		oLayer:Hide()
		
		AAdd(::aLayer, {cCargo, oLayer})
		
	EndIf
	
Return

//--------------------------------------------------------------
/*/{Protheus.doc} TreeChange
	
@author Octávio Augusto Felippe de Macedo / Alan Victor Lamb
@since 06/08/2013
@version 1.0

@description
Método responsável pela atualização do componente de exibição de um determinado nó.

*/
Method TreeChange() Class GFETree
	
	Local nPos
	Local nBrw
	Local nComps
	Local cCargo
	Local cTmp
	Local aSeek
	Local nCount
	
	If !Empty(::oComp)
		::oComp:Hide()
	EndIf
	
	cCargo := IIf(At(";", ::oTree:GetCargo()) > 0, SubStr(::oTree:GetCargo(), 1, At(";", ::oTree:GetCargo()) - 1), ::oTree:GetCargo())
	
	cTmp := SubStr(::oTree:GetCargo(), At(";", ::oTree:GetCargo()) + 1) 
	
	//
	// Dá um seek em alguma tabela de nível "superior" (se necessário)
	// Utilizado para que apareça o registro correto do nó.
	//
	If At(";", cTmp) > 0
		aSeek	:= StrToKArr(Substr(cTmp, At(";",cTmp)+1), "|")
		cTmp	:= Substr(cTmp, 1, At(";",cTmp)-1)
		
		If !Empty(aSeek) .AND. Len(aSeek) == 3
			dbSelectArea(aSeek[1])
			(aSeek[1])->(dbSetOrder(Val(aSeek[2])))
			If !Empty( (aSeek[1])->( dbFilter() ) )
				(aSeek[1])->( dbClearFilter() )
			EndIf
			(aSeek[1])->(dbSeek(aSeek[3]))
		EndIf
		
	EndIf
	
	For nComps := 1 To Len(::aCompsAct)
		
		If AllTrim(::aCompsAct[nComps][1]) == AllTrim(cCargo)
			
			If ::aCompsAct[nComps][3][3] == 1 .And. ::aCompsAct[nComps][4]  // FWMBROWSE
			
				// Quando FWMBrowse ainda não estiver ativado
				::aCompsAct[nComps][2]:SetFilterDefault(::aCompsAct[nComps][3][4])
				::aCompsAct[nComps][4] := .F.
				::aCompsAct[nComps][2]:Activate()
				
			ElseIf ::aCompsAct[nComps][3][3] == 1 .And. !::aCompsAct[nComps][4] // FWMBROWSE
				
				// Quando FWMBrowse já estiver ativado
				::aCompsAct[nComps][2]:SetFilterDefault(::aCompsAct[nComps][3][4])
				::aCompsAct[nComps][2]:Refresh()
				
			ElseIf ::aCompsAct[nComps][3][3] == 2 // MSMGET
				
				
				dbSelectArea(::aCompsAct[nComps][3][1])
				(::aCompsAct[nComps][3][1])->( dbSetOrder(1) )
				
				If !Empty( (::aCompsAct[nComps][3][1])->( dbFilter() ) )
					(::aCompsAct[nComps][3][1])->( dbClearFilter() )
				EndIf
				
				If (::aCompsAct[nComps][3][1])->( dbSeek(IIf(::aCompsAct[nComps][5], cTmp, ::aCompsAct[nComps][1])) )
				
			  		::aCompsAct[nComps][2]:Refresh()
			 	
			 	EndIf
			
			ElseIf ::aCompsAct[nComps][3][3] == 3  // FOLDER
				
				For nCount := 1 To Len(::aCompsAct[nComps][2][1]:aDialogs)
					
					::aCompsAct[nComps][2][2][nCount][1]:SetFilterDefault(::aCompsAct[nComps][2][2][nCount][2])
					
					If !::aCompsAct[nComps][2][2][nCount][1]:lActivate
						::aCompsAct[nComps][2][2][nCount][1]:Activate()
					Else
						::aCompsAct[nComps][2][2][nCount][1]:DeActivate(.T.)
						::aCompsAct[nComps][2][2][nCount][1]:Activate()
					EndIf
					
				Next nCount
				
				If Len(::aCompsAct[nComps][2][1]:aDialogs) > 0
					::aCompsAct[nComps][2][1]:SetOption(1)
				EndIf
			
			ElseIf ::aCompsAct[nComps][3][3] == 4  // VIEW
				//::aCompsAct[nComps][2]:oView:Refresh()
				
				::LoadView(::aCompsAct[nComps][2][1], ::aCompsAct[nComps][2][2])
				
				/*::aCompsAct[nComps][2]:oView:oModel:DeActivate()
				::aCompsAct[nComps][2]:oView:oModel:Activate()
				::aCompsAct[nComps][2]:oView:DeActivate()
				::aCompsAct[nComps][2]:oView:Activate()
				//::aCompsAct[nComps][2]:oView:Refresh()*/
				
				/*::aCompsAct[nComps][2]:DeActivate()
				::aCompsAct[nComps][2]:Activate()*/
								
			EndIf
			
		EndIf
		
	Next nComps
	
	If (nPos := AScan(::aLayer, {|x| AllTrim(x[1]) == AllTrim(cCargo)})) > 0
		
		::aLayer[nPos][2]:Show()
		
		::oComp := ::aLayer[nPos][2]
		
	EndIf
	
Return

//--------------------------------------------------------------

Method Activate(lActAfter, aMsg) Class GFETree
	
	Default lActAfter	:= .F.
	Default aMsg     	:= {"Carregando", "Aguarde..."}
	
	::oDlg:Activate(,,, .T., {|| .T.},, {|| IIf(!lActAfter, Processa({|| ProcRegua(0), ::AssembleTree(::aNodes)}, aMsg[1], aMsg[2]), )})
	
	If lActAfter
		
		::AssembleTree(::aNodes)
		
	EndIf
	
Return

//--------------------------------------------------------------

/*/{Protheus.doc} LoadView
	
@author Alan Victor Lamb
@since 14/08/2013
@version 1.0

@param cView, CHARACTER
@param oOwner, OBJECT

@description
Executa uma determinada ViewDef dentro de um objeto em modo de visualização.

@example
::LoadView("GFEA061", oOwner)

*/

Method LoadView(cView, oOwner) Class GFETree
	Local aCoors, aListFields, nCount
	
	// 
	// Esse controle faz com que não haja erro de Stack Depth Overflow 
	// ao sair da tela (dependendo do uso)
	//
	Local xTmp := ::oDlg:aControls[1]:bEnd
	
	CursorWait()
	
	aCoors := FWGetDialogSize(oOwner)
	
	::oDlg:aControls[1]:bEnd := Nil
	
	//
	// Se já tiver uma View carregada, limpa o objeto
	//
	If !Empty(::oFWMVCWindow)
		::oFWMVCWindow:DeActivate()
		::oView:DeActivate()
		::oView:Destroy()
		::oView:oModel:Destroy()
		::oView:oModel := Nil
		oOwner:FreeChildren()
		FreeObj(::oView)
		FreeObj(::oFWMVCWindow)
		
		If !Empty(::oDlg:aControls[1]:bEnd)
		
			Eval(::oDlg:aControls[1]:bEnd)
			 
		EndIf
		
	EndIf
	
	//
	// Objeto que serve como container para um FWFormView
	//
	::oFWMVCWindow := FWMVCWindow():New()
	::oFWMVCWindow:SetOwner(oOwner)
	::oFWMVCWindow:SetPos(aCoors[1],aCoors[2])
	::oFWMVCWindow:SetSize(aCoors[3],aCoors[4])
	::oFWMVCWindow:SetUseControlBar(.F.)
	
	::oView := FWLoadView(cView)
	::oView:SetOperation(1)
	::oView:EnableControlBar(.F.)
	::oView:oModel:SetOperation(1)
	
	 //troca o layout para deixar os campos com informações de faixa e rota maiores
	If cView == "GFEA061F"
		::oView:GetViewObj("GFEA061F_GV6")[3]:SetLayout(,3,150)
	EndIf
	
	//
	// Remove as consultas padrão dos campos do formulário.
	// Se não forem removidas, dá erro de execução quando são acessadas.
	// 
	aListFields := ::oView:GetListFields()
	For nCount := 1 To Len(aListFields)
		::oView:GetViewStruct(aListFields[nCount,1]):SetProperty(aListFields[nCount,2], MVC_VIEW_LOOKUP, '')
	Next nCount
	
	::oFWMVCWindow:SetView(::oView)
	::oFWMVCWindow:Activate(,,Nil,.F.)
	
	//
	// Dá um refresh na view pois quando tem grids nas folders não 
	// posiciona direito nos registros
	//	
	::oView:Refresh()
	
	//
	// Restaura a pilha padrão
	//
	::oDlg:aControls[1]:bEnd := xTmp
	
	CursorArrow()
Return

//--------------------------------------------------------------

Function GFEC061()
	
	Local aNodes
	Local oTblFret	:= GFETree():New()
	Private cGVA2
	
	cGVA2 := CriaTab()
	FillTab()
	
	/*
		aNodes = 
		[1] = Título do nó. Caso a posição 5 seja preenchida, pode ser uma expressão AdvPL
			  Tipo: Caracteres
			  Ex: 'Cadastros'
			  
		[2] = Imagem do Tree (Fechado)
			  Tipo: Caracteres 
			  Ex:   'SDUCLOSE'
			  
		[3] = Imagem do Tree (Aberto)
			   Tipo: Caracteres 
			   Ex:   'SDUCLOSE'
			   
		[4] = Estrutura que monta os objetos que serão exibidos como detalhamento daquele nó.
			   Tipo: Array
			   
		 	[4, nLine, nCol, 1] = cTabela
		 	[4, nLine, nCol, 2] = cTitulo
		 	[4, nLine, nCol, 3] = nTipoComponente. 
		 							 1=FWMBrowse,
		 							 2=MsmGet,
		 							 3=Folder com FWBrowses (grids),
		 							 4=View
		 							 
		 	[4, nLine, nCol, 4] = complemento dos componentes.
		 							 Se nTipoComponente = 1:
		 							 cFilterDefault do FWMBrowse
		 							 
		 							 Se nTipoComponente = 2:
		 							 não é necessário informar
		 							 
		 		 					 Se nTipoComponente = 3:
		 							 Array com Folders (não é necessário informar cTabela e cTitulo)
		 	     					 [4, nLine, nCol, 4, 1] = cTituloAba
		 	     					 [4, nLine, nCol, 4, 2] = cTabela
									 [4, nLine, nCol, 4, 3] = cFilterDefault
									 [4, nLine, nCol, 4, 4] = aCols (deve seguir modelo do FWBrowse)
									 
									 Se nTipoComponente = 4:
									 cView (não é necessário informar cTabela e cTitulo)
									 
			[4, nLine, nCol, 5] = array com colunas para tabela temporária 
			[4, nLine, nCol, 6] = array com índices de tabela temporária
			[4, nLine, nCol, 7] = aSeek de tabela temporária.				 
			 					 
		[5] = Quando se deseja que os nós sejam criados recursivamente 
			  (ex: registros de uma tabela), utiliza-se a seguinte estrutura nesse índice:
		 	  {cTabela, nOrdem, cCampos Ex:"GVA->GVA_FILIAL + GVA->GVA_CDEMIT + GVA->GVA_NRTAB",}
		 	  
		[6] = Estrutura igual ao aNodes, que será o filho do nó atual.
		
		[7] = Opcional. Condição para que o nó seja exibido. 
			  Tipo: Array de Caracteres
			  Ex:	 {'Condição ADVPL'}
	*/

	aNodes := {;
				{'Cadastros', 'SDUCLOSE', 'SDUOPEN', {}, {}, ;
					{;
						{'Componentes de Frete'   , 'SELECTALL' , , {{{'GV2', 'Componentes de Frete'   , 1, "", }}}, {}, {}},;
						{'Classificações de Frete', 'AVGBOX1'  , , {{{'GUB', 'Classificações de Frete', 1, "", }}}, {}, {}},;
						{'Tipos de Operação'      , 'AVG_IOPT' , , {{{'GV4', 'Tipos de Operação'      , 1, "", }}}, {}, {}},;
						{'Tipos de Veículo'       , 'CARGASEQ' , , {{{'GV3', 'Tipos de Veículo'       , 1, "", }}}, {}, {}},;
						{'Regiões'                	, 'ADD_RADAR', , {{{'GU9', 'Regiões'                , 1, "", }}}, {}, {}};
					};
				},;
				{'Tabelas', 'SDUCLOSE', 'SDUOPEN', {{{'GVA', "Tabelas de Frete", 1, "", }}}, {}, ;
					{;
						{'AllTrim(Posicione("GU3", 1, xFilial("GU3") + GVA->GVA_CDEMIT, "GU3_NMEMIT")) + " - " + AllTrim(GVA->GVA_NRTAB)', 'RPMTABLE', , {{{'GVA', 'Tabelas de Frete', 2, ""}}}, {'GVA', 1, "GVA->GVA_FILIAL + GVA->GVA_CDEMIT + GVA->GVA_NRTAB", }, ;
							{;
								{'Negociações', 'PEDIDO', , {{{'GV9', 'Negociações', 1, "GV9->GV9_FILIAL + GV9->GV9_CDEMIT + GV9->GV9_NRTAB == GVA->GVA_FILIAL + GVA->GVA_CDEMIT + GVA->GVA_NRTAB", }}}, {}, ;
									{;
										{"GV9->GV9_NRNEG + ' - ' + DTOC(GV9->GV9_DTVALI)", 'AVGLBPAR1', , ;
											{ { { '', '', 4, 'GFEA061A' } } },; 
											{'GV9', 1, "GV9->GV9_FILIAL + GV9->GV9_CDEMIT + GV9->GV9_NRTAB + GV9->GV9_NRNEG", "GVA->GVA_FILIAL + GVA->GVA_CDEMIT + GVA->GVA_NRTAB", "GV9->GV9_FILIAL + GV9->GV9_CDEMIT + GV9->GV9_NRTAB"}, ;
											{;
												{"Tarifas", "PRECO", , {{{"GV6", "Tarifas", 1, "GV6->GV6_FILIAL + GV6->GV6_CDEMIT + GV6->GV6_NRTAB + GV6->GV6_NRNEG == GV9->GV9_FILIAL + GV9->GV9_CDEMIT + GV9->GV9_NRTAB + GV9->GV9_NRNEG", }}}, {}, ;
													{;
												 		{"GV6->GV6_CDFXTV + ' - ' + GV6->GV6_NRROTA", "BUDGET", , ;
												 			{{{'', '', 4, 'GFEA061F'}}},;
												 			{"GV6", 1, "GV6->GV6_FILIAL + GV6->GV6_CDEMIT + GV6->GV6_NRTAB + GV6->GV6_NRNEG + GV6->GV6_CDFXTV + GV6->GV6_NRROTA", "GV9->GV9_FILIAL + GV9->GV9_CDEMIT + GV9->GV9_NRTAB + GV9->GV9_NRNEG", "GV6->GV6_FILIAL + GV6->GV6_CDEMIT + GV6->GV6_NRTAB + GV6->GV6_NRNEG "},{}};
													};
												};
											};
										};
									}, {"GVA->GVA_TPTAB == '1'"};
								},;
								{'Componentes da Tabela de Vínculo', 'SELECT', , {{{"GVB", "Componentes da tabela de Vínculo", 1, "GVB->GVB_FILIAL  + GVB->GVB_CDEMIT + GVB->GVB_NRTAB == GVA->GVA_FILIAL + GVA->GVA_CDEMIT + GVA->GVA_NRTAB", }}}, {}, {}, {"GVA->GVA_TPTAB == '2'"} },;
								{'Tabelas Vinculadas', 'SDUFIELDS', , {{{cGVA2, "Tabelas Vinculadas", 1, cGVA2+"->GVA_FILIAL  + "+cGVA2+"->GVA_EMIVIN + "+cGVA2+"->GVA_TABVIN == GVA->GVA_FILIAL + GVA->GVA_CDEMIT + GVA->GVA_NRTAB", GetCols(), GetInds(), GetSeek() }}}, {}, {}, {"GVA->GVA_TPTAB == '1'"} };
							};
						};
					};
				};
			  }

//
// Este código comentado faz o mesmo que a definição acima, porém sem utilizar viewdef's para a visualização de Negociações e Tarifas
//

//	aNodes := {;
//				{'Cadastros', 'SDUCLOSE', 'SDUOPEN', {}, {}, ;
//					{;
//						{'Componentes de Frete'   , 'SELECTALL' , , {{{'GV2', 'Componentes de Frete'   , 1, "", }}}, {}, {}},;
//						{'Classificações de Frete', 'AVGBOX1'  , , {{{'GUB', 'Classificações de Frete', 1, "", }}}, {}, {}},;
//						{'Tipos de Operação'      , 'AVG_IOPT' , , {{{'GV4', 'Tipos de Operação'      , 1, "", }}}, {}, {}},;
//						{'Tipos de Veículo'       , 'CARGASEQ' , , {{{'GV3', 'Tipos de Veículo'       , 1, "", }}}, {}, {}},;
//						{'Regiões'                	, 'ADD_RADAR', , {{{'GU9', 'Regiões'                , 1, "", }}}, {}, {}};
//					};
//				},;
//				{'Tabelas', 'SDUCLOSE', 'SDUOPEN', {{{'GVA', "Tabelas de Frete", 1, "", }}}, {}, ;
//					{;
//						{'AllTrim(Posicione("GU3", 1, xFilial("GU3") + GVA->GVA_CDEMIT, "GU3_NMEMIT")) + " - " + AllTrim(GVA->GVA_NRTAB)', 'RPMTABLE', , {{{'GVA', 'Tabelas de Frete', 2, ""}}}, {'GVA', 1, "GVA->GVA_FILIAL + GVA->GVA_CDEMIT + GVA->GVA_NRTAB", }, ;
//							{;
//								{'Negociações', 'PEDIDO', , {{{'GV9', 'Negociações', 1, "GV9->GV9_FILIAL + GV9->GV9_CDEMIT + GV9->GV9_NRTAB == GVA->GVA_FILIAL + GVA->GVA_CDEMIT + GVA->GVA_NRTAB", }}}, {}, ;
//									{;
//										{"GV9->GV9_NRNEG + ' - ' + DTOC(GV9->GV9_DTVALI)", 'AVGLBPAR1', , ;
//											{ { {'GV9', 'Negociações', 2, } },; 
//												{ {'', '', 3,	{ ;
//												 				{'Faixa Entrega', 'GUZ', 'GUZ->GUZ_FILIAL + GUZ->GUZ_CDEMIT + GUZ->GUZ_NRTAB + GUZ->GUZ_NRNEG == GV9->GV9_FILIAL + GV9->GV9_CDEMIT + GV9->GV9_NRTAB + GV9->GV9_NRNEG', TempX3Fiels("GUZ", { "GUZ_FILIAL", "GUZ_CDEMIT", "GUZ_NRTAB", "GUZ_NRNEG" })},;
//																{'Componentes', 'GUY', 'GUY->GUY_FILIAL + GUY->GUY_CDEMIT + GUY->GUY_NRTAB + GUY->GUY_NRNEG  == GV9->GV9_FILIAL + GV9->GV9_CDEMIT + GV9->GV9_NRTAB + GV9->GV9_NRNEG', TempX3Fiels("GUY", { "GUY_FILIAL", "GUY_CDEMIT", "GUY_NRTAB", "GUY_NRNEG" }) },;
//																{'Rotas', 'GV8', 'GV8->GV8_FILIAL + GV8->GV8_CDEMIT + GV8->GV8_NRTAB + GV8->GV8_NRNEG == GV9->GV9_FILIAL + GV9->GV9_CDEMIT + GV9->GV9_NRTAB + GV9->GV9_NRNEG', TempX3Fiels("GV8", { "GV8_FILIAL", "GV8_CDEMIT", "GV8_NRTAB", "GV8_NRNEG" }) },;
//																{'Faixa/Tipo de veículo', 'GV7', 'GV7->GV7_FILIAL + GV7->GV7_CDEMIT + GV7->GV7_NRTAB + GV7->GV7_NRNEG == GV9->GV9_FILIAL + GV9->GV9_CDEMIT + GV9->GV9_NRTAB + GV9->GV9_NRNEG', TempX3Fiels("GV7", { "GV7_FILIAL", "GV7_CDEMIT", "GV7_NRTAB", "GV7_NRNEG" }) };
//											 					} } } },; 
//											 					{'GV9', 1, "GV9->GV9_FILIAL + GV9->GV9_CDEMIT + GV9->GV9_NRTAB + GV9->GV9_NRNEG", "GVA->GVA_FILIAL + GVA->GVA_CDEMIT + GVA->GVA_NRTAB", "GV9->GV9_FILIAL + GV9->GV9_CDEMIT + GV9->GV9_NRTAB"}, ;
//											{;
//												{"Tarifas", "PRECO", , {{{"GV6", "Tarifas", 1, "GV6->GV6_FILIAL + GV6->GV6_CDEMIT + GV6->GV6_NRTAB + GV6->GV6_NRNEG == GV9->GV9_FILIAL + GV9->GV9_CDEMIT + GV9->GV9_NRTAB + GV9->GV9_NRNEG", }}}, {}, ;
//													{;
//												 		{"GV6->GV6_CDFXTV + ' - ' + GV6->GV6_NRROTA", "BUDGET"/*"TPOPAGTO1"*/, , ;
//												 			{{{"GV6", "Tarifas", 2,}},;
//												 			{{'', '', 3, {;
//												 			{'Componente da Tarifa','GV1','GV1->GV1_FILIAL + GV1->GV1_CDEMIT + GV1->GV1_NRTAB + GV1->GV1_NRNEG + GV1->GV1_CDFXTV + GV1->GV1_NRROTA == GV6->GV6_FILIAL + GV6->GV6_CDEMIT + GV6->GV6_NRTAB + GV6->GV6_NRNEG + GV6->GV6_CDFXTV + GV6->GV6_NRROTA',TempX3Fiels("GV1", {"GV1_FILIAL", "GV1_CDEMIT", "GV1_NRTAB", "GV1_NRNEG"})},;
//												 			{'Componente Adic. Emitente','GUC','GUC->GUC_FILIAL + GUC->GUC_CDEMIT + GUC->GUC_NRTAB + GUC->GUC_NRNEG + GUC->GUC_CDFXTV + GUC->GUC_NRROTA == GV6->GV6_FILIAL + GV6->GV6_CDEMIT + GV6->GV6_NRTAB + GV6->GV6_NRNEG + GV6->GV6_CDFXTV + GV6->GV6_NRROTA',TempX3Fiels("GUC", {"GUC_FILIAL", "GUC_CDEMIT", "GUC_NRTAB", "GUC_NRNEG"})}},;
//												 			}}},;
//												 			{"GV6", 1, "GV6->GV6_FILIAL + GV6->GV6_CDEMIT + GV6->GV6_NRTAB + GV6->GV6_NRNEG + GV6->GV6_CDFXTV + GV6->GV6_NRROTA", "GV9->GV9_FILIAL + GV9->GV9_CDEMIT + GV9->GV9_NRTAB + GV9->GV9_NRNEG", "GV6->GV6_FILIAL + GV6->GV6_CDEMIT + GV6->GV6_NRTAB + GV6->GV6_NRNEG "},{}};
//													};
//												};
//											};
//										};
//									}, {"GVA->GVA_TPTAB == '1'"};
//								},;
//								{'Componentes da Tabela de Vínculo', 'SELECT', , {{{"GVB", "Componentes da tabela de Vínculo", 1, "GVB->GVB_FILIAL  + GVB->GVB_CDEMIT + GVB->GVB_NRTAB == GVA->GVA_FILIAL + GVA->GVA_CDEMIT + GVA->GVA_NRTAB", }}}, {}, {}, {"GVA->GVA_TPTAB == '2'"} },;
//								{'Tabelas Vinculadas', 'SDUFIELDS', , {{{cGVA2, "Tabelas Vinculadas", 1, cGVA2+"->GVA_FILIAL  + "+cGVA2+"->GVA_EMIVIN + "+cGVA2+"->GVA_TABVIN == GVA->GVA_FILIAL + GVA->GVA_CDEMIT + GVA->GVA_NRTAB", GetCols(), GetInds(), GetSeek() }}}, {}, {}, {"GVA->GVA_TPTAB == '1'"} };
//							};
//						};
//					};
//				};
//			  }
			  
	oTblFret:SetNodes(aNodes)
	
	oTblFret:Activate(.F., {"Carregando Tabelas de Frete", "Aguarde..."})
	
	//FreeObj(oTblFret)	
	
	GFEDelTab( cGVA2 )
Return Nil

//
// Função auxiliar para retornar colunas exibidas no browse de Tabelas Vinculadas
//
Static Function GetCols()
	Local aCols := {}
	aAdd(aCols, {"Emitente", "GVA_CDEMIT", "C", 10, 0,""})
	aAdd(aCols, {"Nome", "GVA_NMEMIT", "C", 20, 0,""})
	aAdd(aCols, {"Tabela", "GVA_NRTAB", "C", TamSX3("GVA_NRTAB")[1], 0,""})
	aAdd(aCols, {"Descrição", "GVA_DSTAB", "C", 20, 0,""})
	aAdd(aCols, {"Tipo", "GVA_TPTAB", "C", 10, 0,""})
	aAdd(aCols, {"Data Criação", "GVA_DTCRIA", "D", 8, 0,""})
	aAdd(aCols, {"Hora Criação", "GVA_HRCRIA", "C", 6, 0,""})
	aAdd(aCols, {"Data Atual.", "GVA_DTATU", "D", 8, 0,""})
	aAdd(aCols, {"Hora Atual.", "GVA_HRATU", "C", 6, 0,""})
Return aCols

//
// Função auxiliar para retornar índice da tabela temporária de tabelas vinculadas
//
Static Function GetInds()
	Local aIndex	:= {}
	aAdd(aIndex, "GVA_FILIAL+GVA_CDEMIT+GVA_NRTAB	")
Return aIndex

//
// Função auxiliar para retornar aSeek da tabela temporária de tabelas vinculadas
//
Static Function GetSeek()
	Local aSeek	:= {}
	aAdd(aSeek, {"Emitente + Nr Tabela", { {"", "C", TamSX3("GVA_CDEMIT")[1], 0, "Emitente", ""}, {"", "C", TamSX3("GVA_NRTAB")[1], 0, "Nr Tabela", ""} }, 1 })
Return aSeek

Static Function FillTab()
	dbSelectArea("GVA")
	GVA->( dbSetOrder(1) )
	GVA->( dbGoTop() )
	While !GVA->( Eof() )
		RecLock(cGVA2,.T.)
		(cGVA2)->GVA_FILIAL	:= GVA->GVA_FILIAL
		(cGVA2)->GVA_CDEMIT	:= GVA->GVA_CDEMIT
		(cGVA2)->GVA_NMEMIT	:= Posicione("GU3",1,xFilial("GU3")+GVA->GVA_CDEMIT,"GU3_NMEMIT")
		(cGVA2)->GVA_NRTAB	:= GVA->GVA_NRTAB
		(cGVA2)->GVA_DSTAB	:= GVA->GVA_DSTAB
		(cGVA2)->GVA_TPTAB	:= GFEFldInfo("GVA_TPTAB", GVA->GVA_TPTAB, 2)
		(cGVA2)->GVA_DTCRIA	:= GVA->GVA_DTCRIA
		(cGVA2)->GVA_HRCRIA	:= GVA->GVA_HRCRIA
		(cGVA2)->GVA_DTATU	:= GVA->GVA_DTATU
		(cGVA2)->GVA_HRATU	:= GVA->GVA_HRATU
		(cGVA2)->GVA_EMIVIN	:= GVA->GVA_EMIVIN
		(cGVA2)->GVA_TABVIN	:= GVA->GVA_TABVIN
		MsUnlock()
		
		GVA->( dbSkip() )
	EndDo
Return Nil

Static Function CriaTab()
	Local aCampos
	Local cAlias
	
	aCampos := {{"GVA_FILIAL","C",TamSX3("GVA_FILIAL")[1],0},;
				 {"GVA_CDEMIT","C",TamSX3("GVA_CDEMIT")[1],0},;
				 {"GVA_NMEMIT","C",TamSX3("GU3_NMEMIT")[1],0},;
				 {"GVA_NRTAB","C",TamSX3("GVA_NRTAB")[1],0},;
				 {"GVA_DSTAB","C",TamSX3("GVA_DSTAB")[1],0},;
				 {"GVA_TPTAB","C",10,0},;
				 {"GVA_DTCRIA","D",8,0},;
				 {"GVA_HRCRIA","C",TamSX3("GVA_HRCRIA")[1],0},;
				 {"GVA_DTATU","D",8,0},;
				 {"GVA_HRATU","C",TamSX3("GVA_HRATU")[1],0},;
				 {"GVA_EMIVIN","C",TamSX3("GVA_EMIVIN")[1],0},;
				 {"GVA_TABVIN","C",TamSX3("GVA_TABVIN")[1],0}}
		
	cAlias := GFECriaTab({aCampos,{"GVA_FILIAL+GVA_CDEMIT+GVA_NRTAB	"}})   
Return cAlias

Static Function TempX3Fiels(cTab, aExclui)
	Local aFields := {}
	Local cCampo	:= ""
	
	dbSelectArea("SX3")
	SX3->( dbSetOrder(1) )
	If SX3->( dbSeek(cTab) )
		While !SX3->( Eof() ) .And. AllTrim(SX3->X3_ARQUIVO) == AllTrim(cTab)
			If SX3->X3_BROWSE == "S" .AND. SX3->X3_CONTEXT != "V"
				
					If Empty(aExclui) .OR. aScan(aExclui, AllTrim(SX3->X3_CAMPO)) == 0
					
					cCampo := SX3->X3_CAMPO
					cCampo := cTab+"->"+cCampo
					
					If !Empty(SX3->X3_CBOX)
						cCampo := "GFEFldInfo('"+SX3->X3_CAMPO+"', "+cCampo+", 2)" 
					EndIf
					
					/*
					[n][01] Título da coluna
					[n][02] Code-Block de carga dos dados
					[n][03] Tipo de dados
					[n][04] Máscara
					[n][05] Alinhamento (0=Centralizado, 1=Esquerda ou 2=Direita)
					[n][06] Tamanho
					[n][07] Decimal
					[n][08] Indica se permite a edição
					[n][09] Code-Block de validação da coluna após a edição
					[n][10] Indica se exibe imagem
					[n][11] Code-Block de execução do duplo clique
					[n][12] Variável a ser utilizada na edição (ReadVar)
					[n][13] Code-Block de execução do clique no header
					[n][14] Indica se a coluna está deletada
					[n][15] Indica se a coluna será exibida nos detalhes do Browse
					[n][16] Opções de carga dos dados (Ex: 1=Sim, 2=Não)
					*/
	
					aAdd( aFields, { 	SX3->X3_TITULO, ;
										&("{|| "+cCampo+"}") , ;
										SX3->X3_TIPO , ;
										SX3->X3_PICTURE , ;
										If(SX3->X3_TIPO == "N", 2, 1) , ;
										SX3->X3_TAMANHO , ;
										SX3->X3_DECIMAL , ;
										.F. , ;
										{|| .T.} , ;
										.F. , ;
										{|| .T. } , ;
										'' , ;
										{|| .T. } , ;
										.F. , ;
										.F. , ;
										;
									} )
				EndIf
			
			EndIf
			SX3->( dbSkip() )
		EndDo 
	EndIf
Return aFields
