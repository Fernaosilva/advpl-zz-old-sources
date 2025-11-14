#INCLUDE "WMSA411.ch" 
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "DBINFO.CH"
#INCLUDE 'TOTVS.CH'

#DEFINE WMSA41101 "WMSA41101"
#DEFINE WMSA41102 "WMSA41102"
#DEFINE WMSA41103 "WMSA41103"
#DEFINE WMSA41104 "WMSA41104"
#DEFINE WMSA41105 "WMSA41105"
#DEFINE WMSA41106 "WMSA41106"
#DEFINE WMSA41107 "WMSA41107"
#DEFINE WMSA41108 "WMSA41108"
#DEFINE WMSA41109 "WMSA41109"
#DEFINE WMSA41110 "WMSA41110"
#DEFINE WMSA41111 "WMSA41111"
#DEFINE WMSA41112 "WMSA41112"
#DEFINE WMSA41113 "WMSA41113"
#DEFINE WMSA41114 "WMSA41114"
#DEFINE WMSA41115 "WMSA41115"
#DEFINE WMSA41116 "WMSA41116"
#DEFINE WMSA41117 "WMSA41117"
#DEFINE WMSA41118 "WMSA41118"
#DEFINE WMSA41119 "WMSA41119"
#DEFINE WMSA41120 "WMSA41120"
#DEFINE WMSA41121 "WMSA41121"
#DEFINE WMSA41122 "WMSA41122"
#DEFINE WMSA41123 "WMSA41123"
#DEFINE WMSA41124 "WMSA41124"
#DEFINE WMSA41125 "WMSA41125"
#DEFINE WMSA41126 "WMSA41126"
#DEFINE WMSA41127 "WMSA41127"
#DEFINE WMSA41128 "WMSA41128"
#DEFINE WMSA41129 "WMSA41129"
#DEFINE WMSA41130 "WMSA41130"
#DEFINE WMSA41131 "WMSA41131"
#DEFINE WMSA41132 "WMSA41132"
#DEFINE WMSA41133 "WMSA41133"
#DEFINE WMSA41134 "WMSA41134"
#DEFINE WMSA41135 "WMSA41135"
#DEFINE WMSA41136 "WMSA41136"

//----------------------------------------------------------
/*/{Protheus.doc} WMSA411
Monitor do processo de expedicao
@author  Evaldo Cevinscki Jr.
@version P12
@Since   06/08/12
@version 1.0
@obs  Monitor Expedicao - WMS
/*/
//----------------------------------------------------------
Function WMSA411()
Local aColsIni := {}
Local aSeek    := {}
Local aIndex   := {}

Private nTime  := SuperGetMV('MV_WMSREFS', .F., 10) // Tempo em Segundos para Refresh da tela (Default = 10 segundos)
Private oBrwSC9, oBrwD00, oBrwD02 , oBrwD04, oBrwDCU, oBrwDCV, oBrwNF
Private oRelD00, oRelD02, oRelDCU, oRelDCV, oRelD04
Private cCargaMon  := ""
Private cPedidoMon := ""
Private cIdDCFMon  := ""
Private cSituacao  := ""
Private aColsSX3   := {}
Private cResLeg    := ""
	//----------------------------------------------------------
	// Monta tabela temporaria Browse Inicial
	//----------------------------------------------------------
	If !pergunte('WMSA410',.T.)
		Return Nil
	EndIf

	// Colunas
	aColsIni := {{ buscarSX3('C9_CARGA',,  aColsSX3),"C9_CARGA",  'C',aColsSX3[3],aColsSX3[4],aColsSX3[2]},;
	             { buscarSX3('C9_PEDIDO',, aColsSX3),"C9_PEDIDO", 'C',aColsSX3[3],aColsSX3[4],aColsSX3[2]},;
	             { buscarSX3('C9_DATALIB',,aColsSX3),"C9_DATALIB",'D',aColsSX3[3],aColsSX3[4],aColsSX3[2]},;
	             { buscarSX3('C9_ENDPAD',, aColsSX3),"C9_ENDPAD", 'C',aColsSX3[3],aColsSX3[4],aColsSX3[2]}}
	//Montagem do Pesquisar
	oBrwSC9 := FWMBrowse():New()
	oBrwSC9:SetAlias('SC9')	
	oBrwSC9:SetFields(aColsIni)
	oBrwSC9:SetMenuDef("WMSA411")
	oBrwSC9:AddLegend("WMSA411ST() == '1'","BR_VERMELHO", STR0001) // Pendente
	oBrwSC9:AddLegend("cResLeg == '2'","BR_AZUL_CLARO",   STR0002) // Conferência em Andamento
	oBrwSC9:AddLegend("cResLeg == '3'","BR_AZUL",         STR0003) // Conferência Realizada
	oBrwSC9:AddLegend("cResLeg == '4'","BR_AMARELO",      STR0004) // Aguardando Transferência
	oBrwSC9:AddLegend("cResLeg == '5'","BR_LARANJA",      STR0005) // Transferência em Andamento
	oBrwSC9:AddLegend("cResLeg == '6'","BR_MARROM",       STR0006) // Transferência Realizada
	oBrwSC9:AddLegend("cResLeg == '7'","BR_PINK",         STR0007) // Embarque em Andamento
	oBrwSC9:AddLegend("cResLeg == '8'","BR_VIOLETA",      STR0008) // Embarque Realizado
	oBrwSC9:AddLegend("cResLeg == 'A'","BR_BRANCO",       STR0010) // Liberado p/ Faturamento
	oBrwSC9:AddLegend("cResLeg == '9'","BR_VERDE",        STR0009) // Faturamento Realizado
	oBrwSC9:AddLegend("cResLeg == 'C'","BR_CINZA",        STR0062) // Volume em Andamento
	oBrwSC9:AddLegend("cResLeg == 'D'","BR_PRETO",        STR0063) // Volume Realizado
	oBrwSC9:AddLegend("cResLeg == 'B'","PMSEDT4",         STR0057) // Pendente Liberação
	
	oBrwSC9:SetTimer({|| RefreshBrw()}, Iif(nTime <= 0, 3600, nTime) * 1000)
	oBrwSC9:SetParam({|| Selecionar() })
	oBrwSC9:SetProfileID('1')
	oBrwSC9:DisableDetails()
	oBrwSC9:SetFixedBrowse(.T.)
	oBrwSC9:SetDescription(STR0011) // Monitor Expedição
	oBrwSC9:ForceQuitButton()
	oBrwSC9:SetWalkThru(.F.)
	oBrwSC9:SetAmbiente(.F.)
	oBrwSC9:SetIniWindow({||oBrwSC9:oTimer:lActive := (MV_PAR08 < 4)})
	oBrwSC9:SetFilterDefault( "@"+MontFiltro())
	oBrwSC9:AddButton(STR0013,{||Selecionar()} ,,2,0) // Selecionar
	oBrwSC9:Activate()
Return Nil
//----------------------------------------------------------
/*/{Protheus.doc} WMSA411
MenuDef - Monitor do processo de expedicao
@author  Evaldo Cevinscki Jr.
@version P12
@Since   06/08/12
@version 1.0
@obs  Monitor Expedicao - WMS
/*/
//----------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}
	ADD OPTION aRotina TITLE STR0012 ACTION "StaticCall(WMSA411,Monitor)"    OPERATION 2 ACCESS 0 // Monitor
Return aRotina
//-------------------------------------------------------------------//
//-----------------------------Monitor-------------------------------//
//-------------------------------------------------------------------//
Static Function Monitor()
Local oSize,oDlg, oMaster, oFolder
Local oLayer,oPanelLeft,oPanelRight,oRel
Local aCoors := FWGetDialogSize(oMainWnd)
Local aFolders := {}
Local aButtons := {}
Local aPosSize := {}
Local aCampos  := {}
Local aEstDocs := {}
Local nTime    := SuperGetMV('MV_WMSREFS', .F., 10) // Tempo em Segundos para Refresh da tela de Execucao de Servicos (Default = 10 segundos)
Local nOpcA    := 0

	cCargaMon  := C9_CARGA
	cPedidoMon := C9_PEDIDO
	cIdDCFMon  := C9_IDDCF
	// Calcula as dimensoes dos objetos
	oSize := FwDefSize():New( .T. )  // Com enchoicebar
	// Cria Enchoice
	oSize:AddObject( "MASTER", 100, 60, .T., .F. ) //Adiciona enchoice
	oSize:AddObject( "DETAIL", 100, 60, .T., .T. ) //Adiciona enchoice
	// Dispara o calculo
	oSize:Process()
	// Desenha a dialog
	DEFINE MSDIALOG oDlg TITLE STR0011 FROM ; // Monitor Expedição"
	oSize:aWindSize[1],oSize:aWindSize[2] TO ;
	oSize:aWindSize[3],oSize:aWindSize[4] PIXEL
	// Cria as variáveis de memória usadas pela Enchoice
	// Monta a Enchoice
	aPosSize := {oSize:GetDimension("MASTER","LININI"),;
	             oSize:GetDimension("MASTER","COLINI"),;
	             oSize:GetDimension("MASTER","LINEND"),;
	             oSize:GetDimension("MASTER","COLEND")}

	aCampos := {"C9_FILIAL","C9_CARGA","C9_PEDIDO","C9_DATALIB","C9_ENDPAD"}
	oMaster := MsMGet():New("SC9",SC9->(Recno()),2,,,,aCampos,aPosSize,,3,,,,oDlg)

	aFolders := {STR0014,STR0015,STR0016,STR0017,"Notas Fiscais"} // Endereçamento // Conferência // Volumes // Operadores
	
	// Monta o Objeto Folder
	aPosSize := {oSize:GetDimension("DETAIL","LININI"),; // Pos.x
	             oSize:GetDimension("DETAIL","COLINI"),; // Pos.y
	             oSize:GetDimension("DETAIL","XSIZE"),;  // Size.x
	             oSize:GetDimension("DETAIL","YSIZE")}   // Size.y
	oFolder := TFolder():New(aPosSize[1],aPosSize[2],aFolders,aFolders,oDlg,,,,.T.,.T.,aPosSize[3],aPosSize[4])
	
	oLayer := FWLayer():New()
	oLayer:Init(oFolder:aDialogs[1],.F.,.T.)
	
	oLayer:AddCollumn("LEFT",50,.F.)
	oLayer:AddCollumn("RIGHT",50,.F.)

	oPanelLeft := oLayer:GetColPanel('LEFT')
	oPanelRight := oLayer:GetColPanel('RIGHT')

	// Monta browse do folder enderecamento
	oBrwD00 := FWMBrowse():New()
	oBrwD00:SetOwner(oFolder:aDialogs[1])
	oBrwD00:SetAlias('D00')
	oBrwD00:SetMenuDef('')
	oBrwD00:SetProfileID('2')
	oBrwD00:DisableDetails()
	oBrwD00:SetAmbiente(.F.)
	
	aEstDocs := {{ STR0018, "StaticCall(WMSA411,EstEndAll)" ,2,0},; // Estornar Endereçamento
	             { STR0019, "StaticCall(WMSA411,EstTranAll)",2,0},; // Estornar Transferência
	             { STR0020, "StaticCall(WMSA411,EstEmbAll)" ,2,0}}  // Estornar Embarque
	
	oBrwD00:SetDescription(STR0021) // Endereçamento
	oBrwD00:AddButton("Documento",aEstDocs,, 2, 0) // Estornar Documento
	oBrwD00:AddButton(STR0018,"StaticCall(WMSA411,EstEndPos)" ,,2,0) // Estorna Endereçamento
	oBrwD00:AddButton(STR0019,"StaticCall(WMSA411,EstTranPos)",,2,0) // Estorna Transferência
	oBrwD00:AddButton(STR0020,"StaticCall(WMSA411,EstEmbPos)" ,,2,0) // Estorna Embarque
	oBrwD00:AddLegend("D00_TIPEMB <> '1'", "BLUE",  STR0032) // Embarque posterior
	oBrwD00:AddLegend("D00_TIPEMB == '1'", "GREEN", STR0033) // Embarque direto
	oBrwD00:SetWalkThru(.F.)
	oBrwD00:SetFixedBrowse(.T.)
	
	// Monta browse do folder CONFERENCIA
	oBrwD02 := FWMBrowse():New()
	oBrwD02:SetOwner(oFolder:aDialogs[2])
	oBrwD02:SetAlias('D02')
	oBrwD02:SetMenuDef('')
	oBrwD02:SetProfileID('3')
	oBrwD02:DisableDetails()
	oBrwD02:SetAmbiente(.F.)
	oBrwD02:SetDescription(STR0015) // Conferência
	oBrwD02:AddLegend("D02_STATUS == '1'","RED"   ,STR0026) // Aguardando Conferência
	oBrwD02:AddLegend("D02_STATUS == '2'","YELLOW",STR0002) // Conferência em Andamento
	oBrwD02:AddLegend("D02_STATUS == '3'","GREEN" ,STR0027) // Conferido
	oBrwD02:SetWalkThru(.F.)
	oBrwD02:SetFixedBrowse(.T.)

	// Monta browse do folder Volumes
	oFWLayerDET := FWLayer():New()
	oFWLayerDET:Init(oFolder:aDialogs[3], .F., .T.)

	oFWLayerDET:addCollumn( 'UPVOL', 50, .F.)
	oPnlDCU := oFWLayerDET:getColPanel ('UPVOL')

	oBrwDCU := FWMBrowse():New()
	oBrwDCU:SetOwner(oPnlDCU)
	oBrwDCU:SetAlias('DCU')
	oBrwDCU:SetMenuDef('')
	oBrwDCU:SetProfileID('4')
	oBrwDCU:DisableDetails()
	oBrwDCU:SetDescription(STR0016) // Volumes
	oBrwDCU:SetAmbiente(.F.)
	oBrwDCU:SetFixedBrowse(.T.)

	// Monta browse com os itens do Volume
	oFWLayerDET:addCollumn( 'DOWNDCV', 50, .F.)
	oPnlDCV := oFWLayerDET:getColPanel ('DOWNDCV')

	oBrwDCV := FWMBrowse():New()
	oBrwDCV:SetAlias('DCV')
	oBrwDCV:SetOwner(oPnlDCV)
	oBrwDCV:SetMenuDef('')
	oBrwDCV:SetProfileID('5')
	oBrwDCV:DisableDetails()
	oBrwDCV:SetDescription(STR0028) // Itens Volume
	oBrwDCV:SetAmbiente(.F.)
	oBrwDCV:AddLegend("DCV->DCV_STATUS=='1'", "YELLOW", STR0058) // Nao Liberado
	oBrwDCV:AddLegend("DCV->DCV_STATUS=='2'", "BLUE"  , STR0059) // Liberado
	oBrwDCV:SetWalkThru(.F.)
	oBrwDCV:SetFixedBrowse(.T.)

	// Monta browse do folder Produtos/Operadores
	oBrwD04 := FWMBrowse():New()
	oBrwD04:SetAlias('D04')
	oBrwD04:SetOwner(oFolder:aDialogs[4])
	oBrwD04:SetMenuDef('')
	oBrwD04:SetProfileID('6')
	oBrwD04:DisableDetails()
	oBrwD04:SetDescription(STR0029) // Itens Operador
	oBrwD04:SetAmbiente(.F.)
	oBrwD04:SetWalkThru(.F.)
	oBrwD04:DisableConfig()
	oBrwD04:DisableReport()
	oBrwD04:SetFixedBrowse(.T.)

	// Monta browse do folder Produtos/Operadores
	oBrwNF := FWMBrowse():New()
	oBrwNF:SetAlias('SC9')
	oBrwNF:SetOwner(oFolder:aDialogs[5])
	oBrwNF:SetMenuDef('')
	oBrwNF:SetProfileID('7')
	oBrwNF:DisableDetails()
	oBrwNF:SetDescription("Notas Fiscais") // Itens Operador
	oBrwNF:SetFilterDefault("@ C9_CARGA = '"+cCargaMon+"' AND C9_PEDIDO = '"+cPedidoMon+"'")
	oBrwNF:AddLegend("SC9->C9_NFISCAL <> ' '","GREEN", STR0060) // Faturada
	oBrwNF:AddLegend("SC9->C9_NFISCAL = ' '" ,"BLUE" , STR0061) // Não Faturada"
	oBrwNF:SetAmbiente(.F.)
	oBrwNF:SetWalkThru(.F.)
	oBrwNF:DisableConfig()
	oBrwNF:DisableReport()
	oBrwNF:SetFixedBrowse(.T.)

	oBrwD00:Activate()
	oBrwD02:Activate()
	oBrwDCU:Activate()
	oBrwDCV:Activate()
	oBrwD04:Activate()
	oBrwNF:Activate()

	// Relacionamento Enderecamento
	oRelD00:= FWBrwRelation():New()
	oRelD00:AddRelation (oBrwSC9, oBrwD00, {{'D00_FILIAL',"xFilial('D00')"},{'D00_CARGA','WMSA411GCA(C9_IDDCF)'},{'D00_PEDIDO','C9_PEDIDO'}})
	oRelD00:Activate()

	// Relacionamento Conferencia
	oRelD02:= FWBrwRelation():New()
	oRelD02:AddRelation (oBrwSC9, oBrwD02, {{'D02_FILIAL',"xFilial('D02')"},{'D02_CARGA','WMSA411GCA(C9_IDDCF)'},{'D02_PEDIDO','C9_PEDIDO'}})
	oRelD02:Activate()

	// Relacionamento Volumes
	oRelDCU:= FWBrwRelation():New()
	oRelDCU:AddRelation (oBrwSC9, oBrwDCU, {{'DCU_FILIAL',"xFilial('DCU')"},{'DCU_CARGA','WMSA411GCA(C9_IDDCF)'},{'DCU_PEDIDO','C9_PEDIDO'}})
	oRelDCU:Activate()

	// Relacionamento Itens Volume
	oRelDCV:= FWBrwRelation():New()
	oRelDCV:AddRelation (oBrwDCU, oBrwDCV, {{'DCV_FILIAL',"xFilial('DCV')"},{'DCV_CARGA','DCU_CARGA'},{'DCV_PEDIDO','DCU_PEDIDO'},{'DCV_CODVOL','DCU_CODVOL'}})
	oRelDCV:Activate()

	// Relacionamento Itens Operador
	oRelD04:= FWBrwRelation():New()
	oRelD04:AddRelation (oBrwSC9, oBrwD04, {{'D04_FILIAL',"xFilial('D04')"},{'D04_CARGA','WMSA411GCA(C9_IDDCF)'},{'D04_PEDIDO','C9_PEDIDO'}})
	oRelD04:Activate()

	oTimer:= TTimer():New((Iif(nTime <= 0, 3600, nTime) * 1000),{|| RefreshBrw() },oDlg)
	oTimer:Activate()
	
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| nOpcA := 1,oDlg:End()},{|| nOpcA := 2,oDlg:End()},,aButtons)
	
Return Nil

Static __cIdDCF := ""
Static __cCarga := ""

Function WMSA411GCA(cIdDCF)
Local aAreaAnt := {}
Local cAliasQry := ""
	
	If !(__cIdDCF == cIdDCF)
		__cIdDCF := cIdDCF
		aAreaAnt := GetArea()
		cQuery := "SELECT DCF_CARGA FROM "+RetSqlName("DCF")
		cQuery += " WHERE DCF_FILIAL = '"+xFilial("DCF")+"'"
		cQuery +=   " AND DCF_ID = '"+cIdDCF+"'"
		cQuery +=   " AND D_E_L_E_T_ = ' '"
		cQuery := ChangeQuery(cQuery)
		cAliasQry := GetNextAlias()
		dbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasQry,.F.,.T.)
		If (cAliasQry)->(!Eof())
			__cCarga := (cAliasQry)->DCF_CARGA
		EndIf
		(cAliasQry)->(dbCloseArea())
		RestArea(aAreaAnt)
	EndIf
Return __cCarga

//----------------------------------------------------------
/*/{Protheus.doc} WMSA411
ModelDef
@author  Evaldo Cevinscki Jr.
@version P12
@Since   06/08/12
@version 1.0
@obs
/*/
//----------------------------------------------------------
Static Function ModelDef()
Local oModel     := Nil
Local oStructSC9 := FWFormStruct(1,'SC9')
Local oStructD00 := FWFormStruct(1,'D00')
Local oStructD02 := FWFormStruct(1,'D02')
Local oStructD04 := FWFormStruct(1,'D04')
Local cCodEnd    := D00->D00_CODEND
Local cCodVol    := D00->D00_CODVOL
Local cCodPro    := D02->D02_CODPRO
Local cLote      := D02->D02_LOTE
Local cSubLot    := D02->D02_SUBLOT
Local cCodOpe    := D04->D04_CODOPE
Local aColsSx3   := {}

	// Monta Struct SC9
	oStructSC9:SetProperty("*",MODEL_FIELD_OBRIGAT,.F.)
	oStructSC9:AddField('STATUS'  ,'Legenda','STATUS' , 'C',1,0,,,,.T.,{|| .T.},,,.T.) // STATUS
	oStructSC9:AddField(buscarSX3('C9_CARGA'  ,,aColsSX3),aColsSX3[1],'C9_CARGA'   ,'C',aColsSX3[3],aColsSX3[4],Nil,{||.T.},Nil,.F.,,.T.,.F.,.T.)
	oStructSC9:AddField(buscarSX3('C9_PEDIDO' ,,aColsSX3),aColsSX3[1],'C9_PEDIDO'  ,'C',aColsSX3[3],aColsSX3[4],Nil,{||.T.},Nil,.F.,,.T.,.F.,.T.)
	oStructSC9:AddField(buscarSX3('C9_DATALIB',,aColsSX3),aColsSX3[1],'C9_DATALIB' ,'D',aColsSX3[3],aColsSX3[4],Nil,{||.T.},Nil,.F.,,.F.,.F.,.T.)
	oStructSC9:AddField(buscarSX3('C9_ENDPAD' ,,aColsSX3),aColsSX3[1],'C9_DATALIB' ,'C',aColsSX3[3],aColsSX3[4],Nil,{||.T.},Nil,.F.,,.F.,.F.,.T.)
	
	oModel := MPFormModel():New('WMSA411', /*bPre*/, /*bPost*/,/*bCommit*/, /*bCancel*/)
	
	oModel:AddFields('WMSA411S0' , Nil  ,oStructSC9 , /*bPre*/, /*bPost*/, /*bLoad*/)
	
	If IsInCallStack('EstEndAll') .Or. IsInCallStack('EstTranAll') .Or. IsInCallStack('EstEmbAll') .Or.;
		IsInCallStack('EstEndPos') .Or. IsInCallStack('EstTranPos') .Or. IsInCallStack('EstEmbPos')
	
		// Campos Virtuais
		// Enderecamento - D00
		oStructD00:SetProperty('D00_NOPEND',MODEL_FIELD_INIT,{|| POSICIONE('DCD',1,xFilial('DCD')+D00->D00_OPEEND,'DCD_NOMFUN')})
		oStructD00:SetProperty('D00_NOPETR',MODEL_FIELD_INIT,{|| POSICIONE('DCD',1,xFilial('DCD')+D00->D00_OPEDOC,'DCD_NOMFUN')})
		oStructD00:SetProperty('D00_NOPEMB',MODEL_FIELD_INIT,{|| POSICIONE('DCD',1,xFilial('DCD')+D00->D00_OPEEMB,'DCD_NOMFUN')})
	
		oStructD00:AddField(buscarSX3('D00_TIPEMB',,aColsSX3) ,aColsSX3[1], 'TIPOEMB', 'C',20,0,,,,.T.,{|| StaTipEmb()},,,.T.) // TIPOEMB
		oStructD00:SetProperty('D00_TIPEMB',MVC_VIEW_PICT,'@BMP')
		
		oModel:AddGrid( '411D00', 'WMSA411S0'  , oStructD00, /*bLinePre*/ , /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*bLoad*/ )
		oModel:SetRelation( '411D00', {{'D00_FILIAL',"xFilial('D00')"},{'D00_CARGA','WMSA411GCA(C9_IDDCF)'},{'D00_PEDIDO','C9_PEDIDO'}} , D00->( IndexKey(1) ) )
		oModel:GetModel( '411D00' ):SetDescription(STR0021) // Endereçamento"
	
		If IsInCallStack('EstEndPos') .Or. IsInCallStack('EstTranPos') .Or. IsInCallStack('EstEmbPos')
			oModel:GetModel( '411D00' ):SetLoadFilter({{'D00_CODEND' ,"'"+cCodEnd+"'",1}})
			oModel:GetModel( '411D00' ):SetLoadFilter({{'D00_CODVOL' ,"'"+cCodVol+"'",1}})
		EndIf
		
		oModel:GetModel('411D00'):SetNoInsertLine( .T. )
		oModel:GetModel('411D00'):SetNoDeleteLine( .T. )
		oModel:GetModel('411D00'):SetNoUpdateLine( .T. )
		oModel:GetModel('411D00'):SetOptional( .T. )
	EndIf
	
	oModel:SetDescription(STR0012) // Monitor
	oModel:GetModel("WMSA411S0"):SetDescription(STR0055) // Expedição
	oModel:SetPrimaryKey({"C9_CARGA","C9_PEDIDO"})
	oModel:SetActivate({|oModel| ActiveMdl(oModel) })
Return oModel
//----------------------------------------------------------
/*/{Protheus.doc} WMSA411
ViewDef
@author  Evaldo Cevinscki Jr.
@version P12
@Since   05/09/12
@version 1.0
@obs
/*/
//----------------------------------------------------------
Static Function ViewDef()
Local aColsSX3 := {}
Local oView    := Nil
Local oModel   := FWLoadModel('WMSA411')

Local oStructSC9 := FWFormStruct(2,'SC9',,.F.)
Local oStructD00 := FWFormStruct(2,'D00',,.F.)
Local oStructD02 := FWFormStruct(2,'D02',,.F.)
Local oStructD04 := FWFormStruct(2,'D04',,.F.)

	// Monta Struct SC9
	oStructSC9:AddField('STATUS'  ,'01','' ,'',Nil,'GET','@BMP',Nil,Nil,.F.,Nil,Nil,Nil,Nil,Nil,.T.)
	oStructSC9:AddField('C9_CARGA'   ,'01',buscarSX3('C9_CARGA'  ,,aColsSX3),aColsSX3[1],Nil,'GET',aColsSX3[2],Nil,Nil,.F.,Nil,Nil,Nil,Nil,Nil,.T.)
	oStructSC9:AddField('C9_PEDIDO'  ,'02',buscarSX3('C9_PEDIDO' ,,aColsSX3),aColsSX3[1],Nil,'GET',aColsSX3[2],Nil,Nil,.F.,Nil,Nil,Nil,Nil,Nil,.T.)
	oStructSC9:AddField('C9_DATALIB' ,'03',buscarSX3('C9_DATALIB',,aColsSX3),aColsSX3[1],Nil,'GET',aColsSX3[2],Nil,Nil,.F.,Nil,Nil,Nil,Nil,Nil,.T.)
	oStructSC9:AddField('C9_ENDPAD'  ,'06',buscarSX3('C9_ENDPAD' ,,aColsSX3),aColsSX3[1],Nil,'GET',aColsSX3[2],Nil,Nil,.F.,Nil,Nil,Nil,Nil,Nil,.T.)
	
	// Remove Campos D00
	oStructD00:RemoveField('D00_FILIAL')
	oStructD00:RemoveField('D00_OPEEND')
	oStructD00:RemoveField('D00_OPEDOC')
	oStructD00:RemoveField('D00_OPEEMB')
	
	// Remove Campos D02
	oStructD02:RemoveField('D02_FILIAL')
	
	// Remove Campos D04
	oStructD04:RemoveField('D04_FILIAL')
	oStructD04:RemoveField('D04_CODOPE')
	
	// Remove Campos SC9
	oStructSC9:RemoveField('C9_BLWMS')
	oStructSC9:RemoveField('C9_SEQCAR')
	oStructSC9:RemoveField('C9_SEQENT')
	oStructSC9:RemoveField('C9_SERIREM')
	oStructSC9:RemoveField('C9_LOTNFC')
	oStructSC9:RemoveField('C9_BLTMS')
	oStructSC9:RemoveField('C9_REGWMS')
	oStructSC9:RemoveField('C9_NUMSEQ')
	oStructSC9:RemoveField('C9_NUMCP')
	oStructSC9:RemoveField('C9_CODISS')
	oStructSC9:RemoveField('C9_RETOPER')
	oStructSC9:RemoveField('C9_DAV')
	oStructSC9:RemoveField('C9_ORDSEP')
	oStructSC9:RemoveField('C9_SOLFLG')
	oStructSC9:RemoveField('C9_IDDCF')
	oStructSC9:RemoveField('C9_ROMEMB')
	
	oStructD02:AddField('STATUS','01','' ,'',Nil,'GET','@BMP',Nil,Nil,.F.,Nil,Nil,Nil,Nil,Nil,.T.)
	
	oView := FWFormView():New()
	oView:SetModel(oModel)
	
	oView:CreateHorizontalBox('MASTER',0,/*cIDOwner*/,/*lFixPixel*/,/*cIDFolder*/,/*cIDSheet*/)
	oView:CreateHorizontalBox('DETAIL',100)
	
	oView:AddField('WMSA411S0' ,oStructSC9)
	
	oView:CreateFolder('IDFOLDER','DETAIL')
	If IsInCallStack('EstEndAll') .Or. IsInCallStack('EstTranAll') .Or. IsInCallStack('EstEmbAll') .Or.;
		IsInCallStack('EstEndPos') .Or. IsInCallStack('EstTranPos') .Or. IsInCallStack('EstEmbPos')

		oView:AddSheet('IDFOLDER','IDSHEET01',STR0021) // Endereçamento
		oView:CreateHorizontalBox('DETAIL_1', 100,,,'IDFOLDER', 'IDSHEET01')
		oView:AddGrid('411D00', oStructD00)
		oView:SetOnlyView('411D00')
		oView:SetOwnerView('411D00', 'DETAIL_1')
	EndIf
	
	oView:SetOwnerView('WMSA411S0','MASTER')
	oView:SetUseCursor(.F.)
Return oView

//----------------------------------------------------------
/*/{Protheus.doc} ActiveMdl
Realiza alguma alteração no modelo
@author Amanda Rosa Vieira
@version P11
@Since  09/12/2017
@version 2.0
/*/
//----------------------------------------------------------
Static Function ActiveMdl(oModel)
	oModel:GetModel('WMSA411S0'):SetValue("STATUS", oModel:GetModel("WMSA411S0"):GetValue("STATUS"))
Return .T.
//----------------------------------------------------------
/*/{Protheus.doc} WMSA411
Atualiza legenda do monitor
@author  Evaldo Cevinscki Jr.
@version P12
@Since   05/09/12
@version 1.0
@obs
/*/
//----------------------------------------------------------
Function WMSA411ST()
Local aAreaD00    := D00->(GetArea())
Local cSituacao   := ""
Local lEnderOk    := .T. // Enderecamento Ok
Local lEmbOk      := .T. // Embarque Realizado
Local lTransOk    := .T. // Transferencia Realizada
Local lAguardTrans:= .T. // Aguardando Transferencia
Local cQuery      := ""
Local cAliasQry   := ""
	cSituacao := ""
	
	cQuery := " SELECT D00.D00_CODDOC, D00.D00_OPEEMB FROM "+RetSqlName('D00')+" D00"
	cQuery += " WHERE D00.D00_FILIAL = '"+xFilial('D00')+"'" 
	cQuery += "   AND D00.D00_CARGA  = '"+WMSA411GCA(SC9->C9_IDDCF)+"'"
	cQuery += "   AND D00.D00_PEDIDO = '"+SC9->C9_PEDIDO+"'"
	cQuery += "   AND D00.D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery(cQuery)
	cAliasQry := GetNextAlias()
	dbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasQry,.F.,.T.)

	If (cAliasQry)->(!Eof())
		While (cAliasQry)->(!Eof()) 
			If Empty((cAliasQry)->D00_CODDOC)
				lEnderOk := .F.
			Else
				lAguardTrans := .F.
			EndIf
			If Empty((cAliasQry)->D00_OPEEMB)
				lEmbOk := .F.
			Else
				lTransOk := .F.
			EndIf
			(cAliasQry)->(dbSkip())
		EndDo
	
		If lEnderOk  // 1.1)  Se todos os registros da tabela D00 para a carga/pedido estiverem com o campo D00_CODDOC preenchido:
			If lEmbOk // 1.1.1)   Se todos os registros da tabela D00 para a carga/pedido estiverem com o campo D00_OPEEMB preenchido:
				cSituacao := "8" //Considerar a situação Embarque Realizado.
			EndIf
			If lTransOk // 1.1.2) Se todos os registros da tabela D00 para a carga/pedido estiverem com o campo D00_OPEEMB em branco:
				cSituacao := "6" // Considerar a situação Transferência Realizada.
			EndIf
			If !lEmbOk .And. !lTransOk // 1.1.3) Se alguns registros da tabela D00 para a carga/pedido estiverem com o campo D00_OPEEMB em branco e outros estiverem preenchidos:
				cSituacao := "7" // Considerar a situação Embarque em Andamento.
			EndIf
		EndIf
	
		If lAguardTrans // 1.2)  Se todos os registros da tabela D00 para a carga/pedido estiverem com o campo D00_CODDOC em branco:
			cSituacao := "4" // Considerar a situação Aguardando Transferência.
		EndIf
		If !lEnderOk .And. !lAguardTrans // 1.3)   Se alguns registros da tabela D00 para a carga/pedido estiverem com o campo D00_CODDOC em branco e outros estiverem preenchidos:
			cSituacao := "5" // Considerar a situação Transferência em Andamento.
		EndIf
	Else // 2)   Se não existir registro na tabela D00 para a carga/pedido:
		D01->(dbSetOrder(2)) //D01_FILIAL+D01_CARGA+D01_PEDIDO+D01_CODEXP
		D04->(dbSetOrder(1))//D04_FILIAL+D04_CODEXP+D04_CARGA+D04_PEDIDO
		
		cCarga := WMSA411GCA(SC9->C9_IDDCF)
		
		If D01->(dbSeek(xFilial("D01")+cCarga+SC9->C9_PEDIDO)) // 2.1)  Se existir algum registro na tabela D01 para a carga/pedido:
			
			//Posiciona nos por operador da conf.
			D04->(dbSeek(xFilial("D04")+D01->D01_CODEXP+D01->D01_CARGA+D01->D01_PEDIDO))
			
			If D01->D01_STATUS == "1"   // 2.1.1)   Se o campo D01_STATUS estiver igual a "1":
				If Empty(SC9->C9_NFISCAL) .And. Empty(SC9->C9_SERIENF) // 2.1.1.1) Se os campos C9_NFISCAL e C9_SERIENF estiverem em branco:
					cSituacao := "1" // Considerar a situação Pendente.
				ElseIf !Empty(SC9->C9_NFISCAL) .And. !Empty(SC9->C9_SERIENF) // 2.1.1.2) Se os campos C9_NFISCAL e C9_SERIENF estiverem preenchidos:
					cSituacao := "9" // Considerar a situação Faturamento Realizado.
				EndIf
			ElseIf D01->D01_STATUS == "2" // 2.1.2) Se o campo D01_STATUS estiver igual a "2":
				cSituacao := "2" // Considerar a situação Conferência em Andamento.
			ElseIf D01->D01_STATUS == "3" // 2.1.3) Se o campo D01_STATUS estiver igual a "3":
				DCS->(dbSetOrder(2)) //DCS_FILIAL+DCS_CARGA+DCS_PEDIDO+DCS_CODMNT
				If DCS->(dbSeek(xFilial("DCS")+cCarga+SC9->C9_PEDIDO))  // 2.1.3.1) Se existir algum registro na tabela DCS para a carga/pedido:
					If DCS->DCS_STATUS == "1" // 2.1.3.1.1) Se o campo DCS_STATUS estiver igual a "1":
						cSituacao := "C" // Considerar a situação Conferência em Andamento.
					ElseIf DCS->DCS_STATUS == "2" // 2.1.3.1.2) Se o campo DCS_STATUS estiver igual a "2":
						cSituacao := "C" // Considerar a situação Conferência em Andamento.
					ElseIf DCS->DCS_STATUS == "3"  // 2.1.3.1.3) Se o campo DCS_STATUS estiver igual a "3":
						If Empty(SC9->C9_NFISCAL) .And. Empty(SC9->C9_SERIENF) // 2.1.3.1.3.1) Se os campos C9_NFISCAL e C9_SERIENF estiverem em branco:
							If SC9->C9_BLWMS $ "05|06|07"
								cSituacao := "A" // Considerar a situação Liberado p/ Faturamento.
							Else
								cSituacao := "D" // Considerar a situação Conferência Realizada.
							EndIf
						ElseIf !Empty(SC9->C9_NFISCAL) .And. !Empty(SC9->C9_SERIENF) // 2.1.3.1.3.2) Se os campos C9_NFISCAL e C9_SERIENF estiverem preenchidos:
							cSituacao := "9" // Considerar a situação Faturamento Realizado.
						EndIf
					EndIf
				Else // 2.1.3.2) Se não existir registro na tabela DCS para a carga/pedido:
					If Empty(SC9->C9_NFISCAL) .And. Empty(SC9->C9_SERIENF) // 2.1.3.2.1) Se os campos C9_NFISCAL e C9_SERIENF estiverem em branco:
						If SC9->C9_BLWMS $ "05|06|07"
							cSituacao := "A" // Considerar a situação Liberado p/ Faturamento.
						Else
							cSituacao := "3" // Considerar a situação Conferência Realizada.
						EndIf
					ElseIf !Empty(SC9->C9_NFISCAL) .And. !Empty(SC9->C9_SERIENF) // 2.1.3.2.2) Se os campos C9_NFISCAL e C9_SERIENF estiverem preenchidos:
						cSituacao := "9" // Considerar a situação Faturamento Realizado.
					EndIf
				EndIf
			EndIf
		Else // 2.2) Se não existir registro na tabela D01 para a carga/pedido:
			DCS->(dbSetOrder(2))//DCS_FILIAL+DCS_CARGA+DCS_PEDIDO
			If DCS->(dbSeek(xFilial("DCS")+cCarga+SC9->C9_PEDIDO)) // 2.2.1) Se existir algum registro na tabela DCS para a carga/pedido:
				If DCS->DCS_STATUS == "1" // 2.2.1.1) Se o campo DCS_STATUS estiver igual a "1":
					If Empty(SC9->C9_NFISCAL) .And. Empty(SC9->C9_SERIENF) // 2.2.1.1.1) Se os campos C9_NFISCAL e C9_SERIENF estiverem em branco:
						cSituacao := "1" // Considerar a situação Pendente.
					ElseIf !Empty(SC9->C9_NFISCAL) .And. !Empty(SC9->C9_SERIENF) // 2.2.1.1.2) Se os campos C9_NFISCAL e C9_SERIENF estiverem preenchidos:
						cSituacao := "9" // Considerar a situação Faturamento Realizado.
					EndIf
				ElseIf DCS->DCS_STATUS == "2" // 2.2.1.2) Se o campo DCS_STATUS estiver igual a "2":
					cSituacao := "2" // Considerar a situação Conferência em Andamento.
				ElseIf DCS->DCS_STATUS == "3"  // 2.2.1.3) Se o campo DCS_STATUS estiver igual a "3":
					If Empty(SC9->C9_NFISCAL) .And. Empty(SC9->C9_SERIENF) // 2.2.1.3.1) Se os campos C9_NFISCAL e C9_SERIENF estiverem em branco:
						If SC9->C9_BLWMS $ "05|06|07"
							cSituacao := "A" // Considerar a situação Liberado p/ Faturamento.
						Else
							cSituacao := "B" // Considerar a situação Pendente Liberação.
						EndIf
					ElseIf !Empty(SC9->C9_NFISCAL) .And. !Empty(SC9->C9_SERIENF) // 2.2.1.3.2) Se os campos C9_NFISCAL e C9_SERIENF estiverem preenchidos:
						cSituacao := "9" // Considerar a situação Faturamento Realizado.
					EndIf
				EndIf
			Else // 2.2.2) Se não existir registro na tabela DCS para a carga/pedido:
				If Empty(SC9->C9_NFISCAL) .And. Empty(SC9->C9_SERIENF) // 2.2.2.1) Se os campos C9_NFISCAL e C9_SERIENF estiverem em branco:					
					If SC9->C9_BLWMS == '05'
						cSituacao := "A" // Considerar a situação Liberado p/ Faturamento.
					Else
						cSituacao := "1" // Considerar a situação Pendente.
					EndIf
				ElseIf !Empty(SC9->C9_NFISCAL) .And. !Empty(SC9->C9_SERIENF) // 2.2.2.2) Se os campos C9_NFISCAL e C9_SERIENF estiverem preenchidos:
					cSituacao := "9" // Considerar a situação Faturamento Realizado.
				EndIf
			EndIf
		EndIf
	EndIf
	(cAliasQry)->(DbCloseArea())
	RestArea(aAreaD00)
	//Guarda status
	cResLeg := cSituacao	
Return cSituacao
//----------------------------------------------------------
/*/{Protheus.doc} WMSA411
Funcao chamada pelo dicionario(x3_inibrw) para carregar data
@author  Evaldo Cevinscki Jr.
@version P12
@Since   05/09/12
@version 1.0
@obs
/*/
//----------------------------------------------------------
Function WMS411INIB(cAlias)
Local dRet := CtoD("  /  /  ")
	If cAlias == "D02"
		dRet := Posicione("SB8",5,xFilial("SB8")+D02->(D02_CODPRO+D02_LOTE+D02_SUBLOT),"B8_DTVALID")
	ElseIf cAlias == "D04"
		dRet := Posicione("SB8",5,xFilial("SB8")+D04->(D04_CODPRO+D04_LOTE+D04_SUBLOT),"B8_DTVALID")
	EndIf
Return dRet
//----------------------------------------------------------
/*/{Protheus.doc} WMSA411
Estorna todos D00 Enderecamento a partir do browse inicial
@author  Evaldo Cevinscki Jr.
@version P12
@Since   05/09/12
@version 1.0
@obs
/*/
//----------------------------------------------------------
Static Function EstEndAll()
Local i        := 0
Local aRegs    := {}
Local lOk      := .F.
Local aAreaD00 := D00->(GetArea())
	If ValidFatur()
		D00->(dbSetOrder(1))
		If D00->(dbSeek(xFilial("D00")+WMSA411GCA(cIdDCFMon)+cPedidoMon))
			lExclui := .T.
			While D00->(!Eof()) .And. D00->(D00_FILIAL+D00_CARGA+D00_PEDIDO) == xFilial("D00")+WMSA411GCA(cIdDCFMon)+cPedidoMon
				If Empty(D00->D00_CODDOC) .And. Empty(D00->D00_OPEEMB)
					D00->( aAdd(aRegs,{D00_CARGA,D00_PEDIDO,D00_CODEND,D00_CODVOL}) )
				Else
					lExclui := .F.
					WmsMessage(STR0031,WMSA41102) // Estorno não permitido, transferencia ou embarque já iniciado!
					Exit
				EndIf
				D00->(dbSkip())
			EndDo
			If lExclui
				RestArea(aAreaD00)
				FWExecView(STR0018, 'WMSA411', MODEL_OPERATION_UPDATE, , { || lOk := .T. },{|| RefreshBrw()},,,{ || .T. } ) // Estornar Endereçamento
				If lOk
					Begin Transaction
						For i:= 1 to Len(aRegs)
							Estorno(2,aRegs[i][1],aRegs[i][2],aRegs[i][3],aRegs[i][4])
						Next i
					End Transaction
				EndIf
			EndIf
		Else
			WmsMessage(STR0034,WMSA41103) // Não há endereçamento a ser estornado!
		EndIf
	EndIf
	RestArea(aAreaD00)
Return Nil

//----------------------------------------------------------
/*/{Protheus.doc} WMSA411
Estorna todos D00 Transferencia a partir do browse inicial
@author  Evaldo Cevinscki Jr.
@version P12
@Since   05/09/12
@version 1.0
@obs
/*/
//----------------------------------------------------------
Static Function EstTranAll()
Local i       := 0
Local lOk     := .F.
Local aRegs   := {}
Local aAreaD00:= D00->(GetArea())
Local aAreaSC9:= SC9->(GetArea())

	If ValidFatur()
		D00->(dbSetOrder(1))
		If D00->(dbSeek(xFilial("D00")+WMSA411GCA(cIdDCFMon)+cPedidoMon))
			lEstorna := .T.
			While D00->(!Eof()) .And. D00->(D00_FILIAL+D00_CARGA+D00_PEDIDO) == xFilial("D00")+WMSA411GCA(cIdDCFMon)+cPedidoMon 
				If Empty(D00->D00_OPEEMB)
					If !Empty(D00->D00_CODDOC)
						D00->( aAdd(aRegs,{D00_CARGA,D00_PEDIDO,D00_CODEND,D00_CODVOL}) )
					EndIf
				Else
					lEstorna := .F.
					WmsMessage(STR0035,WMSA41104) // Estorno não permitido, embarque já iniciado!
					Exit
				EndIf
				D00->(dbSkip())
			EndDo
			If lEstorna
				If Len(aRegs) > 0
					RestArea(aAreaD00)
					FWExecView(STR0019, 'WMSA411', MODEL_OPERATION_UPDATE, , { || lOk := .T. },/*{|| RefreshBrw()}*/,,,{ || .T. } ) // Estornar Transferência
					If lOk
						Begin Transaction
							For i:= 1 to Len(aRegs)
								Estorno(3,aRegs[i][1],aRegs[i][2],aRegs[i][3],aRegs[i][4])
							Next i
						End Transaction
					EndIf
				Else
					WmsMessage(STR0036,WMSA41105) // Não há transferência a ser estornada!
				EndIf
			EndIf
		Else
			WmsMessage(STR0036,WMSA41106) // Não há transferência a ser estornada!
		EndIf		
	EndIf
	RestArea(aAreaD00)
Return .T.
//----------------------------------------------------------
/*/{Protheus.doc} WMSA411
Estorna todos D00 Embarque a partir do browse inicial
@author  Evaldo Cevinscki Jr.
@version P12
@Since   05/09/12
@version 1.0
@obs
/*/
//----------------------------------------------------------
Static Function EstEmbAll()
Local i        := 0
Local aRegs    := {}
Local lOk      := .F.
Local lRet     := .T.
Local aAreaD00 := D00->(GetArea())
Local aAreaSC9 := SC9->(GetArea())
	If ValidFatur()
		D00->(dbSetOrder(1))
		If D00->( dbSeek(xFilial("D00")+WMSA411GCA(cIdDCFMon)+cPedidoMon)) // SC9->(CARGA+PEDIDO)) )
			While D00->(!Eof()) .And. D00->(D00_FILIAL+D00_CARGA+D00_PEDIDO) == xFilial("D00")+WMSA411GCA(cIdDCFMon)+cPedidoMon // SC9->(CARGA+PEDIDO)
				If !Empty(D00->D00_OPEEMB)
					D00->( aAdd(aRegs,{D00_CARGA,D00_PEDIDO,D00_CODEND,D00_CODVOL}) )
				EndIf
				D00->(dbSkip())
			EndDo
		
			If Len(aRegs) > 0
				RestArea(aAreaD00)
				FWExecView(STR0020, 'WMSA411', MODEL_OPERATION_UPDATE, , { || lOk := .T. },{|| RefreshBrw()},,,{ || .T. } ) // Estornar Embarque
				If lOk
					Begin Transaction
						For i:= 1 to Len(aRegs)
							Estorno(4,aRegs[i][1],aRegs[i][2],aRegs[i][3],aRegs[i][4])
						Next i
					End Transaction
				EndIf
			Else
				WmsMessage(STR0037,WMSA41107) // Não há embarque a ser estornado!
				lRet := .F.
			EndIf
		Else
			WmsMessage(STR0037,WMSA41108) // Não há embarque a ser estornado!
			lRet := .F.
		EndIf
	EndIf
	RestArea(aAreaD00)
Return lRet
//----------------------------------------------------------
/*/{Protheus.doc} WMSA411
Estorna Enderecamento do D00 posicionado
@author  Evaldo Cevinscki Jr.
@version P12
@Since   05/09/12
@version 1.0
@obs
/*/
//----------------------------------------------------------
Static Function EstEndPos()
Local lOk     := .F.
Local aAreaD00:= D00->(GetArea())
	If ValidFatur()
		D00->(dbSetOrder(1))
		If D00->( dbSeek(xFilial("D00")+D00->(D00_CARGA+D00_PEDIDO+D00_CODEND+D00_CODVOL)) )
			If Empty(D00->D00_CODDOC) .And. Empty(D00->D00_OPEEMB)
				FWExecView(STR0024, 'WMSA411', MODEL_OPERATION_UPDATE, , { || lOk := .T. },{|| RefreshBrw()},,,{ || .T. } ) // Estornar Conferência
				// query para filtrar pelo codigo do volume quando for informando, fazendo um While para deletar todos os pedidos do volume
				If lOk
					D00->( Estorno(1,D00_CARGA,D00_PEDIDO,D00_CODEND,D00_CODVOL) )
				EndIf
			Else
				WmsMessage(STR0031,WMSA41111) // Estorno não permitido, transferencia ou embarque já iniciado!
			EndIf
		Else
			WmsMessage(STR0038,WMSA41112) // Endereçamento não encontrado!
		EndIf
	EndIf
	RestArea(aAreaD00)
Return .T.
//----------------------------------------------------------
/*/{Protheus.doc} WMSA411
Estorna Transferencia do D00 posicionado
@author  Evaldo Cevinscki Jr.
@version P12
@Since   05/09/12
@version 1.0
@obs
/*/
//----------------------------------------------------------
Static Function EstTranPos()
Local lOk       := .F.
Local aAreaD00  := D00->(GetArea())
Local nRecnoD00 := 0
	If ValidFatur()
		D00->(dbSetOrder(1))
		If D00->( dbSeek(xFilial("D00")+D00->(D00_CARGA+D00_PEDIDO+D00_CODEND+D00_CODVOL)) )
			If D00->D00_TIPEMB <> "1"
				If Empty(D00->D00_OPEEMB)
					If !Empty(D00->D00_CODDOC)
						nRecnoD00   := D00->(Recno())
						FWExecView(STR0046, 'WMSA411', MODEL_OPERATION_UPDATE, , { || lOk := .T. },{|| RefreshBrw()},,,{ || .T. } ) // Estornar Transferência
						If lOk
							D00->( Estorno(3,D00_CARGA,D00_PEDIDO,D00_CODEND,D00_CODVOL) )
						EndIf
					Else
						WmsMessage(STR0036,WMSA41113) // Não há transferência a ser estornada!
					EndIf
				Else
					WmsMessage(STR0035,WMSA41114) // Estorno não permitido, embarque já iniciado!
				EndIf
			Else
				D00->( Estorno(1,D00_CARGA,D00_PEDIDO,D00_CODEND,D00_CODVOL) )
			EndIf
		Else
			WmsMessage(STR0036,WMSA41115) // Não há transferência a ser estornada!
		EndIf
	EndIf
	RestArea(aAreaD00)
Return .T.
//----------------------------------------------------------
/*/{Protheus.doc} WMSA411
Estorna Embarque do D00 posicionado
@author  Evaldo Cevinscki Jr.
@version P12
@Since   05/09/12
@version 1.0
@obs
/*/
//----------------------------------------------------------
Static Function EstEmbPos()
Local lOk      := .F.
Local aAreaD00 := D00->(GetArea())
Local nRecnoD00:= 0
	If ValidFatur()
		D00->(dbSetOrder(1))
		If D00->( dbSeek(xFilial("D00")+D00->(D00_CARGA+D00_PEDIDO+D00_CODEND+D00_CODVOL)) )
			If !Empty(D00->D00_OPEEMB)
				nRecnoD00   := D00->(Recno())
				FWExecView(STR0020, 'WMSA411', MODEL_OPERATION_UPDATE, , { || lOk := .T. },{|| RefreshBrw()},,,{ || .T. } ) // Estornar Embarque
				If lOk
					D00->( Estorno(4,D00_CARGA,D00_PEDIDO,D00_CODEND,D00_CODVOL) )
				EndIf
			Else
				WmsMessage(STR0037,WMSA41116) // Não há embarque a ser estornado!
			EndIf
		Else
			WmsMessage(STR0037,WMSA41117) // Não há embarque a ser estornado!
		EndIf
		RestArea(aAreaD00)
	EndIf
Return .T.
//----------------------------------------------------------
/*/{Protheus.doc} WMSA411
Valida se o endereco informado pode receber o pedido
@author  Evaldo Cevinscki Jr.
@version P12
@Since   05/09/12
@version 1.0
@obs
/*/
//----------------------------------------------------------
Static Function VldEndDoca(cEndereco)
Local lRet := .F.

Default cEndereco := ""

	SBE->(dbSetOrder(9))
	If SBE->(dbSeek(xFilial("SBE")+cEndereco))
	
		DC8->(dbSetOrder(1))
		If DC8->(dbSeek(xFilial("DC8")+SBE->BE_ESTFIS))
			If DC8->DC8_TPESTR == "5"
				lRet := .T.
			Else
				WmsMessage(STR0050,WMSA41132) // Tipo de estrutura do endereço não permitido!
				lRet := .F.
			EndIf
		Else
			WmsMessage(STR0051,WMSA41133) // Tipo de estrutura do endereço não encontrada!
			lRet := .F.
		EndIf
	Else
		WmsMessage(STR0052,WMSA41134) // Endereço inválido!
		lRet := .F.
	EndIf
Return lRet
//----------------------------------------------------------
/*/{Protheus.doc} WMSA411
Tipo Embarque
@author  Tiago F. da Silva
@version P12
@Since   14/01/14
@version 1.0
@obs
/*/
//----------------------------------------------------------
Static Function StaTipEmb()
Local cRet
	If D00->D00_TIPEMB <> "1"
		cRet := "BR_AZUL"
	ElseIf D00->D00_TIPEMB == "1"
		cRet := "BR_VERDE"
	EndIf
Return cRet
//----------------------------------------------------------
/*/{Protheus.doc} WMSA411
Status conferência produto
@author  Evaldo Cevinscki Jr.
@version P12
@Since   26/09/12
@version 1.0
@obs     Status conferência produto
/*/
//----------------------------------------------------------
Static Function StaConfPrd()
Local cRet
	If D02->D02_STATUS == "1"
		cRet := "BR_VERMELHO"
	ElseIf D02->D02_STATUS == "2"
		cRet := "BR_AMARELO"
	Else
		cRet := "BR_VERDE"
	EndIf
Return cRet

//----------------------------------------------------------
// Atualiza browses
/*/{Protheus.doc} WMSA411
Atualiza Browses
@author  Evaldo Cevinscki Jr.
@version P11 R7
@Since   03/12/12
@obs  Atualiza Browses
/*/
//----------------------------------------------------------
Static Function RefreshBrw()
	If oBrwSC9 != Nil
		oBrwSC9:Refresh()
	EndIf
	If oBrwD00 != Nil
		oBrwD00:Refresh()
	EndIf
	If oBrwD02 != Nil
		oBrwD02:Refresh()
	EndIf
	If oBrwDCU != Nil
		oBrwDCU:Refresh()
	EndIf
	If oBrwDCV != Nil
		oBrwDCV:Refresh()
	EndIf
	If oBrwD04 != Nil
		oBrwD04:Refresh()
	EndIf
	If oBrwNF != Nil
		oBrwNF:SetFilterDefault("@ C9_CARGA = '"+cCargaMon+"' AND C9_PEDIDO = '"+cPedidoMon+"'")
		oBrwNF:Refresh(.F.)
	EndIf
Return .T.
//----------------------------------------------------------
// Atualiza browses
/*/{Protheus.doc} WMSA411
Seleciona Novo Filtro ao Browse
@author  Evaldo Cevinscki Jr.
@version P11 R7
@Since   03/12/12
@obs  Perguntas para filtro
/*/
//----------------------------------------------------------
Static Function Selecionar()
Local aArea := GetArea()
	// Desativa teclas de atalho
   __bKeyF5  := SetKey(VK_F5 , Nil)
   __bKeyF9  := SetKey(VK_F9 , Nil)
   __bKeyF10 := SetKey(VK_F10, Nil)
   
	If pergunte('WMSA410',.T.)
		oBrwSC9:oTimer:lActive := (MV_PAR08 < 4)
		oBrwSC9:SetFilterDefault("@"+MontFiltro())
		RefreshBrw()
		oBrwSC9:OnChange()
		oBrwSC9:GoPgUp()
	EndIf
	
	// Reativa teclas de atalho
   SetKey(VK_F5 , __bKeyF5)
   SetKey(VK_F9 , __bKeyF9)
   SetKey(VK_F10, __bKeyF10)
	RestArea(aArea)
Return .T.

//----------------------------------------------------------
/*/{Protheus.doc} WMSA411
Estorno de endereçamento/transferencia/embarque
@author evaldo.cevinscki
@since 21/11/2014
@version 1.0
@return ${return}, ${return_description}
/*/
//----------------------------------------------------------
Static Function Estorno(nAcao,cCarga,cPed,cEnd,cVol)
Local aAreaAnt := GetArea()
Local cAliasQry   := GetNextAlias()
Local cPedidos := ''
	cQuery := "SELECT D00.D00_PEDIDO, D00.D00_CODEND, D00.D00_OPEEND, D00.D00_DATEND, D00.D00_HOREND, D00.R_E_C_N_O_ nRec, D00.D00_CODVOL"
	cQuery +=  " FROM "+RetSqlName('D00')+" D00"
	cQuery += " WHERE D00.D00_FILIAL = '"+xFilial('D00')+"'"
	If Empty(cVol)
		cQuery +=" AND D00.D00_CARGA = '"+cCarga+"'"
		cQuery +=" AND D00.D00_PEDIDO = '"+cPed+"'"
	Else
		cQuery +=" AND D00.D00_CODVOL = '"+cVol+"'"
	EndIf
	cQuery +=   " AND D00.D00_CODEND = '"+cEnd+"'"
	cQuery +=   " AND D00.D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.F.,.T.)
	Begin Transaction
		While (cAliasQry)->(!Eof())
			D00->(dbGoTo((cAliasQry)->nRec))
			cPedidos += If(Empty(cPedidos),'',', ') + D00->D00_PEDIDO
			RecLock("D00",.F.)
			If nAcao == 1 .Or. nAcao == 2
				D00->(DbDelete())
			ElseIf nAcao == 3
				D00->D00_CODDOC := ""
				D00->D00_OPEDOC := ""
				D00->D00_DATDOC := CtoD("  /  /  ")
				D00->D00_HORDOC := ""
				D00->D00_DTDOCF := CtoD("  /  /  ")
				D00->D00_HRDOCF := ""
			ElseIf nAcao == 4
				If D00->D00_TIPEMB <> "1"
					D00->D00_OPEEMB := ""
					D00->D00_DATEMB := CtoD("  /  /  ")
					D00->D00_HOREMB := ""
					D00->D00_DTEMBF := CtoD("  /  /  ")
					D00->D00_HREMBF := ""
				Else
					D00->(DbDelete())
				EndIf
			EndIf
			D00->(MsUnlock())
			(cAliasQry)->(DbSkip())
		EndDo
		(cAliasQry)->(DbCloseArea())
	End Transaction
	RestArea(aAreaAnt)
Return .T.
/*-------------------------------------------------------------------
---ValidFatur
---Valida se existe algum item faturado, impedindo operação
---felipe.m 01/06/2015
-------------------------------------------------------------------*/
Static Function ValidFatur()
Local aAreaAnt := GetArea()
Local lRet     := .T.
Local cQuery   := ""
Local cAliasSC9:= ""
	cQuery := " SELECT 1"
	cQuery +=   " FROM "+RetSqlName("SC9")+" SC9"
	cQuery +=  " WHERE SC9.C9_FILIAL = '"+xFilial("SC9")+"'"
	If !Empty(D00->D00_CARGA)
		cQuery +=    " AND SC9.C9_CARGA = '"+D00->D00_CARGA+"'"
	EndIf
	cQuery +=    " AND SC9.C9_PEDIDO = '"+D00->D00_PEDIDO+"'"
	cQuery +=    " AND SC9.C9_NFISCAL <> ' '"
	cQuery +=    " AND SC9.D_E_L_E_T_ = ' '"
	If !Empty(D00->D00_CODVOL)
		cQuery +=    " AND EXISTS ("
		cQuery +=        " SELECT 1"
		cQuery +=          " FROM "+RetSqlName("DCU")+" DCU"
		cQuery +=         " WHERE DCU.DCU_FILIAL = '"+xFilial("DCU")+"'"
		cQuery +=           " AND DCU.DCU_CODMNT = (SELECT MAX(DCS.DCS_CODMNT)"
		cQuery +=                                   " FROM "+RetSqlName("DCS")+" DCS"
		cQuery +=                                  " WHERE DCS.DCS_FILIAL = '"+xFilial("DCS")+"'"
		cQuery +=                                    " AND DCS.DCS_CARGA  = DCU.DCU_CARGA"
		cQuery +=                                    " AND DCS.DCS_PEDIDO = DCU.DCU_PEDIDO"
		cQuery +=                                    " AND DCS.D_E_L_E_T_ = ' ')"
		If !Empty(D00->D00_CARGA)
			cQuery +=           " AND DCU.DCU_CARGA = '"+D00->D00_CARGA+"'"
		EndIf
		cQuery +=           " AND DCU.DCU_PEDIDO = SC9.C9_PEDIDO"
		cQuery +=           " AND DCU.DCU_CODVOL = '"+D00->D00_CODVOL+"'"
		cQuery +=           " AND DCU.DCU_ROMEMB = SC9.C9_ROMEMB"
		cQuery +=           " AND DCU.D_E_L_E_T_ = ' '"
	EndIf
	cQuery := ChangeQuery(cQuery)
	cAliasSC9 := GetNextAlias()
	DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasSC9,.F.,.T.)
	If (cAliasSC9)->(!Eof())
		WmsMessage(STR0054,WMSA41101) // Existe itens que já foram faturados!
		lRet := .F.
	EndIf
	(cAliasSC9)->(dbCloseArea())
	RestArea(aAreaAnt)
Return lRet
/*----------------------------------------------------------------------
---UpdStVol
---Atualização do status do volume para "1=Não conferido"
---felipe.m 20/10/2015
----------------------------------------------------------------------*/
Static Function UpdStVol(cCarga,cPedido)
Local aAreaAnt  := GetArea()
Local aAreaDCU  := DCU->(GetArea())
Local lRet      := .T.
Local cQuery    := ""
Local cAliasQry := ""
Local cFilterDCU:= ""
	// Busca código do volume para voltar o status para "1" caso tudo tenha sido estornado
	// Verifica se existe volume conferido para carga/pedido
	cQuery := " SELECT DCU.DCU_CODVOL"
	cQuery +=   " FROM "+RetSqlName("DCU")+" DCU"
	cQuery +=  " WHERE DCU.DCU_FILIAL = '"+xFilial("DCU")+"'"
	cQuery +=    " AND DCU.DCU_CARGA = '"+cCarga+"'"
	cQuery +=    " AND DCU.DCU_PEDIDO = '"+cPedido+"'"
	cQuery +=    " AND DCU.DCU_STCONF = '2'"
	cQuery +=    " AND DCU.D_E_L_E_T_ = ' '"
	cQuery +=    " AND EXISTS (SELECT 1"
	cQuery +=                  " FROM "+RetSqlName("DCS")+" DCS"
	cQuery +=                 " WHERE DCS.DCS_FILIAL = '"+xFilial("DCS")+"'"
	cQuery +=                   " AND DCS.DCS_CODMNT = DCU.DCU_CODMNT"
	cQuery +=                   " AND DCS.DCS_CARGA = DCU.DCU_CARGA"
	cQuery +=                   " AND DCS.DCS_PEDIDO = DCU.DCU_PEDIDO"
	cQuery +=                   " AND DCS.DCS_STATUS <> '1'"
	cQuery +=                   " AND DCS.D_E_L_E_T_ = ' ')"
	// Verifica se ainda existe algum DCV que está conferido
	cQuery +=    " AND NOT EXISTS (SELECT 1"
	cQuery +=                      " FROM "+RetSqlName("DCV")+" DCV"
	cQuery +=                     " WHERE DCV.DCV_FILIAL = '"+xFilial("DCV")+"'"
	cQuery +=                       " AND DCV.DCV_CODVOL = DCU.DCU_CODVOL"
	cQuery +=                       " AND DCV.D_E_L_E_T_ = ' '"
	cQuery +=                       " AND EXISTS (SELECT 1"
	cQuery +=                                     " FROM "+RetSqlName("D04")+" D04"
	cQuery +=                                    " WHERE D04.D04_FILIAL = '"+xFilial("D04")+"'"
	cQuery +=                                      " AND D04.D04_CARGA = DCV.DCV_CARGA"
	cQuery +=                                      " AND D04.D04_PEDIDO = DCV.DCV_PEDIDO"
	cQuery +=                                      " AND D04.D04_PRDORI = DCV.DCV_PRDORI"
	cQuery +=                                      " AND D04.D04_CODPRO = DCV.DCV_CODPRO"
	cQuery +=                                      " AND D04.D04_LOTE = DCV.DCV_LOTE"
	cQuery +=                                      " AND D04.D04_SUBLOT = DCV.DCV_SUBLOT"
	cQuery +=                                      " AND D04.D04_ITEM = DCV.DCV_ITEM"
	cQuery +=                                      " AND D04.D04_SEQUEN = DCV.DCV_SEQUEN"
	cQuery +=                                      " AND D04.D_E_L_E_T_ = ' '))"
	cQuery := ChangeQuery(cQuery)
	cAliasQry := GetNextAlias()
	dbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasQry,.F.,.T.)
	cFilterDCU := oBrwDCU:GetFilterDefault()
	oBrwDCU:SetFilterDefault()
	Do While (cAliasQry)->(!Eof())
		
		//Atualiza Status da conferência, em caso de estorno por volume
		DCU->(dbSetOrder(1))
		DCU->(dbGoTop())
		If DCU->(dbSeek(xFilial("DCU")+(cAliasQry)->DCU_CODVOL)) //DCU_FILIAL+DCU_CODVOL+DCU_CODMNT
			Do While DCU->(!Eof()) .And. DCU->(DCU_FILIAL+DCU_CODVOL) == xFilial("DCU")+(cAliasQry)->DCU_CODVOL
				RecLock("DCU",.F.)
				DCU->DCU_STCONF := "1" //Não Conferido
				DCU->(MsUnlock())
				DCU->(dbSkip())
			EndDo
		EndIf
		
		(cAliasQry)->(dbSkip())
	EndDo
	(cAliasQry)->(dbCloseArea())
	oBrwDCU:SetFilterDefault(cFilterDCU)
	
	RestArea(aAreaDCU)
	RestArea(aAreaAnt)
Return lRet
/*----------------------------------------------------------------------
---MontFiltro
---Monta filtro do browse SC9
---Amanda Vieira 05/01/2016
----------------------------------------------------------------------*/
Static Function MontFiltro()
Local cQuery := ""
	cQuery += " C9_FILIAL = '"+xFilial('SC9')+"'"
	cQuery += " AND C9_SERVIC <> ''"
	If !Empty(mv_par07) 
		If mv_par07 == 1 // Não faturados
			cQuery += " AND C9_NFISCAL = ''"
		ElseIf mv_par07 == 2
			cQuery += " AND C9_NFISCAL <> ''"
		EndIf
	EndIf
	If !(Empty(mv_par01) .And. Upper(mv_par02) == Replicate('Z', Len(mv_par02)))
		cQuery += " AND C9_CARGA >= '"+mv_par01+"'"
		cQuery += " AND C9_CARGA <= '"+mv_par02+"'"
	EndIf
	If !(Empty(mv_par03) .And. Upper(mv_par04) == Replicate('Z', Len(mv_par04)))
		cQuery += "AND C9_PEDIDO >= '"+mv_par03+"'"
		cQuery += "AND C9_PEDIDO <= '"+mv_par04+"'"
	EndIf
	cQuery += " AND C9_DATALIB >= '"+ DToS(mv_par05) +"'"
	cQuery += " AND C9_DATALIB <= '"+ DToS(mv_par06) +"'"
	cQuery += " AND D_E_L_E_T_ = ' '"
Return cQuery
