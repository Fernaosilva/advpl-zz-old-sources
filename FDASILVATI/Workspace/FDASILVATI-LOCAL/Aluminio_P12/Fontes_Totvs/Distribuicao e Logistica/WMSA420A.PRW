#INCLUDE "PROTHEUS.CH"  
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "WMSA420A.CH"
  
//-----------------------------------
/*{Protheus.doc}
Monitor Carga x WMS Detalhe

@author Felipe Machado de Oliveira
@version P12
@Since	30/11/12
@obs Monitor Carga x WMS Detalhe
*/
//-----------------------------------
Function WMSA420A( cCargaPar )
Local aCoors := FWGetDialogSize(oMainWnd)
Local oRelTC9, oRelTAI
Local nTime := (SuperGetMV("MV_WMSREFS", .F., 5  ) * 1000) // Tempo em Segundos para Refresh da tela do Monitor Carga x WMS (Default = 5 segundos)  
Local oLayer  
Local aColsIte := {}  
Local aColsPed := {}
Local aColsSX3 := {} 
Local oPanelUp, oPanelDown
Local oDlgPrinc
Local oBrowsePed, oBrowseIte  
Local cAliasDAI
Local cAliasSC9
Local aCamposC9 := {}
Local aCamposDAI := {}

Private cAglutina := SuperGetMV("MV_WMSACAR", .F., "N" ) // Parâmetro que define se pedidos seram aglutinado por produtos da mesma carga

	If SuperGetMv("MV_WMSNEW",.F.,.F.)
		Return WMSA421A( cCargaPar )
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
	aColsIte := {;
				{ buscarSX3("DAI_COD",STR0002,aColsSX3) ,{|| (cAliasDAI)->TAI_COD }   ,"C",aColsSX3[2],1,aColsSX3[3],aColsSX3[4],.F.,,,,,,,,1},; // Carga
				{ buscarSX3("DAI_PEDIDO",,aColsSX3)     ,{|| (cAliasDAI)->TAI_PEDIDO },"C",aColsSX3[2],1,aColsSX3[3],aColsSX3[4],.F.,,,,,,,,1},;
				{ buscarSX3("C9_QTDLI",STR0003,aColsSX3),{|| (cAliasDAI)->TAI_QTDLI } ,"N",aColsSX3[2],2,aColsSX3[3],aColsSX3[4],.F.,,,,,,,,1},; // Qtd. Liberada
				{ buscarSX3("DB_QUANT",STR0004,aColsSX3),{|| (cAliasDAI)->TAI_QUANT } ,"N",aColsSX3[2],2,aColsSX3[3],aColsSX3[4],.F.,,,,,,,,1},; // Qtd. Separada
				{ STR0005                               ,{|| (cAliasDAI)->TAI_EXEC }  ,"N","999.99",2,3,3,.F.,,,,,,,,1 }; // % Executado
				}
	
	oBrowsePed := FWMBrowse():New()
	oBrowsePed:SetOwner(oPanelUp)
	oBrowsePed:SetAlias(cAliasDAI)
	oBrowsePed:SetFields(aColsIte)  
	oBrowsePed:SetDescription(STR0012) // Pedido
	oBrowsePed:DisableDetails()
	oBrowsePed:SetFixedBrowse(.T.)
	oBrowsePed:AddLegend("TAI_SITUAC == '1'","RED"   ,STR0007) // Não iniciado
	oBrowsePed:AddLegend("TAI_SITUAC == '2'","YELLOW",STR0008) // Em Separação
	oBrowsePed:AddLegend("TAI_SITUAC == '3'","ORANGE",STR0009) // Interrompida
	oBrowsePed:AddLegend("TAI_SITUAC == '4'","BLUE"  ,STR0010) // Aguardando Faturamento
	oBrowsePed:AddLegend("TAI_SITUAC == '5'","GREEN" ,STR0011) // Finalizada
	oBrowsePed:SetMenuDef('')
	oBrowsePed:SetAmbiente(.F.)
	oBrowsePed:DisableConfig()
	oBrowsePed:DisableReport()
	oBrowsePed:SetWalkThru(.F.)
	oBrowsePed:SetProfileID('1')
	
	// Colunas da grid inferior
	aColsPed := {;
				{ buscarSX3("C9_PEDIDO",,aColsSX3)       ,{|| (cAliasSC9)->TC9_PEDIDO },"C",aColsSX3[2],1,aColsSX3[3],aColsSX3[4],.F.,,,,,,,,1},;                    
				{ buscarSX3("C9_PRODUTO",,aColsSX3)      ,{|| (cAliasSC9)->TC9_PROD }  ,"C",aColsSX3[2],1,aColsSX3[3],aColsSX3[4],.F.,,,,,,,,1},;
				{ buscarSX3("B1_DESC",,aColsSX3)         ,{|| POSICIONE("SB1",1,xFilial("SB1")+(cAliasSC9)->TC9_PROD,"SB1->B1_DESC") },"C",aColsSX3[2],1,aColsSX3[3],aColsSX3[4],.F.,,,,,,,,1},;
				{ buscarSX3("C9_QTDLIB",STR0003,aColsSX3),{|| (cAliasSC9)->TC9_QTDLI } ,"N",aColsSX3[2],2,aColsSX3[3],aColsSX3[4],.F.,,,,,,,,1},; // Qtd. Liberada
				{ buscarSX3("DB_QUANT",STR0004,aColsSX3) ,{|| (cAliasSC9)->TC9_QUANT } ,"N",aColsSX3[2],2,aColsSX3[3],aColsSX3[4],.F.,,,,,,,,1},;  // Qtd. Separada
				{ STR0005                                ,{|| (cAliasSC9)->TC9_EXEC }  ,"N","999.99",2,3,3,.F.,,,,,,,,1 }; // % Executado
				}
	
	oBrowseIte := FWMBrowse():New()
	oBrowseIte:SetOwner(oPanelDown)
	oBrowseIte:SetAlias(cAliasSC9)
	oBrowseIte:SetFields(aColsPed)
	oBrowseIte:DisableDetails()
	oBrowseIte:SetFixedBrowse(.T.)
	oBrowseIte:SetDescription(STR0006) // Item
	oBrowseIte:AddLegend("TC9_SITUAC == '1'","RED"   ,STR0007) // Não iniciado
	oBrowseIte:AddLegend("TC9_SITUAC == '2'","YELLOW",STR0008) // Em Separação
	oBrowseIte:AddLegend("TC9_SITUAC == '3'","ORANGE",STR0009) // Interrompida
	oBrowseIte:AddLegend("TC9_SITUAC == '4'","BLUE"  ,STR0010) // Aguardando Faturamento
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
	oRelTC9:AddRelation(oBrowsePed,oBrowseIte,{ {"TC9_FILIAL","xFilial('SC9')"},{"TC9_PEDIDO","TAI_PEDIDO"} })
	oRelTC9:Activate()
	
	// Função que chama o refresh de todos os browses a cada 5 segundos
	oTimer:= TTimer():New(nTime,{|| RefreshBrw(oBrowsePed, oBrowseIte,@cAliasDAI,@cAliasSC9) },oDlgPrinc)
	oTimer:Activate()
	
	Activate MsDialog oDlgPrinc Center
	
	DelTabTmp(cAliasSC9)
	DelTabTmp(cAliasDAI)
Return
//-----------------------------------
/*{Protheus.doc}
Cria as tabelas temporarias

@author Felipe Machado de Oliveira
@version P12
@Since	30/11/12
@obs Cria as tabelas temporarias
*/
//-----------------------------------
Static Function CriaTemp(cAliasDAI,cAliasSC9,aCamposC9,aCamposDAI)
Local aColsSX3 := {}
	// Tabela beseada na DAI
	buscarSX3("DAI_FILIAL",,aColsSX3)
	Aadd(aCamposDAI,{"TAI_FILIAL","C",aColsSX3[3],aColsSX3[4]})
	
	buscarSX3("DAI_COD",,aColsSX3)
	Aadd(aCamposDAI,{"TAI_COD"   ,"C",aColsSX3[3],aColsSX3[4]})
	
	buscarSX3("DAI_PEDIDO",,aColsSX3) 
	Aadd(aCamposDAI,{"TAI_PEDIDO","C",aColsSX3[3],aColsSX3[4]})
	
	buscarSX3("C9_QTDLI",,aColsSX3) 
	Aadd(aCamposDAI,{"TAI_QTDLI" ,"N",aColsSX3[3],aColsSX3[4]})
	
	buscarSX3("DB_QUANT",,aColsSX3) 
	Aadd(aCamposDAI,{"TAI_QUANT" ,"N",aColsSX3[3],aColsSX3[4]})
	
	Aadd(aCamposDAI,{"TAI_EXEC"  ,"N",3,0})
	
	Aadd(aCamposDAI,{"TAI_SITUAC","C",1,0})
	
	cAliasDAI := CriaTabTmp(aCamposDAI,{"TAI_FILIAL+TAI_COD"},cAliasDAI)
	
	// Tabela baseada na SC9
	buscarSX3("C9_FILIAL",,aColsSX3)
	Aadd(aCamposC9,{"TC9_FILIAL","C",aColsSX3[3],aColsSX3[4]})
	
	buscarSX3("C9_CARGA",,aColsSX3)
	Aadd(aCamposC9,{"TC9_CARGA" ,"C",aColsSX3[3],aColsSX3[4]})
	
	buscarSX3("C9_PEDIDO",,aColsSX3)
	Aadd(aCamposC9,{"TC9_PEDIDO","C",aColsSX3[3],aColsSX3[4]})
	
	buscarSX3("C9_PRODUTO",,aColsSX3) 
	Aadd(aCamposC9,{"TC9_PROD"  ,"C",aColsSX3[3],aColsSX3[4]})
	
	buscarSX3("C9_QTDLI",,aColsSX3) 
	Aadd(aCamposC9,{"TC9_QTDLI" ,"N",aColsSX3[3],aColsSX3[4]})
	
	buscarSX3("DB_QUANT",,aColsSX3) 
	Aadd(aCamposC9,{"TC9_QUANT" ,"N",aColsSX3[3],aColsSX3[4]})
	
	Aadd(aCamposC9,{"TC9_EXEC"  ,"N",3,0}) 
	
	Aadd(aCamposC9,{"TC9_SITUAC","C",1,0})
	
	cAliasSC9 := CriaTabTmp(aCamposC9,{"TC9_FILIAL+TC9_PEDIDO+TC9_PROD"},cAliasSC9)
Return .T.
//-----------------------------------
/*{Protheus.doc}
Monta dados das temporarias

@author Felipe Machado de Oliveira
@version P12
@Since	30/11/12
@obs Monta dados das temporarias
*/
//-----------------------------------
Static Function MntDados(cAliasDAI,cAliasSC9,aCamposC9,aCamposDAI,cCargaVis)
Local cAliasTAI := GetNextAlias()
Local aArrayTAI := {}
Local aArrayTC9 := {}
Local cAliasTC9 := GetNextAlias()
Local cRetSit := ""
Local nQtdLib := 0
Local nQtdSepa := 0
Local nExec := 0
	// Monta dados TMPDAI
	
	cQuery :=     " SELECT A.DAI_FILIAL, A.DAI_COD, A.DAI_PEDIDO" 
	cQuery +=       " FROM "+RETSQLNAME("DAI")+" A"
	cQuery +=      " WHERE A.D_E_L_E_T_ <> '*'"
	If cAglutina == "S"
		cQuery +=     " AND A.DAI_PEDIDO IN (SELECT DISTINCT"
		cQuery +=                                 " (SELECT TOP 1 C.C9_PEDIDO"
		cQuery +=                                    " FROM "+RETSQLNAME("SC9")+" C"
		cQuery +=                                   " WHERE C.D_E_L_E_T_ <> '*'"
		cQuery +=                                     " AND C.C9_CARGA = B.C9_CARGA"
		cQuery +=                                     " AND C.C9_PRODUTO = B.C9_PRODUTO) AS PEDI"
		cQuery +=                                    " FROM "+RETSQLNAME("SC9")+" B"
		cQuery +=                                   " WHERE B.D_E_L_E_T_ <> '*'"
		cQuery +=                                     " AND B.C9_SERVIC <> ' '"
		cQuery +=                                     " AND B.C9_CARGA = '"+cCargaVis+"'"
		cQuery +=                                     " AND B.C9_FILIAL = '"+xFilial("SC9")+"'"
		cQuery +=                                   " GROUP BY B.C9_FILIAL, B.C9_CARGA, B.C9_PRODUTO)"
	EndIf
	cQuery +=     " AND A.DAI_COD = '"+cCargaVis+"'"
	cQuery +=     " AND A.DAI_FILIAL = '"+xFilial("DAI")+"'"
	cQuery +=   " ORDER BY A.DAI_COD"
	
	cQuery := ChangeQuery(cQuery)
	DBUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAliasTAI,.F.,.T.)
	
	DbSelectArea(cAliasTAI)
	While !(cAliasTAI)->(Eof())
		// Situação do pedido
		cRetSit := GetSitIte((cAliasTAI)->DAI_PEDIDO)
		// Quantidade liberada Item
		nQtdLib := GetLibIte((cAliasTAI)->DAI_COD,(cAliasTAI)->DAI_PEDIDO)
		// Quantidade seperada Item
		nQtdSepa := GetQtdIte((cAliasTAI)->DAI_COD,(cAliasTAI)->DAI_PEDIDO)
		// % executado
		nExec := GetPorcen(nQtdSepa,nQtdLib)
	
		Aadd(aArrayTAI,{(cAliasTAI)->DAI_FILIAL, ;
						(cAliasTAI)->DAI_COD, ;
						(cAliasTAI)->DAI_PEDIDO, ;
						nQtdLib, ;
						nQtdSepa, ;
						nExec, ;
						cRetSit})
	
		cRetSit := ""
		nQtdLib := 0
		nQtdSepa := 0
		nExec := 0
	
		(cAliasTAI)->(DbSkip()) 
	EndDo
	(cAliasTAI)->(DbCloseArea())
	cAliasDAI := MntCargDad(cAliasDAI,aArrayTAI,aCamposDAI) 
	
	// Monta dados TMPSC9
	cQuery :=     "SELECT A.C9_FILIAL,"
	cQuery +=           " A.C9_CARGA,"
	If cAglutina == "S"
		cQuery +=        " (SELECT TOP 1 C9_PEDIDO"
		cQuery +=           " FROM "+RETSQLNAME("SC9")+" B"
		cQuery +=          " WHERE B.D_E_L_E_T_ <> '*'"
		cQuery +=            " AND B.C9_CARGA = A.C9_CARGA"
		cQuery +=            " AND B.C9_PRODUTO = A.C9_PRODUTO) AS PEDI,"
	Else
		cQuery +=        " A.C9_PEDIDO AS PEDI,"
	EndIf
	cQuery +=           " A.C9_PRODUTO"
	cQuery +=      " FROM "+RETSQLNAME("SC9")+" A"
	cQuery +=     " WHERE A.D_E_L_E_T_ <> '*'"  
	cQuery +=       " AND A.C9_SERVIC <> ' '"
	cQuery +=       " AND A.C9_CARGA = '"+cCargaVis+"'"
	cQuery +=       " AND A.C9_FILIAL = '"+xFilial("SC9")+"'"
	cQuery +=     " GROUP BY A.C9_FILIAL, A.C9_CARGA,"
	If cAglutina == "N"
	   cQuery +=           " A.C9_PEDIDO,"
	EndIf
	cQuery +=              " A.C9_PRODUTO"
	
	cQuery := ChangeQuery(cQuery)
	DBUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAliasTC9,.F.,.T.)
	
	DbSelectArea(cAliasTC9)
	While !(cAliasTC9)->(Eof())
		// Situação do produto 
		cRetSit := GetSitPed((cAliasTC9)->PEDI,(cAliasTC9)->C9_PRODUTO)
		// Quantidade liberada Pedido
		nQtdLib := GetLibPed((cAliasTC9)->C9_CARGA,(cAliasTC9)->PEDI,(cAliasTC9)->C9_PRODUTO)
		// Quantidade seperada Pedido
		nQtdSepa := GetQtdPed((cAliasTC9)->C9_CARGA,(cAliasTC9)->PEDI,(cAliasTC9)->C9_PRODUTO)
		// % executado
		nExec := GetPorcen(nQtdSepa,nQtdLib)
	
	Aadd(aArrayTC9,{(cAliasTC9)->C9_FILIAL, ;
					(cAliasTC9)->C9_CARGA, ;
					(cAliasTC9)->PEDI, ;
					(cAliasTC9)->C9_PRODUTO, ;
					nQtdLib, ;
					nQtdSepa, ;
					nExec, ;
					cRetSit})
	
		cRetSit := ""
		nQtdLib := 0
		nQtdSepa := 0
		nExec := 0
	
		(cAliasTC9)->(DBSkip())
	EndDo
	(cAliasTC9)->(DbCloseArea())
	cAliasSC9 := MntCargDad(cAliasSC9,aArrayTC9,aCamposC9)
Return .T.
//-----------------------------------
/*{Protheus.doc} 
Atualiza Browses

@author Felipe Machado de Oliveira
@version P12
@Since	03/12/12
@obs Atualiza Browses
*/
//-----------------------------------
Static Function RefreshBrw(oBrowsePed, oBrowseIte,cAliasDAI,cAliasSC9)
	RefreshSit(@cAliasDAI,@cAliasSC9)
	oBrowsePed:Refresh() 
	oBrowseIte:Refresh()
Return .T.
//-----------------------------------
/*{Protheus.doc} 
Atualiza Dados

@author Felipe Machado de Oliveira
@version P12
@Since	03/12/12
@obs Atualiza Dados
*/
//-----------------------------------
Static Function RefreshSit(cAliasDAI,cAliasSC9)
Local aAreaDAI := (cAliasDAI)->(GetArea())
Local aAreaSC9 := (cAliasSC9)->(GetArea())
	DbSelectArea(cAliasDAI)
	DbSetOrder(1)
	DbGoTop()
	While !(cAliasDAI)->(Eof())
		RecLock(cAliasDAI,.F.)
		// Atualiza Situação
		(cAliasDAI)->TAI_SITUAC := GetSitIte((cAliasDAI)->TAI_PEDIDO)
		// Atualiza Quantidade Liberadoa Item
		(cAliasDAI)->TAI_QTDLI := GetLibIte((cAliasDAI)->TAI_COD,(cAliasDAI)->TAI_PEDIDO)
		// Atualiza Quantidade Separada Item
		(cAliasDAI)->TAI_QUANT := GetQtdIte((cAliasDAI)->TAI_COD,(cAliasDAI)->TAI_PEDIDO)
		// Atualiza % Executado
		(cAliasDAI)->TAI_EXEC := GetPorcen((cAliasDAI)->TAI_QUANT,(cAliasDAI)->TAI_QTDLI)
		(cAliasDAI)->(MsUnLock())
		(cAliasDAI)->(DbSkip())
	EndDo
	DbSelectArea(cAliasSC9)
	DbSetOrder(1)
	DbGoTop()
	While !(cAliasSC9)->(Eof())
		RecLock(cAliasSC9,.F.)
		// Atualiza Situação
		(cAliasSC9)->TC9_SITUAC := GetSitPed((cAliasSC9)->TC9_PEDIDO,(cAliasSC9)->TC9_PROD)
		// Atualiza Quantidade liberada Pedido
		(cAliasSC9)->TC9_QTDLI := GetLibPed((cAliasSC9)->TC9_CARGA,(cAliasSC9)->TC9_PEDIDO,(cAliasSC9)->TC9_PROD)
		// Atualiza Quantidade seperada Pedido
		(cAliasSC9)->TC9_QUANT := GetQtdPed((cAliasSC9)->TC9_CARGA,(cAliasSC9)->TC9_PEDIDO,(cAliasSC9)->TC9_PROD)
		// Atualiza % executado
		(cAliasSC9)->TC9_EXEC := GetPorcen((cAliasSC9)->TC9_QUANT,(cAliasSC9)->TC9_QTDLI)
	
		(cAliasSC9)->(MsUnLock())
		(cAliasSC9)->(DbSkip())
	EndDo
	RestArea(aAreaDAI)
	RestArea(aAreaSC9)
Return .T.
//-----------------------------------
/*{Protheus.doc}
Seleciona a quantidade liberada do Item

@author Felipe Machado e Oliveira
@version P12
@Since 04/12/2012
@obs Seleciona a quantidade liberada
*/
//-----------------------------------
Static Function GetLibIte(cCarga,cPedido)
Local nQtdLib := 0 
Local cAliasTmp := GetNextAlias()
	cQuery :=  " SELECT "
	If cAglutina == "S"
		cQuery +=      " (SELECT TOP 1 C.C9_PEDIDO"
		cQuery +=         " FROM "+RETSQLNAME("SC9")+" C"
		cQuery +=        " WHERE C.C9_PRODUTO = B.C9_PRODUTO"
		cQuery +=          " AND C.D_E_L_E_T_ <> '*'"
		cQuery +=          " AND C.C9_FILIAL = '"+xFilial("SC9")+"'"
		cQuery +=          " AND C.C9_CARGA = '"+cCarga+"') AS PEDI,"
		cQuery +=      " SUM(B.C9_QTDLIB) AS QTDLIB"
	Else
		cQuery +=      " B.C9_PEDIDO AS PEDI,"
		cQuery +=      " B.C9_QTDLIB AS QTDLIB"
	EndIf
	cQuery +=    " FROM "+RETSQLNAME("SC9")+" B"
	cQuery +=   " WHERE B.D_E_L_E_T_ <> '*'"
	cQuery +=     " AND B.C9_SERVIC <> ' '"
	cQuery +=     " AND B.C9_CARGA = '"+cCarga+"'"
	cQuery +=     " AND C9_FILIAL = '"+xFilial("SC9")+"'"
	If cAglutina == "S"
	   cQuery +=" GROUP BY B.C9_FILIAL, B.C9_CARGA, B.C9_PRODUTO"     
	EndIf
	cQuery +=   " ORDER BY PEDI"
	cQuery := ChangeQuery(cQuery)
	DBUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAliasTmp,.F.,.T.)
	DbSelectArea(cAliasTmp)
	While !(cAliasTmp)->(Eof())   
		If (cAliasTmp)->PEDI == cPedido
			nQtdLib += (cAliasTmp)->QTDLIB
		EndIf
		(cAliasTmp)->(DbSkip())
	EndDo
	(cAliasTmp)->(DbCloseArea())
Return nQtdLib
//----------------------------------- 
/*{Protheus.doc}
Seleciona a quantidade separada do Item

@author Felipe Machado e Oliveira
@version P12
@Since 04/12/2012
@obs Seleciona a quantidade separada do Item
*/
//-----------------------------------
Static Function GetQtdIte(cCarga,cPedido)
Local nQuant := 0
Local cAlias := GetNextAlias()
Local lExist := .F.
	cQuery :=  " SELECT " 
	If cAglutina == "N"
		cQuery +=      " DISTINCT" 
	EndIf
	cQuery +=         " C9_PEDIDO, C9_NFISCAL, C9_PRODUTO"  
	cQuery +=    " FROM "+RETSQLNAME("SC9")
	cQuery +=   " WHERE D_E_L_E_T_ <> '*'"
	cQuery +=     " AND C9_SERVIC <> ' '"
	cQuery +=     " AND C9_CARGA = '"+cCarga+"'"
	If cAglutina == "N"
		cQuery +=  " AND C9_PEDIDO = '"+cPedido+"'"
	EndIf
	cQuery +=     " AND C9_FILIAL = '"+xFilial("SC9")+"'"
	If cAglutina == "S"  
		cQuery +=" GROUP BY C9_PEDIDO, C9_PRODUTO , C9_NFISCAL "
	EndIf
	cQuery := ChangeQuery(cQuery)   
	DBUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAlias,.F.,.T.)
	DbSelectArea(cAlias)
	While !(cAlias)->(Eof())
		If (cAlias)->C9_PEDIDO == cPedido
			DbSelectArea("SDB")
			SDB->(DbSetOrder(6))
			SDB->(DbSeek(xFilial("SDB")+(cAlias)->C9_PEDIDO))
			While !SDB->(Eof()) .And. SDB->DB_FILIAL == xFilial("SDB") ;
									.And. AllTrim(SDB->DB_DOC) == AllTrim((cAlias)->C9_PEDIDO)
	
				If (cAlias)->C9_NFISCAL <> Space(Len((cAlias)->C9_NFISCAL))
	
					If SDB->DB_ESTORNO <> "S"
						If cAglutina == "S"
							If SDB->DB_PRODUTO == (cAlias)->C9_PRODUTO .And. SDB->DB_STATUS == "A" ;
																				.And. SDB->DB_TM == "499"
								nQuant += SDB->DB_QUANT
							EndIf
						Else
							If SDB->DB_STATUS == "A" .And. SDB->DB_TM == "499" ;
														.And. SDB->DB_PRODUTO == (cAlias)->C9_PRODUTO
								nQuant += SDB->DB_QUANT
							EndIf
						EndIf
					EndIf
				Else
					If SDB->DB_ESTORNO <> "S"
						If cAglutina == "S"
							If SDB->DB_PRODUTO == (cAlias)->C9_PRODUTO .And. SDB->DB_STATUS == "1"
								nQuant += SDB->DB_QUANT
							EndIf
						Else
							If SDB->DB_STATUS == "1" .And. SDB->DB_PRODUTO == (cAlias)->C9_PRODUTO
								nQuant += SDB->DB_QUANT
							EndIf
						EndIf
					EndIf
				EndIf
				SDB->(DbSkip())
			EndDo
		Else
			If cAglutina == "S"
				lExist := SeExisPed((cAlias)->C9_PEDIDO,cCarga)
		
				DbSelectArea("SDB")
				SDB->(DbSetOrder(6))
				SDB->(DbSeek(xFilial("SDB")+(cAlias)->C9_PEDIDO))
				While !SDB->(Eof()) .And. SDB->DB_FILIAL == xFilial("SDB") ;
										.And. AllTrim(SDB->DB_DOC) == AllTrim((cAlias)->C9_PEDIDO)
		
					If !lExist           
						If (cAlias)->C9_NFISCAL <> Space(Len((cAlias)->C9_NFISCAL))
							If SDB->DB_ESTORNO <> "S"
								If cAglutina == "S"
									If SDB->DB_PRODUTO == (cAlias)->C9_PRODUTO .And. SDB->DB_STATUS == "A" ;
																					.And. SDB->DB_TM == "499"
		
										nQuant += SDB->DB_QUANT
									EndIf
								Else
									If SDB->DB_STATUS == "A" .And. SDB->DB_TM == "499" ;
																.And. SDB->DB_PRODUTO == (cAlias)->C9_PRODUTO
										nQuant += SDB->DB_QUANT
									EndIf
								EndIf
							EndIf
						Else
							If SDB->DB_ESTORNO <> "S"
								If cAglutina == "S"
									If SDB->DB_PRODUTO == (cAlias)->C9_PRODUTO .And. SDB->DB_STATUS == "1"
										nQuant += SDB->DB_QUANT
									EndIf
								Else
									If SDB->DB_STATUS == "1" .And. SDB->DB_PRODUTO == (cAlias)->C9_PRODUTO
										nQuant += SDB->DB_QUANT
									EndIf
								EndIf
							EndIf
						EndIf
					Else
						Exit
					EndIf
					SDB->(DbSkip())
				EndDo
			EndIf
		EndIf
		(cAlias)->(DbSkip())
	EndDo
	(cAlias)->(DbCloseArea())
Return nQuant
//-----------------------------------
/*{Protheus.doc}
Seleciona o pedido que foi aglutinado

@author Felipe Machado e Oliveira
@version P12
@Since 05/12/2012
@obs Seleciona o pedido que foi aglutinado
*/
//-----------------------------------
Static Function SeExisPed(cPedido,cCarga)
Local lExist := .F.
Local cNextAlias := GetNextAlias()
Local cSQL := ""
	cSQL :=  " SELECT DB_DOC"
	cSQL +=    " FROM "+RETSQLNAME("SDB")
	cSQL +=   " WHERE D_E_L_E_T_ <> '*'"
	cSQL +=     " AND DB_ESTORNO <> 'S'"
	cSQL +=     " AND DB_DOC = '"+cPedido+"'"
	cSQL +=     " AND DB_DOC IN (SELECT DISTINCT"
	cSQL +=                           " (SELECT TOP 1 C.C9_PEDIDO"
	cSQL +=                              " FROM "+RETSQLNAME("SC9")+" C"
	cSQL +=                             " WHERE C.D_E_L_E_T_ <> '*'"
	cSQL +=                               " AND C.C9_CARGA = B.C9_CARGA"
	cSQL +=                               " AND C.C9_PRODUTO = B.C9_PRODUTO) AS PEDI"
	cSQL +=                      " FROM "+RETSQLNAME("SC9")+" B"
	cSQL +=                     " WHERE B.D_E_L_E_T_ <> '*'"
	cSQL +=                       " AND B.C9_SERVIC <> ' '"
	cSQL +=                       " AND B.C9_CARGA = '"+cCarga+"'"
	cSQL +=                       " AND B.C9_FILIAL = '"+xFilial("SC9")+"'"
	cSQL +=                     " GROUP BY B.C9_FILIAL, B.C9_CARGA, B.C9_PRODUTO)"
	cSQL := ChangeQuery(cSQL)
	DBUseArea(.T.,"TOPCONN",TCGENQRY(,,cSQL),cNextAlias,.F.,.T.)
	DbSelectArea(cNextAlias)
	While !(cNextAlias)->(Eof()) .And. lExist == .F.
		lExist := .T.
		(cNextAlias)->(DbSkip())
	EndDo
	(cNextAlias)->(DbCloseArea())
Return lExist
//-----------------------------------
/*{Protheus.doc}
Calcula a porcentagem ja executada

@author Felipe Machado e Oliveira
@version P12
@Since 05/12/2012
@obs Calcula a porcentagem ja executada
*/
//-----------------------------------
Static Function GetPorcen(nSeparado,nLiberado)
Local nPercent
	nPercent := nPercent
	nPercent := (nSeparado / nLiberado) * 100
Return nPercent
//-----------------------------------
/*{Protheus.doc}
Seleciona a quantidade separada do Pedido

@author Felipe Machado e Oliveira
@version P12
@Since 04/12/2012
@obs Seleciona a quantidade separada do Pedido
*/
//-----------------------------------
Static Function GetLibPed(cCarga,cPedido,cProduto)
Local nQtdLib := 0
Local cSQL := ""
Local cAliasLib := GetNextAlias()
	cSQL := " SELECT B.C9_PRODUTO,"
	If cAglutina == "S"
		cSQL +=     " (SELECT TOP 1 C.C9_PEDIDO"
		cSQL +=        " FROM "+RETSQLNAME("SC9")+" C"
		cSQL +=       " WHERE C.D_E_L_E_T_ <> '*'"
		cSQL +=         " AND C.C9_CARGA = B.C9_CARGA"
		cSQL +=         " AND C.C9_PRODUTO = B.C9_PRODUTO) AS PEDI,"
		cSQL +=     " SUM(B.C9_QTDLIB) AS QTDLIB"
	Else
		cSQL +=     " B.C9_ITEM,"
		cSQL +=     " B.C9_SEQUEN,"
		cSQL +=     " B.C9_PEDIDO AS PEDI,"
		cSQL +=     " B.C9_QTDLIB  AS QTDLIB"
	EndIf
	cSQL +=   " FROM "+RETSQLNAME("SC9")+" B"
	cSQL +=  " WHERE B.D_E_L_E_T_ <> '*'"
	cSQL +=    " AND B.C9_SERVIC <> ' '"
	cSQL +=    " AND B.C9_CARGA = '"+cCarga+"'"
	cSQL +=    " AND B.C9_FILIAL = '"+xFilial("SC9")+"'"
	If cAglutina == "S"
		cSQL +=" GROUP BY B.C9_FILIAL, B.C9_CARGA, B.C9_PRODUTO"
	EndIf
	cSQL := ChangeQuery(cSQL)
	DBUseArea(.T.,"TOPCONN",TCGENQRY(,,cSQL),cAliasLib,.F.,.T.)
	
	DbSelectArea(cAliasLib)
	While !(cAliasLib)->(Eof())
		If (cAliasLib)->C9_PRODUTO == cProduto .And. ;     
			(cAliasLib)->PEDI == cPedido
			nQtdLib += (cAliasLib)->QTDLIB
		EndIf
		(cAliasLib)->(DbSkip())
	EndDo
	(cAliasLib)->(DbCloseArea())
Return nQtdLib
//-----------------------------------  
/*{Protheus.doc}
Seleciona a quantidade separada do Pedido

@author Felipe Machado e Oliveira
@version P12
@Since 04/12/2012
@obs Seleciona a quantidade separada do Pedido
*/
//----------------------------------- 
Static Function GetQtdPed(cCarga,cPedido,cProduto)
Local nQuant := 0
Local cAliasTmp := GetNextAlias()
	If !Empty(cCarga)
		cQuery := " SELECT DISTINCT"
		cQuery +=        " C9_PEDIDO , C9_PRODUTO, C9_NFISCAL "
		cQuery +=   " FROM "+RETSQLNAME("SC9")
		cQuery +=  " WHERE D_E_L_E_T_ <> '*'"
		cQuery +=    " AND C9_CARGA = '"+cCarga+"'"
		If cAglutina == "N"  
			cQuery += " AND C9_PEDIDO = '"+cPedido+"'"  
		EndIf  
		cQuery +=    " AND C9_PRODUTO = '"+cProduto+"'"
		cQuery +=    " AND C9_SERVIC <> '' "
		cQuery := ChangeQuery(cQuery)
		DBUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),cAliasTmp,.F.,.T.)
		DbSelectArea(cAliasTmp)
		While !(cAliasTmp)->(Eof())
			DbSelectArea("SDB")
			SDB->(DbSetOrder(7))
			SDB->(DbSeek(xFilial("SDB")+(cAliasTmp)->C9_PRODUTO+(cAliasTmp)->C9_PEDIDO))
			While !SDB->(Eof()) .And. SDB->DB_FILIAL == xFilial("SDB") ;
									.And. SDB->DB_PRODUTO == (cAliasTmp)->C9_PRODUTO ;
									.And. AllTrim(SDB->DB_DOC) == AllTrim((cAliasTmp)->C9_PEDIDO)
	
				If AllTrim(SDB->DB_ESTORNO) <> "S"
					If !Empty(AllTrim((cAliasTmp)->C9_NFISCAL)) .And. SDB->DB_STATUS == "A" ;
																		.And. AllTrim(SDB->DB_TM) == "499"
						nQuant += SDB->DB_QUANT
					Else
						If Empty(AllTrim((cAliasTmp)->C9_NFISCAL)) .And. SDB->DB_STATUS == "1"
							nQuant += SDB->DB_QUANT
						EndIf
					EndIf
				EndIf
				SDB->(DbSkip())
			EndDo
			(cAliasTmp)->(DbSkip())
		EndDo
	   (cAliasTmp)->(DbCloseArea())
	EndIf
Return nQuant
//-----------------------------------
/*{Protheus.doc}
Seleciona a situação do Item

@author Felipe Machado de Oliveira
@version P12
@Since	04/12/13
@obs Seleciona a situação do Item
*/ 
//-----------------------------------
Static Function GetSitIte(cPedido)
Local cRet := ""
Local lFlag := .F.
Local aArrSit := {}
	If !Empty(cPedido)
		DbSelectArea("SC9") 
		SC9->(DbSetOrder(1))
		SC9->(DbSeek(xFilial("SC9")+cPedido))
		While !SC9->(Eof()) .And. SC9->C9_FILIAL == xFilial("SC9") ;
								.And. SC9->C9_PEDIDO == cPedido ;
	
			If SC9->C9_STSERV <> "3" .And. SC9->C9_NFISCAL == Space(Len(SC9->C9_NFISCAL)) ;
										.And. SC9->C9_SERVIC <> Space(Len(SC9->C9_SERVIC))
	
				// Situação Não iniciado
				Aadd(aArrSit,"1")
			Else
				If SC9->C9_NFISCAL == Space(Len(SC9->C9_NFISCAL)) .And. SC9->C9_SERVIC <> Space(Len(SC9->C9_SERVIC))
	
					lFlag := .F.
	
					WMSA420GSD(@aArrSit,@lFlag)
				Else
					If SC9->C9_SERVIC <> Space(Len(SC9->C9_SERVIC)) .And. SC9->C9_CARGA <> Space(Len(SC9->C9_CARGA))
						// Situação Finalizada
						Aadd(aArrSit,"5")
					EndIf
				EndIf
			EndIf
			SC9->(DbSkip())
		EndDo
		cRet := RetSituaca(aArrSit)
	EndIf
Return cRet
//-----------------------------------
/*{Protheus.doc}
Seleciona a situação do Pedido

@author Felipe Machado de Oliveira
@version P12
@Since	04/12/13
@obs Seleciona a situação do Pedido
*/ 
//-----------------------------------
Static Function GetSitPed(cPedido,cProduto)
Local cRet := ""
Local lFlag := .F.
Local aArrSit := {}
	If !Empty(cPedido)
		DbSelectArea("SC9")
		SC9->(DbSetOrder(1))  
		SC9->(DbSeek(xFilial("SC9")+cPedido))     
		While !SC9->(Eof()) .And. SC9->C9_FILIAL == xFilial("SC9") ;
								.And. SC9->C9_PEDIDO == cPedido
	
			If SC9->C9_STSERV <> "3" .And. SC9->C9_NFISCAL == Space(Len(SC9->C9_NFISCAL));
										.And. SC9->C9_SERVIC <> Space(Len(SC9->C9_SERVIC));
										.And. SC9->C9_PRODUTO == cProduto
	
				// Situação Não iniciado  
				Aadd(aArrSit,"1")
			Else
				If SC9->C9_NFISCAL == Space(Len(SC9->C9_NFISCAL)) .And. SC9->C9_SERVIC <> Space(Len(SC9->C9_SERVIC));
													.And. SC9->C9_PRODUTO == cProduto
	
					lFlag := .F.
	
					WMSA420GSD(@aArrSit,@lFlag)
				Else
					If SC9->C9_SERVIC <> Space(Len(SC9->C9_SERVIC)) .And. SC9->C9_PRODUTO == cProduto
						// Situação Finalizada
						Aadd(aArrSit,"5")
					EndIf
				EndIf
			EndIf
			SC9->(DbSkip())
		EndDo
		cRet := RetSituaca(aArrSit)
	EndIf
Return cRet
//-----------------------------------
/*{Protheus.doc}
Seleciona a situação a ser retornada

@author Felipe Machado e Oliveira
@version P12
@Since 11/12/2012
@obs Seleciona a situação a ser retornada
*/
//-----------------------------------
Static Function RetSituaca(aArrSit)
Local cRet := "" 
	If Ascan(aArrSit,"2") > 0
		cRet := "2"
	Else
		If Ascan(aArrSit,"3") > 0
			cRet := "3"
		Else
			If Ascan(aArrSit,"4") > 0
				cRet := "4"
			Else
				If Ascan(aArrSit,"1") > 0
					cRet := "1"
				Else
					If Ascan(aArrSit,"5") > 0
						cRet := "5"
					EndIf
				EndIf
			EndIf
		EndIf
	EndIf
Return cRet