#INCLUDE "WMSA391.CH" 
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#include "RWMAKE.CH" 
#INCLUDE "APVT100.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "TBICONN.CH"

#DEFINE WMSA39101 "WMSA39101"

//--------------------------------------------------
/*/{Protheus.doc} WMSA391
Monitor de Montagem de Vomule
@author felipe.m
@since 07/05/2015
@version 1.0
/*/
//--------------------------------------------------
Function WMSA391()
Local nTime := SuperGetMV('MV_WMSREFS', .F., 10) // Tempo em Segundos para Refresh da tela de Execucao de Servicos (Default = 10 segundos)
Local oBrowse
Private lRasLot := (AllTrim(SuperGetMV('MV_RASTRO',.F.,'N')) == 'S') .And. SuperGetMV('MV_WMSLOTE',.F.,.F.)
Private oBrwDCT, oBrwDCU, oBrwDCV, oTimer
Private lLibParVol := .F.

	If Pergunte('WMSA390',.T.)
		oBrowse := FWMBrowse():New()
		oBrowse:SetAlias("DCS")
		oBrowse:SetMenuDef("WMSA391")
		oBrowse:SetDescription(STR0001) // Montagem de Volume
		oBrowse:DisableDetails()
		oBrowse:SetAmbiente(.F.)
		oBrowse:SetWalkThru(.F.)
		oBrowse:SetFixedBrowse(.T.)
		oBrowse:SetFilterDefault("@"+Filtro())
		oBrowse:AddLegend("DCS->DCS_STATUS=='1'", "RED"   , STR0002) // Nao Iniciado
		oBrowse:AddLegend("DCS->DCS_STATUS=='2'", "YELLOW", STR0003) // Em Andamento
		oBrowse:AddLegend("DCS->DCS_STATUS=='3'", "GREEN" , STR0004) // Finalizado
		oBrowse:SetParam({|| SelFiltro(oBrowse) })
		oBrowse:SetTimer({|| RefreshBrw(oBrowse) }, Iif(nTime<=0, 3600, nTime) * 1000)
		oBrowse:SetIniWindow({||oBrowse:oTimer:lActive := (MV_PAR07 < 4)})
		oBrowse:SetProfileID('DCS')
		oBrowse:Activate()
	EndIf
Return Nil
//-------------------------------------------------------------------//
//-------------------------Funcao MenuDEF----------------------------//
//-------------------------------------------------------------------//
Static Function MenuDef()
Local aRotina := {}
	ADD OPTION aRotina TITLE STR0005 ACTION "StaticCall(WMSA391,Monitor)" OPERATION 2 ACCESS 0 // Monitor
	ADD OPTION aRotina TITLE STR0006 ACTION "WMSR420"                     OPERATION 9 ACCESS 0 // Relatório CheckOut
Return aRotina
//-------------------------------------------------------------------//
//-------------------------Funcao ModelDef---------------------------//
//-------------------------------------------------------------------//
Static Function ModelDef()
Local oModel   := MPFormModel():New('WMSA391',{|oModel| BeforeCMdl(oModel) },{|oModel| ValidMdl(oModel) },{|oModel| CommitMdl(oModel) })
Local oStr1    := FWFormStruct(1,'DCS')
Local oStr2    := FWFormStruct(1,'DCT')
Local oStr3    := FWFormStruct(1,'DCU')
Local oStr4    := FWFormStruct(1,'DCV')
Local aTrigger := {}
Local bStatusDCT  := {||,Iif(DCT->DCT_STATUS=="1",'BR_VERMELHO',Iif(DCT->DCT_STATUS=="2",'BR_AMARELO','BR_VERDE'))}
Local bStatusDCV  := {||,Iif(DCV->DCV_STATUS=="1",'BR_AMARELO','BR_AZUL')}
	
	oStr1:SetProperty('*',MODEL_FIELD_OBRIGAT,.F.)
	oStr2:SetProperty('*',MODEL_FIELD_OBRIGAT,.F.)
	oStr3:SetProperty('*',MODEL_FIELD_OBRIGAT,.F.)
	oStr4:SetProperty('*',MODEL_FIELD_OBRIGAT,.F.)
	
	// oStr2:AddField(< cTitulo >, < cTooltip >, < cIdField >, < cTipo >, < nTamanho >, [ nDecimal ], [ bValid ], [ bWhen ], [ aValues ], [ lObrigat ], [ bInit ], < lKey >, [ lNoUpd ], [ lVirtual ], [ cValid ])
	oStr2:AddField("", "", 'DCT_VSTATUS', 'C', 11, 0,,,,,bStatusDCT,,,.T.) // Status // Situação da montagem de volumes
	oStr4:AddField("", "", 'DCV_VSTATUS', 'C', 11, 0,,,,,bStatusDCV,,,.T.) // Status // Situação da montagem de volumes
	
	oModel:AddFields('A391DCS',,oStr1)
	oModel:AddGrid('A391DCT','A391DCS',oStr2)
	oModel:SetRelation('A391DCT', { { 'DCT_FILIAL', 'xFilial("DCT")' }, { 'DCT_CODMNT', 'DCS_CODMNT' }, { 'DCT_CARGA', 'DCS_CARGA' }, { 'DCT_PEDIDO', 'DCS_PEDIDO' } }, DCT->(IndexKey(2)) )
	                                                                                                  
	oModel:AddGrid('A391DCU','A391DCS',oStr3)                                                         
	oModel:SetRelation('A391DCU', { { 'DCU_FILIAL', 'xFilial("DCU")' }, { 'DCU_CARGA', 'DCS_CARGA' }, { 'DCU_PEDIDO', 'DCS_PEDIDO' }, { 'DCU_CODMNT', 'DCS_CODMNT' } }, DCU->(IndexKey(2)) )
	                                                                                                  
	oModel:addGrid('A391DCV','A391DCU',oStr4)                                                         
	oModel:SetRelation('A391DCV', { { 'DCV_FILIAL', 'xFilial("DCV")' }, { 'DCV_CODMNT', 'DCU_CODMNT' }, { 'DCV_CARGA', 'DCU_CARGA' }, { 'DCV_PEDIDO', 'DCU_PEDIDO' }, { 'DCV_CODVOL', 'DCU_CODVOL' } }, DCV->(IndexKey(3)) )
	
	oModel:SetPrimaryKey({'DCS_FILIAL', 'DCS_CARGA','DCS_PEDIDO','DCS_CODMNT'})

	oModel:GetModel('A391DCT'):SetOptional(.T.)
	oModel:GetModel('A391DCU'):SetOptional(.T.)
	oModel:GetModel('A391DCV'):SetOptional(.T.)
	
	oModel:SetActivate({|oModel| ActiveMdl(oModel) })
Return oModel
//-------------------------------------------------------------------//
//-------------------------Funcao ViewDef----------------------------//
//-------------------------------------------------------------------//
Static Function ViewDef()
Local oModel := ModelDef()
Local oView  := FWFormView():New()
Local oStr1  := FWFormStruct(2,'DCS')
Local oStr2  := FWFormStruct(2,'DCT')
Local oStr3  := FWFormStruct(2,'DCU')
Local oStr4  := FWFormStruct(2,'DCV')
	
	oStr1:SetProperty('*',MVC_VIEW_CANCHANGE,.F.)
	oStr2:SetProperty('*',MVC_VIEW_CANCHANGE,.F.)
	oStr3:SetProperty('*',MVC_VIEW_CANCHANGE,.F.)
	oStr4:SetProperty('*',MVC_VIEW_CANCHANGE,.F.)
	
	oStr2:AddField('DCT_VSTATUS', '01',"","", , 'GET', '@BMP', Nil, /*cLookUp*/,.F., /*cFolder*/, /*cGroup*/, /*aComboValues*/, /*nMaxLenCombo*/, /*cIniBrow*/, .T.) //Situação da montagem de volumes
	oStr2:RemoveField('DCT_STATUS')
	oStr4:AddField('DCV_VSTATUS', '01',"","", , 'GET', '@BMP', Nil, /*cLookUp*/,.F., /*cFolder*/, /*cGroup*/, /*aComboValues*/, /*nMaxLenCombo*/, /*cIniBrow*/, .T.) //Situação da montagem de volumes
	oStr4:RemoveField('DCV_STATUS')
	
	oView:SetModel(oModel)
	oView:AddField('VIEW_DCS', oStr1, 'A391DCS')
	oView:AddGrid( 'VIEW_DCT', oStr2, 'A391DCT')
	oView:AddGrid( 'VIEW_DCU', oStr3, 'A391DCU')
	oView:AddGrid( 'VIEW_DCV', oStr4, 'A391DCV')
		
	oView:CreateFolder( 'FOLDER1')
	oView:AddSheet('FOLDER1','SHEET1',STR0007) // Documentos
	oView:AddSheet('FOLDER1','SHEET2',STR0008) // Volume
	
	oView:CreateHorizontalBox( 'BOXDCS', 20, /*owner*/, /*lUsePixel*/, 'FOLDER1', 'SHEET1')
	oView:CreateHorizontalBox( 'BOXDCT', 80, /*owner*/, /*lUsePixel*/, 'FOLDER1', 'SHEET1')
	oView:CreateHorizontalBox( 'BOXDCU', 30, /*owner*/, /*lUsePixel*/, 'FOLDER1', 'SHEET2')
	oView:CreateHorizontalBox( 'BOXDCV', 70, /*owner*/, /*lUsePixel*/, 'FOLDER1', 'SHEET2')
	
	oView:SetOwnerView('VIEW_DCS','BOXDCS')
	oView:SetOwnerView('VIEW_DCT','BOXDCT')
	oView:SetOwnerView('VIEW_DCU','BOXDCU')
	oView:SetOwnerView('VIEW_DCV','BOXDCV')
	
	oView:EnableTitleView('VIEW_DCS', STR0001) // Montagem de Volume
	oView:EnableTitleView('VIEW_DCT', STR0010) // Documentos Montagem
	oView:EnableTitleView('VIEW_DCU', STR0008) // Volume
	oView:EnableTitleView('VIEW_DCV', STR0011) // Itens Volume
Return oView
//-------------------------------------------------------------------//
//--------------------Filtro default do programa---------------------//
//-------------------------------------------------------------------//
Static Function Filtro()
Local cFiltro := ""
	cFiltro := " DCS_CARGA >= '"+MV_PAR01+"' AND DCS_CARGA <= '"+MV_PAR02+"'"
	cFiltro += " AND DCS_PEDIDO >= '"+MV_PAR03+"' AND DCS_PEDIDO <= '"+MV_PAR04+"'"
	cFiltro += " AND DCS_DATA >= '"+DTOS(MV_PAR05)+"' AND DCS_DATA <= '"+DTOS(MV_PAR06)+"'"
Return cFiltro
//-------------------------------------------------------------------//
//--------------------Seleção do filtro tecla F12--------------------//
//-------------------------------------------------------------------//
Static Function SelFiltro(oBrowse)
Local nPos := oBrowse:At()
Local lRet := .T.

	If (lRet := Pergunte('WMSA390',.T.))
		oBrowse:oTimer:lActive := (MV_PAR07 < 4)
		oBrowse:SetFilterDefault("@"+Filtro())
		oBrowse:Refresh()
	EndIf
Return lRet
//-------------------------------------------------------------------//
//------------Refresh do Browse para Recarregar a Tela---------------//
//-------------------------------------------------------------------//
Static Function RefreshBrw(oBrowse)
Local nPos := oBrowse:At()

	Pergunte('WMSA390', .F.)
	oBrowse:SetFilterDefault("@"+Filtro())
	If MV_PAR07 == 1
		oBrowse:Refresh(.T.)
	ElseIf MV_PAR07 == 2
		oBrowse:Refresh(.F.)
		oBrowse:GoBottom()
	Else
		oBrowse:Refresh(.F.)
		oBrowse:GoTo(nPos)
	EndIf
Return .T.
//-------------------------------------------------------------------//
//-----------------------------Monitor-------------------------------//
//-------------------------------------------------------------------//
Static Function Monitor()
Local aCoors := FWGetDialogSize(oMainWnd)
Local oSize,oDlg, oMaster, oFolder
Local oLayer,oPanelLeft,oPanelRight,oRel
Local aFolders := {}
Local aButtons := {}
Local aPosSize := {}
Local nTime    := SuperGetMV('MV_WMSREFS', .F., 10) // Tempo em Segundos para Refresh da tela de Execucao de Servicos (Default = 10 segundos)
Local nOpcA    := 0

	// Calcula as dimensoes dos objetos
	oSize := FwDefSize():New( .T. )  // Com enchoicebar

	// Cria Enchoice
	oSize:AddObject( "MASTER", 100, 85, .T., .F. ) // Adiciona enchoice
	oSize:AddObject( "DETAIL", 100, 60, .T., .T. ) // Adiciona enchoice

	// Dispara o calculo
	oSize:Process()

	// Desenha a dialog
	DEFINE MSDIALOG oDlg TITLE STR0012 FROM ; // Monitor de Volume
		  oSize:aWindSize[1],oSize:aWindSize[2] TO ;
		  oSize:aWindSize[3],oSize:aWindSize[4] PIXEL

	// Cria as variáveis de memória usadas pela Enchoice
	// Monta a Enchoice
	aPosSize := {oSize:GetDimension("MASTER","LININI"),;
				 oSize:GetDimension("MASTER","COLINI"),;
				 oSize:GetDimension("MASTER","LINEND"),;
				 oSize:GetDimension("MASTER","COLEND")}
	oMaster := MsMGet():New("DCS",DCS->(Recno()),2,,,,,aPosSize,,3,,,,oDlg)

	aFolders := {STR0007,STR0008} // Documentos // Volume

	// Monta o Objeto Folder
	aPosSize := {oSize:GetDimension("DETAIL","LININI"),; // Pos.x
	             oSize:GetDimension("DETAIL","COLINI"),; // Pos.y
	             oSize:GetDimension("DETAIL","XSIZE"),;  // Size.x
	             oSize:GetDimension("DETAIL","YSIZE")}   // Size.y
	oFolder := TFolder():New(aPosSize[1],aPosSize[2],aFolders,aFolders,oDlg,,,,.T.,.T.,aPosSize[3],aPosSize[4])
	
	oLayer := FWLayer():New()
	oLayer:Init(oFolder:aDialogs[2],.F.,.T.)
	
	oLayer:AddCollumn("LEFT",50,.F.)
	oLayer:AddCollumn("RIGHT",50,.F.)

	oPanelLeft := oLayer:GetColPanel('LEFT')
	oPanelRight := oLayer:GetColPanel('RIGHT')

	// Define Browse Documento (DCT)
	oBrwDCT := FWMBrowse():New()
	oBrwDCT:SetOwner(oFolder:aDialogs[1])
	oBrwDCT:SetDescription(STR0013) // Itens dos Docs. na Mont. Volume
	oBrwDCT:SetAlias('DCT')
	oBrwDCT:SetAmbiente(.F.)
	oBrwDCT:SetWalkThru(.F.)
	oBrwDCT:SetMenuDef('')
	oBrwDCT:AddLegend("DCT->DCT_STATUS=='1'", "RED"   , STR0002) // Nao Iniciado
	oBrwDCT:AddLegend("DCT->DCT_STATUS=='2'", "YELLOW", STR0003) // Em Andamento
	oBrwDCT:AddLegend("DCT->DCT_STATUS=='3'", "GREEN" , STR0004) // Finalizado
	oBrwDCT:AddButton(STR0014, {|| oTimer:DeActivate(), WmA391Esto(), oTimer:Activate()},, 4, 0) // Estornar Documento
	oBrwDCT:DisableDetails()
	oBrwDCT:SetFixedBrowse(.T.)
	oBrwDCT:SetProfileID('DCT')
	oBrwDCT:SetFilterDefault(" DCT_FILIAL == '"+xFilial('DCT')+"' .AND. DCT_CODMNT == '"+DCS->DCS_CODMNT+"'")
	oBrwDCT:Activate()
	
	// Define Browse Volume (DCU)
	oBrwDCU := FWMBrowse():New()
	oBrwDCU:SetOwner(oPanelLeft)
	oBrwDCU:SetDescription(STR0008) // Volume
	oBrwDCU:SetAlias('DCU')
	oBrwDCU:SetAmbiente(.F.)
	oBrwDCU:SetWalkThru(.F.)
	oBrwDCU:SetMenuDef('WMSA391B')
	oBrwDCU:DisableDetails()
	oBrwDCU:SetFixedBrowse(.T.)
	oBrwDCU:SetProfileID('DCU')
	oBrwDCU:SetFilterDefault(" DCU_FILIAL == '"+xFilial('DCU')+"' .AND. DCU_CODMNT == '"+DCS->DCS_CODMNT+"'")
	oBrwDCU:Activate()

	// Define Browse Produtos (DCV)
	oBrwDCV := FWMarkBrowse():New()
	oBrwDCV:SetOwner(oPanelRight)
	oBrwDCV:SetAlias('DCV')
	oBrwDCV:SetAmbiente(.F.)
	oBrwDCV:SetWalkThru(.F.)
	oBrwDCV:SetMenuDef('WMSA391C')
	oBrwDCV:DisableDetails()
	oBrwDCV:SetFixedBrowse(.T.)
	oBrwDCV:SetDescription(STR0011) // Itens do Volume
	oBrwDCV:AddLegend("DCV->DCV_STATUS=='1'", "YELLOW", STR0015) // Nao Liberado
	oBrwDCV:AddLegend("DCV->DCV_STATUS=='2'", "BLUE"  , STR0016) // Liberado
	oBrwDCV:SetProfileID('DCV')
	oBrwDCV:Activate()
	
	// Relacionamento browse Itens com Pedidos
	oRel := FWBrwRelation():New()
	oRel:AddRelation(oBrwDCU,oBrwDCV,{ {"DCV_FILIAL","xFilial('DCV')"},{"DCV_CODVOL","DCU_CODVOL"} })
	oRel:Activate()
	
	oTimer:= TTimer():New((Iif(nTime <= 0, 3600, nTime) * 1000),{|| WMSA391REF() },oDlg)
	oTimer:Activate()
	
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| nOpcA := 1,oDlg:End()},{|| nOpcA := 2,oDlg:End()},,aButtons)
Return Nil
//-------------------------------------------------------------------//
//-------Função responsável por efetuar a atualização da tela--------//
//-------------------------------------------------------------------//
Function WMSA391REF()
Local nAtDCT := 1
Local nAtDCU := 1
Local nAtDCV := 1
	
	nAtDCT := oBrwDCT:At()
	DCT->(dbSetOrder(1))
	oBrwDCT:SetFilterDefault(" DCT_FILIAL == '"+xFilial('DCT')+"' .AND. DCT_CODMNT == '"+DCS->DCS_CODMNT+"'")
	oBrwDCT:GoTo(nAtDCT,.T.)
	nAtDCU := oBrwDCU:At()
	nAtDCV := oBrwDCV:At()
	DCU->(dbSetOrder(1))
	oBrwDCU:SetFilterDefault(" DCU_FILIAL == '"+xFilial('DCU')+"' .AND. DCU_CODMNT == '"+DCS->DCS_CODMNT+"'")
	oBrwDCU:GoTo(nAtDCU,.T.)
	oBrwDCU:OnChange()
	DCV->(dbSetOrder(1))
	oBrwDCV:GoTo(nAtDCV,.T.)
Return .T.
//-------------------------------------------------------------------//
//------------Força a modificação do model para o commit-------------//
//-------------------------------------------------------------------//
Static Function BeforeCMdl(oModel)
	If oModel:GetOperation() == MODEL_OPERATION_UPDATE
		oModel:LMODIFY := .T.
	EndIf
Return .T.
//-------------------------------------------------------------------//
//-----Realiza alguma alteração no modelo para chamar o ValidMdl-----//
//-------------------------------------------------------------------//
Static Function ActiveMdl(oModel)
	oModel:GetModel("A391DCT"):SetValue("DCT_STATUS", oModel:GetModel("A391DCT"):GetValue("DCT_STATUS"))
Return .T.
//---------------------------------------------------------------------------//
//------Validação para impedir o estorno caso algum item esteja faturado-----//
//---------------------------------------------------------------------------//
Static Function ValidMdl(oModel)
Local lRet := .T.
Local cQuery := ""
Local nI := 0
Local oModelDCS := oModel:GetModel("A391DCS")
Local oModelDCU := oModel:GetModel("A391DCU")
Local oModelDCV := oModel:GetModel("A391DCV")
Local cAliasQry := ""
	// Validação do Estorno por Documento
	If oModel:GetOperation() == MODEL_OPERATION_UPDATE
		// Valida apenas quanto não 'Libera o estorno do volume' (DCS_LIBEST)
		If oModelDCS:GetValue("DCS_LIBEST") == "2"
			// Procura se algum SC9 possui o campo Nota Fiscal preenchido
			cQuery := " SELECT 1"
			cQuery +=   " FROM "+RetSqlName("SC9")
			cQuery +=  " WHERE C9_FILIAL = '"+xFilial("SC9")+"'"
			If WmsCarga(oModelDCS:GetValue("DCS_CARGA"))
				cQuery +=    " AND C9_CARGA = '"+oModelDCS:GetValue("DCS_CARGA")+"'"
			EndIf
			cQuery +=    " AND C9_PEDIDO = '"+oModelDCS:GetValue("DCS_PEDIDO")+"'"
			cQuery +=    " AND C9_NFISCAL <> ' '"
			cQuery +=    " AND D_E_L_E_T_ = ' '"
			cQuery := ChangeQuery(cQuery)
			cAliasQry := GetNextAlias()
			DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.F.,.T.)
			If (cAliasQry)->(!Eof())
				oModel:SetErrorMessage("A391DCT",,"A391DCT",,,STR0017,) // Documento não pode ser estornado, pois possui item faturado!
				lRet := .F.
			EndIf
			(cAliasQry)->(dbCloseArea())
		EndIf
		If lRet
			cQuery := " SELECT 1 "
			cQuery +=   " FROM "+RetSqlName("D00")
			cQuery +=  " WHERE D00_FILIAL = '"+xFilial("D00")+"'"
			cQuery +=    " AND D00_CARGA = '"+oModelDCS:GetValue("DCS_CARGA")+"'"
			cQuery +=    " AND D00_PEDIDO = '"+oModelDCS:GetValue("DCS_PEDIDO")+"'"
			cQuery +=    " AND D_E_L_E_T_ = ' '"
			cQuery := ChangeQuery(cQuery)
			cAliasQry := GetNextAlias()
			DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.F.,.T.)
			If (cAliasQry)->(!Eof())
				oModel:SetErrorMessage("A391DCT", ,"A391DCT",,,STR0030,STR0031) // Documento não pode ser estornado, pois possui endereçamento! // Estorne primeiramente o endereçamento.
				lRet := .F.
			EndIf
			(cAliasQry)->(dbCloseArea())
			If lRet .And. oModelDCS:GetValue("DCS_LIBEST") == "2"
				For nI := 1 To oModelDCU:Length()
					oModelDCU:GoLine(nI)
					If oModelDCV:GetValue("DCV_STATUS",1) == "2"
						If oModelDCS:GetValue("DCS_LIBPED") <> "6"
							oModel:SetErrorMessage("A391DCV", ,"A391DCV",,,STR0032,STR0033+"'"+oModelDCS:GetValue("DCS_LIBPED")+"'.") // Documento já está liberado e não pode ser estornado por esta rotina (DC5_LIBPED). // Liberação está definida como DC5_LIBPED =
							lRet := .F.
							Exit
						EndIf
					EndIf
				Next nI
			EndIf
		EndIf
	EndIf
Return lRet
//-------------------------------------------------------------------//
//--------------Realiza o commit do modelo de dados------------------//
//-------------------------------------------------------------------//
Static Function CommitMdl(oModel)
Local lRet := .T.

	If oModel:GetOperation() == MODEL_OPERATION_UPDATE
		lRet := FwFormCommit(oModel,,,,{|oModel| bInTTSAtuMVC(oModel)})
	EndIf
Return lRet
//-------------------------------------------------------------------//
//--------------Confirmação do estorno do documento------------------//
//-------------------------------------------------------------------//
Static Function bInTTSAtuMVC(oModel)
Local oModelDCS := oModel:GetModel("A391DCS")	
	WmA391GrvE(2,;                                // nAcao
	           oModelDCS:GetValue("DCS_CARGA"),;  // cCarga
	           oModelDCS:GetValue("DCS_PEDIDO"),; // cPedido
	           ,;                                 // cCodVol
	           ,;                                 // cPrdOri
	           ,;                                 // cProduto
	           ,;                                 // cLote
	           ,;                                 // cSubLote
				  oModelDCS:GetValue("DCS_CODMNT"),; // cCodMnt
				  ,;                                 // nQtdEst
				  ,;                                 // nRecDCV
				  oModelDCS:GetValue("DCS_LIBPED"))  // cLibPed
Return .T.
//-------------------------------------------------------------------//
//-------Função que chama o Estorno do Documento da Montgem----------//
//------quando o usuário está utilizando o sistema via Desktop-------//
//-------------------------------------------------------------------//
Static Function WmA391Esto()
Local aAreaAnt := GetArea()
Local lRet := .T.
	
	If !DCS->(WMSA391VIC(DCS_CODMNT,DCS_CARGA,DCS_PEDIDO))
		WmsMessage(STR0034,WMSA39101) // "Carga/Pedido possui conferência de expedição, estorne a conferência primeiramente!"
		lRet := .F.
	EndIf
	
	If lRet
		FWExecView(STR0012,"WMSA391",4,,{||.T.},,,,{||.T.}) // Monitor de Volume
	EndIf
	
	WMSA391REF()
	RestArea(aAreaAnt)
Return
//-------------------------------------------------------------------//
//----------Estorno por Documento/Volume/Intens do Volume------------//
//-------------------------------------------------------------------//
Function WmA391GrvE(nAcao,cCarga,cPedido,cCodVol,cPrdOri,cProduto,cLote,cSubLote,cCodMnt,nQtdEst,nRecDCV,cLibPed)
Local aAreaDCS   := DCS->(GetArea())
Local aAreaDCT   := DCT->(GetArea())
Local aAreaDCU   := DCU->(GetArea())
Local aAreaDCV   := DCV->(GetArea())
Local cQuery     := ''
Local cAliasQry  := ''
Local lRet       := .T.
Local nQuant      := 0
Local nQtdEstAux  := 0
Local lQtdEst     := 0
Local oMntVolItem := Nil
Local lWmsNew     := SuperGetMV("MV_WMSNEW",.F.,.F.)

Default cCarga   := PadR(cCarga,TamSx3("DCV_CARGA")[1])
Default cPedido  := PadR(cPedido,TamSx3("DCV_PEDIDO")[1])
Default cCodVol  := PadR(cCodVol,TamSx3("DCV_CODVOL")[1])
Default cPrdOri  := PadR(cPrdOri,TamSx3("DCV_PRDORI")[1])
Default cProduto := PadR(cProduto,TamSx3("DCV_CODPRO")[1])
Default cLote    := PadR(cLote,TamSx3("DCV_LOTE")[1])
Default cSubLote := PadR(cSubLote,TamSx3("DCV_SUBLOT")[1])
Default cCodMnt  := PadR(cCodMnt,TamSx3("DCV_CODMNT")[1])
Default nQtdEst  := 0
Default nRecDCV  := 0
	
	// Verifica se veio quantidade a ser estornada
	lQtdEst := QtdComp(nQtdEst) > 0
	
	Begin Transaction
		// Liberação do pedido somente quando possui
		If cLibPed $ '5|6'
			nQtdEstAux := nQtdEst
			// ----------nAcao-----------
			// [1] - Estornar Volume
			// [2] - Estornar Documento
			// [3] - Estornar Produto Volume
			cQuery := "SELECT DCV.DCV_PEDIDO PEDIDO,"
			cQuery +=       " DCV.DCV_ITEM ITEM,"
			cQuery +=       " DCV.DCV_SEQUEN SEQUEN,"
			cQuery +=       " DCV.DCV_CODPRO PRODUTO,"
			cQuery +=       " SUM(DCV.DCV_QUANT) QUANT"
			cQuery +=  " FROM "+RetSQLName("DCV")+" DCV"
			If nAcao == 3 .And. nRecDCV > 0
				cQuery += " WHERE DCV.R_E_C_N_O_ = "+cValtoChar(nRecDCV)
			Else
				cQuery += " WHERE DCV.DCV_FILIAL = '"+xFilial("DCV")+"'"
				cQuery +=   " AND DCV.DCV_CODMNT = '"+cCodMnt+"'"
				cQuery +=   " AND DCV.DCV_CODPRO = DCV.DCV_PRDORI"
				cQuery +=   " AND DCV.DCV_STATUS = '2'"
				If nAcao == 1 .Or. nAcao == 3
					cQuery += " AND DCV.DCV_CODVOL = '"+cCodVol+"'"
				EndIf
				If nAcao == 3
					cQuery += " AND DCV.DCV_PRDORI = '"+cPrdOri+"'"
					cQuery += " AND DCV.DCV_CODPRO = '"+cProduto+"'"
					cQuery += " AND DCV.DCV_LOTE   = '"+cLote+"'"
					cQuery += " AND DCV.DCV_SUBLOT = '"+cSubLote+"'"
				EndIf
			EndIf
			cQuery +=   " AND DCV.D_E_L_E_T_ = ' '"
			cQuery += " GROUP BY DCV.DCV_PEDIDO,"
			cQuery +=          " DCV.DCV_ITEM,"
			cQuery +=          " DCV.DCV_SEQUEN,"
			cQuery +=          " DCV.DCV_CODPRO"
			If lWmsNew
				cQuery +=  " UNION ALL"
				cQuery += " SELECT SC9.C9_PEDIDO PEDIDO,"
				cQuery +=        " SC9.C9_ITEM ITEM,"
				cQuery +=        " SC9.C9_SEQUEN SEQUEN,"
				cQuery +=        " SC9.C9_PRODUTO PRODUTO,"
				cQuery +=        " MIN(CASE WHEN TRP.DCV_QUANT IS NULL THEN 0 ELSE TRP.DCV_QUANT END) QUANT"
				cQuery +=   " FROM "+RetSQLName("DCT")+" DCT"
				cQuery +=  " INNER JOIN "+RetSQLName("D0I")+" D0I"
				cQuery +=     " ON D0I.D0I_FILIAL = '"+xFilial("D0I")+"'"
				cQuery +=    " AND D0I.D0I_CODMNT = DCT.DCT_CODMNT""
				cQuery +=    " AND D0I.D_E_L_E_T_ = ' '"
				cQuery +="   INNER JOIN "+RetSQLName("SC9")+" SC9"
				cQuery +=     " ON SC9.C9_FILIAL = '"+xFilial("SC9")+"'"
				cQuery +=    " AND SC9.C9_IDDCF = D0I.D0I_IDDCF"
				cQuery +=    " AND SC9.C9_PEDIDO = DCT.DCT_PEDIDO"
				cQuery +=    " AND SC9.C9_PRODUTO = DCT.DCT_PRDORI"
				cQuery +=    " AND SC9.C9_LOTECTL = DCT.DCT_LOTE"
				cQuery +=    " AND SC9.C9_NUMLOTE = DCT.DCT_SUBLOT"
				cQuery +=    " AND SC9.D_E_L_E_T_ = ' '"
				cQuery +=    "LEFT JOIN (SELECT DCV.DCV_PEDIDO,"
				cQuery +=                     " DCV.DCV_ITEM,"
				cQuery +=                     " DCV.DCV_SEQUEN,"
				cQuery +=                     " DCV.DCV_PRDORI,"
				cQuery +=                     " DCV.DCV_CODPRO,"
				cQuery +=                     " DCV.DCV_LOTE,"
				cQuery +=                     " DCV.DCV_SUBLOT,"
				cQuery +=                     " SUM(DCV.DCV_QUANT/D11.D11_QTMULT) DCV_QUANT"
				cQuery +=                " FROM "+RetSQLName("DCV")+" DCV" 
				cQuery +=               " INNER JOIN "+RetSQLName("D11")+" D11"
				cQuery +=                  " ON D11.D11_FILIAL = '"+xFilial("D11")+"'"
				cQuery +=                 " AND D11.D11_PRDCMP = DCV.DCV_CODPRO"
				cQuery +=                 " AND D11.D11_PRDORI = DCV.DCV_PRDORI"
				cQuery +=                 " AND D11.D11_PRODUT = DCV.DCV_PRDORI"
				cQuery +=                 " AND D11.D_E_L_E_T_ = ' '"
				If nAcao == 3 .And. nRecDCV > 0
					cQuery +=           " WHERE DCV.R_E_C_N_O_ = "+cValtoChar(nRecDCV)
				Else
					cQuery +=           " WHERE DCV.DCV_FILIAL = '"+xFilial("DCV")+"'"
					cQuery +=             " AND DCV.DCV_CODMNT = '"+cCodMnt+"'"
					cQuery +=             " AND DCV.DCV_STATUS = '2'"
					If nAcao == 1 .Or. nAcao == 3
						cQuery +=         " AND DCV.DCV_CODVOL = '"+cCodVol+"'"
					EndIf
					If nAcao == 3
						cQuery +=         " AND DCV.DCV_PRDORI = '"+cPrdOri+"'"
						cQuery +=         " AND DCV.DCV_CODPRO = '"+cProduto+"'"
						cQuery +=         " AND DCV.DCV_LOTE   = '"+cLote+"'"
						cQuery +=         " AND DCV.DCV_SUBLOT = '"+cSubLote+"'"
						cQuery +=         " AND DCV.DCV_CODPRO = DCV.DCV_PRDORI"
					EndIf
				EndIf
				cQuery +=                 " AND DCV.D_E_L_E_T_ = ' '"
				cQuery +=               " GROUP BY DCV.DCV_PEDIDO,"
				cQuery +=                        " DCV.DCV_ITEM,"
				cQuery +=                        " DCV.DCV_SEQUEN,"
				cQuery +=                        " DCV.DCV_PRDORI,"
				cQuery +=                        " DCV.DCV_CODPRO,"
				cQuery +=                        " DCV.DCV_LOTE,"
				cQuery +=                        " DCV.DCV_SUBLOT) TRP
				cQuery +=     " ON TRP.DCV_PRDORI = DCT.DCT_PRDORI"
				cQuery +=    " AND TRP.DCV_CODPRO = DCT.DCT_CODPRO"
				cQuery +=    " AND TRP.DCV_LOTE = DCT.DCT_LOTE"
				cQuery +=    " AND TRP.DCV_SUBLOT = DCT.DCT_SUBLOT"
				cQuery +=    " AND TRP.DCV_PEDIDO = SC9.C9_PEDIDO"
				cQuery +=    " AND TRP.DCV_ITEM = SC9.C9_ITEM"
				cQuery +=    " AND TRP.DCV_SEQUEN = SC9.C9_SEQUEN"
				cQuery +=   " LEFT JOIN "+RetSQLName("D11")+" D11"
				cQuery +=     " ON D11_FILIAL = '"+xFilial("D11")+"'"
				cQuery +=    " AND D11.D11_PRDORI = DCT.DCT_PRDORI"
				cQuery +=    " AND D11.D11_PRDCMP = DCT.DCT_CODPRO"
				cQuery +=    " AND D11.D_E_L_E_T_ = ' '"
				cQuery += " WHERE DCT.DCT_FILIAL = '"+xFilial("DCT")+"'"
				cQuery +=   " AND DCT.DCT_CODMNT = '"+cCodMnt+"'"
				cQuery +=   " AND DCT.DCT_CODPRO <> DCT.DCT_PRDORI"
				cQuery +=   " AND DCT.D_E_L_E_T_ = ' '"
				cQuery += " GROUP BY SC9.C9_PEDIDO,"
				cQuery +=          " SC9.C9_ITEM,"
				cQuery +=          " SC9.C9_SEQUEN,"
				cQuery +=          " SC9.C9_PRODUTO"
			EndIf
			cQuery := ChangeQuery(cQuery)
			cAliasQry := GetNextAlias()
			DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.F.,.T.)
			Do While (cAliasQry)->(!Eof()) .And. lRet .And. Iif(lQtdEst,QtdComp(nQtdEst)>0,.T.)
				// Calcula a quantidade a ser estornada
				If lQtdEst
					If QtdComp(nQtdEst) >= QtdComp((cAliasQry)->QUANT)
						nQuant := (cAliasQry)->QUANT
					Else
						nQuant := nQtdEst
					EndIf
					nQtdEst -= nQuant
				Else
					nQuant := (cAliasQry)->QUANT
				EndIf
				// Realiza o estorno da SC9, aglutinando caso tenha liberado parcial
				lRet := WmsEstVC9((cAliasQry)->PEDIDO,(cAliasQry)->ITEM,(cAliasQry)->SEQUEN,(cAliasQry)->PRODUTO,nQuant,Nil,.F.)
				(cAliasQry)->(dbSkip())
			EndDo
			(cAliasQry)->(dbCloseArea())
			nQtdEst := nQtdEstAux
		EndIf
		If lRet
			// ----------nAcao-----------
			// [1] - Estornar Volume
			// [2] - Estornar Documento
			// [3] - Estornar Produto Volume
			cQuery := " SELECT DCV.R_E_C_N_O_ RECNODCV"
			cQuery +=   " FROM "+RetSqlName("DCV")+" DCV"
			cQuery +=  " WHERE "
			If nAcao == 3 .And. nRecDCV > 0
				cQuery +=     " DCV.R_E_C_N_O_ = "+cValtoChar(nRecDCV)
			Else
				cQuery +=     " DCV.DCV_FILIAL = '"+xFilial("DCV")+"'"
				cQuery += " AND DCV.DCV_CODMNT = '"+cCodMnt+"'"
				cQuery += " AND DCV.DCV_CARGA = '"+cCarga+"'"
				cQuery += " AND DCV.DCV_PEDIDO = '"+cPedido+"'"
				If nAcao == 1 .Or. nAcao == 3
					cQuery += " AND DCV.DCV_CODVOL = '"+cCodVol+"'"
				EndIf
				If nAcao == 3
					cQuery += " AND DCV.DCV_PRDORI = '"+cPrdOri+"'"
					cQuery += " AND DCV.DCV_CODPRO = '"+cProduto+"'"
					cQuery += " AND DCV.DCV_LOTE   = '"+cLote+"'"
					cQuery += " AND DCV.DCV_SUBLOT = '"+cSubLote+"'"
				EndIf
				cQuery +=    " AND DCV.D_E_L_E_T_ = ' '"
				cQuery +=  " ORDER BY DCV.DCV_CODVOL,DCV_ITEM,DCV.DCV_PRDORI, DCV.DCV_CODPRO"
			EndIf
			cQuery := ChangeQuery(cQuery)
			cAliasQry := GetNextAlias()
			dbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.F.,.T.)

			DCT->(DbSetOrder(1)) // DCT_FILIAL+DCT_CODMNT+DCT_CARGA+DCT_PEDIDO+DCT_PRDORI+DCT_CODPRO+DCT_LOTE+DCT_SUBLOT
			DCU->(DbSetOrder(2)) // DCU_FILIAL+DCU_CARGA+DCU_PEDIDO+DCU_CODMNT+DCU_CODVOL
			DCV->(DbSetOrder(3)) // DCV_FILIAL+DCV_CODMNT+DCV_CARGA+DCV_PEDIDO+DCV_CODVOL

			(cAliasQry)->(DbGoTop())
			While (cAliasQry)->(!Eof()) .And. Iif(lQtdEst,QtdComp(nQtdEst)>0,.T.)
				// Posiciona nos registros DCV correspondentes
				DCV->(DbGoTo((cAliasQry)->(RECNODCV)))
				// Calcula a quantidade a ser estornada
				If lQtdEst
					If QtdComp(nQtdEst) >= QtdComp(DCV->DCV_QUANT)
						nQuant := DCV->DCV_QUANT
					Else
						nQuant := nQtdEst
					EndIf
					nQtdEst -= nQuant
				Else
					nQuant := DCV->DCV_QUANT
				EndIf
				// Atualiza as quantidades e status dos Itens do Documento (DCT)
				If oMntVolItem == Nil
					oMntVolItem := WMSDTCMontagemVolumeItens():New()
				EndIf
				oMntVolItem:SetCarga(cCarga)
				oMntVolItem:SetPedido(cPedido)
				oMntVolItem:SetProduto(DCV->DCV_CODPRO)
				oMntVolItem:SetLoteCtl(DCV->DCV_LOTE)
				oMntVolItem:SetNumLote(DCV->DCV_SUBLOT)
				oMntVolItem:SetPrdOri(DCV->DCV_PRDORI)
				// Busca o codigo da montagem de volume
				oMntVolItem:SetCodMnt(DCV->DCV_CODMNT)
				If oMntVolItem:LoadData()
					oMntVolItem:SetQtdEmb(oMntVolItem:GetQtdEmb() - nQuant)
					oMntVolItem:UpdateDCT()
				EndIf
				// Deleta o item do volume
				cCodVol := DCV->DCV_CODVOL
				RecLock('DCV',.F.)
				If QtdComp(DCV->DCV_QUANT - nQuant) == QtdComp(0)
					DCV->(DbDelete())
				Else
					DCV->DCV_QUANT -= nQuant
				EndIf
				DCV->(MsUnlock())
				
				// Se não existirem mais itens no volume, deleta o volume
				If !DCV->(dbSeek(xFilial('DCV')+cCodMnt+cCarga+cPedido+cCodVol))
					If DCU->(DbSeek(xFilial('DCU')+cCarga+cPedido+cCodMnt+cCodVol))
						RecLock('DCU',.F.)
						DCU->(DbDelete())
						DCU->(MsUnlock())
					EndIf
				EndIf
				(cAliasQry)->(DbSkip())
			EndDo
		EndIf
		If !lRet
			Disarmtransaction()
		EndIf	
	End Transaction
	(cAliasQry)->(DbCloseArea())
	
	RestArea(aAreaDCV)
	RestArea(aAreaDCU)
	RestArea(aAreaDCT)
	RestArea(aAreaDCS)
Return

//-------------------------------------------------------------------------------
/*/{Protheus.doc} WMSA391IMP
Impressao de Etiquetas de Embalagem do processo de Montagem de Volume
@author Leandro Paulino
@since 05/17/2011
@version 2.0
@param cVolume, character, (Volume a ser impresso)
@param lMontagem, ${param_type}, (Descrição do parâmetro)
/*/
//-------------------------------------------------------------------------------
Function WMSA391IMP(cVolume,lMontagem,cLocImp)
Local aDCSArea  := DCS->(GetArea())
Local aDCTArea  := DCT->(GetArea())
Local aDCUArea  := DCU->(GetArea())
Local aDCVArea  := DCV->(GetArea())
Local lRet      := .T.
Local cAliasDCV := ""
Local aItens    := {} 

Default lMontagem	:= .T.
Default cVolume	:= Space(TamSx3("DCU_CODVOL")[1])

	// Se a impressão não for chamada após a montagem do Volume será necessário solicitar qual volume será impresso	
	If !lMontagem
		If IsTelNet()
			VtClear()
			
			@ 0,0 VtSay STR0018 // Informe o Volume:
			@ 1,0 VtGet cVolume Picture "@!" Valid WmsV080VlV(cVolume,,,.T.) 
			VtRead
			If VtLastkey() == 27
				Return .F.
			EndIf
		Else
			If lRet
				cVolume := DCU->DCU_CODVOL
			EndIf
		EndIf
	EndIf
	
	If lRet
		cQuery := "SELECT DCV.DCV_CODPRO,"
		cQuery +=       " DCV.DCV_LOTE,"
		cQuery +=       " DCV.DCV_SUBLOT,"
		cQuery +=       " DCV.DCV_QUANT,"
		cQuery +=       " DCV.DCV_CARGA,"
		cQuery +=       " DCV.DCV_PEDIDO,"
		cQuery +=       " SC9.C9_CLIENTE,"
		cQuery +=       " SC9.C9_LOJA"
		cQuery +=  " FROM "+RetSqlName("DCV")+" DCV"
		cQuery += " INNER JOIN "+RetSqlName("SC9")+" SC9"
		cQuery +=    " ON SC9.C9_FILIAL = '"+xFilial("SC9")+"'"
		cQuery +=   " AND SC9.C9_PEDIDO = DCV.DCV_PEDIDO"
		cQuery +=   " AND SC9.C9_ITEM = DCV.DCV_ITEM"
		cQuery +=   " AND SC9.C9_SEQUEN = DCV.DCV_SEQUEN"
		cQuery +=   " AND SC9.C9_PRODUTO = DCV.DCV_PRDORI"
		cQuery +=   " AND SC9.D_E_L_E_T_ = ' '"
		cQuery += " WHERE DCV_FILIAL = '"+xFilial("DCV")+"'"
		cQuery +=   " AND DCV_CODVOL = '"+cVolume+"'"
		cQuery +=   " AND DCV.D_E_L_E_T_ = ' '"
		cQuery := ChangeQuery(cQuery)
		cAliasDCV := GetNextAlias()
		dbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasDCV,.F.,.T.)
		Do While (cAliasDCV)->(!Eof())
			(cAliasDCV)->(aAdd(aItens,{DCV_CODPRO,DCV_QUANT,cVolume,DCV_LOTE,DCV_SUBLOT,DCV_CARGA,DCV_PEDIDO,C9_CLIENTE,C9_LOJA}))
			(cAliasDCV)->(dbSkip())
		EndDo
		(cAliasDCV)->(dbCloseArea())
		
		WMSA391ETI(aItens,lMontagem,cLocImp)
	EndIf
	RestArea(aDCVArea)
	RestArea(aDCUArea)
	RestArea(aDCTArea)
	RestArea(aDCSArea)
Return Nil
//-----------------------------------------------------------------------------//
//---------------------- Efetiva a impressão da etiqueta ----------------------//
//-----------------------------------------------------------------------------//
Function WMSA391ETI(aItens,lMontagem,cLocImp)
Local nQuebr  := If(Len(aItens) < 11,Len(aItens),11)
Local nVol    := 1
Local nVolAtu := 1
Local nItens  := 1
Local nTotVol := 0
Local nlinha  := 0
Local cVolAtu := ""
Local cDesc   := ""
Local oDlgLI  := Nil
Local oGetLI  := Nil
Local nOpcLI  := 0
Local lRasLot := (AllTrim(SuperGetMV("MV_RASTRO",.F.,"N")) == "S") .And. SuperGetMV("MV_WMSLOTE",.F.,.F.)
Local cDocAnt := ""

Default cLocImp := Space(TamSX3("CB5_CODIGO")[1])
Default lMontagem	:= .F.
	For nVol := 1 to len(aItens)
		If aItens[nVol,3] <> cVolAtu
			nTotVol++
			cVolAtu:= aItens[nVol,3]
		Endif
	Next
	
	dbSelectArea("DCU")
	// Pergunta qual o volume terá a etiqueta impressa
	If Empty(cLocImp)
		If !lMontagem
			If IsTelNet()
				If Empty(SuperGetMV("MV_WMSLOCI",.F.,"")) // Solicita o Local de Impressão
					VtClear()		
					@ 0,00 VTSAY STR0019 // Informe o Local
					@ 1,00 VTSAY STR0020+":"// de Impressao
					@ 2,00 VTGET cLocImp PICTURE '@!' F3 "CB5"
					VtRead
					If VtLastkey() == 27
						Return ( .F. )
					EndIf
					If !CB5SetImp(cLocImp,IsTelNet())
						VtAlert(STR0021,STR0022,.t.,3000,2) // Local de impressao invalido! // Aviso
						Return .F.
					EndIf
				ElseIf !CB5SetImp(CBRLocImp("MV_WMSLOCI"),IsTelNet())
					VtAlert(STR0021,STR0022,.t.,3000,2) // Local de impressao invalido! // Aviso
					Return .F.
				EndIf
			Else
				If Empty(SuperGetMV("MV_WMSLOCI",.F.,""))
			
					DEFINE MSDIALOG oDlgLI TITLE STR0019 + " " + STR0020 From 50,50 to 120,280 PIXEL // Informe o Local // de Impressão
					
						@ 06,05 SAY STR0023 SIZE 50,8 OF oDlgLI PIXEL // Local de Impressao:
						@ 05,60 MSGET oGetLI VAR cLocImp F3 "CB5" SIZE 50,06 WHEN .T. PICTURE "@!" OF oDlgLI PIXEL
						DEFINE SBUTTON FROM 21,083 TYPE 1 ACTION (nOpcLI := 1,oDlgLI:End()) ENABLE Of oDlgLI
					
					ACTIVATE DIALOG oDlgLI CENTERED
					
					If !CB5SetImp(cLocImp,IsTelNet())
						Alert(STR0021,STR0022,.t.,3000,2)
						Return .F.
					EndIf
				ElseIf !CB5SetImp(CBRLocImp("MV_WMSLOCI"),IsTelNet())	
					Alert(STR0021,STR0022,.t.,3000,2)
					Return .F.
				EndIf
			EndIf
		EndIf
	EndIf
	If ExistBlock("WMSA391E")
		ExecBlock("WMSA391E",.F.,.F.,{aItens, nTotVol})
	Else	
		 While nItens <= Len(aItens) // Trata todos os Itens do Volume
			// Dados do Cliente
			SA1->(dbSetOrder(1))
			SA1->(dbSeek(xFilial("SA1")+aItens[nItens][8]+aItens[nItens][9]))
			cNomeCli := AllTrim(SA1->A1_NOME)
			cEnderec := AllTrim(SA1->A1_END)
			cCidade  := AllTrim(SA1->A1_MUN)
			cUf      := AllTrim(SA1->A1_EST)
			
			MSCBINFOETI(STR0024) // Etiqueta de Volume.
			
			cVolAtu := Alltrim(aItens[nItens,3])
			MSCBBEGIN(1,6,70)   		           		 	        		  		 
			MSCBLineH(00,16,150,3) // Primeira Linha H
			MSCBLineH(35,26,150,3) // Segunda Linha H
			
			MSCBLineV(34,00,16,3) // Linha um V
			MSCBLineV(29,16,40,3) // Linha dois V
			MSCBLineV(35,16,40,3) // Linha tres V
			
			MSCBSAY(005,005, NoAcentoCte(SUBSTR(cNomeCli,1,77)),"N","C","1,2",,,,.T.)
			MSCBSAY(005,009, NoAcentoCte(SUBSTR(cEnderec,1,77)),"N","C","1,2",,,,.T.)
			MSCBSAY(005,013, SUBSTR(cCidade +' - '+ cUf ,1,77),"N","C","1,2",,,,.T.)
			
			MSCBSAY(005,017, STR0025,"N","C","1,2",,,,.T.) // Codigo
			MSCBSAY(030,017, STR0026,"N","C","1,2",,,,.T.) // Qtde.
			If lRasLot
				MSCBSAY(068,017, STR0027,"N","C","1,2",,,,.T.) // Lote
				MSCBSAY(080,017, STR0028,"N","C","1,2",,,,.T.) // SubLote
			EndIf
			
			nl    := 021
			nLinh := 005
			cDocAnt := aItens[nItens,7]
			For nlinha := 1 To nQuebr              
				cDesc := Posicione("SB1",1,xFilial("SB1")+aItens[nItens,1],"B1_DESC") // Descricao
				
				MSCBSAY(nLinh   ,nl, SUBSTR(aItens[nItens,1],1,08)+' '+SUBSTR(cDesc,1,29),"N","C","1,2",,,,.T.) // Item
				MSCBSAY(nLinh+27,nl, Transform(aItens[nItens,2],'@E 99999'),"N","C","1,2",,,,.T.) // Qtde.
				If lRasLot
					MSCBSAY(nLinh+63,nl, aItens[nItens,4],"N","C","1,2",,,,.T.) // Lote
					MSCBSAY(nLinh+75,nl, aItens[nItens,5],"N","C","1,2",,,,.T.) // Sublote
				EndIf
				
				nItens++
				nl += 4
				If nItens > Len(aItens) .Or. Alltrim(aItens[nItens,3]) <> cVolAtu
					Exit
				Endif
				
				If cDocAnt <> aItens[nItens + IIf(nItens == Len(aItens),0,1),7]
					MSCBSAY(037,017, STR0029,"N","C","1,2",,,,.T.) // Documento
					MSCBSAY(037,021, aItens[nItens,7],"N","E","1,2",,,,.T.) // Pedido
					cDocAnt := aItens[nItens,7]
				EndIf
			Next
			
			If cDocAnt == aItens[nItens - 1,7]
				MSCBSAY(037,017, STR0029,"N","C","1,2",,,,.T.) // Documento
				MSCBSAY(037,021, aItens[nItens - 1,7],"N","E","1,2",,,,.T.) // Pedido
			EndIf
			
			If nItens <= Len(aItens)
				If Alltrim(aItens[nItens,3]) <> cVolAtu
					nVolAtu++
				EndIf
			EndIf
			
			MSCBSAY(037,005, STR0008,"N","F","1,2",,,,.T.)// Volume
			MSCBSAY(037,009, cVolAtu,"N","F","1,2",,,,.T.)
			MSCBSAYBAR(036,028, ALLTRIM(cVolAtu),'N','MB07',9,.F.,.F.,,'B',2.3,2,) // Opcao B -> Utilizado no code128/ para aceitar letras e numeros.
			
			MSCBEND()
		EndDo
	EndIf
		
	If !lMontagem
		MSCBCLOSEPRINTER()
	EndIf 
	// Atualiza campo DCU_IMPETI (Flag de Impressao)
	DCU->(DbSetOrder(1))
	For nVol := 1 to len(aItens)
		cVolAtu := aItens[nvol,3]
		If !Empty(cVolAtu) .And. DCU->(DbSeek(xFilial("DCU")+cVolAtu))
			While !Eof() .And. DCU->DCU_CODVOL == cVolAtu
				RecLock("DCU",.F.)
				DCU->DCU_IMPETI := '1'
				DCU->(MsUnlock())
				DCU->(dbSkip())
			EndDo
		EndIf	
	Next
Return Nil
/*
Verifica se o volume ou o documento possui conferência realizada.
*/
Function WMSA391VIC(cCodMnt,cCarga,cPedido,cVolume)
Local lRet     := .T.
Local cQuery   := ""
Local cAliasDCU:= ""

Default cCodMnt := ""
Default cVolume := ""
	
	//Verifica se o volume ou o documento possui conferência realizada.
	Do Case
		Case !Empty(cVolume)
			cQuery := " SELECT DCU_CODVOL"
			cQuery +=   " FROM "+RetSqlName('DCU')
			cQuery +=  " WHERE DCU_FILIAL = '"+xFilial('DCU')+"'"
			cQuery +=    " AND DCU_CODVOL = '"+cVolume+"'"
			cQuery +=    " AND DCU_CODMNT = '"+cCodMnt+"'"
			cQuery +=    " AND DCU_STCONF = '2'" //Conferido
			cQuery +=    " AND D_E_L_E_T_ = ' '"
			cQuery := ChangeQuery(cQuery) 
			cAliasDCU := GetNextAlias()
			dbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasDCU,.F.,.T.)
			If (cAliasDCU)->(!Eof())
				lRet := .F.
			EndIf
			(cAliasDCU)->(dbCloseArea())
		OtherWise
			cQuery := " SELECT DCU.DCU_CODVOL"
			cQuery +=   " FROM "+RetSqlName('DCS')+" DCS"
			cQuery +=  " INNER JOIN "+RetSqlName('DCU')+" DCU"
			cQuery +=     " ON DCU.DCU_FILIAL = '"+xFilial('DCU')+"'"
			cQuery +=    " AND DCU.DCU_CARGA  = DCS.DCS_CARGA"
			cQuery +=    " AND DCU.DCU_PEDIDO = DCS.DCS_PEDIDO"
			cQuery +=    " AND DCU.DCU_CODMNT = DCS.DCS_CODMNT"
			cQuery +=    " AND DCU.DCU_STCONF = '2'" //Conferido
			cQuery +=    " AND DCU.D_E_L_E_T_ = ' '"
			cQuery +=  " WHERE DCS.DCS_FILIAL = '"+xFilial('DCU')+"'" 
			cQuery +=    " AND DCS.DCS_CODMNT = '"+cCodMnt+"'"
			cQuery +=    " AND DCS.DCS_CARGA  = '"+cCarga+"'" 
			cQuery +=    " AND DCS.DCS_PEDIDO = '"+cPedido+"'"
			cQuery +=    " AND DCS.D_E_L_E_T_ = ' '"
			cQuery := ChangeQuery(cQuery)
			cAliasDCU := GetNextAlias()
			dbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasDCU,.F.,.T.)
			If (cAliasDCU)->(!Eof())
				lRet := .F.
			EndIf
			(cAliasDCU)->(dbCloseArea())
	EndCase
Return lRet
