#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} QIEA030RUS
Contract management master data (Russia)

@author Andrews Egas
@since 21/03/2016
@version MA3 - Russia
/*/
//-------------------------------------------------------------------
Function CNTA300RUS()
Local oBrowse as object

SetKey(VK_F12,{|| Pergunte("CNT100",.T.)})
Pergunte("CNT100",.F.)
oBrowse := BrowseDef()
oBrowse:Activate()
SetKey(VK_F12,Nil)
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} BrowseDef
Browse definition

@author Andrews Egas
@since 21/03/2016
@version MA3 - Russia
/*/
//-------------------------------------------------------------------
Static Function BrowseDef()
Local oBrowse as object

oBrowse := FWLoadBrw("CNTA300")

Return oBrowse 

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Menu definition

@author Andrews Egas
@since 21/03/2016
@version MA3 - Russia
/*/
//-------------------------------------------------------------------
Static Function MenuDef()

Local aRotina :=  FWLoadMenuDef("CNTA300")

Return aRotina

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Model
@author 	Andrews Egas
@since 		21/03/2016
@version 	1.0
@project	MA3
/*/
//-------------------------------------------------------------------
Static Function ModelDef()
Local oModel as object

oModel 	:= FwLoadModel('CNTA300')


Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Interface
@author 	Andrews Egas
@since 		21/03/2016
@version 	1.0
@project MA3
/*/
//-------------------------------------------------------------------
Static Function ViewDef()
Local oModel 	as object
Local oView		as object

oView	:= FWLoadView("CNTA300")

SetKey(VK_F2,{|| TDFieldActv()})

Return oView