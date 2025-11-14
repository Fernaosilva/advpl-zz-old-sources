#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TOTVS.CH"

// ##########################################################################################
// Projeto: A013/17 - Laudo de Qualidade
// Modulo : SIGAFAT
// Fonte  : ALUEST62
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 24/04/17 | Andre (MRC)       | Cadastro Caracteristica. CLIENTE           | 363515
// ---------+-------------------+--------------------------------------------+---------------
// 03/03/18 |Alex Borges(MRC)   | Protheus 12. Ajuste MVC                    | 362811
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
USER Function ALUEST62()

	LOCAL oBrowse

	//Instanciamento da Classe de Browse
	oBrowse := FWMBrowse():New()

	//Definição da tabela do Browse
	oBrowse:SetAlias("ZB9")

	//Definição do título do browser
	oBrowse:SetDescription("Cadastro de Caracteristica CLIENTE")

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

	ADD OPTION aRotina TITLE "Visualizar" 		ACTION "VIEWDEF.ALUEST62"	OPERATION 2 ACCESS 0
	ADD OPTION aRotina TITLE "Incluir"    		ACTION "VIEWDEF.ALUEST62"	OPERATION 3 ACCESS 0
	ADD OPTION aRotina TITLE "Alterar"    		ACTION "VIEWDEF.ALUEST62" 	OPERATION 4 ACCESS 0
	ADD OPTION aRotina TITLE "Excluir"    		ACTION "VIEWDEF.ALUEST62" 	OPERATION 5 ACCESS 0
	ADD OPTION aRotina TITLE "Copiar" 			Action "VIEWDEF.ALUEST62"	OPERATION 9 ACCESS 0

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

	LOCAL oStruZB9 := FWFormStruct( 1, "ZB9", /*bAvalCampo*/, /*lViewUsado*/ )
	LOCAL oStruZB1 := FWFormStruct( 1, "ZB1", /*bAvalCampo*/, /*lViewUsado*/ )

	LOCAL oModel

	oModel := MPFormModel():New("ModelDef_MVC", /*bPreValidacao*/, { |oMdl| fGrvZB9( oMdl ) } /*bPosValidacao*/, /*bCommit*/, /*bCancel*/ )

	oModel:AddFields("ZB9MASTER", /*cOwner*/, oStruZB9 )
	oModel:AddGrid("ZB1DETAIL", "ZB9MASTER", oStruZB1, /*bLinePre*/, /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*BLoad*/ )

	//Faz relaciomaneto entre os compomentes do model
	oModel:SetRelation("ZB1DETAIL", { { "ZB1_FILIAL", 'xFilial("ZB1")' }, { "ZB1_CODIGO", "ZB9_CODIGO" } }, ZB1->( IndexKey( 1 ) ) )

	oModel:SetPrimaryKey( { "ZB9_FILIAL", "ZB9_CODIGO" } )

	//Liga o controle de nao repeticao de linha
	oModel:GetModel("ZB1DETAIL"):SetUniqueLine( {"ZB1_FILIAL", "ZB1_CODIGO", "ZB1_CODESP" } )

	//Determina se é opcional a inserção de detalhes
	oModel:GetModel("ZB1DETAIL"):SetOptional( .F. )

	//Determina se o grid tenha ou não pelo menos uma linha digitada
	//oModel:GetModel("ZB1DETAIL"):SetOptional( .T. )

	//Adiciona a descricao do Modelo de Dados
	oModel:SetDescription("Cadastro de Caracteristica CLIENTE")

	oModel:GetModel("ZB9MASTER"):SetDescription("Cadastro de Caracteristica CLIENTE")

	oModel:GetModel("ZB1DETAIL"):SetDescription("Item Caracteristica CLIENTE")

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
	LOCAL oStruZB9	:= FWFormStruct( 2, "ZB9" )
	LOCAL oStruZB1	:= FWFormStruct( 2, "ZB1" )

	// Cria o objeto de View
	oView := FWFormView():New()
	oView:SetModel( oModelVd )

	//Adiciona no nosso View um controle do tipo FormFields(antiga enchoice)
	oView:AddField( "VIEW_ZB9", oStruZB9, "ZB9MASTER" )
	oView:AddGrid( "VIEW_ZB1", oStruZB1, "ZB1DETAIL" )

	//Criar um "box" horizontal para receber algum elemento da view
	oView:CreateHorizontalBox("SUPERIOR", 40 )
	oView:CreateHorizontalBox("INFERIOR", 60 )

	//Relaciona o ID da View com o "box" para exibicao
	oView:SetOwnerView("VIEW_ZB9", "SUPERIOR" )
	oView:SetOwnerView("VIEW_ZB1", "INFERIOR" )

	//Liga a identificacao do componente
	oView:EnableTitleView("VIEW_ZB1", "Item Caracteristica CLIENTE")

	//Adiciona botão de usuário na janela de edição
	oView:AddUserButton("Insere Carac. CROWN", 'CLIPS', { |oModel| fAddEspCROWN( oModel ) } )

    //Força o fechamento da janela na confirmação
    oView:SetCloseOnOk( { || .T. } )

Return oView



// ##########################################################################################
// Projeto: A013/17 - Laudo de Qualidade
// Modulo : SIGAFAT
// Fonte  : fGrvZB9
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 24/04/17 | Andre (MRC)       | Função para verificar se existe item cadast| 363515
// ---------+-------------------+--------------------------------------------+---------------
//          |                   |                                            |
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
STATIC Function fGrvZB9( oMdl )

	LOCAL lRet			:= .T.
	LOCAL nOperation 	:= oMdl:GetOperation()
	LOCAL nCont			:= 0

	LOCAL oModel		:= FWModelActive()

	LOCAL oModelZB9		:= oModel:GetModel("ZB9MASTER")
	LOCAL oModelZB1		:= oModel:GetModel("ZB1DETAIL")

	LOCAL nPosCODESP	:= AScan( oModelZB1:aHeader, {|x| AllTrim( x[2] ) == "ZB1_CODESP"	} )
	LOCAL nPosMEDIA		:= AScan( oModelZB1:aHeader, {|x| AllTrim( x[2] ) == "ZB1_MEDIA"	} )
	LOCAL nPosMAXIMA	:= AScan( oModelZB1:aHeader, {|x| AllTrim( x[2] ) == "ZB1_MAXIMA"	} )
	LOCAL nPosMINIMO	:= AScan( oModelZB1:aHeader, {|x| AllTrim( x[2] ) == "ZB1_MINIMO"	} )

	//VALIDANDO REGRA DE INCLUSAO
	If nOperation == MODEL_OPERATION_INSERT

		//VERIFICA SE JÁ EXISTE ITEM DIGITADO
		dbSelectArea("ZB9")
		dbSetOrder( 2 )
		If dbSeek( xFilial("ZB9") + M->ZB9_VOLUM + M->ZB9_TPBEBI + M->ZB9_GRCLIE )
			lRet := .F.
			MsgInfo("Item já inserido com a mesma informação", "AVISO")
		Endif
	Endif

	//VALIDANDO CAMPOS DO GRID
	If nOperation == MODEL_OPERATION_INSERT .OR. nOperation == MODEL_OPERATION_UPDATE

		For nCont := 1 TO oModelZB1:Length()

			If !oModelZB1:IsDeleted()    
			
				If oModelZB1:GetValue("ZB1_MEDIA") < oModelZB1:GetValue("ZB1_MINIMO") .OR. oModelZB1:GetValue("ZB1_MEDIA") > oModelZB1:GetValue("ZB1_MAXIMA")
				//If oModelZB1:aCols[ nCont ][ nPosMEDIA ] < oModelZB1:aCols[ nCont ][ nPosMINIMO ] .OR. oModelZB1:aCols[ nCont ][ nPosMEDIA ] > oModelZB1:GetValue("ZB1_MAXIMA")
					lRet := .F.
					MsgInfo("Verifique a Caracteristica : " + GetAdvFVal("ZA7", "ZA7_DESCRI", xFilial("ZA7") + oModelZB1:GetValue("ZB1_CODESP"), 1, "" ) + CRLF+CRLF + "Inconsistência nos valores Media -> Minimo e Media -> Maximo", "AVISO")
				Endif

				If oModelZB1:GetValue("ZB1_MAXIMA") < oModelZB1:GetValue("ZB1_MINIMO") .OR. oModelZB1:GetValue("ZB1_MAXIMA") < oModelZB1:GetValue("ZB1_MEDIA")
					lRet := .F.
					MsgInfo("Verifique a Caracteristica : " + GetAdvFVal("ZA7", "ZA7_DESCRI", xFilial("ZA7") + oModelZB1:GetValue("ZB1_CODESP"), 1, "" ) + CRLF+CRLF + "Inconsistência nos valores Maximo -> Minimo e Maximo -> Media", "AVISO")
				Endif

				If oModelZB1:GetValue("ZB1_MINIMO") > oModelZB1:GetValue("ZB1_MEDIA") .OR. oModelZB1:GetValue("ZB1_MINIMO") > oModelZB1:GetValue("ZB1_MAXIMA")
					lRet := .F.
					MsgInfo("Verifique a Caracteristica : " + GetAdvFVal("ZA7", "ZA7_DESCRI", xFilial("ZA7") + oModelZB1:GetValue("ZB1_CODESP"), 1, "" ) + CRLF+CRLF + "Inconsistência nos valores Minimo -> Maximo e Maximo -> Media", "AVISO")
				Endif

			Endif

		Next
	Endif

Return( lRet )



// ##########################################################################################
// Projeto: A013/17 - Laudo de Qualidade
// Modulo : SIGAFAT
// Fonte  : fAddEspCROWN()
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 24/04/17 | Andre (MRC)       | Funcao para copiar Caracteristica CROWN     | 363515
// ---------+-------------------+--------------------------------------------+---------------
//          |                   |                                            |
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
STATIC Function fAddEspCROWN( oMdl )

	LOCAL lRet			:= .T.
	LOCAL nOperation 	:= oMdl:GetOperation()
	LOCAL cPerg			:= "ALUEST62"

	LOCAL oModel		:= FWModelActive()

	LOCAL oModelZB9		:= oModel:GetModel("ZB9MASTER")
	LOCAL oModelZB1		:= oModel:GetModel("ZB1DETAIL")

	//EXECUTANDO APENAS QUANDO FOR INCLUIR REGISTRO
	If nOperation == MODEL_OPERATION_INSERT

		//CARREGANDO PERGUNTA PARA SELECIONAR CODIGO DE CARACTERISTICA CROWN
		If Pergunte(cPerg, .T.)

			//PESQUISANDO CARACTERISTICA CROWN (DEFAULT)
			dbSelectArea("ZB0")
			dbSetOrder( 1 )
			If dbSeek( xFilial("ZB0") + MV_PAR01 )

				While !EOF() .AND. ZB0->ZB0_CODIGO == MV_PAR01

					oModelZB1:SetValue("ZB1_CODESP"	, ZB0->ZB0_CODESP	)
					oModelZB1:SetValue("ZB1_UN"		, ZB0->ZB0_UN		)
					oModelZB1:SetValue("ZB1_MEDIA"	, ZB0->ZB0_MEDIA	)
					oModelZB1:SetValue("ZB1_MAXIMA"	, ZB0->ZB0_MAXIMA	)
					oModelZB1:SetValue("ZB1_MINIMO"	, ZB0->ZB0_MINIMO	)
					oModelZB1:SetValue("ZB1_ESPECI"	, ZB0->ZB0_ESPECI	)
					oModelZB1:SetValue("ZB1_METODO"	, ZB0->ZB0_METODO	)

					dbSelectArea("ZB0")
					dbSkip()

					//ADICIONANDO LINHA AO GRID
					If !EOF()
						oModelZB1:AddLine()
					Endif
				Enddo

				//MOVENDO PONTEIRO PARA PRIMEIRA LINHA DO GRID
				oModelZB1:GoLine( 1 )
			Else
				lRet := .F.
				MsgInfo("Caracteristica CROWN não encontrado" + CRLF+CRLF + "Contate Depto. Qualidade", "AVISO")
			Endif

		Endif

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
		dbSetOrder( 4 )
		If dbSeek( xFilial("ZB4") + ZB9->ZB9_CODIGO )
			//fazer tratamento para verificar se existe item amarrado a outra tabela
			lRet := .F.
			MsgInfo("Exclusão não permitido" + CRLF+CRLF + "Item possui relacionamento em outros cadastros", "AVISO")
		Endif

	Endif

Return( lRet )