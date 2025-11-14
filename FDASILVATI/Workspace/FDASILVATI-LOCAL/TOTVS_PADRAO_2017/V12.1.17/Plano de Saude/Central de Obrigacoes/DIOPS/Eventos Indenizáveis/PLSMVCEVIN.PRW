#include 'PROTHEUS.CH'
#include 'FWMVCDEF.CH'
#Include 'totvs.ch'

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSMVCEVIN

Manutencao de EVENTOS INDENIZAVEIS

@author Roger C
@since 09/11/2017
/*/
//--------------------------------------------------------------------------------------------------
Function PLSMVCEVIN()
	Local oBrowse	:= Nil
	oBrowse := FWmBrowse():New()
	oBrowse:SetAlias('B8L')
	oBrowse:SetDescription("DIOPS - EVENTOS INDENIZAVEIS") 
	oBrowse:AddLegend( "B8L_STATUS=='1'", "YELLOW",	"Validacao Pendente" )
	oBrowse:AddLegend( "B8L_STATUS=='2'", "GREEN",	"Valido" )
	oBrowse:AddLegend( "B8L_STATUS=='3'", "RED",	"Invalido" )
	oBrowse:SetFilterDefault( "B8L_FILIAL=B3D->B3D_FILIAL .And. B8L_CODOPE=B3D->B3D_CODOPE .And. B8L_CODOBR=B3D->B3D_CDOBRI .And. B8L_ANOCMP=B3D->B3D_ANO .And. B8L_CDCOMP=B3D->B3D_CODIGO" )
	oBrowse:SetMenuDef( 'PLSMVCEVIN' )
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
	aAdd( aRotina, { "Visualizar"			, 'VIEWDEF.PLSMVCEVIN'	, 0 , 2 , 0 , NIL } ) //Visualizar
	aAdd( aRotina, { "Incluir"				, 'VIEWDEF.PLSMVCEVIN'	, 0 , 3 , 0 , NIL } ) //Incluir
	aAdd( aRotina, { "Excluir"				, 'VIEWDEF.PLSMVCEVIN'	, 0 , 5 , 0 , NIL } ) //Excluir
	aAdd( aRotina, { "Imprimir Quadro"		, 'PLSRDEVIN(.F.)'		, 0 , 7 , 0 , NIL } ) //Imprimir
	
Return aRotina

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef

Definicao do modelo MVC para a tabela B8L

@return oModel	objeto model criado

@author Roger C
@since 05/09/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function ModelDef()
	Local oStruB8L 	:= FWFormStruct( 1, 'B8L', , )
	Local oStruB3F 	:= FWFormStruct( 1, 'B3F', , )
	Local oModel		:= Nil
	Local bPosValida	:= { |oModel| preValidaDIOPS(oModel, 'B8LMASTER', 'B8L_CODOPE', 'B8L_CODOBR', 'B8L_CDCOMP', 'B8L_ANOCMP', 'B8L_REFERE', 'B8L_STATUS') }		
	
	oModel	:= MPFormModel():New( "DIOPS - EVENTOS INDENIZAVEIS", /*bPreValidacao*/, bPosValida/*bPosValidacao*/, /*bCommit*/, /*bCancel*/ )

	oModel:AddFields( 'B8LMASTER', , oStruB8L )

	oModel:AddGrid( 'B3FDETAIL', 'B8LMASTER', oStruB3F )

	oModel:SetRelation( 'B3FDETAIL', {;
			{'B3F_FILIAL','xFilial("B3F")'},;
			{'B3F_ORICRI','"B8L"'},;
			{'B3F_CHVORI','B8L->(Recno())'};
	}, B3F->(IndexKey(1)) )
	
	oModel:GetModel( 'B8LMASTER' ):SetDescription( "DIOPS - EVENTOS INDENIZAVEIS" )

	oModel:GetModel( 'B3FDETAIL' ):SetDescription( "Criticas" )
	oModel:GetModel( 'B3FDETAIL' ):SetOnlyView(.T.)
	oModel:GetModel( 'B3FDETAIL' ):SetOptional(.T.)


Return oModel
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef

Definicao da visao MVC para a tabela B8L

@return oView	objeto view criado

@author Roger C
@since 05/09/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function ViewDef()
	Local oModel   := FWLoadModel( 'PLSMVCEVIN' )
	Local oStruB8L := FWFormStruct( 2, 'B8L' )
	Local oStruB3F := FWFormStruct( 2, 'B3F' )
	Local oView    := FWFormView():New()

	oView:SetModel( oModel )
	oView:AddField( 'VIEW_B8L' , oStruB8L , 'B8LMASTER' )

	oView:AddGrid( 'VIEW_B3F' , oStruB3F, 'B3FDETAIL' )
	oStruB3F:RemoveField('B3F_CODOPE')
	oStruB3F:RemoveField('B3F_CDOBRI')
	oStruB3F:RemoveField('B3F_ANO')
	oStruB3F:RemoveField('B3F_CDCOMP')

	oView:CreateHorizontalBox( 'SUPERIOR', 60 )
	oView:CreateHorizontalBox( 'INFERIOR', 40 )
	oView:SetOwnerView( 'VIEW_B8L', 'SUPERIOR' )
	oView:SetOwnerView( 'VIEW_B3F', 'INFERIOR' )
	oView:EnableTitleView( 'VIEW_B8L', 'DIOPS - EVENTOS INDENIZAVEIS' )
	oView:EnableTitleView( 'VIEW_B3F', 'Criticas' )

Return oView

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} getRegEVI

Retorna array de regras para validar o quadro EVENTOS INDENIZAVEIS

@author timoteo.bega
@since 06/11/2017
/*/
//--------------------------------------------------------------------------------------------------
function getRegEvIn()

	local aRegras := {}                      
	local aRegrasAll := {}
	local aRegrasBl := {}

	// Regras de Validacao Registro a Registro
	aAdd( aRegrasAll,{"EI01","   ","PLVLDEVI01", "O codigo do tipo de evento utilizado é inválido.", "Verifique o código do tipo de evento deste item.", ""} )

	// Compara Somatório dos Novos Avisos de Eventos com o total da Conta Contábil respectiva	
	aAdd( aRegrasBl, {"EI02","   ","PLVLDEVI02()", "Somatório dos novos avisos de Eventos do trimestre não confere com o total das contas contábeis.", "Verifique a somatória dos novos avisos de Eventos do trimestre e o valor contabilizado nas respectivas contas."," AND B8L_CODIGO BETWEEN '33' AND '46' " } )

	// Compara Total de baixa por glosa reconhecidas no mês com o total da Conta contábil respectiva
	aAdd( aRegrasBl, {"EI03","   ","PLVLDEVI03()", "Somatório de Baixa por Glosa reconhecidas do trimestre não confere com o total das contas contábeis.", "Verifique a somatória das Baixas por Glosa do trimestre e o valor contabilizado nas respectivas contas."," AND B8L_CODIGO BETWEEN '47' AND '60' " } )

	// Compara Total de outras recuperações reconhecidas no mês com o total da Conta contabil respectiva
	aAdd( aRegrasBl, {"EI04","   ","PLVLDEVI04()", "Somatório de Outras Recuperações reconhecidas do trimestre não confere com o total das contas contábeis.", "Verifique a somatória de Outras Recuperações Conhecidas do trimestre e o valor contabilizado nas respectivas contas."," AND B8L_CODIGO BETWEEN '65' AND '78' " } )
	
	// Compara Total da PEONA no mês com o total da Conta contabil respectiva
	aAdd( aRegrasBl, {"EI05","   ","PLVLDEVI05()", "Somatório da PEONA do trimestre não confere com o total das contas contábeis.", "Verifique a somatória da PEONA do trimestre e o valor contabilizado nas respectivas contas."," AND B8L_CODIGO = '79' " } )

	aRegras := { getTabEvIn(), aRegrasAll, aRegrasBl }

Return aRegras

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} getTabEVI

Retorna tabela do quadro EVENTOS INDENIZAVEIS

@author Roger C
@since 06/11/2017
/*/
//--------------------------------------------------------------------------------------------------
function getTabEvIn()
return "B8L"