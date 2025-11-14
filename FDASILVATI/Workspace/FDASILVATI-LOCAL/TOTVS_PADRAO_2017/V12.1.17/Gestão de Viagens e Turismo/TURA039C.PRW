#INCLUDE "TOTVS.CH"
#INCLUDE "FWMVCDEF.CH"

/*/{Protheus.doc} ModelDef
Modelo de dados
@type Static Function
@author Enaldo Cardoso Junior
@since 29/01/2016
@version 12.1.7
/*/
Static Function ModelDef()

Local oModel    := Nil
Local oStruG6J  := FWFormStruct( 1, 'G6J', /*bAvalCampo*/,.F. )

// Cria o objeto do Modelo de Dados
oModel := MPFormModel():New('TURA039C', /*bPreValidacao*/, /*bPosValidacao*/, /*bCommit*/, /*bCancel*/ )

// Adiciona ao modelo uma estrutura de formulário de edição por campo
oModel:AddFields( 'G6JMASTER', /*cOwner*/, oStruG6J, /*bPreValidacao*/, /*bPosValidacao*/, /*bCarga*/ )

Return oModel