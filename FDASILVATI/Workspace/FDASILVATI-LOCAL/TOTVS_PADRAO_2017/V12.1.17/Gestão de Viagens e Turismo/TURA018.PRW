#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH' 
#INCLUDE 'TURA018.CH'
#INCLUDE 'FWEditPanel.CH'

//---------------------------------------------------------------------------------
/*/{Protheus.doc} TURA018
Função que executa a manutenção no cadastro de Complemento de Cliente.

@sample		TURA018()
@author 	Elton Teodoro Alves
@since 		13/05/2015
@version 	12.1.4
/*/
//---------------------------------------------------------------------------------
Function TURA018()
	
Local oBrowse		:=	FwMBrowse():New()
Static aCamposG65	:= {}

oBrowse:SetAlias( 'G4L' )
oBrowse:SetDescription( STR0034 )	// "Cadastro de Complemento de Cliente"
oBrowse:Activate()

Return

//---------------------------------------------------------------------------------
/*/{Protheus.doc} MenuDef

Função que monta o menu do programa.

@author 	Elton Teodoro Alves
@since 		13/05/2015
@version 	12.1.4
/*/
//---------------------------------------------------------------------------------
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

//---------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef

Função que monta o modelo de dados do programa.

@author 	Elton Teodoro Alves
@since 		13/05/2015
@version 	12.1.4
@return 	Objeto Retorno do modelo de dados
/*/
//---------------------------------------------------------------------------------
Static Function ModelDef()
	
Local oModel      := MpFormModel():New( 'TURA018' , , { | oModel | TA018TUDOK( oModel ) }, { |oModel| TUR18Grv(oModel) } )
Local oStruG3K    := FWFormStruct( 1, 'G3K' )
Local oStruG4L    := FWFormStruct( 1, 'G4L' )
Local oStruG4M    := FWFormStruct( 1, 'G4M' )
Local oStruG4N    := FWFormStruct( 1, 'G4N' )
Local oStruG4OE   := FWFormStruct( 1, 'G4O' )
Local oStruG4OA   := FWFormStruct( 1, 'G4O' )
Local oStruG4P    := FWFormStruct( 1, 'G4P' )
Local oStruG4Q1   := FWFormStruct( 1, 'G4Q' )
Local oStruG4Q2   := FWFormStruct( 1, 'G4Q' )
Local oStruG4Q3   := FWFormStruct( 1, 'G4Q' )
Local oStruG69    := FWFormStruct( 1, 'G69' )
Local oStruG63    := FWFormStruct( 1, 'G63' )
Local oStruG64    := FWFormStruct( 1, 'G64' )
Local oStruG65    := FWFormStruct( 1, 'G65' )
Local oStruG68    := FWFormStruct( 1, 'G68' )
Local oStruG67Qbr := FWFormStruct( 1, 'G67' )
Local oStruG67Tot := FWFormStruct( 1, 'G67' )
Local oStruG8T    := FWFormStruct( 1, 'G8T' )

Local bLnPostG4N := { | oModel, nLinha | TA018LNG4N( oModel, nLinha ) }

Local nCampo   	:= 0
Local bWhenDias	:= { || Tur18Dia() }
Local bWhenSema := { || Tur18Sem() }
Local bLoad 	:= {|oFieldModel, lCopy| Tur18Load(oFieldModel, lCopy)}
Local nDia		:= 0
Local cCampoDia	:= ""
Local xAux      := Nil

oStruG4L:SetProperty('G4L_CORP'  , MODEL_FIELD_VALID	, { || Tur18SEGNEG("1") } )
oStruG4L:SetProperty('G4L_EVENTO', MODEL_FIELD_VALID	, { || Tur18SEGNEG("2") } )
oStruG4L:SetProperty('G4L_LAZER' , MODEL_FIELD_VALID	, { || Tur18SEGNEG("3") } )

oStruG4OE:SetProperty( 'G4O_FOP'	, MODEL_FIELD_VALID	, { || ExistCpo("G3N", oModel:GetValue('G4O_RESTR','G4O_FOP')) .And. TA018VLDFOP(M->G4O_FOP, oModel:GetModel('G4O_RESTR'))})
oStruG4OA:SetProperty( 'G4O_FOP'	, MODEL_FIELD_VALID	, { || ExistCpo("G3N", oModel:GetValue('G4O_ADCION','G4O_FOP')) .And. TA018VLDFOP(M->G4O_FOP, oModel:GetModel('G4O_ADCION'))})

oStruG4M:SetProperty( 'G4M_FILPOS'	, MODEL_FIELD_OBRIGAT, IIF(FWModeAccess('G3M', 3) == 'C', .F., .T.))

oStruG3K:SetProperty( '*'			, MODEL_FIELD_OBRIGAT, .F. )
oStruG3K:SetProperty( '*'			, MODEL_FIELD_VALID	, { || AllWaysTrue() } )
oStruG3K:SetProperty( 'G3K_DSCFOP'	, MODEL_FIELD_INIT	, { || Posicione( 'G3N', 1, xFilial('G3N') + G3K->G3K_CODFOP, 'G3N_DESCR' ) } )

oStruG4OE:SetProperty('G4O_TIPEXC'	, MODEL_FIELD_INIT	, { || "1" } )
oStruG4OA:SetProperty('G4O_TIPEXC'	, MODEL_FIELD_INIT	, { || "2" } )

oStruG64:SetProperty('G64_RELGRP' , MODEL_FIELD_VALID	, { || Pertence("12") .And. Tur18G64Grp(oModel) } )
oStruG64:SetProperty('G64_APLICA' , MODEL_FIELD_VALID	, { || Pertence("12") .And. Tur18G64Apl(oModel) } )
oStruG68:SetProperty('G68_CODGRP' , MODEL_FIELD_VALID	, { || Tur18G68Grp(oModel) } )

oStruG67Qbr:SetProperty('G67_TPAGRU', MODEL_FIELD_INIT	, { || "1" } )
oStruG67Qbr:SetProperty('G67_ENVIA' , MODEL_FIELD_INIT	, { || "1" } )
oStruG67Qbr:SetProperty('G67_QTDMAX', MODEL_FIELD_VALID	, { || IIF(FwFldGet( "G67_BASE" )=="5" ,FwFldGet( "G67_QTDMAX" ) > 0,.T.) } )

xAux := FwStruTrigger( 'G67_BASE', 'G67_QTDMAX', '1', .F.,''/*<cAlias>*/,0/*[nOrdem]*/,''/*[cChave]*/,'FwFldGet("G67_BASE") == "5"'/*[ cCondic ]*/ ) 
oStruG67Qbr:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

oStruG67Tot:SetProperty('G67_TPAGRU', MODEL_FIELD_INIT	, { || "2" } )
oStruG67Tot:SetProperty('G67_ENVIA' , MODEL_FIELD_INIT	, { || "2" } )

xAux := FwStruTrigger( 'G67_BASE', 'G67_ENVIA', "'2'", .F.,''/*<cAlias>*/) 
oStruG67Tot:AddTrigger( xAux[1], xAux[2], xAux[3], xAux[4])

oModel:SetDescription( STR0034 )	// "Cadastro de Complemento de Cliente"

// Model G4L_MASTER
oModel:AddFields( 'G4L_MASTER', , oStruG4L )
oModel:GetModel ( 'G4L_MASTER' ):SetDescription( STR0008 ) // Complemento de Clientes

// Model G4M_DETAIL
oModel:AddFields  ( 'G4M_DETAIL', 'G4L_MASTER', oStruG4M, , { | oFieldModel | TA018POSVLD( oFieldModel )} )
oModel:GetModel   ( 'G4M_DETAIL' ):SetDescription( STR0009 ) // Turismo
oModel:SetRelation( 'G4M_DETAIL', { { 'G4M_FILIAL', "xFilial( 'G4L' )" }, { 'G4M_CODIGO', 'G4L_CODIGO' } }, G4M->( IndexKey( 1 ) ) )

// Model G4N_DETAIL
oModel:AddGrid    ( 'G4N_DETAIL' , 'G4L_MASTER' , oStruG4N, /*bLinePre*/, bLnPostG4N/*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*BLoad*/ )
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
oModel:SetRelation( 'G3K_DETAIL', { {'G3K_FILIAL', "xFilial( 'G4L' )" }, {'G3K_CODGRP', 'G4N_GRUPO'} }, G3K->( IndexKey( 1 ) ) )

// Model G4O_RESTR
oModel:AddGrid    ( 'G4O_RESTR', 'G4N_DETAIL', oStruG4OE, /*bLinePre*/, /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*BLoad*/ )
oModel:GetModel   ( 'G4O_RESTR' ):SetDescription( STR0012 ) // Formas de Pagamentos Restringidas
oModel:GetModel   ( 'G4O_RESTR' ):SetOptional( .T. )
oModel:GetModel   ( 'G4O_RESTR' ):SetUniqueLine( { 'G4O_FOP' } )
oModel:SetRelation( 'G4O_RESTR', {{'G4O_FILIAL' , "xFilial('G4L')"}, {'G4O_CODIGO' , 'G4L_CODIGO'}, {'G4O_CODGRP' , 'G4N_GRUPO'}, {'G4O_TIPEXC', "'1'" }}, G4O->( IndexKey( 1 ) ) )

// Model G4O_ADCION
oModel:AddGrid    ( 'G4O_ADCION', 'G4N_DETAIL', oStruG4OA, /*bLinePre*/, /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*BLoad*/ )
oModel:GetModel   ( 'G4O_ADCION' ):SetDescription( STR0013 ) // Formas de Pagamentos Adicionais
oModel:GetModel   ( 'G4O_ADCION' ):SetOptional( .T. )
oModel:GetModel   ( 'G4O_ADCION' ):SetUniqueLine( { 'G4O_FOP' } )
oModel:SetRelation( 'G4O_ADCION', {{'G4O_FILIAL' , "xFilial( 'G4L' )"}, {'G4O_CODIGO' , 'G4L_CODIGO'}, {'G4O_CODGRP' , 'G4N_GRUPO'}, {'G4O_TIPEXC', "'2'" }}, G4O->( IndexKey( 1 ) ) )

// Model G4P_DETAIL
oModel:AddFields  ( 'G4P_DETAIL', 'G4L_MASTER' , oStruG4P )
oModel:GetModel   ( 'G4P_DETAIL' ):SetDescription( STR0014 ) // Definicoes de Cobrança
oModel:SetRelation( 'G4P_DETAIL', { { 'G4P_FILIAL', "xFilial('G4L')" }, { 'G4P_CODIGO', 'G4L_CODIGO' } }, G4P->( IndexKey( 1 ) ) )

// Model G4Q_RGVEND
oModel:AddGrid    ( 'G4Q_RGVEND', 'G4L_MASTER', oStruG4Q1, , { | oModel, nLinha | TA018LNG4Q( oModel, nLinha ) }  )
oModel:GetModel   ( 'G4Q_RGVEND' ):SetDescription( STR0015 ) // Obrigatoriedades Item de Venda
oModel:GetModel   ( 'G4Q_RGVEND' ):SetOptional( .T. )
oModel:GetModel   ( 'G4Q_RGVEND' ):SetUniqueLine( { 'G4Q_CAMPO' } )
oModel:SetRelation( 'G4Q_RGVEND', { { 'G4Q_FILIAL', "xFilial('G4L')" }, { 'G4Q_CODIGO', 'G4L_CODIGO' }, { 'G4Q_ENTID', "'1'" } }, G4Q->( IndexKey( 1 ) ) )

// Model G4Q_DOCTO
oModel:AddGrid    ( 'G4Q_DOCTO', 'G4L_MASTER', oStruG4Q2, , { | oModel, nLinha | TA018LNG4Q( oModel, nLinha ) }   )
oModel:GetModel   ( 'G4Q_DOCTO' ):SetDescription( STR0016 ) // Obrigatoriedades Documentos
oModel:GetModel   ( 'G4Q_DOCTO' ):SetOptional( .T. )
oModel:GetModel   ( 'G4Q_DOCTO' ):SetUniqueLine( { 'G4Q_CAMPO' } )
oModel:SetRelation( 'G4Q_DOCTO', { { 'G4Q_FILIAL', "xFilial('G4L')" }, { 'G4Q_CODIGO', 'G4L_CODIGO' }, { 'G4Q_ENTID', "'2'" } }, G4Q->( IndexKey( 1 ) ) )

// Model G4Q_PASSAG
oModel:AddGrid    ( 'G4Q_PASSAG', 'G4L_MASTER', oStruG4Q3, , { | oModel, nLinha | TA018LNG4Q( oModel, nLinha ) }   )
oModel:GetModel   ( 'G4Q_PASSAG' ):SetDescription( STR0017 ) // Obrigatoriedades Passageiro
oModel:GetModel   ( 'G4Q_PASSAG' ):SetOptional( .T. )
oModel:GetModel   ( 'G4Q_PASSAG' ):SetUniqueLine( { 'G4Q_CAMPO' } )
oModel:SetRelation( 'G4Q_PASSAG', { { 'G4Q_FILIAL', "xFilial( 'G4L' )" }, { 'G4Q_CODIGO', 'G4L_CODIGO' }, { 'G4Q_ENTID', "'3'" } }, G4Q->( IndexKey( 1 ) ) )

// Model G69_ACORDO
oModel:AddGrid    ( 'G69_ACORDO', 'G4L_MASTER', oStruG69,,)
oModel:GetModel   ( 'G69_ACORDO' ):SetDescription( STR0040 ) // Acordos de Clientes
oModel:GetModel   ( 'G69_ACORDO' ):SetOptional( .T. )
oModel:GetModel   ( 'G69_ACORDO' ):SetUniqueLine( { 'G69_CODACO' } )
oModel:SetRelation( 'G69_ACORDO', { { 'G69_FILIAL', "xFilial( 'G4L' )" }, { 'G69_CODIGO', 'G4L_CODIGO' } }, G69->( IndexKey( 1 ) ) )

// Model G64_DETAIL
oModel:AddGrid    ( 'G64_DETAIL' , 'G4L_MASTER' , oStruG64 )
oModel:GetModel   ( 'G64_DETAIL' ):SetDescription( STR0042 ) // Parâmetro de Fechamento
oModel:GetModel   ( 'G64_DETAIL' ):SetOptional( .T. )
oModel:SetRelation( 'G64_DETAIL', { { 'G64_FILIAL', "xFilial( 'G64' )" }, { 'G64_CODIGO', 'G4L_CODIGO' } }, G64->( IndexKey( 1 ) ) )

// Model G63_DETAIL
oModel:AddGrid    ( 'G63_DETAIL' , 'G4L_MASTER' , oStruG63 )
oModel:GetModel   ( 'G63_DETAIL' ):SetDescription( STR0043 ) // Agrupamento de Fatura
oModel:GetModel   ( 'G63_DETAIL' ):SetOptional( .T. )
oModel:GetModel   ( 'G63_DETAIL' ):SetUniqueLine( { 'G63_TIPO' } )
oModel:SetRelation( 'G63_DETAIL', { { 'G63_FILIAL', "xFilial( 'G63' )" }, { 'G63_CODIGO', 'G4L_CODIGO' }  }, G63->( IndexKey( 1 ) ) )

// Model G68_DETAIL
oModel:AddGrid    ( 'G68_DETAIL' , 'G64_DETAIL' , oStruG68 )
oModel:GetModel   ( 'G68_DETAIL' ):SetDescription( STR0010 ) // Grupos de Produtos 
oModel:SetRelation( 'G68_DETAIL', { { 'G68_FILIAL', "xFilial( 'G68' )" }, { 'G68_CODIGO', 'G4L_CODIGO' }, { 'G68_ITEM', 'G64_ITEM' } }, G68->( IndexKey( 1 ) ) )
oModel:GetModel   ( 'G68_DETAIL' ):SetUniqueLine( { 'G68_CODGRP' } )
// torna preenchimento do modelo opcional
oModel:GetModel('G68_DETAIL'):SetOptional(.T.)

// Model G67_QUEBRA
oModel:AddGrid    ( 'G67_QUEBRA' , 'G63_DETAIL' , oStruG67Qbr , , {|| Tur18VldEAD(1)} )
oModel:GetModel   ( 'G67_QUEBRA' ):SetDescription( STR0044 ) // Quebra 
oModel:GetModel   ( 'G67_QUEBRA' ):SetOptional( .T. )
oModel:GetModel   ( 'G67_QUEBRA' ):SetUniqueLine( { 'G67_BASE'} )
oModel:SetRelation( 'G67_QUEBRA', { { 'G67_FILIAL', "xFilial( 'G67' )" }, { 'G67_CODIGO', 'G4L_CODIGO' }, { 'G67_SEQ', 'G63_SEQ' }, ;
					 { 'G67_TPAGRU', "'1'" }} , G67->( IndexKey( 1 ) ) )

// Model G67_TOTAL
oModel:AddGrid    ( 'G67_TOTAL' , 'G63_DETAIL' , oStruG67Tot , , {|| Tur18VldEAD(2)} )
oModel:GetModel   ( 'G67_TOTAL' ):SetDescription( STR0045 ) // Totalizador 
oModel:GetModel   ( 'G67_TOTAL' ):SetOptional( .T. )
oModel:GetModel   ( 'G67_TOTAL' ):SetUniqueLine( { 'G67_BASE','G67_CODEAD' } )
oModel:SetRelation( 'G67_TOTAL', { { 'G67_FILIAL', "xFilial( 'G67' )" }, { 'G67_CODIGO', 'G4L_CODIGO' }, { 'G67_SEQ', 'G63_SEQ' }, ;
					 { 'G67_TPAGRU', "'2'" }} , G67->( IndexKey( 1 ) ) )
oModel:GetModel	  ( 'G67_TOTAL' ):SetNoInsertLine( .T. )

// Model G65_DETAIL
aCamposG65 := {}
For nDia := 1 To 31
	cCampoDia := 'G65_DIA' + StrZero(nDia,2)
	//--> [01] - campo, [02] - tipo, [03] - tamanho, [04] mascara, [05] - descrição, [06] - titulo, [07] - combo, [08] - consulta padrão, [09] - bWhen, [10] - bValid, [11] bInit
	aAdd( aCamposG65,{cCampoDia	,'L',01,'',StrZero(nDia,2)	,StrZero(nDia,2),NIL,NIL ,bWhenDias,NIL,NIL } )
Next
cCampoDia := 'G65_DIAUD'
aAdd( aCamposG65,{cCampoDia	,'L',01,'','UD'	, 'UD',NIL,NIL ,bWhenDias,NIL,NIL	} )

//--> [01] - campo, [02] - tipo, [03] - tamanho, [04] mascara, [05] - descrição, [06] - titulo, [07] - combo, [08] - consulta padrão, [09] - bWhen, [10] - bValid, [11] bInit
aAdd( aCamposG65,{'G65_DIASEG'	,'L',01,'',STR0046,STR0046,NIL,NIL ,bWhenSema,NIL,NIL } ) // Segunda-Feira	
aAdd( aCamposG65,{'G65_DIATER'	,'L',01,'',STR0047,STR0047,NIL,NIL ,bWhenSema,NIL,NIL } ) // Terça-Feira	
aAdd( aCamposG65,{'G65_DIAQUA'	,'L',01,'',STR0048,STR0048,NIL,NIL ,bWhenSema,NIL,NIL } ) // Quarta-Feira	
aAdd( aCamposG65,{'G65_DIAQUI'	,'L',01,'',STR0049,STR0049,NIL,NIL ,bWhenSema,NIL,NIL } ) // Quinta-Feira	
aAdd( aCamposG65,{'G65_DIASEX'	,'L',01,'',STR0050,STR0050,NIL,NIL ,bWhenSema,NIL,NIL } ) // Sexta-Feira	
aAdd( aCamposG65,{'G65_DIASAB'	,'L',01,'',STR0051,STR0051,NIL,NIL ,bWhenSema,NIL,NIL } ) // Sábado			
aAdd( aCamposG65,{'G65_DIADOM'	,'L',01,'',STR0052,STR0052,NIL,NIL ,bWhenSema,NIL,NIL } ) // Domingo		

For nCampo := 1 To Len(aCamposG65)
	cCampo := aCamposG65[nCampo][01]
	//-- Adiciona campos header do filtro de busca de fornecedor 
	oStruG65:AddField(aCamposG65[nCampo][05],;	// 	[01]  C   Titulo do campo
				 	aCamposG65[nCampo][06]	,;	// 	[02]  C   ToolTip do campo
				 	cCampo					,;	// 	[03]  C   Id do Field
				 	aCamposG65[nCampo][02]	,;	// 	[04]  C   Tipo do campo
				 	aCamposG65[nCampo][03]	,;	// 	[05]  N   Tamanho do campo
				 	0						,;	// 	[06]  N   Decimal do campo
				 	aCamposG65[nCampo][10]	,;	// 	[07]  B   Code-block de validação do campo
				 	aCamposG65[nCampo][09]	,;	// 	[08]  B   Code-block de validação When do campo
				 	aCamposG65[nCampo][07]	,;	//	[09]  A   Lista de valores permitido do campo
				 	.F.						,;	//	[10]  L   Indica se o campo tem preenchimento obrigatório
				 	aCamposG65[nCampo][11]	,;	//	[11]  B   Code-block de inicializacao do campo
				 	.F.						,;	//	[12]  L   Indica se trata-se de um campo chave
				 	.T.						,;	//	[13]  L   Indica se o campo pode receber valor em uma operação de update.
				 	.T.						)	// 	[14]  L   Indica se o campo é virtual
	oStruG65:SetProperty(cCampo,MODEL_FIELD_WHEN, aCamposG65[nCampo][09] )
	oStruG65:SetProperty(cCampo,MODEL_FIELD_NOUPD, .F. )
Next

oModel:AddFields  ( 'G65_DETAIL' , 'G64_DETAIL' /*cOwner*/ , oStruG65, /*bPreValidacao*/,/*bPosValidacao*/, bLoad /*bCarga*/)
oModel:GetModel   ( 'G65_DETAIL' ):SetDescription( STR0053 ) // Dia de Fechamento
oModel:SetRelation( 'G65_DETAIL', { { 'G65_FILIAL', "xFilial( 'G65' )" }, { 'G65_CODIGO', 'G4L_CODIGO' }, { 'G65_ITEM', 'G64_ITEM' }  }, G65->( IndexKey( 1 ) ) )

// Model G8T_DETAIL
oModel:AddGrid    ( 'G8T_DETAIL', 'G4L_MASTER' , oStruG8T )
oModel:GetModel   ( 'G8T_DETAIL' ):SetDescription(STR0091) //"Análise de Crédito"
oModel:SetRelation( 'G8T_DETAIL', { { 'G8T_FILIAL', "xFilial('G8T')" }, { 'G8T_CODIGO', 'G4L_CODIGO' } }, G8T->( IndexKey( 1 ) ) )

oModel:GetModel( 'G8T_DETAIL' ):SetNoInsertLine( .T. )
oModel:GetModel( 'G8T_DETAIL' ):SetNoDeleteLine( .T. )
oModel:GetModel( 'G8T_DETAIL' ):SetOptional( .T. )

oModel:SetActivate({|oModel| TUR18Act(oModel)})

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
	
Local oModel      := FWLoadModel( 'TURA018' )
Local oStruG3K    := FWFormStruct( 2, 'G3K' )
Local oStruG4L    := FWFormStruct( 2, 'G4L' )
Local oStruG4M    := FWFormStruct( 2, 'G4M' )
Local oStruG4N    := FWFormStruct( 2, 'G4N' )
Local oStruG4OE   := FWFormStruct( 2, 'G4O' )
Local oStruG4OA   := FWFormStruct( 2, 'G4O' )
Local oStruG4P    := FWFormStruct( 2, 'G4P' )
Local oStruG4Q1   := FWFormStruct( 2, 'G4Q' )
Local oStruG4Q2   := FWFormStruct( 2, 'G4Q' )
Local oStruG4Q3   := FWFormStruct( 2, 'G4Q' )
Local oStruG69    := FWFormStruct( 2, 'G69' )
Local oStruG63    := FWFormStruct( 2, 'G63' )
Local oStruG64    := FWFormStruct( 2, 'G64' )
Local oStruG65    := FWFormStruct( 2, 'G65' )
Local oStruG68    := FWFormStruct( 2, 'G68' )
Local oStruG67Qbr := FWFormStruct( 2, 'G67' )
Local oStruG67Tot := FWFormStruct( 2, 'G67' )
Local oStruG8T    := FWFormStruct( 2, 'G8T' )

Local oView       := FWFormView():New()
Local aFldsG3K    := aClone( oStruG3K:GetFields() )
Local nX          := 0

Local nCampo	:= 0
Local cCampo 	:= ""
Local cOrdem 	:= ""

//Remove colunas não utilizadas do cadastro de FOP
For nX := 1 To Len( aFldsG3K )
	If AllTrim( aFldsG3K[ nX, 1 ] ) $ 'G3K_CODGRP'
		oStruG3K:RemoveField( AllTrim( aFldsG3K[ nX, 1 ] ) )
	End If
Next nX

oStruG4L:AddGroup( 'CABEC', '', '', 1 )
oStruG4L:AddGroup( 'TIPOSEG', STR0018, '', 2 ) // Segmento de Negocio

oStruG4L:SetProperty( '*' , MVC_VIEW_GROUP_NUMBER, 'CABEC' )

oStruG4L:SetProperty( 'G4L_CORP'	, MVC_VIEW_GROUP_NUMBER, 'TIPOSEG' )
oStruG4L:SetProperty( 'G4L_EVENTO'	, MVC_VIEW_GROUP_NUMBER, 'TIPOSEG' )
oStruG4L:SetProperty( 'G4L_LAZER'	, MVC_VIEW_GROUP_NUMBER, 'TIPOSEG' )

oStruG4N:RemoveField('G4N_CODIGO')
oStruG4M:RemoveField('G4M_CODIGO')

oStruG4OE:RemoveField('G4O_TIPEXC')
oStruG4OA:RemoveField('G4O_TIPEXC')



oStruG4OE:SetProperty('G4O_FOP', MVC_VIEW_LOOKUP, "G3KG4O")
oStruG4OA:SetProperty('G4O_FOP', MVC_VIEW_LOOKUP, "G3N")

oStruG4Q1:SetProperty( 'G4Q_CAMPO'	, MVC_VIEW_LOOKUP, 'G4QX31' )
oStruG4Q2:SetProperty( 'G4Q_CAMPO'	, MVC_VIEW_LOOKUP, 'G4QX32' )
oStruG4Q3:SetProperty( 'G4Q_CAMPO'	, MVC_VIEW_LOOKUP, 'G4QX33' )

oView:SetModel(oModel)

// Adicionando botão de Simulação do parâmetro de pagamento
oView:AddUserButton( STR0059 , '', { | oView | TA018SIMUL( oView ) }, , ,;
	{ MODEL_OPERATION_INSERT, MODEL_OPERATION_UPDATE, MODEL_OPERATION_VIEW } ) // Simulação
	
oView:AddField( 'VIEW_G4L_MASTER' , oStruG4L   , 'G4L_MASTER' )
oView:AddField( 'VIEW_G4M_DETAIL' , oStruG4M   , 'G4M_DETAIL' )
oView:AddGrid ( 'VIEW_G4N_DETAIL' , oStruG4N   , 'G4N_DETAIL' )
oView:AddGrid ( 'VIEW_G3K_DETAIL' , oStruG3K   , 'G3K_DETAIL' )
oView:AddGrid ( 'VIEW_G4O_RESTR'  , oStruG4OE  , 'G4O_RESTR'  )
oView:AddGrid ( 'VIEW_G4O_ADCION' , oStruG4OA  , 'G4O_ADCION' )
oView:AddField( 'VIEW_G4P_DETAIL' , oStruG4P   , 'G4P_DETAIL' )
oView:AddGrid ( 'VIEW_G4Q_RGVEND' , oStruG4Q1  , 'G4Q_RGVEND' )
oView:AddGrid ( 'VIEW_G4Q_DOCTO'  , oStruG4Q2  , 'G4Q_DOCTO'  )
oView:AddGrid ( 'VIEW_G4Q_PASSAG' , oStruG4Q3  , 'G4Q_PASSAG' )
oView:AddGrid ( 'VIEW_G69_ACORDO' , oStruG69   , 'G69_ACORDO' )
oView:AddGrid ( 'VIEW_G63_DETAIL' , oStruG63   , 'G63_DETAIL' )
oView:AddGrid ( 'VIEW_G64_DETAIL' , oStruG64   , 'G64_DETAIL' )
oView:AddGrid ( 'VIEW_G68_DETAIL' , oStruG68   , 'G68_DETAIL' )
oView:AddGrid ( 'VIEW_G67_QUEBRA' , oStruG67Qbr, 'G67_QUEBRA' )
oView:AddGrid ( 'VIEW_G67_TOTAL'  , oStruG67Tot, 'G67_TOTAL'  )
oView:AddGrid ( 'VIEW_G8T_DETAIL' , oStruG8T   , 'G8T_DETAIL' )

For nCampo := 1 To Len(aCamposG65)
	//--> [01] - campo, [02] - tipo, [03] - tamanho, [04] mascara, [05] - descrição, [06] - titulo, [07] - combo, [08] - consulta padrão, [09] - bWhen, [10] - bValid, [11] bInit
	cCampo := aCamposG65[nCampo][01]
	cOrdem := StrZero(nCampo,2)
	//-- Adiciona campos header do filtro de busca de fornecedor 
	oStruG65:AddField(cCampo						,;	// [01]  C   Nome do Campo
					cOrdem						,;	// [02]  C   Ordem
					aCamposG65[nCampo][05] 		,;	// [03]  C   Titulo do campo
					aCamposG65[nCampo][06] 		,;	// [04]  C   Descricao do campo
					{}							,;	// [05]  A   Array com Help
					aCamposG65[nCampo][02]		,;	// [06]  C   Tipo do campo
					aCamposG65[nCampo][04]		,;	// [07]  C   Picture
					NIL							,;	// [08]  B   Bloco de Picture Var
					aCamposG65[nCampo][08]		,;	// [09]  C   Consulta F3
					.T.							,;	// [10]  L   Indica se o campo é alteravel
					NIL							,;	// [11]  C   Pasta do campo
					NIL							,;	// [12]  C   Agrupamento do campo
					NIL							,;	// [13]  A   Lista de valores permitido do campo (Combo)
					NIL							,;	// [14]  N   Tamanho maximo da maior opção do combo
					NIL							,;	// [15]  C   Inicializador de Browse
					.T.							,;	// [16]  L   Indica se o campo é virtual
					NIL							,;	// [17]  C   Picture Variavel
					.F.							)	// [18]  L   Indica pulo de linha após o campo
Next

oView:AddField( 'VIEW_G65_DETAIL' , oStruG65  , 'G65_DETAIL' )

oStruG63:RemoveField("G63_CODIGO")
oStruG64:RemoveField("G64_CODIGO")
oStruG65:RemoveField("G65_CODIGO")
oStruG65:RemoveField("G65_ITEM")
oStruG65:RemoveField("G65_DIAMES")
oStruG65:RemoveField("G65_DIASEM")
oStruG68:RemoveField("G68_CODIGO")
oStruG68:RemoveField("G68_ITEM")
oStruG69:RemoveField("G69_CODREV")
oStruG8T:RemoveField('G8T_CODIGO')
oStruG67Qbr:RemoveField("G67_CODIGO")
oStruG67Qbr:RemoveField("G67_SEQ")
oStruG67Qbr:RemoveField("G67_TIPO")
oStruG67Qbr:RemoveField("G67_TPAGRU")
oStruG67Tot:RemoveField("G67_CODIGO")
oStruG67Tot:RemoveField("G67_SEQ")
oStruG67Tot:RemoveField("G67_TIPO")
oStruG67Tot:RemoveField("G67_TPAGRU")

oStruG67Tot:RemoveField("G67_ENVIA")
oStruG67Tot:RemoveField("G67_QTDMAX")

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

//+-------------------------------------+
//|Aba Acordos|
//+-------------------------------------+
oView:AddSheet( 'PASTAS_PRINCIPAL', 'ABA06', STR0040 ) // Acordos
oView:CreateHorizontalBox( 'BOX_ABA06', 100, , , 'PASTAS_PRINCIPAL', 'ABA06' )
oView:SetOwnerView( 'VIEW_G69_ACORDO', 'BOX_ABA06' )

//+-------------------------------------+
//|Aba Fechamento						|
//+-------------------------------------+
oView:AddSheet( 'PASTAS_PRINCIPAL', 'ABA07', STR0057 ) // Fechamento

//+---------------------------------------------+
//|Detalhe Superior da Aba Fechamento 			|
//|Grid Parâmetros de Fechamento                |
//+---------------------------------------------+
oView:CreateHorizontalBox( 'BOX_ABA07_SUPERIOR', 40 ,,, 'PASTAS_PRINCIPAL' , 'ABA07' )
oView:SetOwnerView( 'VIEW_G64_DETAIL' , 'BOX_ABA07_SUPERIOR' )
oView:EnableTitleView( 'VIEW_G64_DETAIL', STR0057 ) // Fechamento
oView:AddIncrementField( 'VIEW_G64_DETAIL', 'G64_ITEM' )
oView:SetViewProperty( 'VIEW_G64_DETAIL', "CHANGELINE", {{ |oView, cViewID| Tu18ChgLine(oView, cViewID) }} )

//+---------------------------------------------+
//|Detalhe inferior da Aba Fechamento			|
//+---------------------------------------------+
oView:CreateHorizontalBox( 'BOX_ABA07_INFERIOR', 60, , , 'PASTAS_PRINCIPAL', 'ABA07' )

//+---------------------------------------------+
//|Detalhe Inferior da Aba Fechamento 			|
//|Definicao das Sub-Abas                   	|
//+---------------------------------------------+
oView:CreateFolder( 'PASTAS_FECHAMENTO', 'BOX_ABA07_INFERIOR')

//+--------------------------+
//|Sub-Aba Grupos de Produtos|
//+--------------------------+
oView:AddSheet( 'PASTAS_FECHAMENTO', 'ABA0701', STR0010 ) // Grupos de Produtos
oView:CreateHorizontalBox('BOX_ABA0701', 100, , , 'PASTAS_FECHAMENTO', 'ABA0701' )
oView:SetOwnerView( 'VIEW_G68_DETAIL', 'BOX_ABA0701' )
oView:AddIncrementField( 'VIEW_G68_DETAIL', 'G68_SEQ' )

//+-------------------------+
//|Sub-Aba Dia de Fechamento|
//+-------------------------+
oView:AddSheet( 'PASTAS_FECHAMENTO', 'ABA0702', STR0053 ) // Dia de Fechamento
oView:CreateHorizontalBox( 'BOX_ABA0702' , 100 ,,, 'PASTAS_FECHAMENTO' , 'ABA0702' )
oView:SetOwnerView( 'VIEW_G65_DETAIL' , 'BOX_ABA0702' )

oStruG65:AddGroup( 'GRUPO01', STR0054 , '' , 2 ) // Dias do Mês
oStruG65:AddGroup( 'GRUPO02', STR0055 , '' , 2 ) // Dias da Semana

// Colocando os campos nos agrupamentos
For nCampo := 1 To Len(aCamposG65)
	cCampo := aCamposG65[nCampo][01]
	cGrupo := Iif(nCampo <= 32 , 'GRUPO01', 'GRUPO02')
	oStruG65:SetProperty(cCampo,MVC_VIEW_GROUP_NUMBER, cGrupo )
	oStruG65:SetProperty(cCampo,MVC_VIEW_CANCHANGE, .T. )
Next
oView:SetViewProperty( "G65_DETAIL", "SETLAYOUT", { FF_LAYOUT_HORZ_DESCR_LEFT , 24, 5 } )

//+-------------------------------------+
//|Aba Agrupamento						|
//+-------------------------------------+
oView:AddSheet( 'PASTAS_PRINCIPAL', 'ABA08', STR0056 ) // Agrupamento

//+---------------------------------------------+
//|Detalhe Superior da Aba Agrupamento          |
//|Grid Tipo de Fatura	                        |
//+---------------------------------------------+
oView:CreateHorizontalBox( 'BOX_ABA08_SUPERIOR', 50 ,,, 'PASTAS_PRINCIPAL' , 'ABA08' )
oView:SetOwnerView( 'VIEW_G63_DETAIL' , 'BOX_ABA08_SUPERIOR' )
oView:EnableTitleView( 'VIEW_G63_DETAIL', STR0058 ) // Tipo de Fatura
oView:AddIncrementField( 'VIEW_G63_DETAIL', 'G63_SEQ' )

//+---------------------------------------------+
//|Detalhe Inferior da Aba Agrupamento          |
//+---------------------------------------------+
oView:CreateHorizontalBox( 'BOX_ABA08_INFERIOR', 50 ,,, 'PASTAS_PRINCIPAL' , 'ABA08' )

//+------------------------------------------------------+
//|Detalhe Inferior Esquerdo da Aba Agrupamento    		 |
//|Grid Quebra                                           |
//+------------------------------------------------------+
oView:CreateVerticalBox  ( 'BOX_ABA08_INFERIOR_ESQUERDA', 50, 'BOX_ABA08_INFERIOR', , 'PASTAS_PRINCIPAL' , 'ABA08')
oView:SetOwnerView( 'VIEW_G67_QUEBRA', 'BOX_ABA08_INFERIOR_ESQUERDA' )
oView:EnableTitleView( 'VIEW_G67_QUEBRA', STR0044 ) // Quebra
oView:AddIncrementField( 'VIEW_G67_QUEBRA', 'G67_ORDEM' )

//+-----------------------------------------------------+
//|Detalhe Inferior Direito da Aba Agrupamento          |
//|Grid Totalizador                                     |
//+-----------------------------------------------------+
oView:CreateVerticalBox  ( 'BOX_ABA08_INFERIOR_DIREITA', 50, 'BOX_ABA08_INFERIOR', , 'PASTAS_PRINCIPAL', 'ABA08')
oView:SetOwnerView( 'VIEW_G67_TOTAL', 'BOX_ABA08_INFERIOR_DIREITA' )
oView:EnableTitleView( 'VIEW_G67_TOTAL', STR0045 ) // Totalizador
oView:AddIncrementField( 'VIEW_G67_TOTAL', 'G67_ORDEM' )

//+-------------------------------------+
//|Aba "Análise de Crédito"               |
//+-------------------------------------+
oView:AddSheet( 'PASTAS_PRINCIPAL', 'ABA09',STR0091 ) //"Análise de Crédito"
oView:CreateHorizontalBox( 'BOX_ABA09', 100, , , 'PASTAS_PRINCIPAL', 'ABA09' )
oView:SetOwnerView( 'VIEW_G8T_DETAIL', 'BOX_ABA09' )

oView:SetViewAction('DELETELINE', {|oView, cIdView, nNumLine| TUR18Undel(oView, cIdView, nNumLine)})
oView:SetViewAction('UNDELETELINE', {|oView, cIdView, nNumLine| TUR18Undel(oView, cIdView, nNumLine)})

Return oView

//---------------------------------------------------------------------------------
/*/{Protheus.doc} TA018LNG4N

Função utilizada para validar se o Grupo possui FOP 
relacionadas ou se tem, pelo menos, uma FOP Adicionada

@sample	TA018LNG4N(oModel,nLinha)
@param 		oModel: objeto do modelo de dados da Grid
@param 		nLinha: número da linha posicionada na Grid
@return 	lRet: indica se a linha está válida (.T.) ou não (.F.)
@author 	Thiago Tavares
@since 		06/01/2016
@version 	12.1.8
/*/
//---------------------------------------------------------------------------------
Static Function TA018LNG4N( oModel , nLinha )

Local aArea    := GetArea()
Local aAreaG3K := G3K->(GetArea())
Local lRet     := .T.
Local oMdl     := oModel:GetModel()
Local oMdlAdc  := oMdl:GetModel('G4O_ADCION')
Local nX, nCont:= 0 

G3K->(DbSetOrder( 1 ))
If !G3K->(DbSeek( xFilial( 'G3K' ) + oModel:GetValue( 'G4N_GRUPO' , nLinha))) .And. oMdlAdc:IsEmpty()  .And. Empty(oMdlAdc:GetValue('G4O_FOP'))
	Help('TURA018', 1, STR0035, , STR0041, 1, 0) // "Atenção"	// "Grupo de Produto não possui Formas de Pagamento Liberada ou Adicionada."
	lRet := .F.
EndIf

RestArea( aAreaG3K )
RestArea( aArea )

Return lRet

//---------------------------------------------------------------------------------
/*/{Protheus.doc} TA018LNG4Q

Função utilizada na validadação da linha dos modelos de dados G4Q_RGVEND, G4Q_DOCTO e G4Q_PASSAG
Verifica a seguinte regra:
- Se o Model for G4Q_RGVEND então corresponde a Aba Item de Venda então os campos informados devem pertencer somente a tabela G3Q
- Se o Model G4Q_DOCTO então corresponde a Aba Documento então os campos informados devem pertencer somente a tabela G3R
- Se o Model G4Q_PASSAG então corresponde a Aba Passageiros então os campos informados devem pertencer somente a tabela G3S

@author 	Elton Teodoro Alves
@since 		13/05/2015
@version 	12.1.4
@param 		oModel, objeto, Modelo de dados da Grid
@param 		nLinha, numérico, Linha Posicionada na Grid
@return 	Logico Indica se a linha está diacordo ou não com a validação
/*/
//---------------------------------------------------------------------------------
Static Function TA018LNG4Q( oModel, nLinha )

Local	lRet		:=	.T.
Local	cCampo		:=	oModel:GetValue( 'G4Q_CAMPO' , nLinha)
Local	cIdModel	:=	oModel:GetId()
Local	cAlias		:=	''
Local	aAlias		:=	{ 'G3Q', 'G3R', 'G3S' }

If At( '_' , cCampo ) == 3
	cAlias	:=	'S' + SubStr( cCampo, 1, 2 )
Else
	cAlias	:=	SubStr( cCampo, 1, 3 )
End If

If cAlias # aAlias[ 1 ] .And. cIdModel == 'G4Q_RGVEND'
	Help( ,, 'Help',, STR0039 + aAlias[ 1 ] + '.', 1, 0 )		// "Informar Somente Campos da Tabela "
	lRet :=	.F.
ElseIf cAlias # aAlias[ 2 ] .And. cIdModel == 'G4Q_DOCTO'	
	Help( ,, 'Help',, STR0039 + aAlias[ 2 ] + '.', 1, 0 )	// "Informar Somente Campos da Tabela "
	lRet :=	.F.
ElseIf cAlias # aAlias[ 3 ] .And. cIdModel == 'G4Q_PASSAG'
	Help( ,, 'Help',, STR0039 + aAlias[ 3 ] + '.', 1, 0 )	// "Informar Somente Campos da Tabela "
	lRet :=	.F.
End If
	
Return lRet

//---------------------------------------------------------------------------------
/*/{Protheus.doc} TA018TUDOK

Validação de todo cadastro de Complemento de Cliente
- Verifica se pelo menos um Tipo de Segmento foi informado
- Verifica se algum dos Tipos de Segmento seleciona já foi
implementado em outro cadastro de complemento deste mesmo cliente

@author 	Elton Teodoro Alves
@since 		13/05/2015
@version 	12.1.4
@param 		oModel, objeto, Modelo de Dados
@return 	Logico Retorno da validação do modelo de dados
/*/
//---------------------------------------------------------------------------------
Static Function TA018TUDOK( oModel )

Local lRet		  		:= .T.
Local nOperation		:= oModel:GetOperation()
Local aArea				:= GetArea()
Local cAlias			:= GetNextAlias()
Local cCodigo			:= oModel:GetModel( 'G4L_MASTER' ):GetValue( 'G4L_CODIGO' )
Local cCliente			:= oModel:GetModel( 'G4L_MASTER' ):GetValue( 'G4L_CLIENT' )
Local cLoja				:= oModel:GetModel( 'G4L_MASTER' ):GetValue( 'G4L_LOJA' )
Local oModelG63			:= oModel:GetModel("G63_DETAIL")
Local oModelG67Qb		:= oModel:GetModel("G67_QUEBRA")
Local oModelG67Tot		:= oModel:GetModel("G67_TOTAL")
Local cBase				:= ""
Local cEntidade			:= ""
Local cStrHelp			:= ""
Local nX				:= 0
Local nY				:= 0
Local nZ 				:= 0
Local nG63				:= oModelG63:GetLine()
Local lCorp				:= .F.
Local lEvento			:= .F.
Local lLazer			:= .F.
Local cCompar			:= "1" 
Local aSaveLines		:= FWSaveRows()
Local oModelG64			:= oModel:GetModel("G64_DETAIL")
Local oModelG68			:= oModel:GetModel("G68_DETAIL")
Local cGrupo 			:= oModelG64:GetValue("G64_RELGRP")
Local nReg      		:= 1
Local nReg68    		:= 1 
Local oStructG4L        := oModel:GetModel('G4L_MASTER'):GetStruct()
Local cBloq             := "% "

If nOperation == MODEL_OPERATION_UPDATE .Or. nOperation == MODEL_OPERATION_INSERT
	
	For nReg := 1 to oModelG64:Length()
		oModelG64:Goline(nReg)
		If oModelG64:GetValue("G64_RELGRP") == '1'
			If !(lRet := oModelG68:Length(.T.) > 0 .And. !oModelG68:IsEmpty())
				Help( , , 'Help', , STR0109, 1, 0 ) // Quando o campo Grp. Prod. for igual a listados, deve haver pelo menos um item na aba de Grupo de Produtos.
				Exit
			Endif 
		Endif
	Next
	
	If ! (	oModel:GetModel( 'G4L_MASTER' ):GetValue( 'G4L_CORP' ) .Or.;
			oModel:GetModel( 'G4L_MASTER' ):GetValue( 'G4L_EVENTO' ) .Or.;
			oModel:GetModel( 'G4L_MASTER' ):GetValue( 'G4L_LAZER' ) )

		Help( , , 'Help', , STR0029, 1, 0 ) // Pelo menos um segmento de negócio deve ser selecionado.
		lRet :=	.F.
	Else
		If oStructG4L:HasField('G4L_MSBLQL')
			cBloq += "AND G4L_MSBLQL = '2' " 
		EndIf
		cBloq += " %"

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
			%Exp:cBloq%
		EndSQL
		
		Do While !(cAlias)->(EOF())
			
			IIf( ( cAlias )->G4L_CORP	, lCorp		:=	.T.	,	)
			IIf( ( cAlias )->G4L_EVENTO	, lEvento	:=	.T.	,	)
			IIf( ( cAlias )->G4L_LAZER	, lLazer	:=	.T.	,	)
			
			(cAlias)->(DbSkip())
			
		End Do
		
		If oModel:GetModel( 'G4L_MASTER' ):GetValue( 'G4L_CORP' ) .And. lCorp 
			If (nOperation == MODEL_OPERATION_UPDATE .And. oModel:GetModel( 'G4L_MASTER' ):GetValue( 'G4L_CODIGO' ) != ( cAlias )->G4L_CODIGO) .Or. ;
			    nOperation == MODEL_OPERATION_INSERT
				Help( , , 'Help', , STR0030, 1, 0 ) // Segmento Corporativo já implementado para este cliente.
				lRet :=	.F.
			EndIf
		End If
		
		If oModel:GetModel( 'G4L_MASTER' ):GetValue( 'G4L_EVENTO' ) .And. lEvento
			If (nOperation == MODEL_OPERATION_UPDATE .And. oModel:GetModel( 'G4L_MASTER' ):GetValue( 'G4L_CODIGO' ) != ( cAlias )->G4L_CODIGO) .Or. ;
			    nOperation == MODEL_OPERATION_INSERT
				Help( , , 'Help', , STR0031, 1, 0 ) // Segmento Evento já implementado para este cliente.
				lRet :=	.F.
			EndIf
		End If
		
		If oModel:GetModel( 'G4L_MASTER' ):GetValue( 'G4L_LAZER' ) .And. lLazer
			If (nOperation == MODEL_OPERATION_UPDATE .And. oModel:GetModel( 'G4L_MASTER' ):GetValue( 'G4L_CODIGO' ) != ( cAlias )->G4L_CODIGO) .Or. ;
			    nOperation == MODEL_OPERATION_INSERT
				Help( , , 'Help', , STR0032, 1, 0 ) // Segmento Lazer já implementado para este cliente.
				lRet :=	.F.
			EndIf
		End If
		
		(cAlias)->(DbCloseArea())
			
		If lRet .And. oModel:GetModel( 'G4L_MASTER' ):GetValue( 'G4L_COMPAR' ) == "1"

			BeginSQL Alias cAlias
				
				COLUMN G4L_CORP		AS LOGICAL
				COLUMN G4L_EVENTO	AS LOGICAL
				COLUMN G4L_LAZER	AS LOGICAL
				
				SELECT G4L.G4L_CODIGO, G4L.G4L_CORP, G4L.G4L_EVENTO, G4L.G4L_LAZER
				FROM %Table:G4L% G4L
				WHERE G4L_FILIAL = %xFilial:G4L%
				AND G4L_CODIGO <> %Exp:cCodigo%
				AND G4L_CLIENT = %Exp:cCliente%
				AND G4L_COMPAR = %Exp:cCompar%
				AND %NotDel%
				
			EndSQL
			
			Do While !(cAlias)->(EOF())
				
				IIf( ( cAlias )->G4L_CORP	, lCorp		:=	.T.	,	)
				IIf( ( cAlias )->G4L_EVENTO	, lEvento	:=	.T.	,	)
				IIf( ( cAlias )->G4L_LAZER	, lLazer	:=	.T.	,	)
				
				(cAlias)->(DbSkip())
					
			EndDo
			
			If oModel:GetModel( 'G4L_MASTER' ):GetValue( 'G4L_CORP' ) .And. lCorp
				Help( , , 'Help', , STR0083, 1, 0 ) // Segmento Corporativo já compartilhado para este cliente.
				lRet :=	.F.
	
			End If
			
			If oModel:GetModel( 'G4L_MASTER' ):GetValue( 'G4L_EVENTO' ) .And. lEvento
				Help( , , 'Help', , STR0084, 1, 0 ) // Segmento Eventos já compartilhado para este cliente.
				lRet :=	.F.
			End If
			
			If oModel:GetModel( 'G4L_MASTER' ):GetValue( 'G4L_LAZER' ) .And. lLazer
				Help( , , 'Help', , STR0085, 1, 0 ) // Segmento Lazer já compartilhado para este cliente.
				lRet :=	.F.
			End If
			
			(cAlias)->(DbCloseArea())
		
		Endif		

		RestArea(aArea)
		
		If lRet
		
			For nX := 1 To oModelG63:Length()
				oModelG63:GoLine(nX)
				If !oModelG63:IsDeleted()
					For nY := 1 to oModelG67Qb:Length() 
						oModelG67Qb:GoLine(nY)
						If !oModelG67Qb:IsDeleted() .And. !Empty(oModelG67Qb:GetValue("G67_BASE"))
							cBase		:= oModelG67Qb:GetValue("G67_BASE")
							cEntidade	:= oModelG67Qb:GetValue("G67_CODEAD")
							If cBase == "1" .And. Empty(cEntidade)
								lRet := .F.
								cStrHelp  := STR0060 + AllTrim(Str(nY)) + STR0061 + oModelG63:GetValue("G63_SEQ") + STR0062 // ## Inconsistência na linha ## do painel Quebra da seqência ## do tipo de Fatura     
								Help( , , cStrHelp , , STR0063 , 1, 0 ) // Quando utilizada a base (Entidades Adicionais) é obrigatório indicar qual o código da entidade.
							Endif
						Endif
					Next nY
					
					For nZ := 1 to oModelG67Tot:Length() 
						oModelG67Tot:GoLine(nZ)
						If !oModelG67Tot:IsDeleted() .And. !Empty(oModelG67Tot:GetValue("G67_BASE"))
							cBase		:= oModelG67Tot:GetValue("G67_BASE")
							cEntidade	:= oModelG67Tot:GetValue("G67_CODEAD")
							If cBase == "1" .And. Empty(cEntidade)
								lRet := .F.
								cStrHelp  := STR0060 + AllTrim(Str(nZ)) + STR0064 + oModelG63:GetValue("G63_SEQ") + STR0062 // ## Inconsistência na linha ##  do painel Totalizador da sequência ## do tipo de Fatura  
								Help( , , cStrHelp , , STR0063 , 1, 0 ) // Quando utilizada a base (Entidades Adicionais) é obrigatório indicar qual o código da entidade.
							Endif
							If cBase $ "2|3" .And. oModelG67Tot:GetValue("G67_TPAGRU") == "2" .And. oModelG67Tot:GetValue("G67_TIPO") == "2"							
								lRet := .F.
								cStrHelp  := STR0060 + AllTrim(Str(nZ)) + STR0064 + oModelG63:GetValue("G63_SEQ") + STR0062 // ## Inconsistência na linha ##  do painel Totalizador da seqência ## do tipo de Fatura  
								Help( , , cStrHelp , , STR0105, 1, 0 ) //"Totalizador da Fatura de Apuração inválido. As Faturas de Apuração podem ser totalizadas apenas por Entidades Adicionais ou Filial de Venda."  
							Endif
						Endif
					Next nZ
					
				Endif
				
			Next nX
			
			oModelG63:GoLine(nG63)
		Endif

	EndIf
EndIf

If !IsBlind() .and. nOperation == MODEL_OPERATION_DELETE
	lRet := ApMsgNoYes( STR0025 +; // Ao Excluir o complemento também serão excluídos todas as definições comerciais e regras de obrigatoriedades.
						   Chr(13) + Chr(10) + Chr(13) + Chr(10) + ;
						   STR0026 ,; // Deseja Confirmar a exclusão ?
						   STR0027 )  // Exclusão - Complemento de Cliente

	Help( , , 'Help', , STR0033, 1, 0 ) // Este Complemento de Cliente não será excluído.
End If

FWRestRows(aSaveLines)
	
Return lRet

//---------------------------------------------------------------------------------
/*/{Protheus.doc} TA018LDFOP

Função utilizada no gatilho do campo G4T_GRUPO para preencher o modelo de dados do Grid G3K_DETAIL
com as FOP´s amarradas ao Grupo de Produtos informado neste campo.

@sample	TA018LDFOP(cGrupo)
@param 		cGrupo: código do Grupo de Produtos
@author 	Elton Teodoro Alves
@since 		13/05/2015
@version 	12.1.4
/*/
//---------------------------------------------------------------------------------
Function TA018LDFOP( cGrupo )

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
// Altera propriedades do modelo para permitir carregamento das Formas de Pagamentos
// amarradas ao grupo inserido pelo usuário
//+------------------------------------------------------------------------------------
If G3K->(DbSeek( xFilial( cAlias ) + cGrupo ))
	
	//+-------------------------------------------------------------------------------
	// Carrega manualmente as formas de pagamento pré amarradas ao Grupo de Produto
	//+-------------------------------------------------------------------------------
	Do While xFilial(cAlias) + cGrupo == G3K->G3K_FILIAL + G3K->G3K_CODGRP

		//+-----------------------------------------------------
		// Apenas altera conteúdo se for primeira linha inserida
		//+-----------------------------------------------------
		IIF(lFirstLine, lFirstLine := .F., oModelG3K:AddLine())

		oModelG3K:SetValue( 'G3K_FILIAL',	G3K->G3K_FILIAL )
		oModelG3K:SetValue( 'G3K_CODGRP',	G3K->G3K_CODGRP )
		oModelG3K:SetValue( 'G3K_CODFOP',	G3K->G3K_CODFOP )
		oModelG3K:SetValue( 'G3K_DSCFOP',	Posicione( 'G3N', 1, xFilial('G3N') + G3K->G3K_CODFOP, 'G3N_DESCR' ) )
		oModelG3K:SetValue( 'G3K_DEST'  ,	G3K->G3K_DEST )
		oModelG3K:SetValue( 'G3K_PESSOA',	G3K->G3K_PESSOA )
		G3K->(DbSkip())
	End Do

End If

//+------------------------------------------------------------------------------------
// Restaura propriedades do modelo para não permitir alteração do usuário
//+------------------------------------------------------------------------------------
oModelG3K:SetNoInsertLine( .T. )
oModelG3K:SetNoUpdateLine( .T. )
oModelG3K:SetNoDeleteLine( .T. )

RestArea( aAreaG3K )
RestArea( aArea )

oModelG3K:GoLine( 1 )
If ( ValType(oView) == "O" ) .AND. oView:ClassName() == "FWFORMVIEW" .AND. AllTrim(oView:GetModel():GetID()) == 'TURA018'
	oView:Refresh( 'VIEW_G3K_DETAIL' )
EndIf
Return

//---------------------------------------------------------------------------------
/*/{Protheus.doc} TA018POSVLD

Rotina utilizada para validação da Unidade de Negócio.
Caso seja informada, a unidade de negócio deve, obrigatoriamente, possuir o mesmo
segmento de negócio do complemento de cliente cadastrado.

@type 		function
@author 	Veronica de Almeida
@since 		21/09/2015
@version 	12.4.7
@param 		oFieldModel: objeto (objeto do modelo de dados )
@return 	lRet: lógico (indica se a unid. de negócio está válida (.T.) ou inválida (.F.))
@example	TA018POSVLD(oFieldModel)
/*/
//---------------------------------------------------------------------------------
Static Function TA018POSVLD(oFieldModel)

Local aArea		:= GetArea()
Local aSaveLines 	:= FWSaveRows()
Local lRet			:= .T.
Local oModel		:= FwModelActive()
Local oView		:= FwViewActive()
Local oModelG4M	:= oModel:GetModel('G4M_DETAIL')
Local oModelG4L	:= oModel:GetModel('G4L_MASTER')
Local cUniNegocio	:= oModelG4M:GetValue('G4M_UNINEG')
Local lLazer		:= oModelG4L:GetValue('G4L_LAZER')
Local lCorp		:= oModelG4L:GetValue('G4L_CORP')
Local lEvento		:= oModelG4L:GetValue('G4L_EVENTO')

If !Empty(cUniNegocio)
	ADK->(DbGoTop())
	ADk->(DbSetOrder(1))

	If ADK->(DbSeek( xFilial('ADK') + cUniNegocio))
		lLazer  := lLazer .And. ADK->ADK_LAZER
		lCorp	:= lCorp .And. ADK->ADK_CORP
		lEvento	:= lEvento .And. ADK->ADK_EVENTO

		If !lLazer .And. !lCorp .And. !lEvento
			lRet := .F.
			Help( , , STR0035, , STR0038, 1 , 0)	// "Atençao" // "Segmento da Unidade de Negócio diferente do Segmento do Complemento do Cliente."
		EndIf
	EndIf
EndIf

FWRestRows( aSaveLines )
RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} TUR18Act()
Na ativação do modelo converte as strings dos campos dos dias do mês e da semana em campos lógicos

@author Rogerio Melonio
@since 08/01/2016
@version P12
@return 
/*/
//--------------------------------------------------------------------
Function TUR18Act(oModel)
Local oModelG64	:= oModel:GetModel("G64_DETAIL") 
Local oModelG65	:= oModel:GetModel("G65_DETAIL") 
Local cDiasMes	:= ""
Local cDiasSem	:= ""
Local nX 		:= 1
Local cStrDia	:= ""
Local nCampo	:= 1
Local cCampo 	:= ""
Local nG64		:= 1
Local aSaveLines	:= FWSaveRows()

If oModel:GetOperation() == MODEL_OPERATION_INSERT

	oModelG65:LoadValue("G65_DIASEM","NNNNNNN")
	oModelG65:LoadValue("G65_DIAMES",Replicate("N",32))
Endif

oModelG64:GoLine(1)

FWRestRows(aSaveLines)

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} TUR18FEC()
Validação do campo G64_TPFECH

@author Rogerio Melonio
@since 08/01/2016
@version P12
@return 
/*/
//--------------------------------------------------------------------
Function TUR18FEC()
Local lRet		:= .T.
Local oModel	:= FWModelActive()
Local oModelG64	:= oModel:GetModel("G64_DETAIL")
Local oModelG65	:= oModel:GetModel("G65_DETAIL")
Local cTipoFech := oModelG64:GetValue("G64_TPFECH")
Local lSemanal  := .T.
Local lMensal	:= .T.
Local nCampo	:= 0
Local cCampo	:= ""
Local oView		:= FWViewActive()

If !Empty(cTipoFech)
	If cTipoFech == "2"
		lMensal := .F.
	Else
		lSemanal := .F.
	Endif
Endif

If !lSemanal .Or. !lMensal
	For nCampo := 1 To Len(aCamposG65)
		cCampo := aCamposG65[nCampo][01]
		oModelG65:LoadValue(cCampo,.F.)
	Next nCampo
	If lSemanal
		oModelG65:LoadValue("G65_DIASEM","NNNNNNN")
	ElseIf lMensal
		oModelG65:LoadValue("G65_DIAMES",Replicate("N",32))
	Endif
Endif

If ( ValType(oView) == "O" ) .AND. oView:ClassName() == "FWFORMVIEW" .AND. AllTrim(oView:GetModel():GetID()) == 'TURA018'
	oView:Refresh( 'VIEW_G65_DETAIL' )
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} TUR18APL()
Validação do campo G64_APLICA
Limpa Grid do grupo de produtos se foi selecionada opção = 2
@author Rogerio Melonio
@since 11/01/2016
@version P12
@return 
/*/
//--------------------------------------------------------------------
Function TUR18APL()
Local lRet		:= .T.
Local oModel	:= FWModelActive()
Local oModelG64	:= oModel:GetModel("G64_DETAIL")
Local oModelG68	:= oModel:GetModel("G68_DETAIL")
Local cAplica   := oModelG64:GetValue("G64_APLICA")
Local oView		:= FWViewActive()

If cAplica == "1"
	// limpa campo da relação do fechamento com Grupos de Produto
	oModelG64:LoadValue("G64_RELGRP"," ")
	// desbloqueia grid de grupo de produtos
	TUR18BlMd(oModelG68,.F.)
	// libera inclusão de linhas no grid de grupo de produtos
	oModel:GetModel('G68_DETAIL'):SetNoInsertLine(.F.)
ElseIf cAplica == "2"
	// desbloqueia grid de grupo de produtos
	TUR18BlMd(oModelG68,.F.)
	// deleta linhas digitadas do grid de grupo de produtos
	TUR18DlMd(oModelG68,'G68_CODGRP')
	// bloqueia inclusão de linhas no grid de grupo de produtos
	oModel:GetModel('G68_DETAIL'):SetNoInsertLine(.T.)
	// bloqueia grid de grupo de produtos
	TUR18BlMd(oModelG68,.T.)
Endif

If ( ValType(oView) == "O" ) .AND. oView:ClassName() == "FWFORMVIEW" .AND. AllTrim(oView:GetModel():GetID()) == 'TURA018'
	oView:Refresh( 'VIEW_G68_DETAIL' )
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} TUR18GRP()
Validação do campo G64_RELGRP 
Limpa Grid do grupo de produtos se foi selecionada opção = 2
@author Rogerio Melonio
@since 11/01/2016
@version P12
@return 
/*/
//--------------------------------------------------------------------
Function TUR18GRP(lRefreshFull)
Local lRet		:= .T.
Local oModel	:= FWModelActive()
Local oModelG64	:= oModel:GetModel("G64_DETAIL")
Local oModelG68	:= oModel:GetModel("G68_DETAIL")
Local cRelGrp   := oModelG64:GetValue("G64_RELGRP")
Local cAplica   := oModelG64:GetValue("G64_APLICA")
Local oView		:= FWViewActive()
Local cStrHelp	:= ""
DEFAULT lRefreshFull := .T.

If cAplica == "2" .And. cRelGrp == "1"
	cStrHelp  := STR0060 + AllTrim(Str(oModelG64:GetLine())) + STR0081 // ##  Inconsistência na linha ## da aba parâmetro de fechamento. 
	lRet := .F.
	Help( , , cStrHelp , , STR0082 , 1, 0 ) // Para Aplicação Apuração o campo Reclacionamento com Grupo de Produto deve ser sempre 2 – Todos.
Endif

If lRet
	If cRelGrp == "1"
		// desbloqueia grid de grupo de produtos
		TUR18BlMd(oModelG68,.F.)
		// libera inclusão de linhas no grid de grupo de produtos
		oModel:GetModel('G68_DETAIL'):SetNoInsertLine(.F.)
	ElseIf cRelGrp == "2"
		// desbloqueia grid de grupo de produtos
		TUR18BlMd(oModelG68,.F.)
		// deleta linhas digitadas do grid de grupo de produtos
		TUR18DlMd(oModelG68,'G68_CODGRP')
		// bloqueia inclusão de linhas no grid de grupo de produtos
		oModel:GetModel('G68_DETAIL'):SetNoInsertLine(.T.)
		// bloqueia grid de grupo de produtos
		TUR18BlMd(oModelG68,.T.)
	Endif
	If ( ValType(oView) == "O" ) .AND. oView:ClassName() == "FWFORMVIEW" .AND. AllTrim(oView:GetModel():GetID()) == 'TURA018'
		If lRefreshFull
			oView:Refresh()
		Else
			oView:Refresh("VIEW_G64_DETAIL")	
		EndIf
	EndIf
Endif

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} TUR18CPG()
Validação do campo G64_CONDPG 
Valida se a condição de pagamento com tipo 9 existe na tabela G66
@author Rogerio Melonio
@since 11/01/2016
@version P12
@return 
/*/
//--------------------------------------------------------------------
Function TUR18CPG()
Local lRet		:= .T.
Local oModel	:= FWModelActive()
Local oModelG64	:= oModel:GetModel("G64_DETAIL")
Local cCondPg	:= oModelG64:GetValue("G64_CONDPG")
Local cTipo		:= ""

cTipo := Posicione("SE4",1,xFilial("SE4")+AllTrim(cCondPg),"E4_TIPO")

If cTipo == "9"
	G66->(dbSetOrder(1))
	lRet := G66->(MsSeek(xFilial("G66")+AllTrim(cCondPg)))
	If !lRet
		Help('',1,'TURA18NOG66')
	Endif
Endif

Return lRet

//-------------------------------------------------------------------
/*{Protheus.doc}TUR18BlMd()
Função que bloqueia ou desbloqueia um modelo

@author Rogerio Melonio
@since 11/01/2016
@version P12
*/
//-------------------------------------------------------------------
Function TUR18BlMd(oModel,lBloqueia,lOnlyUpd)
Default lOnlyUpd := .F.

If lOnlyUpd
	oModel:SetNoDeleteLine(.T.)
	oModel:SetNoInsertLine(.T.)
	oModel:SetNoUpdateLine(.F.)
Else
	oModel:SetNoDeleteLine(lBloqueia)
	oModel:SetNoUpdateLine(lBloqueia)
	oModel:SetNoInsertLine(lBloqueia)
EndIf

Return Nil

//-------------------------------------------------------------------
/*{Protheus.doc}TUR18DlMd()
Função que deleta todos os registros de um modelo

@author Rogerio Melonio
@since 11/01/2016
@version P12
*/
//-------------------------------------------------------------------
Function TUR18DlMd(oModel,cCampo)
Local nI			:= 1
Local aSaveLines	:= FWSaveRows()
Local lCanInsLin	:= oModel:CanInsertLine()

If !Empty(oModel:GetValue(cCampo))
	//Verifica se não pode inserir linha e libera
	If !lCanInsLin
		oModel:SetNoInsertLine( .F. )
	EndIf
	//Deleta todas as linhas 
	For nI := oModel:Length() to  1 Step -1
		oModel:Goline(nI)
		oModel:DeleteLine(.T.,.T.)
	Next nI
	//Adiciona uma nova linha e troca o valor dela com a ultima linha que ficou como deletada
	nNewLine := oModel:AddLine()
	oModel:LineShift(1,nNewLine)
	//deleta novamente
	For nI := oModel:Length() to  1 Step -1
		oModel:Goline(nI)
		oModel:DeleteLine(.T.,.T.)
	Next nI
	//tira o delete da linha em branco
	oModel:UnDeleteLine()
	//Limpa o modelo da Grid como se não tivesse alteração, porém, NÃO deve ser utilizado sozinho na ALTERAÇÃO, pois,;
	//limpa apenas o que está na memória (modelo) e não no banco de dados, permanecendo os dados no banco após o commit.;
	//No caso desta função primeiro deletamos todas as linhas e apenas chamamos o ClearData para limpar a última linha em branco 
	oModel:ClearData()
EndIf

//Devolve para a posição anterior
If !lCanInsLin
	oModel:SetNoInsertLine( .T. )
EndIf

FWRestRows(aSaveLines)
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} TUR09Grv()
Gravacao do Complemento de condição de pagamento
Converte os flags dos campos dos dias do mês e da semana em string

@author Rogerio Melonio
@since 05/01/2016
@version P12
@return lRet
/*/
//--------------------------------------------------------------------
Function TUR18Grv(oModel)
Local lRet			:= .T.
Local nCampo		:= 0
Local oModelG63		:= oModel:GetModel("G63_DETAIL")
Local oModelG64		:= oModel:GetModel("G64_DETAIL")
Local oModelG65		:= oModel:GetModel("G65_DETAIL")
Local oModelG67Qb	:= oModel:GetModel("G67_QUEBRA")
Local oModelG67Tot	:= oModel:GetModel("G67_TOTAL")

Local cDiasSem	:= ""
Local cDiasMes	:= ""
Local cFlag		:= "S"
Local cCampo 	:= ""
Local nX		:= 0
Local nY		:= 0
Local nZ		:= 0

If ( oModel:GetOperation() = MODEL_OPERATION_INSERT ) .Or. ( oModel:GetOperation() = MODEL_OPERATION_UPDATE )  

	For nX := 1 To oModelG63:Length()
		oModelG63:GoLine(nX)
		If !oModelG63:IsDeleted()

			For nY := 1 to oModelG67Qb:Length() 
				oModelG67Qb:GoLine(nY)
				If !oModelG67Qb:IsDeleted()
					oModelG67Qb:LoadValue("G67_CODIGO"	,oModelG63:GetValue("G63_CODIGO"))
					oModelG67Qb:LoadValue("G67_SEQ"		,oModelG63:GetValue("G63_SEQ"))
					oModelG67Qb:LoadValue("G67_TIPO"	,oModelG63:GetValue("G63_TIPO"))
					oModelG67Qb:LoadValue("G67_TPAGRU"	,"1")
				Endif
			Next nY
			
			For nZ := 1 to oModelG67Tot:Length() 
				oModelG67Tot:GoLine(nZ)
				If !oModelG67Tot:IsDeleted()
					oModelG67Tot:LoadValue("G67_CODIGO"	,oModelG63:GetValue("G63_CODIGO"))
					oModelG67Tot:LoadValue("G67_SEQ"	,oModelG63:GetValue("G63_SEQ"))
					oModelG67Tot:LoadValue("G67_TIPO"	,oModelG63:GetValue("G63_TIPO"))
					oModelG67Tot:LoadValue("G67_TPAGRU"	,"2")
				Endif
			Next nZ
			
		Endif
		
	Next nX

	For nX := 1 To oModelG64:Length()
		oModelG64:GoLine(nX)
		If !oModelG64:IsDeleted()
			cDiasSem	:= ""
			cDiasMes	:= ""
			For nCampo := 1 To Len(aCamposG65)
				cCampo := aCamposG65[nCampo][01]
				If oModelG65:GetValue(cCampo)
					cFlag := "S"
				Else
					cFlag := "N"
				Endif
				If nCampo <= 32
					cDiasMes += cFlag
				Else
					cDiasSem += cFlag
				Endif
			Next nCampo
			oModelG65:LoadValue("G65_DIAMES",cDiasMes)
			oModelG65:LoadValue("G65_DIASEM",cDiasSem)
		Endif 
	Next nX
	
Endif

lRet := FWFormCommit(oModel)
 
Return lRet

//------------------------------------------------------------------
/*/{Protheus.doc} Tur18Dia
Rotina que retorna modo de edição dos campos dos dias do mês da condição de pagamento
@author Rogerio Melonio
@since 12/01/2016
/*/
//-------------------------------------------------------------------
Function Tur18Dia()
Local oModel 	:= FWModelActive()
local oModelG64	:= oModel:GetModel("G64_DETAIL")
Local cTipoFech := oModelG64:GetValue("G64_TPFECH")
Local lRet 		:= .T.

lRet := ( cTipoFech <> "2" )

Return(lRet) 

//------------------------------------------------------------------
/*/{Protheus.doc} Tur18Sem
Rotina que retorna modo de edição dos campos dos dias da semana da condição de pagamento
@author Rogerio Melonio
@since 12/01/2016
/*/
//-------------------------------------------------------------------
Function Tur18Sem()
Local oModel 	:= FWModelActive()
local oModelG64	:= oModel:GetModel("G64_DETAIL")
Local cTipoFech := oModelG64:GetValue("G64_TPFECH")
Local lRet 		:= .T.

lRet := ( cTipoFech = "2" )

Return(lRet) 

//------------------------------------------------------------------
/*/{Protheus.doc} Tu18ChgLine
Rotina para desbloquear partes do modelo conforme o preenchimento do campo Aplicação
Executada na troca de linha do grid Parâmetros de Fechamento   
@author Rogerio Melonio
@since 12/01/2016
/*/
//-------------------------------------------------------------------
Function Tu18ChgLine(oView, cViewID)
Local oModel 	:= FWModelActive()
local oModelG64	:= oModel:GetModel("G64_DETAIL")
Local oModelG68	:= oModel:GetModel("G68_DETAIL")
Local cAplica   := oModelG64:GetValue("G64_APLICA")
Local cGrupo    := oModelG64:GetValue("G64_RELGRP")

If oModel:GetOperation() = MODEL_OPERATION_INSERT .Or. oModel:GetOperation() = MODEL_OPERATION_UPDATE 
	If cAplica == "2" .Or. cGrupo == "2"
		// bloqueia inclusão de linhas no grid de grupo de produtos
		oModel:GetModel('G68_DETAIL'):SetNoInsertLine(.T.)
		// bloqueia grid de grupo de produtos
		TUR18BlMd(oModelG68,.T.)
	Else
		// desbloqueia grid de grupo de produtos
		TUR18BlMd(oModelG68,.F.)
		// libera inclusão de linhas no grid de grupo de produtos
		oModel:GetModel('G68_DETAIL'):SetNoInsertLine(.F.)
	Endif
	
	If !Empty(cAplica)
		oModelG64:SetValue("G64_APLICA",cAplica)
	Endif

Endif

Return Nil

//------------------------------------------------------------------
/*/{Protheus.doc} Tur18VldEAD
Rotina de pós-validação da linha do grid das Bases de Agrupamento 
@author Rogerio Melonio
@since 13/01/2016
/*/
//-------------------------------------------------------------------
Function Tur18VldEAD(nPainel)
Local lRet			:= .T.
Local oModel 		:= FWModelActive()
Local oModelG67Qb	:= oModel:GetModel("G67_QUEBRA")
Local oModelG67Tot	:= oModel:GetModel("G67_TOTAL")
Local cBase			:= ""
Local cEntidade		:= ""
Local cStrHelp		:= ""
Local nLinQueb		:= oModelG67Qb:GetLine()
Local nLinTot		:= oModelG67Tot:GetLine()
Local aSaveLines	:= FWSaveRows()
Local nLinQB		:= 0
Local nLinTT		:= 0 

If nPainel = 1
	// recupera campos do painel Quebra
	cBase 	  := oModelG67Qb:GetValue("G67_BASE")
	cEntidade := oModelG67Qb:GetValue("G67_CODEAD")
	cStrHelp  := STR0060 + AllTrim(Str(oModelG67Qb:GetLine())) + STR0065 // ##  Inconsistência na linha ## do painel Quebra.  
Else
	// recupera campos do painel Totalizador
	cBase 	  := oModelG67Tot:GetValue("G67_BASE")
	cEntidade := oModelG67Tot:GetValue("G67_CODEAD")
	cStrHelp  :=STR0060 + AllTrim(Str(oModelG67Tot:GetLine())) + STR0066 // ##  Inconsistência na linha ## do painel Totalizador.   
Endif

// verifica preenchimento do código base X entidade adicional
If cBase == "1"
	If Empty(cEntidade)
		lRet := .F.
		Help( , , cStrHelp , , STR0063 , 1, 0 ) // Quando utilizada a base (Entidades Adicionais) é obrigatório indicar qual o código da entidade.
	Endif 
Else
	If !Empty(cEntidade)
		lRet := .F.
		Help( , , cStrHelp , , STR0067 , 1, 0 ) // Quando utilizada a base (Solicitantes / Grupo de Produtos) não é necessário indicar o código da entidade.
	Endif 
Endif

// verifica duplicidade de código base no outro painel
If lRet
	If nPainel = 1
		For nLinTT := 1 To oModelG67Tot:Length() 
			oModelG67Tot:GoLine(nLinTT)
			If !oModelG67Tot:IsDeleted() .And. oModelG67Tot:GetValue("G67_BASE") == cBase
				lRet := .F.
				Help( , , cStrHelp , , STR0068 , 1, 0 ) // Base de agrupamento + código de entidade já informados no painel Totalizador.
				Exit
			Endif
		Next
		oModelG67Tot:GoLine(nLinTot)
	Else
		For nLinQB := 1 To oModelG67Qb:Length() 
			oModelG67Qb:GoLine(nLinQB)
			If !oModelG67Qb:IsDeleted() .And. oModelG67Qb:GetValue("G67_BASE") == cBase
				lRet := .F.
				Help( , , cStrHelp , , STR0069 , 1, 0 ) // Base de agrupamento + código de entidade já informados no painel Quebra.				Exit
			Endif
		Next
		oModelG67Qb:GoLine(nLinQueb)
	Endif
Endif

FWRestRows(aSaveLines)

Return lRet

//------------------------------------------------------------------
/*/{Protheus.doc} Tur18Whe
Rotina que retorna modo de edição dos campos de código de entidade adicional
@author Rogerio Melonio
@since 13/01/2016
/*/
//-------------------------------------------------------------------
Function Tur18Whe()
Local lRet 			:= .T.
Local oView			:= FWViewActive()
Local oModel 		:= FWModelActive()
Local oModelG67Qb	:= oModel:GetModel("G67_QUEBRA")
Local oModelG67Tot	:= oModel:GetModel("G67_TOTAL")
Local aIdCampo		:= Nil
Local cBase			:= ""

If ValType(oView) == "O" .And. oView:lactivate 

	aIdCampo	:= oView:GetCurrentSelect() // [1] = ID do formulário, [2] = ID do campo 

	If aIdCampo[1] == 'VIEW_G67_QUEBRA'
		cBase := oModelG67Qb:GetValue("G67_BASE")
	Else
		cBase := oModelG67Tot:GetValue("G67_BASE")
	Endif 

	lRet := ( cBase == "1" )

Endif 

Return(lRet) 

//------------------------------------------------------------------
/*/{Protheus.doc} Tur18Base
Rotina que o valida base de apuração de Quebra e Totalizador
@author Rogerio Melonio
@since 13/01/2016
/*/
//-------------------------------------------------------------------
Function Tur18Base(oModelG67)
Local lRet 			:= .T.
Local oModel 			:= FWModelActive()
Local oModelG67Qb		:= oModel:GetModel("G67_QUEBRA")
Local oModelG67Tot	:= oModel:GetModel("G67_TOTAL")
Local cBase			:= ""
Local nLinQueb		:= oModelG67Qb:GetLine()
Local nLinTot			:= oModelG67Tot:GetLine()
Local aSaveLines		:= FWSaveRows()
Local cStrHelp		:= ""
Local nLinQB			:= 0
Local nLinTT			:= 0

If oModelG67:GetId() == "G67_QUEBRA"
	cBase := oModelG67Qb:GetValue("G67_BASE")
	If oModel:GetModel("G63_DETAIL"):GetValue("G63_TIPO") == '2' .AND. cBase == '6' 
		lRet := .F.
		Help( , , , , STR0106  , 1, 0 ) // "Não pode ser utilizado quebra por RV para Apuração." 
	Else
		For nLinTT := 1 To oModelG67Tot:Length() 
			oModelG67Tot:GoLine(nLinTT)
			If !oModelG67Tot:IsDeleted() .And. oModelG67Tot:GetValue("G67_BASE") == cBase 
				lRet := .F.
				cStrHelp  := STR0060 + AllTrim(Str(oModelG67Qb:GetLine())) + STR0065 // ## Inconsistência na linha ## do painel Quebra.
				Help( , , cStrHelp , , STR0068 , 1, 0 ) // Base de agrupamento + código de entidade já informados no painel Totalizador.
				Exit
			Endif
		Next
	EndIf
	oModelG67Tot:GoLine(nLinTot)
	
Else
	cBase 	  := oModelG67Tot:GetValue("G67_BASE")
	If cBase $ '5|6' 
		lRet := .F.
		Help( , , , , STR0107  , 1, 0 ) // "Não pode ser utilizado totalizador por Quantidade e RV." 
	Else
		For nLinQB := 1 To oModelG67Qb:Length() 
			oModelG67Qb:GoLine(nLinQB)
			If !oModelG67Qb:IsDeleted() .And. oModelG67Qb:GetValue("G67_BASE") == cBase
				lRet := .F.
				cStrHelp  := STR0060 + AllTrim(Str(oModelG67Tot:GetLine())) + STR0066 // ## Inconsistência na linha ## do painel Totalizador.
				Help( , , cStrHelp , , STR0069 , 1, 0 ) // "Base de agrupamento + código de entidade já informados no painel Quebra." 
				Exit
			Endif
		Next
	EndIf

	oModelG67Qb:GoLine(nLinQueb)
Endif 


FWRestRows(aSaveLines)

Return(lRet) 



//------------------------------------------------------------------
/*/{Protheus.doc} Tur18Ead
Rotina que o valida código de entidade adicional informado nos grids Quebra e Totalizador
@author Rogerio Melonio
@since 13/01/2016
/*/
//-------------------------------------------------------------------

Function Tur18Ead(oModelG67)

Local oModel   	:= FwModelActive()
Local lRet			:= .T.
Local aArea		:= GetArea()
Local oModelG4L	:= oModel:GetModel('G4L_MASTER')
Local cCliente	:= oModelG4L:GetValue('G4L_CLIENT')
Local cLoja		:= oModelG4L:GetValue('G4L_LOJA')
Local lCompart	:= oModelG4L:GetValue('G4L_COMPAR') == "1"
Local lCorp		:= oModelG4L:GetValue('G4L_CORP')
Local lEvento		:= oModelG4L:GetValue('G4L_EVENTO')
Local lLazer		:= oModelG4L:GetValue('G4L_LAZER')
Local cCodEnt		:= ""
Local cAliasCli	:= GetNextAlias()
Local cWhere		:= ""

	
cCodEnt := oModelG67:GetValue("G67_CODEAD")

If lCorp
	cWhere += " G4L.G4L_CORP = 'T' AND "
EndIf
If lEvento
	cWhere += " G4L.G4L_EVENTO = 'T' AND "
EndIf
If lLazer
	cWhere += " G4L.G4L_LAZER = 'T' AND "
EndIf
cWhere := '%'+ cWhere +'%'

BeginSQL Alias cAliasCli
	SELECT A1_COD CLIENTE, A1_LOJA LOJA, G3F_TIPO CODEAD, G3F_OBRIGA OBRIGAT, G3F_MSBLQL BLOQUE 
	FROM %Table:SA1% SA1
	LEFT JOIN %Table:G4L% G4L ON
	G4L.G4L_FILIAL = %xFilial:G4L% AND
	G4L.G4L_CLIENT = SA1.A1_COD AND
	G4L.G4L_LOJA = SA1.A1_LOJA AND
	%Exp:cWhere%
	G4L.%NotDel%
	LEFT JOIN %Table:G3F% G3F ON
	G3F.G3F_FILIAL = %xFilial:G3F% AND
	G3F.G3F_CODCLI =  SA1.A1_COD AND
	G3F.G3F_LOJA = SA1.A1_LOJA AND
	G3F.G3F_TIPO = %Exp:cCodEnt% AND
	G3F.%NotDel%
	WHERE 
	SA1.A1_FILIAL = %xFilial:SA1% AND
	SA1.A1_COD = %Exp:cCliente% AND
	((SA1.A1_LOJA <> %Exp:cLoja% AND G4L.G4L_CODIGO IS NULL) OR SA1.A1_LOJA = %Exp:cLoja%) AND
	SA1.%NotDel%
EndSQL

While lRet .And. (cAliasCli)->(!Eof())
	
	If !Empty((cAliasCli)->CODEAD)
		If (cAliasCli)->BLOQUE == '1'
			lRet := .F.
			Help(,,'BLOQUEADA',,"Entidade Adicional bloqueada na Loja: "+ (cAliasCli)->LOJA, 1, 0 )
		Else
			If (cAliasCli)->OBRIGAT == "2"
				lRet := .F.
				Help(,,'NAO_OBRIGAT',,"Entidade Adicional deve ser obrigatória na Loja: "+ (cAliasCli)->LOJA , 1, 0 )
			EndIf
		Endif
	Else
		lRet := .F.
		Help(,,'SEM_ENTIDADE',,"Entidade Adicional não cadastrada para a Loja: "+ (cAliasCli)->LOJA, 1, 0 )
	EndIf
	
	(cAliasCli)->(DbSkip())
EndDo


RestArea(aArea)

Return lRet


//------------------------------------------------------------------
/*/{Protheus.doc} TA018SIMUL
Rotina de simulação de parcelas do parâmetro de fechamento posicionado
@param oView, Objeto, Referência ao Objeto da View
@author Rogerio Melonio
@since 14/01/2016
/*/
//-------------------------------------------------------------------
Function TA018SIMUL(oView)
Local oModel    := FwModelActive()
local oModelG64	:= oModel:GetModel("G64_DETAIL")
Local oModelG65	:= oModel:GetModel("G65_DETAIL")
Local oDlg      := nil
Local oSayData  := nil
Local oSayValor := nil
Local oGetData  := nil
Local oGetValor := nil
Local dGetData  := dDataBase
Local nGetValor := 0
Local oButSimul := nil
Local oButClose := nil
Local cTitulo   := ''

If !Empty( oModelG64:GetValue("G64_CONDPG") )

	cTitulo := ' / ' + STR0070 + ' / ' + STR0071 + ' - ' + oModelG64:GetValue( 'G64_ITEM' ) // ## Simulação de Fechamento e parcelas ## Item
		
	DEFINE MSDIALOG oDlg TITLE STR0072 FROM 000, 000  TO 150, 250 COLORS 0, 16777215 PIXEL // Informe Data e Valor do Faturamento 
		
		@ 005, 005 SAY oSayDataadmin PROMPT STR0073 SIZE 025, 007 OF oDlg COLORS 0, 16777215 PIXEL // Data 
		@ 005, 060 MSGET oGetData VAR dGetData SIZE 060, 010 OF oDlg COLORS 0, 16777215 HASBUTTON PIXEL
		
		@ 020, 005 SAY oSayValor PROMPT STR0074 SIZE 025, 007 OF oDlg COLORS 0, 16777215 PIXEL // Valor
		@ 020, 060 MSGET oGetValor VAR nGetValor SIZE 060, 010 OF oDlg COLORS 0, 16777215 PICTURE "@E 999,999,999.99" COLORS 0, 16777215 HASBUTTON PIXEL
		
		@ 060, 045 BUTTON oButSimul PROMPT STR0075 SIZE 037, 012 OF oDlg ACTION ; // Simular 
		Eval( { || If( VldDtVlr( nGetValor, dGetData ), ListParc( dGetData, nGetValor, oModelG64, oModelG65, cTitulo ), nil ) } ) PIXEL
		@ 060, 085 BUTTON oButClose PROMPT STR0076 SIZE 037, 012 OF oDlg ACTION oDlg:End() PIXEL // Fechar
		
		ACTIVATE MSDIALOG oDlg CENTERED
Else

	Help( , , 'Help', , STR0090, 1, 0 ) // Parâmetros de Fechamento devem ser informados para executar a simulação.
	
Endif

Return

/*/{Protheus.doc} ListParc
Monta as parcelas do parâmetro de fechamento posicionado
@param dGetData, Data, Data informada pelo usuário
@param nGetValor, Numero, Valor informado pelo usuário
@param oModelG64, Objeto, Model da tabela G65
@param oModelG65, Objeto, Model da tabela G65
/*/
Static Function ListParc( dGetData, nGetValor, oModelG64, oModelG65, cTitulo )
Local oLstBox   := nil
Local aLstBox   := {}
Local aDiasFech := {}
Local aExcecoes := {}
Local nCampo    := 1
Local cCampo	:= ""
Local oButClose := nil
Local oDlg      := nil
Local aSemana   := { STR0052 , STR0046, STR0047, STR0048, STR0049, STR0050, STR0051 } // 'Domingo', 'Segunda-Feira', 'Terça-Feira', 'Quarta-Feira', 'Quinta-Feira', 'Sexta-Feira', 'Sábado'
Local aDow 		:= { 'DIADOM', 'DIASEG', 'DIATER', 'DIAQUA', 'DIAQUI', 'DIASEX', 'DIASAB' }
Local cCondPg	:= oModelG64:GetValue("G64_CONDPG")
Local cTipo		:= Posicione("SE4",1,xFilial("SE4")+cCondPg,"E4_TIPO") 
Local cDiaMes	:= ""
Local cDiaSem	:= ""
Local cStrDia	:= ""
Local nX 		:= 1
Local nQtdParc	:= 1
Local nQtdDia	:= 1
Local nQtdTran	:= 0
Local cTipoCont	:= "1"
Local cFeriado	:= "1"
Local cIniCont	:= "1"
Local lSeek		:= .F.
Local cCampoSimu:= ""	
Local lIsFat	:= .F.
Local aVenc		:= {}
Local aParcelas	:= {}

//+------------------+
//| Gera as parcelas |
//+------------------+
	
// Carrega dias de Fechamento
While nCampo <= Len(aCamposG65)
   	cCampo := aCamposG65[nCampo][01]
	If nCampo <= 31
		cCampoSimu := "G65_DIAM" + Alltrim(Str(nCampo))
	ElseIf nCampo = 32
		cCampoSimu := "G65_UDIA"
	Else
		cCampoSimu := cCampo
	Endif
	aAdd( aDiasFech, { cCampoSimu, oModelG65:GetValue(cCampo)  } )
	nCampo++
EndDo
	
// Carrega dias de Exceção
nCampo    := 1
G66->(dbSetOrder(1))
lSeek := G66->(MsSeek(xFilial("G66")+cCondPg))

If cTipo == "9" .And. lSeek
	cDiaMes		:= G66->G66_DIAMES	
	cDiaSem 	:= G66->G66_DIASEM
	nQtdParc	:= G66->G66_QTDPAR
	nQtdDia		:= G66->G66_QTDDIA
	nQtdTran	:= G66->G66_QTDIAT
	cTipoCont	:= G66->G66_CONTG
	cFeriado	:= G66->G66_FERIAD
	cIniCont	:= G66->G66_INCCNT 
	
	While nX <= Len(cDiaMes)
		cStrDia := Substr(cDiaMes,nX,1)
		If nX <= 31
			cCampoSimu := "G66_DIAM" + Alltrim(Str(nCampo))
		Else
			cCampoSimu := "G66_UDIA"
		Endif
		
		If cStrDia == "S"
			aAdd( aExcecoes, { cCampoSimu , .T. } )
		Else
			aAdd( aExcecoes, { cCampoSimu , .F. } )
		Endif
		nX++
		nCampo++
	EndDo

	nCampo 	:= 33
	nX 		:= 1
	While nX <= Len(cDiaSem)
		cStrDia := Substr(cDiaSem,nX,1)
		cCampo := aCamposG65[nCampo][01]
		cCampoSimu := StrTran(cCampo, "G65_" , "G66_"  )
		If cStrDia == "S"
			aAdd( aExcecoes, { cCampoSimu , .T. } )
		Else
			aAdd( aExcecoes, { cCampoSimu , .F. } )
		Endif
		nX++
		nCampo++
	EndDo

	aLstBox := TRGeraParcelas( dGetData, nGetValor, nQtdParc, nQtdDia, nQtdTran,cTipoCont, cFeriado, cIniCont, aDiasFech, aExcecoes )
Else
	// aLstBox := TRGeraParcelas( dGetData, nGetValor, nQtdParc, nQtdDia, nQtdTran,cTipoCont, cFeriado, cIniCont, aDiasFech, aExcecoes )
	//+--------------------------------------------+
	//| Verificando se data é apta para fechamento |
	//+--------------------------------------------+
	// Verifica se o dia é uma das datas Flegadas
	lIsFat	:= aDiasFech[ aScan( aDiasFech, { | X | X[ 1 ] == 'G65_DIAM' + cValToChar( Day( dGetData ) ) } ) ][ 2 ]
	
	// Verifica se é o último dia do mês e se este está flegado
	lIsFat	:=	( aDiasFech[ aScan( aDiasFech, { | X | X[ 1 ] == 'G65_UDIA'  } ) ][ 2 ] ) .Or. lIsFat
	
	// Verifica se é um dia da semana flegado
	lIsFat	:=	( aDiasFech[ aScan( aDiasFech, { | X | X[ 1 ] == 'G65_' + aDow[ Dow( dGetData ) ] } ) ][ 2 ] ) .Or. lIsFat
	
	aAdd( aLstBox, lIsFat )

	aVenc := Condicao(nGetValor,cCondPg,,dGetData)
	
	For nX := 1 To Len(aVenc)
		aAdd( aParcelas, { aVenc[nX][1], aVenc[nX][2] } )
	Next
	
	aAdd( aLstBox, aParcelas )
	
Endif
	
For nX := 1 To Len( aLstBox[ 2 ] )
	aSize( aLstBox[ 2, nX ], 4 )
	aLstBox[ 2, nX, 3 ] := aSemana[ Dow( aLstBox[ 2, nX, 1 ] ) ]
	aLstBox[ 2, nX, 4 ] := If( TRFeriado( aLstBox[ 2, nX, 1 ] ), "Sim", "Não" )
Next nX
	
If ! aLstBox[ 1 ]
	ApMsgAlert( STR0077 , STR0035 ) // ## Data não Permitida para Fechamento. ## "Atenção"
EndIf
	
DEFINE MSDIALOG oDlg TITLE STR0078 + cTitulo FROM 000, 000  TO 500, 500 COLORS 0, 16777215 PIXEL // "Parcelas Geradas"
	
@ 005, 005 LISTBOX oLstBox Fields HEADER STR0073,STR0055,STR0079,STR0074 SIZE 240, 225 OF oDlg PIXEL ColSizes 50,50 // "Data","Dias da Semana","Feriado","Valor"
oLstBox:lHScroll := .F.
oLstBox:SetArray( aLstBox[ 2 ] )
oLstBox:bLine := { || {	;
	aLstBox[ 2, oLstBox:nAt, 1 ],;
	aLstBox[ 2, oLstBox:nAt, 3 ],;
	aLstBox[ 2, oLstBox:nAt, 4 ],;
	Transform( aLstBox[ 2, oLstBox:nAt, 2 ], "@E 999,999,999.99" ) } }
	
@ 235, 210 BUTTON oButClose PROMPT STR0076 SIZE 037, 012 OF oDlg ACTION oDlg:End() PIXEL // Fechar
	
ACTIVATE MSDIALOG oDlg CENTERED
	
Return

//------------------------------------------------------------------
/*/{Protheus.doc} VldDtVlr
Verifica se os parâmetros nGetValor e dGetData da função TA018SIMUL são válidos e avisa se forem inválidos
@param nValor, Numero, Valor a ser validado
@param dData, Data, Data a ser validada
@author Rogerio Melonio
@since 14/01/2016
@return Lógico Indica se ambos os valores são válidos
/*/
//-------------------------------------------------------------------
Static Function VldDtVlr( nValor, dData)
Local	lRet	:=	.T.
	
If nValor <= 0 .Or. dData == cToD('  /  /  ')
	ApMsgAlert( STR0080 , STR0035 ) // Atenção - Informe uma data igual ou maior que a data base e um valor válido.
	lRet	:=	.F.
EndIf
	
Return lRet


//---------------------------------------------------------------------------------
/*/{Protheus.doc} TA018VLDFOP

Função utilizada na validadação da linha dos modelos de dados G4O_ADCION e G4O_RESTR
Verifica a seguinte regra:
- A FOP informada na Grid G4O_ADCION não pode ser repetida na Grid G4O_RESTR
- A FOP informada na Grid G4O_RESTR  não pode ser repetida na Grid G4O_ADCION
- A FOP informada na Grid G4O_RESTR  deve estar contida na Grid de G3K_DETAIL 

@sample	TA018VLDFOP(oModel,nLinha)
@param 		oModel: objeto do modelo de dados da Grid
@param 		nLinha: número da linha posicionada na Grid
@return 	lRet: indica se a linha está válida (.T.) ou não (.F.)
@author 	Elton Teodoro Alves
@since 		13/05/2015
@version 	12.1.4
/*/
//---------------------------------------------------------------------------------
Function TA018VLDFOP( cCodFop, oModel )

Local lRet			:= .T.
Local oModMaster	:= FwModelActive()
Local oModelG3K	:= oModMaster:GetModel('G3K_DETAIL')
Local nLine		:= 0
Local cIdModel	:= oModel:GetId()
Local cFop			:= oModel:GetValue( 'G4O_FOP' )
Local cCodGrp		:= oModelG3K:GetValue( 'G3K_CODGRP'  )
Local lExist		:= .F.

For nLine := 1 To oModelG3K:Length( .T. )
	If oModelG3K:GetValue( 'G3K_CODFOP' , nLine) == cFop
		lExist := .T.
		Exit
	End If
Next nLine

If cIdModel == 'G4O_RESTR'
	If !lExist
		lRet := .F.
		Help('TURA018', 1, STR0022, , I18N(STR0036, {cFop, cCodGrp}) , 1, 0 )	// "Atenção"	// "Forma de Pagamento Restringida: #1 não está associada ao Grupo de Produtos: #2."
	EndIf
ElseIf cIdModel == 'G4O_ADCION'
	If lExist
		lRet := .F.
		Help('TURA018', 1, STR0022, , I18N(STR0037, {cFop, cCodGrp}), 1, 0 )	// "Atenção"	// "Forma de Pagamento Adicional: #1 já está associada ao Grupo de Produtos: #2."
	EndIf
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} Tur18Load
Na carga do modelo converte as strings dos campos dos dias do mês e da semana em campos lógicos
@author rogerio.melonio
@since 28/01/2016
@version 
/*/
//-------------------------------------------------------------------
Function Tur18Load(oFieldModel,lCopy)
Local aLoad 	:= {}
Local aCampos 	:= {}
Local cDiasMes	:= "" // G65->G65_DIAMES
Local cDiasSem	:= "" // G65->G65_DIASEM
Local nX 		:= 1
Local cStrDia	:= ""
Local nCampo	:= 1
Local cCampo 	:= ""
Local lFlag		:= .T.
Local oModelG64 := oFieldModel:GetModel():GetModel("G64_DETAIL") 
Local cCodigo	:= oModelG64:GetValue("G64_CODIGO")
Local cItem		:= oModelG64:GetValue("G64_ITEM")
Local aAreaG65	:= G65->(GetArea())

G65->(dbSetOrder(1))

If G65->(dbSeek(xFilial("G65")+cCodigo+cItem)) 
	aAdd(aCampos,G65->G65_FILIAL)
	aAdd(aCampos,G65->G65_CODIGO)
	aAdd(aCampos,G65->G65_ITEM)
	aAdd(aCampos,G65->G65_DIAMES)
	aAdd(aCampos,G65->G65_DIASEM)

	cDiasMes	:= G65->G65_DIAMES
	cDiasSem	:= G65->G65_DIASEM
	
	While nX <= Len(cDiasMes)
		cStrDia := Substr(cDiasMes,nX,1)
		cCampo := aCamposG65[nCampo][01]
		If cStrDia == "S"
			lFlag := .T.
		Else
			lFlag := .F.
		Endif
		aAdd(aCampos,lFlag)
		nX++
		nCampo++
	EndDo
		
	nCampo 	:= 33
	nX 		:= 1
	While nX <= Len(cDiasSem)
		cStrDia := Substr(cDiasSem,nX,1)
		cCampo := aCamposG65[nCampo][01]
		If cStrDia == "S"
			lFlag := .T.
		Else
			lFlag := .F.
		Endif
		aAdd(aCampos,lFlag)
		nX++
		nCampo++
	EndDo

	Aadd(aLoad,aCampos)
	Aadd(aLoad,G65->(Recno()))
Endif

G65->(RestArea(aAreaG65))

Return aLoad

//---------------------------------------------------------------------------------
/*/{Protheus.doc} Tur18RtCmp
Retornar o código do complemento do cliente a partir do recebimento do Código do cliente, Loja e Segmento. 

@author 	Rogerio Melonio
@since 		10/02/2016
@version 	12
@param 		Cliente, Loja, Segmento
@return 	Array contendo código do complemento do cliente
/*/
//---------------------------------------------------------------------------------
Function Tur18RtCmp(cCliente, cLoja, nSegmento)
Local aComplemento 	:= { "" , .F.}
Local aAreaGL4 		:= GL4->(GetArea())
Local cAliasAux		:= GetNextAlias()
Local lTemCompl		:= .F.
Local cCompar		:= "1"
Local cCodComplem	:= ""
Local nCount, nX    := 0

If G4L->(FieldPos("G4L_MSBLQL")) > 0
	BeginSQL Alias cAliasAux
		COLUMN G4L_CORP		AS LOGICAL
		COLUMN G4L_EVENTO	AS LOGICAL
		COLUMN G4L_LAZER	AS LOGICAL
				
		SELECT G4L.G4L_CODIGO, G4L.G4L_CORP, G4L.G4L_EVENTO, G4L.G4L_LAZER, G4L.G4L_MSBLQL
		FROM %Table:G4L% G4L
		WHERE G4L_FILIAL = %xFilial:G4L%
		AND G4L_CLIENT = %Exp:cCliente%
		AND G4L_LOJA = %Exp:cLoja%
		AND %NotDel%
	EndSQL
Else
	BeginSQL Alias cAliasAux
		COLUMN G4L_CORP		AS LOGICAL
		COLUMN G4L_EVENTO	AS LOGICAL
		COLUMN G4L_LAZER	AS LOGICAL
				
		SELECT G4L.G4L_CODIGO, G4L.G4L_CORP, G4L.G4L_EVENTO, G4L.G4L_LAZER
		FROM %Table:G4L% G4L
		WHERE G4L_FILIAL = %xFilial:G4L%
		AND G4L_CLIENT = %Exp:cCliente%
		AND G4L_LOJA = %Exp:cLoja%
		AND %NotDel%
	EndSQL
Endif 

nCount := (cAliasAux)->(ScopeCount())
(cAliasAux)->(DbGoTop())
nX := 1
Do While !(cAliasAux)->(EOF()) .And. !lTemCompl
			
	IIf( (cAliasAux)->G4L_CORP   .And. nSegmento == 1 , lTemCompl :=	.T.	,	)
	IIf( (cAliasAux)->G4L_EVENTO .And. nSegmento == 2 , lTemCompl :=	.T.	,	)
	IIf( (cAliasAux)->G4L_LAZER  .And. nSegmento == 3 , lTemCompl :=	.T.	,	)
	
	If lTemCompl
		If G4L->(FieldPos("G4L_MSBLQL")) > 0
			If nX <= nCount .And. (cAliasAux)->G4L_MSBLQL == "2"
				cCodComplem := (cAliasAux)->G4L_CODIGO
				Exit
			EndIf
		Else	 
			cCodComplem := (cAliasAux)->G4L_CODIGO
			Exit
		EndIf
	Endif 	
		
	(cAliasAux)->(DbSkip())
	nX++
	lTemCompl := .F.
EndDo
		
If lTemCompl
	If G4L->(FieldPos("G4L_MSBLQL")) > 0
		aComplemento := { cCodComplem , ( (cAliasAux)->G4L_MSBLQL == "1" ) }
	Else
		aComplemento := { cCodComplem , .F. }
	Endif
EndIf
		
(cAliasAux)->(DbCloseArea())

If !lTemCompl

	If G4L->(FieldPos("G4L_MSBLQL")) > 0
		BeginSQL Alias cAliasAux
			COLUMN G4L_CORP		AS LOGICAL
			COLUMN G4L_EVENTO	AS LOGICAL
			COLUMN G4L_LAZER	AS LOGICAL
					
			SELECT G4L.G4L_CODIGO, G4L.G4L_CORP, G4L.G4L_EVENTO, G4L.G4L_LAZER, G4L.G4L_MSBLQL
			FROM %Table:G4L% G4L
			WHERE G4L_FILIAL = %xFilial:G4L%
			AND G4L_CLIENT = %Exp:cCliente%
			AND G4L_COMPAR = %Exp:cCompar%
			AND %NotDel%
		EndSQL
	Else
		BeginSQL Alias cAliasAux
			COLUMN G4L_CORP		AS LOGICAL
			COLUMN G4L_EVENTO	AS LOGICAL
			COLUMN G4L_LAZER	AS LOGICAL
					
			SELECT G4L.G4L_CODIGO, G4L.G4L_CORP, G4L.G4L_EVENTO, G4L.G4L_LAZER
			FROM %Table:G4L% G4L
			WHERE G4L_FILIAL = %xFilial:G4L%
			AND G4L_CLIENT = %Exp:cCliente%
			AND G4L_COMPAR = %Exp:cCompar%
			AND %NotDel%
		EndSQL
	Endif 

	nCount := (cAliasAux)->(ScopeCount())
	(cAliasAux)->(DbGoTop())
	nX := 1
	Do While !(cAliasAux)->(EOF()) .And. !lTemCompl
				
		IIf( (cAliasAux)->G4L_CORP   .And. nSegmento == 1 , lTemCompl :=	.T.	,	)
		IIf( (cAliasAux)->G4L_EVENTO .And. nSegmento == 2 , lTemCompl :=	.T.	,	)
		IIf( (cAliasAux)->G4L_LAZER  .And. nSegmento == 3 , lTemCompl :=	.T.	,	)
				
		If lTemCompl
			If G4L->(FieldPos("G4L_MSBLQL")) > 0
				If nX <= nCount .And. (cAliasAux)->G4L_MSBLQL == "2"
					cCodComplem := (cAliasAux)->G4L_CODIGO
					Exit
				EndIf
			Else	 
				cCodComplem := (cAliasAux)->G4L_CODIGO
				Exit
			EndIf
		Endif 	
			
		(cAliasAux)->(DbSkip())
		nX++
		lTemCompl := .F.
	EndDo

	If lTemCompl
		If G4L->(FieldPos("G4L_MSBLQL")) > 0
			aComplemento := { cCodComplem , ( (cAliasAux)->G4L_MSBLQL == "1" ) }
		Else
			aComplemento := { cCodComplem , .F. }
		Endif
	EndIf

	(cAliasAux)->(DbCloseArea())

Endif

RestArea(aAreaGL4)

Return aComplemento

//---------------------------------------------------------------------------------
/*/{Protheus.doc} Tur18SEGNEG
manipula a grid da analise de credito conforme a marcacao do segmento

@author 	Rogerio Melonio
@since 		10/02/2016
@version 	12
@param 		
@return 	
/*/
//---------------------------------------------------------------------------------
Static Function Tur18SEGNEG( cSegNeg )

Local oModel  := FwModelActive()
Local oMdlG4L := oModel:GetModel('G4L_MASTER')
Local oMdlG8T := oModel:GetModel('G8T_DETAIL')
Local lRet    := .T.
Local nLinGrd := 0
Local lVar

If cSegNeg == "1"
	lVar := oMdlG4L:GetValue('G4L_CORP'  )
ElseIf cSegNeg == "2"
	lVar := oMdlG4L:GetValue('G4L_EVENTO')
ElseIf cSegNeg == "3"
	lVar := oMdlG4L:GetValue('G4L_LAZER' )
EndIf

oModel:GetModel( 'G8T_DETAIL' ):SetNoInsertLine(.F.)
oModel:GetModel( 'G8T_DETAIL' ):SetNoDeleteLine(.F.)

If lVar
	If oMdlG8T:SeekLine({{"G8T_SEGNEG",cSegNeg}},.T.)
		If oMdlG8T:IsDeleted()
			oMdlG8T:UnDeleteLine()
		EndIf	
	Else
		If oMdlG8T:Length() == 1 .And. Empty(oMdlG8T:GetValue("G8T_SEGNEG"))// vazio, preenche a primeira linha
			nLinGrd := 1
		Else
			nLinGrd := oMdlG8T:AddLine()
		EndIf
		oMdlG8T:GoLine(nLinGrd)
		oMdlG8T:SetValue("G8T_SEGNEG",cSegNeg)
	EndIf
Else
	If oMdlG8T:SeekLine({ {"G8T_SEGNEG",cSegNeg} })
		If !oMdlG8T:IsDeleted()
			oMdlG8T:DeleteLine()
		EndIf
	EndIf
EndIf

oModel:GetModel( 'G8T_DETAIL' ):SetNoInsertLine(.T.)
oModel:GetModel( 'G8T_DETAIL' ):SetNoDeleteLine(.T.)

Return(lRet)

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} IntegDef

Funcao para chamar o Adapter para integracao via Mensagem Unica 

@sample 	IntegDef( cXML, nTypeTrans, cTypeMessage )
@param		cXml - O XML recebido pelo EAI Protheus
			cType - Tipo de transacao
				'0'- para mensagem sendo recebida (DEFINE TRANS_RECEIVE)
				'1'- para mensagem sendo enviada (DEFINE TRANS_SEND) 
			cTypeMessage - Tipo da mensagem do EAI
				'20' - Business Message (DEFINE EAI_MESSAGE_BUSINESS)
				'21' - Response Message (DEFINE EAI_MESSAGE_RESPONSE)
				'22' - Receipt Message (DEFINE EAI_MESSAGE_RECEIPT)
				'23' - WhoIs Message (DEFINE EAI_MESSAGE_WHOIS)
@return  	aRet[1] - Variavel logica, indicando se o processamento foi executado com sucesso (.T.) ou nao (.F.)
			aRet[2] - String contendo informacoes sobre o processamento
			aRet[3] - String com o nome da mensagem Unica deste cadastro                        
@author  	Jacomo Lisa
@since   	28/09/2015
@version  	P12
/*/
//------------------------------------------------------------------------------------------
Static Function IntegDef( cXML, nTypeTrans, cTypeMessage )

Local aRet := {}

aRet:= TURI018( cXml, nTypeTrans, cTypeMessage )

Return aRet

//---------------------------------------------------------------------------------
/*/{Protheus.doc} Tur18SEGNEG
manipula a grid da analise de credito conforme a marcacao do segmento

@author 	Rogerio Melonio
@since 		10/02/2016
@version 	12
@param 		
@return 	
/*/
//---------------------------------------------------------------------------------
Function TURA18AVCRED(cCliente,cLoja,nSegNego,nValReceita,nMoedaTuri,cCodBlq)

Local nMoedaFin		:= 0
Local nTaxaMoeda	:= 0
Local cComplem		:= ""
Local cCodBlq		:= ""
Local cArqAnalise	:= ""
Local lBloqCred		:= .F.
Local cMsg1			:= ""
Local cMsg2			:= ""
Local cMsg3			:= ""
Local cMsg			:= ""
Local aFecha		:= {}
Local nx			:= 0
Local lOk			:= .T.
Default cCliente	:= ""
Default cLoja		:= ""
Default nSegNego	:= ""
Default nValReceita	:= 0
Default nMoedaTuri	:= 0


While lOk
	If !IsBlind()
		lOk := Pergunte("TUR18AVCR",.T.)
		cCliente		:= MV_PAR01
		cLoja			:= MV_PAR02
		nSegNego		:= MV_PAR03
		nValReceita	:= MV_PAR04
		nMoedaTuri		:= MV_PAR05
	Else
		lOk := .F.
	Endif
		
	//-- Valida se moeda turismo está vinculada a moeda financeira/sistema.
	If !TURMOEDFIN(nMoedaTuri,@nMoedaFin) 
		Help(,,"TURAVLDMOEDA",,STR0092,1,0) //"Moeda Financeira Inválida."
	EndIF

	
	If nMoedaFin > 1 
		nTaxaMoeda		:= Posicione("G9L",1,xFilial("G9L") + DTOS(dDataBase) + nMoedaTuri,"G9L_TAXA")
		nValReceita	:= NoRound( nValReceita * nTaxaMoeda, 4 ) 
		nMoedaFin		:= 1

		If nTaxaMoeda = 0
			Help(,,"TURATXMOEDA",,STR0104,1,0) //"Taxa de Câmbio não cadastrada para a moeda financeira."
		EndIf
		
	EndIf
			
	cComplem    := ""
	cCodBlq     := ""
	cMsg1       := ""
	cMsg2       := ""
	cMsg3       := ""

	aFecha   :=TURAX01(cCliente,cLoja,.F.,"1",dDatabase,nSegNego==1,nSegNego==2,nSegNego==3)

	For nx := 1 To Len(aFecha)

		cComplem := aFecha[nx,1]		

		G4L->(dbSetOrder(1))

		If G4L->(dbSeek(xFilial("G4L") + cComplem))
			
			If	( "1" $ aFecha[nx,4] .And. nSegNego == 1) .Or. ; 
				( "2" $ aFecha[nx,4] .And. nSegNego == 2) .Or. ; 
				( "3" $ aFecha[nx,4] .And. nSegNego == 3) 
		
				lBloqCred := MaAvalCred(cCliente,cLoja,nValReceita,nMoedaFin,.f.,@cCodBlq,,,,,.T.,cComplem,AllTrim(Str(nSegNego)),@cArqAnalise)
				
				cMsg1 := STR0093+Iif(lBloqCred,STR0094,STR0095)+STR0096//"Registro "#"liberado"#"bloqueado"#" na análise de crédito."
				cMsg2 := STR0097+Iif(allTrim(cArqAnalise)=="G8T",STR0098,"")+STR0099 //"Resultado baseado nas informações do cadastro "#"de complemento "#"do cliente."
				
				If !Empty(cCodBlq)
					cMsg3 := STR0100+cCodBlq+" - "+Iif(cCodBlq=="01",STR0101,STR0102) //"Crítica: "#"verifique o valor do crédito."#"verifique o vencimento do crédito."
				EndIf
				cMsg := cMsg1+chr(13)+chr(10)+cMsg2+chr(13)+chr(10)+cMsg3
				If !IsBlind() 
					AVISO(STR0091,cMsg, {STR0103}, 2) //"Anãlise de Crédito"# "Fechar"
				Endif 
			EndIf
		EndIf
	Next	
EndDo

Return {lBloqCred,cMsg }

//---------------------------------------------------------------------------------
/*/{Protheus.doc} Tur18G64Grp
Função de validação do campo G64_RELGRP. Executada no Valid
@author 	Philip Pellegrini
@since 		01/06/2017
@version 	12
@param 		oModel
@return 	lRet
/*/
Static Function Tur18G64Grp(oModel)
	
	Local oModelG64	:= oModel:GetModel("G64_DETAIL")
	Local oModelG68	:= oModel:GetModel("G68_DETAIL")
	Local nReg 		:= 0
	Local lRet      := .T.
	Local cAplica 	:= oModelG64:GetValue("G64_APLICA")
	Local cGrupo	:= oModelG64:GetValue("G64_RELGRP")
	Local nRegAtu   := oModelG64:GetLine()
	
	//Bloqueia a inclusão de mais de um registro com o grupo TODOS
	For nReg := 1 to oModelG64:Length()
		If nReg == nRegAtu
			Loop
		Endif
						
		oModelG64:Goline(nReg)
		If !oModelG64:IsDeleted() .AND. ((oModelG64:GetValue("G64_RELGRP") == "2" .AND. oModelG64:GetValue("G64_APLICA") == cAplica) ;
			.OR. (cGrupo == "2" .AND. oModelG64:GetValue("G64_APLICA") == cAplica)) 
			lRet := .F.
			Exit							
		Endif
	Next
	
	//Para tipo de aplicação "Apuração", o campo "Grp Prod" deve ser sempre "Todos"
	If lRet .And. oModelG64:GetValue("G64_APLICA", nRegAtu) == "2" .And. oModelG64:GetValue("G64_RELGRP", nRegAtu) != "2"
		lRet := .F.
	EndIf
	
	If lRet
		//Verifica e apaga os grupos anteriormente informados como listados
		oModelG64:Goline(nRegAtu)
		For nReg := 1 to oModelG68:Length()
			oModelG68:Goline(nReg)
			If !Empty(oModelG68:GetValue('G68_CODGRP')) .And. cGrupo == '2' 
				oModelG68:DeleteLine()
			ElseIf !Empty(oModelG68:GetValue('G68_CODGRP')) .And. cGrupo == '1'
				oModelG68:UnDeleteLine()
			EndIf
		Next

		If cGrupo == '2' 
			TUR18BlMd(oModelG68,.T.)
		Else
			TUR18BlMd(oModelG68,.F.)
		Endif
	Endif

	oModelG64:Goline(nRegAtu)
				
Return lRet

/*/{Protheus.doc} Tur18G68Grp
Função de validação do campo G68_CODGRP. Executada no Valid
@author 	Philip Pellegrini
@since 		01/06/2017
@version 	12
@param 		oModel
@return 	lRet
/*/
Static Function Tur18G68Grp(oModel, lUndelete)
	
	Local oModelG64	:= oModel:GetModel("G64_DETAIL")
	Local oModelG68	:= oModel:GetModel("G68_DETAIL")
	Local cAplica 	:= oModelG64:GetValue("G64_APLICA")
	Local cGrupo 	:= oModelG64:GetValue("G64_RELGRP")
	Local cCodGrp   := oModelG68:GetValue("G68_CODGRP")
	Local nRegG64   := oModelG64:GetLine()
	Local nRegG68   := oModelG68:GetLine()
	Local lRet      := .T.
	Local nReg      := 1
	Local nReg68    := 1
	Local lFim      := .F.
	
	Default lUndelete := .F. //Usado para verificação de recuperação de registro no model G64_DETAIL
	
	If SBM->(dbSeek(xFilial("SBM")+cCodGrp)) .And. !Empty(cCodGrp)
		If cAplica == "1" .AND. cGrupo == "1"
			//Ao tentar recuperar um registro da G64 é necessário verificar todos os registros da G68 para não haver duplicidade
			If lUndelete
				For nReg68 := 1 to oModelG68:Length()
					If !lRet
						Exit
					EndIf
					oModelG68:Goline(nReg68)
					If !oModelG68:IsDeleted()
						lRet := Tur18G68Grp(oModel, .F.)
					EndIf
				Next
			Else
				For nReg := 1 to oModelG64:Length()
					If lFim
						Exit
					Endif
					
					oModelG64:Goline(nReg)
					If nRegG64 == nReg .OR. oModelG64:IsDeleted() .OR. oModelG64:GetValue("G64_APLICA") <> cAplica
						Loop
					Endif
					
					For nReg68 := 1 to oModelG68:Length()
						oModelG68:Goline(nReg68)
						If  !oModelG68:IsDeleted() .AND.  (oModelG68:GetValue("G68_CODGRP") == cCodGrp)
								lRet := .F.
								lFim := .T.
								Exit
						Endif
					Next
				Next
			EndIf
		Endif
	//Se estamos tentando recuperar a linha da G64 e o Grupo de Produto ainda está em branco podemos permitir a recuperação da linha
	ElseIf lUndelete .And. Empty(cCodGrp)
		lRet := .T.
	Else
		lRet := .F.
	Endif	
	
	oModelG64:Goline(nRegG64)
	oModelG68:Goline(nRegG68)

	If !lRet 
		oModel:GetModel():SetErrorMessage("G68_DETAIL", "G68_CODGRP", "G68_DETAIL", "G68_CODGRP", "Tur18G68Grp", STR0110)	// "Grupo de Produto já informado em outro fechamento."
	EndIf
	
Return  lRet

/*/{Protheus.doc} Tur18G64Apl
Função de validação do campo G64_APLICA. Executada no Valid
@author 	Philip Pellegrini
@since 		01/06/2017
@version 	12
@param 		oModel
@return 	lRet
/*/
Static Function Tur18G64Apl(oModel)

	Local oModelG64	:= oModel:GetModel("G64_DETAIL")
	Local nReg 		:= 0
	Local lRet      := .T.
	Local cAplica 	:= oModelG64:GetValue("G64_APLICA")
	Local nRegAtu   := oModelG64:GetLine()

	If cAplica == "2"
		For nReg := 1 to oModelG64:Length()
			If nReg == nRegAtu
				Loop
			Endif

			oModelG64:Goline(nReg)
			If !oModelG64:IsDeleted() .AND. oModelG64:GetValue("G64_APLICA") == cAplica
				lRet := .F.
				Exit							
			Endif
		Next
	Endif

	oModelG64:Goline(nRegAtu)
Return lRet

/*/{Protheus.doc} Tur18Undel
Função para validar a recuperação do registro e barrar caso exista algo duplicado
@author 	Philip Pellegrini
@since 		01/06/2017
@version 	12
@param 		oModel
@return 	lRet
/*/
Static Function Tur18Undel(oView,cIdView,nNumLine)
	Local oModel    := FwModelActive()
	Local oModelGrd := oModel:GetModel(cIdView)		 
	Local lRet      := .T.
	Local cMsg		:= ""
	Local nReg64   := oModel:GetModel("G64_DETAIL"):GetLine()

	Do Case
	Case cIdView == "G64_DETAIL" .AND. !oModelGrd:IsDeleted()
	   	 lRet := Tur18G64Grp(oModel) 

	   	 If lRet //Forço para verificar se não está recuperando uma aplicação com algum item que exista em alguma outra aplicação
	   	 	 lRet := Tur18G68Grp(oModel, .T.)
	  	 Endif	

	  	 oModelGrd:Goline(nNumLine)
	
	Case cIdView == "G68_DETAIL" .AND. !oModelGrd:IsDeleted()
	  	 lRet := Tur18G68Grp(oModel, .T.)
	  	 oModel:GetModel("G64_DETAIL"):Goline(nReg64)
	  	 oModelGrd:Goline(nNumLine)
	Endcase

	If !lRet
		oModelGrd:DeleteLine()
		AVISO(STR0035,STR0108, {STR0076 }, 2) //Atenção / Não é possível recuperar o registro. Verifique os itens das demais aplicações. /Fechar
		oView:Refresh(IIF(cIdView == "G64_DETAIL", "VIEW_G64_DETAIL", "VIEW_G68_DETAIL"))//oView:Refresh()
	Endif
	
Return