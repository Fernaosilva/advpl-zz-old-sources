#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'

// ##########################################################################################
// Projeto: A013/17 - Laudo de Qualidade
// Modulo : SIGAFAT
// Fonte  : ALUEST61
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 24/04/17 | Andre (MRC)       | Cadastro Caracteristica CROWN              | 363515
// ---------+-------------------+--------------------------------------------+---------------
//          |                   |                                            |
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
USER Function ALUEST61()

	LOCAL oBrowse

	//Instanciamento da Classe de Browse
	oBrowse := FWMBrowse():New()

	//Definição da tabela do Browse
	oBrowse:SetAlias("ZB7")

	//Definição do título do browser
	oBrowse:SetDescription("Cadastro de Caracteristica CROWN")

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

	ADD OPTION aRotina TITLE "Visualizar" ACTION "VIEWDEF.ALUEST61" OPERATION 2 ACCESS 0
	ADD OPTION aRotina TITLE "Incluir"    ACTION "VIEWDEF.ALUEST61" OPERATION 3 ACCESS 0
	ADD OPTION aRotina TITLE "Alterar"    ACTION "VIEWDEF.ALUEST61" OPERATION 4 ACCESS 0
	ADD OPTION aRotina TITLE "Excluir"    ACTION "VIEWDEF.ALUEST61" OPERATION 5 ACCESS 0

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
	LOCAL oStruZB7 := FWFormStruct( 1, "ZB7", /*bAvalCampo*/, /*lViewUsado*/ )
	LOCAL oStruZB0 := FWFormStruct( 1, "ZB0", /*bAvalCampo*/, /*lViewUsado*/ )

	oModel := MPFormModel():New("ModelDef_MVC", /*bMPFormModelo*/, { |oMdl| fGrvZB7( oMdl ) } /*bPosValidacao*/, /*bCommit*/, /*bCancel*/ )

	oModel:AddFields("ZB7MASTER", /*cOwner*/, oStruZB7 )
	oModel:AddGrid("ZB0DETAIL", "ZB7MASTER", oStruZB0, /*bLinePre*/, /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*BLoad*/ )

	// Faz relaciomaneto entre os compomentes do model
	oModel:SetRelation("ZB0DETAIL", { { "ZB0_FILIAL", 'xFilial("ZB0")' }, { "ZB0_CODIGO", "ZB7_CODIGO" } }, ZB0->( IndexKey( 1 ) ) )

	oModel:SetPrimaryKey( { "ZB7_FILIAL", "ZB7_CODIGO" } )

	// Liga o controle de nao repeticao de linha
	oModel:GetModel("ZB0DETAIL"):SetUniqueLine( {"ZB0_FILIAL", "ZB0_CODIGO", "ZB0_CODESP" } )

	// Determina se é opcional a inserção de detalhes da devolução
	oModel:GetModel("ZB0DETAIL"):SetOptional(.F.)

	// Adiciona a descricao do Modelo de Dados
	oModel:SetDescription("Cadastro de Caracteristica CROWN")

	oModel:GetModel("ZB7MASTER"):SetDescription("Cadastro de Caracteristica CROWN")

	oModel:GetModel("ZB0DETAIL"):SetDescription("Item Caracteristica CROWN")

	// Verificar se pode Excluir
	oModel:SetVldActive( { | oModel | fVldModel( oModel ) } )

Return( oModel )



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
	LOCAL oStruZB7	:= FWFormStruct( 2, "ZB7" )
	LOCAL oStruZB0	:= FWFormStruct( 2, "ZB0" )

	// Cria o objeto de View
	oView := FWFormView():New()
	oView:SetModel( oModelVd )

	//Adiciona no nosso View um controle do tipo FormFields(antiga enchoice)
	oView:AddField("VIEW_ZB7", oStruZB7, "ZB7MASTER" )
	oView:AddGrid("VIEW_ZB0", oStruZB0, "ZB0DETAIL" )

	//Criar um "box" horizontal para receber algum elemento da view
	oView:CreateHorizontalBox("SUPERIOR", 30 )
	oView:CreateHorizontalBox("INFERIOR", 70 )

	//Relaciona o ID da View com o "box" para exibicao
	oView:SetOwnerView("VIEW_ZB7", "SUPERIOR" )
	oView:SetOwnerView("VIEW_ZB0", "INFERIOR" )

	//Liga a identificacao do componente
	oView:EnableTitleView("VIEW_ZB0", "Item Caracteristica CROWN")

	//Força o fechamento da janela na confirmação
	oView:SetCloseOnOk( { || .T. } )

Return oView



// ##########################################################################################
// Projeto: A013/17 - Laudo de Qualidade
// Modulo : SIGAFAT
// Fonte  : fGrvZB7
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 24/04/17 | Andre (MRC)       | Função responsável por validar dados       | 363515
//                              | digitados                                  |
// ---------+-------------------+--------------------------------------------+---------------
//          |                   |                                            |
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
STATIC Function fGrvZB7( oMdl )

	LOCAL lRet			:= .T.
	LOCAL nOperation 	:= oMdl:GetOperation()
	LOCAL nCont			:= 0

	LOCAL oModel		:= FWModelActive()

	LOCAL oModelZB7		:= oModel:GetModel("ZB7MASTER")
	LOCAL oModelZB0		:= oModel:GetModel("ZB0DETAIL")

	LOCAL nPosCODESP	:= AScan( oModelZB0:aHeader, {|x| AllTrim( x[2] ) == "ZB0_CODESP"	} )
	LOCAL nPosMEDIA		:= AScan( oModelZB0:aHeader, {|x| AllTrim( x[2] ) == "ZB0_MEDIA"	} )
	LOCAL nPosMAXIMA	:= AScan( oModelZB0:aHeader, {|x| AllTrim( x[2] ) == "ZB0_MAXIMA"	} )
	LOCAL nPosMINIMO	:= AScan( oModelZB0:aHeader, {|x| AllTrim( x[2] ) == "ZB0_MINIMO"	} )

	//VALIDANDO CAMPOS DO GRID
	If nOperation == MODEL_OPERATION_INSERT .OR. nOperation == MODEL_OPERATION_UPDATE

		For nCont := 1 TO oModelZB0:Length()

			If !oModelZB0:IsDeleted()			//lDeleteLine

				If oModelZB0:GetValue("ZB0_MEDIA") < oModelZB0:GetValue("ZB0_MINIMO") .OR. oModelZB0:GetValue("ZB0_MEDIA") > oModelZB0:GetValue("ZB0_MAXIMA")
					lRet := .F.
					MsgInfo("Verifique a Caracteristica : " + GetAdvFVal("ZA7", "ZA7_DESCRI", xFilial("ZA7") + oModelZB0:GetValue("ZB0_CODESP"), 1, "" ) + CRLF+CRLF + "Inconsistência nos valores Media -> Minimo e Media -> Maximo", "AVISO")
				Endif

				If oModelZB0:GetValue("ZB0_MAXIMA") < oModelZB0:GetValue("ZB0_MINIMO") .OR. oModelZB0:GetValue("ZB0_MAXIMA") < oModelZB0:GetValue("ZB0_MEDIA")
					lRet := .F.
					MsgInfo("Verifique a Caracteristica : " + GetAdvFVal("ZA7", "ZA7_DESCRI", xFilial("ZA7") + oModelZB0:GetValue("ZB0_CODESP"), 1, "" ) + CRLF+CRLF + "Inconsistência nos valores Maximo -> Minimo e Maximo -> Media", "AVISO")
				Endif

				If oModelZB0:GetValue("ZB0_MINIMO") > oModelZB0:GetValue("ZB0_MEDIA") .OR. oModelZB0:GetValue("ZB0_MINIMO") > oModelZB0:GetValue("ZB0_MAXIMA")
					lRet := .F.
					MsgInfo("Verifique a Caracteristica : " + GetAdvFVal("ZA7", "ZA7_DESCRI", xFilial("ZA7") + oModelZB0:GetValue("ZB0_CODESP"), 1, "" ) + CRLF+CRLF + "Inconsistência nos valores Minimo -> Maximo e Maximo -> Media", "AVISO")
				Endif

			Endif
		Next
	Endif

Return( lRet )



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

		dbSelectArea("ZB4")
		dbSetOrder( 5 )
		If dbSeek( xFilial("ZB4") + ZB7->ZB7_CODIGO )
			//fazer tratamento para verificar se existe item amarrado a outra tabela
			lRet := .F.
			MsgInfo("Exclusão não permitido" + CRLF+CRLF + "Item possui relacionamento em outros cadastros", "AVISO")
		Endif

	Endif

Return( lRet )