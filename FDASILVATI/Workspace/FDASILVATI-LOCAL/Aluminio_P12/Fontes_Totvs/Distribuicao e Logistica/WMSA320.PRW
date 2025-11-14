#INCLUDE "WMSA320.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "DBINFO.CH"
#INCLUDE "TOTVS.CH"
#INCLUDE "FWBROWSE.CH"


#define CLRF  Chr(13)+Chr(10)
#define WMSA32001 "WMSA32001"
#define WMSA32002 "WMSA32002"
#define WMSA32003 "WMSA32003"
#define WMSA32004 "WMSA32004"
#define WMSA32005 "WMSA32005"
#define WMSA32006 "WMSA32006"
#define WMSA32007 "WMSA32007"
#define WMSA32008 "WMSA32008"
#define WMSA32009 "WMSA32009"
#define WMSA32010 "WMSA32010"
#define WMSA32011 "WMSA32011"
#define WMSA32012 "WMSA32012"
#define WMSA32013 "WMSA32013"
#define WMSA32014 "WMSA32014"
#define WMSA32015 "WMSA32015"
#define WMSA32016 "WMSA32016"
#define WMSA32017 "WMSA32017"
#define WMSA32018 "WMSA32018"
#define WMSA32019 "WMSA32019"
#define WMSA32020 "WMSA32020"
#define WMSA32021 "WMSA32021"
#define WMSA32022 "WMSA32022"
#define WMSA32023 "WMSA32023"
#define WMSA32024 "WMSA32024"
#define WMSA32025 "WMSA32025"
#define WMSA32026 "WMSA32026"
#define WMSA32027 "WMSA32027"
#define WMSA32028 "WMSA32028"
#define WMSA32029 "WMSA32029"
#define WMSA32030 "WMSA32030"
#define WMSA32031 "WMSA32031"
#define WMSA32032 "WMSA32032"
#define WMSA32033 "WMSA32033"
#define WMSA32034 "WMSA32034"
#define WMSA32035 "WMSA32035"
#define WMSA32036 "WMSA32036"
#define WMSA32037 "WMSA32037"
#define WMSA32038 "WMSA32038"
#define WMSA32039 "WMSA32039"
#define WMSA32040 "WMSA32040"
#define WMSA32041 "WMSA32041"
#define WMSA32042 "WMSA32042"
#define WMSA32043 "WMSA32043"
#define WMSA32044 "WMSA32044"
#define WMSA32045 "WMSA32045"
#define WMSA32046 "WMSA32046"
#define WMSA32047 "WMSA32047"
#define WMSA32048 "WMSA32048"
#define WMSA32049 "WMSA32049"
#define WMSA32050 "WMSA32050"
#define WMSA32051 "WMSA32051"
#define WMSA32052 "WMSA32052"
#define WMSA32053 "WMSA32053"
#define WMSA32054 "WMSA32054"
#define WMSA32055 "WMSA32055"
#define WMSA32056 "WMSA32056"
#define WMSA32057 "WMSA32057"
#define WMSA32058 "WMSA32058"
#DEFINE WMSA32059 "WMSA32059"
#DEFINE WMSA32060 "WMSA32060"
#DEFINE WMSA32061 "WMSA32061"
#DEFINE WMSA32062 "WMSA32062"
#DEFINE WMSA32063 "WMSA32063"
#DEFINE WMSA32064 "WMSA32064"
#DEFINE WMSA32065 "WMSA32065"
#DEFINE WMSA32066 "WMSA32066"
#DEFINE WMSA32067 "WMSA32067"
#DEFINE WMSA32068 "WMSA32068"
#DEFINE WMSA32069 "WMSA32069"
#DEFINE WMSA32070 "WMSA32070"
#DEFINE WMSA32071 "WMSA32071"
#DEFINE WMSA32072 "WMSA32072"
#DEFINE WMSA32073 "WMSA32073"
#DEFINE WMSA32074 "WMSA32074"
#DEFINE WMSA32075 "WMSA32075"
#DEFINE WMSA32076 "WMSA32076"
#DEFINE WMSA32077 "WMSA32077"
#DEFINE WMSA32078 "WMSA32078"
#DEFINE WMSA32079 "WMSA32079"
#DEFINE WMSA32080 "WMSA32080"
#DEFINE WMSA32081 "WMSA32081"
#DEFINE WMSA32082 "WMSA32082"
#DEFINE WMSA32083 "WMSA32083"

Static __lWmsNew  := SuperGetMV("MV_WMSNEW",.F.,.F.)
Static __cWmsLcFt := SuperGetMV('MV_WMSLCFT',.F.,'') // Local de falta
Static __cWmsLcEx := SuperGetMV('MV_WMSLCEX',.F.,'') // Local de excesso
Static __cWmsEnFt := SuperGetMV('MV_WMSENFT',.F.,"") // Endereço de falta
Static __cWmsEnEx := SuperGetMV('MV_WMSENEX',.F.,"") // Endereço de excesso
Static __cWmsSrRe := SuperGetMV("MV_WMSSRRE",.F.,"") // Serviço de retirada
Static __cWmsSrFt := SuperGetMV("MV_WMSSRFT",.F.,"") // Servico de falta
Static __cWmsSrEx := SuperGetMV("MV_WMSSREX",.F.,"") // Servico de excesso
Static __cWmsTMRe := SuperGetMV('MV_WMSTMRE',.F.,"") // Tipo de movimentação de retirada
Static __cWmsTMFt := SuperGetMV('MV_WMSTMFT',.F.,"") // Tipo de movimentação de falta
Static __cWmsTMEx := SuperGetMV('MV_WMSTMEX',.F.,"") // Tipo de movimentação de excesso
Static __lMovEx   := (!Empty(__cWmsLcEx) .And. !Empty(__cWmsEnEx) .And. !Empty(__cWmsSrEx) .And. !Empty(__cWmsTMEx))
Static __lMovFt   := (!Empty(__cWmsLcFt) .And. !Empty(__cWmsEnFt) .And. !Empty(__cWmsSrFt) .And. !Empty(__cWmsTMFt) .And. !Empty(__cWmsSrRe) .And. !Empty(__cWmsTMRe))

Static __lClParam := (	Empty(__cWmsLcEx) .And. Empty(__cWmsEnEx) .And. Empty(__cWmsSrEx) .And. Empty(__cWmsTMEx) .And. ;
						Empty(__cWmsLcFt) .And. Empty(__cWmsEnFt) .And. Empty(__cWmsSrFt) .And. Empty(__cWmsTMFt) .And. Empty(__cWmsSrRe) .And. Empty(__cWmsTMRe))


Static oBrwDCW, oBrwDCX, oBrwDCY, oBrwDCZ, oTimer
//----------------------------------------------------------
// Embarques
/*/{Protheus.doc} WMSA320
Embarques para conferencia

@author  Alexsander Burigo Corrêa
@version P12
@Since   01/07/12
@version 1.0
@obs     Embarques para conferencia

/*/
//----------------------------------------------------------
Function WMSA320()
Local lWmsCRD  := SuperGetMV("MV_WMSCRD",.F.,.F.)
Local nTime    := SuperGetMV('MV_WMSREFS', .F., 10) // Tempo em Segundos para Refresh da tela de Execucao de Servicos (Default = 10 segundos)
Local lRefresh := .T.
Private lExecWms       := Nil
Private lDocWms        := Nil
Private lMsHelpAuto    := .T.
Private lAutoErrNoFile := .T.
Private lMsErroAuto    := .F.
Private cA240End       := ""
Private nTipConf       := 1

	If !IntWMS() .And. !lWmsCRD
		WmsMessage(STR0074,WMSA32062,1) // Permitida utilização somente com Integração com o WMS (MV_INTWMS) ou integração com a conferência de recebimento WMS (MV_WMSCRD)!
		Return
	EndIf
	
	If !AliasIndic("D0K")
		WmsMessage("Para acessar esta rotina é necessário executar o compatibilizador WMSU0037.")
		Return
	EndIf
	
	If Pergunte("WMSA320",.T.)
		lRefresh := (MV_PAR05 < 4) // Salva parametros do Pergunte

		// Ajusta o dicionário de dados para tratar a nova opção 4=Conferido com divergência
		oBrwDCW := FWMBrowse():New()
		oBrwDCW:SetAlias('DCW')                               // Alias da tabela utilizada
		oBrwDCW:SetAmbiente(.F.)
		oBrwDCW:SetWalkThru(.F.)
		oBrwDCW:SetMenuDef('WMSA320')                         // Nome do fonte onde esta a função MenuDef
		oBrwDCW:SetDescription(STR0001)                       // Conferência Recebimento
		oBrwDCW:AddLegend("DCW_SITEMB=='1'",'RED'   ,STR0003) // Não iniciado
		If __lWmsNew
			oBrwDCW:AddLegend("DCW_SITEMB=='2'",'ORANGE',STR0004) // Volume em Andamento
			oBrwDCW:AddLegend("DCW_SITEMB=='3'",'VIOLET',STR0005) // Volume Conferido
			oBrwDCW:AddLegend("DCW_SITEMB=='4'",'BROWN' ,STR0039) // Volume Conferido com Divergência
		EndIf
		oBrwDCW:AddLegend("DCW_SITEMB=='5'",'YELLOW',STR0062) // Produto em Andamento
		oBrwDCW:AddLegend("DCW_SITEMB=='6'",'GREEN' ,STR0063) // Produto Conferido
		oBrwDCW:AddLegend("DCW_SITEMB=='7'",'BLUE'  ,STR0064) // Produto Conferido com Divergência
		oBrwDCW:SetFilterDefault("@"+Filtro())
		oBrwDCW:SetParam({|| SelFiltro(.T.) })
		oBrwDCW:SetTimer({|| Iif(lRefresh,SelFiltro(.F.),.T.) }, Iif(nTime<=0, 3600, nTime) * 1000)
		oBrwDCW:DisableDetails()
		oBrwDCW:SetFixedBrowse(.T.)
		oBrwDCW:SetProfileID('1')
		oBrwDCW:Activate()
	EndIf
Return Nil
//----------------------------------------------------------
Static Function DetRecebto(nOpc)
Local oSize, oDlg, oMaster, oFolder
Local aFolders := {}
Local aButtons := {}
Local aPosSize := {}
Local nTime    := SuperGetMV('MV_WMSREFS', .F., 10) // Tempo em Segundos para Refresh da tela de Execucao de Servicos (Default = 10 segundos)

	DCW->( dbSetOrder(1) )
	// Calcula as dimensoes dos objetos
	oSize := FwDefSize():New( .T. )  // Com enchoicebar
	// Cria Enchoice
	oSize:AddObject( "MASTER", 100, 60, .T., .F. ) // Adiciona enchoice
	oSize:AddObject( "DETAIL", 100, 70, .T., .T. ) // Adiciona enchoice

	// Dispara o calculo
	oSize:Process()

	// Desenha a dialog
	DEFINE MSDIALOG oDlg TITLE STR0001 FROM ;
	oSize:aWindSize[1],oSize:aWindSize[2] TO ;
	oSize:aWindSize[3],oSize:aWindSize[4] PIXEL

	// Cria as variáveis de memória usadas pela Enchoice
	RegToMemory("DCW",.F.,.F.)
	// Monta a Enchoice
	aPosSize := {oSize:GetDimension("MASTER","LININI"),;
				 oSize:GetDimension("MASTER","COLINI"),;
				 oSize:GetDimension("MASTER","LINEND"),;
				 oSize:GetDimension("MASTER","COLEND")}
	oMaster := MsMGet():New("DCW",DCW->(Recno()),2,,,,,aPosSize,,3,,,,oDlg,,.T.,.T.)

	// Documentos // Produtos // Operadores
	aFolders := {STR0015,STR0017,STR0020}

	// Monta o Objeto Folder
	aPosSize := {oSize:GetDimension("DETAIL","LININI"),; // Pos.x
					oSize:GetDimension("DETAIL","COLINI"),; // Pos.y
					oSize:GetDimension("DETAIL","XSIZE"),;  // Size.x
					oSize:GetDimension("DETAIL","YSIZE")}   // Size.y
	oFolder := TFolder():New(aPosSize[1],aPosSize[2],aFolders,aFolders,oDlg,,,,.T.,.T.,aPosSize[3],aPosSize[4])

	// Define Browse Documento
	oBrwDCX := FWMBrowse():New()
	oBrwDCX:SetOwner(oFolder:aDialogs[1])
	oBrwDCX:SetDescription(STR0015) // Documento
	oBrwDCX:SetAlias('DCX')
	oBrwDCX:SetAmbiente(.F.)
	oBrwDCX:SetWalkThru(.F.)
	oBrwDCX:SetMenuDef('')
	If nOpc == 2 // Modificação
		oBrwDCX:AddButton(STR0016, {|| AddDocCof()},, 3, 0) // Incluir
		oBrwDCX:AddButton(STR0008, {|| DelDocCof()},, 5, 0) // Excluir
		If __lWmsNew
			oBrwDCX:AddButton(STR0054, {|| InforVolu()},, 4, 0) // Informar Volumes
		EndIf
	EndIf
	oBrwDCX:DisableDetails()
	oBrwDCX:SetFixedBrowse(.T.)
	oBrwDCX:SetProfileID('2')
	oBrwDCX:SetFilterDefault("@DCX_FILIAL='"+xFilial('DCX')+"' AND DCX_EMBARQ='"+DCW->DCW_EMBARQ+"'")
	oBrwDCX:Activate()

	DCY->(DbSetOrder(2))
	// Define Browse Produto
	oBrwDCY := FWMBrowse():New()
	oBrwDCY:SetOwner(oFolder:aDialogs[2])
	oBrwDCY:SetDescription(STR0017) // Produtos
	oBrwDCY:SetAlias('DCY')
	oBrwDCY:SetAmbiente(.F.)
	oBrwDCY:SetWalkThru(.F.)
	oBrwDCY:SetMenuDef('')
	If nOpc == 2 // Modificação
		oBrwDCY:AddButton(STR0035, {|| oTimer:DeActivate(), LibCofPrd(), oTimer:Activate()},, 4, 0) // Liberar produto
		oBrwDCY:AddButton(STR0040, {|| oTimer:DeActivate(), EstCofPrd(), oTimer:Activate()},, 4, 0) // Estornar produto
		oBrwDCY:AddButton(STR0041, {|| oTimer:DeActivate(), EstPrdCof(), oTimer:Activate()},, 4, 0) // Estornar item
		oBrwDCY:AddButton(STR0053, {|| oTimer:DeActivate(), ChkArm(1) , oTimer:Activate()},, 4, 0) // Liberar Arm. Produto
	EndIf
	oBrwDCY:AddLegend("DCY->DCY_QTCONF == 0 .AND. DCW->DCW_SITEMB < '6'",'RED'                  ,STR0003)  // Não iniciado
	oBrwDCY:AddLegend("DCY->DCY_QTORIG <> DCY->DCY_QTCONF .AND. DCW->DCW_SITEMB == '5'",'YELLOW',STR0062)  // Produto em Andamento
	oBrwDCY:AddLegend("DCY->DCY_QTORIG <> DCY->DCY_QTCONF .AND. DCW->DCW_SITEMB >= '6'",'BLUE'  ,STR0064)  // Produto Conferido com Divergência
	oBrwDCY:AddLegend("DCY->DCY_QTORIG == DCY->DCY_QTCONF",'GREEN'                              ,STR0063)  // Produto Conferido
	oBrwDCY:DisableDetails()
	oBrwDCY:SetFixedBrowse(.T.)
	oBrwDCY:SetProfileID('3')
	oBrwDCY:SetFilterDefault("@DCY_FILIAL='"+xFilial('DCY')+"' AND DCY_EMBARQ='"+DCW->DCW_EMBARQ+"'")
	oBrwDCY:Activate()

	// Define Browse Conferência
	DCZ->(dbSetOrder(2))
	oBrwDCZ := FWMarkBrowse():New()
	oBrwDCZ:SetOwner(oFolder:aDialogs[3])
	oBrwDCZ:SetAlias('DCZ')
	oBrwDCZ:SetAmbiente(.F.)
	oBrwDCZ:SetWalkThru(.F.)
	oBrwDCZ:SetMenuDef('')
	If nOpc == 2 // Modificação
		oBrwDCZ:AddButton(STR0042, {|| oTimer:DeActivate(), RegCofOpe(), oTimer:Activate()},, 3, 0) // Conferir Item
		oBrwDCZ:AddButton(STR0041, {|| oTimer:DeActivate(), EstOpeCof(), oTimer:Activate()},, 5, 0) // Estornar Item
		oBrwDCZ:AddButton(STR0043, {|| oTimer:DeActivate(), EstCofOpe(), oTimer:Activate()},, 5, 0) // Estornar Operador
	EndIf
	oBrwDCZ:DisableDetails()
	oBrwDCZ:SetFixedBrowse(.T.)
	oBrwDCZ:SetDescription(STR0020) // Operadores
	oBrwDCZ:SetProfileID('5')
	oBrwDCZ:SetFilterDefault("@DCZ_FILIAL='"+xFilial('DCZ')+"' AND DCZ_EMBARQ='"+DCW->DCW_EMBARQ+"'")
	oBrwDCZ:Activate()

	If nOpc == 2
		AAdd(aButtons, {'FINAL',{|| oTimer:DeActivate(), FinCofRec(), oTimer:Activate()}, STR0011}) // Finalizar Conferência
		AAdd(aButtons, {'REABR',{|| oTimer:DeActivate(), ReabCofRec(), oTimer:Activate()},STR0012}) // Reabrir Conferência
		AAdd(aButtons, {'ESTOR',{|| oTimer:DeActivate(), EstCofRec(), oTimer:Activate()}, STR0014}) // Estornar Conferência
		AAdd(aButtons, {'LIBER',{|| oTimer:DeActivate(), ChkArm(2), oTimer:Activate()}, STR0053})  // Liberar Arm. Produto
	EndIf

	oTimer:= TTimer():New((Iif(nTime <= 0, 3600, nTime) * 1000),{|| BrwRefresh() },oDlg)
	oTimer:Activate()

	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| nOpcA := 1,oDlg:End()},{|| nOpcA := 2,oDlg:End()},,aButtons)
Return Nil
//----------------------------------------------------------
//Função responsável por efetuar a atualização da tela
//----------------------------------------------------------
Static Function BrwRefresh(lGoTop)
Local aAreaDCW := DCW->(GetArea())
Default lGoTop := .F.
	// Força a releitura da situação do recebimento
	DCW->( DbSeek(xFilial('DCW')+DCW->DCW_EMBARQ) )
	M->DCW_SITEMB := DCW->DCW_SITEMB
	If __lWmsNew
		M->DCW_QTVOLU := DCW->DCW_QTVOLU
		M->DCW_QTDIFE := DCW->DCW_QTVOLU - DCW->DCW_QTCONF
	EndIf
	oBrwDCX:Refresh(lGoTop)

	DCY->(dbSetOrder(2))
	oBrwDCY:Refresh(lGoTop)

	DCZ->(dbSetOrder(2))
	oBrwDCZ:Refresh(lGoTop)

	RestArea(aAreaDCW)
Return .T.
//----------------------------------------------------------
// MenuDef
//----------------------------------------------------------
Static Function MenuDef()
Local aSubRotina := {}

Private aRotina  := {}

	// Cria submenu do browse
	aSubRotina :=  {{ OemtoAnsi(STR0006), 'StaticCall(WMSA320,AddCofRec)'   , 0, 3 },;   // Montagem
					  { OemtoAnsi(STR0008), 'StaticCall(WMSA320,DelCofRec)'   , 0, 5 },; // Excluir
					  { OemtoAnsi(STR0007), 'StaticCall(WMSA320,DetRecebto,2)', 0, 2 }}  // Monitor
	// Adiciona botões do browse
	ADD OPTION aRotina TITLE STR0034 ACTION 'StaticCall(WMSA320,DetRecebto,4)' OPERATION 2  ACCESS 0 DISABLE MENU // Visualizar
	ADD OPTION aRotina TITLE STR0002 ACTION aSubRotina                         OPERATION 3  ACCESS 0 DISABLE MENU // Recebimento
	ADD OPTION aRotina TITLE STR0013 ACTION 'WMSR325()'                        OPERATION 10 ACCESS 0 DISABLE MENU // Relatório CHECK-OUT
	If __lWmsNew
		ADD OPTION aRotina TITLE STR0055 ACTION 'StaticCall(WMSA320,ConferVolu)'   OPERATION 10 ACCESS 0 DISABLE MENU // Conferir Volumes
	EndIf

	// Ponto de entrada utilizado para manipular as opções do array aRotina
	If ExistBlock("WMSA320M")
		ExecBlock("WMSA320M",.F.,.F.)
	EndIf
Return aRotina
//----------------------------------------------------------
// ModelDef
//----------------------------------------------------------
Static Function ModelDef()
Local oModel    := Nil
Local oStructDCW := FWFormStruct(1,'DCW')
Local oStructDCX := FWFormStruct(1,'DCX')
Local oStructDCY := FWFormStruct(1,'DCY')
Local oStructDCZ := FWFormStruct(1,'DCZ')
Local aColsSX3   := {}
Local nMostra    := 0 // Quando mostras todos os dados do embarqye
Local cDocto     := DCX->DCX_DOC
Local cSerie     := DCX->DCX_SERIE
Local cForn      := DCX->DCX_FORNEC
Local cLoja      := DCX->DCX_LOJA
Local cPrdOri    := DCY->DCY_PRDORI
Local cProduto   := DCY->DCY_PROD
Local cLote      := DCY->DCY_LOTE
Local cSubLote   := DCY->DCY_SUBLOT
Local cOperador  := DCZ->DCZ_OPER
Local cPrdOConf  := DCZ->DCZ_PRDORI
Local cProdConf  := DCZ->DCZ_PROD
Local cLoteConf  := DCZ->DCZ_LOTE
Local cSLotConf  := DCZ->DCZ_SUBLOT
	Do Case
		Case IsInCallStack('DelDocCof')
			nMostra := 1 // Regra para mostrar as informações quando elimina documento
		Case IsInCallStack('EstCofPrd')
			nMostra := 2 // Regra para mostrar as informações quando estorno do produto
		Case IsInCallStack('EstPrdCof')
			nMostra := 3 // Regra para mostrar as informações quando estorno do produto/lote/sub-lote
		Case IsInCallStack('EstCofOpe')
			nMostra := 4 // Regra para mostrar as informações quando estorno do operador
		Case IsInCallStack('EstOpeCof')
			nMostra := 5 // Regra para mostrar as informações quando estorno do operador/produto/lote/sub-lote
	EndCase
	// Status Produtos
	oStructDCY:AddField('' ,'','DCY_VSTATUS' , 'C',15,0,,,,.T.,{|| StatusProd()},,,.T.) // STATUS
	oStructDCY:SetProperty('*',MODEL_FIELD_OBRIGAT,.F.)

	// cID     Identificador do modelo
	// bPre    Code-Block de pre-edição do formulário de edição. Indica se a edição esta liberada
	// bPost   Code-Block de validação do formulário de edição
	// bCommit Code-Block de persistência do formulário de edição
	// bCancel Code-Block de cancelamento do formulário de edição
	oModel := MPFormModel():New('WMSA320', /*bPre*/, /*bPost*/, {|oModel| GravaDados(oModel)}/*bCommit*/, /*bCancel*/)
	// cId          Identificador do modelo
	// cOwner       Identificador superior do modelo
	// oModelStruct Objeto com  a estrutura de dados
	// bPre         Code-Block de pré-edição do formulário de edição. Indica se a edição esta liberada
	// bPost        Code-Block de validação do formulário de edição
	// bLoad        Code-Block de carga dos dados do formulário de edição
	oModel:AddFields('WMSA320DCW', Nil, oStructDCW,/*bPre*/,/*bPost*/,/*bLoad*/)

	oModel:AddGrid( 'WMSA320DCX', 'WMSA320DCW'  , oStructDCX, /*bLinePre*/ , /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*bLoad*/ )
	oModel:SetRelation( 'WMSA320DCX', {{'DCX_FILIAL',"xFilial('DCX')"},{'DCX_EMBARQ','DCW_EMBARQ'}} , DCX->( IndexKey(1) ) )
	If nMostra == 1
		oModel:GetModel( 'WMSA320DCX' ):SetLoadFilter({{'DCX_DOC' ,"'"+cDocto+"'",1},{'DCX_SERIE' ,"'"+cSerie+"'",1},{'DCX_FORNEC' ,"'"+cForn+"'",1},{'DCX_LOJA' ,"'"+cLoja+"'",1}})
	EndIf
	oModel:GetModel('WMSA320DCX'):SetOnlyView( .T. )
	oModel:GetModel('WMSA320DCX'):SetOptional( .T. )

	oModel:AddGrid( 'WMSA320DCY', 'WMSA320DCW'  , oStructDCY, /*bLinePre*/ , /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*bLoad*/ )
	oModel:SetRelation( 'WMSA320DCY', {{'DCY_FILIAL',"xFilial('DCY')"},{'DCY_EMBARQ','DCW_EMBARQ'}} , DCY->( IndexKey(1) ) )
	Do Case
		Case nMostra == 2 // Filtra os dados do embarque pelo produto origem/produto selecionado
			oModel:GetModel( 'WMSA320DCY' ):SetLoadFilter({{'DCY_PRDORI' ,"'"+cPrdOri+"'",1},{'DCY_PROD' ,"'"+cProduto+"'",1},{'DCY_QTCONF','0',2}})
		Case nMostra == 3 // Filtra os dados do embarque pelo produto origem/produto/lote/sub-lote selecionado
			oModel:GetModel( 'WMSA320DCY' ):SetLoadFilter({{'DCY_PRDORI' ,"'"+cPrdOri+"'",1},{'DCY_PROD' ,"'"+cProduto+"'",1},{'DCY_LOTE' ,"'"+cLote+"'",1},{'DCY_SUBLOT' ,"'"+cSubLote+"'",1},{'DCY_QTCONF','0',2}})
	EndCase
	oModel:GetModel('WMSA320DCY'):SetOptional( .T. )

	oModel:AddGrid( 'WMSA320DCZ', 'WMSA320DCW'  , oStructDCZ, /*bLinePre*/ , /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*bLoad*/ )
	oModel:SetRelation( 'WMSA320DCZ', {{'DCZ_FILIAL',"xFilial('DCZ')"},{'DCZ_EMBARQ','DCW_EMBARQ'}} , DCZ->( IndexKey(1) ) )
	Do Case
		Case nMostra == 2 // Filtra os dados da conferencia do embarque pelo produto selecionado
			If cPrdOri == cProduto
				oModel:GetModel( 'WMSA320DCZ' ):SetLoadFilter({{'DCZ_PRDORI' ,"'"+cPrdOri+"'",1}})
			Else
				oModel:GetModel( 'WMSA320DCZ' ):SetLoadFilter({{'DCZ_PRDORI' ,"'"+cPrdOri+"'",1},{'DCZ_PROD' ,"'"+cProduto+"'",1}})
			EndIf
		Case nMostra == 3 .Or. nMostra == 6 // Filtra os dados da conferencia do embarque pelo produto/lote/sub-lote selecionado
			If cPrdOri == cProduto
				oModel:GetModel( 'WMSA320DCZ' ):SetLoadFilter({{'DCZ_PRDORI' ,"'"+cPrdOri+"'",1},{'DCZ_LOTE' ,"'"+cLote+"'",1},{'DCZ_SUBLOT' ,"'"+cSubLote+"'",1}})
			Else
				oModel:GetModel( 'WMSA320DCZ' ):SetLoadFilter({{'DCZ_PRDORI' ,"'"+cPrdOri+"'",1},{'DCZ_PROD' ,"'"+cProduto+"'",1},{'DCZ_LOTE' ,"'"+cLote+"'",1},{'DCZ_SUBLOT' ,"'"+cSubLote+"'",1}})
			EndIf

		Case nMostra == 4 // Filtra os dados da conferencia do embarque pelo operador selecionado
			oModel:GetModel( 'WMSA320DCZ' ):SetLoadFilter({{'DCZ_OPER' ,"'"+cOperador+"'",1}})
		Case nMostra == 5 // Filtra os dados da conferencia do embarque pelo operador/produto/lote/sub-lote selecionado
			oModel:GetModel( 'WMSA320DCZ' ):SetLoadFilter({{'DCZ_OPER' ,"'"+cOperador+"'",1},{'DCZ_PRDORI' ,"'"+cPrdOConf+"'",1},{'DCZ_PROD' ,"'"+cProdConf+"'",1},{'DCZ_LOTE' ,"'"+cLoteConf+"'",1},{'DCZ_SUBLOT' ,"'"+cSLotConf+"'",1}})
	EndCase
	oModel:GetModel('WMSA320DCZ'):SetOptional( .T. )

	oModel:SetPrimaryKey({'DCW_FILIAL', 'DCW_EMBARQ'})
	oModel:SetActivate({|oModel| ActiveModel(oModel)})
Return oModel
//----------------------------------------------------------
// ViewDef
//----------------------------------------------------------
Static Function ViewDef()
Local oModel     := FWLoadModel('WMSA320')
Local oStructDCW := FWFormStruct(2,'DCW',,.F.)
Local oStructDCX := FWFormStruct(2,'DCX',,.F.)
Local oStructDCY := FWFormStruct(2,'DCY',,.F.)
Local oStructDCZ := FWFormStruct(2,'DCZ',,.F.)
Local oView      := FWFormView():New()
Local nMostra    := 0
	Do Case
		Case IsInCallStack('DelDocCof')
			nMostra := 1 // Regras para quando for incluido um documento para o embarque já existente
		Case IsInCallStack('EstCofPrd')
			nMostra := 2 // Regra para quando houver um estorno por produto
		Case IsInCallStack('EstPrdCof')
			nMostra := 3 // Regra para quando houver um estorno por produto/lote/sub-lote
		Case IsInCallStack('EstCofOpe')
			nMostra := 4 // Regra para quando houver um estorno por operador
		Case IsInCallStack('EstOpeCof')
			nMostra := 5 // Regra para quando houver um estorno por operador/produto/lote/sub-lote
	EndCase
	oStructDCW:RemoveField('DCW_FILIAL')
	oStructDCW:SetProperty('*',MVC_VIEW_CANCHANGE,.F.)
	// Monta Status do produto
	oStructDCY:AddField('DCY_VSTATUS','01','' ,'',Nil,'GET','@BMP',Nil,Nil,.F.,Nil,Nil,Nil,Nil,Nil,.T.)

	oModel:GetModel('WMSA320DCY'):SetOnlyView(.T.)
	oModel:GetModel('WMSA320DCZ'):SetOnlyView(.T.)
	// Objeto do model a se associar a view.
	oView:SetModel(oModel)
	// cFormModelID - Representa o ID criado no Model que essa FormField irá representar
	// oStruct - Objeto do model a se associar a view.
	// cLinkID - Representa o ID criado no Model ,Só é necessário caso estamos mundando o ID no View.

	oView:AddField('WMSA320DCW' ,oStructDCW)
	oView:CreateHorizontalBox('MASTER' , 15,/*cIDOwner*/,/*lFixPixel*/,/*cIDFolder*/,/*cIDSheet*/ )
	oView:CreateHorizontalBox('DETAIL' , 85,/*cIDOwner*/,/*lFixPixel*/,/*cIDFolder*/,/*cIDSheet*/ )
	oView:CreateFolder('IDFOLDER','DETAIL')
	// Mostra exclusão do documento ou geral
	If nMostra == 0 .Or. nMostra == 1
		oView:AddSheet('IDFOLDER', 'IDSHEET01', STR0015) // Documento
		oView:CreateHorizontalBox('DETAIL_1', 100,,,'IDFOLDER', 'IDSHEET01')
		oView:AddGrid('WMSA320DCX', oStructDCX)
		oView:SetOwnerView('WMSA320DCX', 'DETAIL_1')
	EndIf
	// Mostra se for estorno produto, estorno produto/lote/sub-lote ou geral
	If nMostra == 0 .Or. nMostra == 2 .Or. nMostra == 3
		oView:AddSheet('IDFOLDER', 'IDSHEET02', STR0017) // Produto
		oView:CreateHorizontalBox('DETAIL_2', 100,,,'IDFOLDER', 'IDSHEET02')
		oView:AddGrid('WMSA320DCY', oStructDCY)
		oView:SetOwnerView('WMSA320DCY', 'DETAIL_2')
	EndIf
	// Mostra se for estorno operador, estorno operador/produto/lote/sub-lote ou geral
	If nMostra == 0 .Or. nMostra >= 2
		oView:AddSheet('IDFOLDER', 'IDSHEET03', STR0020) // Operadores
		oView:CreateHorizontalBox('DETAIL_3', 100,,,'IDFOLDER', 'IDSHEET03')
		oView:AddGrid('WMSA320DCZ', oStructDCZ)
		oView:SetOwnerView('WMSA320DCZ', 'DETAIL_3')
	EndIf
	// Associa um View a um box
	oView:SetOwnerView('WMSA320DCW', 'MASTER')
	oView:SetUseCursor(.F.)
Return oView
//----------------------------------------------------------
// Atribuições ativação
/*/{Protheus.doc} ActiveModel
Atribuições ativação

@author  Alexsander Burigo Corrêa
@version P12
@Since   01/08/12
@version 1.0
@obs     Atribuições ativação

/*/
//----------------------------------------------------------
Static Function ActiveModel(oModel)
Local nOp := (oModel:getOperation())
	If nOp == 4
		// Atribui o mesmo valor da situação somente para permitir a confirmação - senão da mensagem que não há alteração
		oModel:LoadValue('WMSA320DCW' , 'DCW_SITEMB', oModel:GetValue('WMSA320DCW', 'DCW_SITEMB')) // Para forçar a simulação de alteração
	EndIf
Return .T.
//----------------------------------------------------------
// Gravação dados
/*/{Protheus.doc} GravaDados
Gravação dados

@author  Alexsander Burigo Corrêa
@version P12
@Since   01/08/12
@version 1.0
@obs     Gravação dados

/*/
//----------------------------------------------------------
Static Function GravaDados(oModel)
Local nOp         := (oModel:getOperation())
Local nCont       := 0
Local oModelDCY   := oModel:GetModel('WMSA320DCY')
Local oModelDCX   := oModel:GetModel('WMSA320DCX')
Local oModelDCZ   := oModel:GetModel('WMSA320DCZ')
Local nTipo
Local lRet        := .T.
	Do Case
		// Eliminar documento
		Case IsInCallStack('DelDocCof')
			nTipo := 4
		// Estorno produto
		Case IsInCallStack('EstCofPrd')
			nTipo := 5
		// Estorno produto/lote/sub-lote
		Case IsInCallStack('EstPrdCof')
			nTipo := 6
		// Estorno operador
		Case IsInCallStack('EstCofOpe')
			nTipo := 7
		// Estorno operador/produto/lote/sub-lote
		Case IsInCallStack('EstOpeCof')
			nTipo := 8
	EndCase
	// Alteração para eliminação do documento
	If nOp == 4 .And. nTipo == 4
		oModelDCX:DeleteLine(.T.,.T.)
	EndIf
	// Alteração para estorno de produto ou operador conferido
	// Quando estorna o operador, sempre estorna o produto conferido
	If nOp == 4 .And. nTipo >= 5
		If !oModelDCZ:IsEmpty()
			For nCont := 1 To oModelDCZ:Length()
				oModelDCZ:SetLine( nCont )
				oModelDCZ:DeleteLine(,.T.)
			Next
		EndIf
	EndIf
	// Deve chamar a função de gravação adicional no bloco de código para garantir a integridade da transação
	lRet := FwFormCommit(oModel, , {|oModel,cID,cAlias| PosAtuMVC(nOp,nTipo,oModel,cID,cAlias)},,{|oModel| InTSAtuMVC(oModel)})
Return lRet
//-------------------------------------------------------------------
// Função para atualização das informações complementares com base no
// documento que está sendo manipulado no processo de conferência
//-------------------------------------------------------------------
Static Function PosAtuMVC(nOp,nTipo,oModel,cID,cAlias)
Local cEmbarque := ""
Local cDocto    := ""
Local cSerie    := ""
Local cFornec   := ""
Local cLoja     := ""
Local lRet      := .T.
Local cQuery    := ""
Local cAliasQry := ""
Local cLocExc   := SuperGetMV('MV_WMSLCEX',.F.,'') // Local de excesso
Local aTamSx3   := TamSx3('D1_QUANT')
Local nQtMult   := 0
Local aAreaDCY  := DCY->(GetArea())
Local cSeek     := ""
	// Alterações baseadas no documento
	If cID == 'WMSA320DCX' .And. ;
		(nOp == 5 .Or. (nOp == 4 .And. oModel:IsDeleted())) // Se está excluindo os documentos
		cEmbarque := oModel:GetValue("DCX_EMBARQ")
		cDocto    := oModel:GetValue("DCX_DOC")
		cSerie    := oModel:GetValue("DCX_SERIE")
		cFornec   := oModel:GetValue("DCX_FORNEC")
		cLoja     := oModel:GetValue("DCX_LOJA")
		If __lWmsNew
			nVolume   := oModel:GetValue("DCX_QTVOLU")
		EndIf
		// Se na modificação apenas excluiu um documento
		If (nOp == 4 .And. oModel:IsDeleted())
			// Exclui os itens da conferência, com base no documento excluído
			cQuery := "SELECT D1_ITEM,"
			cQuery +=       " D1_LOCAL,"
			cQuery +=       " D1_COD,"
			cQuery +=       " D1_LOTECTL,"
			cQuery +=       " D1_NUMLOTE,"
			cQuery +=       " D1_QUANT"
			cQuery +=  " FROM "+RetSqlName('SD1')
			cQuery += " WHERE D1_FILIAL  = '"+xFilial('SD1')+"'"
			cQuery +=   " AND D1_DOC = '"+cDocto+"'"
			cQuery +=   " AND D1_SERIE = '"+cSerie+"'"
			cQuery +=   " AND D1_FORNECE = '"+cFornec+"'"
			cQuery +=   " AND D1_LOJA = '"+cLoja+"'"
			If !Empty(cLocExc)
				cQuery += " AND ( D1_TES = '"+PadR("",TamSx3("D1_TES")[1])+"' AND D1_LOCAL <> '"+cLocExc+"' OR D1_TES <> '"+PadR("",TamSx3("D1_TES")[1])+"')" // Não pode ser do local de excesso
			EndIf
			cQuery +=   " AND D1_QUANT > 0"
			cQuery +=   " AND D_E_L_E_T_ = ' '"
			cQuery += " ORDER BY D1_ITEM"
			cQuery := ChangeQuery(cQuery)
			cAliasQry := GetNextAlias()
			DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.F.,.T.)
			TCSetField(cAliasQry,'D1_QUANT','N',aTamSx3[1],aTamSx3[2])

			DCY->(DbSetOrder(1)) // DCY_FILIAL+DCY_EMBARQ+DCY_PRDORI+DCY_PROD+DCY_LOTE+DCY_SUBLOT
			D0K->(DbSetOrder(1)) // D0K_FILIAL+D0K_EMBARQ+D0K_DOC+D0K_SERIE+D0K_FORNEC+D0K_LOJA+D0K_PROD+D0K_ITEM
			While lRet .And. (cAliasQry)->(!Eof())
				If DCY->(DbSeek(cSeek:=xFilial('DCY')+DCW->DCW_EMBARQ+(cAliasQry)->D1_COD))
					While DCY->(!Eof() .And. DCY_FILIAL+DCY_EMBARQ+DCY_PRDORI == cSeek)
						If DCY->DCY_PROD+DCY->DCY_LOTE+DCY->DCY_SUBLOT == (cAliasQry)->D1_COD+(cAliasQry)->D1_LOTECTL+(cAliasQry)->D1_NUMLOTE
							If (lRet := RecLock("DCY",.F.))
								If QtdComp(DCY->DCY_QTCONF) == 0 .And. QtdComp(DCY->DCY_QTORIG - (cAliasQry)->D1_QUANT) <= 0
									DCY->(DbDelete())
								Else
									DCY->DCY_QTORIG -= (cAliasQry)->D1_QUANT
								EndIf
								DCY->(MsUnlock())
							EndIf
						ElseIf DCY->DCY_LOTE+DCY->DCY_SUBLOT == (cAliasQry)->D1_LOTECTL+(cAliasQry)->D1_NUMLOTE
							nQtMult := IIf(__lWmsNew,Posicione('D11',3,xFilial('D11')+DCY->DCY_PRDORI+DCY->DCY_PROD,'D11->D11_QTMULT'),1)
							If (lRet := RecLock("DCY",.F.))
								If QtdComp(DCY->DCY_QTCONF) == 0 .And. QtdComp(DCY->DCY_QTORIG - ((cAliasQry)->D1_QUANT*nQtMult)) <= 0
									DCY->(DbDelete())
								Else
									DCY->DCY_QTORIG -= (cAliasQry)->D1_QUANT * nQtMult
								EndIf
								DCY->(MsUnlock())
							EndIf
						EndIf
						DCY->(DbSkip())
					EndDo
				EndIf
				(cAliasQry)->(DbSkip())
			EndDo
			(cAliasQry)->(DbCloseArea())
		EndIf
		// Exclui o relacionamento dos itens do documento com a conferência
		If lRet .And. D0K->(DbSeek(cSeek:=xFilial('D0K')+DCW->DCW_EMBARQ+cDocto+cSerie+cFornec+cLoja))
			While lRet .And. D0K->(!Eof() .And. D0K_FILIAL+D0K_EMBARQ+D0K_DOC+D0K_SERIE+D0K_FORNEC+D0K_LOJA == cSeek)
				If (lRet := RecLock("D0K",.F.))
					D0K->(DbDelete())
					D0K->(MsUnlock())
				EndIf
				D0K->(DbSkip())
			EndDo
		EndIf
		// Atualizando a situação da nota fiscal para eliminar NF Bloq. para Conferencia
		If lRet .And. (lRet := SF1->(DbSeek(xFilial("SF1")+cDocto+cSerie+cFornec+cLoja)))
			If (lRet := RecLock("SF1",.F.))
				SF1->F1_STATCON := " "
				SF1->(MsUnlock())
			EndIf
		EndIf
		//Atualizando as ordens de serviço do WMS para bloquear o processo
		If lRet .And. !DocLibDCF(cDocto,cSerie,cFornec,cLoja)
			lRet := .F.
		EndIf
		//Atualizando a quantidade total de volumes
		If lRet .And. __lWmsNew
			If nVolume > 0
				(lRet := RecLock('DCW',.F.))
				DCW->DCW_QTVOLU := IIF((DCW->DCW_QTVOLU-nVolume)<0, 0, DCW->DCW_QTVOLU-nVolume)
				DCW->(MsUnlock())
			EndIf
			//Estorna o documento de conferencia nas ordens de serviços do WMS
			If lRet .And. !GrvCofDCFxD12(cDocto,cSerie,cFornec,cLoja,Space(6))
				lRet := .F.
			EndIf
		EndIf
	EndIf
	RestArea(aAreaDCY)
Return lRet

Static Function InTSAtuMVC(oModel)
Return A320COFDCY(oModel:GetModel("WMSA320DCZ"):GetValue("DCZ_EMBARQ"))
//----------------------------------------------------------
// Montagem embarque de conferencia
/*/{Protheus.doc} AddCofRec
Montagem embarque de conferencia

@author  Alexsander Burigo Corrêa
@version P12
@Since   01/08/12
@version 1.0
@obs     Montagem embarque de conferencia

/*/
//----------------------------------------------------------
Static Function AddCofRec()
Local aAreaDCW := DCW->( GetArea() )
Local lOk      := .F.
	// Filtros seleção
	If Pergunte('WMSA320A',.T.)
		nTipConf := MV_PAR09
		If FWExecView(STR0006,'WMSA320A',3,,{ || .T. },,,,{ || .T. }) == 0 // Montagem
			oBrwDCW:Refresh() // Mantém no registro
			oBrwDCW:GoBottom(.F.) // Posiciona na conferência incluída
		EndIf
	EndIf
	// Realiza a limpeza dos temporários
	delTabTmp('DLGSF1')
	// Reposiciona cursor
	RestArea(aAreaDCW)
Return .T.
//----------------------------------------------------------
// Elimina embarque de conferencia
/*/{Protheus.doc} DelCofRec
Elimina embarque de conferencia

@author  Alexsander Burigo Corrêa
@version P12
@Since   01/08/12
@version 1.0
@obs     Elimina embarque de conferencia

/*/
//----------------------------------------------------------
Static Function DelCofRec()
Local aAreaDCW := DCW->( GetArea() )
Local lRet     := .T.
	If DCW->DCW_SITEMB <= "4"
		If FWExecView(STR0008,'WMSA320',5,,{ || .T. },,,,{ || .T. }) == 0 // Exclusão
			oBrwDCW:Refresh(.T.)
		EndIf
	Else
		WmsMessage(STR0030+CLRF+STR0049,WMSA32001,1) // Exclusão permitida somente para conferência não iniciada! // Estorne todo o processo de conferência do recebimento, para então excluir o processo.
		lRet := .F.
	EndIf
	// Reposiciona cursor
	RestArea(aAreaDCW)
Return lRet
//----------------------------------------------------------
/*/{Protheus.doc} InforVolu
Informa a quantidade de volumes por nota fiscal de entrada

@author  Reinaldo Dias
@version P12
@Since   12/09/2015
@version 1.0
@obs     Montagem embarque de conferencia

/*/
//----------------------------------------------------------
Static Function InforVolu()
Local aAreaDCW := DCW->( GetArea() )
Local lOk      := .F.
	If DCW->DCW_SITEMB $ "1|3|4"
		If FWExecView(STR0054,'WMSA320C',MODEL_OPERATION_UPDATE,,{ || .T. },,,,{ || .T. }) == 0 // Informar Volumes
			 M->DCW_SITEMB := DCW->DCW_SITEMB
			 M->DCW_QTVOLU := DCW->DCW_QTVOLU
			 M->DCW_QTDIFE := DCW->DCW_QTVOLU - DCW->DCW_QTCONF
			oBrwDCW:Refresh()
			oBrwDCX:Refresh(.T.)
		EndIf
	ElseIf DCW->DCW_SITEMB == "2" //Volume em Andamento
		WmsMessage(STR0060,WMSA32002,1) //Conferência de volume em andamento. Finalize a conferência de volume primeiro.
		lRet := .F.
	ElseIf DCW->DCW_SITEMB > "4"
		WmsMessage(STR0061,WMSA32003,1) //Estorne a conferênica de produto para possibilitar informar a quantidade de volumes.
		lRet := .F.
	EndIf
	// Reposiciona cursor
	RestArea(aAreaDCW)
Return .T.

//----------------------------------------------------------
// Informa a quantidade de volumes conferida
/*/{Protheus.doc} ConferVolu
Informa a quantidade de volumes conferida

@author  Reinaldo Dias
@version P12
@Since   14/09/2015
@version 1.0
@obs     Montagem embarque de conferencia

/*/
//----------------------------------------------------------
Static Function ConferVolu()
Local oDlg      := Nil
Local nQtVolCon := DCW->DCW_QTCONF
Local nOpc      := 0

If DCW->DCW_SITEMB > "4"
	WmsMessage(STR0061,WMSA32004,1) //Estorne a conferênica de produto para possibilitar informar a quantidade de volumes.
	Return .F.
EndIf

RecLock('DCW',.F.)
DCW->DCW_SITEMB := "2" // Volume em Andamento
DCW->DCW_CODUSU := __cUserId
DCW->(MsUnlock())

DEFINE MSDIALOG oDlg TITLE STR0056 From 50,50 to 130,340 PIXEL  // Informar a quantidade de volumes conferido
@ 06,05 SAY STR0057              SIZE 60,08 OF oDlg PIXEL  // Quantidade Volumes:
@ 05,70 MSGET oGet VAR nQtVolCon SIZE 30,08 PICTURE PesqPict('DCW','DCW_QTCONF') OF oDlg PIXEL Valid(nQtVolCon >= 0)
DEFINE SBUTTON FROM 21,070 TYPE 1 ACTION (nOpc := 1,oDlg:End()) ENABLE Of oDlg
DEFINE SBUTTON FROM 21,110 TYPE 2 ACTION (,oDlg:End())          ENABLE Of oDlg
ACTIVATE DIALOG oDlg CENTERED

If nOpc == 1
	Reclock("DCW",.F.)
	DCW->DCW_QTCONF := nQtVolCon
	DCW->DCW_SITEMB := IIF(QtdComp(DCW->DCW_QTVOLU) == QtdComp(DCW->DCW_QTCONF),"3","4")
	DCW->DCW_CODUSU := __cUserId
	DCW->(MsUnLock())
	WmsMessage(IIF(DCW->DCW_SITEMB=="3",STR0058,STR0059),WMSA32005,1) //Conferência finalizada. // Conferência com divergência.
 EndIf

Return .T.



//----------------------------------------------------------
// Estorno da conferencia do embarque
/*/{Protheus.doc} EstCofRec
Estorno da conferencia do embarque

@author  Alexsander Burigo Corrêa
@version P12
@Since   01/08/12
@version 1.0
@obs     Estorno da conferencia do embarque
/*/
//----------------------------------------------------------
Static Function EstCofRec()
Local aAreaDCW := DCW->( GetArea() )
Local lRet     := .T.
	If DCW->DCW_SITEMB == "5"
		If WmsQuestion(STR0018) // Confirma o estorno de todo o processo de conferência?
			Begin Transaction
			DCW->(DbSetOrder(1)) // DCW_FILIAL+DCW_EMBARQ
			DCY->(DbSetOrder(1)) // DCY_FILIAL+DCY_EMBARQ...
			DCZ->(DbSetOrder(1)) // DCZ_FILIAL+DCZ_EMBARQ...
			// Deleta a conferência do embarque
			If DCZ->(DbSeek(xFilial('DCZ')+DCW->DCW_EMBARQ))
				While DCZ->(!Eof()) .And. DCZ->DCZ_EMBARQ == DCW->DCW_EMBARQ
					RecLock('DCZ',.F.)
					DCZ->(DbDelete())
					DCZ->(MsUnlock())
					DCZ->(DbSkip())
				EndDo
			EndIf
			// Ajusta os itens conferidos do embarque
			If DCY->(DbSeek(xFilial('DCY')+DCX->DCX_EMBARQ))
				While DCY->(!Eof()) .And. DCY->DCY_EMBARQ == DCX->DCX_EMBARQ
					RecLock('DCY',.F.)
					If QtdComp(DCY->DCY_QTORIG) > 0
						DCY->DCY_QTCONF := 0
					Else
						DCY->(DbDelete())
					EndIf
					DCY->(MsUnlock())
					DCY->(DbSkip())
				EndDo
			EndIf
			// Volta as notas fiscais para o status de não conferidas
			lRet := CofBlqSF1(DCW->DCW_EMBARQ) //Em Processo Conferencia
			// Marca o embarque como não iniciado
			If lRet
				If (lRet:=RecLock('DCW',.F.))
					If !__lWmsNew
						DCW->DCW_SITEMB := "1"
					Else
						DCW->DCW_SITEMB := IIf(DCW->DCW_QTCONF>0,IIf(QtdComp(DCW->DCW_QTVOLU) == QtdComp(DCW->DCW_QTCONF),"3","4"),"1")
					EndIf
					DCW->(MsUnlock())
				EndIf
			EndIf
			If !lRet
				DisarmTransaction()
			EndIf
			End Transaction
			BrwRefresh(.T.)
		EndIf
		If lRet
			ChkArm(3)
		EndIf
	Else
		WmsMessage(STR0026+CLRF+STR0045,WMSA32006,1) // Estorno permitido somente para embarque em andamento! // Efetue a reabertura da conferência de recebimento para poder estornar o processo.
		lRet := .F.
	EndIf
	RestArea(aAreaDCW)
Return lRet
//----------------------------------------------------------
/*/{Protheus.doc} WMSA320RAC
Reabertura da conferencia do embarque

@author  Alexsander Burigo Corrêa
@version P12
@Since   01/08/12
@obs     Reabertura da conferencia do embarque
/*/
//----------------------------------------------------------
Static Function ReabCofRec()
Local aAreaDCW  := DCW->(GetArea())
Local aAreaDCY  := DCY->(GetArea())
Local aAreaDCZ  := DCZ->(GetArea())
Local aAreaDCX  := DCX->(GetArea())
Local lReabrir  := .T.
Local lRet      := .T.
Local oRegraConv := Nil
Local oOrdSerExe := Nil
Local aRecDCF    := {}
Local nX         := 0
Local cEmbarque  := DCW->DCW_EMBARQ
	If DCW->DCW_SITEMB < "6"
		WmsMessage(STR0027,WMSA32008,1) // Reabertura permitida somente para recebimento conferido!
		lRet := .F.
	EndIf
	If lRet .And. DCW->DCW_TPCONF = '1'
		cQuery := "SELECT D0K.D0K_LOCAL,"
		cQuery +=       " D0K.D0K_LOTE,"
		cQuery +=       " D0K.D0K_SUBLOT,"
		cQuery +=       " D0K.D0K_QUANT,"
		cQuery +=       " SD1.R_E_C_N_O_ RECNOSD1"
		cQuery +=  " FROM "+RetSqlName('D0K')+" D0K, "+RetSqlName('SD1')+" SD1"
		cQuery += " WHERE D0K.D0K_FILIAL  = '"+xFilial('D0K')+"'"
		cQuery +=   " AND D0K.D0K_EMBARQ  = '"+cEmbarque+"'"
		cQuery +=   " AND D0K.D_E_L_E_T_  = ' '"
		cQuery +=   " AND SD1.D1_FILIAL   = '"+xFilial('SD1')+"'"
		cQuery +=   " AND SD1.D1_DOC      = D0K.D0K_DOC"
		cQuery +=   " AND SD1.D1_SERIE    = D0K.D0K_SERIE"
		cQuery +=   " AND SD1.D1_FORNECE  = D0K.D0K_FORNEC"
		cQuery +=   " AND SD1.D1_LOJA     = D0K.D0K_LOJA"
		cQuery +=   " AND SD1.D1_COD      = D0K.D0K_PROD"
		cQuery +=   " AND SD1.D1_ITEM     = D0K.D0K_ITEM"
		cQuery +=   " AND SD1.D1_TES      <> ' '" 
		cQuery +=   " AND SD1.D_E_L_E_T_  = ' '"
		cQuery := ChangeQuery(cQuery)
		cAliasSD1 := GetNextAlias()
		DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasSD1,.F.,.T.)
		If (cAliasSD1)->(!EoF())
			WmsMessage(STR0099,WMSA32083,1) // Conferência realizada como Prenota, não permitida a reabertura com o documento classificado.
			lRet := .F.
		EndIf
		(cAliasSD1)->(dbCloseArea())
	EndIf
	If lRet
		lReabrir := ChkArm(4)
		If lReabrir
			If WmsQuestion(STR0019) // Confirma a reabertura do processo de conferência?
				Begin Transaction
					// Volta as notas fiscais para o status de não conferidas
					lRet := CofBlqSF1(cEmbarque) // Em Processo Conferencia
					// Avalia as ordens de serviço e movimentos para retornar ao status inicial
					If lRet .And. __lWmsNew
						Processa({|| lRet := CofAvalDCF(cEmbarque,@aRecDCF)}, STR0068 , STR0067 + "...", .T.) // Reabrindo Conferência // Aguarde
					EndIf
					If lRet
						If (lRet:=RecLock('DCW',.F.))
							DCW->DCW_SITEMB := "5" // Produto em Andamento
							DCW->(MsUnlock())
						EndIf
					EndIf
					// Deve reagrupar os itens das pré-notas que foram conferidas num
					// processo anterior e foram registrados como divergências ou preenchidos os lotes
					cQuery := "SELECT D0K.D0K_LOCAL,"
					cQuery +=       " D0K.D0K_LOTE,"
					cQuery +=       " D0K.D0K_SUBLOT,"
					cQuery +=       " D0K.D0K_QUANT,"
					cQuery +=       " SD1.R_E_C_N_O_ RECNOSD1"
					cQuery +=  " FROM "+RetSqlName('D0K')+" D0K, "+RetSqlName('SD1')+" SD1"
					cQuery += " WHERE D0K.D0K_FILIAL  = '"+xFilial('D0K')+"'"
					cQuery +=   " AND D0K.D0K_EMBARQ  = '"+cEmbarque+"'"
					cQuery +=   " AND D0K.D_E_L_E_T_  = ' '"
					cQuery +=   " AND SD1.D1_FILIAL   = '"+xFilial('SD1')+"'"
					cQuery +=   " AND SD1.D1_DOC      = D0K.D0K_DOC"
					cQuery +=   " AND SD1.D1_SERIE    = D0K.D0K_SERIE"
					cQuery +=   " AND SD1.D1_FORNECE  = D0K.D0K_FORNEC"
					cQuery +=   " AND SD1.D1_LOJA     = D0K.D0K_LOJA"
					cQuery +=   " AND SD1.D1_COD      = D0K.D0K_PROD"
					cQuery +=   " AND SD1.D1_ITEM     = D0K.D0K_ITEM"
					cQuery +=   " AND SD1.D1_TES      = ' '" // Somente pré-nota
					cQuery +=   " AND SD1.D1_QUANT    > 0"
					cQuery +=   " AND SD1.D_E_L_E_T_  = ' '"
					cQuery := ChangeQuery(cQuery)
					cAliasSD1 := GetNextAlias()
					DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasSD1,.F.,.T.)
					While lRet .And. (cAliasSD1)->(!Eof())
						SD1->(DbGoTo((cAliasSD1)->RECNOSD1))
						// Ajusta as quantidades e valores caso seja necessário
						If QtdComp(SD1->D1_QUANT) != QtdComp((cAliasSD1)->D0K_QUANT)
							CofSubSD1(SD1->D1_QUANT-(cAliasSD1)->D0K_QUANT)
						EndIf
						// Ajusta as informações originais da SD1
						RecLock('SD1',.F.)
						SD1->D1_LOCAL   := (cAliasSD1)->D0K_LOCAL
						SD1->D1_LOTECTL := (cAliasSD1)->D0K_LOTE
						SD1->D1_NUMLOTE := (cAliasSD1)->D0K_SUBLOT
						SD1->D1_QTDCONF := 0
						SD1->(MsUnlock())
						(cAliasSD1)->(DbSkip())
					EndDo
					(cAliasSD1)->(DbCloseArea())
					// Deve excluir os itens das pré-notas que foram conferidas num
					// processo anterior e foram registrados como divergências ou preenchidos
					// os lotes, porém não existiam originalmente nos documentos
					cQuery := "SELECT SD1.R_E_C_N_O_ RECNOSD1"
					cQuery +=  " FROM "+RetSqlName('DCX')+" DCX, "+RetSqlName('SD1')+" SD1"
					cQuery += " WHERE DCX.DCX_FILIAL  = '"+xFilial('DCX')+"'"
					cQuery +=   " AND DCX.DCX_EMBARQ  = '"+cEmbarque+"'"
					cQuery +=   " AND DCX.D_E_L_E_T_  = ' '"
					cQuery +=   " AND SD1.D1_FILIAL   = '"+xFilial('SD1')+"'"
					cQuery +=   " AND SD1.D1_DOC      = DCX.DCX_DOC"
					cQuery +=   " AND SD1.D1_SERIE    = DCX.DCX_SERIE"
					cQuery +=   " AND SD1.D1_FORNECE  = DCX.DCX_FORNEC"
					cQuery +=   " AND SD1.D1_LOJA     = DCX.DCX_LOJA"
					cQuery +=   " AND SD1.D1_TES      = ' '" // Somente pré-nota
					cQuery +=   " AND SD1.D1_QUANT    > 0"
					cQuery +=   " AND SD1.D_E_L_E_T_  = ' '"
					cQuery +=   " AND NOT EXISTS (SELECT 1"
					cQuery +=                     " FROM "+RetSqlName('D0K')+" D0K"
					cQuery +=                    " WHERE D0K.D0K_FILIAL = '"+xFilial('D0K')+"'"
					cQuery +=                      " AND D0K.D0K_EMBARQ  = '"+cEmbarque+"'"
					cQuery +=                      " AND D0K.D0K_DOC = SD1.D1_DOC"
					cQuery +=                      " AND D0K.D0K_SERIE = SD1.D1_SERIE"
					cQuery +=                      " AND D0K.D0K_FORNEC = SD1.D1_FORNECE"
					cQuery +=                      " AND D0K.D0K_LOJA = SD1.D1_LOJA"
					cQuery +=                      " AND D0K.D0K_PROD = SD1.D1_COD"
					cQuery +=                      " AND D0K.D0K_ITEM = SD1.D1_ITEM"
					cQuery +=                      " AND D0K.D_E_L_E_T_  = ' ')"
					cQuery := ChangeQuery(cQuery)
					cAliasSD1 := GetNextAlias()
					DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasSD1,.F.,.T.)
					While lRet .And. (cAliasSD1)->(!Eof())
						SD1->(DbGoTo((cAliasSD1)->RECNOSD1))
						// Exclui o excesso da pré-nota
						RecLock('SD1',.F.)
						SD1->(DbDelete())
						SD1->(MsUnlock())
						(cAliasSD1)->(DbSkip())
					EndDo
					(cAliasSD1)->(DbCloseArea())
					// Zerando todas as quantidades conferidas
					// Deve fazer separado, pois pode ter sido reaberto uma conferência após
					// classificar uma nota fiscal que foi conferida originalmente como pré-nota
					cAliasSD1 := GetNextAlias()
					cQuery := "SELECT SD1.R_E_C_N_O_ RECNOSD1"
					cQuery +=  " FROM "+RetSqlName('SD1')+" SD1"
					cQuery += " INNER JOIN "+RetSqlName("DCX")+" DCX"
					cQuery +=    " ON DCX.DCX_FILIAL = '"+xFilial('DCX')+"'"
					cQuery +=   " AND DCX.DCX_EMBARQ = '"+cEmbarque+"'"
					cQuery +=   " AND DCX.DCX_DOC = SD1.D1_DOC"
					cQuery +=   " AND DCX.DCX_SERIE = SD1.D1_SERIE"
					cQuery +=   " AND DCX.DCX_FORNEC = SD1.D1_FORNECE"
					cQuery +=   " AND DCX.DCX_LOJA = SD1.D1_LOJA"
					cQuery +=   " AND DCX.D_E_L_E_T_ = ' '"
					cQuery += " WHERE SD1.D1_FILIAL  = '"+xFilial('SD1')+"'"
					cQuery +=   " AND SD1.D1_QUANT > 0"
					cQuery +=   " AND SD1.D1_QTDCONF > 0"
					cQuery +=   " AND SD1.D_E_L_E_T_ = ' '"
					cQuery := ChangeQuery(cQuery)
					cAliasSD1 := GetNextAlias()
					DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasSD1,.F.,.T.)
					While lRet .And. (cAliasSD1)->(!Eof())
						SD1->(DbGoTo((cAliasSD1)->RECNOSD1))
						RecLock('SD1',.F.)
						SD1->D1_QTDCONF := 0
						SD1->(MsUnlock())
						(cAliasSD1)->(DbSkip())
					EndDo
					(cAliasSD1)->(DbCloseArea())
					If !lRet
						DisarmTransaction()
					EndIf
				End Transaction

				If lRet
					If Len(aRecDCF) > 0
						oRegraConv := WMSBCCRegraConvocacao():New()
						oOrdSerExe := WMSDTCOrdemServicoExecute():New()

						For nX := 1 To Len(aRecDCF)
							oOrdSerExe:SetArrLib(oRegraConv:GetArrLib())
							oOrdSerExe:GoToDCF(aRecDCF[nX])
							If oOrdSerExe:ExecuteDCF()
								// Usado na regra de sequencia para verificar itens processados anteriormente.
								If aScan(oRegraConv:GetArrWMs(),{|x| x[1]+x[2]+x[3]+x[4]+x[5]+x[6]==oOrdSerExe:oProdLote:GetArmazem()+oOrdSerExe:GetServico()+oOrdSerExe:GetCarga()+oOrdSerExe:GetDocto()+oOrdSerExe:GetCliFor()+oOrdSerExe:GetLoja()}) == 0
									aAdd(oRegraConv:GetArrWMs(),{oOrdSerExe:oProdLote:GetArmazem(),oOrdSerExe:GetServico(),oOrdSerExe:GetCarga(),oOrdSerExe:GetDocto(),oOrdSerExe:GetCliFor(),oOrdSerExe:GetLoja()})
								EndIf
								// O wms devera avaliar as regras para convocacao do servico e disponibilizar os
								// registros do D12 para convocacao
								oRegraConv:LawExecute()
							Else
								WmsMessage( oOrdSerExe:GetErro(),WMSA32061,2)
							EndIf
						Next nX

						oRegraConv:Destroy()
						oOrdSerExe:Destroy()
					EndIf
				EndIf
				// Verificar status da conferencia de recebimento.
				A320COFDCY(cEmbarque)

				BrwRefresh(.T.)
			EndIf
		Else
			WmsMessage(STR0028,WMSA32007,1) // Reabertura não permitida, recebimento possui documento já armazenado!
		EndIf
	EndIf
	RestArea(aAreaDCX)
	RestArea(aAreaDCZ)
	RestArea(aAreaDCY)
	RestArea(aAreaDCW)
Return lRet
//----------------------------------------------------------
// Finalizar conferencia do embarque
/*/{Protheus.doc} FinCofRec
Finalizar conferencia do embarque

@author  Alexsander Burigo Corrêa
@version P12
@Since   01/08/12
@version 1.0
@obs     Finalizar conferencia do embarque

/*/
//----------------------------------------------------------
Static Function FinCofRec()
Local aAreaDCW  := DCW->(GetArea())
Local aAreaDCY  := DCY->(GetArea())
Local aAreaDCZ  := DCZ->(GetArea())
Local aAreaDCX  := DCX->(GetArea())
Local lEncerra  := .F.
Local lDiverge  := .F.
Local lRet      := .T.
	If DCW->DCW_SITEMB <> "5"
		WmsMessage(STR0025,WMSA32009,1) // Finalização permitida somente para embarque em andamento!
		Return .F.
	EndIf
	If !WmsQuestion(STR0022) // Confirma a finalização do processo de conferência?
		Return .F.
	EndIf
	// Força a releitura do registro
	DCW->( DbSeek(xFilial('DCW')+DCW->DCW_EMBARQ) )
	If DCW->DCW_SITEMB $ '6|7'
		WmsMessage(STR0032,WMSA32010,1) // Conferencia já finalizada por outro processo!
		Return .F.
	EndIf
	// Verifica se algum item foi conferido
	DCY->( dbSetOrder(1) )
	// DCY_FILIAL+DCY_EMBARQ+DCY_PROD+DCY_LOTE+DCY_SUBLOT
	DCY->( dbSeek(xFilial('DCY')+DCW->DCW_EMBARQ) )
	While !DCY->( Eof() ) .And.;
			DCY->DCY_FILIAL == xFilial('DCY') .And.;
			DCY->DCY_EMBARQ == DCW->DCW_EMBARQ .And.;
			lEncerra == .F.
		If QtdComp(DCY->DCY_QTCONF) > QtdComp(0)
			lEncerra := .T.
		EndIf
		DCY->( dbSkip() )
	EndDo

	If !lEncerra
		WmsMessage(STR0023,WMSA32011,1) // Finalização não permitida. Não foi conferido nenhuma quantidade.
		Return .F.
	EndIf

	// Verifica se algum item foi conferido
	DCY->( dbSetOrder(1) )
	// DCY_FILIAL+DCY_EMBARQ+DCY_PROD+DCY_LOTE+DCY_SUBLOT
	DCY->( dbSeek(xFilial('DCY')+DCW->DCW_EMBARQ) )
	While !DCY->( Eof() ) .And.;
			DCY->DCY_FILIAL == xFilial('DCY') .And.;
			DCY->DCY_EMBARQ == DCW->DCW_EMBARQ .And.;
			lDiverge == .F.
		If QtdComp(DCY->DCY_QTORIG) > 0 .And. QtdComp(DCY->DCY_QTORIG) <> QtdComp(DCY->DCY_QTCONF)
			lDiverge := .T.
		EndIf
		DCY->( dbSkip() )
	EndDo
	If lDiverge
		If !WmsQuestion(STR0033) // Foram encontradas divergencias na contagem. Confirma encerramento?
			Return .F.
		EndIf
	EndIf
	// Verifica se todos os parametros estão preechidos quando pelo menos um está parametrizado 
	If lDiverge .And. !__lClParam .And. !(__lMovEx .And. __lMovFt)
		WmsMessage(STR0093,WMSA32081,2) // Parametros de recebimento estão incompletos (WMSX000 - Recebimento)!
	EndIf

	Processa({|| lRet := A320FINCOF(DCW->DCW_EMBARQ)}, STR0069, STR0067 + "...", .T.) // Finalizando Conferência // Aguarde
	If lRet
		BrwRefresh(.T.)
	Else
		WmsMessage(STR0044,WMSA32012,2) // Não foi possível finalizar a conferência.
	EndIf
	RestArea(aAreaDCX)
	RestArea(aAreaDCZ)
	RestArea(aAreaDCY)
	RestArea(aAreaDCW)
Return .T.
//----------------------------------------------------------
// Inclusão do documento
/*/{Protheus.doc} AddDocCof
Inclusão do documento

@author  Alexsander Burigo Corrêa
@version P12
@Since   01/08/12
@version 1.0
@obs     Inclusão do documento

/*/
//----------------------------------------------------------
Static Function AddDocCof()
Local aAreaDCW := DCW->( GetArea() )
	If DCW->DCW_SITEMB < "6"
		// Filtros seleção
		If Pergunte('WMSA320A',.T.)
			nTipConf := IIF(!Empty(DCW->DCW_TPCONF),Val(DCW->DCW_TPCONF),1)
			If nTipConf <> MV_PAR09
				WmsMessage(STR0094+CLRF+WmsFmtMsg(STR0095,{{"[VAR01]",IIF(nTipConf == 1,STR0096,STR0097)}}),WMSA32082,1) //Tipo da conferência solicitada difere da conferência de recebimento. // Serão filtrados os documentos do tipo [VAR01] //Documento Entrada //Pré-Nota
			Endif
			If FWExecView(STR0006,'WMSA320A',4,,{ || .T. },,,,{ || .T. }) == 0 // Montagem
				BrwRefresh(.T.)
				oBrwDCW:Refresh() // Mantém no registro
			EndIf
		EndIf
		If Select('DLGSF1') <> 0
			// Realiza a limpeza dos temporários
			delTabTmp('DLGSF1')
		EndIf
	Else
		WmsMessage(STR0024+CLRF+STR0037,WMSA32013,1) // Recebimento conferido, operação não permitida! // Efetue a reabertura da conferência de recebimento para poder incluir um novo documento.
	EndIf
	RestArea(aAreaDCW)
Return .T.
//----------------------------------------------------------
// Exclusão do documento
/*/{Protheus.doc} DelDocCof
Exclusão do documento

@author  Alexsander Burigo Corrêa
@version P12
@Since   01/08/12
@version 1.0
@obs     Exclusão do documento

/*/
//----------------------------------------------------------
Static Function DelDocCof()
Local aAreaDCW := DCW->( GetArea() )
Local aAreaAnt  := GetArea()
Local cQuery    := ""
Local cAliasQry := ""
Local cCountDCX := 0
Local lRet      := .T.
	If DCW->DCW_SITEMB < "6"
		cQuery := "SELECT COUNT(*) AS DCX_CONT "
		cQuery +=  " FROM "+RetSqlName("DCX")
		cQuery += " WHERE DCX_FILIAL = '"+xFilial("DCX")+"'"
		cQuery +=   " AND DCX_EMBARQ = '"+DCW->DCW_EMBARQ+"'"
		cQuery +=   " AND D_E_L_E_T_ = ' '"
		cQuery := ChangeQuery(cQuery)
		cAliasQry := GetNextAlias()
		DBUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.F.,.T.)
		cCountDCX := (cAliasQry)->DCX_CONT
		(cAliasQry)->( DbCloseArea() )

		If cCountDCX > 1
			If FWExecView(STR0008, 'WMSA320', 4, , { || .T. },,,,{ || .T. } ) == 0 // Exclusão
				BrwRefresh(.T.)
				oBrwDCW:Refresh() // Mantém no registro
			EndIf
		Else
			WmsMessage(STR0029+CLRF+STR0048,WMSA32014,1) // Exclusão documento não permitida, exclua o recebimento!
		EndIf
	Else
		WmsMessage(STR0024+CLRF+STR0050,WMSA32015,1) // Recebimento conferido, operação não permitida! // Efetue a reabertura da conferência de recebimento para poder excluir o documento atual.
	EndIf
	RestArea(aAreaAnt)
	RestArea(aAreaDCW)
Return .T.
//----------------------------------------------------------
// Estorna conferencia do produto
/*/{Protheus.doc} EstCofPrd
Estorna conferencia do produto

@author  Alexsander Burigo Corrêa
@version P12
@Since   01/08/12
@version 1.0
@obs     Estorna conferencia do produto

/*/
//----------------------------------------------------------
Static Function EstCofPrd()
Local aAreaDCW := DCW->( GetArea() )
	If DCW->DCW_SITEMB == "5"
		If DCY->DCY_QTCONF <> 0
			If FWExecView(STR0040, 'WMSA320', 4, , { || .T. },,,,{ || .T. } ) == 0 // Estornar produto
				ChkArm(5)
			EndIf
		Else
			WmsMessage(STR0031+CLRF+STR0047,WMSA32016,1) // Não há quantidade conferida para o produto! // Escolha outro produto que possua quantidade conferida.
		EndIf
	Else
		WmsMessage(STR0026+CLRF+STR0045,WMSA32017,1) // Estorno permitido somente para recebimento em andamento! // Efetue a reabertura da conferência de recebimento para poder estornar o processo.
	EndIf
	BrwRefresh()
	RestArea(aAreaDCW)
Return .T.
//----------------------------------------------------------
// Estorna conferencia do produto, lote e sublote
/*/{Protheus.doc} EstPrdCof
Estorna conferencia do produto, lote e sublote

@author  Alexsander Burigo Corrêa
@version P12
@Since   01/08/12
@version 1.0
@obs     Estorna conferencia do produto, lote e sublote

/*/
//----------------------------------------------------------
Static Function EstPrdCof()
Local aAreaDCW := DCW->( GetArea() )
Local lRet  := .T.
	If DCW->DCW_SITEMB == "5"
		If DCY->DCY_QTCONF <> 0
			If FWExecView(STR0041, 'WMSA320', 4, , { || .T. },,,,{ || .T. } ) == 0 // Estornar item
				ChkArm(5)
			EndIf
		Else
			WmsMessage(STR0031+CLRF+STR0047,WMSA32018,1) // Não há quantidade conferida para o produto!
		EndIf
	Else
		WmsMessage(STR0026+CLRF+STR0045,WMSA32019,1) // Estorno permitido somente para recebimento em andamento! // Efetue a reabertura da conferência de recebimento para poder estornar o processo.
	EndIf
	BrwRefresh()
	RestArea(aAreaDCW)
Return lRet
//----------------------------------------------------------
// Registras conferencia manual
/*/{Protheus.doc} RegCofOpe
Registrar conferencia manual

@author  Alexsander Burigo Corrêa
@version P12
@Since   01/08/12
@version 1.0
@obs     Registrar conferencia manual

/*/
//----------------------------------------------------------
Static Function RegCofOpe()
Local aAreaDCW := DCW->( GetArea() )
Local aAreaAnt := GetArea()
	If DCW->DCW_SITEMB < "6"
		If DCW->DCW_SITEMB == "2" //Volume em Andamento
			WmsMessage(STR0060,WMSA32026,1) //Conferência de volume em andamento. Finalize a conferência de volume primeiro.
			lRet := .F.
		Else
			If FWExecView(STR0042,'WMSA320B',4,,{ || .T. },,10,,{ || .T. } ) == 0  // Conferir Item
				M->DCW_SITEMB := DCW->DCW_SITEMB
				oBrwDCW:Refresh()  // Mantém no registro
				DCY->(DbSetOrder(2))
				oBrwDCY:Refresh(.T.)
				DCZ->(dbSetOrder(2))
				oBrwDCZ:Refresh(.T.)
			EndIf
		Endif
	Else
		WmsMessage(STR0024+CLRF+STR0051,WMSA32020,1) // Recebimento conferido, operação não permitida! // Efetue a reabertura da conferência de recebimento para poder conferir um novo item.
	EndIf
	RestArea(aAreaAnt)
	RestArea(aAreaDCW)
Return .T.
//----------------------------------------------------------
// Estorna conferencia do operador
/*/{Protheus.doc} EstCofOpe
Estorna conferencia do operador

@author  Alexsander Burigo Corrêa
@version P12
@Since   01/08/12
@version 1.0
@obs     Estorna conferencia do operador

/*/
//----------------------------------------------------------
Static Function EstCofOpe()
	If DCW->DCW_SITEMB == "5"
		If FWExecView(STR0043, 'WMSA320', 4, , { || .T. },,,,{ || .T. } ) == 0 // Estornar Operador
			ChkArm(6)
		EndIf
	Else
		WmsMessage(STR0026+CLRF+STR0045,WMSA32021,1) // Estorno permitido somente para recebimento em andamento! // Efetue a reabertura da conferência de recebimento para poder estornar o processo.
	EndIf
	BrwRefresh()
Return .T.

//----------------------------------------------------------
// Estorna conferencia operadores e produtos
/*/{Protheus.doc} EstOpeCof
Estorna conferencia operador e produto

@author  Alexsander Burigo Corrêa
@version P12
@Since   01/08/12
@version 1.0
@obs     Estorna conferencia operador e produto

/*/
//----------------------------------------------------------
Static Function EstOpeCof()
	If DCW->DCW_SITEMB == "5"
		// Elimina registro das conferencias do operador
		If FWExecView(STR0041, 'WMSA320', 4, , { || .T. },,,,{ || .T. } ) == 0 // Estornar item
			ChkArm(7)
		EndIf
	Else
		WmsMessage(STR0026+CLRF+STR0045,WMSA32022,1) // Estorno permitido somente para recebimento em andamento! // Efetue a reabertura da conferência de recebimento para poder estornar o processo.
	EndIf
	BrwRefresh()
Return .T.
//----------------------------------------------------------
// Liberar conferencia do produto, lote e sublote
/*/{Protheus.doc} LibCofPrd
Liberar conferencia do produto, lote e sublote

@author  Alexsander Burigo Corrêa
@version P12
@Since   01/08/12
@version 1.0
@obs     Liberar conferencia do produto, lote e sublote

/*/
//----------------------------------------------------------
Static Function LibCofPrd()
Local lRet      := .T.
Local nQtConf   := 0
Local cAliasDCY := ""
	If DCW->DCW_SITEMB < "6"
		If DCY->DCY_QTCONF == 0
			If WmsQuestion(STR0010) // Confirma a liberação do produto sem conferência?
				Begin Transaction
					// Efetuando a liberação da quantidade total do produto
					nQtConf := DCY->DCY_QTORIG
					// Se liberou tudo, deve lançar um registro para o usuário
					// Grava conferencia
					cAliasDCY := GetNextAlias()
					cQuery := " SELECT DCY.DCY_PRDORI, DCY.DCY_PROD"
					If __lWmsNew
						cQuery += ", D11.D11_QTMULT "
					EndIf
					cQuery += " FROM "+RetSqlName("DCY")+" DCY"
					If __lWmsNew
						cQuery += ", "+RetSqlName("D11")+" D11"
					EndIf
					cQuery += " WHERE DCY.DCY_FILIAL = '"+xFilial("DCY")+"'"
					cQuery += " AND DCY.DCY_EMBARQ = '"+DCY->DCY_EMBARQ+"'"
					cQuery += " AND DCY.DCY_PRDORI = '"+DCY->DCY_PROD+"'"
					cQuery += " AND DCY.DCY_PRDORI <> DCY_PROD"
					cQuery += " AND DCY.DCY_LOTE = '"+DCY->DCY_LOTE+"'"
					cQuery += " AND DCY.DCY_SUBLOT = '"+DCY->DCY_SUBLOT+"'"
					cQuery += " AND DCY.DCY_QTCONF = 0"
					cQuery += " AND DCY.D_E_L_E_T_ = ''"
					If __lWmsNew
						cQuery += " AND D11.D11_FILIAL = '"+xFilial("D11")+"'"
						cQuery += " AND D11.D11_PRDORI = DCY_PRDORI"
						cQuery += " AND D11.D11_PRDCMP = DCY_PROD"
						cQuery += " AND D11.D_E_L_E_T_ = ''"
					EndIf
					cQuery := ChangeQuery(cQuery)
					dbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasDCY,.F.,.T.)
					If !(cAliasDCY)->( Eof() )
						While !(cAliasDCY)->( Eof() )
							nQuant := IIf(__lWmsNew,nQtConf * (cAliasDCY)->D11_QTMULT, nQtConf )

							RecLock('DCZ',.T.)
							DCZ->DCZ_FILIAL := xFilial('DCZ')
							DCZ->DCZ_EMBARQ := DCY->DCY_EMBARQ
							DCZ->DCZ_OPER   := __cUserID
							DCZ->DCZ_PRDORI := (cAliasDCY)->DCY_PRDORI
							DCZ->DCZ_PROD   := (cAliasDCY)->DCY_PROD
							DCZ->DCZ_LOTE   := DCY->DCY_LOTE
							DCZ->DCZ_SUBLOT := DCY->DCY_SUBLOT
							DCZ->DCZ_QTCONF := nQuant
							DCZ->(MsUnLock())

							(cAliasDCY)->(dbSkip())
						EndDo
					Else
						RecLock('DCZ',.T.)
						DCZ->DCZ_FILIAL := xFilial('DCZ')
						DCZ->DCZ_EMBARQ := DCY->DCY_EMBARQ
						DCZ->DCZ_OPER   := __cUserID
						DCZ->DCZ_PRDORI := DCY->DCY_PRDORI
						DCZ->DCZ_PROD   := DCY->DCY_PROD
						DCZ->DCZ_LOTE   := DCY->DCY_LOTE
						DCZ->DCZ_SUBLOT := DCY->DCY_SUBLOT
						DCZ->DCZ_QTCONF := nQtConf
						DCZ->(MsUnlock())
					EndIf
					(cAliasDCY)->( DBCloseArea() )
					// Atualiza informações embarque
					lRet := A320COFDCY(DCY->DCY_EMBARQ)
					If lRet .And. DCW->DCW_SITEMB <> "5"
						If (lRet := RecLock('DCW',.F.))
							DCW->DCW_SITEMB := "5" // Produto em Andamento
							DCW->(MsUnlock())
						EndIf
					EndIf
					If !lRet
						DisarmTransaction()
					EndIf
				End Transaction
				M->DCW_SITEMB := DCW->DCW_SITEMB
				oBrwDCW:Refresh() // Mantém no registro
				DCY->(dbSetOrder(2))
				oBrwDCY:Refresh(.T.)
				DCZ->(dbSetOrder(2))
				oBrwDCZ:Refresh(.T.)
			EndIf
		Else
			WmsMessage(STR0036+CLRF+STR0046,WMSA32023,1) // Liberação sem conferência permitida somente quando não existe nenhuma quantidade conferida para o produto!
		EndIf
	Else
		WmsMessage(STR0024+CLRF+STR0052,WMSA32024,1) // Recebimento conferido, operação não permitida! // Efetue a reabertura da conferência de recebimento para liberar o produto sem conferência.
	EndIf
Return lRet
//----------------------------------------------------------
// Embarques
/*/{Protheus.doc} StatusProd
Status conferência produto

@author  Alexsander Burigo Corrêa
@version P11 R7
@Since   01/07/12
@obs     Status conferência produto

/*/
//----------------------------------------------------------
Static Function StatusProd()
Local cRet
	If DCY->DCY_QTCONF == 0
		cRet := "BR_VERMELHO"
	ElseIf QtdComp(DCY->DCY_QTORIG) <> QtdComp(DCY->DCY_QTCONF) .AND. DCW->DCW_SITEMB = "5"
		cRet := "BR_AMARELO"
	ElseIf QtdComp(DCY->DCY_QTORIG) <> QtdComp(DCY->DCY_QTCONF) .AND. DCW->DCW_SITEMB > "5"
		cRet := "BR_AZUL"
	Else
		cRet := "BR_VERDE"
	EndIf
Return cRet
//----------------------------------------------------------
/*/{Protheus.doc} CofAtuSD1
Atualiza a SD1, quebrando as quantidades de acordo com falta
ou sobra na pré-nota de entrada

@author  Guilherme A. Metzger
@version P11
@since   18/11/14
/*/
//----------------------------------------------------------
Static Function CofAtuSD1(cTipo,nQuant,nRecnoSD1,cLocal,lExcTotal,cProduto,cLote,cSubLote)
Local aAreaAnt  := GetArea()
Local aAreaSD1  := SD1->(GetArea())
Local cQuery    := ""
Local cAliasSD1 := GetNextAlias()
Local aSD1      := {}
Local nItem     := 0
Local nQtd2Un   := 0
Local nPeso     := 0
Local nBaseICM  := 0
Local nValDesc  := 0
Local nBaseIPI  := 0
Local nII       := 0
Local nValCMAJ  := 0
Local nBaseIMP5 := 0
Local nBaseIMP6 := 0
Local nValIMP5  := 0
Local nValIMP6  := 0
Local nDespesa  := 0
Local nI        := 0
Local cLocAnt   := ""

Default lExcTotal := .F.
	// Posiciona na SD1 correspondente
	SD1->(DbGoTo(nRecnoSD1))
	cLocAnt := SD1->D1_LOCAL
	// Se for falta e a quantidade for igual a do item, só altera o local
	If cTipo == "F" .And. nQuant == SD1->D1_QUANT
		RecLock('SD1',.F.)
		// Se armazem falta diferente do armazem do item do documento
		SD1->D1_LOCAL   := cLocal
		SD1->(MsUnlock())
	Else
		cQuery := "SELECT MAX(D1_ITEM) AS D1_ITEM"
		cQuery +=  " FROM "+RetSqlName('SD1')+" SD1"
		cQuery += " WHERE D1_FILIAL  = '"+xFilial('SD1')+"'"
		cQuery +=   " AND D1_DOC = '"+SD1->D1_DOC+"'"
		cQuery +=   " AND D1_SERIE = '"+SD1->D1_SERIE+"'"
		cQuery +=   " AND D1_FORNECE = '"+SD1->D1_FORNECE+"'"
		cQuery +=   " AND D1_LOJA = '"+SD1->D1_LOJA+"'"
		cQuery +=   " AND D1_QUANT > 0"
		cQuery +=   " AND D_E_L_E_T_ = ' '"
		cQuery := ChangeQuery(cQuery)
		DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasSD1,.F.,.T.)
		If (cAliasSD1)->(!Eof())
			nItem := Soma1((cAliasSD1)->D1_ITEM)
		EndIf
		(cAliasSD1)->(DbCloseArea())
		If !lExcTotal
			// Calcula e guarda os valores para o novo item, seja ele de excesso ou falta
			nBaseIPI := (SD1->D1_BASEIPI * nQuant) / SD1->D1_QUANT
			nBaseICM := (SD1->D1_BASEICM * nQuant) / SD1->D1_QUANT
			nQtd2Un  := (SD1->D1_QTSEGUM * nQuant) / SD1->D1_QUANT
			nPeso    := (SD1->D1_PESO    * nQuant) / SD1->D1_QUANT
			nValDesc := (SD1->D1_VALDESC * nQuant) / SD1->D1_QUANT
			nII      := (SD1->D1_II      * nQuant) / SD1->D1_QUANT
			nValCMAJ := (SD1->D1_VALCMAJ * nQuant) / SD1->D1_QUANT
			nBaseIMP5:= (SD1->D1_BASIMP5 * nQuant) / SD1->D1_QUANT
			nBaseIMP6:= (SD1->D1_BASIMP6 * nQuant) / SD1->D1_QUANT
			nValIMP5 := (SD1->D1_VALIMP5 * nQuant) / SD1->D1_QUANT
			nValIMP6 := (SD1->D1_VALIMP6 * nQuant) / SD1->D1_QUANT
			nDespesa := (SD1->D1_DESPESA * nQuant) / SD1->D1_QUANT
		EndIf
		If cTipo == "F"
			// Diminui a quantidade faltante do item atual
			CofSubSD1(nQuant)
		EndIf
		//Copia para o array o registro a ser duplicado
		For nI := 1 To SD1->(FCount())
			If SD1->(FieldName(nI)) == "D1_ITEM"
				AAdd(aSD1, nItem)
			ElseIf SD1->(FieldName(nI)) == "D1_QUANT"
				AAdd(aSD1, nQuant)
			ElseIf SD1->(FieldName(nI)) == "D1_TOTAL"
				AAdd(aSD1, Iif(lExcTotal,0,nQuant * SD1->D1_VUNIT))
			ElseIf SD1->(FieldName(nI)) == "D1_LOCAL"
				AAdd(aSD1, PadR(cLocal,Len(SD1->D1_LOCAL)))
			ElseIf SD1->(FieldName(nI)) == "D1_QTSEGUM"
				AAdd(aSD1, nQtd2Un)
			ElseIf SD1->(FieldName(nI)) == "D1_PESO"
				AAdd(aSD1, nPeso)
			ElseIf SD1->(FieldName(nI)) == "D1_BASEICM"
				AAdd(aSD1, nBaseICM)
			ElseIf SD1->(FieldName(nI)) == "D1_VALDESC"
				AAdd(aSD1, nValDesc)
			ElseIf SD1->(FieldName(nI)) == "D1_BASEIPI"
				AAdd(aSD1, nBaseIPI)
			ElseIf SD1->(FieldName(nI)) == "D1_II"
				AAdd(aSD1, nII)
			ElseIf SD1->(FieldName(nI)) == "D1_VALCMAJ"
				AAdd(aSD1, nValCMAJ)
			ElseIf SD1->(FieldName(nI)) == "D1_BASIMP5"
				AAdd(aSD1, nBaseIMP5)
			ElseIf SD1->(FieldName(nI)) == "D1_BASIMP6"
				AAdd(aSD1, nBaseIMP6)
			ElseIf SD1->(FieldName(nI)) == "D1_VALIMP5"
				AAdd(aSD1, nValIMP5)
			ElseIf SD1->(FieldName(nI)) == "D1_VALIMP6"
				AAdd(aSD1, nValIMP6)
			ElseIf SD1->(FieldName(nI)) == "D1_DESPESA"
				AAdd(aSD1, nDespesa)
			ElseIf SD1->(FieldName(nI)) == "D1_QTDCONF"
				AAdd(aSD1, Iif(cTipo=='F',0,nQuant))
			ElseIf SD1->(FieldName(nI)) == "D1_NUMSEQ"
				AAdd(aSD1, ProxNum())
			ElseIf lExcTotal .And. SD1->(FieldName(nI)) == "D1_COD"
				AAdd(aSD1, cProduto)
			ElseIf lExcTotal .And. SD1->(FieldName(nI)) == "D1_LOTECTL"
				AAdd(aSD1, cLote)
			ElseIf lExcTotal .And. SD1->(FieldName(nI)) == "D1_NUMLOTE"
				AAdd(aSD1, cSubLote)
			ElseIf lExcTotal .And. SD1->(FieldName(nI)) == "D1_VUNIT"
				AAdd(aSD1, 0)
			ElseIf lExcTotal .And. SD1->(FieldName(nI)) == "D1_DTDIGIT"
				AAdd(aSD1, dDataBase)
			ElseIf lExcTotal .And. SD1->(FieldName(nI)) == "D1_DTVALID"
				SB1->(DbSetOrder(1))
				SB1->(DbSeek(xFilial('SB1')+cProduto))
				AAdd(aSD1, dDataBase + SB1->B1_PRVALID)
			Else
				AAdd(aSD1,SD1->(FieldGet(nI)))
			EndIf
		Next nI
		//Cria o novo item na SD1
		RecLock('SD1',.T.)
		For nI := 1 To SD1->(FCount())
			SD1->(FieldPut(nI,aSD1[nI]))
		Next nI
		SD1->D1_VALIPI := (SD1->D1_BASEIPI * (SD1->D1_IPI / 100))
		SD1->D1_VALICM := (SD1->D1_BASEICM * (SD1->D1_PICM / 100))
		SD1->(MsUnlock())
		// Valida se SB2 existe
		WmsAvalSB2(SD1->D1_LOCAL,SD1->D1_COD)
		// Ajusta SB2->B2_NAOCLAS
		If SB2->(dbSeek(xFilial("SB2")+SD1->D1_COD+SD1->D1_LOCAL))
			// Grava
			RecLock('SB2',.F.)
			SB2->B2_NAOCLAS += nQuant
			SB2->(MsUnlock())
		EndIf
	EndIf
	// Se armazem falta diferente do armazem do item do documento
	If cLocAnt <> cLocal
		RecLock('SD1',.F.)
		If cTipo == "F"
			SD1->D1_SERVIC  := __cWmsSrFt
			SD1->D1_ENDER   := __cWmsEnFt
		Else
			SD1->D1_SERVIC  := __cWmsSrEx
			SD1->D1_ENDER   := __cWmsEnEx
		EndIf
		SD1->D1_PEDIDO  := ""
		SD1->D1_ITEMPC  := ""
		SD1->(MsUnlock())
	EndIf
	// Restaura
	RestArea(aAreaSD1)
	RestArea(aAreaAnt)
Return .T.
//----------------------------------------------------------
/*/{Protheus.doc} CofSubSD1
Subtrai uma quantidade do item da pré-nota e atualiza os
valores dos impostos de acordo com a nova quantidade

@author  Guilherme A. Metzger
@version P11
@since   21/11/14
@obs     A SD1 deve estar posicionada no registro que se deseja subtrair a quantidade
/*/
//----------------------------------------------------------
Static Function CofSubSD1(nQtdSub)
Local nQtdOrig  := 0
	RecLock('SD1',.F.)
	nQtdOrig        :=  SD1->D1_QUANT
	SD1->D1_QUANT   -=  nQtdSub
	SD1->D1_TOTAL   :=  SD1->D1_QUANT   * SD1->D1_VUNIT
	SD1->D1_QTSEGUM := (SD1->D1_QTSEGUM * SD1->D1_QUANT) / nQtdOrig
	SD1->D1_PESO    := (SD1->D1_PESO    * SD1->D1_QUANT) / nQtdOrig
	SD1->D1_BASEICM := (SD1->D1_BASEICM * SD1->D1_QUANT) / nQtdOrig
	SD1->D1_VALDESC := (SD1->D1_VALDESC * SD1->D1_QUANT) / nQtdOrig
	SD1->D1_BASEIPI := (SD1->D1_BASEIPI * SD1->D1_QUANT) / nQtdOrig
	SD1->D1_II      := (SD1->D1_II      * SD1->D1_QUANT) / nQtdOrig
	SD1->D1_VALCMAJ := (SD1->D1_VALCMAJ * SD1->D1_QUANT) / nQtdOrig
	SD1->D1_BASIMP5 := (SD1->D1_BASIMP5 * SD1->D1_QUANT) / nQtdOrig
	SD1->D1_BASIMP6 := (SD1->D1_BASIMP6 * SD1->D1_QUANT) / nQtdOrig
	SD1->D1_VALIMP5 := (SD1->D1_VALIMP5 * SD1->D1_QUANT) / nQtdOrig
	SD1->D1_VALIMP6 := (SD1->D1_VALIMP6 * SD1->D1_QUANT) / nQtdOrig
	SD1->D1_DESPESA := (SD1->D1_DESPESA * SD1->D1_QUANT) / nQtdOrig
	SD1->D1_VALIPI  := (SD1->D1_BASEIPI * (SD1->D1_IPI / 100))
	SD1->D1_VALICM  := (SD1->D1_BASEICM * (SD1->D1_PICM / 100))
	SD1->(MsUnlock())
	// Ajusta SB2->B2_NAOCLAS
	dbSelectArea("SB2")
	SB2->(dbSetOrder(1))
	If SB2->(dbSeek(xFilial("SB2")+SD1->D1_COD+SD1->D1_LOCAL))
		RecLock('SB2',.F.)
		SB2->B2_NAOCLAS -= nQtdSub
		SB2->(MsUnlock())
	EndIf
Return .T.

//-------------------------------------------------------------------
//Libera a tabela de ordem de serviço do WMS de acordo com o
//documento que está sendo excluído do processo de conferência
//-------------------------------------------------------------------
Static Function DocLibDCF(cDocto,cSerie,cFornec,cLoja)
Local cQuery    := ""
Local lRet      := .T.
Local cAliasDCF := ""
	cQuery := "SELECT DCF.R_E_C_N_O_ RECNODCF"
	cQuery +=  " FROM "+ RetSqlName('DCF')+" DCF"
	cQuery += " WHERE DCF.DCF_FILIAL = '"+xFilial('DCF')+"'"
	cQuery +=   " AND DCF.DCF_DOCTO  = '"+cDocto+"'"
	cQuery +=   " AND DCF.DCF_SERIE  = '"+cSerie+"'"
	cQuery +=   " AND DCF.DCF_CLIFOR = '"+cFornec+"'"
	cQuery +=   " AND DCF.DCF_LOJA   = '"+cLoja+"'"
	cQuery +=   " AND DCF.DCF_STSERV = '4'" //Somente ordens de serviço bloqueadas
	cQuery +=   " AND DCF.D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery(cQuery)
	cAliasDCF := GetNextAlias()
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasDCF,.F.,.T.)
	Do While (cAliasDCF)->(!Eof())
		DCF->(dbGoTo((cAliasDCF)->RECNODCF))
		RecLock('DCF', .F.)
		DCF->DCF_STSERV = '1'
		DCF->( MsUnlock())
		(cAliasDCF)->(dbSkip())
	EndDo
	(cAliasDCF)->(dbCloseArea())
Return lRet

//----------------------------------------------------------
//Atualiza a situação das notas de entrada com base na conferência de recebimento
//----------------------------------------------------------
Static Function CofBlqSF1(cEmbarque)
Local lRet      := .T.
Local cQuery    := ""
Local cAliasSF1 := ""
	cQuery := "SELECT SF1.R_E_C_N_O_ RECNOSF1 "
	cQuery +=  " FROM "+RetSqlName("SF1")+" SF1"
	cQuery += " INNER JOIN "+RetSqlName("DCX")+" DCX"
	cQuery +=    " ON DCX.DCX_FILIAL = '"+xFilial('DCX')+"'"
	cQuery +=   " AND DCX.DCX_EMBARQ = '"+cEmbarque+"'"
	cQuery +=   " AND DCX.DCX_DOC = SF1.F1_DOC"
	cQuery +=   " AND DCX.DCX_SERIE = SF1.F1_SERIE"
	cQuery +=   " AND DCX.DCX_FORNEC = SF1.F1_FORNECE"
	cQuery +=   " AND DCX.DCX_LOJA = SF1.F1_LOJA"
	cQuery +=   " AND DCX.D_E_L_E_T_ = ' '"
	cQuery += " WHERE SF1.F1_FILIAL = '"+xFilial('SF1')+"'"
	cQuery +=   " AND SF1.D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery(cQuery)
	cAliasSF1 := GetNextAlias()
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasSF1,.F.,.T.)
	Do While (cAliasSF1)->(!Eof())
		SF1->(dbGoTo((cAliasSF1)->RECNOSF1))
		RecLock('SF1', .F.)
		SF1->F1_STATCON := '3' // Em conferencia
		SF1->( MsUnlock())
		(cAliasSF1)->(dbSkip())
	EndDo
	(cAliasSF1)->(dbCloseArea())
Return lRet
//----------------------------------------------------------
/*/{Protheus.doc} A320COFDCY
Registra uma quantidade nos itens conferidos

@author  Alexsander Burigo Corrêa
@version P11
@Since     16/05/12
@obs    Atualiza dados do embarque

/*/
//----------------------------------------------------------
Function A320COFDCY(cEmbarque)
Local aAreaAnt  := GetArea()
Local cAliasQry := ""
Local cQuery    := ""
Local nQtdCof   := 0
Local aTamSx3   := {}
Local lRet      := .T.
Local lConfProd := (FwIsInCallStack('GravCofOpe') .Or. FwIsInCallStack('RegCofOpe'))
	// Inicializa a quantidade conferida dos produtos para recalcular com base nas conferencias
	cQuery := "SELECT DCY.R_E_C_N_O_ RECNODCY"
	cQuery +=  " FROM "+ RetSqlName('DCY')+" DCY"
	cQuery += " WHERE DCY.DCY_FILIAL = '"+xFilial('DCY')+"'"
	cQuery +=   " AND DCY.DCY_EMBARQ = '"+cEmbarque+"'"
	cQuery +=   " AND DCY.D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery(cQuery)
	cAliasQry := GetNextAlias()
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.F.,.T.)
	Do While (cAliasQry)->(!Eof())
		DCY->(dbGoTo((cAliasQry)->RECNODCY))
		RecLock('DCY', .F.)
		DCY->DCY_QTCONF := 0
		DCY->( MsUnlock())
		(cAliasQry)->(dbSkip())
	EndDo
	(cAliasQry)->(dbCloseArea())
	//Sumariza as quantidades conferidas
	cAliasQry := GetNextAlias()
	cQuery := " SELECT SUM(DCZ.DCZ_QTCONF) DCZ_QTCONF,"
	cQuery +=        " DCZ.DCZ_PRDORI,"
	cQuery +=        " DCZ.DCZ_PROD,"
	cQuery +=        " DCZ.DCZ_LOTE,"
	cQuery +=        " DCZ.DCZ_SUBLOT,"
	If __lWmsNew
		cQuery +=    " CASE WHEN D11.D11_PRODUT IS NULL THEN 0 ELSE 1 END COMP"
	Else
		cQuery +=    " 0 COMP"
	EndIf
	cQuery +=   " FROM "+RetSqlName("DCZ")+" DCZ"
	If __lWmsNew
		cQuery +=   " LEFT JOIN "+RetSqlName("D11")+" D11" 
		cQuery +=     " ON D11.D11_FILIAL = '"+xFilial("D11")+"'"
		cQuery +=    " AND D11.D11_PRDORI = DCZ.DCZ_PRDORI"
		cQuery +=    " AND D11.D11_PRDCMP = DCZ.DCZ_PROD"
		cQuery +=    " AND D11.D_E_L_E_T_ = ' '"
	EndIf
	cQuery +=  " WHERE DCZ.DCZ_FILIAL = '"+xFilial("DCZ")+"'"
	cQuery +=    " AND DCZ.DCZ_EMBARQ = '"+cEmbarque+"'"
	cQuery +=    " AND DCZ.D_E_L_E_T_ = ' '"
	cQuery +=  " GROUP BY DCZ.DCZ_PRDORI,"
	cQuery +=           " DCZ.DCZ_LOTE,"
	cQuery +=           " DCZ.DCZ_SUBLOT,"
	cQuery +=           " DCZ.DCZ_PROD"
	If __lWmsNew
		cQuery +=           " ,D11.D11_PRODUT"
		cQuery +=  " UNION ALL"
		cQuery += " SELECT MIN((CASE WHEN TRP.DCZ_QTCONF IS NULL THEN 0 ELSE TRP.DCZ_QTCONF END  )/  D11.D11_QTMULT) DCZ_QTCONF,"
		cQuery +=        " DCY.DCY_PRDORI,"
		cQuery +=        " D11.D11_PRDORI,"
		cQuery +=        " DCY.DCY_LOTE,"
		cQuery +=        " DCY.DCY_SUBLOT,"
		cQuery +=        " 1 COMP"
		cQuery +=   " FROM "+RetSqlName("DCY")+" DCY"
		cQuery +=   " LEFT JOIN ( SELECT SUM(DCZ.DCZ_QTCONF) DCZ_QTCONF,"
		cQuery +=                      " DCY.DCY_PRDORI,"
		cQuery +=                      " DCY.DCY_PROD,"
		cQuery +=                      " DCY.DCY_LOTE,"
		cQuery +=                      " DCY.DCY_SUBLOT"
		cQuery +=                 " FROM "+RetSqlName("DCY")+" DCY, "+RetSqlName("DCZ")+" DCZ, "+RetSqlName("D11")+" D11"
		cQuery +=                " WHERE DCY.DCY_FILIAL = '"+xFilial("DCY")+"'"
		cQuery +=                  " AND DCY.DCY_EMBARQ = '"+cEmbarque+"'"
		cQuery +=                  " AND DCY.DCY_PRDORI <> DCY.DCY_PROD"
		cQuery +=                  " AND DCY.DCY_LOTE = DCZ.DCZ_LOTE"
		cQuery +=                  " AND DCY.DCY_SUBLOT = DCZ.DCZ_SUBLOT"
		cQuery +=                  " AND DCY.D_E_L_E_T_ = ' '"
		cQuery +=                  " AND DCZ.DCZ_FILIAL = '"+xFilial("DCZ")+"'"
		cQuery +=                  " AND DCZ.DCZ_EMBARQ = DCY.DCY_EMBARQ"
		cQuery +=                  " AND DCZ.DCZ_PROD = DCY.DCY_PROD"
		cQuery +=                  " AND DCZ.DCZ_PRDORI = DCY.DCY_PRDORI"
		cQuery +=                  " AND DCZ.D_E_L_E_T_ = ' '"
		cQuery +=                  " AND D11_FILIAL = '"+xFilial("D11")+"'"
		cQuery +=                  " AND D11.D11_PRDORI = DCY.DCY_PRDORI"
		cQuery +=                  " AND D11.D11_PRDCMP = DCY.DCY_PROD"
		cQuery +=                  " AND D11.D_E_L_E_T_ = ' '
		cQuery +=                " GROUP BY DCY.DCY_PRDORI,"
		cQuery +=                         " DCY.DCY_PROD,"
		cQuery +=                         " DCY.DCY_LOTE,"
		cQuery +=                         " DCY.DCY_SUBLOT) TRP"
		cQuery +=     " ON DCY.DCY_FILIAL = '"+xFilial("DCY")+"'"
		cQuery +=    " AND DCY.DCY_EMBARQ = '"+cEmbarque+"'"
		cQuery +=    " AND DCY.DCY_PRDORI = TRP.DCY_PRDORI"
		cQuery +=    " AND DCY.DCY_PROD = TRP.DCY_PROD"
		cQuery +=    " AND DCY.DCY_LOTE = TRP.DCY_LOTE"
		cQuery +=    " AND DCY.DCY_SUBLOT = TRP.DCY_SUBLOT"
		cQuery +=    " AND DCY.D_E_L_E_T_ = ' '"
		cQuery +=   " LEFT JOIN "+RetSqlName("D11")+" D11"
		cQuery +=     " ON D11_FILIAL = '"+xFilial("D11")+"'"
		cQuery +=    " AND D11.D11_PRDORI = DCY.DCY_PRDORI"
		cQuery +=    " AND D11.D11_PRDCMP = DCY.DCY_PROD"
		cQuery +=    " AND D11.D_E_L_E_T_ = ' '"
		cQuery +=  " WHERE DCY.DCY_FILIAL = '"+xFilial("DCY")+"'"
		cQuery +=    " AND DCY.DCY_EMBARQ = '"+cEmbarque+"'"
		cQuery +=    " AND DCY.DCY_PRDORI <> DCY.DCY_PROD"
		cQuery +=    " AND DCY.D_E_L_E_T_ = ' '"
		cQuery +=  " GROUP BY DCY.DCY_PRDORI,"
		cQuery +=           " D11.D11_PRDORI,"
		cQuery +=           " DCY.DCY_LOTE,"
		cQuery +=           " DCY.DCY_SUBLOT"
	EndIf
	cQuery +=  " ORDER BY DCZ_PRDORI,"
	cQuery +=           " DCZ_LOTE,"
	cQuery +=           " DCZ_SUBLOT,"
	cQuery +=           " DCZ_PROD"
	cQuery := ChangeQuery(cQuery)
	aTamSx3 := TamSX3('DCZ_QTCONF')
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.F.,.T.)
	DCY->(DbSetOrder(1))
	While (cAliasQry)->(!Eof() )
		If DCY->(DbSeek(xFilial("DCY")+cEmbarque+(cAliasQry)->DCZ_PRDORI+(cAliasQry)->DCZ_PROD+(cAliasQry)->DCZ_LOTE+(cAliasQry)->DCZ_SUBLOT))
			If (lRet := RecLock('DCY',.F.))
				DCY->DCY_QTCONF := IIF((cAliasQry)->COMP == 1,Int((cAliasQry)->DCZ_QTCONF),(cAliasQry)->DCZ_QTCONF)
				DCY->(MsUnlock())
			EndIf
		Else
			If (lRet := RecLock('DCY',.T.))
				DCY->DCY_FILIAL := xFilial('DCY')
				DCY->DCY_EMBARQ := cEmbarque
				DCY->DCY_PRDORI := (cAliasQry)->DCZ_PRDORI
				DCY->DCY_PROD   := (cAliasQry)->DCZ_PROD
				DCY->DCY_LOTE   := (cAliasQry)->DCZ_LOTE
				DCY->DCY_SUBLOT := (cAliasQry)->DCZ_SUBLOT
				DCY->DCY_QTORIG := 0
				DCY->DCY_QTCONF := IIF((cAliasQry)->COMP == 1,Int((cAliasQry)->DCZ_QTCONF),(cAliasQry)->DCZ_QTCONF)
				DCY->(MsUnlock())
			EndIf
		EndIf
		// Libera para armazenagem
		If DCY->DCY_QTORIG > 0 .And. DCY->DCY_QTCONF >= DCY->DCY_QTORIG
			A320LibArm(1,cEmbarque,DCY->DCY_PROD,DCY->DCY_LOTE,DCY->DCY_SUBLOT,DCY->DCY_PRDORI)
		EndIf
		(cAliasQry)->(dbSkip())
	EndDo
	(cAliasQry)->(dbCloseArea())

	// Remove os registros de itens do embarque (DCY)
	cAliasQry := GetNextAlias()
	cQuery := "SELECT R_E_C_N_O_ RECNODCY"
	cQuery +=  " FROM " + RetSqlName('DCY')+" DCY"
	cQuery += " WHERE DCY.DCY_FILIAL = '"+xFilial('DCY')+"'"
	cQuery +=   " AND DCY.DCY_EMBARQ = '"+cEmbarque+"'"
	cQuery +=   " AND DCY.DCY_QTORIG <= 0"
	cQuery +=   " AND DCY.DCY_QTCONF <= 0"
	If __lWmsNew
		cQuery += " AND NOT EXISTS ( SELECT 1"
		cQuery +=                    " FROM "+RetSqlName('DCY')+" DCY1"
		cQuery +=                   " WHERE DCY1.DCY_FILIAL = DCY.DCY_FILIAL"
		cQuery +=                     " AND DCY1.DCY_EMBARQ = DCY.DCY_EMBARQ"
		cQuery +=                     " AND DCY1.DCY_PRDORI = DCY.DCY_PRDORI"
		cQuery +=                     " AND DCY1.DCY_LOTE = DCY.DCY_LOTE"
		cQuery +=                     " AND DCY1.DCY_SUBLOT = DCY.DCY_SUBLOT"
		cQuery +=                     " AND DCY1.DCY_QTORIG <= 0"
		cQuery +=                     " AND DCY1.DCY_QTCONF > 0"
		cQuery +=                     " AND DCY1.D_E_L_E_T_ = ' ')"
	EndIf
	cQuery +=   " AND DCY.D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.F.,.T.)
	While (cAliasQry)->(!Eof() )
		DCY->(DbGoTo((cAliasQry)->RECNODCY))
		If (lRet := RecLock('DCY',.F.))
			DCY->(dbDelete())
			DCY->(MsUnlock())
		EndIf
		(cAliasQry)->(DbSkip())
	EndDo
	(cAliasQry)->(dbCloseArea())

	// Estorna as conferências Zeradas
	If lRet
		cAliasDCZ := GetNextAlias()
		cQuery := " SELECT DCZ.R_E_C_N_O_ RECNODCZ"
		cQuery +=  " FROM "+RetSqlName("DCZ")+" DCZ"
		cQuery += " WHERE DCZ.DCZ_FILIAL = '"+xFilial("DCZ")+"'"
		cQuery +=   " AND DCZ.DCZ_EMBARQ = '"+cEmbarque+"'"
		cQuery +=   " AND DCZ.DCZ_QTCONF = '0'"
		cQuery +=   " AND DCZ.D_E_L_E_T_ = ' '"
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasDCZ,.F.,.T.)
		If (cAliasDCZ)->(!Eof() )
			While (cAliasDCZ)->(!Eof() )
				DCZ->(DbGoTo((cAliasDCZ)->RECNODCZ))
				If (lRet := RecLock('DCZ', .F.))
					DCZ->(DbDelete())
					DCZ->(MsUnLock())
				EndIf
				(cAliasDCZ)->(DbSkip())
			EndDo
			(cAliasDCZ)->(dbCloseArea())
		EndIf
	EndIf
	If lRet .And. !DCW->DCW_SITEMB $ "2|5"
		If (lRet := RecLock('DCW',.F.))
			DCW->DCW_SITEMB := IIF(!lConfProd .And. DCW->DCW_SITEMB $ "3|4", "2", "5") // Produto em Andamento ou Volume em Andamento
			DCW->(MsUnlock())
		EndIf
	Else
		If lRet .And. DCW->DCW_SITEMB == "5"
			// Deve pegar a quantidade conferida para o embarque
			cQuery := "SELECT SUM(DCZ.DCZ_QTCONF) DCZ_QTCONF"
			cQuery +=  " FROM "+RetSqlName('DCZ')+ " DCZ" 
			cQuery += " WHERE DCZ.DCZ_FILIAL = '"+xFilial('DCZ')+"'"
			cQuery +=   " AND DCZ.DCZ_EMBARQ = '"+cEmbarque+"'"
			cQuery +=   " AND DCZ.D_E_L_E_T_ = ' '"
			cAliasQry := GetNextAlias()
			aTamSx3 := TamSX3('DCZ_QTCONF')
			DbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.F.,.T.)
			TcSetField( cAliasQry,'DCZ_QTCONF','N',aTamSx3[1],aTamSx3[2])
			If (cAliasQry)->(!Eof())
				nQtdCof := (cAliasQry)->DCZ_QTCONF
			EndIf
			(cAliasQry)->(!DbCloseArea())
			If QtdComp(nQtdCof) <= 0
				If (lRet := RecLock('DCW',.F.))
					If !__lWmsNew
						DCW->DCW_SITEMB := "1"
					Else
						DCW->DCW_SITEMB := IIf(DCW->DCW_QTCONF>0,IIf(QtdComp(DCW->DCW_QTVOLU) == QtdComp(DCW->DCW_QTCONF),"3","4"),"1")
					EndIf
					DCW->(MsUnlock())
				EndIf
			EndIf
		EndIf
	EndIf
	RestArea(aAreaAnt)
Return lRet
//----------------------------------------------------------
/*/{Protheus.doc} A320FINCOF
Finaliza a conferência de recebimento

@author  Guilherme A. Metzger
@version P11
@since   17/11/14
/*/
//----------------------------------------------------------
Function A320FINCOF(cEmbarque)
Local aAreaAnt   := GetArea()
Local lRet       := .T.
Local cQuery     := ""
Local cAliasSD1  := ""
Local cAliasSF1  := ""
Local cAliasQry  := ""
Local cAliasDCY  := ""
Local nQtdOrig   := 0
Local nQtdConf   := 0
Local nQtdDCY    := 0
Local lCtrLote   := .F.
Local lSaiLote   := .F.
Local lPreNota   := .F.
Local lColetor   := IsTelNet()
Local nRecnoSD1  := 0
Local aTamDCY    := TamSX3("DCY_QTCONF")
Local lDiverge   := .F.

Local nWmsDpCa   := Val(SuperGetMv("MV_WMSDPCA",.F.,"0"))
Local oModelD06  := Nil
Local aPrdDist   := {}
Local nI         := 0
Local nX         := 0
Local cCodDis    := ""
Local cDocto     := ""
Local cSerie     := ""
Local cFornece   := ""
Local cLoja      := ""
Local cProduto   := ""
Local cItem      := ""
Local nQuant     := 0
Local lProdPai   := .F.
Local nQtdCofTot := 0
Local dDtValid   := StoD("")

	cEmbarque := PadR(cEmbarque,Len(DCW->DCW_EMBARQ))
	// Seta um tamanho para régua de progressão
	If !lColetor
		ProcRegua(0)
	EndIf
	Begin Transaction
		// Sumarizando os itens conferidos, para distribuir entre as notas
		cQuery := "SELECT DCY.DCY_PROD,"
		cQuery +=       " DCY.DCY_LOTE,"
		cQuery +=       " DCY.DCY_SUBLOT,"
		cQuery +=       " DCY.DCY_QTCONF"
		cQuery +=  " FROM " + RetSqlName('DCY')+" DCY"
		cQuery += " WHERE DCY.DCY_FILIAL = '"+xFilial('DCY')+"'"
		cQuery +=   " AND DCY.DCY_EMBARQ = '"+cEmbarque+"'"
		cQuery +=   " AND DCY.DCY_PRDORI = DCY.DCY_PROD"
		cQuery +=   " AND DCY.DCY_QTCONF > 0"
		cQuery +=   " AND DCY.D_E_L_E_T_ = ' '"
		cQuery += " UNION ALL"
		cQuery +=" SELECT DCY.DCY_PROD,"
		cQuery +=       " DCY.DCY_LOTE,"
		cQuery +=       " DCY.DCY_SUBLOT,"
		cQuery +=       " DCY.DCY_QTCONF"
		cQuery +=  " FROM " + RetSqlName('DCY')+" DCY"
		cQuery += " WHERE DCY.DCY_FILIAL = '"+xFilial('DCY')+"'"
		cQuery +=   " AND DCY.DCY_EMBARQ = '"+cEmbarque+"'"
		cQuery +=   " AND DCY.DCY_PRDORI <> DCY.DCY_PROD"
		cQuery +=   " AND DCY.DCY_QTCONF > 0"
		cQuery +=   " AND EXISTS (SELECT 1"
		cQuery +=                 " FROM " + RetSqlName('DCY')+" DCY1"
		cQuery +=                " WHERE DCY1.DCY_FILIAL = '"+xFilial('DCY')+"'"
		cQuery +=                  " AND DCY1.DCY_EMBARQ = DCY.DCY_EMBARQ"
		cQuery +=                  " AND DCY1.DCY_PRDORI = DCY.DCY_PRDORI"
		cQuery +=                  " AND DCY1.DCY_PROD   = DCY.DCY_PRDORI"
		cQuery +=                  " AND DCY1.DCY_LOTE   = DCY.DCY_LOTE"
		cQuery +=                  " AND DCY1.DCY_SUBLOT = DCY.DCY_SUBLOT"
		cQuery +=                  " AND DCY1.DCY_QTCONF = 0"
		cQuery +=                  " AND DCY1.D_E_L_E_T_ = ' ')"
		cQuery +=   " AND DCY.D_E_L_E_T_ = ' '"
		cQuery := ChangeQuery(cQuery)
		cAliasDCY := GetNextAlias()
		DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasDCY,.F.,.T.)
		TCSetField(cAliasDCY,'DCY_QTCONF','N',aTamDCY[1],aTamDCY[2])
		While (cAliasDCY)->(!Eof())
			DbSelectArea(cAliasDCY) // Força ter um alias ativo, pois a função Rastro obriga isso
			lCtrLote  := Rastro((cAliasDCY)->DCY_PROD)
			lSaiLote  := .F.
			lPreNota  := .T.
			nQtdDCY   := (cAliasDCY)->DCY_QTCONF
			nRecnoSD1 := 0
			nQtdCofTot:= 0 // Guarda a quantidade conferida total, para calcular os excessos dos filhos no caso de falta do pai

			If __lWmsNew
				// Deve verificar se o produto é um produto "pai"
				lProdPai := CofPrdPai(cEmbarque,(cAliasDCY)->DCY_PROD,(cAliasDCY)->DCY_LOTE,(cAliasDCY)->DCY_SUBLOT)
			EndIf
			cQuery := "SELECT SD1.D1_TES,"
			cQuery +=       " SD1.R_E_C_N_O_ RECNOSD1,"
			cQuery +=       " CASE WHEN D1_LOTECTL = ' ' THEN 2 ELSE 1 END ORDLOTE,"
			cQuery +=       " SD1.D1_LOTECTL,"
			cQuery +=       " SD1.D1_NUMLOTE,"
			cQuery +=       " SD1.D1_DOC,"
			cQuery +=       " SD1.D1_LOCAL"
			cQuery +=  " FROM "+RetSqlName('DCX')+" DCX, "+RetSqlName('SD1')+" SD1"
			cQuery += " WHERE DCX.DCX_FILIAL = '"+xFilial('DCX')+"'"
			cQuery +=   " AND DCX.DCX_EMBARQ = '"+cEmbarque+"'"
			cQuery +=   " AND DCX.D_E_L_E_T_ = ' '"
			cQuery +=   " AND SD1.D1_FILIAL = '"+xFilial('SD1')+"'"
			cQuery +=   " AND SD1.D1_DOC = DCX.DCX_DOC"
			cQuery +=   " AND SD1.D1_SERIE = DCX.DCX_SERIE"
			cQuery +=   " AND SD1.D1_FORNECE = DCX.DCX_FORNEC"
			cQuery +=   " AND SD1.D1_LOJA = DCX.DCX_LOJA"
			cQuery +=   " AND SD1.D1_COD = '"+(cAliasDCY)->DCY_PROD+"'"
			cQuery +=   " AND (SD1.D1_LOTECTL = '"+(cAliasDCY)->DCY_LOTE+"' OR SD1.D1_LOTECTL = '"+Space(TamSx3("DCY_LOTE")[1])+"')"
			cQuery +=   " AND (SD1.D1_NUMLOTE = '"+(cAliasDCY)->DCY_SUBLOT+"' OR SD1.D1_NUMLOTE = '"+Space(TamSx3("DCY_SUBLOT")[1])+"')"
			cQuery +=   " AND SD1.D1_QUANT > 0"
			cQuery +=   " AND SD1.D_E_L_E_T_  = ' '"
			cQuery += " ORDER BY ORDLOTE,"
			cQuery +=          " SD1.D1_LOTECTL DESC,"
			cQuery +=          " SD1.D1_NUMLOTE,"
			cQuery +=          " SD1.D1_DOC"
			cQuery := ChangeQuery(cQuery)
			cAliasSD1 := GetNextAlias()
			DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasSD1,.F.,.T.)
			While lRet .And. (cAliasSD1)->(!Eof())

				SD1->(DbGoTo((cAliasSD1)->RECNOSD1))
				nRecnoSD1 := (cAliasSD1)->RECNOSD1
				lPreNota  := Empty((cAliasSD1)->D1_TES)
				nQtdConf  := 0

				If QtdComp(nQtdDCY) > 0

					If QtdComp(SD1->D1_QUANT) <= QtdComp(nQtdDCY)
						nQtdOrig := SD1->D1_QUANT
						nQtdConf := SD1->D1_QUANT
					Else
						// Se tem lote informado na nota, deve ser usado total
						// Senão, pode usar o restante da DCZ e dividir o item na nota
						If !lCtrLote .Or. (lCtrLote .And. !Empty(SD1->D1_LOTECTL))
							nQtdOrig := SD1->D1_QUANT
							nQtdConf := nQtdDCY
						Else
							lSaiLote := .T.
							nQtdOrig := nQtdDCY
							nQtdConf := nQtdDCY
						EndIf
					EndIf
					// Diminuindo a quantidade conferida
					nQtdDCY -= nQtdConf
					nQtdCofTot += nQtdConf
				EndIf
				// Se não informou o lote na nota e não tem mais saldo desta DCY,
				// Deve quebrar o item da nota, que ficou sem lote em outro
				If lPreNota .And. lCtrLote .And. lSaiLote .And. QtdComp(nQtdDCY) <= 0
					lRet := CofAtuSD1('F',(SD1->D1_QUANT-nQtdConf),nRecnoSD1,SD1->D1_LOCAL)
				EndIf
				If QtdComp(nQtdConf) > 0
					// Grava a quantidade conferida na SD1
					RecLock('SD1',.F.)
					SD1->D1_QTDCONF := nQtdConf
					If lPreNota
						SD1->D1_LOTECTL := (cAliasDCY)->DCY_LOTE
						SD1->D1_NUMLOTE := (cAliasDCY)->DCY_SUBLOT
					EndIf
					SD1->(MsUnlock())
				EndIf
				// Deve fazer os cálculos com base na SD1 para verificar excessos ou faltas
				If QtdComp(nQtdConf) > 0 .And. QtdComp(nQtdOrig) > QtdComp(nQtdConf) .And. __lMovFt
					// Deve pegar a diferença e gerar um registro de falta
					If lPreNota
						// Atualiza a SD1 com o registro de falta divindindo se for o caso
						lRet := CofAtuSD1('F',(nQtdOrig-nQtdConf),nRecnoSD1,__cWmsLcFt)
					ElseIf __lWmsNew
						// Deve atualizar a movimentação da ordem de serviço no WMS
						// Neste ponto sempre atualiza do produto PAI
						lRet := CofMovFal(cEmbarque,SD1->D1_IDDCF,SD1->D1_COD,SD1->D1_LOTECTL,SD1->D1_NUMLOTE,SD1->D1_DTVALID,(nQtdOrig-nQtdConf),lProdPai,aPrdDist)
					EndIf
				EndIf
				// Se não informou o lote na nota e não tem mais saldo desta DCZ, sai
				If lCtrLote .And. lSaiLote .And. QtdComp(nQtdDCY) <= 0
					Exit
				EndIf
				(cAliasSD1)->(DbSkip())
			EndDo
			(cAliasSD1)->(DbCloseArea())
			DbSelectArea(cAliasDCY) // Força ter um alias ativo, pois a função Rastro obriga isso
			// Se não existir SD1 ou existir sobra o nQtdDCY estará positivo,
			// então procede com o tratamento para a sobra
			// Só efetua os ajustes na SD1 se o parâmetro de excesso estiverem preenchidos
			If lRet .And. QtdComp(nQtdDCY) > 0 .And. __lMovEx 
				// Se o recno é igual a zero, quer dizer que o produto não existe na SD1,
				// portanto é um excesso total, neste caso mesmo sendo um "pai" vai registrar somente deste
				If nRecnoSD1 == 0
					// Busca o último documento do embarque
					cQuery := "SELECT CASE WHEN SD1.D1_COD = '"+(cAliasDCY)->DCY_PROD+"' THEN 1 ELSE 2 END ORDPRD," // Priorizando o mesmo produto
					cQuery +=       " SD1.D1_TES,"
					cQuery +=       " SD1.D1_DOC,"
					cQuery +=       " SD1.R_E_C_N_O_ RECNOSD1"
					cQuery +=  " FROM "+RetSqlName('DCX')+" DCX, "+RetSqlName('SD1')+" SD1"
					cQuery += " WHERE DCX.DCX_FILIAL = '"+xFilial('DCX')+"'"
					cQuery +=   " AND DCX.DCX_EMBARQ = '"+cEmbarque+"'"
					cQuery +=   " AND DCX.D_E_L_E_T_ = ' '"
					cQuery +=   " AND SD1.D1_FILIAL = '"+xFilial('SD1')+"'"
					cQuery +=   " AND SD1.D1_DOC = DCX.DCX_DOC"
					cQuery +=   " AND SD1.D1_SERIE = DCX.DCX_SERIE"
					cQuery +=   " AND SD1.D1_FORNECE = DCX.DCX_FORNEC"
					cQuery +=   " AND SD1.D1_LOJA = DCX.DCX_LOJA"
					cQuery +=   " AND SD1.D1_QUANT > 0"
					cQuery +=   " AND SD1.D_E_L_E_T_ = ' '"
					cQuery +=  " ORDER BY ORDPRD,"
					cQuery +=           " SD1.D1_DOC DESC,"
					cQuery +=           " RECNOSD1 DESC"
					cQuery := ChangeQuery(cQuery)
					cAliasSD1 := GetNextAlias()
					DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasSD1,.F.,.T.)
					If (cAliasSD1)->(!Eof())
						lPreNota  := Empty((cAliasSD1)->D1_TES)
						If lPreNota
							lRet := CofAtuSD1('E',nQtdDCY,(cAliasSD1)->RECNOSD1,__cWmsLcEx,.T.,(cAliasDCY)->DCY_PROD,(cAliasDCY)->DCY_LOTE,(cAliasDCY)->DCY_SUBLOT)
						ElseIf __lWmsNew
							dDtValid := StoD("")
							If !Empty((cAliasDCY)->DCY_LOTE)
								// Deve buscar a data de validade na SB8 ou então criar uma
								SB8->(DbSetOrder(5)) // B8_FILIAL+B8_PRODUTO+B8_LOTECTL+B8_NUMLOTE+DTOS(B8_DTVALID)
								If SB8->(DbSeek(xFilial("SB8")+(cAliasDCY)->DCY_PROD+(cAliasDCY)->DCY_LOTE+(cAliasDCY)->DCY_SUBLOT))
									dDtValid := SB8->B8_DTVALID
								Else
									SB1->(DbSetOrder(1))
									SB1->(DbSeek(xFilial('SB1')+cProduto))
									dDtValid := dDataBase + SB1->B1_PRVALID
								EndIf
							EndIf
						   // Gera uma ordem de serviço de endereçamento para o armazém/endereço de excesso
						   // Neste ponto sempre atualiza do produto PAI
							lRet := CofMovExc(cEmbarque,(cAliasDCY)->DCY_PROD,(cAliasDCY)->DCY_LOTE,(cAliasDCY)->DCY_SUBLOT,dDtValid,nQtdDCY)
						EndIf
					EndIf
					(cAliasSD1)->(DbCloseArea())
					DbSelectArea(cAliasDCY) // Força ter um alias ativo, pois a função Rastro obriga isso
				Else
					// Senão é sobra parcial
					If lPreNota
						// Quebra a quantidade do item na pré-nota
						lRet := CofAtuSD1('E',nQtdDCY,nRecnoSD1,__cWmsLcEx)
					ElseIf __lWmsNew
						// Gera uma ordem de serviço de endereçamento para o armazém/endereço de excesso
						// Neste ponto sempre atualiza do produto PAI
						lRet := CofMovExc(cEmbarque,(cAliasDCY)->DCY_PROD,(cAliasDCY)->DCY_LOTE,(cAliasDCY)->DCY_SUBLOT,SD1->D1_DTVALID,nQtdDCY)
					EndIf
				EndIf
				nQtdCofTot += nQtdDCY
			EndIf
			// Deve analisar caso exista alguma parte que tenha sido conferida a mais
			// Se é um produto "pai" deve fazer o ajuste para as partes
			// Para o produto pai, deve sempre ser registrada a falta
			// porém, para os filhos deve calcular o excesso, caso exista, por exemplo:
			// PAI -> Origem 50 itens ( Estrutura: FILHO01 -> x 1, FILHO02 x 2)
			// FILHO01 -> Conferido 40 itens
			// FILHO02 -> Conferido 110 itens
			// É possível compor apenas 40 itens PAI, portanto deve gerar uma falta de 10 para o PAI
			// (gerando de forma indireta uma falta de 10 do FILHO01) e um excesso de 30 do FILHO02
			If lRet .And. __lWmsNew .And. lProdPai .And. __lMovEx
				cQuery := "SELECT DCY.DCY_PROD,"
				cQuery +=       " (((DCY.DCY_QTCONF/D11.D11_QTMULT)-"+Str(nQtdCofTot)+")*D11.D11_QTMULT) DCY_QTCONF"
				cQuery +=  " FROM "+RetSqlName('DCY')+" DCY, "+RetSqlName('D11')+" D11"
				cQuery +=   " WHERE DCY.DCY_FILIAL = '"+xFilial('DCY')+"'"
				cQuery +=     " AND DCY.DCY_EMBARQ = '"+cEmbarque+"'"
				cQuery +=     " AND DCY.DCY_PRDORI = '"+(cAliasDCY)->DCY_PROD+"'"
				cQuery +=     " AND DCY.DCY_LOTE = '"+(cAliasDCY)->DCY_LOTE+"'"
				cQuery +=     " AND DCY.DCY_SUBLOT = '"+(cAliasDCY)->DCY_SUBLOT+"'"
				cQuery +=     " AND DCY.DCY_PROD <> DCY.DCY_PRDORI"
				cQuery +=     " AND DCY.DCY_QTCONF > 0"
				cQuery +=     " AND (DCY.DCY_QTCONF/D11.D11_QTMULT) > "+Str(nQtdCofTot)
				cQuery +=     " AND DCY.D_E_L_E_T_ = ' '"
				cQuery +=     " AND D11.D11_FILIAL = '"+xFilial('D11')+"'"
				cQuery +=     " AND D11.D11_PRDORI = DCY.DCY_PRDORI"
				cQuery +=     " AND D11.D11_PRDCMP = DCY.DCY_PROD"
				cQuery +=     " AND D11.D_E_L_E_T_ = ' '"
				cQuery +=   " ORDER BY DCY.DCY_PROD"
				cAliasQry := GetNextAlias()
				dbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.F.,.T.)
				TCSetField(cAliasQry,'DCY_QTCONF','N',aTamDCY[1],aTamDCY[2])
				Do While lRet .And. (cAliasQry)->(!Eof())
					If lPreNota
						lRet := CofAtuSD1('E',(cAliasQry)->DCY_QTCONF,nRecnoSD1,__cWmsLcEx,.T.,(cAliasQry)->DCY_PROD,(cAliasDCY)->DCY_LOTE,(cAliasDCY)->DCY_SUBLOT)
					Else
						// Gera uma ordem de serviço de endereçamento para o armazém/endereço de excesso
						// Neste ponto sempre atualiza do produto FILHO
						lRet := CofMovExc(cEmbarque,(cAliasQry)->DCY_PROD,(cAliasDCY)->DCY_LOTE,(cAliasDCY)->DCY_SUBLOT,SD1->D1_DTVALID,(cAliasQry)->DCY_QTCONF)
					EndIf
					(cAliasQry)->(dbSkip())
				EndDo
				(cAliasQry)->(dbCloseArea())
				DbSelectArea(cAliasDCY) // Força ter um alias ativo, pois a função Rastro obriga isso
			EndIf
			(cAliasDCY)->(DbSkip())
		EndDo
		(cAliasDCY)->(DbCloseArea())

		// Deve verificar agora se não ficou algum item da nota sem conferir
		If lRet .And. __lMovFt
			cQuery := "SELECT SD1.D1_TES,"
			cQuery +=       " SD1.R_E_C_N_O_ RECNOSD1"
			cQuery +=  " FROM "+RetSqlName('DCX')+" DCX, "+RetSqlName('SD1')+" SD1"
			cQuery += " WHERE DCX.DCX_FILIAL = '"+xFilial('DCX')+"'"
			cQuery +=   " AND DCX.DCX_EMBARQ = '"+cEmbarque+"'"
			cQuery +=   " AND DCX.D_E_L_E_T_ = ' '"
			cQuery +=   " AND SD1.D1_FILIAL = '"+xFilial('SD1')+"'"
			cQuery +=   " AND SD1.D1_DOC  = DCX.DCX_DOC"
			cQuery +=   " AND SD1.D1_SERIE = DCX.DCX_SERIE"
			cQuery +=   " AND SD1.D1_FORNECE = DCX.DCX_FORNEC"
			cQuery +=   " AND SD1.D1_LOJA = DCX.DCX_LOJA"
			cQuery +=   " AND SD1.D1_QTDCONF = 0"
			cQuery +=   " AND SD1.D_E_L_E_T_ = ' '"
			cQuery += " ORDER BY SD1.D1_COD,"
			cQuery +=          " SD1.D1_LOTECTL,"
			cQuery +=          " SD1.D1_NUMLOTE"
			cQuery := ChangeQuery(cQuery)
			cAliasSD1 := GetNextAlias()
			DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasSD1,.F.,.T.)
			While lRet .And. (cAliasSD1)->(!Eof())
				SD1->(DbGoTo((cAliasSD1)->RECNOSD1))
				lPreNota  := Empty((cAliasSD1)->D1_TES)
				If lPreNota
					// Atualiza a SD1 com o registro de falta divindindo se for o caso
					lRet := CofAtuSD1('F',(SD1->D1_QUANT-SD1->D1_QTDCONF),(cAliasSD1)->RECNOSD1,__cWmsLcFt)
				ElseIf __lWmsNew
					// Deve verificar se o produto é um produto "pai"
					lProdPai := CofPrdPai(cEmbarque,SD1->D1_COD,SD1->D1_LOTECTL,SD1->D1_NUMLOTE)
					// Deve gerar uma movimentação de estoque para o armazém/endereço de falta
					// Neste ponto sempre atualiza do produto PAI
					lRet := CofMovFal(cEmbarque,SD1->D1_IDDCF,SD1->D1_COD,SD1->D1_LOTECTL,SD1->D1_NUMLOTE,SD1->D1_DTVALID,(SD1->D1_QUANT-SD1->D1_QTDCONF),lProdPai,aPrdDist)
				EndIf
				(cAliasSD1)->(DbSkip())
			EndDo
			(cAliasSD1)->(DbCloseArea())
		EndIf

		If lRet
			// Deve atualizar a situação dos documentos
			cQuery := "SELECT SF1.R_E_C_N_O_ RECNOSF1"
			cQuery +=  " FROM "+RetSqlName('DCX')+" DCX, "+RetSqlName('SF1')+" SF1"
			cQuery += " WHERE DCX.DCX_FILIAL = '"+xFilial('DCX')+"'"
			cQuery +=   " AND DCX.DCX_EMBARQ = '"+cEmbarque+"'"
			cQuery +=   " AND DCX.D_E_L_E_T_ = ' '"
			cQuery +=   " AND SF1.F1_FILIAL = '"+xFilial("SF1")+"'"
			cQuery +=   " AND SF1.F1_DOC = DCX.DCX_DOC"
			cQuery +=   " AND SF1.F1_SERIE = DCX.DCX_SERIE"
			cQuery +=   " AND SF1.F1_FORNECE = DCX.DCX_FORNEC"
			cQuery +=   " AND SF1.F1_LOJA = DCX.DCX_LOJA"
			cQuery +=   " AND SF1.D_E_L_E_T_ = ' '"
			cQuery := ChangeQuery(cQuery)
			cAliasSF1 := GetNextAlias()
			DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasSF1,.F.,.T.)
			While (cAliasSF1)->(!Eof())
				SF1->(DbGoTo((cAliasSF1)->RECNOSF1))
				// Verifica se teve algum item da nota que apresentou divengência
				cQuery := "SELECT R_E_C_N_O_ RECNOSD1"
				cQuery +=  " FROM "+RetSqlName('SD1')+" SD1"
				cQuery += " WHERE D1_FILIAL = '"+xFilial('SD1')+"'"
				cQuery +=   " AND D1_DOC = '"+SF1->F1_DOC+"'"
				cQuery +=   " AND D1_SERIE = '"+SF1->F1_SERIE+"'"
				cQuery +=   " AND D1_FORNECE = '"+SF1->F1_FORNECE+"'"
				cQuery +=   " AND D1_LOJA = '"+SF1->F1_LOJA+"'"
				cQuery +=   " AND D1_QUANT > 0"
				cQuery +=   " AND (SD1.D1_QUANT <> SD1.D1_QTDCONF)"
				cQuery +=   " AND D_E_L_E_T_ = ' '"
				cQuery := ChangeQuery(cQuery)
				cAliasQry := GetNextAlias()
				DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasQry,.F.,.T.)

				RecLock('SF1',.F.)
				If (cAliasQry)->(Eof()) // Se não tem divergencia
					SF1->F1_STATCON := "1" // NF conferida
				ElseIf Empty(F1_STATUS) // É Pre-Nota
					SF1->F1_STATCON := "2" // NF com divergencia
					lDiverge := .T.
				Else
					SF1->F1_STATCON := "4" // NF Clas. C/ Diver.
					lDiverge := .T.
				EndIf
				SF1->(MsUnlock())
				(cAliasQry)->(DbCloseArea())

				(cAliasSF1)->(DbSkip())
			EndDo
			(cAliasSF1)->(DbCloseArea())

			If lRet
				DCW->(DbSetOrder(1))
				If DCW->(DbSeek(xFilial('DCW')+cEmbarque))
					RecLock('DCW',.F.)
					DCW->DCW_SITEMB = Iif(lDiverge,"7","6")
					DCW->(MsUnlock())
				EndIf
			EndIf
		EndIf

		If Len(aPrdDist) > 0
			// Realiza o recalculo de cada distribuição encontrada na conferência
			For nI := 1 To Len(aPrdDist)
				cCodDis := aPrdDist[nI][1]

				// Posiciona no registro para carregar o modelo de dados
				D06->(dbSetOrder(1))
				D06->(dbSeek(xFilial("D06")+cCodDis))
				oModelD06 := FWLoadModel("WMSA325A")
				oModelD06:SetOperation( MODEL_OPERATION_UPDATE )
				oModelD06:Activate()

				// Altera todos os produtos da distribuição
				For nX := 1 To Len(aPrdDist[nI][2])
					cDocto   := aPrdDist[nI][2][nX][1]
					cSerie   := aPrdDist[nI][2][nX][2]
					cFornece := aPrdDist[nI][2][nX][3]
					cLoja    := aPrdDist[nI][2][nX][4]
					cProduto := aPrdDist[nI][2][nX][5]
					cItem    := aPrdDist[nI][2][nX][6]
					nQuant   := aPrdDist[nI][2][nX][7]

					// Altera a D07 com quantidade do produto alterado
					oModelD06:GetModel("D07GRID"):SeekLine({{"D07_DOC",cDocto},{"D07_SERIE",cSerie},{"D07_FORNEC",cFornece},{"D07_LOJA",cLoja},{"D07_PRODUT",cProduto},{"D07_ITEM",cItem}})
					oModelD06:GetModel("D07GRID"):SetValue("D07_QTDENT",(oModelD06:GetModel("D07GRID"):GetValue("D07_QTDENT") - nQuant))
					oModelD06:GetModel("D07GRID"):SetValue("D07_QTDEN2", ConvUm(cProduto, oModelD06:GetModel("D07GRID"):GetValue("D07_QTDENT"), 0, 2))
				NExt nX

				// Ajusta as quantidades da D09
				StaticCall(WMSA325A,RecalcD09,oModelD06)
				// Função com a regra da distribuição das quantidades
				// Tipo de rateio: 1=Direto, 2=Proporcional, 3=Unidade + Proporcional
				// Toma como padrão o tipo de rateio 1
				WMSA325ART(oModelD06,Iif(nWmsDpCa<1.Or.nWmsDpCa>3,1,nWmsDpCa))
				// Validação do modelo de dados
				// Monta os dados da D0F no valid
				If oModelD06:VldData()
					// Efetivação dos dados
					oModelD06:CommitData()
				Else
					// Erro do modelo de dados
					WmsMessage(oModelD06:GetErrorMessage()[6],WMSA32059)
					lRet := .F.
					Exit
				EndIf
				oModelD06:DeActivate()
			Next nI
		EndIf
		If !lRet
			DisarmTransaction()
		EndIf
	End Transaction

	RestArea(aAreaAnt)
Return lRet

//-------------------------------------------------------------------------
Static Function CofPrdPai(cEmbarque,cProduto,cLoteCtl,cNumLote)
//-------------------------------------------------------------------------
Local lProdPai  := .F.
Local cAliasQry := GetNextAlias()
Local cQuery    := ""
	// Deve verificar se o produto é um produto "pai"
	cQuery := "SELECT DISTINCT 1 PRD_ISDAD"
	cQuery +=  " FROM "+RetSqlName("DCY")+" DCY"
	cQuery +=  " WHERE DCY.DCY_FILIAL = '"+xFilial("DCY")+"'"
	cQuery +=  " AND DCY.DCY_EMBARQ = '"+cEmbarque+"'"
	cQuery +=  " AND DCY.DCY_PRDORI = '"+cProduto+"'"
	cQuery +=  " AND DCY.DCY_LOTE = '"+cLoteCtl+"'"
	cQuery +=  " AND DCY.DCY_SUBLOT = '"+cNumLote+"'"
	cQuery +=  " AND DCY.DCY_PROD  <> DCY.DCY_PRDORI"
	cQuery +=  " AND DCY.D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery(cQuery)
	cAliasQry := GetNextAlias()
	dbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.F.,.T.)
	lProdPai := (cAliasQry)->(!Eof())
	(cAliasQry)->(DbCloseArea())
Return lProdPai

//------------------------------------------------------------------------------------------------------
Static Function CofMovFal(cEmbarque,cIdDCF,cProduto,cLoteCtl,cNumLote,dDtValid,nQuant,lProdPai,aPrdDist)
//------------------------------------------------------------------------------------------------------
Local aAreaAnt   := GetArea()
Local lRet       := .T.
Local oSaldoDis  := WMSDTCSaldoADistribuir():New()
Local oRelacMov  := WMSDTCRelacionamentoMovimentosServicoArmazem():New()
Local oMovimento := WMSDTCMovimentosServicoArmazem():New()
Local oProdComp  := Iif(!lProdPai,Nil,WMSDTCProdutoComponente():New())
Local nI         := 0
Local aProdComp  := {}
Local cPrdOri    := ""
Local cProdComp  := ""
Local nQtdMult   := 0
Local nQtdAux    := 0
Local nQtdDCR    := 0
Local cQuery     := ""
Local cAliasQry  := ""
Local nQtdMov    := 0
Local cIdMovAnt  := Space(TamSX3("D12_IDMOV")[1])
Local cNumSeq    := ""

	// Carrega o saldo a distribuir para atualização
	oSaldoDis:oOrdServ:SetIdDCF(cIdDCF)
	If !(lRet := oSaldoDis:LoadData(3))
		WmsMessage(WmsFmtMsg(STR0080,{{"[VAR01]",cIdDCF}}),WMSA32068) // "Não foi encontrado o saldo a distribuir D0G da ordem de serviço de ID [VAR01]."
	EndIf
	// Atualização da quantidade na ordem de serviço
	If lRet
		oSaldoDis:oOrdServ:SetQuant(oSaldoDis:oOrdServ:GetQuant()-nQuant)
		If oSaldoDis:oOrdServ:GetQuant() <= 0
			oSaldoDis:oOrdServ:SetStServ("0")
		EndIf
		If !(lRet := oSaldoDis:oOrdServ:UpdateDCF())
			WmsMessage(WmsFmtMsg(STR0082,{{"[VAR01]",cIdDCF}}),WMSA32070) // "Problema ao atualizar ordem de serviço DCF de ID [VAR01]."
		EndIf
	EndIf
	// Atualização Saldo a distribuior D0G
	If lRet
		If oSaldoDis:oOrdServ:GetQuant() <= 0
			lRet := oSaldoDis:DeleteD0G()
		Else
			oSaldoDis:SetQtdOri(oSaldoDis:oOrdServ:GetQuant())
			oSaldoDis:SetQtdSld(oSaldoDis:oOrdServ:GetQuant())
			lRet := oSaldoDis:UpdateD0G()
		EndIf
		If !lRet
			WmsMessage(WmsFmtMsg(STR0081,{{"[VAR01]",cIdDCF}}),WMSA32069) // "Problema ao atualizar o saldo a distribuir D0G da ordem de serviço de ID [VAR01]."
		EndIf
	EndIf
	// Desconta a saida prevista do endereço origem
	If lRet
		lRet := oSaldoDis:oOrdServ:ReverseMO(nQuant)
	EndIf

	If lRet
		If lProdPai
			oProdComp:SetProduto(cProduto)
			oProdComp:SetPrdOri(cProduto)
			oProdComp:EstProduto()
			aProdComp := oProdComp:GetArrProd()
		Else
			Aadd(aProdComp,{cProduto,1,cProduto})
		EndIf
	EndIf

	If lRet
		// Procura as movimentações criadas do produto para atualização da nova quantidade
		For nI := 1 To Len(aProdComp)
			cProdComp := aProdComp[nI][1]
			nQtdMult  := aProdComp[nI][2]
			cPrdOri   := aProdComp[nI][3]
			nQtdAux   := (nQuant * nQtdMult)

			cQuery := " SELECT D12.D12_IDMOV,"
			cQuery +=        " D12.R_E_C_N_O_ RECNOD12,"
			cQuery +=        " DCR.R_E_C_N_O_ RECNODCR,"
			// Utilizado para realizar a ordenação para considerar as distribuições com endereço específico
			cQuery +=        " CASE WHEN D10.D10_ENDER IS NULL THEN 1 ELSE 2 END D12_ORDEM"
			cQuery +=   " FROM "+RetSqlName("DCF")+" DCF"
			cQuery +=  " INNER JOIN "+RetSqlName("DCR")+" DCR"
			cQuery +=     " ON DCR.DCR_FILIAL = '"+xFilial("DCR")+"'"
			cQuery +=    " AND DCR.DCR_IDDCF = DCF.DCF_ID"
			cQuery +=    " AND DCR.DCR_SEQUEN = DCF.DCF_SEQUEN"
			cQuery +=    " AND DCR.D_E_L_E_T_ = ' '"
			cQuery +=  " INNER JOIN "+RetSqlName("D12")+" D12"
			cQuery +=     " ON D12.D12_IDDCF = DCR.DCR_IDORI"
			cQuery +=    " AND D12.D12_IDMOV = DCR.DCR_IDMOV"
			cQuery +=    " AND D12.D12_IDOPER = DCR.DCR_IDOPER"
			cQuery +=    " AND D12.D_E_L_E_T_ = ' '"
			cQuery +=   " LEFT JOIN "+RetSqlName("D10")+" D10"
			cQuery +=     " ON D10.D10_FILIAL = '"+xFilial("D10")+"'"
			cQuery +=    " AND D10.D10_LOCAL = D12.D12_LOCDES"
			cQuery +=    " AND D10.D10_ENDER = D12.D12_ENDDES"
			cQuery +=    " AND D10.D_E_L_E_T_ = ' '"
			cQuery +=  " WHERE DCF.DCF_FILIAL = '"+xFilial("DCF")+"'"
			cQuery +=    " AND DCF.DCF_ID = '"+cIdDCF+"'"
			cQuery +=    " AND DCF.DCF_CODREC = '"+cEmbarque+"'"
			cQuery +=    " AND D12.D12_PRDORI = '"+cPrdOri+"'"
			cQuery +=    " AND D12.D12_PRODUT = '"+cProdComp+"'"
			cQuery +=    " AND D12.D12_STATUS IN ('2','3','4')"
			cQuery +=    " AND D12.D_E_L_E_T_ = ' '"
			cQuery +=  " ORDER BY D12_ORDEM,"
			cQuery +=        " D12.D12_IDMOV" // Importante para sequenciar por movimento
			cQuery := ChangeQuery(cQuery)
			cAliasQry := GetNextAlias()
			dbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.F.,.T.)
			// Subtrai quantidade cortada do DCR
			Do While (cAliasQry)->(!Eof()) .And. QtdComp(nQtdAux) > QtdComp(0)
				If oMovimento:GoToD12((cAliasQry)->RECNOD12) .And. oRelacMov:GoToDCR((cAliasQry)->RECNODCR)
					// Volta quantidade para ratear para a segunda atividade também
					If cIdMovAnt != (cAliasQry)->D12_IDMOV
						nQtdDCR := oRelacMov:GetQuant()
						If QtdComp(nQtdDCR) == QtdComp(0)
							(cAliasQry)->(dbSkip())
							Loop
						EndIf
						// Rateio da quantidade conferida
						If QtdComp(nQtdAux) > QtdComp(nQtdDCR)
							nQtdMov := nQtdDCR
						Else
							nQtdMov := nQtdAux
						EndIf

						cIdMovAnt := (cAliasQry)->D12_IDMOV
					EndIf
					// Apenas desfaz a movimentação no movimento que atualiza estoque
					If oMovimento:IsUpdEst()
						// Realiza os estorno da quantidade entrada prevista
						oMovimento:oEstEnder:ClearData()
						oMovimento:oEstEnder:oEndereco:SetArmazem(oMovimento:oMovEndDes:GetArmazem())
						oMovimento:oEstEnder:oEndereco:SetEnder(oMovimento:oMovEndDes:GetEnder())
						oMovimento:oEstEnder:oProdLote:SetArmazem(oMovimento:oMovPrdLot:GetArmazem())
						oMovimento:oEstEnder:oProdLote:SetPrdOri(oMovimento:oMovPrdLot:GetPrdOri())
						oMovimento:oEstEnder:oProdLote:SetProduto(oMovimento:oMovPrdLot:GetProduto())
						oMovimento:oEstEnder:oProdLote:SetLoteCtl(oMovimento:oMovPrdLot:GetLoteCtl())
						oMovimento:oEstEnder:oProdLote:SetNumLote(oMovimento:oMovPrdLot:GetNumLote())
						oMovimento:oEstEnder:oProdLote:SetNumSer(oMovimento:oMovPrdLot:GetNumSer())
						If (lRet := oMovimento:oEstEnder:LoadData())
							// Atualização Estoque Endereço D14
							oMovimento:oEstEnder:SetQuant(nQtdMov)
							// Diminui entrada prevista
							If !(lRet := oMovimento:oEstEnder:UpdSaldo("999",.F. /*lEstoque*/,.T. /*lEntPrev*/,.F. /*lSaiPrev*/,.F. /*lEmpenho*/,.F. /*lBloqueio*/))
								WmsMessage(WmsFmtMsg(STR0075,{{"[VAR01]",oMovimento:oMovEndDes:GetArmazem()},{"[VAR02]",oMovimento:oMovEndDes:GetEnder()},{"[VAR03]",oMovimento:oMovPrdLot:GetProduto()}}),WMSA32063) // "Problema ao subtrair entrada prevista do armazém [VAR01] endereço [VAR02] e produto [VAR03]."
								Exit
							EndIf
						Else
							WmsMessage(WmsFmtMsg(STR0077,{{"[VAR01]",oMovimento:oMovEndDes:GetArmazem()},{"[VAR02]",oMovimento:oMovEndDes:GetEnder()},{"[VAR03]",oMovimento:oMovPrdLot:GetProduto()}}),WMSA32064) // "Não foi possível localizar armazém [VAR01] endereço [VAR02] e produto [VAR03]."
							Exit
						EndIf
					EndIf
					//--------------------------------------------//
					//--- Atualização dos movimentos D12 e DCR ---//
					//--------------------------------------------//
					If QtdComp(oMovimento:GetQtdMov() - nQtdMov) == QtdComp(0)
						oMovimento:SetStatus("0")
						lRet := oMovimento:UpdateD12()
					Else
						// Desconta da quantidade lida, caso exista priorizando descontar do não lido
						// Mov -> 100 , Lid -> 80 , Canc -> 30 -> Qtd Lida = 70
						// Mov -> 100 , Lid -> 80 , Canc -> 80 -> Qtd Lida = 20
						// Mov -> 100 , Lid -> 80 , Canc -> 100 -> Qtd Lida = 0
						If QtdComp(oMovimento:GetQtdLid()) > 0  .And.;
							QtdComp(oMovimento:GetQtdMov() - oMovimento:GetQtdLid()) < QtdComp(nQtdMov)
							// 80-(80-(100-30)) -> 80-(80-(70)) -> 80-(10) -> 70
							// 80-(80-(100-80)) -> 80-(80-(20)) -> 80-(60) -> 20
							// 80-(80-(100-100)) -> 80-(80-(0)) -> 80-(80) -> 0
							oMovimento:SetQtdLid(oMovimento:GetQtdLid() - (oMovimento:GetQtdLid()-(oMovimento:GetQtdMov()-nQtdMov)))
						EndIf
						oMovimento:SetQtdMov(oMovimento:GetQtdMov() - nQtdMov)
						If (lRet := oMovimento:UpdateD12())
							If QtdComp(oRelacMov:GetQuant() - nQtdMov) == QtdComp(0)
								lRet := oRelacMov:DeleteDCR()
							Else
								oRelacMov:SetQuant(nQtdDCR - nQtdMov)
								oRelacMov:SetQuant2(ConvUm(oMovimento:oMovPrdLot:GetProduto(),nQtdDCR,0,2))
								lRet := oRelacMov:UpdateDCR()
							EndIf
						EndIf
					EndIf
					If !lRet
						WmsMessage(WmsFmtMsg(STR0079,{{"[VAR01]",oMovimento:oMovEndDes:GetArmazem()},{"[VAR02]",oMovimento:oMovEndDes:GetEnder()},{"[VAR03]",oMovimento:oMovPrdLot:GetProduto()}}),WMSA32065) // "Problema na atualização dos movimentos D12 de armazém [VAR01] endereço [VAR02] e produto [VAR03]."
						Exit
					EndIf
					If oMovimento:IsUltAtiv()
						nQtdAux -= nQtdMov
					EndIf
				EndIf
				(cAliasQry)->(dbSkip())
			EndDo
			(cAliasQry)->(dbCloseArea())

			If !lRet
				Exit
			EndIf
		Next nI
	EndIf
	If lRet
		cQuery := "SELECT SD1.D1_CODDIS,"
		cQuery +=       " SD1.D1_DOC,"
		cQuery +=       " SD1.D1_SERIE,"
		cQuery +=       " SD1.D1_FORNECE,"
		cQuery +=       " SD1.D1_LOJA,"
		cQuery +=       " SD1.D1_COD,"
		cQuery +=       " SD1.D1_ITEM"
		cQuery +=  " FROM "+RetSqlName("SD1")+" SD1"
		cQuery += " INNER JOIN "+RetSqlName("D06")+" D06"
		cQuery +=    " ON D06.D06_FILIAL = '"+xFilial("D06")+"'"
		cQuery +=   " AND D06.D06_CODDIS = SD1.D1_CODDIS"
		cQuery +=   " AND D06.D06_SITDIS <> '3'"
		cQuery +=   " AND D06.D_E_L_E_T_ = ' '"
		cQuery += " WHERE SD1.D1_FILIAL = '"+xFilial("SD1")+"'"
		cQuery +=   " AND SD1.D1_IDDCF = '"+cIdDCF+"'"
		cQuery +=   " AND SD1.D1_CODDIS <> '"+Space(TamSx3("D1_CODDIS")[1])+"'"
		cQuery +=   " AND SD1.D_E_L_E_T_ = ' '"
		cQuery := ChangeQuery(cQuery)
		cAliasQry := GetNextAlias()
		dbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.F.,.T.)
		Do While (cAliasQry)->(!Eof())
			// Carrega dos dados da D07
			If (nPosDist := aScan(aPrdDist,{|x| x[1] == (cAliasQry)->D1_CODDIS})) == 0
				// Adiciona o código da distribuição que está na conferência com divergência negativa
				aAdd(aPrdDist,{(cAliasQry)->D1_CODDIS,{{(cAliasQry)->D1_DOC,(cAliasQry)->D1_SERIE,(cAliasQry)->D1_FORNECE,(cAliasQry)->D1_LOJA,(cAliasQry)->D1_COD,(cAliasQry)->D1_ITEM,nQuant}}})
			Else
				// Adiciona os produtos de cada distribuição que possa estar na conferência
				aAdd(aPrdDist[nPosDist][2],{(cAliasQry)->D1_DOC,(cAliasQry)->D1_SERIE,(cAliasQry)->D1_FORNECE,(cAliasQry)->D1_LOJA,(cAliasQry)->D1_COD,(cAliasQry)->D1_ITEM,nQuant})
			EndIf
			(cAliasQry)->(dbSkip())
		EndDo
		(cAliasQry)->(dbCloseArea())	
	EndIf
	// Geração das requisições de retirada e entrada da falta na SD3
	// Realiza a movimentação de retirada do produto no armazém atual
	If lRet
		// Indica que não será DH1 e DCF, apenas uma movimentação na SD3
		lExecWms := .T.
		lDocWms  := .F.
		lRet := UpdMovSd3(__cWmsTMRe,;
							cProduto,;
							cLoteCtl,;
							cNumLote,;
							dDtValid,;
							nQuant,;
							oSaldoDis:oOrdServ:oOrdEndOri:GetArmazem(),;
							oSaldoDis:oOrdServ:oOrdEndOri:GetEnder(),;
							__cWmsSrRe,;
							oSaldoDis:oOrdServ:GetNumSeq(),;
							"CFT"+cEmbarque)
	EndIf
	// Realiza a movimentação de saída no WMS e o registro do KARDEX para o armazém atual
	If lRet
		lRet := UpdMovEst(__cWmsTMRe,;
							aProdComp,;
							cLoteCtl,;
							cNumLote,;
							nQuant,;
							oSaldoDis:oOrdServ:oOrdEndOri:GetArmazem(),;
							oSaldoDis:oOrdServ:oOrdEndOri:GetEnder(),;
							oSaldoDis:oOrdServ:GetIdDCF(),;
							oSaldoDis:oOrdServ:GetNumSeq(),;
							oSaldoDis:oOrdServ:GetDocto(),;
							oSaldoDis:oOrdServ:GetSerie(),;
							oSaldoDis:oOrdServ:GetCliFor(),;
							oSaldoDis:oOrdServ:GetLoja())
	EndIf
	// Realiza a movimentação de entrada do produto no armazém de falta
	If lRet
		// Indica que não será DH1 e DCF, apenas uma movimentação na SD3
		lExecWms := .T.
		lDocWms  := .F.
		cNumSeq  := Nil
		lRet := UpdMovSd3(__cWmsTMFt,;
							cProduto,;
							cLoteCtl,;
							cNumLote,;
							dDtValid,;
							nQuant,;
							__cWmsLcFt,;
							__cWmsEnFt,;
							__cWmsSrFt,;
							@cNumSeq,;
							"CFT"+cEmbarque)
	EndIf
	// Realiza a movimentação de saída no WMS e o registro do KARDEX para o armazém de falta
	If lRet
		lRet := UpdMovEst(__cWmsTMFt,;
							aProdComp,;
							cLoteCtl,;
							cNumLote,;
							nQuant,;
							__cWmsLcFt,;
							__cWmsEnFt,;
							oSaldoDis:oOrdServ:GetIdDCF(),;
							cNumSeq,;
							oSaldoDis:oOrdServ:GetDocto(),;
							oSaldoDis:oOrdServ:GetSerie(),;
							oSaldoDis:oOrdServ:GetCliFor(),;
							oSaldoDis:oOrdServ:GetLoja())
	EndIf

	RestArea(aAreaAnt)
Return lRet

//-------------------------------------------------------------------------
Static Function CofMovExc(cEmbarque,cProduto,cLoteCtl,cNumLote,dDtValid,nQuant)
//-------------------------------------------------------------------------
Local aAreaAnt  := GetArea()
Local lRet      := .T.

Private __cCodRec := cEmbarque

	lExecWms := .F.
	lDocWms  := .T.
	lRet := UpdMovSd3(__cWmsTMEx,;
						cProduto,;
						cLoteCtl,;
						cNumLote,;
						dDtValid,;
						nQuant,;
						__cWmsLcEx,;
						__cWmsEnEx,;
						__cWmsSrEx,;
						Nil,; // NumSeq
						"CEX"+cEmbarque) 
	
	RestArea(aAreaAnt)
Return lRet

//------------------------------------------------------------------------------
Static Function UpdMovSd3(cWmsTMMov,cProduto,cLoteCtl,cNumLote,dDtValid,nQuant,cLocal,cEndereco,cServico,cNumSeq,cDocumento)
//------------------------------------------------------------------------------
Local aAreaAnt  := GetArea()
Local lRet      := .T.
Local aCab      := {}
Local aRotAuto  := {}
Local nI        := 1
Local cErro     := ""

Default cLoteCtl := PadR("",TamSx3("D1_LOTECTL")[1])
Default cNumLote := PadR("",TamSx3("D1_NUMLOTE")[1])

	cA240End    := If(!(Type('cA240End')=='U'), cA240End, CriaVar('DB_LOCALIZ'))
	lMsHelpAuto := .T.
	lMsErroAuto := .F.
	lAutoErrNoFile := .T.
	cA240End := cEndereco

	// Valida se SB2 existe
	WmsAvalSB2(cLocal,cProduto)

	// Itens SD3
	AAdd(aCab,{"D3_TM"     , cWmsTMMov, Nil})
	aAdd(aCab,{"D3_DOC"    , cDocumento, Nil})
	aAdd(aCab,{"D3_EMISSAO", dDataBase, Nil})
	// Carrega dados movimento interno
	aadd(aRotAuto,{})
	AAdd(aRotAuto[1], {"D3_NUMSEQ", Nil, Nil})
	aAdd(aRotAuto[1], {"D3_COD"   , cProduto, Nil})
	If Rastro(cProduto)
		aAdd(aRotAuto[1], {"D3_LOTECTL", cLoteCtl,Nil})
		aAdd(aRotAuto[1], {"D3_NUMLOTE", cNumLote,Nil})
		aAdd(aRotAuto[1], {"D3_DTVALID", dDtValid,Nil})
	EndIf
	AAdd(aRotAuto[1], {"D3_NUMSERI", ""            ,Nil})
	aAdd(aRotAuto[1], {"D3_LOCAL"  , cLocal        ,Nil})
	aAdd(aRotAuto[1], {"D3_LOCALIZ", cEndereco     ,Nil})
	aAdd(aRotAuto[1], {"D3_QUANT"  , nQuant        ,Nil})
	aAdd(aRotAuto[1], {"D3_UM"     , Posicione("SB1",1,xFilial("SB1")+cProduto,"B1_UM"),Nil})
	aAdd(aRotAuto[1], {"D3_SERVIC" , cServico      ,Nil})
	aAdd(aRotAuto[1], {"D3_STSERV" , "1"           ,Nil})
	// Realiza a baixa do SD3 com base no DH1
	MSExecAuto({|x,y,z| MATA241(x,y,z)},aCab,aRotAuto,3) //Inclusão
	If lMsErroAuto
		aErro := GetAutoGrLog()
		For nI := 1 To Len(aErro)
			cErro += aErro[nI] + CRLF
		Next nI
		If !Empty(cErro)
			WmsMessage(cErro,WMSA32058,2) //Não foi possível gerar a ordem de serviço.
		Else
			If !IsTelNet()
				WmsMessage(WmsFmtMsg(STR0083,{{"[VAR01]",cProduto},{"[VAR02]",cLocal},{"[VAR03]",cValtoChar(nQuant)},{"[VAR04]",cWmsTMMov}}),WMSA32066) // "Erro ao gerar movimentação SD3 para produto [VAR01] armazém [VAR02] quantidade [VAR03] TM [VAR04], através de MsExecAuto MATA240"
			Else
				WmsMessage(WmsFmtMsg(STR0083,{{"[VAR01]",cProduto},{"[VAR02]",cLocal},{"[VAR03]",cValtoChar(nQuant)},{"[VAR04]",cWmsTMMov}}),WMSA32067,,,,STR0084) // "Erro ao gerar movimentação SD3 para produto [VAR01] armazém [VAR02] quantidade [VAR03] TM [VAR04], através de MsExecAuto MATA240"##"Rever saldo do produto, tipo de movimentação (MV_WMSTMFT, MV_WMSTMEX e MV_WMSTMRE)."
			EndIf
		EndIf
		lRet := .F.
	Else
		cNumSeq := SD3->D3_NUMSEQ
	EndIf

	RestArea(aAreaAnt)
Return lRet

//------------------------------------------------------------------------------
Static Function UpdMovEst(cWmsTMMov,aProdComp,cLoteCtl,cNumLote,nQuant,cLocal,cEndereco,cIdDCF,cNumSeq,cDocto,cSerie,cCliFor,cLoja)
//------------------------------------------------------------------------------
Local aAreaAnt   := GetArea()
Local lRet       := .T.
Local nI         := 0
Local cPrdOri    := ""
Local cProdComp  := ""
Local nQtdMult   := 0
Local nQtdAux    := 0
Local oEstEnder  := WMSDTCEstoqueEndereco():New()
Local oMovEstEnd := WMSDTCMovimentosEstoqueEndereco():New()

	// Gera as movimentações de estoque para as quantidades para cada filho, quando for o caso
	For nI := 1 To Len(aProdComp)
		cProdComp := aProdComp[nI][1]
		nQtdMult  := aProdComp[nI][2]
		cPrdOri   := aProdComp[nI][3]
		nQtdAux   := (nQuant * nQtdMult)
		//------------------------------------------------------//
		//------------ Atualização Saldo Estoque D14 -----------//
		//------------------------------------------------------//
		// Realiza a entrada/saída da quantidade de estoque no armazém/endereço passado
		oEstEnder:ClearData()
		oEstEnder:oEndereco:SetArmazem(cLocal)
		oEstEnder:oEndereco:SetEnder(cEndereco)
		oEstEnder:oProdLote:SetArmazem(cLocal)
		oEstEnder:oProdLote:SetPrdOri(cPrdOri)
		oEstEnder:oProdLote:SetProduto(cProdComp)
		oEstEnder:oProdLote:SetLoteCtl(cLoteCtl)
		oEstEnder:oProdLote:SetNumLote(cNumLote)
		If cWmsTMMov >= "500" // Saída - deve ter saldo no endereço
			If (lRet := oEstEnder:LoadData())
				// Atualização Estoque Endereço D14
				oEstEnder:SetQuant(nQtdAux)
				// Diminui saldo de estoque
				If !(lRet := oEstEnder:UpdSaldo("999",.T. /*lEstoque*/,.F. /*lEntPrev*/,.F. /*lSaiPrev*/,.F. /*lEmpenho*/,.F. /*lBloqueio*/))
					WmsMessage(WmsFmtMsg(STR0087,{{"[VAR01]",cLocal},{"[VAR02]",cEndereco},{"[VAR03]",cProdComp}}),WMSA32073) // "Problema ao subtrair quantidade em estoque no armazém [VAR01] endereço [VAR02] e produto [VAR03]."
					Exit
				EndIf
			Else
				WmsMessage(WmsFmtMsg(STR0077,{{"[VAR01]",cLocal},{"[VAR02]",cEndereco},{"[VAR03]",cProdComp}}),WMSA32074) // "Não foi possível localizar armazém [VAR01] endereço [VAR02] e produto [VAR03]."
				Exit
			EndIf
		Else
			// Atualização Estoque Endereço D14
			oEstEnder:SetQuant(nQtdAux)
			// Diminui saldo de estoque
			If !(lRet := oEstEnder:UpdSaldo("499",.T. /*lEstoque*/,.F. /*lEntPrev*/,.F. /*lSaiPrev*/,.F. /*lEmpenho*/,.F. /*lBloqueio*/))
				WmsMessage(WmsFmtMsg(STR0085,{{"[VAR01]",cLocal},{"[VAR02]",cEndereco},{"[VAR03]",cProdComp}}),WMSA32075) // "Problema ao gerar quantidade em estoque no armazém [VAR01] endereço [VAR02] e produto [VAR03]."
				Exit
			EndIf
		EndIf

		If lRet
			//------------------------------------------------------//
			//----- Atualização Kardex D13 no armazém de falta -----//
			//------------------------------------------------------//
			// Geração do movimento de entrada no armazém de FALTA saindo da origem
			oMovEstEnd:oOrdServ:SetDocto(cDocto)
			oMovEstEnd:oOrdServ:SetSerie(cSerie)
			oMovEstEnd:oOrdServ:SetCliFor(cCliFor)
			oMovEstEnd:oOrdServ:SetLoja(cLoja)
			oMovEstEnd:oOrdServ:SetIdDCF(cIdDCF)
			oMovEstEnd:oOrdServ:SetNumSeq(cNumSeq)
			oMovEstEnd:oOrdServ:SetOrigem("DCW")
			oMovEstEnd:SetDtEsto(dDatabase)

			oMovEstEnd:oMovPrdLot:SetProduto(cProdComp)
			oMovEstEnd:oMovPrdLot:SetLoteCtl(cLoteCtl)
			oMovEstEnd:oMovPrdLot:SetNumLote(cNumLote)

			// Informações do endereço
			oMovEstEnd:oEndereco:SetArmazem(cLocal)
			oMovEstEnd:oEndereco:SetEnder(cEndereco)
			oMovEstEnd:oEndereco:LoadData()
			// Informações do produto
			oMovEstEnd:oMovPrdLot:SetArmazem(cLocal)
			oMovEstEnd:oMovPrdLot:SetPrdOri(cPrdOri)
			oMovEstEnd:oMovPrdLot:LoadData()
			oMovEstEnd:SetQtdEst(nQtdAux)
			// Geração da movimentação D13
			If cWmsTMMov >= "500"
				If !(lRet := oMovEstEnd:MovEstExit())
					WmsMessage(WmsFmtMsg(STR0088,{{"[VAR01]",cLocal},{"[VAR02]",cEndereco},{"[VAR03]",cProdComp}}),WMSA32076) // "Problema ao realizar movimentação D13 de saída no armazém [VAR01] endereço [VAR02] e produto [VAR03]."
					Exit
				EndIf
			Else
				If !(lRet := oMovEstEnd:MovEstEnter())
					WmsMessage(WmsFmtMsg(STR0086,{{"[VAR01]",__cWmsLcFt},{"[VAR02]",cWmsEnFt},{"[VAR03]",cPrdCmp}}),WMSA32074) // "Problema ao realizar movimentação D13 de entrada no armazém [VAR01] endereço [VAR02] e produto [VAR03]."
					Exit
				EndIf
			EndIf
		EndIf
	Next nI

	RestArea(aAreaAnt)
Return lRet

//------------------------------------------------------------------------------
Static Function ChkArm(nAcao)
//------------------------------------------------------------------------------
Local lRet   := .T.
Local lRetPE := .F.
	If nAcao == 1 .Or. nAcao == 5
		If !A320LibArm(nAcao,DCW->DCW_EMBARQ,DCY->DCY_PROD,DCY->DCY_LOTE,DCY->DCY_SUBLOT,DCY->DCY_PRDORI)
			lRet := .F.
		EndIf
	ElseIf nAcao == 2	.Or. nAcao == 3 .Or. nAcao == 4
		If nAcao == 4
			If ExistBlock("WMSA320R")
				lRetPE := ExecBlock("WMSA320R",.F.,.F.,{DCW->DCW_EMBARQ})
				lRet := (If(ValType(lRetPE)=='L',lRetPE,.F.))
			EndIf
		EndIf
		If lRet .And. !A320LibArm(nAcao,DCW->DCW_EMBARQ)
			lRet := .F.
		EndIf
	ElseIf nAcao == 6 .Or. nAcao == 7
		If !A320LibArm(nAcao,DCW->DCW_EMBARQ,DCZ->DCZ_PROD,DCZ->DCZ_LOTE,DCZ->DCZ_SUBLOT,DCZ->DCZ_PRDORI,DCZ->DCZ_OPER)
			lRet := .F.
		EndIf
	EndIf
Return lRet

// Libera para armazenagem ou no Estorno quando não executado a armazenagem, volta para status para bloqueado
/*
nAcao:
		1= Liberacao por item;
		2= Liberacao da Conferencia de todo recebimento
		*1 e 2= alteram o status da tarefa para 4=A Executar
		3= Estorno da Conferencia, somente das tarefas que estao 4=A Executar, e volta Status para 2=Com Problema
		4= Valida se pode reabrir conferencia
		5= Estorno da Conferencia do Produto, somente das tarefas que estao 4=A Executar, e volta Status para 2=Com Problema
		6= Estorno da Conferencia do Operador
		7= Estorno da Conferencia Item do Operador
*/
Static Function A320LibArm(nAcao,cEmbarque,cProduto,cLoteCtl,cNumLote,cPrdOri,cOperador)
Local lRet    := .T.
Local lExec   := .F.

Default cProduto  := ''
Default cLoteCtl  := ''
Default cNumLote  := ''
Default cPrdOri   := ''
Default cOperador := ''
	If __lWmsNew
		cQuery := "SELECT D12.R_E_C_N_O_ nRecD12"
		cQuery += "  FROM "+RetSqlName('DCX')+" DCX,"+RetSqlName('DCF')+" DCF,"+RetSqlName('DCR')+" DCR,"+RetSqlName('D12')+" D12"
		If nAcao == 6 .Or. nAcao == 7
			cQuery += " ,"+RetSqlName('DCZ')+" DCZ"
		EndIf
		cQuery += " WHERE DCX.DCX_FILIAL = '"+xFilial('DCX')+"'"
		cQuery += "   AND DCF.DCF_FILIAL = '"+xFilial('DCF')+"'"
		cQuery += "   AND DCR.DCR_FILIAL = '"+xFilial('DCR')+"'"
		cQuery += "   AND D12.D12_FILIAL = '"+xFilial('D12')+"'"
		cQuery += "   AND DCX.DCX_EMBARQ = '"+cEmbarque+"'"
		cQuery += "   AND DCX.DCX_DOC = DCF.DCF_DOCTO"
		cQuery += "   AND DCX.DCX_SERIE = DCF.DCF_SERIE"
		cQuery += "   AND DCX.DCX_FORNEC = DCF.DCF_CLIFOR"
		cQuery += "   AND DCX.DCX_LOJA = DCF.DCF_LOJA"
		cQuery += "   AND DCF.DCF_ID = DCR.DCR_IDORI"
		cQuery += "   AND DCR.DCR_IDDCF = D12.D12_IDDCF"
		cQuery += "   AND DCR.DCR_IDMOV = D12.D12_IDMOV"
		cQuery += "   AND DCR.DCR_IDOPER = D12.D12_IDOPER"
		cQuery += "   AND DCR.DCR_SEQUEN = D12.D12_SEQUEN"
		If nAcao == 1 .Or. nAcao == 5 .Or. nAcao == 7
			cQuery += " AND D12.D12_PRODUT = '"+cProduto+"'"
			cQuery += " AND D12.D12_LOTECT = '"+cLoteCtl+"'"
			cQuery += " AND D12.D12_NUMLOT = '"+cNumLote+"'"
			cQuery += " AND DCF.DCF_CODPRO = '"+cPrdOri+"'"
			If nAcao == 1
				cQuery += " AND D12.D12_STATUS = '2'"
			ElseIf nAcao == 5
				cQuery += " AND D12.D12_STATUS = '4'"
			EndIf
		ElseIf nAcao == 2
			cQuery += "   AND D12.D12_STATUS = '2'"
		ElseIf nAcao == 3
			cQuery += "   AND D12.D12_STATUS = '4'"
		EndIf
		If nAcao == 6 .Or. nAcao == 7
			cQuery += " AND DCZ.DCZ_FILIAL = '"+xFilial('DCZ')+"'"
			cQuery += " AND DCZ.DCZ_EMBARQ = DCX.DCX_EMBARQ"
			cQuery += " AND DCZ.DCZ_OPER = '"+cOperador+"'"
			cQuery += " AND D12.D12_STATUS = '4'"
			cQuery += " AND DCZ.D_E_L_E_T_ = ''"
		EndIf
		cQuery += "   AND DCX.D_E_L_E_T_ = ''"
		cQuery += "   AND DCF.D_E_L_E_T_ = ''"
		cQuery += "   AND DCR.D_E_L_E_T_ = ''"
		cQuery += "   AND D12.D_E_L_E_T_ = ''"
		cQuery := ChangeQuery(cQuery)
		cAliasQry := GetNextAlias()
		DbUseArea(.T.,'TOPCONN',TCGENQRY(,,cQuery),cAliasQry,.F.,.T.)
		While (cAliasQry)->(!Eof())
			D12->(dbGoTo((cAliasQry)->(nRecD12)))
			If nAcao == 1 .Or. nAcao == 2
				RecLock("D12",.F.)
				D12->D12_STATUS := "4"
				D12->(MsUnlock())
			ElseIf nAcao == 3 .Or. nAcao == 5 .Or. nAcao == 6 .Or. nAcao == 7
				RecLock("D12",.F.)
				D12->D12_STATUS := "2"
				D12->(MsUnlock())
			ElseIf nAcao == 4
				If D12->D12_STATUS == "1"
					lExec := .T.
				Else
					lExec := .F.
					Exit
				EndIf
			EndIf
			(cAliasQry)->(DbSkip())
		EndDo
		(cAliasQry)->(DbCloseArea())

		If nAcao == 4 .And. lExec
			WmsMessage(STR0054,WMSA32025,1) // Reabertura permitida somente para Armazenagem não executada!
			lRet := .F.
		EndIf
	EndIf
Return lRet

//----------------------------------------------------------
/*/{Protheus.doc} CofAvalDCF
Avalia a ordem de serviço para estornar as alterações realizadas
na finalização de conferência com divergência

@author  Guilherme A. Metzger
@version P11
@since   24/08/2015
/*/
//----------------------------------------------------------
//----------------------------------------------------------
Static Function CofAvalDCF(cEmbarque,aRecDCF)
Local aAreaAnt   := GetArea()
Local lRet       := .T.
Local cQuery     := ""
Local cAliasQry  := GetNextAlias()
Local cAliasD13  := ""
Local cAliasSD3  := ""

Local aErro      := {}
Local cErro      := ""
Local nI         := 1
Local oOrdSerRev := WMSDTCOrdemServicoReverse():New()
Local oEstEnder  := WMSDTCEstoqueEndereco():New()
Local nStatus    := Nil
Local aCodDis    := {}
Local oModelD06  := Nil
Local oModelDH1  := Nil
Local nX         := 0
Local cCodDis    := ""
Local cDoctoDH1  := ""
Local cDoctoSD3  := "CFT"+cEmbarque

	lMsHelpAuto    := .T.
	lAutoErrNoFile := .T.
	lMsErroAuto    := .F.

	cQuery := "SELECT DCF.R_E_C_N_O_ RECNODCF"
	cQuery +=  " FROM "+RetSqlName("DCF")+" DCF"
	cQuery += " WHERE DCF.DCF_FILIAL = '"+xFilial("DCF")+"'"
	cQuery +=   " AND DCF.DCF_CODREC = '"+cEmbarque+"'"
	cQuery +=   " AND DCF.D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery(cQuery)
	cAliasQry  := GetNextAlias()
	dbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasQry,.F.,.T.)
	If (cAliasQry)->(!Eof())
		Do While lRet .And. (cAliasQry)->(!Eof())
			// Posiciona na ordem de serviço
			oOrdSerRev:GoToDCF((cAliasQry)->RECNODCF)
			nStatus := oOrdSerRev:GetStServ()
			// Se for registro de falta
			If oOrdSerRev:GetOrigem() == "SD1"
				If QtdComp(oOrdSerRev:GetQuant()) < QtdComp(oOrdSerRev:GetQtdOri())
					//----------------------------------------------------//
					//------------- Ajusta DCF, D12 e DCR ----------------//
					//----------------------------------------------------//
					// Caso a ordem de serviço esteja executada
					If nStatus == "3"
						// Avalia se o estorno automático pode ser realizado
						If oOrdSerRev:CanReverse()
							If !(lRet := oOrdSerRev:ReverseDCF())
								WmsMessage(oOrdSerRev:GetErro(),WMSA32031,2)
							EndIf
						Else
							WmsMessage(oOrdSerRev:GetErro(),WMSA32032,2)
							lRet := .F.
						EndIf
					EndIf
					If lRet
						// Desfaz os movimentos de saída prevista e entrada prevista da integração
						If !(nStatus == "0")
							If !(lRet := oOrdSerRev:UndoIntegr())
								WmsMessage(oOrdSerRev:GetErro(),WMSA32044,2)
							EndIf
						Else
							// Deleta o movimento kardex da integração para recriar no MakeArmaz
							If !(lRet := oOrdSerRev:DelMovEst())
								WmsMessage(oOrdSerRev:GetErro(),WMSA32079,2)
							EndIf
						EndIf
					EndIf

					If lRet
						// Retorna a OS para quantidade e status original
						oOrdSerRev:SetQuant(oOrdSerRev:GetQtdOri())
						oOrdSerRev:SetStServ("1")
						oOrdSerRev:UpdateDCF()
						// Refaz movimento de entranda no endereço origem
						If lRet := oOrdSerRev:MakeArmaz()
							// Quando parametrizado que atualiza saldo a distribuir
							If SuperGetMV("MV_WMSBLQE",.F.,.F.)
								// Cria os saldos a distribuir
								oSaldoADis := WMSDTCSaldoADistribuir():New()
								oSaldoADis:oOrdServ:SetIdDCF(oOrdSerRev:GetIdDCF())
								If !(lRet := oSaldoADis:AssignD0G())
									WmsMessage(oSaldoADis:GetErro(),WMSA32048,2)
								EndIf
							EndIf
						EndIf
						// Se a ordem de serviço estava executada ou se ela foi cancelada e possuia execução automática
						If lRet .And. nStatus == "3" .Or. (nStatus == "0" .And. oOrdSerRev:oServico:GetTpExec() == '2')
							// Adiciona as DCF que precisa ser executadas depois
							aAdd(aRecDCF,oOrdSerRev:GetRecno())
						EndIf
					EndIf

					If lRet
						cQuery := "SELECT SD3.R_E_C_N_O_ RECNOSD3"
						cQuery +=  " FROM "+RetSqlName("SD3")+" SD3"
						cQuery += " WHERE SD3.D3_FILIAL = '"+xFilial("SD3")+"'"
						cQuery +=   " AND SD3.D3_DOC = '"+cDoctoSD3+"'"
						cQuery +=   " AND SD3.D3_ESTORNO <> 'S'"
						cQuery +=   " AND SD3.D_E_L_E_T_ = ' '"
						cQuery := ChangeQuery(cQuery)
						cAliasSD3 := GetNextAlias()
						dbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasSD3,.F.,.T.)
						Do While (cAliasSD3)->(!Eof())
							SD3->(dbGoto( (cAliasSD3)->RECNOSD3 ))
							// Indica que será DH1 e DCF
							lExecWms := .F.
							lDocWms := .F.
							lMsHelpAuto    := .T.
							lAutoErrNoFile := .T.
							lMsErroAuto    := .F.
							If SD3->D3_ESTORNO != 'S'
								MsExecAuto({|x,y,z| MATA241(x,y,z)},{},Nil,6)
								If lMsErroAuto
									If IsTelNet()
										// Erro na criação da SD3
										aErro := GetAutoGrLog()
										For nI := 1 To Len(aErro)
											cErro += aErro[nI] + CRLF
										Next nI
										If !Empty(cErro)
											WmsMessage(cErro,WMSA32057,2) //Não foi possível realizar o estorno.
										Else
											WmsMessage(WmsFmtMsg(STR0089,{{"[VAR01]",SD3->D3_COD},{"[VAR02]",SD3->D3_LOCAL},{"[VAR03]",cValtoChar(SD3->D3_QUANT)},{"[VAR04]",SD3->D3_TM}}),WMSA32077) // "Erro ao estornar movimentação SD3 para produto [VAR01] armazém [VAR02] quantidade [VAR03] TM [VAR04], através de MsExecAuto MATA241 em CofAvalDCF()"
										EndIf
									Else
										WmsMessage(WmsFmtMsg(STR0089,{{"[VAR01]",SD3->D3_COD},{"[VAR02]",SD3->D3_LOCAL},{"[VAR03]",cValtoChar(SD3->D3_QUANT)},{"[VAR04]",SD3->D3_TM}}),WMSA32078,,,,STR0084) // "Erro ao gerar movimentação SD3 para produto [VAR01] armazém [VAR02] quantidade [VAR03] TM [VAR04], através de MsExecAuto MATA241 em UpdMovSd3()"##"Rever saldo do produto, tipo de movimentação (MV_WMSTMFT, MV_WMSTMEX e MV_WMSTMRE)."
									EndIf
									lRet := .F.
									Exit
								EndIf
							EndIF

							(cAliasSD3)->(dbSkip())
						EndDo
						(cAliasSD3)->(dbCloseArea())
					EndIf

					If lRet
						// Apaga as movimentações de kardex da conferência de falta
						cQuery := "SELECT D13.D13_LOCAL,"
						cQuery +=       " D13.D13_ENDER,"
						cQuery +=       " D13.D13_PRODUT,"
						cQuery +=       " D13.D13_PRDORI,"
						cQuery +=       " D13.D13_LOTECT,"
						cQuery +=       " D13.D13_NUMLOT,"
						cQuery +=       " D13.D13_NUMSER,"
						cQuery +=       " D13.D13_QTDEST,"
						cQuery +=       " D13.D13_TM,"
						cQuery +=       " D13.R_E_C_N_O_ RECNOD13"
						cQuery +=  " FROM "+RetSqlName("D13")+" D13"
						cQuery += " WHERE D13.D13_FILIAL = '"+xFilial("D13")+"'"
						cQuery +=   " AND D13.D13_IDDCF = '"+oOrdSerRev:GetIdDCF()+"'"
						cQuery +=   " AND D13.D13_ORIGEM = 'DCW'"
						cQuery +=   " AND D13.D_E_L_E_T_ = ' '"
						cQuery := ChangeQuery(cQuery)
						cAliasD13 := GetNextAlias()
						dbUseArea(.T.,'TOPCONN',TcGenQry(,,cQuery),cAliasD13,.F.,.T.)
						Do While (cAliasD13)->(!Eof())
							// Com base nos movimentos do kardex, volta o saldo do estoque por endereço D14
							// retirando o saldo do armazém de falta
							If (cAliasD13)->D13_LOCAL == __cWmsLcFt
								// Seta as propriedades do endereço
								oEstEnder:oEndereco:SetArmazem((cAliasD13)->D13_LOCAL)
								oEstEnder:oEndereco:SetEnder((cAliasD13)->D13_ENDER)
								// Seta as propriedades do produto
								oEstEnder:oProdLote:SetArmazem((cAliasD13)->D13_LOCAL)
								oEstEnder:oProdLote:SetProduto((cAliasD13)->D13_PRODUT)
								oEstEnder:oProdLote:SetPrdOri((cAliasD13)->D13_PRDORI)
								oEstEnder:oProdLote:SetLoteCtl((cAliasD13)->D13_LOTECT)
								oEstEnder:oProdLote:SetNumLote((cAliasD13)->D13_NUMLOT)
								oEstEnder:oProdLote:SetNumSer((cAliasD13)->D13_NUMSER)
								oEstEnder:SetQuant((cAliasD13)->D13_QTDEST)
								// Atualização da D14
								If !(lRet := oEstEnder:UpdSaldo(Iif((cAliasD13)->D13_TM=="999","499","999"),.T. /*lEstoque*/,.F. /*lEntPrev*/,.F. /*lSaiPrev*/,.F. /*lEmpenho*/,.F. /*lBloqueio*/))
									WmsMessage(oEstEnder:GetErro(),WMSA32049,2)
									Exit
								EndIf
							EndIf
							// Apaga o kardex gerado da divergência
							If lRet
								D13->(dbGoTo( (cAliasD13)->RECNOD13 ))
								RecLock("D13",.F.)
								D13->(dbDelete())
								D13->(MsUnlock())
							EndIf
	
							(cAliasD13)->(dbSkip())
						EndDo
						(cAliasD13)->(dbCloseArea())
					EndIf

					If lRet
						SD1->(dbSetOrder(4))
						// Verifica se o item da conferência está em uma distribuição de produtos
						If SD1->(dbSeek(xFilial("SD1")+oOrdSerRev:GetNumSeq())) .And. !Empty(SD1->D1_CODDIS)
							If aScan(aCodDis , SD1->D1_CODDIS) == 0
								// Adiciona no array para desfazer o ajuste de falta na distribuição de produtos
								aAdd(aCodDis,SD1->D1_CODDIS)
							EndIf
						EndIf
					EndIf
				EndIf
			ElseIf oOrdSerRev:GetOrigem() == "DH1"
				cDoctoDH1 := PadR(oOrdSerRev:GetDocto(),TamSx3("DH1_DOC")[1]) // Tamanho da DCF diferente
				DH1->(dbSetOrder(2)) //DH1_FILIAL+DH1_DOC+DH1_NUMSEQ
				DH1->(dbSeek(xFilial("DH1")+cDoctoDH1+oOrdSerRev:GetNumSeq())) //DH1_FILIAL+DH1_DOC+DH1_NUMSEQ
				If DH1->(!Eof()) .And. xFilial("DH1")+cDoctoDH1+oOrdSerRev:GetNumSeq() == DH1->(DH1_FILIAL+DH1_DOC+DH1_NUMSEQ)

					oModelDH1 := FWLoadModel("MATA246")
					oModelDH1:SetOperation( MODEL_OPERATION_DELETE )
					oModelDH1:Activate()

					If oModelDH1:VldData() 
						If !oModelDH1:CommitData()
							// Erro do modelo de dados
							WmsMessage(oModelDH1:GetErrorMessage()[6],WMSA32080)
							lRet := .F.
							Exit
						EndIf
					Else
						// Erro do modelo de dados
						WmsMessage(oModelDH1:GetErrorMessage()[6],WMSA32080)
						lRet := .F.
						Exit
					EndIf
					oModelDH1:DeActivate()
				EndIf
			EndIf
			(cAliasQry)->(DbSkip())
		EndDo

		If lRet .And. Len(aCodDis) > 0
			// Volta as quantidades da distribuição de produtos caso tenha algum documento conferido com divergencia
			For nI := 1 To Len(aCodDis)
				cCodDis := aCodDis[nI]

				// Posiciona no registro para carregar o modelo de dados
				D06->(dbSetOrder(1))
				D06->(dbSeek(xFilial("D06")+cCodDis))
				oModelD06 := FWLoadModel("WMSA325A")
				oModelD06:SetOperation( MODEL_OPERATION_UPDATE )
				oModelD06:Activate()

				For nX := 1 To oModelD06:GetModel("D07GRID"):Length()
					oModelD06:GetModel("D07GRID"):GoLine(nX)

					// Retorna a quantidade original da distribuição
					oModelD06:GetModel("D07GRID"):LoadValue("D07_QTDENT",oModelD06:GetModel("D07GRID"):GetValue("D07_QTORIE"))
					oModelD06:GetModel("D07GRID"):LoadValue("D07_QTDDIS",oModelD06:GetModel("D07GRID"):GetValue("D07_QTORID"))

					oModelD06:GetModel("D07GRID"):LoadValue("D07_QTDEN2", ConvUm(oModelD06:GetModel("D07GRID"):GetValue("D07_PRODUT"),oModelD06:GetModel("D07GRID"):GetValue("D07_QTORIE"),0,2) )
					oModelD06:GetModel("D07GRID"):LoadValue("D07_QTDDI2", ConvUm(oModelD06:GetModel("D07GRID"):GetValue("D07_PRODUT"),oModelD06:GetModel("D07GRID"):GetValue("D07_QTORID"),0,2) )
				Next nX

				For nX := 1 To oModelD06:GetModel("D08GRID"):Length()
					oModelD06:GetModel("D08GRID"):GoLine(nX)

					// Retorna a quantidade original da distribuição
					oModelD06:GetModel("D08GRID"):LoadValue("D08_QTDDIS",oModelD06:GetModel("D08GRID"):GetValue("D08_QTORID"))
					oModelD06:GetModel("D08GRID"):LoadValue("D08_QTDDI2", ConvUm(oModelD06:GetModel("D08GRID"):GetValue("D08_PRODUT"),oModelD06:GetModel("D08GRID"):GetValue("D08_QTORID"),0,2) )
				Next nX

				// Ajusta as quantidades da D09
				StaticCall(WMSA325A,RecalcD09,oModelD06)
				// Validação do modelo de dados
				// Monta os dados da D0F no valid
				If oModelD06:VldData()
					// Efetivação dos dados
					oModelD06:CommitData()
				Else
					// Erro do modelo de dados
					WmsMessage(oModelD06:GetErrorMessage()[6],WMSA32060)
					lRet := .F.
					Exit
				EndIf
				oModelD06:DeActivate()
			Next nI
		EndIf

	EndIf
	(cAliasQry)->(DbCloseArea())
	RestArea(aAreaAnt)
Return lRet

//----------------------------------------------------------
Static Function Filtro()
//----------------------------------------------------------
Local cFiltro := ""
	cFiltro := " DCW_EMBARQ >= '"+MV_PAR01+"' AND DCW_EMBARQ <= '"+MV_PAR02+"'"
	cFiltro += " AND DCW_DATGER >= '"+DTOS(MV_PAR03)+"' AND DCW_DATGER <= '"+DTOS(MV_PAR04)+"'"
Return cFiltro

Static Function SelFiltro(lPergunte)
Local nPos := oBrwDCW:At()
Local lRefresh := .T.

	Pergunte('WMSA320',lPergunte)
	lRefresh := (MV_PAR05 < 4)

	If lPergunte
		oBrwDCW:SetFilterDefault("@"+Filtro())
		If !lRefresh
			oBrwDCW:Refresh()
		EndIf
	EndIf

	If lRefresh
		If MV_PAR05 == 1
			oBrwDCW:Refresh(.T.)
		ElseIf MV_PAR05 == 2
			oBrwDCW:Refresh(.F.)
			oBrwDCW:GoBottom()
		Else
			oBrwDCW:Refresh(.F.)
			oBrwDCW:GoTo(nPos)
		EndIf
	EndIf
Return .T.
