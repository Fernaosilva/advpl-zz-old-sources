#INCLUDE "TOTVS.CH"
#INCLUDE "FWMVCDEF.CH"

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Define
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
#DEFINE PLS_MENUDEF	"VIEWDEF.PLSABF8M"

/*/{Protheus.doc} MenuDef
MenuDef

@author Alexander Santos
@since 11/02/2014
@version P11
/*/

static function MenuDef()
local aRotina	:= {}              

//O Selecionar foi alterado para que mais de um usuАrio possa acessar a mesma TDE Simultaneamente. 
Add Option aRotina Title "Selecionar" Action 'PLSABA8V' Operation 2 Access 0

aadd( aRotina, { "Visualizar"	,	PLS_MENUDEF, 0, MODEL_OPERATION_VIEW	} )
aadd( aRotina, { "Excluir"		, 	PLS_MENUDEF, 0, MODEL_OPERATION_DELETE	} )
aadd( aRotina, { "Incluir"		, 	PLS_MENUDEF, 0, MODEL_OPERATION_INSERT	} )
aadd( aRotina, { "Alterar"		,	PLS_MENUDEF, 0, MODEL_OPERATION_UPDATE	} )

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Fim da funcao															 
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
return aRotina

/*/{Protheus.doc} ViewDef
ViewDef

@author Alexander Santos
@since 11/02/2014
@version P11
/*/
static function ViewDef()
local oBF8C	:= PLSABF8C():new() 
local oModel 	:= FWLoadModel(oBF8C:getModel())
local oStruV 	:= FWFormStruct(oBF8C:getViewOperation(), oBF8C:getAlias())
local oView  := FWFormView():New()
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Seta o modelo na visao													 
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
oView:setModel(oModel)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Adiciona a strutura de campos da tabela na view - mestre							 
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
oView:addField(oBF8C:getViewId(), oStruV, oBF8C:getModelId())                             
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Fim da rotina															 
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
return oView

/*/{Protheus.doc} ModelDef
ModelDef

@author Alexander Santos
@since 11/02/2014
@version P11
/*/
static function ModelDef()
local oBF8C	:= PLSABF8C():new() 
local oStruM	:= FWFormStruct(oBF8C:getModelOperation(), oBF8C:getAlias())
local oModel	:= MPFormModel():New(oBF8C:getModel(),/*bPreValidacao*/,{|oModel| oBF8C:MDPosVLD(oModel)},{|oModel| oBF8C:MDCommit(oModel) }, /*bCancel*/ )  /*bPosValidacao*/ /*bCommit*/
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Adiciona a strutura de campos ao modelo - mestre									 
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
oModel:addFields(oBF8C:getModelId(),/*cOwner*/,oStruM)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Defini a descricao da tela												 
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
oModel:setDescription(oBF8C:getTitulo())
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
//Ё Fim da rotina															 
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд
return oModel

/*/{Protheus.doc} PLSABF8M
Somente para compilar a class

@author Alexander Santos
@since 11/02/2014
@version P11
/*/
function PLSABF8M
return