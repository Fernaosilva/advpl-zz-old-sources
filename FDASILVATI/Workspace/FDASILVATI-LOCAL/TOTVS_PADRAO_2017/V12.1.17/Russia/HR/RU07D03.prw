#INCLUDE "Protheus.ch"
#INCLUDE "ru07d03.ch"
#INCLUDE "FWMVCDEF.CH"

Static 	cAliasTmpR as Character

//-------------------------------------------------------------------
/*/{Protheus.doc} RU07D03
Residence Status Register File 

@author ekaterina.moskovkira
@since 09/01/2018
@version 1.0
@project MA3 - Russia
/*/

Function RU07D03()

Local oBrowse as Object

Private oTmpTable as Object

oBrowse := BrowseDef()

oBrowse:Activate()

oTmpTable:Delete() 
	
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} BrowseDef
Browse definition.

@author ekaterina.moskovkira
@since 09/01/2018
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

cAliasTmpR 	:= fRD0Alias(aFields,aSeek,aIndex)

oBrwTMP 	:= FWmBrowse():New()

oBrwTMP:SetAlias( cAliasTmpR )
// Setting Legend
oBrwTMP:AddLegend( "ACTIVE == '2'", "GREEN", STR0012 )
oBrwTMP:AddLegend( "ACTIVE == '1'", "RED"  , STR0013 )

oBrwTMP:SetFields( aFields )
oBrwTMP:SetDescription( STR0001 ) // Residence Status
oBrwTMP:SetQueryIndex( aIndex )
oBrwTMP:SetSeek( .T., aSeek )
oBrwTMP:DisableDetails() 
	
Return ( oBrwTMP ) 

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Model Definition.

@author ekaterina.moskovkira
@since 09/01/2018
@version 1.0
@project MA3 - Russia
/*/
Static Function ModelDef()

Local oModel		as Object
Local oStructTMP 	as Object
Local oStructF4Z 	as Object	 
	
oModel	:= MPFormModel():New( "RU07D03")
oModel:SetDescription( STR0001 ) //"Residence Status" 
    
// Header structure - RD0 Persons (temporary file)
oStructTMP	:= DefStrModel(cAliasTmpR, STR0001)

oModel:AddFields( "RU07D03_MRD0", NIL, oStructTMP )
oModel:GetModel ( "RU07D03_MRD0" ):SetDescription( STR0001 ) //"Residence Status" 
oModel:GetModel ( "RU07D03_MRD0" ):SetOnlyQuery( .T.)
oModel:GetModel ( "RU07D03_MRD0" ):SetOnlyView( .T.)

// Items structure - F4Z Residence Status
oStructF4Z 	:= FWFormStruct( 1, "F4Z" )

oModel:AddGrid( "RU07D03_MF4Z", "RU07D03_MRD0", oStructF4Z, , /*bLinOk*/ )

oModel:GetModel( "RU07D03_MF4Z"):SetUniqueLine( ;
				{ 'F4Z_SEQ', 'F4Z_RESSTC', 'F4Z_RESSTD', 'F4Z_NMPERM', 'F4Z_DTEXY', 'F4Z_DISSUE', 'F4Z_DTENT', 'F4Z_PASNMR' } )
				
oModel:SetPrimaryKey( {'F4Z_FILIAL','F4Z_CODE','F4Z_SEQ'} )

oModel:GetModel( "RU07D03_MF4Z" ):SetDescription( STR0001 ) //"Residence Status" 
oModel:GetModel( "RU07D03_MF4Z" ):SetOptional( .T. )

oModel:SetRelation( "RU07D03_MF4Z", { { "F4Z_FILIAL", 'BRANCH' }, { "F4Z_CODE", 'CODE' }}, F4Z->( IndexKey( 1 ) ) )

oModel:SetVldActivate( { |oModel|  RD03VldIni( oModel,oModel:GetOperation(), cAliasTmpR ) } )  

Return ( oModel )

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View Definition.

@author ekaterina.moskovkira
@since 09/01/2018
@version 1.0
@project MA3 - Russia
/*/
Static Function ViewDef()

Local oView 		as Object
Local oModel 		as Object
Local oStructTMP 	as Object
Local oStructF4Z 	as Object

oModel	:= FWLoadModel( "RU07D03" )

oView	:= FWFormView():New()
oView:SetModel( oModel )

// Header structure - RD0 Persons (temporary file)
oStructTMP	:= DefStrView()
oStructTMP:SetNoFolder()
	
oView:AddField( "RU07D03_VRD0", oStructTMP, "RU07D03_MRD0" )
oView:SetViewProperty( "RU07D03_VRD0","OnlyView" )

//oView:AddUserButton( STR0010, 'CLIPS', { |oView| fRD0Legend() } )  //Legend

// Items structure - F4Z Residence Status
oStructF4Z := FWFormStruct( 2, "F4Z" )
oStructF4Z:RemoveField( "F4Z_CODE" )
oView:AddGrid( "RU07D03_VF4Z", oStructF4Z, "RU07D03_MF4Z" )
oView:AddIncrementField( "RU07D03_VF4Z", "F4Z_SEQ" )

oView:CreateHorizontalBox( "RD0_HEAD", 15 )
oView:CreateHorizontalBox( "F4Z_ITEM", 85 )

oView:SetOwnerView( "RU07D03_VRD0", "RD0_HEAD" )
oView:SetOwnerView( "RU07D03_VF4Z", "F4Z_ITEM" )

oView:SetCloseOnOk( { || .T. } )

Return ( oView )

//-------------------------------------------------------------------
/*/{Protheus.doc} RD03VldIni
Check if there is record for Residence Status.

@author ekaterina.moskovkira
@since 09/01/2018
@version 1.0
@project MA3 - Russia
/*/
Static Function RD03VldIni( oModel as Object, nOperacao as Numeric, cAlias as Character )

Local aArea as Array
Local lRet 	as Logical
aArea	:= GetArea()
lRet	:= .T.

If nOperacao == MODEL_OPERATION_DELETE 
	if RD03Null(cAlias)
		Help( , , 'HELP', , STR0008, 1, 0 ) //"There is no record of Residence Status for this employee."
		lRet := .F.
	EndIf
EndIf

RestArea( aArea )

Return ( lRet )

//-------------------------------------------------------------------
/*/{Protheus.doc} RD03Null
Check if there is record for Residence Status.

@author ekaterina.moskovkira
@since 09/01/2018
@version 1.0
@project MA3 - Russia
/*/
Static Function RD03Null( cAlias as Character )

Local aArea as Array
Local lRet	as Logical

lRet	:= .T.

aArea := GetArea()

DbSelectArea( "F4Z" )
F4Z -> ( DbSetOrder( 1 ) )
If DbSeek( ( cAlias ) -> BRANCH + ( cAlias ) -> CODE )
	lRet := .F.
EndIf

RestArea( aArea )

Return ( lRet )

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Menu Definition.

@author ekaterina.moskovkira
@since 09/01/2018
@version 1.0
@project MA3 - Russia
/*/
Static Function MenuDef()
Local aRotina as Array

aRotina := {}

ADD OPTION aRotina TITLE STR0005 	ACTION 'VIEWDEF.RU07D03'	OPERATION 2  ACCESS 0 //"View" 
ADD OPTION aRotina TITLE STR0006 	ACTION 'VIEWDEF.RU07D03' 	OPERATION 4  ACCESS 0 //"Update"
ADD OPTION aRotina TITLE STR0007 	ACTION 'VIEWDEF.RU07D03' 	OPERATION 5  ACCESS 0 //"Delete"
ADD OPTION aRotina TITLE STR0016 	ACTION 'fRD0Legend()' 		OPERATION 10 ACCESS 0 //"Legend"  

Return ( aRotina )