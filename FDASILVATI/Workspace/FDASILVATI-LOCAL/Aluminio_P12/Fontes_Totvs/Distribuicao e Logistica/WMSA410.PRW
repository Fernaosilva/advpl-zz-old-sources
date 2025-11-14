#INCLUDE "WMSA410.ch" 
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "DBINFO.CH"
#INCLUDE 'TOTVS.CH'

//----------------------------------------------------------
/*/{Protheus.doc} WMSA410
Monitor do processo de expedicao

@author  Evaldo Cevinscki Jr.
@version P12
@Since   06/08/12
@version 1.0
@obs  Monitor Expedicao - WMS
/*/
//----------------------------------------------------------
Function WMSA410()
Local aCoors := FWGetDialogSize(oMainWnd)
Local oFWLayerMAS, oFWLayerDET
Local oPnlCapa, oPnlDetail
Local oFolder
Local aColsIni := {}
Local nTime       := SuperGetMV('MV_WMSREFS', .F., 10) // Tempo em Segundos para Refresh da tela (Default = 10 segundos)
Local aSeek       := {}
Local aIndex      := {}

If SuperGetMv("MV_WMSNEW",.F.,.F.)
	Return WMSA411()
EndIf

Private oDlgPrinc
Private oBrwSC9, oBrwD00, oBrwD02 , oBrwD04, oBrwDCU, oBrwDCV
Private oRelD00, oRelD02, oRelDCU, oRelDCV, oRelD04
Private cAliasIni
Private cCadastro
Private aColsSX3  := {}
Private lCODVOL   := D00->(FieldPos('D00_CODVOL')) > 0

	//----------------------------------------------------------
	// Monta tabela temporaria Browse Inicial
	//----------------------------------------------------------
	If pergunte('WMSA410',.T.)
		WMSA410STA(.T.,.T.)
	Else
		Return Nil
	EndIf

	Define MsDialog oDlgPrinc Title STR0012 From aCoors[1], aCoors[2] To aCoors[3], aCoors[4] Pixel  // Monitor Expedição
	
		// Cria conteiner para os browses
		oFWLayerMAS := FWLayer():New()
		oFWLayerMAS:Init( oDlgPrinc, .F., .T.)
	
		// Define painel Master
		oFWLayerMAS:AddLine( 'UP', 45, .F.)
		oFWLayerMAS:AddCollumn( 'ALLUP', 100, .T., 'UP')
		oPnlCapa := oFWLayerMAS:GetColPanel ('ALLUP', 'UP')
	
		// Colunas
		aColsIni := {;
						{ buscarSX3('C9_CARGA',,   aColsSX3),   "CARGA",   'C',aColsSX3[3],aColsSX3[4],aColsSX3[2]},;
						{ buscarSX3('C9_PEDIDO',,  aColsSX3),   "PEDIDO",  'C',aColsSX3[3],aColsSX3[4],aColsSX3[2]},;
						{ buscarSX3('C9_DATALIB',, aColsSX3),   "DATALIB",'D',aColsSX3[3],aColsSX3[4],aColsSX3[2]},;
						{ buscarSX3('C9_NFISCAL',, aColsSX3),   "NOTA", 'C',aColsSX3[3],aColsSX3[4],aColsSX3[2]},;
						{ buscarSX3('C9_SERIENF',, aColsSX3),   "SERIE",   'C',aColsSX3[3],aColsSX3[4],aColsSX3[2]},;
						{ buscarSX3('C9_ENDPAD',,  aColsSX3),   "ENDPAD",  'C',aColsSX3[3],aColsSX3[4],aColsSX3[2]};
						}
		//Montagem do Pesquisar
						  // N. da Carga + Pedido + Nota FIscal
		Aadd( aSeek, { AllTrim(aColsIni[1][1])+' + '+AllTrim(aColsIni[2][1])+' + '+AllTrim(aColsIni[4][1]), { {"",aColsIni[1][3],aColsIni[1][4],aColsIni[1][5],aColsIni[1][1],,} , {"",aColsIni[2][3],aColsIni[2][4],aColsIni[2][5],aColsIni[2][1],}, {"",aColsIni[4][3],aColsIni[4][4],aColsIni[4][5],aColsIni[4][1],} },1  } )
		Aadd( aIndex, "CARGA+PEDIDO+NOTA" )
	
		oBrwSC9 := FWMBrowse():New()
		oBrwSC9:SetOwner(oPnlCapa)
		oBrwSC9:SetAlias(cAliasIni)
	
		oBrwSC9:SetQueryIndex(aIndex)
		oBrwSC9:SetTemporary(.T.)
		oBrwSC9:SetSeek(,aSeek)
	
		oBrwSC9:SetFields(aColsIni)
		oBrwSC9:SetMenuDef('WMSA410')
		oBrwSC9:AddLegend("(cAliasIni)->STATUS == '1'","BR_VERMELHO"   ,STR0003) // Pendente
		oBrwSC9:AddLegend("(cAliasIni)->STATUS == '2'","BR_AZUL_CLARO" ,STR0004) // Conferência em Andamento
		oBrwSC9:AddLegend("(cAliasIni)->STATUS == '3'","BR_AZUL"       ,STR0005) // Conferência Realizada
		oBrwSC9:AddLegend("(cAliasIni)->STATUS == 'B'","BR_CINZA"      ,STR0076) // Montagem de Volumes Pendente
		oBrwSC9:AddLegend("(cAliasIni)->STATUS == 'C'","BR_PRETO"      ,STR0077) // Montagem de Volumes em Andamento
		oBrwSC9:AddLegend("(cAliasIni)->STATUS == '4'","BR_AMARELO"    ,STR0006) // Aguardando Transferência
		oBrwSC9:AddLegend("(cAliasIni)->STATUS == '5'","BR_LARANJA"    ,STR0007) // Transferência em Andamento
		oBrwSC9:AddLegend("(cAliasIni)->STATUS == '6'","BR_MARROM"     ,STR0008) // Transferência Realizada
		oBrwSC9:AddLegend("(cAliasIni)->STATUS == '7'","BR_PINK"       ,STR0009) // Embarque em Andamento
		oBrwSC9:AddLegend("(cAliasIni)->STATUS == '8'","BR_VIOLETA"    ,STR0010) // Embarque Realizado
		oBrwSC9:AddLegend("(cAliasIni)->STATUS == 'A'","BR_BRANCO"     ,STR0070) // Liberado p/ Faturamento
		oBrwSC9:AddLegend("(cAliasIni)->STATUS == '9'","BR_VERDE"      ,STR0011) // Faturamento Realizado
		oBrwSC9:AddButton(STR0057,"WMSA410FTR()",, 2, 0) // Filtrar
		oBrwSC9:SetProfileID('1')
		oBrwSC9:DisableDetails()
		oBrwSC9:SetFixedBrowse(.T.)
		oBrwSC9:SetDescription(STR0012) // Monitor Expedição
		oBrwSC9:ForceQuitButton()
		oBrwSC9:SetWalkThru(.F.)
		oBrwSC9:SetAmbiente(.F.)
	
		// Define painel Detail
		oFWLayerMAS:AddLine( 'DOWN', 55, .F.)
		oPnlDetail := oFWLayerMAS:GetLinePanel ('DOWN')
	
		oFolder := TFolder():New( 0, 0, {STR0019,STR0020,STR0021,STR0022}, {STR0019,STR0020,STR0021,STR0022}, oPnlDetail,,,, .T.,,oPnlDetail:NCLIENTWIDTH/2,oPnlDetail:NCLIENTHEIGHT/2) // Endereçamento"// Conferência"// Volumes"// Operadores"
	
		// Monta browse do folder enderecamento
		oBrwD00 := FWMBrowse():New()
		oBrwD00:SetOwner(oFolder:aDialogs[1])
		oBrwD00:SetAlias('D00')
		oBrwD00:SetMenuDef('')
		oBrwD00:SetProfileID('2')
		oBrwD00:DisableDetails()
		oBrwD00:SetAmbiente(.F.)
		oBrwD00:SetDescription(STR0019) // Endereçamento
		oBrwD00:AddButton(STR0045,"WMS410EEN2()",, 2, 0) // Estorna Endereçamento
		oBrwD00:AddButton(STR0046,"WMS410ETR2()",, 2, 0) // Estorna Transferência
		oBrwD00:AddButton(STR0047,"WMS410EEM2()",, 2, 0) // Estorna Embarque
		If D00->(FieldPos("D00_TIPEMB")) > 0
			oBrwD00:AddLegend("D00_TIPEMB <> '1'", "BLUE",  STR0068)  // Embarque posterior
			oBrwD00:AddLegend("D00_TIPEMB == '1'", "GREEN", STR0069)  // Embarque direto
		EndIf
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
		oBrwD02:SetDescription(STR0020) // Conferência
		oBrwD02:AddButton("Estornar Produto","WMS410EPRO()",, 2, 0)    // Estornar Produto
		oBrwD02:AddLegend("D02_STATUS == '1'","RED"     ,STR0051)      // Aguardando Conferência
		oBrwD02:AddLegend("D02_STATUS == '2'","YELLOW"  ,STR0004)      // Conferência em Andamento
		oBrwD02:AddLegend("D02_STATUS == '3'","GREEN"      ,STR0052)   // Conferido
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
		oBrwDCU:SetDescription(STR0021) // Volumes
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
		oBrwDCV:SetDescription(STR0053) // Itens Volume
		oBrwDCV:SetAmbiente(.F.)
		oBrwDCV:SetWalkThru(.F.)
		oBrwDCV:SetFixedBrowse(.T.)
	
	
		// Monta browse do folder Produtos/Operadores
		oBrwD04 := FWMBrowse():New()
		oBrwD04:SetAlias('D04')
		oBrwD04:SetOwner(oFolder:aDialogs[4])
		oBrwD04:SetMenuDef('')
		oBrwD04:SetProfileID('7')
		oBrwD04:DisableDetails()
		oBrwD04:SetDescription(STR0054) // Itens Operador
		oBrwD04:AddButton(STR0055,'WMS410EOPE()',, 2, 0) // Estorna Conf. Operador
		oBrwD04:SetAmbiente(.F.)
		oBrwD04:SetWalkThru(.F.)
		oBrwD04:DisableConfig()
		oBrwD04:DisableReport()
		oBrwD04:SetFixedBrowse(.T.)
	
		oBrwSC9:Activate()
		oBrwD00:Activate()
		oBrwD02:Activate()
		oBrwDCU:Activate()
		oBrwDCV:Activate()
		oBrwD04:Activate()
	
		// Relacionamento Enderecamento
		oRelD00:= FWBrwRelation():New()
		oRelD00:AddRelation (oBrwSC9, oBrwD00, {{"D00_FILIAL","xFilial('D00')"},{"D00_CARGA","(cAliasIni)->CARGA"},{"D00_PEDIDO","(cAliasIni)->PEDIDO"}})
		oRelD00:Activate()
	
		// Relacionamento Conferencia
		oRelD02:= FWBrwRelation():New()
		oRelD02:AddRelation (oBrwSC9, oBrwD02, {{'D02_FILIAL',"xFilial('D02')"},{'D02_CARGA','(cAliasIni)->CARGA'},{'D02_PEDIDO','(cAliasIni)->PEDIDO'}})
		oRelD02:Activate()
	
		// Relacionamento Volumes
		oRelDCU:= FWBrwRelation():New()
		oRelDCU:AddRelation (oBrwSC9, oBrwDCU, {{'DCU_FILIAL',"xFilial('DCU')"},{'DCU_CARGA','(cAliasIni)->CARGA'},{'DCU_PEDIDO','(cAliasIni)->PEDIDO'}})
		oRelDCU:Activate()
	
		// Relacionamento Itens Volume
		oRelDCV:= FWBrwRelation():New()
		If DCV->(FieldPos("DCV_CARGA")) > 0
			oRelDCV:AddRelation (oBrwDCU, oBrwDCV, {{'DCV_FILIAL',"xFilial('DCV')"},{'DCV_CARGA','DCU_CARGA'},{'DCV_PEDIDO','DCU_PEDIDO'},{'DCV_CODVOL','DCU_CODVOL'}})
		Else
			oRelDCV:AddRelation (oBrwDCU, oBrwDCV, {{'DCV_FILIAL',"xFilial('DCV')"},{'DCV_CODVOL','DCU_CODVOL'}})
		EndIf
		oRelDCV:Activate()
	
		// Relacionamento Itens Operador
		oRelD04:= FWBrwRelation():New()
		oRelD04:AddRelation (oBrwSC9, oBrwD04, {{'D04_FILIAL',"xFilial('D04')"},{'D04_CARGA','(cAliasIni)->CARGA'},{'D04_PEDIDO','(cAliasIni)->PEDIDO'}})
		oRelD04:Activate()
	
		oTimer:= TTimer():New((Iif(nTime <= 0, 3600, nTime) * 1000),{|| RefreshBrw() },oDlgPrinc)
		oTimer:Activate()
	
	Activate MsDialog oDlgPrinc Center
	
	delTabTmp(cAliasIni)

Return Nil

//----------------------------------------------------------
// MenuDef - Monitor do processo de expedicao
//----------------------------------------------------------
Static Function MenuDef()
Local aRotina := {}
	//----------------------------------------------------------
	// Adiciona botões do browse
	//----------------------------------------------------------
	aAdd( aRotina, { STR0045, 'WMSA410EEN()', 0, 2, 0, .F. } ) // Estorna Endereçamento
	aAdd( aRotina, { STR0046, 'WMSA410ETR()', 0, 2, 0, .F. } ) // Estorna Transferência
	aAdd( aRotina, { STR0047, 'WMSA410EEM()', 0, 2, 0, .F. } ) // Estorna Embarque
	aAdd( aRotina, { STR0048, 'WMSA410ECF()', 0, 2, 0, .F. } ) // Estorna Conferência
	aAdd( aRotina, { STR0049, 'WMSA410ADC()', 0, 2, 0, .F. } ) // Alterar Doca Destino
	AAdd( aRotina, { STR0060, 'WMSA410LFM()', 0, 2, 0, .F. } ) // Liberação Fat. Manual
Return aRotina

//----------------------------------------------------------
// ModelDef
//----------------------------------------------------------
Static Function ModelDef()
Local oModel      := Nil
Local oStructSC9 := FWFormModelStruct():New()
Local oStructD00 := FWFormStruct(1,'D00')
Local oStructD02 := FWFormStruct(1,'D02')
Local oStructD04 := FWFormStruct(1,'D04')
Local cCodEnd     := D00->D00_CODEND
Local cCodPro     := D02->D02_CODPRO
Local cLote    := D02->D02_LOTE
Local cSubLot     := D02->D02_SUBLOT
Local cCodOpe     := D04->D04_CODOPE
Local aColsSx3 := {}

	// Monta Struct SC9
	oStructSC9:AddTable(cAliasIni, {'CARGA','PEDIDO'},'Pedidos')
	oStructSC9:AddIndex(1,'1','CARGA+PEDIDO',buscarSX3('C9_CARGA',,aColsSX3) + '|' + buscarSX3('C9_PEDIDO',,aColsSX3),'','',.T.)
	
	oStructSC9:AddField('STATUS'  ,'Legenda','STATUS' , 'C',1,0,,,,.T.,{|| .T.},,,.T.) // STATUS
	oStructSC9:AddField(buscarSX3('C9_CARGA'  ,,aColsSX3),aColsSX3[1],'CARGA'     ,'C',aColsSX3[3],aColsSX3[4],Nil,{||.T.},Nil,.F.,,.T.,.F.,.T.)
	oStructSC9:AddField(buscarSX3('C9_PEDIDO' ,,aColsSX3),aColsSX3[1],'PEDIDO' ,'C',aColsSX3[3],aColsSX3[4],Nil,{||.T.},Nil,.F.,,.T.,.F.,.T.)
	oStructSC9:AddField(buscarSX3('C9_DATALIB',,aColsSX3),aColsSX3[1],'DATALIB'   ,'D',aColsSX3[3],aColsSX3[4],Nil,{||.T.},Nil,.F.,,.F.,.F.,.T.)
	oStructSC9:AddField(buscarSX3('C9_NFISCAL',,aColsSX3),aColsSX3[1],'NOTA'      ,'C',aColsSX3[3],aColsSX3[4],Nil,{||.T.},Nil,.F.,,.F.,.F.,.T.)
	oStructSC9:AddField(buscarSX3('C9_SERIENF',,aColsSX3),aColsSX3[1],'SERIE'     ,'C',aColsSX3[3],aColsSX3[4],Nil,{||.T.},Nil,.F.,,.F.,.F.,.T.)
	oStructSC9:AddField(buscarSX3('C9_ENDPAD' ,,aColsSX3),aColsSX3[1],'ENDPAD' ,'C',aColsSX3[3],aColsSX3[4],Nil,{||.T.},Nil,.F.,,.F.,.F.,.T.)
	
	oModel := MPFormModel():New('WMSA410', /*bPre*/, /*bPost*/, {|oModel| .t.}/*bCommit*/, /*bCancel*/)
	
	oModel:AddFields('WMSA410S0' , Nil  ,oStructSC9 , /*bPre*/, /*bPost*/, /*bLoad*/)
	
	If IsInCallStack('WMSA410EEN') .Or. IsInCallStack('WMSA410ETR') .Or. IsInCallStack('WMSA410EEM') .Or.;
		IsInCallStack('WMS410EEN2') .Or. IsInCallStack('WMS410ETR2') .Or. IsInCallStack('WMS410EEM2')
	
		// Campos Virtuais
		// Enderecamento - D00
		oStructD00:SetProperty('D00_NOPEND',MODEL_FIELD_INIT,{|| POSICIONE('DCD',1,xFilial('DCD')+D00->D00_OPEEND,'DCD_NOMFUN')})
		oStructD00:SetProperty('D00_NOPETR',MODEL_FIELD_INIT,{|| POSICIONE('DCD',1,xFilial('DCD')+D00->D00_OPEDOC,'DCD_NOMFUN')})
		oStructD00:SetProperty('D00_NOPEMB',MODEL_FIELD_INIT,{|| POSICIONE('DCD',1,xFilial('DCD')+D00->D00_OPEEMB,'DCD_NOMFUN')})
	
		If D00->(FieldPos("D00_TIPEMB")) > 0
			oStructD00:AddField(buscarSX3('D00_TIPEMB',,aColsSX3) ,aColsSX3[1], 'TIPOEMB', 'C',20,0,,,,.T.,{|| WMSV410TPE()},,,.T.) // TIPOEMB
			oStructD00:SetProperty('D00_TIPEMB',MVC_VIEW_PICT,'@BMP')
		EndIf
	
		oModel:AddGrid( '410D00', 'WMSA410S0'  , oStructD00, /*bLinePre*/ , /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*bLoad*/ )
		oModel:SetRelation( '410D00', {{'D00_FILIAL',"xFilial('D00')"},{'D00_CARGA','(cAliasIni)->CARGA'},{'D00_PEDIDO','(cAliasIni)->PEDIDO'}} , D00->( IndexKey(1) ) )
		oModel:GetModel( '410D00' ):SetDescription(STR0019) // Endereçamento
	
		If IsInCallStack('WMS410EEN2') .Or. IsInCallStack('WMS410ETR2') .Or. IsInCallStack('WMS410EEM2')
			oModel:GetModel( '410D00' ):SetLoadFilter({{'D00_CODEND' ,"'"+cCodEnd+"'",1}})
		EndIf
	
		oModel:GetModel('410D00'):SetNoInsertLine( .T. )
		oModel:GetModel('410D00'):SetNoDeleteLine( .T. )
		oModel:GetModel('410D00'):SetNoUpdateLine( .T. )
		oModel:GetModel('410D00'):SetOptional( .T. )
	ElseIf IsInCallStack('WMSA410ECF') .Or. IsInCallStack('WMS410EPRO')
	
		oStructD02:SetProperty('D02_DESPRO',MODEL_FIELD_INIT,{|| POSICIONE("SB1",1,xFilial("SB1")+D02->D02_CODPRO,"B1_DESC")})
		// Campo para mostrar Legenda
		oStructD02:AddField(buscarSX3('D02_STATUS',,aColsSX3)  ,aColsSX3[1],'STATUS' , 'C',20,0,,,,.T.,{|| WMSV410STA()},,,.T.) // STATUS
		oStructD02:SetProperty('D02_STATUS',MVC_VIEW_PICT,'@BMP')
	
		oModel:AddGrid( '410D02', 'WMSA410S0'  , oStructD02, /*bLinePre*/ , /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*bLoad*/ )
		oModel:SetRelation( '410D02', {{'D02_FILIAL',"xFilial('D02')"},{'D02_CARGA','(cAliasIni)->CARGA'},{'D02_PEDIDO','(cAliasIni)->PEDIDO'}} , D02->( IndexKey(1) )  )
		oModel:GetModel( '410D02' ):SetDescription(STR0056) // Conferência
	
		If IsInCallStack('WMS410EPRO')
			oModel:GetModel( '410D02' ):SetLoadFilter({{'D02_CODPRO' ,"'"+cCodPro+"'",1},{'D02_LOTE' ,"'"+cLote+"'",1},{'D02_SUBLOT' ,"'"+cSubLot+"'",1}})
		EndIf
	
		oModel:GetModel('410D02'):SetNoInsertLine( .T. )
		oModel:GetModel('410D02'):SetNoDeleteLine( .T. )
		oModel:GetModel('410D02'):SetNoUpdateLine( .T. )
		oModel:GetModel('410D02'):SetOptional( .T. )
	ElseIf IsInCallStack('WMS410EOPE')
	
		// Operadores - D04
		oStructD04:SetProperty('D04_DESPRO',MODEL_FIELD_INIT,{|| POSICIONE("SB1",1,xFilial("SB1")+D04->D04_CODPRO,"B1_DESC")})
		oStructD04:SetProperty('D04_NOMOPE',MODEL_FIELD_INIT,{|| POSICIONE('DCD',1,xFilial('DCD')+D04->D04_CODOPE,'DCD_NOMFUN')})
	
		oModel:AddGrid( '410D04', 'WMSA410S0'  , oStructD04, /*bLinePre*/ , /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*bLoad*/ )
		oModel:SetRelation( '410D04', {{'D04_FILIAL',"xFilial('D04')"},{'D04_CARGA','(cAliasIni)->CARGA'},{'D04_PEDIDO','(cAliasIni)->PEDIDO'}} , D04->( IndexKey(1) )  )
		oModel:GetModel( '410D04' ):SetDescription(STR0054) // Itens Operador
	
		oModel:GetModel( '410D04' ):SetLoadFilter({{'D04_CODOPE' ,"'"+cCodOpe+"'",1}})
	
		oModel:GetModel('410D04'):SetNoInsertLine( .T. )
		oModel:GetModel('410D04'):SetNoDeleteLine( .T. )
		oModel:GetModel('410D04'):SetNoUpdateLine( .T. )
		oModel:GetModel('410D04'):SetOptional( .T. )
	EndIf
	oModel:SetDescription(STR0013) /*Parâmetros*/     // Monitor
	oModel:GetModel("WMSA410S0"):SetDescription(STR0018) // Expedição
	oModel:SetPrimaryKey({"(cAliasIni)->CARGA","(cAliasIni)->PEDIDO"})
	oModel:SetActivate()
Return oModel

//----------------------------------------------------------
// ViewDef
//----------------------------------------------------------
Static Function ViewDef()
Local aColsSX3 := {}
Local oView    := Nil
Local oModel      := FWLoadModel('WMSA410')

Local oStructSC9 := FWFormViewStruct():New()
Local oStructD00 := FWFormStruct(2,'D00')
Local oStructD02 := FWFormStruct(2,'D02')
Local oStructD04 := FWFormStruct(2,'D04')

	// Monta Struct SC9
	oStructSC9:AddField('STATUS'  ,'01','','',Nil,'GET','@BMP',Nil,Nil,.F.,Nil,Nil,Nil,Nil,Nil,.T.)
	oStructSC9:AddField('CARGA'   ,'01',buscarSX3('C9_CARGA'  ,,aColsSX3),aColsSX3[1],Nil,'GET',aColsSX3[2],Nil,Nil,.F.,Nil,Nil,Nil,Nil,Nil,.T.)
	oStructSC9:AddField('PEDIDO'  ,'02',buscarSX3('C9_PEDIDO' ,,aColsSX3),aColsSX3[1],Nil,'GET',aColsSX3[2],Nil,Nil,.F.,Nil,Nil,Nil,Nil,Nil,.T.)
	oStructSC9:AddField('DATALIB' ,'03',buscarSX3('C9_DATALIB',,aColsSX3),aColsSX3[1],Nil,'GET',aColsSX3[2],Nil,Nil,.F.,Nil,Nil,Nil,Nil,Nil,.T.)
	oStructSC9:AddField('NOTA'    ,'04',buscarSX3('C9_NFISCAL',,aColsSX3),aColsSX3[1],Nil,'GET',aColsSX3[2],Nil,Nil,.F.,Nil,Nil,Nil,Nil,Nil,.T.)
	oStructSC9:AddField('SERIE'   ,'05',buscarSX3('C9_SERIENF',,aColsSX3),aColsSX3[1],Nil,'GET',aColsSX3[2],Nil,Nil,.F.,Nil,Nil,Nil,Nil,Nil,.T.)
	oStructSC9:AddField('ENDPAD'  ,'06',buscarSX3('C9_ENDPAD' ,,aColsSX3),aColsSX3[1],Nil,'GET',aColsSX3[2],Nil,Nil,.F.,Nil,Nil,Nil,Nil,Nil,.T.)
	
	oStructD00:RemoveField('D00_FILIAL')
	oStructD00:RemoveField('D00_OPEEND')
	oStructD00:RemoveField('D00_OPEDOC')
	oStructD00:RemoveField('D00_OPEEMB')
	oStructD02:RemoveField('D02_FILIAL')
	oStructD04:RemoveField('D04_FILIAL')
	oStructD04:RemoveField('D04_CODOPE')
	
	oStructD02:AddField('STATUS','01','' ,'',Nil,'GET','@BMP',Nil,Nil,.F.,Nil,Nil,Nil,Nil,Nil,.T.)
	
	oView := FWFormView():New()
	oView:SetModel(oModel)
	
	oView:CreateHorizontalBox( 'MASTER' , 0,/*cIDOwner*/,/*lFixPixel*/,/*cIDFolder*/,/*cIDSheet*/ )
	oView:CreateHorizontalBox('DETAIL', 100)
	
	oView:AddField('WMSA410S0' ,oStructSC9)
	
	oView:CreateFolder('IDFOLDER','DETAIL')
	If IsInCallStack('WMSA410EEN') .Or. IsInCallStack('WMSA410ETR') .Or. IsInCallStack('WMSA410EEM') .Or.;
		IsInCallStack('WMS410EEN2') .Or. IsInCallStack('WMS410ETR2') .Or. IsInCallStack('WMS410EEM2')
	
		oView:AddSheet('IDFOLDER','IDSHEET01',STR0019) // Endereçamento
		oView:CreateHorizontalBox('DETAIL_1', 100,,,'IDFOLDER', 'IDSHEET01')
		oView:AddGrid('410D00', oStructD00)
		oView:SetOnlyView('410D00')
		oView:SetOwnerView('410D00', 'DETAIL_1')
	ElseIf IsInCallStack('WMSA410ECF') .Or. IsInCallStack('WMS410EPRO')
		oView:AddSheet('IDFOLDER','IDSHEET01',STR0056) // Conferencia
		oView:CreateHorizontalBox('DETAIL_1', 100,,,'IDFOLDER', 'IDSHEET01')
		oView:AddGrid('410D02', oStructD02)
		oView:SetOnlyView('410D02')
		oView:SetOwnerView('410D02', 'DETAIL_1')
	ElseIf IsInCallStack('WMS410EOPE')
		oView:AddSheet('IDFOLDER','IDSHEET01',STR0054) // Itens Operador
		oView:CreateHorizontalBox('DETAIL_1', 100,,,'IDFOLDER', 'IDSHEET01')
		oView:AddGrid('410D04', oStructD04)
		oView:SetOnlyView('410D04')
		oView:SetOwnerView('410D04', 'DETAIL_1')
	EndIf
	
	oView:SetOwnerView('WMSA410S0','MASTER')
	
	oView:SetUseCursor(.F.)
Return oView

//----------------------------------------------------------
// Monta tabela temporaria com os dados do browse inicial
//----------------------------------------------------------
Static Function WMSA410STA(lIni,lFiltro)
Local cAliasQry   := GetNextAlias()
Local aBrwIni     := {}
Local aCamposIni  := {}
Local aAreaD00    := D00->(GetArea())
Local cSituacao   := ""
Local lEnderOk    := .T. // Enderecamento Ok
Local lEmbOk      := .T. // Embarque Realizado
Local lTransOk    := .T. // Transferencia Realizada
Local lAguardTrans:= .T. // Aguardando Transferencia

Default lFiltro   := .F.

	cQuery := "SELECT D00.R_E_C_N_O_ RECD00,SC9.C9_FILIAL,SC9.C9_CARGA,SC9.C9_PEDIDO,SC9.C9_NFISCAL,SC9.C9_SERIENF,"
	cQuery +=       " SC9.C9_DATALIB,SC9.C9_ENDPAD,D04.D04_CODOPE,SC9.C9_BLWMS,SC9.C9_IDDCF,D01.R_E_C_N_O_ RECD01,DCS.R_E_C_N_O_ RECDCS"
	cQuery +=  " FROM "+RetSQLName("SC9")+" SC9"
	cQuery +=  " LEFT JOIN "+RetSQLName("D00")+" D00"
	cQuery +=    " ON D00.D00_FILIAL = '"+xFilial("D00")+"'"
	cQuery +=   " AND D00.D00_CARGA  = SC9.C9_CARGA"
	cQuery +=   " AND D00.D00_PEDIDO = SC9.C9_PEDIDO"
	cQuery +=   " AND D00.D_E_L_E_T_ = ' '"
	cQuery +=  " LEFT JOIN "+RetSQLName("D01")+" D01"
	cQuery +=    " ON D01.D01_FILIAL = '"+xFilial("D01")+"'"
	cQuery +=   " AND D01.D01_CARGA  = SC9.C9_CARGA"
	cQuery +=   " AND D01.D01_PEDIDO = SC9.C9_PEDIDO"
	cQuery +=   " AND D01.D_E_L_E_T_ = ' '"
	cQuery +=  " LEFT JOIN "+RetSQLName("DCS")+" DCS"
	cQuery +=    " ON DCS.DCS_FILIAL = '"+xFilial("DCS")+"'"
	cQuery +=   " AND DCS.DCS_CARGA  = SC9.C9_CARGA"
	cQuery +=   " AND DCS.DCS_PEDIDO = SC9.C9_PEDIDO"
	cQuery +=   " AND DCS.D_E_L_E_T_ = ' '"
	cQuery +=  " LEFT JOIN "+RetSQLName("D04")+" D04"
	cQuery +=    " ON D04.D04_FILIAL = '"+xFilial("D04")+"'"
	cQuery +=   " AND D04.D04_CARGA  = SC9.C9_CARGA"
	cQuery +=   " AND D04.D04_PEDIDO = SC9.C9_PEDIDO"
	cQuery +=   " AND D04.D_E_L_E_T_ = ' '"
	cQuery += " WHERE SC9.C9_FILIAL  = '"+xFilial("SC9")+"' AND SC9.D_E_L_E_T_ = ' ' "
	If lFiltro
		If !Empty(MV_PAR02)
			cQuery += "AND SC9.C9_CARGA BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"' "
		EndIf
		If !Empty(MV_PAR04)
			cQuery += "AND SC9.C9_PEDIDO BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"' "
		EndIf
		If !Empty(MV_PAR06)
			cQuery += "AND SC9.C9_DATALIB BETWEEN '"+DtoS(MV_PAR05)+"' AND '"+DtoS(MV_PAR06)+"' "
		EndIf
	EndIf
	cQuery += " ORDER BY D00.D00_CARGA,D00.D00_PEDIDO,D00.D00_CODDOC,D00.D00_OPEEMB"
	
	cQuery := ChangeQuery(cQuery)
	DBUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasQry,.F.,.T.)
	
	TCSETFIELD( cAliasQry,'C9_DATALIB','D')
	
	While !(cAliasQry)->( Eof() )
	
		cSituacao := ""
	
		If !Empty((cAliasQry)->RECD00)
	
			dbSelectArea("D00")
			D00->(dbSetOrder(1))
			D00->(dbGoto((cAliasQry)->RECD00))
	
			lEnderOk    := .T. // Enderecamento Ok
			lEmbOk      := .T. // Embarque Realizado
			lTransOk    := .T. // Transferencia Realizada
			lAguardTrans:= .T. // Aguardando Transferencia
			While !Eof() .And. D00->D00_FILIAL == xFilial("D00") .And. D00->D00_CARGA == (cAliasQry)->C9_CARGA ;
							.And. D00->D00_PEDIDO == (cAliasQry)->C9_PEDIDO
				If Empty(D00->D00_CODDOC)
					lEnderOk := .F.
				Else
					lAguardTrans := .F.
				EndIf
				If Empty(D00->D00_OPEEMB)
					lEmbOk := .F.
				Else
					lTransOk := .F.
				EndIf
	
				D00->(dbSkip())
			EndDo
	
			If lEnderOk  // 1.1)  Se todos os registros da tabela D00 para a carga/pedido estiverem com o campo D00_CODDOC preenchido:
					If lEmbOk // 1.1.1)   Se todos os registros da tabela D00 para a carga/pedido estiverem com o campo D00_OPEEMB preenchido:
						cSituacao := "8" // Considerar a situação Embarque Realizado.
					EndIf
					If lTransOk // 1.1.2) Se todos os registros da tabela D00 para a carga/pedido estiverem com o campo D00_OPEEMB em branco:
						cSituacao := "6" // Considerar a situação Transferência Realizada.
					EndIf
					If !lEmbOk .And. !lTransOk //1.1.3) Se alguns registros da tabela D00 para a carga/pedido estiverem com o campo D00_OPEEMB em branco e outros estiverem preenchidos:
						cSituacao := "7" //  Considerar a situação Embarque em Andamento.
					EndIf
			EndIf
	
			If lAguardTrans // 1.2)  Se todos os registros da tabela D00 para a carga/pedido estiverem com o campo D00_CODDOC em branco:
				cSituacao := "4" // Considerar a situação Aguardando Transferência.
				EndIf
				If !lEnderOk .And. !lAguardTrans // 1.3)   Se alguns registros da tabela D00 para a carga/pedido estiverem com o campo D00_CODDOC em branco e outros estiverem preenchidos:
				cSituacao := "5" // Considerar a situação Transferência em Andamento.
				EndIf
	
		Else // 2)   Se não existir registro na tabela D00 para a carga/pedido:
			If !Empty((cAliasQry)->RECD01) // 2.1)  Se existir algum registro na tabela D01 para a carga/pedido:
				dbSelectArea("D01")
				D01->(dbSetOrder(1))
				D01->(dbGoto((cAliasQry)->RECD01))
				If D01->D01_STATUS == "1"   // 2.1.1)   Se o campo D01_STATUS estiver igual a "1":
					If Empty((cAliasQry)->C9_NFISCAL) .And. Empty((cAliasQry)->C9_SERIENF) // 2.1.1.1) Se os campos C9_NFISCAL e C9_SERIENF estiverem em branco:
						cSituacao := "1" // Considerar a situação Pendente.
					ElseIf !Empty((cAliasQry)->C9_NFISCAL) .And. !Empty((cAliasQry)->C9_SERIENF) // 2.1.1.2) Se os campos C9_NFISCAL e C9_SERIENF estiverem preenchidos:
						cSituacao := "9" // Considerar a situação Faturamento Realizado.
					EndIf
				ElseIf D01->D01_STATUS == "2" // 2.1.2) Se o campo D01_STATUS estiver igual a "2":
						cSituacao := "2" // Considerar a situação Conferência em Andamento.
				ElseIf D01->D01_STATUS == "3" // 2.1.3) Se o campo D01_STATUS estiver igual a "3":
						If !Empty((cAliasQry)->RECDCS)  // 2.1.3.1) Se existir algum registro na tabela DCS para a carga/pedido:
							dbSelectArea("DCS")
						DCS->(dbSetOrder(1))
						DCS->(dbGoto((cAliasQry)->RECDCS))
						If DCS->DCS_STATUS == "1" // 2.1.3.1.1) Se o campo DCS_STATUS estiver igual a "1":
							cSituacao := "B" // Considerar a situação Conferência em Andamento.
						ElseIf DCS->DCS_STATUS == "2" //2.1.3.1.2) Se o campo DCS_STATUS estiver igual a "2":
							cSituacao := "C" // Considerar a situação Conferência em Andamento.
						ElseIf DCS->DCS_STATUS == "3"  //2.1.3.1.3) Se o campo DCS_STATUS estiver igual a "3":
							If Empty((cAliasQry)->C9_NFISCAL) .And. Empty((cAliasQry)->C9_SERIENF) // 2.1.3.1.3.1) Se os campos C9_NFISCAL e C9_SERIENF estiverem em branco:
								If (cAliasQry)->C9_BLWMS $ "05|06|07"
									cSituacao := "A" // Considerar a situação Liberado p/ Faturamento.
								Else
									cSituacao := "3" // Considerar a situação Conferência Realizada.
								EndIf
							ElseIf !Empty((cAliasQry)->C9_NFISCAL) .And. !Empty((cAliasQry)->C9_SERIENF) // 2.1.3.1.3.2) Se os campos C9_NFISCAL e C9_SERIENF estiverem preenchidos:
								cSituacao := "9" // Considerar a situação Faturamento Realizado.
							EndIf
						EndIf
					Else // 2.1.3.2) Se não existir registro na tabela DCS para a carga/pedido:
						If Empty((cAliasQry)->C9_NFISCAL) .And. Empty((cAliasQry)->C9_SERIENF) // 2.1.3.2.1) Se os campos C9_NFISCAL e C9_SERIENF estiverem em branco:
							If (cAliasQry)->C9_BLWMS $ "05|06|07"
								cSituacao := "A" // Considerar a situação Liberado p/ Faturamento.
							Else
								cSituacao := "3" // Considerar a situação Conferência Realizada.
							EndIf
						ElseIf !Empty((cAliasQry)->C9_NFISCAL) .And. !Empty((cAliasQry)->C9_SERIENF) // 2.1.3.2.2) Se os campos C9_NFISCAL e C9_SERIENF estiverem preenchidos:
							cSituacao := "9" // Considerar a situação Faturamento Realizado.
						EndIf
					EndIf
				EndIf
			Else // 2.2) Se não existir registro na tabela D01 para a carga/pedido:
				If !Empty((cAliasQry)->RECDCS) // 2.2.1) Se existir algum registro na tabela DCS para a carga/pedido:
					dbSelectArea("DCS")
					DCS->(dbSetOrder(1))
					DCS->(dbGoto((cAliasQry)->RECDCS))
					If DCS->DCS_STATUS == "1" // 2.2.1.1) Se o campo DCS_STATUS estiver igual a "1":
						If Empty((cAliasQry)->C9_NFISCAL) .And. Empty((cAliasQry)->C9_SERIENF) // 2.2.1.1.1) Se os campos C9_NFISCAL e C9_SERIENF estiverem em branco:
							cSituacao := "B" // Considerar a situação Pendente.
						ElseIf !Empty((cAliasQry)->C9_NFISCAL) .And. !Empty((cAliasQry)->C9_SERIENF) // 2.2.1.1.2) Se os campos C9_NFISCAL e C9_SERIENF estiverem preenchidos:
							cSituacao := "9" // Considerar a situação Faturamento Realizado.
						EndIf
					ElseIf DCS->DCS_STATUS == "2" // 2.2.1.2) Se o campo DCS_STATUS estiver igual a "2":
						cSituacao := "C" // Considerar a situação Conferência em Andamento.
					ElseIf DCS->DCS_STATUS == "3"  // 2.2.1.3) Se o campo DCS_STATUS estiver igual a "3":
						If Empty((cAliasQry)->C9_NFISCAL) .And. Empty((cAliasQry)->C9_SERIENF) // 2.2.1.3.1) Se os campos C9_NFISCAL e C9_SERIENF estiverem em branco:
							If (cAliasQry)->C9_BLWMS $ "05|06|07"
								cSituacao := "A" // Considerar a situação Liberado p/ Faturamento.
							Else
								cSituacao := "3" // Considerar a situação Conferência Realizada.
							EndIf
						ElseIf !Empty((cAliasQry)->C9_NFISCAL) .And. !Empty((cAliasQry)->C9_SERIENF) // 2.2.1.3.2) Se os campos C9_NFISCAL e C9_SERIENF estiverem preenchidos:
							cSituacao := "9" // Considerar a situação Faturamento Realizado.
						EndIf
					EndIf
				Else // 2.2.2) Se não existir registro na tabela DCS para a carga/pedido:
					If Empty((cAliasQry)->C9_NFISCAL) .And. Empty((cAliasQry)->C9_SERIENF) // 2.2.2.1) Se os campos C9_NFISCAL e C9_SERIENF estiverem em branco:
						cSituacao := "1" // Considerar a situação Pendente.
					ElseIf !Empty((cAliasQry)->C9_NFISCAL) .And. !Empty((cAliasQry)->C9_SERIENF) // 2.2.2.2) Se os campos C9_NFISCAL e C9_SERIENF estiverem preenchidos:
						cSituacao := "9" // Considerar a situação Faturamento Realizado.
					EndIf
				EndIf
			EndIf
		EndIf
	
		If !Empty(cSituacao)
			If Ascan(aBrwIni,{|x|x[1]+x[2]+x[3] == (cAliasQry)->C9_FILIAL + (cAliasQry)->C9_CARGA + (cAliasQry)->C9_PEDIDO }) = 0
				aAdd(aBrwIni,{(cAliasQry)->C9_FILIAL,  (cAliasQry)->C9_CARGA,  (cAliasQry)->C9_PEDIDO,;
								(cAliasQry)->C9_DATALIB,   (cAliasQry)->C9_NFISCAL,   (cAliasQry)->C9_SERIENF,;
								(cAliasQry)->C9_ENDPAD, cSituacao,              (cAliasQry)->D04_CODOPE})
			EndIf
		EndIf
	
		(cAliasQry)->(DBSkip())
	EndDo
	(cAliasQry)->( DBCloseArea() )
	
	buscarSX3('C9_FILIAL',,aColsSX3)
	AAdd(aCamposIni,{'FILIAL' ,'C',aColsSX3[3],aColsSX3[4]})
	
	buscarSX3('C9_CARGA',,aColsSX3)
	AAdd(aCamposIni,{'CARGA' ,'C',aColsSX3[3],aColsSX3[4]})
	
	buscarSX3('C9_PEDIDO',,aColsSX3)
	AAdd(aCamposIni,{'PEDIDO' ,'C',aColsSX3[3],aColsSX3[4]})
	
	buscarSX3('C9_DATALIB',,aColsSX3)
	AAdd(aCamposIni,{'DATALIB' ,'D',aColsSX3[3],aColsSX3[4]})
	
	buscarSX3('C9_NFISCAL',,aColsSX3)
	AAdd(aCamposIni,{'NOTA' ,'C',aColsSX3[3],aColsSX3[4]})
	
	buscarSX3('C9_SERIENF',,aColsSX3)
	AAdd(aCamposIni,{'SERIE' ,'C',aColsSX3[3],aColsSX3[4]})
	
	buscarSX3('C9_ENDPAD',,aColsSX3)
	AAdd(aCamposIni,{'ENDPAD' ,'C',aColsSX3[3],aColsSX3[4]})
	
	AAdd(aCamposIni,{'STATUS' ,'C',1,0})
	
	buscarSX3('D04_CODOPE',,aColsSX3)
	AAdd(aCamposIni,{'CODOPE' ,'C',aColsSX3[3],aColsSX3[4]})
	
	If lIni
		cAliasIni := criaTabTmp(aCamposIni,{'CARGA+PEDIDO+NOTA'},cAliasIni)
		cAliasIni := MntCargDad(cAliasIni,aBrwIni,aCamposIni)
	Else
		cCarga := (cAliasIni)->CARGA
		cPedido:= (cAliasIni)->PEDIDO
		cNota  := (cAliasIni)->NOTA
	
		dbSelectArea(cAliasIni)
		(cAliasIni)->(dbSetOrder(1))
		ZAP
		cAliasIni := MntCargDad(cAliasIni,aBrwIni,aCamposIni)
		// reposiciona no registro que estava focado
		dbSelectArea(cAliasIni)
		(cAliasIni)->(dbSetOrder(1))
		dbSeek(cCarga+cPedido+cNota)
	EndIf
	RestArea(aAreaD00)
Return .T.

//----------------------------------------------------------
/*/{Protheus.doc} WMS410INIB
Funcao chamada pelo dicionario(x3_inibrw) para carregar data

@author  Evaldo Cevinscki Jr.
@version P12
@Since   05/09/12
@version 1.0
/*/
//----------------------------------------------------------
Function WMS410INIB(cAlias)
Local dRet := CtoD("  /  /  ")
	If cAlias == "D02"
		dRet  := Posicione("SB8",5,xFilial("SB8")+D02->(D02_CODPRO+D02_LOTE+D02_SUBLOT),"B8_DTVALID")
	ElseIf cAlias == "D04"
		dRet  := Posicione("SB8",5,xFilial("SB8")+D04->(D04_CODPRO+D04_LOTE+D04_SUBLOT),"B8_DTVALID")
	EndIf
Return dRet

//----------------------------------------------------------
/*/{Protheus.doc} WMSA410EEN
Estorna Enderecamento a partir do browse inicial

@author  Evaldo Cevinscki Jr.
@version P12
@Since   05/09/12
@version 1.0
/*/
//----------------------------------------------------------
Function WMSA410EEN()
Local i     := 0
Local aRegs := {}
Local lOk      := .F.
Local aAreaD00:= D00->(GetArea())
Local aAreaIni:= (cAliasIni)->(GetArea())
	dbSelectArea("D00")
	dbSetOrder(1)
	If dbSeek(xFilial("D00")+(cAliasIni)->CARGA+(cAliasIni)->PEDIDO)
		lExclui := .T.
		While !Eof() .And. D00->D00_FILIAL == xFilial("D00") .And. D00->D00_CARGA == (cAliasIni)->CARGA .And. D00->D00_PEDIDO == (cAliasIni)->PEDIDO
			If Empty(D00->D00_CODDOC) .And. Empty(D00->D00_OPEEMB)
				aAdd(aRegs,{D00->D00_CARGA,D00->D00_PEDIDO,D00->D00_CODEND,If(lCODVOL,D00->D00_CODVOL,'')})
			Else
				lExclui := .F.
				Help( ,, STR0030,, STR0031, 1, 0 ) // Help // Estorno não permitido, transferencia ou embarque já iniciado!
				Exit
			EndIf
			D00->(dbSkip())
		EndDo
		If lExclui
			RestArea(aAreaD00)
			FWExecView(STR0045, 'WMSA410', 5, , { || lOk := .T. },{|| RefreshBrw()},,,{ || .T. } ) // Estorna Endereçamento
			If lOk
				Begin Transaction
					For i:= 1 to Len(aRegs)
						WMS410EST(2,aRegs[i][1],aRegs[i][2],aRegs[i][3],aRegs[i][4])
					Next i
				End Transaction
			EndIf
		EndIf
	Else
		Help( ,, STR0030,, STR0032, 1, 0 ) // Help // Não há endereçamento a ser estornado!
	EndIf
	RestArea(aAreaD00)
	RestArea(aAreaIni)
Return Nil

//----------------------------------------------------------
/*/{Protheus.doc} WMSA410ETR
Estorna Transferencia a partir do browse inicial

@author  Evaldo Cevinscki Jr.
@version P12
@Since   05/09/12
@version 1.0
/*/
//----------------------------------------------------------
Function WMSA410ETR()
Local i     := 0
Local aRegs := {}
Local lOk      := .F.
Local aAreaD00:= D00->(GetArea())
	dbSelectArea("D00")
	dbSetOrder(1)
	If dbSeek(xFilial("D00")+(cAliasIni)->CARGA+(cAliasIni)->PEDIDO)
		lEstorna := .T.
		While !Eof() .And. D00->D00_FILIAL == xFilial("D00") .And. D00->D00_CARGA == (cAliasIni)->CARGA .And. D00->D00_PEDIDO == (cAliasIni)->PEDIDO
			If Empty(D00->D00_OPEEMB)
				If !Empty(D00->D00_CODDOC)
					aAdd(aRegs,{D00->D00_CARGA,D00->D00_PEDIDO,D00->D00_CODEND,If(lCODVOL,D00->D00_CODVOL,'')})
				EndIf
			Else
				lEstorna := .F.
				Help( ,, STR0030,, STR0033, 1, 0 ) // Help // Estorno não permitido, embarque já iniciado!
				Exit
			EndIf
			D00->(dbSkip())
		EndDo
		If lEstorna
			If Len(aRegs) > 0
				RestArea(aAreaD00)
				FWExecView(STR0046, 'WMSA410', 5, , { || lOk := .T. },{|| RefreshBrw()},,,{ || .T. } ) // Estorna Transferência
				If lOk
					Begin Transaction
						For i:= 1 to Len(aRegs)
							WMS410EST(3,aRegs[i][1],aRegs[i][2],aRegs[i][3],aRegs[i][4])
						Next i
					End Transaction
				EndIf
			Else
				Help( ,, STR0030,, STR0034, 1, 0 )      // Help // Não há transferência a ser estornada!
			EndIf
		EndIf
	Else
		Help( ,, STR0030,, STR0034, 1, 0 ) // Help // Não há transferência a ser estornada!
	EndIf
	RestArea(aAreaD00)
Return .T.

//----------------------------------------------------------
/*/{Protheus.doc} WMSA410EEM
Estorna Embarque a partir do browse inicial

@author  Evaldo Cevinscki Jr.
@version P12
@Since   05/09/12
@version 1.0
/*/
//----------------------------------------------------------
Function WMSA410EEM()
Local i        := 0
Local aRegs    := {}
Local lOk      := .F.
Local lRet     := .T.
Local aAreaD00 := D00->(GetArea())
	dbSelectArea("D00")
	dbSetOrder(1)
	If dbSeek(xFilial("D00")+(cAliasIni)->CARGA+(cAliasIni)->PEDIDO)
		While !Eof() .And. D00->D00_FILIAL == xFilial("D00") .And. D00->D00_CARGA == (cAliasIni)->CARGA .And. D00->D00_PEDIDO == (cAliasIni)->PEDIDO
			If !Empty(D00->D00_OPEEMB)
				aAdd(aRegs,{D00->D00_CARGA,D00->D00_PEDIDO,D00->D00_CODEND,If(lCODVOL,D00->D00_CODVOL,'')})
			EndIf
			D00->(dbSkip())
		EndDo
	
		If Len(aRegs) > 0
			RestArea(aAreaD00)
			FWExecView(STR0047, 'WMSA410', 5, , { || lOk := .T. },{|| RefreshBrw()},,,{ || .T. } ) // Estorna Embarque
			If lOk
				Begin Transaction
					For i:= 1 to Len(aRegs)
						WMS410EST(4,aRegs[i][1],aRegs[i][2],aRegs[i][3],aRegs[i][4])
					Next i
				End Transaction
			EndIf
		Else
			Help( ,, STR0030,, STR0035, 1, 0 )      // Help // Não há embarque a ser estornado!
			lRet := .F.
		EndIf
	Else
		Help( ,, STR0030,, STR0035, 1, 0 ) // Help // Não há embarque a ser estornado!
		lRet := .F.
	EndIf
	RestArea(aAreaD00)
Return lRet

//----------------------------------------------------------
/*/{Protheus.doc} WMSA410ECF
Estorna Conferencia a partir do browse inicial

@author  Evaldo Cevinscki Jr.
@version P12
@Since   05/09/12
@version 1.0
/*/
//----------------------------------------------------------
Function WMSA410ECF()
Local aAreaAnt  := GetArea()
Local aAreaD02  := D02->(GetArea())
Local aAreaD04  := D04->(GetArea())
Local lOk       := .F.
Local cQuery    := ""
Local cAliasQry := GetNextAlias()

	cQuery := "SELECT D01A.R_E_C_N_O_ RECNOD01"
	cQuery +=  " FROM "+RetSqlName('D01')+" D01A"
	cQuery += " WHERE D01A.D01_FILIAL = '"+xFilial('D01')+"'"
	cQuery +=   " AND D01A.D01_CARGA  = '"+(cAliasIni)->CARGA+"'"
	cQuery +=   " AND D01A.D01_PEDIDO = '"+(cAliasIni)->PEDIDO+"'"
	cQuery +=   " AND D01A.D_E_L_E_T_ = ' '"
	cQuery +=   " AND D01A.D01_CODEXP = (SELECT MAX(D01B.D01_CODEXP)" 
	cQuery +=                           " FROM "+RetSqlName('D01')+" D01B"
	cQuery +=                          " WHERE D01B.D01_FILIAL = D01A.D01_FILIAL"
	cQuery +=                            " AND D01B.D01_CARGA  = D01A.D01_CARGA"
	cQuery +=                            " AND D01B.D01_PEDIDO = D01A.D01_PEDIDO"
	cQuery +=                            " AND D01B.D_E_L_E_T_ = ' ')"
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.F.,.T.)
	If !(cAliasQry)->(Eof())
		// Posiciona no registro de conferência correspondente
		D01->(DbGoTo((cAliasQry)->RECNOD01))
		If D01->D01_STATUS $ '23'
			// Executa a view para confirmar o estorno da conferência
			FWExecView(STR0048, 'WMSA410', 5, , { || lOk := .T. },{|| RefreshBrw()},,,{ || .T. } ) // Estorna Conferência
			If lOk
				Begin Transaction
					// Estorna conferência de carga/pedido
					D01->(DbGoTo((cAliasQry)->RECNOD01))
					RecLock("D01",.F.)
					D01->D01_QTCONF := 0
					D01->D01_STATUS := "1"
					D01->(MsUnlock())
					// Estorna produtos na conf. de carga/pedido
					D02->(DbSetOrder(1)) // D02_FILIAL+D02_CODEXP+D02_CARGA+D02_PEDIDO...
					D02->(DbSeek(xFilial("D02")+D01->D01_CODEXP+D01->D01_CARGA+D01->D01_PEDIDO))
					While !D02->(Eof()) .And.;
							D02->D02_FILIAL+D02->D02_CODEXP+D02->D02_CARGA+D02->D02_PEDIDO == D01->D01_FILIAL+D01->D01_CODEXP+D01->D01_CARGA+D01->D01_PEDIDO
						RecLock("D02",.F.)
						D02->D02_STATUS := "1"
						D02->D02_QTCONF := 0
						D02->(MsUnlock())
						D02->(DbSkip())
					EndDo
					// Estorna operadores na conf. de carga/pedido
					D03->(DbSetOrder(1)) // D03_FILIAL+D03_CODEXP+D03_CARGA+D03_PEDIDO+D03_CODOPE
					D03->(DbSeek(xFilial('D03')+D01->D01_CODEXP+D01->D01_CARGA+D01->D01_PEDIDO))
					While !D03->(Eof()) .And.;
							D03->D03_FILIAL+D03->D03_CODEXP+D03->D03_CARGA+D03->D03_PEDIDO == D01->D01_FILIAL+D01->D01_CODEXP+D01->D01_CARGA+D01->D01_PEDIDO
						RecLock("D03",.F.)
						D03->(DbDelete())
						D03->(MsUnlock())
						D03->(DbSkip())
					EndDo
					// Estorna produtos por operador na conf. de carga/pedido
					D04->(DbSetOrder(1)) // D04_FILIAL+D04_CODEXP+D04_CARGA+D04_PEDIDO...
					D04->(DbSeek(xFilial("D04")+D01->D01_CODEXP+D01->D01_CARGA+D01->D01_PEDIDO))
					While !D04->(Eof()) .And.;
							D04->D04_FILIAL+D04->D04_CODEXP+D04->D04_CARGA+D04->D04_PEDIDO == D01->D01_FILIAL+D01->D01_CODEXP+D01->D01_CARGA+D01->D01_PEDIDO
						RecLock("D04",.F.)
						D04->(DbDelete())
						D04->(MsUnlock())
						D04->(DbSkip())
					EndDo
					// Se a liberação do pedido é manual ou via conf. expedição
					If D01->D01_LIBPED $ '34'
						SC9->(DbSetOrder(1)) // C9_FILIAL+C9_PEDIDO+C9_ITEM+C9_SEQUEN+C9_PRODUTO
						SC9->(DbSeek(xFilial('SC9')+D01->D01_PEDIDO))
						While !SC9->(Eof()) .And. SC9->C9_FILIAL+SC9->C9_PEDIDO == D01->D01_FILIAL+D01->D01_PEDIDO
							// Só coloca bloqueio WMS no que não foi faturado
							If Empty(SC9->C9_NFISCAL)
								RecLock("SC9",.F.)
								If     SC9->C9_BLWMS == "05"
									SC9->C9_BLWMS := "01"
								ElseIf SC9->C9_BLWMS == "06"
									SC9->C9_BLWMS := "02"
								ElseIf SC9->C9_BLWMS == "07"
									SC9->C9_BLWMS := "03"
								EndIf
								SC9->(MsUnlock())
							EndIf
							SC9->(DbSkip())
						EndDo
					EndIf
				End Transaction
				WmsMessage(STR0078)
			EndIf
		Else
			Help( ,, STR0030,, STR0036, 1, 0 )   // Help // Status da conferência não permite o estorno!
		EndIf
	Else
		Help( ,, STR0030,, STR0037, 1, 0 )      // Help // Não há conferência a ser estornada!
	EndIf
	(cAliasQry)->(DbCloseArea())

RestArea(aAreaD04)
RestArea(aAreaD02)
RestArea(aAreaAnt)
Return .T.

//----------------------------------------------------------
/*/{Protheus.doc} WMS410EEN2
Estorna Enderecamento a partir do folder Endereçamento

@author  Evaldo Cevinscki Jr.
@version P12
@Since   05/09/12
@version 1.0
/*/
//----------------------------------------------------------
Function WMS410EEN2()
Local lOk      := .F.
Local aAreaD00:= D00->(GetArea())
	dbSelectArea("D00")
	dbSetOrder(1)
	If dbSeek(xFilial("D00")+D00->D00_CARGA+D00->D00_PEDIDO+D00->D00_CODEND+If(lCODVOL,D00->D00_CODVOL,''))
		If Empty(D00->D00_CODDOC) .And. Empty(D00->D00_OPEEMB)
			FWExecView(STR0045, 'WMSA410', 5, , { || lOk := .T. },{|| RefreshBrw()},,,{ || .T. } ) // Estorna Conferência
			// query para filtrar pelo codigo do volume quando for informando, fazendo um While para deletar todos os pedidos do volume
			If lOk
					WMS410EST(1,D00->D00_CARGA,D00->D00_PEDIDO,D00->D00_CODEND,If(lCODVOL,D00->D00_CODVOL,''))
			EndIf
		Else
			Help( ,, STR0030,, STR0031, 1, 0 ) // Help // Estorno não permitido, transferencia ou embarque já iniciado!
		EndIf
	Else
		Help( ,, STR0030,, STR0038, 1, 0 ) // Help // Endereçamento não encontrado!
	EndIf
	RestArea(aAreaD00)
Return .T.

//----------------------------------------------------------
/*/{Protheus.doc} WMS410ETR2
Estorna Transferencia a partir do folder Enderecamento

@author  Evaldo Cevinscki Jr.
@version P12
@Since   05/09/12
@version 1.0
/*/
//----------------------------------------------------------
Function WMS410ETR2()
Local lOk         := .F.
Local aAreaD00 := D00->(GetArea())
Local nRecnoD00   := 0
	dbSelectArea("D00")
	dbSetOrder(1)
	If dbSeek(xFilial("D00")+D00->D00_CARGA+D00->D00_PEDIDO+D00->D00_CODEND+If(lCODVOL,D00->D00_CODVOL,''))
		If (D00->(FieldPos("D00_TIPEMB")) > 0) .And. (D00->D00_TIPEMB <> "1")
			If Empty(D00->D00_OPEEMB)
				If !Empty(D00->D00_CODDOC)
					nRecnoD00   := D00->(Recno())
					FWExecView(STR0046, 'WMSA410', 5, , { || lOk := .T. },{|| RefreshBrw()},,,{ || .T. } ) // Estorna Transferência
					If lOk
						WMS410EST(3,D00->D00_CARGA,D00->D00_PEDIDO,D00->D00_CODEND,If(lCODVOL,D00->D00_CODVOL,''))
					EndIf
				Else
					Help( ,, STR0030,, STR0034, 1, 0 )     // Help // Não há transferência a ser estornada!
				EndIf
			Else
				Help( ,, STR0030,, STR0033, 1, 0 )     // Help // Estorno não permitido, embarque já iniciado!
			EndIf
		Else
			WMS410EST(1,D00->D00_CARGA,D00->D00_PEDIDO,D00->D00_CODEND,If(lCODVOL,D00->D00_CODVOL,''))
		EndIf
	Else
		Help( ,, STR0030,, STR0034, 1, 0 ) // Help // Não há transferência a ser estornada!
	EndIf
	RestArea(aAreaD00)
Return .T.

//----------------------------------------------------------
/*/{Protheus.doc} WMS410EEM2
Estorna Embarque a partir do folder Enderecamento

@author  Evaldo Cevinscki Jr.
@version P12
@Since   05/09/12
@version 1.0
/*/
//----------------------------------------------------------
Function WMS410EEM2()
Local lOk         := .F.
Local aAreaD00 := D00->(GetArea())
Local nRecnoD00   := 0
	dbSelectArea("D00")
	dbSetOrder(1)
	If dbSeek(xFilial("D00")+D00->D00_CARGA+D00->D00_PEDIDO+D00->D00_CODEND+If(lCODVOL,D00->D00_CODVOL,''))
		If !Empty(D00->D00_OPEEMB)
			nRecnoD00   := D00->(Recno())
			FWExecView(STR0047, 'WMSA410', 5, , { || lOk := .T. },{|| RefreshBrw()},,,{ || .T. } ) // Estorna Embarque
			If lOk
				WMS410EST(4,D00->D00_CARGA,D00->D00_PEDIDO,D00->D00_CODEND,If(lCODVOL,D00->D00_CODVOL,''))
			EndIf
		Else
			Help( ,, STR0030,, STR0035, 1, 0 )      // Help // Não há embarque a ser estornado!
		EndIf
	Else
		Help( ,, STR0030,, STR0035, 1, 0 ) // Help // Não há embarque a ser estornado!
	EndIf
	RestArea(aAreaD00)
Return .T.

//----------------------------------------------------------
/*/{Protheus.doc} WMS410EPRO
Estorna Conf. Produto a partir do folder Conferencia

@author  Evaldo Cevinscki Jr.
@version P12
@Since   05/09/12
@version 1.0
/*/
//----------------------------------------------------------
Function WMS410EPRO()
Local lOk       := .F.
Local aAreaD02  := D02->(GetArea())
Local aAreaD04  := D04->(GetArea())
Local cQuery    := ''
Local cCodOpe   := ''
Local nQtdConf  := 0
Local cAliasD04 := GetNextAlias()
Local cAliasD02 := GetNextAlias()

	// Verifica se o status é 2 ou 3, condição para estorno
	If D02->D02_STATUS $ '23'
		FWExecView(STR0050, 'WMSA410', 5, , { || lOk := .T. },{|| RefreshBrw()},,,{ || .T. } ) // Estorna Produto
		If lOk
			Begin Transaction
				D01->(DbSetOrder(1)) // D01_FILIAL+D01_CODEXP+D01_CARGA+D01_PEDIDO
				D03->(DbSetOrder(1)) // D03_FILIAL+D03_CODEXP+D03_CARGA+D03_PEDIDO+D03_CODOPE
				D04->(DbSetOrder(1)) // D04_FILIAL+D04_CODEXP+D04_CARGA+D04_PEDIDO+D04_CODOPE+D04_PRDORI+D04_CODPRO+D04_LOTE+D04_SUBLOT
				cQuery := "SELECT D04.R_E_C_N_O_ RECNOD04"
				cQuery +=  " FROM "+RetSqlName('D04')+" D04"
				cQuery += " WHERE D04.D04_FILIAL = '"+xFilial('D04')+"'"
				cQuery +=   " AND D04.D04_CODEXP = '"+D02->D02_CODEXP+"'"
				cQuery +=   " AND D04.D04_CARGA  = '"+D02->D02_CARGA+"'"
				cQuery +=   " AND D04.D04_PEDIDO = '"+D02->D02_PEDIDO+"'"
				CqUERY +=   " AND D04.D04_PRDORI = '"+D02->D02_PRDORI+"'"
				cQuery +=   " AND D04.D04_CODPRO = '"+D02->D02_CODPRO+"'"
				cQuery +=   " AND D04.D04_LOTE   = '"+D02->D02_LOTE+"'"
				cQuery +=   " AND D04.D04_SUBLOT = '"+D02->D02_SUBLOT+"'"
				cQuery +=   " AND D04.D_E_L_E_T_ = ' '"
				cQuery := ChangeQuery(cQuery)
				DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasD04,.F.,.T.)
				While !(cAliasD04)->(Eof())
					// Posiciona na D04 correspondente
					D04->(DbGoTo((cAliasD04)->RECNOD04))
					// Guarda código do operador
					cCodOpe := D04->D04_CODOPE
					// Deleta registro da D04
					RecLock('D04',.F.)
					D04->(DbDelete())
					D04->(MsUnlock())
					// Se não tiver mais nenhum registro na tabela D04 para o operador, deleta D03
					If !D04->(DbSeek(xFilial('D04')+D02->D02_CODEXP+D02->D02_CARGA+D02->D02_PEDIDO+cCodOpe))
						If D03->(DbSeek(xFilial('D03')+D02->D02_CODEXP+D02->D02_CARGA+D02->D02_PEDIDO+cCodOpe))
							RecLock('D03',.F.)
							D03->(DbDelete())
							D03->(MsUnlock())
						EndIf
					EndIf
					(cAliasD04)->(DbSkip())
				EndDo
				(cAliasD04)->(DbCloseArea())
				// Guarda a quantidade conferida da D02
				nQtdConf := D02->D02_QTCONF
				// Atualiza quantidade e status da D02
				RecLock('D02',.F.)
				D02->D02_STATUS := '1'
				D02->D02_QTCONF := 0
				D02->(MsUnlock())
				// Verifica se ainda existe alguma D02 em execução
				// ou finalizada para determinar o status da D01
				cQuery := "SELECT 1"
				cQuery +=  " FROM "+RetSqlName('D02')+" D02"
				cQuery += " WHERE D02.D02_FILIAL = '"+xFilial('D02')+"'"
				cQuery +=   " AND D02.D02_CODEXP = '"+D02->D02_CODEXP+"'"
				cQuery +=   " AND D02.D02_CARGA  = '"+D02->D02_CARGA+"'"
				cQuery +=   " AND D02.D02_PEDIDO = '"+D02->D02_PEDIDO+"'"
				cQuery +=   " AND D02.D02_STATUS IN ('2','3')"
				cQuery +=   " AND D02.D02_QTCONF > 0"
				cQuery +=   " AND D02.D_E_L_E_T_ = ' '"
				cQuery := ChangeQuery(cQuery)
				DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasD02,.F.,.T.)
				// Atualiza o status da D01
				If D01->(DbSeek(xFilial('D01')+D02->D02_CODEXP+D02->D02_CARGA+D02->D02_PEDIDO))
					RecLock('D01',.F.)
					If (cAliasD02)->(Eof())
						D01->D01_QTCONF := 0
						D01->D01_STATUS := '1'
					Else
						D01->D01_QTCONF -= nQtdConf
						D01->D01_STATUS := '2'
					EndIf
					D01->(MsUnlock())
				EndIf
				// Trata o bloqueio WMS na liberação do pedido
				If D01->D01_LIBPED $ "34"
					SC9->(DbSetOrder(1)) // C9_FILIAL+C9_PEDIDO+C9_ITEM+C9_SEQUEN+C9_PRODUTO
					SC9->(DbSeek(xFilial("SC9")+D01->D01_PEDIDO))
					While SC9->(!Eof()) .And. (xFilial("SC9")+D01->D01_PEDIDO == SC9->C9_FILIAL+SC9->C9_PEDIDO)
						// Se não é sequência faturada
						If Empty(SC9->C9_NFISCAL)
							RecLock("SC9",.F.)
							If     SC9->C9_BLWMS == "05"
								SC9->C9_BLWMS := "01"
							ElseIf SC9->C9_BLWMS == "06"
								SC9->C9_BLWMS := "02"
							ElseIf SC9->C9_BLWMS == "07"
								SC9->C9_BLWMS := "03"
							EndIf
							SC9->(MsUnlock())
						EndIf
						SC9->(DbSkip())
					 EndDo
				EndIf
				(cAliasD02)->(DbCloseArea())
			End Transaction
		EndIf
	Else
		Help( ,, STR0030,, STR0036, 1, 0 ) // Help // Status da conferência não permite o estorno!
	EndIf

RestArea(aAreaD02)
RestArea(aAreaD04)
Return .T.

//----------------------------------------------------------
/*/{Protheus.doc} WMS410EOPE
Estorna Operadores a partir do folder Operadores

@author  Evaldo Cevinscki Jr.
@version P12
@Since   05/09/12
@version 1.0
/*/
//----------------------------------------------------------
Function WMS410EOPE()
Local aAreaD02  := D02->(GetArea())
Local aAreaD04  := D02->(GetArea())
Local nRecnoD01 := 0
Local lOk       := .F.
Local cCodOpe   := ""
Local cSeekD04  := ""
Local cQuery    := ""
Local cAliasQry := ""

	D01->(DbSetOrder(1)) // D01_FILIAL+D01_CODEXP+D01_CARGA+D01_PEDIDO
	If D01->(DbSeek(xFilial('D01')+D04->D04_CODEXP+D04->D04_CARGA+D04->D04_PEDIDO))
		If D01->D01_STATUS $ '23'
			nRecnoD01 := D01->(Recno())
			FWExecView(STR0058, 'WMSA410', 5, , { || lOk := .T. },{|| RefreshBrw()},,,{ || .T. } )
			If lOk
				Begin Transaction
					// Posiciona na conferência correspondente
					D01->(DbGoTo(nRecnoD01))
					// Guarda o código do operador
					cCodOpe := D04->D04_CODOPE
					// Exclui registro do operador da conferência
					If D03->(DbSeek(xFilial("D03")+D01->D01_CODEXP+D01->D01_CARGA+D01->D01_PEDIDO+cCodOpe))
						RecLock("D03",.F.)
						D03->(DbDelete())
						D03->(MsUnlock())
					EndIf
					// Exclui conferências que o operador realizou
					D02->(DbSetOrder(1)) // D02_FILIAL+D02_CODEXP+D02_CARGA+D02_PEDIDO+D02_PRDORI+D02_CODPRO+D02_LOTE+D02_SUBLOT
					D03->(DbSetOrder(1)) // D03_FILIAL+D03_CODEXP+D03_CARGA+D03_PEDIDO+D03_CODOPE
					D04->(DbSetOrder(1)) // D04_FILIAL+D04_CODEXP+D04_CARGA+D04_PEDIDO+D04_CODOPE+D04_PRDORI+D04_CODPRO+D04_LOTE+D04_SUBLOT
					cSeekD04 := xFilial('D04')+D01->D01_CODEXP+D01->D01_CARGA+D01->D01_PEDIDO+cCodOpe
					D04->(DbSeek(cSeekD04))
					While !D04->(Eof()) .And.;
						cSeekD04 == D04->D04_FILIAL+D04->D04_CODEXP+D04->D04_CARGA+D04->D04_PEDIDO+D04->D04_CODOPE
						// Para cada registro de conferência operador/produto que será excluído,
						// diminui a quantidade conferida do produto na conferência
						If D02->(DbSeek(xFilial('D02')+D04->D04_CODEXP+D04->D04_CARGA+D04->D04_PEDIDO+D04->D04_PRDORI+D04->D04_CODPRO+D04->D04_LOTE+D04->D04_SUBLOT))
							RecLock("D02",.F.)
							D02->D02_QTCONF -= D04->D04_QTCONF
							D02->D02_STATUS := Iif(QtdComp(D02->D02_QTCONF)>0,'2','1')
							D02->(MsUnlock())
						EndIf
						// Atualiza cabeçalho da conferência
						RecLock('D01',.F.)
						D01->D01_QTCONF -= D04->D04_QTCONF
						D01->(MsUnlock())
						// Exclui conferência operador/produto
						RecLock("D04",.F.)
						D04->(DbDelete())
						D04->(MsUnlock())
						D04->(DbSkip())
					EndDo
					// Verifica se ainda existe alguma D02 em execução
					// ou finalizada para determinar o status da D01
					cQuery := "SELECT 1"
					cQuery +=  " FROM "+RetSqlName('D02')+" D02"
					cQuery += " WHERE D02.D02_FILIAL = '"+xFilial('D02')+"'"
					cQuery +=   " AND D02.D02_CODEXP = '"+D01->D01_CODEXP+"'"
					cQuery +=   " AND D02.D02_CARGA  = '"+D01->D01_CARGA+"'"
					cQuery +=   " AND D02.D02_PEDIDO = '"+D01->D01_PEDIDO+"'"
					cQuery +=   " AND D02.D02_STATUS IN ('2','3')"
					cQuery +=   " AND D02.D02_QTCONF > 0"
					cQuery +=   " AND D02.D_E_L_E_T_ = ' '"
					cQuery := ChangeQuery(cQuery)
					cAliasQry := GetNextAlias()
					DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.F.,.T.)
					// Atualiza cabeçalho da conferência
					RecLock('D01',.F.)
					If (cAliasQry)->(Eof())
						D01->D01_QTCONF := 0
						D01->D01_STATUS := '1'
					Else
						D01->D01_STATUS := '2'
					EndIf
					D01->(MsUnlock())
					// Trata o bloqueio WMS na liberação do pedido
					If D01->D01_LIBPED $ "34"
						SC9->(DbSetOrder(1)) // C9_FILIAL+C9_PEDIDO+C9_ITEM+C9_SEQUEN+C9_PRODUTO
						SC9->(DbSeek(xFilial("SC9")+D01->D01_PEDIDO))
						While SC9->(!Eof()) .And. (xFilial("SC9")+D01->D01_PEDIDO == SC9->C9_FILIAL+SC9->C9_PEDIDO)
							// Se não é sequência faturada
							If Empty(SC9->C9_NFISCAL)
								RecLock("SC9",.F.)
								If     SC9->C9_BLWMS == "05"
									SC9->C9_BLWMS := "01"
								ElseIf SC9->C9_BLWMS == "06"
									SC9->C9_BLWMS := "02"
								ElseIf SC9->C9_BLWMS == "07"
									SC9->C9_BLWMS := "03"
								EndIf
								SC9->(MsUnlock())
							EndIf
							SC9->(DbSkip())
						 EndDo
					EndIf
					(cAliasQry)->(DbCloseArea())
				End Transaction
			EndIf
		Else
			Help( ,, STR0030,, STR0036, 1, 0 )   // Help // Status da conferência não permite o estorno!
		EndIf
	EndIf

RestArea(aAreaD02)
RestArea(aAreaD04)
Return .T.

//----------------------------------------------------------
/*/{Protheus.doc} WMSA410ADC
Tela de alteracao da Doca Destino

@author  Evaldo Cevinscki Jr.
@version P12
@Since   05/09/12
@version 1.0
/*/
//----------------------------------------------------------
Function WMSA410ADC()
Local oDlg     := Nil
Local cDoca       := Space(15)
Local cSeek       := ""
Local nInd     := 1
Local nOpc        := 0
Local lEnderOk := .F.
Local lEmbarcado  := .F.
Local aAreaD00    := D00->(GetArea())

	If Empty((cAliasIni)->CARGA)
		cSeek := (cAliasIni)->PEDIDO
		nInd  := 3
	Else
		cSeek := (cAliasIni)->CARGA+(cAliasIni)->PEDIDO
		nInd  := 1
	EndIf
	// verifica 1o se tem algum registro com o campo D00_coddoc preenchido
	dbSelectArea("D00")
	D00->(dbSetOrder(nInd))
	dbSeek(xFilial("D00")+cSeek)
	While !Eof() .And. D00->D00_FILIAL == xFilial("D00") .And. If(nInd == 1,D00->D00_CARGA == (cAliasIni)->CARGA,.t.) ;
					.And. D00->D00_PEDIDO == (cAliasIni)->PEDIDO
	
		If !Empty(D00->D00_CODDOC)
			lEnderOk := .T.
		EndIf
		// se ja foi embarcado nao pode alterar a doca
		If !Empty(D00->D00_OPEEMB)
			lEmbarcado := .T.
			Exit
		EndIf
	
		D00->(dbSkip())
	EndDo
	
	If lEnderOk .And. !lEmbarcado
		DEFINE MSDIALOG oDlg TITLE STR0027 From 50,50 to 120,280 PIXEL  // Alteração Doca Destino
		@ 06,05 SAY STR0028 SIZE 50,8 OF oDlg PIXEL  // Doca:
		@ 05,60 MSGET oGet VAR cDoca F3 "SBE" SIZE 50,06 WHEN .T. PICTURE "@!" OF oDlg PIXEL valid WMS410VEND(cDoca)
		DEFINE SBUTTON FROM 21,083 TYPE 1 ACTION (nOpc := 1,oDlg:End()) ENABLE Of oDlg
		ACTIVATE DIALOG oDlg CENTERED
	
		If nOpc == 1 .And. !Empty(cDoca)
			WMS410ATUD(cDoca)
		EndIf
	Else
		If lEmbarcado
			Help( ,, STR0030,,STR0059, 1, 0 )   // Help // Não pode alterar a doca porque o pedido já foi embarcado.
		Else
			Help( ,, STR0030,, STR0041, 1, 0 )     // Help // Ainda não foi endereçado!
		EndIf
	EndIf
	RestArea(aAreaD00)
Return .T.

//----------------------------------------------------------
/*/{Protheus.doc} WMSA410LFM
Liberação para faturamento manual

@author  Tiago F. da Silva
@version P12
@Since   02/01/14
@version 1.0
/*/
//----------------------------------------------------------
Function WMSA410LFM()
Local cCarga  := (cAliasIni)->CARGA
Local cPedido := (cAliasIni)->PEDIDO
Local lOk     := .T.
Local lFat    := .F.
	If Empty(cCarga)
		DbSelectArea("D01")
		D01->(DbSetOrder(1))
		If D01->(DbSeek(xFilial("D01")+cCarga+cPedido))
			If D01->(FieldPos('D01_LIBPED')) > 0
				If D01->D01_LIBPED != '4'
					WmsMessage(STR0071,,5,,,STR0072) // A liberação do pedido para o faturamento não está parametrizada para ser manual. // Verifique a parametrização do serviço de expedição no cadastro de Serviços x Tarefas (DC5).
					Return .F.
				EndIf
			Else
				WmsMessage(STR0073,,5,,,STR0074) // Esta ação não poderá ser executada. //Atualize o sistema com o patch do chamado TRXWFX.
				Return .F.
			EndIf
	
			While !Eof() .And. D01->D01_FILIAL == xFilial("D01") .And. D01->D01_PEDIDO == cPedido
				If D01->D01_STATUS <> "3"
					lOk := .F.
				EndIf
				D01->(DbSkip())
			EndDo
		Else
			lOk := .F.
		EndIf
	
		If lOk
			dbSelectArea("SC9")
			dbSetOrder(1)
			dbSeek(xFilial("SC9")+cPedido)
	
			If Empty(SC9->C9_NFISCAL)
					While !Eof() .And. SC9->C9_FILIAL == xFilial("SC9") .AND. SC9->C9_PEDIDO == cPedido .AND. Empty(SC9->C9_NFISCAL)
						RecLock("SC9",.F.)
	
						If SC9->C9_BLWMS == "01"
							SC9->C9_BLWMS := "05"
							lFat := .T.
						ElseIf SC9->C9_BLWMS == "02"
							SC9->C9_BLWMS := "06"
							lFat := .T.
						ElseIf SC9->C9_BLWMS == "03"
							SC9->C9_BLWMS := "07"
							lFat := .T.
						EndIf
	
						SC9->(MsUnLock())
						SC9->(dbSkip())
					EndDo
	
					If lFat
						Help( ,, STR0030,, STR0061, 1, 0 )      // Help // Pedido/Carga liberado(a).
					Else
						Help( ,, STR0030,, STR0064, 1, 0 )     // Help // Pedido já está com status liberado."
					EndIf
			Else
				Help( ,, STR0030,, STR0067, 1, 0 )        // Help // Não foi possível liberar o Pedido/Carga. Pedido/Carga já faturado(a)."
			EndIf
		Else
			Help( ,, STR0030,, STR0063, 1, 0 )        // Help // Ainda há pedidos a serem conferidos."
		EndIf
	
		lOk  := .T.
		lFat := .F.
	Else
		DbSelectArea("D01")
		D01->(DbSetOrder(1))
		If D01->(DbSeek(xFilial("D01")+cCarga))
	
			If D01->(FieldPos('D01_LIBPED')) > 0
				If D01->D01_LIBPED != '4'
					WmsMessage(STR0071,,5,,,STR0072) //A liberação do pedido para o faturamento não está parametrizada para ser manual. //Verifique a parametrização do serviço de expedição no cadastro de Serviços x Tarefas (DC5).
					Return .F.
				EndIf
			Else
				WmsMessage(STR0073,,5,,,STR0074) //Esta ação não poderá ser executada. //Atualize o sistema com o patch do chamado TRXWFX.
				Return .F.
			EndIf
	
			While !Eof() .And. D01->D01_FILIAL == xFilial("D01") .And. D01->D01_CARGA = cCarga
				If D01->D01_STATUS <> "3"
					lOk := .F.
				EndIf
	
				D01->(dbSkip())
			EndDo
		Else
			lOk := .F.
		EndIf
	
		If lOk
			dbSelectArea("SC9")
			dbSetOrder(5)
			dbSeek(xFilial("SC9")+cCarga)
	
			If Empty(SC9->C9_NFISCAL)
				While !Eof() .And. SC9->C9_FILIAL == xFilial("SC9") .AND. SC9->C9_CARGA == cCarga .AND. Empty(SC9->C9_NFISCAL)
					RecLock("SC9",.F.)
	
					If SC9->C9_BLWMS == "01"
						SC9->C9_BLWMS := "05"
						lFat := .T.
					ElseIf SC9->C9_BLWMS == "02"
						SC9->C9_BLWMS := "06"
						lFat := .T.
					ElseIf SC9->C9_BLWMS == "03"
						SC9->C9_BLWMS := "07"
						lFat := .T.
					EndIf
	
					SC9->(MsUnLock())
					SC9->(dbSkip())
				EndDo
	
				If lFat
					Help( ,, STR0030,, STR0061, 1, 0 )     // Help // Pedido/Carga liberado(a).
				Else
					Help( ,, STR0030,, STR0064, 1, 0 )     // Help // Pedido já está com status liberado.
				EndIf
			Else
				Help( ,, STR0030,, STR0067, 1, 0 )        // Help // Não foi possível liberar o Pedido/Carga. Pedido/Carga já faturado(a).
			EndIf
		Else
			Help( ,, STR0030,, STR0063, 1, 0 )           // Help // Ainda há pedidos a serem conferidos.
		EndIf
	
		lOk := .T.
		lFat := .F.
	EndIf
Return .T.

//----------------------------------------------------------
// Valida se o endereco informado pode receber o pedido
//----------------------------------------------------------
Static Function WMS410VEND(cEndereco)
Local lRet := .F.

Default cEndereco := ""
	dbSelectArea("SBE")
	dbSetOrder(9)
	If dbSeek(xFilial("SBE")+cEndereco)
	
		dbSelectArea("DC8")
		dbSetOrder(1)
		If dbSeek(xFilial("DC8")+SBE->BE_ESTFIS)
			If DC8->DC8_TPESTR == "5"
				lRet := .t.
			Else
				Help( ,, STR0030,, STR0042, 1, 0 )     // Help // Tipo de estrutura do endereço não permitido!
				lRet := .f.
			EndIf
		Else
			Help( ,, STR0030,, STR0043, 1, 0 )        // Help // Tipo de estrutura do endereço não encontrada!
			lRet := .f.
		EndIf
	Else
		Help( ,, STR0030,, STR0044, 1, 0 )           // Help // Endereço inválido!
		lRet := .f.
	EndIf
Return lRet

//----------------------------------------------------------
// Atualiza endereco padrao
//----------------------------------------------------------
Static Function WMS410ATUD(cDoca)
Local aAreaD00:= D00->(GetArea())

	Begin Transaction
		dbSelectArea("SC9")
		dbSetOrder(1)
		dbSeek(xFilial("SC9")+(cAliasIni)->PEDIDO)
		While !Eof() .And. SC9->C9_FILIAL == xFilial("SC9") .And. SC9->C9_PEDIDO == (cAliasIni)->PEDIDO
			If SC9->C9_CARGA == (cAliasIni)->CARGA
					Reclock("SC9",.f.)
					SC9->C9_ENDPAD := cDoca
					SC9->(MsUnLock())
			EndIf
			SC9->(dbSkip())
		EndDo
	
		// verificar se precisa alterar os registros da D00 tambem
		dbSelectArea("D00")
		D00->(dbSetOrder(1))
		dbSeek(xFilial("D00")+(cAliasIni)->CARGA+(cAliasIni)->PEDIDO)
		While !Eof() .And. D00->D00_FILIAL == xFilial("D00") .And. D00->D00_CARGA == (cAliasIni)->CARGA ;
					 .And. D00->D00_PEDIDO == (cAliasIni)->PEDIDO
	
			If !Empty(D00->D00_CODDOC)
				Reclock("D00",.f.)
					D00->D00_CODDOC := cDoca
					D00->(MsUnLock())
			EndIf
	
			D00->(dbSkip())
		EndDo
	
		dbSelectArea(cAliasIni)
		dbSetOrder(1)
		If dbSeek((cAliasIni)->CARGA+(cAliasIni)->PEDIDO)
			RecLock(cAliasIni,.F.)
			(cAliasIni)->ENDPAD := cDoca
			(cAliasIni)->(MsUnLock())
		EndIf
	End Transaction
	
	RestArea(aAreaD00)
	oBrwSC9:Refresh()
Return .T.

//----------------------------------------------------------
// Tipo Embarque
//----------------------------------------------------------
Static Function WMSV410TPE()
Local cRet
	If D00->D00_TIPEMB <> "1"
		cRet := 'BR_AZUL'
	ElseIf D00->D00_TIPEMB == "1"
		cRet := 'BR_VERDE'
	EndIf
Return cRet

//----------------------------------------------------------
// Status conferência produto
//----------------------------------------------------------
Static Function WMSV410STA()
Local cRet
	If D02->D02_STATUS == "1"
		cRet := 'BR_VERMELHO'
	ElseIf D02->D02_STATUS == "2"
		cRet := 'BR_AMARELO'
	Else
		cRet := 'BR_VERDE'
	EndIf
Return cRet
//----------------------------------------------------------
// Atualiza browses
// RefreshBrw
//----------------------------------------------------------
Static Function RefreshBrw()
	WMSA410STA(.f.,.t.)
	oBrwSC9:Refresh()
	oBrwD00:Refresh()
	oBrwD02:Refresh()
	oBrwDCU:Refresh()
	oBrwDCV:Refresh()
	oBrwD04:Refresh()
Return .T.
//----------------------------------------------------------
// Atualiza browses
/*/{Protheus.doc} WMSA410FTR
Atualiza Browses

@author  Evaldo Cevinscki Jr.
@version P11 R7
@Since   03/12/12
@obs  Perguntas para filtro
/*/
//----------------------------------------------------------
Function WMSA410FTR()
Local aArea := GetArea()
	If pergunte('WMSA410',.T.)
		WMSA410STA(.F.,.T.)
		RefreshBrw()
		oBrwSC9:Refresh(.T.)
		oBrwSC9:OnChange()
		oBrwSC9:GoPgUp()
	EndIf
	RestArea(aArea)
Return .T.
//----------------------------------------------------------
/*/{Protheus.doc} WMS410EST
Estorno de endereçamento/transferencia/embarque
@author evaldo.cevinscki
@since 21/11/2014
@version 1.0
/*/
//----------------------------------------------------------
Static Function WMS410EST(nAcao,cCarga,cPed,cEnd,cVol)
Local cAliasQry   := GetNextAlias()
Local cPedidos := ''

	cQuery := "SELECT D00.D00_PEDIDO, D00.D00_CODEND, D00.D00_OPEEND, D00.D00_DATEND, D00.D00_HOREND, D00.R_E_C_N_O_ nRec"
	If lCODVOL
		cQuery += ", D00.D00_CODVOL"
	EndIf
	cQuery +=  " FROM "+RetSqlName('D00')+" D00"
	cQuery += " WHERE D00.D00_FILIAL = '"+xFilial('D00')+"'"
	If Empty(cVol)
		cQuery += " AND D00.D00_CARGA  = '"+cCarga+"'"
		cQuery +=   " AND D00.D00_PEDIDO = '"+cPed+"'"
	Else
		cQuery +=   " AND D00.D00_CODVOL = '"+cVol+"'"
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
				D00->D00_CODDOC   := ""
				D00->D00_OPEDOC   := ""
				D00->D00_DATDOC   := CtoD("  /  /  ")
				D00->D00_HORDOC   := ""
			ElseIf nAcao == 4
				If (D00->(FieldPos("D00_TIPEMB")) > 0) .And. (D00->D00_TIPEMB <> "1")
					D00->D00_OPEEMB   := ""
					D00->D00_DATEMB   := CtoD("  /  /  ")
					D00->D00_HOREMB   := ""
				Else
					D00->(DbDelete())
				EndIf
			EndIf
			D00->(MsUnlock())
			(cAliasQry)->(DbSkip())
		EndDo
		(cAliasQry)->(DbCloseArea())
		If !Empty(cVol)
			Help( ,, STR0030,,STR0075+cPedidos, 1, 0 ) // Help // Estorno continha volume com os Pedidos:
		EndIf
	End Transaction
Return .T.