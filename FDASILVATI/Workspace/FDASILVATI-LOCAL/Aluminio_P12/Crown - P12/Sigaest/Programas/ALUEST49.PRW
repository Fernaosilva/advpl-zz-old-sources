#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'

// ##########################################################################################
// Projeto: A007/15 - Devolução de Cliente
// Modulo : SIGACOM
// Fonte  : ALUEST49
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 09/11/16 | Fabio (MRC)       | Cadastro de Tipo de Incidencia             | 358797
// ---------+-------------------+--------------------------------------------+---------------
//          |                   |                                            |
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
USER Function ALUEST49()

	Local oBrowse

	oBrowse := FWMBrowse():New()
	oBrowse:SetAlias("ZA3")
	oBrowse:SetDescription("Cadastro de Incidentes")
	oBrowse:Activate()

Return NIL



// ##########################################################################################
// Projeto: A007/15 - Devolução de Cliente
// Modulo : SIGACOM
// Fonte  : MenuDef
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 09/11/16 | Fabio (MRC)       | Funcao para definição de opções do menu    | 358797
// ---------+-------------------+--------------------------------------------+---------------
//          |                   |                                            |
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
STATIC Function MenuDef()

	Local aRotina := {}

	ADD OPTION aRotina TITLE "Visualizar" ACTION "VIEWDEF.ALUEST49" OPERATION 2 ACCESS 0
	ADD OPTION aRotina TITLE "Incluir"    ACTION "VIEWDEF.ALUEST49" OPERATION 3 ACCESS 0
	ADD OPTION aRotina TITLE "Alterar"    ACTION "VIEWDEF.ALUEST49" OPERATION 4 ACCESS 0
	ADD OPTION aRotina TITLE "Excluir"    ACTION "VIEWDEF.ALUEST49" OPERATION 5 ACCESS 0
	ADD OPTION aRotina TITLE "Imprimir"   ACTION "VIEWDEF.ALUEST49" OPERATION 8 ACCESS 0
	ADD OPTION aRotina TITLE "Copiar"     ACTION "VIEWDEF.ALUEST49" OPERATION 9 ACCESS 0

Return aRotina



// ##########################################################################################
// Projeto: A007/15 - Devolução de Cliente
// Modulo : SIGACOM
// Fonte  : ModelDef
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 09/11/16 | Fabio (MRC)       | Funcao para criação de definicao de modelo | 358797
// ---------+-------------------+--------------------------------------------+---------------
//          |                   |                                            |
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
Static Function ModelDef()

	Local oModel
	Local oStruZA3 := FWFormStruct( 1, "ZA3", /*bAvalCampo*/,/*lViewUsado*/ )
	oModel := MPFormModel():New("ALE49MVC", /*bPreValidacao*/, /*bPosValidacao*/, /*bCommit*/, /*bCancel*/ )
	oModel:SetDescription("Cadastro de Incidentes de Devolução")
	oModel:AddFields("ZA3MASTER", /*cOwner*/, oStruZA3, /*bPreValidacao*/, /*bPosValidacao*/, /*bCarga*/ )
	oModel:SetPrimaryKey( {"ZA3_FILIAL", "ZA3_CODIGO" } )

Return oModel



// ##########################################################################################
// Projeto: A007/15 - Devolução de Cliente
// Modulo : SIGACOM
// Fonte  : ViewDef
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 09/11/16 | Fabio (MRC)       | Funcao para criação de definicao de visual.| 358797
// ---------+-------------------+--------------------------------------------+---------------
//          |                   |                                            |
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
Static Function ViewDef()

	Local oView
	Local oModel := ModelDef()
	Local oStruZA3 :=	FWFormStruct( 2, "ZA3" )

	oView := FWFormView():New()
	oView:SetModel( oModel )
	oView:AddField("VIEW_ZA3", oStruZA3, "ZA3MASTER" )
	oView:CreateHorizontalBox("TELA", 100 )
	oView:EnableTitleView("VIEW_ZA3", "Cadastro de Incidentes de Devolução" )

    //Força o fechamento da janela na confirmação
    oView:SetCloseOnOk( { || .T. } )


Return oView
