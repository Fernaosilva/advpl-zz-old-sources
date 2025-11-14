#Include "Protheus.ch"
#Include "FWMVCDef.ch"
#Include "FWEDITPANEL.ch"
#Include "FINA035.ch"

/*/{Protheus.doc} FINA035
Cadastro de Tipos de Valores Acessórios

@author Mauricio Pequim Jr
@since 01/08/2016
@version P12.1.8
/*/
Function FINA035()
	Local oBrowse
	
	oBrowse := FWmBrowse():New()
	oBrowse:SetAlias("FKC")
	oBrowse:SetDescription( STR0001 ) //"Cadastro de Tipos de Valores Acessórios"
	
	oBrowse:AddLegend( "FKC_ATIVO == '1'", "GREEN", STR0007 ) //"Ativo"
	oBrowse:AddLegend( "FKC_ATIVO == '2'", "RED", STR0008 ) //"Inativo"

	oBrowse:SetMenuDef( "FINA035" )
	
	oBrowse:Activate()
Return Nil

/*/{Protheus.doc} MenuDef
Cadastro de Tipos de Valores Acessórios

@author Mauricio Pequim Jr
@since 01/08/2016
@since 13/10/2015
@version P12.1.8
/*/
Static Function MenuDef()
	Local aRotina := {}

	ADD OPTION aRotina Title STR0002 Action "VIEWDEF.FINA035" OPERATION 2 ACCESS 1 //"Visualizar"
	ADD OPTION aRotina Title STR0003 Action "VIEWDEF.FINA035" OPERATION 3 ACCESS 1 //"Incluir"
	ADD OPTION aRotina Title STR0004 Action "VIEWDEF.FINA035" OPERATION 4 ACCESS 1 //"Alterar"
	ADD OPTION aRotina Title STR0005 Action "VIEWDEF.FINA035" OPERATION 5 ACCESS 1 //"Excluir"
	
Return aRotina

/*/{Protheus.doc} ViewDef
Interface.

@author Totvs 	
@since 01/08/2016
@version 12
/*/	
Static Function ViewDef()
	Local oView := FWFormView():New()
	Local oModel := FWLoadModel( "FINA035" )
	Local nOperation := oModel:GetOperation()
	Local oFKC := FWFormStruct( 2, "FKC" )

	oView:SetModel( oModel )	
	oView:AddField( "VIEWFKC", oFKC, "FKCMASTER" )
	oView:SetViewProperty( "VIEWFKC", "SETLAYOUT", {FF_LAYOUT_HORZ_DESCR_TOP, 1} )  	
	oView:CreateHorizontalBox( "BOXFKC", 100 )
	oView:SetOwnerView( "VIEWFKC", "BOXFKC" )
	
	oFKC:SetProperty( 'FKC_RECPAG'	,MVC_VIEW_CANCHANGE,	.F.) //Retirar após o desenvolvimento de Valores Acessórios Contas a Pagar	
	
Return oView

/*/{Protheus.doc} ModelDef
Modelo de dados.

@author Totvs 	
@since 01/08/2016
@version 12
/*/	
Static Function ModelDef()
	Local oModel := MPFormModel():New( "FINA035" )
	Local oFKC := FWFormStruct( 1, "FKC" )
	Local bInitRec:= FWBuildFeature( STRUCT_FEATURE_INIPAD, '2')	//Retirar após o desenvolvimento de Valores Acessórios Contas a Pagar

	oModel:AddFields( "FKCMASTER", /*cOwner*/, oFKC )
	oModel:SetPrimaryKey( {"FKC_CODIGO"} )

	oFKC:SetProperty( "FKC_CODIGO", MODEL_FIELD_WHEN, {||Fina035When()} )
	oFKC:SetProperty( "FKC_ACAO"  , MODEL_FIELD_WHEN, {||Fina035When()} )
	oFKC:SetProperty( "FKC_TPVAL" , MODEL_FIELD_WHEN, {||Fina035When()} )
	oFKC:SetProperty( "FKC_APLIC" , MODEL_FIELD_WHEN, {||Fina035When()} )
	oFKC:SetProperty( "FKC_PERIOD", MODEL_FIELD_WHEN, {||Fina035When()} )
	oFKC:SetProperty( "FKC_RECPAG", MODEL_FIELD_WHEN, {||Fina035When()} )
	oFKC:SetProperty( "FKC_VARCTB", MODEL_FIELD_WHEN, {||Fina035When()} )
	oFKC:SetProperty( "FKC_REGRA" , MODEL_FIELD_WHEN, {||Fina035When()} )
	oFKC:SetProperty( "FKC_NDIAS" , MODEL_FIELD_WHEN, {||Fina035When()} )
	
	//Retirar após o desenvolvimento de Valores Acessórios Contas a Pagar 		
	oFKC:SetProperty( 'FKC_RECPAG' , MODEL_FIELD_INIT, bInitRec )
	
Return oModel

/*/{Protheus.doc} FINA035When
Função Responsavel para desabilitar o When

@author Jose Augusto
@since 03/08/2016
@version 12
@return lRet, Logico , .T. para o When ativo e .F. para o When desativado
/*/
Static Function Fina035When()
	Local oModel := FwModelActive()
	Local nOperation := oModel:GetOperation()
	Local lRet := .T.

	If ( nOperation == MODEL_OPERATION_UPDATE )
		lRet := .F.
	EndIf
Return lRet

/*/{Protheus.doc} F035VldVar
Função para validar a variável contábil informada, não permitindo o uso da mesma variável
em dois registros de valores acessórios diferentes. Chamada do valid do campo FKC_VARCTB
e do adapter para validação de sequencial disponível 

@Return lRet, Indica se a variável é válida

@author Pedro Alencar
@since 15/08/2016	
@version 12
/*/
Function F035VldVar( cVarCTB )
	Local lRet := .T.
	Local oModelVA := Nil
	Local cAliasFKC := ""
	Local cQuery := ""
	Local aArea	:= GetArea()
	Default cVarCTB := ""
	
	//Se a variável não foi informada, então está sendo chamada do valid do campo, portanto pega-se o valor definido no model
	If Empty( cVarCTB )
		oModelVA := FWModelActive()
		//Se foi chamado do adapter, então pegao do model de lista (com grid), senão pega do model da rotina de menu 
		If FwIsInCallStack( "FINI035LST" )
			cVarCTB := oModelVA:GetValue( "FKCDETAIL", "FKC_VARCTB" )
		Else
			cVarCTB := oModelVA:GetValue( "FKCMASTER", "FKC_VARCTB" )
		Endif
		oModelVA := Nil
	Endif
	
	//Se o valor não estiver vazio, então verifica na tabela se essa variável já não foi utilizada para a filial logada
	If !Empty( cVarCTB )
		cAliasFKC := GetNextAlias()
		
		cQuery := "SELECT FKC_CODIGO, FKC_VARCTB" + CRLF
		cQuery += " FROM " + RetSqlName("FKC") + CRLF
		cQuery += " WHERE " + CRLF 
		cQuery += " FKC_FILIAL = '" + FWxFilial("FKC") + "' AND " + CRLF
		cQuery += " FKC_VARCTB = '" + cVarCTB + "' AND " + CRLF
		cQuery += " D_E_L_E_T_ = ' ' "
		
		cQuery := ChangeQuery( cQuery )
		
		dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), cAliasFKC, .T., .T. )
		
		//Se encontrou algum registro, então retorna .F.
		If ( cAliasFKC )->( ! EOF() )
			lRet := .F.
			Help( ,, "FKC_VARCTB",, STR0009 + ( cAliasFKC )->( FKC_CODIGO ), 1, 0,,,,,, {STR0010} ) //"Essa variável já está em uso por outro valor acessório: ", "Defina outra variável contábil."
		Endif
		
		If Select( cAliasFKC ) > 0
			( cAliasFKC )->( dbCloseArea() )
			FErase( ( cAliasFKC ) + GetDBExtension() )
		EndIf
	
		//Valida as variáveis reservadas do sistema	
		If lRet .and. Alltrim(cVarCTB) $ "PIS|COFINS|CSLL|IRF|ISS|INSS|JUROS1|JUROS2|MULTA1|MULTA2|DESC1|DESC2|CMONET1|CMONET2|VALOR|VALOR1|VALOR2|VALOR3|VALOR4|VALOR5|VALOR6|VALOR7"
			lRet := .F.
			Help( ,, "VARCTBINT",, STR0012, 1, 0,,,,,, {STR0013} ) //"A expressão utilizada é reservada para uso interno no módulo Financeiro."###"Por favor, utilize outra expressão"
		Endif
	
	Endif
	
	RestArea(aArea)
	
Return lRet

