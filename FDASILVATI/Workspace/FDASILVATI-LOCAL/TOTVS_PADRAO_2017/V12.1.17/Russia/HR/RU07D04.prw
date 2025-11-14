#INCLUDE "Protheus.ch"
#INCLUDE "RU07D04.ch"
#INCLUDE "FWMVCDEF.CH"

Static cAliasTmp as Character 
//-------------------------------------------------------------------
/*/{Protheus.doc} RU07D04
Tax Deductions Register File 

@author raquel.andrade
@since 05/12/2017
@version 1.0
@project MA3 - Russia
/*/
Function RU07D04()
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
@since 05/12/2017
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

cAliasTmp 	:= fRD0Alias(aFields,aSeek,aIndex)

oBrwTMP 	:= FWmBrowse():New()
oBrwTMP:SetAlias( cAliasTmp )
oBrwTMP:SetFields( aFields )
oBrwTMP:SetDescription( STR0001 ) // Tax Deductions
oBrwTMP:SetQueryIndex( aIndex )
oBrwTMP:SetSeek( .T., aSeek )
oBrwTMP:DisableDetails()
oBrwTMP:AddLegend( "ACTIVE == '2'", "GREEN", STR0012 ) // Active
oBrwTMP:AddLegend( "ACTIVE == '1'", "RED" , STR0013 )  // Inactive
	
Return ( oBrwTMP ) 

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Model Definition.

@author raquel.andrade
@since 05/12/2017
@version 1.0
@project MA3 - Russia
/*/
Static Function ModelDef()
Local oModel		as Object
Local oStructTMP 	as Object
Local oStructF4W 	as Object	 
	
oModel:= MPFormModel():New("RU07D04", /*bPreValid*/,/* bTudoOK*/, /* bCommit*/, /*bCancel*/)
oModel:SetDescription( STR0001 ) //"Tax Deductions" 
    
// Header structure - RD0 Persons (temporary file)
oStructTMP := DefStrModel(cAliasTmp,STR0011)
oModel:AddFields("RU07D04_MRD0", NIL, oStructTMP )
oModel:GetModel("RU07D04_MRD0"):SetDescription( STR0001 ) //"Tax Deductions" 
oModel:GetModel("RU07D04_MRD0"):SetOnlyQuery(.T.)
oModel:GetModel("RU07D04_MRD0"):SetOnlyView(.T.)

// Items structure - F4W Tax Deductions
oStructF4W := FWFormStruct(1, "F4W")
oModel:AddGrid("RU07D04_MF4W", "RU07D04_MRD0", oStructF4W,, /*bLinOk*/  )
oModel:GetModel("RU07D04_MF4W"):SetUniqueLine( { 'F4W_DTSTAR', 'F4W_DTEND', 'F4W_CTXGRD', 'F4W_CTXPRL' } )
oModel:SetPrimaryKey({'F4W_FILIAL','F4W_DTSTAR','F4W_DTEND','F4W_CTXGRD','F4W_CTXPRL'})
oModel:GetModel("RU07D04_MF4W"):SetDescription( STR0001 ) //"Tax Deductions" 
oModel:GetModel("RU07D04_MF4W"):SetOptional( .T. )
oStructF4W:RemoveField( "F4W_CODE" ) 

oModel:SetRelation( "RU07D04_MF4W", { { "F4W_FILIAL", 'BRANCH' }, { "F4W_CODE", 'CODE' }}, F4W->( IndexKey( 1 ) ) )

oModel:SetVldActivate( { |oModel|  RD04VldIni( oModel,oModel:GetOperation(),cAliasTmp ) } )  

Return ( oModel )

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View Definition.

@author raquel.andrade
@since 05/12/2017
@version 1.0
@project MA3 - Russia
/*/
Static Function ViewDef()
Local oView 		as Object
Local oModel 		as Object
Local oStructTMP 	as Object
Local oStructF4W 	as Object

oModel := FWLoadModel("RU07D04")

oView := FWFormView():New()
oView:SetModel(oModel)

// Header structure - RD0 Persons (temporary file)
oStructTMP := DefStrView()
oStructTMP:SetNoFolder()
oView:AddField("RU07D04_VRD0", oStructTMP, "RU07D04_MRD0" )
oView:SetViewProperty("RU07D04_VRD0","OnlyView")

// Items structure - F4W Tax Deductions
oStructF4W := FWFormStruct(2, "F4W")
oStructF4W:RemoveField( "F4W_CODE" )

oView:AddGrid("RU07D04_VF4W", oStructF4W, "RU07D04_MF4W" )

oView:CreateHorizontalBox("RD0_HEAD", 15)
oView:CreateHorizontalBox("F4W_ITEM", 85)

oView:SetOwnerView( "RU07D04_VRD0", "RD0_HEAD" )
oView:SetOwnerView( "RU07D04_VF4W", "F4W_ITEM" )

oView:SetCloseOnOk( { || .T. } )

Return ( oView )

//-------------------------------------------------------------------
/*/{Protheus.doc} RD04VldIni
Check if there is record for Tax Deductions.

@author raquel.andrade
@since 05/12/2017
@version 1.0
@project MA3 - Russia
/*/
Static Function RD04VldIni(oModel as Object,nOperacao as Numeric,cAlias as Character)
Local aArea as Array
Local lRet 	as Logical
aArea	:= GetArea()
lRet	:= .T.

If nOperacao == MODEL_OPERATION_DELETE  
	If RD04Null(cAlias)
		Help(,,'HELP',, STR0008 ,1,0 ) //"There is no record of Tax Deduction for this employee."
		lRet := .F.
	EndIf	
EndIf

RestArea( aArea )

Return ( lRet )

//-------------------------------------------------------------------
/*/{Protheus.doc} RD04Null
Check if there is record for Tax Deductions.

@author raquel.andrade
@since 05/12/2017
@version 1.0
@project MA3 - Russia
/*/
Static Function RD04Null(cAlias as Character)
Local aArea as Array
Local lRet	as Logical

lRet	:= .T.

aArea := GetArea()

DbSelectArea("F4W")
F4W->(DbSetOrder(1))
If DbSeek((cAlias)->BRANCH + (cAlias)->CODE)
	lRet := .F.
EndIf

RestArea(aArea)

Return ( lRet )

//-------------------------------------------------------------------
/*/{Protheus.doc} fRD0Alias()
Get alias - query with Person who are employees.

@author raquel.andrade
@since 05/12/2017
@version 1.0
@project MA3 - Russia
/*/
Function fRD0Alias( aFields as Array, aSeek as Array, aIndex as Array )
Local aArea  		as Array	
Local aColumns 		as Array
Local cTabQry 		as Character
Local cArqTmp 		as Character
Local cAliasRD0		as Character
Local cCompany		as Character
Local nTFilial 		as Numeric
Local nTCode 		as Numeric
Local nTFullName	as Numeric
Local nTHirDt 		as Numeric
Local nTActive 		as Numeric
Local nTSNILS 		as Numeric

cAliasTmp	:= GetNextAlias()
aArea		:= GetArea()	
aColumns	:= {}
cCompany 	:= cEmpAnt
cAliasRD0	:= GetNextAlias() 
cArqTmp	 	:= ''
nTFilial	:=	GetSx3Cache("RD0_FILIAL","X3_TAMANHO" )
nTCode		:=	GetSx3Cache("RD0_CODIGO","X3_TAMANHO" )
nTFullName	:=	GetSx3Cache("RA_NOMECMP","X3_TAMANHO" )
nTHirDt		:=	GetSx3Cache("RD0_DTADMI","X3_TAMANHO" )
nTActive	:=	GetSx3Cache("RD0_MSBLQL","X3_TAMANHO" )
nTSNILS		:=	GetSx3Cache("RD0_CIC","X3_TAMANHO" )
cPicSNILS 	:=  GetSx3Cache("RD0_CIC" , "X3_PICTURE" ) 

If Select(cAliasTmp) > 0
	DbSelectArea(cAliasTmp)
	dbclosearea()
EndIf

Begin Sequence

	aAdd( aColumns, { "BRANCH",		"C",	nTFilial,		0 } )
	aAdd( aColumns, { "CODE"  ,		"C",	nTCode,			0 } )
	aAdd( aColumns, { "FNAME" , 	"C",	nTFullName,		0 } )
	aAdd( aColumns, { "HIRDT" ,		"D",	nTHirDt,		0 } )
	aAdd( aColumns, { "ACTIVE" ,	"C",	nTActive,		0 } )
	aAdd( aColumns, { "SNILS" ,		"C",	nTSNILS,		0 } )
	
	aAdd( aFields, { STR0003,	{ || ( cAliasTmp ) -> CODE },	"C",	"@!",	0,	nTCode 	  ,	0 , , , , , , , } ) // Code
	aAdd( aFields, { STR0004,	{ || ( cAliasTmp ) -> FNAME },	"C",	"@!",	0,	nTFullName,	0 , , , , , , , } ) // Full Name
	aAdd( aFields, { STR0009,	{ || ( cAliasTmp ) -> HIRDT },	"D",	""  ,	0,	nTHirDt	  ,	0 , , , , , , , } ) // Admission Date
	aAdd( aFields, { STR0011,	{ || ( cAliasTmp ) -> SNILS },	"C",cPicSNILS,	0,	nTSNILS	  ,	0 , , , , , , , } ) // SNILS

	aIndex    := { { "CODE" } , {"FNAME"},  {"SNILS"}}
	Aadd( aSeek,  { STR0003,	{ { "", "C", 0, 0, STR0003 } }	} ) // Per. Reg. Number
	Aadd( aSeek,  { STR0004,	{ { "", "C", 0, 0, STR0004 } }	} ) // Full Name
	Aadd( aSeek,  { STR0011,	{ { "", "C", 0, 0, STR0011 } }	} ) // SNILS
	
	oTmpTable := FWTemporaryTable():New( cAliasTmp )
	oTmpTable:SetFields( aColumns ) 
	oTmpTable:AddIndex( "01", {"CODE"} )
	oTmpTable:AddIndex( "02", {"FNAME"} )
	oTmpTable:AddIndex( "03", {"SNILS"} )
	oTmpTable:Create() 
	
	cQuery := "SELECT DISTINCT RD0_FILIAL, RD0_CODIGO, RD0_DTADMI, RA_NOMECMP, RD0_MSBLQL, RD0_CIC"
	cQuery += " FROM " + RetSqlName("RD0") + " RD0"
	cQuery += " INNER JOIN " + RetSqlName("RDZ") + " RDZ"
	cQuery += " ON RDZ_CODRD0 = RD0_CODIGO "
	cQuery += " INNER JOIN " + RetSqlName("SRA") + " SRA"
	cQuery += " ON RA_FILIAL || RA_MAT || RA_ADMISSA = RDZ_CODENT || RD0_DTADMI"
	cQuery += " WHERE"
	cQuery += " RDZ_CODRD0 = RD0_CODIGO AND"
	cQuery += " RDZ_ENTIDA = 'SRA' AND"
	cQuery += " SRA.D_E_L_E_T_ = ' ' AND"
	cQuery += " RD0.D_E_L_E_T_ = ' ' AND"
	cQuery += " RDZ.D_E_L_E_T_ = ' ' "
	cQuery += " ORDER BY RD0_FILIAL,RD0_CODIGO"

	cQuery := ChangeQuery( cQuery )
		
	dbUseArea( .T., "TOPCONN", TcGenQry( , , cQuery ), cAliasRD0 )

	DbSelectArea( cAliasRD0 )

	DbSelectArea( cAliasTmp )

	While ( cAliasRD0 ) -> ( !Eof() )

		RecLock( cAliasTmp, .T. )
		
		( cAliasTmp ) -> BRANCH		:= ( cAliasRD0 ) -> RD0_FILIAL
		( cAliasTmp ) -> CODE 		:= ( cAliasRD0 ) -> RD0_CODIGO
		( cAliasTmp ) -> FNAME 		:= ( cAliasRD0 ) -> RA_NOMECMP
		( cAliasTmp ) -> HIRDT		:= StoD( ( cAliasRD0 ) -> RD0_DTADMI )
		( cAliasTmp ) -> ACTIVE		:= ( cAliasRD0 ) -> RD0_MSBLQL
		( cAliasTmp ) -> SNILS		:= ( cAliasRD0 ) -> RD0_CIC

		MsUnLock()

		( cAliasRD0 ) -> ( DbSkip() )

	EndDo

	( cAliasRD0 ) -> ( dbCloseArea() )
	

End Sequence

RestArea(aArea)
 
Return ( cAliasTmp )

//-------------------------------------------------------------------
/*/{Protheus.doc} fRD0Legend
Legend of the Colors

@author ekaterina.moskovkira
@since 25/01/2018
@version 1.0
@project MA3 - Russia
/*/
Function fRD0Legend( )
Local aLegend as Array
aLegend := {}

Aadd( aLegend, { "BR_VERDE"	  , STR0012} )
Aadd( aLegend, { "BR_VERMELHO", STR0013} )

BrwLegenda ( STR0017, STR0016, aLegend ) //"Legend"###"Employee's Status"

Return ( .T. )

//-------------------------------------------------------------------
/*/{Protheus.doc} DefStrModel
Construct struture(Model) for temporary file table.
@author raquel.andrade
@since 05/12/2017
@version 1.0
@project MA3 - Russia
/*/
Function DefStrModel(cAlias as Character, cTitle as Character)
Local aArea 		as Array
Local oStruct 		as Object
Local nTFilial 		as Numeric
Local nTCode 		as Numeric
Local nTFullName 	as Numeric
Local nTHirDt 		as Numeric
Local nTSNILS		as Numeric

DEFAULT		cTitle := ""

aArea		:= 	GetArea()
oStruct 	:= 	FWFormModelStruct():New()
nTFilial	:=	GetSx3Cache("RD0_FILIAL","X3_TAMANHO" )
nTCode		:=	GetSx3Cache("RD0_CODIGO","X3_TAMANHO" )
nTFullName	:=	GetSx3Cache("RA_NOMECMP","X3_TAMANHO" )
nTHirDt		:=	GetSx3Cache("RD0_DTADMI","X3_TAMANHO" )
nTSNILS		:=	GetSx3Cache("RD0_CIC","X3_TAMANHO" )


// Table 
oStruct:AddTable( 	cAlias	                					, ;	// [01] Table Alias
					StrTokArr( "BRANCH+CODE", ' + ' ) 			, ;	// [02] Arrays with fields from first key of search
					cTitle )               							// [03] Description of Table

// Indixes 
oStruct:AddIndex( 	1	      						, ;     // [01] Index Order
					"01"   							, ;     // [02] ID
					"BRANCH+CODE"					, ; 	// [03] Key of Index
					STR0002 + " + " + STR0003	 	, ;     // [04] Description of Index
					""       						, ;    	// [05] Lookup Expression 
					"" 								, ;    	// [06] Index Nickname
					.T. )      								// [07] Index used on interface


// Fields
//				 Titulo 		,ToolTip		,Id do Field	,Tipo	,Tamanho		,Decimal,Valid	,When	,Combo	,Obrigatorio	,Init	,Chave	,Altera	,Virtual
oStruct:AddField(STR0002		, STR0002		,"BRANCH" 		,"C"	,nTFilial		,0		,Nil	,Nil	,{}		,.F.			,Nil	,NIL	,NIL	,.F.)   // Branch
oStruct:AddField(STR0003		, STR0003		,"CODE" 		,"C"	,nTCode			,0		,Nil	,Nil	,{}		,.F.			,Nil	,NIL	,NIL	,.F.)   // Per. Reg. Number
oStruct:AddField(STR0004		, STR0004		,"FNAME"		,"C"	,nTFullName		,0		,Nil	,Nil	,{}		,.F.			,Nil	,NIL	,NIL	,.F.)	// Employees Full Name
oStruct:AddField(STR0009		, STR0009		,"HIRDT"	 	,"D"	,nTHirDt		,0		,Nil	,Nil	,{}		,.F.			,Nil	,NIL	,NIL	,.F.)	// Admission Date
oStruct:AddField(STR0011		, STR0011		,"SNILS"	 	,"D"	,nTSNILS		,0		,Nil	,Nil	,{}		,.F.			,Nil	,NIL	,NIL	,.F.)	// SNILS

RestArea( aArea )

Return ( oStruct )

//-------------------------------------------------------------------
/*/{Protheus.doc} DefStrView
Construct structure(View) for temporary file table.
@author raquel.andrade
@since 05/12/2017
@version 1.0
@project MA3 - Russia
/*/
Function DefStrView()
Local aArea 	as Array
Local oStruct 	as Object
Local cPicSNILS as Object

aArea		:= 	GetArea()
oStruct 	:= 	FWFormViewStruct():New()
cPicSNILS 	:=  GetSx3Cache("RD0_CIC" , "X3_PICTURE" )

oStruct:AddField("CODE"		,"01"	,STR0003	,STR0003			,NIL ,"C"	,"@!"					,NIL	,'',.F.		,''		,''		,{}		,0			,''		,.F.) // Per. Reg. Number
oStruct:AddField("FNAME"	,"02"	,STR0004	,STR0004			,NIL ,"C"	,"@!"					,NIL	,'',.F.		,''		,''		,{}		,0			,''		,.F.) // Employee's Full Name
oStruct:AddField("HIRDT"	,"03"	,STR0009	,STR0009			,NIL ,"D"	,""						,NIL	,'',.F.		,''		,''		,{}		,0			,''		,.F.) // Admission Date
oStruct:AddField("SNILS"	,"04"	,STR0011	,STR0011			,NIL ,"D"	,cPicSNILS				,NIL	,'',.F.		,''		,''		,{}		,0			,''		,.F.) // SNILS

Return ( oStruct )

//-------------------------------------------------------------------
/*/{Protheus.doc} fRD04LinOk()
Validate inclusion of Taxing Grade+Taxing Privilege for the same 
period.
@author raquel.andrade
@since 05/12/2017
@version 1.0
@project MA3 - Russia
/*/
Function  fRD04Tax(cType as Character)
Local aSaveLin	as Array
Local bLinePost	as Block
Local bTempo	as Block
Local lRet 		as Logical
Local cTxPr		as Character
Local dDtStart	as Data
Local dDtEnd	as Data
Local oModel 	as Object
Local oGrid 	as Object
Local nX		as Numeric
Local nTxGr		as Numeric
Local nActual	as Numeric

lRet 		:= .T.
oModel 		:= FWModelActive()
oGrid 		:= oModel:GetModel('RU07D04_MF4W')
If cType == "1" // Call from Taxing Grade
	nTxGr		:= &(ReadVar())
	cTxPr		:= oGrid:GetValue("F4W_CTXPRL") 
Else // Call from Taxing Privilege
	nTxGr		:= oGrid:GetValue("F4W_CTXGRD")
	cTxPr		:= &(ReadVar()) 
EndIf

If !oGrid:IsDeleted() .And. !Empty(nTxGr) .And. !Empty(cTxPr)

	dDtStart		:= oGrid:GetValue("F4W_DTSTAR") // Start Date from posicioned line
	dDtEnd			:= oGrid:GetValue("F4W_DTEND")  // End Date from posicioned line
	nActual			:= oGrid:GetLine()
	bTemp 			:= oGrid:bLinePost
	oGrid:bLinePost := {||.T.}
	aSaveLin		:= FWSaveRows()

	For nX := 1 To oGrid:Length()
		oGrid:GoLine(nX)
		If !oGrid:Isdeleted() .And. nX <> nActual
			If AllTrim(Str(oGrid:GetValue("F4W_CTXGRD")))+AllTrim(oGrid:GetValue("F4W_CTXPRL")) == AllTrim(Str(nTxGr))+AllTrim(cTxPr)
				If dDtStart >= oGrid:GetValue("F4W_DTSTAR") .And. dDtStart <= oGrid:GetValue("F4W_DTEND") .Or.;
					dDtEnd >= oGrid:GetValue("F4W_DTSTAR") .And. dDtEnd <= oGrid:GetValue("F4W_DTEND")
					lRet := .F.
					Help(,,'HELP',, STR0010 ,1,0 ) //"Already exist a period for selected Taxing Grade and Taxing Privilege."
					Exit
				EndIf
			EndIf
		EndIf
	Next 
	
	FWRestRows(aSaveLin)
	aSize(aSaveLin,0)
	aSaveLin := Nil
	
	oGrid:bLinePost :=  bTemp
		
EndIf

Return ( lRet )

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Menu Definition.

@author raquel.andrade
@since 05/12/2017
@version 1.0
@project MA3 - Russia
/*/
Static Function MenuDef()
Local aRotina as Array

aRotina := {}

ADD OPTION aRotina TITLE STR0005 	ACTION 'VIEWDEF.RU07D04'	OPERATION 2 ACCESS 0 //"View" 
ADD OPTION aRotina TITLE STR0006 	ACTION 'VIEWDEF.RU07D04' 	OPERATION 4 ACCESS 0 //"Update"
ADD OPTION aRotina TITLE STR0007 	ACTION 'VIEWDEF.RU07D04' 	OPERATION 5 ACCESS 0 //"Delete" 
ADD OPTION aRotina TITLE STR0016 	ACTION 'fRD0Legend()' 		OPERATION 10 ACCESS 0 //"Legend" 

Return aRotina