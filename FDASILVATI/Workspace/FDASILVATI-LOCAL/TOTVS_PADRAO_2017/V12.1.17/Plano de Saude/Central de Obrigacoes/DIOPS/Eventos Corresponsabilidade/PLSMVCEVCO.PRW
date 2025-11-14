#include 'PROTHEUS.CH'
#include 'FWMVCDEF.CH'
#Include 'totvs.ch'

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSMVCEVCO

Manutencao de Eventos Corresponsabilidade

@author Roger C
@since 09/11/2017
/*/
//--------------------------------------------------------------------------------------------------
Function PLSMVCEVCO()
	Local oBrowse	:= Nil
	oBrowse := FWmBrowse():New()
	oBrowse:SetAlias('B5R')
	oBrowse:SetDescription("DIOPS - Eventos Corresponsabilidade") 
	oBrowse:AddLegend( "B5R_STATUS=='1'", "YELLOW",	"Validacao Pendente" )
	oBrowse:AddLegend( "B5R_STATUS=='2'", "GREEN",	"Valido" )
	oBrowse:AddLegend( "B5R_STATUS=='3'", "RED",	"Invalido" )
	oBrowse:SetFilterDefault( "B5R_FILIAL=B3D->B3D_FILIAL .And. B5R_CODOPE=B3D->B3D_CODOPE .And. B5R_CODOBR=B3D->B3D_CDOBRI .And. B5R_ANOCMP=B3D->B3D_ANO .And. B5R_CDCOMP=B3D->B3D_CODIGO" )
	oBrowse:SetMenuDef( 'PLSMVCEVCO' )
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
	aAdd( aRotina, { "Visualizar"			, 'VIEWDEF.PLSMVCEVCO'	, 0 , 2 , 0 , NIL } ) //Visualizar
	aAdd( aRotina, { "Incluir"				, 'VIEWDEF.PLSMVCEVCO'	, 0 , 3 , 0 , NIL } ) //Incluir
	aAdd( aRotina, { "Alterar"				, 'VIEWDEF.PLSMVCEVCO'	, 0 , 4 , 0 , NIL } ) //Alterar
	aAdd( aRotina, { "Excluir"				, 'VIEWDEF.PLSMVCEVCO'	, 0 , 5 , 0 , NIL } ) //Excluir
	aAdd( aRotina, { "Imprimir Quadro"		, 'PLSRDEVCO(.F.)'		, 0 , 7 , 0 , NIL } ) //Imprimir
		
Return aRotina

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef

Definicao do modelo MVC para a tabela B5R

@return oModel	objeto model criado

@author Roger C
@since 05/09/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function ModelDef()
	Local oStruB5R 	:= FWFormStruct( 1, 'B5R', , )
	Local oStruB3F 	:= FWFormStruct( 1, 'B3F', , )
	Local oModel		:= Nil
	Local bPosValida	:= { |oModel| preValidaDIOPS(oModel, 'B5RMASTER', 'B5R_CODOPE', 'B5R_CODOBR', 'B5R_CDCOMP', 'B5R_ANOCMP', 'B5R_REFERE', 'B5R_STATUS') }		
	
	oModel	:= MPFormModel():New( "DIOPS - Eventos Corresponsabilidade", /*bPreValidacao*/, bPosValida/*bPosValidacao*/, /*bCommit*/, /*bCancel*/ )

	oModel:AddFields( 'B5RMASTER', , oStruB5R )

	oModel:AddGrid( 'B3FDETAIL', 'B5RMASTER', oStruB3F )

	oModel:SetRelation( 'B3FDETAIL', {;
			{'B3F_FILIAL','xFilial("B3F")'},;
			{'B3F_ORICRI','"B5R"'},;
			{'B3F_CHVORI','B5R->(Recno())'};
	}, B3F->(IndexKey(1)) )
	
	oModel:GetModel( 'B5RMASTER' ):SetDescription( "DIOPS - Eventos Corresponsabilidade" )

	oModel:GetModel( 'B3FDETAIL' ):SetDescription( "Criticas" )
	oModel:GetModel( 'B3FDETAIL' ):SetOnlyView(.T.)
	oModel:GetModel( 'B3FDETAIL' ):SetOptional(.T.)

Return oModel
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef

Definicao da visao MVC para a tabela B5R

@return oView	objeto view criado

@author Roger C
@since 05/09/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function ViewDef()
	Local oModel   := FWLoadModel( 'PLSMVCEVCO' )
	Local oStruB5R := FWFormStruct( 2, 'B5R' )
	Local oStruB3F := FWFormStruct( 2, 'B3F' )
	Local oView    := FWFormView():New()

	oView:SetModel( oModel )
	oView:AddField( 'VIEW_B5R' , oStruB5R , 'B5RMASTER' )

	oView:AddGrid( 'VIEW_B3F' , oStruB3F, 'B3FDETAIL' )
	oStruB3F:RemoveField('B3F_CODOPE')
	oStruB3F:RemoveField('B3F_CDOBRI')
	oStruB3F:RemoveField('B3F_ANO')
	oStruB3F:RemoveField('B3F_CDCOMP')

	oView:CreateHorizontalBox( 'SUPERIOR', 60 )
	oView:CreateHorizontalBox( 'INFERIOR', 40 )
	oView:SetOwnerView( 'VIEW_B5R', 'SUPERIOR' )
	oView:SetOwnerView( 'VIEW_B3F', 'INFERIOR' )
	oView:EnableTitleView( 'VIEW_B5R', 'DIOPS - Eventos Corresponsabilidade' )
	oView:EnableTitleView( 'VIEW_B3F', 'Criticas' )

Return oView


// U_TSTDIEVCO()
User Function TSTDIEVCO()
Local lRet 	:= .T.
	
	oModel	:= FWLoadModel( 'PLSMVCEVCO' )
	oModel:SetOperation( MODEL_OPERATION_INSERT )
	oModel:Activate()
	oModel:SetValue( 'B5RMASTER', 'B5R_FILIAL'	, xFilial('B5R') )
	oModel:SetValue( 'B5RMASTER', 'B5R_CODOPE'	, "417505" )
	oModel:SetValue( 'B5RMASTER', 'B5R_CODOBR'	, "000" )/*000*/
	oModel:SetValue( 'B5RMASTER', 'B5R_ANOCMP'	, "2018" )
	oModel:SetValue( 'B5RMASTER', 'B5R_CDCOMP'	, "001" )
	oModel:SetValue( 'B5RMASTER', 'B5R_REFERE'	, "01" )
	oModel:SetValue( 'B5RMASTER', 'B5R_EVEOPE'	, 1001 )
	oModel:SetValue( 'B5RMASTER', 'B5R_OUTOPE'	, 1002 )
	oModel:SetValue( 'B5RMASTER', 'B5R_EVECOA'	, 1003 )
	oModel:SetValue( 'B5RMASTER', 'B5R_OUTCOA'	, 1004 )
	oModel:SetValue( 'B5RMASTER', 'B5R_STATUS'	, "1" )
	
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
/*/{Protheus.doc} getRegEVC

Retorna array de regras para validar o quadro Eventos Corresponsabilidade

@author Roger C
@since 06/11/2017
/*/
//--------------------------------------------------------------------------------------------------
function getRegEVC()

	local aRegras := {}                      
	local aRegrasAll := {}
	local aRegrasBl := {}

	// Regras de Validacao Registro a Registro
	aAdd( aRegrasAll,{"EC01","   ","AllwaysTrue()", "", "", ""} )
	
	aRegras := { getTabEVC(), aRegrasAll, aRegrasBl }

Return aRegras

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} getTabEVC

Retorna tabela do quadro Eventos Corresponsabilidade

@author Roger C
@since 06/11/2017
/*/
//--------------------------------------------------------------------------------------------------
function getTabEVC()
return "B5R"

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} B5RConta

Funcao criada para apresentar o numero da conta contabil 

@author Roger C
@since 28/12/2017
/*/
//--------------------------------------------------------------------------------------------------
Function B5RConta()
	Local cConta := ""
	Local aConta := {}
	Local nConta := 0
	
	aAdd(aConta,{"IFAL","41111101"})
	aAdd(aConta,{"IFPL","41111102"})
	aAdd(aConta,{"PLAL","41111103"})
	aAdd(aConta,{"PLAP","41111104"})
	aAdd(aConta,{"PCEA","41111105"})
	aAdd(aConta,{"PCEL","41111106"})
	
	If Inclui
		cConta := M->B5R_PLANO
	Else
		cConta := B5R->B5R_PLANO
	EndIf
	
	nConta := aScan(aConta,{ |x| x[1] == cConta })
	
	If nConta > 0
		cConta := aConta[nConta,2]
	EndIf

Return cConta
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} B5RDesCon

Retorna a descrição da conta

@author Roger C
@since 04/01/2018
/*/
//--------------------------------------------------------------------------------------------------
Function B5RDesCon()
	Local cDesCon	:= ""
	Local cConta	:= ""

	cConta := B5RConta()
	If !Empty(cConta)
		cDesCon := POSICIONE('B8B',3,XFILIAL('B8B')+cConta,'B8B_DESCRI')
	EndIf

Return cDesCon