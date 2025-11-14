#INCLUDE "PROTHEUS.CH" 
#INCLUDE "CRMA070.CH"  

//------------------------------------------------------------------------------
/*/{Protheus.doc} CRMA070

Chamada para rotina do cadastro de clientes.

@sample		CRMA070()

@param	    cVisaoSA1 - Nome da visão a ser aberta inicialmente no browse de Clientes

@return		Nenhum

@author		Enaldo Cardoso
@since		08/11/2013
@version	P12
/*/
//------------------------------------------------------------------------------
Function CRMA070(cVisaoSA1)

Local aAddFil 	:= {}
Local cFilPri	:= ""
Local cCodUsr	:= RetCodUsr()	
Local lMsg		:= .T.

Private aRotina    := {}
Private cCadastro  := ""  
Private lNewClient := .T.

Default cVisaoSA1  := ""

If MPUserHasAccess("MATA030",/*nOpc*/,cCodUsr,lMsg)

	cFilPri	:= CRMXFilEnt( "SA1", .T. )
	cCadastro := STR0001	// "Clientes"
	aRotina   := FwLoadMenuDef( "MATA030" )
	
	If lNewClient
		If !Empty( cFilPri ) 
			aAdd( aAddFil, { STR0006, cFilPri, .T., .T., "AO4", /*lFilterAsk*/, /*aFilParser*/, "AO4_FILENT" } )		// "Filtro CRM"
		EndIf
		
		MATA030( , , , , aAddFil,cVisaoSA1)	
		lNewClient := .F.	
	EndIf
	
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

aRotina := StaticCall( MATA030, MENUDEF )

Return( aRotina )