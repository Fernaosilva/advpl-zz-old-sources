#include 'PROTHEUS.CH'
#include 'FWMVCDEF.CH'

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSMVCINV

Manutencao de Ativos Garantidores Investimentos

@author everton.mateus
@since 29/03/2017
/*/
//--------------------------------------------------------------------------------------------------
Function PLSMVCINV()
Local oBrowse	:= Nil

oBrowse := FWmBrowse():New()
oBrowse:SetAlias('B8D')
oBrowse:SetDescription("DIOPS - Ativos Garantidores Investimentos") //Beneficiarios 
oBrowse:AddLegend( "B8D_STATUS=='1'", "YELLOW",	"Validacao Pendente" )
oBrowse:AddLegend( "B8D_STATUS=='2'", "GREEN",	"Valido" )
oBrowse:AddLegend( "B8D_STATUS=='3'", "RED",		"Invalido" ) 
oBrowse:SetFilterDefault( "B8D_FILIAL=B3D->B3D_FILIAL .And. B8D_CODOPE=B3D->B3D_CODOPE .And. B8D_CODOBR=B3D->B3D_CDOBRI .And. B8D_ANOCMP=B3D->B3D_ANO .And. B8D_CDCOMP=B3D->B3D_CODIGO" )
oBrowse:SetMenuDef( 'PLSMVCINV' )
oBrowse:Activate()

Return( NIL )
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} MenuDef

Defininao das opcoes do menu

@author everton.mateus
@since 29/03/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function MenuDef()
Private aRotina	:= {}

aAdd( aRotina, { "Pesquisar"			, 'PesqBrw'				, 0 , 1 , 0 , .T. } ) //Pesquisar
aAdd( aRotina, { "Visualizar"			, 'VIEWDEF.PLSMVCINV'	, 0 , 2 , 0 , NIL } ) //Visualizar
aAdd( aRotina, { "Incluir"				, 'VIEWDEF.PLSMVCINV'	, 0 , 3 , 0 , NIL } ) //Incluir
aAdd( aRotina, { "Excluir"				, 'VIEWDEF.PLSMVCINV'	, 0 , 5 , 0 , NIL } ) //Excluir
aAdd( aRotina, { "Imprimir Quadro"		, 'PLSRDAGIN(.F.)'		, 0 , 7 , 0 , NIL } ) //Imprimir

Return aRotina

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef

Definicao do modelo MVC para a tabela B8D

@return oModel	objeto model criado

@author everton.mateus
@since 29/03/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function ModelDef()
	Local oStruB8D 	:= FWFormStruct( 1, 'B8D', , )
	Local oStruB3F 	:= FWFormStruct( 1, 'B3F', , )
	Local oModel		:= Nil
	Local bPosValida	:= { |oModel| preValidaDIOPS(oModel, 'B8DMASTER', 'B8D_CODOPE', 'B8D_CODOBR', 'B8D_CDCOMP', 'B8D_ANOCMP', 'B8D_REFERE', 'B8D_STATUS') }
	
	oModel	:= MPFormModel():New( "DIOPS - Ativos Garantidores Investimento", /*bPreValidacao*/, bPosValida/*bPosValidacao*/, /*bCommit*/, /*bCancel*/ )

	oModel:AddFields( 'B8DMASTER', , oStruB8D )
	oModel:AddGrid( 'B3FDETAIL', 'B8DMASTER', oStruB3F )
	oModel:SetRelation( 'B3FDETAIL', {;
			{'B3F_FILIAL','xFilial("B3F")'},;
			{'B3F_ORICRI','"B8D"'},;
			{'B3F_CHVORI','B8D->(Recno())'};
	}, B3F->(IndexKey(1)) )
	
	oModel:GetModel( 'B8DMASTER' ):SetDescription( "DIOPS - Ativos Garantidores Investimento" )
	oModel:GetModel( 'B3FDETAIL' ):SetDescription( "Criticas" )
	oModel:GetModel( 'B3FDETAIL' ):SetOnlyView(.T.)
	oModel:GetModel( 'B3FDETAIL' ):SetOptional(.T.)

Return oModel
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef

Definicao da visao MVC para a tabela B8D

@return oView	objeto view criado

@author everton.mateus
@since 29/03/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function ViewDef()
	Local oModel   := FWLoadModel( 'PLSMVCINV' )
	Local oStruB8D := FWFormStruct( 2, 'B8D' )
	Local oStruB3F := FWFormStruct( 2, 'B3F' )
	Local oView    := FWFormView():New()

	oView:SetModel( oModel )
	oView:AddField( 'VIEW_B8D' , oStruB8D , 'B8DMASTER' )
	oView:AddGrid( 'VIEW_B3F' , oStruB3F, 'B3FDETAIL' )
	oStruB3F:RemoveField('B3F_CODOPE')
	oStruB3F:RemoveField('B3F_CDOBRI')
	oStruB3F:RemoveField('B3F_ANO')
	oStruB3F:RemoveField('B3F_CDCOMP')
	oView:CreateHorizontalBox( 'SUPERIOR', 60 )
	oView:CreateHorizontalBox( 'INFERIOR', 40 )
	oView:SetOwnerView( 'VIEW_B8D', 'SUPERIOR' )
	oView:SetOwnerView( 'VIEW_B3F', 'INFERIOR' )
	oView:EnableTitleView( 'VIEW_B8D', 'DIOPS - Ativos Garantidores Investimento' )
	oView:EnableTitleView( 'VIEW_B3F', 'Criticas' )

Return oView

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} getTabINV

Retorna tabela do quadro Ativos Garantidores Investimento

@author timoteo.bega
@since 22/11/2017
/*/
//--------------------------------------------------------------------------------------------------
Function GetTabINV()
Return "B8D"

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} GetRegrasAGI

Retorna array de regras para validar o quadro Ativos Garantidores Investimento

@author timoteo.bega
@since 22/11/2017
/*/
//--------------------------------------------------------------------------------------------------
Function GetRegINV()

	local aRegrasAll := {}
	local aRegrasINV := {}
	local aRegras := {}          

	aAdd( aRegrasAll, {"AI01","    ","AtvGarInvA()", "O valor informado para Ativos de Investimento deve ser igual ao valor da conta 1221","Verifique o valor informado na conta 1221 do Balancete", "" } )

	aRegras := { GetTabINV(), aRegrasAll, aRegrasINV }

Return aRegras