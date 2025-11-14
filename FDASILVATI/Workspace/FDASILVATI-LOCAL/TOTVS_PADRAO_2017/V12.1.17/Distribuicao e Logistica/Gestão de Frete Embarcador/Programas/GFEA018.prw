#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMBROWSE.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "FWEditPanel.CH"

//====================================================================================================================\\
/*/{Protheus.doc}GFEA018
//====================================================================================================================
	@description
	Rotina de Cadastro Praças de Pedágio

	@author		Lucas Farias
	@version	1.0
	@since		21 de Agosto de 2017
/*/
//===================================================================================================================\\

Function GFEA018()
	Local oBrowse
	Private aRotina := MenuDef()
	
	DbSelectArea("GVX")	//Cria tabela GVX
	DbSelectArea("GVY") //Cria tabela GVY
	DbSelectArea("GVZ") //Cria tabela GVZ
	
	oBrowse := FWMBrowse():New()
	oBrowse:SetAlias("GVX")						// Alias da tabela utilizada
	oBrowse:SetMenuDef("GFEA018")				// Nome do fonte onde esta a função MenuDef
	oBrowse:SetDescription("Praças de Pedágio")	// Descrição do browse

	oBrowse:Activate()
 
Return(Nil)

// FIM da Funcao GFEA018
//======================================================================================================================

//====================================================================================================================\\
/*/{Protheus.doc}MenuDef
//====================================================================================================================
	@description
	Definição do Menu

	@author		Lucas Farias
	@version	1.0
	@since		21 de Agosto de 2017
/*/
//===================================================================================================================\\

Static Function MenuDef()

	Local aRotina := {}

	ADD OPTION aRotina TITLE "Visualizar"	ACTION "VIEWDEF.GFEA018" OPERATION 2 ACCESS 0
	ADD OPTION aRotina TITLE "Incluir"		ACTION "VIEWDEF.GFEA018" OPERATION 3 ACCESS 0
	ADD OPTION aRotina TITLE "Alterar"		ACTION "VIEWDEF.GFEA018" OPERATION 4 ACCESS 0
	ADD OPTION aRotina TITLE "Excluir"		ACTION "VIEWDEF.GFEA018" OPERATION 5 ACCESS 0
	ADD OPTION aRotina TITLE "Copiar"		ACTION "VIEWDEF.GFEA018" OPERATION 9 ACCESS 0
	ADD OPTION aRotina TITLE "Imprimir"		ACTION "VIEWDEF.GFEA018" OPERATION 8 ACCESS 0
	ADD OPTION aRotina TITLE "Anexo"		ACTION "MsDocument('GVX',GVX->(RecNo()),3)" OPERATION 4 ACCESS 0
	

Return aRotina
// FIM da Funcao MenuDef
//======================================================================================================================

//====================================================================================================================\\
/*/{Protheus.doc}ModelDef
//====================================================================================================================
	@description
	Definição do Modelo de Dados

	@author		Lucas Farias
	@version	1.0
	@since		21 de Agosto de 2017
/*/
//===================================================================================================================\\

Static Function ModelDef()
	Local oStruGVX
	Local oStruGVY
	Local oStruGVZ
	Local oModel

	oModel := MPFormModel():New("GFEA018" /*cID*/, /*bPre*/, /*bPost*/, /*bCommit*/, /*bCancel*/)
	
	// Monta as estruturas das tabelas
	oStruGVX := FWFormStruct( 1, "GVX", ,/*lViewUsado*/ )
	oStruGVY := FWFormStruct( 1, "GVY", ,/*lViewUsado*/ )
	oStruGVZ := FWFormStruct( 1, "GVZ", ,/*lViewUsado*/ )
		
	oModel:AddFields( "GFEA018_GVX", /*cOwner*/, oStruGVX, /*bPre*/, /*bPost*/, /*bLoad*/)
	
	oModel:SetPrimaryKey( {"GVX_FILIAL" , "GVX_NRPCPD"} )

	oModel:AddGrid( "GFEA018_GVY", "GFEA018_GVX", oStruGVY, /*bLinePre*/, { |oModelGrid, nLine| GFEA018LPOS("GFEA018_GVY", oModelGrid, nLine ) }/*bLinePost*/, /*bPre*/, /*bPost*/, /*bLoad*/ )
	oModel:AddGrid( "GFEA018_GVZ", "GFEA018_GVX", oStruGVZ, /*bLinePre*/, { |oModelGrid, nLine| GFEA018LPOS("GFEA018_GVZ", oModelGrid, nLine ) }/*bLinePost*/, /*bPre*/, /*bPost*/, /*bLoad*/ )
	
	// Propriedades das Grids
	oModel:SetRelation( "GFEA018_GVY", { {"GVY_FILIAL", "xFilial('GVY')"}, {"GVY_NRPCPD","GVX_NRPCPD"} }, GVY->(IndexKey( 1 )) )
	oModel:SetRelation( "GFEA018_GVZ", { {"GVZ_FILIAL", "xFilial('GVZ')"}, {"GVZ_NRPCPD","GVX_NRPCPD"} }, GVZ->(IndexKey( 1 )) )
	
	// Permite salvar sem nenhum item relacionado
	oModel:GetModel( "GFEA018_GVY" ):lOptional := .T.
	oModel:GetModel( "GFEA018_GVZ" ):lOptional := .T.
	
	// Permite deletar todas as linhas
	oModel:GetModel( "GFEA018_GVY" ):SetDelAllLine( .T. )
	oModel:GetModel( "GFEA018_GVZ" ):SetDelAllLine( .T. )
	
	// Define duplicação de linhas
	oModel:GetModel( "GFEA018_GVY" ):SetUniqueLine( { "GVY_DATVIG", "GVY_CATPED" } )
	oModel:GetModel( "GFEA018_GVZ" ):SetUniqueLine( { "GVZ_NRCIDO", "GVZ_NRCIDD" } )
	
	// Aumenta numero maximo de linha das GRID's
	oModel:GetModel( "GFEA018_GVY" ):SetMaxLine( 9999 )
	oModel:GetModel( "GFEA018_GVZ" ):SetMaxLine( 9999 )
	
Return(oModel)
// FIM da Funcao ModelDef
//======================================================================================================================

//====================================================================================================================\\
/*/{Protheus.doc}ViewDef
//====================================================================================================================
	@description
	Construção da Interface.

	@author		Lucas Farias
	@version	1.0
	@since		21 de Agosto de 2017
/*/
//===================================================================================================================\\

Static Function ViewDef()
	Local oStruGVX
	Local oStruGVY
	Local oStruGVZ
	Local oModel
	Local oView
 
	oView := FWFormView():New()

	oModel	:= ModelDef()

	oView:SetModel( oModel )

	// Monta as estruturas das tabelas
	oStruGVX := FWFormStruct( 2, "GVX", ,/*lViewUsado*/ )
	oStruGVY := FWFormStruct( 2, "GVY", ,/*lViewUsado*/ )
	oStruGVZ := FWFormStruct( 2, "GVZ", ,/*lViewUsado*/ )
	
	// Monta Grupos
	/*
	oStruGVX:AddGroup("PracaId"		, "Identificação"	, "", 2)
	oStruGVX:AddGroup("PracaInfo"	, "Informações"		, "", 2)
	
	oStruGVX:SetProperty("*"			, MVC_VIEW_GROUP_NUMBER, "PracaInfo")
	oStruGVX:SetProperty("GVX_NRPCPD"	, MVC_VIEW_GROUP_NUMBER, "PracaId")
	oStruGVX:SetProperty("GVX_DESCRI"	, MVC_VIEW_GROUP_NUMBER, "PracaId")
	*/
	
	oStruGVY:RemoveField("GVY_NRPCPD")
	oStruGVZ:RemoveField("GVZ_NRPCPD")
	
	// Monta Layout
	oView:SetModel(oModel)
	
	oView:AddField( "GFEA018_GVX" , oStruGVX )
	oView:AddGrid( "GFEA018_GVY" , oStruGVY )
	oView:AddGrid( "GFEA018_GVZ" , oStruGVZ )
	
	oView:CreateHorizontalBox( "MASTER_PRACA"	, 25 )
	oView:CreateHorizontalBox( "FOLDERS"		, 75 )

	oView:CreateFolder("IDFOLDER","FOLDERS")
	
	oView:AddSheet("IDFOLDER","IDSHEET01","Praças X Tarifas")
	oView:AddSheet("IDFOLDER","IDSHEET02","Praças X Rotas")

	oView:CreateHorizontalBox( "DETAIL_TARIFA"	, 100,,,"IDFOLDER","IDSHEET01" )
	oView:CreateHorizontalBox( "DETAIL_ROTAS"	, 100,,,"IDFOLDER","IDSHEET02" )

	oView:SetOwnerView( "GFEA018_GVX" , "MASTER_PRACA" )
	oView:SetOwnerView( "GFEA018_GVY" , "DETAIL_TARIFA" )
	oView:SetOwnerView( "GFEA018_GVZ" , "DETAIL_ROTAS" )

Return oView
// FIM da Funcao ViewDef
//======================================================================================================================

//====================================================================================================================\\
/*/{Protheus.doc}GFEA018LPOS
//====================================================================================================================
	@description
	Pós Validação da linha da FORMGRID da tabela Detail. 
	Recebe como parâmetro o ModelGrid e o número da linha do FORMGRID.

	@author		Lucas Farias
	@version	1.0
	@since		21 de Agosto de 2017
/*/
//===================================================================================================================\\

Function GFEA018LPOS(cId,oModelGrid,nLine)
	Local oModel		:= FWModelActive()
	Local oView			:= FWViewActive()
	Local aSaveLines	:= FWSaveRows(oModel) //Salva Linha Atual
	Local oModelGVY		:= oModel:GetModel("GFEA018_GVY")
	Local oModelGVZ		:= oModel:GetModel("GFEA018_GVZ")
	Local lRet 			:= .T.
	
	If cId == "GFEA018_GVY"
		
	ElseIf cId == "GFEA018_GVZ"
		oModelGVZ:GoLine(nLine)
			
		If !oModelGVZ:IsDeleted(nLine)
			
			// Validação se Cidade Origem e Destino estão preenchidas.
			If Empty(oModelGVZ:GetValue("GVZ_NRCIDO")) .AND. !(Empty(oModelGVZ:GetValue("GVZ_NRCIDD")))
				oModel:SetErrorMessage(,,,,,"Cidade Origem da linha " + cValtochar(nLine) + " não foi preenchida.","É necessário preencher quando a Cidade Destino foi preenchida.")
				lRet := .F.
			ElseIf Empty(oModelGVZ:GetValue("GVZ_NRCIDD")) .AND. !(Empty(oModelGVZ:GetValue("GVZ_NRCIDO")))
				oModel:SetErrorMessage(,,,,,"Cidade Destino da linha " + cValtochar(nLine) + " não foi preenchida.","É necessário preencher quando a Cidade Origem foi preenchida.")
				lRet := .F.
			EndIf
		EndIf

	EndIf
	
	FWRestRows( aSaveLines )//Restaura Backup
	//oView:Refresh()
Return lRet
