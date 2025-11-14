#Include 'Protheus.ch'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE "sm2a260.ch"
#INCLUDE "SDIC.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} SM2A260()
Programa de manutecao de Cadastro de Transportadoras.
@author Rafael Machado
@since 12/12/2013
/*/
//-------------------------------------------------------------------

Function SM2A260()
Local oBrowse := FWMBrowse():New() 

oBrowse:SetAlias('SA1') 
oBrowse:SetDescription(STR0006)
oBrowse:SetFilterDefault("A1_ETRANSP == 'S'")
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

aAdd( aRotina, { STR0001   , "AxPesqui",  0, 1, 0, NIL } ) 
aAdd( aRotina, { STR0002   , "M1A010AxP", 0, 2, 0, NIL } ) 
aAdd( aRotina, { STR0003   , "M1A010AxP", 0, 3, 0, NIL } ) 
aAdd( aRotina, { STR0004   , "M1A010AxP", 0, 4, 0, NIL } ) 
aAdd( aRotina, { STR0005   , "M1A010Exc", 0, 5, 0, NIL } ) 

Return aRotina