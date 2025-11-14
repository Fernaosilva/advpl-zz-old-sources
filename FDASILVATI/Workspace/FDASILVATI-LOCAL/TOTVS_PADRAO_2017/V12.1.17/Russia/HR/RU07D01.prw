#INCLUDE "Protheus.ch"
#INCLUDE "RU07D01.ch"
#INCLUDE "FWMVCDEF.CH"

Static 	cAliasTmpD as Character

//-------------------------------------------------------------------
/*/{Protheus.doc} RU07D01
Tax Deductions Register File 

@author raquel.andrade
@since 19/01/2018
@version 1.0
@project MA3 - Russia
/*/
Function RU07D01()
Local oBrowse as Object

Private oTmpTable as Object

oBrowse := BrowseDef()

oBrowse:Activate()

oTmpTable:Delete() 
	
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} BrowseDef
Browse definition.

@author raquel.andrade
@since 19/01/2018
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

cAliasTmpD 	:= fRD0Alias(aFields,aSeek,aIndex)

oBrwTMP	:= FWmBrowse():New()
oBrwTMP:SetAlias( cAliasTmpD )
oBrwTMP:SetFields( aFields )
oBrwTMP:SetDescription( STR0001 ) //"Personal Data"  
oBrwTMP:SetQueryIndex( aIndex )
oBrwTMP:SetSeek( .T., aSeek )
oBrwTMP:DisableDetails() 
oBrwTMP:AddLegend( "ACTIVE == '2'", "GREEN", STR0009 ) 	// "Active"
oBrwTMP:AddLegend( "ACTIVE == '1'", "RED" , STR0010 ) 	// "Unactive"
	
Return ( oBrwTMP ) 

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Model Definition.

@author raquel.andrade
@since 19/01/2018
@version 1.0
@project MA3 - Russia
/*/
Static Function ModelDef()
Local oModel		as Object
Local oStructTMP 	as Object
Local oStructF4J 	as Object
Local oStructSRB 	as Object
Local oStructF4M 	as Object
Local oStructDOC 	as Object
Local oStructF4G 	as Object	
Local oStructF4L 	as Object	 
Local oStructF4H 	as Object

	
oModel:= MPFormModel():New("RU07D01", /*bPreValid*/,/* bTudoOK*/, { | oModel | RD01Rec(oModel) }, /*bCancel*/)
oModel:SetDescription( STR0001 ) //"Personal Data"  
    
// Header structure - RD0 Persons (temporary file)
oStructTMP := DefStrModel(cAliasTmpD,STR0001)
oModel:AddFields("RU07D01_MRD0", NIL, oStructTMP )
oModel:GetModel("RU07D01_MRD0"):SetDescription( STR0001 ) //"Personal Data" 
oModel:GetModel("RU07D01_MRD0"):SetOnlyQuery(.T.)
oModel:GetModel("RU07D01_MRD0"):SetOnlyView(.T.)

// Items structure - F4J Marital Status
oStructF4J := FWFormStruct(1, "F4J")
oModel:AddGrid("RU07D01_MF4J", "RU07D01_MRD0", oStructF4J,, /*bLinOk*/  )
oModel:SetPrimaryKey({'F4J_FILIAL','F4J_CODE'})
oModel:GetModel("RU07D01_MF4J"):SetDescription( STR0004 ) //"Marital Status" 
oModel:GetModel("RU07D01_MF4J"):SetOptional( .T. ) 
oModel:SetRelation( "RU07D01_MF4J", { { "F4J_FILIAL", 'BRANCH' }, { "F4J_CODE", 'CODE' } }, F4J->( IndexKey( 1 ) ) )

// Items structure - F4M SNILS
oStructF4M := FWFormStruct(1, "F4M")
oModel:AddFields("RU07D01_MF4M", "RU07D01_MRD0", oStructF4M,, /*bLinOk*/  )
oModel:SetPrimaryKey({'F4M_FILIAL','F4M_CODE ','F4M_SNILS'})
oModel:GetModel("RU07D01_MF4M"):SetDescription( STR0006 ) //"SNILS" 
oModel:GetModel("RU07D01_MF4M"):SetOptional( .T. ) 
oModel:SetRelation( "RU07D01_MF4M", { { "F4M_FILIAL", 'BRANCH' }, { "F4M_CODE", 'CODE' } , { "F4M_SNILS", 'SNILS' }}, F4M->( IndexKey( 1 ) ) )

// Items structure - F4L Education
oStructF4L := FWFormStruct(1, "F4L")
oModel:AddGrid("RU07D01_MF4L", "RU07D01_MRD0", oStructF4L,, /*bLinOk*/  )
oModel:SetPrimaryKey({'F4L_FILIAL','F4L_CODE', 'F4L_SEQ'})
oModel:GetModel("RU07D01_MF4L"):SetDescription( STR0008 ) //"Education" 
oModel:GetModel("RU07D01_MF4L"):SetOptional( .T. ) 
oModel:SetRelation( "RU07D01_MF4L", { { "F4L_FILIAL", 'BRANCH' }, { "F4L_CODE", 'CODE' } }, F4L->( IndexKey( 1 ) ) )

// Items structure - F4H Military Services
oStructF4H := FWFormStruct(1, "F4H")
oModel:AddFields("RU07D01_MF4H", "RU07D01_MRD0", oStructF4H,, /*bLinOk*/  )
oModel:SetPrimaryKey({'F4H_FILIAL','F4H_CODE', 'F4H_MSSERS','F4H_MSNBR'})
oModel:GetModel("RU07D01_MF4H"):SetDescription( STR0009 ) //"Military Services" 
oModel:GetModel("RU07D01_MF4H"):SetOptional( .T. ) 
oModel:SetRelation( "RU07D01_MF4H", { { "F4H_FILIAL", 'BRANCH' }, { "F4H_CODE", 'CODE' } }, F4H->( IndexKey( 1 ) ) )

oModel:SetVldActivate( { |oModel|  RD01VldIni( oModel,oModel:GetOperation() ) } )  

Return ( oModel )

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View Definition.

@author raquel.andrade
@since 19/01/2018
@version 1.0
@project MA3 - Russia
/*/
Static Function ViewDef()
Local oView 		as Object
Local oModel 		as Object
Local oStructTMP 	as Object
Local oStructF4J 	as Object
Local oStructSRB 	as Object
Local oStructF4M 	as Object
Local oStructF4G 	as Object	
Local oStructF4L 	as Object	 
Local oStructF4H 	as Object

oModel := FWLoadModel("RU07D01")

oView := FWFormView():New()
oView:SetModel(oModel)

// Header structure - RD0 Persons (temporary file)
oStructTMP := DefStrView()
oStructTMP:SetNoFolder()
oView:AddField("RU07D01_VRD0", oStructTMP, "RU07D01_MRD0" )
oView:SetViewProperty("RU07D01_VRD0","OnlyView")

// Items structure - F4J Marital Status
oStructF4J := FWFormStruct(2, "F4J")
oStructF4J:RemoveField( "F4J_CODE" )
oView:AddGrid("RU07D01_VF4J", oStructF4J, "RU07D01_MF4J" )
oView:AddIncrementField( "RU07D01_VF4J", "F4J_SEQ" )

// Items structure - F4M SNILS
oStructF4M := FWFormStruct(2, "F4M")
oStructF4M:RemoveField( "F4M_CODE" )
oStructF4M:RemoveField( "F4M_SNILS" )
oView:AddField("RU07D01_VF4M", oStructF4M, "RU07D01_MF4M" )

// Items structure - F4L Education
oStructF4L := FWFormStruct(2, "F4L")
oStructF4L:RemoveField( "F4L_CODE" )
oView:AddGrid("RU07D01_VF4L", oStructF4L, "RU07D01_MF4L" )
oView:AddIncrementField("RU07D01_VF4L","F4L_SEQ")

// Items structure - F4H Military Services
oStructF4H := FWFormStruct(2, "F4H")
oStructF4H:RemoveField( "F4H_CODE" )
oView:AddField("RU07D01_VF4H", oStructF4H, "RU07D01_MF4H" )

oView:CreateHorizontalBox( 'SUPERIOR'	, 15 )
oView:CreateHorizontalBox( 'INFERIOR'  	, 85 )

oView:CreateFolder( 'PASTAS' , 'INFERIOR' )

oView:AddSheet( 'PASTAS', 'FLD01', STR0004 ) 	//"Marital Status" 
oView:AddSheet( 'PASTAS', 'FLD03', STR0006 ) 	//"SNILS"
oView:AddSheet( 'PASTAS', 'FLD05', STR0008 ) 	//"Education" 
oView:AddSheet( 'PASTAS', 'FLD06', STR0009) 	//"Military Services" 

oView:CreateHorizontalBox( 'ITEM1', 100,,,'PASTAS','FLD01' )
oView:CreateHorizontalBox( 'ITEM3', 100,,,'PASTAS','FLD03' )
oView:CreateHorizontalBox( 'ITEM5', 100,,,'PASTAS','FLD05' )
oView:CreateHorizontalBox( 'ITEM6', 100,,,'PASTAS','FLD06' )

oView:SetOwnerView( 'RU07D01_VRD0' , 'SUPERIOR'  )
oView:SetOwnerView( 'RU07D01_VF4J' , 'ITEM1'  )
oView:SetOwnerView( 'RU07D01_VF4M' , 'ITEM3'  )
oView:SetOwnerView( 'RU07D01_VF4L' , 'ITEM5'  )
oView:SetOwnerView( 'RU07D01_VF4H' , 'ITEM6'  )

oView:SetCloseOnOk( { || .T. } )

Return ( oView )

DMA3-55_Version1_ttte120
//-------------------------------------------------------------------
/*/{Protheus.doc} RD01VldIni
Check if there is record on Personal Data tables.

@author raquel.andrade
@since 19/01/2018
@version 1.0
@project MA3 - Russia
/*/
Static Function RD01VldIni(oModel as Object,nOperacao as Numeric,cAlias as Character)
Local aArea as Array
Local lRet 	as Logical
aArea	:= GetArea()
lRet	:= .T.

If nOperacao == MODEL_OPERATION_DELETE 
	If RD01Null(cAlias)
		Help(,,'HELP',, STR0012 ,1,0 ) //"There is no record of Personal Data for this employee." 
		lRet := .F.
	EndIf
EndIf



RestArea( aArea )

Return ( lRet )

//-------------------------------------------------------------------
/*/{Protheus.doc} RD01Null
Check if there is record on Personal Data tables.

@author raquel.andrade
@since 19/01/2018
@version 1.0
@project MA3 - Russia
/*/
Static Function RD01Null(cAlias as Character)
Local aArea as Array
Local lRet	as Logical

lRet	:= .T.

aArea := GetArea()

// Marital Status
DbSelectArea("F4J")
F4J->(DbSetOrder(1))
If DbSeek((cAlias)->BRANCH + (cAlias)->CODE)
	lRet := .F.
EndIf

// SNILS
DbSelectArea("F4M")
F4W->(DbSetOrder(1))
If DbSeek((cAlias)->BRANCH + (cAlias)->CODE)
	lRet := .F.
EndIf

// Education
DbSelectArea("F4L")
F4W->(DbSetOrder(1))
If DbSeek((cAlias)->BRANCH + (cAlias)->CODE)
	lRet := .F.
EndIf

// Military Services
DbSelectArea("F4H")
F4W->(DbSetOrder(1))
If DbSeek((cAlias)->BRANCH + (cAlias)->CODE)
	lRet := .F.
EndIf


RestArea(aArea)

Return ( lRet )

//-------------------------------------------------------------------
/*/{Protheus.doc} RD01Rec
Record of Personal Data tables.

@author raquel.andrade
@since 19/01/2018
@version 1.0
@project MA3 - Russia
/*/
Static Function RD01Rec(oModel)
Local aArea 	as Array 
Local oF4JGrid 	as Object
Local dF4JDtF	as Date
Local cF4JMrS	as Character

aArea  := GetArea()

FWFormCommit( oModel ) 

RestArea(aArea)

Return ( .T. )


//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Menu Definition.

@author raquel.andrade
@since 19/01/2018
@version 1.0
@project MA3 - Russia
/*/
Static Function MenuDef()
Local aRotina as Array

aRotina := {}

ADD OPTION aRotina TITLE STR0002 	ACTION 'VIEWDEF.RU07D01'	OPERATION 2 ACCESS 0 //"View" 
ADD OPTION aRotina TITLE STR0003 	ACTION 'VIEWDEF.RU07D01' 	OPERATION 4 ACCESS 0 //"Update"

Return aRotina