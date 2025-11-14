#INCLUDE "OGA100.ch"
#include "protheus.ch"
#include "fwmvcdef.ch"


/** {Protheus.doc} OGA100
Rotina para cadastro de negociadores e lideres de mesa de operação de trader.

@param: 	Nil
@author: 	Equipe Agroindustria
@since: 	08/06/2010
@Uso: 		SIGAAGR - Originação de Grãos
*/
Function OGA100()
Local oMBrowse 	:= Nil

oMBrowse := FWMBrowse():New()
oMBrowse:SetAlias( "NJU" )
oMBrowse:SetDescription( STR0001 ) //"Safra"
oMBrowse:DisableDetails()
oMBrowse:Activate()

Return( Nil )


/** {Protheus.doc} MenuDef
Função que retorna os itens para construção do menu da rotina

@param: 	Nil
@return:	aRotina - Array com os itens do menu
@author: 	Equipe Agroindustria
@since: 	08/06/2010
@Uso: 		OGA100 - Safra
*/
Static Function MenuDef()
Local aRotina := {}

aAdd( aRotina, { STR0002, 'PesqBrw'       , 0, 1, 0, .T. } ) //'Pesquisar'
aAdd( aRotina, { STR0003, 'ViewDef.OGA100', 0, 2, 0, Nil } ) //'Visualizar'
aAdd( aRotina, { STR0004, 'ViewDef.OGA100', 0, 3, 0, Nil } ) //'Incluir'
aAdd( aRotina, { STR0005, 'ViewDef.OGA100', 0, 4, 0, Nil } ) //'Alterar'
aAdd( aRotina, { STR0006, 'ViewDef.OGA100', 0, 5, 0, Nil } ) //'Excluir'
aAdd( aRotina, { STR0007, 'ViewDef.OGA100', 0, 8, 0, Nil } ) //'Imprimir'
aAdd( aRotina, { STR0008, 'ViewDef.OGA100', 0, 9, 0, Nil } ) //'Copiar'

Return( aRotina )


/** {Protheus.doc} ModelDef
Função que retorna o modelo padrao para a rotina

@param: 	Nil
@return:	oModel - Modelo de dados
@author: 	Equipe Agroindustria
@since: 	08/06/2010
@Uso: 		OGA100 - Safra
*/
Static Function ModelDef()
Local oStruNJU := FWFormStruct( 1, "NJU" )
Local oModel := MPFormModel():New( "OGA100" )

oModel:AddFields( "NJUUNICO", Nil, oStruNJU )
oModel:SetDescription( STR0001 ) //"Safra"
oModel:GetModel( "NJUUNICO" ):SetDescription( STR0009 ) //"Dados da Safra"

Return( oModel )


/** {Protheus.doc} ViewDef
Função que retorna a view para o modelo padrao da rotina

@param: 	Nil
@return:	oView - View do modelo de dados
@author: 	Equipe Agroindustria
@since: 	08/06/2010
@Uso: 		OGA100 - Safra
*/
Static Function ViewDef()
Local oStruNJU := FWFormStruct( 2, "NJU" )
Local oModel   := FWLoadModel( "OGA100" )
Local oView    := FWFormView():New()

oView:SetModel( oModel )
oView:AddField( "VIEW_NJU", oStruNJU, "NJUUNICO" )
oView:CreateHorizontalBox( "UM"  , 100 )
oView:SetOwnerView( "VIEW_NJU", "UM"   )

oView:SetCloseOnOk( {||.t.} )

Return( oView )