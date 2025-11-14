#include 'PROTHEUS.CH'
#include 'FWMVCDEF.CH'
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSMVCCTP

Manutencao de Conta Tributo Passivo

@author timoteo.bega
@since 15/01/2018
/*/
//--------------------------------------------------------------------------------------------------
Function PLSMVCCTP()
	Local oBrowse	:= Nil

	oBrowse := FWmBrowse():New()
	oBrowse:SetAlias('BUY')
	oBrowse:SetDescription("DIOPS - Conta Tributo Passivo")
	oBrowse:AddLegend( "BUY_STATUS=='1'", "YELLOW",	"Validacao Pendente" )
	oBrowse:AddLegend( "BUY_STATUS=='2'", "GREEN",	"Valido" )
	oBrowse:AddLegend( "BUY_STATUS=='3'", "RED",		"Invalido" )
	oBrowse:SetFilterDefault( "BUY_FILIAL=B3D->B3D_FILIAL .And. BUY_CODOPE=B3D->B3D_CODOPE .And. BUY_CODOBR=B3D->B3D_CDOBRI .And. BUY_ANOCMP=B3D->B3D_ANO .And. BUY_CDCOMP=B3D->B3D_CODIGO" )
	oBrowse:SetMenuDef( 'PLSMVCCTP' )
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

	aAdd( aRotina, { "Pesquisar"			, 'PesqBrw'					, 0 , 1 , 0 , .T. } ) //Pesquisar
	aAdd( aRotina, { "Visualizar"			, 'VIEWDEF.PLSMVCCTP'	, 0 , 2 , 0 , NIL } ) //Visualizar
	aAdd( aRotina, { "Incluir"				, 'VIEWDEF.PLSMVCCTP'	, 0 , 3 , 0 , NIL } ) //Incluir
	aAdd( aRotina, { "Alterar"				, 'VIEWDEF.PLSMVCCTP'	, 0 , 4 , 0 , NIL } ) //Alterar
	aAdd( aRotina, { "Excluir"				, 'VIEWDEF.PLSMVCCTP'	, 0 , 5 , 0 , NIL } ) //Excluir
	aAdd( aRotina, { "Imprimir Quadro"		, 'PLSRBCTP(.F.)'			, 0 , 7 , 0 , NIL } ) //Imprimir

Return aRotina

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef

Definicao do modelo MVC para a tabela BUY

@return oModel	objeto model criado

@author timoteo.bega
@since 15/01/2018
/*/
//--------------------------------------------------------------------------------------------------
Static Function ModelDef()
	Local oStruBUY 	:= FWFormStruct( 1, 'BUY', , )
	Local oStruB3F	:= FWFormStruct( 1, 'B3F', , )
	Local oModel	:= Nil
	Local bPosValida:= { |oModel| preValidaDIOPS(oModel, 'BUYMASTER', 'BUY_CODOPE', 'BUY_CODOBR', 'BUY_CDCOMP', 'BUY_ANOCMP', 'BUY_REFERE', 'BUY_STATUS'),;
		LibQuaVal('15', B3D->B3D_CODOPE, B3D->B3D_ANO, B3DRefere() , oModel)  }
	
	oModel := MPFormModel():New( "DIOPS - Conta Tributo Passivo", /*bPreValidacao*/, /*bPosValidacao*/, /*bCommit*/, /*bCancel*/ )
	oModel:AddFields( 'BUYMASTER', , oStruBUY )
	oModel:AddGrid( 'B3FDETAIL', 'BUYMASTER', oStruB3F )
	oModel:SetRelation( 'B3FDETAIL', {;
			{'B3F_FILIAL','xFilial("B3F")'},;
			{'B3F_ORICRI','"BUY"'},;
			{'B3F_CHVORI','BUY->(Recno())'};
	}, B3F->(IndexKey(1)) )
	oModel:GetModel( 'BUYMASTER' ):SetDescription( "DIOPS - Conta Tributo Passivo" )
	oModel:GetModel( 'B3FDETAIL' ):SetDescription( "Criticas" )
	oModel:GetModel( 'B3FDETAIL' ):SetOnlyView(.T.)
	oModel:GetModel( 'B3FDETAIL' ):SetOptional(.T.)

Return oModel
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef

Definicao da visao MVC para a tabela BUY

@return oView	objeto view criado

@author timoteo.bega
@since 15/01/2018
/*/
//--------------------------------------------------------------------------------------------------
Static Function ViewDef()
	Local oModel   := FWLoadModel( 'PLSMVCCTP' )
	Local oStruBUY := FWFormStruct( 2, 'BUY' )
	Local oStruB3F := FWFormStruct( 2, 'B3F' )
	Local oView    := FWFormView():New()

	oView:SetModel( oModel )
	oView:AddField( 'VIEW_BUY' , oStruBUY , 'BUYMASTER' )
	oView:AddGrid( 'VIEW_B3F' , oStruB3F, 'B3FDETAIL' )
	oStruB3F:RemoveField('B3F_CODOPE')
	oStruB3F:RemoveField('B3F_CDOBRI')
	oStruB3F:RemoveField('B3F_ANO')
	oStruB3F:RemoveField('B3F_CDCOMP')
	oView:CreateHorizontalBox( 'SUPERIOR', 60 )
	oView:CreateHorizontalBox( 'INFERIOR', 40 )
	oView:SetOwnerView( 'VIEW_BUY', 'SUPERIOR' )
	oView:SetOwnerView( 'VIEW_B3F', 'INFERIOR' )
	oView:EnableTitleView( 'VIEW_BUY', 'DIOPS - Conta Tributo Passivo' )
	oView:EnableTitleView( 'VIEW_B3F', 'Criticas' )

Return oView

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} GetTabCTP

Retorna tabela do quadro Conta Tributo Passivo

@author timoteo.bega
@since 15/02/2018
/*/
//--------------------------------------------------------------------------------------------------
Function GetTabCTP()
Return "BUY"

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} GetRegCTP

Retorna array de regras para validar o quadro Conta Tributo Passivo

@author timoteo.bega
@since 15/02/2018
/*/
//--------------------------------------------------------------------------------------------------
Function GetRegCTP()
	Local aRegrasAll    := {}
	Local aRegrasCTP    := {}
	Local aRegras       := {}          
	
	//Verificar quais regras precisam ser desenvolvidas
	aAdd( aRegrasAll, {"CT01","    ","CtaTrPas01()", "Código da conta informada não existe no balancete","Informe um código de conta que exista no balancete",	"" } )
	aAdd( aRegrasAll, {"CT02","    ","CtaTrPas02()", "O valor do saldo final deste registro não bate com o respectivo saldo final da conta no balancete","Verifique o valor informado para este registro", "" } )
	aAdd( aRegrasAll, {"CT03","    ","CtaTrPas03()", "Somatório dos registros das contas tributo passivo não bate com a conta 1319 do Balancete","Verifique os valores dos registros das contas tributo passivo", "" } )
	aRegras := { GetTabCTP(), aRegrasAll, aRegrasCTP }

Return aRegras