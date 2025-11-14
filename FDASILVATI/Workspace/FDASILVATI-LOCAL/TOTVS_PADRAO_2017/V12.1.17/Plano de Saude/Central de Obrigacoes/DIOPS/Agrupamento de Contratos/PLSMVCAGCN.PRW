#include 'PROTHEUS.CH'
#include 'FWMVCDEF.CH'
#Include 'totvs.ch'

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSMVCAGCN

Manutencao de AGRUPAMENTO DE CONTRATOS

@author Roger C
@since 09/11/2017
/*/
//--------------------------------------------------------------------------------------------------
Function PLSMVCAGCN()
	Local oBrowse	:= Nil
	oBrowse := FWmBrowse():New()
	oBrowse:SetAlias('B8K')
	oBrowse:SetDescription("DIOPS - AGRUPAMENTO DE CONTRATOS") 
	oBrowse:AddLegend( "B8K_STATUS=='1'", "YELLOW",	"Validacao Pendente" )
	oBrowse:AddLegend( "B8K_STATUS=='2'", "GREEN",	"Valido" )
	oBrowse:AddLegend( "B8K_STATUS=='3'", "RED",	"Invalido" )
	oBrowse:SetFilterDefault( "B8K_FILIAL=B3D->B3D_FILIAL .And. B8K_CODOPE=B3D->B3D_CODOPE .And. B8K_CODOBR=B3D->B3D_CDOBRI .And. B8K_ANOCMP=B3D->B3D_ANO .And. B8K_CDCOMP=B3D->B3D_CODIGO" )
	oBrowse:SetMenuDef( 'PLSMVCAGCN' )
	oBrowse:Activate()

Return( NIL )
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} MenuDef

Defininao das opcoes do menu

@author Roger C
@since 05/09/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function MenuDef()
	Private aRotina	:= {}

	aAdd( aRotina, { "Pesquisar"			, 'PesqBrw'				, 0 , 1 , 0 , .T. } ) //Pesquisar
	aAdd( aRotina, { "Visualizar"			, 'VIEWDEF.PLSMVCAGCN'	, 0 , 2 , 0 , NIL } ) //Visualizar
	aAdd( aRotina, { "Incluir"				, 'VIEWDEF.PLSMVCAGCN'	, 0 , 3 , 0 , NIL } ) //Incluir
	aAdd( aRotina, { "Excluir"				, 'VIEWDEF.PLSMVCAGCN'	, 0 , 5 , 0 , NIL } ) //Excluir
	aAdd( aRotina, { "Imprime Quadro"		, 'PLSRDAGCN(.F.)'		, 0 , 7 , 0 , NIL } ) //Alterar
	
Return aRotina

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef

Definicao do modelo MVC para a tabela B8K

@return oModel	objeto model criado

@author Roger C
@since 05/09/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function ModelDef()
	Local oStruB8K 	:= FWFormStruct( 1, 'B8K', , )
	Local oStruB3F 	:= FWFormStruct( 1, 'B3F', , )
	Local oModel		:= Nil
	Local bPosValida	:= { |oModel| preValidaDIOPS(oModel, 'B8KMASTER', 'B8K_CODOPE', 'B8K_CODOBR', 'B8K_CDCOMP', 'B8K_ANOCMP', 'B8K_REFERE', 'B8K_STATUS') }		
	
	oModel	:= MPFormModel():New( "DIOPS - AGRUPAMENTO DE CONTRATOS", /*bPreValidacao*/, bPosValida/*bPosValidacao*/, /*bCommit*/, /*bCancel*/ )

	oModel:AddFields( 'B8KMASTER', , oStruB8K )

	oModel:AddGrid( 'B3FDETAIL', 'B8KMASTER', oStruB3F )
	oModel:SetRelation( 'B3FDETAIL', {;
			{'B3F_FILIAL','xFilial("B3F")'},;
			{'B3F_ORICRI','"B8K"'},;
			{'B3F_CHVORI','B8K->(Recno())'};
	}, B3F->(IndexKey(1)) )

	oModel:GetModel( 'B8KMASTER' ):SetDescription( "DIOPS - AGRUPAMENTO DE CONTRATOS" )

	oModel:GetModel( 'B3FDETAIL' ):SetDescription( "Criticas" )
	oModel:GetModel( 'B3FDETAIL' ):SetOnlyView(.T.)
	oModel:GetModel( 'B3FDETAIL' ):SetOptional(.T.)

Return oModel
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef

Definicao da visao MVC para a tabela B8K

@return oView	objeto view criado

@author Roger C
@since 05/09/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function ViewDef()
	Local oModel   := FWLoadModel( 'PLSMVCAGCN' )
	Local oStruB8K := FWFormStruct( 2, 'B8K' )
	Local oStruB3F := FWFormStruct( 2, 'B3F' )
	Local oView    := FWFormView():New()

	oView:SetModel( oModel )
	oView:AddField( 'VIEW_B8K' , oStruB8K , 'B8KMASTER' )
	oView:AddGrid( 'VIEW_B3F' , oStruB3F, 'B3FDETAIL' )
	oStruB3F:RemoveField('B3F_CODOPE')
	oStruB3F:RemoveField('B3F_CDOBRI')
	oStruB3F:RemoveField('B3F_ANO')
	oStruB3F:RemoveField('B3F_CDCOMP')
	oView:CreateHorizontalBox( 'SUPERIOR', 60 )
	oView:CreateHorizontalBox( 'INFERIOR', 40 )
	oView:SetOwnerView( 'VIEW_B8K', 'SUPERIOR' )
	oView:SetOwnerView( 'VIEW_B3F', 'INFERIOR' )
	oView:EnableTitleView( 'VIEW_B8K', 'DIOPS - AGRUPAMENTO DE CONTRATOS' )
	oView:EnableTitleView( 'VIEW_B3F', 'Criticas' )

Return oView

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} getRegAGC

Retorna array de regras para validar o quadro AGRUPAMENTO DE CONTRATOS

@author Roger C
@since 06/11/2017
/*/
//--------------------------------------------------------------------------------------------------
function getRegAGC()

	local aRegras := {}                      
	local aRegrasAll := {}
	local aRegrasBl := {}

	// Compara Somatório dos Itens por Produtos com o total da Conta Contábil respectiva	
	aAdd( aRegrasBl, {"AC01","   ","PLVLDAGC01()", "Total infomado para Pl.Col. Adesão ref. a contraprestações emitida não confere com o Balancete.", "Verifique a somatória dos itens  e o valor contabilizado na conta 31111104."," " } )
	aAdd( aRegrasBl, {"AC02","   ","PLVLDAGC02()", "Total infomado para Pl.Col. Adesão ref. a Eventos/Sinistros não confere com o Balancete.", "Verifique a somatória dos itens  e o valor contabilizado na conta 41111104."," " } )
	aAdd( aRegrasBl, {"AC03","   ","PLVLDAGC03()", "Total infomado para Pl.Col. Empresarial ref. a contraprestações emitidas não confere com o Balancete.", "Verifique a somatória dos itens  e o valor contabilizado na conta 31111106."," " } )
	aAdd( aRegrasBl, {"AC04","   ","PLVLDAGC04()", "Total infomado para Pl.Col. Empresarial ref. a Eventos/Sinistros não confere com o Balancete.", "Verifique a somatória dos itens  e o valor contabilizado na conta 41111106."," " } )
	
	aRegras := { getTabAGCo(), aRegrasAll, aRegrasBl }

Return aRegras

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} getTabAGCo

Retorna tabela do quadro AGRUPAMENTO DE CONTRATOS

@author Roger C
@since 06/11/2017
/*/
//--------------------------------------------------------------------------------------------------
function getTabAGCo()
return "B8K"