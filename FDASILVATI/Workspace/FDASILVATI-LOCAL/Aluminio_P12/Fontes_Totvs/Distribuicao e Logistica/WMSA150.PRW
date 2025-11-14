#Include "Protheus.ch" 
#Include "WMSA150.CH"
#INCLUDE "FWMVCDEF.CH"

#DEFINE WMSA15001 "WMSA15001"
#DEFINE WMSA15002 "WMSA15002"
#DEFINE WMSA15003 "WMSA15003"
#DEFINE WMSA15004 "WMSA15004"
#DEFINE WMSA15005 "WMSA15005"
#DEFINE WMSA15006 "WMSA15006"
#DEFINE WMSA15007 "WMSA15007"
#DEFINE WMSA15008 "WMSA15008"
#DEFINE WMSA15009 "WMSA15009"
#DEFINE WMSA15010 "WMSA15010"
#DEFINE WMSA15011 "WMSA15011"
#DEFINE WMSA15012 "WMSA15012"
#DEFINE WMSA15013 "WMSA15013"

Static lMarkAll := .F. // Indicador de marca/desmarca todos
Static nContDCF := 0   // Contador de Registros Marcados (ProcRegua)
//----------------------------------------------------------
/*/{Protheus.doc} WMSA150
Execucao de Servicos

Neste arq. se encontram todas as ordens de servico,
dividas em 4 categorias:

1= Entradas, gerado atraves dos arquivos:
   SD1 - Itens das NF's de Entrada
   SD2 - Itens de venda da NF
   SD3 - Movimentacoes Internas
   SDA - Saldos a Distribuir
   SCM - Remitos de Entrada
2= Saidas, gerado atraves do arquivo:
   SC9 - Pedidos Liberados
   SCN - Remitos de Saida
3= Cargas, gerado atraves do arquivo:
   DBN - Quebra de Pallets
4= Ordem de Servico, gerado atraves do arquivo:
   DCF - Ordens de servico manual
@author Alex Egydio
@version 2.0
@since 26/12/2000
/*/
//----------------------------------------------------------
Function WMSA150()

Local aAreaAnt   := GetArea()
Local aAreaDCF   := DCF->(GetArea())
Local bKeyF5     := SetKey(VK_F5)

Private nRefreTela:= SuperGetMV('MV_WMSREFS', .F., 10) // Tempo em Segundos para Refresh da tela de Execucao de Servicos (Default = 10 segundos)
Private oBrowse   := Nil
Private cCadastro := OemToAnsi(STR0001) // Execucao de Servicos
Private cCusMed   := SuperGetMv('MV_CUSMED')
Private lEnd      := .T.
	If !SuperGetMv("MV_WMSNEW",.F.,.F.)
		Return DLGA150()
	EndIf

	// Verifica se o custo medio e' calculado On-Line
	If cCusMed == 'O'
		Private nHdlPrv     := 0   // Endereco do arquivo de contra prova dos lanctos cont.
		Private lCriaHeader := .T. // Para criar o header do arquivo Contra Prova
		Private cLoteEst    := ''  // Numero do lote para lancamentos do estoque
		Private nTotal      := 0   // Total dos lancamentos contabeis
		Private cArquivo    := ''  // Nome do arquivo contra prova
		// Posiciona numero do Lote para Lancamentos do Faturamento
		SX5->(dbSetorder(1))
		cLoteEst := If(SX5->(DbSeek(xFilial('SX5')+'09EST',.F.)),Trim(X5Descri()),'EST ')
	EndIf
	
	If AMiIn(39,42) // Somente autorizado para OMS e WMS
		// Variaveis utilizadas como parametros p/filtrar as ordens de servico
		//-----------------------------------------------------------------------------------
		// MV_PAR01 - Servico           De?
		// MV_PAR02                     Ate?
		// MV_PAR03 - Status do Servico 1- Nao Executados
		//                              2- Interrompidos
		//                              3- Ja Executados
		//                              4- Aptos a Execucao (Nao Executados e Iterrompidos)
		//                              5- Aptos ao Estorno (Ja Executados e Interrompidos)
		//                              6- Todos
		// MV_PAR04 - Documento         De?
		// MV_PAR05                     Ate?
		// MV_PAR06 - Data              De?
		// MV_PAR07                     Ate?
		// MV_PAR08 - Produto           De?
		// MV_PAR09                     Ate?
		// MV_PAR10 - Cliente/Forn      De?
		// MV_PAR11                     Ate?
		// MV_PAR12 - Loja              De?
		// MV_PAR13                     Ate?
		// MV_PAR14 - Tipo de Servico   1- Entradas
		//                              2- Saidas
		//                              3- Cargas
		//                              4- Ordem de Servico
		//                              5- Todos
		// MV_PAR15 - Carga             De?
		// MV_PAR16                     Ate?
		// MV_PAR17 - Refresh Autom.Tela  Refresh 1o Reg
		//                                Refresh Ult.Reg
		//                                Sem Refresh
		// MV_PAR18 - Habilita Estorno    Sim/Nao
		// MV_PAR19 - Estorna Serv.Autom. Sim/Nao
		If !Pergunte('DLA150', .T.)
			Return Nil
		EndIf	
		oBrowse:= FWMarkBrowse():New()
		oBrowse:SetDescription(cCadastro)
		oBrowse:SetMenuDef("WMSA150")
		oBrowse:SetAlias("DCF")
		oBrowse:SetFieldMark("DCF_OK")
		oBrowse:SetValid({||ValidMark()})
		oBrowse:SetAfterMark({||AfterMark(.F.,.F.)})
		oBrowse:SetAllMark({||AllMark()})
		oBrowse:SetFilterDefault("@"+MontaQuery())
		oBrowse:SetWalkThru(.F.)
		oBrowse:SetAmbiente(.F.)
		oBrowse:SetFixedBrowse(.T.)
		oBrowse:AddLegend("!Empty(DCF_SERVIC).And.DCF_STSERV=='1'","GREEN" ,STR0002) // O.S. Não Executada
		oBrowse:AddLegend("!Empty(DCF_SERVIC).And.DCF_STSERV=='2'","YELLOW",STR0003) // O.S. Interrompida
		oBrowse:AddLegend("!Empty(DCF_SERVIC).And.DCF_STSERV=='3'","RED"   ,STR0004) // O.S. Executada
		oBrowse:AddLegend("Empty(DCF_SERVIC)"                     ,"BROWN" ,STR0005) // O.S. Sem Serviço
		oBrowse:SetTimer({|| RefreshBrw() }, Iif(nRefreTela <= 0, 3600, nRefreTela) * 1000)
		oBrowse:SetIniWindow({||oBrowse:oBrowse:oTimer:lActive := (mv_par17 < 3)})
		oBrowse:SetParam({|| UpdSelecao()})
		
		SetKey (VK_F5 , {|| Processa({|lEnd| oBrowse:Refresh()},cCadastro,OemToAnsi(STR0006),.T.)}) // Selecionando Servicos...
	
		oBrowse:Activate()
	
		SetKey (VK_F5 , bKeyF5)	
		RestArea(aAreaDCF)
		RestArea(aAreaAnt)
	EndIf
Return NIL
/*/-----------------------------------------------------------------------------
 Monta o menu da rotina
-----------------------------------------------------------------------------/*/
Static Function MenuDef()
Local aRotina := {}

	Add OPTION aRotina TITLE STR0029 ACTION "AxPesqui"                         OPERATION 1 ACCESS 0 // Pesquisar
	Add OPTION aRotina TITLE STR0030 ACTION "VIEWDEF.WMSA150"                  OPERATION 2 ACCESS 0 // Visualizar
	Add OPTION aRotina TITLE STR0007 ACTION "StaticCall(WMSA150,UpdateServ,1)" OPERATION 4 ACCESS 0 // Executar
	Add OPTION aRotina TITLE STR0008 ACTION "StaticCall(WMSA150,UpdateServ,2)" OPERATION 5 ACCESS 0 // Estornar
	Add OPTION aRotina TITLE STR0009 ACTION "StaticCall(WMSA150,UpdSelecao)"   OPERATION 3 ACCESS 0 // Selecionar
	Add OPTION aRotina TITLE STR0010 ACTION "StaticCall(WMSA150,UpdServico)"   OPERATION 4 ACCESS 0 // Alterar Serviço
Return aRotina

Static Function ModelDef()
Local oStruDCF := FWFormStruct(1,"DCF",/*bAvalCampo*/,/*lViewUsado*/)
Local oStruD12 := FWFormStruct(1,"D12",/*bAvalCampo*/,/*lViewUsado*/)
Local oStruDCR := FWFormStruct(1,"DCR",/*bAvalCampo*/,/*lViewUsado*/)
Local oModel   := MPFormModel():New("WMSA150",/*bPreValidacao*/,/*bPosValidacao*/,/*bCommit*/,/*bCancel*/)
Local aColsSx3 := {}

	oModel:AddFields("DCFMASTER",/*cOwner*/,oStruDCF )
	oModel:GetModel("DCFMASTER"):SetDescription( STR0031 ) // "Ordem de Serviço"
	
	oModel:AddGrid("DCRREL","DCFMASTER",oStruDCR)
	oModel:GetModel("DCRREL"):SetDescription( STR0032 ) // "Movimentos WMS"
	oModel:SetRelation("DCRREL", {{"DCR_FILIAL","xFilial('DCR')"},{"DCR_IDDCF","DCF_ID"}})
	
	oModel:AddGrid("D12GRID","DCRREL",oStruD12)
	oModel:GetModel("D12GRID"):SetDescription( STR0032 ) // "Movimentos WMS"
	oModel:SetRelation("D12GRID", {{"D12_FILIAL","xFilial('D12')"},{"D12_IDDCF","DCR_IDORI"}})
	
	buscarSX3("DCF_CARGA",,aColsSX3)
	oStruDCR:AddField( aColsSX3[1],aColsSX3[1],"DCR_VCARGA","C",aColsSX3[3],aColsSX3[4],Nil,Nil,Nil,Nil,{|| Posicione("DCF",9,xFilial("DCF")+DCR->DCR_IDDCF,"DCF_CARGA") } ,Nil,.F.,.T. )
	buscarSX3("DCF_DOCTO",,aColsSX3)
	oStruDCR:AddField( aColsSX3[1],aColsSX3[1],"DCR_VDOCTO","C",aColsSX3[3],aColsSX3[4],Nil,Nil,Nil,Nil,{|| Posicione("DCF",9,xFilial("DCF")+DCR->DCR_IDDCF,"DCF_DOCTO") } ,Nil,.F.,.T. )
	buscarSX3("DCF_SERIE",,aColsSX3)
	oStruDCR:AddField( aColsSX3[1],aColsSX3[1],"DCR_VSERIE","C",aColsSX3[3],aColsSX3[4],Nil,Nil,Nil,Nil,{|| Posicione("DCF",9,xFilial("DCF")+DCR->DCR_IDDCF,"DCF_SERIE") } ,Nil,.F.,.T. )
	buscarSX3("DCF_CLIFOR",,aColsSX3)
	oStruDCR:AddField( aColsSX3[1],aColsSX3[1],"DCR_VCLIFO","C",aColsSX3[3],aColsSX3[4],Nil,Nil,Nil,Nil,{|| Posicione("DCF",9,xFilial("DCF")+DCR->DCR_IDDCF,"DCF_CLIFOR") },Nil,.F.,.T. )
	buscarSX3("DCF_LOJA",,aColsSX3)
	oStruDCR:AddField( aColsSX3[1],aColsSX3[1],"DCR_VLOJA" ,"C",aColsSX3[3],aColsSX3[4],Nil,Nil,Nil,Nil,{|| Posicione("DCF",9,xFilial("DCF")+DCR->DCR_IDDCF,"DCF_LOJA") }  ,Nil,.F.,.T. )
	
	oModel:AddGrid("DCRGRID","D12GRID",oStruDCR)
	oModel:GetModel("DCRGRID"):SetDescription( STR0032 ) // "Movimentos WMS"
	oModel:SetRelation("DCRGRID", {{"DCR_FILIAL","xFilial('DCR')"},{"DCR_IDMOV","D12_IDMOV"},{"DCR_IDOPER","D12_IDOPER"},{"DCR_IDORI","D12_IDDCF"}})
Return oModel

Static Function ViewDef()
Local oStruDCF := FWFormStruct( 2, "DCF" )
Local oStruDCR := FwFormStruct( 2, "DCR" )
Local oStruD12 := FWFormStruct( 2, "D12" )
Local oModel   := FWLoadModel( "WMSA150" )
Local oView    := FWFormView():New()
Local aColsSx3 := {}

	buscarSX3("DCF_CARGA",,aColsSX3)
	oStruDCR:AddField("DCR_VCARGA","01",aColsSX3[1],aColsSX3[1],Nil,"C",aColsSX3[2],Nil,"",.F.,Nil,Nil,Nil,Nil,Nil,.T.,Nil)
	buscarSX3("DCF_DOCTO",,aColsSX3)
	oStruDCR:AddField("DCR_VDOCTO","02",aColsSX3[1],aColsSX3[1],Nil,"C",aColsSX3[2],Nil,"",.F.,Nil,Nil,Nil,Nil,Nil,.T.,Nil)
	buscarSX3("DCF_SERIE",,aColsSX3)
	oStruDCR:AddField("DCR_VSERIE","03",aColsSX3[1],aColsSX3[1],Nil,"C",aColsSX3[2],Nil,"",.F.,Nil,Nil,Nil,Nil,Nil,.T.,Nil)
	buscarSX3("DCF_CLIFOR",,aColsSX3)
	oStruDCR:AddField("DCR_VCLIFO","04",aColsSX3[1],aColsSX3[1],Nil,"C",aColsSX3[2],Nil,"",.F.,Nil,Nil,Nil,Nil,Nil,.T.,Nil)
	buscarSX3("DCF_LOJA",,aColsSX3)
	oStruDCR:AddField("DCR_VLOJA" ,"05",aColsSX3[1],aColsSX3[1],Nil,"C",aColsSX3[2],Nil,"",.F.,Nil,Nil,Nil,Nil,Nil,.T.,Nil)
	
	oStruDCR:SetProperty("DCR_IDORI"  ,MVC_VIEW_ORDEM,"06")
	oStruDCR:SetProperty("DCR_IDDCF"  ,MVC_VIEW_ORDEM,"07")
	oStruDCR:SetProperty("DCR_IDMOV"  ,MVC_VIEW_ORDEM,"08")
	oStruDCR:SetProperty("DCR_IDOPER" ,MVC_VIEW_ORDEM,"09")
	oStruDCR:SetProperty("DCR_QUANT"  ,MVC_VIEW_ORDEM,"10")
	oStruDCR:SetProperty("DCR_QTSEUM" ,MVC_VIEW_ORDEM,"11")
	oStruDCR:SetProperty("DCR_SEQUEN" ,MVC_VIEW_ORDEM,"12")
	
	oView:SetModel( oModel )
	
	oView:CreateHorizontalBox("UP"  , 60,/*cIDOwner*/,/*lFixPixel*/,/*cIDFolder*/,/*cIDSheet*/ )
	oView:CreateHorizontalBox("DOWN", 40,/*cIDOwner*/,/*lFixPixel*/,/*cIDFolder*/,/*cIDSheet*/ )
	
	oView:CreateVerticalBox("LEFT",49.75,"DOWN")
	oView:CreateVerticalBox("MID",0.5,"DOWN")
	oView:CreateVerticalBox("RIGHT",49.75,"DOWN")
	
	oView:AddField("DCFVIEW", oStruDCF, "DCFMASTER")
	oView:SetOwnerView("DCFVIEW", "UP")
	
	oView:AddGrid("D12VIEW", oStruD12, "D12GRID")
	oView:EnableTitleView("D12VIEW", "Movimentos WMS")
	oView:SetOwnerView("D12VIEW", "LEFT")
	
	oView:AddGrid("DCRVIEW", oStruDCR, "DCRGRID")
	oView:EnableTitleView("DCRVIEW", STR0033) //"Detalhes do Movimento"
	oView:SetOwnerView("DCRVIEW", "RIGHT")
Return oView
/*/-----------------------------------------------------------------------------
 Valida a marcação do registro
-----------------------------------------------------------------------------/*/
Static Function ValidMark()
Local lRet := .F.
	If mv_par03 == 1 .Or. mv_par03 == 2 .Or. mv_par03 == 4 // Verde - Apto a Executar
		// Status do Servico
		//--------------------------------
		// 1 = Nao Executado  - Verde
		// 2 = Interrompido   - Verde
		// 3 = Executado      - Vermelho
		// 4 = Em Conferencia - Azul
		If !(DCF->DCF_STSERV=='3').And.!(DCF->DCF_STSERV=='4')  // Se for Interrompido ou Nao Executado
			lRet := .T.
		EndIf
	ElseIf mv_par03 == 2 .Or. mv_par03 == 3 .Or. mv_par03 == 5 // Verde - Apto a Estornar
		// Status do Servico
		//--------------------------------
		// 1 = Nao Executado  - Vermelho
		// 2 = Interrompido   - Verde
		// 3 = Executado      - Verde
		// 4 = Em Conferencia - Azul
		If (DCF->DCF_STSERV == '2' .Or. DCF->DCF_STSERV == '3') // Se for Interrompido ou Executado
			lRet := .T.
		EndIf
	EndIf
Return lRet
/*/-----------------------------------------------------------------------------
 Rotina após a marcação do registro
-----------------------------------------------------------------------------/*/
Static Function AfterMark(lMarkAll,lMarkRec)
Static lDLA150Pe  := ExistBlock('DLGA150M')
Static lDla150Mk  := ExistBlock('DLA150MK')
Local aAreaAnt    := GetArea()
Local lRet        := .T.
	If lDla150Mk
		lRet := ExecBlock('DLA150MK',.F.,.F.,oBrowse:cMark)
	EndIf
	If lRet
		If lMarkAll
			Reclock('DCF',.F.)
			DCF->DCF_OK := Iif(lMarkRec,oBrowse:cMark,Space(TamSx3("DCF_OK")[1]))
			MsUnlock()
			Iif(!Empty(DCF->DCF_OK), nContDCF++, nContDCF--)
		Else
			Iif(oBrowse:IsMark(), nContDCF++, nContDCF--)
			MarcaSimil(oBrowse:IsMark(),oBrowse:cMark,Space(TamSx3("DCF_OK")[1])) // Marca ou Desmarca todos os servicos de uma mesma Carga/Documento ou documento 
		EndIf
		
	EndIf
	If lDLA150Pe
		ExecBlock("DLGA150M",.F.,.F.,oBrowse:cMark)
	EndIf
	RestArea(aAreaAnt)
Return lRet
/*/-----------------------------------------------------------------------------
 Marca ou desmarca todos os servicos da mesma Carga/Documento
 Impede que estes servicos sejam executados separadamente
-----------------------------------------------------------------------------/*/
Static Function MarcaSimil(cMarca)
Local aAreaDCF  := DCF->(GetArea())
Local cAliasDCF := ""
Local cChave    := ""
Local cCompar   := ""
Local nRecnoDCF := 0

	// Define a chave de pesquisa para encontrar as ordens de serviço similares
	If DCF->DCF_ORIGEM == "DCF" .And. DCF->DCF_STSERV $ "1|2" .And. !Empty(DCF->DCF_DOCPEN)
		cChave := "xFilial('DCF')+DCF->DCF_SERVIC+DCF->DCF_DOCPEN"
	ElseIf WmsCarga(DCF->DCF_CARGA)
		cChave := "xFilial('DCF')+DCF->DCF_SERVIC+DCF->DCF_CARGA"
	Else
		If DCF->DCF_ORIGEM != "SC9"
			cChave := "xFilial('DCF')+DCF->DCF_SERVIC+DCF->DCF_DOCTO+DCF->DCF_SERIE+DCF->DCF_CLIFOR+DCF->DCF_LOJA"
		Else
			cChave := "xFilial('DCF')+DCF->DCF_SERVIC+DCF->DCF_DOCTO+DCF->DCF_CLIFOR+DCF->DCF_LOJA"
		EndIf
	EndIf

	// Define a string de comparação com base na DCF posicionada
	cCompar := &cChave

	// Busca alias do próprio browse, que neste caso é a DCF
	cAliasDCF := oBrowse:Alias()
	nRecnoDCF := (cAliasDCF)->(Recno())
	
	// Ao executar o comando DbGoTop(), o sistema re-executa todos os filtros e, desta forma,
	// a regra de marcação será executada apenas para os registros que o usuário vê em tela
	(cAliasDCF)->(DbGoTop())
	
	While (cAliasDCF)->(!Eof())
		// Marca apenas se for um registro similar
		If &cChave == cCompar .And. nRecnoDCF != (cAliasDCF)->(Recno())
			AfterMark(.T.,!Empty(cMarca))
		EndIf
		(cAliasDCF)->(DbSkip())
	EndDo

	RestArea(aAreaDCF)
	oBrowse:Refresh()
Return Nil
/*/-----------------------------------------------------------------------------
 Marca todos os registros da seleção
-----------------------------------------------------------------------------/*/
Static Function AllMark()
Local aAreaDCF  := DCF->(GetArea())
Local cAliasDCF := ""

	lMarkAll := !lMarkAll
	If lMarkAll
		nContDCF := 0
	EndIf
	// Busca alias do próprio browse, que neste caso é a DCF
	cAliasDCF := oBrowse:Alias()
	// Ao executar o comando DbGoTop(), o sistema re-executa todos os filtros e, desta forma,
	// a regra de marcação será executada apenas para os registros que o usuário vê em tela
	(cAliasDCF)->(DbGoTop())
	While (cAliasDCF)->(!Eof())
		AfterMark(.T.,lMarkAll)
		(cAliasDCF)->(DbSkip())
	EndDo
	If !lMarkAll
		nContDCF := 0
	EndIf

RestArea(aAreaDCF)
oBrowse:Refresh()
Return Nil

/*---------------------------------------------------------------------------
---MontaQuery
---Retorna expressao do filtro
---Alex Egydio 13/06/2006
---------------------------------------------------------------------------*/
Static Function MontaQuery()
Local cQuery := ''
Local nStServ:= mv_par03
	cQuery  := "DCF_FILIAL = '"+xFilial('DCF')+"' And "
	cQuery  += "DCF_SERVIC >= '"+mv_par01+"' And "
	cQuery  += "DCF_SERVIC <= '"+mv_par02+"' And "
	cQuery  += "DCF_DOCTO  >= '"+mv_par04+"' And "
	cQuery  += "DCF_DOCTO  <= '"+mv_par05+"' And "
	cQuery  += "DCF_DATA   >='"+DtoS(mv_par06)+"' And "
	cQuery  += "DCF_DATA   <='"+DtoS(mv_par07)+"' And "
	cQuery  += "DCF_CODPRO >= '"+mv_par08+"' And "
	cQuery  += "DCF_CODPRO <= '"+mv_par09+"' And "
	cQuery  += "DCF_CLIFOR >= '"+mv_par10+"' And "
	cQuery  += "DCF_CLIFOR <= '"+mv_par11+"' And "
	cQuery  += "DCF_LOJA   >= '"+mv_par12+"' And "
	cQuery  += "DCF_LOJA   <= '"+mv_par13+"' And "
	cQuery  += "DCF_CARGA  >= '"+mv_par15+"' And "
	cQuery  += "DCF_CARGA  <= '"+mv_par16+"' And "
	cQuery  += "DCF_CODREC >= '"+mv_par20+"' And "
	cQuery  += "DCF_CODREC <= '"+mv_par21+"' And "
	// Tipo de Servico 1- Entradas
	//                 2- Saidas
	//                 3- Cargas Unitizadas
	//                 4- Internos
	//                 5- Todos
	If mv_par14 == 1     // Entradas
		cQuery  += "DCF_ORIGEM IN ('SD1','SD2','SDA','SCM') And "
	ElseIf mv_par14 == 2 // Saidas
		cQuery  += "DCF_ORIGEM IN ('SC9','SCN','SD4') And "
	ElseIf mv_par14 == 3 // Cargas Unitizadas
		cQuery  += "DCF_ORIGEM = 'DBN' And "
	ElseIf mv_par14 == 4 // Internos
		cQuery  += "DCF_ORIGEM IN ('DCF','DH1','D0A') And "
	EndIf
	// Status do Servico 1- Nao Executados
	//                   2- Interrompidos
	//                   3- Ja Executados
	//                   4- Aptos a Execucao (Nao Executados e Iterrompidos)
	//                   5- Aptos ao Estorno (Ja Executados e Interrompidos)
	If nStServ == 1      // Mostra Somente Servicos ainda Nao Executados
		cQuery += "DCF_STSERV IN ('1','4')"
	ElseIf  nStServ == 2 // Mostra Somente Servicos Interrompidos
		cQuery += "DCF_STSERV = '2'"
	ElseIf  nStServ == 3 // Mostra somente Servicos Ja Executados
		cQuery += "DCF_STSERV = '3'"
	ElseIf  nStServ == 4 // Mostra somente Servicos Aptos a Execucao (Nao Executados e Iterrompidos)
		cQuery += "DCF_STSERV IN ('1','2')"
	Else // Mostra somente Servicos Aptos ao Estorno (Ja Executados e Interrompidos)
		cQuery += "DCF_STSERV IN ('3','2')"
		cQuery += "AND NOT EXISTS (SELECT 1" 
		cQuery +=                  " FROM "+RetSqlName('SC9')+" SC9" 
		cQuery +=                 " WHERE SC9.C9_FILIAL = '"+xFilial('SC9')+"'"
		cQuery +=                   " AND SC9.C9_IDDCF = DCF_ID"
		cQuery +=                   " AND SC9.C9_NFISCAL <> ' '"
		cQuery +=                   " AND SC9.D_E_L_E_T_ = ' ')"
	EndIf
	// Ponto de Entrada DL150FIL para a alteracao do Filtro executado pelo programa
	If ExistBlock('DL150FIL')
		If ValType(cQueryPE:=ExecBlock('DL150FIL',.F.,.F.,{cQuery,.T.})) == 'C'
			cQuery := cQueryPE
		EndIf
	EndIf
Return(cQuery)
/*---------------------------------------------------------------------------
---UpdSelecao
---Permite Selecionar Novamente o Intervalo
---Fernando Joly Siquini 24/04/2002
---------------------------------------------------------------------------*/
Static Function UpdSelecao()
Local lRet       := .T.	
	// Variaveis utilizadas como parametros p/filtrar as ordens de servico
	//--------------------------------------------------------------------------------------
	// MV_PAR01 - Servico           De?
	// MV_PAR02                     Ate?
	// MV_PAR03 - Status do Servico 1- Nao Executados
	//                              2- Interrompidos
	//                              3- Ja Executados
	//                              4- Aptos a Execucao (Nao Executados e Iterrompidos)
	//                              5- Aptos ao Estorno (Ja Executados e Interrompidos)
	//                              6- Todos
	// MV_PAR04 - Documento         De?
	// MV_PAR05                     Ate?
	// MV_PAR06 - Data              De?
	// MV_PAR07                     Ate?
	// MV_PAR08 - Produto           De?
	// MV_PAR09                     Ate?
	// MV_PAR10 - Cliente/Forn      De?
	// MV_PAR11                     Ate?
	// MV_PAR12 - Loja              De?
	// MV_PAR13                     Ate?
	// MV_PAR14 - Tipo de Servico   1- Entradas
	//                              2- Saidas
	//                              3- Cargas
	//                              4- Ordem de Servico
	//                              5- Todos
	// MV_PAR15 - Carga             De?
	// MV_PAR16                     Ate?
	// MV_PAR17 - Refresh Autom.Tela  Refresh 1o Reg
	//                                Refresh Ult.Reg
	//                                Sem Refresh
	// MV_PAR18 - Habilita Estorno    Sim/Nao
	// MV_PAR19 - Estorna Serv.Autom. Sim/Nao
	// MV_PAR20 - Docto.Conferencia Recebto.De? 
	// MV_PAR21 - Docto.Conferencia Recebto.Ate? 
	lRet := Pergunte('DLA150', .T.)
	If lRet
		// Antes de selecionar novos registros, eh obrigatoria a chamada da funcao AllMark para desmarcar todos os
		// registros selecionados anteriormente. Isto evita que fiquem marcas repetidas gravadas no campo DCF_OK
		If nContDCF > 0
			lMarkAll := .T. //Para forçar desmarcar
			AllMark()
		EndIf
		oBrowse:oBrowse:oTimer:lActive := (mv_par17 < 3)
		// Selecionar servicos conforme a parametrizacao do usuario.
		oBrowse:SetFilterDefault("@"+MontaQuery())
		oBrowse:Refresh()
	EndIf
Return lRet
/*---------------------------------------------------------------------------
---UpdateServ
---Execucao de Servicos
---Alex Egydio 26/12/2000
---nOpcx, Numerico, (Operação)
---------------------------------------------------------------------------*/
Static Function UpdateServ(nOpcx)
Local lRetPE := .T.
	// Ponto de Entrada DL150AEX - Antes Execucao/Estorno O.S.WMS.
	If ExistBlock( "DL150BEX" )
		lRetPE := ExecBlock( "DL150BEX", .F., .F., {nOpcx} )
		If ValType(lRetPE) == 'L' .And. !lRetPE
			Return Nil
		EndIf 
	EndIf	
	If nOpcx == 1 // Executa
		// Selecionou o.s.wms aptas a estornar e tentou executar
		If mv_par03 == 5 .OR. mv_par03 == 3
			WmsMessage(STR0011,WMSA15001,4,,{STR0012}) // Para executar o serviço você deve habilitar esta opção através das perguntas desta rotina. // Ok
		Else
			Processa({|lEnd| ExecuteSrv(@lEnd)},cCadastro,OemToAnsi(STR0013),.T.)   //'Executando Servicos...'
		EndIf
	Else // Estorna
		If mv_par18 == 2 .OR. mv_par03 == 1 .OR. mv_par03 == 4
			WmsMessage(STR0014,WMSA15002,4,,{STR0012} ) // Para executar o estorno você deve habilitar esta opção através das perguntas desta rotina. // Ok
		Else
			Processa({|lEnd| ReverseSrv(@lEnd)},cCadastro,OemToAnsi(STR0015),.T.) // Estornando Servicos...
		EndIf
	EndIf	
	// Ponto de Entrada DL150AEX - Apos Execucao/Estorno O.S.WMS.
	If ExistBlock( "DL150AEX" )
		ExecBlock( "DL150AEX", .F., .F., {nOpcx} )
	EndIf
	
	RefreshBrw()
Return Nil

Static Function RefreshBrw()
Local nPos := oBrowse:At()
	Pergunte('DLA150', .F.)
	oBrowse:SetFilterDefault("@"+MontaQuery())
	If MV_PAR17 == 1
		oBrowse:Refresh(.T.)
	ElseIf MV_PAR17 == 2
		oBrowse:Refresh(.F.)
		oBrowse:GoBottom()
	Else
		oBrowse:Refresh(.F.)
		oBrowse:GoTo(nPos,.F.)
	EndIf
Return .T.

Static Function ExecuteSrv(lEnd)
Local aAreaDCF   := DCF->(GetArea())
Local cAliasDCF  := GetNextAlias()
Local cQuery     := ''
Local nStServ    := mv_par03
Local cSrvVazio  := PadR("", TamSx3("DCF_SERVIC")[1])
Local cMensagem  := ''
Local lRadioF    := (SuperGetMV('MV_RADIOF', .F., 'N')=='S') // Como Default o parametro MV_RADIOF e verificado
Local oRegraConv := WMSBCCRegraConvocacao():New()
Local oOrdServ   := WMSDTCOrdemServicoExecute():New() 
Local aOrdServ   := {}
Local nI         := 0

	// Verificar data do ultimo fechamento em SX6.
	If MVUlmes() >= dDataBase
		WmsMessage(STR0020,WMSA15005,,,,STR0021) // Não pode ser digitado movimento com data anterior a última data de fechamento (virada de saldos). // Utilizar data posterior ao último fechamento de estoque (MV_ULMES) / posterior à data do bloqueio de movimentos (MV_DBLQMOV).
		Return Nil
	EndIf
	// Status do Servico 1- Nao Executados
	//                   2- Interrompidos
	//                   3- Ja Executados
	//                   4- Aptos a Execucao (Nao Executados e Iterrompidos)
	//                   5- Aptos ao Estorno (Ja Executados e Interrompidos)
	
	cQuery := "SELECT R_E_C_N_O_ RECNODCF"
	cQuery += "  FROM "+RetSqlName('DCF')
	cQuery += " WHERE DCF_FILIAL = '"+xFilial("DCF")+"'"
	If mv_par01 == mv_par02
		cQuery += " AND DCF_SERVIC = '"+mv_par01+"'"
	Else
		cQuery += " AND DCF_SERVIC BETWEEN '"+mv_par01+"' AND '"+mv_par02+"'"
	EndIf
	If Empty(mv_par01) .Or. Empty(mv_par02)
		cQuery += " AND DCF_SERVIC <> '"+cSrvVazio+"'"
	EndIf
	If nStServ == 1         // Executa Somente Servicos ainda Nao Executados
		cQuery += " AND DCF_STSERV IN (' ','1')"
	ElseIf nStServ == 2     // Executa Somente Servicos Interrompidos
		cQuery += " AND DCF_STSERV = '2'"
	ElseIf nStServ == 4     // Executa Somente Servicos Aptos a Execucao (Nao Executados e Iterrompidos)
		cQuery += " AND DCF_STSERV IN ('1','2')"
	EndIf
	cQuery +=   " AND DCF_OK = '"+oBrowse:cMark+"'"
	cQuery +=   " AND D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasDCF,.F.,.T.)
	// Devido processo de execução efetuar o disarmtransaction ha situações que o cache é limpo 
	// e perde-se o cAliasDCF por isso é gerado um
	// vetor de dados para controle
	(cAliasDCF)->(dbEval({|| aAdd( aOrdServ,(cAliasDCF)->RECNODCF)}))
	(cAliasDCF)->(dbCloseArea())
	ProcRegua(nContDCF)	
	If Len(aOrdServ) > 0 .And. !lEnd
		If oOrdServ:ChecaPrior()
			oOrdServ:SetArrLib(oRegraConv:GetArrLib())
			For nI := 1 To Len(aOrdServ)
				oOrdServ:GoToDCF(aOrdServ[nI])
				
				If (oOrdServ:GetStServ() $ "1|2") .And. !oOrdServ:ChkOrdAglu()
					IncProc(oOrdServ:GetServico()+" - "+If(Empty(oOrdServ:GetCarga()),Trim(oOrdServ:GetDocto())+"/"+Trim(oOrdServ:GetSerie()),Trim(oOrdServ:GetCarga()))+"/"+Trim(oOrdServ:oProdLote:GetProduto()))
					If oOrdServ:ExecuteDCF()
						// Usado na regra de sequencia para verificar itens processados anteriormente.
						If aScan(oRegraConv:GetArrWMs(),{|x| x[1]+x[2]+x[3]+x[4]+x[5]+x[6]==oOrdServ:oProdLote:GetArmazem()+oOrdServ:GetServico()+oOrdServ:GetCarga()+oOrdServ:GetDocto()+oOrdServ:GetCliFor()+oOrdServ:GetLoja()}) == 0
							aAdd(oRegraConv:GetArrWMs(),{oOrdServ:oProdLote:GetArmazem(),oOrdServ:GetServico(),oOrdServ:GetCarga(),oOrdServ:GetDocto(),oOrdServ:GetCliFor(),oOrdServ:GetLoja()})
						EndIf					
					EndIf
				EndIf
			Next
			// Verifica as movimentações liberadas para verificar se há reabastecimentos gerados
			oOrdServ:ChkOrdReab()
			// O wms devera avaliar as regras para convocacao do servico e disponibilizar os
			// registros do D12 para convocacao
			oRegraConv:LawExecute()
		EndIf
		// Exibe as mensages de erro na ordem de serviço
		// Aviso
		oOrdServ:ShowWarnig()
		//-- Exibe as mensagens de reabastecimento 
		If SuperGetMV('MV_WMSEMRE',.F.,.T.) .And. !Empty(oOrdServ:aWmsReab)
			TmsMsgErr(oOrdServ:aWmsReab, STR0028) // Reabastecimentos pendentes:
		EndIf
		If Len(oOrdServ:GetLogSld()) > 0 .And. (oOrdServ:HasLogSld() .Or. SuperGetMV('MV_WMSRLSA',.F.,.F.))
			// Se a impressão é forçada, não mostra a mensagem de OS não atendida
			If !SuperGetMV('MV_WMSRLSA',.F.,.F.)
				cMensagem := STR0016+CHR(13)+CHR(10) // Existem ordens de serviço de apanhe que não foram totalmente atendidas.
			EndIf
			cMensagem += STR0017 // Deseja imprimir o relatório de busca de saldo para o apanhe?
			If WmsQuestion(cMensagem,WMSA15003)
				WMSR111(oOrdServ:GetLogSld())
			EndIf
		EndIf
		
		If Len(oOrdServ:GetLogEnd()) > 0 .And. (oOrdServ:HasLogEnd() .Or. SuperGetMV('MV_WMSRLEN',.F.,.F.))
			// Se a impressão é forçada, não mostra a mensagem de OS não atendida
			If !SuperGetMV('MV_WMSRLEN',.F.,.F.)
				cMensagem := STR0018+CHR(13)+CHR(10) // Existem ordens de serviço de endereçamento que não foram totalmente atendidas.
			EndIf
			cMensagem += STR0019 // Deseja imprimir o relatório de busca de endereços para a armazenagem?
			If WmsQuestion(cMensagem,WMSA15004)
				WMSR121(oOrdServ:GetLogEnd())
			EndIf
		EndIf
	EndIf
	RestArea(aAreaDCF)
Return lEnd

Static Function ReverseSrv(lEnd)
Local aAreaDCF   := DCF->(GetArea())
Local cAliasDCF  := GetNextAlias()
Local cQuery     := ""
Local nStServ    := mv_par03
Local cSrvVazio  := PadR("", TamSx3("DCF_SERVIC")[1])
Local oOrdServ   := WMSDTCOrdemServicoReverse():New()
Local oOrdserDel := Nil
Local oOrdSerExe := Nil
Local oRegraConv := WMSBCCRegraConvocacao():New()
Local aOrdServ   := {}
Local nX         := 0
Local nI         := 0
	// Verifica se opção do filtro permite operação
	// Verificar data do ultimo fechamento em SX6
	If MVUlmes() >= dDataBase
		WmsMessage(STR0020,WMSA15006,,,,STR0021) // Não pode ser digitado movimento com data anterior a última data de fechamento (virada de saldos). // Utilizar data posterior ao último fechamento de estoque (MV_ULMES) / posterior à data do bloqueio de movimentos (MV_DBLQMOV).
		lEnd := .T.
	EndIf
	
	If !lEnd
		cQuery := "SELECT R_E_C_N_O_ RECNODCF"
		cQuery +=  " FROM "+RetSqlName('DCF')
		cQuery += " WHERE DCF_FILIAL = '"+xFilial("DCF")+"'"
		If mv_par01 == mv_par02
			cQuery += " AND DCF_SERVIC = '"+mv_par01+"'"
		Else
			cQuery += " AND DCF_SERVIC BETWEEN '"+mv_par01+"' AND '"+mv_par02+"'"
		EndIf
		If Empty(mv_par01) .Or. Empty(mv_par02)
			cQuery += " AND DCF_SERVIC <> '"+cSrvVazio+"'"
		EndIf
		If nStServ == 2 // Estorna Somente Servicos Executados
			cQuery += " AND DCF_STSERV = '2'"
		ElseIf nStServ == 3 // Estorna Somente Servicos Interrompidos
			cQuery += " AND DCF_STSERV = '3'"
		ElseIf nStServ == 5 // Estorna Somente Servicos Aptos ao Estorno (Executados e Iterrompidos)
			cQuery += " AND DCF_STSERV IN ('2','3')"
		EndIf
		cQuery += " AND DCF_OK = '"+oBrowse:cMark+"'"
		cQuery += " AND D_E_L_E_T_ = ' '"
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasDCF,.F.,.T.)
		// Devido processo de execução efetuar o disarmtransaction ha situações que o cache é limpo 
		// e perde-se o cAliasDCF por isso é gerado um
		// vetor de dados para controle
		(cAliasDCF)->(dbEval({|| AAdd(aOrdServ,(cAliasDCF)->RECNODCF)}))
		(cAliasDCF)->(dbCloseArea())
		ProcRegua(nContDCF)
		For nI := 1 To Len(aOrdServ)
			Begin Transaction
				oOrdServ:GoToDCF(aOrdServ[nI])

				IncProc(oOrdServ:GetServico()+" - "+If(Empty(oOrdServ:GetCarga()),oOrdServ:GetDocto()+"/"+oOrdServ:GetSerie(),oOrdServ:GetCarga())+"/"+oOrdServ:oProdLote:GetProduto())
				// Verifica se ordem de serviço pode ser estornada
				oOrdServ:SetEstSerA(mv_par19 == 1) // Indica se as O.S originadas da O.S estorna devem ser estornadas automaticamente
				If oOrdServ:CanReverse()
					If !oOrdServ:ReverseDCF()
						DisarmTransaction()
					EndIf
				EndIf
			End Transaction
			MsUnLockAll()
		Next
		If !lEnd
			// Verifica se há ordens de serviço  de reabastecimento originados
			// das ordem de serviço estornadas para efetuar o estorno.
			If Len(oOrdServ:aOrdReab) > 0
				oOrdSerDel := WMSDTCOrdemServicoDelete():New()
				For nX := 1 To Len(oOrdServ:aOrdReab)
					oOrdSerDel:SetIdDCF(oOrdServ:aOrdReab[nX])
					If oOrdSerDel:LoadData()
						// Somente os serviços que não forem transferencia de devolução
						// Se for reabastecimento com origem preenchida, é executado
						// automático independente da configuração do serviço utilizado.
						oOrdSerDel:oServico:SetTpExec("2")
						If oOrdSerDel:CanDelete()
							oOrdSerDel:DeleteDCF()
						Else
							oOrdSerDel:SetIdOrig("")
							oOrdSerDel:UpdateDCF()
							aAdd(oOrdServ:aWmsAviso, WmsFmtMsg(STR0034,{{"[VAR01]",oOrdSerDel:GetDocto()+Iif(!Empty(oOrdSerDel:GetSerie()),"/"+AllTrim(oOrdSerDel:GetSerie()),'')},{"[VAR02]",oOrdSerDel:oProdLote:GetProduto()}}) + CLRF +oOrdSerDel:GetErro()) // SIGAWMS - OS [VAR01] - Produto: [VAR02]
						EndIf
					EndIf
				Next nX
			EndIf
			// Verifica as Ordens de servico geradas para execução automatica
			If Len(oOrdServ:aLibDCF) > 0
				oOrdSerExe := WMSDTCOrdemServicoExecute():New()
				For nX := 1 To Len(oOrdServ:aLibDCF)
					oOrdSerExe:SetIdDCF(oOrdServ:aLibDCF[nX])
					If oOrdSerExe:LoadData()
						oOrdSerExe:SetArrLib(oRegraConv:GetArrLib())
						oOrdSerExe:ExecuteDCF()
					EndIf
				Next nX
			EndIf
			If !Empty(oRegraConv:GetArrLib())
				oRegraConv:LawExecute()
			EndIf
			// Aviso
			oOrdServ:ShowWarnig()
		EndIf
		
	EndIf
	RestArea(aAreaDCF)
Return lEnd
//-----------------------------------
/*{Protheus.doc}
Altera o Serviço das Ordens de Serviço selecionadas

@author Tiago Filipe da Silva
@version P11
@Since   05/02/14
@obs
*/
//-----------------------------------
Static Function UpdServico()
Local lRet       := .T.
Local aAreaDCF   := DCF->(GetArea())
Local cAliasDCF  := GetNextAlias()
Local nStServ    := mv_par03
Local cSrvVazio  := PadR("", TamSx3("DCF_SERVIC")[1])
Local cTipoServ  := ""
Local cTipoServ2 := ""
Local cCodServ   := ""
Local cCodServ2  := ""
Local cServico   := PadR("", TamSx3("DCF_SERVIC")[1])
Local lOk        := .T.
Local lAchou     := .F.
Local oOrdServ   := WMSDTCOrdemServico():New() 
Local oServico   := WMSDTCServicoTarefa():New()
	If nStServ == 1 .Or. nStServ == 2 .Or. nStServ == 4
		cAliasDCF := GetNextAlias()
		cQuery := " SELECT DCF.DCF_ID,DCF.DCF_SERVIC, DCF.R_E_C_N_O_ RECNODCF FROM "+RetSqlName('DCF')+" DCF"
		cQuery += " WHERE DCF.DCF_FILIAL = '"+xFilial("DCF")+"'"
	
		If mv_par01 == mv_par02
			cQuery += " AND DCF.DCF_SERVIC = '"+mv_par01+"'"
		Else
			cQuery += " AND DCF.DCF_SERVIC BETWEEN '"+mv_par01+"' AND '"+mv_par02+"'"
		EndIf
	
		If Empty(mv_par01) .Or. Empty(mv_par02)
			cQuery += " AND DCF.DCF_SERVIC <> '"+cSrvVazio+"'"
		EndIf
	
		If nStServ == 1         // Executa Somente Servicos ainda Nao Executados
			cQuery += " AND DCF.DCF_STSERV IN (' ','1')"
		ElseIf nStServ == 2     // Executa Somente Servicos Interrompidos
			cQuery += " AND DCF.DCF_STSERV = '2'"
		ElseIf nStServ == 4     // Executa Somente Servicos Aptos a Execucao (Nao Executados e Iterrompidos)
			cQuery += " AND DCF.DCF_STSERV IN ('1','2')"
		EndIf
	
		cQuery += " AND DCF.DCF_OK = '"+oBrowse:cMark+"'"
		cQuery += " AND DCF.D_E_L_E_T_ = ' '"
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasDCF,.F.,.T.)	
		If (cAliasDCF)->(!Eof())
			oServico:SetServico((cAliasDCF)->DCF_SERVIC)
			oServico:LoadData()
			cCodServ  := oServico:GetServico()
			cTipoServ := oServico:GetTipo()
			// Obtem o primeiro servico para comparacao
			While (cAliasDCF)->(!Eof())
				// Verifica se o tipo de servico das ordens de servico selecionadas são
				oServico:SetServico((cAliasDCF)->DCF_SERVIC)
				oServico:LoadData()
				cCodServ2  := oServico:GetServico()
				cTipoServ2 := oServico:GetTipo()
				If cTipoServ <> cTipoServ2
					lOk := .F.
					Exit
				EndIf
				(cAliasDCF)->(DbSkip())
			EndDo
	
			If lOk
				lAchou := .F.
				While !lAchou
					If ConPad1(,,, 'DC5',,, .F.)
						cServico := DC5->DC5_SERVIC					
						If !Empty(cServico) .AND. ChkTipServ(cServico, cTipoServ)
							lAchou := .T.
						EndIf
					Else
						lAchou := .T.
						lOk    := .F.						
					EndIf
				EndDo 
				If lOk
					If WMSQuestion(STR0023,WMSA15008) // Todos os itens marcados serao alterados, deseja confimar?
						(cAliasDCF)->(dbGoTop())
						While (cAliasDCF)->(!Eof())
							DCF->( dbGoto((cAliasDCF)->RECNODCF) )
							oOrdServ:SetIdDCF(DCF->DCF_ID)
							oOrdServ:LoadData()
							If (oOrdServ:GetStServ() $ "1|2")
								If oOrdServ:GetServico() <> cServico
									oOrdServ:SetServico(cServico)
									oOrdServ:UpdateDCF()
									oOrdServ:UpdServic()
								EndIf
							EndIf
							(cAliasDCF)->( dbSkip())
						EndDo
					EndIf
				EndIf
			Else
				WmsMessage(STR0024,WMSA15009,1)// Há ordens de serviço marcadas com tipo de serviço diferente.
				lRet := .F.
			EndIf
		Else
			WmsMessage(STR0025,WMSA15010,1)// Nenhuma ordem de serviço foi selecionada.
		EndIf
		(cAliasDCF)->(dbCloseArea())
	Else
		WmsMessage(STR0026,WMSA15011,1)// Parâmetro 'Status do Serviço' não permite alteração.
		lRet := .F.
	EndIf
	RestArea(aAreaDCF)
	RefreshBrw()
Return lRet

Static Function ChkTipServ(cServico,cTipoServ)
Local lRet     := .T.
Local oServico := WMSDTCServicoTarefa():New()
	// Verifica se o tipo de serviço do servico informado é igual ao tipo de serviço das ordens de servico selecionadas
	oServico:SetServico(cServico)
	oServico:LoadData()
	If oServico:GetTipo() <> cTipoServ
		WmsMessage(STR0027,WMSA15012,1) // O tipo do serviço informado difere do tipo de serviço dos itens marcados.
		lRet := .F.
	EndIf
Return lRet