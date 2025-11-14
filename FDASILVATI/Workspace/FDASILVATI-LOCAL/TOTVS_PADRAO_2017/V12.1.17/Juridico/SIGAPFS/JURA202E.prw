#INCLUDE "JURA202E.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "FWBROWSE.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} JURA202E
Modelo simplificado de Pré-fatura para integração com o LegalDesk.

@author Cristina Cintra
@since 04/02/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Function JURA202E()
Local oModel   := FWLoadModel( 'JURA202E' )

Return NIL

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados resumido de Pré-Fatura

@author Cristina Cintra
@since 04/02/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function Modeldef()
Local oModel     := NIL
Local oStructNX0 := FWFormStruct( 1, 'NX0' )  // Pré-fatura
Local oStructNX8 := FWFormStruct( 1, 'NX8' )  // Contrato
Local oStructNX1 := FWFormStruct( 1, 'NX1' )  // Caso
Local oStructNX4 := FWFormStruct( 1, 'NX4' )  // Histórico
Local nI         := 0
Local aRemove    := {}

// Pré-fatura
For nI := 1 To Len(oStructNX0:aFields)
	If !(oStructNX0:aFields[nI][3] $ "NX0_FILIAL|NX0_COD|NX0_SITUAC|NX0_DMAXEM|NX0_CCLIEN|NX0_CLOJA|NX0_VLFATH|NX0_DINITS|NX0_DFIMTS|NX0_DINIDP|NX0_DFIMDP|NX0_DINITB|NX0_DFIMTB|NX0_CESCR|NX0_CMOEDA|NX0_CIDIO|NX0_DTEMI|NX0_VLFATD|NX0_DESCON")
		aAdd(aRemove, oStructNX0:aFields[nI][3] )
	EndIf
Next nI

For nI := 1 To Len(aRemove)
	oStructNX0:RemoveField( aRemove[nI] )
Next nI
aRemove := {}

// Histórico
For nI := 1 To Len(oStructNX4:aFields)
	If !(oStructNX4:aFields[nI][3] $ "NX4_FILIAL|NX4_COD|NX4_CPREFT|NX4_DTINC|NX4_HIST|NX4_USRINC|NX4_CPART|NX4_TIPO|NX4_AUTO")
		aAdd(aRemove, oStructNX4:aFields[nI][3] )
	EndIf
Next nI

For nI := 1 To Len(aRemove)
	oStructNX4:RemoveField( aRemove[nI] )
Next nI
aRemove := {}

// Contrato
For nI := 1 To Len(oStructNX8:aFields)
	If !(oStructNX8:aFields[nI][3] $ "NX8_FILIAL|NX8_CPREFT|NX8_CCLIEN|NX8_CLOJA|NX8_CCONTR")
		aAdd(aRemove, oStructNX8:aFields[nI][3] )
	EndIf
Next nI

For nI := 1 To Len(aRemove)
	oStructNX8:RemoveField( aRemove[nI] )
Next nI
aRemove := {}

// Caso
For nI := 1 To Len(oStructNX1:aFields)
	If !(oStructNX1:aFields[nI][3] $ "NX1_FILIAL|NX1_CPREFT|NX1_CCONTR|NX1_CCLIEN|NX1_CLOJA|NX1_CCASO|NX1_CPART")
		aAdd(aRemove, oStructNX1:aFields[nI][3] )
	EndIf
Next nI

For nI := 1 To Len(aRemove)
	oStructNX1:RemoveField( aRemove[nI] )
Next nI
aRemove := {}

oModel := MPFormModel():New( 'JURA202E', /*bPreValidacao*/, /*bPosValidacao*/, /*bCommit*/, /*bCancel*/ )
oModel:AddFields( 'NX0RMASTER', /*cOwner*/, oStructNX0, { || }/*bPreValidacao*/, { || }/*bPosValidacao*/, /*bLoad*/ )
oModel:AddGrid( 'NX4RDETAIL', 'NX0RMASTER', oStructNX4, /*bLinePre*/, /*bLinePost*/, /*bPre*/, /*bPost*/ )
oModel:AddGrid( 'NX8RDETAIL', 'NX0RMASTER', oStructNX8, /*bLinePre*/, /*bLinePost*/, /*bPre*/, /*bPost*/, /*bLoad*/ )
oModel:AddGrid( 'NX1RDETAIL', 'NX8RDETAIL', oStructNX1, /*bLinePre*/, /*bLinePost*/, /*bPre*/, /*bPost*/, /*bLoad*/ )
oModel:SetDescription( STR0001 ) //"Modelo de Dados Resumido da Pré-Fatura"

oModel:GetModel( 'NX0RMASTER' ):SetDescription( STR0001 ) //"Modelo de Dados de Pré-Fatura"
oModel:GetModel( 'NX4RDETAIL' ):SetDescription( STR0011 ) //"Dados dos Históricos da Pré-Fatura"
oModel:GetModel( 'NX8RDETAIL' ):SetDescription( STR0003 ) //"Dados dos Contratos da Pré-Fatura"
oModel:GetModel( 'NX1RDETAIL' ):SetDescription( STR0004 ) //"Dados dos Casos da Pré-Fatura"

//Histórico
oModel:SetRelation( 'NX4RDETAIL', { { 'NX4_FILIAL', "xFilial( 'NX4' )" },  ;
																	 { 'NX4_CPREFT', 'NX0_COD'    } }, NX4->( "NX4_FILIAL + NX4_CPREFT + NX4_COD") )

//contratos da pré
oModel:SetRelation( 'NX8RDETAIL', { { 'NX8_FILIAL', "xFilial( 'NX8' )" },  ;
																	 { 'NX8_CPREFT', 'NX0_COD'    } }, NX8->( IndexKey (1) ) )

//Casos do contrato
oModel:SetRelation( 'NX1RDETAIL', { { 'NX1_FILIAL', "xFilial( 'NX1' )" },  ;
																	 { 'NX1_CPREFT', 'NX0_COD'    },;
																	 { 'NX1_CCONTR', 'NX8_CCONTR' } }, NX1->( IndexKey (1) ) )

oModel:SetPrimaryKey( {"NX0_COD"} ) 

Return oModel
