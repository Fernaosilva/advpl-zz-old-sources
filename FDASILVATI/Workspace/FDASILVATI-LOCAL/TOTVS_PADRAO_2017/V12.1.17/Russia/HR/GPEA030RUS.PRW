#INCLUDE "TOTVS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "GPEA030.CH"
#INCLUDE "FWADAPTEREAI.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} GPEA030RUS 
Establish Positions Register File (Russia)

@author E. Moskovkina
@since 05/12/2017
@version 1.0
@project DMA3 - Russia
/*/
//-------------------------------------------------------------------
Function GPEA030RUS()
	Local oBrowse as object

	oBrowse := BrowseDef()
	oBrowse:Activate()
	
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} BrowseDef
Browse definition

@author E. Moskovkina
@since 05/12/2017
@version 1.0
@project DMA3 - Russia
/*/
//-------------------------------------------------------------------
Static Function BrowseDef()
	Local oBrowse as object

	oBrowse := FWLoadBrw("GPEA030")
	oBrowse:SetDescription(OemToAnsi(STR0032))
Return oBrowse 

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Menu definition

@author E. Moskovkina
@since 05/12/2017
@version 1.0
@project DMA3 - Russia
/*/
//-------------------------------------------------------------------
Static Function MenuDef()
	Local aRotina :=  FWLoadMenuDef("GPEA030")
Return aRotina

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Definição do modelo de dados
@author E. Moskovkina
@since 05/12/2017
@version 1.0
@project DMA3 - Russia
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
	Local oModel as object
	
	oModel 	:= FwLoadModel('GPEA030')
	oModel:SetDescription( OemToAnsi(STR0032) )
Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Definição do interface
@author E. Moskovkina
@since 05/12/2017
@version 1.0
@project DMA3 - Russia
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
	Local oModel 	as object
	Local oView		as object
	
	oView	:= FWLoadView("GPEA030")
Return oView