#INCLUDE "PROTHEUS.CH" 
#INCLUDE "CRMA320.CH"
#INCLUDE "CRMDEF.CH"


//------------------------------------------------------------------------------
/*/{Protheus.doc} CRMA320

Rotina que faz a chamada para o cadastro de Suspects

@sample	CRMA320()

@return	Nenhum

@author	Victor Bitencourt 
@since		19/05/2014
@version	P12
/*/
//------------------------------------------------------------------------------
Function CRMA320(aFilter)

Local cFilPri 		:= ""
Local lNoCheck  	:= .T. 
Local lSelected 	:= .T.
Local nX 			:= 0
Local aAddFil 		:= {}
Local cCodUsr		:= RetCodUsr()
Local lMsg			:= .T.	

Default aFilter 	:= {}

If MPUserHasAccess("TMKA341",/*nOpc*/,cCodUsr,lMsg)
	
	cFilPri	:= CRMXFilEnt( "ACH", .T. )
	
	If !Empty( cFilPri ) 
		aAdd( aAddFil, { STR0002, cFilPri, .T., .T., "AO4", /*lFilterAsk*/, /*aFilParser*/, "AO4_FILENT" } ) //"Filtro CRM"
	EndIf
	
	If !Empty(aFilter)
		For nX := 1 To Len(aFilter)
			aAdd( aAddFil, {aFilter[nX][ADDFIL_TITULO], aFilter[nX][ADDFIL_EXPR], aFilter[nX][ADDFIL_NOCHECK],;
							  aFilter[nX][ADDFIL_SELECTED], aFilter[nX][ADDFIL_ALIAS], aFilter[nX][ADDFIL_FILASK], aFilter[nX][ADDFIL_FILPARSER], aFilter[nX][ADDFIL_ID] } )
		Next nX
	EndIf
	
	TMKA341( /*xRotAuto*/, /*nOpc*/, /*cFilDef*/, aAddFil ) // Suspects 

EndIf

Return Nil

//------------------------------------------------------------------------------
/*/{Protheus.doc} MenuDef()

MenuDef - Operações que serão utilizadas pela aplicação

@return   	aRotina - Array das operações

@author		Vendas CRM
@since		15/05/2015
@version	12
/*/
//------------------------------------------------------------------------------
Static Function MenuDef()

Private aRotina := StaticCall( TMKA341, MENUDEF )

Return( aRotina )