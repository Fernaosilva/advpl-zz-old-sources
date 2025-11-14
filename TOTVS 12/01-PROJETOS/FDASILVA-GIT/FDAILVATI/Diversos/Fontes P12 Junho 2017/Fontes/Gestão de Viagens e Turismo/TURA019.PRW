#INCLUDE 'TOTVS.CH'
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'TURA019.CH'
Static	cDescr	:=	''
/*/{Protheus.doc} TURA019
Função que executa a manutenção no cadastro de Complemento de Fornecedores.
@author Elton Teodoro Alves
@since 13/05/2015
@version 1.0
/*/
Function TURA019()
	
	Local	oBrowse	:=	FwMBrowse():New()
	Local	cAlias	:=	'G4R'
	
	oBrowse:SetAlias( cAlias )
	
	If SX2->( DbSeek( cAlias ) )
		
		oBrowse:SetDescription( cDescr	:=	Capital( X2Nome() ) )
		
	End If
	
	oBrowse:Activate()
	
Return
/*/{Protheus.doc} MenuDef
Função que monta o menu do programa.
@author Elton Teodoro Alves
@since 13/05/2015
@version 1.0
/*/
Static Function MenuDef()
	
	Local aRotina := {}
	
	ADD OPTION aRotina Title STR0001	ACTION 'PesqBrw'			OPERATION 1 ACCESS 0 // Pesquisa
	ADD OPTION aRotina Title STR0002	ACTION 'VIEWDEF.TURA019'	OPERATION 2 ACCESS 0 // Visualizar
	ADD OPTION aRotina Title STR0003	ACTION 'VIEWDEF.TURA019'	OPERATION 3 ACCESS 0 // Incluir
	ADD OPTION aRotina Title STR0004	ACTION 'VIEWDEF.TURA019'	OPERATION 4 ACCESS 0 // Alterar
	ADD OPTION aRotina Title STR0005	ACTION 'VIEWDEF.TURA019'	OPERATION 5 ACCESS 0 // Excluir
	ADD OPTION aRotina Title STR0006	ACTION 'VIEWDEF.TURA019'	OPERATION 8 ACCESS 0 // Imprimir
	ADD OPTION aRotina Title STR0007	ACTION 'VIEWDEF.TURA019'	OPERATION 9 ACCESS 0 // Copiar
	
Return aRotina
/*/{Protheus.doc} ModelDef
Função que monta o modelo de dados do programa.
@author Elton Teodoro Alves
@since 13/05/2015
@version 1.0
@return Objeto Retorno do modelo de dados
/*/
Static Function ModelDef()
	
	Local	oModel		:=	MpFormModel():New( 'TURA019' )
	Local	oStruG3K	:=	FWFormStruct( 1, 'G3K' )
	Local	oStruG4R	:=	FWFormStruct( 1, 'G4R' )
	Local	oStruG4S	:=	FWFormStruct( 1, 'G4S' )
	Local	oStruG4T	:=	FWFormStruct( 1, 'G4T' )
	Local	oStruG4U	:=	FWFormStruct( 1, 'G4U' )
	Local	oStruG4V	:=	FWFormStruct( 1, 'G4V' )
	
	oStruG3K:SetProperty( '*'			, MODEL_FIELD_OBRIGAT	, .F. )
	oStruG3K:SetProperty( '*'			, MODEL_FIELD_VALID	, { || AllWaysTrue() } )
	oStruG3K:SetProperty( 'G3K_DSCFOP'	, MODEL_FIELD_INIT		, { || Posicione( 'G3N', 1, xFilial('G3N') + G3K->G3K_CODFOP, 'G3N_DESCR' ) } )
	
	oModel:SetDescription( cDescr )
	
	// Model G4R_MASTER
	oModel:AddFields( 'G4R_MASTER', , oStruG4R )
	oModel:GetModel ( 'G4R_MASTER' ):SetDescription( STR0008 ) // Complemento de Fornecedores
	
	// Model G4S_DETAIL
	oModel:AddFields  ( 'G4S_DETAIL', 'G4R_MASTER', oStruG4S )
	oModel:GetModel   ( 'G4S_DETAIL' ):SetDescription( STR0009 ) // Turismo
	oModel:SetRelation( 'G4S_DETAIL', { { 'G4S_FILIAL', "xFilial('G4R')" }, { 'G4S_FORNEC', 'G4R_FORNEC' }, { 'G4S_LOJA', 'G4R_LOJA' } }, G4S->( IndexKey( 1 ) ) )
	
	// Model G4T_DETAIL
	oModel:AddGrid    ( 'G4T_DETAIL', 'G4R_MASTER', oStruG4T, , { | oModel , nLinha | G4TLinhaOk( oModel , nLinha ) }  )
	oModel:GetModel   ( 'G4T_DETAIL' ):SetDescription( STR0010 ) // Grupos de Produtos
	oModel:GetModel   ( 'G4T_DETAIL' ):SetUniqueLine( { 'G4T_GRUPO' } )
	oModel:SetRelation( 'G4T_DETAIL', { { 'G4T_FILIAL', "xFilial( 'G4R' )" }, { 'G4T_FORNEC', 'G4R_FORNEC' }, { 'G4T_LOJA', 'G4R_LOJA' } }, G4T->( IndexKey( 1 ) ) )
	
	// Model G3K_DETAIL
	oModel:AddGrid    ( 'G3K_DETAIL', 'G4T_DETAIL', oStruG3K )
	oModel:GetModel   ( 'G3K_DETAIL' ):SetDescription( STR0011 ) // Formas de Pagamentos
	oModel:GetModel   ( 'G3K_DETAIL' ):SetOnlyQuery( .T. )
	oModel:GetModel   ( 'G3K_DETAIL' ):SetOptional( .T. )
	oModel:GetModel   ( 'G3K_DETAIL' ):SetNoInsertLine( .T. )
	oModel:GetModel   ( 'G3K_DETAIL' ):SetNoUpdateLine( .T. )
	oModel:GetModel   ( 'G3K_DETAIL' ):SetNoDeleteLine( .T. )
	oModel:SetRelation( 'G3K_DETAIL', { { 'G3K_FILIAL', "xFilial( 'G4T' )" }, { 'G3K_CODGRP', 'G4T_GRUPO' } }, G3K->( IndexKey( 1 ) ) )
	
	// Model G4U_RESTR
	oModel:AddGrid    ( 'G4U_RESTR', 'G4R_MASTER', oStruG4U, , { | oModel, nLinha | G4ULinhaOk( oModel, nLinha ) } )
	oModel:GetModel   ( 'G4U_RESTR' ):SetDescription( STR0012 ) // Formas de Pagamentos Restringidas
	oModel:GetModel   ( 'G4U_RESTR' ):SetOptional( .T. )
	oModel:GetModel   ( 'G4U_RESTR' ):SetUniqueLine( { 'G4U_FOP' } )
	oModel:SetRelation( 'G4U_RESTR', { { 'G4U_FILIAL', "xFilial( 'G4R' )" }, { 'G4U_FORNEC', 'G4R_FORNEC' }, { 'G4U_LOJA', 'G4R_LOJA' }, { 'G4U_TIPEXC', "'1'" } }, G4U->( IndexKey( 1 ) ) )
	
	// Model G4U_ADCION
	oModel:AddGrid    ( 'G4U_ADCION', 'G4R_MASTER', oStruG4U, , { | oModel, nLinha | G4ULinhaOk( oModel, nLinha ) }  )
	oModel:GetModel   ( 'G4U_ADCION' ):SetDescription( STR0013 ) // Formas de Pagamentos Adicionais
	oModel:GetModel   ( 'G4U_ADCION' ):SetOptional( .T. )
	oModel:GetModel   ( 'G4U_ADCION' ):SetUniqueLine( { 'G4U_FOP' } )
	oModel:SetRelation( 'G4U_ADCION', { { 'G4U_FILIAL', "xFilial( 'G4R' )" }, { 'G4U_FORNEC', 'G4R_FORNEC' }, { 'G4U_LOJA', 'G4R_LOJA' }, { 'G4U_TIPEXC', "'2'" } }, G4U->( IndexKey( 1 ) ) )
	
	// Model G4V_DETAIL
	oModel:AddFields  ( 'G4V_DETAIL', 'G4R_MASTER', oStruG4V )
	oModel:GetModel   ( 'G4V_DETAIL' ):SetDescription( STR0014 ) // Definicoes de Cobranca
	oModel:SetRelation( 'G4V_DETAIL', { { 'G4V_FILIAL', "xFilial( 'G4R' )" }, { 'G4V_FORNEC', 'G4R_FORNEC' }, { 'G4V_LOJA', 'G4R_LOJA' } }, G4V->( IndexKey( 1 ) ) )
	
Return oModel
/*/{Protheus.doc} ViewDef
Função que monta a View do programa.
@author Elton Teodoro Alves
@since 13/05/2015
@version 1.0
@return Objeto Retorno do modelo de interface gráfica
/*/
Static Function ViewDef()
	
	Local	oModel		:=	FWLoadModel( 'TURA019' )
	Local	oStruG3K	:=	FWFormStruct( 2, 'G3K' )
	Local	oStruG4R	:=	FWFormStruct( 2, 'G4R' )
	Local	oStruG4S	:=	FWFormStruct( 2, 'G4S' )
	Local	oStruG4T	:=	FWFormStruct( 2, 'G4T' )
	Local	oStruG4U	:=	FWFormStruct( 2, 'G4U' )
	Local	oStruG4V	:=	FWFormStruct( 2, 'G4V' )
	Local	oView		:=	FWFormView():New()
	Local	aFldsG3K	:=	aClone( oStruG3K:GetFields() )
	Local	nX			:=	0
	
	For nX := 1 To Len( aFldsG3K )
		
		If .Not. AllTrim( aFldsG3K[ nX, 1 ] ) $ 'G3K_CODFOP/G3K_DSCFOP'
			
			oStruG3K:RemoveField( AllTrim( aFldsG3K[ nX, 1 ] ) )
			
		End If
		
	Next nX
	
	oStruG4S:AddGroup( 'CABEC', '', '', 1 )
	oStruG4S:AddGroup( 'DEPRESERV', STR0015, '', 2 ) // Departamento de Reserva
	
	oStruG4S:SetProperty( '*' , MVC_VIEW_GROUP_NUMBER, 'CABEC' )
	
	oStruG4S:SetProperty( 'G4S_FONE'	, MVC_VIEW_GROUP_NUMBER, 'DEPRESERV' )
	oStruG4S:SetProperty( 'G4S_FAX'		, MVC_VIEW_GROUP_NUMBER, 'DEPRESERV' )
	oStruG4S:SetProperty( 'G4S_EMAIL'	, MVC_VIEW_GROUP_NUMBER, 'DEPRESERV' )
	
	oView:SetModel(oModel)
	
	oView:AddField( 'VIEW_G4R_MASTER' , oStruG4R,  'G4R_MASTER' )
	oView:AddField( 'VIEW_G4S_DETAIL' , oStruG4S,  'G4S_DETAIL' )
	oView:AddGrid ( 'VIEW_G4T_DETAIL' , oStruG4T,  'G4T_DETAIL' )
	oView:AddGrid ( 'VIEW_G3K_DETAIL' , oStruG3K,  'G3K_DETAIL' )
	oView:AddGrid ( 'VIEW_G4U_RESTR'  , oStruG4U,  'G4U_RESTR'  )
	oView:AddGrid ( 'VIEW_G4U_ADCION' , oStruG4U,  'G4U_ADCION' )
	oView:AddField( 'VIEW_G4V_DETAIL' , oStruG4V,  'G4V_DETAIL' )
	
	//+--------------------------+
	//|Cabecalho Superior da Tela|
	//+--------------------------+
	oView:CreateHorizontalBox( 'SUPERIOR', 20)
	oView:SetOwnerView( 'VIEW_G4R_MASTER', 'SUPERIOR')
	
	//+------------------------+
	//|Detalhe Inferior da Tela|
	//+------------------------+
	oView:CreateHorizontalBox( 'INFERIOR', 80)
	oView:CreateFolder( 'PASTAS_PRINCIPAL', 'INFERIOR')
	
	//+-----------+
	//|Aba Turismo|
	//+-----------+
	oView:AddSheet( 'PASTAS_PRINCIPAL', 'ABA01', 'Turismo' )
	oView:CreateHorizontalBox( 'BOX_ABA01', 100, , , 'PASTAS_PRINCIPAL', 'ABA01' )
	oView:SetOwnerView( 'VIEW_G4S_DETAIL' , 'BOX_ABA01' )
	
	//+-------------------------+
	//|Aba Definicoes Comerciais|
	//+-------------------------+
	oView:AddSheet( 'PASTAS_PRINCIPAL', 'ABA02', STR0016   ) // Definicoes Comerciais
	
	//+---------------------------------------------+
	//|Detalhe Superior da Aba Definicoes Comerciais|
	//|Grid Grupos de Produto                       |
	//+---------------------------------------------+
	oView:CreateHorizontalBox( 'BOX_ABA02_SUPERIOR', 33 , , , 'PASTAS_PRINCIPAL', 'ABA02' )
	oView:SetOwnerView( 'VIEW_G4T_DETAIL' , 'BOX_ABA02_SUPERIOR' )
	oView:EnableTitleView( 'VIEW_G4T_DETAIL', STR0017 ) // Grupos de Produtos
	
	//+---------------------------------------------+
	//|Detalhe do Meio da Aba Definicoes Comerciais |
	//|Grid Formas de Pagamentos Liberadas          |
	//+---------------------------------------------+
	oView:CreateHorizontalBox( 'BOX_ABA02_MEIO', 33 , , , 'PASTAS_PRINCIPAL', 'ABA02' )
	oView:SetOwnerView( 'VIEW_G3K_DETAIL' , 'BOX_ABA02_MEIO' )
	oView:EnableTitleView( 'VIEW_G3K_DETAIL', STR0018 ) // Formas de Pagamentos Liberadas
	
	//+---------------------------------------------+
	//|Detalhe Inferior da Aba Definicoes Comerciais|
	//+---------------------------------------------+
	oView:CreateHorizontalBox( 'BOX_ABA02_INFERIOR', 34 , , , 'PASTAS_PRINCIPAL', 'ABA02' )
	
	//+------------------------------------------------------+
	//|Detalhe Inferior Esquerdo da Aba Definicoes Comerciais|
	//|Grid Forma de Pagamentos Restringidas                 |
	//+------------------------------------------------------+
	oView:CreateVerticalBox  ( 'BOX_ABA02_INFERIOR_ESQUERDA', 50, 'BOX_ABA02_INFERIOR', , 'PASTAS_PRINCIPAL' , 'ABA02')
	oView:SetOwnerView( 'VIEW_G4U_RESTR' , 'BOX_ABA02_INFERIOR_ESQUERDA' )
	oView:EnableTitleView( 'VIEW_G4U_RESTR', STR0012 ) // Formas de Pagamentos Restringidas
	
	//+-----------------------------------------------------+
	//|Detalhe Inferior Direita da Aba Definicoes Comerciais|
	//|Grid Forma de Pagamentos Adcionais                   |
	//+-----------------------------------------------------+
	oView:CreateVerticalBox  ( 'BOX_ABA02_INFERIOR_DIREITA' , 50, 'BOX_ABA02_INFERIOR', , 'PASTAS_PRINCIPAL' , 'ABA02')
	oView:SetOwnerView( 'VIEW_G4U_ADCION', 'BOX_ABA02_INFERIOR_DIREITA' )
	oView:EnableTitleView( 'VIEW_G4U_ADCION', STR0013 ) // Formas de Pagamentos Adcionais
	
	//+-------------------------------------+
	//|Aba Definicoes Definicoes de Cobranca|
	//+-------------------------------------+
	oView:AddSheet( 'PASTAS_PRINCIPAL', 'ABA03', 'Definições de Cobrança'   )
	oView:CreateHorizontalBox( 'BOX_ABA03', 100, , , 'PASTAS_PRINCIPAL', 'ABA03' )
	oView:SetOwnerView( 'VIEW_G4V_DETAIL', 'BOX_ABA03' )
	
Return oView
/*/{Protheus.doc} G4TLinhaOk
Função utilizada na validadação das linhas do GRID G4T_DETAIL, para verificar se na seleção de que o campo Reembolso estiver preenchido com sim
(G4T_REEMB = 1) que seja obrigatório preencher os campos de Prazo de Reebolso (G4T_PRAZO) e Tipo Prazo (G4T_TIPO)
@author Elton Teodoro Alves
@since 13/05/2015
@version 1.0
@param oModel, objeto, Modelo de dados da Grid
@param nLinha, numérico, Linha Posicionada na Grid
@return Logico Indica se a linha está diacordo ou não com a validação
/*/
Static Function G4TLinhaOk( oModel , nLinha )
	
	Local	lRet		:=	.T.
	
	If oModel:GetValue( 'G4T_REEMB' , nLinha) == '1' .And.;
			(oModel:GetValue( 'G4T_PRAZO' , nLinha) == 0 .Or.;
			Empty(oModel:GetValue( 'G4T_TIPO' , nLinha)))
		
		Help( ,, 'Help',, STR0019, 1, 0 ) // Informe o Prazo e/ou Tipo de Prazo de Reembolso.
		
		lRet	:=	.F.
		
	End If
	
Return lRet
/*/{Protheus.doc} G4ULinhaOk
Função utilizada na validadação da linha dos modelos de dados G4U_ADCION e G4U_RESTR
Verifica a seguinte regra:
- A FOP informada na Grid G4U_ADCION não ser repetida na Grid G4U_RESTR
- A FOP informada na Grid G4U_RESTR não ser repetida na Grid G4U_ADCION
@author Elton Teodoro Alves
@since 13/05/2015
@version 1.0
@param oModel, objeto, Modelo de dados da Grid
@param nLinha, numérico, Linha Posicionada na Grid
@return Logico Indica se a linha está diacordo ou não com a validação
/*/
Static Function G4ULinhaOk( oModel , nLinha )
	
	Local	lRet		:=	.T.
	Local	oModMaster	:=	FwModelActive()
	Local	cIdModel	:=	oModel:GetId()
	Local	oOtherMod	:=	oModMaster:GetModel( If( cIdModel == 'G4U_RESTR' , 'G4U_ADCION' , 'G4U_RESTR' ) )
	Local	cFop		:=	oModel:GetValue( 'G4U_FOP' , oModel:nLine )
	Local	nX			:=	0
	
	For nX := 1 To oOtherMod:Length( .T. )
		
		If oOtherMod:GetValue( 'G4U_FOP' , nX) == cFop
			
			Help( ,, 'Help',, STR0020 + ' ' + oOtherMod:GetDescription() + '.', 1, 0 ) // Forma de Pagamento já informada em
			
			lRet	:=	.F.
			
			Exit
			
		End If
		
	Next nX
	
Return lRet
/*/{Protheus.doc} TA019LoadFop
Função utilizada no gatilho do campo G4T_GRUPO para preencher o modelo de dados do Grid G3K_DETAIL
com as FOP´s amarradas ao Grupo de Produtos informado neste campo.
@author Elton Teodoro Alves
@since 13/05/2015
@version 1.0
@param cGrupo, Caracter, Código do Grupo de Produtos
/*/
Function TA019LoadFop( cGrupo )
	
	Local	oModel		:=	FwModelActive()
	Local	oView		:=	FwViewActive()
	Local	oModelG3K	:=	oModel:GetModel( 'G3K_DETAIL' )
	Local	nX			:=	0
	Local	nRegistros	:=	0
	Local	aArea		:=	GetArea()
	Local	cAlias		:=	'G3K'
	
	DbSelectArea( cAlias )
	DbSetOrder( 1 )
	
	If oModelG3K:Length() > 1
		
		For nX := oModelG3K:Length() To 2 Step -1
			
			oModelG3K:GoLine(nX)
			oModelG3K:DeleteLine( .T. , .T. )
			
		Next nX
		
	End If
	
	If DbSeek( xFilial( cAlias ) + cGrupo )
		
		Do While xFilial( cAlias ) + cGrupo == G3K->G3K_FILIAL + G3K->G3K_CODGRP
			
			oModelG3k:SetNoInsertLine( .F. )
			oModelG3k:SetNoUpdateLine( .F. )
			oModelG3k:SetNoDeleteLine( .F. )
			
			If nRegistros++ >= 1
				
				oModelG3k	:AddLine()
				
			EndIf
			
			oModelG3k:SetValue( 'G3K_FILIAL'	,	G3K->G3K_FILIAL )
			oModelG3k:SetValue( 'G3K_CODGRP'	,	G3K->G3K_CODGRP )
			oModelG3k:SetValue( 'G3K_CODFOP'	,	G3K->G3K_CODFOP )
			oModelG3k:SetValue( 'G3K_DSCFOP'	,	Posicione( 'G3N', 1, xFilial('G3N') + G3K->G3K_CODFOP, 'G3N_DESCR' ) )
			oModelG3k:SetValue( 'G3K_DEST'		,	G3K->G3K_DEST )
			oModelG3k:SetValue( 'G3K_PESSOA'	,	G3K->G3K_PESSOA )
			
			oModelG3k:SetNoInsertLine( .T. )
			oModelG3k:SetNoUpdateLine( .T. )
			oModelG3k:SetNoDeleteLine( .T. )
			
			DbSkip()
			
		End Do
		
	End If
	
	RestArea( aArea )
	
	oModelG3k:GoLine( 1 )
	oView:Refresh( 'VIEW_G3K_DETAIL' )
	
Return