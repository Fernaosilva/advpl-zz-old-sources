#include 'PROTHEUS.CH'
#include 'FWMVCDEF.CH'
#Include 'totvs.ch'

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSMVCCOAS

Manutencao de COBERTURA ASSISTENCIAL

@author Roger C
@since 09/11/2017
/*/
//--------------------------------------------------------------------------------------------------
Function PLSMVCCOAS()
	Local oBrowse	:= Nil
	oBrowse := FWmBrowse():New()
	oBrowse:SetAlias('B8I')
	oBrowse:SetDescription("DIOPS - COBERTURA ASSISTENCIAL") 
	oBrowse:AddLegend( "B8I_STATUS=='1'", "YELLOW",	"Validacao Pendente" )
	oBrowse:AddLegend( "B8I_STATUS=='2'", "GREEN",	"Valido" )
	oBrowse:AddLegend( "B8I_STATUS=='3'", "RED",	"Invalido" )
	oBrowse:SetFilterDefault( "B8I_FILIAL=B3D->B3D_FILIAL .And. B8I_CODOPE=B3D->B3D_CODOPE .And. B8I_CODOBR=B3D->B3D_CDOBRI .And. B8I_ANOCMP=B3D->B3D_ANO .And. B8I_CDCOMP=B3D->B3D_CODIGO" )
	oBrowse:SetMenuDef( 'PLSMVCCOAS' )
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
	aAdd( aRotina, { "Visualizar"			, 'VIEWDEF.PLSMVCCOAS'	, 0 , 2 , 0 , NIL } ) //Visualizar
	aAdd( aRotina, { "Incluir"				, 'VIEWDEF.PLSMVCCOAS'	, 0 , 3 , 0 , NIL } ) //Incluir
	aAdd( aRotina, { "Excluir"				, 'VIEWDEF.PLSMVCCOAS'	, 0 , 5 , 0 , NIL } ) //Excluir
	aAdd( aRotina, { "Imprimir Quadro"		, 'PLSRDCOAS(.F.)'		, 0 , 7 , 0 , NIL } ) //Imprimir
		
Return aRotina

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef

Definicao do modelo MVC para a tabela B8I

@return oModel	objeto model criado

@author Roger C
@since 05/09/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function ModelDef()
	Local oStruB8I 	:= FWFormStruct( 1, 'B8I', , )
	Local oStruB3F 	:= FWFormStruct( 1, 'B3F', , )
	Local oModel		:= Nil
	Local bPosValida	:= { |oModel| preValidaDIOPS(oModel, 'B8IMASTER', 'B8I_CODOPE', 'B8I_CODOBR', 'B8I_CDCOMP', 'B8I_ANOCMP', 'B8I_REFERE', 'B8I_STATUS') }		
	
	oModel	:= MPFormModel():New( "DIOPS - COBERTURA ASSISTENCIAL", /*bPreValidacao*/, bPosValida/*bPosValidacao*/, /*bCommit*/, /*bCancel*/ )

	oModel:AddFields( 'B8IMASTER', , oStruB8I )
	oModel:AddGrid( 'B3FDETAIL', 'B8IMASTER', oStruB3F )

	oModel:SetRelation( 'B3FDETAIL', {;
			{'B3F_FILIAL','xFilial("B3F")'},;
			{'B3F_ORICRI','"B8I"'},;
			{'B3F_CHVORI','B8I->(Recno())'};
	}, B3F->(IndexKey(1)) )
	
	oModel:GetModel( 'B8IMASTER' ):SetDescription( "DIOPS - COBERTURA ASSISTENCIAL" )
	oModel:GetModel( 'B3FDETAIL' ):SetDescription( "Criticas" )
	oModel:GetModel( 'B3FDETAIL' ):SetOnlyView(.T.)
	oModel:GetModel( 'B3FDETAIL' ):SetOptional(.T.)

Return oModel
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef

Definicao da visao MVC para a tabela B8I

@return oView	objeto view criado

@author Roger C
@since 05/09/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function ViewDef()
	Local oModel   := FWLoadModel( 'PLSMVCCOAS' )
	Local oStruB8I := FWFormStruct( 2, 'B8I' )
	Local oStruB3F := FWFormStruct( 2, 'B3F' )
	Local oView    := FWFormView():New()

	oView:SetModel( oModel )
	oView:AddField( 'VIEW_B8I' , oStruB8I , 'B8IMASTER' )

	oView:AddGrid( 'VIEW_B3F' , oStruB3F, 'B3FDETAIL' )
	oStruB3F:RemoveField('B3F_CODOPE')
	oStruB3F:RemoveField('B3F_CDOBRI')
	oStruB3F:RemoveField('B3F_ANO')
	oStruB3F:RemoveField('B3F_CDCOMP')

	oView:CreateHorizontalBox( 'SUPERIOR', 60 )
	oView:CreateHorizontalBox( 'INFERIOR', 40 )
	oView:SetOwnerView( 'VIEW_B8I', 'SUPERIOR' )
	oView:SetOwnerView( 'VIEW_B3F', 'INFERIOR' )
	oView:EnableTitleView( 'VIEW_B8I', 'DIOPS - COBERTURA ASSISTENCIAL' )
	oView:EnableTitleView( 'VIEW_B3F', 'Criticas' )

Return oView

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} getRegCoA

Retorna array de regras para validar o quadro Cobertura Assistencial

@author timoteo.bega
@since 06/11/2017
/*/
//--------------------------------------------------------------------------------------------------
function getRegCoA()

	local aRegras := {}                      
	local aRegrasAll := {}
	local aRegrasBl := {}

	// Compara Somatório dos Itens por Produtos com o total da Conta Contábil respectiva	IFAL=Cart Ind/Fam a.Lei;IFPL=Cart Ind/Fam p.Lei;PLAL=Col Ades. a.Lei;PLAP=Col Ades. p.Lei;PCEA=Col Empr a.Lei;PCEL=Col Empr p.Le
	aAdd( aRegrasBl, {"CA01","   ","PLVLDCOA01()", "Somatório dos itens referente a Planos IFAL não confere com o total da conta 41111101.", "Verifique a somatória dos itens referente a Planos IFAL e o valor contabilizado na conta 41111101."," AND B8I_PLANO = 'IFAL' " } )
	aAdd( aRegrasBl, {"CA02","   ","PLVLDCOA02()", "Somatório dos itens referente a Planos IFPL não confere com o total da conta 41111102.", "Verifique a somatória dos itens referente a Planos IFPL e o valor contabilizado na conta 41111102."," AND B8I_PLANO = 'IFPL' " } )
	aAdd( aRegrasBl, {"CA03","   ","PLVLDCOA03()", "Somatório dos itens referente a Planos PLAL não confere com o total da conta 41111103.", "Verifique a somatória dos itens referente a Planos PLAL e o valor contabilizado na conta 41111103."," AND B8I_PLANO = 'PLAL' " } )
	aAdd( aRegrasBl, {"CA04","   ","PLVLDCOA04()", "Somatório dos itens referente a Planos PLAP não confere com o total da conta 41111104.", "Verifique a somatória dos itens referente a Planos PLAP e o valor contabilizado na conta 41111104."," AND B8I_PLANO = 'PLAP' " } )
	aAdd( aRegrasBl, {"CA05","   ","PLVLDCOA05()", "Somatório dos itens referente a Planos PCEA não confere com o total da conta 41111105.", "Verifique a somatória dos itens referente a Planos PCEA e o valor contabilizado na conta 41111105."," AND B8I_PLANO = 'PCEA' " } )
	aAdd( aRegrasBl, {"CA06","   ","PLVLDCOA06()", "Somatório dos itens referente a Planos PCEL não confere com o total da conta 41111106.", "Verifique a somatória dos itens referente a Planos PCEL e o valor contabilizado na conta 41111106."," AND B8I_PLANO = 'PCEL' " } )
	
	aRegras := { getTabCoA(), aRegrasAll, aRegrasBl }

Return aRegras

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} getTabCoA

Retorna tabela do quadro Cobertura Assistencial

@author Roger C
@since 06/11/2017
/*/
//--------------------------------------------------------------------------------------------------
function getTabCoA()
return "B8I"

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} B8IConta

Funcao criada para apresentar o numero da conta contabil 

@author timoteo.bega
@since 28/12/2017
/*/
//--------------------------------------------------------------------------------------------------
Function B8IConta()
	Local cConta := ""
	Local aConta := {}
	Local nConta := 0
	
	aAdd(aConta,{"IFAL","41111101"})
	aAdd(aConta,{"IFPL","41111102"})
	aAdd(aConta,{"PLAL","41111103"})
	aAdd(aConta,{"PLAP","41111104"})
	aAdd(aConta,{"PCEA","41111105"})
	aAdd(aConta,{"PCEL","41111106"})
	
	If !IsInCallStack('PLSMIGCOA') .and. INCLUI
		cConta := M->B8I_PLANO
	Else
		cConta := B8I->B8I_PLANO
	EndIf
	
	nConta := aScan(aConta,{ |x| x[1] == cConta })
	
	If nConta > 0
		cConta := aConta[nConta,2]
	EndIf

Return cConta
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} B8IDesCon

Retorna a descrição da conta

@author timoteo.bega
@since 04/01/2018
/*/
//--------------------------------------------------------------------------------------------------
Function B8IDesCon(cConta)
	Local cDesCon	:= ""
	Default cConta	:= ""

	If Empty(cConta)
		cConta := B8IConta()
	EndIf
	
	If !Empty(cConta)
		cDesCon := POSICIONE('B8B',3,XFILIAL('B8B')+cConta,'B8B_DESCRI')
	EndIf

Return cDesCon
