#INCLUDE "PROTHEUS.CH" 
#INCLUDE "SDIC.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "SMOS.CH" 
#INCLUDE "ISAMQry.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} SMOS
Cadastro de Ordem de Sevi็o  
@author David Araujo de Moraes
@since 22/08/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function SMOS()
Local aRotina    := MenuDef()
Local oBrowse
Local lRm        := FindFunction("FWGetProduct").And.FWGetProduct() $ "RM|UO"
Local aPSWRet    := PswRet()
//Se estแ com novo patch de lib
If FindFunction("FWPoliceLoad")
	aPswret    := aPswret[2]
EndIf

Private lOsFull     := .F.
Private lIncOS      := .F.
Private lAltOs      := .F.
Private lExcOs      := .F.
Private lIncApt     := .F.
Private lManutOS    := .F.

Private aAptOS      := {}
Private aCabApt     := {}

Private nTotalCli   := 0
Private nTotalFab   := 0
Private nTotalOS    := 0

lOsFull := (AllTrim(cUsuario()) == "Administrador").Or.(Substr(aPSWRet[5],Iif(lRm,9,10),1) == "S")

//Abre o Video de Treinamento da rotina
SmOsVideo(.F.)

PergPedVen()

If lOsFull
	lIncOS  := .T.
	lAltOs  := .T.
	lExcOs  := .T.
 	lIncApt := .T.
Else              
	lIncOS  := (Substr(aPSWRet[5],Iif(lRm,10,11),1) == "S")
	lAltOs  := (Substr(aPSWRet[5],Iif(lRm,11,12),1) == "S")
	lExcOs  := (Substr(aPSWRet[5],Iif(lRm,12,13),1) == "S")
 	lIncApt := (Substr(aPSWRet[5],Iif(lRm,13,14),1) == "S") 
EndIf

oBrowse := FWMBrowse():New()
oBrowse:SetAlias("AB6")
oBrowse:SetaRotina(aRotina)

// Titulo da Browse
oBrowse:SetDescription(STR0008)//"Ordem de Servi็o"

//Legenda
oBrowse:AddLegend( "AB6->AB6_STATUS=='A'", "GREEN"	, STR0014	)//"Aberta" 
oBrowse:AddLegend( "AB6->AB6_STATUS=='E'", "YELLOW"	, STR0015	)//"Em Andamento"
oBrowse:AddLegend( "AB6->AB6_STATUS=='F'", "RED"		, STR0016	)//"Finalizada"
oBrowse:AddLegend( "AB6->AB6_STATUS=='P'", "BLACK"	, STR0017	)//"Pedido Gerado"
oBrowse:AddLegend( "AB6->AB6_STATUS=='M'", "BLUE"	, STR0018	)//"Aguardando Manuten็ใo"
oBrowse:AddLegend( "AB6->AB6_STATUS=='V'", "BROWN"	, STR0019	)//"Aguardando Valores"
oBrowse:AddLegend( "AB6->AB6_STATUS=='O'", "PINK"	, STR0020	)//"Enviar Or็amento"
oBrowse:AddLegend( "AB6->AB6_STATUS=='C'", "GRAY"	, STR0021	)//"Sem Conserto"
oBrowse:AddLegend( "AB6->AB6_STATUS=='G'", "ORANGE"	, STR0022	)//"Aguardando Aprova็ใo"
oBrowse:AddLegend( "AB6->AB6_STATUS=='T'", "WHITE"	, STR0023	)//"Faturar" 

// Remove os bot๕es de navega็ใo na edi็ใo ou visualiza็ใo do model
oBrowse:SetUseCursor(.F.)

oBrowse:Activate()

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} SmOsVideo(lForce)
Faz chamada ao youtube abrindo o vํdeo de treinamento da rotina

@Param lForce, l๓gico, Se .T. for็a a abertura do vํdeo sem a verificar a tabela USRWIZ

@author Rafael Machado
@since 28/02/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function SmOsVideo(lForce)
Local aPage := {}

Default lForce     := .F.

aPage:= {STR0008, "SMWIZARDCOMPONENT", "001",{ ;
			{"URL", "www.youtube.com/embed/m2n8GCGfcYk"},;
			{"GUIA", "http://tdn.totvs.com/pages/viewpage.action?pageId=75270787"},;
			{"SHARE","http://www.youtube.com/watch?v=m2n8GCGfcYk"},;
			{"FORCE",lForce}}}

WizVideo(aPage)
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDEF
MenuDef
@author David Moraes
@since 05/10/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function MenuDef() 
Local aRet       := {}

ADD OPTION aRet TITLE STR0001	ACTION 'AxPesqui'     	OPERATION 1  ACCESS 0 //"Pesquisar"
ADD OPTION aRet TITLE STR0002	ACTION 'VIEWDEF.SMOS' 	OPERATION 2  ACCESS 0 //"Visualizar"
ADD OPTION aRet TITLE STR0003	ACTION 'VIEWDEF.SMOS' 	OPERATION 3  ACCESS 0 //"Incluir"
ADD OPTION aRet TITLE STR0004	ACTION 'SmOsAlte'		 	OPERATION 4  ACCESS 0 //"Alterar"
ADD OPTION aRet TITLE STR0005	ACTION 'SmOsDele' 		OPERATION 5  ACCESS 0 //"Excluir"
ADD OPTION aRet TITLE STR0074	ACTION 'SmOsApt' 			OPERATION 6  ACCESS 0 //"Apontamentos"
ADD OPTION aRet TITLE STR0024	ACTION 'SmOsPV' 			OPERATION 7  ACCESS 0 //"Gerar PV"
ADD OPTION aRet TITLE STR0025	ACTION 'SmExcPDVOS' 		OPERATION 8  ACCESS 0 //"Excluir PV"
ADD OPTION aRet TITLE STR0185	ACTION 'VIEWDEF.SMOS'	OPERATION 9  ACCESS 0 //"Copia"
ADD OPTION aRet TITLE STR0026	ACTION 'SmPrtOs' 			OPERATION 10 ACCESS 0 //"Imprimir O.S."
ADD OPTION aRet TITLE STR0027	ACTION 'SmPrtApt' 		OPERATION 11 ACCESS 0 //"Imprimir Apt."
ADD OPTION aRet TITLE STR0182	ACTION 'SmOsVisPed' 		OPERATION 12 ACCESS 0 //"Or็amento/Pedido de venda"
ADD OPTION aRet TITLE STR0212	ACTION 'SmOsVideo(.T.)'	OPERATION 3  ACCESS 0 //"Vํdeo de Treinamento"

//------------------------------------------------------------
//Apenas adiciona este botใo caso seja ambiente windows
//(integra็ใo ms-office nao homologada para mac)
//------------------------------------------------------------
If(isWindows())
	ADD OPTION aRet TITLE STR0028	ACTION 'SM1C260' 			OPERATION 13 ACCESS 0 //"Imprimir Layout"
EndIf
ADD OPTION aRet TITLE STR0029	ACTION 'SMOSAltSta'		OPERATION 14 ACCESS 0 //"Alterar Status"

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Model
@author David Moraes
@since 18/07/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
// Cria a estrutura a ser usada no Modelo de Dados
Local oStruAB6 := FWFormStruct( 1, "AB6", /*bAvalCampo*/,/*lViewUsado*/ )
Local oStruAB7 := FWFormStruct( 1, "AB7", /*bAvalCampo*/,/*lViewUsado*/ )
Local oStruAB8 := FWFormStruct( 1, "AB8", /*bAvalCampo*/,/*lViewUsado*/ )
Local oStruTOT := DefStrMTot()
Local oModel

// Cria o objeto do Modelo de Dados
oModel := MPFormModel():New("SMOS", /*bPreValidacao*/, { |oMdl| SmOsPos( oMdl ) },{ |oMdl| SmOsGrv( oMdl ) },/*bCommit*/, {|| {|| aAptOs := {}}, .T.} )

// Adiciona ao modelo uma estrutura de formulแrio de edi็ใo por campo
oModel:AddFields( "AB6MASTER", /*cOwner*/, oStruAB6, /*bPreValidacao*/, { |oMdl| FVldOS( oMdl ) }/*bPosValidacao*/, /*bCarga*/ )

// Adiciona ao modelo uma estrutura de formulแrio de edi็ใo por campo
oModel:AddFields( "TOTALGRID",	"AB6MASTER"/*cOwner*/, oStruTOT, , ,{ || LoadTotais()})

oModel:AddGrid (	"AB7GRID"	,	"AB6MASTER" /*cOwner*/, oStruAB7, { |oModelGrid, nLine, cAction| SMOSAB7Pre( oModelGrid, nLine, cAction )}/*bLinePre*/,/*bLinePost*/,/*bPre*/, /*bPost*/ )
oModel:SetRelation( "AB7GRID", { { "AB7_FILIAL", "xFilial('AB7')" }, { "AB7_NUMOS", "AB6_NUMOS" } }, AB7->( IndexKey( 1 ) ) )

oModel:AddGrid (	"AB8GRID"		,	"AB7GRID" /*cOwner*/, oStruAB8, { |oModelGrid, nLine, cAction| SMOSAB8Pre( oModelGrid, nLine, cAction )}/*bLinePre*/,/*bLinePost*/,/*bPre*/, /*bPost*/ )
oModel:SetRelation( "AB8GRID", { { "AB8_FILIAL", "xFilial('AB8')" }, { "AB8_NUMOS", "AB6_NUMOS" },;
                                                                     { "AB8_ITEM", "AB7_ITEM" } }, AB8->( IndexKey( 1 ) ) )

oModel:GetModel( "AB8GRID" ):SetOptional(.T.) //Grid subItem nใo ้ obrigat๓rio.

oModel:GetModel( "AB7GRID" ):SetDelAllLine( .T. )
oModel:GetModel( "AB8GRID" ):SetDelAllLine( .T. )

// Liga o controle de nao repeticao de linha
oModel:GetModel( "AB7GRID" ):SetUniqueLine( {"AB7_ITEM"} )

oModel:GetModel( "AB6MASTER" ):SetDescription( STR0008 )//"Ordem de Servi็o"
oModel:GetModel( "AB7GRID"   ):SetDescription( STR0078 )//"Itens da OS" 
oModel:GetModel( "TOTALGRID" ):SetDescription( STR0134 )//"Total da OS"
oModel:GetModel( "AB8GRID"   ):SetDescription( STR0135 )//"SubItens da OS"

oStruAB7:AddTrigger( ;
	"AB7_CODTEC"		, ;            // [01] Id do campo de origem
	"AB7_NOMTEC"		, ;            // [02] Id do campo de destino
	{ |oModel| .T. } , ;            // [03] Bloco de codigo de valida็ใo da execu็ใo do gatilho
	{ |oModel| Posicione("AA1",1,oModel:GetValue("AB7_CODTEC"),"AA1_NOMTEC")}  )   // [04] Bloco de codigo de execu็ใo do gatilho

oStruAB7:SetProperty("AB7_NOMTEC",MODEL_FIELD_INIT,FwBuildFeature(STRUCT_FEATURE_INIPAD,'GetNomTec()'))

oModel:SetActivate({|oModel| SMOSAct(oModel)}) 

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
ViewDef
@author David Moraes
@since 05/10/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
// Cria um objeto de Modelo de Dados baseado no ModelDef do fonte informado
Local oModel    := ModelDef( "SMOS" )
Local oStruAB6  := FWFormStruct( 2, "AB6", /*bAvalCampo*/,/*lViewUsado*/ )
Local oStruAB7  := FWFormStruct( 2, "AB7", /*bAvalCampo*/,/*lViewUsado*/ )
Local oStruAB8  := FWFormStruct( 2, "AB8" )
Local oStruTOT  := DefStrvTot()

// Cria a estrutura a ser usada na View
Local oView

oStruAB7:RemoveField( "AB7_NUMOS" )
oStruAB7:RemoveField( "AB7_MEMO1" )

oStruAB8:RemoveField( "AB8_NUMOS" )
oStruAB8:RemoveField( "AB8_ITEM" )

// Cria o objeto de View
oView := FWFormView():New()

oStruAB8:SetProperty( "AB8_VUNIT" , MVC_VIEW_CANCHANGE   , GETMV("MV_VALTPRO",.F.,"N") == "S" )
oStruAB8:SetProperty( "AB8_LOTE"   , MVC_VIEW_CANCHANGE   , .F. )
oStruAB8:SetProperty( "AB8_DFABRI", MVC_VIEW_CANCHANGE   , .F. )
oStruAB8:SetProperty( "AB8_DVALID", MVC_VIEW_CANCHANGE   , .F. )

// Define qual o Modelo de dados serแ utilizado
oView:SetModel( oModel )

//Adiciona no nosso View um controle do tipo FormFields(antiga enchoice)
oView:AddField(	"VIEW_AB6COMIS"	,	oStruAB6	,	"AB6MASTER"	)
oView:AddField(	 "VIEW_TOTAL"		,	oStruTOT	,	"TOTALGRID"	)

oView:AddGrid (	"VIEW_ITEM"		,	oStruAB7	,	"AB7GRID"  	)
oView:AddGrid (	"VIEW_SUBITEM"	,	oStruAB8	,	"AB8GRID"  	)

oView:CreateHorizontalBox(	"CABECALHO"	, 30 )
oView:CreateHorizontalBox(	"GRIDITEM"		, 25 )
oView:CreateHorizontalBox(	"GRIDSUB"		, 25 )
oView:CreateHorizontalBox(	"TOTALGRID"	, 20 )

// Liga a identificacao do componente
oView:EnableTitleView(	'VIEW_ITEM'		,	STR0078 )//"Itens da OS"
oView:EnableTitleView(	'VIEW_SUBITEM'	,	STR0079 )//"SubItens da OS"

// Relaciona o identificador (ID) da View com o "box" para exibi็ใo
oView:SetOwnerView( "AB6MASTER"		,	"CABECALHO"	)
oView:SetOwnerView( "AB7GRID"		,	"GRIDITEM"		)

oView:SetOwnerView( "AB8GRID"		,	"GRIDSUB"		)
oView:SetOwnerView( "VIEW_TOTAL"	,	"TOTALGRID"	)

oView:AddIncrementField("VIEW_ITEM","AB7_ITEM")
oView:AddIncrementField("VIEW_SUBITEM","AB8_SUBITE")

oView:SetViewCanActivate({|oModel|SmOsVAct(oModel,oView)})

oView:SetUseCursor( .T. )
oView:EnableControlBar( .T. )

oView:SetViewAction( 'REFRESH' ,{ |oView| SMOSRefresh() } )

oView:AddUserButton(STR0182, "RECALC_MDI",	{ |oView| SMOSPedido(oView) },,, {MODEL_OPERATION_INSERT,MODEL_OPERATION_UPDATE,MODEL_OPERATION_VIEW} )//"Or็amento/Pedido de venda"
If !(AllTrim(AB6->AB6_ORIGEM) == "SM4M010")
	oView:AddUserButton(STR0175, "RECALC_MDI",	{ |oView| SMOSLot(oView) },,, {MODEL_OPERATION_INSERT,MODEL_OPERATION_UPDATE} )//Lote
EndIf

// For็a o fechamento da tela ao salvar o model
oView:SetCloseOnOk({|| .T.})

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} SMOSRefresh
Atualiza os totais da O.S
@author David Araujo de Moraes
@since 22/08/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function SMOSRefresh()
Local oModel    := FWModelActive()
Local nOperation:= oModel:GetOperation()

If 	nOperation != MODEL_OPERATION_DELETE .And.;
	nOperation != MODEL_OPERATION_VIEW

	// Campos do folder Totais
	oModel:LoadValue("TOTALGRID", "TRA_TOTCLI"  , M->AB6_TOTCLI)
	oModel:LoadValue("TOTALGRID", "TRA_TOTFABRI", M->AB6_TOTFAB)
	oModel:LoadValue("TOTALGRID", "TRA_TOTOS"   , M->AB6_TOTOS)
EndIf

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} DefStrVTot
Campo Virtual da ViewDef
@author David Moraes
@since 05/10/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function DefStrVTot()
Local oStruct   := FWFormViewStruct():New()

//Total Cliente
oStruct:AddField( ;
	"TRA_TOTCLI"					, ;		//	[01] Campo
	"01"							, ;		//	[02] Ordem
	STR0011			   			, ;		//	[03] Titulo
	STR0011						, ;		//	[04] Descricao
	NIL								, ;		//	[05] Help
	"GET"							, ;		//	[06] Tipo do campo   COMBO, Get ou CHECK
	PesqPict("SC6","C6_TOTAL")	, ;		//	[07] Picture
									, ;		//	[08] PictVar
	""								, ;		//	[09] F3
	.F.								, ;		//	[10] Editavel
									, ;		//	[11] Folder
									, ;		//	[12] Group
									, ;		//	[13] Lista Combo
									, ;		//	[14] Tam Max Combo
									, ;		//	[15] Inic. Browse
	.T.)									//	[16] Virtual 

//Total Fabricante
oStruct:AddField( ;
	"TRA_TOTFABRI"				, ;		//	[01] Campo
	"02"							, ;		//	[02] Ordem
	STR0012  			  			, ;		//	[03] Titulo
	STR0012						, ;		//	[04] Descricao
	NIL								, ;		//	[05] Help
	"GET"							, ;		//	[06] Tipo do campo   COMBO, Get ou CHECK
	PesqPict("SC6","C6_TOTAL")	, ;		//	[07] Picture
									, ;		//	[08] PictVar
	""								, ;		//	[09] F3
	.F.								, ;		//	[10] Editavel
									, ;		//	[11] Folder
									, ;		//	[12] Group
									, ;		//	[13] Lista Combo
									, ;		//	[14] Tam Max Combo
									, ;		//	[15] Inic. Browse
	.T.)									//	[16] Virtual

//Total O.S 
oStruct:AddField( ;
	"TRA_TOTOS"					, ;		//	[01] Campo
	"03"							, ;		//	[02] Ordem
	STR0013		   				, ;		//	[03] Titulo
	STR0013						, ;		//	[04] Descricao
	NIL								, ;		//	[05] Help
	"GET"							, ;		//	[06] Tipo do campo   COMBO, Get ou CHECK
	PesqPict("SC6","C6_TOTAL")	, ;		//	[07] Picture
									, ;		//	[08] PictVar
	""								, ;		//	[09] F3
	.F.								, ;		//	[10] Editavel
									, ;		//	[11] Folder
									, ;		//	[12] Group
									, ;		//	[13] Lista Combo
									, ;		//	[14] Tam Max Combo
									, ;		//	[15] Inic. Browse
	.T.)									//	[16] Virtual 

Return oStruct

//-------------------------------------------------------------------
/*/{Protheus.doc} DefStrMTot
Estrutura auxiliar para o model
@author David Moraes
@since 05/10/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function DefStrMTot()
Local oStruct := FWFormModelStruct():New()
Local bValid   := Nil
Local bWhen    := Nil

//Total Cliente
oStruct:AddField( ;
	STR0011				, ;		// [01] Titulo do campo
	STR0011				, ;		// [02] ToolTip do campo
	"TRA_TOTCLI"			, ;		// [03] Id do Field
	"N"						, ;		// [04] Tipo do campo
	14						, ;		// [05] Tamanho do campo
	2						, ;		// [06] Decimal do campo
	bValid					, ;		// [07] Code-block de valida็ใo do campo
	Nil						, ;		// [08] Code-block de valida็ใo When do campo
	Nil						, ;		// [09] Lista de valores permitido do campo
	.F.						, ;		// [10] Indica se o campo tem preenchimento obrigat๓rio
	Nil						, ;		// [11] Code-block de inicializacao do campo
	NIL						, ;		// [12] Indica se trata-se de um campo chave
	.F.						, ;		// [13] Indica se o campo nใo pode receber valor em uma opera็ใo de update.
	.T.)							// [14] Indica se o campo ้ virtual

//Total Fabricante
oStruct:AddField( ;
	STR0012				, ;		// [01] Titulo do campo
	STR0012				, ;		// [02] ToolTip do campo
	"TRA_TOTFABRI"		, ;		// [03] Id do Field
	"N"						, ;		// [04] Tipo do campo
	14						, ;		// [05] Tamanho do campo
	2						, ;		// [06] Decimal do campo
	bValid					, ;		// [07] Code-block de valida็ใo do campo
	Nil						, ;		// [08] Code-block de valida็ใo When do campo
	Nil						, ;		// [09] Lista de valores permitido do campo
	.F.						, ;		// [10] Indica se o campo tem preenchimento obrigat๓rio
	Nil						, ;		// [11] Code-block de inicializacao do campo
	NIL						, ;		// [12] Indica se trata-se de um campo chave
	.F.						, ;		// [13] Indica se o campo nใo pode receber valor em uma opera็ใo de update.
	.T.)							// [14] Indica se o campo ้ virtual 	

//Total da OS
oStruct:AddField( ;
	STR0013				, ;		// [01] Titulo do campo
	STR0013				, ;		// [02] ToolTip do campo
	"TRA_TOTOS"			, ;		// [03] Id do Field
	"N"						, ;		// [04] Tipo do campo
	14						, ;		// [05] Tamanho do campo
	2						, ;		// [06] Decimal do campo
	bValid					, ;		// [07] Code-block de valida็ใo do campo
	Nil						, ;		// [08] Code-block de valida็ใo When do campo
	Nil						, ;		// [09] Lista de valores permitido do campo
	.F.						, ;		// [10] Indica se o campo tem preenchimento obrigat๓rio
	Nil						, ;		// [11] Code-block de inicializacao do campo
	NIL						, ;		// [12] Indica se trata-se de um campo chave
	.F.						, ;		// [13] Indica se o campo nใo pode receber valor em uma opera็ใo de update.
	.T.)							// [14] Indica se o campo ้ virtual 	

Return oStruct    

//-------------------------------------------------------------------
/*/{Protheus.doc} LoadTotais
Atualiza os totais da O.S
@author David Araujo de Moraes
@since 22/08/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function LoadTotais()
Local aRet := {	AB6->AB6_TOTCLI,;
					AB6->AB6_TOTFAB,;
					AB6->AB6_TOTOS}

Return {aRet,AB6->( Recno() )}

//-------------------------------------------------------------------
/*/{Protheus.doc} SMOSAB7Pre
Atualiza o Acols da Tabela AB7.
@author David Araujo de Moraes
@since 22/08/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function SMOSAB7Pre( oModel, nLine, cAction )
Local oModel     := FWModelActive()
Local oModelAB7  := oModel:GetModel("AB7GRID")
Local oModelAB6  := oModel:GetModel("AB6MASTER")
Local aColsAB7   := oModelAB7:aCols
Local lRet       := .T.
Local nOperation := oModel:GetOperation()
Local cNumOs     := oModelAB6:GetValue("AB6_NUMOS")
Local cItem      := oModelAB7:GetValue("AB7_ITEM", nLine)
Local nCont      := 0
Local nDeleteds  := 0

If cAction == "DELETE"
//Valida se a OS s๓ possui um item ou se todos os outros jแ estใo deletados
	lRet := !ChkApontas(cNumOs, cItem)
	If !lRet
		HELP(2,"TEMAPONTA",STR0142,STR0143) //"Nใo ้ permitido excluir um item com apontamentos!###Exclua todos os apontamentos de cada sub-item para entใo excluir o item.
	Else
		If lRet := (oModelAB7:Length() > 1)
			For nCont := 1 To oModelAB7:Length()
				If oModelAB7:IsDeleted(nCont)
					nDeleteds++
				EndIf
			Next
			lRet := (oModelAB7:Length() - nDeleteds > 1) //Se houver mais de um registro nใo deletado
		EndIf
		If !lRet
			HELP(2,"UNICOITEM",STR0144,STR0145)
		EndIf
	EndIf
EndIf

If 	lRet .And. (nOperation == MODEL_OPERATION_INSERT .Or.;
				nOperation == MODEL_OPERATION_UPDATE)
	
	aColsAB7[nLine][2] := oModelAB6:GetValue("AB6_NUMOS")//N๚mero da OS	
	aColsAB7[nLine][17]:= oModelAB6:GetValue("AB6_CODCLI")//C๓digo do Cliente
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} SMOSAB8Pre
Atualiza o Acols da Tabela AB8.
@author David Araujo de Moraes
@since 22/08/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function SMOSAB8Pre( oModel, nLine, cAction )
Local oModel     := FWModelActive()
Local oModelAB7  := oModel:GetModel("AB7GRID")
Local oModelAB8  := oModel:GetModel("AB8GRID")
Local oModelAB6  := oModel:GetModel("AB6MASTER")
Local oMdlTRA    := oModel:GetModel("TOTALGRID")
Local aColsAB7   := oModelAB7:aCols
Local aColsAB8   := oModelAB8:aCols
Local lRet       := .T.
Local nOperation := oModel:GetOperation()
Local cNumOs     := oModelAB6:GetValue("AB6_NUMOS")
Local cItem      := oModelAB7:GetValue("AB7_ITEM")
Local cSubIte    := oModelAB8:GetValue("AB8_SUBITE", nLine)
Local nValCli    := 0
Local nValFab    := 0
Local nValOs     := 0

If cAction == "DELETE"
	dbSelectArea("AB9")
	dbSetOrder(1)
	lRet := !ChkApontas(cNumOs, cItem, cSubIte)
	If !lRet
		HELP(2,"TEMAPONTA",STR0140,STR0141) //Nใo ้ permitido excluir um sub-item com apontamentos!###Exclua todos os apontamentos para entใo excluir o sub-item.
	EndIf
	
	DbSelectArea("AA5")                                                              
	DbSetOrder(1)           
	
	AA5->(dbSeek(xFilial("AA5")+oModelAB8:GetValue("AB8_CODSER")))
	
	nValCli   := (oModelAB8:GetValue("AB8_QUANT") * oModelAB8:GetValue("AB8_VUNIT"))*(AA5->AA5_PRCCLI/100)
	nValFab   := (oModelAB8:GetValue("AB8_QUANT") * oModelAB8:GetValue("AB8_VUNIT"))*(AA5->AA5_PRCFAB/100)
	nValOs    :=  oModelAB8:GetValue("AB8_QUANT") * oModelAB8:GetValue("AB8_VUNIT")
	
	oMdlTRA:LoadValue('TRA_TOTCLI'  , oMdlTRA:GetValue('TRA_TOTCLI')   - nValCli)
	oMdlTRA:LoadValue('TRA_TOTFABRI', oMdlTRA:GetValue('TRA_TOTFABRI') - nValFab)
	oMdlTRA:LoadValue('TRA_TOTOS'   , oMdlTRA:GetValue('TRA_TOTOS')    - nValOs)
	
ElseIf cAction == "UNDELETE"
	DbSelectArea("AA5")                                                              
	DbSetOrder(1)           
	
	AA5->(dbSeek(xFilial("AA5")+oModelAB8:GetValue("AB8_CODSER")))
	
	nValCli   := (oModelAB8:GetValue("AB8_QUANT") * oModelAB8:GetValue("AB8_VUNIT"))*(AA5->AA5_PRCCLI/100)
	nValFab   := (oModelAB8:GetValue("AB8_QUANT") * oModelAB8:GetValue("AB8_VUNIT"))*(AA5->AA5_PRCFAB/100)
	nValOs    :=  oModelAB8:GetValue("AB8_QUANT") * oModelAB8:GetValue("AB8_VUNIT")
	
	oMdlTRA:LoadValue('TRA_TOTCLI'  , oMdlTRA:GetValue('TRA_TOTCLI')   + nValCli)
	oMdlTRA:LoadValue('TRA_TOTFABRI', oMdlTRA:GetValue('TRA_TOTFABRI') + nValFab)
	oMdlTRA:LoadValue('TRA_TOTOS'   , oMdlTRA:GetValue('TRA_TOTOS')    + nValOs)	
EndIf
If lRet .and. (nOperation == MODEL_OPERATION_INSERT .Or.;
				nOperation == MODEL_OPERATION_UPDATE)
	
	cNumOs := oModelAB6:GetValue("AB6_NUMOS")	
	oModelAB8:LoadValue('AB8_NUMOS'  ,cNumOs)
	oModelAB8:LoadValue('AB8_ITEM'  , aColsAB7[oModelAB7:GetLine()][3])
	oModelAB8:LoadValue('AB8_CODCLI'  ,oModelAB6:GetValue("AB6_CODCLI"))

EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} SMOSLot
Executa o processo de altera็ใo do lote do item da Os
@author Bruno Akyo Kubagawa
@since 12/08/2011
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function SMOSLot(oView)
Local aArea      := GetArea()
Local oModel 	 := oView:GetModel()       

SmBrwLote(oModel:GetValue("AB8GRID","AB8_CODPRO"), /* LOCAL */,"","AB8")

RestArea( aArea )

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} SmOsGrv
Efetuado a grava็ใo da OS.
@author David Araujo de Moraes
@since 22/08/2012
@version 1.0
	/*/
//-------------------------------------------------------------------
Function SmOsGrv(oModel)
Local oModelAB7  := oModel:GetModel("AB7GRID")
Local oModelAB8  := oModel:GetModel("AB8GRID")
Local oModelAB6  := oModel:GetModel("AB6MASTER")
Local oModelTRA  := oModel:GetModel("TOTALGRID")
Local aArea      := GetArea()
Local lRet       := .T.
Local lServ      := .T.
Local lQuebra    := GetMv("MV_QUBRAOS",.F.) // Quando o parametro MV_QUBRAOS estiver com o conteudo .T., realizar a quebra da Ordem de Servi็o, 
											//com o objetivo de separar os subitens, o que for mercadoria e o que 
											//for servi็o, para que possa ser alterado a especie na nota da fatura.
Local nI         := 0
Local nX         := 0
Local nPos      := 0
Local nPos1     := 0
Local nValCli    := 0
Local nValFab    := 0
Local nValOs     := 0
Local nOperation := oModel:GetOperation()
Local dDtEntrega := CtoD("  /  /  ")
Local cNumOs     := oModelAB6:GetValue("AB6_NUMOS")
Local cCliente   := oModelAB6:GetValue("AB6_CODCLI")
Local cFab       := ""
Local cNumPV     := ""
Local cNumPVF    := ""
Local cNumPFOld  := ""
Local aDeletados := {}
Local aItem      := {}
Local oLog

DbSelectArea("SB1")
DbSetOrder(1)
DbSelectArea("AA5")                                                              
DbSetOrder(1)
   
If nOperation != MODEL_OPERATION_DELETE .And. nOperation != MODEL_OPERATION_VIEW
	For nI := 1 To oModelAB7:GetQtdLine()
		oModelAB7:GoLine( nI )
		cFab := oModelAB7:GetValue("AB7_CODFAB")

		For nX := 1 To oModelAB8:GetQtdLine()
			oModelAB8:GoLine( nX)
			If  oModelAB8:GetValue("AB8_ENTREG")  > dDtEntrega
		   		dDtEntrega  :=  oModelAB8:GetValue("AB8_ENTREG")
			EndIf
			If oModelAB8:IsDeleted(nX)
				If !Empty(cNumPV := oModelAB8:GetValue("AB8_NUMPV"))
					If (nPos := aScan(aDeletados,{|X| AllTrim(Upper(X[1])) == AllTrim(Upper(cNumPV)) })) == 0
						aAdd(aDeletados,{cNumPV,{oModelAB8:GetValue("AB8_NUMOS")+oModelAB8:GetValue("AB8_ITEM")+oModelAB8:GetValue("AB8_SUBITE")}})
					Else
						aAdd(aDeletados[nPos][2],oModelAB8:GetValue("AB8_NUMOS")+oModelAB8:GetValue("AB8_ITEM")+oModelAB8:GetValue("AB8_SUBITE"))
					EndIf
				EndIf
				If !Empty(cNumPVF := oModelAB8:GetValue("AB8_NUMPVF"))
					If (nPos := aScan(aDeletados,{|X| AllTrim(Upper(X[1])) == AllTrim(Upper(cNumPVF)) })) == 0
						aAdd(aDeletados,{cNumPVF,{oModelAB8:GetValue("AB8_NUMOS")+oModelAB8:GetValue("AB8_ITEM")+oModelAB8:GetValue("AB8_SUBITE")}})
					Else
						aAdd(aDeletados[nPos][2],oModelAB8:GetValue("AB8_NUMOS")+oModelAB8:GetValue("AB8_ITEM")+oModelAB8:GetValue("AB8_SUBITE"))
					EndIf
				EndIf

			Else

				If lQuebra
					//  Busca os decricao generica do produto
					SB1->(dbSeek(xFilial("SB1")+oModelAB8:GetValue("AB8_CODPRO")))
					// Verifica se o sutitem ้ mercadoria ou servi็o
					lServ := SB1->B1_TIPO $ "6|7"
				EndIf

				If !Empty(cNumPV := oModelAB8:GetValue("AB8_NUMPV"))
					If (nPos := aScan(aItem,{|X| AllTrim(Upper(X[1])) == AllTrim(Upper(cCliente))  })) == 0
						If !lQuebra .Or. lServ // Se for servico
							aAdd(aItem,{cCliente,cNumPV,""}) // Armazena o mesmo Or็amento que foi gerado para os servi็os
						Else
							aAdd(aItem,{cCliente,"",cNumPV}) // Armazena o mesmo Or็amento que foi gerado para as mercadorias
						EndIf
					ElseIf (aScan(aItem,{|X| (!Empty(X[2]) .And. AllTrim(Upper(X[2])) == AllTrim(Upper(cNumPV))) .Or. (!Empty(X[3]) .And. AllTrim(Upper(X[3])) == AllTrim(Upper(cNumPV)))})) == 0
						If !lQuebra .Or. lServ// Se for servico
							If Empty(aItem[nPos][2])
								aItem[nPos][2] := cNumPV // Armazena o mesmo Or็amento que foi gerado para os servi็os
							EndIf								
						Else
							If Empty(aItem[nPos][3])
								aItem[nPos][3] := cNumPV // Armazena o mesmo Or็amento que foi gerado para as mercadorias
							EndIf
						EndIf
					EndIf
				EndIf

				If !Empty(cNumPVF := AllTrim(oModelAB8:GetValue("AB8_NUMPVF")))
					If (nPos := aScan(aItem,{|X| AllTrim(Upper(X[1])) == AllTrim(Upper(cFab)) })) == 0
						If (nPos := aScan(aItem,{|X| (!Empty(X[2]) .And. AllTrim(Upper(X[2])) == AllTrim(Upper(cNumPVF))) .Or. (!Empty(X[3]) .And. AllTrim(Upper(X[3])) == AllTrim(Upper(cNumPVF)))})) == 0 .Or. AllTrim(Upper(aItem[nPos][1])) == AllTrim(Upper(cFab))  
							If !lQuebra .Or. lServ // Se for servico
								aAdd(aItem,{cFab,cNumPVF,""}) // Armazena o mesmo Or็amento que foi gerado para os servi็os
							Else
								aAdd(aItem,{cFab,"",cNumPVF}) // Armazena o mesmo Or็amento que foi gerado para as mercadorias
							EndIf
						Endif
					Else
						If !lQuebra .Or. lServ // Se for servico
							cNumPFOld := aItem[nPos][2]
						Else
							cNumPFOld := aItem[nPos][3]
						EndIf
						If !Empty(cNumPFOld) .And. !(cNumPFOld == cNumPVF)
							If (nPos1 := aScan(aDeletados,{|X| AllTrim(Upper(X[1])) == AllTrim(Upper(cNumPVF)) })) == 0
								aAdd(aDeletados,{cNumPVF,{oModelAB8:GetValue("AB8_NUMOS")+oModelAB8:GetValue("AB8_ITEM")+oModelAB8:GetValue("AB8_SUBITE")}})
							Else
								aAdd(aDeletados[nPos1][2],oModelAB8:GetValue("AB8_NUMOS")+oModelAB8:GetValue("AB8_ITEM")+oModelAB8:GetValue("AB8_SUBITE"))
							EndIf
							cNumPVF := cNumPFOld
						EndIf
							
						If (aScan(aItem,{|X| (!Empty(X[2]) .And. AllTrim(Upper(X[2])) == AllTrim(Upper(cNumPVF))) .Or. (!Empty(X[3]) .And. AllTrim(Upper(X[3])) == AllTrim(Upper(cNumPVF)))})) == 0
							If !lQuebra .Or. lServ // Se for servico
								If Empty(aItem[nPos][2])
									aItem[nPos][2] := cNumPVF // Armazena o mesmo Or็amento que foi gerado para os servi็os
								EndIf								
							Else
								If Empty(aItem[nPos][3])
									aItem[nPos][3] := cNumPVF // Armazena o mesmo Or็amento que foi gerado para as mercadorias
								EndIf
							EndIf							
						EndIf
					EndIf
				EndIf
	
				AA5->(dbSeek(xFilial("AA5")+oModelAB8:GetValue("AB8_CODSER")))
				nValCli   += (oModelAB8:GetValue("AB8_QUANT") * oModelAB8:GetValue("AB8_VUNIT"))*(AA5->AA5_PRCCLI/100)
				nValFab   += (oModelAB8:GetValue("AB8_QUANT") * oModelAB8:GetValue("AB8_VUNIT"))*(AA5->AA5_PRCFAB/100)
				nValOs    +=  oModelAB8:GetValue("AB8_QUANT") * oModelAB8:GetValue("AB8_VUNIT")
			EndIf
			oModel:LoadValue("AB8GRID", "AB8_CODCLI"  , oModel:GetValue("AB6MASTER", "AB6_CODCLI"))
		Next nX
		
		oModel:LoadValue("AB7GRID", "AB7_ENTREG"  , dDtEntrega)
		oModel:LoadValue("AB7GRID", "AB7_CODCLI"  , oModel:GetValue("AB6MASTER", "AB6_CODCLI"))
	Next nI
	
	oModel:LoadValue("AB6MASTER", "AB6_TOTCLI"	, nValCli)
	oModel:LoadValue("AB6MASTER", "AB6_TOTFAB"	, nValFab)
	oModel:LoadValue("AB6MASTER", "AB6_TOTOS"	, nValOs)
	
	If nOperation == MODEL_OPERATION_INSERT
		oModel:LoadValue("AB6MASTER", "AB6_HISTO"	, "")
		oModel:LoadValue("AB6MASTER", "AB6_STATUS"	, "A")
	EndIf
EndIf

lRet := FWFormCommit( oModel ) // Salva o Model

If lRet .And. lManutOS
	SmGrvApt()
EndIf

If (oModelAB6:GetValue("AB6_TOTCLI") > 0 .Or. oModelAB6:GetValue("AB6_TOTFAB") > 0) .And. !IsInCallStack("SM4M010") .And.  M->AB6_ORIGEM <> "SM4M010" 
	If nOperation != MODEL_OPERATION_DELETE
		GravaOrc(cNumOs,aDeletados,aItem,nOperation)
	Else
		DbSelectArea("SC5")
		oLog := Logger():New(STR0177) // "Or็amento" 
		SC5->(DbSetOrder(9)) // C5_FILIAL + C5_NUMOS
		SC5->(DbSeek(xFilial("SC5")+cNumOs))
		While SC5->(!Eof()) .And. SC5->(C5_FILIAL+C5_NUMOS) == xFilial("SC5") + cNumOS
			GrvOrc({{"C5_FILIAL" , xFilial("SC5")},{"C5_NUM" , SC5->C5_NUM}},{},{},.T.,oLog)
			SC5->(DbSkip())
		EndDo
		oLog:Show()
		oLog:Finalize()
	EndIf
EndIf

RestArea( aArea )

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} SmOsPV
Gera pedido de venda da OS. 
@author Rafael Almeida
@since 05/10/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function SmOsPV()
Local oAB6       := TableHash():New("AB6")
Local aPergs
Local aOS
Local cOsDe      := ""
Local cOsAte     := ""
Local nRecAB6    := AB6->(Recno())
Local nIndAB6    := AB6->(IndexOrd())

aPergs      := {;
						{ "NUMOS" ,.F., .T., "AB6",,, oAB6:Get("NUMOS") },	; //De At้ obrigat๓rio com consulta padrใo em cAlias
						"EMISSA"	; //De At้ obrigat๓rio com consulta padrใo em cAlias
						}

aOS  		:= oAB6:DoFilter(aPergs, GetCols(),, 1 ;
						, cFilAnt+"SMOSGERAPVMULTI" ;
						, STR0187,,.F.,.F.) // "Gera็ใo de Pedido de Venda"

If Len(aOS) > 0 
	cOsDe := MV_PAR01
	cOsAte := MV_PAR02
	Processa({|| GeraPV(oAB6,aOS) }, STR0199+AllTrim(cOsDe)+STR0200+AllTrim(cOsAte)+"' ...") // "Efetuando gera็ใo de Pedido de Venda da Ordem de Servi็o de '" ### "' at้ '"
EndIf

AB6->(DbSetOrder(nIndAB6))
AB6->(DbGoto(nRecAB6))

Return Nil

/*/
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณSmOsVld    ณ Autor ณ Rafael Almeida       ณ Data ณ19.08.2009ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Valida็๕es diversas na OS de acordo com parametro.         ณฑฑ
ฑฑณ                                                                       ณฑฑ
ฑฑณParametrosณ   ExpC1 = STATUS - Valida็๕es do campo AB6_STATUS          บฑฑ
ฑฑณ                                                                       ณฑฑ
ฑฑณ                                                                       ณฑฑ
ฑฑณ                                                                       ณฑฑ
ฑฑณ                                                                       ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณSMOS                                                        ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function SmOsVld(cParametro)
/***************************
*
*
***/             
//Default cParametro := ""

Do Case
	Case Upper(AllTrim(cParametro)) == "STATUS" .And. M->AB6_ORIGEM <> "SM4M010" .And. M->AB6_STATUS $ "P" 
		HELP(2,"ERRSTOS",STR0080,STR0081)  //"O Status da OS nใo pode ser modificado manualmente para P"###"Para gerar pedido de venda utilize  a rotina de Gerar PV"
		Return .F.
	OtherWise
		Return .T.
EndCase

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSmIncOS   บAutor  ณRafael Almeida    บ Data ณ  24/07/09     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ                       
ฑฑบDesc.     ณ Fun็ใo para incluir uma OS a partir de outra rotina.       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณParametrosณ	ExpC1 = C๓digo do cliente.                                บฑฑ
ฑฑณ				ExpC2 = N๚mero da OS.                                     บฑฑ
ฑฑณ				ExpA3 = Itens para OS.                                    บฑฑ
ฑฑณ				ExpA4 = SubItens para OS.                                 บฑฑ
ฑฑณ				ExpA5 = Cabe็alho para OS.                                บฑฑ
ฑฑณ                                                                       ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SMOS                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function SmIncOs(cCliente, cNumOS, aItens, aSubItens, aCab, cCodServ)
Local aAreaOld   := GetArea()
Local nXi        := 0
Local nPercFab   := 0

Default cCliente  := ""
Default cNumOs	  := ""
Default aItens	  := {}
Default aSubItens := {}
Default aCab      := {}
Default cCodServ	  := ""

If Empty(cCliente) .Or. Empty(aItens) .Or. (FunName() == "SM4M010" .And. Empty(cCodServ))
	HELP(2,"ERRINCOS",STR0082,"")  //"Erro ao incluir O.S."
	Return .F.                                
EndIf                
         
cNumOS:= Iif(Empty(cNumOS),GetSx8Num("AB6","AB6_NUMOS"),cNumOs)

DbSelectArea("AA5")
AA5->(DbSetOrder(1)) //AA5_FILIAL+AA5_CODSER
AA5->(DbSeek(xFilial("AA5")+cCodServ))
nPercFab := AA5->AA5_PRCFAB/100

dbSelectArea("AB6")      
dbSeek(xFilial("AB6")+cNumOs)   
If AB6->(Eof())
	RecLock("AB6",.T.)
	AB6->AB6_FILIAL := xFilial("AB6")  
	AB6->AB6_NUMOS	:= cNumOs
	AB6->AB6_CODCLI	:= cCliente
	AB6->AB6_EMISSA	:= dDataBase()
	AB6->AB6_STATUS	:= "A"
	AB6->AB6_HORA	:= Time()
	AB6->AB6_ORIGEM	:= FunName()
	AB6->AB6_ATEND	:= cUsuario() 
	If Type("nTotalCli") <> "U"
		AB6->AB6_TOTCLI := nTotalCli
		AB6->AB6_TOTFAB := nTotalFab
		AB6->AB6_TOTOS 	:= nTotalOS
	EndIf
	
	If Len(aCab) > 0
		AB6->AB6_TABELA	:= aCab[1] //Tabela de Pre็o
		AB6->AB6_CONPAG	:= aCab[2] //Condi็ใo de Pagamento
		AB6->AB6_CODCAT	:= aCab[3] //Categoria financeira
		AB6->AB6_TOTCLI := aCab[4] //Total do Cliente 
		AB6->AB6_TOTOS 	:= aCab[5] //Total da Ordem de Servi็o
	EndIf
	
	AB6->(MsUnLock())                  
Else
	Return .F.
EndIf
              
For nXi := 1 to Len(aItens)      
	dbSelectArea("AB7")
	RecLock("AB7",.T.)   
	AB7->AB7_FILIAL := xFilial("AB7")  
	AB7->AB7_NUMOS	:= cNumOS
	AB7->AB7_ITEM	:= StrZero(nXi,2)    
	AB7->AB7_TIPO   := "1"   
	AB7->AB7_EMISSA	:= dDataBase
	AB7->AB7_CODPRO	:= aItens[nXi][1]
	AB7->AB7_DESPRO	:= aItens[nXi][2]
	If nPercFab > 0
		AB7->AB7_CODFAB	:= cCliente
	EndIf
	AB7->(MsUnLock())
Next

If IsInCallStack("SM4M010")
	For nXi := 1 to Len(aSubItens)      
		dbSelectArea("AB8")
		RecLock("AB8",.T.)   
		AB8->AB8_FILIAL := xFilial("AB8")  
		AB8->AB8_NUMOS	:= cNumOS
		AB8->AB8_SUBITE	:= StrZero(nXi,2)    
		AB8->AB8_ITEM	:= StrZero(nXi,2)    
		AB8->AB8_TIPO   := "1"   
		AB8->AB8_CODPRO	:= aSubItens[nXi][1]
		AB8->AB8_DESPRO	:= aSubItens[nXi][2]
		AB8->AB8_CODSER := cCodServ
		AB8->AB8_QUANT	:= aSubItens[nXi][3]
		AB8->AB8_VUNIT	:= aSubItens[nXi][4]
		AB8->AB8_TOTAL 	:= aSubItens[nXi][5]
		AB8->AB8_NUMPV 	:= aSubItens[nXi][6]
		AB8->AB8_ENTREG	:= aSubItens[nXi][7]
		AB8->AB8_LOCAL 	:= aSubItens[nXi][8]
		AB8->AB8_LOTE  	:= aSubItens[nXi][9]
		AB8->AB8_DFABRI	:= aSubItens[nXi][10]
		AB8->AB8_DVALID	:= aSubItens[nXi][11]
		AB8->(MsUnLock())
	Next
EndIf

Iif( __lSx8,ConfirmSx8(),RollBackSx8())
RestArea(aAreaOld)

Return .T. 

//-------------------------------------------------------------------
/*/{Protheus.doc} SmAtuTotOS
Atualiza os totais da OS.  
@author David Moraes
@since 05/10/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function SmAtuTotOS(lDel)
Local oModel     := FWModelActive()
Local oMdlTRA    := oModel:GetModel("TOTALGRID")
Local oMdlAB6    := oModel:GetModel("AB6MASTER")
Local oMdlAB7    := oModel:GetModel("AB7GRID")
Local oMdlAB8    := oModel:GetModel("AB8GRID")
Local aColsAB7   := oMdlAB7:aCols
Local aHeaderAB7 := oMdlAB7:aHeader
Local aColsAB8   := oMdlAB8:aCols
Local aHeaderAB8 := oMdlAB8:aHeader
Local nXi        := 1
Local nXj        := 1
Local nValCli    := 0
Local nValFab    := 0
Local nValOs     := 0
Local nPosQtd    := aScan(aHeaderAB8,{|x|Alltrim(x[2])=="AB8_QUANT"})  
Local nPosVlrUnt := aScan(aHeaderAB8,{|x|Alltrim(x[2])=="AB8_VUNIT"})
Local nPosServic := aScan(aHeaderAB8,{|x|Alltrim(x[2])=="AB8_CODSER"})
Local nLinhaItem := oMdlAB7:nLine
Local nLinhaSub  := oMdlAB8:nLine
Local nPosItem   := aScan(aHeaderAB7,{|n|n[2]=="AB7_ITEM"})
Local cItem      := aColsAB7[nLinhaItem][nPosItem]

Default lDel := .F.

DbSelectArea("AA5")                                                              
DbSetOrder(1)           

nLinSubIt := nLinhaSub
nLinItem  := nLinhaItem

For nXj := 1 To oMdlAB7:GetQtdLine()

	oMdlAB7:GoLine( nXj )

	aColsAB8   := oMdlAB8:aCols

	For nXi := 1 To oMdlAB8:GetQtdLine()

		oMdlAB8:GoLine( nXi )
	
		If !oMdlAB8:IsDeleted()  //If !(aColsAB8:aCols[nXi][Len(aHeader)+1])
			If nLinhaSub == nXi .And. !lDel
				AA5->(dbSeek(xFilial("AA5")+M->AB8_CODSER))
				nValCli   += Round((Round(oMdlAB8:GetValue("AB8_QUANT"),4) * oMdlAB8:GetValue("AB8_VUNIT"))*(AA5->AA5_PRCCLI/100),2)
				nValFab   += Round((Round(oMdlAB8:GetValue("AB8_QUANT"),4) * oMdlAB8:GetValue("AB8_VUNIT"))*(AA5->AA5_PRCFAB/100),2)
				nValOs    += Round(Round(oMdlAB8:GetValue("AB8_QUANT"),4)  * oMdlAB8:GetValue("AB8_VUNIT"),2)
			Else                                           
				AA5->(dbSeek(xFilial("AA5")+aColsAB8[nXi][nPosServic]))
				nValCli   += Round((Round(aColsAB8[nXi][nPosQtd],4) * aColsAB8[nXi][nPosVlrUnt])*(AA5->AA5_PRCCLI/100),2)
				nValFab   += Round((Round(aColsAB8[nXi][nPosQtd],4) * aColsAB8[nXi][nPosVlrUnt])*(AA5->AA5_PRCFAB/100),2)
				nValOs    += Round(Round(aColsAB8[nXi][nPosQtd],4)  * aColsAB8[nXi][nPosVlrUnt],2)
			EndIf
			
		EndIf
	Next nXi
Next

//Restaura para linha posicionada
oMdlAB7:GoLine( nLinItem  )
oMdlAB8:GoLine( nLinSubIt )

nTotalCli := nValCli
nTotalFab := nValFab
nTotalOS  := nValOS
 
oMdlTRA:LoadValue( 'TRA_TOTCLI'  ,nTotalCli)
oMdlTRA:LoadValue( 'TRA_TOTFABRI',nTotalFab)
oMdlTRA:LoadValue( 'TRA_TOTOS'   ,nTotalOS)

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} FValSubIte
Valida o GetDados dos Subitens da O.S.  
@author David Moraes
@since 05/10/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function FValSubIte()
Local oModel     := FWModelActive()
Local oMdlAB8    := oModel:GetModel("AB8GRID")
Local aCols      := oMdlAB8:aCols
Local aHeader    := oMdlAB8:aHeader
Local nLinha     := oMdlAB8:nLine

Return (EstNegGetD("AB8",nLinha,aHeader,aCols,.T.))

//-------------------------------------------------------------------
/*/{Protheus.doc} SmOsApt
Chama a tela da OS para inclusใo de Apontamento.       
@author David Moraes
@since 05/10/2012
@version 1.0
/*/
//-------------------------------------------------------------------     
Function SmOsApt()
Local aAreaOld   := GetArea()
Local oModel     := FWLoadModel("SMOS")
Local cNumOs     := AB6->AB6_NUMOS

DbSelectArea("AB6")
DbSetOrder(1)
DbSeek(xFilial("AB6")+cNumOs)

oModel:SetOperation(MODEL_OPERATION_UPDATE)//Atualizar
oModel:Activate()
FWExecView(STR0008, "SMOS",MODEL_OPERATION_UPDATE, , , , , , , , , oModel)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} SmOsVAct
@author David Moraes
@since 05/10/2012
@version 1.0
/*/
//------------------------------------------------------------------- 
Function SmOsVAct(oModel,oView)
Local nOperation := oModel:GetOperation()
Local lRet       := .T.

If 	nOperation == MODEL_OPERATION_UPDATE
	
	If AllTrim(AB6->AB6_ORIGEM) == "SM4M010"
		oModel:GetModel( "AB7GRID" ):SetNoInsertLine(.T.) //Bloqueia a inser็ใo de linha
		oModel:GetModel( "AB7GRID" ):SetNoDeleteLine(.T.) //Bloqueia a inser็ใo de linha
		oModel:GetModel( "AB8GRID" ):SetNoInsertLine(.T.) //Bloqueia a exclusใo de linha
		oModel:GetModel( "AB8GRID" ):SetNoDeleteLine(.T.) //Bloqueia a exclusใo de linha
	EndIf

	If AB6->AB6_STATUS == "P"
		HELP(2,"ERRALTOS",STR0083,STR0084)  //"Nใo ้ permitido alterar O.S. com pedido de venda gerado"###"Verifique o status da O.S."
		Return Nil
	EndIf
EndIf

If nOperation == MODEL_OPERATION_DELETE	
	If AllTrim(AB6->AB6_ORIGEM) == "SM4M010"
		HELP(2,"ERRAPTOS",STR0085,STR0049) //"Nใo ้ possivel excluir ordem de servi็o gerada pelo pedido de venda."###"Verifique se ้ possํvel excluir a O.S. pelo pedido de venda."
		Return Nil
	EndIf
	
	If ExistPed(AB6->AB6_NUMOS) 
    	HELP(2,"ERRALTOS",STR0146,STR0084)  //Nใo ้ permitido excluir O.S. com pedido de venda gerado
    	Return Nil
    EndIf

	If AllTrim(AB6->AB6_ORIGEM) == "SM2M040" 
		HELP(2,"OSNFE",STR0086,STR0087)  //"O.S. gerada a partir de um documento de entrada."###"Para excluir estแ O.S. ้ necessแrio excluir o documento de entrada."
		Return Nil		
	EndIf
EndIf

Do Case
	Case nOperation == MODEL_OPERATION_INSERT .And. !lIncOs
		HELP(2,"ERRINCOS",STR0088,"")  //"Usuแrio sem permissใo para incluir Ordem de Servi็o"
		Return Nil
	Case nOperation == MODEL_OPERATION_UPDATE .And. !lAltOs
		HELP(2,"ERRALTOS",STR0089,"")  //"Usuแrio sem permissใo para alterar Ordem de Servi็o"
		Return Nil
	Case nOperation == MODEL_OPERATION_DELETE .And. !lExcOs
		HELP(2,"ERREXCOS",STR0090,"")  //"Usuแrio sem permissใo para excluir Ordem de Servi็o"
		Return Nil
	Case nOperation == MODEL_OPERATION_UPDATE .And. IsInCallStack("SmOsApt")  .And. !lIncApt
		HELP(2,"ERRAPTOS",STR0091,"")  //"Usuแrio sem permissใo para fazer apontamentos na Ordem de Servi็o"
		Return Nil
EndCase

If 	nOperation == MODEL_OPERATION_UPDATE
	If AB6->AB6_STATUS == "P"
		HELP(2,"ERRALTOS",STR0083,STR0084)  //"Nใo ้ permitido alterar O.S. com pedido de venda gerado"###"Verifique o status da O.S."
		Return Nil
	EndIf
EndIf

If AllTrim(AB6->AB6_ORIGEM) == "SM4M010" .And. nOperation == MODEL_OPERATION_DELETE
	HELP(2,"ERRAPTOS",STR0085,STR0049) //"Nใo ้ possivel excluir ordem de servi็o gerada pelo pedido de venda."###"Verifique se ้ possํvel excluir a O.S. pelo pedido de venda."
	Return Nil
EndIf

//Guarda resultados dos IFs abaixo para saber se estแ dando manuten็ใo em apontamentos
If 	(lManutOS := (nOperation == MODEL_OPERATION_UPDATE))
	If (lManutOS := IsInCallStack("SmOsApt"))
		If AB6->AB6_STATUS $ "F|P"
			HELP(2,"ERRAPTOS",STR0092,STR0084)  //"Nใo ้ permitido fazer apontamentos para O.S. finalizadas ou com pedido gerado!"###"Verifique o status da O.S."
			Return Nil
		EndIf
		oView:AddUserButton(STR0075, "RECALC_MDI",	{ |oView| SmApontaOs() },,116, {MODEL_OPERATION_INSERT,MODEL_OPERATION_UPDATE} )//Apontamento
	EndIf
EndIf
aAptOs := {}
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFAtuSb2OS  บAutor  ณRafael Almeida   บ Data ณ  28/08/09     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ                       
ฑฑบDesc.     ณAtualiza o saldo empenhado para O.S.                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SMOS                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function FAtuSb2OS(cProduto,cLocal,cLote,dDtValid,nQuant,cServico,cTipo,dFabrica)			 	 	
/***********************************************************************
*
*
***/                     
Local	aAreaOld	:= GetArea()

Default	cProduto	:= ""
Default	cLocal		:= ""
Default	cLote		:= ""
Default	cServico	:= ""      
Default nQuant		:= 0    
Default dFabrica	:= StoD("")

If Empty(cServico) .Or. Empty(cProduto) .Or. Empty(cLocal) //.Or. nQuant == 0
	Return Nil	
EndIf
				
dbSelectArea("AA5")
dbSetOrder(1)
dbSeek(xFilial("AA5")+cServico)
If AA5->(!Eof())
	dbSelectArea("SF4")
	dbSetOrder(1)
	dbSeek(xFilial("SF4")+AA5->AA5_TES)
	If SF4->F4_ESTOQUE == "1" .And. SMSeekSB2(cProduto,cLocal,"",cLote,dDtValid,dFabrica)
		RecLock("SB2",.F.)
		If cTipo == "+"
			SB2->B2_SALOS += nQuant
		Else                                   
			SB2->B2_SALOS -= nQuant
		EndIf
		
		SmIntegEst()//Envia Saldo em Estoque dos produtos para PDV
		
		MsUnlock()      
	EndIf

EndIf

RestArea(aAreaOld)
Return Nil
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSmExcPDVOS บAutor  ณRafael Almeida    บ Data ณ  24/07/09    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ                       
ฑฑบDesc.     ณ Exclui pedido de venda.                                    บฑฑ
ฑฑณ                                                                       ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SMOS                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/                                                                     
Function SmExcPDVOS()     
Local oAB6       := TableHash():New("AB6")
Local aPergs
Local aOS
Local cOsDe      := ""
Local cOsAte     := ""
Local nRecAB6    := AB6->(Recno())
Local nIndAB6    := AB6->(IndexOrd())

aPergs      := {;
						{ "NUMOS" ,.F., .T., "AB6",,, oAB6:Get("NUMOS") },	; //De At้ obrigat๓rio com consulta padrใo em cAlias
						"EMISSA"	; //De At้ obrigat๓rio com consulta padrใo em cAlias
						}

aOS  		:= oAB6:DoFilter(aPergs, GetCols(),, 1 ;
						, cFilAnt+"SMOSEXCPVMULTI" ;
						, STR0201,,.F.,.F.) // "Exclusใo de Pedido de Venda"

If Len(aOS) > 0 
	cOsDe := MV_PAR01
	cOsAte := MV_PAR02
	Processa({|| ExclPV(oAB6,aOS) },STR0202+AllTrim(cOsDe)+STR0200+AllTrim(cOsAte)+"' ...") // "Efetuando exclusใo de Pedido de Venda das Ordem de Servi็o de '" ### "' at้ '"
EndIf

AB6->(DbSetOrder(nIndAB6))
AB6->(DbGoto(nRecAB6))

Return Nil
               
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFVldExcPdv บAutor  ณRafael Almeida    บ Data ณ  24/07/09    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ                       
ฑฑบDesc.     ณ Valida exclusใo pedido de venda.                           บฑฑ
ฑฑณ                                                                       ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SMOS                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/                               
Static Function FVldExcPdv(oLogger)
/*************************************************************************************************
*Qualquer modifica็ใo nesta fun็ใo deve ser feita no fonte SM4M010() - Rafael Almeida - 30/08/2009
*
***/      
Local cNomeDoc  := FieldDic("D2_REMITO",SD_FTITLE,"SD2")    
Local lLogger   := Valtype(oLogger) == "O"
Local cMsg      := ""
 
Do	Case
	Case SC5->C5_STATUS == "3"
		If lLogger
			cMsg += STR0205 + AllTrim(SC5->C5_NUM) + "' - " + STR0061 + CRLF + ; // "Problema: Pedido '"
					STR0169 + STR0062 // "Solu็ใo: " 
		Else
			HELP(2,"JAFATURA",STR0061,STR0062)//"Este pedido ja foi faturado e nao podera ser alterado ou excluido."
			Return .F.
		EndIf
	Case SC5->C5_STATUS == "2" 
		If lLogger
			cMsg += STR0205 + AllTrim(SC5->C5_NUM) + "' - " + STR0063 + CRLF + ; // "Problema: Pedido '"
					STR0169 + STR0064 // "Solu็ใo: "  
		Else
			HELP(2,"PVENCERRADO",STR0063,STR0064)//"Este pedido foi encerrado menualmente e nao podera ser alterado ou excluido." 
			Return .F.
		EndIf
	Case SC5->C5_STATUS == "4" .And. cPaisLoc != "BRA"
		If lLogger
			cMsg += STR0205 + AllTrim(SC5->C5_NUM) + "' - " + STR0065 + CRLF + ; // "Problema: Pedido '"
					STR0169 + STR0066+cNomeDoc+STR0067 //"Solu็ใo: "  
		Else
		    HELP(2,"PVCLASSIF",STR0065,STR0066+cNomeDoc+STR0067)//"Este pedido ja foi classificado e nao podera ser alterado ou excluido." 
			Return .F.
		EndIf
	Case SC5->C5_STATUS == "4" .And. cPaisLoc == "BRA"
		If lLogger
			cMsg += STR0205 + AllTrim(SC5->C5_NUM) + "' - " + STR0068 + CRLF + ; // "Problema: Pedido '"
					STR0169 + STR0069 // "Solu็ใo: " 
		Else
		    HELP(2,"PVCLASSIF",STR0068,STR0069)//"Pedido bloqueado e nใo poderแ ser alterado ou excluํdo."
			Return .F.
		EndIf
	Case !Empty(SC5->C5_DTEXP)
		If lLogger
			cMsg += STR0205 + AllTrim(SC5->C5_NUM) + "' - " + STR0070 + CRLF + ; // "Problema: Pedido '"
					STR0169 + STR0071 // "Solu็ใo: " 
		Else
		    HELP(2,"Sintegra",STR0070,STR0071)//"Este pedido ja foi exportado para Sintegra e nao podera ser alterado ou excluido."
			Return .F.
		EndIf
	Case SC5->C5_STATUS == "6" //Incluํdo por Daniel Matos em 24/06/08
		If lLogger
			cMsg += STR0205 + AllTrim(SC5->C5_NUM) + "' - " + STR0072 + CRLF + ; // "Problema: Pedido '"
					STR0169 + STR0073 // "Solu็ใo: " 
		Else
		    HELP(2,"PARCFATURADO",STR0072,STR0073)//"Este pedido ja foi parcialmente faturado e nao podera ser alterado ou excluido." 
			Return .F.
		EndIf
	OtherWise
		Return .T.
EndCase

If !Empty(cMsg) .And. lLogger
	lRet := .F.
	oLogger:Put(STR0192,cMsg)// "Processamento"
EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSmApontaOs บAutor  ณRafael Almeida    บ Data ณ  02/12/09    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ                       
ฑฑบDesc.     ณApontamento de horas da O.S.                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ First                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function SmApontaOs()
Local aAreaOld   := GetArea()
Local oModel     := FWModelActive()
Local oView      := FWViewActive()
Local oMdlAB7    := oModel:GetModel("AB7GRID")
Local oMdlAB8    := oModel:GetModel("AB8GRID")
Local aCols1     := oMdlAB7:aCols//Item
Local aHeader1   := oMdlAB7:aHeader
Local aCols2     := oMdlAB8:aCols//Sub-Item
Local aHeader2   := oMdlAB8:aHeader
Local nAt        := oMdlAB8:nLine

Local oDlgOs                             
Local oFont      := TFont():New('Arial',-14,-14 ,,,,,,,)   
Local cNumOs     := M->AB6_NUMOS
Local cProduto   := ""
Local cServico   := ""
Local cItem      := ""
Local cSubIte    := ""
Local nColPrd    := 0
Local nColSrv    := 0
Local nColIte    := 0
Local nColSubIte := 0
Local nLinPrd    := 0
Local nLinSrv    := 0
Local lOk        := .F.
Local nPosIdApt  := 0
Local nX         := 0
Local nHr        := 0
Local nLinItem   := oMdlAB8:GetLine()

Private aSize      := MsAdvSize()                                              
Private aObjects   := {}
Private aInfo      := {}
Private aPosObj    := {}
Private aNotUseApt := {"AB9_NUMOS","AB9_CODPRO"}
Private lVldDelApt := .F.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCarrega as variแveis com dados do item e subitem     ณ
//ณpara o apontamento.                                   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
nColPrd	:= aScan(aHeader1	,{|n|n[2]=="AB7_CODPRO"	})
nColSrv	:= aScan(aHeader2	,{|n|n[2]=="AB8_CODPRO"	})   
nColIte	:= aScan(aHeader1	,{|n|n[2]=="AB7_ITEM"	})
nColSubIte	:= aScan(aHeader2	,{|n|n[2]=="AB8_SUBITE"	})   

nLinPrd	:= oMdlAB7:nLine
nLinSrv	:= oMdlAB8:nLine

cProduto	:= AllTrim(aCols1[nLinPrd][nColPrd])
cServico	:= AllTrim(aCols2[nLinSrv][nColSrv])   
cItem		:= AllTrim(aCols1[nLinPrd][nColIte])
cSubIte	:= AllTrim(aCols2[nLinSrv][nColSubIte])   

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Nใo permite apontamentos para O.S. sem subitens     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู      
If Empty(cServico)   
	HELP(2,"ERRAPT",STR0057+Chr(13)+Chr(10)+STR0058)//"Nใo ้ possํvel fazer apontamentos para "#"O.S. que nใo possuam subitens!","Inclua um subitem!" 	
	Return Nil
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ S๓ permite apontamentos para O.S. com subitens que  ณ
//ณ sejam cadastrados como servi็o.                      ณ
//ณ B1_TIPO igual a 6 ou 7.                              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู      
dbSelectArea("SB1")
dbSetOrder(1)
dbSeek(xFilial("SB1")+cServico) 
cServico += " - "+SB1->B1_DESCRI
If !(SB1->B1_TIPO $ "6|7")
	HELP(2,"ERRAPT",STR0059,STR0060)//"O Subitem selecionado nใo ้ um servi็o!"#"Selecione um subitem que seja servi็o!" 	
	Return Nil
EndIf

dbSelectArea("SB1")
dbSeek(xFilial("SB1")+cProduto)
cProduto += " - "+SB1->B1_DESCRI

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Defini็ใo do posicionamento dos objetos na tela.     ณ                                  
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aSize := MsAdvSize(,.F.,460)
aObjects := {}
AAdd( aObjects, { 10 , 20 ,.T. ,.F. } )
AAdd( aObjects, { 10 , 20 ,.T. ,.F. } )
AAdd( aObjects, { 90 , 93 ,.T. ,.T. } )

aInfo	:= { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
aPosObj	:= MsObjSize( aInfo, aObjects ) 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Montagem da tela de apontamentos.                    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู      
Define MsDialog oDlgOs Title STR0053 From aSize[7],0 to aSize[6],aSize[5] Pixel//"Apontamentos da O.S."

	@ aPosObj[1][1], aPosObj[1][2] 		Say STR0054	Of oDlgOS Pixel//"O.S.:"  	
	@ aPosObj[1][1], aPosObj[1][2]+020	Say cNumOS		Of oDlgOS Pixel Color CLR_HBLUE Font oFont
 	@ aPosObj[1][1], aPosObj[1][2]+057	Say STR0055	Of oDlgOS Pixel//"Produto:"  	
 	@ aPosObj[1][1], aPosObj[1][2]+097	Say cProduto	Of oDlgOS Pixel Color CLR_HBLUE Font oFont
   	@ aPosObj[2][1], aPosObj[1][2]		Say STR0056	Of oDlgOS Pixel//"Servi็o:"  	                         
  	@ aPosObj[2][1], aPosObj[1][2]+040	Say cServico	Of oDlgOS Pixel Color CLR_HBLUE Font oFont
   	
	oGetApt := MsGetDados():New(aPosObj[3][1],aPosObj[3][2],aPosObj[3,3],aPosObj[3,4],"AB9",4,,aNotUseApt,"SmAptOk()","SmAptOk()","+AB9_SEQ",,,,,,,"SmDelAptOk()",oDlgOs)	         

	aCabApt	:= aClone(oGetApt:aHeader)

	SmLoadApt(oGetApt:aHeader,@oGetApt:aCols,cNumOs,cItem,cSubIte)

	oGetApt:Refresh()
	
Activate MsDialog oDlgOs On Init (EnchoiceBar(oDlgOs,{||lOk := .T.,oDlgOs:End() },{||lOk := .F.,oDlgOs:End()},,),,oGetApt:oBrowse:Align := CONTROL_ALIGN_BOTTOM )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Salva o array com os apontamentos para a grava็ใo.   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู 
If lOk
	If !Empty(aAptOS)
		cIdApt		:= AllTrim(cNumOS)+"."+AllTrim(cItem)+"."+AllTrim(cSubIte)  
		nPosIdApt	:= aScan(aAptOs,{|n|AllTrim(n[1]) == AllTrim(cIdApt)})
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Verifica se jแ existe no array para nใo duplicar.    ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู 
		If	nPosIdApt > 0
			For nX := 1 To Len(oGetApt:aCols)
				If !oGetApt:aCols[nX][Len(oGetApt:aCols[nX])]
					nHr += HoraToInt2(oGetApt:aCols[nX][9])
				EndIf
			Next nX
			oMdlAB8:LoadValue( 'AB8_HORAPT'	,IntToHora2(nHr,4))
			
			If ValType(oView) == "O"
				oView:Refresh()
			EndIf
			aAptOs[nPosIdApt][2] := aClone(oGetApt:aCols)
		Else
			AAdd(aAptOs,{cIdApt,aClone(oGetApt:aCols)})
		EndIf
	Else
		cIdApt	:= AllTrim(cNumOS)+"."+AllTrim(cItem)+"."+AllTrim(cSubIte)  
		AAdd(aAptOs,{cIdApt,aClone(oGetApt:aCols)})
	EndIf
EndIf

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSmLoadApt บAutor  ณRafael Almeida    บ Data ณ  09/12/09     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ                       
ฑฑบDesc.     ณCarrega o aCols com os apontamentos jแ existentes.          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ First                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function SmLoadApt(aHeader,aCols,cNumOS,cItem,cSubIte)

Local aAreaOld   := GetArea()
Local nXi 		   := 0
Local nXj        := 0
Local lPriLinha  := .F.
Default	aHeader	:= {}
Default	aCols	:= {}

cIdApt		:= AllTrim(cNumOS)+"."+AllTrim(cItem)+"."+AllTrim(cSubIte)  

If Empty(aAptOs) 
	dbSelectArea("AB9")
	dbSetOrder(1)
	dbSeek(xFilial("AB9")+cNumOs+cItem+cSubIte)
	If (lPriLinha := AB9->(Eof()))                      
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Inicializa o aCols                                   ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู 
		oGetApt:AddLine()
		AAdd(aAptOs,{cIdApt,aClone(oGetApt:aCols)})
	EndIf
	While AB9->(!Eof()) .And. AB9->AB9_NUMOS == cNumOs .And.  AB9->AB9_ITEM == cItem .And. AB9->AB9_SUBITE == cSubIte
		Aadd(aCols,Array(Len(aHeader)+1))
		For nXi := 1 To Len(aHeader)  
			aCols[Len(aCols)][nXi] := &("AB9->"+aHeader[nXi][2])
		Next                          
		aCols[Len(aCols),Len(aHeader)+1] := .F.
		AB9->(dbSkip())
	EndDo
	If !lPriLinha //Para nใo causar problemas nas valida็๕es posteriores de apontamentos, Eles s๓ sใo incluํdos, neste momento, na aAptOs
					//Se nใo for uma linha em branco, adicionada somente para que o usuแrio possa incluir o primeiro registro
		AAdd(aAptOs,{cIdApt,aClone(oGetApt:aCols)})
	EndIf
Else
	nPosIdApt	:= aScan(aAptOs,{|n|n[1] == cIdApt})
	
	If nPosIdApt == 0
		dbSelectArea("AB9")
		dbSetOrder(1)
		dbSeek(xFilial("AB9")+cNumOs+cItem+cSubIte)
		If AB9->(Eof())                      
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ Inicializa o aCols                                   ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู 
			oGetApt:AddLine()
		EndIf
		While AB9->(!Eof()) .And. AB9->AB9_NUMOS == cNumOs .And.  AB9->AB9_ITEM == cItem .And. AB9->AB9_SUBITE == cSubIte
			Aadd(aCols,Array(Len(aHeader)+1))
			For nXi := 1 To Len(aHeader)  
				aCols[Len(aCols)][nXi] := &("AB9->"+aHeader[nXi][2])
			Next                          
			aCols[Len(aCols),Len(aHeader)+1] := .F.
			AB9->(dbSkip())
		EndDo
		AAdd(aAptOs,{cIdApt,aClone(oGetApt:aCols)}) 
	Else	
		aCols 		:= aClone(aAptOs[nPosIdApt][2])
	EndIf
EndIf

RestArea(aAreaOld)

Return NIl

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSmAptOk บAutor  ณRafael Almeida    บ Data ณ  09/12/09       บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ                       
ฑฑบDesc.     ณExecuta a valida็ใo dos apontamentos.                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ First                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function SmAptOk() 

Local nXi 			:= 1
Local nPosCodAte	:= aScan(oGetApt:aHeader,{|n|n[2]=="AB9_ATEND"	})
Local nPosDatIni	:= aScan(oGetApt:aHeader,{|n|n[2]=="AB9_DTINI"	})
Local nPosDatFim	:= aScan(oGetApt:aHeader,{|n|n[2]=="AB9_DTFIM"	})
Local nPosHorIni	:= aScan(oGetApt:aHeader,{|n|n[2]=="AB9_HRINI"	})
Local nPosHorFim	:= aScan(oGetApt:aHeader,{|n|n[2]=="AB9_HRFIM"	})
Local nPosStatus	:= aScan(oGetApt:aHeader,{|n|n[2]=="AB9_TIPO"	})
Local nPosCodTec	:= aScan(oGetApt:aHeader,{|n|n[2]=="AB9_CODTEC"	})

Local nLinha		:= oGetApt:nAT                  
         
Local dDataIni		:= oGetApt:aCols[nLinha][nPosDatIni]
Local dDataFim		:= oGetApt:aCols[nLinha][nPosDatFim]
Local cHoraIni	 	:= oGetApt:aCols[nLinha][nPosHorIni]
Local cHoraFim	 	:= oGetApt:aCols[nLinha][nPosHorFim]   
Local cTecnico		:= AllTrim(oGetApt:aCols[nLinha][nPosCodTec])
Local cAtenden 		:= AllTrim(oGetApt:aCols[nLinha][nPosCodAte])
Local aCols			:= oGetApt:aCols

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Nใo executa as valida็๕es em linhas deletadas.	     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู 
If oGetApt:aCols[nLinha][Len(oGetApt:aHeader)+1]
	Return .T.	                               
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Valida os campos de data e hora.                     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู 
Do Case
	Case Empty(dDataIni)
		Help(2,"ERRAPT",STR0093,STR0094)  //"A data inicial do apontamento estแ em branco!"###"Preencha a data inicial do apontamento."
		Return .F.
	Case Empty(dDataFim)
		Help(2,"ERRAPT",STR0095,STR0096)  //"A data final do apontamento estแ em branco!"###"Preencha a data final do apontamento."
		Return .F.
	Case Empty(cHoraIni)
		Help(2,"ERRAPT",STR0097,STR0098)  //"A hora inicial do apontamento estแ em branco!"###"Preencha a hora inicial do apontamento"
		Return .F.
	Case Empty(cHoraFim)
		Help(2,"ERRAPT",STR0099,STR0100)  //"A hora final do apontamento estแ em branco!"###"Preencha a hora final do apontamento"
		Return .F.                     
	Case dDataIni > dDataFim
		Help(2,"ERRAPT",STR0101,STR0102)  //"A data de apontamento inicial nใo pode ser maior que a data de apontamento final!"###"Corrija as datas de apontamento."
	    Return .F.                        
	Case DifHoras(dDataIni,dDataFim,cHoraIni,cHoraFim) <= 0  
		Help(2,"ERRAPT",STR0103,STR0104)  //"A diferen็a entre as horas apontadas nใo pode ser menor ou igual a zero!"###"Corrija os apontamentos."
	    Return .F.                                                                                                             
EndCase                   

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Valida o apontamento atual com os demais apontamentosณ
//ณ existentes na GetDados.                              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู 
For nXi := 1 To Len(aCols)
	If nXi <> nLinha   
		Do Case  
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ Verifica se existe uma apontamento identico.         ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู 
			Case dDataIni == aCols[nXi][nPosDatIni] .And. dDataFim == aCols[nXi][nPosDatFim] .And.;
				 cHoraIni == aCols[nXi][nPosHorIni] .And. cHoraFim == aCols[nXi][nPosHorFim] .And.; 
		 		 cTecnico == AllTrim(aCols[nXi][nPosCodTec])
				 Help(2,"ERRAPT",STR0105,STR0104)  //"Jแ existe um apontamento para este perํodo e este t้cnico!"###"Corrija os apontamentos."
				 Return .F.

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ Verifica se existe uma apontamento inicial para o    ณ
			//ณ mesmo t้cnico.                                       ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู 				 
			Case (cHoraIni >= aCols[nXi][nPosHorIni] .And. cHoraIni < aCols[nXi][nPosHorFim]) .And.; 
				 (dDataIni == aCols[nXi][nPosDatIni] .And. cTecnico == AllTrim(aCols[nXi][nPosCodTec]))
 				 Help(2,"ERRAPT",STR0105,STR0106)  //"Jแ existe um apontamento para este perํodo e este t้cnico!"###"Verifique a hora inicial!"
				 Return .F.    

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ Verifica se existe uma apontamento final para o      ณ
			//ณ mesmo t้cnico.                                       ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู 				 				 
 			Case (cHoraFim > aCols[nXi][nPosHorIni] .And. cHoraFim <= aCols[nXi][nPosHorFim]) .And.; 
				 (dDataFim == aCols[nXi][nPosDatFim] .And. cTecnico == (AllTrim(aCols[nXi][nPosCodTec])))
 				 Help(2,"ERRAPT",STR0105,STR0107)  //"Jแ existe um apontamento para este perํodo e este t้cnico!"###"Verifique a hora final!"
				 Return .F. 
			Case aCols[nXi][nPosStatus] == "E"
 				 Help(2,"ERRAPT",STR0108,STR0109)  //"Jแ existe um apontamento de encerramento para esta ordem de servi็o!"###"Nใo ้ possํvel continuar!"
				 Return .F.
		EndCase
		 		  		
	EndIf
Next

Return .T. 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณHoraToInt2 บAutor  ณRafael Almeida    บ Data ณ  08/12/09    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ                       
ฑฑบDesc.     ณ Converte de hora para inteiro.                             บฑฑ
ฑฑณ                                                                       ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SMOS                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/                               
Function HoraToInt2(cHora)
Local nHora		:= Val(SubStr(cHora,1,At(":",cHora)-1))
Local nMinutos	:= Val(SubStr(cHora,At(":",cHora)+1,Len(AllTrim(cHora))))/60

Return Round(nHora+nMinutos,2)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณIntToHora2 บAutor  ณRafael Almeida    บ Data ณ  08/12/09    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ                       
ฑฑบDesc.     ณ Converte de inteiro para hora.                             บฑฑ
ฑฑณ                                                                       ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SMOS                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/                               
Function IntToHora2(nHoras,nDigitos)
Local cHoras 	:= ""
Local cMinutos  := ""
Default nDigitos := 0

cHoras 	:= StrZero(Int(nHoras),nDigitos)  
If Int(nHoras) > 0    
	cMinutos:= StrZero(Mod(nHoras,Int(nHoras))*60,2)
Else                                                
	cMinutos:= StrZero(nHoras*60,2)
EndIf

Return(cHoras+":"+cMinutos)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณDifHoras บAutor  ณRafael Almeida    บ Data ณ  08/12/09      บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ                       
ฑฑบDesc.     ณ Calcula a diferen็a entre horas.                           บฑฑ
ฑฑณ                                                                       ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SMOS                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/              
Function DifHoras(dDataIni,dDataFim,xHora1,xHora2) 

Local nDias := dDataFim - dDataIni

Do Case
	Case ValType(xHora1) <> ValType(xHora2)
		HELP(2,"ERRHORAS",STR0110,STR0111) 	 //"Nใo ้ possivel cแlcular a diferen็a horas de tipo diferente!"###"Inteiro ou caracter!"
		Return Nil
		
	Case ValType(xHora1) == "N"
		Return (xHora2 - xHora1)+(nDias*24)
		
	Case ValType(xHora1) == "C"
		Return HoraToInt(xHora2) - HoraToInt(xHora1)+(nDias*24)
		
EndCase 

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFChkUsr บAutor  ณRafael Almeida    บ Data ณ  15/12/09       บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ                       
ฑฑบDesc.     ณ Verifica o usuแrio que estแ fazendo apontamento.           บฑฑ
ฑฑณ                                                                       ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SMOS                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/      
Function FChkUsr(cUserOS)   

Default cUserOS := cUsuario()

If (AllTrim(cUserOs) <> AllTrim(cUsuario())) .And. (AllTrim(cUsuario()) <> "Administrador")
	HELP(2,"ERRUSRAPT",STR0112,; //"Usuแrio sem permissใo para alterar ou excluir este apontamento!"
	STR0113)  //"Esta altera็ใo s๓ ้ permitida pelo usuแrio que a incluiu ou um Administrador!"
	Return .F.
EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSmDelAptOk บAutor  ณRafael Almeida    บ Data ณ  16/12/09    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ                       
ฑฑบDesc.     ณ Verifica o usuแrio que estแ fazendo apontamento pode       บฑฑ
ฑฑณ            excluir o apontamento.                                     ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SMOS                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/      
Function SmDelAptOk()
Local aPSwRet   := PswRet()
Local lRm		:= FindFunction("FWGetProduct").And.FWGetProduct() $ "RM|UO"
Local lOsFull
Local lExcApt
Local nPosTec	:= aScan(oGetApt:aHeader,{|n|n[2]=="AB9_ATEND"})
Local cUserOS	:= ""

//Se estแ com novo patch de lib
If FindFunction("FWPoliceLoad")
	aPswret    := aPswret[2]
EndIf
lOsFull	:= (AllTrim(cUsuario()) == "Administrador").Or.(Substr(aPswret[5],Iif(lRm,9,10),1) == "S")
lExcApt	:= Iif(lOsFull,lOsFull,(Substr(aPswret[5],Iif(lRm,14,15),1) == "S"))

If nPosTec > 0
	cUserOs := AllTrim(oGetApt:aCols[oGetApt:nAt][nPosTec])
EndIf
If (AllTrim(cUserOs) <> AllTrim(cUsuario())) .And. (AllTrim(cUsuario()) <> "Administrador") .And. !lVldDelApt
	HELP(2,"ERRUSRAPT",STR0112,; //"Usuแrio sem permissใo para alterar ou excluir este apontamento!"
	STR0113)  //"Esta altera็ใo s๓ ้ permitida pelo usuแrio que a incluiu ou um Administrador!"
	lVldDelApt := .T.
	Return .F.       
	
ElseIf !lExcApt .And. !lVldDelApt
	HELP(2,"ERREXCAPT",STR0114,"")   //"Usuแrio sem permissใo para excluir apontamentos!"
	lVldDelApt := .T.
	Return .F.      
Else
	lVldDelApt := .F.
EndIf                   

Return .T.    

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSmRetHrOs บAutor  ณRafael Almeida    บ Data ณ  17/12/09     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ                       
ฑฑบDesc.     ณ Usada no gatilho do servi็o para indicar se o cแlculo da   บฑฑ
ฑฑณ            quantidade de horas usadas para cแlculo do servi็o serแ o  ณฑฑ
ฑฑณ            previsto, o realizado ou livre para a digita็ใo.           ณฑฑ
ฑฑณ                                                                       ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SMOS                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/      
Function SmRetHrOs()

Local aAreaOld	:= GetArea()
Local cTipUseHr := GetMv("MV_OSHRFAT")
Local nHoras	:= M->AB8_QUANT
Local cProduto	:= M->AB8_CODPRO

dbSelectArea("SB1")
dbSetOrder(1)
dbSeek(xFilial("SB1")+cProduto)

If !(SB1->B1_TIPO $ "6|7")
	RestArea(aAreaOld)
	Return nHoras	 
	
EndIf

Do Case
	Case cTipUseHr $ "1"//Livre    
		RestArea(aAreaOld)
		Return nHoras
		
	Case cTipUseHr $ "2|4"//Previsto         
		dbSelectArea("AA5")
		dbSetOrder(1)
		dbSeek(xFilial("AA5")+M->AB8_CODSER)  
		M->AB8_HORPRE := AA5->AA5_HORPRE
	   
		nHoras := HoraToInt2(M->AB8_HORPRE)
		If nHoras <=0 
			HELP(2,"ERRTPSRV",STR0115,STR0116)  //"Nใo existe uma previsใo de horas para este servi็o!"###"Verifique o tipo de servi็o!"
			
			RestArea(aAreaOld)          
			Return nHoras			
		EndIf                       
		
		RestArea(aAreaOld)          
		Return HoraToInt2(M->AB8_HORPRE)
		
	Case cTipUseHr $ "3|5"//Realizado
		nHoras := HoraToInt2(M->AB8_HORAPT)
		If nHoras <=0                    
			RestArea(aAreaOld)
			Return 1
		EndIf       
		
		RestArea(aAreaOld)
		Return nHoras
EndCase

RestArea(aAreaOld)

Return nHoras

//-------------------------------------------------------------------
/*/{Protheus.doc} SmEdtQtdOs
Usada para permitir ou negar a edi็ใo dos campos de  
quantidade de horas usadas para cแlculo do servi็o. 
@author David Moraes
@since 05/10/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function SmEdtQtdOs()

Local aAreaOld   := GetArea()
Local oModel     := FWModelActive()
Local cTipUseHr  := GetMv("MV_OSHRFAT")
Local oMdlAB8    := oModel:GetModel("AB8GRID")
Local aCols      := oMdlAB8:aCols
Local aHeader    := oMdlAB8:aHeader
Local nAt        := oMdlAB8:nLine
Local nPosProd   := aScan(aHeader,{|n|n[2]=="AB8_CODPRO"})
Local cProduto   := aCols[nAT][nPosProd]
Local lRet       := .T.

DbSelectArea("SB1")
DbSetOrder(1)
DbSeek(xFilial("SB1")+cProduto)

If !(SB1->B1_TIPO $ "6|7")
	RestArea(aAreaOld)
	lRet := .T.
EndIf

If cTipUseHr $ "4|5"
	RestArea(aAreaOld)
	lRet := .F.
EndIf

RestArea(aAreaOld)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSmVerEnc บAutor  ณRafael Almeida    บ Data ณ   18/12/09    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ                       
ฑฑบDesc.     ณ Usada para permitir ou negar a edi็ใo dos campos de        บฑฑ
ฑฑณ            quantidade de horas usadas para cแlculo do servi็o.        ณฑฑ
ฑฑณ                                                                       ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SMOS                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function SmVerEnc()

Local aHeader	:= aClone(oGetApt:aHeader)
Local aCols		:= aClone(oGetApt:Acols)  
Local nPosStatus:= aScan(aHeader,{|n|n[2] == "AB9_TIPO"})
Local nXi		:= 1 
Local nXj		:= 1

For nXi := 1 To Len(aHeader)
	For nXj := 1 To Len(aCols)
		If !aCols[nXj][Len(aHeader)+1] .And. aCols[nXj][nPosStatus] == 'E'
			Help(2,"ERRAPTOS",STR0117,"")  //"Jแ existe um apontamento encerrando estแ O.S.!"
			Return .F.
			
		EndIf
	Next
Next

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFIncOrc บAutor  ณRafael Almeida    บ Data ณ  21/12/09       บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ                       
ฑฑบDesc.     ณ Inclui or็amento.                                          บฑฑ
ฑฑณ                                                                       ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SMOS                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function FIncOrc(cNumOs,nTipo,nOpc)
Local aVenc		:= {}
Local cNumPed 	:= ""
Local cParcela	:= ""
Local cMoedaCor 	:= "1"
Local cCliente	:= ""
Local cCliAux		:= ""
Local cCodFab		:= ""
Local nCont		:= 0
Local nBaseDup 	:= 0
Local nValor		:= 0
Local nValIpi 	:= 0
Local nValSol		:= 0
Local nTotDup		:= 0
Local nVlrTotal	:= 0
Local nPerc		:= 0  
Local cNumPV		:= ""

Private aRelImp		:= {}//MaFisRelImp("",{"SC5","SC6"})  

Private aNfvRetIr	:= {}//Variแvel  usada no SmallXFis para calcular o acumulado de IR. Rafael Almeida 05/01/2010
Private aNFBasRet	:= {}//Variแvel  usada no SmallXFis para calcular o acumulado de PIS/COFINS/CSLL. Rafael Almeida 05/01/2010

Default nTipo 		:= 0            
Default cNumOs 		:= ""

If Empty(cNumOs) .Or. nTipo == 0
	Return Nil
EndIf   

cNumOs := AllTrim(cNumOS)                 

dbSelectArea("AB6")
dbSetOrder(1)
dbSeek(xFilial("AB6")+cNumOS)

dbSelectArea("SC5")
dbSetOrder(1)
dbSeek(xFilial("SC5")+cNumPed)
While SC5->(!Eof()).And. SC5->C5_NUM == cNumPed
	ConfirmSx8()
	cNumPed := GetSx8Num("SC5","C5_NUM")
EndDo      

Begin Transaction                     

	dbSelectArea("AA5")
	dbSetOrder(1)         
		
	dbSelectArea("SF4")
	dbSetOrder(1)

	dbSelectArea("SB2")
	dbSetOrder(1)
	
	dbSelectArea("AB7")
	dbSetOrder(1)
	
	dbSelectArea("SC5")
	dbSetOrder(1)
	
	dbSelectArea("SC6")
	dbSetOrder(5)//Filial+Pedido+Ctrl OS
	
	dbSelectArea("SEA")
	dbSetOrder(1)        
	
	dbSelectArea("SB1")
	dbSetOrder(1)
	
	dbSelectArea("AB8")
	dbSetOrder(1)
	dbSeek(xFilial("AB8")+AB6->AB6_NUMOS)
	While AB8->(!Eof()) .And. (AB8->AB8_NUMOS == AB6->AB6_NUMOS)
					
		IncProc(STR0119+Str(nCont)) //"Gerando itens do Pedido de Venda."
		AA5->(dbSeek(xFilial("AA5")+AB8->AB8_CODSER))
		SF4->(dbSeek(xFilial("SF4")+AA5->AA5_TES))
        SB2->(dbSeek(xFilial("SB2")+AB8->AB8_CODPRO))
        
		If nTipo == 1//Percentual Cliente
		 	nPerc := AA5->AA5_PRCCLI/100
		Else 
			nPerc := AA5->AA5_PRCFAB/100
		EndIf

		nQuant		:= AB8->AB8_QUANT * nPerc   
	 	nVlrTotal	:= AB8->AB8_VUNIT * nQuant
	 	
		If nTipo == 2
			cCodFab := Posicione( "AB7",1,AB8->AB8_NUMOS+AB8->AB8_ITEM,"AB7->AB7_CODFAB")
		EndIf
		
		If !Empty(cCliente)  
			If nTipo == 2 .And. cCliente <> cCodFab                                      
				cCodFab := Posicione( "AB7",1,AB8->AB8_NUMOS+AB8->AB8_ITEM,"AB7->AB7_CODFAB")
				cCliente := cCodFab
				MaFisEnd()			
				aRelImp		:= MaFisRelImp("",{"SC5","SC6"})   
			 	MaFisIni(cCliente,"C","N",Nil,aRelImp,,!.F.)
				MaFisWrite(1)    
				nCont:=1         
				If Empty(cNumPed)
					cNumPed 	:= GetSx8Num("SC5","C5_NUM")
				Else                                        
					ConfirmSx8()
					cNumPed 	:= GetSx8Num("SC5","C5_NUM")
				EndIf
			ElseIf nTipo == 1 .And. cCliente <> AB6->AB6_CODCLI
				cCliente := AB6->AB6_CODCLI
				
				MaFisEnd()                                     
				aRelImp		:= MaFisRelImp("",{"SC5","SC6"})   
			 	MaFisIni(cCliente,"C","N",Nil,aRelImp,,!.F.)
				MaFisWrite(1)    
				nCont:=1                                
				If Empty(cNumPed)
					cNumPed 	:= GetSx8Num("SC5","C5_NUM")
				Else                                        
					ConfirmSx8()
					cNumPed 	:= GetSx8Num("SC5","C5_NUM")
				EndIf
			Else
				nCont++
			
			EndIf    
		Else        		
			cCliente := Iif(nTipo==1,AB6->AB6_CODCLI,cCodFab)  
			
			aRelImp		:= MaFisRelImp("",{"SC5","SC6"})   
		 	MaFisIni(cCliente,"C","N",Nil,aRelImp,,!.F.)
			MaFisWrite(1)    
			nCont:=1                                
			If Empty(cNumPed)
				cNumPed 	:= GetSx8Num("SC5","C5_NUM")
			Else                                        
				ConfirmSx8()
				cNumPed 	:= GetSx8Num("SC5","C5_NUM")
			EndIf
			
		EndIf		
		
		If nTipo == 1
			If Empty(cNumPV) .And. Empty(AB8->AB8_NUMPV)
				cNumPV := cNumPed            
			ElseIf Empty(cNumPV)
				cNumPV := AllTrim(AB8->AB8_NUMPV)
			EndIf
		Else     
			If Empty(cNumPV) .And. Empty(AB8->AB8_NUMPVF)
				cCliAux	:= cCliente
				cNumPV := cNumPed            
			ElseIf Empty(cNumPV)                                 
				cCliAux	:= cCliente
				cNumPV := AllTrim(AB8->AB8_NUMPVF)  
			ElseIf cCliAux <> cCliente
				cCliAux	:= cCliente
				cNumPV := Iif(Empty(AB8->AB8_NUMPVF),cNumPed,AllTrim(AB8->AB8_NUMPVF))
			EndIf
		EndIf     

		//Grava็ใo dos itens do pedido de venda.       
		If !MaFisFound("IT",nCont)
			MaFisAdd(AB8->AB8_CODPRO,AA5->AA5_TES,nQuant,AB8->AB8_VUNIT,0,CriaVar("SC6","C6_NFORI"),CriaVar("SC6","C6_SERIORI"),,0,0,0,0,0)
		EndIf              
		dbSelectArea("SB1")
		dbSeek(xFilial("SB1")+AB8->AB8_CODPRO)
		
		dbSelectArea("SC6")                                             
		dbSeek(xFilial("SC6")+cNumPV+AB8->AB8_NUMOS+AB8->AB8_ITEM+AB8->AB8_SUBITE)   
		RecLock("SC6",SC6->(Eof()))         
		SC6->C6_FILIAL	:= xFilial("SC6") 
		SC6->C6_ITEM	:= StrZero(nCont,2)
		SC6->C6_NUM		:= cNumPV
		SC6->C6_QTDFAT	:= 0
		SC6->C6_CODPROD := AB8->AB8_CODPRO
		SC6->C6_DESCRI  := AB8->AB8_DESPRO
		SC6->C6_QUANT   := nQuant
		SC6->C6_PRCUNI  := AB8->AB8_VUNIT
		SC6->C6_TOTAL	:= nVlrTotal
		SC6->C6_CODCAT  := AA5->AA5_CODCAT
		SC6->C6_TES		:= AA5->AA5_TES
		SC6->C6_LOCAL	:= AB8->AB8_LOCAL              
		SC6->C6_CODUM	:= SB1->B1_CODUM
		SC6->C6_QATU	:= SB2->B2_QATU
		SC6->C6_CTRLOS	:= AB8->AB8_NUMOS+AB8->AB8_ITEM+AB8->AB8_SUBITE
		SC6->C6_SEGUM	:= SB1->B1_SEGUM
		SC6->C6_UNSVEN	:= Iif(Empty(SB1->B1_SEGUM),0,SMConvUM(AB8->AB8_CODPRO,nQuant,"2"))
		SC6->C6_ENTREG	:= dDataBase()
		
		MaFisAlt("IT_PRODUTO",AB8->AB8_CODPRO,nCont)			
		MaFisLoad("IT_PRODUTO",AB8->AB8_CODPRO,nCont)

		MaFisAlt("IT_QUANT",nQuant,nCont)
		MaFisLoad("IT_QUANT",nQuant,nCont)

		MaFisAlt("IT_PRCUNI",AB8->AB8_VUNIT,nCont)
		MaFisLoad("IT_PRCUNI",AB8->AB8_VUNIT,nCont)
		
		MaFisAlt("IT_VALMERC",NoRound(nVlrTotal),nCont)
		MaFisLoad("IT_VALMERC",NoRound(nVlrTotal),nCont)			
			
		MaFisAlt("IT_TES",AA5->AA5_TES,nCont)
		MaFisLoad("IT_TES",AA5->AA5_TES,nCont)
		MaAvalTes("S",AA5->AA5_TES)
    	    	
		MaFisWrite(2,"SC6",nCont)
		
		MsUnlock()  
		
		dbSelectArea("AB8")
		RecLock("AB8",.F.)
		If nTipo == 1
			AB8->AB8_NUMPV	:= cNumPV
		Else                          
			AB8->AB8_NUMPVF	:= cNumPV
		EndIf
		AB8->AB8_TIPO	:= "2"
		MsUnlock()     
		
		If nTipo == 2
			cCodFab := Posicione( "AB7",1,AB8->AB8_NUMOS+AB8->AB8_ITEM,"AB7->AB7_CODFAB")
		EndIf
		
		//Proximo Registro na tabela AB8
		AB8->(dbSkip())
			
		If AB8->(Eof()).Or.(AB8->AB8_NUMOS <> AB6->AB6_NUMOS) .Or.;
			(nTipo == 2 .And. cCodFab <> Posicione( "AB7",1,AB8->AB8_NUMOS+AB8->AB8_ITEM,"AB7->AB7_CODFAB"))
			
			/*If nTipo==1
				cCliente := AB6->AB6_CODCLI
			Else                           
				cCliente := cCodFab
			EndIf                  */
			//Grava็ใo do cabe็alho do pedido de venda.
			dbSelectArea("SC5")
			dbSeek(xFilial("SC5")+cNumPV)
			RecLock("SC5",SC5->(Eof()))
			SC5->C5_FILIAL	:= xFilial("SC5")
			SC5->C5_NUM		:= cNumPV
			SC5->C5_TIPO	:= "1"
			SC5->C5_PESSOA  := cCliente
			SC5->C5_EMISSAO := dDataBase()
			SC5->C5_REVENC	:= "1"      
			SC5->C5_COND	:= AB6->AB6_CONPAG               
			SC5->C5_STATUS  := "7"
			SC5->C5_TABELA	:= AB6->AB6_TABELA
			SC5->C5_ORIGEM	:= "S"
			SC5->C5_ESPECIE	:= "RPS"//"NF"
			SC5->C5_NUMOS	:=  AB6->AB6_NUMOS
			SC5->C5_MENNOTA := POSICIONE("SA1",1,SC5->C5_PESSOA,"A1_MENNOTA")
			SC5->C5_MENPAD1 := POSICIONE("SA1",1,SC5->C5_PESSOA,"A1_MENPAD1")
			SC5->C5_MENPAD2 := POSICIONE("SA1",1,SC5->C5_PESSOA,"A1_MENPAD2")
			SC5->C5_MENPAD3 := POSICIONE("SA1",1,SC5->C5_PESSOA,"A1_MENPAD3")
			SC5->C5_MENPAD4 := POSICIONE("SA1",1,SC5->C5_PESSOA,"A1_MENPAD4")
			SC5->C5_MENPAD5 := POSICIONE("SA1",1,SC5->C5_PESSOA,"A1_MENPAD5")
			SC5->C5_TPFRETE := POSICIONE("SA1",1,SC5->C5_PESSOA,"A1_TPFRETE")
			MaFisWrite(2,"SC5",Nil)
			MsUnlock()
			              
			nCont := 0
			
			nBaseDup := MaFisRet(,"NF_BASEDUP")
			If nBaseDup > 0 .And.!Empty(AB6->AB6_CONPAG)        
				nValor	:= 	xMoeda(nBaseDup,1,Val(cMoedaCor),dDataBase)
				nValIpi := 	xMoeda(MaFisRet(,"NF_VALIPI"),1,Val(cMoedaCor),dDataBase)
				nValSol	:= 	xMoeda(MaFisRet(,"NF_VALSOL"),1,Val(cMoedaCor),dDataBase)
				aVenc	:= 	Condicao(nValor,AB6->AB6_CONPAG,nValIpi,dDataBase(),nValSol)
				
				//Verifica se condicao de pagamento ้ valida          
				If Len(aVenc)==0
					aVenc:={{Ctod("  /  /  "),0}}
				EndIf	
				cParcela:= IIF(Len(aVenc)>1,"01","  ")
				aDupl 	:= {}
				For nCont := 1 To Len(aVenc)
					IncProc(STR0120) //"Gerando cแlculo das duplicatas."
					If nCont == Len(aVenc)
						aADD(aDupl,{cParcela,aVenc[nCont][1],NoRound(nValor-nTotDup,2),""})
					Else
						aADD(aDupl,{cParcela,aVenc[nCont][1],aVenc[nCont][2],""})
						nTotDup += aVenc[nCont][2]
					EndIf
					cParcela := IIF(cParcela=="  ","01",SmParcela(cParcela))
				Next 
			Else
				aDupl := {{" ",CTOD("  /  /  "),0,""}}
			EndIf
			
			If !Empty(aDupl) 
				IncProc(STR0121) //"Gravando cแlculo das duplicatas."
				dbSelectArea("SEA") 

				If nOpc == 4
					// Excluir parcelas da Tabela SEA - Altera็ใo
					dbSeek(xFilial("SEA")+cNumPV)
					While SEA->(!Eof()) .And. (SEA->EA_NUM == cNumPV)
						RecLock("SEA",.F.)      
						SEA->(dbDelete())
						MsUnlock()
						SEA->(dbSkip())
					Enddo
				Endif
				
				For nCont := 1 To Len(aDupl)		
					RecLock("SEA",.T.)
					SEA->EA_FILIAL 	:= xFilial("SEA")
					SEA->EA_NUM 	:= cNumPV
					SEA->EA_MOEDA	:= cMoedaCor
					SEA->EA_CODCAT	:= AB6->AB6_CODCAT
					SEA->EA_PARCELA	:= aDupl[nCont][1]
					SEA->EA_VENCTO	:= aDupl[nCont][2]
					SEA->EA_VENCREA	:= DataValida(aDupl[nCont][2], POSICIONE("SA1",1,cCliente,"A1_VENCIM"))
					SEA->EA_VALOR	:= aDupl[nCont][3]
					SEA->EA_DESCRI 	:= aDupl[nCont][4]
					SEA->EA_FILORIG	:= Iif(Empty(xFilial("SC5")),cFilAnt,xFilial("SC5"))
					MsUnlock()
				Next
			Endif
		EndIf
	EndDo                 
End Transaction	                              

MaFisEnd()

If __lSX8
	ConfirmSx8()
Else
	RollBackSx8()
EndIf

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFExcOrc บAutor  ณRafael Almeida    บ Data ณ  21/12/09       บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ                       
ฑฑบDesc.     ณ Exclui or็amento.                                          บฑฑ
ฑฑณ                                                                       ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SMOS                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FExcOrc(cNumPv)

Default cNumPV := ""

If Empty(cNumPV)
	Return Nil
EndIf     

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณExclui o cabe็alho  dos or็amentos.                           ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("SC5")
dbSeek(xFilial("SC5")+cNumPV)
If SC5->(!Eof())
	RecLock("SC5",.F.)
	SC5->(dbDelete())
	SC5->(MsUnLock())
EndIf
	
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณExclui os itens  dos or็amentos.                              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("SC6")
dbSeek(xFilial("SC6")+cNumPV)
While SC6->(!Eof()) .And. SC6->C6_NUM == cNumPV
	RecLock("SC6",.F.)
	SC6->(dbDelete()) 
	SC6->(MsUnlock())
	SC6->(dbSkip())
EndDo                                                             
                                                   

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณExclui o contas a receber  dos or็amentos.                    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("SEA")
dbSeek(xFilial("SEA")+cNumPV)
While SEA->(!Eof()) .And. SEA->EA_NUM == cNumPV
	RecLock("SEA",.F.)
	SEA->(dbDelete()) 
	SEA->(MsUnlock())
	SEA->(dbSkip())
EndDo               

Return Nil

Static Function FVldOS()
Local aAreaOld   := GetArea()
Local oModel     := FWModelActive()
Local oModelAB7  := oModel:GetModel("AB7GRID")
Local oModelAB8  := oModel:GetModel("AB8GRID")
Local oModelAB6  := oModel:GetModel("AB6MASTER")
Local nXi        := 1
Local nXj        := 1
Local cItem      := ""
Local lRet       := .T.
Local lItem      := .F.

dbSelectArea("AA5")
dbSetOrder(1)

For nXi := 1 To oModelAB7:GetQtdLine()
	oModelAB7:GoLine(nXi)
	If !oModelAB7:IsDeleted(nXi)
		cItem := oModelAB7:GetValue("AB7_ITEM")
		For nXj := 1 To oModelAB8:GetQtdLine()
			oModelAB8:GoLine(nXj)
			If !oModelAB8:IsDeleted(nXj) .And. !Empty(oModelAB8:GetValue("AB8_CODPRO"))  
				lItem := .T.
				If Empty(oModelAB8:GetValue("AB8_CODSER"))
					HELP(2,"ERRITEOS",STR0121,; //"O c๓digo do servi็o estแ em branco."
						STR0123+cItem) 
					lRet := .F.
					Exit
				EndIf

				If lRet .And. oModelAB8:GetValue("AB8_QUANT") == 0
					HELP(2,"ERRITEOS",STR0122,; //"A quantidade do subitem tem que ser diferente de zero."
						STR0123+cItem)  //"Verifique o item "
					lRet := .F.
				EndIf
				
				If  lRet .And. oModelAB8:GetValue("AB8_VUNIT") == 0
					HELP(2,"ERRITEOS",STR0124,; //"O valor unitแrio do subitem tem que ser diferente de zero."
						STR0123+cItem) 
					lRet := .F.
				EndIf
				
				If  lRet .And. oModelAB8:GetValue("AB8_TOTAL") == 0
					HELP(2,"ERRITEOS",STR0125,; //"O valor total do subitem tem que ser diferente de zero."
						STR0123+cItem)  //"Verifique o item "
					lRet := .F.
				EndIf
	
				AA5->(DbSetOrder(1))
				AA5->(dbSeek(xFilial("AA5")+oModelAB8:GetValue("AB8_CODSER")))
				If lRet .And. AA5->AA5_PRCFAB > 0           
					If Empty(oModelAB7:GetValue("AB7_CODFAB"))
						HELP(2,"ERRITEOS",STR0126,; //"Existe um valor a ser cobrado do fabricante."
						STR0127+cItem)  //"Verifique o c๓digo do fabricante do item "
						lRet := .F.
					EndIf
					
					If lRet 
						DbSelectArea("SA1")
						SA1->(DbSetOrder(1))	
						If !SA1->(DbSeek(xFilial("SA1")+oModelAB7:GetValue("AB7_CODFAB")))
							HELP(2,"ERRITEOS",STR0151+AllTrim(aColsItem[nLinhaItem][nPosCodFab]),; //"Nใo existe fabricante para este c๓digo: "
							STR0127+cItem)  //"Verifique o c๓digo do fabricante do item "
							lRet := .F.				
						EndIf
					EndIf
				EndIf			
			EndIf
		Next
	EndIf
	
	If !lRet
		Exit
	EndIf
Next

If !lItem .And. GetMV("MV_OSORC") != "2"
	HELP(2,"ERRITEOS",STR0184,; //"Deve ser informado pelo menos um subitem para a Ordem de Servi็o"
					STR0123) 
	lRet := .F.
EndIf
          
RestArea(aAreaOld)

Return lRet                                                                            



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFMntOrc บAutor  ณRafael Almeida    บ Data ณ  23/12/09       บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ                       
ฑฑบDesc.     ณ Libera or็amento. Converte or็amento em pedido de venda.   บฑฑ
ฑฑณ            Estorna or็amento. Converte pedido de venda em or็amento.  ณฑฑ
ฑฑณ                                                                       ณฑฑ
ฑฑบParametrosณ ExpC1 -  N๚mero do pedido de venda                         บฑฑ
ฑฑณ            ExpC2 -  Tipo da manuten็ใo.                               ณฑฑ
ฑฑณ                     "+" = Converte o or็amento em pedido de venda.    ณฑฑ
ฑฑณ                     "-" = Converte o pedido de venda em or็amento.    ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SMOS                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FMntOrc(cNumPV,cTipo,oLogger,cItem,cSubItem)       

Local aAreaOld   := GetArea()
Default cNumPV     := ""
Default cTipo      := ""

If Empty(cNumPV) .Or. Empty(cTipo)    
	RestArea(aAreaOld)
	Return .T.
EndIf          

dbSelectArea("SC5")
dbSetOrder(1)
dbSeek(xFilial("SC5")+cNumPV)
If SC5->(!Eof())     
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณValida a altera็ใo do pedido de venda para or็amento.         ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If !FVldExcPdv(oLogger)
		RestArea(aAreaOld)
		Return .F.
	EndIf           
	
	If cTipo == "+" .And. SC5->C5_STATUS == "1"
		Return .T.
	EndIf
	
	If cTipo == "-" .And. SC5->C5_STATUS == "7"
		Return .T.
	EndIf
	
	RecLock("SC5",.F.)        
	If cTipo == "+"
		SC5->C5_STATUS	:= "1"
	ElseIf cTipo == "-"
		SC5->C5_STATUS	:= "7"
	EndIf
	SC5->(MsUnlock())
	
	If ValType(oLogger) == "O"
		If cTipo == "+"
			oLogger:Put(STR0209, STR0210 + AllTrim(cItem) + CRLF + ; // "- Item: "
								 STR0211 + AllTrim(cSubItem) + CRLF + ; // "- SubItem: "
								 STR0206 + AllTrim(cNumPV) + STR0207) // "Pedido de venda '" "' gerado."
		Else
			oLogger:Put(STR0209, STR0210 + AllTrim(cItem) + CRLF + ; // "- Item: "
								 STR0211 + AllTrim(cSubItem) + CRLF + ; // "- SubItem: "
								 STR0206 + AllTrim(cNumPV) + STR0208) // "Pedido de venda '" "' excluํdo."
		EndIf
	EndIf
EndIf

dbSelectArea("SF4")
dbSetOrder(1)

dbSelectArea("SC6")
dbSetOrder(1)
dbSeek(xFilial("SC6")+cNumPV)
While SC6->(!Eof()) .And. SC6->C6_NUM == cNumPV

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณAtualiza estoque.                                             ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	SF4->(dbSeek(xFilial("SF4")+SC6->C6_TES))
	If SF4->F4_ESTOQUE == "1"
		dbSelectArea("SB2")
		RecLock("SB2",Eof())
		If cTipo == "+"
			SB2->B2_SALPV += SC6->C6_QUANT
			SB2->B2_SALOS -= SC6->C6_QUANT
		ElseIf cTipo == "-"
			SB2->B2_SALPV += SC6->C6_QUANT
			SB2->B2_SALOS -= SC6->C6_QUANT
		EndIf
		
		SmIntegEst()//Envia Saldo em Estoque dos produtos para PDV
		
		MsUnlock()
	EndIf     

	SC6->(dbSkip())

EndDo

RestArea(aAreaOld)

Return .T.
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFExcIteOrc บAutor  ณRafael Almeida    บ Data ณ  05/01/10    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ                       
ฑฑบDesc.     ณ Exclui itens do or็amento.								  บฑฑ
ฑฑบ                                                                       บฑฑ
ฑฑบParametrosณ ExpC1 -  N๚mero do pedido de venda                         บฑฑ
ฑฑณ            ExpC2 -  Identificador do controle de OS                   ณฑฑ
ฑฑณ            ExpC3 -  Numero da O.S.                                    ณฑฑ
ฑฑณ                                                                       ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SMOS                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function FExcIteOrc(cNumPv,cCtrlOs,cNumOs)

Local	aAreaOld 	:= GetArea()        
Local	aDupl 		:= {}
Local	aVenc		:= {}
Local 	cMoedaCor 	:= "1"
Local	cParcela	:= ""
Local	nBaseDup	:= 0
Local	nValor		:= 0
Local	nValIpi 	:= 0
Local	nValSol		:= 0
Local	nCont 		:= 1
Local 	nItem		:= 0
Local	nTotDup		:= 0

Private aNfvRetIr	:= {}//Variแvel  usada no SmallXFis para calcular o acumulado de IR. Rafael Almeida 05/01/2010
Private aNFBasRet	:= {}//Variแvel  usada no SmallXFis para calcular o acumulado de PIS/COFINS/CSLL. Rafael Almeida 05/01/2010

Default cNumPV		:= ""                    
Default cCtrlOs		:= ""                    
Default cNumOS		:= ""

If Empty(cNumPV) .Or. Empty(cCtrlOs) .Or. Empty(cNumOS) 
	Return Nil
EndIf                 

cNumPV := AllTrim(cNumPV)          

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณExclui item do or็amento deletado do AB8.                      ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("SC6")
dbSetOrder(5)
dbSeek(xFilial("SC6")+cNumPV+cCtrlOs)  
If SC6->(!Eof())
	RecLock("SC6",.F.)
	SC6->(dbDelete())
	SC6->(MsUnlock())
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณPosiciona no cabe็alho do pedido de venda.                    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("SC5")
dbSetOrder(1)
dbSeek(xFilial("SC5")+cNumPV)
If SC5->(Eof())
	Return Nil
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณPosiciona na Ordem de Servi็o.                                ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("AB6")
dbSetOrder(1)
dbSeek(xFilial("AB6")+cNumOS)
If (AB6->(Eof()))
	Return Nil
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณExecuta as fun็๕es fiscais baseada nos itens restantes.       ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Begin Transaction
	cCliente := SC5->C5_PESSOA
	aRelImp	:= MaFisRelImp("",{"SC5","SC6"})   
	MaFisIni(cCliente,"C","N",Nil,aRelImp,,!.F.)
	MaFisWrite(1)   
	dbSelectArea("SC6")
	dbSetOrder(5)
	dbSeek(xFilial("SC6")+cNumPV)
	While SC6->(!Eof()) .And. cNumPV == SC6->C6_NUM 
		
		nVlrTotal := SC6->C6_QUANT * SC6->C6_PRCUNI
		nItem++
		RecLock("SC6",.F.)
		If !MaFisFound("IT",nItem)
			MaFisAdd(SC6->C6_CODPROD,SC6->C6_TES,SC6->C6_QUANT,SC6->C6_PRCUNI,0,CriaVar("SC6","C6_NFORI"),CriaVar("SC6","C6_SERIORI"),,0,0,0,0,0)
		EndIf
		MaFisAlt("IT_PRODUTO",SC6->C6_CODPROD,nItem)			
		MaFisLoad("IT_PRODUTO",SC6->C6_CODPROD,nItem)
	
		MaFisAlt("IT_QUANT",SC6->C6_QUANT,nItem)
		MaFisLoad("IT_QUANT",SC6->C6_QUANT,nItem)
	
		MaFisAlt("IT_PRCUNI",SC6->C6_PRCUNI,nItem)
		MaFisLoad("IT_PRCUNI",SC6->C6_PRCUNI,nItem)
		
		MaFisAlt("IT_VALMERC",NoRound(nVlrTotal),nItem)
		MaFisLoad("IT_VALMERC",NoRound(nVlrTotal),nItem)			
			
		MaFisAlt("IT_TES",SC6->C6_TES,nItem)
		MaFisLoad("IT_TES",SC6->C6_TES,nItem)
		MaAvalTes("S",SC6->C6_TES)
	    	    	
		MaFisWrite(2,"SC6",nItem)
		
		MsUnlock()  	
	
		SC6->(dbSkip())
	EndDo
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณRefaz as duplicatas baseada nos itens restantes.              ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	dbSelectArea("SC5")  
	dbSeek(xFilial("SC5")+cNumPV)
	If SC5->(!Eof())
		RecLock("SC5",.F.)
		MaFisWrite(2,"SC5",Nil)
		SC5->(MsUnlock())
		
		nBaseDup := MaFisRet(,"NF_BASEDUP")
		
		If nBaseDup > 0 .And.!Empty(AB6->AB6_CONPAG)        
			nValor	:= 	xMoeda(nBaseDup,1,Val(cMoedaCor),dDataBase)
			nValIpi := 	xMoeda(MaFisRet(,"NF_VALIPI"),1,Val(cMoedaCor),dDataBase)
			nValSol	:= 	xMoeda(MaFisRet(,"NF_VALSOL"),1,Val(cMoedaCor),dDataBase)
			aVenc	:= 	Condicao(nValor,AB6->AB6_CONPAG,nValIpi,dDataBase(),nValSol)
			
			//Verifica se condicao de pagamento ้ valida          
			If Len(aVenc)==0
				aVenc:={{Ctod("  /  /  "),0}}
			EndIf	
			cParcela:= IIF(Len(aVenc)>1,"01","  ")
			aDupl 	:= {}
			For nCont := 1 To Len(aVenc)
				If nCont == Len(aVenc)
					aADD(aDupl,{cParcela,aVenc[nCont][1],NoRound(nValor-nTotDup,2),""})
				Else
					aADD(aDupl,{cParcela,aVenc[nCont][1],aVenc[nCont][2],""})
					nTotDup += aVenc[nCont][2]
				EndIf
				cParcela := IIF(cParcela=="  ","01",SmParcela(cParcela))
			Next 
		Else
			aDupl := {{" ",CTOD("  /  /  "),0,""}}
		EndIf				
		If !Empty(aDupl) 
			For nCont := 1 To Len(aDupl)		
				dbSelectArea("SEA") 
				dbSeek(xFilial("SEA")+cNumPV)
				RecLock("SEA",SEA->(Eof()))      
				SEA->EA_FILIAL  := xFilial("SEA")
				SEA->EA_NUM 	:= cNumPV
				SEA->EA_MOEDA	:= cMoedaCor
				SEA->EA_CODCAT	:= AB6->AB6_CODCAT
				SEA->EA_PARCELA := aDupl[nCont][1]
				SEA->EA_VENCTO	:= aDupl[nCont][2]
				SEA->EA_VENCREA := DataValida(aDupl[nCont][2], POSICIONE("SA1",1,cCliente,"A1_VENCIM"))
				SEA->EA_VALOR	:= aDupl[nCont][3]
				SEA->EA_DESCRI  := aDupl[nCont][4]
				SEA->EA_FILORIG := Iif(Empty(xFilial("SC5")),cFilAnt,xFilial("SC5"))
				MsUnlock()
			Next
		EndIf
	EndIf			
End Transaction	                              
MaFisEnd()       


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica se todos os itens do or็amento foram excluidos       ณ
//ณcaso tenham sido excluidos excluo todo or็amento.             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("SC6")
dbSetOrder(5)
dbSeek(xFilial("SC6")+cNumPV)                                    
If SC6->(Eof())  
	Processa({|lEnd| FExcOrc(cNumPV),STR0128,STR0129}) //'Aguarde...'###'Atualizando Or็amento'
EndIf


RestArea(aAreaOld)

Return Nil       

//-------------------------------------------------------------------
/*/{Protheus.doc} FTrgTpSrv
Atualiza o servi็o
@author David Moraes
@since 05/10/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function FTrgTpSrv(cCodSer)

Local aAreaOld   := GetArea()
Local oModel     := FWModelActive()
Local oMdlMaster := oModel:GetModel("AB6MASTER")
Local oMdlAB8    := oModel:GetModel("AB8GRID")
Local nTotalLine := 0
Local nLineAnt   := oMdlAB8:GetLine()
Local lRet       := .T.

Default cCodSer    := ""

Do Case
	Case !Empty(oMdlAB8:GetValue("AB8_CODPRO"))
		//Nใo precisa validar nada mais porque a inclusใo ้ manual
	Case !oMdlMaster:VldData()
		lRet := .F. //Aqui, a inclusใo ้ feita pelo cadastro de Tipo de servi็o. Se o cabe็alho nใo for vแlido, deve 
	Otherwise
		dbSelectArea("SB1")
		dbSetOrder(1)
		
		dbSelectArea("AA6")
		dbSetOrder(1)
		dbSeek(xFilial("AA6")+cCodSer)
		While AA6->(!Eof()) .And. AA6->AA6_CODSER == cCodSer
			aLinAnt := oMdlAB8:aCols[oMdlAB8:GetLine()] 
			dbSelectArea("SB1")
			dbSeek(xFilial("SB1")+AA6->AA6_CODPRO)			
			nTotalLine :=  oMdlAB8:GetQtdLine()

			//A estrutura abaixo ้ apenas para fazer os SetValues
			//Serem executados apenas se todos os anteriores tamb้m foram.
			Do Case
				Case !(lRet := oMdlAB8:SetValue("AB8_CODPRO", AA6->AA6_CODPRO))
				Case !(lRet := oMdlAB8:SetValue("AB8_DESPRO", SB1->B1_DESCRI))
				Case !(lRet := oMdlAB8:SetValue("AB8_QUANT", AA6->AA6_QUANT))
				Case !(lRet := oMdlAB8:SetValue("AB8_CODSER", AA6->AA6_CODSER))
				Case !(lRet := oMdlAB8:SetValue("AB8_LOCAL", SB1->B1_LOCAL))
				Case !(lRet := oMdlAB8:VldData())
				Otherwise
					AA6->(dbSkip())
					//Se todas valida็๕es deram certo, e houver mais registros a incluir, tenta incluir nova linha
					If AA6->(!Eof()) .And. AA6->AA6_CODSER == cCodSer
						lRet  := (oMdlAB8:AddLine() > nTotalLine)
					EndIf
			EndCase
			//Se a valida็ใo deu errado
			If !lRet
				Exit
			EndIf
		EndDo
EndCase

RestArea(aAreaold)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSMOSAltStaบAutor  ณGuilherme Spadaccia บ Data ณ 03/11/11    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ                       
ฑฑบDesc.     ณ Tela de mudanca do campo Status                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SMOS                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function SMOSAltSta()
Local oAB6       := TableHash():New("AB6")
Local aPergs
Local aOS
Local cComboDe   := ""
Local cComboPara := ""
Local nRecAB6    := AB6->(Recno())
Local nIndAB6    := AB6->(IndexOrd())

aPergs      := {;
						{ "NUMOS" ,.F., .T., "AB6",,, oAB6:Get("NUMOS") },	; //De At้ obrigat๓rio com consulta padrใo em cAlias
						"EMISSA",	; //De At้ obrigat๓rio com consulta padrใo em cAlias
						{ "STATUS",.F., .T.,,,STR0130,AB6->AB6_STATUS }	,; // "Status Atual: "
						{ "STATUS",.F., .T.,,,STR0043,,,,,,,.T. }	; // "Novo Status:  "
						}

aOS  		:= oAB6:DoFilter(aPergs, GetCols(),, 1 ;
						, cFilAnt+"SMOSALTSTAMULTI" ;
						, STR0186,,.F.,.F.) // "Altera็ใo de Status da Ordem de Servi็o"

If Len(aOS) > 0 
	cComboDe := MV_PAR05
	cComboPara := MV_PAR06
	Processa({|| GrvStatus(oAB6,aOS,cComboDe,cComboPara) }, STR0203+AllTrim(cComboDe)+STR0204+AllTrim(cComboPara)+"' ...") //"Efetuando altera็ใo de Status de '" ### "' para '"
EndIf

AB6->(DbSetOrder(nIndAB6))
AB6->(DbGoto(nRecAB6))

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} GrvHistSta
Inclui o hist๓rico de mudan็as de Status da OS 
@author Guilherme Spadaccia
@since 05/10/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GrvHistSta(cStatus,oLogger)
Local cHist     := ""
Local cData     := ""

cData := Dtoc(dDataBase()) 
cHist := AB6->AB6_HISTO
cHist +=  Iif(Empty(cHist), "", CRLF + CRLF) + STR0042 + AB6->AB6_STATUS + " - " + RetStatus(AB6->AB6_STATUS) + CRLF +;
		 STR0043 + cStatus + " - " + RetStatus(cStatus) + CRLF +;
		 STR0045 + Alltrim(cUsuario()) +STR0046 + Time() + STR0047 + cData
RecLock("AB6",.F.)
AB6->AB6_STATUS   := cStatus
AB6->AB6_HISTO    := cHist
MsUnlock()
oLogger:Put(STR0209,STR0193 + AllTrim(AB6->AB6_NUMOS) + STR0194 ) // "Sucesso" ### "Ordem de Servi็o '" ### "' alterado com sucesso."

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} GetNomTec
Executa somente uma vez na chamada da tela    
@author David Moraes
@since 05/10/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Function GetNomTec()
Local oModel     := FWModelActive()
Local oModelAB7  := oModel:GetModel("AB7GRID")
Local aColsAB7   := oModelAB7:aCols
Local cRet       := ""

If Empty( aColsAB7)
	cRet := Posicione("AA1",1,AB7_CODTEC,"AA1_NOMTEC")
EndIf

Return cRet


/*ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณSMOSTotณ Autor ณ Sandro Ferreira         ณ Data ณ04-12-2012ณ ฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณValida o valor total digitado na Ordem de Servi็o           ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณSMOS                                                        ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function SMOSTot()
Local lRet	:= .T.
Local aArea		:= GetArea()
Local nDif		:= 0

lRet := Positivo()

nDif		:= Round(M->AB8_QUANT*M->AB8_VUNIT,2)-M->AB8_TOTAL

If nDif < 0
	nDif := -(nDif)
EndIf

If nDif > 0.09
	HELP(2,"TOTAL",STR0136,STR0137) //"Valor total invalido."###"Verifique o valor informado."
	lRet := .F.
EndIf

RestArea(aArea)
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ SmGrvApt บAutor  ณRafael Almeida    บ Data ณ  16/12/09     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ                       
ฑฑบDesc.     ณ Fun็ใo para gravar a ordem de servi็o.                     บฑฑ
ฑฑณ                                                                       ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SMOS                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function SmGrvApt()

Local aAtuAptAb8	:= {}
Local nXi 			:= 1
Local nXj 			:= 1
Local nXk 			:= 1
Local nPosSeq       := 0
Local nPosTotHor	:= 0 
Local nAptReal		:= 0
Local nPosIdApt		:= 0
Local nPosStatus	:= 0                         

Begin Transaction
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณGrava็ใo dos Apontamentos da O.S.							 ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If !Empty(aCabApt) .And. !Empty(aAptOs)  
	    nPosSeq 	:= aScan(aCabApt,{|n|n[2]=="AB9_SEQ"})   
	    nPosTotHor	:= aScan(aCabApt,{|n|n[2]=="AB9_HORTOT"})   
		
		dbSelectArea("AB6")
		dbSetOrder(1)      
		
		dbSelectArea("AB8")
		dbSetOrder(1)
		
		dbSelectArea("AB9")   
		dbSetOrder(1)
		For nXi := 1 To Len(aAptOs)
		    For nXj := 1 To Len(aAptOS[nXi][2])
				AB9->(dbSeek(xFilial("AB9")+StrTran(aAptOs[nXi][1],".","")+cValToChar(aAptOs[nXi][2][nXj][nPosSeq])))
				RecLock("AB9",AB9->(Eof()))
				If (aAptOs[nXi][2][nXj][Len(aCabApt)+1]) .And. !(AB9->(Eof()))							
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณExclui apontamentos (AB9).                                    ณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
					RecLock("AB9",.F.)
		 	 		AB9->(dbDelete()) 
		 	 		AB9->(MsUnlock())
				Else
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณCarrega array para atualizar os subitens (AB8) com os        ณ
					//ณapontamentos incluํdos.                                       ณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
					nAptReal	:= HoraToInt2(aAptOs[nXi][2][nXj][nPosTotHor])    
					nPosIdApt	:= aScan(aAtuAptAb8,{|n|n[1] == aAptOs[nXi][1]})						
					If	nPosIdApt > 0 		
						aAtuAptAb8[nPosIdApt][2] += nAptReal
					Else          
						AAdd(aAtuAptAb8,{aAptOs[nXi][1],nAptReal})
					EndIf                                       

					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณInclui apontamentos (AB9).                                    ณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู					
					cNumOs			:= SubStr(aAptOs[nXi][1],1,At(".",aAptOs[nXi][1])-1)
					cItem           := SubStr(aAptOs[nXi][1],At(".",aAptOs[nXi][1])+1,Len(aAptOs[nXi][1]))
					cSubItem		:= SubStr(cItem,At(".",cItem)+1,Len(cItem))
					cItem           := SubStr(cItem,1,At(".",cItem)-1)					

					AB9->AB9_FILIAL	:= xFilial("AB9")
					AB9->AB9_NUMOS	:= cNumOs
					AB9->AB9_ITEM	:= cItem
					AB9->AB9_SUBITE	:= cSubItem                     
					
					AB8->(dbSeek(xFilial("AB8")+cNumOs+cItem+cSubItem))
					AB9->AB9_CODPRO := AB8->AB8_CODPRO
					For nXk := 1 To Len(aCabApt)                    
						AB9->( FieldPut(FieldPos(aCabApt[nXk][2]),aAptOs[nXi][2][nXj][nXk]))
						If aCabApt[nXk][2] == "AB9_TIPO" .And. aAptOs[nXi][2][nXj][nXk] == "E"
							AB6-> ( dbSeek(xFilial("AB6")+cNumOs) )
							If AB6->(!Eof())         
								RecLock("AB6",.F.)
								AB6->AB6_STATUS := "F"
								AB6->(MsUnlock())
							EndIf
						EndIf
					Next                                        		
				EndIf
			Next			
		Next    
		AB9->(MsUnlock())
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณAtualiza็ใo das horas realizadas no subitem (AB8).           ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If !Empty(aAtuAptAb8)  

			dbSelectArea("AB8")
			dbSetOrder(1)
			For nXi := 1 To Len(aAtuAptAb8)                                    

				dbSelectArea("AB8")
				dbSeek(xFilial("AB8")+StrTran(aAtuAptAb8[nXi][1],".",""))
				If !AB8->(Eof())       
					RecLock("AB8",.F.)
					AB8->AB8_HORAPT := 	IntToHora2(aAtuAptAb8[nXi][2],4)
					If GetMv("MV_OSHRFAT") $ "3|5"	
						AB8->AB8_QUANT := IntToHora2(aAtuAptAb8[nXi][2],4)
						AB8->AB8_TOTAL := AB8->AB8_QUANT*AB8->AB8_VUNIT
					EndIf
					AB8->(MsUnlock())
				EndIf		 

			Next
		EndIf
	EndIf
	aAptOs := {}
End Transaction

Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} SmOsPos
Efetua valida็ใo ap๓s a edi็ใo do registro

@param oModel O Modelo de dados

@return lRet Verdadeiro se a valida็ใo foi bem sucedida, falso senใo.
@author Thiago Oliveira Santos
@since 27/02/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Function SmOsPos( oModel )
Local aArea      := GetArea()
Local lRet       := .T.
Local cNumOs     := oModel:GetModel("AB6MASTER"):GetValue("AB6_NUMOS")
Local nOperation := oModel:GetOperation()
Local oModelAB8  := oModel:GetModel("AB8GRID")
Local oMdlTRA    := oModel:GetModel("TOTALGRID")
Local aColsAB8   := oModelAB8:aCols
Local nValCli    := 0
Local nValFab    := 0
Local nValOs     := 0
Local i          := 0
Local oStrAB8    := oModelAB8:GetStruct()
Local aStrAB8    := oStrAB8:GetFields()
Local aItComVl   := {}
Local aItSemVl   := {}

If nOperation == MODEL_OPERATION_INSERT
	AB6->(dbSetOrder(1))
	If 	AB6->(DbSeek(xFilial("AB6")+oModel:GetValue("AB6MASTER", "AB6_NUMOS")))
		HELP(2,"JAGRAVADO",STR0159,STR0160) //"Jแ existe registro com esta informa็ใo"###"Troque a chave principal deste registro."
		lRet := .F.
	Endif
ElseIf nOperation == MODEL_OPERATION_DELETE
	dbSelectArea("AB9")
	dbSetOrder(1)
	lRet := !ChkApontas(cNumOs)
	If !lRet
		HELP(2,"TEMAPONTA",STR0138,STR0139) //"Nใo ้ permitido excluir uma OS com apontamentos!"###"Exclua todos os apontamentos de cada subitem para entใo excluir a OS."
	EndIf
EndIf

If lRet .And. nOperation == MODEL_OPERATION_UPDATE .Or. nOperation == MODEL_OPERATION_INSERT

	aItComVl := {}
	aItSemVl := {}
	For i := 1 To oModelAB8:GetQtdLine()
	
		oModelAB8:GoLine( i )
	
		If !oModelAB8:IsDeleted() 
			If oModelAB8:GetValue("AB8_TOTAL") > 0
				aAdd(aItComVl,oModelAB8:GetValue("AB8_TOTAL"))
			Else
				aAdd(aItSemVl,oModelAB8:GetValue("AB8_TOTAL"))
			EndIf			
		EndIf
	Next i	
	
	// Verifica se houver informado um item com valor total e outro sem valor.
	If Len(aItComVl) > 0 .And. Len(aItSemVl) > 0
		lRet := .F.
		HELP(2,"VALIDACAO",STR0174,"") // "Informe quantidade e valor unitario para todos os produtos."
	EndIf

EndIf

RestArea( aArea )
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} ChkApontas
Checa se existe no banco ou em mem๓ria algum apontamento para a condi็ใo passada.

@param cNumOs O c๓digo da OS. Obrigat๓rio
@param cItem C๓digo do Item a se considerar. Se nใo informado considerarแ todos
				os registros da array
@param cSubIte C๓digo do Subitem a se considerar. Se nใo informado considerarแ
				todos os registros com o c๓digo do item igual a cItem

@return lRet Verdadeiro se existe algum apontamento, falso senใo
@author Thiago Oliveira Santos
@since 28/02/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ChkApontas(cNumOs, cItem, cSubIte)
Local aArea      := GetArea()
Local lRet       := .F.
Local cIdApt     := ""
Local nPos       := 0
Local nPos2      := 0
Local nPosDele   := 0
Default cItem    := ""
Default cSubIte  := ""

If Len(aAptOS) == 0
	//Se nใo houver registros carregados, verifica se foi encontrado algum registro de apontamento para a chave informada
	dbSelectArea("AB9")
	dbSetOrder(1)
	lRet := dbSeek(xFilial("AB9")+cNumOs+cItem+cSubIte)
Else
	cIdApt := cNumOS+"."
	If !Empty(cItem)
		cIdApt += cItem+"."
		If !Empty(cSubIte)
			cIdApt += cSubIte
		EndIf
	EndIf
	//Encontra o primeiro item da matriz que satisfa็a parcialmente a chave
	nPos := aScan(aAptOs,{|n| Left(n[1], Len(cIdApt)) == cIdApt})
	If nPos > 0
		nPosDele := Len(aCabApt)+1
		While nPos <= Len(aAptOs) .And. !lRet
			For nPos2 := 1 to Len(aAptOs[nPos][2])
				If !aAptOs[nPos][2][nPos2][nPosDele] //Verifica se o registro nใo estแ deletado
					//Um registro nใo deletado na matriz implica em retorno = .T. 
					lRet := .T.
					Exit
				EndIf
			Next
			nPos++
		End
	EndIf
EndIf

RestArea( aArea )
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSmDelOS   บAutor  ณRafael Almeida    บ Data ณ  24/07/09     บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ                       
ฑฑบDesc.     ณ Fun็ใo para excluir a ordem de servi็o.                    บฑฑ
ฑฑณ                                                                       ณฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SMOS                                                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function SmDelOS(cNumOs)
Local oModel     := FWLoadModel( "SMOS")
Local aRet       := {}

Private lOsFull     := .F.
Private lIncOS      := .F.
Private lAltOs      := .F.
Private lExcOs      := .F.
Private lIncApt     := .F.
Private lManutOS    := .F.

Private aAptOS      := {}
Private aCabApt     := {}

Private nTotalCli   := 0
Private nTotalFab   := 0
Private nTotalOS    := 0

dbSelectArea("AB6")
dbSetOrder(1)

If dbSeek(xFilial("AB6")+cNumOs) .And. AllTrim(Upper(AB6->AB6_ORIGEM)) == "SM4M010" 

	If AB6->AB6_STATUS$'A'
		oModel:SetOperation( MODEL_OPERATION_DELETE )
		
		// Antes de atribuirmos os valores dos campos temos que ativar o modelo
		oModel:Activate()
		
	
		// Faz-se a valida็ใo dos dados, note que diferentemente das tradicionais "rotinas automแticas"
		// neste momento os dados nใo sใo gravados, sใo somente validados.
		If ( lRet := oModel:VldData() )
	
			// Se o dados foram validados faz-se a grava็ใo efetiva dos dados (commit)
			lRet := oModel:CommitData()
	
		EndIf
		
		If !lRet
			// Se os dados nใo foram validados obtemos a descri็ใo do erro para gerar LOG ou mensagem de aviso
			aRet   := oModel:GetErrorMessage()
		
		EndIf
		
		// Desativamos o Model
		oModel:DeActivate()
	Else
		aRet := {,,,,"VALIDACAO",STR0179,STR0181} //"Nใo ้ possํvel excluir a Ordem de Servi็o.","Ordem de Servi็o nใo estแ com Status em Aberto"
	EndIf
Else
	aRet := {,,,,"VALIDACAO",STR0179,STR0180} //"Nใo ้ possํvel excluir a Ordem de Servi็o.","Ordem de Servi็o nใo oriunda de um Pedido de Venda."
EndIf
	
Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc} ExistPed
Verifica se existe pedido de venda para Ordem de Servi็o
@param cNumOs Numero da Ordem de Servi็o
@return lRet existe pedido de venda  
@author Rafael Santos Machado
@since 11/06/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ExistPed(cNumOS)
Local lRet       := .F.
Local aArea      := GetArea()

dbSelectArea("AB8")
dbSetOrder(1) //AB8_FILIAL+AB8_NUMOS+AB8_ITEM+AB8_SUBITE
lRet := DbSeek(xFilial("AB8")+cNumOS) .And. !Empty(AB8_NUMPV)   

If lRet
	dbSelectArea("SC5")
	dbSetOrder(1) //C5_FILIAL+C5_NUM
	lRet :=DbSeek(xFilial("SC5")+AB8->AB8_NUMPV) .And. !(C5_STATUS $ '7|8')
EndIf

RestArea( aArea )

Return lRet

/*/{Protheus.doc} SmOsAlte
Fun็ใo chama para manuten็ใo de altera็ใo do OS  (aRotina)
@return boolean, .T. sempre para nao fechar a rotina  
@author Bruno Akyo Kubagawa
/*/
Function SmOsAlte()
Local lRet       := .T.
Local lChkPed    := .T.
Local nRet       := 0

If IsInCallStack("SmOsApt") .Or. (lChkPed := ChkOrcPV()) .Or. (AB6->(!Eof()) .And. AllTrim(Upper(AB6->AB6_ORIGEM)) == "SM4M010" .Or. AB6->AB6_STATUS$'A|E|M|V|C|G')
	nRet  := FWExecView('ALTERAR','SMOS', MODEL_OPERATION_UPDATE,,{ || .T. }, { || .T. })
Else
	If !lChkPed
		HELP(2,"VALIDACAO",STR0147,STR0148) // "Ordem de Servico nใo pode ser alterada." ## "Realizar a exclusใo do Pedido de Venda."
	Else
		HELP(2,"VALIDACAO",STR0147,STR0155) // "Ordem de Servico nใo pode ser alterada." ## "Altere o status para 'Aberta'."
	EndIf
EndIf

Return lRet

/*/{Protheus.doc} SmOsDele
Fun็ใo chama para manuten็ใo de exclusใo do OS  (aRotina)
@return boolean, .T. sempre para nao fechar a rotina 
@author Bruno Akyo Kubagawa
/*/
Function SmOsDele()
Local lRet       := .T.
Local nRet       := 0

If ChkOrcPV() .Or. (AB6->(!Eof()) .And. AllTrim(AB6->AB6_ORIGEM) == "SM4M010")
	nRet  := FWExecView('EXCLUIR','SMOS', MODEL_OPERATION_DELETE,,{ || .T. }, { || .T. })
Else
	HELP(2,"VALIDACAO",STR0150,STR0148) // "Ordem de Servico nใo pode ser excluida." ## "Realizar a exclusใo do Pedido de Venda."
EndIf

Return lRet

/*/{Protheus.doc} ChkOrcPV
Verifica se o processo esta na fase de or็amento.
@param cStatus, character, Status do Pedido de Venda/Or็amento
@return boolean, .T. se o pedido nใo esta de acordo com parametro passado 
@author Bruno Akyo Kubagawa
/*/
Static Function ChkOrcPV(cStatus)
Local lRet := .T.
Local aAreaOld   := GetArea()

Default cStatus := "7|8" // Caso o processo nใo esteja na fase de or็amento nใo poderแ alterar a OS

DbSelectArea("SC5")
DbSetOrder(9) // C5_FILIAL+C5_NUMOS

Begin Sequence
If AB6->(!Eof())
	If SC5->(DbSeek(xFilial("SC5")+AB6->AB6_NUMOS))
		While SC5->(!Eof()) .And. SC5->C5_FILIAL == xFilial("SC5") .And. SC5->C5_NUMOS == AB6->AB6_NUMOS
			If !(SC5->C5_STATUS $ cStatus)
				lRet := .F.
				Break
			EndIf
			SC5->(dbSkip())
		EndDo
	EndIf
EndIf
End Sequence

RestArea(aAreaOld)

Return lRet

/*/{Protheus.doc} GravaOrc
Grava็ใo do Or็amento
@param cNumOS, character, C๓digo da Pessoa (Cliente ou fabricante)
@param 	aDeletados, array, Percentual cobrado da Pessoa
@param aItem, array, Numero do or็amento
@param nOpc, numerical, Todos os orcamentos gerados para que seja possivel verifica se para aquela Pessoa foi gerado
@return boolean, .T. se ocorreu certo a grava็ใo do Orcamento
@author Bruno Akyo Kubagawa
/*/
Static Function GravaOrc(cNumOS,aDeletados,aItem,nOpc)
Local lOk        := .T.
Local lRet       := .F.
Local oObjClass  := FISProgress():New()

oObjClass:cCaption	:=	STR0161 // "Atualizando or็amento..."
oObjClass:bFuncProc	:=	{ || lOk := RunProcOS(cNumOS,aDeletados,aItem,nOpc,oObjClass) }
oObjClass:Activate(.T.)
lRet := lOk

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} RunProcOS
Processamento da grava็ใo do or็amento
@param cNumOS, character, C๓digo da Pessoa (Cliente ou fabricante)
@param 	aDeletados, array, Percentual cobrado da Pessoa
@param aItem, array, Numero do or็amento
@param nOperation, numerical, Todos os orcamentos gerados para que seja possivel verifica se para aquela Pessoa foi gerado
@return boolean, .T. se ocorreu certo a grava็ใo do Orcamento
@author Bruno Akyo Kubagawa
/*/
//-------------------------------------------------------------------
Static Function RunProcOS(cNumOS,aDeletados,aItem,nOperation,oProgress)
Local lRet       := .T.
Local nPos       := 0
Local nPercCli   := 0
Local nPercFab   := 0
Local i          := 0
Local nCount     := 0
Local nPosNumSC5 := 0
Local nTotal     := 0
Local nCont      := 0
Local cNum       := ""
Local cCliente   := ""
Local cOrcCli    := ""
Local cFabric    := ""
Local cOrcFab    := ""
Local cNumOrc    := ""
Local cMoedaCor := "1"
Local cWhere     := ""
Local aRet       := {}
Local aDadosSC5  := {}
Local aDadosSC6  := {}
Local aAllOrc    := {}
Local aAutCapa   := {}
Local aAutFin    := {}
Local aOrc       := {}
Local aItemOrc   := {}
Local oLog

Default aDeletados := {}
Default aItem      := {}

dbSelectArea("AA5")
dbSetOrder(1)

dbSelectArea("SF4")
dbSetOrder(1)

dbSelectArea("SB2")
dbSetOrder(1)//B2_FILIAL+B2_CODPROD+B2_LOCAL+B2_LOTE

dbSelectArea("AB7")
dbSetOrder(1)

dbSelectArea("SC5")
dbSetOrder(3)//C5_FILIAL+C5_PESSOA+C5_NUM

dbSelectArea("SC6")
dbSetOrder(5)//C6_FILIAL+C6_NUM+C6_CTRLOS

dbSelectArea("SEA")
dbSetOrder(1)

dbSelectArea("SB1")
dbSetOrder(1)

dbSelectArea("AB8")
dbSetOrder(1) // AB8_FILIAL+AB8_NUMOS+AB8_ITEM+AB8_SUBITE

If AB8->(DbSeek(xFilial("AB8")+cNumOS))

	While AB8->(!Eof()) .And. cNumOS ==  AB8->AB8_NUMOS

		// Busca o tipo de servi็o
		AA5->(dbSeek(xFilial("AA5")+AB8->AB8_CODSER))

		// Dados do Cliente
		cCliente := AB6->AB6_CODCLI
		nPercCli := AA5->AA5_PRCCLI/100
		cOrcCli := ""
		
		RecLock("AB8",.F.)
		If nPercCli > 0
			TrataOrc(cCliente,nPercCli,@cOrcCli,@aOrc,@aItemOrc,@aItem)
			AB8->AB8_NUMPV := cOrcCli
			If nPercCli == 1 .And. !Empty(AB8->AB8_NUMPVF)// Caso o percentual seja total do cliente, o campo do fabricante deve ficar vazio
				// Armazena os or็amentos gerados pelo fabricante quando esta sendo cobrado 100 do cliente
				If (nPos := aScan(aDeletados,{|X| AllTrim(Upper(X[1])) == AllTrim(Upper(AB8->AB8_NUMPVF)) })) == 0
					aAdd(aDeletados,{AB8->AB8_NUMPVF,{AB8->AB8_NUMOS+AB8->AB8_ITEM+AB8->AB8_SUBITE}})
				Else
					aAdd(aDeletados[nPos][2],AB8->AB8_NUMOS+AB8->AB8_ITEM+AB8->AB8_SUBITE)
				EndIf
				AB8->AB8_NUMPVF := ""
			EndIf
		EndIf

		// Dados do Fabricante
       	cFabric :=  Posicione( "AB7",1,AB8->AB8_NUMOS+AB8->AB8_ITEM,"AB7->AB7_CODFAB")
		nPercFab := AA5->AA5_PRCFAB/100
		cOrcFab := ""

		If nPercFab > 0
			TrataOrc(cFabric,nPercFab,@cOrcFab,@aOrc,@aItemOrc,@aItem)
			AB8->AB8_NUMPVF := cOrcFab
			If nPercFab == 1 .And. !Empty(AB8->AB8_NUMPV)// Caso o percentual seja total do cliente, o campo do fabricante deve ficar vazio
				// Armazena os or็amentos gerados do cliente quando esta cobrando 100 do fabricante
				If (nPos := aScan(aDeletados,{|X| AllTrim(Upper(X[1])) == AllTrim(Upper(AB8->AB8_NUMPV)) })) == 0
					aAdd(aDeletados,{AB8->AB8_NUMPV,{AB8->AB8_NUMOS+AB8->AB8_ITEM+AB8->AB8_SUBITE}})
				Else
					aAdd(aDeletados[nPos][2],AB8->AB8_NUMOS+AB8->AB8_ITEM+AB8->AB8_SUBITE)
				EndIf
				AB8->AB8_NUMPV := ""
			EndIf
		EndIf

		AB8->AB8_TIPO	:= "2"

		MsUnLock()

		AB8->(DbSkip())
	EndDo
EndIf

// Agrupa os subitens conforme o or็amento gerado
For i := 1 To Len(aOrc)
	cNumOrc := aOrc[i][1]
	aDadosSC5 := aOrc[i][2]
	aDadosSC6 := {}
	nPos := aScan(aItemOrc,{|X| AllTrim(Upper(X[1])) == AllTrim(Upper(cNumOrc))})
	While nPos > 0
		aAdd(aDadosSC6,aItemOrc[nPos][2])
		aDel(aItemOrc,nPos)
		aSize(aItemOrc,Len(aItemOrc) - 1)
		nPos := aScan(aItemOrc,{|X| AllTrim(Upper(X[1])) == AllTrim(Upper(cNumOrc))})
	EndDo
	aAdd(aAllOrc,{cNumOrc,aDadosSC5,aDadosSC6})
Next

// Gravando o or็amento
oLog := Logger():New( STR0177 ) //"Or็amento"
nTotal := Len(aAllOrc)  + Len(aDeletados) 
oProgress:Set1Progress(nTotal)
For i := 1 To Len(aAllOrc)
	nCont++
	If ( nPosNumSC5 := aScan( aAllOrc[i][2], { |x| AllTrim( x[1] ) ==  "C5_NUM" } ) ) > 0
		cNum := aAllOrc[i][2][nPosNumSC5][2]
	EndIf
	oProgress:Inc1Progress(STR0163+AllTrim(cNum),Str(nTotal,15, 0)+"/"+Str(nCont,15, 0) ) // "Or็amento: " 
	aAutFin := {}
	aAdd( aAutFin, { 'FIN_COND'   , AB6->AB6_CONPAG } )
	aAdd( aAutFin, { 'FIN_CODCAT' , AB6->AB6_CODCAT} )
	aAdd( aAutFin, { 'FIN_MOEDA'  , cMoedaCor } )
	GrvOrc(aAllOrc[i][2],aAllOrc[i][3],aAutFin,,@oLog,@oProgress)
Next

// Verifica se ficou gravado algum or็amento vinculado a Ordem de servi็o, quando se coloca o percentual inteiro pra o cliente ou fabricante,
// desde que tenha gerado para os dois. Por exemplo: caso esteja 50% para o cliente e 50% para o fabricante, e alterando o percentual de 100 %
// para o cliente, deletar o or็amento gerado pelo fabricante
// Verificar se ao deletar um subitem, se o mesmo esta vinculado somente a um unico or็amento
For i := 1 To Len(aDeletados)
	cNumOrc := aDeletados[i][1]
	nCont++
	If aScan(aAllOrc, { |X| AllTrim(Upper(X[1])) == AllTrim(Upper(cNumOrc)) } )  == 0
	
		nCount := 0
		cWhere :=  "C6_FILIAL == ?xFilial('SC6')? .And. C6_NUM == '"+cNumOrc+"'"
		aRet := XSELECT #(C6_NUM), #(C6_ITEM), #(Recno()) ;
					FROM (TAB SC6 WHERE &cWhere) ;
					COUNT TO nCount

		If nCount == Len(aDeletados[i][2])
			oProgress:Inc1Progress(STR0163+AllTrim(cNumOrc),Str(nTotal,15, 0)+"/"+Str(nCont,15, 0)) // "Or็amento: " 
			aAutCapa := {{"C5_FILIAL" , xFilial("SC5")},{"C5_NUM" , cNumOrc}}
			GrvOrc(aAutCapa,{},{},.T.,@oLog,@oProgress)
		EndIf

	EndIf
Next

// Verifica se existe algum or็amento gerado, porem nใo contem mais na Ordem de Servi็o
nCount := 0
cWhere :=  "C5_FILIAL == ?xFilial('SC5')? .And. C5_NUMOS == '"+cNumOS+"'"
aRet := XSELECT #(C5_NUM), #(C5_NUMOS), #(Recno()) ;
		FROM (TAB SC5 WHERE &cWhere) ;
		COUNT TO nCount
If nCount > 0
	For i := 1 To Len(aRet)
		If aScan(aAllOrc, { |X| AllTrim(Upper(X[1])) == AllTrim(Upper(aRet[i][1])) } )  == 0
			oProgress:Inc1Progress(STR0163+AllTrim(aRet[i][1]),Str(nTotal+nCount,15, 0)+"/"+Str(nCont,15, 0)) // "Or็amento: " 
			aAutCapa := {{"C5_FILIAL" , xFilial("SC5")},{"C5_NUM" , aRet[i][1]}}
			GrvOrc(aAutCapa,{},{},.T.,@oLog,@oProgress)
		EndIf
	Next
EndIf


oLog:Show()
oLog:Finalize()
oProgress:Close()

If !lRet
	RollBackSx8()
EndIf
	
Return lRet



//-------------------------------------------------------------------
/*/{Protheus.doc} TrataOrc
Tratamento dos dados para gera็ใo do or็amento
@param cPessoa, character, C๓digo da Pessoa (Cliente ou fabricante)
@param 	nPercent, numerical, Percentual cobrado da Pessoa
@param cNumPV, character, Numero do or็amento
@param aOrcam, array, Todos os orcamentos gerados para que seja possivel verifica se para aquela Pessoa foi gerado
@param aOrcItem, array, Todos os itens dos or็amentos
@param aPesNum, array,Or็amentos ja gerados para o subitem
@author Bruno Akyo Kubagawa
/*/
//-------------------------------------------------------------------
Static Function TrataOrc(cPessoa,nPercent,cNumPV,aOrcam,aOrcItem,aPesNum)
Local lQuebra    := GetMv("MV_QUBRAOS",.F.) // Quando o parametro MV_QUBRAOS estiver com o conteudo .T., realizar a quebra da Ordem de Servi็o, 
											//com o objetivo de separar os subitens, o que for mercadoria e o que 
											//for servi็o, para que possa ser alterado a especie na nota da fatura.
Local lServ      := .F.
Local cEspecie   := "RPS"
Local nPos       := 0
Local nQuant     := 0
Local nVlTot     := 0

Default nPercent   := 0

	nQuant := AB8->AB8_QUANT * nPercent
	nVlTot := AB8->AB8_VUNIT * nQuant

	// Busca a TES cadastrada no Tipo de Servi็o
	SF4->(dbSeek(xFilial("SF4")+AA5->AA5_TES))
	// Busca os saldos fisico e financeiro
	SB2->(dbSeek(xFilial("SB2")+AB8->AB8_CODPRO+AB8->AB8_LOCAL+AB8->AB8_LOTE))
	//  Busca os decricao generica do produto
	SB1->(dbSeek(xFilial("SB1")+AB8->AB8_CODPRO))

	// Verifica se o sutitem ้ mercadoria ou servi็o
	If lQuebra
		lServ := SB1->B1_TIPO $ "6|7"
		If lServ
			cEspecie := "RPS"
		Else
			cEspecie := "SPED"
		EndIf
	EndIf
	
	// Caso tenha percentual
	If nPercent > 0
		// Localiza o or็amento gerado para os itens ja processados
		If (nPos := aScan(aPesNum,{|X| AllTrim(Upper(X[1])) == AllTrim(Upper(cPessoa))  })) > 0 // Caso tenha encontrado a pessoa
			If lQuebra
				If lServ // Se for servico
					cNumPV := aPesNum[nPos][2] // Armazena o mesmo Or็amento que foi gerado para os servi็os
				Else
					cNumPV := aPesNum[nPos][3] // Armazena o mesmo Or็amento que foi gerado para as mercadorias
				EndIf
			Else
				cNumPV := aPesNum[nPos][2] // Armazena o mesmo Or็amento que foi gerado para tanto para o servico como mercadoria
			EndIf
		EndIf
			
		// Caso ja tenha gerado um Or็amento para a pessoa tanto na altera็ใo como na inclusใo da OS
		// Verificando se o codigo do or็amento esta preenchido, com a finalidade de atualizar os dados do or็amento com os da OS na altera็ใo
		If !Empty(cNumPV)
			If aScan(aOrcam,{|X| AllTrim(Upper(X[1])) == AllTrim(Upper(cNumPV))}) == 0
				aAdd(aOrcam,{cNumPV,{{"C5_NUM"    ,cNumPV},;
										{"C5_TIPO"    ,"1"},;
										{"C5_PESSOA" ,cPessoa},;
									 	{"C5_EMISSAO",dDataBase()},;
									 	{"C5_COND"   ,AB6->AB6_CONPAG},;
									 	{"C5_STATUS"  ,"7"},;
									 	{"C5_TABELA" ,AB6->AB6_TABELA},;
									 	{"C5_ORIGEM"  ,"S"},;
									 	{"C5_ESPECIE",cEspecie},;
									 	{"C5_NUMOS"  ,AB6->AB6_NUMOS}}})
			EndIf
		// Caso nใo tenha gerado o codigo do or็amento e tenha percentual do subItem
		Else
			// Gera uma sequencia para o subitem
			cNumPV := GetSx8Num("SC5","C5_NUM")
			If __lSX8
				ConfirmSx8()
			EndIf
			// Armazena o or็amento
			If aScan(aOrcam,{|X| AllTrim(Upper(X[1])) == AllTrim(Upper(cNumPV))}) == 0
				aAdd(aOrcam,{cNumPV,{{"C5_FILIAL"  ,xFilial("SC5")},;
										{"C5_NUM"     ,cNumPV},;
										{"C5_TIPO"    ,"1"},;
										{"C5_PESSOA"  ,cPessoa},;
										{"C5_EMISSAO" ,dDataBase()},;
										{"C5_REVENC"  ,"1"},;
										{"C5_COND"    ,AB6->AB6_CONPAG},;
										{"C5_STATUS"  ,"7"},;
										{"C5_TABELA"  ,AB6->AB6_TABELA},;
										{"C5_ORIGEM"  ,"S"},;
										{"C5_ESPECIE" ,cEspecie},;
										{"C5_NUMOS"   ,AB6->AB6_NUMOS},;
										{"C5_MENNOTA" ,POSICIONE("SA1",1,cPessoa,"A1_MENNOTA")},;
										{"C5_MENPAD1" ,POSICIONE("SA1",1,cPessoa,"A1_MENPAD1")},;
										{"C5_MENPAD2" ,POSICIONE("SA1",1,cPessoa,"A1_MENPAD2")},;
										{"C5_MENPAD3" ,POSICIONE("SA1",1,cPessoa,"A1_MENPAD3")},;
										{"C5_MENPAD4" ,POSICIONE("SA1",1,cPessoa,"A1_MENPAD4")},;
										{"C5_MENPAD5" ,POSICIONE("SA1",1,cPessoa,"A1_MENPAD5")},;
										{"C5_TPFRETE" ,POSICIONE("SA1",1,cPessoa,"A1_TPFRETE")}}})
			EndIf
			
		EndIf

		// Armazena o codigo do orcamento para agrupado quando ้ servi็o ou mercadoria
		If lQuebra
			If (nPos := aScan(aPesNum,{|X| AllTrim(Upper(X[1])) == AllTrim(Upper(cPessoa)) })) == 0
				If lServ // Se for servico
					aAdd(aPesNum,{cPessoa,cNumPV,""}) // Armazena o mesmo Or็amento que foi gerado para os servi็os
				Else
					aAdd(aPesNum,{cPessoa,"",cNumPV}) // Armazena o mesmo Or็amento que foi gerado para as mercadorias
				EndIf
			Else
				If lServ // Se for servico
					aPesNum[nPos][2] := cNumPV // Armazena o mesmo Or็amento que foi gerado para os servi็os
				Else
					aPesNum[nPos][3] := cNumPV // Armazena o mesmo Or็amento que foi gerado para as mercadorias
				EndIf
			EndIf
		Else
			If (nPos := aScan(aPesNum,{|X| AllTrim(Upper(X[1])) == AllTrim(Upper(cPessoa)) })) == 0
				aAdd(aPesNum,{cPessoa,cNumPV,""}) // Armazena o mesmo Or็amento que foi gerado para os servi็os
			Else
				aPesNum[nPos][2] := cNumPV // Armazena o mesmo Or็amento que foi gerado para os servi็os
			EndIf
		EndIf

		aAdd(aOrcItem,{cNumPV,{  {"C6_QTDFAT" , 0} ,;
									{"C6_CODPROD", AB8->AB8_CODPRO} ,;
									{"C6_DESCRI" , AB8->AB8_DESPRO} ,;
									{"C6_QUANT"  , nQuant} ,;
									{"C6_PRCUNI" , AB8->AB8_VUNIT} ,;
									{"C6_TOTAL"  , nVlTot} ,;
									{"C6_CODCAT" , AA5->AA5_CODCAT} ,;
									{"C6_TES"    , AA5->AA5_TES} ,;
									{"C6_LOCAL"  , AB8->AB8_LOCAL} ,;
									{"C6_CODUM"  , SB1->B1_CODUM} ,;
									{"C6_QATU"   , SB2->B2_QATU} ,;
									{"C6_CTRLOS" , AB8->AB8_NUMOS+AB8->AB8_ITEM+AB8->AB8_SUBITE} ,;
									{"C6_SEGUM"  , SB1->B1_SEGUM} ,;
									{"C6_UNSVEN" , Iif(Empty(SB1->B1_SEGUM),0,SMConvUM(AB8->AB8_CODPRO,nQuant,"2"))} ,;
									{"C6_ENTREG" , AB8->AB8_ENTREG},;
									{"C6_LOCAL"  , AB8->AB8_LOCAL} ,;
									{"C6_LOTE"   , AB8->AB8_LOTE},;
									{"C6_DFABRI" , AB8->AB8_DFABRI},;
									{"C6_DVALID" , AB8->AB8_DVALID}}})
	EndIf
	
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} GrvOrc
Grava็ใo do Or็amento
@author Bruno Akyo Kubagawa
/*/
//-------------------------------------------------------------------
Static Function GrvOrc(aCpoMaster,aCpoDetail,aCpoFin,lDel, oLog, oProgress)
Local lRet       := .T.
Local lAchou     := .T.
Local oMdl, oAuxSC5, oStrSC5, oAuxSC6, oStrSC6, oAuxFin, oStrFin, oAuxSEA
Local cNum       := ""
Local cItem      := ""
Local cPessoa    := ""
Local cAtual     := ""
Local aStrSC5    := {}
Local aStrSC6    := {}
Local aStrFin    := {}
Local aColSC6    := {}
Local aAtual     := {}
Local i          := 0
Local j          := 0
Local nI         := 0
Local nJ         := 0
Local nPos       := 0
Local nOpc       := 0
Local nItErro    := 0
Local nItem      := 0
Local nPosNumSC5 := 0
Local nPosItEst  := 0
Local nPosCTRLOS := 0
Local nPosProd   := 0
Local nPosCli    := 0
Local nPosPes    := 0
Local nPosTab    := 0
Local nPosDtEm   := 0
Local nPosNumOS  := 0
Default lDel      := .F.
Default oLog := Logger():New( STR0177 ) // "Or็amento"

Private aRelImp    := {}//MaFisRelImp("",{"SC5","SC6"})
Private aNfvRetIr  := {}//Variแvel  usada no SmallXFis para calcular o acumulado de IR. Rafael Almeida 05/01/2010
Private aNFBasRet	 := {}//Variแvel  usada no SmallXFis para calcular o acumulado de PIS/COFINS/CSLL. Rafael Almeida 05/01/2010
Private bDoRefresh := {|| }
Private bRefresh   := {|| (A010Refresh()),Eval(bDoRefresh)}	//Efetua o Refresh da NF
Private lSMOS     := .T.
Private aHeadSDE := CriaAhead("SDE","DE_CUSTO1/DE_CUSTO2/DE_CUSTO3/DE_CUSTO4/DE_CUSTO5")
Private aColsSDE := {} 
Private cRotina  :="Orc"


dbSelectArea("SC5")
dbSelectArea("SC6")
dbSetOrder(5)//C6_FILIAL+C6_NUM+C6_CTRLOS
dbSelectArea("SA1")
dbSetOrder(1)

If ( nPosNumSC5 := aScan( aCpoMaster, { |x| AllTrim( x[1] ) ==  "C5_NUM" } ) ) > 0
	cNum := aCpoMaster[nPosNumSC5][2]
	SC5->(dbSetOrder(1))//C5_FILIAL+C5_NUM
	If !lDel
		If SC5->(DbSeek(xFilial("SC5")+cNum))
			nOpc := 4
		Else
			nOpc := 3
		EndIf
	Else
		If SC5->(DbSeek(xFilial("SC5")+cNum))
			nOpc := 5
		Else
			lAchou := .F.
			lRet := .F.
		EndIf
	EndIf
EndIf

oMdl := FWLoadModel( 'SM4M010' )
oMdl:SetOperation( nOpc )
oMdl:Activate()
oAuxSC5 := oMdl:GetModel( 'SC5MASTER' )
oStrSC5 := oAuxSC5:GetStruct()
aStrSC5 := oStrSC5:GetFields()

If nOpc == 3
		 
	For nI := 1 To Len( aCpoMaster )
		If ( nPos := aScan( aStrSC5, { |x| AllTrim( x[3] ) ==  AllTrim( aCpoMaster[nI][1] ) } ) ) > 0
			If !(oAuxSC5:SetValue(aCpoMaster[nI][1], aCpoMaster[nI][2]))
				lRet    := .F.
				Exit
			EndIf
		EndIf
	Next
	If lRet .And. (nPosNumSC5 := aScan( aStrSC5, { |x| AllTrim( x[3] ) == "C5_NUM"} ) ) > 0
		oAuxSC5:aDataModel[1][nPosNumSC5][2] :=  cNum
		oAuxSC5:aDataModel[1][nPosNumSC5][3] :=  .T.
	EndIf
ElseIf nOpc == 4
	If (nPosPes := aScan( aCpoMaster, { |x| AllTrim( x[1] ) ==  "C5_PESSOA" } )) > 0 .And. ; 
		(nPos := aScan( aStrSC5, { |x| AllTrim( x[3] ) ==  "C5_PESSOA"  } ) ) > 0
		If !(oAuxSC5:SetValue(aCpoMaster[nPosPes][1], aCpoMaster[nPosPes][2]))
			lRet    := .F.
		EndIf
	EndIf	

	If (nPosDtEm := aScan( aCpoMaster, { |x| AllTrim( x[1] ) ==  "C5_EMISSAO" } )) > 0 .And.; 
		(nPos := aScan( aStrSC5, { |x| AllTrim( x[3] ) ==  "C5_EMISSAO"  } ) ) > 0
		If !(oAuxSC5:SetValue(aCpoMaster[nPosDtEm][1], aCpoMaster[nPosDtEm][2]))
			lRet    := .F.
		EndIf
	EndIf	

	If (nPosTab := aScan( aCpoMaster, { |x| AllTrim( x[1] ) ==  "C5_TABELA" } )) > 0 .And.;
		(nPos := aScan( aStrSC5, { |x| AllTrim( x[3] ) ==  "C5_TABELA"  } ) ) > 0
		If !(oAuxSC5:SetValue(aCpoMaster[nPosTab][1], aCpoMaster[nPosTab][2]))
			lRet    := .F.
		EndIf
	EndIf
	
	If (nPosNumOS := aScan( aCpoMaster, { |x| AllTrim( x[1] ) ==  "C5_NUMOS" } )) > 0 .And.;
		(nPos := aScan( aStrSC5, { |x| AllTrim( x[3] ) ==  "C5_NUMOS"  } ) ) > 0
		oAuxSC5:LoadValue(aCpoMaster[nPosNumOS][1], aCpoMaster[nPosNumOS][2])
	EndIf
			
EndIf

If lRet .And. nOpc <> 5
	If (nPosCli := aScan( aStrSC5, { |x| AllTrim( x[3] ) == "C5_PESSOA"} ) ) > 0
		cPessoa := oAuxSC5:aDataModel[1][nPosCli][2]
	EndIf

	oAuxSC6 := oMdl:GetModel( 'SC6DETAIL' )
	oStrSC6 := oAuxSC6:GetStruct()
	aStrSC6 := oStrSC6:GetFields()
	
	nPosItEst := aScan(aStrSC6,{|X| Alltrim(X[3]) == "C6_ITEM"})
	nPosCTRLOS := aScan( aStrSC6, { |x| AllTrim( x[3] ) ==  "C6_CTRLOS" } )
	nPosProd := aScan( aStrSC6, { |x| AllTrim( x[3] ) ==  "C6_CODPROD" } )
	nItErro  := 0
	
	aColSC6 := aClone(oAuxSC6:aCols)
	
	SC6->(dbSetOrder(5))
	oProgress:Set2Progress(Len( aCpoDetail ))
	For nI := 1 To Len( aCpoDetail )
		oProgress:Inc2Progress(STR0176,Str(Len( aCpoDetail ),15, 0)+"/"+Str(nI,15,0)) //"Atualizando item or็amento..." 
		cTrlOS := ""
		If ( nPos := aScan( aCpoDetail[nI], { |x| AllTrim( x[1] ) ==  "C6_CTRLOS" } ) ) > 0
			cTrlOS := aCpoDetail[nI][nPos][2]
		EndIf			

		lAltItem := !Empty(cTrlOS) .And. SC6->(DbSeek(xFilial("SC6")+cNum+cTrlOS))
		If lAltItem
           	If ( nPos := aScan( aCpoDetail[nI], { |x| AllTrim( x[1] ) ==  "C6_CODPROD" } ) ) > 0
				aAdd(aAtual,{4,aCpoDetail[nI][nPos][2]})
			Endif

            For j := 1 To Len(aColSC6)
	            If AllTrim(aColSC6[j][nPosCTRLOS]) == AllTrim(cTrlOS)
	            	aDel(aColSC6,j)
	            	aSize(aColSC6,Len(aColSC6)-1)
	            	Exit
	            EndIf
            Next

			For i := 1 To Len(oAuxSC6:aCols)
				// Posiciona no item certo do objeto
				If AllTrim(oAuxSC6:aCols[i][nPosCTRLOS]) == AllTrim(cTrlOS)
					cItem := oAuxSC6:aCols[i][nPosItEst] 
					nItem := i
					Exit
				EndIf
			Next
			oAuxSC6:GoLine(nItem)
		Else
           	If ( nPos := aScan( aCpoDetail[nI], { |x| AllTrim( x[1] ) ==  "C6_CODPROD" } ) ) > 0
				aAdd(aAtual,{3,aCpoDetail[nI][nPos][2]})
			Endif

			If oAuxSC6:GetQtdLine() != 1 .Or. !Empty(oAuxSC6:GetValue("C6_CODPROD"))
				// Caso tenha mais itens no vetor do que no model
				oAuxSC6:GoLine(Len(oAuxSC6:aCols))
				nItErro := oAuxSC6:AddLine()
				oAuxSC6:GoLine(Len(oAuxSC6:aCols))
			Else
				nItErro := 1
			EndIf
			cItem := StrZero(Len(oAuxSC6:aCols),2)
		EndIf

		// Na inclusใo de um item no or็amento colocar no campo C6_ITEM a ordem de acordo com a quantidade do aCpoDetail
		If  !lAltItem .And. nPosItEst > 0 .And. ValType(oAuxSC6:aCols) == "A"
			nItem := Len(oAuxSC6:aCols)
			
			// Cenario em que o or็amento possui dois itens, porem a sequencia ้ 02 e 03.
			// Assim quando adicionar uma nova linha a sequencia nใo serแ 03 e sim 04.
			If !Empty(cItem) .And. nItem > 1 .And. Val(cItem) >= Len(oAuxSC6:aCols)
				nItem := Val(oAuxSC6:aCols[Len(oAuxSC6:aCols)-1][nPosItEst])
				nItem +=1
			EndIf
			oAuxSC6:aCols[Len(oAuxSC6:aCols)][nPosItEst] := StrZero(nItem,2)
			oAuxSC6:aDataModel[Len(oAuxSC6:aCols)][1][2][nPosItEst] := .T.
		EndIf

		For nJ := 1 To Len( aCpoDetail[nI] )
			If ( nPos := aScan( aStrSC6, { |x| AllTrim( x[3] ) ==  AllTrim( aCpoDetail[nI][nJ][1] ) } ) ) > 0
				If !(oAuxSC6:SetValue(aCpoDetail[nI][nJ][1], aCpoDetail[nI][nJ][2]))
					lRet    := .F.
					nItErro := nI
					Exit
				EndIf
			EndIf
		Next

		If !lRet
			Exit
		EndIf
	Next
	
	If lRet
		SC6->(dbSetOrder(5))
		For nI := 1 To Len(aColSC6)
			cTrlOS := aColSC6[nI][nPosCTRLOS]
			If SC6->(DbSeek(xFilial("SC6")+cNum+cTrlOS))
				For i := 1 To Len(oAuxSC6:aCols)
					// Posiciona no item certo do objeto
					If (AllTrim(oAuxSC6:aCols[i][nPosCTRLOS]) == AllTrim(cTrlOS))
						nItem := i
						Exit
					EndIf
				Next
				oAuxSC6:GoLine(nItem)
				
				If nPosProd > 0
					aAdd(aAtual,{5,oAuxSC6:aCols[i][nPosProd]})
				EndIf

				If !oAuxSC6:DeleteLine()
					lRet := .F.
					nItErro := i
					Exit
				EndIf
			EndIf
		Next
	EndIf

EndIf

If lRet .And. nOpc <> 5
	oAuxFin := oMdl:GetModel("SC5FINANC")
	oStrFin := oAuxFin:GetStruct()
	aStrFin := oStrFin:GetFields()
	For nI := 1 To Len( aCpoFin )
		// Verifica se os campos passados existem na estrutura do cabe็alho
		If ( nPos := aScan( aStrFin, { |x| AllTrim( x[3] ) ==  AllTrim( aCpoFin[nI][1] ) } ) ) > 0
			// ศ feita a atribuicao do dado aos campo do Model do cabe็alho
			If Alltrim(oAuxFin:GetValue(aCpoFin[nI][1])) != aCpoFin[nI][2] .And. !oAuxFin:SetValue(aCpoFin[nI][1], aCpoFin[nI][2])
				// Caso a atribui็ใo nใo possa ser feita, por algum motivo (valida็ใo, por exemplo)
				// o m้todo SetValue retorna .F.
				lRet    := .F.
				Exit
			EndIf
		EndIf
	Next
EndIf

If lRet
	// Faz-se a valida็ใo dos dados, note que diferentemente das tradicionais "rotinas automแticas"
	// neste momento os dados nใo sใo gravados, sใo somente validados.
	If ( lRet := oMdl:VldData() )
		// Se o dados foram validados faz-se a grava็ใo efetiva dos dados (commit)
		lRet := oMdl:CommitData()
	EndIf
EndIf

If !lRet 
	If lAchou
		// Se os dados nใo foram validados obtemos a descri็ใo do erro para gerar LOG ou mensagem de aviso
		aErro   := oMdl:GetErrorMessage()
		oLog:Put(STR0167,STR0163 + AllTrim(cNum)) // "Inconsistencia" ### "Or็amento: "
		oLog:Put(STR0167,STR0178 + AllTrim(Str(nItErro))) // "Inconsistencia" ### "Item: "
		oLog:Put(STR0167,STR0168 + AllTrim(aErro[6])) // "Inconsistencia" ### "Erro: "
		oLog:Put(STR0167,STR0169 + AllTrim(aErro[7])) //"Inconsistencia" ### "Solu็ใo: "
	Else
		oLog:Put(STR0169,STR0173 + AllTrim(cNum)) // "Inconsistencia" ### ""Na exclusใo da Ordem de Servi็o nใo foi encontrado o or็amento: ": "
	EndIf 
Else
	If nOpc == 3
		cAtual := ""
		For i := 1 To Len(aAtual)
			If aAtual[i][1] == 3
				cAtual += STR0164 + AllTrim(aAtual[i][2]) + " ("+STR0162+")" + CRLF // Incluํdo ### "	 - SubItem: " ### Incluํdo
			ElseIf aAtual[i][1] == 4
				cAtual += STR0164 + AllTrim(aAtual[i][2]) + " ("+STR0165+")" + CRLF // Incluํdo ### "	 - SubItem: " ### Atualizado
			Else
				cAtual += STR0164 + AllTrim(aAtual[i][2]) + " ("+STR0166+")" + CRLF // Incluํdo ### "	 - SubItem: " ### Excluํdo
			EndIf
		Next
		oLog:Put(STR0162,STR0163  + AllTrim(cNum) + CRLF + STR0170  + AllTrim(cPessoa) + CRLF + cAtual) // "Incluํdo" ### "Or็amento: " 
	ElseIf nOpc == 4
		cAtual := ""
		For i := 1 To Len(aAtual)
			If aAtual[i][1] == 3
				cAtual += STR0164 + AllTrim(aAtual[i][2]) + " ("+STR0162+")" + CRLF // Atualizado ### " - SubItem: " ### Incluํdo
			ElseIf aAtual[i][1] == 4
				cAtual += STR0164 + AllTrim(aAtual[i][2]) + " ("+STR0165+")" + CRLF // Atualizado ### " - SubItem: " ### Atualizado
			Else
				cAtual += STR0164 + AllTrim(aAtual[i][2]) + " ("+STR0166+")" + CRLF // Atualizado ### " - SubItem: " ### Excluํdo
			EndIf
		Next
		oLog:Put(STR0165,STR0163 + AllTrim(cNum) + CRLF + STR0170  + AllTrim(cPessoa) + CRLF + cAtual) // "Atualizado" ### "Or็amento: "
	ElseIf nOpc == 5
		oLog:Put(STR0166,STR0163 + AllTrim(cNum)) // "Excluํdo" ### "Or็amento: "
	EndIf
EndIf

// Desativamos o Model
oMdl:DeActivate()

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} VldCliente
Valida็ใo do cliente na OS (inadimplente ou com limite de cr้dito)
@param cPessoa, character, Codigo da pessoa
@param cTipo, character, Tipo da Pessoa
@return boolean, false para se a pessoa informada estแ inadimplente ou limite de credito 
@author Bruno Akyo Kubagawa
/*/
//-------------------------------------------------------------------
Function VldCliente(cPessoa,cTipo)
Local nValTot    := 0
Local nValLim    := 0
Local lRet       := .T.
Local cCampo     := ReadVar()
Local aArea      := GetArea()
Default cPessoa    := &(cCampo)
Default cTipo      := "1"

lRet := VldPessoaTp(cPessoa,"C",cTipo)
lRet := lRet .And. FValPesAti(cCampo)
If lRet .And. POSICIONE("SA1",1,cPessoa,"A1_CREDITO") == "S" 
	nValTot := M010CalcCR(cPessoa) //Calcula Valor Total - Contas a Receber
	nValTot += M010CalcPV(cPessoa) //Calcula Valor Total - PV
	nValLim := POSICIONE("SA1",1,cPessoa,"A1_LIMCRED")
	If nValTot > nValLim //limite > valor em aberto + nota
		// STR0156 "Limite de Cr้dito"
		// STR0157 "A Pessoa nใo possui cr้dito para efetuar a opera็ใo. O Limite de Cr้dito da Pessoa ้ R$ "
		// STR0158 " e o valor em aberto da Pessoa ้ R$ "
		HELP(2,"CREDITO",STR0157+AllTrim(Transform(nValLim,"@E 99,999,999,999.99"))+STR0158+AllTrim(Transform(nValTot,"@E 99,999,999,999.99")),STR0156)
		lRet := .F.
	EndIf
EndIf

If lRet
	lRet := !isInadi(cPessoa,,.T.)
EndIf

Return lRet

/*/{Protheus.doc} SmOsVisPed
Visualiza os Pedidos a partir do browse
@return boolean, .T. sempre para nao fechar a rotina  
@author Bruno Akyo Kubagawa
/*/
Function SmOsVisPed()
Local lRet       := .T.
Local aArea      := GetArea()

If !ShowPed(AB6->AB6_NUMOS)
	HELP(2,"VALIDACAO",STR0050,STR0051)  //"Nใo exite pedido de venda  gerado para a O.S. posicionada."###"Verifique a O.S. selecionada."
	lRet := .F.
EndIf

RestArea( aArea )
Return lRet

/*/{Protheus.doc} SMOSPedido
Visualiza os or็amentos/pedidos vinculados a Ordem de Servi็o.
@param oView, object, Objeto da View
@author Bruno Akyo Kubagawa
@since 12/08/2011
@version 1.0
/*/
Static Function SMOSPedido(oView)
Local aArea      := GetArea()
Local oModel 	 := oView:GetModel()       
Local cNumOs     := ""

cNumOs := oModel:GetValue("AB6MASTER","AB6_NUMOS")
If !ShowPed(cNumOs)
	HELP(2,"VALIDACAO",STR0050,STR0051)  //"Nใo exite pedido de venda  gerado para a O.S. posicionada."###"Verifique a O.S. selecionada."
EndIf

RestArea( aArea )
Return Nil

/*/{Protheus.doc} ShowPed
Apresenta os Or็amentos/Pedidos de Venda vinculados da Ordem de Servi็o
@param cNumOs, character, Numero da Ordem de Servi็o
@author Bruno Akyo Kubagawa
@since 12/08/2011
@version 1.0
/*/
Static Function ShowPed(cNumOs)
Local lRet       := .T.
Local aCpos      := {}
Local aCampos    := {}
Local aDados
Local aSize
Local oMark
Local oWorkTable
Local oBrowse

aDados := GetOrcPv(cNumOs)

If !Empty(aDados)

	aCampos := {"Numero","Pessoa","Nome","Status"}

	aSize := MSADVSize()
	Define MsDialog oDlg Title STR0182 From aSize[7],00 To aSize[6],aSize[5]  OF oMainWnd Pixel // "Or็amento/Pedido de venda"   
	
	   	oBrowse := TWBrowse():New(oDlg:nTop,oDlg:nLeft,oDlg:nBottom,oDlg:nRight,,aCampos,{20,15,50,50},oDlg,,,,,,,,,,,,.F.,,.T.,,.F.,,, )   
		oBrowse:SetArray(aDados)    
      	oBrowse:bLDblClick := {|| VisOrc(aDados[oBrowse:nAT][1]) }  
		oBrowse:bLine := {|| aDados[oBrowse:nAT] }
		oBrowse:bChange := { || oDlg:Refresh()} 

	Activate MsDialog oDlg On Init (EnchoiceBar(oDlg,{|| oDlg:End()},{||oDlg:End()},,)) Center

Else
	lRet := .F.	
EndIf

Return lRet

/*/{Protheus.doc} GetOrcPv
Busca os or็amentos/pedidos vinculados a Ordem de Servi็o.
@param cNumOs, character, Numero da Ordem de Servi็o
@author Bruno Akyo Kubagawa
@since 12/08/2011
@version 1.0
/*/
Static Function GetOrcPv(cNumOs)
Local aRet       := {}
Local aArea      := GetArea()
Local nCount     := 0
Local cWhere     := "C5_FILIAL == ?xFilial('SC5')?"

If !Empty(cNumOs)
	cWhere += " .And. C5_NUMOS == '" + cNumOs + "'"
EndIf

aRet := XSELECT #(C5_NUM), #(C5_PESSOA), #(Posicione("SA1",1,SC5->C5_PESSOA,"A1_NOME")), #(GetCmbDsc("SC5", "C5_STATUS", SC5->C5_STATUS) ) ;
			FROM (TAB SC5 WHERE &cWhere) ;
			COUNT TO nCount

If nCount == 0
	aRet := {}
EndIf

RestArea( aArea )
Return aRet

/*/{Protheus.doc} VisOrc
Visualiza็ใo do Or็amento/Pedido de Venda
@param aDados, cNumPV, C๓digo do Or็amento/Pedido de Venda
@author Bruno Akyo Kubagawa
/*/
Static Function VisOrc(cNumPV)
Local lRet       := .T.
Default cNumPV     := ""

DbSelectArea("SC5")
SC5->(DbSetOrder(1))
If !Empty(cNumPV) .And. SC5->(DbSeek(xFilial("SC5")+cNumPV))
	SmExecView("SM4M010")
	SetKey( VK_F4, {|| } ) 
Else
	lRet := .F.
	Help(2,"VALIDACAO",STR0183,"") // "Nใo encontrado o Or็amento/Pedido de Venda vinculado a Ordem de Servi็o."
EndIf

Return lRet

/*/{Protheus.doc} SMOSNumSer
Preenchimento dos numeros de s้ries do item e subitem ao preenche o campo do numero de serie da capa
@param cTab, character, Tabela AB6 ou AB7
@return character, Numero de S้rie
@author Bruno Akyo Kubagawa
/*/
Function SMOSNumSer(cTab)
Local lRet       := .T.
Local nCont      := 0
Local oModel     := FwModelActive()
Local nLine
Local cNumSer

If Valtype(oModel) == "O"
	If AllTrim(Upper(cTab)) == "AB6" .And. !Empty(cNumSer := M->AB6_NUMSER) 
		oModel := oModel:GetModel("AB7GRID")
		nLine := oModel:GetLine()

	 	For nCont := 1 To oModel:GetQtdLine()
			oModel:GoLine(nCont )
			If !oModel:IsDeleted(nCont)
				oModel:LoadValue("AB7_NUMSER",cNumSer)
			EndIf
		Next
		oModel:GoLine(nLine)
	ElseIf AllTrim(Upper(cTab)) == "AB7" .And. XSELECT #COUNT(.T.) FROM (ARR oModel:GetModel("AB7GRID"):aCols WHERE !aTail(pTab1)) == 1
		oModel:LoadValue("AB6MASTER", "AB6_NUMSER", M->AB7_NUMSER)
	EndIf
EndIf
	
Return lRet

Function SmOsAtuIte(cTabela)
Local oModel     := FWModelActive()
Local oModelAB6  := oModel:GetModel("AB6MASTER")
Local oModelAB8  := oModel:GetModel("AB8GRID")
Local nLine
Local nI

nLine := oModelAB8:GetLine()
For nI := 1 To oModelAB8:GetQtdLine()

	oModelAB8:GoLine(nI)
	oModelAB8:SetValue("AB8_VUNIT" ;
					, SmTabPrVen(cTabela,oModelAB8:GetValue("AB8_CODPRO") ;
								, oModelAB8:GetValue("AB8_QUANT") ;
								, oModelAB6:GetValue("AB6_CODCLI") ;
								) ;
					)
Next
oModelAB8:GoLine(nLine)

Return .T.

/*/{Protheus.doc} GetCols
Retorna os campos que serใo apresentados na sele็ใo dos registros
@return Array, Vetor contendo os campos
@author Bruno Akyo Kubagawa
@since 01/11/2013
@version 1.0
/*/
Static Function GetCols()

Return {;
			"NUMOS"		;
		,	"CODCLI"	;
		,	"EMISSA"	;
		,	"NUMSER"	;
		,	{"Registro", "Recno()", "", {0,0}} ;
	}

/*/{Protheus.doc} GrvStatus
Realiza a altera็ใo do status da ordem de servi็o
@param oAB6, object, Objeto da classe TableHash
@param aOs, vetor, Vetor com todas as Ordens de Servi็os de acordo com o status de
@param cComboDe, character, Status de 
@param cComboPara, character, Status para

@author Bruno Akyo Kubagawa
@since 01/11/2013
@version 1.0
/*/
Static Function GrvStatus(oAB6,aOs,cComboDe,cComboPara)
Local nI         := 0
Local oLog       := Logger():New()
Local aCombo     := DicCombo("AB6_STATUS", "AB6")
Local nPos       := 0
Local cDesc1     := ""
Local cDesc2     := ""

nPos := aScan(aCombo, {|X| Left(X,1) == cComboDe})
cDesc1 := aCombo[nPos]
nPos := aScan(aCombo, {|X| Left(X,1) == cComboPara})
cDesc2 := aCombo[nPos]

ProcRegua(Len(aOs))
AB6->(DbSetOrder(1))
oLog:Put(STR0188,STR0189 + CRLF + ; // "Dados Gerais" ### "Altera็ใo do Status"
				 STR0190 + AllTrim(cDesc1)  + CRLF + ; // "Status de: "
				 STR0191 + AllTrim(cDesc2) ;
		)
For nI := 1 To Len(aOs)
	oAB6:GoTo(aTail(aOs[nI]))
	If AB6->(DbSeek(xFilial("AB6")+oAB6:Get("NUMOS")))  
		IncProc(oAB6:Get("NUMOS"))
		If VldAltOS(cComboPara,oLog)
			GrvHistSta(cComboPara,oLog)
		EndIf
	EndIf
Next

oLog:Show({STR0188,STR0209,STR0192})
oLog:Finalize()

Return

/*/{Protheus.doc} VldAltOS
Realiza a valida็ใo da altera็ใo da OS
@param cCombo, caracter, Codigo o status
@param oLog, object, objeto da classe Logger

@author Bruno Akyo Kubagawa
@since 01/11/2013
@version 1.0
/*/
Static Function VldAltOS(cCombo,oLog)
Local lRet       := .T.

If !AllTrim(Upper(AB6->AB6_ORIGEM)) == 'SM4M010' .And. !ChkOrcPV()
	oLog:Put(STR0192,STR0195 + AllTrim(AB6->AB6_NUMOS) + CRLF + ; // "Ordem de Servi็o: "
					 STR0196 + STR0147 + CRLF + ; // "Problema: " ## "Ordem de Servico nใo pode ser alterada." ## "Realizar a exclusใo do Pedido de Venda."
					 STR0169 + STR0148 ) // "Solu็ใo: "
	lRet := .F.
ElseIf cCombo == AB6->AB6_STATUS
	oLog:Put(STR0192,STR0195 + AllTrim(AB6->AB6_NUMOS) + CRLF + ; // "Processamento" ### "Ordem de Servi็o: "
					STR0196 + STR0041 + CRLF + ; // "Problema: " ### "Status invแlido","OS ja esta com o Status escolhido." //"ERRO"
					STR0169 + STR0044 ) // "Solu็ใo: "
	lRet := .F.
EndIf
	
Return lRet 

/*/{Protheus.doc} GeraPV
Realiza a gera็ใo do pedido de venda da ordem de servi็o
@param oAB6, object, Objeto da classe TableHash
@param aOs, vetor, Vetor com todas as Ordens de Servi็os

@author Bruno Akyo Kubagawa
@since 01/11/2013
@version 1.0
/*/
Static Function GeraPV(oAB6,aOS)
Local cNumPVC 	:= ""
Local cNumPVF 	:= ""
Local oLog      := Logger():New()
Local nI        := 0

ProcRegua(Len(aOs))

AB6->(DbSetOrder(1))
AB7->(DbSetOrder(1))
AB8->(DbSetOrder(1))
For nI := 1 To Len(aOs)
	oAB6:GoTo(aTail(aOs[nI]))
	If AB6->(DbSeek(xFilial("AB6")+oAB6:Get("NUMOS")))
		IncProc(STR0195 + AllTrim(AB6->AB6_NUMOS)) // "Ordem de Servi็o: "
		If VldGeraPv(@oLog)   
			If 	(AllTrim(AB6->AB6_ORIGEM) == "SM4M010")
				oLog:Put(STR0209,STR0193 + AllTrim(AB6->AB6_NUMOS) + " " + STR0039 )
			Else
				oLog:Put(STR0209,STR0193 + AllTrim(AB6->AB6_NUMOS) )
			EndIf
			If AB7->(DbSeek(xFilial("AB7")+AB6->AB6_NUMOS))
				While AB7->(!Eof()) .And. AB6->AB6_NUMOS == AB7->AB7_NUMOS
					If AB8->(DbSeek(xFilial("AB8")+AB6->AB6_NUMOS+AB7->AB7_ITEM))
						While AB8->(!Eof()) .And. AB6->AB6_NUMOS == AB8->AB8_NUMOS .And. AB7->AB7_ITEM == AB8->AB8_ITEM
					
							cNumPVC := AB8->AB8_NUMPV
							cNumPVF := AB8->AB8_NUMPVF
							
							Begin Transaction
							
							If 	(AllTrim(AB6->AB6_ORIGEM) == "SM4M010") .Or. (FMntOrc(cNumPVC,"+",@oLog,AB7->AB7_CODPRO,AB8->AB8_CODPRO).And.FMntOrc(cNumPVF,"+",@oLog,AB7->AB7_CODPRO,AB8->AB8_CODPRO))
								RecLock("AB6")
								AB6->AB6_STATUS := "P" 
								AB6->(MsUnlock())
							EndIf
							End Transaction 
							AB8->(dbSkip())
						EndDo
					EndIf
					AB7->(DbSkip())
				EndDo
			EndIf
		EndIf
	EndIf
Next

oLog:Show({STR0209,STR0192})
oLog:Finalize()

Return

/*/{Protheus.doc} VldGeraPv
Valida็ใo da gera็ใo do pedido de venda
@param oLog, object, Objeto da classe Logger
@return boolean, .T. para tudo correto

@author Bruno Akyo Kubagawa
@since 01/11/2013
@version 1.0
/*/
Static Function VldGeraPv(oLog)
Local lRet       := .T.
Local cMsg       := ""
Local cCodProd 

If Upper(AB6->AB6_STATUS) == "P" 
	cMsg += STR0196 + STR0030 + CRLF // "Problema: " ### "Pedido de Venda  gerado para a O.S. " 
EndIf             

If Upper(AB6->AB6_STATUS) != "F"
	cMsg += STR0196 + STR0031 + CRLF + ; // "Problema: " ### "Nใo ้ permitido gerar pedido de venda para O.S. nใo finalizada." 
			STR0169 + STR0032 + CRLF// "Solu็ใo: " 
EndIf               

If Empty(AB6->AB6_CONPAG) .Or. Empty(AB6->AB6_TABELA) .Or. Empty(AB6->AB6_CODCAT)
	cMsg += STR0196 + STR0033 + CRLF + ; // "Problema: "  ### "Os campos Cond. Pagamento, Tabela de Pre็o, Cod. Categoria estใo em branco." 
			STR0169 + STR0034 + CRLF// "Solu็ใo: "  
EndIf

//Nใo gera PDV para OS sem subitens.
AB8->(DbSetOrder(1))
AB8->(DbSeek(xFilial("AB8")+AB6->AB6_NUMOS))
cCodProd := XSELECT #(AB8_CODPROD) ;
						FROM (TAB AB8 ;
						WHERE AB8_FILIAL == ?xFilial("AB8")? ;
							.And. AB8_NUMOS == ?AB6->AB6_NUMOS? ;
							.And. AB8_CODPROD != ?Space(Len(AB8->AB8_CODPROD))? ;
						ORDER 1 ;
						) TOP 1
If AB8->(Eof()) .Or. Empty(cCodProd)
	cMsg += STR0196 + STR0037 + CRLF + ; // "Problema: "  ### "Nใo ้ possํvel gerar Pedido de Venda para a O.S. " 
			STR0169 + STR0038 + CRLF// "Solu็ใo: " 
EndIf

If AB6->AB6_TOTCLI <= 0 .And. AB6->AB6_TOTFAB <= 0
	cMsg += STR0196 + STR0035 + CRLF + ; // "Problema: "  ### "Os valores para cliente e fabricante sใo iguais a zero!" 
			STR0169 + STR0036 + CRLF// "Solu็ใo: "  
EndIf

If !Empty(cMsg)
	lRet := .F.
	oLog:Put(STR0192,STR0195 + AllTrim(AB6->AB6_NUMOS) + CRLF + ;
					 STR0197 + AllTrim(AB6->AB6_CODCLI)+STR0198+ AllTrim(Posicione("SA1",1,AB6->AB6_CODCLI,"A1_NOME")) + CRLF + ; // "Cliente: " ### " - Nome: "
					 cMsg) // "Erros"
EndIf

Return lRet

/*/{Protheus.doc} ExclPV
Realiza a exclusใo do pedido de venda da ordem de servi็o
@param oAB6, object, Objeto da classe TableHash
@param aOs, vetor, Vetor com todas as Ordens de Servi็os 

@author Bruno Akyo Kubagawa
@since 01/11/2013
@version 1.0
/*/
Static Function ExclPV(oAB6,aOS)     
Local cNumPVC	:= ""
Local cNumPVF	:= ""
Local oLog      := Logger():New()
Local nI        := 1

ProcRegua(Len(aOs))

AB6->(DbSetOrder(1))
AB7->(DbSetOrder(1))
AB8->(DbSetOrder(1))
For nI := 1 To Len(aOs)
	oAB6:GoTo(aTail(aOs[nI]))
	If AB6->(DbSeek(xFilial("AB6")+oAB6:Get("NUMOS")))
		IncProc(STR0195 + AllTrim(AB6->AB6_NUMOS)) // "Ordem de Servi็o: "

		If VldExclPV(@oLog)   
			If AB7->(DbSeek(xFilial("AB7")+AB6->AB6_NUMOS))
				While AB7->(!Eof()) .And. AB6->AB6_NUMOS == AB7->AB7_NUMOS
					If AB8->(DbSeek(xFilial("AB8")+AB6->AB6_NUMOS+AB7->AB7_ITEM))
						While AB8->(!Eof()) .And. AB6->AB6_NUMOS == AB8->AB8_NUMOS .And. AB7->AB7_ITEM == AB8->AB8_ITEM
					
							cNumPVC := AB8->AB8_NUMPV
							cNumPVF := AB8->AB8_NUMPVF
							
							If AllTrim(AB6->AB6_ORIGEM) == "SM4M010"
								cNumOs := AB8->AB8_NUMOS
							Else
								If (FMntOrc(cNumPVC,"-",@oLog,AB7->AB7_CODPRO,AB8->AB8_CODPRO).And.FMntOrc(cNumPVF,"-",@oLog,AB7->AB7_CODPRO,AB8->AB8_CODPRO))          
									cNumOs := AB8->AB8_NUMOS
								EndIf
							EndIf
							AB8->(dbSkip())
						EndDo
					EndIf
					AB7->(DbSkip())
				EndDo
			EndIf

			If !Empty(cNumOS) .And. AB6->(dbSeek(xFilial("AB6")+cNumOs))
				Begin Transaction
					RecLock("AB6",.F.)	
					AB6->AB6_STATUS := "F"
					MsUnlock()
				End Transaction
			EndIf
		EndIf
	EndIf
Next

oLog:Show({STR0209,STR0192})
oLog:Finalize()

Return

/*/{Protheus.doc} VldExclPV
Valida็ใo da exclusใo do pedido de venda da ordem de servi็o
@param oLog, object, Objeto da classe Logger
@return boolean, .T. para tudo correto

@author Bruno Akyo Kubagawa
@since 01/11/2013
@version 1.0
/*/
Static Function VldExclPV(oLog)
Local lRet       := .T.
Local cMsg       := ""

If AllTrim(AB6->AB6_ORIGEM) == "SM4M010" .And. AB6->AB6_STATUS # "P"
	cMsg += STR0196 + STR0048 + CRLF + ; // "Problema: " ### "Nใo ้ possivel excluir pedido de venda que gerou O.S."###"Verifique se ้ possํvel excluir a O.S. pelo pedido de venda." 
			STR0169 + STR0049 + CRLF// "Solu็ใo: "
EndIf

If AB6->AB6_STATUS # "P"       
	cMsg += STR0196 + STR0050 + CRLF + ; // "Problema: " ###  "Nใo exite pedido de venda  gerado para a O.S. posicionada."###"Verifique a O.S. selecionada." 
			STR0169 + STR0051 + CRLF// "Solu็ใo: "
EndIf

If !ChkOrcPV("1|7|8")     
	cMsg += STR0196 + STR0153 + CRLF + ; // "Problema: " ### "Existem Pedidos de Venda faturado e/ou parcialmente faturado." ### "Excluir os Documentos de Saํda." 
			STR0169 + STR0154 + CRLF// "Solu็ใo: " 
EndIf

If !Empty(cMsg)
	lRet := .F.
	oLog:Put(STR0192,STR0197 + AllTrim(AB6->AB6_CODCLI) + STR0198 + AllTrim(Posicione("SA1",1,AB6->AB6_CODCLI,"A1_NOME")) + CRLF + cMsg) // "Processamento"
EndIf

Return lRet

/*/{Protheus.doc} SMOSAct
Processamento na ativa็ใo do model, limpando os campos do pedido de venda, lote
@param oMdl, object, Objeto do modelo MVC

@return boolean, .T. para tudo correto

@author Bruno Akyo Kubagawa
@since 26/11/2013
@version 1.0
/*/
Static Function SMOSAct(oMdl)
Local lRet       := .T.
Local nOperation := oMdl:GetOperation()
Local oModelAB8
Local oModelAB7
Local nX         := 0
Local nI         := 0

If nOperation == MODEL_OPERATION_INSERT
	oModelAB7  := oMdl:GetModel("AB7GRID")
	oModelAB8  := oMdl:GetModel("AB8GRID")
	For nI := 1 To oModelAB7:GetQtdLine()
		oModelAB7:GoLine( nI )
		For nX := 1 To oModelAB8:GetQtdLine()
			oModelAB8:GoLine( nX)
			oModelAB8:LoadValue("AB8_HORPRE", "0000:00")
			oModelAB8:LoadValue("AB8_HORAPT", "0000:00")
			oModelAB8:LoadValue("AB8_NUMPV"	, Space(TamSX3("AB8_NUMPV")[1]))
			oModelAB8:LoadValue("AB8_NUMPVF", Space(TamSX3("AB8_NUMPV")[1]))
			oModelAB8:LoadValue("AB8_LOTE"  , Space(TamSX3("AB8_LOTE")[1]))
			oModelAB8:LoadValue("AB8_TIPO"  , "1")
			oModelAB8:LoadValue("AB8_DFABRI", CTOD("  /  /  "))
			oModelAB8:LoadValue("AB8_DVALID", CTOD("  /  /  "))
		Next
	Next
	
	If nI > 1
		oModelAB7:GoLine( 1 )
	EndIf
	
	If nX > 1
		oModelAB7:GoLine( 1 )
	EndIf

EndIf

Return lRet


/*/{Protheus.doc} ProcOsCli
Reprocessa as tabelas de Ordem de Servi็o corrigindo o c๓digo do cliente nos itens e subitens.

@author Paulo Barbosa
@since 02/12/2014
/*/
Function ProcOsCli()
Local cCodCli   := ""
Local cNumOs    := ""

DbSelectArea("AB8")
DbSetorder(1)

DbSelectArea("AB7")
DbSetOrder(1)

DbSelectArea("AB6")
DbSetOrder(1)
DbGoTop()

ProcRegua(XSELECT #COUNT(.T.) FROM (TAB AB6))

while AB6->(!EOF())
	IncProc()
	cCodCli := AB6->AB6_CODCLI
	cNumOs := AB6->AB6_NUMOS
	AB7->(DbSeek(AB6->AB6_FILIAL + cNumOs))
	//Apesar de os subitens serem divididos por itens da AB7,
	//nใo precisamos olhar para mais nada alem do n๚mero da OS,
	//pois o cliente serแ sempre o mesmo.
	AB8->(DbSeek(AB6->AB6_FILIAL + cNumOs))
	While AB7->(!EOF()) .And. AB7->AB7_NUMOS == cNumOs
		While AB8->(!EOF()) .And. AB8->AB8_NUMOS == cNumOs
			If AB8->AB8_CODCLI != cCodCli
				RecLock("AB8", .F.)
				AB8->AB8_CODCLI := cCodCli
				MsUnlock()
			EndIf
			AB8->(DBSKIP())
		EndDo
		If AB7->AB7_CODCLI != cCodCli
			RecLock("AB7", .F.)
			AB7->AB7_CODCLI := cCodCli
			MsUnlock()
		EndIf
		AB7->(DBSKIP())
	EndDo
	AB6->(DBSKIP())
EndDo

Return