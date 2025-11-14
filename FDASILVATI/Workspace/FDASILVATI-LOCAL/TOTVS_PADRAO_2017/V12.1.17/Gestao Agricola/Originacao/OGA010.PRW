#Include "OGA010.ch"
#Include "TOTVS.CH"
#Include "FWMVCDEF.CH"
#Include "TOPCONN.CH"

/** {Protheus.doc} OGA010
Rotina para cadastro de entidades (produtores de grãos PF ou PJ)

@param: 	Nil
@author: 	Equipe Agroindustria
@since: 	08/06/2010
@Uso: 		SIGAAGR - Originação de Grãos
*/
Function OGA010()
	Local oMBrowse	:= Nil

	oMBrowse := FWMBrowse():New()
	oMBrowse:SetAlias( "NJ0" )
	oMBrowse:SetDescription( STR0001 ) //"Entidades"
	oMBrowse:AddLegend( "NJ0_ATIVO='2'",  "BLACK"		, STR0028 ) //"Cadastro inativo"
	oMBrowse:AddLegend( "NJ0_CLASSE='1'", "WHITE"		, STR0002 ) //"Proprio"
	oMBrowse:AddLegend( "NJ0_CLASSE='2'", "GREEN"		, STR0003 ) //"Cooperado"
	oMBrowse:AddLegend( "NJ0_CLASSE='3'", "ORANGE"	, STR0004 ) //"Terceiro"
	oMBrowse:DisableDetails()
	oMBrowse:Activate()
Return( )


/** {Protheus.doc} MenuDef
Função que retorna os itens para construção do menu da rotina

@param: 	Nil
@return:	aRotina - Array com os itens do menu
@author: 	Equipe Agroindustria
@since: 	08/06/2010
@Uso: 		OGA010 - Entidades
*/
Static Function MenuDef()
	Local aRotina	:= {}

	aAdd( aRotina, { STR0005	, "PesqBrw"			, 0, 1, 0, .T. } ) //"Pesquisar"
	aAdd( aRotina, { STR0006	, "ViewDef.OGA010"	, 0, 2, 0, Nil } ) //"Visualizar"
	aAdd( aRotina, { STR0007	, "ViewDef.OGA010"	, 0, 3, 0, Nil } ) //"Incluir"
	aAdd( aRotina, { STR0008	, "ViewDef.OGA010"	, 0, 4, 0, Nil } ) //"Alterar"
	aAdd( aRotina, { STR0009	, "ViewDef.OGA010"	, 0, 5, 0, Nil } ) //"Excluir"
	aAdd( aRotina, { STR0010	, "ViewDef.OGA010"	, 0, 8, 0, Nil } ) //"Imprimir"
	aAdd( aRotina, { STR0011	, "ViewDef.OGA010"	, 0, 9, 0, Nil } ) //"Copiar"	
Return( aRotina )


/** {Protheus.doc} ModelDef
Função que retorna o modelo padrao para a rotina

@param: 	Nil
@return:	oModel - Modelo de dados
@author: 	Equipe Agroindustria
@since: 	08/06/2010
@Uso: 		OGA010 - Entidades
*/
Static Function ModelDef()
	Local oStruNJ0	:= FWFormStruct( 1, "NJ0" )
	Local oStruNN0	:= FWFormStruct( 1, "NN0" )
	Local oModel

	//oStruNJ0:AddField( "Tipo Pessoa", "Tipo de pessoa", 'TMP_TIPO', 'C' , 1 , 0 , /*bValid*/, /*bWhen*/, /*aValues*/{"F=Fisica","J=Juridica"}, /*lObrigat*/.T. , /*bInit*/, .F./*lKey*/, /*lNoUpd*/, /*lVirtual*/) 	//"Serie NF Tr."##"Série da NF de Transito"	
	oStruNN0:RemoveField( "NN0_CODENT" )

	//oStruNJ0:SetProperty( "NJ0_CGC" 	, MODEL_FIELD_VALID, {| oField | fVldCGCIE( oField ) } )	
	oStruNJ0:SetProperty( "NJ0_INSCR" 	, MODEL_FIELD_VALID, {| oField | fVldCGCIE( oField ) } )
	oStruNJ0:SetProperty( "NJ0_LOJENT" , MODEL_FIELD_VALID, {| oField | fVaLojEnt( oField ) } )

	// cID     Identificador do modelo
	// bPre    Code-Block de pre-edição do formulário de edição. Indica se a edição esta liberada
	// bPost   Code-Block de validação do formulário de edição
	// bCommit Code-Block de persistência do formulário de edição
	// bCancel Code-Block de cancelamento do formulário de edição
	oModel := MPFormModel():New( "OGA010", /*bPre*/ , {| oModel | PosModelo( oModel ) } , {| oModel | GrvModelo( oModel ) } , /*bCancel*/  )

	oModel:SetDescription( STR0012 ) //"Entidade"
	oModel:AddFields( "NJ0UNICO", Nil, oStruNJ0 )
	oModel:GetModel( "NJ0UNICO" ):SetDescription( STR0013 ) //"Dados da Entidade"

	oModel:AddGrid( "NN0UNICO", "NJ0UNICO", oStruNN0, , , , , {|oGrid,lCopia| fLoadGdNN0(oGrid,lCopia)})
	oModel:GetModel( "NN0UNICO" ):SetDescription( STR0014 ) //"Dados Bancarios"
	oModel:GetModel( "NN0UNICO" ):SetUniqueLine( { "NN0_CODBCO", "NN0_CODAGE", "NN0_CODCTA" } )
	oModel:GetModel( "NN0UNICO" ):SetOptional( .t. )
	oModel:SetRelation( "NN0UNICO", { { "NN0_FILIAL", "xFilial( 'NN0' )" }, { "NN0_CODENT", "NJ0_CODENT" } }, NN0->( IndexKey( 1 ) ) )

	//oModel:GetModel( 'NN0UNICO' ):SetLoadFilter( { { 'NN0_CODENT', "'000001'" } } )
	oModel:GetModel( "NN0UNICO" ):SetUseOldGrid( .f. ) //correção ponto de entrada - cadastro de fornecedores.	

	//oModel:SetVldActivate( { | oModel | OGA010A( oModel, oModel:GetOperation() ) } )	
	oModel:SetActivate({|oModel| fValCPOSNJ0(oModel:GetOperation() ,oModel)})

Return( oModel )


/** {Protheus.doc} ViewDef
Função que retorna a view para o modelo padrao da rotina

@param: 	Nil
@return:	oView - View do modelo de dados
@author: 	Equipe Agroindustria
@since: 	08/06/2010
@Uso: 		OGA010 - Entidades
*/
Static Function ViewDef()
	Local oStruNJ0	:= FWFormStruct( 2, "NJ0" )
	Local oStruNN0	:= FWFormStruct( 2, "NN0" )
	Local oModel		:= FWLoadModel( "OGA010" )
	Local oView		:= FWFormView():New()

	//// O Trecho abaixo foi deixado em comentário porque não está funcionando como deveria, está deixando o campo com ***.*******-** para o CPF
	//// e 00.0000000/0000-00 para o CNPJ.
	//// Será liberado sem a funcionalidade de Picture Variável, porém estamos abrindo um chamado no framework para analisar o problema.
	//// Quando estiver ok, basta tirar o comentário abaixo, e comentar o trecho que fixa a picture como CNPJ
	//
	//	oStruNJ0:AddField("TMP_TIPO", "01", "Tipo Pessoa", "Tipo de pessoa", {},"C","@!",Nil,Nil,.T.,"1",Nil,{"F=Fisica","J=Juridica"},Nil,Nil,.T.)	 //"Serie NF Tr."##"Série da NF de Transito"
	//
	//	// Ajusta a picture do campo de acordo com o valor digitado
	//	oStruNJ0:SetProperty( "NJ0_CGC", MVC_VIEW_PVAR, FwBuildFeature( STRUCT_FEATURE_PICTVAR, "OGA010Pi()" ) )

	//	If Len( AllTrim( NJ0->NJ0_CGC ) ) == 11
	//		oStruNJ0:SetProperty( "NJ0_CGC", MVC_VIEW_PICT, "@R 999.999.999-99" )
	//	Else
	If cPaisLoc = "BRA" //DAGROGAP-519
		oStruNJ0:SetProperty( "NJ0_CGC", MVC_VIEW_PICT, "@R 99.999.999/9999-99" )
	EndIf

	oStruNN0:RemoveField( "NN0_CODENT" )
	oView:SetModel( oModel )	
	oView:AddField( "VIEW_NJ0", oStruNJ0, "NJ0UNICO" )
	oView:AddGrid( "VIEW_NN0", oStruNN0, "NN0UNICO" )

	oView:AddIncrementField( "VIEW_NN0", "NN0_ITEM" )	
	oView:CreateVerticallBox( "TELANOVA" , 100 )
	oView:CreateHorizontalBox( "SUPERIOR" , 70, "TELANOVA" )
	oView:CreateHorizontalBox( "INFERIOR" , 30, "TELANOVA" )

	oView:SetOwnerView( "VIEW_NJ0", "SUPERIOR" )
	oView:SetOwnerView( "VIEW_NN0", "INFERIOR" )

	oView:EnableTitleView( "VIEW_NJ0" )
	oView:EnableTitleView( "VIEW_NN0" )

	//--					Adicionando Grupos na view						--//
	oStruNJ0:AddGroup( 'GRUPOA', '', '', 1 )
	oStruNJ0:AddGroup( 'GRUPOB', 'Cadastro de Fornecedor vinculado', '', 2 )
	oStruNJ0:AddGroup( 'GRUPOC', 'Cadastro de Cliente vinculado', '', 3 )

	//-- Atribuindo Todos os Campos ao Grupo A --//
	oStruNJ0:SetProperty( '*' , MVC_VIEW_GROUP_NUMBER, 'GRUPOA' )

	//-- Atribuindo os Campos de Fornecedor ao Grupo B--//
	oStruNJ0:SetProperty( 'NJ0_CODFOR' , MVC_VIEW_GROUP_NUMBER, 'GRUPOB' )
	oStruNJ0:SetProperty( 'NJ0_LOJFOR' , MVC_VIEW_GROUP_NUMBER, 'GRUPOB' )
	oStruNJ0:SetProperty( 'NJ0_NOMFOR' , MVC_VIEW_GROUP_NUMBER, 'GRUPOB' )
	oStruNJ0:SetProperty( 'NJ0_NLJFOR' , MVC_VIEW_GROUP_NUMBER, 'GRUPOB' )

	//-- Atribuindo os Campos de Cliente ao Grupo C --//
	oStruNJ0:SetProperty( 'NJ0_CODCLI' , MVC_VIEW_GROUP_NUMBER, 'GRUPOC' )
	oStruNJ0:SetProperty( 'NJ0_LOJCLI' , MVC_VIEW_GROUP_NUMBER, 'GRUPOC' )
	oStruNJ0:SetProperty( 'NJ0_NOMCLI' , MVC_VIEW_GROUP_NUMBER, 'GRUPOC' )
	oStruNJ0:SetProperty( 'NJ0_NLJCLI' , MVC_VIEW_GROUP_NUMBER, 'GRUPOC' )

	oView:SetCloseOnOk( {||.t.} )

Return( oView )

/** {Protheus.doc} OGA010Pi
Formata a picture do campo CGC para pessoa fisica (CPF) ou juridica (CNPJ) das entidades.

@return:	cPict - Picture para pessoa fisica ou juridica.
@author:	Marlon Richard Trettin
@since:	03/03/2015
@Uso: 		OGA010 - Entidades
*/
Function OGA010Pi()
	Local oModel	:= FwModelActive()
	Local cCGC		:= oModel:GetValue( "NJ0UNICO", "NJ0_CGC" )
	Local cTipo	:= oModel:GetValue( "NJ0UNICO", "TMP_TIPO" )
	Local cPict	:= ""

	//	If Len( AllTrim( cCGC ) ) == 11
	If cTipo == "F"
		cPict := "@R 999.999.999-99"
	Else
		cPict := "@R 99.999.999/9999-99"
	Endif

Return( cPict )

/** {Protheus.doc} PosModelo
Função que valida o modelo de dados após a confirmação

@param: 	oModel - Modelo de dados
@return:	lRetorno - verdadeiro ou falso
@author: 	Equipe Agroindustria
@since: 	08/06/2010
@Uso: 		OGA010 - Entidades
*/
Static Function PosModelo( oModel )
	Local lRetorno	:= .t.
	Local aAreaAtu	:= GetArea()
	Local nOperation	:= oModel:GetOperation()
	Local cCodEnt		:= oModel:GetValue( "NJ0UNICO", "NJ0_CODENT" )
	Local cLojEnt		:= oModel:GetValue( "NJ0UNICO", "NJ0_LOJENT" )
	Local cCodCRP		:= oModel:GetValue( "NJ0UNICO", "NJ0_CODCRP" )
	Local cCodFor		:= oModel:GetValue( "NJ0UNICO", "NJ0_CODFOR" )
	Local cLojFor		:= oModel:GetValue( "NJ0UNICO", "NJ0_LOJFOR" )
	Local cCodCli		:= oModel:GetValue( "NJ0UNICO", "NJ0_CODCLI" )
	Local cLojCli		:= oModel:GetValue( "NJ0UNICO", "NJ0_LOJCLI" )
	Local cCGC			:= oModel:GetValue( "NJ0UNICO", "NJ0_CGC" )
	Local cInscr		:= oModel:GetValue( "NJ0UNICO", "NJ0_INSCR" )

	If nOperation == MODEL_OPERATION_INSERT .Or. nOperation == MODEL_OPERATION_UPDATE

		If lRetorno .And. .Not. Empty( cCodCRP )

			BeginSql Alias 'QryNJ0'
			Select Count( * ) As Total
			From %table:NJ0% NJ0
			Where NJ0.NJ0_FILIAL = %xFilial:NJ0% And NJ0.NJ0_CODCRP = %exp:cCodCRP% And NJ0.NJ0_CODENT || NJ0.NJ0_LOJENT <> %exp:cCodEnt+cLojEnt% And NJ0.%NotDel%
			EndSql
			If .Not. QryNJ0->( Eof() ) .And. QryNJ0->( Total ) > 0
				Alert( STR0015 ) //"Não pode haver duas entidades representando a mesma empresa, unidade de negocio e filial!"
				lRetorno := .f.
			EndIf
			QryNJ0->( dbCloseArea( ) )

		EndIf

		If .Not. Empty( AllTrim( cCodFor + cLojFor ) )
			BeginSql Alias 'QryNJ0F'
			Select
			Count( * ) As Total
			From
			%table:NJ0% NJ0
			Where
			NJ0.NJ0_FILIAL = %xFilial:NJ0% And
			( NJ0.NJ0_CODENT <> %exp:cCodEnt% And NJ0.NJ0_LOJENT <> %exp:cLojEnt% ) And
			( NJ0.NJ0_CODFOR = %exp:cCodFor% And NJ0.NJ0_LOJFOR = %exp:cLojFor% ) And
			NJ0.%NotDel%
			EndSql
			If .Not. QryNJ0F->( Eof() ) .And. QryNJ0F->( Total ) > 0
				Help(, , STR0016, , STR0017, 1, 0 ) //"Ajuda"###"Não pode haver duas entidades representando o mesmo fornecedor!"
				lRetorno := .f.
			EndIf
			QryNJ0F->( dbCloseArea( ) )

			// Verifica se o cliente escolhido possui o mesmo CNPJ/CPF + IE da Entidade
			BeginSql Alias "QrySA2"
			Select * From %table:SA2% SA2
			Where SA2.A2_FILIAL = %xFilial:SA1%
			And SA2.A2_COD    = %Exp:cCodFor%
			And SA2.A2_LOJA   = %Exp:cLojFor%
			And SA2.A2_MSBLQL <> '1'
			And SA2.%NotDel%
			EndSql
			QrySA2->( dbGoTop() )
			If .Not. QrySA2->( Eof() )
				If AllTrim( cCGC ) <> AllTrim( QrySA2->( A2_CGC ) )
					If cPaisLoc = "PAR" //DAGROGAP-532
						Help( ,, STR0001,, STR0032 + QrySA2->( A2_CGC ), 1, 0) //'HELP'###"O RUC da Entidade difere do RUC do Fornecedor associado: "
					Else
						Help( ,, STR0001,, STR0021 + QrySA2->( A2_CGC ), 1, 0) //'HELP'###"O CNPJ/CPF da Entidade difere do CNPJ/CPF do Fornecedor associado: "
					EndIf
					lRetorno := .f.
				EndIf
				If AllTrim( cInscr ) <> AllTrim( QrySA2->( A2_INSCR ) )
					Help( ,, STR0001,, STR0022 + QrySA2->( A2_INSCR ), 1, 0) //'HELP'###"A Ins.Estad. da Entidade difere da Ins.Estad. do Fornecedor associado: "
					lRetorno := .f.
				EndIf
			Else
				Help( ,, STR0001,, STR0023 + cCodFor+" - "+cLojFor, 1, 0) //'HELP'###"Fornecedor não localizado no cadastro de Fornecedor (SA2): "
				lRetorno := .f.
			EndIf
			QrySA2->( dbCloseArea( ) )

		EndIf

		If .Not. Empty( AllTrim( cCodCli + cLojCli ) )
			BeginSql Alias 'QryNJ0C'
			Select
			Count( * ) As Total
			From
			%table:NJ0% NJ0
			Where
			NJ0.NJ0_FILIAL = %xFilial:NJ0% And
			( NJ0.NJ0_CODENT <> %exp:cCodEnt% And NJ0.NJ0_LOJENT <> %exp:cLojEnt% ) And
			( NJ0.NJ0_CODCLI = %exp:cCodCli% And NJ0.NJ0_LOJCLI = %exp:cLojCli% ) And
			NJ0.%NotDel%
			EndSql
			If .Not. QryNJ0C->( Eof() ) .And. QryNJ0C->( Total ) > 0
				Help(, , STR0016, , STR0018, 1, 0 ) //"Ajuda"###"Não pode haver duas entidades representando o mesmo cliente!"
				lRetorno := .f.
			EndIf
			QryNJ0C->( dbCloseArea( ) )

			// Verifica se o cliente escolhido possui o mesmo CNPJ/CPF + IE da Entidade
			BeginSql Alias "QrySA1"
			Select * From %table:SA1% SA1
			Where SA1.A1_FILIAL = %xFilial:SA1%
			And SA1.A1_COD    = %Exp:cCodCli%
			And SA1.A1_LOJA   = %Exp:cLojCli%
			And SA1.A1_MSBLQL <> '1'
			And SA1.%NotDel%
			EndSql
			QrySA1->( dbGoTop() )
			If .Not. QrySA1->( Eof() )
				If AllTrim( cCGC ) <> AllTrim( QrySA1->( A1_CGC ) )
					If cPaisLoc = "PAR" //DAGROGAP-532
						Help( ,, STR0001,, STR0031 + QrySA1->( A1_CGC ), 1, 0) //'HELP'###"O RUC da Entidade difere do RUC do Cliente associado: "
					Else
						Help( ,, STR0001,, STR0025 + QrySA1->( A1_CGC ), 1, 0) //'HELP'###"O CNPJ/CPF da Entidade difere do CNPJ/CPF do Cliente associado: "
					EndIf
					
					lRetorno := .f.
				EndIf
				If AllTrim( cInscr ) <> AllTrim( QrySA1->( A1_INSCR ) )
					Help( ,, STR0001,, STR0026 + QrySA1->( A1_INSCR ), 1, 0) //'HELP'###"A Ins.Estad. da Entidade difere da Ins.Estad. do Cliente associado: "
					lRetorno := .f.
				EndIf
			Else
				Help( ,, STR0001,, STR0027 + cCodFor+" - "+cLojFor, 1, 0) //'HELP'###"Cliente não localizado no cadastro de Cliente (SA1): "
				QrySA1->( dbCloseArea( ) )
				Return( .F. )
			Endif
			QrySA1->( dbCloseArea( ) )

		Endif
	EndIf

	If nOperation == MODEL_OPERATION_INSERT

		//Busca o registro com a chave primária
		BeginSql Alias 'QryNJ0UNQ'
		Select Count( * ) As Total
		From %table:NJ0% NJ0
		Where NJ0.NJ0_FILIAL = %xFilial:NJ0%
		And NJ0.NJ0_CODENT = %exp:cCodEnt%
		And NJ0.NJ0_LOJENT = %exp:cLojEnt%
		And NJ0.%NotDel%
		EndSql
		If QryNJ0UNQ->( Total ) > 0

			Help( ,, STR0001,, STR0030, 1, 0) //'HELP'###"Entidade informada já está cadastrada"

			QryNJ0UNQ->( dbCloseArea( ) )
			Return( .F. )
		EndIf
		QryNJ0UNQ->( dbCloseArea( ) )

	EndIf

	If nOperation == MODEL_OPERATION_DELETE

		BeginSql Alias 'QryNJM'
		Select Count( * ) As Total
		From %table:NJM% NJM
		Where NJM.NJM_CODENT = %exp:cCodEnt% And NJM.NJM_LOJENT = %exp:cLojEnt% And NJM.NJM_FILIAL = %xFilial:NJM% And NJM.%NotDel%
		EndSql
		If QryNJM->( Total ) > 0
			Help(, , STR0016, , STR0024, 1, 0 ) //"Ajuda"###"Entidade ja utilizada na tabela de -Romaneios-!"
			lRetorno := .f.
		EndIf
		QryNJM->( dbCloseArea( ) )

	EndIf

	// Ponto de entrada para o usuário poder adicionar alguma validação antes da gravação dos dados da entidade
	If lRetorno .And. (ExistBlock("OGA010OK"))
		lRetorno := ExecBlock("OGA010OK",.F.,.F.,{oModel,"PosModelo","OGA010"})
	EndIf

	RestArea( aAreaAtu )

	Return( lRetorno )


	//-------------------------------------------------------------------
	/*/{Protheus.doc} fValCposNJ0(nOperation, oStruct)
	Rotina para bloquear alguns campos de serem Alterados na NJ0, Qdo ja existirem
	ctratos confirmados para os mesmos.

	@author Emerson
	@since 02/12/2014
	@version 1.0
	@return lRet
	/*/
//-------------------------------------------------------------------
Function fValCposNJ0(nOperation, oModelo )
	Local cQuery := ''
	Local lAlterar := .t.

	IF nOperation == MODEL_OPERATION_UPDATE

		cquery:=''
		cquery += " SELECT COUNT(NJR.R_E_C_N_O_) AS NR_CTRATOS FROM " + RetSqlName('NJR')+ " NJR "
		cQuery += " WHERE NJR.D_E_L_E_T_ != '*'
		cQuery+=  " AND NJR.NJR_CODENT = '" + NJ0->NJ0_CODENT + "'"
		cQuery+=  " AND NJR.NJR_LOJENT = '" + NJ0->NJ0_LOJENT + "'"
		cquery+=  " AND NJR_FILIAL = '" + xFilial('NJR') + "'"
		cQuery+=  " AND NJR_STATUS IN( 'A' , 'I')"  //Ctrato Aberto / iniciado


		cQuery:= ChangeQuery(cQuery)

		If select("QryNJR") <> 0
			QryNJR->( dbCloseArea() )
		endif

		TCQUERY cQuery NEW ALIAS "QryNJR"

		QryNJR->( DbGotop() )

		lAlterar:=iIf(QryNJR->NR_CTRATOS > 0 , .f. ,.t.) //SeExistem ctratos iniciados ou abertos n. pode alterar forn.cliente.
	EndIF

	oModelO:GetModel("NJ0UNICO"):GetStruct():SetProperty( 'NJ0_CODCLI' , MODEL_FIELD_WHEN, {||lAlterar} )
	oModelO:GetModel("NJ0UNICO"):GetStruct():SetProperty( 'NJ0_LOJCLI' , MODEL_FIELD_WHEN, {||lAlterar} )
	oModelO:GetModel("NJ0UNICO"):GetStruct():SetProperty( 'NJ0_CODFOR' , MODEL_FIELD_WHEN, {||lAlterar} )
	oModelO:GetModel("NJ0UNICO"):GetStruct():SetProperty( 'NJ0_LOJFOR' , MODEL_FIELD_WHEN, {||lAlterar} )

	IF nOperation == MODEL_OPERATION_INSERT
		oModelo:GetModel( "NN0UNICO" ):SetOnlyQuery(.T.) //<<--Somente Consulta não Grava nada no Modelo, Farei a gravação Via Codigo >>--
	Else
		oModelo:GetModel( "NN0UNICO" ):SetOnlyQuery(.F.) //<<--Somente Consulta não Grava nada no Modelo, Farei a gravação Via Codigo >>--
	EndIF


Return (.t.)


Static Function fVaLojEnt( oField )	
	Local oModel		:= oField:GetModel()
	fLoadNN0( oModel )	
Return (.t.)


Static Function fLoadNN0 ( oModel )
	Local oView		:= FwViewActive()
	Local oModelNJ0	:= oModel:GetModel( "NJ0UNICO" )
	Local oModelNN0	:= oModel:GetModel( "NN0UNICO" )
	Local cCodent    	:= oModelNJ0:GetValue("NJ0_CODENT")
	Local nI			:=0
	Local nIdx      	:=0
	Local aCposModel 	:= oModelNN0:GetStruct():GetFields()

	oModelNN0:cleardata() // Limpa o Grid
	omodelnn0:InitLine()

	NN0->( dbSetOrder( 1 ) ) //NN0_FILIAL+NN0_CODENT+NN0_ITEM
	NN0->( dbSeek( xFilial( "NN0" ) + cCodEnt ) )
	nI := 0

	While NN0->NN0_FILIAL == xFilial( "NN0" ) .and. NN0->NN0_CODENT == cCodEnt
		nI+=1
		IF nI > 1
			oModelNN0:AddLine()
		EndIF
		oModelNN0:GoLine( nI )

		for nIdx:=1 to len( aCposModel) Step 1
			lRet:= oModelNN0:LoadValue( acposmodel[ nIdx ,3 ] , 	NN0->&( acposmodel[ nIdx ,3 ] ) )
		nExt nIdx

		NN0->(	dbSkip()	)
	EndDo


	oModelNN0:GoLine( 1 )
	If valType(oView) == 'O' .AND. oView:ACURRENTSELECT[1] == "VIEW_NN0" .OR. oView:ACURRENTSELECT[1] == "VIEW_NJ0"
		oView:Refresh('VIEW_NN0')
	EndIf

Return (.t.)

/** {Protheus.doc} fLoadGdNN0
Função para realizar a tratativa de carregamento da grid secundária
@param: 	oModelNN0 - Modelo de dados NN0
@return:	Array com os dados do grid.
@author: 	Equipe Agroindustria
@since: 	27/12/2016
@Uso: 		OGA010
*/
Static Function fLoadGdNN0(oModelNN0, lCopy )
	Local nOperation 	:= oModelNN0:GetModel():GetOperation()
	Local aDadosNN0     := {}
	Local lLoadDados    := .t. //sempre deve carregar os dados, salvo exclusão.
	Local cCodent    	:= oModelNN0:GetModel():GetModel( "NJ0UNICO" ):GetValue("NJ0_CODENT")

	if nOperation == MODEL_OPERATION_DELETE /*Verificar a limpeza do grid secundário*/

		//Busca o registro com a chave primária
		BeginSql Alias 'QryNJ0CTN'
		Select Count( * ) As Total
		From %table:NJ0% NJ0
		Where NJ0.NJ0_FILIAL = %xFilial:NJ0%
		And NJ0.NJ0_CODENT = %exp:cCodEnt%
		And NJ0.%NotDel%
		EndSql

		If QryNJ0CTN->( Total ) > 1
			lLoadDados := .f.	//não carrega os dados cadastrados no BD
		EndIf

		QryNJ0CTN->( dbCloseArea( ) )

	endIf

	if lLoadDados
		aDadosNN0  := FormLoadGrid(oModelNN0) //carga padrão do model
	endIf

return aDadosNN0

/** {Protheus.doc} GrvModelo
Função que grava o modelo de dados após a confirmação

@param: 	oModel - Modelo de dados
@return:	.t. - sempre verdadeiro
@author: 	Equipe Agroindustria
@since: 	08/06/2010
@Uso: 		OGA010
*/
Static Function GrvModelo( oModel )
	Local nOperation 	:= oModel:GetOperation()
	Local oModelNN0	:= oModel:GetModel( "NN0UNICO" )
	Local oModelNJ0	:= oModel:GetModel( "NJ0UNICO" )
	Local aCposModel 	:= oModelNN0:GetStruct():GetFields()
	Local cCodent    	:= oModelNJ0:GetValue("NJ0_CODENT")
	Local nLinha		:= 0
	Local nx			:= 0
	Local nIdx			:= 0
	Local lGrava     	:= .F.
	Local lRetorno		:= .F.

	Begin Transaction
		If nOperation == MODEL_OPERATION_INSERT


			nLinha := oModelNN0:GetLine()
			For nX := 1 to oModelNN0:Length()
				oModelNN0:GoLine( nX )
				NN0->( dbSetOrder( 1 ) ) //NN0_FILIAL+NN0_CODENT+NN0_ITEM
				lGrava := NN0->( dbSeek( xFilial( "NN0" ) + cCodEnt + oModelNN0:GetValue("NN0_ITEM") ) )

				/*Verifica se deve fazer as alterações  -  se informado os campos de banco*/
				if (!empty(oModelNN0:GetValue("NN0_CODBCO")) .or. !empty(oModelNN0:GetValue("NN0_CODAGE")) .or. !empty(oModelNN0:GetValue("NN0_CODCTA"))) /*Gravação execauto*/ .or. ( oModelNN0:IsDeleted() .and. lGrava) /*delete*/

					RecLock("NN0", !lGrava )

					If oModelNN0:IsDeleted() .and. lGrava  //Foi deletado e existe no Banco Deleto do Banco
						NN0->( DbDelete())
						NN0->(MsUnLock())
						Loop
					EndIF

					for nIdx:=1 to len( aCposModel) Step 1
						NN0->&( acposmodel[ nIdx ,3 ] ) := oModelNN0:GetValue( acposmodel[ nIdx ,3 ] )
					nExt nIdx

					NN0->NN0_CODENT:= cCodEnt  // Abasteço a Entidade separado pq ela foi removida do modelo

					NN0->(MsUnLock())
				endif
			nExt nX

			oModelNN0:cleardata() // Limpa o Grid

		EndIF
		//--<< Fim    Tratamento Composição de Preço >>--

		If nOperation == MODEL_OPERATION_INSERT .Or. nOperation == MODEL_OPERATION_UPDATE 
			//PONTO DE ENTRADA 
			If (ExistBlock("OG010GRV"))
				lRetorno := ExecBlock("OG010GRV",.F.,.F., {oModel})  	    	
				If !lRetorno 
					Return (.f.)
				EndIf
			EndIf
		EndIf
		/*========== EXEMPLO PE OG010GRV 
		#Include 'Protheus.ch'

		User Function OG010GRV()
		Local lRetorno 	:= .T.
		Local aAreaAtu	:= GetArea()
		Local aAreaNJ0	:= NJ0->(GetArea())		//Entidades
		Local aAreaNN0  := NN0->(GetArea())		//Conta/Banco Entidades	
		Local oModel 	:= PARAMIXB[1] 			//Modelo do OGA010 
		Local oNJ0		:= oModel:GetModel( "NJ0UNICO" )
		Local oNN0		:= oModel:GetModel( "NN0UNICO" )

		If 	oNJ0:GetValue("NJ0_CLASSE") $ "1|2|3"
		MsgInfo("Classe igual a " + oNJ0:GetValue("NJ0_CLASSE") +".")
		EndIf

		RestArea( aAreaNJ0 )
		RestArea( aAreaNN0 )
		RestArea( aAreaAtu )
		Return(lRetorno) */

		//--GRAVA MODELO				
		FWFormCommit( oModel )


	End Transaction

Return( .t. )


/** {Protheus.doc} fVldCGCIE
Função que valida os campos de CNJP/CPF + IE, e retorna o cadastro de Fornecedor e Cliente associado.

@param: 	oView - Modelo de dados
@return:	.T. ou .F.
@author: 	Marlon Richard Trettin
@since: 	26/02/2015
@Uso: 		OGA010
*/
Static Function fVldCGCIE( oField )
	Local oModel	:= oField:GetModel()

	Local cCGC		:= oModel:GetValue( "NJ0UNICO", "NJ0_CGC" )
	Local cInscr	:= oModel:GetValue( "NJ0UNICO", "NJ0_INSCR" )

	If ! Empty( cCGC ) .Or. ! Empty( cInscr )

		// Verifica se existe Cliente com CNPJ/CPF + IE informado
		BeginSql Alias "QrySA1"
		Select * From %table:SA1% SA1
		Where SA1.A1_FILIAL = %xFilial:SA1%
		And SA1.A1_CGC    = %Exp:cCGC%
		And SA1.A1_INSCR  = %Exp:cInscr%
		And SA1.A1_MSBLQL <> '1'
		And SA1.%NotDel%
		EndSql
		QrySA1->( dbGoTop() )
		If .Not. QrySA1->( Eof() )
			oModel:SetValue("NJ0UNICO", "NJ0_CODCLI", QrySA1->( A1_COD ) )
			oModel:SetValue("NJ0UNICO", "NJ0_LOJCLI", QrySA1->( A1_LOJA ) )
			oModel:SetValue("NJ0UNICO", "NJ0_NOME"  , QrySA1->( A1_NOME ) )
			oModel:SetValue("NJ0UNICO", "NJ0_NOMLOJ", QrySA1->( A1_NREDUZ ) )
		Else
			If .Not. MsgYesNo(IIf(cPaisLoc = "PAR",STR0033,STR0019) + cCGC + " + " + cInscr + chr(13) + STR0029, STR0001) //'HELP'###"Cliente associado ao CNPJ/CPF + Inscrição Estadual não localizado no cadastro de Cliente (SA1): Deseja continuar?"
				QrySA1->( dbCloseArea( ) )
				Return( .F. )
			EndIf
		EndIf
		QrySA1->( dbCloseArea( ) )

		// Verifica se existe Fornecedor com CNPJ/CPF + IE informado
		BeginSql Alias "QrySA2"
		Select * From %table:SA2% SA2
		Where SA2.A2_FILIAL = %xFilial:SA2%
		And SA2.A2_CGC    = %Exp:cCGC%
		And SA2.A2_INSCR  = %Exp:cInscr%
		And SA2.A2_MSBLQL <> '1'
		And SA2.%NotDel%
		EndSql
		QrySA2->( dbGoTop() )
		If .Not. QrySA2->( Eof() )
			oModel:SetValue("NJ0UNICO", "NJ0_CODFOR", QrySA2->( A2_COD ) )
			oModel:SetValue("NJ0UNICO", "NJ0_LOJFOR", QrySA2->( A2_LOJA ) )
			oModel:SetValue("NJ0UNICO", "NJ0_NOME"  , QrySA2->( A2_NOME ) )
			oModel:SetValue("NJ0UNICO", "NJ0_NOMLOJ", QrySA2->( A2_NREDUZ ) )
		Else
			If .Not. MsgYesNo(IIf(cPaisLoc = "PAR",STR0034,STR0020) + cCGC + " + " + cInscr + chr(13) + STR0029,STR0001) //'HELP'###"Fornecedor associado ao CNPJ/CPF + Inscrição Estadual não localizado no cadastro de Fornecedor (SA2): Deseja continuar?"
				QrySA2->( dbCloseArea( ) )
				Return( .F. )
			EndIf
		EndIf
		QrySA2->( dbCloseArea( ) )
	EndIf
Return .T.