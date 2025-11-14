#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "GFEA520.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} GFEA520

Controle de Endereç

@author Jorge Matos Valcanaia
@since 29/09/2010
@version 1.0
/*/
//-------------------------------------------------------------------
//-------------------------------------------------------------------
Function GFEA520()
	Local oBrowse
/***************************
	If !GFEA510COMP()
		MsgStop( "Necessário aplicar o update U_GFE11I20 para utilizar o processo de pátios e portarias." )
		Return .F.
	EndIf

	oBrowse := FWMBrowse():New()
	oBrowse:SetAlias("GVD")				// Alias da tabela utilizada
	oBrowse:SetMenuDef("GFEA520")		// Nome do fonte onde esta a função MenuDef
	oBrowse:SetDescription(STR0001) //"Cadastro de Endereços de Mercadorias"
	oBrowse:Activate()
/**************************/
	MsgInfo("Utilize os programas GFEC516 e GFEC517 para realizar o acompanhamento das filas e endereços","Aviso")
	
Return .F.

//-------------------------------------------------------------------
Static Function MenuDef()
	Local aRotina := {}
	//-------------------------------------------------------
	// Adiciona botões do browse
	//-------------------------------------------------------
	ADD OPTION aRotina TITLE STR0002 ACTION "AxPesqui"        OPERATION 1 ACCESS 0 //"Pesquisar"
	ADD OPTION aRotina TITLE STR0003 ACTION "VIEWDEF.GFEA520" OPERATION 2 ACCESS 0 //"Visualizar"
	ADD OPTION aRotina TITLE STR0004 ACTION "VIEWDEF.GFEA520" OPERATION 4 ACCESS 0 //"Alterar"
	ADD OPTION aRotina TITLE STR0005 ACTION "VIEWDEF.GFEA520" OPERATION 8 ACCESS 0 //"Imprimir"

Return aRotina

//-------------------------------------------------------------------

Static Function ModelDef()
	Local oModel
	Local oStructGVD := FWFormStruct(1,"GVD")
	Local oStructGVK := FWFormStruct(1,"GVK")

	// cID     Identificador do modelo 
	// bPre    Code-Block de pre-edição do formulário de edição. Indica se a edição esta liberada
	// bPost   Code-Block de validação do formulário de edição
	// bCommit Code-Block de persistência do formulário de edição
	// bCancel Code-Block de cancelamento do formulário de edição
	oModel := MPFormModel():New("GFEA520", /*bPre*/, /*bPost*/, /*bCommit*/, /*bCancel*/)
	
	// cId          Identificador do modelo
	// cOwner       Identificador superior do modelo
	// oModelStruct Objeto com  a estrutura de dados
	// bPre         Code-Block de pré-edição do formulário de edição. Indica se a edição esta liberada
	// bPost        Code-Block de validação do formulário de edição
	// bLoad        Code-Block de carga dos dados do formulário de edição
	oModel:AddFields("GFEA520_GVD", Nil, oStructGVD ,/*bPre*/,/*bPost*/,/*bLoad*/)
	oModel:SetPrimaryKey({"GVD_FILIAL", "GVD_CDOPER"})
	
	oModel:AddGrid("GFEA520_GVK","GFEA520_GVD",oStructGVK,/*bLinePre*/,{|oModel| GFEA520GVK(oModel)},/*bLinePost*/,/*bPre*/,/*bPost*/,/*bLoad*/)
	oModel:setRelation("GFEA520_GVK",{{"GVK_FILIAL",'xFilial("GVK")'},{"GVK_CDENDE","GVD_CDENDE"}},"GVK_FILIAL+GVK_CDENDE")
	oModel:SetPrimaryKey({"GVD_FILIAL", "GVD_CDENDE"})
	oModel:GetModel("GFEA520_GVK"):SetDelAllLine(.T.)  
	
Return oModel

//-------------------------------------------------------------------
Static Function ViewDef()
	Local oModel := FWLoadModel("GFEA520")
	Local oView  := Nil
	Local oStructGVD := FWFormStruct(2,"GVD")
	Local oStructGVK := FWFormStruct(2,"GVK")

	oView := FWFormView():New()
	// Objeto do model a se associar a view.
	oView:SetModel(oModel)
	
	oStructGVD:SetProperty( "GVD_IDOCUP" , MVC_VIEW_CANCHANGE, .T. ) 	
	oStructGVD:SetProperty( "GVD_CDENDE" , MVC_VIEW_CANCHANGE, .F. ) 
	oStructGVD:SetProperty( "GVD_DSENDE" , MVC_VIEW_CANCHANGE, .F. ) 
	oStructGVD:SetProperty( "GVD_SIT"    , MVC_VIEW_CANCHANGE, .F. ) 
	oStructGVD:SetProperty( "GVD_DTSIT"  , MVC_VIEW_CANCHANGE, .F. ) 
	oStructGVD:SetProperty( "GVD_HRSIT"  , MVC_VIEW_CANCHANGE, .F. ) 
	oStructGVD:SetProperty( "GVD_SENTID" , MVC_VIEW_CANCHANGE, .F. ) 
                                                      	
   	oStructGVK:RemoveField("GVK_CDENDE")
	
	// cFormModelID - Representa o ID criado no Model que essa FormField irá representar
	// oStruct - Objeto do model a se associar a view.
	// cLinkID - Representa o ID criado no Model ,Só é necessári o caso estamos mundando o ID no View.
	oView:AddField( "GFEA520_GVD" , oStructGVD, /*cLinkID*/ )	//
	oView:AddGrid(  "GFEA520_GVK" , oStructGVK )       
	
	oView:AddIncrementField("GFEA520_GVK","GVK_SEQ")

	oView:CreateHorizontalBox( "MASTER" , 50 )
	oView:CreateHorizontalBox( "DETAIL" , 50 )
	
	oView:CreateFolder("IDFOLDER","DETAIL")
	oView:AddSheet("IDFOLDER","IDSHEET01",STR0006) //"Posições na Fila"
	
	oView:CreateHorizontalBox( "DETAILPO"  , 100,,,"IDFOLDER","IDSHEET01" )
	
	// Associa um View a um box
	oView:SetOwnerView( "GFEA520_GVD" , "MASTER" )    
	oView:SetOwnerView( "GFEA520_GVK" , "DETAILPO" ) 
	
Return oView            

Function GFEA520GVK(oModel)
	If FwFldGet("GVK_SEQ") > FwFldGet("GVD_QTPOFI")
		Help( ,, 'HELP',, STR0007, 1, 0) //"Quantidade de Posições excede a quantidade de posições"
		Return .F.	
	Endif
Return .T.
 