#INCLUDE "AGRA601.ch"
#INCLUDE "Protheus.ch"
#INCLUDE "FWMVCDEF.CH"


/*/{Protheus.doc} AGRA601A
//TODO Descrição auto-gerada.
@author bruna.rocio
@since 27/04/2016
@version undefined

@type function
/*/
Function AGRA601A()

Return .T.

//-----------------------------------------------------------
/*/{Protheus.doc} ViewDef
Retorna o modelo de visualização da rotina

@param: Nil
@author: Aecio Ferreira Gomes
@since: 08/11/2012
@Uso: AGRA601
/*/
//-----------------------------------------------------------
Static Function ViewDef()
	Local oView		:= Nil
	Local oModel	:= FwLoadModel( 'AGRA601' )
	Local oStruDXL 
		
	if !IsIncallStack("AGR601ALT")
		oStruDXL := FwFormStruct( 2, 'DXL', {|cCampo| !(cCampo $ 'DXL_STATUS|DXL_OK')} )
	else
		oStruDXL := FwFormStruct( 2, 'DXL')
		oStruDXL:SetProperty( '*' ,MVC_VIEW_CANCHANGE, .t.)	
	endif
	oView := FwFormView():New()

	oView:SetModel( oModel )

	oView:AddField( 'VIEW_DXL', oStruDXL, 'DXLMASTER' )
	
	oView:CreateHorizontalBox( 'TOTAL', 100 )

	oView:SetOwnerView( 'VIEW_DXL', 'TOTAL' )

Return oView
