#include 'PROTHEUS.CH'
#include 'FWMVCDEF.CH'
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PLSMVCIDSP

Manutencao de Idade de Saldos Ativos - A Receber

@author timoteo.bega
@since 05/09/2017
/*/
//--------------------------------------------------------------------------------------------------
Function PLSMVCIDSP()
	Local oBrowse	:= Nil

	oBrowse := FWmBrowse():New()
	oBrowse:SetAlias('B8G')
	oBrowse:SetDescription("DIOPS - Idade de Saldos - A Receber")
	oBrowse:AddLegend( "B8G_STATUS=='1'", "YELLOW",	"Validacao Pendente" )
	oBrowse:AddLegend( "B8G_STATUS=='2'", "GREEN",	"Valido" )
	oBrowse:AddLegend( "B8G_STATUS=='3'", "RED",		"Invalido" )
	oBrowse:SetFilterDefault( "B8G_FILIAL=B3D->B3D_FILIAL .And. B8G_CODOPE=B3D->B3D_CODOPE .And. B8G_CODOBR=B3D->B3D_CDOBRI .And. B8G_ANOCMP=B3D->B3D_ANO .And. B8G_CDCOMP=B3D->B3D_CODIGO" )
	oBrowse:SetMenuDef( 'PLSMVCIDSP' )
	oBrowse:Activate()

Return( NIL )
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} MenuDef

Defininao das opcoes do menu

@author timoteo.bega
@since 05/09/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function MenuDef()
	Private aRotina	:= {}

	aAdd( aRotina, { "Pesquisar"			, 'PesqBrw'				, 0 , 1 , 0 , .T. } ) //Pesquisar
	aAdd( aRotina, { "Visualizar"			, 'VIEWDEF.PLSMVCIDSP'	, 0 , 2 , 0 , NIL } ) //Visualizar
	aAdd( aRotina, { "Incluir"				, 'VIEWDEF.PLSMVCIDSP'	, 0 , 3 , 0 , NIL } ) //Incluir
	aAdd( aRotina, { "Alterar"				, 'VIEWDEF.PLSMVCIDSP'	, 0 , 4 , 0 , NIL } ) //Alterar
	aAdd( aRotina, { "Excluir"				, 'VIEWDEF.PLSMVCIDSP'	, 0 , 5 , 0 , NIL } ) //Excluir
	aAdd( aRotina, { "Imprimir Quadro"		, 'PLSRDISP(.F.)'		, 0 , 7 , 0 , NIL } ) //Imprimir

Return aRotina

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef

Definicao do modelo MVC para a tabela B8G

@return oModel	objeto model criado

@author timoteo.bega
@since 05/09/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function ModelDef()
	Local oStruB8G 	:= FWFormStruct( 1, 'B8G', , )
	Local oStruB3F 	:= FWFormStruct( 1, 'B3F', , )
	Local oModel		:= Nil
	Local bPosValida	:= { |oModel| preValidaDIOPS(oModel, 'B8GMASTER', 'B8G_CODOPE', 'B8G_CODOBR', 'B8G_CDCOMP', 'B8G_ANOCMP', 'B8G_REFERE', 'B8G_STATUS') ,;
		LibQuaVal('5', B3D->B3D_CODOPE, B3D->B3D_ANO, B3DRefere() , oModel)  }	
	
	oModel	:= MPFormModel():New( "DIOPS - Idade dos Saldos - A Receber", /*bPreValidacao*/, bPosValida/*bPosValidacao*/, /*bCommit*/, /*bCancel*/ )

	oModel:AddFields( 'B8GMASTER', , oStruB8G )
	oModel:AddGrid( 'B3FDETAIL', 'B8GMASTER', oStruB3F )
	oModel:SetRelation( 'B3FDETAIL', {;
			{'B3F_FILIAL','xFilial("B3F")'},;
			{'B3F_ORICRI','"B8G"'},;
			{'B3F_CHVORI','B8G->(Recno())'};
	}, B3F->(IndexKey(1)) )
	
	oModel:GetModel( 'B8GMASTER' ):SetDescription( "DIOPS - Idade dos Saldos - A Receber" )
	oModel:GetModel( 'B3FDETAIL' ):SetDescription( "Criticas" )
	oModel:GetModel( 'B3FDETAIL' ):SetOnlyView(.T.)
	oModel:GetModel( 'B3FDETAIL' ):SetOptional(.T.)

Return oModel
//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef

Definicao da visao MVC para a tabela B8G

@return oView	objeto view criado

@author timoteo.bega
@since 05/09/2017
/*/
//--------------------------------------------------------------------------------------------------
Static Function ViewDef()
	Local oModel   := FWLoadModel( 'PLSMVCIDSP' )
	Local oStruB8G := FWFormStruct( 2, 'B8G' )
	Local oStruB3F := FWFormStruct( 2, 'B3F' )
	Local oView    := FWFormView():New()

	oView:SetModel( oModel )
	oView:AddField( 'VIEW_B8G' , oStruB8G , 'B8GMASTER' )
	oView:AddGrid( 'VIEW_B3F' , oStruB3F, 'B3FDETAIL' )
	oStruB3F:RemoveField('B3F_CODOPE')
	oStruB3F:RemoveField('B3F_CDOBRI')
	oStruB3F:RemoveField('B3F_ANO')
	oStruB3F:RemoveField('B3F_CDCOMP')

	// Normativa RN 430 insere campos a partir da competencia 2018
	If B3D->B3D_ANO < '2018'
		oStruB8G:RemoveField('B8G_CROPPO')
 	EndIf
 	
	oView:CreateHorizontalBox( 'SUPERIOR', 60 )
	oView:CreateHorizontalBox( 'INFERIOR', 40 )
	oView:SetOwnerView( 'VIEW_B8G', 'SUPERIOR' )
	oView:SetOwnerView( 'VIEW_B3F', 'INFERIOR' )
	oView:EnableTitleView( 'VIEW_B8G', 'DIOPS - Idade dos Saldos - A Receber' )
	oView:EnableTitleView( 'VIEW_B3F', 'Criticas' )

Return oView

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} getTabIDSP

Retorna tabela do quadro Idade dos Saldos A Receber

@author timoteo.bega
@since 22/11/2017
/*/
//--------------------------------------------------------------------------------------------------
Function GetTabIDSP()
Return "B8G"

//--------------------------------------------------------------------------------------------------
/*/{Protheus.doc} GetRegrasAGI

Retorna array de regras para validar o quadro Idade dos Saldos A Receber

@author timoteo.bega
@since 22/11/2017
/*/
//--------------------------------------------------------------------------------------------------
Function GetRegIDSP()

	local aRegrasAll := {}
	local aRegrasBl := {}
	local aRegras := {}
	local cVencto := " AND B8G_VENCTO <> '400' "

	aAdd( aRegrasBl, {"IP01","    ","IdaSalPasA(.F.)", "(A) - Planos Ind./Fam. Mensalidades PF Preço Pré-Estabelecido.", "Verifique o(s) valor(es) da(s) conta(s) '123111011','123121011' no balancete.", cVencto } )
	aAdd( aRegrasBl, {"IP02","    ","IdaSalPasB(.F.)", "(B) - Planos Ind./Fam. Mensalidades PF Preco Pos-Estabelecido",	"Verifique o(s) valor(es) da(s) conta(s) '123112011','123122011' no balancete",  cVencto } )
	aAdd( aRegrasBl, {"IP03","    ","IdaSalPasC(.F.)", "(C) - Planos Coletivos Faturas PJ Preco Pre-Estabelecido", "Verifique o(s) valor(es) da(s) conta(s) '123111012','123121012' no balancete", cVencto } )
	aAdd( aRegrasBl, {"IP04","    ","IdaSalPasD(.F.)", "(D) - Planos Coletivos Faturas PJ Preco Pos-Estabelecido", "Verifique o(s) valor(es) da(s) conta(s) '123112012','123122012' no balancete", cVencto } )
	aAdd( aRegrasBl, {"IP05","    ","IdaSalPasE(.F.)", "(E) - Creditos de Operacao de Administracao de Beneficios", "Verifique o(s) valor(es) da(s) conta(s) '123111013','123111014','123112013','123112014','123121013','123121014','123122013','123122014' no balancete", cVencto } )
	aAdd( aRegrasBl, {"IP06","    ","IdaSalPasF(.F.)", "(F) - Participacao dos Beneficiarios em Eventos / Sinistros", "Verifique o(s) valor(es) da(s) conta(s) '123311011','123312011','123321011','123322011' no balancete", cVencto } )

	// Normativa RN 430 insere novas regras a partir da competencia 2018
	If B3D->B3D_ANO < '2018'
		aAdd( aRegrasBl, {"IP07","    ","IdaSalPasG(.F.)", "(G) - Creditos de Operadoras",									"Verifique o(s) valor(es) da(s) conta(s) '1234'-('123411091','123412091','123421091','123422091') no balancete", cVencto } )
	EndIf

	aAdd( aRegrasBl, {"IP08","    ","IdaSalPasH(.F.)", "(H) - Outros Creditos de Operacoes com Planos",					"Verifique o(s) valor(es) da(s) conta(s) '1239'-('123911019','123911089','123912089','123921019','123921089','123922089') no balancete", cVencto } )
	aAdd( aRegrasBl, {"IP09","    ","IdaSalPasI(.F.)", "(I) - Outros Creditos Nao Relacionados com Planos Subgrupo 124",	"Verifique o(s) valor(es) da(s) conta(s) '124119011','124119021','124119022','124119088','124129011','124129021','124129022','124129088' no balancete", cVencto } )

	// Normativa RN 430 insere novas regras a partir da competencia 2018
	If B3D->B3D_ANO >= '2018'
		aAdd( aRegrasBl, {"IP10","    ","IdaSalPasJ(.F.,.T.)", "(G) - Creditos de Operadoras - Pre-Pagamento",				"Verifique o(s) valor(es) da(s) conta(s) '(123411 - 123411091) + (123421 - 123421091)' no balancete", cVencto } )
		aAdd( aRegrasBl, {"IP11","    ","IdaSalPasJ(.F.,.F.)", "(G) - Creditos de Operadoras - Pós Pagamento",				"Verifique o(s) valor(es) da(s) conta(s) '(123412 - 123412091) + (123422 - 123422091)' no balancete", cVencto } )
	EndIf
	
	cVencto := " AND B8G_VENCTO = '400' "

	aAdd( aRegrasBl, {"IP12","    ","IdaSalPasA(.T.)", "(A) - Planos Ind./Fam. Mensalidades PF Preco Pre-Estabelecido",	"Verifique o(s) valor(es) da(s) conta(s) '123111091','123121091' no balancete", cVencto } )
	aAdd( aRegrasBl, {"IP13","    ","IdaSalPasB(.T.)", "(B) - Planos Ind./Fam. Mensalidades PF Preco Pos-Estabelecido",	"Verifique o(s) valor(es) da(s) conta(s) '123112091','123122091' no balancete", cVencto } )
	aAdd( aRegrasBl, {"IP14","    ","IdaSalPasC(.T.)", "(C) - Planos Coletivos Faturas PJ Preco Pre-Estabelecido",			"Verifique o(s) valor(es) da(s) conta(s) '123111092','123121092' no balancete", cVencto } )
	aAdd( aRegrasBl, {"IP15","    ","IdaSalPasD(.T.)", "(D) - Planos Coletivos Faturas PJ Preco Pos-Estabelecido",			"Verifique o(s) valor(es) da(s) conta(s) '123112092','123122092' no balancete", cVencto } )
	aAdd( aRegrasBl, {"IP16","    ","IdaSalPasE(.T.)", "(E) - Creditos de Operacao de Administracao de Beneficios",		"Verifique o(s) valor(es) da(s) conta(s) '123111093','123111094','123112093','123112094','123121093','123121094','123122093','123122094' no balancete", cVencto } )
	aAdd( aRegrasBl, {"IP17","    ","IdaSalPasF(.T.)", "(F) - Participacao dos Beneficiarios em Eventos / Sinistros",		"Verifique o(s) valor(es) da(s) conta(s) '123311019','123312019','123321019','123322019' no balancete", cVencto } )

	// Normativa RN 430 insere novas regras a partir da competencia 2018
	If B3D->B3D_ANO < '2018'
		aAdd( aRegrasBl, {"IP18","    ","IdaSalPasG(.T.)", "(G) - Creditos de Operadoras",									"Verifique o(s) valor(es) da(s) conta(s) '123411091','123412091','123421091','123422091' no balancete", cVencto } )
	EndIf
	
	aAdd( aRegrasBl, {"IP19","    ","IdaSalPasH(.T.)", "(H) - Outros Creditos de Operacoes com Planos",					"Verifique o(s) valor(es) da(s) conta(s) '123911019','123911089','123912089','123921019','123921089','123922089' no balancete", cVencto } )
	aAdd( aRegrasBl, {"IP20","    ","IdaSalPasI(.T.)", "(I) - Outros Creditos Nao Relacionados com Planos Subgrupo 124",	"Verifique o(s) valor(es) da(s) conta(s) '124119019','124119029','124119089','124129019','124129029','124129089' no balancete", cVencto } )

	// Normativa RN 430 insere novas regras a partir da competencia 2018
	If B3D->B3D_ANO >= '2018'
		aAdd( aRegrasBl, {"IP21","    ","IdaSalPasJ(.T.,.T.)", "(G) - Creditos de Operadoras - Pre-Pagamento",				"Verifique o(s) valor(es) da(s) conta(s) '123411091 + 123421091' no balancete", cVencto } )
		aAdd( aRegrasBl, {"IP22","    ","IdaSalPasJ(.T.,.F.)", "(G) - Creditos de Operadoras - Pós-Pagamento",				"Verifique o(s) valor(es) da(s) conta(s) '123412091 + 123422091' no balancete", cVencto } )
	EndIf		
	
	aRegras := { GetTabIDSP(), aRegrasAll, aRegrasBl }
	
Return aRegras
