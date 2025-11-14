#include 'PROTHEUS.CH'
#include 'FWMVCDEF.CH'

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSMVCLCR

Manutencao de Lucros e Prejuízos

@author everton.mateus
@since 29/03/2017
/*/
//--------------------------------------------------------------------------------------------------
Function PLSMVCLCR()
	Local oBrowse	:= Nil

	oBrowse := FWmBrowse():New()
	oBrowse:SetAlias('B8E')
	oBrowse:SetDescription("DIOPS - Lucros e Prejuízos") //Lucros e Prejuizos
	oBrowse:AddLegend( "B8E_STATUS=='1'", "YELLOW",	"Validacao Pendente" )
	oBrowse:AddLegend( "B8E_STATUS=='2'", "GREEN",	"Valido" )
	oBrowse:AddLegend( "B8E_STATUS=='3'", "RED",		"Invalido" )
	oBrowse:SetFilterDefault( "B8E_FILIAL=B3D->B3D_FILIAL .And. B8E_CODOPE=B3D->B3D_CODOPE .And. B8E_CODOBR=B3D->B3D_CDOBRI .And. B8E_ANOCMP=B3D->B3D_ANO .And. B8E_CDCOMP=B3D->B3D_CODIGO" )
	oBrowse:SetMenuDef( 'PLSMVCLCR' )
	oBrowse:Activate()

Return( NIL )
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} MenuDef

Definicao das opcoes do menu

@author everton.mateus
@since 29/03/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function MenuDef()
	Private aRotina	:= {}

	aAdd( aRotina, { "Pesquisar"			, 'PesqBrw'				, 0 , 1 , 0 , .T. } ) //Pesquisar
	aAdd( aRotina, { "Visualizar"			, 'VIEWDEF.PLSMVCLCR'	, 0 , 2 , 0 , NIL } ) //Visualizar
	aAdd( aRotina, { "Incluir"				, 'VIEWDEF.PLSMVCLCR'	, 0 , 3 , 0 , NIL } ) //Incluir
	aAdd( aRotina, { "Excluir"				, 'VIEWDEF.PLSMVCLCR'	, 0 , 5 , 0 , NIL } ) //Excluir
	aAdd( aRotina, { "Imprimir Quadro"		, 'PLSRDLCRP(.F.)'		, 0 , 7 , 0 , NIL } ) //Imprimir

Return aRotina

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef

Definicao do modelo MVC para a tabela B8E

@return oModel	objeto model criado

@author everton.mateus
@since 29/03/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function ModelDef()
	Local oStruB8E 	:= FWFormStruct( 1, 'B8E', , )
	Local oStruB3F 	:= FWFormStruct( 1, 'B3F', , )
	Local oModel		:= Nil
	Local bPosValida	:= { |oModel| preValidaDIOPS(oModel, 'B8EMASTER', 'B8E_CODOPE', 'B8E_CODOBR', 'B8E_CDCOMP', 'B8E_ANOCMP', 'B8E_REFERE', 'B8E_STATUS') }
	
	oModel	:= MPFormModel():New( "DIOPS - Lucros e Prejuizos", /*bPreValidacao*/, bPosValida/*bPosValidacao*/, /*bCommit*/, /*bCancel*/ )

	oModel:AddFields( 'B8EMASTER', , oStruB8E )
	oModel:AddGrid( 'B3FDETAIL', 'B8EMASTER', oStruB3F )
	oModel:SetRelation( 'B3FDETAIL', {;
			{'B3F_FILIAL','xFilial("B3F")'},;
			{'B3F_ORICRI','"B8E"'},;
			{'B3F_CHVORI','B8E->(Recno())'};
	}, B3F->(IndexKey(1)) )
	
	oModel:GetModel( 'B8EMASTER' ):SetDescription( "DIOPS - Lucros e Prejuizos" )
	oModel:GetModel( 'B3FDETAIL' ):SetDescription( "Criticas" )
	oModel:GetModel( 'B3FDETAIL' ):SetOnlyView(.T.)
	oModel:GetModel( 'B3FDETAIL' ):SetOptional(.T.)

Return oModel
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef

Definicao da visao MVC para a tabela B8E

@return oView	objeto view criado

@author everton.mateus
@since 29/03/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function ViewDef()
	Local oModel   := FWLoadModel( 'PLSMVCLCR' )
	Local oStruB8E := FWFormStruct( 2, 'B8E' )
	Local oStruB3F := FWFormStruct( 2, 'B3F' )
	Local oView    := FWFormView():New()

	oView:SetModel( oModel )
	oView:AddField( 'VIEW_B8E' , oStruB8E , 'B8EMASTER' )
	oView:AddGrid( 'VIEW_B3F' , oStruB3F, 'B3FDETAIL' )
	oStruB3F:RemoveField('B3F_CODOPE')
	oStruB3F:RemoveField('B3F_CDOBRI')
	oStruB3F:RemoveField('B3F_ANO')
	oStruB3F:RemoveField('B3F_CDCOMP')
	oView:CreateHorizontalBox( 'SUPERIOR', 60 )
	oView:CreateHorizontalBox( 'INFERIOR', 40 )
	oView:SetOwnerView( 'VIEW_B8E', 'SUPERIOR' )
	oView:SetOwnerView( 'VIEW_B3F', 'INFERIOR' )
	oView:EnableTitleView( 'VIEW_B8E', 'DIOPS - Lucros e Prejuizos' )
	oView:EnableTitleView( 'VIEW_B3F', 'Criticas' )

Return oView

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} getTabIDSA

Retorna tabela do quadro Idade dos Saldos Ativo

@author timoteo.bega
@since 22/11/2017
/*/
//--------------------------------------------------------------------------------------------------
Function GetTabLCR()
Return "B8E"

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} GetRegrasAGI

Retorna array de regras para validar o quadro Lucros e Prejuizos

@author timoteo.bega
@since 22/11/2017
/*/
//--------------------------------------------------------------------------------------------------
Function GetRegLCR()

	local aRegrasAll := {}
	local aRegrasLCR := {}//Passar a clausula where pronta
	local aRegras := {}          
	
	aAdd( aRegrasAll, {"LCR1","    ","LucrPrej01", "O total do quadro Lucros e Prejuízos não corresponde ao valor da conta contábil.",	"Verifique o valor da conta contábil 256 - LUCROS/PREJUÍZOS-SUPERÁVITS/DÉFICITS ACUMULADOS ou RESULTADO", "" } )
	
	aRegras := { GetTabLCR(), aRegrasAll, aRegrasLCR }

Return aRegras