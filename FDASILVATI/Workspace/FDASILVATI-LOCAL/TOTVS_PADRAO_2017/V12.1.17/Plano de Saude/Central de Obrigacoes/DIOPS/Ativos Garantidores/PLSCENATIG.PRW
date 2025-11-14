#include 'PROTHEUS.CH'
#include 'FWMVCDEF.CH'

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSCENATIG

Tela principal da Central de Obrigacoes

@author everton.mateus
@since 26/01/2016
/*/
//--------------------------------------------------------------------------------------------------
Function PLSCENATIG()
Local aCoors := FWGetDialogSize( oMainWnd )

Local oBrowseUp
Local oBrowseDown

Private oDlgPrinc

Define MsDialog oDlgPrinc Title 'Ativos Garantidores' From aCoors[1], aCoors[2] To aCoors[3], aCoors[4] Pixel

	oFWLayer := FWLayer():New()
	oFWLayer:Init( oDlgPrinc, .F., .T. )
	
	oFWLayer:AddLine( 'UP', 50, .F. )
	oFWLayer:AddLine( 'DOWN', 50, .F. )
	//Para cada nova linha é necesário criar uma nova coluna. Nesse caso de 100%
	oFWLayer:AddCollumn( 'COLTOP', 100, .T., 'UP' )
	oFWLayer:AddCollumn( 'COLDOWN' , 100, .T., 'DOWN' )
	oPnlUp := oFWLayer:GetColPanel( 'COLTOP', 'UP' )
	oPnlDown := oFWLayer:GetColPanel( 'COLDOWN' , 'DOWN' ) 
	
	oBrowseUp:= FWmBrowse():New()
	oBrowseUp:SetOwner( oPnlUp )	
	oBrowseUp:SetDescription( "Imobiliários" )
	oBrowseUp:SetAlias( 'B8C' )
	oBrowseUp:SetMenuDef( 'PLSMVCAGI' )
	oBrowseUp:SetProfileID( '1' )
	oBrowseUp:DisableDetails()
	oBrowseUp:SetWalkthru(.F.)
	oBrowseUp:SetAmbiente(.F.)
	oBrowseUp:Activate()
	oBrowseUp:ForceQuitButton()
	
	oBrowseDown:= FWMBrowse():New()
	oBrowseDown:SetOwner( oPnlDown )
	oBrowseDown:SetDescription( 'Investimentos' )
	oBrowseDown:SetAlias( 'B8D' )
	oBrowseDown:SetMenuDef( 'PLSMVCINV' )
	oBrowseDown:SetProfileID( '2' )
	oBrowseDown:DisableDetails()
	oBrowseDown:SetAmbiente(.F.)
	oBrowseDown:SetWalkthru(.F.)
	oBrowseDown:Activate()

	Activate MsDialog oDlgPrinc Center

Return NIL
