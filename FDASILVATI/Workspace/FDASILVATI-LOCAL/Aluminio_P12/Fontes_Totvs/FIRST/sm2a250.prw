#Include 'Protheus.ch'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE "sm2a250.ch" 
#INCLUDE "SDIC.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} SM2A250()
Programa de manutecao de Cadastro de Vendedores.
@author Rafael Machado
@since 12/12/2013
/*/
//-------------------------------------------------------------------


Function SM2A250()
Local oBrowse := FWMBrowse():New() 
Local oUser      := SmUserUtil()

oBrowse:SetAlias('SA1') 
oBrowse:SetDescription(STR0006)
oBrowse:SetaRotina(MenuDef())
If oUser:lAdmin .Or. !oUser:IsSellerUsr() 
	oBrowse:SetFilterDefault("A1_VEND == 'S'")
Else
	oBrowse:SetFilterDefault("A1_VEND == 'S' .And. AllTrim(Upper(A1_CODUSER)) == '" + AllTrim(Upper(oUser:cUser)) + "'")
EndIf
oBrowse:Activate()

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef()
MenuDef
@author Rafael Machado
@since 12/12/2013
/*/
//-------------------------------------------------------------------

Static Function MenuDef()
Local aRotina :={}  
Local lAllMenu := FWIsAllMenu()
Local oUser

If !lAllMenu
	oUser      := SmUserUtil()
EndIf

aAdd( aRotina, { STR0001   , "AxPesqui",  0, 1, 0, NIL } ) 
aAdd( aRotina, { STR0002   , "M1A010AxP", 0, 2, 0, NIL } ) 
aAdd( aRotina, { STR0004   , "M1A010AxP", 0, 4, 0, NIL } ) 

// Apresentará esta opção somente quando o usuario não estiver associado a nenhum vendedor
If lAllMenu .Or. !oUser:IsSellerUsr()
	aRotina := {}
	aAdd( aRotina, { STR0001   , "AxPesqui",  0, 1, 0, NIL } ) 
	aAdd( aRotina, { STR0002   , "M1A010AxP", 0, 2, 0, NIL } ) 
	aAdd( aRotina, { STR0003   , "M1A010AxP", 0, 3, 0, NIL } ) 
	aAdd( aRotina, { STR0004   , "M1A010AxP", 0, 4, 0, NIL } ) 
	aAdd( aRotina, { STR0005   , "M1A010Exc", 0, 5, 0, NIL } ) 
EndIf

Return aRotina