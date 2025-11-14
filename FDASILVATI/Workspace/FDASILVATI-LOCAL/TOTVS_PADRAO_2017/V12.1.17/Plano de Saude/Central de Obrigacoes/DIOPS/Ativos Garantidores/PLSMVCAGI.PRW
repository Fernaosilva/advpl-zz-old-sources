#include 'PROTHEUS.CH'
#include 'FWMVCDEF.CH'

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSMVCAGI

Manutencao de Ativos Garantidores Imobiliários

@author everton.mateus
@since 29/03/2017
/*/
//--------------------------------------------------------------------------------------------------
Function PLSMVCAGI()
Local oBrowse	:= Nil

oBrowse := FWmBrowse():New()
oBrowse:SetAlias('B8C')
oBrowse:SetDescription("DIOPS - Ativos Garantidores Imobiliários") //Beneficiarios 
oBrowse:AddLegend( "B8C_STATUS=='1'", "YELLOW",	"Validacao Pendente" )
oBrowse:AddLegend( "B8C_STATUS=='2'", "GREEN",	"Valido" )
oBrowse:AddLegend( "B8C_STATUS=='3'", "RED",		"Invalido" ) 
oBrowse:SetFilterDefault( "B8C_FILIAL=B3D->B3D_FILIAL .And. B8C_CODOPE=B3D->B3D_CODOPE .And. B8C_CODOBR=B3D->B3D_CDOBRI .And. B8C_ANOCMP=B3D->B3D_ANO .And. B8C_CDCOMP=B3D->B3D_CODIGO" )
oBrowse:SetMenuDef( 'PLSMVCAGI' )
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

aAdd( aRotina, { "Pesquisar"			, 'PesqBrw'					, 0 , 1 , 0 , .T. } ) //Pesquisar
aAdd( aRotina, { "Visualizar"			, 'VIEWDEF.PLSMVCAGI'	, 0 , 2 , 0 , NIL } ) //Visualizar
aAdd( aRotina, { "Incluir"				, 'VIEWDEF.PLSMVCAGI'	, 0 , 3 , 0 , NIL } ) //Incluir
aAdd( aRotina, { "Excluir"				, 'VIEWDEF.PLSMVCAGI'	, 0 , 5 , 0 , NIL } ) //Excluir
aAdd( aRotina, { "Imprimir Quadro"		, 'PLSRDAGIM(.F.)'		, 0 , 7 , 0 , NIL } ) //Imprimir

Return aRotina

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef

Definicao do modelo MVC para a tabela B8C

@return oModel	objeto model criado

@author everton.mateus
@since 29/03/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function ModelDef()
	Local oStruB8C 	:= FWFormStruct( 1, 'B8C', , )
	Local oStruB3F 	:= FWFormStruct( 1, 'B3F', , )
	Local oModel		:= Nil
	Local bPosValida	:= { |oModel| preValidaDIOPS(oModel, 'B8CMASTER', 'B8C_CODOPE', 'B8C_CODOBR', 'B8C_CDCOMP', 'B8C_ANOCMP', 'B8C_REFERE', 'B8C_STATUS') }
	
	oModel	:= MPFormModel():New( "DIOPS - Ativos Garantidores Imobiliario", /*bPreValidacao*/, bPosValida/*bPosValidacao*/, /*bCommit*/, /*bCancel*/ )

	oModel:AddFields( 'B8CMASTER', , oStruB8C )
	oModel:AddGrid( 'B3FDETAIL', 'B8CMASTER', oStruB3F )
	oModel:SetRelation( 'B3FDETAIL', {;
			{'B3F_FILIAL','xFilial("B3F")'},;
			{'B3F_ORICRI','"B8C"'},;
			{'B3F_CHVORI','B8C->(Recno())'};
	}, B3F->(IndexKey(1)) )
	
	oModel:GetModel( 'B8CMASTER' ):SetDescription( "DIOPS - Ativos Garantidores Imobiliario" )
	oModel:GetModel( 'B3FDETAIL' ):SetDescription( "Criticas" )
	oModel:GetModel( 'B3FDETAIL' ):SetOnlyView(.T.)
	oModel:GetModel( 'B3FDETAIL' ):SetOptional(.T.)

Return oModel
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef

Definicao da visao MVC para a tabela B8C

@return oView	objeto view criado

@author everton.mateus
@since 29/03/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function ViewDef()
	Local oModel   := FWLoadModel( 'PLSMVCAGI' )
	Local oStruB8C := FWFormStruct( 2, 'B8C' )
	Local oStruB3F := FWFormStruct( 2, 'B3F' )
	Local oView    := FWFormView():New()

	oView:SetModel( oModel )
	oView:AddField( 'VIEW_B8C' , oStruB8C , 'B8CMASTER' )
	oView:AddGrid( 'VIEW_B3F' , oStruB3F, 'B3FDETAIL' )
	oStruB3F:RemoveField('B3F_CODOPE')
	oStruB3F:RemoveField('B3F_CDOBRI')
	oStruB3F:RemoveField('B3F_ANO')
	oStruB3F:RemoveField('B3F_CDCOMP')
	oView:CreateHorizontalBox( 'SUPERIOR', 60 )
	oView:CreateHorizontalBox( 'INFERIOR', 40 )
	oView:SetOwnerView( 'VIEW_B8C', 'SUPERIOR' )
	oView:SetOwnerView( 'VIEW_B3F', 'INFERIOR' )
	oView:EnableTitleView( 'VIEW_B8C', 'DIOPS - Ativos Garantidores Imobiliario' )
	oView:EnableTitleView( 'VIEW_B3F', 'Criticas' )

Return oView

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} getTabAGI

Retorna tabela do quadro Ativos Garantidores Imobiliario

@author timoteo.bega
@since 22/11/2017
/*/
//--------------------------------------------------------------------------------------------------
Function GetTabAGI()
Return "B8C"

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} GetRegrasAGI

Retorna array de regras para validar o quadro Ativos Garantidores Imobiliario

@author timoteo.bega
@since 22/11/2017
/*/
//--------------------------------------------------------------------------------------------------
Function GetRegAGI()

	local aRegrasAll := {}
	local aRegrasAGI := {}
	local aRegras := {}          
	
	//Nao existem regras de validacao para o quadro ativos garantidores imobiliario

	aAdd( aRegrasAll, {"AG01","    ","AllwaysTrue()", "","", "" } )
	
	aRegras := { GetTabAGI(), aRegrasAll, aRegrasAGI }

Return aRegras

Function B3DRefere()
	Local cRefere := ""

	cRefere := Subs(B3D->B3D_REFERE,1,1)
	cRefere := AllTrim(cRefere)
	cRefere := StrZero(Val(cRefere),2)

Return cRefere