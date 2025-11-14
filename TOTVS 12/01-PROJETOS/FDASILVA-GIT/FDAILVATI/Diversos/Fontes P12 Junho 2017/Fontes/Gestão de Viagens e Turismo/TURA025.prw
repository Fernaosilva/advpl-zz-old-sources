#INCLUDE 'TOTVS.CH'
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'TURA025.CH'
Static	cDescr	:=	''
/*/{Protheus.doc} TURA025
Função que executa a manutenção no cadastro de Grupo de Fornecedores.
@author Elton Teodoro Alves
@since 21/05/2015
@version 1.0
/*/
Function TURA025()
	
	Local	oBrowse	:=	FwMBrowse():New()
	Local	cAlias	:=	'G5M'
	
	oBrowse:SetAlias( cAlias )
	
	If SX2->( DbSeek( cAlias ) )
		
		oBrowse:SetDescription( cDescr := Capital( X2Nome() ) )
		
	End If
	
	oBrowse:Activate()
	
Return
/*/{Protheus.doc} MenuDef
Função que monta o menu do programa.
@author Elton Teodoro Alves
@since 21/05/2015
@version 1.0
/*/
Static Function MenuDef()
	
	Local aRotina := {}
	
	ADD OPTION aRotina Title STR0001	ACTION 'PesqBrw'			OPERATION 1 ACCESS 0 // Pesquisa
	ADD OPTION aRotina Title STR0002	ACTION 'VIEWDEF.TURA025'	OPERATION 2 ACCESS 0 // Visualizar
	ADD OPTION aRotina Title STR0003	ACTION 'VIEWDEF.TURA025'	OPERATION 3 ACCESS 0 // Incluir
	ADD OPTION aRotina Title STR0004	ACTION 'VIEWDEF.TURA025'	OPERATION 4 ACCESS 0 // Alterar
	ADD OPTION aRotina Title STR0005	ACTION 'VIEWDEF.TURA025'	OPERATION 5 ACCESS 0 // Excluir
	ADD OPTION aRotina Title STR0006	ACTION 'VIEWDEF.TURA025'	OPERATION 8 ACCESS 0 // Imprimir
	ADD OPTION aRotina Title STR0007	ACTION 'VIEWDEF.TURA025'	OPERATION 9 ACCESS 0 // Copiar
	
Return aRotina
/*/{Protheus.doc} ModelDef
Função que monta o modelo de dados do programa.
@author Elton Teodoro Alves
@since 21/05/2015
@version 1.0
@return Objeto Retorno do modelo de dados
/*/
Static Function ModelDef()
	
	Local	oModel		:=	MpFormModel():New( 'TURA025' , , { | oModel | TudoOk( oModel ) } )
	Local	oStruG5M	:=	FWFormStruct( 1, 'G5M' )
	Local	oStruG5N	:=	FWFormStruct( 1, 'G5N' )
	
	oModel:AddFields( 'G5MMASTER', , oStruG5M )
	oModel:AddGrid( 'G5NDETAIL', 'G5MMASTER', oStruG5N, , { | oModel, nLinha | LinhaOk( oModel, nLinha ) } )
	oModel:GetModel('G5NDETAIL'):SetUniqueLine( { 'G5N_FORNEC', 'G5N_LOJA' } )
	
	oModel:SetRelation( 'G5NDETAIL', { { 'G5N_FILIAL', "xFilial( 'G5M' )" }, { 'G5N_CODIGO', 'G5M_CODIGO' } }, G5N->(IndexKey( 1 ) ) )
	
	oModel:SetDescription( cDescr )
	oModel:GetModel( 'G5MMASTER' ):SetDescription( STR0008 ) // Cabeçalho do Grupo de Fornecedores
	oModel:GetModel( 'G5NDETAIL' ):SetDescription( STR0009 ) // Itens do Grupo de Fornecedores
	
Return oModel
/*/{Protheus.doc} ViewDef
Função que monta a View do programa.
@author Elton Teodoro Alves
@since 21/05/2015
@version 1.0
@return Objeto Retorno do modelo de interface gráfica
/*/
Static Function ViewDef()
	
	Local	oModel		:=	FWLoadModel( 'TURA025' )
	Local	oStruG5M	:=	FWFormStruct( 2, 'G5M')
	Local	oStruG5N	:=	FWFormStruct( 2, 'G5N')
	Local	oView		:=	FWFormView():New()
	
	oView:SetModel( oModel )
	oView:AddField( 'VIEWG5M', oStruG5M, 'G5MMASTER' )
	oView:AddGrid ( 'VIEWG5N', oStruG5N, 'G5NDETAIL' )
	
	oView:CreateHorizontalBox( 'SUPERIOR', 30 )
	oView:CreateHorizontalBox( 'INFERIOR', 70 )
	
	oView:AddIncrementField( 'VIEWG5N', 'G5N_ITEM' )
	
	oView:EnableTitleView( 'VIEWG5N', 'Fornecedores' )
	
	oView:SetOwnerView( 'VIEWG5M', 'SUPERIOR' )
	oView:SetOwnerView( 'VIEWG5N', 'INFERIOR' )
	
Return oView
/*/{Protheus.doc} LinhaOk
Função que valida as linhas da Grid
Verifica se o fornecedor com loja em branco, que indica que todas as lojas fazem parte do grupo, não tem já informado seu cadastro com loja preenchida e vice versa.
@author Elton Teodoro Alves
@since 21/04/2015
@version 1.0
@param oModel, objeto, Modelo de dados da Grid
@param nLinha, numérico, Linha posicionada na Grid
@return Lógico Retorno da validação da linha
/*/
Static Function LinhaOk( oModel, nLinha )
	
	Local	lRet		:=	.T.
	Local	cFornec		:=	oModel:GetValue( 'G5N_FORNEC' )
	Local	cLoja		:=	oModel:GetValue( 'G5N_LOJA' )
	Local	aData		:=	oModel:GetData()
	Local	aOldData	:=	oModel:GetOldData()
	Local	nPosFornec	:=	aScan( aOldData[ 1 ], { | X | X [ 2 ] == 'G5N_FORNEC' } )
	Local	nPosLoja	:=	aScan( aOldData[ 1 ], { | X | X [ 2 ] == 'G5N_LOJA' } )
	
	If .Not. Empty(cLoja) .And.	aScan( aData, { | X | X[ 1, 1, nPosFornec ] == cFornec .And. Empty(X[ 1, 1, nPosLoja ] ) .And. .Not. X[ 3 ] } )
		
		Help( ,, 'Help',, STR0010, 1, 0 ) // Fornecedor já informado com Loja em Branco, o que indica que todas as lojas compõem o Grupo de Fornecedores.
		
		lRet	:=	.F.
		
	ElseIf Empty(cLoja) .And. aScan( aData, { | X | X[ 1, 1, nPosFornec ] == cFornec .And. .Not. Empty(X[ 1, 1, nPosLoja ] ) .And. .Not. X[ 3 ] } )
		
		Help( ,, 'Help',, STR0011, 1, 0 ) // Fornecedor já informado com Loja em Preenchida, elimine a linha para incluir registro com loja em branco.
		
		lRet	:=	.F.
		
	End If
	
Return lRet
/*/{Protheus.doc} TudoOk
Função que valida todo Modelo de Dados
Verifica se foi definido que o Grupo de Fornecedores teve definido o agrupamento por Produto (G5M_PORPRD == '1')
obrigando assim a informar um grupo de produto válido
se a soma dos percentuais dos tipos de formas de pagamento totaliza 100%
@author Elton Teodoro Alves
@since 21/05/2015
@version 1.0
@param oModel, objeto, Modelo de dados
@return Lógico Retorno da validação do modelo de dados
/*/
Static Function TudoOk( oModel )
	
	Local	lRet		:=	.T.
	Local	nOperation	:=	oModel:GetOperation()
	Local	oGridModel	:=	oModel:GetModel('G5NDETAIL')
	Local	nX			:=	0
	Local	nY			:=	0
	
	If cValToChar( nOperation ) $ '34'
		
		If oModel:GetModel( 'G5MMASTER' ):GetValue( 'G5M_PORPRD' ) == '1' .And.;
				Empty(oModel:GetModel( 'G5MMASTER' ):GetValue( 'G5M_GRPPRD' ))

			Help( ,, 'Help',, STR0012, 1, 0 ) // Agrupamento definido por Produto, informe um Grupo de Produto Válido.
			
			lRet	:=	.F.
			
		End If
		
	End If
	
Return lRet
