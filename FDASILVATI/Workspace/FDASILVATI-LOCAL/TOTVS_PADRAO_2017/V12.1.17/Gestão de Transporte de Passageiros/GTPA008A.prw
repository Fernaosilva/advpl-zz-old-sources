#Include 'Protheus.ch'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'GTPA008a.CH'

//--------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Definição do modelo de dados do cadastro de colaboradores
@author Gestão de Transporte de Passageiros 
@version 12
@since 26/09/2014
@return oModel
@obs 
@sample
 /*/
//--------------------------------------------------------------------------------------------------------
Static Function ModelDef()

Local oModel		:= Nil
Local oStru 		:= FWFormStruct( 1, 'GYG' )
Local oStruRA4 	:= FWFormStruct( 1, 'RA4' , {|cCampo| Alltrim(cCampo)$ "|RA4_CURSO|RA4_DESCCU|RA4_ENTIDA|RA4_DESCEN|RA4_VALIDA|" } )
Local oStruRBI 	:= FWFormStruct( 1, 'RBI' , {|cCampo| Alltrim(cCampo)$ "|RBI_HABIL|RBI_DHABIL|" } )

oModel 	:= MPFormModel():New('GTPA008A' )

oModel:AddFields( 'GYGMASTER', /*cOwner*/, oStru)
oModel:AddGrid( 'RA4DETAIL', 'GYGMASTER', oStruRA4)
oModel:AddGrid( 'RBIDETAIL', 'GYGMASTER', oStruRBI)

oModel:SetRelation( 'RA4DETAIL', { { 'RA4_FILIAL', 'xFilial( "RA4" )' }, { 'RA4_MAT', 'GYG_FUNCIO' } }, RA4->( IndexKey( 1 ) ) )
oModel:SetRelation( 'RBIDETAIL', { { 'RBI_FILIAL', 'xFilial( "RBI" )' }, { 'RBI_MAT', 'GYG_FUNCIO' } }, RBI->( IndexKey( 1 ) ) )

oModel:SetPrimaryKey({"GYG_FILIAL", "GYG_CODIGO"})

oModel:SetDescription( STR0001 )

oStruRA4:SetProperty("RA4_DESCCU",MODEL_FIELD_INIT, { || TrmDesc("RA1",RA4->RA4_CURSO,"RA1->RA1_DESC") } )
oStruRA4:SetProperty("RA4_DESCEN",MODEL_FIELD_INIT, { || TrmDesc("RA0",RA4->RA4_ENTIDA,"RA0->RA0_DESC") } )

oModel:GetModel( 'GYGMASTER' ):SetDescription( STR0001 ) //	'Cadastro de Colaboradores'
	
Return oModel 

//--------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Definição da visão do cadastro de colaboradores
@author Gestão de Transporte de Passageiros 
@version 12
@since 26/09/2014
@return oView
@obs 
@sample
/*/
//--------------------------------------------------------------------------------------------------------
Static Function ViewDef()

Local oView
Local oModel 		:= FWLoadModel( 'GTPA008A' )
Local oStru 		:= FWFormStruct( 2, 'GYG' )
Local oStruRA4	:= FWFormStruct( 2, 'RA4', {|cCampo| Alltrim(cCampo)$ "|RA4_CURSO|RA4_DESCCU|RA4_ENTIDA|RA4_DESCEN|RA4_VALIDA|" } )
Local oStruRBI	:= FWFormStruct( 2, 'RBI', {|cCampo| Alltrim(cCampo)$ "|RBI_HABIL|RBI_DHABIL|" } )

	
oView := FWFormView():New()
oView:SetModel( oModel )

oView:AddField( 'VIEW_GYG', oStru, 'GYGMASTER' )

oView:AddGrid( 'VIEW_RA4', oStruRA4, 'RA4DETAIL')
oView:AddGrid( 'VIEW_RBI', oStruRBI, 'RBIDETAIL')

oView:CreateFolder( 'FOLDER1')

oView:AddSheet( 'FOLDER1', 'ABA01', STR0002) //"Cadastro"
oView:AddSheet( 'FOLDER1', 'ABA02', STR0003) //"Habilidades/Cursos"

oView:CreateHorizontalBox( 'ID_ABA01', 100, , , 'FOLDER1', 'ABA01')
oView:CreateHorizontalBox( 'CURSO', 50, , , 'FOLDER1', 'ABA02')
oView:CreateHorizontalBox( 'HABIL', 50, , , 'FOLDER1', 'ABA02')

oView:SetOwnerView( 'VIEW_GYG', 'ID_ABA01' )
oView:SetOwnerView( 'VIEW_RA4', 'CURSO' )
oView:SetOwnerView( 'VIEW_RBI', 'HABIL' )

oView:EnableTitleView('VIEW_RA4',STR0004) //'Cursos'
oView:EnableTitleView('VIEW_RBI',STR0005) //'Habilidades'

	
Return oView 


