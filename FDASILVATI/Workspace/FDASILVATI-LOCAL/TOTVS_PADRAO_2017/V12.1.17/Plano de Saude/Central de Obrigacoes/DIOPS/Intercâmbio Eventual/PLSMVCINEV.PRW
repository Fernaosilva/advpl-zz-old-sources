#include 'PROTHEUS.CH'
#include 'FWMVCDEF.CH'
#Include 'totvs.ch'

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSMVCINEV

Manutencao de Intercâmbio Eventual

@author Roger C
@since 09/11/2017
/*/
//--------------------------------------------------------------------------------------------------
Function PLSMVCINEV()
	Local oBrowse	:= Nil
	oBrowse := FWmBrowse():New()
	oBrowse:SetAlias('B8U')
	oBrowse:SetDescription("DIOPS - Intercâmbio Eventual")
	oBrowse:AddLegend( "B8U_STATUS=='1'", "YELLOW",	"Validacao Pendente" )
	oBrowse:AddLegend( "B8U_STATUS=='2'", "GREEN",	"Valido" )
	oBrowse:AddLegend( "B8U_STATUS=='3'", "RED",	"Invalido" )
	oBrowse:SetFilterDefault( "B8U_FILIAL=B3D->B3D_FILIAL .And. B8U_CODOPE=B3D->B3D_CODOPE .And. B8U_CODOBR=B3D->B3D_CDOBRI .And. B8U_ANOCMP=B3D->B3D_ANO .And. B8U_CDCOMP=B3D->B3D_CODIGO" )
	oBrowse:SetMenuDef( 'PLSMVCINEV' )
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

	aAdd( aRotina, { "Pesquisar"			, 'PesqBrw'					, 0 , 1 , 0 , .T. } ) //Pesquisar
	aAdd( aRotina, { "Visualizar"			, 'VIEWDEF.PLSMVCINEV'	, 0 , 2 , 0 , NIL } ) //Visualizar
	aAdd( aRotina, { "Incluir"				, 'VIEWDEF.PLSMVCINEV'	, 0 , 3 , 0 , NIL } ) //Incluir
	aAdd( aRotina, { "Excluir"				, 'VIEWDEF.PLSMVCINEV'	, 0 , 5 , 0 , NIL } ) //Excluir
	aAdd( aRotina, { "Imprimir Quadro"		, 'PLSRDINEV(.F.)'		, 0 , 7 , 0 , NIL } ) //Imprimir
	
Return aRotina

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef

Definicao do modelo MVC para a tabela B8U

@return oModel	objeto model criado

@author Roger C
@since 05/09/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function ModelDef()
	Local oStruB8U 	:= FWFormStruct( 1, 'B8U', , )
	Local oStruB3F 	:= FWFormStruct( 1, 'B3F', , )
	Local oModel		:= Nil
	Local bPreValida	:= {|oModel| .T. }	// PLSVALBAL(oModel) }
	Local bPosValida	:= { |oModel| preValidaDIOPS(oModel, 'B8UMASTER', 'B8U_CODOPE', 'B8U_CODOBR', 'B8U_CDCOMP', 'B8U_ANOCMP', 'B8U_REFERE', 'B8U_STATUS') }
	
	oModel	:= MPFormModel():New( "DIOPS - Intercâmbio Eventual", bPreValida/*bPreValidacao*/, bPosValida/*bPosValidacao*/, /*bCommit*/, /*bCancel*/ )

	oModel:AddFields( 'B8UMASTER', , oStruB8U )
	oModel:AddGrid( 'B3FDETAIL', 'B8UMASTER', oStruB3F )

	oModel:SetRelation( 'B3FDETAIL', {;
		{'B3F_FILIAL','xFilial("B3F")'},;
		{'B3F_ORICRI','"B8U"'},;
		{'B3F_CHVORI','B8U->(Recno())'};
		}, B3F->(IndexKey(1)) )
	
	oModel:GetModel( 'B8UMASTER' ):SetDescription( "DIOPS - Intercâmbio Eventual" )
	oModel:GetModel( 'B3FDETAIL' ):SetDescription( "Criticas" )
	oModel:GetModel( 'B3FDETAIL' ):SetOnlyView(.T.)
	oModel:GetModel( 'B3FDETAIL' ):SetOptional(.T.)

Return oModel
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef

Definicao da visao MVC para a tabela B8U

@return oView	objeto view criado

@author Roger C
@since 05/09/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function ViewDef()
	Local oModel   := FWLoadModel( 'PLSMVCINEV' )
	Local oStruB8U := FWFormStruct( 2, 'B8U' )
	Local oStruB3F := FWFormStruct( 2, 'B3F' )
	Local oView    := FWFormView():New()

	oView:SetModel( oModel )
	oView:AddField( 'VIEW_B8U' , oStruB8U , 'B8UMASTER' )
	oView:AddGrid( 'VIEW_B3F' , oStruB3F, 'B3FDETAIL' )
	oStruB3F:RemoveField('B3F_CODOPE')
	oStruB3F:RemoveField('B3F_CDOBRI')
	oStruB3F:RemoveField('B3F_ANO')
	oStruB3F:RemoveField('B3F_CDCOMP')
	oView:CreateHorizontalBox( 'SUPERIOR', 60 )
	oView:CreateHorizontalBox( 'INFERIOR', 40 )
	oView:SetOwnerView( 'VIEW_B8U', 'SUPERIOR' )
	oView:SetOwnerView( 'VIEW_B3F', 'INFERIOR' )
	oView:EnableTitleView( 'VIEW_B8U', 'DIOPS - Intercâmbio Eventual' )
	oView:EnableTitleView( 'VIEW_B3F', 'Criticas' )

Return oView

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} getRegInEv

Retorna array de regras para validar o quadro Intercâmbio Eventual

@author timoteo.bega
@since 06/11/2017
/*/
//--------------------------------------------------------------------------------------------------
function getRegInEv()

	local aRegras := {}
	local aRegrasAll := {}
	local aRegrasBl := {}

	// Compara Somatório dos Itens por Produtos com o total da Conta Contábil respectiva	
	aAdd( aRegrasBl, {"IE01","   ","PLVLDINT01()", "Somatório dos itens a receber de Op. Médico-Hospitalar não confere com o total da cta 124119029.",	"Verifique a somatória dos itens A Receber de Operadora de Planos - Médico-Hospitalar e o valor contabilizado na conta 124119029.",	" AND B8U_TIPO = '1' AND B8U_TIPCOB = '1' " } )
	aAdd( aRegrasBl, {"IE02","   ","PLVLDINT02()", "Somatório dos itens a receber de Op. Odontológica não confere com o total da cta 124129029.", 		"Verifique a somatória dos itens A Receber de Operadora de Planos - Odontológica e o valor contabilizado na conta 124129029.",		" AND B8U_TIPO = '1' AND B8U_TIPCOB = '2' " } )
	aAdd( aRegrasBl, {"IE03","   ","PLVLDINT03()", "Somatório dos itens a pagar para Op. Médico-Hospitalar não confere com o total da cta 211119033.", 	"Verifique a somatória dos itens A pagar para Operadora de Planos - Médico-Hospitalar e o valor contabilizado na conta 211119033.",	" AND B8U_TIPO = '2' AND B8U_TIPCOB = '1' " } )
	aAdd( aRegrasBl, {"IE04","   ","PLVLDINT04()", "Somatório dos itens a pagar para Op. Odontológica não confere com o total da cta 211129033.", 		"Verifique a somatória dos itens A pagar para Operadora de Planos - Odontológica e o valor contabilizado na conta 211129033.",		" AND B8U_TIPO = '2' AND B8U_TIPCOB = '2' " } )
//	aAdd( aRegrasBl, {"IE05","   ","PLVLDINT05()", "Somatório dos itens  não confere com o total da conta .", "Verifique a somatória dos itens referente a Planos PCEA e o valor contabilizado na conta 41111105."," AND B8U_PLANO = '5' " } )
//	aAdd( aRegrasBl, {"IE06","   ","PLVLDINT06()", "Somatório dos itens  não confere com o total da conta .", "Verifique a somatória dos itens referente a Planos PCEL e o valor contabilizado na conta 41111106."," AND B8U_PLANO = '6' " } )
	
	aRegras := { getTabInEv(), aRegrasAll, aRegrasBl }

Return aRegras

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} getTabInE

Retorna tabela do quadro Intercâmbio Eventual

@author Roger C
@since 06/11/2017
/*/
//--------------------------------------------------------------------------------------------------
function getTabInEv()
return "B8U"