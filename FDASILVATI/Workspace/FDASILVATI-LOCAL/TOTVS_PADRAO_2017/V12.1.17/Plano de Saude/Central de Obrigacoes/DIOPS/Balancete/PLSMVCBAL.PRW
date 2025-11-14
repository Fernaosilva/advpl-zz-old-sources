#DEFINE DATA_TRIM  	1
#DEFINE REGANS    	2
#DEFINE COD_CONTA  	3
#DEFINE DES_CONTA  	4
#DEFINE SALDO_ANT  	5
#DEFINE DEBITO   		6
#DEFINE CREDITO    	7
#DEFINE SALDO_FIN  	8

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSMVCBAL

Manutencao de balancete

@author everton.mateus
@since 29/03/2017
/*/
//--------------------------------------------------------------------------------------------------
Function PLSMVCBAL()
	Local oBrowse	:= Nil

	oBrowse := FWmBrowse():New()
	oBrowse:SetAlias('B8A')
	oBrowse:SetDescription("DIOPS - Balancete")
	oBrowse:AddLegend( "B8A_STATUS=='1'", "YELLOW",	"Validacao Pendente" )
	oBrowse:AddLegend( "B8A_STATUS=='2'", "GREEN",	"Valido" )
	oBrowse:AddLegend( "B8A_STATUS=='3'", "RED",		"Invalido" )
	oBrowse:SetMenuDef( 'PLSMVCBAL' )
	oBrowse:Activate()

Return( NIL )
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} MenuDef

Defininao das opcoes do menu

@author everton.mateus
@since 29/03/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function MenuDef()

	Local cAlerta := "AVISO('A validação será executada via JOB','Dentro de instantes o Status da conta será atualizado')"
	Local cValida		:= "MsgRun('Validando','TOTVS',{|| PLJVALDIOP( '417505' )})"
	Local cRotVldBlc := 'PLSVALBLC(B8A->B8A_CODOPE,B8A->(RECNO()))'
	Private aRotina	:= {}

	aAdd( aRotina, { "Pesquisar"			, 'PesqBrw'							, 0 , 1 , 0 , .T. } ) //1-Pesquisar
	aAdd( aRotina, { "Visualizar"			, 'VIEWDEF.PLSMVCBAL'			, 0 , 2 , 0 , NIL } ) //2-Visualizar
	aAdd( aRotina, { "Incluir"				, 'VIEWDEF.PLSMVCBAL'			, 0 , 3 , 0 , NIL } ) //3-Incluir
	//aAdd( aRotina, { "Alterar"				, 'VIEWDEF.PLSMVCBAL'			, 0 , 4 , 0 , NIL } ) //4-Alterar
	aAdd( aRotina, { "Excluir"				, 'VIEWDEF.PLSMVCBAL'			, 0 , 5 , 0 , NIL } ) //5-Excluir
	aAdd( aRotina, { "Valid. Selec."		, cAlerta + "," + cRotVldBlc	, 0 , 6 , 0 , NIL } ) //Validações
	aAdd( aRotina, { "JOB Validacao"		, cValida							, 0 , 7 , 0 , NIL } ) //Validações

Return aRotina

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef

Definicao do modelo MVC para a tabela B8A

@return oModel	objeto model criado

@author everton.mateus
@since 29/03/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function ModelDef()
	Local oStruB8A 	:= FWFormStruct( 1, 'B8A', , )
	Local oStruB3F 	:= FWFormStruct( 1, 'B3F', , )
	Local cNmEstru		:= 'B8AMASTER'
	Local bPosValida	:= { |oModel| preValidaDIOPS(oModel, 'B8AMASTER', 'B8A_CODOPE', 'B8A_CODOBR', 'B8A_CDCOMP', 'B8A_ANOCMP', 'B8A_REFERE', 'B8A_STATUS') }
	Local oModel
	
	oModel := MPFormModel():New( "DIOPS - Balancete", /*bPreValidacao*/, bPosValida/*bPosValidacao*/, /*bCommit*/, /*bCancel*/ )
	oModel:AddFields( 'B8AMASTER', NIL , oStruB8A )
	oModel:GetModel( 'B8AMASTER' ):SetDescription( "DIOPS - Balancete" )

Return oModel
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef

Definicao da visao MVC para a tabela B8A

@return oView	objeto view criado

@author everton.mateus
@since 29/03/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function ViewDef()
	Local oModel   := FWLoadModel( 'PLSMVCBAL' )
	Local oStruB8A := FWFormStruct( 2, 'B8A' )
	Local oStruB3F := FWFormStruct( 2, 'B3F' )
	Local oView    := FWFormView():New()

	oView:SetModel( oModel )
	oView:AddField( 'VIEW_B8A' , oStruB8A , 'B8AMASTER' )
	oView:CreateHorizontalBox( 'SUPERIOR', 60 )
	oView:SetOwnerView( 'VIEW_B8A', 'SUPERIOR' )

Return oView

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} getRegrasBal

Retorna array de regras para validar o balancete

@author timoteo.bega
@since 06/11/2017
/*/
//--------------------------------------------------------------------------------------------------
function getRegBLC()

	local aRegrasAll := {}
	local aRegrasBl := {}
	local aRegras := {}                      
	
	aAdd( aRegrasAll, {"D002","    ","DIOVLDD002", "Valor da conta é diferente do valor da soma de seus subitens", "Verifique o valor dos itens e ajuste a diferença"} )
	aAdd( aRegrasAll, {"D003","    ","DIOVLDD003", "Para esta conta o do saldo final deve ser menor ou igual a zero", "Forceça um valor menor ou igual a zero "} )
	aAdd( aRegrasAll, {"D004","    ","DIOVLDD004", "Conta não existe no Plano de Contas da ANS", "Exclua este item e envio novamente com o código correto."} )
	
	aRegras := { "B8A", aRegrasAll, aRegrasBl }

Return aRegras

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} getTabBal

Retorna tabela do quadro

@author timoteo.bega
@since 06/11/2017
/*/
//--------------------------------------------------------------------------------------------------
function getTabBLC()
return "B8A"