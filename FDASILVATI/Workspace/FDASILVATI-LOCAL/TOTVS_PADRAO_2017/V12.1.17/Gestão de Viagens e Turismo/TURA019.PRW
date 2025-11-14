#INCLUDE 'TOTVS.CH'
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'TURA019.CH'

//---------------------------------------------------------------------------------
/*/{Protheus.doc} TURA019

Função que executa a manutenção no cadastro de Complemento de Fornecedores.

@sample	TURA019()
@author 	Elton Teodoro Alves
@since 		13/05/2015
@version 	12.1.4
/*/
//---------------------------------------------------------------------------------
Function TURA019()
	
Local oBrowse := FwMBrowse():New()

oBrowse:SetAlias( 'G4R' )
oBrowse:SetDescription( STR0017 )   // "Cadastro de Complemento de Fornecedor"
oBrowse:Activate()
	
Return

//---------------------------------------------------------------------------------
/*/{Protheus.doc} MenuDef

Rotina responsável pela criação do menu

@Sample		MenuDef()
@return		aRotina: array com os itens do menu
@author		Veronica de Almeida
@since		17/09/2015
@version	12.1.4
/*/
//---------------------------------------------------------------------------------
Static Function MenuDef()
	
Local aRotina := {}

ADD OPTION aRotina Title STR0001	ACTION 'PesqBrw'			OPERATION 1 ACCESS 0 // Pesquisar
ADD OPTION aRotina Title STR0002	ACTION 'VIEWDEF.TURA019'	OPERATION 2 ACCESS 0 // Visualizar
ADD OPTION aRotina Title STR0003	ACTION 'VIEWDEF.TURA019'	OPERATION 3 ACCESS 0 // Incluir
ADD OPTION aRotina Title STR0004	ACTION 'VIEWDEF.TURA019'	OPERATION 4 ACCESS 0 // Alterar
ADD OPTION aRotina Title STR0005	ACTION 'VIEWDEF.TURA019'	OPERATION 5 ACCESS 0 // Excluir
ADD OPTION aRotina Title STR0006	ACTION 'VIEWDEF.TURA019'	OPERATION 8 ACCESS 0 // Imprimir
ADD OPTION aRotina Title STR0007	ACTION 'VIEWDEF.TURA019'	OPERATION 9 ACCESS 0 // Copiar
	
Return aRotina

//---------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef

Rotina responsável pela definição do modelo de negócio.

@sample	ModelDef()
@return	oModel: objeto do modelo
@author 	Elton Teodoro Alves
@since 		13/05/2015
@version 	12.1.4
/*/
//---------------------------------------------------------------------------------
Static Function ModelDef()
	
Local oModel     := MpFormModel():New( 'TURA019', /*bPreValidacao*/, { |oModel| TA19TOK( oModel ) }/*bPosValidacao*/, /*bCommit*/, /*bCancel*/)
Local oStruG3K   := FWFormStruct( 1, 'G3K' )
Local oStruG4R   := FWFormStruct( 1, 'G4R' )
Local oStruG4S   := FWFormStruct( 1, 'G4S' )
Local oStruG4T   := FWFormStruct( 1, 'G4T' )
Local oStruG4UE  := FWFormStruct( 1, 'G4U' )
Local oStruG4UA  := FWFormStruct( 1, 'G4U' )
Local oStruG4V   := FWFormStruct( 1, 'G4V' )
Local oStruG8L   := FWFormStruct( 1, 'G8L' )
Local aRelG4UE   := {{'G4U_FILIAL', 'xFilial( "G4R" )'}, {'G4U_FORNEC', 'G4R_FORNEC'}, {'G4U_LOJA', 'G4R_LOJA'}, {'G4U_CODGRP', 'G4T_GRUPO'}, {'G4U_TIPEXC', "'1'"}}
Local aRelG4UA   := {{'G4U_FILIAL', 'xFilial( "G4R" )'}, {'G4U_FORNEC', 'G4R_FORNEC'}, {'G4U_LOJA', 'G4R_LOJA'}, {'G4U_CODGRP', 'G4T_GRUPO'}, {'G4U_TIPEXC', "'2'"}}
Local bLnPostG4T := { | oModel, nLinha | TA019LNG4T( oModel, nLinha ) } 

oStruG4UE:SetProperty( 'G4U_FOP', MODEL_FIELD_VALID	, { || ExistCpo("G3N", oModel:GetValue('G4U_RESTR','G4U_FOP')) .And. TA019VLDFOP(M->G4U_FOP, oModel:GetModel('G4U_RESTR'))})
oStruG4UA:SetProperty( 'G4U_FOP', MODEL_FIELD_VALID	, { || ExistCpo("G3N", oModel:GetValue('G4U_ADCION','G4U_FOP')) .And. TA019VLDFOP(M->G4U_FOP, oModel:GetModel('G4U_ADCION'))})

oStruG3K:SetProperty( '*'			, MODEL_FIELD_OBRIGAT, .F. )
oStruG3K:SetProperty( '*'			, MODEL_FIELD_VALID	, { || AllWaysTrue() } )
oStruG3K:SetProperty( 'G3K_DSCFOP'	, MODEL_FIELD_INIT	, { || Posicione( 'G3N', 1, xFilial('G3N') + G3K->G3K_CODFOP, 'G3N_DESCR' ) } )

oStruG4UE:SetProperty('G4U_DESTIN'	, MODEL_FIELD_INIT	, { || ""  } )
oStruG4UE:SetProperty('G4U_TIPCLI'	, MODEL_FIELD_INIT	, { || ""  } )
oStruG4UE:SetProperty('G4U_TIPEXC'	, MODEL_FIELD_INIT	, { || "1" } )

oStruG4UA:SetProperty('G4U_DESTIN'	, MODEL_FIELD_INIT	, { || "3" } )
oStruG4UA:SetProperty('G4U_DESTIN' , MODEL_FIELD_OBRIGAT, .T. )
oStruG4UA:SetProperty('G4U_TIPCLI'	, MODEL_FIELD_INIT	, { || "3" } )
oStruG4UA:SetProperty('G4U_TIPCLI'	, MODEL_FIELD_OBRIGAT, .T. )
oStruG4UA:SetProperty('G4U_TIPEXC'	, MODEL_FIELD_INIT	, { || "2" } )

//----------------------------------------------------------------------------------
// PRINCIPAL - COMPLEMENTO DE FORNECEDORES
//----------------------------------------------------------------------------------
oModel:AddFields( 'G4R_MASTER', , oStruG4R )
oModel:GetModel ( 'G4R_MASTER' ):SetDescription( STR0008 ) // "Complemento de Fornecedores"

//----------------------------------------------------------------------------------
// ABA TURISMO
//----------------------------------------------------------------------------------
oModel:AddFields  ( 'G4S_DETAIL', 'G4R_MASTER', oStruG4S )
oModel:GetModel   ( 'G4S_DETAIL' ):SetDescription( STR0009 ) // "Turismo"
oModel:SetRelation( 'G4S_DETAIL', { { 'G4S_FILIAL', "xFilial('G4S')" }, { 'G4S_FORNEC', 'G4R_FORNEC' }, { 'G4S_LOJA', 'G4R_LOJA' } }, G4S->( IndexKey( 1 ) ) )

//-------------------
// GRUPOS DE PRODUTOS
//-------------------
oModel:AddGrid ( 'G4T_DETAIL', 'G4R_MASTER', oStruG4T, /*bLinePre*/, bLnPostG4T/*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*BLoad*/ )

oModel:GetModel   ( 'G4T_DETAIL' ):SetDescription( STR0010 ) // "Grupos de Produtos"
oModel:GetModel   ( 'G4T_DETAIL' ):SetUniqueLine( { 'G4T_GRUPO' } )
oModel:SetRelation( 'G4T_DETAIL', { { 'G4T_FILIAL', "xFilial( 'G4R' )" }, { 'G4T_FORNEC', 'G4R_FORNEC' }, { 'G4T_LOJA', 'G4R_LOJA' } }, G4T->( IndexKey( 1 ) ) )

//-----------------------------------------
// FORMAS DE PAGAMENTO X GRUPOS DE PRODUTOS
//-----------------------------------------
oModel:AddGrid    ( 'G3K_DETAIL', 'G4T_DETAIL', oStruG3K, /*bLinePre*/, /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*bLoad*/)
oModel:GetModel   ( 'G3K_DETAIL' ):SetDescription( STR0011 ) // "Formas de Pagamentos"

oModel:GetModel   ( 'G3K_DETAIL' ):SetOnlyQuery( .T. )
oModel:GetModel   ( 'G3K_DETAIL' ):SetOptional( .T. )
oModel:GetModel   ( 'G3K_DETAIL' ):SetNoInsertLine( .T. )
oModel:GetModel   ( 'G3K_DETAIL' ):SetNoUpdateLine( .T. )
oModel:GetModel   ( 'G3K_DETAIL' ):SetNoDeleteLine( .T. )
oModel:SetRelation( 'G3K_DETAIL', { { 'G3K_FILIAL', 'xFilial( "G4T" )' }, { 'G3K_CODGRP', 'G4T_GRUPO' } }, G3K->( IndexKey( 1 ) ) )

//------------------------------------------------------
// FORMAS DE PAGAMENTO RESTRINGIDAS X GRUPOS DE PRODUTOS
//------------------------------------------------------
oModel:AddGrid    ( 'G4U_RESTR', 'G4T_DETAIL', oStruG4UE, /*bLinePre*/, /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*BLoad*/ )
oModel:GetModel   ( 'G4U_RESTR' ):SetDescription( STR0012 ) // "Formas de Pagamentos Restringidas"
oModel:GetModel   ( 'G4U_RESTR' ):SetOptional( .T. )
oModel:GetModel   ( 'G4U_RESTR' ):SetUniqueLine( { 'G4U_FOP' } )
oModel:SetRelation( 'G4U_RESTR', aRelG4UE, G4U->( IndexKey( 1 ) ) )

//----------------------------------------------------
// FORMAS DE PAGAMENTO ACIDIONAIS X GRUPOS DE PRODUTOS
//----------------------------------------------------
oModel:AddGrid    ( 'G4U_ADCION', 'G4T_DETAIL', oStruG4UA, /*bLinePre*/, /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*BLoad*/ )
oModel:GetModel   ( 'G4U_ADCION' ):SetDescription( STR0013 ) // "Formas de Pagamentos Adicionais"
oModel:GetModel   ( 'G4U_ADCION' ):SetOptional( .T. )
oModel:GetModel   ( 'G4U_ADCION' ):SetUniqueLine( { 'G4U_FOP' } )
oModel:SetRelation( 'G4U_ADCION', aRelG4UA, G4U->( IndexKey( 1 ) ) )

//----------------------------------------------------------------------------------
// ABA - DEFINIÇÕES DE COBRANÇA
//----------------------------------------------------------------------------------
oModel:AddFields  ( 'G4V_DETAIL', 'G4R_MASTER', oStruG4V )
oModel:GetModel   ( 'G4V_DETAIL' ):SetDescription( STR0014 ) // Definicoes de Cobranca
oModel:SetRelation( 'G4V_DETAIL', { { 'G4V_FILIAL', "xFilial( 'G4R' )" }, { 'G4V_FORNEC', 'G4R_FORNEC' }, { 'G4V_LOJA', 'G4R_LOJA' } }, G4V->( IndexKey( 1 ) ) )

// Model G8L_DETAIL // Marcelo Cardoso Barbosa 11/09/2015
oModel:AddGrid    ( 'G8L_DETAIL', 'G4R_MASTER', oStruG8L )
oModel:GetModel   ( 'G8L_DETAIL' ):SetDescription( STR0021 ) // Cadeia GDS
oModel:GetModel   ( 'G8L_DETAIL' ):SetUniqueLine( { 'G8L_CODSIS' ,'G8L_CODGDS'} )
oModel:GetModel   ( 'G8L_DETAIL' ):SetOptional( .T. )
oModel:SetRelation( 'G8L_DETAIL', { { 'G8L_FILIAL', "xFilial( 'G4R' )" }, { 'G8L_FORNEC', 'G4R_FORNEC' }, { 'G8L_LOJA', 'G4R_LOJA' } }, G8L->( IndexKey( 1 ) ) )
	
Return oModel

//---------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef

Rotina responsável pela criação do modelo de interface com o usuário.

@sample	ViewDef()
@return	oView: objeto do modelo de interface
@author 	Elton Teodoro Alves
@since 		13/05/2015
@version 	12.1.4
/*/
//---------------------------------------------------------------------------------
Static Function ViewDef()
	
Local	oModel		:=	FWLoadModel( 'TURA019' )
Local	oStruG3K	:=	FWFormStruct( 2, 'G3K' )
Local	oStruG4R	:=	FWFormStruct( 2, 'G4R' )
Local	oStruG4S	:=	FWFormStruct( 2, 'G4S' )
Local	oStruG4T	:=	FWFormStruct( 2, 'G4T' )
Local	oStruG4UE	:=	FWFormStruct( 2, 'G4U' )
Local	oStruG4UA	:=	FWFormStruct( 2, 'G4U' )
Local	oStruG4V	:=	FWFormStruct( 2, 'G4V' )
Local	oStruG8L	:=	FWFormStruct( 2, 'G8L' ) // Marcelo Cardoso Barbosa 11/09/2015 
Local	oView		:=	FWFormView():New()
Local	aFldsG3K	:=	aClone( oStruG3K:GetFields() )
Local	nX			:=	0

For nX := 1 To Len( aFldsG3K )
	If AllTrim( aFldsG3K[ nX, 1 ] ) $ 'G3K_CODGRP'
		oStruG3K:RemoveField( AllTrim( aFldsG3K[ nX, 1 ] ) )
	End If
Next nX

oStruG4UE:SetProperty('G4U_FOP'   , MVC_VIEW_LOOKUP   , "G3KG4U")
oStruG4UE:SetProperty('G4U_DESTIN', MVC_VIEW_CANCHANGE, .F.)
oStruG4UE:SetProperty('G4U_TIPCLI', MVC_VIEW_CANCHANGE, .F.)
oStruG4UE:SetProperty('G4U_TIPEXC', MVC_VIEW_CANCHANGE, .F.)

oStruG4UA:SetProperty('G4U_FOP'   , MVC_VIEW_LOOKUP   , "G3N")
oStruG4UA:SetProperty('G4U_TIPEXC', MVC_VIEW_CANCHANGE, .F.)

oStruG4S:AddGroup( 'CABEC', '', '', 1 )
oStruG4S:AddGroup( 'DEPRESERV', STR0015, '', 2 ) // "Departamento de Reserva"

oStruG4S:SetProperty( '*'        , MVC_VIEW_GROUP_NUMBER, 'CABEC' )
oStruG4S:SetProperty( 'G4S_FONE' , MVC_VIEW_GROUP_NUMBER, 'DEPRESERV' )
oStruG4S:SetProperty( 'G4S_FAX'  , MVC_VIEW_GROUP_NUMBER, 'DEPRESERV' )
oStruG4S:SetProperty( 'G4S_EMAIL', MVC_VIEW_GROUP_NUMBER, 'DEPRESERV' )

oView:SetModel(oModel)

oView:AddField( 'VIEW_G4R_MASTER' , oStruG4R ,  'G4R_MASTER' )
oView:AddField( 'VIEW_G4S_DETAIL' , oStruG4S ,  'G4S_DETAIL' )
oView:AddGrid ( 'VIEW_G4T_DETAIL' , oStruG4T ,  'G4T_DETAIL' )
oView:AddGrid ( 'VIEW_G3K_DETAIL' , oStruG3K ,  'G3K_DETAIL' )
oView:AddGrid ( 'VIEW_G4U_RESTR'  , oStruG4UE,  'G4U_RESTR'  )
oView:AddGrid ( 'VIEW_G4U_ADCION' , oStruG4UA,  'G4U_ADCION' )
oView:AddField( 'VIEW_G4V_DETAIL' , oStruG4V ,  'G4V_DETAIL' )
oView:AddGrid ( 'VIEW_G8L_DETAIL' , oStruG8L ,  'G8L_DETAIL' ) // Marcelo Cardoso Barbosa 11/09/2015 

//+--------------------------+
//|Cabecalho Superior da Tela|
//+--------------------------+
oView:CreateHorizontalBox( 'SUPERIOR', 10)
oView:SetOwnerView( 'VIEW_G4R_MASTER', 'SUPERIOR')

//+------------------------+
//|Detalhe Inferior da Tela|
//+------------------------+
oView:CreateHorizontalBox( 'INFERIOR', 90)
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
oView:CreateHorizontalBox( 'BOX_ABA02_SUPERIOR', 34 , , , 'PASTAS_PRINCIPAL', 'ABA02' )
oView:SetOwnerView( 'VIEW_G4T_DETAIL' , 'BOX_ABA02_SUPERIOR' )
oView:EnableTitleView( 'VIEW_G4T_DETAIL', STR0010 ) // Grupos de Produtos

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
oView:CreateHorizontalBox( 'BOX_ABA02_INFERIOR', 33 , , , 'PASTAS_PRINCIPAL', 'ABA02' )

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

//+--------------+
//|Aba Cadeia GDS| // Marcelo Cardoso Barbosa 11/09/2015 
//+--------------+
oView:AddSheet( 'PASTAS_PRINCIPAL', 'ABA04', 'Cadeia GDS' )
oView:CreateHorizontalBox( 'BOX_ABA04', 100, , , 'PASTAS_PRINCIPAL', 'ABA04' )
oView:SetOwnerView( 'VIEW_G8L_DETAIL' , 'BOX_ABA04' )

Return oView

//---------------------------------------------------------------------------------
/*/{Protheus.doc} TA019LNG4T

Função utilizada na validadação das linhas do GRID G4T_DETAIL.
Caso o campo Reembolso tiver valor 1 (sim), obriga preenchimento dos campos:
Prazo de Reebolso (G4T_PRAZO) e Tipo Prazo (G4T_TIPO)

@sample	TA019LNG4T(oModel,nLinha)
@param 		oModel: objeto do modelo de dados da Grid
@param 		nLinha: número da linha posicionada na Grid
@return 	lRet: indica se a linha está válida (.T.) ou não (.F.)
@author 	Elton Teodoro Alves
@since 		13/05/2015
@version 	12.1.4
/*/
//---------------------------------------------------------------------------------
Static Function TA019LNG4T( oModel , nLinha )

Local aArea    := GetArea()
Local aAreaG3K := G3K->(GetArea())
Local lRet     := .T.
Local oMdl     := oModel:GetModel()
Local oMdlAdc  := oMdl:GetModel('G4U_ADCION')
Local nX, nCont:= 0 

If oModel:GetValue( 'G4T_REEMB' , nLinha) == '1' .And.;
  (oModel:GetValue( 'G4T_PRAZO' , nLinha) == 0 .Or.;
	Empty(oModel:GetValue( 'G4T_TIPO' , nLinha)))

	Help('TURA019', 1, STR0022, , STR0019, 1, 0) // "Atenção"	// "Informe o Prazo e/ou Tipo de Prazo de Reembolso."
	lRet := .F.
Else
	// validar se o Grupo possui FOP relacionadas ou se tem, pelo menos, uma FOP Adicionada 
	G3K->(DbSetOrder( 1 ))
	If !G3K->(DbSeek( xFilial( 'G3K' ) + oModel:GetValue( 'G4T_GRUPO' , nLinha))) .And. oMdlAdc:IsEmpty() .And. Empty(oMdlAdc:GetValue('G4U_FOP'))
		Help('TURA019', 1, STR0022, , STR0025, 1, 0) // "Atenção"	// "Grupo de Produto não possui Formas de Pagamento Liberada ou Adicionada."
		lRet := .F.
	EndIf
End If

RestArea( aAreaG3K )
RestArea( aArea )

Return lRet

//---------------------------------------------------------------------------------
/*/{Protheus.doc} TA019LDFOP

Função utilizada no gatilho do campo G4T_GRUPO para preencher o modelo de dados do Grid G3K_DETAIL
com as FOP´s amarradas ao Grupo de Produtos informado neste campo.

@sample	TA019LDFOP(cGrupo)
@param 		cGrupo: código do Grupo de Produtos
@author 	Elton Teodoro Alves
@since 		13/05/2015
@version 	12.1.4
/*/
//---------------------------------------------------------------------------------
Function TA019LDFOP( cGrupo )

Local oModel		:= FwModelActive()
Local oView		:= FwViewActive()
Local oModelG3K	:= oModel:GetModel( 'G3K_DETAIL' )
Local aArea		:= GetArea()
Local aAreaG3K	:= G3K->(GetArea())
Local cAlias		:= 'G3K'
Local lFirstLine	:= .T.
Local nX			:= 0

If oModelG3K:Length() > 1
	For nX := oModelG3K:Length() To 2 Step -1
		oModelG3K:GoLine(nX)
		oModelG3K:DeleteLine( .T. , .T. )
	Next nX
End If

oModelG3K:SetNoInsertLine( .F. )
oModelG3K:SetNoUpdateLine( .F. )
oModelG3K:SetNoDeleteLine( .F. )

oModelG3K:ClearField('G3K_FILIAL', 1, .T.)
oModelG3K:ClearField('G3K_CODGRP', 1, .T.)
oModelG3K:ClearField('G3K_CODFOP', 1, .T.)
oModelG3K:ClearField('G3K_DSCFOP', 1, .T.)
oModelG3K:ClearField('G3K_DEST'  , 1, .T.)
oModelG3K:ClearField('G3K_PESSOA', 1, .T.)

G3K->(DbSetOrder( 1 ))

//+------------------------------------------------------------------------------------
// Altera propriedades do modelo para permitir carregamento das Condições de Pagamentos
// amarradas ao grupo inserido pelo usuário
//+------------------------------------------------------------------------------------
If G3K->(DbSeek( xFilial( cAlias ) + cGrupo ))

	//+-------------------------------------------------------------------------------
	// Carrega manualmente as condições de pagamento pré amarradas ao Grupo de Produto
	//+-------------------------------------------------------------------------------
	Do While xFilial(cAlias) + cGrupo == G3K->G3K_FILIAL + G3K->G3K_CODGRP

		//+-----------------------------------------------------
		// Apenas altera conteúdo se for primeira linha inserida
		//+-----------------------------------------------------
		IIF(lFirstLine, lFirstLine := .F., oModelG3k:AddLine())

		oModelG3k:SetValue( 'G3K_FILIAL',	G3K->G3K_FILIAL )
		oModelG3k:SetValue( 'G3K_CODGRP',	G3K->G3K_CODGRP )
		oModelG3k:SetValue( 'G3K_CODFOP',	G3K->G3K_CODFOP )
		oModelG3k:SetValue( 'G3K_DSCFOP',	Posicione( 'G3N', 1, xFilial('G3N') + G3K->G3K_CODFOP, 'G3N_DESCR' ) )
		oModelG3k:SetValue( 'G3K_DEST'  ,	G3K->G3K_DEST )
		oModelG3k:SetValue( 'G3K_PESSOA',	G3K->G3K_PESSOA )
		G3K->(DbSkip())
	End Do

End If

//+------------------------------------------------------------------------------------
// Restaura propriedades do modelo para não permitir alteração do usuário
//+------------------------------------------------------------------------------------
oModelG3k:SetNoInsertLine( .T. )
oModelG3k:SetNoUpdateLine( .T. )
oModelG3k:SetNoDeleteLine( .T. )

RestArea( aAreaG3K )
RestArea( aArea )

oModelG3k:GoLine( 1 )
oView:Refresh( 'VIEW_G3K_DETAIL' )

Return

//---------------------------------------------------------------------------------
/*/{Protheus.doc} TA019VLDFOP

Função utilizada na validadação da linha dos modelos de dados G4U_ADCION e G4U_RESTR
Verifica a seguinte regra:
- A FOP informada na Grid G4U_ADCION não pode ser repetida na Grid G4U_RESTR
- A FOP informada na Grid G4U_RESTR  não pode ser repetida na Grid G4U_ADCION
- A FOP informada na Grid G4U_RESTR  deve estar contida na Grid de G3K_DETAIL 

@sample	TA019VLDFOP(oModel,nLinha)
@param 		oModel: objeto do modelo de dados da Grid
@param 		nLinha: número da linha posicionada na Grid
@return 	lRet: indica se a linha está válida (.T.) ou não (.F.)
@author 	Elton Teodoro Alves
@since 		13/05/2015
@version 	12.1.4
/*/
//---------------------------------------------------------------------------------
Function TA019VLDFOP( cCodFop, oModel )

Local lRet			:= .T.
Local oModMaster	:= FwModelActive()
Local oModelG3K	:= oModMaster:GetModel('G3K_DETAIL')
Local nLine		:= 0
Local cIdModel	:= oModel:GetId()
Local cFop			:= oModel:GetValue( 'G4U_FOP' )
Local cCodGrp		:= oModelG3K:GetValue( 'G3K_CODGRP'  )
Local lExist		:= .F.

For nLine := 1 To oModelG3K:Length( .T. )
	If oModelG3K:GetValue( 'G3K_CODFOP' , nLine) == cFop
		lExist := .T.
		Exit
	End If
Next nLine

If cIdModel == 'G4U_RESTR'
	If !lExist
		lRet := .F.
		Help('TURA019', 1, STR0022, , I18N(STR0023, {cFop, cCodGrp}) , 1, 0 )	// "Atenção"	// "Forma de Pagamento Restringida: #1 não está associada ao Grupo de Produtos: #2."
	EndIf
ElseIf cIdModel == 'G4U_ADCION'
	If lExist
		lRet := .F.
		Help('TURA019', 1, STR0022, , I18N(STR0024, {cFop, cCodGrp}), 1, 0 )	// "Atenção"	// "Forma de Pagamento Adicional: #1 já está associada ao Grupo de Produtos: #2."
	EndIf
EndIf

Return lRet

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} IntegDef

Função para chamar o Adapter para integração via Mensagem Única 

@sample 	IntegDef( cXML, nTypeTrans, cTypeMessage )
@param		cXml – O XML recebido pelo EAI Protheus
			cType – Tipo de transação
				'0'- para mensagem sendo recebida (DEFINE TRANS_RECEIVE)
				'1'- para mensagem sendo enviada (DEFINE TRANS_SEND) 
			cTypeMessage – Tipo da mensagem do EAI
				'20' – Business Message (DEFINE EAI_MESSAGE_BUSINESS)
				'21' – Response Message (DEFINE EAI_MESSAGE_RESPONSE)
				'22' – Receipt Message (DEFINE EAI_MESSAGE_RECEIPT)
				'23' - WhoIs Message (DEFINE EAI_MESSAGE_WHOIS)
@return  	aRet[1] – Variável lógica, indicando se o processamento foi executado com sucesso (.T.) ou não (.F.)
			aRet[2] – String contendo informações sobre o processamento
			aRet[3] – String com o nome da mensagem única deste cadastro                        
@author  	Jacomo Lisa
@since   	28/09/2015
@version  	P12
/*/
//------------------------------------------------------------------------------------------
Static Function IntegDef( cXML, nTypeTrans, cTypeMessage )

Local aRet := {}

aRet:= TURI019( cXml, nTypeTrans, cTypeMessage )

Return aRet


//---------------------------------------------------------------------------------
/*/{Protheus.doc} TA19TOK

Função TUDO OK

@since 		13/05/2015
@version 	12.1.4
/*/
//---------------------------------------------------------------------------------
Function TA19TOK(oModel)

Local lRet 		:= .T.
Local oModelG4S 	:= oModel:GetModel   ( 'G4S_DETAIL' )

If (Empty(oModelG4S:GetValue("G4S_REPCOD")) .And. !Empty(oModelG4S:GetValue("G4S_REPLOJ"))) .Or.;
 	(!Empty(oModelG4S:GetValue("G4S_REPCOD")) .And. Empty(oModelG4S:GetValue("G4S_REPLOJ")))
	
	lRet := .F.
	
	Help( , , "TURA019", , STR0026, 1, 0,,,,,,{STR0027}) //"Código e Loja do fornecedor de Reporte incompleto." //"Verifique o Código e Loja do fornecedor de Reporte."
	
EndIf

Return lRet

