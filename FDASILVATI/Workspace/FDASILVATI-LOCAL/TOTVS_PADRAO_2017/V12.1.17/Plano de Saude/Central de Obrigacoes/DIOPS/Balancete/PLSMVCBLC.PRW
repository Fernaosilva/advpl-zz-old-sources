#DEFINE DATA_TRIM  	1
#DEFINE REGANS    	2
#DEFINE COD_CONTA  	3
#DEFINE DES_CONTA  	4
#DEFINE SALDO_ANT  	5
#DEFINE DEBITO   		6
#DEFINE CREDITO    	7
#DEFINE SALDO_FIN  	8

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSMVCBLC

Manutencao de balancete

@author everton.mateus
@since 29/03/2017
/*/
//--------------------------------------------------------------------------------------------------
Function PLSMVCBLC()
	Local oBrowse	:= Nil

	oBrowse := FWmBrowse():New()
	oBrowse:SetAlias('B8A')
	oBrowse:SetDescription("DIOPS - Balancete")
	oBrowse:AddLegend( "B8A_STATUS=='1'", "YELLOW",	"Validacao Pendente" )
	oBrowse:AddLegend( "B8A_STATUS=='2'", "GREEN",	"Valido" )
	oBrowse:AddLegend( "B8A_STATUS=='3'", "RED",		"Invalido" )
	oBrowse:SetFilterDefault( "B8A_FILIAL=B3D->B3D_FILIAL .And. B8A_CODOPE=B3D->B3D_CODOPE .And. B8A_CODOBR=B3D->B3D_CDOBRI .And. B8A_ANOCMP=B3D->B3D_ANO .And. B8A_CDCOMP=B3D->B3D_CODIGO" )
	oBrowse:SetMenuDef( 'PLSMVCBLC' )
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
	Private aRotina	:= {}

	aAdd( aRotina, { "Pesquisar"			, 'PesqBrw'				, 0 , 1 , 0 , .T. } ) //1-Pesquisar
	aAdd( aRotina, { "Visualizar"			, 'VIEWDEF.PLSMVCBLC'	, 0 , 2 , 0 , NIL } ) //2-Visualizar
	aAdd( aRotina, { "Incluir"				, 'VIEWDEF.PLSMVCBLC'	, 0 , 3 , 0 , NIL } ) //3-Incluir
	aAdd( aRotina, { "Excluir"				, 'VIEWDEF.PLSMVCBLC'	, 0 , 5 , 0 , NIL } ) //5-Excluir
	aAdd( aRotina, { "Imprimir Quadro"		, 'PLSRDBALT(.F.)'		, 0 , 7 , 0 , NIL } ) //Imprimir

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
	Local oModel		:= Nil
	Local bPosValida	:= { |oModel| preValidaDIOPS(oModel, 'B8AMASTER', 'B8A_CODOPE', 'B8A_CODOBR', 'B8A_CDCOMP', 'B8A_ANOCMP', 'B8A_REFERE', 'B8A_STATUS') }

	
	oModel := MPFormModel():New( "DIOPS - Balancete", /*bPreValidacao*/, bPosValida/*bPosValidacao*/, /*bCommit*/, /*bCancel*/ )

	oModel:AddFields( 'B8AMASTER', NIL , oStruB8A )
	oModel:AddGrid( 'B3FDETAIL', 'B8AMASTER', oStruB3F )
	oModel:SetRelation( 'B3FDETAIL', {;
			{'B3F_FILIAL','xFilial("B3F")'},;
			{'B3F_ORICRI','"B8A"'},;
			{'B3F_CHVORI','B8A->(Recno())'};
	}, B3F->(IndexKey(1)) )
	
	oModel:GetModel( 'B8AMASTER' ):SetDescription( "DIOPS - Balancete" )
	oModel:GetModel( 'B3FDETAIL' ):SetDescription( "Críticas" )
	oModel:GetModel( 'B3FDETAIL' ):SetOnlyView(.T.)
	oModel:GetModel( 'B3FDETAIL' ):SetOptional(.T.)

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
	Local oModel   := FWLoadModel( 'PLSMVCBLC' )
	Local oStruB8A := FWFormStruct( 2, 'B8A' )
	Local oStruB3F := FWFormStruct( 2, 'B3F' )
	Local oView    := FWFormView():New()

	oView:SetModel( oModel )
	oView:AddField( 'VIEW_B8A' , oStruB8A , 'B8AMASTER' )
	oView:AddGrid( 'VIEW_B3F' , oStruB3F, 'B3FDETAIL' )
	oStruB3F:RemoveField('B3F_CODOPE')
	oStruB3F:RemoveField('B3F_CDOBRI')
	oStruB3F:RemoveField('B3F_ANO')
	oStruB3F:RemoveField('B3F_CDCOMP')
	oView:CreateHorizontalBox( 'SUPERIOR', 60 )
	oView:CreateHorizontalBox( 'INFERIOR', 40 )
	oView:SetOwnerView( 'VIEW_B8A', 'SUPERIOR' )
	oView:SetOwnerView( 'VIEW_B3F', 'INFERIOR' )
	oView:EnableTitleView( 'VIEW_B8A', 'DIOPS - Balancete' )
	oView:EnableTitleView( 'VIEW_B3F', 'Criticas' )

Return oView

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} getRegrasBal

Retorna array de regras para validar o balancete

@author timoteo.bega
@since 06/11/2017
/*/
//--------------------------------------------------------------------------------------------------
function getRegBal()

	local aRegrasAll := {}
	local aRegrasBl := {}
	local aRegras := {}                      
	
	aAdd( aRegrasAll, {"D001","    ","DIOVLDD001", "Valor da conta contábil é diferente da somatória das suas sub contas", "Verifique o valor das sub contas e ajuste a diferença", ""} )
	aAdd( aRegrasAll, {"D002","    ","DIOVLDD002", "Conta contábil de natureza credora ou devedora, o saldo final deverá ser menor ou igual a zero", "Verificar se a conta é de natureza credora (ativo e despesas) ou se a natureza é de origem devedora (passivo e receitas), para essas contas o sinal negativo (-) deve preceder o valor do saldo final", ""} )
	aAdd( aRegrasAll, {"D003","    ","DIOVLDD003", "Conta contábil não prevista no Plano de Contas da ANS", "Verifique este item e envie novamente com a Conta Contábil correta", ""} )
	aAdd( aRegrasBl, {"D004","    ","DIOVLDD004()", "Balancete não possui um dos grupos contábeis: Ativo, Passivo, Receitas e Despesas", "Verificar no balancete o grupo de contas que está faltando e efetuar a importação novamente", " AND B8A_CONTA IN ('1','2','3','4') " } )
	aAdd( aRegrasAll, {"D005","    ","DIOVLDD005()", "Valor da conta 1-Ativo diferente da somatória das subcontas 12 e 13", "Verifique as subcontas 12 e 13 e também 19 para que esta não seja somado na conta 1-Ativo", " AND B8A_CONTA='1' " } )
	aAdd( aRegrasAll, {"D006","    ","DIOVLDD006()", "Valor da conta 2-Passivo diferente da somatória das subcontas 21, 23 e 25", "Verifique as subcontas 21,23 e 25 e também 29 para que está não seja somado na conta 1-Passivo", " AND B8A_CONTA='2' " } )
	aAdd( aRegrasAll, {"D007","    ","DIOVLDD007", "Valores da conta Ativo/Despesa inconsistente com o Saldo Final", "Verificar (Sld. Anterior + Débitos - Créditos) diferente do Saldo Final", "" } )
	aAdd( aRegrasAll, {"D008","    ","DIOVLDD008", "Valores da conta Passivo/Receita inconsistente com o Saldo Final", "Verificar (Sld. Anterior - Débitos + Créditos) diferente do Saldo Final", "" } )
	
	aRegras := { getTabBal(), aRegrasAll, aRegrasBl }

Return aRegras

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} getTabBal

Retorna tabela do quadro

@author timoteo.bega
@since 06/11/2017
/*/
//--------------------------------------------------------------------------------------------------
function getTabBal()
return "B8A"