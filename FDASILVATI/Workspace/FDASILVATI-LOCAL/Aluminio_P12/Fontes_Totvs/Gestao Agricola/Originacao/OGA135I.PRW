#INCLUDE "OGA135I.ch"
#INCLUDE "protheus.ch"
#INCLUDE "fwmvcdef.ch"

 
/** {Protheus.doc} OGA135I
Rotina para Cadastro de Tabelas de Descontos Agricolas

@param: 	Nil
@author: 	Bruna Rocio
@since: 	22/10/2014 
@Uso: 		SIGAAGR - Originação de Grãos
**/
Function OGA135I( cCodigo )
	Local aAreaAtu	
	Local oMBrowse	:= Nil
	
	Private cCod := cCodigo 
	
	dbselectarea("NKP")
	aAreaAtu	:= GetArea()	

	oMBrowse := FWMBrowse():New()
	oMBrowse:SetAlias( "NKQ" )
	oMBrowse:SetMenuDef( "OGA135I" )
	oMBrowse:SetDescription( STR0001 ) //"Itens das Tabelas de Serviços"
	oMBrowse:SetFilterDefault( "NKQ_FILIAL == '" + FWxFilial( "NKQ" ) + "'" + " .And. NKQ_CODTSE == '" + cCodigo + "'" )
	oMBrowse:Activate()

	RestArea( aAreaAtu )

Return( Nil )

/** {Protheus.doc} MenuDef
Função que retorna os itens para construção do menu da rotina

@param: 	Nil
@return:	aRotina - Array com os itens do menu
@author: 	Bruna Rocio
@since: 	22/10/2014
@Uso: 		OGA135I - Itens da Tabela de Serviço
**/
Static Function MenuDef()
	
	Local aRotina := {}

	aAdd( aRotina, { STR0002	 	, "PesqBrw"			, 0, 1, 0, .T. } ) //"Pesquisar"
	aAdd( aRotina, { STR0003		, "ViewDef.OGA135I"	, 0, 2, 0, Nil } ) //"Visualizar"
	aAdd( aRotina, { STR0004 	, "ViewDef.OGA135I"	, 0, 3, 0, Nil } ) //"Incluir"
	aAdd( aRotina, { STR0005   	, "ViewDef.OGA135I"	, 0, 4, 0, Nil } ) //"Alterar"
	aAdd( aRotina, { STR0006   	, "ViewDef.OGA135I"	, 0, 5, 0, Nil } ) //"Excluir"
	aAdd( aRotina, { STR0007  	, "ViewDef.OGA135I"	, 0, 8, 0, Nil } ) //"Imprimir"
	aAdd( aRotina, { STR0008    , "ViewDef.OGA135I"	, 0, 9, 0, Nil } ) //"Copiar"

Return( aRotina )

/** {Protheus.doc} ModelDef
Função que retorna o modelo padrao para a rotina

@param: 	Nil
@return:	oModel - Modelo de dados
@author: 	Equipe Agroindustria
@since: 	08/06/2010
@Uso: 		OGA135I - Espécies
*/
Static Function ModelDef()

	Local oStruNKQ 	:= FWFormStruct( 1, "NKQ" )
	Local oStruNKR 	:= FWFormStruct( 1, "NKR" )
	Local oModel 		:= MPFormModel():New( "OGA135I", {| oModel | PreModelo( oModel ) } )

	oStruNKR:RemoveField( "NKR_CODTSE" )
	oStruNKR:RemoveField( "NKR_ITETSE" )
	
	oModel:SetDescription( STR0009 ) //"Itens da Tabela de Serviço"

	oModel:AddFields( "NKQUNICO", Nil, oStruNKQ )
	oModel:AddGrid( "NKRUNICO", "NKQUNICO", oStruNKR )

	oModel:SetRelation( "NKRUNICO", { { "NKR_FILIAL", "xFilial( 'NKQ' )" }, { "NKR_CODTSE", "NKQ_CODTSE" }, { "NKR_ITETSE", "NKQ_ITETSE" } }, NKR->(IndexKey(1)))
	oModel:SetPrimaryKey( {"NKQ_FILIAL", "NKQ_CODTSE" , "NKQ_ITETSE"} )

	oModel:SetOptional( "NKRUNICO", .t. )
	oModel:GetModel( "NKRUNICO" ):SetDelAllLine( .t. )
	oModel:GetModel( "NKRUNICO" ):SetUniqueLine( { "NKR_ITEDES" } )

	oModel:GetModel( "NKQUNICO" ):SetDescription( STR0010 ) //"Dados do Item da Tabela"
	oModel:GetModel( "NKRUNICO" ):SetDescription( STR0012 ) //"Tarifa por Resultado Análise"

Return( oModel )


/** {Protheus.doc} ViewDef
Função que retorna a view para o modelo padrao da rotina

@param: 	Nil
@return:	oView - View do modelo de dados
@author: 	Equipe Agroindustria
@since: 	08/06/2010
@Uso: 		OGA135I - Modelo de Contratos
*/
Static Function ViewDef()

	Local oStruNKQ	:= FWFormStruct( 2, "NKQ" )
	Local oStruNKR 	:= FWFormStruct( 2, "NKR" )
	Local oModel   	:= FWLoadModel( "OGA135I" )
	Local oView    	:= FWFormView():New()
		
	oStruNKR:RemoveField( "NKR_CODTSE" )
	oStruNKR:RemoveField( "NKR_ITETSE" )
	
	oView:SetModel( oModel )
	oView:AddField( "VIEW_NKQ", oStruNKQ, "NKQUNICO" )
	oView:AddGrid ( "VIEW_NKR", oStruNKR, "NKRUNICO" )
	
	oView:AddIncrementField('VIEW_NKR','NKR_ITEDES')

	oView:CreateVerticallBox( "TELANOVA" , 100 )
	oView:CreateHorizontalBox( "SUPERIOR" , 50, "TELANOVA" )
	oView:CreateHorizontalBox( "INFERIOR" , 50, "TELANOVA" )

	oView:CreateFolder( "GRADES", "INFERIOR")
	oView:AddSheet( "GRADES", "PASTA01", STR0012) //"Tarifa por Resultado Análise"
	oView:CreateHorizontalBox( "PASTA_NKR", 100, , , "GRADES", "PASTA01" )

	oView:SetOwnerView( "VIEW_NKQ", "SUPERIOR" )
	oView:SetOwnerView( "VIEW_NKR", "PASTA_NKR" )

	oView:EnableTitleView( "VIEW_NKQ" )
	oView:EnableTitleView( "VIEW_NKR" )

	oView:SetCloseOnOk( {||.t.} )

Return( oView )

/** {Protheus.doc} OGA135I
Rotina para Cadastro de Tabelas de Descontos Agricolas

@param: 	Nil
@author: 	Bruna Rocio
@since: 	22/10/2014 
@Uso: 		SIGAAGR - Originação de Grãos
**/
Function OGA135IWHEN( )
	Local oStruNKR := FWFormStruct( 2 , 'NKR')

	If NKQ->( NKQ_TIPCOB ) == '1' //
		oStruNKR:SetProperty( "NKR_VALTAR", MVC_VIEW_CANCHANGE, .f.)
		oStruNKR:SetProperty( "NKR_PERRET", MVC_VIEW_CANCHANGE, .t.)
	Else
		oStruNKR:SetProperty( "NKR_VALTAR", MVC_VIEW_CANCHANGE, .t.)
		oStruNKR:SetProperty( "NKR_PERRET", MVC_VIEW_CANCHANGE, .f.)
	Endif	
	
Return( .t. )

/** {Protheus.doc} PreModelo
Função que valida o modelo de dados após a confirmação

@param: 	oModel - Modelo de dados
@return:	lRetorno - verdadeiro ou falso
@author: 	Bruna Fagundes Rocio
@since: 	13/12/2014
@Uso: 		OGA135 - Tabela de Tarifas
*/
Static Function PreModelo( oModel )
	Local lRetorno := .T.
	Local cFatGer := oModel:GetValue( "NKQUNICO", "NKQ_FATGER" )
	Local cPerCob := 	oModel:GetValue( "NKQUNICO", "NKQ_PERCOB" )
	Local cPeparc := 	oModel:GetValue( "NKQUNICO", "NKQ_PEPARC" )

	If cFatGer = '2' .And. cPerCob <> '0' .And. cPeparc = '2'
		Help(, , "Ajuda", , "Fato gerador Saldo com periodicidade quinzenal ou mensal para período parcial permite apenas cobrança Cheia ou Livre.", 1, 0 )
		lRetorno := .F.
	Endif 

Return ( lRetorno )

