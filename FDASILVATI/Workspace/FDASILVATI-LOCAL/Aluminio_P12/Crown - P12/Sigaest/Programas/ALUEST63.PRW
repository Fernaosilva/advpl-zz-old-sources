#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'

// ##########################################################################################
// Projeto: A013/17 - Laudo de Qualidade
// Modulo : SIGAFAT
// Fonte  : ALUEST63
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 24/04/17 | Andre (MRC)       | Cadastro Unid. Medida Qualidade            | 363515
// ---------+-------------------+--------------------------------------------+---------------
//          |                   |                                            |
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
USER Function ALUEST63()

	LOCAL oBrowse

	oBrowse := FWMBrowse():New()
	oBrowse:SetAlias("ZB2")
	oBrowse:SetDescription("Cadastro Unidade de Medida Qualidade")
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

	ADD OPTION aRotina TITLE "Visualizar" ACTION "VIEWDEF.ALUEST63" OPERATION 2 ACCESS 0
	ADD OPTION aRotina TITLE "Incluir"    ACTION "VIEWDEF.ALUEST63" OPERATION 3 ACCESS 0
	ADD OPTION aRotina TITLE "Alterar"    ACTION "VIEWDEF.ALUEST63" OPERATION 4 ACCESS 0
	ADD OPTION aRotina TITLE "Excluir"    ACTION "VIEWDEF.ALUEST63" OPERATION 5 ACCESS 0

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
	LOCAL oStruZB2 := FWFormStruct( 1, "ZB2", /*bAvalCampo*/, /*lViewUsado*/ )

	oModel := MPFormModel():New("ModelDef_MVC", /*bPreValidacao*/, /*bPosValidacao*/, /*bCommit*/, /*bCancel*/ )

	oModel:SetDescription("Cadastro Unidade de Medida Qualidade")

	oModel:AddFields("ZB2MASTER", /*cOwner*/, oStruZB2, /*bPreValidacao*/, /*bPosValidacao*/, /*bCarga*/ )

	oModel:SetPrimaryKey( {"ZB2_FILIAL", "ZB2_CODIGO" } )

	// Verificar se pode Excluir
    oModel:SetVldActive( { | oModel | fVldModel( oModel ) } )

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
	Local oStruZB2	:= FWFormStruct( 2, "ZB2" )

	oView := FWFormView():New()

	oView:SetModel( oModel )

	oView:AddField("VIEW_ZB2", oStruZB2, "ZB2MASTER" )

	oView:CreateHorizontalBox("TELA" , 100 )

	oView:EnableTitleView("VIEW_ZB2" , "Cadastro Unidade de Medida Qualidade" )

    //Força o fechamento da janela na confirmação
    oView:SetCloseOnOk( { || .T. } )


Return oView



// ##########################################################################################
// Projeto: A013/17 - Laudo de Qualidade
// Modulo : SIGAFAT
// Fonte  : fVldModel()
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 24/04/17 | Andre (MRC)       | Funcao para definir se pode excluir item   | 363515
// ---------+-------------------+--------------------------------------------+---------------
//          |                   |                                            |
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
STATIC Function fVldModel( oMdl )

	LOCAL nOperation 	:= oMdl:GetOperation()
	LOCAL lRet			:= .T.

	//VALIDANDO REGRA DE ALTERAÇÃO
	If nOperation == MODEL_OPERATION_DELETE

		dbSelectArea("ZB0")
		dbSetOrder( 3 )
		If dbSeek( xFilial("ZB0") + ZB2->ZB2_MEDIDA )
			lRet := .F.
			MsgInfo("Exclusão não permitido" + CRLF+CRLF + "Item possui relacionamento em outros cadastros", "AVISO")
		Endif

	Endif

Return( lRet )