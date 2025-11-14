#INCLUDE "PROTHEUS.CH" 
#Include 'CRMA700.CH' 

//------------------------------------------------------------------------------
/*/{Protheus.doc} CRMA700

Rotina que faz a chamada para o cadastro de Prospect

@sample	CRMA700(cVisao)

@param		cVisao - Nome da visão a ser aberta inicialmente no browse 

@return	Nenhum

@author	 Totvs
@since	 15/05/2015
@version P12          
/*/
//------------------------------------------------------------------------------
Function CRMA700(cVisao)

Local aAddFil	:= {}
Local cFilPri	:= ""
Local cCodUsr	:= RetCodUsr()
Local lMsg		:= .T.	

Default cVisao:= ""

If MPUserHasAccess("TMKA260",/*nOpc*/,cCodUsr,lMsg)
	
	cFilPri	:= CRMXFilEnt( "SUS", .T. )
	
	If !Empty( cFilPri ) 
		aAdd( aAddFil, { STR0002, cFilPri, .T., .T., "AO4", /*lFilterAsk*/, /*aFilParser*/, "AO4_FILENT" } ) 
	EndIf
	
	TMKA260( /*xRotAuto*/, /*nOpc*/, /*oDlgOwner*/,/*cFilDef*/, aAddFil, cVisao ) // Prospect
	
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

Private aRotina := StaticCall( TMKA260 , MENUDEF )

Return( aRotina )