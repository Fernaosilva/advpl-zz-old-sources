#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'

// ##########################################################################################
// Projeto: A013/17 - Laudo de Qualidade
// Modulo : SIGAFAT
// Fonte  : ALUEST65
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 24/04/17 | Andre (MRC)       | Cadastro Linha Produção X Decoradora       | 363515
// ---------+-------------------+--------------------------------------------+---------------
//          |                   |                                            |
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
USER Function ALUEST65()

	LOCAL oBrowse

	oBrowse := FWMBrowse():New()
	oBrowse:SetAlias("PBL")
	oBrowse:SetDescription("Cadastro de Linha Produção X Decoradora")
	oBrowse:Activate()

Return NIL



// ##########################################################################################
// Projeto: A013/17 - Laudo de Qualidade
// Modulo : SIGAFAT
// Fonte  : MenuDef
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 24/04/17 | Andre (MRC)       | Funcao para definição de opções do menu    | 363515
// ---------+-------------------+--------------------------------------------+---------------
//          |                   |                                            |
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
STATIC Function MenuDef()

	LOCAL aRotina := {}

	ADD OPTION aRotina TITLE "Visualizar" ACTION "VIEWDEF.ALUEST65" OPERATION 2 ACCESS 0
	ADD OPTION aRotina TITLE "Incluir"    ACTION "VIEWDEF.ALUEST65" OPERATION 3 ACCESS 0
	ADD OPTION aRotina TITLE "Alterar"    ACTION "VIEWDEF.ALUEST65" OPERATION 4 ACCESS 0
	ADD OPTION aRotina TITLE "Excluir"    ACTION "VIEWDEF.ALUEST65" OPERATION 5 ACCESS 0

Return aRotina



// ##########################################################################################
// Projeto: A013/17 - Laudo de Qualidade
// Modulo : SIGAFAT
// Fonte  : ModelDef
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 24/04/17 | Andre (MRC)       | Funcao para criação de definicao de modelo | 363515
// ---------+-------------------+--------------------------------------------+---------------
//          |                   |                                            |
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
STATIC Function ModelDef()

	LOCAL oModel
	LOCAL oStruPBL := FWFormStruct( 1, "PBL", /*bAvalCampo*/, /*lViewUsado*/ )

	oModel := MPFormModel():New("ModelDef_MVC", /*bPreValidacao*/, /*bPosValidacao*/, /*bCommit*/, /*bCancel*/ )

	oModel:SetDescription("Cadastro de Linha Produção X Decoradora")

	oModel:AddFields("PBLMASTER", /*cOwner*/, oStruPBL, /*bPreValidacao*/, /*bPosValidacao*/, /*bCarga*/ )

	oModel:SetPrimaryKey( {"PBL_FILIAL", "PBL_DECORA" } )

Return oModel



// ##########################################################################################
// Projeto: A013/17 - Laudo de Qualidade
// Modulo : SIGAFAT
// Fonte  : ViewDef
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 24/04/17 | Andre (MRC)       | Funcao para criação de definicao de visual.| 363515
// ---------+-------------------+--------------------------------------------+---------------
//          |                   |                                            |
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
STATIC Function ViewDef()

	Local oView
	Local oModel	:= ModelDef()
	Local oStruPBL	:= FWFormStruct( 2, "PBL" )

	oView := FWFormView():New()

	oView:SetModel( oModel )

	oView:AddField("VIEW_PBL", oStruPBL, "PBLMASTER" )

	oView:CreateHorizontalBox("TELA" , 100 )

	oView:EnableTitleView("VIEW_PBL" , "Cadastro de Linha Produção X Decoradora" )

    //Força o fechamento da janela na confirmação
    oView:SetCloseOnOk( { || .T. } )

Return oView