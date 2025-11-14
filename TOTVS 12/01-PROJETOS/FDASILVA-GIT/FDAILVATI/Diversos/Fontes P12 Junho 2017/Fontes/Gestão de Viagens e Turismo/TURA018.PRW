#INCLUDE 'TOTVS.CH'
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'TURA018.CH'
Static	cDescr	:=	''
/*/{Protheus.doc} TURA018
Função que executa a manutenção no cadastro de Complemento de Clientes.
@author Elton Teodoro Alves
@since 13/05/2015
@version 1.0
/*/
Function TURA018()
	
	Local	oBrowse	:=	FwMBrowse():New()
	Local	cAlias	:=	'G4L'
	
	oBrowse:SetAlias( cAlias )
	
	If SX2->( DbSeek( cAlias ) )
		
		oBrowse:SetDescription( cDescr := Capital( X2Nome() ) )
		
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
	ADD OPTION aRotina Title STR0002	ACTION 'VIEWDEF.TURA018'	OPERATION 2 ACCESS 0 // Visualizar
	ADD OPTION aRotina Title STR0003	ACTION 'VIEWDEF.TURA018'	OPERATION 3 ACCESS 0 // Incluir
	ADD OPTION aRotina Title STR0004	ACTION 'VIEWDEF.TURA018'	OPERATION 4 ACCESS 0 // Alterar
	ADD OPTION aRotina Title STR0005	ACTION 'VIEWDEF.TURA018'	OPERATION 5 ACCESS 0 // Excluir
	ADD OPTION aRotina Title STR0006	ACTION 'VIEWDEF.TURA018'	OPERATION 8 ACCESS 0 // Imprimir
	ADD OPTION aRotina Title STR0007	ACTION 'VIEWDEF.TURA018'	OPERATION 9 ACCESS 0 // Copiar
	
Return aRotina
/*/{Protheus.doc} ModelDef
Função que monta o modelo de dados do programa.
@author Elton Teodoro Alves
@since 13/05/2015
@version 1.0
@return Objeto Retorno do modelo de dados
/*/
Static Function ModelDef()
	
	Local	oModel		:=	MpFormModel():New( 'TURA018' , , { | oModel | TudoOk( oModel ) } )
	Local	oStruG3K	:=	FWFormStruct( 1, 'G3K' )
	Local	oStruG4L	:=	FWFormStruct( 1, 'G4L' )
	Local	oStruG4M	:=	FWFormStruct( 1, 'G4M' )
	Local	oStruG4N	:=	FWFormStruct( 1, 'G4N' )
	Local	oStruG4O	:=	FWFormStruct( 1, 'G4O' )
	Local	oStruG4P	:=	FWFormStruct( 1, 'G4P' )
	Local	oStruG4Q1	:=	FWFormStruct( 1, 'G4Q' )
	Local	oStruG4Q2	:=	FWFormStruct( 1, 'G4Q' )
	Local	oStruG4Q3	:=	FWFormStruct( 1, 'G4Q' )
	
	oStruG3K:SetProperty( '*'			, MODEL_FIELD_OBRIGAT	, .F. )
	oStruG3K:SetProperty( '*'			, MODEL_FIELD_VALID	, { || AllWaysTrue() } )
	oStruG3K:SetProperty( 'G3K_DSCFOP'	, MODEL_FIELD_INIT		, { || Posicione( 'G3N', 1, xFilial('G3N') + G3K->G3K_CODFOP, 'G3N_DESCR' ) } )
	
	oModel:SetDescription( cDescr )
	
	// Model G4L_MASTER
	oModel:AddFields( 'G4L_MASTER', , oStruG4L )
	oModel:GetModel ( 'G4L_MASTER' ):SetDescription( STR0008 ) // Complemento de Clientes
	
	// Model G4M_DETAIL
	oModel:AddFields  ( 'G4M_DETAIL', 'G4L_MASTER', oStruG4M )
	oModel:GetModel   ( 'G4M_DETAIL' ):SetDescription( STR0009 ) // Turismo
	oModel:SetRelation( 'G4M_DETAIL', { { 'G4M_FILIAL', "xFilial( 'G4L' )" }, { 'G4M_CODIGO', 'G4L_CODIGO' } }, G4M->( IndexKey( 1 ) ) )
	
	// Model G4N_DETAIL
	oModel:AddGrid    ( 'G4N_DETAIL' , 'G4L_MASTER' , oStruG4N )
	oModel:GetModel   ( 'G4N_DETAIL' ):SetDescription( STR0010 ) // Grupos de Produtos
	oModel:GetModel   ( 'G4N_DETAIL' ):SetUniqueLine( { 'G4N_GRUPO' } )
	oModel:SetRelation( 'G4N_DETAIL', { { 'G4N_FILIAL', "xFilial( 'G4L' )" }, { 'G4N_CODIGO', 'G4L_CODIGO' } }, G4N->( IndexKey( 1 ) ) )
	
	// Model G3K_DETAIL
	oModel:AddGrid    ( 'G3K_DETAIL', 'G4N_DETAIL', oStruG3K )
	oModel:GetModel   ( 'G3K_DETAIL' ):SetDescription( STR0011 ) // Formas de Pagamentos
	oModel:GetModel   ( 'G3K_DETAIL' ):SetOnlyQuery( .T. )
	oModel:GetModel   ( 'G3K_DETAIL' ):SetOptional( .T. )
	oModel:GetModel   ( 'G3K_DETAIL' ):SetNoInsertLine( .T. )
	oModel:GetModel   ( 'G3K_DETAIL' ):SetNoUpdateLine( .T. )
	oModel:GetModel   ( 'G3K_DETAIL' ):SetNoDeleteLine( .T. )
	oModel:SetRelation( 'G3K_DETAIL', { {'G3K_FILIAL', "xFilial( 'G4N' )" }, {'G3K_CODGRP', 'G4N_GRUPO'} }, G3K->( IndexKey( 1 ) ) )
	
	// Model G4O_RESTR
	oModel:AddGrid    ( 'G4O_RESTR', 'G4L_MASTER', oStruG4O, , { | oModel, nLinha | G4OLinhaOk( oModel, nLinha ) } )
	oModel:GetModel   ( 'G4O_RESTR' ):SetDescription( STR0012 ) // Formas de Pagamentos Restringidas
	oModel:GetModel   ( 'G4O_RESTR' ):SetOptional( .T. )
	oModel:GetModel   ( 'G4O_RESTR' ):SetUniqueLine( { 'G4O_FOP' } )
	oModel:SetRelation( 'G4O_RESTR', { { 'G4O_FILIAL' , "xFilial('G4L')" }, { 'G4O_CODIGO' , 'G4L_CODIGO' }, { 'G4O_TIPEXC', "'1'" } }, G4O->( IndexKey( 1 ) ) )
	
	// Model G4O_ADCION
	oModel:AddGrid    ( 'G4O_ADCION', 'G4L_MASTER', oStruG4O, , { | oModel, nLinha | G4OLinhaOk( oModel, nLinha ) }  )
	oModel:GetModel   ( 'G4O_ADCION' ):SetDescription( STR0013 ) // Formas de Pagamentos Adicionais
	oModel:GetModel   ( 'G4O_ADCION' ):SetOptional( .T. )
	oModel:GetModel   ( 'G4O_ADCION' ):SetUniqueLine( { 'G4O_FOP' } )
	oModel:SetRelation( 'G4O_ADCION', { { 'G4O_FILIAL' , "xFilial( 'G4L' )" } , { 'G4O_CODIGO' , 'G4L_CODIGO' } , { 'G4O_TIPEXC', "'2'" } }, G4O->( IndexKey( 1 ) ) )
	
	// Model G4P_DETAIL
	oModel:AddFields  ( 'G4P_DETAIL', 'G4L_MASTER' , oStruG4P )
	oModel:GetModel   ( 'G4P_DETAIL' ):SetDescription( STR0014 ) // Definicoes de Cobrança
	oModel:SetRelation( 'G4P_DETAIL', { { 'G4P_FILIAL', "xFilial('G4L')" }, { 'G4P_CODIGO', 'G4L_CODIGO' } }, G4P->( IndexKey( 1 ) ) )
	
	// Model G4Q_RGVEND
	oModel:AddGrid    ( 'G4Q_RGVEND', 'G4L_MASTER', oStruG4Q1, , { | oModel, nLinha | G4QLinhaOk( oModel, nLinha ) }  )
	oModel:GetModel   ( 'G4Q_RGVEND' ):SetDescription( STR0015 ) // Obrigatoriedades Item de Venda
	oModel:GetModel   ( 'G4Q_RGVEND' ):SetOptional( .T. )
	oModel:GetModel   ( 'G4Q_RGVEND' ):SetUniqueLine( { 'G4Q_CAMPO' } )
	oModel:SetRelation( 'G4Q_RGVEND', { { 'G4Q_FILIAL', "xFilial('G4L')" }, { 'G4Q_CODIGO', 'G4L_CODIGO' }, { 'G4Q_ENTID', "'1'" } }, G4Q->( IndexKey( 1 ) ) )
	
	// Model G4Q_DOCTO
	oModel:AddGrid    ( 'G4Q_DOCTO', 'G4L_MASTER', oStruG4Q2, , { | oModel, nLinha | G4QLinhaOk( oModel, nLinha ) }   )
	oModel:GetModel   ( 'G4Q_DOCTO' ):SetDescription( STR0016 ) // Obrigatoriedades Documentos
	oModel:GetModel   ( 'G4Q_DOCTO' ):SetOptional( .T. )
	oModel:GetModel   ( 'G4Q_DOCTO' ):SetUniqueLine( { 'G4Q_CAMPO' } )
	oModel:SetRelation( 'G4Q_DOCTO', { { 'G4Q_FILIAL', "xFilial('G4L')" }, { 'G4Q_CODIGO', 'G4L_CODIGO' }, { 'G4Q_ENTID', "'2'" } }, G4Q->( IndexKey( 1 ) ) )
	
	// Model G4Q_PASSAG
	oModel:AddGrid    ( 'G4Q_PASSAG', 'G4L_MASTER', oStruG4Q3, , { | oModel, nLinha | G4QLinhaOk( oModel, nLinha ) }   )
	oModel:GetModel   ( 'G4Q_PASSAG' ):SetDescription( STR0017 ) // Obrigatoriedades Passageiro
	oModel:GetModel   ( 'G4Q_PASSAG' ):SetOptional( .T. )
	oModel:GetModel   ( 'G4Q_PASSAG' ):SetUniqueLine( { 'G4Q_CAMPO' } )
	oModel:SetRelation( 'G4Q_PASSAG', { { 'G4Q_FILIAL', "xFilial( 'G4L' )" }, { 'G4Q_CODIGO', 'G4L_CODIGO' }, { 'G4Q_ENTID', "'3'" } }, G4Q->( IndexKey( 1 ) ) )
	
Return oModel
/*/{Protheus.doc} ViewDef
Função que monta a View do programa.
@author Elton Teodoro Alves
@since 13/05/2015
@version 1.0
@return Objeto Retorno do modelo de interface gráfica
/*/
Static Function ViewDef()
	
	Local	oModel	:=	FWLoadModel( 'TURA018' )
	Local	oStruG3K	:=	FWFormStruct( 2, 'G3K' )
	Local	oStruG4L	:=	FWFormStruct( 2, 'G4L' )
	Local	oStruG4M	:=	FWFormStruct( 2, 'G4M' )
	Local	oStruG4N	:=	FWFormStruct( 2, 'G4N' )
	Local	oStruG4O	:=	FWFormStruct( 2, 'G4O' )
	Local	oStruG4P	:=	FWFormStruct( 2, 'G4P' )
	Local	oStruG4Q1	:=	FWFormStruct( 2, 'G4Q' )
	Local	oStruG4Q2	:=	FWFormStruct( 2, 'G4Q' )
	Local	oStruG4Q3	:=	FWFormStruct( 2, 'G4Q' )
	Local	oView		:=	FWFormView():New()
	Local	aFldsG3K	:=	aClone( oStruG3K:GetFields() )
	Local	nX			:=	0
	
	For nX := 1 To Len( aFldsG3K )
		
		If .Not. AllTrim( aFldsG3K[ nX, 1 ] ) $ 'G3K_CODFOP/G3K_DSCFOP'
			
			oStruG3K:RemoveField( AllTrim( aFldsG3K[ nX, 1 ] ) )
			
		End If
		
	Next nX
	
	oStruG4L:AddGroup( 'CABEC', '', '', 1 )
	oStruG4L:AddGroup( 'TIPOSEG', STR0018, '', 2 ) // Segmento de Negocio
	
	oStruG4L:SetProperty( '*' , MVC_VIEW_GROUP_NUMBER, 'CABEC' )
	
	oStruG4L:SetProperty( 'G4L_CORP'	, MVC_VIEW_GROUP_NUMBER, 'TIPOSEG' )
	oStruG4L:SetProperty( 'G4L_EVENTO'	, MVC_VIEW_GROUP_NUMBER, 'TIPOSEG' )
	oStruG4L:SetProperty( 'G4L_LAZER'	, MVC_VIEW_GROUP_NUMBER, 'TIPOSEG' )
	
	oStruG4Q1:SetProperty( 'G4Q_CAMPO'	, MVC_VIEW_LOOKUP, 'G4QX31' )
	oStruG4Q2:SetProperty( 'G4Q_CAMPO'	, MVC_VIEW_LOOKUP, 'G4QX32' )
	oStruG4Q3:SetProperty( 'G4Q_CAMPO'	, MVC_VIEW_LOOKUP, 'G4QX33' )
	
	oView:SetModel(oModel)
	
	oView:AddField( 'VIEW_G4L_MASTER' , oStruG4L  , 'G4L_MASTER' )
	oView:AddField( 'VIEW_G4M_DETAIL' , oStruG4M  , 'G4M_DETAIL' )
	oView:AddGrid ( 'VIEW_G4N_DETAIL' , oStruG4N  , 'G4N_DETAIL' )
	oView:AddGrid ( 'VIEW_G3K_DETAIL' , oStruG3K  , 'G3K_DETAIL' )
	oView:AddGrid ( 'VIEW_G4O_RESTR'  , oStruG4O  , 'G4O_RESTR'  )
	oView:AddGrid ( 'VIEW_G4O_ADCION' , oStruG4O  , 'G4O_ADCION' )
	oView:AddField( 'VIEW_G4P_DETAIL' , oStruG4P  , 'G4P_DETAIL' )
	oView:AddGrid ( 'VIEW_G4Q_RGVEND' , oStruG4Q1 , 'G4Q_RGVEND' )
	oView:AddGrid ( 'VIEW_G4Q_DOCTO'  , oStruG4Q2 , 'G4Q_DOCTO'  )
	oView:AddGrid ( 'VIEW_G4Q_PASSAG' , oStruG4Q3 , 'G4Q_PASSAG' )
	
	//+--------------------------+
	//|Cabecalho Superior da Tela|
	//+--------------------------+
	oView:CreateHorizontalBox( 'SUPERIOR', 20)
	oView:SetOwnerView( 'VIEW_G4L_MASTER', 'SUPERIOR')
	
	//+------------------------+
	//|Detalhe Inferior da Tela|
	//+------------------------+
	oView:CreateHorizontalBox( 'INFERIOR', 80)
	oView:CreateFolder( 'PASTAS_PRINCIPAL', 'INFERIOR')
	
	//+-----------+
	//|Aba Turismo|
	//+-----------+
	oView:AddSheet( 'PASTAS_PRINCIPAL', 'ABA01', STR0009 ) // Turismo
	oView:CreateHorizontalBox( 'BOX_ABA01', 100, , , 'PASTAS_PRINCIPAL', 'ABA01' )
	oView:SetOwnerView( 'VIEW_G4M_DETAIL', 'BOX_ABA01' )
	
	//+-------------------------+
	//|Aba Definicoes Comerciais|
	//+-------------------------+
	oView:AddSheet( 'PASTAS_PRINCIPAL', 'ABA02', STR0019 ) // Definicoes Comerciais
	
	//+---------------------------------------------+
	//|Detalhe Superior da Aba Definicoes Comerciais|
	//|Grid Grupos de Produto                       |
	//+---------------------------------------------+
	oView:CreateHorizontalBox( 'BOX_ABA02_SUPERIOR', 33 ,,, 'PASTAS_PRINCIPAL' , 'ABA02' )
	oView:SetOwnerView( 'VIEW_G4N_DETAIL' , 'BOX_ABA02_SUPERIOR' )
	oView:EnableTitleView( 'VIEW_G4N_DETAIL', STR0010 ) // Grupos de Produtos
	
	//+---------------------------------------------+
	//|Detalhe do Meio da Aba Definicoes Comerciais |
	//|Grid Formas de Pagamentos Liberadas          |
	//+---------------------------------------------+
	oView:CreateHorizontalBox( 'BOX_ABA02_MEIO', 33 ,,, 'PASTAS_PRINCIPAL' , 'ABA02' )
	oView:SetOwnerView( 'VIEW_G3K_DETAIL' , 'BOX_ABA02_MEIO' )
	oView:EnableTitleView( 'VIEW_G3K_DETAIL', STR0020 ) // Formas de Pagamentos Liberadas
	
	//+---------------------------------------------+
	//|Detalhe Inferior da Aba Definicoes Comerciais|
	//+---------------------------------------------+
	oView:CreateHorizontalBox( 'BOX_ABA02_INFERIOR', 34, , , 'PASTAS_PRINCIPAL', 'ABA02' )
	
	//+------------------------------------------------------+
	//|Detalhe Inferior Esquerdo da Aba Definicoes Comerciais|
	//|Grid Forma de Pagamentos Restringidas                 |
	//+------------------------------------------------------+
	oView:CreateVerticalBox  ( 'BOX_ABA02_INFERIOR_ESQUERDA', 50, 'BOX_ABA02_INFERIOR', , 'PASTAS_PRINCIPAL' , 'ABA02')
	oView:SetOwnerView( 'VIEW_G4O_RESTR', 'BOX_ABA02_INFERIOR_ESQUERDA' )
	oView:EnableTitleView( 'VIEW_G4O_RESTR', STR0012 ) // Formas de Pagamentos Restringidas
	
	//+-----------------------------------------------------+
	//|Detalhe Inferior Direita da Aba Definicoes Comerciais|
	//|Grid Forma de Pagamentos Adcionais                   |
	//+-----------------------------------------------------+
	oView:CreateVerticalBox  ( 'BOX_ABA02_INFERIOR_DIREITA', 50, 'BOX_ABA02_INFERIOR', , 'PASTAS_PRINCIPAL', 'ABA02')
	oView:SetOwnerView( 'VIEW_G4O_ADCION', 'BOX_ABA02_INFERIOR_DIREITA' )
	oView:EnableTitleView( 'VIEW_G4O_ADCION', STR0013 ) // Formas de Pagamentos Adicionais
	
	//+-------------------------------------+
	//|Aba Definicoes Definicoes de Cobranca|
	//+-------------------------------------+
	oView:AddSheet( 'PASTAS_PRINCIPAL', 'ABA03', STR0014 ) // Definicoes de Cobranca
	oView:CreateHorizontalBox( 'BOX_ABA03', 100, , , 'PASTAS_PRINCIPAL', 'ABA03' )
	oView:SetOwnerView( 'VIEW_G4P_DETAIL', 'BOX_ABA03' )
	
	//+-------------------+
	//|Aba Obrigatoriedade|
	//+-------------------+
	oView:AddSheet( 'PASTAS_PRINCIPAL', 'ABA04', STR0021 ) // Obrigatoriedades
	oView:CreateHorizontalBox( 'BOX_ABA04', 100, , , 'PASTAS_PRINCIPAL', 'ABA04' )
	
	//+---------------------------------------------+
	//|Definicao da Sub-Abas na Aba Obrigatoriedades|
	//+---------------------------------------------+
	oView:CreateFolder( 'PASTAS', 'BOX_ABA04')
	
	//+-------------------------+
	//|Sub-Aba Item de Venda|
	//+-------------------------+
	oView:AddSheet( 'PASTAS', 'ABA0401', STR0022 ) // Item de Venda
	oView:CreateHorizontalBox('BOX_ABA0401', 100, , , 'PASTAS', 'ABA0401' )
	oView:SetOwnerView( 'VIEW_G4Q_RGVEND', 'BOX_ABA0401' )
	
	//+-----------------+
	//|Sub-Aba Documento|
	//+-----------------+
	oView:AddSheet( 'PASTAS', 'ABA0402', STR0023 ) // Documento
	oView:CreateHorizontalBox( 'BOX_ABA0402' , 100 ,,, 'PASTAS' , 'ABA0402' )
	oView:SetOwnerView( 'VIEW_G4Q_DOCTO' , 'BOX_ABA0402' )
	
	//+------------------+
	//|Sub-Aba Passageiro|
	//+------------------+
	oView:AddSheet( 'PASTAS', 'ABA0403', STR0024 ) // Passageiro
	oView:CreateHorizontalBox( 'BOX_ABA0403' , 100, , , 'PASTAS', 'ABA0403' )
	oView:SetOwnerView( 'VIEW_G4Q_PASSAG', 'BOX_ABA0403' )
	
Return oView
/*/{Protheus.doc} G4OLinhaOk
Função utilizada na validadação da linha dos modelos de dados G4O_ADCION e G4O_RESTR
Verifica a seguinte regra:
- A FOP informada na Grid G4O_ADCION não ser repetida na Grid G4O_RESTR
- A FOP informada na Grid G4O_RESTR não ser repetida na Grid G4O_ADCION
@author Elton Teodoro Alves
@since 13/05/2015
@version 1.0
@param oModel, objeto, Modelo de dados da Grid
@param nLinha, numérico, Linha Posicionada na Grid
@return Logico Indica se a linha está diacordo ou não com a validação
/*/
Static Function G4OLinhaOk( oModel , nLinha )
	
	Local	lRet			:=	.T.
	Local	oModMaster	:=	FwModelActive()
	Local	cIdModel		:=	oModel:GetId()
	Local	oOtherMod		:=	oModMaster:GetModel( If( cIdModel == 'G4O_RESTR' , 'G4O_ADCION' , 'G4O_RESTR' ) )
	Local	cFop			:=	oModel:GetValue( 'G4O_FOP' , oModel:nLine )
	Local	nX			:=	0
	
	For nX := 1 To oOtherMod:Length( .T. )
		
		If oOtherMod:GetValue( 'G4O_FOP' , nX) == cFop
			
			Help( ,, 'Help',, STR0028 + ' ' + oOtherMod:GetDescription() + '.', 1, 0 ) // Forma de Pagamento já informada em
			
			lRet	:=	.F.
			
			Exit
			
		End If
		
	Next nX
	
Return lRet
/*/{Protheus.doc} G4QLinhaOk
Função utilizada na validadação da linha dos modelos de dados G4Q_RGVEND, G4Q_DOCTO e G4Q_PASSAG
Verifica a seguinte regra:
- Se o Model for G4Q_RGVEND então corresponde a Aba Item de Venda então os campos informados devem pertencer somente a tabela G3Q
- Se o Model G4Q_DOCTO então corresponde a Aba Documento então os campos informados devem pertencer somente a tabela G3R
- Se o Model G4Q_PASSAG então corresponde a Aba Passageiros então os campos informados devem pertencer somente a tabela G3S
@author Elton Teodoro Alves
@since 13/05/2015
@version 1.0admin
@param oModel, objeto, Modelo de dados da Grid
@param nLinha, numérico, Linha Posicionada na Grid
@return Logico Indica se a linha está diacordo ou não com a validação
/*/
Static Function G4QLinhaOk( oModel, nLinha )
	
	Local	lRet		:=	.T.
	Local	cCampo	:=	oModel:GetValue( 'G4Q_CAMPO' , nLinha)
	Local	cIdModel	:=	oModel:GetId()
	Local	cAlias	:=	''
	Local	aAlias	:=	{ 'G3Q', 'G3R', 'G3S' }
	
	If At( '_' , cCampo ) == 3
		
		cAlias	:=	'S' + SubStr( cCampo, 1, 2 )
		
	Else
		
		cAlias	:=	SubStr( cCampo, 1, 3 )
		
	End If
	
	If cAlias # aAlias[ 1 ] .And. cIdModel == 'G4Q_RGVEND'
		
		Help( ,, 'Help',, 'Informar Somente Campos da Tabela ' + aAlias[ 1 ] + '.', 1, 0 )
		
		lRet		:=	.F.
		
	ElseIf  cAlias # aAlias[ 2 ] .And. cIdModel == 'G4Q_DOCTO'
		
		Help( ,, 'Help',, 'Informar Somente Campos da Tabela ' + aAlias[ 2 ] + '.', 1, 0 )
		
		lRet		:=	.F.
		
	ElseIf  cAlias # aAlias[ 3 ] .And. cIdModel == 'G4Q_PASSAG'
		
		Help( ,, 'Help',, 'Informar Somente Campos da Tabela ' + aAlias[ 3 ] + '.', 1, 0 )
		
		lRet		:=	.F.
		
	End If
	
Return lRet
/*/{Protheus.doc} TudoOk
Validação de todo cadastro de Complemento de Cliente
- Verifica se pelo menos um Tipo de Segmento foi informado
- Verifica se algum dos Tipos de Segmento seleciona já foi
implementado em outro cadastro de complemento deste mesmo cliente
@author Elton Teodoro Alves
@since 13/05/2015
@version 1.0
@param oModel, objeto, Modelo de Dados
@return Logico Retorno da validação do modelo de dados
/*/
Static Function TudoOk( oModel )
	
	Local	lRet			:=	.T.
	Local	nOperation	:=	oModel:GetOperation()
	Local	aArea		:=	GetArea()
	Local	cAlias		:=	GetNextAlias()
	Local	cCodigo		:=	oModel:GetModel( 'G4L_MASTER' ):GetValue( 'G4L_CODIGO' )
	Local	cCliente		:=	oModel:GetModel( 'G4L_MASTER' ):GetValue( 'G4L_CLIENT' )
	Local	cLoja		:=	oModel:GetModel( 'G4L_MASTER' ):GetValue( 'G4L_LOJA' )
	Local	lCorp		:=	.F.
	Local	lEvento		:=	.F.
	Local	lLazer		:=	.F.
	
	If cValToChar( nOperation ) $ '34'
		
		If ! (	oModel:GetModel( 'G4L_MASTER' ):GetValue( 'G4L_CORP' ) .Or.;
				oModel:GetModel( 'G4L_MASTER' ):GetValue( 'G4L_EVENTO' ) .Or.;
				oModel:GetModel( 'G4L_MASTER' ):GetValue( 'G4L_LAZER' ) )
			
			Help( ,, 'Help',, STR0029, 1, 0 ) // Pelo menos um segmento de negócio deve ser selecionado.
			
			lRet		:=	.F.
			
		Else
			
			BeginSQL Alias cAlias
				
				COLUMN G4L_CORP		AS LOGICAL
				COLUMN G4L_EVENTO	AS LOGICAL
				COLUMN G4L_LAZER	AS LOGICAL
				
				SELECT G4L.G4L_CODIGO, G4L.G4L_CORP, G4L.G4L_EVENTO, G4L.G4L_LAZER
				FROM %Table:G4L% G4L
				WHERE G4L_FILIAL = %xFilial:G4L%
				AND G4L_CODIGO <> %Exp:cCodigo%
				AND G4L_CLIENT = %Exp:cCliente%
				AND G4L_LOJA = %Exp:cLoja%
				AND %NotDel%
				
			EndSQL
			
			Do While !(cAlias)->(EOF())
				
				IIf( ( cAlias )->G4L_CORP	, lCorp		:=	.T.	,	)
				IIf( ( cAlias )->G4L_EVENTO	, lEvento	:=	.T.	,	)
				IIf( ( cAlias )->G4L_LAZER	, lLazer	:=	.T.	,	)
				
				(cAlias)->(DbSkip())
				
			End Do
			
			If oModel:GetModel( 'G4L_MASTER' ):GetValue( 'G4L_CORP' ) .And. lCorp
				
				Help( ,, 'Help',, STR0030, 1, 0 ) // Segmento Corporativo já implementado para este cliente.
				
				lRet		:=	.F.
				
			End If
			
			If oModel:GetModel( 'G4L_MASTER' ):GetValue( 'G4L_EVENTO' ) .And. lEvento
				
				Help( ,, 'Help',, STR0031, 1, 0 ) // Segmento Evento já implementado para este cliente.
				
				lRet		:=	.F.
				
			End If
			
			If oModel:GetModel( 'G4L_MASTER' ):GetValue( 'G4L_LAZER' ) .And. lLazer
				
				Help( ,, 'Help',, STR0032, 1, 0 ) // Segmento Lazer já implementado para este cliente.
				
				lRet		:=	.F.
				
			End If
			
			(cAlias)->(DbCloseArea())
			
			RestArea(aArea)
			
		End If
		
	ElseIf cValToChar( nOperation ) == '5'
		
		lRet	:=	ApMsgNoYes( STR0025 +; // Ao Excluir o complemento também serão excluídos todas as definições comerciais e regras de obrigatoriedades.
		Chr(13) + Chr(10) + Chr(13) + Chr(10) + ;
			STR0026 ,; // Deseja Confirmar a exclusão ?
		STR0027 )  // Exclusão - Complemento de Cliente
		
		Help( ,, 'Help',, STR0033, 1, 0 ) // Este Complemento de Cliente não será excluído.
		
	End If
	
Return lRet
/*/{Protheus.doc} TA018LoadFop
Função utilizada no gatilho do campo G4N_GRUPO para preencher o modelo de dados do Grid G3K_DETAIL
com as FOP´s amarradas ao Grupo de Produtos informado neste campo.
@author Elton Teodoro Alves
@since 13/05/2015
@version 1.0
@param cGrupo, Caracter, Código do Grupo de Produtos
/*/
Function TA018LoadFop( cGrupo )
	
	Local	oModel		:=	FwModelActive()
	Local	oView		:=	FwViewActive()
	Local	oModelG3k	:=	oModel:GetModel( 'G3K_DETAIL' )
	Local	nX			:=	0
	Local	nRegistros	:=	0
	Local	aArea		:=	GetArea()
	Local	cAlias		:=	'G3K'
	
	DbSelectArea( cAlias )
	DbSetOrder( 1 )
	
	If oModelG3k:Length() > 1
		
		For nX := oModelG3k:Length() To 2 Step -1
			
			oModelG3k	:GoLine(nX)
			oModelG3k	:DeleteLine( .T. , .T. )
			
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
	
	oModelG3k	:GoLine( 1 )
	oView:Refresh( 'VIEW_G3K_DETAIL' )
	
Return