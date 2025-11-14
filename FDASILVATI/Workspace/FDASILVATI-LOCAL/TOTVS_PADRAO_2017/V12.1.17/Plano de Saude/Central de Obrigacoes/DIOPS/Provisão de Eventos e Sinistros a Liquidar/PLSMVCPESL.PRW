#include 'PROTHEUS.CH'
#include 'FWMVCDEF.CH'
#Include 'totvs.ch'

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSMVCPESL

Manutencao de PROV EVENTOS SINISTROS A LIQ

@author Roger C
@since 09/11/2017
/*/
//--------------------------------------------------------------------------------------------------
Function PLSMVCPESL()
	Local oBrowse	:= Nil
	oBrowse := FWmBrowse():New()
	oBrowse:SetAlias('B8J')
	oBrowse:SetDescription("DIOPS - PROV EVENTOS SINISTROS A LIQ") 
	oBrowse:AddLegend( "B8J_STATUS=='1'", "YELLOW",	"Validacao Pendente" )
	oBrowse:AddLegend( "B8J_STATUS=='2'", "GREEN",	"Valido" )
	oBrowse:AddLegend( "B8J_STATUS=='3'", "RED",	"Invalido" )
	oBrowse:SetFilterDefault( "B8J_FILIAL=B3D->B3D_FILIAL .And. B8J_CODOPE=B3D->B3D_CODOPE .And. B8J_CODOBR=B3D->B3D_CDOBRI .And. B8J_ANOCMP=B3D->B3D_ANO .And. B8J_CDCOMP=B3D->B3D_CODIGO" )
	oBrowse:SetMenuDef( 'PLSMVCPESL' )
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
	aAdd( aRotina, { "Visualizar"			, 'VIEWDEF.PLSMVCPESL'	, 0 , 2 , 0 , NIL } ) //Visualizar
	aAdd( aRotina, { "Incluir"				, 'VIEWDEF.PLSMVCPESL'	, 0 , 3 , 0 , NIL } ) //Incluir
	aAdd( aRotina, { "Alterar"				, 'VIEWDEF.PLSMVCPESL'	, 0 , 4 , 0 , NIL } ) //Alterar
	aAdd( aRotina, { "Excluir"				, 'VIEWDEF.PLSMVCPESL'	, 0 , 5 , 0 , NIL } ) //Excluir
	aAdd( aRotina, { "Imprimir Quadro"		, 'PLSRDPESL(.F.)'		, 0 , 7 , 0 , NIL } ) //Imprimir
	
Return aRotina

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef

Definicao do modelo MVC para a tabela B8J

@return oModel	objeto model criado

@author Roger C
@since 05/09/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function ModelDef()
	Local oStruB8J 	:= FWFormStruct( 1, 'B8J', , )
	Local oStruB3F 	:= FWFormStruct( 1, 'B3F', , )
	Local oModel		:= Nil
	Local bPosValida	:= { |oModel| preValidaDIOPS(oModel, 'B8JMASTER', 'B8J_CODOPE', 'B8J_CODOBR', 'B8J_CDCOMP', 'B8J_ANOCMP', 'B8J_REFERE', 'B8J_STATUS'),;
		LibQuaVal('13', B3D->B3D_CODOPE, B3D->B3D_ANO, B3DRefere() , oModel)  }	
	
	oModel	:= MPFormModel():New( "DIOPS - PROV EVENTOS SINISTROS A LIQ", /*bPreValidacao*/, bPosValida/*bPosValidacao*/, /*bCommit*/, /*bCancel*/ )

	oModel:AddFields( 'B8JMASTER', , oStruB8J )
	oModel:AddGrid( 'B3FDETAIL', 'B8JMASTER', oStruB3F )
	oModel:SetRelation( 'B3FDETAIL', {;
			{'B3F_FILIAL','xFilial("B3F")'},;
			{'B3F_ORICRI','"B8J"'},;
			{'B3F_CHVORI','B8J->(Recno())'};
	}, B3F->(IndexKey(1)) )

	oModel:GetModel( 'B8JMASTER' ):SetDescription( "DIOPS - PROV EVENTOS SINISTROS A LIQ" )
	oModel:GetModel( 'B3FDETAIL' ):SetDescription( "Criticas" )
	oModel:GetModel( 'B3FDETAIL' ):SetOnlyView(.T.)
	oModel:GetModel( 'B3FDETAIL' ):SetOptional(.T.)

Return oModel
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef

Definicao da visao MVC para a tabela B8J

@return oView	objeto view criado

@author Roger C
@since 05/09/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function ViewDef()
	Local oModel   := FWLoadModel( 'PLSMVCPESL' )
	Local oStruB8J := FWFormStruct( 2, 'B8J' )
	Local oStruB3F := FWFormStruct( 2, 'B3F' )
	Local oView    := FWFormView():New()

	oView:SetModel( oModel )
	oView:AddField( 'VIEW_B8J' , oStruB8J , 'B8JMASTER' )

	oView:AddGrid( 'VIEW_B3F' , oStruB3F, 'B3FDETAIL' )
	oStruB3F:RemoveField('B3F_CODOPE')
	oStruB3F:RemoveField('B3F_CDOBRI')
	oStruB3F:RemoveField('B3F_ANO')
	oStruB3F:RemoveField('B3F_CDCOMP')

	// Normativa RN 430 insere campos a partir da competencia 2018
	If B3D->B3D_ANO < '2018'
		oStruB8J:RemoveField('B8J_CAULTI')
		oStruB8J:RemoveField('B8J_CAMAIS')
 	EndIf
 	
	oView:CreateHorizontalBox( 'SUPERIOR', 60 )
	oView:CreateHorizontalBox( 'INFERIOR', 40 )
	oView:SetOwnerView( 'VIEW_B8J', 'SUPERIOR' )
	oView:SetOwnerView( 'VIEW_B3F', 'INFERIOR' )
	oView:EnableTitleView( 'VIEW_B8J', 'DIOPS - PROV EVENTOS SINISTROS A LIQ' )
	oView:EnableTitleView( 'VIEW_B3F', 'Criticas' )

Return oView

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} getRegPES

Retorna array de regras para validar o quadro PROV EVENTOS SINISTROS A LIQ

@author timoteo.bega
@since 06/11/2017
/*/
//--------------------------------------------------------------------------------------------------
function getRegPES()

	local aRegras := {}                      
	local aRegrasAll := {}
	local aRegrasBl := {}

	// Regras de Validacao Registro a Registro
//	aAdd( aRegrasAll,{"CA01","   ","AllwaysTrue()", "", "", ""} )
	
	
	// Regras de Validacao de Blocos
	// Compara Somatório dos Itens por Produtos com o total da Conta Contábil respectiva	

	// a somatória do campo total do quadro PROV. Eventos Sinistros a Liquidar deve ser igual a conta 21111903.
	aAdd( aRegrasBl, {"PE01","   ","PLVLDPES01()", "Somatório dos itens não confere com o total da conta 21111903.", "Verifique a somatória dos itens e o valor contabilizado na conta 21111903."," " } )
	
	aRegras := { getTabPES(), aRegrasAll, aRegrasBl }

Return aRegras

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} getTabPES

Retorna tabela do quadro PROV EVENTOS SINISTROS A LIQ

@author Roger C
@since 06/11/2017
/*/
//--------------------------------------------------------------------------------------------------
function getTabPES()
return "B8J"
