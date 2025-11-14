#INCLUDE 'PROTHEUS.ch'
#INCLUDE 'FWMVCDEF.ch'
#INCLUDE 'TMSA153B.ch'

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TMSA153B
Cadastro de Planejamento de demanda
@type function
@author Ruan Ricardo Salvador.
@version 12.1.17
@since 08/11/2017
/*/
//-------------------------------------------------------------------------------------------------

Static IncAuto := .F.

Function TMSA153B()
	//Funcionalidades de Planejamento de demandas	
Return

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} MenuDef
Menu 
@type function
@author Ruan Ricardo Salvador.
@version 12.1.17
@since 08/11/2017
/*/
//-------------------------------------------------------------------------------------------------
Static Function Menudef()
	Local aRotina := {}

	aAdd(aRotina, {STR0001, 'VIEWDEF.TMSA153B', 0, 3, 0, NIL}) //Incluir
	aAdd(aRotina, {STR0002, 'VIEWDEF.TMSA153B', 0, 4, 0, NIL}) //Alterar
	aAdd(aRotina, {STR0003, 'VIEWDEF.TMSA153B', 0, 2, 0, NIL}) //Visualizar
	aAdd(aRotina, {STR0004, 'VIEWDEF.TMSA153B', 0, 5, 0, NIL}) //Excluir
	aAdd(aRotina, {STR0033,'TMA154Par(3, , , , DL9->DL9_COD, , , 4)', 0, 4, 0, NIL}) //Tracking
Return aRotina

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Modelo de dados 
@type function
@author Ruan Ricardo Salvador
@version 12.1.17
@since 06/04/2018
/*/
//-------------------------------------------------------------------------------------------------
Static Function ModelDef()
	Local oModel    := Nil
	Local oStruDL9  := FWFormStruct(1, 'DL9')
	Local oStruDLA1 := FWFormStruct(1, 'DLA')
	Local oStruDLA2 := FWFormStruct(1, 'DLA')
	Local oStruDL8  := MdoStruDL8()
	//Local oEvent  := TMSA153BEV():New()
	
	Local bPosOri   := { | oDlOri | T153REGVLD( oDlOri, '1' ) }
	Local bPosDes   := { | oDlOri | T153REGVLD( oDlOri, '2' ) } 
	Local bPreDMD   := { | oModel, nLine, cAction | T153BPreDM(oModel, nLine, cAction) }
	
	//Cria model principal - Cabecalho
	oModel := MPFormModel():New( 'TMSA153B',/*bPre*/,/*bPost*/,{|oModel| TMSA153GRV(oModel)}, /*bCancel*/ )
	//oModel:InstallEvent("TMSA153BEV", /*cOwner*/, oEvent)
	oModel:SetVldActivate ( { |oModel| TMSA153BVL(oModel) } )
	
	//Seta inicializador padrão para cada grid
	oStruDLA1:SetProperty('DLA_TIPREG',MODEL_FIELD_INIT,FwBuildFeature(STRUCT_FEATURE_INIPAD,'1'))
	oStruDLA1:SetProperty('DLA_PREVIS',MODEL_FIELD_INIT,FwBuildFeature(STRUCT_FEATURE_INIPAD,'2'))
	
	oStruDLA2:SetProperty('DLA_TIPREG',MODEL_FIELD_INIT,FwBuildFeature(STRUCT_FEATURE_INIPAD,'2'))
	oStruDLA2:SetProperty('DLA_PREVIS',MODEL_FIELD_INIT,FwBuildFeature(STRUCT_FEATURE_INIPAD,'2'))
	
	oModel:SetDescription(STR0005)
	
	//Field principal
	oModel:addFields('MASTER_DL9',nil,oStruDL9)
	
	//Adiciona os grids
	oModel:AddGrid('GRID_DEMAN','MASTER_DL9' ,oStruDL8 , bPreDMD  ,/*bLinePost*/,/*bPreVal*/ , {|oModel|T153PosDem(oModel)}, /*bload*/)
	oModel:AddGrid('GRID_ORI'  ,'GRID_DEMAN' ,oStruDLA1, /*bPre*/ ,bPosOri      ,/*bPreVal*/ , /*bPosVal*/, /*bload*/)
	oModel:AddGrid('GRID_DES'  ,'GRID_DEMAN' ,oStruDLA2, /*bPre*/ ,bPosDes      ,/*bPreVal*/ , /*bPosVal*/, /*bload*/)
	
	//Grid nao obrigatorio 
	oModel:GetModel('GRID_DEMAN'):SetOptional(.T.)
	oModel:GetModel('GRID_ORI'):SetOptional(.T.)
	oModel:GetModel('GRID_DES'):SetOptional(.T.)
	
	//Relacao pai-filho-neto
	oModel:SetRelation( 'GRID_DEMAN', { { 'DL8_FILIAL', 'xFilial( "DL8" ) ' } , { 'DL8_PLNDMD', 'DL9_COD' }} , DL8->( IndexKey( 1 )))
	oModel:SetRelation( 'GRID_ORI'  , { { 'DLA_FILIAL', 'xFilial( "DLA" )' }  , { 'DLA_CODDMD', 'DL8_COD' },{'DLA_SEQDMD', 'DL8_SEQ'},{ 'DLA_TIPREG', '"1"' }, { 'DLA_CRTDMD', '""' }}, DLA->( IndexKey( 3 )))
	oModel:SetRelation( 'GRID_DES'  , { { 'DLA_FILIAL', 'xFilial( "DLA" )' }  , { 'DLA_CODDMD', 'DL8_COD' },{'DLA_SEQDMD', 'DL8_SEQ'},{ 'DLA_TIPREG', '"2"' }, { 'DLA_CRTDMD', '""' }}, DLA->( IndexKey( 3 )))
	
	oModel:SetOnlyQuery('GRID_DEMAN',.T.)
	oModel:SetOnlyQuery('GRID_ORI',.T.)
	oModel:SetOnlyQuery('GRID_DES',.T.)
	
	//Controle de nao repeticao de linha
	oModel:GetModel( 'GRID_DEMAN' ):SetUniqueLine( {'DL8_COD', 'DL8_SEQ' } )
	oModel:GetModel( 'GRID_ORI' ):SetUniqueLine( { 'DLA_CODDMD','DLA_SEQDMD','DLA_TIPREG', 'DLA_SEQREG' } )
	oModel:GetModel( 'GRID_DES' ):SetUniqueLine( { 'DLA_CODDMD','DLA_SEQDMD','DLA_TIPREG', 'DLA_SEQREG' } )
	
	oModel:SetPrimaryKey({}) 

Return oModel

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Estrutura de dados 
@type function
@author Ruan Ricardo Salvador
@version 12.1.17
@since 06/04/2018
/*/
//-------------------------------------------------------------------------------------------------
Static Function ViewDef()
	Local oModel   := FWLoadModel('TMSA153B')
	Local oStruDL9 := FWFormStruct(2,'DL9')
	Local oStruDLA1 := FWFormStruct(2,'DLA')
	Local oStruDLA2 := FWFormStruct(2,'DLA')
	Local oStruDL8  := VwStruDL8()

	// Cria o objeto de View
	oView := FWFormView():New()

	// Define qual o Modelo de dados sera utilizado
	oView:SetModel( oModel )
	
	//Botao cancelar
	oView:SetViewAction( 'BUTTONCANCEL', {|| TMSA153CAN() } )
	
	//Remove os campos para nao serem apresentado ao inclui/editar/visualizar
	oStruDL9:RemoveField('DL9_MARK')
	oStruDL9:RemoveField('DL9_STATUS')
	oStruDL9:RemoveField('DL9_FILGER')
	oStruDL9:RemoveField('DL9_CODUSR')
	
	oStruDLA1:RemoveField('DLA_CRTDMD')
	oStruDLA1:RemoveField('DLA_TIPREG')
	oStruDLA1:RemoveField('DLA_CODDMD')
	oStruDLA1:RemoveField('DLA_SEQDMD')
	
	oStruDLA1:SetProperty( 'DLA_SEQREG', MVC_VIEW_CANCHANGE, .F. )
	oStruDLA1:SetProperty( 'DLA_PREVIS', MVC_VIEW_CANCHANGE, .F. )
	oStruDLA1:SetProperty( 'DLA_QUANT',  MVC_VIEW_CANCHANGE, .F. )
	
	oStruDLA2:RemoveField('DLA_CRTDMD')
	oStruDLA2:RemoveField('DLA_TIPREG')
	oStruDLA2:RemoveField('DLA_CODDMD')
	oStruDLA2:RemoveField('DLA_SEQDMD')

	oStruDLA2:SetProperty( 'DLA_SEQREG', MVC_VIEW_CANCHANGE, .F. )
	oStruDLA2:SetProperty( 'DLA_PREVIS', MVC_VIEW_CANCHANGE, .F. )
	oStruDLA2:SetProperty( 'DLA_QUANT', MVC_VIEW_CANCHANGE, .F. )
			
	oView:AddField( 'VIEW_DL9', oStruDL9, 'MASTER_DL9' )
	
	oView:CreateHorizontalBox('BOX_UP',44)
	oView:CreateHorizontalBox('BOX_MD',28)
	oView:CreateHorizontalBox('BOX_DW',28)
	
	oView:CreateVerticalBox('BOX_DW_ESQ',50,'BOX_DW')
	oView:CreateVerticalBox('BOX_DW_DIR',50,'BOX_DW')
	
	oView:CreateHorizontalBox('BOX_ORI'  , 100,'BOX_DW_ESQ')
	oView:CreateHorizontalBox('BOX_DES'  , 100,'BOX_DW_DIR')
	
	//Cria grid de demandas
	oView:AddGrid('GRID_DEMAN', oStruDL8, 'GRID_DEMAN')
	oView:EnableTitleView('GRID_DEMAN', STR0006)

	//Cria grid de Origens
	oView:AddGrid('GRID_ORI', oStruDLA1, 'GRID_ORI')
	oView:EnableTitleView('GRID_ORI', STR0007)
	
	//Cria grid de Destinos
	oView:AddGrid('GRID_DES', oStruDLA2, 'GRID_DES')
	oView:EnableTitleView('GRID_DES', STR0008)
	
	oView:AddIncrementField( 'GRID_ORI', 'DLA_SEQREG' )
	oView:AddIncrementField( 'GRID_DES', 'DLA_SEQREG' )
	
	oView:SetOwnerView( 'VIEW_DL9', 'BOX_UP')
	oView:SetOwnerView( 'GRID_DEMAN', 'BOX_MD')
	oView:SetOwnerView( 'GRID_ORI', 'BOX_ORI')
	oView:SetOwnerView( 'GRID_DES', 'BOX_DES')
	
Return oView

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} MdoStruDL8
Cria a estrutura da tabela DL8 para o model
@type function
@author Ruan Ricardo Salvador.
@version 12.1.17
@since 09/04/2017
/*/
//-------------------------------------------------------------------------------------------------
Static Function MdoStruDL8() 
	Local oStruDL8 := FWFormStruct(1, 'DL8')

	oStruDL8:RemoveField('DL8_COD')
	
	oStruDL8:AddField(STR0009														,;	// 	[01]  C   Titulo do campo  
					 STR0009															,;	// 	[02]  C   ToolTip do campo
					 "DL8_COD"		     												,;	// 	[03]  C   Id do Field
					 "C"																,;	// 	[04]  C   Tipo do campo
					 TAMSX3("DL8_COD")[1]											,;	// 	[05]  N   Tamanho do campo
					 0																	,;	// 	[06]  N   Decimal do campo
					 NIL																,;	// 	[07]  B   Code-block de validação do campo
					 NIL																,;	// 	[08]  B   Code-block de validação When do campo
					 NIL																,;	//	[09]  A   Lista de valores permitido do campo
					 .F.																,;	//	[10]  L   Indica se o campo tem preenchimento obrigatório
					 NIL																,;	//	[11]  B   Code-block de inicializacao do campo
					 NIL																,;	//	[12]  L   Indica se trata-se de um campo chave
					 NIL																,;	//	[13]  L   Indica se o campo pode receber valor em uma operação de update.
					 .F.																)	// 	[14]  L   Indica se o campo é virtual

	oStruDL8:RemoveField('DL8_SEQ')
	
	oStruDL8:AddField('Sequencia'													,;	// 	[01]  C   Titulo do campo  
					 'Sequencia'														,;	// 	[02]  C   ToolTip do campo
					 "DL8_SEQ"		     												,;	// 	[03]  C   Id do Field
					 "C"																,;	// 	[04]  C   Tipo do campo
					 TAMSX3("DL8_SEQ")[1]											,;	// 	[05]  N   Tamanho do campo
					 0																	,;	// 	[06]  N   Decimal do campo
					 NIL																,;	// 	[07]  B   Code-block de validação do campo
					 NIL																,;	// 	[08]  B   Code-block de validação When do campo
					 NIL																,;	//	[09]  A   Lista de valores permitido do campo
					 .F.																,;	//	[10]  L   Indica se o campo tem preenchimento obrigatório
					 NIL																,;	//	[11]  B   Code-block de inicializacao do campo
					 NIL																,;	//	[12]  L   Indica se trata-se de um campo chave
					 NIL																,;	//	[13]  L   Indica se o campo pode receber valor em uma operação de update.
					 .F.																)	// 	[14]  L   Indica se o campo é virtual
			 
	oStruDL8:AddTrigger("DL8_COD", "DL8_COD", {||.T.}, {|oModel|LoadGrid(oModel)})
	oStruDL8:AddTrigger("DL8_SEQ", "DL8_SEQ", {||.T.}, {|oModel|LoadGrid(oModel)})
		
	oStruDL8:SetProperty('DL8_SEQ', MODEL_FIELD_WHEN,{||.T.})
	oStruDL8:SetProperty('DL8_CRTDMD', MODEL_FIELD_WHEN,{||.F.})
	
	oStruDL8:SetProperty('*', MODEL_FIELD_OBRIGAT,.F.)
	
	oStruDL8:SetProperty('DL8_COD',MODEL_FIELD_INIT,FwBuildFeature(STRUCT_FEATURE_INIPAD,''))
	oStruDL8:SetProperty('DL8_SEQ',MODEL_FIELD_INIT,FwBuildFeature(STRUCT_FEATURE_INIPAD,''))
	
	oStruDL8:SetProperty('DL8_NOMDEV',MODEL_FIELD_INIT,FwBuildFeature(STRUCT_FEATURE_INIPAD,'If(!Inclui ,Posicione("SA1",1,xFilial("SA1")+DL8->DL8_CLIDEV+DL8->DL8_LOJDEV,"A1_NOME"),"")'))

Return oStruDL8

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} VwStruDL8
Cria a estrutura da tabela DL8 para a view
@type function
@author Ruan Ricardo Salvador.
@version 12.1.17
@since 09/04/2017
/*/
//-------------------------------------------------------------------------------------------------
Static Function VwStruDL8()
	Local oStruDL8 := FWFormStruct(2, 'DL8')
	
	oStruDL8:RemoveField('DL8_COD')
	
	oStruDL8:AddField("DL8_COD"		     											,;	// [01]  C   Nome do Campo
					"01"																,;	// [02]  C   Ordem
					STR0009															,;	// [03]  C   Titulo do campo//"Descrição"
					STR0010															,;	// [04]  C   Descricao do campo//"Descrição"
					NIL																	,;	// [05]  A   Array com Help
					"C"																	,;	// [06]  C   Tipo do campo
					"@!"																,;	// [07]  C   Picture
					NIL																	,;	// [08]  B   Bloco de Picture Var
					"DL81"																,;	// [09]  C   Consulta F3
					.T.																	,;	// [10]  L   Indica se o campo é alteravel
					NIL																	,;	// [11]  C   Pasta do campo
					NIL																	,;	// [12]  C   Agrupamento do campo
					NIL																	,;	// [13]  A   Lista de valores permitido do campo (Combo)
					NIL																	,;	// [14]  N   Tamanho maximo da maior opção do combo
					NIL																	,;	// [15]  C   Inicializador de Browse
					.F.																	,;	// [16]  L   Indica se o campo é virtual
					NIL																	,;	// [17]  C   Picture Variavel
					NIL																	)	// [18]  L   Indica pulo de linha após o campo
					
	oStruDL8:RemoveField('DL8_SEQ')
	
	oStruDL8:AddField("DL8_SEQ"		     											,;	// [01]  C   Nome do Campo
					"02"																,;	// [02]  C   Ordem
					'Sequencia'															,;	// [03]  C   Titulo do campo//"Descrição"
					'Sequencia'															,;	// [04]  C   Descricao do campo//"Descrição"
					NIL																	,;	// [05]  A   Array com Help
					"C"																	,;	// [06]  C   Tipo do campo
					"@!"																,;	// [07]  C   Picture
					NIL																	,;	// [08]  B   Bloco de Picture Var
					Nil 																,;	// [09]  C   Consulta F3
					.T.																	,;	// [10]  L   Indica se o campo é alteravel
					NIL																	,;	// [11]  C   Pasta do campo
					NIL																	,;	// [12]  C   Agrupamento do campo
					NIL																	,;	// [13]  A   Lista de valores permitido do campo (Combo)
					NIL																	,;	// [14]  N   Tamanho maximo da maior opção do combo
					NIL																	,;	// [15]  C   Inicializador de Browse
					.F.																	,;	// [16]  L   Indica se o campo é virtual
					NIL																	,;	// [17]  C   Picture Variavel
					NIL																	)	// [18]  L   Indica pulo de linha após o campo
	
	oStruDL8:RemoveField('DL8_FILGER')
	oStruDL8:RemoveField('DL8_QTCTDM')
	oStruDL8:RemoveField('DL8_SDCTDM')
	oStruDL8:RemoveField('DL8_PLNDMD')
	oStruDL8:RemoveField('DL8_CODOBS')
	oStruDL8:RemoveField('DL8_FILEXE')
	oStruDL8:RemoveField('DL8_CODOBS')
	oStruDL8:RemoveField('DL8_MARK')
	
	oStruDL8:SetProperty( 'DL8_DATPRV', MVC_VIEW_CANCHANGE, .F. )
	oStruDL8:SetProperty( 'DL8_HORPRV', MVC_VIEW_CANCHANGE, .F. )
	oStruDL8:SetProperty( 'DL8_UM', MVC_VIEW_CANCHANGE, .F. )
	oStruDL8:SetProperty( 'DL8_QTD', MVC_VIEW_CANCHANGE, .F. )
	oStruDL8:SetProperty( 'DL8_TIPAGE', MVC_VIEW_CANCHANGE, .F. )
	
Return oStruDL8

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TMSA153BVL
Impedir a Alteração de Planejamentos de Demandas com o STATUS diferentes de "Em Aberto" 
@type function
@author André Luiz Custódio
@version 12.1.17
@since 04/05/2018
/*/
//-------------------------------------------------------------------------------------------------

Function TMSA153BVL(oModel)
	Local lRet := .T.	
	If oModel:GetOperation() == MODEL_OPERATION_UPDATE .Or. oModel:GetOperation() == MODEL_OPERATION_DELETE 
		If ( DL9->DL9_STATUS <> "1") .And. (DL9->DL9_STATUS  <> "2")
			oModel:SetErrorMessage('TMSA153B',,,,,STR0031,'', nil, nil) //Não permitido alterar, excluir ou recusar Planejamentos de Demandas que já foram executados.
			lRet := .F.      
		Endif  
    Endif 
Return lRet

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TMSA153GRV
Bloco Commit do model 
@type function
@author Ruan Ricardo Salvador.
@version 12.1.17
@since 09/04/2017
/*/
//-------------------------------------------------------------------------------------------------
Static Function TMSA153GRV(oModel)
	Local cCodUser := RetCodUsr() //Retorna o Codigo do Usuario
	Local oModelDL9 := oModel:GetModel('MASTER_DL9')
	Local oModelDMD := oModel:GetModel('GRID_DEMAN')
	Local oModelORI := oModel:GetModel('GRID_ORI')
	Local oModelDES := oModel:GetModel('GRID_DES')
	Local lRet := .T.
	Local nX
	
	BEGIN TRANSACTION	
		If oModel:GetOperation() == MODEL_OPERATION_INSERT 
			If __lSX8
				ConfirmSX8()
			EndIf
			
			//Atualiza a demanda com o codigo do planejamento
			If oModelDMD:IsModified()
				If oModelDMD:Length(.T.) >= 1
					For nX:= 1 to Len(oModelDMD:GetLinesChanged())
						If !oModelDMD:IsDeleted()
							lRet := T153ATUDMD(oModelDL9,oModelDMD,oModelDMD:GetLinesChanged()[nX],1)
							If !lRet
								Exit
							EndIf
						EndIf
					Next nX
					oModelDL9:SetValue('DL9_STATUS','2')
				Else
					oModelDL9:SetValue('DL9_STATUS','1')
				EndIf
			Else
				oModelDL9:SetValue('DL9_STATUS','1')
			EndIf
			
			//Grava filial e usuario de inclusao do planejamento
			oModelDL9:SetValue('DL9_FILGER',cFilAnt)
			oModelDL9:SetValue('DL9_CODUSR',cCodUser)
		EndIf 
	
		If oModel:GetOperation() == MODEL_OPERATION_UPDATE
			//Atualiza a demanda com o codigo do planejamento
			If oModelDMD:IsModified()
				If oModelDMD:Length(.T.) < 1
					oModelDL9:SetValue('DL9_STATUS','1')
				Else
					oModelDL9:SetValue('DL9_STATUS','2')
				EndIf
				For nX:= 1 to Len(oModelDMD:GetLinesChanged())
					lRet := T153ATUDMD(oModelDL9,oModelDMD,oModelDMD:GetLinesChanged()[nX],2)
					If !lRet
						Exit
					EndIf
				Next nX
			EndIf
		EndIf
	
		If oModel:GetOperation() == MODEL_OPERATION_INSERT .Or. oModel:GetOperation() == MODEL_OPERATION_UPDATE .And. lRet
			If Empty(oModelDL9:GetValue('DL9_CODVEI')) .And. Empty(oModelDL9:GetValue('DL9_CODRB1'))
				oModel:SetErrorMessage('TMSA153B',,,,,STR0011,'', nil, nil) //Deve ser informado obrigatoriamente veiculo ou primeiro reboque
				lRet := .F.
			EndIf
			//Atualiza as regios de origem e destino da demanda   
			For nX := 1 to oModelDMD:GetQTDLine()
				oModelDMD:SetLine(nX) 
				If (!Empty(oModelORI:GetLinesChanged()) .Or. !Empty(oModelDES:GetLinesChanged())) .And. (!oModelDMD:IsDeleted())
					lRet := T153ATUREG(oModel,oModelDMD)
					If !lRet
						Exit
					EndIf
				EndIf
			Next nX
		EndIf
	
		If oModel:GetOperation() == MODEL_OPERATION_DELETE
			//Remove o codigo do planejamento das demandas
			For nX:= 1 to oModelDMD:GetQTDLine()
				lRet := T153ATUDMD(oModelDL9,oModelDMD,nX,3)
				If !lRet
					Exit
				EndIf
			Next nX
			If lRet
				TmIncTrk('3', oModelDL9:GetValue('DL9_FILIAL'), oModelDL9:GetValue('DL9_COD'),/*cSeqDoc*/,/*cDocPai*/,'X',/*cCodMotOpe*/,/*cObs*/)
			EndIf
		EndIf
		
		If lRet		
			If FwFormCommit(oModel)
				If oModel:GetOperation() == MODEL_OPERATION_INSERT
					TmIncTrk('3', DL9->DL9_FILIAL, DL9->DL9_COD,/*cSeqDoc*/,/*cDocPai*/,'I',/*cCodMotOpe*/,/*cObs*/)
				EndIf
			Else
				DisarmTransaction()
				Break
			EndIf
		Else
			DisarmTransaction()
			Break
		EndIf
		
		Pergunte('TMSA153', .F.)
		oBrwDeman:SetFilterDefault(TMA153Filt("DL8"))
		oBrwPlan:SetFilterDefault(TMA153Filt("DL9"))
		
		oBrwDeman:refresh(.T.)
		oBrwPlan:refresh()
	END TRANSACTION
	
Return lRet

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TMSA153CAN
Botao cancelar  
@type function
@author Ruan Ricardo Salvador.
@version 12.1.17
@since 09/04/2018
/*/
//-------------------------------------------------------------------------------------------------
Static Function TMSA153CAN()
	
	Pergunte('TMSA153', .F.)
	oBrwDeman:SetFilterDefault(TMA153Filt("DL8"))
	oBrwPlan:SetFilterDefault(TMA153Filt("DL9"))
	If __lSX8
		RollBackSX8()
	EndIf	
Return

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} T153ATUDMD
Atualiza a demanda
@type function
@author Ruan Ricardo Salvador.
@version 12.1.17
@since 09/04/2018
/*/
//-------------------------------------------------------------------------------------------------
Static Function T153ATUDMD(oModelDL9,oModelDMD,nX,nOpc)
	Local oModelDL8
	Local lRet := .T.

	aAreaDL8:= DL8->(GetArea())
  	DL8->(DbClearFilter())
	DL8->(DbCloseArea())   
	DL8->(DbSetOrder(1))
	
	oModelDMD:SetLine(nX)    

	If DL8->( dbSeek(xFilial('DL8')+oModelDMD:GetValue('DL8_COD')+oModelDMD:GetValue('DL8_SEQ')))
		oModelDL8 := FWLoadModel('TMSA153A')
		oModelDL8:GetModel('MASTER_DL8'):GetStruct():SetProperty("DL8_PLNDMD", MODEL_FIELD_WHEN,{||.T.})
		oModelDL8:SetOperation(MODEL_OPERATION_UPDATE)
		oModelDL8:Activate()

		If nOpc == 1 .Or. nOpc == 2 //Inclusao ou alteracao
			If oModelDMD:IsDeleted() .And. nOpc == 2
				oModelDL8:SetValue('MASTER_DL8','DL8_PLNDMD','')
				oModelDL8:SetValue('MASTER_DL8','DL8_MARK','')
				oModelDL8:SetValue('MASTER_DL8','DL8_STATUS','1')
			ElseIf !oModelDMD:IsDeleted()
				oModelDL8:SetValue('MASTER_DL8','DL8_PLNDMD',oModelDL9:GetValue('DL9_COD'))
				oModelDL8:SetValue('MASTER_DL8','DL8_MARK','')
				oModelDL8:SetValue('MASTER_DL8','DL8_STATUS','2')
			EndIf				
		ElseIf nOpc == 3 //Exclusao
			oModelDL8:SetValue('MASTER_DL8','DL8_PLNDMD','')
			oModelDL8:SetValue('MASTER_DL8','DL8_MARK','')
			oModelDL8:SetValue('MASTER_DL8','DL8_STATUS','1')
		EndIf
		
		If oModelDL8:VldData()
			If oModelDL8:CommitData()
				//Atualiza o saldo do contrato e tracking da demanda
				If nOpc == 1 .Or. (nOpc == 2 .And. oModelDMD:IsInserted())
					If !Empty(oModelDMD:GetValue('DL8_CRTDMD'))
						TMUpQtCDmd(xFilial('DL8'), oModelDMD:GetValue('DL8_CRTDMD'), oModelDMD:GetValue('DL8_QTD'), 3)
					EndIf
					TmIncTrk('2', oModelDMD:GetValue('DL8_FILIAL'), oModelDMD:GetValue('DL8_COD'),oModelDMD:GetValue('DL8_SEQ'),oModelDL9:GetValue('DL9_COD'),'P',/*cCodMotOpe*/,/*cObs*/)
				ElseIf nOpc == 3 .Or. (nOpc == 2 .And. oModelDMD:IsDeleted())
					If !Empty(oModelDMD:GetValue('DL8_CRTDMD'))
						TMUpQtCDmd(xFilial('DL8'), oModelDMD:GetValue('DL8_CRTDMD'), oModelDMD:GetValue('DL8_QTD'), 4)
					EndIf
					TmIncTrk('2', oModelDMD:GetValue('DL8_FILIAL'), oModelDMD:GetValue('DL8_COD'),oModelDMD:GetValue('DL8_SEQ'),oModelDL9:GetValue('DL9_COD'),'D',/*cCodMotOpe*/,/*cObs*/)
				EndIf
			Else
				lRet := .F.
			EndIf
		Else				
			VarInfo('',oModelDL8:GetErrorMessage())
			lRet := .F.
		EndIf
		
		oModelDL8:DeActivate()			
	EndIf
		
	RestArea( aAreaDL8 )
Return lRet

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} T153ATUREG
Atualiza as regios das demandas
@type function
@author Ruan Ricardo Salvador.
@version 12.1.17
@since 04/05/2018
/*/
//-------------------------------------------------------------------------------------------------
Static Function T153ATUREG(oModel, oModelDMD)
	Local aAreaDLA := DLA->(GetArea())
	Local aAreaDL8:= DL8->(GetArea())
	Local nGrid	
	Local lRet := .T.
	Local nX
	
	DL8->(DbClearFilter())
	DL8->(DbCloseArea())   
	DL8->(DbSetOrder(1))    

	If DL8->( dbSeek(xFilial('DL8')+oModelDMD:GetValue('DL8_COD')+oModelDMD:GetValue('DL8_SEQ')))
		oModelDL8 := FWLoadModel('TMSA153A')
		oModelDL8:GetModel('MASTER_DL8'):GetStruct():SetProperty("DL8_PLNDMD", MODEL_FIELD_WHEN,{||.T.})
		oModelDL8:SetOperation(MODEL_OPERATION_UPDATE)
		oModelDL8:Activate()
	
		For nGrid := 1 to 2		
			If nGrid == 1
				oModelGrid := oModel:GetModel('GRID_ORI')
				cGrid := 'GRID_ORI'
			Else
				oModelGrid := oModel:GetModel('GRID_DES')
				cGrid := 'GRID_DES'
			EndIf
			
			For nX := 1 to Len(oModelGrid:GetLinesChanged())
				oModelGrid:SetLine(oModelGrid:GetLinesChanged()[nX])
					
				DLA->(DbSetOrder(3))
				If DLA->( dbSeek(xFilial('DL8')+oModelDMD:GetValue('DL8_COD')+oModelDMD:GetValue('DL8_SEQ')+cValToChar(nGrid)+oModelGrid:GetValue('DLA_SEQREG')))
						
					oModelDL8:GetModel(cGrid):SeekLine({{'DLA_SEQREG', oModelGrid:GetValue('DLA_SEQREG')}})
					
					If oModelGrid:IsDeleted()
						oModelDL8:GetModel(cGrid):DeleteLine()
					Else							
						oModelDL8:SetValue(cGrid,'DLA_CODREG',oModelGrid:GetValue('DLA_CODREG'))
						oModelDL8:SetValue(cGrid,'DLA_DTPREV',oModelGrid:GetValue('DLA_DTPREV'))
						oModelDL8:SetValue(cGrid,'DLA_HRPREV',oModelGrid:GetValue('DLA_HRPREV'))
					EndIf
				Else
					oModelDL8:GetModel(cGrid):AddLine()
					
					oModelDL8:SetValue(cGrid,'DLA_CODDMD',oModelDMD:GetValue('DL8_COD'))
					oModelDL8:SetValue(cGrid,'DLA_SEQDMD',oModelDMD:GetValue('DL8_SEQ'))
					oModelDL8:SetValue(cGrid,'DLA_TIPREG',oModelGrid:GetValue('DLA_TIPREG'))
					oModelDL8:SetValue(cGrid,'DLA_SEQREG',oModelGrid:GetValue('DLA_SEQREG'))
					oModelDL8:SetValue(cGrid,'DLA_CODREG',oModelGrid:GetValue('DLA_CODREG'))
					oModelDL8:SetValue(cGrid,'DLA_DTPREV',oModelGrid:GetValue('DLA_DTPREV'))
					oModelDL8:SetValue(cGrid,'DLA_HRPREV',oModelGrid:GetValue('DLA_HRPREV'))
					oModelDL8:SetValue(cGrid,'DLA_QUANT' ,oModelGrid:GetValue('DLA_QUANT'))
					oModelDL8:SetValue(cGrid,'DLA_PREVIS',oModelGrid:GetValue('DLA_PREVIS'))
				EndIf
			Next Nx
		Next nGrid
		
		If oModelDL8:VldData()  
			Iif(!oModelDL8:CommitData(), lRet := .F.,)			
		Else				
			VarInfo('',oModelDL8:GetErrorMessage())
			lRet := .F.
		EndIf	
		oModelDL8:DeActivate()	
	EndIf
		
	RestArea( aAreaDL8 )
	RestArea( aAreaDLA )
Return lRet

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TMS153REB
Gatilha os reboques do veiculo de sua ultima viagem
@type function
@author Gustavo Baptista.
@version 12.1.17
@since 13/04/2018
/*/
//-------------------------------------------------------------------------------------------------
Function TMS153REB(cCodVei,cTipo) 
	Local cReboq:= ''
	Local cTemp:= GetNextAlias()
	Local cQuery  := ""
	Local lRet:= .T.
       
	If !Empty(cCodVei) .AND. cTipo == '1' //cavalo
       
    	DA3->(DbSetOrder(1))
       If DA3->(DbSeek(xFilial("DA3")+cCodVei))
             
       	DUT->(DbSetOrder(1))
           If DUT->(DbSeek(xFilial("DUT")+DA3->DA3_TIPVEI))
           	  If DUT->DUT_CATVEI == '3'           	
				  Help("",1,"TMSA153B2") //Informe um veiculo tracionador				  
                  lRet:= .F.
              Else
                If VeiPlanAnt(cCodVei)                   
                   MsgInfo(STR0030)
                Endif
              EndIf
			EndIf
		Else                
           lRet:= .F.
		EndIf
		
		if (Empty(M->DL9_CODRB1)) .And. (Empty(M->COD_MOT))
             
			If lRet
				cQuery  += " SELECT DTR.DTR_CODRB1, "
				cQuery  += "        DTR.DTR_CODRB2, "  
				cQuery  += "        DTR.DTR_CODRB3, "
				cQuery  += "        DA4.DA4_COD,    "
				cQuery  += "        DA4.DA4_NOME    "
				cQuery  += "   FROM "+RetSqlName('DTR')+ " DTR, "
				cQuery  += "        "+RetSqlName('DUP')+ " DUP, "
				cQuery  += "        "+RetSqlName('DA4')+ " DA4 "			           
				cQuery  += "   WHERE DTR.DTR_FILIAL = '" + xFilial('DTR') + "'"
				cQuery  += "     AND DTR.DTR_VIAGEM = (SELECT MAX(DTR_VIAGEM) VIAGEM "
				cQuery  += "                             FROM "+RetSqlName('DTR')+ " DTR1" 
				cQuery  += "                            WHERE DTR1.DTR_FILIAL = '" + xFilial('DTR') + "'"
				cQuery  += "                              AND DTR1.DTR_CODVEI = '"+ cCodVei +"'"
				cQuery  += "                              AND DTR1.D_E_L_E_T_ = '')"
				cQuery  += "     AND DUP.DUP_VIAGEM = DTR.DTR_VIAGEM "
				cQuery  += "     AND DA4.DA4_COD    = DUP.DUP_CODMOT "
				cQuery  += "     AND DTR.D_E_L_E_T_ = ''"
				cQuery  += "     AND DUP.D_E_L_E_T_ = ''"
				cQuery  += "     AND DA4.D_E_L_E_T_ = ''"

				dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ) , cTemp, .F., .T. )

				If !(cTemp)->( EOF() )
					M->DL9_CODRB1:= (cTemp)->DTR_CODRB1
					M->DL9_CODRB2:= (cTemp)->DTR_CODRB2
					M->DL9_CODRB3:= (cTemp)->DTR_CODRB3
					M->DL9_CODMOT:= (cTemp)->DA4_COD
					M->DL9_NOMMOT:= (cTemp)->DA4_NOME
	                           
					DA3->(DbSetOrder(1))
					If DA3->(DbSeek(xFilial("DA3")+(cTemp)->DTR_CODRB1))
						M->DL9_MODRB1:= DA3->DA3_DESC                                  
					EndIf
					If DA3->(DbSeek(xFilial("DA3")+(cTemp)->DTR_CODRB2))
						M->DL9_MODRB2:= DA3->DA3_DESC                                  
					EndIf
					If DA3->(DbSeek(xFilial("DA3")+(cTemp)->DTR_CODRB3))
						M->DL9_MODRB3:= DA3->DA3_DESC                                  
					EndIf
				Else 
					M->DL9_CODMOT:= ''
					M->DL9_NOMMOT:= ''				
				EndIf
				
				(cTemp)->(dbCloseArea())
				
			EndIf             
		EndIf
	ElseIf !Empty(cCodVei) .AND. cTipo == '2' //carreta	
       DA3->(DbSetOrder(1))
       If DA3->(DbSeek(xFilial("DA3")+cCodVei))	
       		DUT->(DbSetOrder(1))
       		If DUT->(DbSeek(xFilial("DUT")+DA3->DA3_TIPVEI))
       			If DUT->DUT_CATVEI <> '3'
       				Help("",1,"TMSA153B6")//Veículo informado deve ser da categoria "Reboque"
       				lRet:= .F.
       			EndIf
       		EndIf
		EndIf
	EndIf  
       
Return lRet

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} VeiPlanAnt
Verifica se existem Planejamentos de Demandas em aberto para o veículo informado
@type function
@author André Luiz Custódio
@version 12.1.17
@since 04/05/2018
/*/
//-------------------------------------------------------------------------------------------------
Function VeiPlanAnt(cCodVei)
	Local lRet := .F.
	Local cTemp:= GetNextAlias()
	Local cQuery  := ""
	
	cQuery  += " SELECT DISTINCT 1"
	cQuery  += "   FROM "+RetSqlName('DL9')+ " DL9 "			           
	cQuery  += "  WHERE DL9.DL9_COD   <> '"+M->DL9_COD+"'" 
    cQuery  += "    AND DL9.DL9_CODVEI = '"+cCodVei+"'"
    cQuery  += "    AND DL9.DL9_STATUS IN ('1','2')
    cQuery  += "    AND DL9.D_E_L_E_T_ = ''"

	dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ) , cTemp, .F., .T. )	
	
	If !(cTemp)->( EOF() )
		lRet := .T.
	EndIf
	
	(cTemp)->(dbCloseArea())
		
Return lRet 

//----------------------------------------------------------------------
/*/{Protheus.doc} LoadGrid()
Carrega as informações da demanda
@author Ruan Ricardo Salvador
@since 13/04/2018
@version 12.1.17
@return .T.
/*/
//----------------------------------------------------------------------
Static Function LoadGrid(oModel)
	Local oModelDL9 := oModel:GetModel('MASTER_DL9')
	Local oModelDMD := oModelDL9:GetModel('GRID_DEMAN')
	local lRet := .T.
	Local nGRid := 0
	Local nI := 1
	Local nX 
			
	If !Empty(oModelDMD:GetValue('DL8_COD'))
		aAreaDL8:= DL8->(GetArea())
	  	DL8->(DbClearFilter())
		DL8->(DbCloseArea())   
		DL8->(DbSetOrder(1))    
		If DL8->( dbSeek(xFilial('DL8')+oModelDMD:GetValue('DL8_COD')+oModelDMD:GetValue('DL8_SEQ')))
			If M->DL9_COD == DL8->DL8_PLNDMD .Or. Empty(DL8->DL8_PLNDMD) 
				For nI := 1 To DL8->(FCount()) 
					oModelDMD:LoadValue(DL8->(FieldName(nI)),DL8->(FieldGet(nI)))
				Next
				oModelDMD:LoadValue("DL8_NOMDEV",Posicione("SA1",1,xFilial("SA1")+DL8->DL8_CLIDEV+DL8->DL8_LOJDEV,"A1_NOME"))
			Else
				Help("",1,"TMSA153B3") //Demanda ja esta em planejamento
			EndIf
			
			//Carrega os grids de regioes
			For nGrid := 1 to 2
				
				aAreaDLA := DLA->(GetArea())
				DLA->(DbSetOrder(3))
				DLA->( dbSeek(xFilial('DL8')+oModelDMD:GetValue('DL8_COD')+oModelDMD:GetValue('DL8_SEQ')+cValToChar(nGrid)))
				
				If nGrid == 1
              	oModelGrid := oModelDL9:GetModel('GRID_ORI')
					ClearGrid(oModelDL9, 'GRID_ORI')
				ElseIf nGrid == 2
              	oModelGrid := oModelDL9:GetModel('GRID_DES')
              	ClearGrid(oModelDL9, 'GRID_DES')
				EndIf
				
				nX := 1
			
				While DLA->(!EOF()) .And. DLA->DLA_CODDMD == oModelDMD:GetValue('DL8_COD') .And. DLA->DLA_SEQDMD == oModelDMD:GetValue('DL8_SEQ') .And. DLA->DLA_TIPREG == cValToChar(nGrid)  
					IiF(nX != 1, oModelGrid:AddLine(),)
					For nX := 1 To DLA->(FCount()) 
						oModelGrid:LoadValue(DLA->(FieldName(nX)),DLA->(FieldGet(nX)))
					Next
					oModelGrid:LoadValue("DLA_NOMREG",Posicione("DUY",1,xFilial("DUY")+DLA->DLA_CODREG,"DUY_DESCRI"))
					DLA->(DbSkip())
				EndDo
				
				oModelGrid:SetLine(1)
				oModelGrid:ALINESCHANGED := {}
				RestArea( aAreaDLA )
			Next nGrid
		Else
			If !Empty(oModelDMD:GetValue('DL8_COD')) .And. !Empty(oModelDMD:GetValue('DL8_SEQ'))
				For nI := 1 To DL8->(FCount()) 
					oModelDMD:ClearField(DL8->(FieldName(nI)),,.T.)
				Next
				ClearGrid(oModelDL9, 'GRID_ORI')
				ClearGrid(oModelDL9, 'GRID_DES')
				Help("",1,"TMSA153B4") //Demanda nao encontrada/cadastrada
				lRet := .F.
			EndIf
		EndIf 
		RestArea( aAreaDL8 )
	EndIf
	
Return lRet

//----------------------------------------------------------------------
/*/{Protheus.doc} T153PosDem()
Valida se veiculo ou primeiro reboque foi informado
@author Ruan Ricardo Salvador
@since 13/04/2018
@version 12.1.17
@return .T.
/*/
//----------------------------------------------------------------------
Static Function T153PosDem(oModel)    
	Local lRet := .T.
	Local nX
	Local aDmd:= {}  
	Local aVeic:= {M->DL9_CODVEI,M->DL9_CODRB1,M->DL9_CODRB2,M->DL9_CODRB3}
	Local nUm

	If oModel:GetOperation() == MODEL_OPERATION_INSERT .Or. oModel:GetOperation() == MODEL_OPERATION_UPDATE
			
		If Empty(M->DL9_CODVEI) .And. Empty(M->DL9_CODRB1)
			Help("",1,"TMSA153B1") ////Deve ser informado obrigatoriamente veículo ou primeiro reboque
			lRet := .F.
		EndIf
		If lRet
			// valida a unidade de medida e também o peso das demandas X o peso da composição de veículos
			For nX := 1 to oModel:GetQTDLine() 
			  	IF !oModel:IsDeleted(nX )
			  		if Empty(nUm)
			  			nUm:= oModel:GetValue( 'DL8_UM',nX )
			  		endif
			  		if oModel:GetValue( 'DL8_UM',nX ) <> nUM
			  			lRet := .F.
			  			exit
			  		endIf
			  		aAdd(aDmd,oModel:GetValue("DL8_QTD",nX))
			  	EndIf 
			Next nX

			If !lRet
				Help("",1,"TMSA153B7")//Não permitido vincular ao mesmo Planejamendo de Demandas, Demandas com unidades diferentes entre si.
			EndIf

			if lRet
				lRet:= TmValPesCp(aDmd, aVeic)
			endif

		EndIf						
	EndIf

Return lRet

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} T153UMPLN
Verifica se existe Demandas com Unidade de Medida diferente das selecionadas para adição.
@type function
@author André Luiz Custódio
@version 12.1.17
@since 07/05/2018
/*/
//-------------------------------------------------------------------------------------------------

Static Function T153UMPLN(cUM, cPLNDMD)
	Local lRet := .F.
	Local cTemp:= GetNextAlias()
	Local cQuery  := ""
	
	cQuery  += " SELECT DISTINCT 1"
	cQuery  += "   FROM "+RetSqlName('DL8')+ " DL8 "			           
	cQuery  += "  WHERE DL8.DL8_PLNDMD   = '"+cPLNDMD+"'" 
    cQuery  += "    AND DL8.DL8_UM <> '"+cUM+"'"
    cQuery  += "    AND DL8.D_E_L_E_T_ = ''"

	dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ) , cTemp, .F., .T. )	
	
	If !(cTemp)->( EOF() )
		lRet := .T.
	EndIf
	
	(cTemp)->(dbCloseArea())	

Return lRet


//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TMS153ADD
Adiciona Demandas a um planejamento
@type function
@author Gustavo Henrique Baptista
@version 12.1.17
@since 24/04/2018
/*/
//-------------------------------------------------------------------------------------------------
Function TMS153ADD()

	Local lRet:= .T.
	Local cMarkDem   := oBrwDeman:mark()
	Local cMarkPln   := oBrwPlan:mark()
	Local lItmsDmd := GetMv("MV_ITMSDMD",.F.,1)  
	Local oModelDL8
	Local oModelDL9
	Local cCodPln
	Local cStatPln
	Local cQuery   	 :=  ""
	Local nCountPln:= 0
	Local nCountDmd:= 0	
	Local aAreaDL9 := DL9->(GetArea())
	Local aAreaDL8 := DL8->(GetArea())
	Local aDados:={}
	Local aDemandasF := {}
	Local cUM     
	Local nX:= 0
	Local cDMDEx := ""

	if MSGYESNO(STR0012,STR0013)//"Deseja adicionar demandas ao planejamento selecionado?" "Confirmação"
		//verifica se tem ao menos um item marcado na grid de planejamento	
		BEGIN TRANSACTION

			DL9->(DbSetOrder(2))
			if DL9->(dbSeek(xFilial("DL9")+cMarkPln))

				While DL9->(!EOF()) .AND. cMarkPln == DL9->DL9_MARK .AND. nCountPln < 2
					nCountPln++
					cCodPln:= DL9->DL9_COD
					cStatPln:= DL9->DL9_STATUS
					DL9->(DBSKIP())
				enddo

			endif

			if nCountPln > 1
				Help( ,, 'HELP',, STR0014, 1, 0 )//"Favor selecionar apenas um planejamento."
				lRet:= .F.
			elseif nCountPln == 0
				Help( ,, 'HELP',, STR0015, 1, 0 )//"Favor selecionar ao menos um planejamento."
				lRet:= .F.
			endif

			if lRet
				//verifica se tem ao menos um item marcado na grid de demandas	
				DL8->(DbSetOrder(2))
				if DL8->(dbSeek(xFilial("DL8")+cMarkDem))

					While DL8->(!EOF()) .AND. cMarkDem == DL8->DL8_MARK .AND. lRet

						if lItmsDmd
							if cStatPln >= '4'
								Help( ,, 'HELP',, STR0016, 1, 0 )//"Parâmetro MV_ITMSDMD ativo. Não será possível adicionar uma demanda ao planejamento."
								lRet:= .F.
							endif
						endif

						if !Empty(DL8->DL8_PLNDMD)
							Help( ,, 'HELP',, STR0017, 1, 0 )//"Não é permitido vincular uma demanda já planejada."
							lRet:= .F.
						endif

						if lRet
							
							aAdd(aDados,{DL8->(RECNO()),DL8->DL8_COD ,DL8->DL8_UM})

						endif
						nCountDmd++			
						DL8->(DBSKIP())
					enddo
					
					cUM := aDados[1][3]
									
					For nX:= 1 to Len(aDados)
						If aDados[nX][3] == cUM
							aAdd(aDemandasF,{aDados[nX][1],aDados[nX][2] }) 
						Else
						    If AT(aDados[nX][2],cDMDEx) == 0
							    If !Empty(cDMDEx)
							    	cDMDEx += ", "
							    EndIf
								cDMDEx += aDados[nX][2]
							EndIf
						EndIf					
					Next
					
					If Len(aDados) < 1
					  lRet := .F.
					EndIf
					 
					If !Empty(cDMDEx)
						MsgInfo(STR0032+' '+cDMDEx)
					EndIf
					
					cDMDEx := ""
					
					If T153UMPLN(cUM,cCodPln)	
					  For nX:= 1 to Len(aDemandasF)
					  	If AT(aDemandasF[nX][2],cDMDEx) == 0
					  		If !Empty(cDMDEx)
					  			cDMDEx += ", "
					  		EndIf
					  		cDMDEx += aDemandasF[nX][2]
						EndIf					  
					  Next				
					  aSize(aDemandasF,0)
					  lRet := .F.
					EndIf			
					
					If !Empty(cDMDEx)
						MsgInfo(STR0032+' '+cDMDEx)
					EndIf
					
					for nX:= 1 to Len(aDemandasF)
					
						DL8->(dbGoTo(aDemandasF[nX][1]))
					
						oModelDL8 := FWLoadModel('TMSA153A')
						oModelDL8:GetModel('MASTER_DL8'):GetStruct():SetProperty("DL8_PLNDMD", MODEL_FIELD_WHEN,{||.T.})
						oModelDL8:SetOperation(MODEL_OPERATION_UPDATE)
						oModelDL8:Activate()

						oModelDL8:SetValue("MASTER_DL8","DL8_PLNDMD",cCodPln)
						oModelDL8:SetValue("MASTER_DL8","DL8_MARK",'')
						oModelDL8:SetValue("MASTER_DL8",'DL8_STATUS','2')

						if oModelDL8:VldData()
							TmIncTrk('2', DL8->DL8_FILIAL, DL8->DL8_COD, DL8->DL8_SEQ, cCodPln,'P',/*cCodMotOpe*/,/*cObs*/)        
							IiF(!oModelDL8:CommitData(), lRet := .F.,)							
						else
							lRet:= .F.
						endif

						if !Empty(DL8->DL8_CRTDMD)
							TMUpQtCDmd(DL8->DL8_FILIAL, DL8->DL8_CRTDMD, DL8->DL8_QTD,3)
						endif
					
					next
					

					if lRet
						DL9->(DbSetOrder(2)) //reposiciona na DL9 para alterar o status
						if DL9->(dbSeek(xFilial("DL9")+cMarkPln))
							oModelDL9 := FWLoadModel('TMSA153B')
							oModelDL9:SetOperation(MODEL_OPERATION_UPDATE)
							oModelDL9:Activate()

							oModelDL9:SetValue("MASTER_DL9","DL9_STATUS",'2')
							oModelDL9:SetValue("MASTER_DL9","DL9_MARK",'')

							if oModelDL9:VldData()        
								Iif(!oModelDL9:CommitData(), lRet := .F.,)
							else
								lRet:= .F.
							endif
						endif
					endif

				else
					Help( ,, 'HELP',,STR0018, 1, 0 )//"Favor selecionar ao menos uma demanda."
					lRet:= .F.
				endif

			endif
			if !lRet	
				DisarmTransaction()
				Break
			else
				MsgInfo(STR0019)//"Demandas vinculadas com sucesso."
			endif
		END TRANSACTION
	endif

	RestArea(aAreaDL9)
	RestArea(aAreaDL8)
	
	FwFreeObj(aAreaDL8)
	FwFreeObj(aAreaDL9)
	FwFreeObj(aDados)
	FwFreeObj(aDemandasF)

	oBrwDeman:refresh(.T.)
	oBrwPlan:refresh(.T.)

Return lRet

//----------------------------------------------------------------------
/*/{Protheus.doc} T153BNovo()

@author Ruan Ricardo Salvador
@since 13/04/2018
@version 12.1.17
@return .T.
/*/
//----------------------------------------------------------------------
Function T153BNovo()
	Local oMarkDMD := oBrwDeman:mark()
	Local aDemandas := {}
	Local aDemandasF := {}
	Local oModelDL8 
	Local oModelDMD
	Local nX
	Local nI
	Local cUM
	Local cDMDEx := ""
	
	IncAuto := .T.

	aAreaDL8:= DL8->(GetArea())
	DL8->(DbSetOrder(2))
	If DL8->(dbSeek(xFilial('DL8')+oMarkDMD))
		While DL8->(!Eof()) .And. Empty(DL8->DL8_PLNDMD) .And. DL8->DL8_MARK == oMarkDMD
			aadd(aDemandas, {DL8->DL8_COD, DL8->DL8_SEQ, DL8->DL8_UM})
			DL8->(dbSkip())
		EndDo
		If !Empty(aDemandas)
			oModelDL9 := FWLoadModel('TMSA153B')
			oModelDL9:SetOperation(MODEL_OPERATION_INSERT)
			oModelDL9:GetModel('GRID_DEMAN'):GetStruct():SetProperty("DL8_CRTDMD", MODEL_FIELD_WHEN,{||.T.})
			oModelDL9:Activate()
			oModelDMD := oModelDL9:GetModel('GRID_DEMAN')
			
			cUM := aDemandas[1][3]
			
			For nX := 1 to Len(aDemandas)
			    If cUM == aDemandas[nX][3]			    				
				  aadd(aDemandasF, {aDemandas[nX][1],aDemandas[nX][2]})		
				Else
					If AT(aDemandas[nX][1],cDMDEx) == 0
						If !Empty(cDMDEx)
							cDMDEx += ", "
					    EndIf
					    cDMDEx += aDemandas[nX][1]
					EndIf
				EndIf	
			Next nX
			
			If !Empty(cDMDEx)
				MsgInfo(STR0032+' '+cDMDEx)
			EndIf
				
			For nX := 1 to Len(aDemandasF)
				DL8->(DbSetOrder(1))
				If DL8->(dbSeek(xFilial('DL8')+aDemandasF[nX][1]+aDemandasF[nX][2]))
					If Empty(DL8->DL8_PLNDMD) 
						For nI := 1 To DL8->(FCount())						
							oModelDMD:SetValue(DL8->(FieldName(nI)),DL8->(FieldGet(nI)))
						Next nI
						//Campos virtuais
						oModelDMD:LoadValue("DL8_NOMDEV",Posicione("SA1",1,xFilial("SA1")+DL8->DL8_CLIDEV+DL8->DL8_LOJDEV,"A1_NOME"))
					EndIf
				EndIf
				If nX < Len(aDemandasF)
					oModelDMD:AddLine()
				EndIf
			Next nX
			oModelDMD:SetLine(1)
			FWExecView(STR0001,'TMSA153B',MODEL_OPERATION_INSERT,, { || .T. },{ || .T.  },,,{ || .T. },,,oModelDL9)
		EndIf
	Else
		Help( ,, 'HELP',,STR0018, 1, 0 )//"Favor selecionar ao menos uma demanda."
	EndIf
 	RestArea( aAreaDL8 )

 	FwFreeObj(aAreaDL8)
	FwFreeObj(aDemandas)
	FwFreeObj(aDemandasF)
	
	IncAuto := .F.
Return 

//----------------------------------------------------------------------
/*/{Protheus.doc} T153RECPL()
Recusa planejamentos
@author Gustavo Henrique Baptista
@since 27/04/2018
@version 12.1.17
@return
/*/
//----------------------------------------------------------------------
Function T153RECPL()

	Local lRet:= .T.
	Local cMarkPln   := oBrwPlan:mark()
	Local oModelDL9
	Local oModelDL8
	Local cQuery
	Local cTemp:= getNextAlias()
	Local aJustif:= {}
	Local aAreaDL9 := DL9->(GetArea())
	Local aAreaDL8 := DL8->(GetArea())
	Local aDados:= {}
	Local nX:= 0
	
	
	DL9->(DbSetOrder(2))
	if DL9->(dbSeek(xFilial("DL9")+cMarkPln))
		While DL9->(!EOF()) .AND. cMarkPln == DL9->DL9_MARK .AND. lRet	
			If ( DL9->DL9_STATUS <> "1") .And. (DL9->DL9_STATUS  <> "2")
				MsgInfo(STR0031) //Não permitido alterar, excluir ou recusar Planejamentos de Demandas que já foram executados.						
				lRet := .F. 
				exit     
			EndIf
			DL9->(DBSKIP())
		EndDo 	
    endif

	if lRet .And. MSGYESNO(STR0020,STR0013) //"Deseja recusar os planejamento(s) selecionado(s)?" "Confirmação"

		BEGIN TRANSACTION

			DL9->(DbSetOrder(2))
			if DL9->(dbSeek(xFilial("DL9")+cMarkPln))

				aJustif:= TMSMotDmd() //chamar tela de justificativa

				if Len(aJustif) == 0
					lRet := .F.
				endif

				While DL9->(!EOF()) .AND. cMarkPln == DL9->DL9_MARK .AND. lRet	

					cQuery:= " SELECT DL8_COD, DL8_SEQ "
					cQuery+= " FROM "+RetSqlName('DL8')+ " DL8 "
					cQuery+= " WHERE DL8.DL8_FILIAL = '" + xFilial('DL8') + "'"
					cQuery+= " AND DL8.DL8_PLNDMD = '"+DL9->DL9_COD+"' "
					cQuery+= " AND DL8.D_E_L_E_T_ = '' "
				
					dbUseArea( .T., "TOPCONN", TcGenQry( ,, cQuery ) , cTemp, .F., .T. )				
	
					while (ctemp)->(!EOF())
						DL8->(DbClearFilter())
						DL8->(DbCloseArea())   
						DL8->(DbSetOrder(1))  
						if DL8->(dbSeek(xFilial("DL8")+(cTemp)->(DL8_COD+DL8_SEQ)))
		
							oModelDL8 := FWLoadModel('TMSA153A')
							oModelDL8:GetModel('MASTER_DL8'):GetStruct():SetProperty("DL8_PLNDMD", MODEL_FIELD_WHEN,{||.T.})
							oModelDL8:SetOperation(MODEL_OPERATION_UPDATE)
							oModelDL8:Activate()
		
							oModelDL8:SetValue("MASTER_DL8","DL8_PLNDMD",'')
		
							if oModelDL8:VldData()        
								oModelDL8:CommitData()
								TMUpQtCDmd(DL8->DL8_FILIAL, DL8->DL8_CRTDMD, DL8->DL8_QTD,4)
							else
								lRet:= .F.
							endif						
			
								
						endif
						(ctemp)->(dbSkip())
					enddo
					
					(cTemp)->(DBCLOSEAREA())									
	
					if lRet
						aAdd(aDados,DL9->(RECNO()))
					endif
	
					DL9->(DBSKIP())
				enddo
				
				for nX:= 1 to Len(aDados)
					DL9->(DbClearFilter())
					DL9->(DbCloseArea())   
					DL9->(DbSetOrder(1))
				
					DL9->(dbGoTo(aDados[nX]))

					if Len(aJustif) > 0
						TmIncTrk('3', DL9->DL9_FILIAL, DL9->DL9_COD,'', , 'U', aJustif[1], aJustif[2])
					endif
					
					oModelDL9 := FWLoadModel('TMSA153B')
					oModelDL9:SetOperation(MODEL_OPERATION_UPDATE)
					oModelDL9:Activate()
	
					oModelDL9:SetValue("MASTER_DL9","DL9_STATUS",'5')
					oModelDL9:SetValue("MASTER_DL9","DL9_MARK",'')
	
					if oModelDL9:VldData()        
						oModelDL9:CommitData()
					else
						lRet:= .F.
					endif				
	
				next

			else
				Help( ,, 'HELP',,STR0022, 1, 0 )//"Nenhum planejamento selecionado."
				lRet:= .F.
			endif	
		
			if !lRet	
				DisarmTransaction()
				Break
			else
				MsgInfo(STR0023) //"Planejamento(s) recusado(s) com sucesso."
			endif
		END TRANSACTION
		
	endif
	
	RestArea(aAreaDL9)
	RestArea(aAreaDL8)
	
	FwFreeObj(aJustif)
	FwFreeObj(aAreaDL8)
	FwFreeObj(aAreaDL9)
	FwFreeObj(aDados)

	oBrwDeman:refresh(.T.)
	oBrwPlan:refresh(.T.)

Return lRet

/*/{Protheus.doc} TMS153BLeg()
Legenda do planejamento de demanda.
@author Marlon Augusto Heiber
@since 03/05/2018
@version 12.1.17
@return
/*/
Static Function TMS153BLeg()
	Local   oLegend  :=  FWLegend():New()
	
	oLegend:Add("","BR_AMARELO", STR0024) //Aberto
	oLegend:Add("","BR_VERDE",   STR0025) //Aberto com Demanda 
	oLegend:Add("","BR_LARANJA", STR0026) //Execução
	oLegend:Add("","BR_AZUL",    STR0027) //Encerrado 
	oLegend:Add("","BR_CANCEL",  STR0028) //Recusado
	oLegend:Activate()
	oLegend:View()
	oLegend:DeActivate()
Return


//-------------------------------------------------------------------
/*/{Protheus.doc} TMSA153BEV
Classe interna implementando o FWModelEvent
Intern class inherited from FWModelEvent.
@author André Luiz Custódio
@since 07/05/2018
@version 12.1.17
/*/
//-------------------------------------------------------------------
/*Class TMSA153BEV FROM FWModelEvent
	Method New()
	Method VldActivate()
	Method ModelPosVld()
	Method GridLinePosVld()
	Method GridLinePreVld()
End Class

Method New() Class TMSA153BEV
Return

Method VldActivate(oModel, cModelId) Class TMSA153BEV
	Local lRet := .T.
	
	If cModelId == 'TMSA153B'
		
		lRet := TMSA153BVL(oModel)
		
    EndIf

Return lRet

Method ModelPosVld(oModel, cModelId) Class TMSA153BEV
	Local lRet := .T.
	
	If cModelId == 'TMSA153B'
		
		lRet := TMSA153GRV(oModel)
	
	EndIf
	 
Return lRet

Method GridLinePosVld(oSubModel, cModelID, nLine)Class TMSA153BEV
	Local lRet := .T.
	
	if cModelID == 'GRID_DEMAN'
	
		lRet := T153PosDem(oSubModel)
		
	EndIf
	
Return lRet*/

//----------------------------------------------------------------------
/*/{Protheus.doc} T153BPreDM()
Função para tratar as operacoes de pré-validacao do grid demandas
@author Ruan Ricardo Salvador
@since 04/05/2018
@version 12.1.17
@return
/*/
//----------------------------------------------------------------------
Function T153BPreDM(oModel, nLine, cAction)
	Local oModelDL9 := oModel:GetModel('MASTER_DL9')
	Local oModelORI := oModelDL9:GetModel('GRID_ORI')
	Local oModelDES := oModelDL9:GetModel('GRID_DES')
	Local oModelDMD := oModelDL9:GetModel('GRID_DEMAN')
	Local aChgLinORI := oModelOri:GetLinesChanged()
	Local aChgLinDES := oModelDES:GetLinesChanged()
	Local nI
	
	If cAction == 'DELETE'
		oModelOri:DelAllLine()
		oModelDES:DelAllLine()
	ElseIf cAction == 'UNDELETE'
		For nI := 1 to oModelORI:GetQTDLine()
			oModelORI:SetLine(nI)
			oModelORI:UnDeleteLine()	
		Next nI
		
		For nI := 1 to oModelDES:GetQTDLine()
			oModelDES:SetLine(nI)
			oModelDES:UnDeleteLine()	
		Next nI
	EndIf
		
	oModelORI:ALINESCHANGED := aChgLinORI
	oModelDES:ALINESCHANGED := aChgLinDES
	oModelORI:SetLine(1)
	oModelDES:SetLine(1)
	
Return 
