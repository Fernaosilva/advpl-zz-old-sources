#INCLUDE "Protheus.ch"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "RU07D01.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} RU07D01
Personal Data Register File

@author raquel.andrade
@since 19/01/2018
@version 1.0
@project MA3 - Russia
/*/
Function RU07D01RUS()
Local oBrowse as object
Local cRD0 as Character
Local cF4J as Character
Local cF4M as Character
Local cF4L as Character
Local cF4H as Character

cRD0 := FWModeAccess( "RD0", 1) + FWModeAccess( "RD0", 2) + FWModeAccess( "RD0", 3)
cF4J := FWModeAccess( "F4J", 1) + FWModeAccess( "F4J", 2) + FWModeAccess( "F4J", 3) 
cF4M := FWModeAccess( "F4M", 1) + FWModeAccess( "F4M", 2) + FWModeAccess( "F4M", 3)
cF4L := FWModeAccess( "F4M", 1) + FWModeAccess( "F4M", 2) + FWModeAccess( "F4L", 3)
cF4H := FWModeAccess( "F4M", 1) + FWModeAccess( "F4M", 2) + FWModeAccess( "F4H", 3)

If cRD0 != cF4J .Or. cRD0 != cF4M .Or. cRD0 != cF4L .Or. cRD0 != cF4H
	MsgInfo( STR0013 + CRLF + CRLF + ; 		//"Mode Access betwen tables People/Participants (RD0) and folowing tables must be tha same:"
	 		 STR0015 + CRLF +;				//"F4J-Marital Status"
	 		 STR0016 + CRLF +;				//"F4M-SNILS"
	 		 STR0017 + CRLF + ; 			//"F4L-Education"
	 		 STR0018 + CRLF + CRLF +; 		//"F4H-Military Services"
	 		 STR0014 ) 						//"Edit Mode Access through Configurator Module."
	Return (.F.)
EndIf

oBrowse := BrowseDef()
oBrowse:Activate()
	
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
Local oBrowse as object

oBrowse := FWLoadBrw("RU07D01")

Return oBrowse 

//-------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Menu Definition.

@author raquel.andrade
@since 19/01/2018
@version 1.0
@project MA3 - Russia
/*/
Static Function MenuDef()

Local aRotina :=  FWLoadMenuDef("RU07D01")

Return aRotina

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Model Definition.

@author raquel.andrade
@since 19/01/2018
@version 1.0
@project MA3 - Russia
/*/
Static Function ModelDef()
Local oModel as object
	
oModel 	:= FwLoadModel("RU07D01")

Return oModel

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View Definition.

@author raquel.andrade
@since 19/01/2018
@version 1.0
@project MA3 - Russia
/*/
Static Function ViewDef()
Local oModel 	as object
Local oView		as object
	
oView	:= FWLoadView("RU07D01")

Return oView