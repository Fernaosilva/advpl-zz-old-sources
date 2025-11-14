#Include 'Protheus.ch'
#Include 'FWMVCDef.ch'
#include 'ATFA271.ch'

#DEFINE SOURCEFATHER "ATFA271"

/*/{Protheus.doc} ATFA271RUS

Fixed Asset Group - Russia

@type function
 
@author Fabio Cazarini
@since 21/04/2017
@version P12.1.17
 
/*/
Function ATFA271RUS()
Local oBrowse := BrowseDef()
oBrowse:Activate()
Return

Static Function BrowseDef()
Local oBrowse := FwLoadBrw(SOURCEFATHER) 
Return oBrowse

Static Function ModelDef()
Local oModel := FWLoadModel(SOURCEFATHER)
//Local oEvent := ATFA271EVRUS():New()
//oModel:InstallEvent("RUSSIA",,oEvent)	
Return oModel

Static Function ViewDef()
Local oView := FWLoadView(SOURCEFATHER)
Return oView

Static Function MenuDef()
Local aRotina := FWLoadMenuDef(SOURCEFATHER)	
Return aRotina

//merge branch 12.1.19