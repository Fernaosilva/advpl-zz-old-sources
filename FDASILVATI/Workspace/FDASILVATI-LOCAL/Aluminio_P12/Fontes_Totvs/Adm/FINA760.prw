#Include "Protheus.ch"
#Include "FWMVCDef.ch"
#Include "FINA760.ch"

/*/{Protheus.doc} FINA760
Rotina de cadastro de situações do documento hábil 

@author Pedro Alencar	
@since 03/11/2014	
@version P11.80
/*/
Function FINA760()
	Local oBrowse
	
	oBrowse := FWMBrowse():New()
	oBrowse:SetAlias( "FV3" )
	oBrowse:SetDescription( OemToAnsi(STR0001) ) //"Situações do Documento Hábil"
	
	oBrowse:SetMenuDef( "FINA760" )
	oBrowse:Activate()
Return Nil

/*/{Protheus.doc} MenuDef
Definição do menu da tela de cadastro de situações do documento hábil

@author Pedro Alencar	
@since 03/11/2014	
@version P11.80
/*/
Static Function MenuDef()
	Local aRotina := {}

	ADD OPTION aRotina TITLE OemToAnsi(STR0002) ACTION "VIEWDEF.FINA760" OPERATION 2 ACCESS 0 //"Visualizar"	 
Return aRotina

/*/{Protheus.doc} ModelDef
Definição do Model da tela de cadastro de situações do documento hábil

@author Pedro Alencar	
@since 03/11/2014	
@version P11.80
/*/
Static Function ModelDef()
	Local oStruFV3 := FWFormStruct(1,"FV3")
	Local oStruFV4 := FWFormStruct(1,"FV4")	
	Local oModel
	Local aRelation := { { "FV4_FILIAL", "FWxFilial('FV4')" } , { "FV4_TIPODC", "FV3_TIPODC" }, ;
		                	{ "FV4_SECAO", "FV3_SECAO" }, { "FV4_SITUAC", "FV3_SITUAC" }  }
		                	
	oModel := MPFormModel():New( "FINA760" )	
	oModel:AddFields( "FV3MASTER", , oStruFV3 )
	oModel:AddGrid( "FV4DETAIL", "FV3MASTER", oStruFV4 )
	
	oModel:GetModel("FV4DETAIL"):SetUniqueLine({"FV4_IDCAMP"})	
	oModel:SetRelation( "FV4DETAIL", aRelation, FV4->( IndexKey( 1 ) ) )	
Return oModel

/*/{Protheus.doc} ViewDef
Definição do view da tela de cadastro de situações do documento hábil

@author Pedro Alencar	
@since 03/11/2014	
@version P11.80
/*/
Static Function ViewDef()
	Local oModel   := FWLoadModel( "FINA760" )
	Local oStruFV3 := FWFormStruct( 2, "FV3" )
	Local oStruFV4 := FWFormStruct( 2, "FV4" )		
	Local oView

	oView := FWFormView():New()
	oView:SetModel( oModel )
	
	oStruFV4:RemoveField( "FV4_IDCAMP" )
	oStruFV4:RemoveField( "FV4_TAGXML" )
	
	oView:AddField( "ViewField", oStruFV3, "FV3MASTER" )
	oView:AddGrid( "ViewGrid", oStruFV4, "FV4DETAIL" )
	
	oView:CreateHorizontalBox( "ViewFV3", 30 ) 
	oView:CreateHorizontalBox( "GridFV4", 70 )
	oView:SetOwnerView( "ViewField", "ViewFV3" )	 
	oView:SetOwnerView( "ViewGrid", "GridFV4" ) 
	
	oView:EnableTitleView( "ViewField", OemToAnsi(STR0001) ) //"Situações do Documento Hábil"
Return oView