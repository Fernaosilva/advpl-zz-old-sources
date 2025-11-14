#include 'PROTHEUS.CH'
#include 'FWMVCDEF.CH'
#Include 'totvs.ch'

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSMVCFUCO

Manutencao de Fundos Comuns

@author Roger C
@since 09/11/2017
/*/
//--------------------------------------------------------------------------------------------------
Function PLSMVCFUCO()
	Local oBrowse	:= Nil
	oBrowse := FWmBrowse():New()
	oBrowse:SetAlias('B6R')
	oBrowse:SetDescription("DIOPS - Fundos Comuns") 
	oBrowse:AddLegend( "B6R_STATUS=='1'", "YELLOW",	"Validacao Pendente" )
	oBrowse:AddLegend( "B6R_STATUS=='2'", "GREEN",	"Valido" )
	oBrowse:AddLegend( "B6R_STATUS=='3'", "RED",	"Invalido" )
	oBrowse:SetFilterDefault( "B6R_FILIAL=B3D->B3D_FILIAL .And. B6R_CODOPE=B3D->B3D_CODOPE .And. B6R_CODOBR=B3D->B3D_CDOBRI .And. B6R_ANOCMP=B3D->B3D_ANO .And. B6R_CDCOMP=B3D->B3D_CODIGO" )
	oBrowse:SetMenuDef( 'PLSMVCFUCO' )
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

	aAdd( aRotina, { "Pesquisar"			, 'PesqBrw'					, 0 , 1 , 0 , .T. } ) //FUCquisar
	aAdd( aRotina, { "Visualizar"			, 'VIEWDEF.PLSMVCFUCO'	, 0 , 2 , 0 , NIL } ) //Visualizar
	aAdd( aRotina, { "Incluir"				, 'VIEWDEF.PLSMVCFUCO'	, 0 , 3 , 0 , NIL } ) //Incluir
	aAdd( aRotina, { "Alterar"				, 'VIEWDEF.PLSMVCFUCO'	, 0 , 4 , 0 , NIL } ) //Alterar
	aAdd( aRotina, { "Excluir"				, 'VIEWDEF.PLSMVCFUCO'	, 0 , 5 , 0 , NIL } ) //Excluir
	aAdd( aRotina, { "Imprimir Quadro"		, 'PLSRDFUCO(.F.)'		, 0 , 7 , 0 , NIL } ) //Imprimir
	
Return aRotina

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef

Definicao do modelo MVC para a tabela B6R

@return oModel	objeto model criado

@author Roger C
@since 05/09/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function ModelDef()
	Local oStruB6R 	:= FWFormStruct( 1, 'B6R', , )
	Local oStruB3F 	:= FWFormStruct( 1, 'B3F', , )
	Local oModel		:= Nil
	Local bPosValida	:= { |oModel| preValidaDIOPS(oModel, 'B6RMASTER', 'B6R_CODOPE', 'B6R_CODOBR', 'B6R_CDCOMP', 'B6R_ANOCMP', 'B6R_REFERE', 'B6R_STATUS') }	//,;
//		LibQuaVal('19', B3D->B3D_CODOPE, B3D->B3D_ANO, B3DRefere() , oModel)  }	
	
	oModel	:= MPFormModel():New( "DIOPS - Fundos Comuns", /*bPreValidacao*/, bPosValida/*bPosValidacao*/, /*bCommit*/, /*bCancel*/ )

	oModel:AddFields( 'B6RMASTER', , oStruB6R )

	oModel:AddGrid( 'B3FDETAIL', 'B6RMASTER', oStruB3F )
	oModel:SetRelation( 'B3FDETAIL', {;
			{'B3F_FILIAL','xFilial("B3F")'},;
			{'B3F_ORICRI','"B6R"'},;
			{'B3F_CHVORI','B6R->(Recno())'};
	}, B3F->(IndexKey(1)) )

	oModel:GetModel( 'B6RMASTER' ):SetDescription( "DIOPS - PROV EVENTOS SINISTROS A LIQ" )

	oModel:GetModel( 'B3FDETAIL' ):SetDescription( "Criticas" )
	oModel:GetModel( 'B3FDETAIL' ):SetOnlyView(.T.)
	oModel:GetModel( 'B3FDETAIL' ):SetOptional(.T.)

Return oModel

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef

Definicao da visao MVC para a tabela B6R

@return oView	objeto view criado

@author Roger C
@since 05/09/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function ViewDef()
	Local oModel   := FWLoadModel( 'PLSMVCFUCO' )
	Local oStruB6R := FWFormStruct( 2, 'B6R' )
	Local oStruB3F := FWFormStruct( 2, 'B3F' )
	Local oView    := FWFormView():New()

	oView:SetModel( oModel )
	oView:AddField( 'VIEW_B6R' , oStruB6R , 'B6RMASTER' )


	oView:AddGrid( 'VIEW_B3F' , oStruB3F, 'B3FDETAIL' )
	oStruB3F:RemoveField('B3F_CODOPE')
	oStruB3F:RemoveField('B3F_CDOBRI')
	oStruB3F:RemoveField('B3F_ANO')
	oStruB3F:RemoveField('B3F_CDCOMP')
 	
	oView:CreateHorizontalBox( 'SUPERIOR', 60 )
	oView:CreateHorizontalBox( 'INFERIOR', 40 )
	oView:SetOwnerView( 'VIEW_B6R', 'SUPERIOR' )
	oView:SetOwnerView( 'VIEW_B3F', 'INFERIOR' )
	oView:EnableTitleView( 'VIEW_B6R', 'DIOPS - PROV EVENTOS SINISTROS A LIQ' )
	oView:EnableTitleView( 'VIEW_B3F', 'Criticas' )

Return oView


// U_TSTDIFUCO()
User Function TSTDIFUCO()
Local lRet 	:= .T.
	
	oModel	:= FWLoadModel( 'PLSMVCFUCO' )
	oModel:SetOperation( MODEL_OPERATION_INSERT )
	oModel:Activate()
	oModel:SetValue( 'B6RMASTER', 'B6R_FILIAL'	, xFilial('B6R') )
	oModel:SetValue( 'B6RMASTER', 'B6R_CODOPE'	, "417505" )
	oModel:SetValue( 'B6RMASTER', 'B6R_CODOBR'	, "000" )/*000*/
	oModel:SetValue( 'B6RMASTER', 'B6R_ANOCMP'	, "2018" )
	oModel:SetValue( 'B6RMASTER', 'B6R_CDCOMP'	, "001" )
	oModel:SetValue( 'B6RMASTER', 'B6R_REFERE'	, "01" )
	oModel:SetValue( 'B6RMASTER', 'B6R_STATUS'	, "1" )
	oModel:SetValue( 'B6RMASTER', 'B6R_TIPO'	, "FCP" )
	oModel:SetValue( 'B6RMASTER', 'B6R_CNPJ'	, "02638115000131" )
	oModel:SetValue( 'B6RMASTER', 'B6R_NOME'	, "TESTE DO FUNDO COMUM")
	oModel:SetValue( 'B6RMASTER', 'B6R_SLDCRD'	, 2153.24 )
	oModel:SetValue( 'B6RMASTER', 'B6R_SLDDEB'	, 3654.21 )
	
	If oModel:VldData()
		oModel:CommitData()
		lRet := .T.
	Else
		aErro := oModel:GetErrorMessage()
	EndIf
	
	oModel:DeActivate()
	oModel:Destroy()
	FreeObj(oModel)
	oModel := Nil


DelClassInTf()

Return lRet

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} getRegFUC

Retorna array de regras para validar o quadro Fundo Comum

@author Roger C
@since 06/11/2017
/*/
//--------------------------------------------------------------------------------------------------
function getRegFUC()

	local aRegras := {}                      
	local aRegrasAll := {}
	local aRegrasBl := {}

	// Regras de Validacao Registro a Registro
//	aAdd( aRegrasAll,{"CA01","   ","AllwaysTrue()", "", "", ""} )
	
	// Regras de Validacao de Blocos
	// Compara Somatório dos Itens por Produtos com o total da Conta Contábil respectiva	
	aAdd( aRegrasBl, {"FC01","   ","PLVLDFUC01()", "Tipo de fundo FCP diverge do total das contas contábeis (Credor/Devedor).", "Verifique a somatória dos saldos FCP e o valor contabilizado nas contas."," AND B6R_TIPO = 'FCP' " } )
//	aAdd( aRegrasBl, {"FC02","   ","PLVLDFUC02()", "Somatório do saldo devedor referente a FCP não confere com o total das contas 213819081 e 213829081.", "Verifique a somatória dos saldos devedores a fundos de participação e o valor contabilizado nas contas."," AND B6R_TIPO = 'FCP' " } )
	aAdd( aRegrasBl, {"FC03","   ","PLVLDFUC03()", "Tipo de fundo FCA diverge do total das contas contábeis (Credor/Devedor).", "Verifique a somatória dos saldos FCA e o valor contabilizado nas contas."," AND B6R_TIPO = 'FCA' " } )
//	aAdd( aRegrasBl, {"FC04","   ","PLVLDFUC04()", "Somatório do saldo devedor referente a FCA não confere com o total da conta 214889081.", "Verifique a somatória dos saldos devedores referente a fundos administrados e o valor contabilizado na conta."," AND B6R_TIPO = 'FCA' " } )
	
	// No momento nao foi encontrada uma forma de validar as regras, portanto ficamos aguardando posicionamento da Marcia - 12/12/2017.	
	aRegras := { getTabFUC(), aRegrasAll, aRegrasBl }

Return aRegras

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} getTabFUC

Retorna tabela do quadro PROV EVENTOS SINISTROS A LIQ

@author Roger C
@since 06/11/2017
/*/
//--------------------------------------------------------------------------------------------------
Function getTabFUC()
Return "B6R"
