#Include 'Protheus.ch'
#INCLUDE 'FWMVCDEF.CH' 
#Include 'GTPA301.CH'
//--------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Cadastro de Grupo de Escala 
@sample		GTPA301
@return		Nil
@author		Gestão de Transporte de Passageiros
@since			24/09/2014
@version		P12
/*/
//--------------------------------------------------------------------------------------------------------

Function GTPA301()
Local oBrowse
Private aRotina	:= MenuDef()

oBrowse := FWMBrowse():New()
oBrowse:SetAlias('GYH')
oBrowse:SetDescription(STR0001) //'Cadastro de Grupo de Escala'
oBrowse:Activate()

Return Nil

//--------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Definição do Menu da rotina de caracteristicas das linhas
@sample		MenuDef()
@return		aRotina - Array com opções do menu
@author		Gestão de Transporte de Passageiros
@since			24/09/2014
@version		P12
/*/
//--------------------------------------------------------------------------------------------------------

Static Function MenuDef()
Local aRotina := {}
 
ADD OPTION aRotina Title STR0002 	Action 'VIEWDEF.GTPA301' OPERATION 2 ACCESS 0 //'Visualizar' 
ADD OPTION aRotina Title STR0003	Action 'VIEWDEF.GTPA301' OPERATION 3 ACCESS 0 //'Incluir'
ADD OPTION aRotina Title STR0004	Action 'VIEWDEF.GTPA301' OPERATION 4 ACCESS 0 //'Alterar'
ADD OPTION aRotina Title STR0005 	Action 'VIEWDEF.GTPA301' OPERATION 5 ACCESS 0 //'Excluir'
ADD OPTION aRotina Title STR0006 	Action 'VIEWDEF.GTPA301' OPERATION 8 ACCESS 0 //'Imprimir'

Return aRotina

//--------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef()
Definição do modelo de Dados
@sample		ModelDef()
@return		oModel - Objeto do Model
@author		Serviços - Inovação
@since			06/03/2014
@version		P12
/*/ 
//--------------------------------------------------------------------------------------------------------

Static Function ModelDef()

Local oStruGrEsc 	:= FWFormStruct( 1, 'GYH', { |cCampo| Alltrim(cCampo) $ "GYH_CODIGO#GYH_GRNOME" } )
Local oStruUsuar 	:= FWFormStruct( 1, 'GYH', { |cCampo| ! Alltrim(cCampo) $ "GYH_CODIGO#GYH_GRNOME" } )
Local oStruColab 	:= FWFormStruct( 1, 'GYI' )
Local bLinePost	:= { |oModelGrid| GTP301LPos(oModelGrid) }
Local oModel 
	
oModel := MPFormModel():New('GTPA301')

oModel:AddFields( 'GYHPai', /*cOwner*/, oStruGrEsc )
oModel:AddGrid( 'GYHUsuar', 'GYHPai', oStruUsuar )
oModel:AddGrid( 'GYIColab', 'GYHPai', oStruColab, /*bLinePre*/,bLinePost,/*bPreVal*/,/*bPosVal*/ )

oModel:SetRelation( 'GYHUsuar', { { 'GYH_FILIAL', 'xFilial( "GYH" )' }, { 'GYH_CODIGO', 'GYH_CODIGO' } }, GYH->( IndexKey( 1 ) ) )
oModel:SetRelation( 'GYIColab', { { 'GYI_FILIAL', 'xFilial( "GYI" )' }, { 'GYI_GRPCOD', 'GYH_CODIGO' } }, GYI->( IndexKey( 1 ) ) )

oModel:SetPrimaryKey({'GYH_FILIAL','GYH_CODIGO'})

oModel:SetDescription( STR0007 ) //'Grupos de escala'

oModel:GetModel('GYHUsuar'):SetDescription( STR0008 ) //'Usuários da escala'
oModel:GetModel('GYIColab'):SetDescription( STR0009 ) //'Colaboradores da Escala'

//Preenchimento grid colaboradores opcional
oModel:GetModel('GYIColab'):SetOptional(.T.)

//Linha duplicada
oModel:GetModel('GYHUsuar'):SetUniqueLine({"GYH_USRCOD"})
oModel:GetModel('GYIColab'):SetUniqueLine({"GYI_COLCOD"})

oModel:SetVldActivate( { |oModel| GTP301APre( oModel ) } ) // Faz a validacao antes de abrir a tela.
	
Return oModel 

//--------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Definição do modelo de Dados
@sample		ModelDef()
@return		oModel - Objeto do Model
@author		Gestão de Transporte de Passageiros
@since			29/09/2014
@version		P12
/*/
//--------------------------------------------------------------------------------------------------------

Static Function ViewDef()

Local oModel := FWLoadModel( 'GTPA301' )
Local oStruGrEsc := FWFormStruct( 2, 'GYH', { |cCampo| Alltrim(cCampo) $ "GYH_CODIGO#GYH_GRNOME" } )
Local oStruUsuar := FWFormStruct( 2, 'GYH', { |cCampo| ! Alltrim(cCampo) $ "GYH_CODIGO#GYH_GRNOME" } )
Local oStruColab := FWFormStruct( 2, 'GYI', { |cCampo| ! Alltrim(cCampo) $ "GYI_GRPCOD" }  )
Local oView
	 
oView := FWFormView():New()
oView:SetModel( oModel )

oView:AddField( 'VIEW_Pai', oStruGrEsc, 'GYHPai' )
oView:AddGrid( 'VIEW_Usuar', oStruUsuar, 'GYHUsuar' )
oView:AddGrid( 'VIEW_Colab', oStruColab, 'GYIColab',/*bLinePre*/,/*bLinePost*/,/*bPreVal*/,/*bPosVal*/)

oView:AddIncrementField('VIEW_Colab','GYI_ITEM')

oView:CreateHorizontalBox( 'SUPERIOR'	, 14 )
oView:CreateHorizontalBox( 'MEIO'		, 43 )
oView:CreateHorizontalBox( 'INFERIOR'	, 43 )

oView:SetOwnerView( 'VIEW_Pai'		, 'SUPERIOR' )
oView:SetOwnerView( 'VIEW_Usuar'	, 'MEIO' )
oView:SetOwnerView( 'VIEW_Colab'	, 'INFERIOR' )

oView:EnableTitleView('VIEW_Usuar',STR0010 ) //"Usuários"
oView:EnableTitleView('VIEW_Colab',STR0011 ) //"Colaboradores"
		
Return oView 

//--------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} GTP301LPre
Executa a verificação da edição da linha no grid dos Colaboradores

@sample		GTP301LPre( oModelGrid )

@param 			oModelGrid 	- Objeto, objeto do grid em validação

@return		Boolean
@author		Cristiane Nishizaka
@since			18/02/2015
@version		P12
/*/
//--------------------------------------------------------------------------------------------------------

Static Function GTP301LPos( oModelGrid )

Local aArea		:= GetArea()
Local aAreaGYI	:= GYI->( GetArea() )
Local lRet 		:= .T.
Local oModel 		:= oModelGrid:GetModel()
Local cCodCol		:= ""

cCodCol := AllTrim(oModelGrid:GetValue("GYI_COLCOD"))

If cCodCol <> ""
	
	DbSelectArea("GYI")
	GYI->(DbSetOrder(2)) //GYI_FILIAL+GYI_COLCOD+GYI_GRPCOD
	
	// Se o colaborador já pertencer a algum grupo de escala.
	If GYI->(dbSeek(xFilial("GYI")+cCodCol))
		Help(,,"GTP301LPOS",,I18n(STR0012, { cCodCol, GYI->GYI_GRPCOD } ),1,0) //"O colaborador #1 já pertence ao Grupo de Escala #2. "
		lRet := .F.
	EndIf	
EndIf	

RestArea( aAreaGYI )
RestArea( aArea )

Return lRet

//--------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} GTP301APre
Executa a verificação da edição da linha no grid dos Colaboradores

@sample		GTP301APre( oModel )

@param 			oModel	- Objeto, objeto do model

@return		Boolean
@author		Cristiane Nishizaka
@since			18/02/2015
@version		P12
/*/
//--------------------------------------------------------------------------------------------------------

Function GTP301APre(oModel)

Local aArea		:= GetArea()
Local aAreaGYH	:= GYH->( GetArea() )
Local lRet 	:= .T.
Local cCodUsr	:= AllTrim(RetCodUsr())
Local cGrupo	:= ""

If oModel:GetOperation() == MODEL_OPERATION_UPDATE .And. cCodUsr <> "000000"	

	cGrupo := GYH->GYH_CODIGO
	
	DbSelectArea("GYH")
	DbSetOrder(1) //GYH_FILIAL+GYH_CODIGO+GYH_USRCOD
	
	//Se o usuário não pertencer ao grupo de escala a ser alterado
	If !GYH->(DbSeek(xFilial("GYH")+PadR(cGrupo,TamSX3("GYH_CODIGO")[1])+PadR(cCodUsr,TamSX3("GYH_USRCOD")[1])))
		Help(" ",1,"GTP301APRE", , STR0013, 3, 1 ) //"Usuario nao pertence ao Grupo de Escala."
		lRet := .F.
	EndIf
	
EndIf

RestArea( aAreaGYH )
RestArea( aArea )

Return (lRet)






