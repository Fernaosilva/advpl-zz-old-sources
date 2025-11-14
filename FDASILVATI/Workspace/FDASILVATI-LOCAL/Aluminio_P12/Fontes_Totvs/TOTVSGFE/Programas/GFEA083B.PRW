#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "GFEA083B.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} GFEA084
Rotina de Manutenção Frete Combinado
Uso Geral.

@author Luiz Fernando Soares
@since 28/04/10
@version 1.0
/*/
//-------------------------------------------------------------------

Function GFEA083B()

Local lOk := .F.

FWExecView(STR0001, 'GFEA083B', 9,, { || lOk := .T. } ) //"Calculo Complementar"

Return

Static Function ViewDef()

Local oView:= FWLoadView('GFEA083' )  

oView:SetViewProperty( 'GFEA083_GWF', 'ONLYVIEW' ) // a palavra ONLYVIEW é fixo, o IDDAFORM é do fonte de origem

Return oView
