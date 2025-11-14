#INCLUDE 'PROTHEUS.ch'
#INCLUDE 'FWMVCDEF.ch'
#INCLUDE 'TMSA153D.ch'

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TMSA153D 
Estrutura da tela inclusão de demandas automáticas
@type function
@author Gustavo Henrique Baptista
@version 1.0
@since 03/05/2018
/*/
//-------------------------------------------------------------------------------------------------
Function TMSA153D()
Private oBrwDemAut  := nil

Return

/*/{Protheus.doc} TMCONDEM
//Função para chamar a tela de geração de demandas automáticas ( dentro do contrato), sem os botões do menu.
@author gustavo.baptista
@since 11/05/2018
@version 1.0
@return ${return}, ${return_description}

@type function
/*/
function TMCONDEM()
	Local aButtons   := {{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.T.,STR0002/*Fechar*/},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil},{.F.,Nil}} //botão fechar
	FWExecView(STR0001,"TMSA153D",4,,{|| .T.},,,aButtons) //Gerar Demandas
return .t.

/*/{Protheus.doc} ModelDef
//Modelo de dados
@author gustavo.baptista
@since 03/05/2018
@version 1.0
@return ${return}, ${return_description}

@type function
/*/
Static Function ModelDef()
	Local oStruDL7  := MdoStruDL7()
	Local oModel	:= MPFormModel():New('TMSA153D', /*bPre*/, /* bPost*/, /*bACommit*/, /*bCancel*/) 
	Local oStruDLA1 := FWFormStruct(1, 'DLA')
	Local oStruDLA2 := FWFormStruct(1, 'DLA')
	Local oStruDL8 :=  MdoStruDL8()

	//Seta inicializador padrão para cada grid
	oStruDLA1:SetProperty('DLA_TIPREG',MODEL_FIELD_INIT,FwBuildFeature(STRUCT_FEATURE_INIPAD,'1'))
	oStruDLA2:SetProperty('DLA_TIPREG',MODEL_FIELD_INIT,FwBuildFeature(STRUCT_FEATURE_INIPAD,'2'))
	
	//Descricao
	oModel:SetDescription(STR0003)//"Demandas automáticas"
	
	//Field master
	oModel:addFields('MASTER_DL7',nil,oStruDL7)
	
	//Adiciona os grids
	oModel:AddGrid('GRID_ORI' ,'MASTER_DL7',oStruDLA1,, ,/*bPreVal*/ , /*bPosVal*/ )
	oModel:AddGrid('GRID_DES' ,'MASTER_DL7',oStruDLA2,, ,/*bPreVal*/ , /*bPosVal*/ )
	oModel:AddGrid('GRID_DEM' ,'MASTER_DL7',oStruDL8,, ,/*bPreVal*/ , /*bPosVal*/ )
	
	//Grid nao obrigatorio 
	oModel:GetModel('GRID_ORI'):SetOptional(.T.)
	oModel:GetModel('GRID_DES'):SetOptional(.T.)
	
	oModel:GetModel('GRID_ORI'):SetDescription(STR0004)//"Regiões de Origem"
	oModel:GetModel('GRID_DES'):SetDescription(STR0005)//"Regiões de Destino"
	
	//Relacao pai-filho
	oModel:SetRelation( 'GRID_ORI', { { 'DLA_FILIAL', 'xFilial( "DLA" ) ' } , { 'DLA_CRTDMD', 'DL7_COD' },{ 'DLA_TIPREG', '1' }} , DLA->( IndexKey( 1 )))
	oModel:SetRelation( 'GRID_DES', { { 'DLA_FILIAL', 'xFilial( "DLA" ) ' } , { 'DLA_CRTDMD', 'DL7_COD' },{ 'DLA_TIPREG', '2' }} , DLA->( IndexKey( 1 )))
	
	//oModel:SetRelation( 'GRID_DEM', { { 'DL8_GHB', '' } } , DLA->( IndexKey( 1 )))
	
	oModel:SetOnlyQuery('GRID_ORI',.T.)
	oModel:SetOnlyQuery('GRID_DES',.T.)
	oModel:SetOnlyQuery('MASTER_DL7',.T.)
	
	
	oModel:SetPrimaryKey( {} ) 

Return oModel


/*/{Protheus.doc} ViewDef
//View
@author gustavo.baptista
@since 03/05/2018
@version 1.0
@return ${return}, ${return_description}

@type function
/*/
Static Function ViewDef()
	Local oModel   := FWLoadModel('TMSA153D')
	Local oStruDL7 := VwStruDL7(oModel)
	Local oStruDLA1 := FWFormStruct(2,'DLA')
	Local oStruDLA2 := FWFormStruct(2,'DLA')
	Local bBloco := "{|oView| .F.}"
	
	public oView
	
	// Cria o objeto de View
	oView := FWFormView():New()
	
	oView:SetCloseOnOk( { |oView| funtst( oView ) } )
	
	//Seta o model para a view
	oView:SetModel(oModel)
	oView:AddField( 'VIEW_DL7', oStruDL7, 'MASTER_DL7' )

	//Divide a tela principal em duas partes cima e baixo
	
	oView:CreateVerticalBox('BOX_MAIN', 100,,/*lPixel*/)
	
	
	oView:CreateHorizontalBox('BOX_CABEC', 37,'BOX_MAIN',/*lPixel*/)
	oView:CreateHorizontalBox('BOX_DETAIL' , 63,'BOX_MAIN',/*lPixel*/)
	
	oView:CreateVerticalBox('BOX_REGORI', 50,'BOX_DETAIL',/*lPixel*/)
	oView:CreateVerticalBox('BOX_REGDES', 50,'BOX_DETAIL',/*lPixel*/)

	oView:addGrid('GRID_ORI',oStruDLA1,'GRID_ORI')
	oView:addGrid('GRID_DES',oStruDLA2,'GRID_DES')

	//Adiciona botão de parametros no topo da rotina principal
	oView:AddUserButton(STR0006,STR0006,{|oView| msginfo("Abrirá detalhamento das demandas")},STR0006) //Detalhes Demandas
	
	oView:EnableTitleView('GRID_ORI', STR0010) //Região Origem 
	oView:EnableTitleView('GRID_DES', STR0011) //Região Destino

	//Vincula os browses aos box			
	oView:SetOwnerView( 'GRID_ORI', 'BOX_REGORI' )	
	oView:SetOwnerView( 'GRID_DES', 'BOX_REGDES' )
	
	oView:SetOwnerView( 'VIEW_DL7', 'BOX_CABEC')

Return oView


/*/{Protheus.doc} MdoStruDL7
//Gera modelo do cabeçalho
@author gustavo.baptista
@since 03/05/2018
@version 1.0
@return ${return}, ${return_description}

@type function
/*/
Static Function MdoStruDL7() 
	Local oStruDL7 := FWFormStruct(1, 'DL7')

	oStruDL7:RemoveField('DL7_TIPCTR')
	oStruDL7:RemoveField('DL7_NOMTIP')
	oStruDL7:RemoveField('DL7_QTDDEM')
	oStruDL7:RemoveField('DL7_QTDPLN')
	oStruDL7:RemoveField('DL7_QTDPRG')
	oStruDL7:RemoveField('DL7_QTDVIA')
	oStruDL7:RemoveField('DL7_QTDDEX')
	oStruDL7:RemoveField('DL7_QTDREC')
	oStruDL7:RemoveField('DL7_STATUS')
			 
	
	oStruDL7:SetProperty('DL7_COD', MODEL_FIELD_WHEN,{||.F.})
	oStruDL7:SetProperty('DL7_CLIDEV', MODEL_FIELD_WHEN,{||.F.})
	oStruDL7:SetProperty('DL7_LOJDEV', MODEL_FIELD_WHEN,{||.F.})
	oStruDL7:SetProperty('DL7_QTDTOT', MODEL_FIELD_WHEN,{||.F.})
	oStruDL7:SetProperty('DL7_QTDSLD', MODEL_FIELD_WHEN,{||.F.})
	oStruDL7:SetProperty('DL7_UM', MODEL_FIELD_WHEN,{||.F.})
	oStruDL7:SetProperty('DL7_INIVIG', MODEL_FIELD_WHEN,{||.F.})
	oStruDL7:SetProperty('DL7_FIMVIG', MODEL_FIELD_WHEN,{||.F.})
	
	oStruDL7:SetProperty('DL7_QTDTOT',MODEL_FIELD_INIT,FwBuildFeature(STRUCT_FEATURE_INIPAD,''))
	oStruDL7:SetProperty('DL7_QTDSLD',MODEL_FIELD_INIT,FwBuildFeature(STRUCT_FEATURE_INIPAD,''))
	//oStruDL7:SetProperty('DL8_NOMDEV',MODEL_FIELD_INIT,FwBuildFeature(STRUCT_FEATURE_INIPAD,'If(!Inclui,Posicione("SA1",1,xFilial("SA1")+DL8->DL8_CLIDEV+DL8->DL8_LOJDEV,"A1_NOME"),"")'))
	
	oStruDL7:AddField(STR0007														,;	// 	[01]  C   Titulo do campo  
					  STR0007														,;	// 	[02]  C   ToolTip do campo
					   'DL7_QTDCON'		     											,;	// 	[03]  C   Id do Field
					 "N"																,;	// 	[04]  C   Tipo do campo
					 12																	,;	// 	[05]  N   Tamanho do campo
					 2																	,;	// 	[06]  N   Decimal do campo
					 NIL																,;	// 	[07]  B   Code-block de validação do campo
					 NIL																,;	// 	[08]  B   Code-block de validação When do campo
					 NIL																,;	//	[09]  A   Lista de valores permitido do campo
					 .F.																,;	//	[10]  L   Indica se o campo tem preenchimento obrigatório
					 NIL																,;	//	[11]  B   Code-block de inicializacao do campo
					 NIL																,;	//	[12]  L   Indica se trata-se de um campo chave
					 NIL																,;	//	[13]  L   Indica se o campo pode receber valor em uma operação de update.
					 .F.																)	// 	[14]  L   Indica se o campo é virtual
					 
	oStruDL7:AddField(STR0008														,;	// 	[01]  C   Titulo do campo  
					  STR0008														,;	// 	[02]  C   ToolTip do campo
					   'DL7_QTDDMD'		     											,;	// 	[03]  C   Id do Field
					 "N"																,;	// 	[04]  C   Tipo do campo
					 12																	,;	// 	[05]  N   Tamanho do campo
					 0																	,;	// 	[06]  N   Decimal do campo
					 NIL																,;	// 	[07]  B   Code-block de validação do campo
					 NIL																,;	// 	[08]  B   Code-block de validação When do campo
					 NIL																,;	//	[09]  A   Lista de valores permitido do campo
					 .F.																,;	//	[10]  L   Indica se o campo tem preenchimento obrigatório
					 NIL																,;	//	[11]  B   Code-block de inicializacao do campo
					 NIL																,;	//	[12]  L   Indica se trata-se de um campo chave
					 NIL																,;	//	[13]  L   Indica se o campo pode receber valor em uma operação de update.
					 .F.																)	// 	[14]  L   Indica se o campo é virtual
					 
	oStruDL7:AddField(STR0009														,;	// 	[01]  C   Titulo do campo  
					  STR0009														,;	// 	[02]  C   ToolTip do campo
					  'DL7_QTDBAS'		     											,;	// 	[03]  C   Id do Field
					 "N"																,;	// 	[04]  C   Tipo do campo
					 12																	,;	// 	[05]  N   Tamanho do campo
					 2																	,;	// 	[06]  N   Decimal do campo
					 NIL																,;	// 	[07]  B   Code-block de validação do campo
					 NIL																,;	// 	[08]  B   Code-block de validação When do campo
					 NIL																,;	//	[09]  A   Lista de valores permitido do campo
					 .F.																,;	//	[10]  L   Indica se o campo tem preenchimento obrigatório
					 NIL																,;	//	[11]  B   Code-block de inicializacao do campo
					 NIL																,;	//	[12]  L   Indica se trata-se de um campo chave
					 NIL																,;	//	[13]  L   Indica se o campo pode receber valor em uma operação de update.
					 .T.																)	// 	[14]  L   Indica se o campo é virtual

Return oStruDL7

/*/{Protheus.doc} VwStruDL7
//Gera view do cabeçalho
@author gustavo.baptista
@since 03/05/2018
@version 1.0
@return ${return}, ${return_description}

@type function
/*/
Static Function VwStruDL7(oModel) 
	Local oStruDL7 := FWFormStruct(2, 'DL7')

	oStruDL7:RemoveField('DL7_TIPCTR')
	oStruDL7:RemoveField('DL7_NOMTIP')
	oStruDL7:RemoveField('DL7_QTDDEM')
	oStruDL7:RemoveField('DL7_QTDPLN')
	oStruDL7:RemoveField('DL7_QTDPRG')
	oStruDL7:RemoveField('DL7_QTDVIA')
	oStruDL7:RemoveField('DL7_QTDDEX')
	oStruDL7:RemoveField('DL7_QTDREC')
	oStruDL7:RemoveField('DL7_STATUS')
	
	oStruDL7:AddField("DL7_QTDCON"		     											,;	// [01]  C   Nome do Campo
						"19"																,;	// [02]  C   Ordem
						STR0007															,;	// [03]  C   Titulo do campo//"Descrição"
						STR0007															,;	// [04]  C   Descricao do campo//"Descrição"
						NIL																	,;	// [05]  A   Array com Help
						"N"																	,;	// [06]  C   Tipo do campo
						"@E 999,999,999.99"																,;	// [07]  C   Picture
						NIL											,;	// [08]  B   Bloco de Picture Var {|cMask|PICVARQTDM(cMask,oModel)}
						""																,;	// [09]  C   Consulta F3
						.T.																	,;	// [10]  L   Indica se o campo é alteravel
						NIL																	,;	// [11]  C   Pasta do campo
						NIL																	,;	// [12]  C   Agrupamento do campo
						NIL																	,;	// [13]  A   Lista de valores permitido do campo (Combo)
						NIL																	,;	// [14]  N   Tamanho maximo da maior opção do combo
						NIL																	,;	// [15]  C   Inicializador de Browse
						.F.																	,;	// [16]  L   Indica se o campo é virtual
						NIL																	,;	// [17]  C   Picture Variavel
						NIL																	)	// [18]  L   Indica pulo de linha após o campo
						
	oStruDL7:AddField("DL7_QTDDMD"		     											,;	// [01]  C   Nome do Campo
						"20"																,;	// [02]  C   Ordem
						STR0008															,;	// [03]  C   Titulo do campo//"Descrição"
						STR0008															,;	// [04]  C   Descricao do campo//"Descrição"
						NIL																	,;	// [05]  A   Array com Help
						"N"																	,;	// [06]  C   Tipo do campo
						"@E 99999"																,;	// [07]  C   Picture
						NIL											,;	// [08]  B   Bloco de Picture Var {|cMask|PICVARQTDM(cMask,oModel)}
						""																,;	// [09]  C   Consulta F3
						.T.																	,;	// [10]  L   Indica se o campo é alteravel
						NIL																	,;	// [11]  C   Pasta do campo
						NIL																	,;	// [12]  C   Agrupamento do campo
						NIL																	,;	// [13]  A   Lista de valores permitido do campo (Combo)
						NIL																	,;	// [14]  N   Tamanho maximo da maior opção do combo
						NIL																	,;	// [15]  C   Inicializador de Browse
						.F.																	,;	// [16]  L   Indica se o campo é virtual
						NIL																	,;	// [17]  C   Picture Variavel
						NIL																	)	// [18]  L   Indica pulo de linha após o campo
	
	oStruDL7:AddField("DL7_QTDBAS"		     											,;	// [01]  C   Nome do Campo
						"21"																,;	// [02]  C   Ordem
						STR0009														,;	// [03]  C   Titulo do campo//"Descrição"
						STR0009														,;	// [04]  C   Descricao do campo//"Descrição"
						NIL																	,;	// [05]  A   Array com Help
						"N"																	,;	// [06]  C   Tipo do campo
						"@E 99999"																,;	// [07]  C   Picture
						NIL											,;	// [08]  B   Bloco de Picture Var {|cMask|PICVARQTDM(cMask,oModel)}
						""																,;	// [09]  C   Consulta F3
						.F.																	,;	// [10]  L   Indica se o campo é alteravel
						NIL																	,;	// [11]  C   Pasta do campo
						NIL																	,;	// [12]  C   Agrupamento do campo
						NIL																	,;	// [13]  A   Lista de valores permitido do campo (Combo)
						NIL																	,;	// [14]  N   Tamanho maximo da maior opção do combo
						NIL																	,;	// [15]  C   Inicializador de Browse
						.T.																	,;	// [16]  L   Indica se o campo é virtual
						NIL																	,;	// [17]  C   Picture Variavel
						NIL																	)	// [18]  L   Indica pulo de linha após o campo
	
Return oStruDL7

function tmvld()

	msginfo("teste")

return .T.

Static Function MdoStruDL8()
	Local oStruDL8 := FWFormStruct(1, 'DL8')
	
	oStruDL8:RemoveField('DL8_FILEXE')
	oStruDL8:RemoveField('DL8_COD')
	oStruDL8:RemoveField('DL8_CRTDMD')
	oStruDL8:RemoveField('DL8_CLIDEV')
	oStruDL8:RemoveField('DL8_LOJDEV')
	oStruDL8:RemoveField('DL8_DATPRV')
	oStruDL8:RemoveField('DL8_HORPRV')
	oStruDL8:RemoveField('DL8_UM')
	oStruDL8:RemoveField('DL8_UNITAR')
	oStruDL8:RemoveField('DL8_STATUS')
	oStruDL8:RemoveField('DL8_TIPAGE')
	oStruDL8:RemoveField('DL8_PLNDMD')
	oStruDL8:RemoveField('DL8_CODOBS')
	oStruDL8:RemoveField('DL8_FILGER')
	oStruDL8:RemoveField('DL8_MARK')
					 
Return oStruDL8

Static Function VWStruDl8()
	Local oStruDL8 := FWFormStruct(2, 'DL8')
	
	oStruDL8:RemoveField('DL8_FILEXE')
	oStruDL8:RemoveField('DL8_COD')
	oStruDL8:RemoveField('DL8_CRTDMD')
	oStruDL8:RemoveField('DL8_CLIDEV')
	oStruDL8:RemoveField('DL8_LOJDEV')
	oStruDL8:RemoveField('DL8_DATPRV')
	oStruDL8:RemoveField('DL8_HORPRV')
	oStruDL8:RemoveField('DL8_UM')
	oStruDL8:RemoveField('DL8_UNITAR')
	oStruDL8:RemoveField('DL8_STATUS')
	oStruDL8:RemoveField('DL8_TIPAGE')
	oStruDL8:RemoveField('DL8_PLNDMD')
	oStruDL8:RemoveField('DL8_CODOBS')
	oStruDL8:RemoveField('DL8_FILGER')
	oStruDL8:RemoveField('DL8_MARK')
	
	oStruDL8:RemoveField('DL8_NOMDEV')
	oStruDL8:RemoveField('DL8_QTCTDM')
	oStruDL8:RemoveField('DL8_SDCTDM')
	oStruDL8:RemoveField('DL8_OBS')
	
Return oStruDL8
					
	

static function funtst(oview)

RETURN .f.