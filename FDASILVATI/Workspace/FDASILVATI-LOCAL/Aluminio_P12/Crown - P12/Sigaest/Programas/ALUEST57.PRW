#INCLUDE "Protheus.CH"
#INCLUDE "FWMVCDef.CH"
#INCLUDE "RWMAKE.CH"
#INCLUDE "TOTVS.CH"

// ##########################################################################################
// Projeto: A007/15 - Devolução de Cliente
// Modulo : SIGACOM
// Fonte  : ALUEST57
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 09/11/16 | Andre (MRC)       | Cadastro de Setor                          | 358797
// ---------+-------------------+--------------------------------------------+---------------
//          |                   |                                            |
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
USER Function ALUEST57()
    LOCAL aArea		:= GetArea()
    LOCAL oBrowse

    //Instânciando FWMBrowse - Somente com dicionário de dados
    oBrowse := FWMBrowse():New()

    //Setando a tabela de cadastro de setor
    oBrowse:SetAlias("ZA8")

    //Setando a descrição da rotina
    oBrowse:SetDescription("Cadastro de Setor X Grupo Aprovador")

    //Ativa a Browse
    oBrowse:Activate()

    RestArea(aArea)
Return Nil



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
    LOCAL aRot := {}

    //Adicionando opções
    ADD OPTION aRot TITLE "Pesquisar"  	ACTION 'PesqBrw' 			OPERATION 1 						ACCESS 0
    ADD OPTION aRot TITLE "Visualizar"	ACTION "VIEWDEF.ALUEST57"	OPERATION MODEL_OPERATION_VIEW   	ACCESS 0 //OPERATION 1
    ADD OPTION aRot TITLE "Incluir"		ACTION "VIEWDEF.ALUEST57"	OPERATION MODEL_OPERATION_INSERT 	ACCESS 0 //OPERATION 3
    ADD OPTION aRot TITLE "Alterar"		ACTION "VIEWDEF.ALUEST57"	OPERATION MODEL_OPERATION_UPDATE	ACCESS 0 //OPERATION 4
    ADD OPTION aRot TITLE "Excluir"		ACTION "VIEWDEF.ALUEST57"	OPERATION MODEL_OPERATION_DELETE	ACCESS 0 //OPERATION 5

Return aRot



// ##########################################################################################
// Projeto: A007/15 - Devolução de Cliente
// Modulo : SIGACOM
// Fonte  : ModelDef
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 09/11/16 | Fabio (MRC)       | Funcao para criação de definicao de modelo | 358797
// ---------+-------------------+--------------------------------------------+---------------
// 10/05/17 | Andre (MRC)       | Retirado regra de visualização mestre -    | 364041
//          |                   | detalhe entre tabela ZA8 e ZA9             |
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
STATIC Function ModelDef()

	LOCAL oModel
	LOCAL oStruZA8 := FWFormStruct( 1, "ZA8", /*bAvalCampo*/, /*lViewUsado*/ )

	oModel := MPFormModel():New("ModelDef_MVC", /*bPreValidacao*/, /*bPosValidacao*/, /*bCommit*/, /*bCancel*/ )

	oModel:SetDescription("Cadastro de Setor X Grupo Aprovador")

	oModel:AddFields("ZA8MASTER", /*cOwner*/, oStruZA8, /*bPreValidacao*/, /*bPosValidacao*/, /*bCarga*/ )

	oModel:SetPrimaryKey( {"ZA8_FILIAL", "ZA8_CODIGO" } )

	// Verificar se pode Excluir
    oModel:SetVldActive( { | oModel | fVldModel( oModel ) } )

Return( oModel )



// ##########################################################################################
// Projeto: A007/15 - Devolução de Cliente
// Modulo : SIGACOM
// Fonte  : ViewDef
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 09/11/16 | Fabio (MRC)       | Funcao para criação de definicao de visual.| 358797
// ---------+-------------------+--------------------------------------------+---------------
// 10/05/17 | Andre (MRC)       | Retirado regra de visualização mestre -    | 364041
//          |                   | detalhe entre tabela ZA8 e ZA9             |
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
Static Function ViewDef()

	Local oView
	Local oModel	:= ModelDef()
	Local oStruZA8	:= FWFormStruct( 2, "ZA8" )

	oView := FWFormView():New()

	oView:SetModel( oModel )

	oView:AddField("VIEW_ZA8", oStruZA8, "ZA8MASTER" )

	oView:CreateHorizontalBox("TELA", 100 )

	oView:EnableTitleView("VIEW_ZA8", "Cadastro de Setor X Grupo Aprovador" )

    //Força o fechamento da janela na confirmação
    oView:SetCloseOnOk( { || .T. } )

Return oView



// ##########################################################################################
// Projeto: A007/15 - Devolução de Cliente
// Modulo : SIGACOM
// Fonte  : fVldModel()
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 09/11/16 | Andre (MRC)       | Cadastro de Setor                          | 358797
// ---------+-------------------+--------------------------------------------+---------------
//          |                   |                                            |
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
STATIC Function fVldModel( oMdl )

	LOCAL lRet			:= .T.
	LOCAL nOperation 	:= oMdl:GetOperation()

	//VALIDANDO REGRA DE ALTERAÇÃO
	If nOperation == MODEL_OPERATION_DELETE

		//Verifica se item esta relacionado a algum cadastro
		dbSelectArea("ZA4")
		dbSetOrder( 3 )
		If dbSeek( xFilial("ZA4") + ZA8->ZA8_CODIGO )
			lRet := .F.
			MsgInfo("Exclusão não permitido" + CRLF+CRLF + "Item possui relacionamento em outros cadastros", "AVISO")
		Endif

	Endif

Return( lRet )