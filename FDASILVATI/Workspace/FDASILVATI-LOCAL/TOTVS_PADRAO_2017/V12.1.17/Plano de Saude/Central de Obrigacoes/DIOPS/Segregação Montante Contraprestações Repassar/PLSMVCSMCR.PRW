#include 'PROTHEUS.CH'
#include 'FWMVCDEF.CH'
#Include 'totvs.ch'

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSMVCSMCR

Manutencao de Segregação do Montante de Contraprestações a Repassar

@author Roger C
@since 05/03/2018
/*/
//--------------------------------------------------------------------------------------------------
Function PLSMVCSMCR()
	Local oBrowse	:= Nil
	// Cria todos os registros, caso não existam.
	PLSCRISMCR(B3D->B3D_CODOPE,B3D->B3D_CDOBRI,B3D->B3D_CODIGO,B3D->B3D_ANO)
	
	oBrowse:= FWmBrowse():New()
	oBrowse:SetAlias('BVS')
	oBrowse:SetDescription("DIOPS - Segregação do Montante de Contraprestações a Repassar") 
	oBrowse:AddLegend( "BVS_STATUS=='1'", "YELLOW",	"Validacao Pendente" )
	oBrowse:AddLegend( "BVS_STATUS=='2'", "GREEN",	"Valido" )
	oBrowse:AddLegend( "BVS_STATUS=='3'", "RED",	"Invalido" )
	oBrowse:SetFilterDefault( "BVS_FILIAL='"+xFilial('BVS')+"' .And. BVS_CODOPE=B3D->B3D_CODOPE .And. BVS_CODOBR=B3D->B3D_CDOBRI .And. BVS_ANOCMP=B3D->B3D_ANO .And. BVS_CDCOMP=B3D->B3D_CODIGO" )
	oBrowse:SetMenuDef( 'PLSMVCSMCR' )
	oBrowse:Activate()

Return( NIL )
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} MenuDef

Definicao das opcoes do menu

@author Roger C
@since 05/03/2018
/*/
//--------------------------------------------------------------------------------------------------
Static Function MenuDef()
	Private aRotina	:= {}
	aAdd( aRotina, { "Pesquisar"			, 'PesqBrw'				, 0 , 1 , 0 , .T. } ) //Pesquisar
	aAdd( aRotina, { "Visualizar"			, 'VIEWDEF.PLSMVCSMCR'	, 0 , 2 , 0 , NIL } ) //Visualizar
//	aAdd( aRotina, { "Incluir"				, 'VIEWDEF.PLSMVCSMCR'	, 0 , 3 , 0 , NIL } ) //Incluir
	aAdd( aRotina, { "Alterar"				, 'VIEWDEF.PLSMVCSMCR'	, 0 , 4 , 0 , NIL } ) //Alterar
//	aAdd( aRotina, { "Excluir"				, 'VIEWDEF.PLSMVCSMCR'	, 0 , 5 , 0 , NIL } ) //Excluir
	aAdd( aRotina, { "Imprimir Quadro"		, 'PLSRDSMCR(.F.)'		, 0 , 7 , 0 , NIL } ) //Imprimir
	
Return aRotina

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef

Definicao do modelo MVC para a tabela BVS

@return oModel	objeto model criado

@author Roger C
@since 05/03/2018
/*/
//--------------------------------------------------------------------------------------------------
Static Function ModelDef()

	Local oStruBVS 	:= FWFormStruct( 1, 'BVS', , )
	Local oStruB3F 	:= FWFormStruct( 1, 'B3F', , )
	Local oModel		:= Nil
	Local bPosValida	:= { |oModel| preValidaDIOPS(oModel, 'BVSMASTER', 'BVS_CODOPE', 'BVS_CODOBR', 'BVS_CDCOMP', 'BVS_ANOCMP', 'BVS_REFERE', 'BVS_STATUS'),;
		LibQuaVal("8", B3D->B3D_CODOPE, B3D->B3D_ANO, B3DRefere() , oModel)  }
	
	oModel	:= MPFormModel():New( "DIOPS - Segregação do Montante de Contraprestações a Repassar", /*bPreValidacao*/, bPosValida/*bPosValidacao*/, /*bCommit*/, /*bCancel*/ )

	oModel:AddFields( 'BVSMASTER', , oStruBVS )
	oModel:AddGrid( 'B3FDETAIL', 'BVSMASTER', oStruB3F )
	oModel:SetRelation( 'B3FDETAIL', {;
			{'B3F_FILIAL','xFilial("B3F")'},;
			{'B3F_ORICRI','"BVS"'},;
			{'B3F_CHVORI','BVS->(Recno())'};
	}, B3F->(IndexKey(1)) )
	oModel:GetModel( 'BVSMASTER' ):SetDescription( "DIOPS - Segregação do Montante de Contraprestações a Repassar" )

	oModel:GetModel( 'B3FDETAIL' ):SetDescription( "Criticas" )
	oModel:GetModel( 'B3FDETAIL' ):SetOnlyView(.T.)
	oModel:GetModel( 'B3FDETAIL' ):SetOptional(.T.)


Return oModel
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef

Definicao da visao MVC para a tabela BVS

@return oView	objeto view criado

@author Roger C
@since 05/03/2018
/*/
//--------------------------------------------------------------------------------------------------
Static Function ViewDef()
	Local oModel   := FWLoadModel( 'PLSMVCSMCR' )
	Local oStruBVS := FWFormStruct( 2, 'BVS' )
	Local oStruB3F := FWFormStruct( 2, 'B3F' )
	Local oView    := FWFormView():New()

	oView:SetModel( oModel )
	oView:AddField( 'VIEW_BVS' , oStruBVS , 'BVSMASTER' )

	oView:AddGrid( 'VIEW_B3F' , oStruB3F, 'B3FDETAIL' )
	oStruB3F:RemoveField('B3F_CODOPE')
	oStruB3F:RemoveField('B3F_CDOBRI')
	oStruB3F:RemoveField('B3F_ANO')
	oStruB3F:RemoveField('B3F_CDCOMP')

	oView:CreateHorizontalBox( 'SUPERIOR', 60 )
	oView:CreateHorizontalBox( 'INFERIOR', 40 )
	oView:SetOwnerView( 'VIEW_BVS', 'SUPERIOR' )
	oView:SetOwnerView( 'VIEW_B3F', 'INFERIOR' )
	oView:EnableTitleView( 'VIEW_BVS', 'DIOPS - Segregação do Montante de Contraprestações a Repassar' )
	oView:EnableTitleView( 'VIEW_B3F', 'Criticas' )

Return oView

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} getRegSMCR

Retorna array de regras para validar o quadro Segregação do Montante de Contraprestações a Repassar

@author timoteo.bega
@since 05/03/2018
/*/
//--------------------------------------------------------------------------------------------------
function getRegSMCR()

	local aRegras := {}                      
	local aRegrasAll := {}
	local aRegrasBl := {}

	// Regras de Validacao Registro a Registro
	aAdd( aRegrasAll,{"SM01","   ","PLVLDMCR01", "O codigo do tipo de Débito de Operações de Administração de Benefícios é inválido.", "Verifique o código do tipo de Débito de Operações de Administração de Benefícios deste item.", ""} )

	// Compara Somatório dos registros com o total da Conta Contábil respectiva	
	aAdd( aRegrasBl, {"SM02","   ","PLVLDMCR02()", "Somatório dos registros do trimestre não confere com o total das contas contábeis.", "Verifique a somatória dos registros do trimestre e o valor contabilizado na conta 2136 - DÉBITOS DE OPERAÇÕES DE ADMINISTRAÇÃO DE BENEFÍCIOS."," " } )

	aRegras := { getTabSMCR(), aRegrasAll, aRegrasBl }

Return aRegras

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} getTabSMCR

Retorna tabela do quadro Segregação do Montante de Contraprestações a Repassar

@author Roger C
@since 05/03/2018
/*/
//--------------------------------------------------------------------------------------------------
function getTabSMCR()
return "BVS"