#Include 'Protheus.ch'
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "SDIC.CH"

/*/{Protheus.doc} SmMVCBrw
Retorna um browse padrão MVC para a entidade informada

@param cEntity, character, tabela
@param cDescription, character, Descrição
@param aRotina, array, menudef da rotina
@param aLegenda, array, Legenda
	
@author thiago.santos
@since 11/05/2016
@version 1.0
/*/
Function SmMVCBrw(cEntity, cDescription, aRotina, aLegenda)
Local oBrowse
Local i

oBrowse := FWMBrowse():New()
oBrowse:SetAlias(cEntity)
oBrowse:SetaRotina(aRotina)

// Titulo da Browse
oBrowse:SetDescription(cDescription)
// Remove os botões de navegação na edição ou visualização do model
oBrowse:SetUseCursor(.F.)

If !Empty(aLegenda)
	For i := 1 To Len(aLegenda)
		oBrowse:AddLegend( aLegenda[i][1], aLegenda[i][2]	, aLegenda[i][3]  )
	Next
Endif

oBrowse:Activate()

Return

/*/{Protheus.doc} SmGemMVC
Retorna um mvc padrão para a tabela informada

@param cTable, character, mvc padrão
	
@author thiago.santos
@since 11/05/2016
@version 1.0
/*/
Function SmGenMVC(cTable)

Return SmModelDef(cTable, "MODEL")

/*/{Protheus.doc} SmModelDef
Retorna um model padrão MVC para a entidade informada

@param cEntity, character, tabela
@param cModelName, character, Nome do modelo
@param bPreValid, codeblock, Bloco de prévalidação
@param bPosValid, codeblock, Bloco de pósvalidação
@param bCommit, codeblock, Bloco de commit
@param bCancel, codeblock, Bloco de cancel
@param bActivate, codeblock, Bloco de pré-ativação
	
@author thiago.santos
@since 11/05/2016
@version 1.0
/*/
Function SmModelDef(cTable, cModelName, bPreValid, bPosValid, bCommit, bCancel, bActivate)
Local oStru := FWFormStruct( 1, cTable)
Local nX, nI
oModel := MPFormModel():New(cModelName, bPreValid, bPosValid, bCommit, bCancel)
//Definir funname adequadamente
nI := aScan(oModel:Cargo,{|x| x[1] == "FUNNAME"})
If nI  > 0 
	nX := 1
	While AllTrim(ProcName(nX)) $ "MODELDEF,FWLOADMODEL,VIEWDEF,FWLOADVIEW,NEW,SMMODELDEF,SMGENMVC"
		nX++
	EndDo
	oModel:Cargo[nI, 2] := ProcName(nX)
EndIf

oModel:AddFields( cTable + "MASTER", /*cOwner*/, oStru, /*bLinePre*/,  /*bPosValidacao*/, /*bCarga*/ )

If ValType(bActivate) == "B"
	oModel:SetVldActivate(bActivate)
EndIf

Return oModel

/*/{Protheus.doc} SmViewDef
Retorna uma view padrão MVC para a entidade informada

@param cTable, character, Tabela
@param oModel, object, Modelo a ser usado
	
@author thiago.santos
@since 11/05/2016
@version 1.0
/*/
Function SmViewDef(cTable, oModel)
Local oStru := FWFormStruct( 2, cTable )
Local oView

oView := FWFormView():New()
oView:SetModel(oModel)
oView:AddField("VIEW_" + cTable, oStru, cTable + 'MASTER')
// Força o fechamento da tela ao salvar o model
oView:SetCloseOnOk({|| .T.})

Return oView

/*/{Protheus.doc} SmMenuDef
Retorna uma menudef padrão para MVC

@param cMVC, character, nome do modelo
	
@author thiago.santos
@since 11/05/2016
@version 1.0
/*/
Function SmMenuDef(cMVC, lAdd, lUpd, lExcl)
Local aRotina := {}
Default lAdd := .T.
Default lUpd := .T.
Default lExcl := .T.
//menu
ADD OPTION aRotina TITLE 'Pesquisar'  ACTION 'VIEWDEF.' + cMVC  OPERATION 1 ACCESS 0 //"Pesquisar"
ADD OPTION aRotina TITLE 'Visualizar' ACTION 'VIEWDEF.' + cMVC  OPERATION 2 ACCESS 0 //"Visualizar"
If lAdd
	ADD OPTION aRotina TITLE 'Incluir'    ACTION 'VIEWDEF.' + cMVC  OPERATION 3 ACCESS 0 //"Incluir"
EndIf
If lUpd
	ADD OPTION aRotina TITLE 'Alterar'    ACTION 'VIEWDEF.' + cMVC  OPERATION 4 ACCESS 0 //"Alterar"
EndIf
If lExcl
	ADD OPTION aRotina TITLE 'Excluir'    ACTION 'VIEWDEF.' + cMVC  OPERATION 5 ACCESS 0 //"Excluir"
EndIf

Return aRotina

/*/{Protheus.doc} SmAddMVCField
Retorna uma menudef padrão para MVC

@param oStru, object, Objet ode estrutura customizado
@param aStru, array, Array retornado pelo FieldInfo
@param cIdField, charater, Id do field
@param bValid, codeblock, bloco Valid
@param bWhen, codeblock, bloco When
@param aTriggers, array, Triggers
	
@author thiago.santos
@since 02/06/2016
@version 1.0
/*/
Function SmAddMVCField(oStruct, aStru, cIdField, bValid, cTitle, bWhen, aTriggers)

Local bInit
Local nI

Default cIdField := aStru[SD_FFIELD]
Default cTitle   := aStru[SD_FTITLE]

oStruct:AddField( ;
	cTitle				, ;	// [01] Titulo do campo
	cTitle				, ;	// [02] ToolTip do campo
	cIdField			, ;	// [03] Id do Field
	aStru[SD_FTYPE]		, ;	// [04] Tipo do campo
	aStru[SD_FSIZE]		, ;	// [05] Tamanho do campo
	aStru[SD_FDECIMAL]	, ;	// [06] Decimal do campo
	bValid				, ;	// [07] Code-block de validação do campo
	bWhen				, ;	// [08] Code-block de validação When do campo
	nil					, ;	// [09] Lista de valores permitido do campo
	aStru[SD_FREQUIRED] , ;	// [10] Indica se o campo tem preenchimento obrigatório
	bInit				, ;	// [11] Code-block de inicializacao do campo
	NIL					, ;	// [12] Indica se trata-se de um campo chave
	.F.					, ;	// [13] Indica se o campo não pode receber valor em uma operação de update.
	.F.)					// [14] Indica se o campo é virtual

If !Empty(aTriggers)
	For nI := 1 To Len(aTriggers)
		oStruct:AddTrigger( ;
			cIdField    , ;                                 // [01] Id do campo de origem
			aTriggers[nI, 1]   , ;                                 // [02] Id do campo de destino
			{ |oModel| .T. } , ;                               // [03] Bloco de codigo de validação da execução do gatilho
			aTriggers[nI, 2]  )   // [04] Bloco de codigo de execução do gatilho
	Next
Endif

Return

/*/{Protheus.doc} SmAddMVCFView
Retorna uma menudef padrão para MVC

@param oStru, object, Objet ode estrutura customizado
@param aStru, array, Array retornado pelo FieldInfo
@param cOrdem, charater, Ordem de exibição
@param cIdField, charater, Id do field
@param bValid, codeblock, bloco Valid
@param bWhen, codeblock, bloco When
@param aTriggers, array, Triggers
	
@author thiago.santos
@since 02/06/2016
@version 1.0
/*/
Function SmAddMVCFView(oStruct, aStru, cOrdem, cIdField, cConpad, cTipo, lCanEdit, cTitulo)
Local aCombo     := aStru[SD_FCOMBOBOX]
Default cIdField := aStru[SD_FFIELD]
Default cConpad  := aStru[SD_FCONPAD]
Default cTipo    := "GET"
Default lCanEdit := .T.
Default cTitulo  := aStru[SD_FTITLE]

If Empty(aCombo)
	aCombo := nil
Else
	aCombo := StrTokArr(AllTrim(aCombo),";")
EndIf
oStruct:AddField(		;
	cIdField		,	;	// [01] Campo
	cOrdem			,	;	// [02] Ordem
	cTitulo			,	;	// [03] Titulo
	cTitulo			,	;	// [04] Descricao
	NIL				,	;	// [05] Help
	cTipo			,	;	// [06] Tipo do campo   COMBO, Get ou CHECK
					,	;	// [07] Picture
					,	;	// [08] PictVar
	cConpad			,	;	// [09] F3
	lCanEdit		,	;	// [10] Editavel
	cValToChar(aStru[SD_FFOLDER]),;	// [11] Folder
					,	;	// [12] Group
	aCombo,;	// [13] Lista Combo
					,	;	// [14] Tam Max Combo
					,	;	// [15] Inic. Browse
	.F.)					// [16] Virtual

Return