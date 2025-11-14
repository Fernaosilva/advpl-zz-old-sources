#include 'PROTHEUS.CH'
#include 'FWMVCDEF.CH'
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSMVCCCC

Manutencao de Conta corrente cooperado

@author timoteo.bega
@since 15/01/2018
/*/
//--------------------------------------------------------------------------------------------------
Function PLSMVCCCC()
	Local oBrowse	:= Nil

	oBrowse := FWmBrowse():New()
	oBrowse:SetAlias('BUW')
	oBrowse:SetDescription("DIOPS - Conta Corrente Cooperado")
	oBrowse:AddLegend( "BUW_STATUS=='1'", "YELLOW",	"Validacao Pendente" )
	oBrowse:AddLegend( "BUW_STATUS=='2'", "GREEN",	"Valido" )
	oBrowse:AddLegend( "BUW_STATUS=='3'", "RED",		"Invalido" )
	oBrowse:SetFilterDefault( "BUW_FILIAL=B3D->B3D_FILIAL .And. BUW_CODOPE=B3D->B3D_CODOPE .And. BUW_CODOBR=B3D->B3D_CDOBRI .And. BUW_ANOCMP=B3D->B3D_ANO .And. BUW_CDCOMP=B3D->B3D_CODIGO" )
	oBrowse:SetMenuDef( 'PLSMVCCCC' )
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
	aAdd( aRotina, { "Visualizar"			, 'VIEWDEF.PLSMVCCCC'	, 0 , 2 , 0 , NIL } ) //Visualizar
	aAdd( aRotina, { "Incluir"				, 'VIEWDEF.PLSMVCCCC'	, 0 , 3 , 0 , NIL } ) //Incluir
	aAdd( aRotina, { "Alterar"				, 'VIEWDEF.PLSMVCCCC'	, 0 , 4 , 0 , NIL } ) //Alterar
	aAdd( aRotina, { "Excluir"				, 'VIEWDEF.PLSMVCCCC'	, 0 , 5 , 0 , NIL } ) //Excluir
	aAdd( aRotina, { "Imprimir Quadro"		, 'PLSRBCCC(.F.)'		, 0 , 7 , 0 , NIL } ) //Imprimir

Return aRotina

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef

Definicao do modelo MVC para a tabela BUW

@return oModel	objeto model criado

@author timoteo.bega
@since 15/01/2018
/*/
//--------------------------------------------------------------------------------------------------
Static Function ModelDef()
	Local oStruBUW 	:= FWFormStruct( 1, 'BUW', , )
	Local oStruB3F 	:= FWFormStruct( 1, 'B3F', , )
	Local oModel	:= Nil
	Local bPosValida:= { |oModel| preValidaDIOPS(oModel, 'BUWMASTER', 'BUW_CODOPE', 'BUW_CODOBR', 'BUW_CDCOMP', 'BUW_ANOCMP', 'BUW_REFERE', 'BUW_STATUS'),;
		LibQuaVal("14", B3D->B3D_CODOPE, B3D->B3D_ANO, B3DRefere() , oModel)  }
  
	oModel := MPFormModel():New( "DIOPS - Conta Corrente Cooperado", /*bPreValidacao*/, bPosValida/*bPosValidacao*/, /*bCommit*/, /*bCancel*/ )
	oModel:AddFields( 'BUWMASTER', , oStruBUW )
	oModel:GetModel( 'BUWMASTER' ):SetDescription( "DIOPS - Conta Corrente Cooperado" )
	oModel:AddGrid( 'B3FDETAIL', 'BUWMASTER', oStruB3F )
	oModel:SetRelation( 'B3FDETAIL', {;
			{'B3F_FILIAL','xFilial("B3F")'},;
			{'B3F_ORICRI','"BUW"'},;
			{'B3F_CHVORI','BUW->(Recno())'};
	}, B3F->(IndexKey(1)) )

	oModel:GetModel( 'B3FDETAIL' ):SetDescription( "Criticas" )
	oModel:GetModel( 'B3FDETAIL' ):SetOnlyView(.T.)
	oModel:GetModel( 'B3FDETAIL' ):SetOptional(.T.)

Return oModel
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef

Definicao da visao MVC para a tabela BUW

@return oView	objeto view criado

@author timoteo.bega
@since 15/01/2018
/*/
//--------------------------------------------------------------------------------------------------
Static Function ViewDef()
	Local oModel   := FWLoadModel( 'PLSMVCCCC' )
	Local oStruBUW := FWFormStruct( 2, 'BUW' )
	Local oStruB3F := FWFormStruct( 2, 'B3F' )
	Local oView    := FWFormView():New()

	oView:SetModel( oModel )
	oView:AddField( 'VIEW_BUW' , oStruBUW , 'BUWMASTER' )
	oView:AddGrid( 'VIEW_B3F' , oStruB3F, 'B3FDETAIL' )
	oStruB3F:RemoveField('B3F_CODOPE')
	oStruB3F:RemoveField('B3F_CDOBRI')
	oStruB3F:RemoveField('B3F_ANO')
	oStruB3F:RemoveField('B3F_CDCOMP')
	oView:CreateHorizontalBox( 'SUPERIOR', 60 )
	oView:CreateHorizontalBox( 'INFERIOR', 40 )
	oView:SetOwnerView( 'VIEW_BUW', 'SUPERIOR' )
	oView:SetOwnerView( 'VIEW_B3F', 'INFERIOR' )
	oView:EnableTitleView( 'VIEW_BUW', 'DIOPS - Conta Corrente Cooperado' )
	oView:EnableTitleView( 'VIEW_B3F', 'Criticas' )

Return oView

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} GetTabCCC

Retorna tabela do quadro Conta Corrente Cooperado

@author timoteo.bega
@since 15/02/2018
/*/
//--------------------------------------------------------------------------------------------------
Function GetTabCCC()
Return "BUW"

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} GetRegrasAGI

Retorna array de regras para validar o quadro Conta Corrente Contratado

@author timoteo.bega
@since 15/02/2018
/*/
//--------------------------------------------------------------------------------------------------
Function GetRegCCC()
	Local aRegrasAll	:= {}
	Local aRegrasCCC	:= {}
	Local aRegras		:= {}

	aAdd( aRegrasAll, {"CC01","    ","CtaCCoop01()", "Somatório dos registros das contas correntes do cooperado não bate com a conta 1319 do Balancete","Verifique os registros das contas correntes", "" } )
	aRegras := { GetTabCCC(), aRegrasAll, aRegrasCCC }

Return aRegras