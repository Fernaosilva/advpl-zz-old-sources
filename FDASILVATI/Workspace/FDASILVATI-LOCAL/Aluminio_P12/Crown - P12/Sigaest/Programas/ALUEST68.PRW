#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'

// ##########################################################################################
// Projeto: A013/17 - Laudo de Qualidade
// Modulo : SIGAFAT
// Fonte  : ALUEST68
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 24/04/17 | Andre (MRC)       | Cadastro Característica                    | 363515
// ---------+-------------------+--------------------------------------------+---------------
//          |                   |                                            |
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
USER Function ALUEST68()

	LOCAL oBrowse

	//Instanciamento da Classe de Browse
	oBrowse := FWMBrowse():New()

	//Definição da tabela do Browse
	oBrowse:SetAlias("ZA7")

	//Definição do título do browser
	oBrowse:SetDescription("Cadastro de Característica")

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

	ADD OPTION aRotina TITLE "Visualizar" ACTION "VIEWDEF.ALUEST68" OPERATION 2 ACCESS 0
	ADD OPTION aRotina TITLE "Incluir"    ACTION "VIEWDEF.ALUEST68" OPERATION 3 ACCESS 0
	ADD OPTION aRotina TITLE "Alterar"    ACTION "VIEWDEF.ALUEST68" OPERATION 4 ACCESS 0
	ADD OPTION aRotina TITLE "Excluir"    ACTION "VIEWDEF.ALUEST68" OPERATION 5 ACCESS 0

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
	LOCAL oStruZA7 := FWFormStruct( 1, "ZA7", /*bAvalCampo*/, /*lViewUsado*/ )
	LOCAL oStruZB6 := FWFormStruct( 1, "ZB6", /*bAvalCampo*/, /*lViewUsado*/ )

	oModel := MPFormModel():New("ModelDef_MVC", /*bPreValidacao*/, /*bPosValidacao*/, /*bCommit*/, /*bCancel*/ )

	oModel:AddFields("ZA7MASTER", /*cOwner*/, oStruZA7 )
	oModel:AddGrid("ZB6DETAIL", "ZA7MASTER", oStruZB6, /*bLinePre*/, /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*BLoad*/ )

	// Faz relaciomaneto entre os compomentes do model
	oModel:SetRelation("ZB6DETAIL", { { "ZB6_FILIAL", 'xFilial("ZB6")' }, { "ZB6_CODIGO", "ZA7_CODIGO" } }, ZB6->( IndexKey( 1 ) ) )

	oModel:SetPrimaryKey( { "ZA7_FILIAL", "ZA7_CODIGO" } )

	// Liga o controle de nao repeticao de linha
	oModel:GetModel("ZB6DETAIL"):SetUniqueLine( {"ZB6_FILIAL", "ZB6_CODIGO", "ZB6_LINHA", "ZB6_DESDTL" } )

	// Determina se é opcional a inserção da linha
	oModel:GetModel("ZB6DETAIL"):SetOptional(.F.)

	// Adiciona a descricao do Modelo de Dados
	oModel:SetDescription("Cadastro de Caracteristica")

	oModel:GetModel("ZA7MASTER"):SetDescription("Cadastro de Caracteristica")

	oModel:GetModel("ZB6DETAIL"):SetDescription("Linha Produção X Caracteristica X Caracteristica DataLyzer")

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

	LOCAL oView
	LOCAL oModelVd	:= ModelDef()
	LOCAL oStruZA7	:= FWFormStruct( 2, "ZA7" )
	LOCAL oStruZB6	:= FWFormStruct( 2, "ZB6" )

	// Cria o objeto de View
	oView := FWFormView():New()
	oView:SetModel( oModelVd )

	//Adiciona no nosso View um controle do tipo FormFields(antiga enchoice)
	oView:AddField("VIEW_ZA7", oStruZA7, "ZA7MASTER" )
	oView:AddGrid("VIEW_ZB6", oStruZB6, "ZB6DETAIL" )

	//Criar um "box" horizontal para receber algum elemento da view
	oView:CreateHorizontalBox("SUPERIOR", 30 )
	oView:CreateHorizontalBox("INFERIOR", 70 )

	//Relaciona o ID da View com o "box" para exibicao
	oView:SetOwnerView("VIEW_ZA7", "SUPERIOR" )
	oView:SetOwnerView("VIEW_ZB6", "INFERIOR" )

	//Liga a identificacao do componente
	oView:EnableTitleView("VIEW_ZB6", "Item Caracteristica CROWN")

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

		//Verifica se item esta relacionado a algum cadastro
		dbSelectArea("ZB6")
		dbSetOrder( 2 )
		If dbSeek( xFilial("ZB6") + ZA7->ZA7_CODIGO )
			lRet := .F.
			MsgInfo("Exclusão não permitido" + CRLF+CRLF + "Item possui relacionamento em outros cadastros", "AVISO")
		Endif

		//Caso exclusao não seja permitido, não verifica o proximo relacionamento
		If !lRet
			dbSelectArea("ZB1")
			dbSetOrder( 2 )
			If dbSeek( xFilial("ZB1") + ZA7->ZA7_CODIGO )
				lRet := .F.
				MsgInfo("Exclusão não permitido" + CRLF+CRLF + "Item possui relacionamento em outros cadastros", "AVISO")
			Endif
		Endif

	Endif

Return( lRet )