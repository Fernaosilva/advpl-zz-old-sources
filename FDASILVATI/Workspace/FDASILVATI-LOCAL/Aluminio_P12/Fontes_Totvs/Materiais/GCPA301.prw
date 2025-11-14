#include "GCPA301.CH"
#Include 'PROTHEUS.CH'
#Include 'FWMVCDEF.CH'

//-------------------------------------------------------------------
/*/{Protheus.doc} GCPA301
Manutenção da Ata

@author Flavio Lopes Rasta
@since 06/11/2013
@version P11
@return nil
/*/
//-----------------------------------------------------------------
Function GCPA301()
Local oBrowse := FWMBrowse():New()

oBrowse:SetAlias('CPH')
oBrowse:SetDescription(STR0001)//'Manutenção da Ata'
oBrowse:Activate()

Return
//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef

@author Flavio Lopes Rasta
@since 06/11/2013
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function ModelDef()
Local oStruCPH	:= FWFormStruct(1, 'CPH')
Local oStruCO2	:= FWFormStruct(1, 'CO2')
Local oStruCO3	:= FWFormStruct(1, 'CO3')
Local oStruCP3	:= FWFormStruct(1, 'CP3')
Local oStruCP6	:= FWFormStruct(1, 'CP6')
Local oStruCPI	:= FWFormStruct(1, 'CPI')
Local oModel		:= Nil

oModel	:= MPFormModel():New('GCPA301',/*bPreValidacao*/, /*bPosValidacao*/,/*bCommit*/, /*bCancel*/ )

oModel:AddFields( 'CPHMASTER',/*cOwner*/, oStruCPH, /*bPreValidacao*/, /*bPosValidacao*/, /*bCarga*/ )
oModel:AddGrid( 'CP3DETAIL', 'CPHMASTER', oStruCP3, /*bPreValidacao*/, /*bPosValidacao*/, /*bCarga*/ )
oModel:AddGrid( 'CO2DETAIL', 'CP3DETAIL', oStruCO2, /*bPreValidacao*/, /*bPosValidacao*/, /*bCarga*/ )
oModel:AddGrid( 'CO3DETAIL', 'CP3DETAIL', oStruCO3, /*bPreValidacao*/, /*bPosValidacao*/, /*bCarga*/ )
oModel:AddGrid( 'CP6DETAIL', 'CP3DETAIL', oStruCP6, /*bPreValidacao*/, /*bPosValidacao*/, /*bCarga*/ )
oModel:AddGrid( 'CPIDETAILP', 'CP3DETAIL', oStruCPI, /*bPreValidacao*/, /*bPosValidacao*/, /*bCarga*/ )
oModel:AddGrid( 'CPIDETAILN', 'CP3DETAIL', oStruCPI, /*bPreValidacao*/, { |oModel| A300CPIN(oModel) }, /*bCarga*/ )

//Relacionamentos
oModel:SetRelation('CP3DETAIL', { {'CP3_FILIAL','xFilial("CP3")'},{ 'CP3_CODEDT', 'CPH_CODEDT' }, { 'CP3_NUMPRO', 'CPH_NUMPRO' } }, CP3->(IndexKey(1)) )
oModel:SetRelation('CO2DETAIL', { {'CO2_FILIAL','xFilial("CO2")'},{ 'CO2_CODEDT', 'CPH_CODEDT' }, { 'CO2_NUMPRO', 'CPH_NUMPRO' }, { 'CO2_LOTE', 'CP3_LOTE' } }, CO2->(IndexKey(3)) )
oModel:SetRelation('CO3DETAIL', { {'CO3_FILIAL','xFilial("CO3")'},{ 'CO3_CODEDT', 'CPH_CODEDT' }, { 'CO3_NUMPRO', 'CPH_NUMPRO' }, { 'CO3_LOTE', 'CP3_LOTE' } }, CO3->(IndexKey(3)) )
oModel:SetRelation('CPIDETAILP', { {'CPI_FILIAL','xFilial("CPI")'},{ 'CPI_CODEDT', 'CPH_CODEDT' }, { 'CPI_NUMPRO', 'CPH_NUMPRO' }, { 'CPI_LOTE', 'CP3_LOTE' } }, CPI->(IndexKey(1)) )
oModel:SetRelation('CPIDETAILN', { {'CPI_FILIAL','xFilial("CPI")'},{ 'CPI_CODEDT', 'CPH_CODEDT' }, { 'CPI_NUMPRO', 'CPH_NUMPRO' }, { 'CPI_LOTE', 'CP3_LOTE' } }, CPI->(IndexKey(1)) )
oModel:SetRelation('CP6DETAIL', { {'CP6_FILIAL','xFilial("CP6")'},{ 'CP6_CODEDT', 'CPH_CODEDT' }, { 'CP6_NUMPRO', 'CPH_NUMPRO' } , { 'CP6_REVISA', 'CO3_REVISA' } }, CP6->(IndexKey(1)) )
//Divisão das abas do mesmo modelo
oModel:GetModel('CPIDETAILP'):SetLoadFilter({{'CPI_TIPO',"'1'",MVC_LOADFILTER_EQUAL}})
oModel:GetModel('CPIDETAILN'):SetLoadFilter({{'CPI_TIPO',"'2'",MVC_LOADFILTER_EQUAL}})

//Colocado para não duplicar os dados
oModel:GetModel('CP3DETAIL'):SetOnlyQuery(.T.)
oModel:GetModel('CO2DETAIL'):SetOnlyQuery(.T.)
oModel:GetModel('CO3DETAIL'):SetOnlyQuery(.T.)
oModel:GetModel('CPIDETAILP'):SetOnlyQuery(.T.)

//Modelos não obrigatórios
oModel:GetModel( 'CPIDETAILN' ):SetOptional(.T.)

//Descrições
oModel:SetDescription( 'Manutenção da Ata' )
oModel:GetModel( 'CPHMASTER' ):SetDescription( STR0002 )				//'Cabeçalho da Ata'
oModel:GetModel( 'CP3DETAIL' ):SetDescription( STR0003 )				//'Lotes'
oModel:GetModel( 'CO2DETAIL' ):SetDescription( STR0004 )				//'Produtos'
oModel:GetModel( 'CO3DETAIL' ):SetDescription( STR0005 )				//'Licitantes'
oModel:GetModel( 'CPIDETAILP' ):SetDescription( STR0006 )				//'Participantes'
oModel:GetModel( 'CPIDETAILN' ):SetDescription( STR0007 )				//'Não Participantes'

oModel:SetActivate({|oModel| GCP300Bloc(@oModel)})

If IsInCallStack('GCP300Manu')
	Gcp017BMod(oModel, {'CP3DETAIL', 'CO2DETAIL','CO3DETAIL','CPIDETAILP', 'CPIDETAILN'},.T.)
EndIf

Return oModel


//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Definição do interface

@author Flavio Lopes Rasta
@since 06/11/2013
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function ViewDef()
Local oView
Local oModel 		:= FWLoadModel( 'GCPA301' )
Local oStruCPH	:= FWFormStruct(2, 'CPH')
Local oStruCP3	:= FWFormStruct(2, 'CP3', {|cCampo| !AllTrim(cCampo) $ "CP3_CODEDT, CP3_NUMPRO, CP3_REVISA"})
Local oStruCO2	:= FWFormStruct(2, 'CO2', {|cCampo| !AllTrim(cCampo) $ "CO2_ITEM, CO2_CODEDT, CO2_NUMPRO, CO2_REVISA, CO2_LOTE, CO2_STATUS, CO2_REMAN"} )
Local oStruCO3	:= FWFormStruct(2, 'CO3', {|cCampo| !AllTrim(cCampo) $ "CO3_CODEDT, CO3_NUMPRO, CO3_CODPRO, CO3_REVISA, CO3_LOTE"} )
Local oStruCPIP	:= FWFormStruct(2, 'CPI', {|cCampo| !AllTrim(cCampo) $ "CPI_CODEDT, CPI_NUMPRO,CPI_CODPRO,CPI_LOTE,CPI_TIPO"} )
Local oStruCPIN	:= FWFormStruct(2, 'CPI', {|cCampo| !AllTrim(cCampo) $ "CPI_CODEDT, CPI_NUMPRO,CPI_CODPRO,CPI_LOTE,CPI_TIPO"} )

oView := FWFormView():New()
oView:SetModel(oModel)
oView:AddField('VIEW_CPH' , oStruCPH, 'CPHMASTER' )
oView:AddGrid( 'VIEW_CP3' , oStruCP3, 'CP3DETAIL' ) 
oView:AddGrid( 'VIEW_CO2' , oStruCO2, 'CO2DETAIL')
oView:AddGrid( 'VIEW_CO3' , oStruCO3, 'CO3DETAIL')
oView:AddGrid( 'VIEW_CPIN' , oStruCPIP, 'CPIDETAILN')
oView:AddGrid( 'VIEW_CPIP' , oStruCPIN, 'CPIDETAILP')

oView:CreateHorizontalBox( 'SUPERIOR', 33)
oView:CreateHorizontalBox( 'MEIO', 33)
oView:CreateHorizontalBox( 'INFERIOR', 33)

//Folder do meio
oView:CreateFolder( 'FLDMEIO', 'MEIO')
oView:AddSheet('FLDMEIO','FLDLOTE',STR0003)					//'Lote'
oView:AddSheet('FLDMEIO','FLDPRODUTO',STR0004)				//'Produto'
oView:CreateHorizontalBox('LOTE'  	,100,,,"FLDMEIO","FLDLOTE")
oView:CreateHorizontalBox('PROD'  	,100,,,"FLDMEIO","FLDPRODUTO")



//Folder de Baixo
oView:CreateVerticalBox( 'INFERIORVERT', 100, 'INFERIOR')

oView:CreateFolder( 'FLINFERIOR', 'INFERIORVERT')
oView:AddSheet('FLINFERIOR','FLLICITANTES',STR0005)				//'Licitantes'
oView:CreateVerticalBox( 'LICITA', 100,,,'FLINFERIOR','FLLICITANTES')
oView:CreateVerticalBox( 'BTREPACTUA', 100,,.T.,'FLINFERIOR','FLLICITANTES')
oView:AddOtherObject("OTHER_PANEL", {|oPanel| A300BtRep( oPanel, oView)})

oView:AddSheet('FLINFERIOR','FLPARTICIPA',STR0006)				//'Participantes'
oView:CreateVerticalBox('PARTI'	,100,,,'FLINFERIOR','FLPARTICIPA')
oView:CreateVerticalBox( 'BTSALDOP', 100,,.T.,'FLINFERIOR','FLPARTICIPA')
oView:AddOtherObject("OTHER_PANELP", {|oPanel| A300BtSld( oPanel, oView, oModel)})

oView:AddSheet('FLINFERIOR','FLNPARTICIPA',STR0007)				//'Não Participantes'
oView:CreateVerticalBox('NPARTI'	,100,,,'FLINFERIOR','FLNPARTICIPA')
oView:CreateVerticalBox( 'BTSALDON', 100,,.T.,'FLINFERIOR','FLNPARTICIPA')
oView:AddOtherObject("OTHER_PANELN", {|oPanel| A300BtSld( oPanel, oView, oModel)})

oView:SetOwnerView('VIEW_CPH','SUPERIOR')
oView:SetOwnerView('VIEW_CP3', 'LOTE' )
oView:SetOwnerView('VIEW_CO2', 'PROD' )
oView:SetOwnerView('VIEW_CO3', 'LICITA' )
oView:SetOwnerView('VIEW_CPIP', 'PARTI' )
oView:SetOwnerView('VIEW_CPIN', 'NPARTI' )
oView:SetOwnerView('OTHER_PANEL', 'BTREPACTUA')
oView:SetOwnerView('OTHER_PANELP', 'BTSALDOP')
oView:SetOwnerView('OTHER_PANELN', 'BTSALDON')

If IsInCallStack('GCP300Manu') .Or. FunName() == 'GCPA200'
	oStruCPH:SetProperty('*', 	MVC_VIEW_CANCHANGE,.F.) //Desabilita os campos
EndIf

If FunName() == 'GCPA200'
	oStruCPH:SetProperty('*', 	MVC_VIEW_CANCHANGE  ,.F.) //Desabilita os campos
	oStruCPH:SetProperty('CPH_NUMATA', 	MVC_VIEW_CANCHANGE,.T.) //Desabilita os campos
EndIf	

oStruCPIN:SetProperty('CPI_QTDRES', MVC_VIEW_CANCHANGE, .F.)	//Habilita este campo
oStruCPIN:SetProperty('CPI_QTDCON', MVC_VIEW_CANCHANGE, .F.)	//Habilita este campo
oStruCPIN:SetProperty('CPI_SALDO', MVC_VIEW_CANCHANGE, .F.)	//Habilita este campo

oView:AddUserButton(STR0008, 'CLIPS', {|oView|  GCP300Sld(oModel,oView)})		//'Manutencao Saldo'
/*oView:EnableTitleView('VIEW_CPH')
oView:EnableTitleView('VIEW_CP3')
oView:EnableTitleView('VIEW_CO2')
oView:EnableTitleView('VIEW_CO3')
oView:EnableTitleView('VIEW_CPI')*/

Return oView

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Definição do menu

@author Flavio Lopes Rasta
@since 06/11/2013
@version P11
@return aRotina
/*/
//-------------------------------------------------------------------

Static Function MenuDef()
Local aRotina := {}

ADD OPTION aRotina Title STR0009			Action 'VIEWDEF.GCPA300' OPERATION 2 ACCESS 0					//'Visualizar' 
ADD OPTION aRotina Title STR0010			Action 'VIEWDEF.GCPA300' OPERATION 3 ACCESS 0					//'Comprar'
//ADD OPTION aRotina Title 'Alterar'			Action 'VIEWDEF.GCPA120' OPERATION 4 ACCESS 0
//ADD OPTION aRotina Title 'Excluir'			Action 'VIEWDEF.GCPA300' OPERATION 5 ACCESS 0//'Excluir'
//ADD OPTION aRotina Title 'Suspender'			Action 'GCPASUSPEND()'	OPERATION MODEL_OPERATION_UPDATE	ACCESS 0//'Carrega Check-list'
ADD OPTION aRotina Title STR0011	Action 'VIEWDEF.GCPA301'		OPERATION MODEL_OPERATION_UPDATE	ACCESS 0				//'Manutenção da Ata'
ADD OPTION aRotina Title STR0012	Action 'GCPARETOMA()'	OPERATION MODEL_OPERATION_UPDATE	ACCESS 0						//'Acompanhar Saldos'
ADD OPTION aRotina Title STR0013	Action 'GCPAREPAC()'	OPERATION MODEL_OPERATION_UPDATE	ACCESS 0						//'Repactuar Preços'
ADD OPTION aRotina Title STR0014	Action 'GCPASUSPEND()'	OPERATION MODEL_OPERATION_UPDATE	ACCESS 0						//'Suspender'
ADD OPTION aRotina Title STR0015	Action 'GCPARETOMA()'	OPERATION MODEL_OPERATION_UPDATE	ACCESS 0						//'Retomar'
ADD OPTION aRotina Title STR0016	Action 'GCPACANCELA()'	OPERATION MODEL_OPERATION_UPDATE	ACCESS 0						//'Cancelar'

Return aRotina

