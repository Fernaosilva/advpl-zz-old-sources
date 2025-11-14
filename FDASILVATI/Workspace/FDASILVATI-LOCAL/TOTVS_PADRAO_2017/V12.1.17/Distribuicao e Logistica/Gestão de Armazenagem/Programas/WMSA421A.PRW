#INCLUDE "PROTHEUS.CH" 
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "WMSA420A.CH"

//-----------------------------------
/*/{Protheus.doc} WMSA421A
Monitor Carga x WMS Detalhe

@author Felipe Machado de Oliveira
@version P12
@Since	30/11/12
@obs Monitor Carga x WMS Detalhe
/*/
//-----------------------------------
Function WMSA421A( cCargaPar )
Local aCoors    := FWGetDialogSize(oMainWnd)
Local oRelTC9   := Nil
Local oRelTAI   := Nil
Local oLayer    := Nil
Local oPanelUp  := Nil
Local oPanelDown:= Nil
Local oDlgPrinc := Nil
Local oBrowsePed:= Nil
Local oBrowseIte:= Nil
Local cAliasDAI := Nil
Local cAliasSC9 := Nil
Local aColsIte  := {}
Local aColsPed  := {}
Local aColsSX3  := {}
Local aCamposC9 := {}
Local aCamposDAI:= {}

	SetKey(VK_F5 , {||  RefreshBrw(oBrowsePed, oBrowseIte,@cAliasDAI,@cAliasSC9,aCamposC9,aCamposDAI,cCargaPar)})
		
	If !SuperGetMV("MV_WMSNEW", .F., .F.)
		Return WMSA420A( cCargaPar )
	EndIf

	// Cria tabelas temporárias
	CriaTemp(@cAliasDAI,@cAliasSC9,@aCamposC9,@aCamposDAI)
	// Carrega os dados das tabelas temporárias
	MntDados(@cAliasDAI,@cAliasSC9,@aCamposC9,@aCamposDAI,cCargaPar)

	Define MsDialog oDlgPrinc Title STR0001 From aCoors[1],aCoors[2] To aCoors[3],aCoors[4] Pixel // Monitor Carga x WMS

	oLayer := FWLayer():New()
	oLayer:Init(oDlgPrinc,.F.,.T.)
	oLayer:AddLine("UP",50,.T.)
	oLayer:AddLine("DOWN",50,.T.)

	oPanelUp := oLayer:GetLinePanel("UP")
	oPanelDown := oLayer:GetLinePanel("DOWN")

	// Colunas da grid superior
	aAdd(aColsPed,{buscarSX3("DAI_COD",STR0002,aColsSX3)   ,"TAI_COD"   ,"C",aColsSX3[3],aColsSX3[4],aColsSX3[2]}) // Carga
	aAdd(aColsPed,{buscarSX3("DCF_DOCTO",,aColsSX3)        ,"TAI_PEDIDO","C",aColsSX3[3],aColsSX3[4],aColsSX3[2]}) // Pedido
	aAdd(aColsPed,{buscarSX3("C9_QTDLI",STR0003,aColsSX3)  ,"TAI_QTDLI" ,"N",aColsSX3[3],aColsSX3[4],aColsSX3[2]}) // Qtd. Liberada
	aAdd(aColsPed,{buscarSX3("D12_QTDMOV",STR0004,aColsSX3),"TAI_QUANT" ,"N",aColsSX3[3],aColsSX3[4],aColsSX3[2]}) // Qtd. Separada
	aAdd(aColsPed,{STR0005                                 ,"TAI_EXEC"  ,"N",aColsSX3[3],aColsSX3[4],aColsSX3[2]}) // % Executado
	
	oBrowsePed := FWMBrowse():New()
	oBrowsePed:SetOwner(oPanelUp)
	oBrowsePed:SetAlias(cAliasDAI)
	oBrowsePed:SetFields(aColsPed)
	oBrowsePed:SetDescription(STR0012) // Pedido
	oBrowsePed:DisableDetails()
	oBrowsePed:SetTemporary(.T.)
	oBrowsePed:SetFixedBrowse(.T.)
	oBrowsePed:AddLegend("TAI_SITUAC == '1'","RED"   ,STR0007) // Não iniciado
	oBrowsePed:AddLegend("TAI_SITUAC == '2'","YELLOW",STR0008) // Em andamento
	oBrowsePed:AddLegend("TAI_SITUAC == '3'","ORANGE",STR0009) // Interrompida
	oBrowsePed:AddLegend("TAI_SITUAC == '4'","BLUE"  ,STR0010) // Aguardando faturamento
	oBrowsePed:AddLegend("TAI_SITUAC == '5'","GREEN" ,STR0011) // Finalizada
	oBrowsePed:SetMenuDef('')
	oBrowsePed:SetAmbiente(.F.)
	oBrowsePed:ForceQuitButton()
	oBrowsePed:DisableConfig()
	oBrowsePed:DisableReport()
	oBrowsePed:SetWalkThru(.F.)
	oBrowsePed:SetProfileID('1')

	// Colunas da grid inferior
	aAdd(aColsIte,{buscarSX3("DCF_DOCTO",,aColsSX3) ,"TC9_PEDIDO","C",aColsSX3[3],aColsSX3[4],aColsSX3[2]}) // Pedido
	aAdd(aColsIte,{buscarSX3("C9_PRODUTO",,aColsSX3),"TC9_PROD"  ,"C",aColsSX3[3],aColsSX3[4],aColsSX3[2]}) // Produto
	aAdd(aColsIte,{buscarSX3("B1_DESC",,aColsSX3)   ,{|| POSICIONE("SB1",1,xFilial("SB1")+(cAliasSC9)->TC9_PROD,"SB1->B1_DESC") } ,"C",aColsSX3[3],aColsSX3[4],aColsSX3[2]}) // Descrição"
	aAdd(aColsIte,{buscarSX3("C9_QTDLIB",,aColsSX3) ,"TC9_QTDLI" ,"N",aColsSX3[3],aColsSX3[4],aColsSX3[2]}) // Qtd. Liberada
	aAdd(aColsIte,{buscarSX3("D12_QTDMOV",,aColsSX3),"TC9_QUANT" ,"N",aColsSX3[3],aColsSX3[4],aColsSX3[2]}) // Qtd. Separada
	aAdd(aColsIte,{STR0005                          ,"TC9_EXEC"  ,"N",aColsSX3[3],aColsSX3[4],aColsSX3[2]}) // Qtd. Separada
	
	oBrowseIte := FWMBrowse():New()
	oBrowseIte:SetOwner(oPanelDown)
	oBrowseIte:SetAlias(cAliasSC9)
	oBrowseIte:SetFields(aColsIte)
	oBrowseIte:DisableDetails()
	oBrowseIte:SetTemporary(.T.)
	oBrowseIte:SetFixedBrowse(.T.)
	oBrowseIte:SetDescription(STR0006) // Item
	oBrowseIte:SetGroup({|| (cAliasSC9)->TC9_GROUP},.F.) 
	oBrowseIte:AddLegend("TC9_SITUAC == '1'","RED"   ,STR0007) // Não iniciado
	oBrowseIte:AddLegend("TC9_SITUAC == '2'","YELLOW",STR0013) // Em andamento
	oBrowseIte:AddLegend("TC9_SITUAC == '3'","ORANGE",STR0009) // Interrompida
	oBrowseIte:AddLegend("TC9_SITUAC == '4'","BLUE"  ,STR0010) // Aguardando faturamento
	oBrowseIte:AddLegend("TC9_SITUAC == '5'","GREEN" ,STR0011) // Finalizada
	oBrowseIte:SetMenuDef('')
	oBrowseIte:SetAmbiente(.F.)
	oBrowseIte:DisableConfig()
	oBrowseIte:DisableReport()
	oBrowseIte:SetWalkThru(.F.)
	oBrowseIte:SetProfileID('2')
	
	oBrowsePed:Activate()	
	oBrowseIte:Activate()
		
	oBrowsePed:SetFocus()
	
	// Relacionamento browse Itens com Pedidos
	oRelTC9 := FWBrwRelation():New()
	oRelTC9:AddRelation(oBrowsePed,oBrowseIte,{ {"TC9_FILIAL","xFilial('SC9')"},{"TC9_CARGA","TAI_COD"},{"TC9_PEDIDO","TAI_PEDIDO"} })
	oRelTC9:Activate()
	
	Activate MsDialog oDlgPrinc Center
	
	DelTabTmp(cAliasSC9)
	DelTabTmp(cAliasDAI)
Return
//-----------------------------------
/*/{Protheus.doc} CriaTemp
Cria as tabelas temporarias

@author Felipe Machado de Oliveira
@version P12
@Since	30/11/12
@obs Cria as tabelas temporarias
/*/
//-----------------------------------
Static Function CriaTemp(cAliasDAI,cAliasSC9,aCamposC9,aCamposDAI)
Local aColsSX3 := {}

	// Tabela beseada na DAI
	Aadd(aCamposDAI,{buscarSX3("DAI_FILIAL","TAI_FILIAL",aColsSX3),"C",aColsSX3[3],aColsSX3[4]})
	Aadd(aCamposDAI,{buscarSX3("DAI_COD"   ,"TAI_COD"   ,aColsSX3),"C",aColsSX3[3],aColsSX3[4]})
	Aadd(aCamposDAI,{buscarSX3("DCF_DOCTO" ,"TAI_PEDIDO",aColsSX3),"C",aColsSX3[3],aColsSX3[4]})
	Aadd(aCamposDAI,{buscarSX3("C9_QTDLI"  ,"TAI_QTDLI" ,aColsSX3),"N",aColsSX3[3],aColsSX3[4]})
	Aadd(aCamposDAI,{buscarSX3("D12_QTDMOV","TAI_QUANT" ,aColsSX3),"N",aColsSX3[3],aColsSX3[4]})
	Aadd(aCamposDAI,{"TAI_EXEC"  ,"N",03,0})
	Aadd(aCamposDAI,{"TAI_SITUAC","C",01,0})
	
	cAliasDAI := CriaTabTmp(aCamposDAI,{"TAI_FILIAL+TAI_PEDIDO"},cAliasDAI)
	
	// Tabela baseada na SC9
	Aadd(aCamposC9,{buscarSX3("C9_FILIAL" ,"TC9_FILIAL",aColsSX3),"C",aColsSX3[3],aColsSX3[4]})
	Aadd(aCamposC9,{buscarSX3("C9_CARGA"  ,"TC9_CARGA" ,aColsSX3),"C",aColsSX3[3],aColsSX3[4]})
	Aadd(aCamposC9,{buscarSX3("DCF_DOCTO" ,"TC9_PEDIDO",aColsSX3),"C",aColsSX3[3],aColsSX3[4]})
	Aadd(aCamposC9,{buscarSX3("D11_PRDORI","TC9_PRDORI",aColsSX3),"C",aColsSX3[3],aColsSX3[4]})
	Aadd(aCamposC9,{buscarSX3("C9_PRODUTO","TC9_PROD"  ,aColsSX3),"C",aColsSX3[3],aColsSX3[4]})
	Aadd(aCamposC9,{buscarSX3("C9_QTDLI"  ,"TC9_QTDLI" ,aColsSX3),"N",aColsSX3[3],aColsSX3[4]})
	Aadd(aCamposC9,{buscarSX3("D12_QTDMOV","TC9_QUANT" ,aColsSX3),"N",aColsSX3[3],aColsSX3[4]})
	Aadd(aCamposC9,{"TC9_EXEC"  ,"N",03,0})
	Aadd(aCamposC9,{"TC9_SITUAC","C",01,0})
	Aadd(aCamposC9,{"TC9_GROUP" ,"L",01,0})
	
	cAliasSC9 := CriaTabTmp(aCamposC9,{"TC9_FILIAL+TC9_CARGA+TC9_PEDIDO"},cAliasSC9)
Return .T.
//-----------------------------------
/*/{Protheus.doc} MntDados
Monta dados das temporarias

@author Felipe Machado de Oliveira
@version P12
@Since	30/11/12
@obs Monta dados das temporarias
/*/
//-----------------------------------
Static Function MntDados(cAliasDAI,cAliasSC9,aCamposC9,aCamposDAI,cCargaVis)
Local cAliasTAI := ""
Local cAliasTC9 := ""
Local cQuery    := ""
Local cProduto  := ""
Local aArrayTAI := {}
Local aArrayTC9 := {}
Local aTamSX3   := {}

	// Seleciona os pedidos da carga
	cQuery := " SELECT DCF.DCF_FILIAL,"
	cQuery +=        " DCF.DCF_DOCTO,"
	cQuery +=        " CASE WHEN SUM(DCF.DCF_QUANT) IS NULL THEN 0 ELSE SUM(DCF.DCF_QUANT) END DCF_QUANT,"
	cQuery +=        " CASE WHEN SUM(D12_PAIS.DCR_QUANT) IS NULL THEN 0 ELSE SUM(D12_PAIS.DCR_QUANT) END DCR_QUANT"
	cQuery +=   " FROM "+RetSqlName('DAI')+" DAI"
	cQuery +=  " INNER JOIN "+RetSqlName('DCF')+" DCF" 
	cQuery +=     " ON DCF.DCF_DOCTO = DAI.DAI_PEDIDO"
	cQuery +=    " AND DCF.DCF_CLIFOR = DAI.DAI_CLIENT"
	cQuery +=    " AND DCF.DCF_LOJA = DAI.DAI_LOJA"
	cQuery +=    " AND DCF.DCF_FILIAL = '"+xFilial('DCF')+"'"
	cQuery +=    " AND DCF.D_E_L_E_T_ = ' '"
	cQuery +=   " LEFT JOIN ( SELECT D123.DCF_CARGA,"
	cQuery +=                      " D123.DCF_DOCTO,"
	cQuery +=                      " SUM(D123.DCR_QUANT) DCR_QUANT,"
	cQuery +=                      " D123.D12_PRDORI"
	cQuery +=                 " FROM (SELECT D124.DCF_CARGA,"
	cQuery +=                              " D124.DCF_DOCTO,"
	cQuery +=                              " D124.D12_PRDORI,"
	cQuery +=                              " MIN(D124.DCR_QUANT / CASE WHEN D11.D11_QTMULT IS NULL THEN 1 ELSE D11.D11_QTMULT END) DCR_QUANT"
	cQuery +=                         " FROM ( SELECT DCF.DCF_CODPRO D12_PRODUT,"
	cQuery +=                                       " DCF.DCF_CARGA," 
	cQuery +=                                       " DCF.DCF_DOCTO,"
	cQuery +=                                       " PRD_PAI D12_PRDORI,
	cQuery +=                                       " CASE WHEN (DCR_QUANT) IS NULL THEN 0 ELSE (DCR_QUANT) END  DCR_QUANT"
	cQuery +=                                  " FROM "+RetSqlName('DAI')+" DAI2"
	cQuery +=                                 " INNER JOIN "+RetSqlName('DCF')+" DCF"
	cQuery +=                                    " ON DCF.DCF_FILIAL = '"+xFilial('DCF')+"'"
	cQuery +=                                   " AND DCF.DCF_DOCTO  = DAI2.DAI_PEDIDO"
	cQuery +=                                   " AND DCF.DCF_CLIFOR = DAI2.DAI_CLIENT"
	cQuery +=                                   " AND DCF.DCF_LOJA   = DAI2.DAI_LOJA"
	cQuery +=                                   " AND DCF.D_E_L_E_T_ = ' '"
	cQuery +=                                 " INNER JOIN (SELECT CASE WHEN D11.D11_PRDORI IS NULL THEN SC9.C9_PRODUTO ELSE D11.D11_PRDORI END PRD_PAI,"
	cQuery +=                                                    " CASE WHEN D11.D11_PRDCMP IS NULL THEN SC9.C9_PRODUTO ELSE D11.D11_PRDCMP END PRD_FILHO,"
	cQuery +=                                                    " CASE WHEN D11.D11_QTMULT IS NULL THEN 1 ELSE D11.D11_QTMULT END PRD_QTMULT
	cQuery +=                                               " FROM "+RetSqlName('SC9')+" SC9"                                                           
	cQuery +=                                               " LEFT JOIN "+RetSqlName('D11')+" D11"                                                      
	cQuery +=                                                 " ON D11.D11_FILIAL = '"+xFilial('D11')+"'"
	cQuery +=                                                " AND SC9.C9_FILIAL  = '"+xFilial('SC9')+"'"
	cQuery +=                                                " AND D11.D11_PRODUT = SC9.C9_PRODUTO"
	cQuery +=                                                " AND D11.D11_PRDORI = SC9.C9_PRODUTO"
	cQuery +=                                                " AND D11.D_E_L_E_T_ = ' '"
	cQuery +=                                              " WHERE SC9.C9_FILIAL  = '"+xFilial('SC9')+"'"
	cQuery +=                                                " AND SC9.C9_CARGA   = '"+cCargaVis+"'"
	cQuery +=                                                " AND SC9.D_E_L_E_T_ = ' '"
	cQuery +=                                              " GROUP BY D11_PRDORI,
	cQuery +=                                                       " D11_PRDCMP,
	cQuery +=                                                       " C9_PRODUTO,
	cQuery +=                                                       " D11_QTMULT) PRD"
	cQuery +=                                    " ON PRD.PRD_PAI = DCF.DCF_CODPRO"
	cQuery +=                                  " LEFT JOIN (SELECT DCF.DCF_CARGA,"
	cQuery +=                                                    " DCF.DCF_DOCTO,"
	cQuery +=                                                    " D125.D12_PRDORI,"
	cQuery +=                                                    " D125.D12_PRODUT,"
	cQuery +=                                                    " CASE WHEN SUM(DCR.DCR_QUANT) IS NULL THEN 0 ELSE SUM(DCR.DCR_QUANT) END DCR_QUANT"
	cQuery +=                                               " FROM "+RetSqlName('DAI')+" DAI2"
	cQuery +=                                              " INNER JOIN "+RetSqlName('DCF')+" DCF" 
	cQuery +=                                                 " ON DCF.DCF_FILIAL = '"+xFilial('DCF')+"'"
	cQuery +=                                                " AND DCF.DCF_DOCTO  = DAI2.DAI_PEDIDO"
	cQuery +=                                                " AND DCF.DCF_CLIFOR = DAI2.DAI_CLIENT"
	cQuery +=                                                " AND DCF.DCF_LOJA   = DAI2.DAI_LOJA"
	cQuery +=                                                " AND DCF.D_E_L_E_T_ = ' '"
	cQuery +=                                              " INNER JOIN "+RetSqlName('DCR')+" DCR"
	cQuery +=                                                 " ON DCR.DCR_FILIAL = '"+xFilial('DCR')+"'"
	cQuery +=                                                " AND DCR.DCR_IDDCF  = DCF.DCF_ID"
	cQuery +=                                                " AND DCR.DCR_SEQUEN = DCF.DCF_SEQUEN"
	cQuery +=                                                " AND DCR.D_E_L_E_T_ = ' '"
	cQuery +=                                              " INNER JOIN "+RetSqlName('D12')+" D125"
	cQuery +=                                                 " ON D125.D12_FILIAL = '"+xFilial('D12')+"'"
	cQuery +=                                                " AND D125.D12_IDDCF  = DCR.DCR_IDORI"
	cQuery +=                                                " AND D125.D12_IDMOV  = DCR.DCR_IDMOV"
	cQuery +=                                                " AND D125.D12_IDOPER = DCR.DCR_IDOPER"
	cQuery +=                                                " AND D125.D12_PRDORI = DCF.DCF_CODPRO"
	cQuery +=                                                " AND D125.D12_STATUS = '1'"
	cQuery +=                                                " AND D125.D12_ATUEST = '1'"
	cQuery +=                                                " AND D125.D_E_L_E_T_ = ' '"
	cQuery +=                                              " WHERE DAI2.DAI_COD    = '"+cCargaVis+"'"
	cQuery +=                                                " AND DAI2.DAI_FILIAL = '"+xFilial('DAI')+"'"
	cQuery +=                                                " AND DAI2.D_E_L_E_T_ = ' '"
	cQuery +=                                              " GROUP BY DCF.DCF_CARGA,"
	cQuery +=                                                       " DCF.DCF_DOCTO,"
	cQuery +=                                                       " D125.D12_PRDORI,"
	cQuery +=                                                       " D125.D12_PRODUT) D12QTD"
	cQuery +=                                    " ON D12QTD.D12_PRDORI = DCF.DCF_CODPRO"
	cQuery +=                                   " AND D12QTD.D12_PRODUT = PRD.PRD_FILHO" 
	cQuery +=                                   " AND D12QTD.DCF_DOCTO  = DCF.DCF_DOCTO" 
	cQuery +=                                 " WHERE DAI2.DAI_COD    = '"+cCargaVis+"'"
	cQuery +=                                   " AND DAI2.DAI_FILIAL = '"+xFilial('DAI')+"'"
	cQuery +=                                   " AND DAI2.D_E_L_E_T_ = ' '"
	cQuery +=                              " ) D124"
	cQuery +=                         " LEFT JOIN "+RetSqlName('D11')+" D11" 
	cQuery +=                           " ON D11.D11_FILIAL = '"+xFilial('D11')+"'"
	cQuery +=                          " AND D11.D11_PRODUT = D124.D12_PRDORI"
	cQuery +=                          " AND D11.D11_PRDCMP = D124.D12_PRODUT"
	cQuery +=                          " AND D11.D_E_L_E_T_ = ' '"
	cQuery +=                        " GROUP BY D124.DCF_CARGA,"
	cQuery +=                                 " D124.DCF_DOCTO,"
	cQuery +=                                 " D124.D12_PRDORI"
	cQuery +=                       " ) D123"
	cQuery +=                " GROUP BY D123.DCF_CARGA,"
	cQuery +=                         " D123.DCF_DOCTO,"
	cQuery +=                         " D123.D12_PRDORI
	cQuery +=              " ) D12_PAIS 
	cQuery +=     " ON D12_PAIS.DCF_CARGA = DCF.DCF_CARGA"
	cQuery +=    " AND D12_PAIS.DCF_DOCTO = DCF.DCF_DOCTO"
	cQuery +=    " AND D12_PAIS.D12_PRDORI = DCF.DCF_CODPRO"
	cQuery +=  " WHERE DAI.DAI_COD = '"+cCargaVis+"'"
	cQuery +=    " AND DAI.DAI_FILIAL = '"+xFilial('DAI')+"'"
	cQuery +=    " AND DAI.D_E_L_E_T_ = ' '"
	cQuery +=  " GROUP BY DCF.DCF_FILIAL,"
	cQuery +=           " DCF.DCF_DOCTO"
	cQuery := ChangeQuery(cQuery)
	cAliasTAI := GetNextAlias()
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAliasTAI,.F.,.T.)
	aTamSX3 := TamSx3('DCF_QUANT')
	TcSetField(cAliasTAI,'DCF_QUANT','N',aTamSX3[1],aTamSX3[2])
	aTamSX3 := TamSx3('DCR_QUANT')
	TcSetField(cAliasTAI,'DCR_QUANT','N',aTamSX3[1],aTamSX3[2])
	Do While (cAliasTAI)->(!Eof())
		Aadd(aArrayTAI,;
			{(cAliasTAI)->DCF_FILIAL,;
			 cCargaVis,;
			 (cAliasTAI)->DCF_DOCTO,;
			 (cAliasTAI)->DCF_QUANT ,; // Quantidade Liberada (SC9)
			 NoRound((cAliasTAI)->DCR_QUANT,0),; // Quantidade Lida (D12)
			 (cAliasTAI)->((DCR_QUANT / DCF_QUANT) * 100),;// % Executado
			 WMA421SCAR(cCargaVis,(cAliasTAI)->DCF_DOCTO,,,)}) // Situação do pedido
		(cAliasTAI)->(dbSkip())
	EndDo
	(cAliasTAI)->(dbCloseArea())
	
	// Seleciona os produtos sem estrutura e o produto pai 
	cQuery := " SELECT DCF.DCF_FILIAL,"
	cQuery +=        " DCF.DCF_DOCTO,"
	cQuery +=        " CASE WHEN SUM(DCF.DCF_QUANT) IS NULL THEN 0 ELSE SUM(DCF.DCF_QUANT) END DCF_QUANT,"
	cQuery +=        " CASE WHEN SUM(D12_PAIS.DCR_QUANT) IS NULL THEN 0 ELSE SUM(D12_PAIS.DCR_QUANT) END DCR_QUANT,"
	cQuery +=        " DCF.DCF_CODPRO D12_PRDORI,"
	cQuery +=        " DCF.DCF_CODPRO D12_PRODUT,"
	cQuery +=        " '0' ORDEM"
	cQuery +=   " FROM "+RetSqlName('DAI')+" DAI"
	cQuery +=  " INNER JOIN "+RetSqlName('DCF')+" DCF" 
	cQuery +=     " ON DCF.DCF_DOCTO = DAI.DAI_PEDIDO"
	cQuery +=    " AND DCF.DCF_CLIFOR = DAI.DAI_CLIENT"
	cQuery +=    " AND DCF.DCF_LOJA = DAI.DAI_LOJA"
	cQuery +=    " AND DCF.DCF_FILIAL = '"+xFilial('DCF')+"'"
	cQuery +=    " AND DCF.D_E_L_E_T_ = ' '"
	cQuery +=   " LEFT JOIN ( SELECT D123.DCF_CARGA,"
	cQuery +=                      " D123.DCF_DOCTO,"
	cQuery +=                      " SUM(D123.DCR_QUANT) DCR_QUANT,"
	cQuery +=                      " D123.D12_PRDORI"
	cQuery +=                 " FROM (SELECT D124.DCF_CARGA,"
	cQuery +=                              " D124.DCF_DOCTO,"
	cQuery +=                              " D124.D12_PRDORI,"
	cQuery +=                              " MIN(D124.DCR_QUANT / CASE WHEN D11.D11_QTMULT IS NULL THEN 1 ELSE D11.D11_QTMULT END) DCR_QUANT"
	cQuery +=                         " FROM ( SELECT DCF.DCF_CODPRO D12_PRODUT,"
	cQuery +=                                       " DCF.DCF_CARGA," 
	cQuery +=                                       " DCF.DCF_DOCTO,"
	cQuery +=                                       " PRD_PAI D12_PRDORI,
	cQuery +=                                       " CASE WHEN (DCR_QUANT) IS NULL THEN 0 ELSE (DCR_QUANT) END  DCR_QUANT"
	cQuery +=                                  " FROM "+RetSqlName('DAI')+" DAI2"
	cQuery +=                                 " INNER JOIN "+RetSqlName('DCF')+" DCF"
	cQuery +=                                    " ON DCF.DCF_FILIAL = '"+xFilial('DCF')+"'"
	cQuery +=                                   " AND DCF.DCF_DOCTO  = DAI2.DAI_PEDIDO"
	cQuery +=                                   " AND DCF.DCF_CLIFOR = DAI2.DAI_CLIENT"
	cQuery +=                                   " AND DCF.DCF_LOJA   = DAI2.DAI_LOJA"
	cQuery +=                                   " AND DCF.D_E_L_E_T_ = ' '"
	cQuery +=                                 " INNER JOIN (SELECT CASE WHEN D11.D11_PRDORI IS NULL THEN SC9.C9_PRODUTO ELSE D11.D11_PRDORI END PRD_PAI,"
	cQuery +=                                                    " CASE WHEN D11.D11_PRDCMP IS NULL THEN SC9.C9_PRODUTO ELSE D11.D11_PRDCMP END PRD_FILHO,"
	cQuery +=                                                    " CASE WHEN D11.D11_QTMULT IS NULL THEN 1 ELSE D11.D11_QTMULT END PRD_QTMULT
	cQuery +=                                               " FROM "+RetSqlName('SC9')+" SC9"                                                           
	cQuery +=                                               " LEFT JOIN "+RetSqlName('D11')+" D11"                                                      
	cQuery +=                                                 " ON D11.D11_FILIAL = '"+xFilial('D11')+"'"
	cQuery +=                                                " AND SC9.C9_FILIAL  = '"+xFilial('SC9')+"'"
	cQuery +=                                                " AND D11.D11_PRODUT = SC9.C9_PRODUTO"
	cQuery +=                                                " AND D11.D11_PRDORI = SC9.C9_PRODUTO"
	cQuery +=                                                " AND D11.D_E_L_E_T_ = ' '"
	cQuery +=                                              " WHERE SC9.C9_FILIAL  = '"+xFilial('SC9')+"'"
	cQuery +=                                                " AND SC9.C9_CARGA   = '"+cCargaVis+"'"
	cQuery +=                                                " AND SC9.D_E_L_E_T_ = ' '"
	cQuery +=                                              " GROUP BY D11_PRDORI,
	cQuery +=                                                       " D11_PRDCMP,
	cQuery +=                                                       " C9_PRODUTO,
	cQuery +=                                                       " D11_QTMULT) PRD"
	cQuery +=                                    " ON PRD.PRD_PAI = DCF.DCF_CODPRO"
	cQuery +=                                  " LEFT JOIN (SELECT DCF.DCF_CARGA,"
	cQuery +=                                                    " DCF.DCF_DOCTO,"
	cQuery +=                                                    " D125.D12_PRDORI,"
	cQuery +=                                                    " D125.D12_PRODUT,"
	cQuery +=                                                    " CASE WHEN SUM(DCR.DCR_QUANT) IS NULL THEN 0 ELSE SUM(DCR.DCR_QUANT) END DCR_QUANT"
	cQuery +=                                               " FROM "+RetSqlName('DAI')+" DAI2"
	cQuery +=                                              " INNER JOIN "+RetSqlName('DCF')+" DCF" 
	cQuery +=                                                 " ON DCF.DCF_FILIAL = '"+xFilial('DCF')+"'"
	cQuery +=                                                " AND DCF.DCF_DOCTO  = DAI2.DAI_PEDIDO"
	cQuery +=                                                " AND DCF.DCF_CLIFOR = DAI2.DAI_CLIENT"
	cQuery +=                                                " AND DCF.DCF_LOJA   = DAI2.DAI_LOJA"
	cQuery +=                                                " AND DCF.D_E_L_E_T_ = ' '"
	cQuery +=                                              " INNER JOIN "+RetSqlName('DCR')+" DCR"
	cQuery +=                                                 " ON DCR.DCR_FILIAL = '"+xFilial('DCR')+"'"
	cQuery +=                                                " AND DCR.DCR_IDDCF  = DCF.DCF_ID"
	cQuery +=                                                " AND DCR.DCR_SEQUEN = DCF.DCF_SEQUEN"
	cQuery +=                                                " AND DCR.D_E_L_E_T_ = ' '"
	cQuery +=                                              " INNER JOIN "+RetSqlName('D12')+" D125"
	cQuery +=                                                 " ON D125.D12_FILIAL = '"+xFilial('D12')+"'"
	cQuery +=                                                " AND D125.D12_IDDCF  = DCR.DCR_IDORI"
	cQuery +=                                                " AND D125.D12_IDMOV  = DCR.DCR_IDMOV"
	cQuery +=                                                " AND D125.D12_IDOPER = DCR.DCR_IDOPER"
	cQuery +=                                                " AND D125.D12_PRDORI = DCF.DCF_CODPRO"
	cQuery +=                                                " AND D125.D12_STATUS = '1'"
	cQuery +=                                                " AND D125.D12_ATUEST = '1'"
	cQuery +=                                                " AND D125.D_E_L_E_T_ = ' '"
	cQuery +=                                              " WHERE DAI2.DAI_COD    = '"+cCargaVis+"'"
	cQuery +=                                                " AND DAI2.DAI_FILIAL = '"+xFilial('DAI')+"'"
	cQuery +=                                                " AND DAI2.D_E_L_E_T_ = ' '"
	cQuery +=                                              " GROUP BY DCF.DCF_CARGA,"
	cQuery +=                                                       " DCF.DCF_DOCTO,"
	cQuery +=                                                       " D125.D12_PRDORI,"
	cQuery +=                                                       " D125.D12_PRODUT) D12QTD"
	cQuery +=                                    " ON D12QTD.D12_PRDORI = DCF.DCF_CODPRO"
	cQuery +=                                   " AND D12QTD.D12_PRODUT = PRD.PRD_FILHO" 
	cQuery +=                                   " AND D12QTD.DCF_DOCTO  = DCF.DCF_DOCTO" 
	cQuery +=                                 " WHERE DAI2.DAI_COD    = '"+cCargaVis+"'"
	cQuery +=                                   " AND DAI2.DAI_FILIAL = '"+xFilial('DAI')+"'"
	cQuery +=                                   " AND DAI2.D_E_L_E_T_ = ' '"
	cQuery +=                              " ) D124"
	cQuery +=                         " LEFT JOIN "+RetSqlName('D11')+" D11" 
	cQuery +=                           " ON D11.D11_FILIAL = '"+xFilial('D11')+"'"
	cQuery +=                          " AND D11.D11_PRODUT = D124.D12_PRDORI"
	cQuery +=                          " AND D11.D11_PRDCMP = D124.D12_PRODUT"
	cQuery +=                          " AND D11.D_E_L_E_T_ = ' '"
	cQuery +=                        " GROUP BY D124.DCF_CARGA,"
	cQuery +=                                 " D124.DCF_DOCTO,"
	cQuery +=                                 " D124.D12_PRDORI"
	cQuery +=                       " ) D123"
	cQuery +=                " GROUP BY D123.DCF_CARGA,"
	cQuery +=                         " D123.DCF_DOCTO,"
	cQuery +=                         " D123.D12_PRDORI
	cQuery +=              " ) D12_PAIS 
	cQuery +=     " ON D12_PAIS.DCF_CARGA = DCF.DCF_CARGA"
	cQuery +=    " AND D12_PAIS.DCF_DOCTO = DCF.DCF_DOCTO"
	cQuery +=    " AND D12_PAIS.D12_PRDORI = DCF.DCF_CODPRO"
	cQuery +=  " WHERE DAI.DAI_COD = '"+cCargaVis+"'"
	cQuery +=    " AND DAI.DAI_FILIAL = '"+xFilial('DAI')+"'"
	cQuery +=    " AND DAI.D_E_L_E_T_ = ' '"
	cQuery +=  " GROUP BY DCF.DCF_FILIAL,"
	cQuery +=           " DCF.DCF_DOCTO,"
	cQuery +=           " DCF.DCF_CODPRO"
	cQuery +=  " UNION ALL" 
	cQuery += " SELECT DCF.DCF_FILIAL,"
	cQuery +=        " DCF.DCF_DOCTO," 
	cQuery +=       " (DCF.DCF_QUANT * PRD.PRD_QTMULT) DCF_QUANT,"
	cQuery +=        " CASE WHEN (DCR_QUANT) IS NULL THEN 0 ELSE (DCR_QUANT) END DCR_QUANT,"
	cQuery +=        " PRD.PRD_PAI D12_PRDORI,"
	cQuery +=        " PRD.PRD_FILHO D12_PRODUT,"
	cQuery +=        " '1' ORDEM"
	cQuery +=   " FROM "+RetSqlName('DAI')+" DAI2"
	cQuery +=  " INNER JOIN "+RetSqlName('DCF')+" DCF"
	cQuery +=     " ON DCF.DCF_FILIAL = '"+xFilial('DCF')+"'"
	cQuery +=    " AND DCF.DCF_DOCTO  = DAI2.DAI_PEDIDO"
	cQuery +=    " AND DCF.DCF_CLIFOR = DAI2.DAI_CLIENT"
	cQuery +=    " AND DCF.DCF_LOJA   = DAI2.DAI_LOJA"
	cQuery +=    " AND DCF.D_E_L_E_T_ = ' '"
	cQuery +=  " INNER JOIN (SELECT CASE WHEN D11.D11_PRDORI IS NULL THEN SC9.C9_PRODUTO ELSE D11.D11_PRDORI END PRD_PAI,"
	cQuery +=                     " CASE WHEN D11.D11_PRDCMP IS NULL THEN SC9.C9_PRODUTO ELSE D11.D11_PRDCMP END PRD_FILHO,"
	cQuery +=                     " CASE WHEN D11.D11_QTMULT IS NULL THEN 1 ELSE D11.D11_QTMULT END PRD_QTMULT
	cQuery +=                " FROM "+RetSqlName('SC9')+" SC9"                                                           
	cQuery +=               " INNER JOIN "+RetSqlName('D11')+" D11"                                                      
	cQuery +=                  " ON D11.D11_FILIAL = '"+xFilial('D11')+"'"
	cQuery +=                 " AND SC9.C9_FILIAL  = '"+xFilial('SC9')+"'"
	cQuery +=                 " AND D11.D11_PRODUT = SC9.C9_PRODUTO"
	cQuery +=                 " AND D11.D11_PRDORI = SC9.C9_PRODUTO"
	cQuery +=                 " AND D11.D_E_L_E_T_ = ' '"
	cQuery +=               " WHERE SC9.C9_FILIAL  = '"+xFilial('SC9')+"'"
	cQuery +=                 " AND SC9.C9_CARGA   = '"+cCargaVis+"'"
	cQuery +=                 " AND SC9.D_E_L_E_T_ = ' '"
	cQuery +=               " GROUP BY D11_PRDORI,
	cQuery +=                        " D11_PRDCMP,
	cQuery +=                        " C9_PRODUTO,
	cQuery +=                        " D11_QTMULT) PRD"
	cQuery +=     " ON PRD.PRD_PAI = DCF.DCF_CODPRO"
	cQuery +=   " LEFT JOIN (SELECT DCF.DCF_CARGA,"
	cQuery +=                     " DCF.DCF_DOCTO,"
	cQuery +=                     " D125.D12_PRDORI,"
	cQuery +=                     " D125.D12_PRODUT,"
	cQuery +=                     " CASE WHEN SUM(DCR.DCR_QUANT) IS NULL THEN 0 ELSE SUM(DCR.DCR_QUANT) END DCR_QUANT"
	cQuery +=                " FROM "+RetSqlName('DAI')+" DAI2"
	cQuery +=               " INNER JOIN "+RetSqlName('DCF')+" DCF" 
	cQuery +=                  " ON DCF.DCF_FILIAL = '"+xFilial('DCF')+"'"
	cQuery +=                 " AND DCF.DCF_DOCTO  = DAI2.DAI_PEDIDO"
	cQuery +=                 " AND DCF.DCF_CLIFOR = DAI2.DAI_CLIENT"
	cQuery +=                 " AND DCF.DCF_LOJA   = DAI2.DAI_LOJA"
	cQuery +=                 " AND DCF.D_E_L_E_T_ = ' '"
	cQuery +=               " INNER JOIN "+RetSqlName('DCR')+" DCR"
	cQuery +=                  " ON DCR.DCR_FILIAL = '"+xFilial('DCR')+"'"
	cQuery +=                 " AND DCR.DCR_IDDCF  = DCF.DCF_ID"
	cQuery +=                 " AND DCR.DCR_SEQUEN = DCF.DCF_SEQUEN"
	cQuery +=                 " AND DCR.D_E_L_E_T_ = ' '"
	cQuery +=               " INNER JOIN "+RetSqlName('D12')+" D125"
	cQuery +=                  " ON D125.D12_FILIAL = '"+xFilial('D12')+"'"
	cQuery +=                 " AND D125.D12_IDDCF  = DCR.DCR_IDORI"
	cQuery +=                 " AND D125.D12_IDMOV  = DCR.DCR_IDMOV"
	cQuery +=                 " AND D125.D12_IDOPER = DCR.DCR_IDOPER"
	cQuery +=                 " AND D125.D12_PRDORI = DCF.DCF_CODPRO"
	cQuery +=                 " AND D125.D12_STATUS = '1'"
	cQuery +=                 " AND D125.D12_ATUEST = '1'"
	cQuery +=                 " AND D125.D_E_L_E_T_ = ' '"
	cQuery +=               " WHERE DAI2.DAI_COD    = '"+cCargaVis+"'"
	cQuery +=                 " AND DAI2.DAI_FILIAL = '"+xFilial('DAI')+"'"
	cQuery +=                 " AND DAI2.D_E_L_E_T_ = ' '"
	cQuery +=               " GROUP BY DCF.DCF_CARGA,"
	cQuery +=                        " DCF.DCF_DOCTO,"
	cQuery +=                        " D125.D12_PRDORI,"
	cQuery +=                        " D125.D12_PRODUT) D12QTD"
	cQuery +=     " ON D12QTD.D12_PRDORI = DCF.DCF_CODPRO"
	cQuery +=    " AND D12QTD.D12_PRODUT = PRD.PRD_FILHO" 
	cQuery +=    " AND D12QTD.DCF_DOCTO  = DCF.DCF_DOCTO" 
	cQuery +=  " WHERE DAI2.DAI_COD    = '"+cCargaVis+"'"
	cQuery +=    " AND DAI2.DAI_FILIAL = '"+xFilial('DAI')+"'"
	cQuery +=    " AND DAI2.D_E_L_E_T_ = ' '"
	cQuery +=   " ORDER BY DCF_DOCTO,"
	cQuery +=            " D12_PRDORI,"
	cQuery +=            " ORDEM,"
	cQuery +=            " D12_PRODUT"
	cQuery := ChangeQuery(cQuery)
	cAliasTC9 := GetNextAlias()
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAliasTC9,.F.,.T.)
	aTamSX3 := TamSx3('DCF_QUANT')
	TcSetField(cAliasTC9,'DCF_QUANT','N',aTamSX3[1],aTamSX3[2])
	aTamSX3 := TamSx3('DCR_QUANT')
	TcSetField(cAliasTC9,'DCR_QUANT','N',aTamSX3[1],aTamSX3[2])

	Do While (cAliasTC9)->(!Eof())
		cProduto := IIf(Empty((cAliasTC9)->D12_PRODUT),(cAliasTC9)->D12_PRDORI,(cAliasTC9)->D12_PRODUT)
		Aadd(aArrayTC9,;
			{(cAliasTC9)->DCF_FILIAL,;
			 cCargaVis ,;
			 (cAliasTC9)->DCF_DOCTO ,;
			 (cAliasTC9)->D12_PRDORI,;
			cProduto,;
			 (cAliasTC9)->DCF_QUANT ,; // Quantidade Liberada (SC9)
			 NoRound((cAliasTC9)->DCR_QUANT,0),; // Quantidade Lida (D12)
			 (cAliasTC9)->((DCR_QUANT / DCF_QUANT) * 100),; // % Executado
			 WMA421SCAR(cCargaVis,(cAliasTC9)->DCF_DOCTO,(cAliasTC9)->D12_PRDORI,cProduto),; // Status
			 IIf((cAliasTC9)->D12_PRDORI == cProduto,.T.,.F.)}) 
		(cAliasTC9)->(dbSkip())
	EndDo
	(cAliasTC9)->(dbCloseArea())
	// Carrega dados
	cAliasDAI := MntCargDad(cAliasDAI,aArrayTAI,aCamposDAI)
	cAliasSC9 := MntCargDad(cAliasSC9,aArrayTC9,aCamposC9)
Return .T.
//-----------------------------------
/*/{Protheus.doc} RefreshBrw
Atualiza Browses

@author Felipe Machado de Oliveira
@version P12
@Since	03/12/12
@obs Atualiza Browses
/*/
//-----------------------------------
Static Function RefreshBrw(oBrowsePed, oBrowseIte,cAliasDAI,cAliasSC9,aCamposC9,aCamposDAI,cCargaPar)
	MntDados(@cAliasDAI,@cAliasSC9,aCamposC9,aCamposDAI,cCargaPar)
	oBrowsePed:Refresh()
	oBrowseIte:Refresh()
Return .T.
