#INCLUDE "OGA720.ch"
#include "protheus.ch"
#include "fwmvcdef.ch"
#Include 'FWADAPTEREAI.CH'	//Include para rotinas de integração com EAI

/** {Protheus.doc} OGA720
Rotina para cadastro de negociadores e lideres de mesa de operação de trader.

@param: 	Nil
@author: 	Marcelo Ferrari
@since: 	08/06/2010
@Uso: 		SIGAAGR - Originação de Grãos
*/
Function OGA720()
	Local oMBrowse 	:= Nil

	oMBrowse := FWMBrowse():New()
	oMBrowse:SetAlias( "N8C" )
	oMBrowse:SetDescription( STR0001 ) //"Bolsa de Referência"
	oMBrowse:DisableDetails()
	oMBrowse:Activate()

Return( Nil )


/** {Protheus.doc} MenuDef
Função que retorna os itens para construção do menu da rotina

@param: 	Nil
@return:	aRotina - Array com os itens do menu
@author: 	Equipe Agroindustria
@since: 	08/06/2010
@Uso: 		OGA720 - Safra
*/
Static Function MenuDef()
	Local aRotina := {}

	aAdd( aRotina, { STR0002, 'PesqBrw'       , 0, 1, 0, .T. } ) //'Pesquisar'
	aAdd( aRotina, { STR0003, 'ViewDef.OGA720', 0, 2, 0, Nil } ) //'Visualizar'
	aAdd( aRotina, { STR0004, 'ViewDef.OGA720', 0, 3, 0, Nil } ) //'Incluir'
	aAdd( aRotina, { STR0005, 'ViewDef.OGA720', 0, 4, 0, Nil } ) //'Alterar'
	aAdd( aRotina, { STR0006, 'ViewDef.OGA720', 0, 5, 0, Nil } ) //'Excluir'
	aAdd( aRotina, { STR0007, 'ViewDef.OGA720', 0, 8, 0, Nil } ) //'Imprimir'

Return( aRotina )


/** {Protheus.doc} ModelDef
Função que retorna o modelo padrao para a rotina

@param: 	Nil
@return:	oModel - Modelo de dados
@author: 	Equipe Agroindustria
@since: 	08/06/2010
@Uso: 		OGA720 - Safra
*/
Static Function ModelDef()
	Local oStruN8C := FWFormStruct( 1, "N8C" )
	Local oModel   := MPFormModel():New( "OGA720" )

	oModel:AddFields( "N8CUNICO", Nil, oStruN8C )
	oModel:SetDescription( STR0001 ) //"Bolsa de Referência"
	oModel:GetModel( "N8CUNICO" ):SetDescription( STR0008 ) //"Bolsa de Referêcia"

Return( oModel )


/** {Protheus.doc} ViewDef
Função que retorna a view para o modelo padrao da rotina

@param: 	Nil
@return:	oView - View do modelo de dados
@author: 	Equipe Agroindustria
@since: 	08/06/2010
@Uso: 		OGA720 - Safra
*/
Static Function ViewDef()
	Local oStruN8C := FWFormStruct( 2, "N8C" )
	Local oModel   := FWLoadModel( "OGA720" )
	Local oView    := FWFormView():New()

	oView:SetModel( oModel )
	oView:AddField( "VIEW_N8C", oStruN8C, "N8CUNICO" )
	oView:CreateHorizontalBox( "UM"  , 100 )
	oView:SetOwnerView( "VIEW_N8C", "UM"   )

	oView:SetCloseOnOk( {||.t.} )

Return( oView )
