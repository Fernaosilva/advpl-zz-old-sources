#INCLUDE "Protheus.ch"
#INCLUDE "RU07D02.ch"
#INCLUDE "FWMVCDEF.CH"

Static cAliasTmpA as Character
//-------------------------------------------------------------------
/*/{Protheus.doc} RU07D02
Employee’s Awards Register File 

@author Anastasiya Kulagina
@since 12/01/2018
@version 1.0
@project MA3 - Russia
/*/
Function RU07D02()
Local oBrowse as Object
	
Private oTmpTable as Object
	
oBrowse := BrowseDef()
	
oBrowse:Activate()
	
oTmpTable:Delete() 
	
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} BrowseDef
Browse definition.

@author Anastasiya Kulagina
@since 12/01/2018
@version 1.0
@project MA3 - Russia
/*/
Static Function BrowseDef()
Local aFields 	as Array
Local aIndex 	as Array
Local aSeek 	as Array
Local oBrwTMP 	as Object
Local cFiltraRh as Character
	

	
aFields		:= {}
aIndex    	:= {}
aSeek     	:= {}
oTmpTable 	:= Nil
	
cAliasTmpA := fRD0Alias(aFields,aSeek,aIndex)
	
oBrwTMP := FWmBrowse():New()
oBrwTMP:SetAlias( cAliasTmpA )
        // Setting Legend
oBrwTMP:AddLegend( "ACTIVE == '2'", "GREEN", STR0011 )
oBrwTMP:AddLegend( "ACTIVE == '1'", "RED" , STR0012 )

oBrwTMP:SetFields(aFields)
oBrwTMP:SetDescription(STR0001) // Employee’s Awards
oBrwTMP:SetQueryIndex(aIndex)
oBrwTMP:SetSeek(.T.,aSeek)
oBrwTMP:DisableDetails() 
	
Return ( oBrwTMP ) 

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Model Definition.

@author Anastasiya Kulagina
@since 12/01/2018
@version 1.0
@project MA3 - Russia
/*/
Static Function ModelDef()
Local oModel		as Object
Local oStructTMP 	as Object
Local oStructF4I 	as Object	 
		
oModel:= MPFormModel():New("RU07D02", /*bPreValid*/,/* bTudoOK*/, /* bCommit*/, /*bCancel*/)
oModel:SetDescription( STR0001 ) //"Employee’s Awards" 
	    
// Header structure - RD0 Persons (temporary file)
oStructTMP := DefStrModel(cAliasTmpA, STR0001)

oModel:AddFields("RU07D02_MRD0", NIL, oStructTMP )
oModel:GetModel("RU07D02_MRD0"):SetDescription( STR0001 ) //"Employee’s Awards" 
oModel:GetModel("RU07D02_MRD0"):SetOnlyQuery(.T.)
oModel:GetModel("RU07D02_MRD0"):SetOnlyView(.T.)
	
// Items structure - F4I Employee’s Awards
oStructF4I := FWFormStruct(1, "F4I")

oModel:AddGrid("RU07D02_MF4I", "RU07D02_MRD0", oStructF4I,, /*bLinOk*/  )

oModel:GetModel("RU07D02_MF4I"):SetUniqueLine( { 'F4I_SEQ', 'F4I_GRPAWD', 'F4I_DGRAWD', 'F4I_DSUBAW', 'F4I_TPAWRD', 'F4I_STAWRD', 'F4I_TXAWRD' } )
oModel:SetPrimaryKey({ 'F4I_FILIAL','F4I_CODE','F4I_SEQ','F4I_GRPAWD'})

oModel:GetModel("RU07D02_MF4I"):SetDescription( STR0001 ) //"Employee’s Awards" 
oModel:GetModel("RU07D02_MF4I"):SetOptional( .T. )
	
oModel:SetRelation( "RU07D02_MF4I", { { "F4I_FILIAL", 'BRANCH' }, { "F4I_CODE", 'CODE' }}, F4I->( IndexKey( 1 ) ) )
	
oModel:SetVldActivate( { |oModel|  RD02VldIni( oModel,oModel:GetOperation(),cAliasTmpA ) } )  

Return ( oModel )

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View Definition.

@author Anastasiya Kulagina
@since 12/01/2018
@version 1.0
@project MA3 - Russia
/*/
Static Function ViewDef()
Local oView 		as Object
Local oModel 		as Object
Local oStructTMP 	as Object
Local oStructF4I 	as Object
	
oModel := FWLoadModel("RU07D02")
	
oView := FWFormView():New()
oView:SetModel(oModel)
	
// Header structure - RD0 Persons (temporary file)
oStructTMP := DefStrView()
oStructTMP:SetNoFolder()
oView:AddField("RU07D02_VRD0", oStructTMP, "RU07D02_MRD0" )
oView:SetViewProperty("RU07D02_VRD0","OnlyView")
	
// Items structure - F4I Employee’s Awards
oStructF4I := FWFormStruct(2, "F4I")
oStructF4I:RemoveField( "F4I_CODE" )
oView:AddGrid("RU07D02_VF4I", oStructF4I, "RU07D02_MF4I" )
oView:AddIncrementField( "RU07D02_VF4I", "F4I_SEQ" )
	
oView:CreateHorizontalBox("RD0_HEAD", 15)
oView:CreateHorizontalBox("F4I_ITEM", 85)
	
oView:SetOwnerView( "RU07D02_VRD0", "RD0_HEAD" )
oView:SetOwnerView( "RU07D02_VF4I", "F4I_ITEM" )
oView:SetCloseOnOk( { || .T. } )

Return ( oView )


//-------------------------------------------------------------------
/*/{Protheus.doc} RD02VldIni
Check if there is record for Employee’s Awards.

@author Anastasiya Kulagina
@since 12/01/2018
@version 1.0
@project MA3 - Russia
/*/
Static Function RD02VldIni(oModel as Object, nOperacao as Numeric, cAlias as Characte)
Local aArea as Array
Local lRet 	as Logical
aArea	:= GetArea()
lRet	:= .T.
	
If nOperacao == MODEL_OPERATION_DELETE 
if   RD02Null(cAlias)
Help(,,'HELP',, STR0008 ,1,0 ) //"There is no record of Employee’s Awards for this employee."
lRet := .F.
endif
EndIf
	
RestArea( aArea )

Return ( lRet )

//-------------------------------------------------------------------
/*/{Protheus.doc} RD02Null
Check if there is record for Employee’s Awards.

@author Anastasiya Kulagina
@since 12/01/2018
@version 1.0
@project MA3 - Russia
/*/
Static Function RD02Null(cAlias as Character )
Local aArea as Array
Local lRet	as Logical
	
lRet	:= .T.
	
aArea := GetArea()
	
DbSelectArea( "F4I" )
F4I -> ( DbSetOrder( 1 ) )
If DbSeek( ( cAlias ) -> BRANCH + ( cAlias ) -> CODE )
lRet := .F.
EndIf
	
RestArea( aArea )

Return ( lRet )


//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Menu Definition.

@author Anastasiya Kulagina
@since 12/01/2018
@version 1.0
@project MA3 - Russia
/*/
Static Function MenuDef()
Local aRotina as Array

aRotina := {}

ADD OPTION aRotina TITLE STR0005 	ACTION 'VIEWDEF.RU07D02'	OPERATION 2 ACCESS 0 //"View" 
ADD OPTION aRotina TITLE STR0006 	ACTION 'VIEWDEF.RU07D02' 	OPERATION 4 ACCESS 0 //"Update"
ADD OPTION aRotina TITLE STR0007 	ACTION 'VIEWDEF.RU07D02' 	OPERATION 5 ACCESS 0 //"Delete" 
ADD OPTION aRotina TITLE STR0010 	ACTION 'fRD0Legend()' 	    OPERATION 10 ACCESS 0 //"Legend"

Return aRotina
//-------------------------------------------------------------------
