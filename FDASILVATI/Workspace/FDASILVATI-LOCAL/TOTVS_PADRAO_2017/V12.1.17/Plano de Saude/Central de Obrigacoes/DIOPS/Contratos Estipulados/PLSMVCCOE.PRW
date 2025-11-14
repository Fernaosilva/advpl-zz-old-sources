#include 'PROTHEUS.CH'
#include 'FWMVCDEF.CH'
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSMVCCOE

Manutencao de Contratos Estipulados

@author timoteo.bega/Roger C
@since 26/02/2018
/*/
//--------------------------------------------------------------------------------------------------
Function PLSMVCCOE()
	Local oBrowse	:= Nil
	oBrowse := FWmBrowse():New()
	oBrowse:SetAlias('BUP')
	oBrowse:SetDescription("DIOPS - Contratos Estipulados")
	oBrowse:AddLegend( "BUP_STATUS=='1'", "YELLOW",	"Validacao Pendente" )
	oBrowse:AddLegend( "BUP_STATUS=='2'", "GREEN",	"Valido" )
	oBrowse:AddLegend( "BUP_STATUS=='3'", "RED",	"Invalido" )
	oBrowse:SetFilterDefault( "BUP_FILIAL=B3D->B3D_FILIAL .And. BUP_CODOPE=B3D->B3D_CODOPE .And. BUP_CODOBR=B3D->B3D_CDOBRI .And. BUP_ANOCMP=B3D->B3D_ANO .And. BUP_CDCOMP=B3D->B3D_CODIGO" )
	oBrowse:SetMenuDef( 'PLSMVCCOE' )
	oBrowse:Activate()

Return( NIL )
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} MenuDef

Defininao das opcoes do menu

@author timoteo.bega
@since 15/01/2018
/*/
//--------------------------------------------------------------------------------------------------
Static Function MenuDef()
	Private aRotina	:= {}

	aAdd( aRotina, { "Pesquisar"			, 'PesqBrw'				, 0 , 1 , 0 , .T. } ) //Pesquisar
	aAdd( aRotina, { "Visualizar"			, 'VIEWDEF.PLSMVCCOE'	, 0 , 2 , 0 , NIL } ) //Visualizar
	aAdd( aRotina, { "Incluir"				, 'VIEWDEF.PLSMVCCOE'	, 0 , 3 , 0 , NIL } ) //Incluir
	aAdd( aRotina, { "Alterar"				, 'VIEWDEF.PLSMVCCOE'	, 0 , 4 , 0 , NIL } ) //Alterar
	aAdd( aRotina, { "Excluir"				, 'VIEWDEF.PLSMVCCOE'	, 0 , 5 , 0 , NIL } ) //Excluir
	aAdd( aRotina, { "Imprimir Quadro"		, 'PLSRDCOE(.F.)'		, 0 , 7 , 0 , NIL } ) //Imprimir

Return aRotina

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef

Definicao do modelo MVC para a tabela BUP

@return oModel	objeto model criado

@author timoteo.bega
@since 15/01/2018
/*/
//--------------------------------------------------------------------------------------------------
Static Function ModelDef()
	Local oStruBUP 	:= FWFormStruct( 1, 'BUP', , )
	Local oStruB3F 	:= FWFormStruct( 1, 'B3F', , )
	Local oModel	:= Nil
	Local bPosValida	:= { |oModel| preValidaDIOPS(oModel, 'BUPMASTER', 'BUP_CODOPE', 'BUP_CODOBR', 'BUP_CDCOMP', 'BUP_ANOCMP', 'BUP_REFERE', 'BUP_STATUS') }		
	
	oModel := MPFormModel():New( "DIOPS - Contratos Estipulados", /*bPreValidacao*/, bPosValida/*bPosValidacao*/, /*bCommit*/, /*bCancel*/ )
	oModel:AddFields( 'BUPMASTER', , oStruBUP )

	oModel:AddGrid( 'B3FDETAIL', 'BUPMASTER', oStruB3F )
	oModel:SetRelation( 'B3FDETAIL', {;
			{'B3F_FILIAL','xFilial("B3F")'},;
			{'B3F_ORICRI','"BUP"'},;
			{'B3F_CHVORI','BUP->(Recno())'};
	}, B3F->(IndexKey(1)) )

	oModel:GetModel( 'BUPMASTER' ):SetDescription( "DIOPS - Contratos Estipulados" )

	oModel:GetModel( 'B3FDETAIL' ):SetDescription( "Criticas" )
	oModel:GetModel( 'B3FDETAIL' ):SetOnlyView(.T.)
	oModel:GetModel( 'B3FDETAIL' ):SetOptional(.T.)


Return oModel
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef

Definicao da visao MVC para a tabela BUP

@return oView	objeto view criado

@author timoteo.bega
@since 15/01/2018
/*/
//--------------------------------------------------------------------------------------------------
Static Function ViewDef()
	Local oModel   := FWLoadModel( 'PLSMVCCOE' )
	Local oStruBUP := FWFormStruct( 2, 'BUP' )
	Local oStruB3F := FWFormStruct( 2, 'B3F' )
	Local oView    := FWFormView():New()

	oView:SetModel( oModel )
	oView:AddField( 'VIEW_BUP' , oStruBUP , 'BUPMASTER' )
	oStruBUP:RemoveField('BUP_DTINVL')
	oStruBUP:RemoveField('BUP_HRINVL')
	oStruBUP:RemoveField('BUP_DTTEVL')
	oStruBUP:RemoveField('BUP_HRTEVL')
	oStruBUP:RemoveField('BUP_STATUS')

	oView:AddGrid( 'VIEW_B3F' , oStruB3F, 'B3FDETAIL' )
	oStruB3F:RemoveField('B3F_CODOPE')
	oStruB3F:RemoveField('B3F_CDOBRI')
	oStruB3F:RemoveField('B3F_ANO')
	oStruB3F:RemoveField('B3F_CDCOMP')

	oView:CreateHorizontalBox( 'SUPERIOR', 60 )
	oView:CreateHorizontalBox( 'INFERIOR', 40 )
	oView:SetOwnerView( 'VIEW_BUP', 'SUPERIOR' )
	oView:SetOwnerView( 'VIEW_B3F', 'INFERIOR' )
	oView:EnableTitleView( 'VIEW_BUP', 'DIOPS - Contratos Estipulados' )
	oView:EnableTitleView( 'VIEW_B3F', 'Criticas' )

Return oView

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} GetTabCOE

Retorna tabela do quadro Contratos Estipulados

@author timoteo.bega
@since 15/02/2018
/*/
//--------------------------------------------------------------------------------------------------
Function GetTabCOE()
Return "BUP"

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} GetRegCOE

Retorna array de regras para validar o quadro Contratos Estipulados

@author timoteo.bega
@since 15/02/2018
/*/
//--------------------------------------------------------------------------------------------------
Function GetRegCOE()
	Local aRegrasAll    := {}
	Local aRegrasCOE    := {}
	Local aRegras       := {}          
	
	//Verificar quais regras precisam ser desenvolvidas
	aAdd( aRegrasAll, {"CE01","    ","AllwaysTrue()", "","", "" } )
	aRegras := { GetTabCOE(), aRegrasAll, aRegrasCOE }

Return aRegras