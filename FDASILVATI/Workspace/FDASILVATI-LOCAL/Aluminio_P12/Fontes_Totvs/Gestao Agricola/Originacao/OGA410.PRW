#INCLUDE "OGA410.CH"
#INCLUDE "protheus.ch"
#INCLUDE "fwmvcdef.ch"

/** {Protheus.doc} OGA410
Rotina para cadastro de Componentes de Preço


@param: 	Nil
@author: 	Marlon Richard Trettin
@since: 	13/10/2014
@Uso: 		SIGAAGR - Originação de Grãos
*/
Function OGA410()
	Local oMBrowse 	:= Nil
	Private lEdit 	:= .T.

	oMBrowse := FWMBrowse():New()
	oMBrowse:SetAlias( "NK7" )
	oMBrowse:SetDescription( STR0001 ) //"Componentes de Preço"
	oMBrowse:AddLegend( "NK7_ATIVO<>'N'", "GREEN",	STR0002 ) //"Ativo"
	oMBrowse:AddLegend( "NK7_ATIVO=='N'", "GRAY",	STR0003 ) //"Inativo"
	oMBrowse:DisableDetails()
	oMBrowse:Activate()
Return( )

/** {Protheus.doc} MenuDef
Função que retorna os itens para construção do menu da rotina

@param: 	Nil
@return:	aRotina - Array com os itens do menu
@author: 	Marlon Richard Trettin
@since: 	30/07/2014
@Uso: 		OGA410 - Componentes de Preço
*/
Static Function MenuDef()
	Local aRotina := {}

	aAdd( aRotina, { STR0004, "PesqBrw"       , 0, 1, 0, .T. } ) //"Pesquisar"
	aAdd( aRotina, { STR0005, "ViewDef.OGA410", 0, 2, 0, .T. } ) //"Visualizar"
	aAdd( aRotina, { STR0006, "ViewDef.OGA410", 0, 3, 0, .T. } ) //"Incluir"
	aAdd( aRotina, { STR0007, "ViewDef.OGA410", 0, 4, 0, .T. } ) //"Alterar"
	aAdd( aRotina, { STR0008, "ViewDef.OGA410", 0, 5, 0, .T. } ) //"Excluir"
	aAdd( aRotina, { STR0009, "ViewDef.OGA410", 0, 8, 0, .T. } ) //"Imprimir Lista"
	aAdd( aRotina, { STR0010, "ViewDef.OGA410", 0, 9, 0, .F. } ) //"Copiar"
Return( aRotina )


/** {Protheus.doc} ModelDef
Função que retorna o modelo padrao para a rotina
@param: 	Nil
@return:	oModel - Modelo de dados
@author: 	Marlon Richard Trettin
@since: 	30/07/2014
@Uso: 		OGA410 - Componentes de Preço
*/
Static Function ModelDef()
	Local oStruNK7	:= FWFormStruct( 1, "NK7" )
	Local oStruNK8	:= FWFormStruct( 1, "NK8" )
	Local oModel
	
	//Remove campo da tela
	oStruNK8:RemoveField( "NK8_CODCOM" )

	//Habilita ou Desabilita campo
	oStruNK7:SetProperty( "NK7_PRCMAR"  , MODEL_FIELD_WHEN  , {||OG410WHMAR(oModel)} )

	oModel:= MPFormModel():New( "OGA410", /*< bPre >*/, {| oModel | PosModelo( oModel ) }, /*< bCommit >*/, /*< bCancel >*/ )
	
	oModel:SetVldActivate( { |oMod| OGA410VLD( oMod ) } )
	oModel:SetDescription( STR0001 ) //"Componentes de Preço"

	oModel:AddFields( "NK7MASTER", /*cOwner*/, oStruNK7, , /*bPost*/, /*bLoad */ {|oMod, lCopy| OGA410LOAD(oMod, lCopy)}  )
	oModel:SetPrimaryKey( { "NK7_FILIAL", "NK7_CODCOM" } )
	oModel:GetModel( "NK7MASTER" ):SetDescription( STR0001 ) //"Componentes de Preço"
	 
	oModel:AddGrid( "NK8DETAIL", "NK7MASTER", oStruNK8, /*bLinePre*/, /*bLinePost*/{|oModelGrid| fValLinNK8(oModelGrid)} , /*bPre*/,  { |oMod| OGA410POST( oMod ) }/*bPost*/, /*bLoad*/ )
	oModel:GetModel( "NK8DETAIL" ):SetUniqueLine( { "NK8_ITEMCO" } )
	oModel:SetRelation( "NK8DETAIL", { { "NK8_FILIAL", "xFilial( 'NK8' )" }, { "NK8_CODCOM", "NK7_CODCOM" } }, NK8->( IndexKey( 1 ) ) )
	oModel:GetModel( "NK8DETAIL" ):SetDescription( STR0011 ) //"Produtos X Componentes"

Return( oModel )

/** {Protheus.doc} ViewDef
Função que retorna a view para o modelo padrao da rotina
@param: 	Nil
@return:	oView - View do modelo de dados
@author: 	Marlon Richard Trettin
@since: 	30/07/2014
@Uso: 		OGA410 - Componentes de Preço
*/
Static Function ViewDef()
	Local oStruNK7 := FWFormStruct( 2, "NK7" )
	Local oStruNK8 := FWFormStruct( 2, "NK8" )
	Local oModel   := FWLoadModel( "OGA410" )
	Local oView    := FWFormView():New()

	oStruNK8:RemoveField( "NK8_CODCOM" )

	oView:SetModel( oModel )

	oView:AddField( "VIEW_NK7", oStruNK7, "NK7MASTER" )

	oView:AddGrid( "VIEW_NK8", oStruNK8, "NK8DETAIL" )

	oView:AddIncrementField( "VIEW_NK8", "NK8_ITEMCO" )

	oView:CreateVerticallBox( "TELANOVA" , 100 )
	oView:CreateHorizontalBox( "SUPERIOR" , 40, "TELANOVA" )
	oView:CreateHorizontalBox( "INFERIOR" , 60, "TELANOVA" )

	oView:SetOwnerView( "VIEW_NK7", "SUPERIOR" )
	oView:SetOwnerView( "VIEW_NK8", "INFERIOR" )

	oView:EnableTitleView( "VIEW_NK7" )
	oView:EnableTitleView( "VIEW_NK8" )

	oView:SetCloseOnOk( {||.t.} )

	oView:SetFieldAction( 'NK7_UTILIZ'    , { |oView| FNk7Utiliz(oView)         } )

Return( oView )

/** {Protheus.doc} OGA410VLD
Função que valida a execução de operações de Alteração ou Exclusão.
@param: 	oModel
@return:	.T. ou .F.
@author: 	Marlon Richard Trettin
@since: 	30/07/2014
@Uso: 		OGA410 - Componentes de Preço
*/
Function OGA410VLD( oModel )
	Local nOpc := oModel:GetOperation()
	Local cAliasQry 	:= GetNextAlias()

	/* --- Exclusão  --- */
	// Só é possível excluir Componente não utilizado em nenhuma Fixação 
	If nOpc == MODEL_OPERATION_DELETE
	
		// Verifica se o componente não foi utilizado em nenhuma Fixação
		BeginSql Alias cAliasQry
			Select
			NKA.*
			From
			%Table:NKA% NKA
			Where
			NKA.%NotDel% And
			NKA.NKA_CODCOM = %exp:NK7->( NK7_CODCOM )%
		EndSql

		DbselectArea( cAliasQry )
		DbGoTop()
		If .Not. ( cAliasQry )->( Eof() )
			Help( ,, STR0012,, STR0013, 1, 0,) //"HELP"##"Não é permitido EXCLUIR componentes que já tenham sido utilizados em alguma Fixação de Preços. Caso não queira mais utilizar este componente, você deve colocá-lo como INATIVO."
			( cAliasQry )->( dbCloseArea() )
			Return( .F. )
		EndIf
		( cAliasQry )->( dbCloseArea() )
	EndIf
Return( .T. )

/** {Protheus.doc} ADMIAD
Bloco de código de pós-validação do submodelo. Equivale ao "TUDOOK".

@param: 	oModel
@return:	.T. ou .F.
@author: 	Marlon Richard Trettin
@since: 	30/07/2014
@Uso: 		OGA410 - Componentes de Preço
*/
Function OGA410POST( oModel )
	Local nOpc := oModel:GetOperation()
	// O sistema não deverá permitir associar mais de um componente de margem para o mesmo produto ou grupo de produtos.
	/* --- Exclusão  --- */
	// Só é possível excluir Componente não utilizado em nenhuma Fixação 
	If nOpc == MODEL_OPERATION_DELETE	
	// Verifica se o componente não foi utilizado em nenhuma Fixação
		DbSelectArea( "NKA" )
		DbSetOrder( 2 ) // NKA_FILIAL+NKA_CODCOM
		If DbSeek( xFilial( "NKA" ) + NK7->( NK7_CODCOM ) )
			Help( ,, STR0012,, STR0013, 1, 0,) //"HELP"##"Não é permitido EXCLUIR componentes que já tenham sido utilizados em alguma Fixação de Preços. Caso não queira mais utilizar este componente, você deve colocá-lo como INATIVO."
			Return( .F. )
		EndIf
	EndIf
Return( .T. )


/** {Protheus.doc} OGA410LOAD
Função de tratamento para carga dos dados para o formulário.

@param: 	oModel		Objeto de Model do MVC
			lCopy		.T. ou .F. = indica se está sendo efetuada a cópia de um registro ou não
@return:	aLoad 		:= {{},} // Array de retorno com os valores dos campos da tela (Ex.: { { '01', 'XXXXX', 999 }, Recno()} )
@author: 	Marlon Richard Trettin
@since: 	30/07/2014
@Uso: 		OGA410 - Componentes de Preço
*/
Function OGA410LOAD( oModel, lCopy )
	Local aLoad		:= {{},} // Array de retorno com os valores dos campos da tela (Ex.: { { '01', 'XXXXX', 999 }, Recno()} )
	Local aFieldsNK7	:= oModel:GetStruct():aFields
	Local nOpc			:= oModel:GetOperation()
	Local nX 			:= 0
	Local xValue
	Local cFieldsNotCopy := "NK7_CODCOM,NK7_ATIVO"

	For nX := 1 to Len( aFieldsNK7 )
	
	// Se campo VIRTUAL, ou campo pertence ao grupo de campos que não devem ser copiados
		If aFieldsNK7[nX][14] .Or. ( AllTrim( aFieldsNK7[nX][3] ) $ cFieldsNotCopy .And. ( lCopy .Or. nOpc == 3 ) )
			xValue := oModel:GetValue( aFieldsNK7[nX][3] )	// Inicializa com o padrão
		Else
			xValue := NK7->( &( aFieldsNK7[nX][3] ) ) 			// Inicializa com os dados da tabela
		EndIf

	// Adiciona o valor do campo no array aLoad	
		aAdd( aLoad[1], xValue )

	Next nX

	If nOpc == 3 .Or. lCopy 	// Se for Inclusão ou Cópia
		aLoad[2] := 0	 					// recno = 0
	Else
		aLoad[2] := NK7->( Recno() ) 	// pega o recno atual
	EndIf

Return aLoad

/*{Protheus.doc} fValLinNK8(oModelGrid, nLinha, cAcao, cCampo)
Rotina de Pos validação da linha do Grid NK8 (LinhaOk)

@author Emerson coelho
@param oModelGrid Modelo
@return lRet
@since 13/11/2014
@version 1.0
*/
Static Function fValLinNK8(oGridNK8)
	Local aSaveLines     := FWSaveRows()
	Local nCampos 		:= 0
	Local lRet				:= .t.
	Local nPosDiaIni := gdFieldPos('NK8_DIAINI', oGridNK8:aHeader )
	Local nPosMesIni := gdFieldPos('NK8_MESINI', oGridNK8:aHeader )
	Local nPosDiaFim := gdFieldPos('NK8_DIAFIM', oGridNK8:aHeader )
	Local nPosMesFim := gdFieldPos('NK8_MESFIM', oGridNK8:aHeader )
	Local cCposData	:= ''


//--<< Inicio Validação dos Campos Ref Data , Precso Garantir que os Quatro Campos Estão Preenchidos Ou os 4 Vazios >>-- 
	IF ( ! Empty(oGridNK8:GETVALUE('NK8_DIAINI')),nCampos+=1,)
	IF ( ! Empty(oGridNK8:GETVALUE('NK8_MESINI')),nCampos+=1,)
	IF ( ! Empty(oGridNK8:GETVALUE('NK8_DIAFIM')),nCampos+=1,)
	IF ( ! Empty(oGridNK8:GETVALUE('NK8_MESFIM')),nCampos+=1,)

	IF (nCampos > 0 .and. nCampos < 4 ) //Indica que os 4 Campos não estão preenchidos
		cCposData	+= "("
		cCposData	+=	oGridNK8:aHeader[nPosDiaIni,1] + ','
		cCposData	+= 	oGridNK8:aHeader[nPosMesIni,1] + ','
		cCposData	+=	oGridNK8:aHeader[nPosDiaFim,1] + ','
		cCposData	+=	oGridNK8:aHeader[nPosMesFim,1]
		cCposData	+= ')'
		Help( , , STR0012, , STR0014 + cCposData + STR0015 , 1, 0 ) //"AJUDA"###"OS CAMPOS"###CCPOSDATA###"nao estão preenchidos de forma correta"
		lRet := .f.
	EndIF
//--<< Fim    Validação dos Campos Ref Data , Precso Garantir que os Quatro Campos Estão Preenchidos Ou os 4 Vazios >>--
Return lRet

/*{Protheus.doc} fnK7Utiliz(oView)
Rotina de Ação Executada Pos validação do Campo NK7_UTILIZ

@author Emerson coelho
@param 	oVIEW
@return lRet
@since 	13/11/2014
@version 1.0
*/
Static Function fnK7Utiliz( oView )
	Local oModel     := FWModelActive()
	IF ! oModel:GetValue("NK7MASTER","NK7_UTILIZ" ) == 'M'
		oModel:SetValue("NK7MASTER","NK7_PRCMAR" , 0 )
	EndIF
	oView:Refresh()
Return

/** {Protheus.doc} sfValUti

@param:     oNJJ - Enchoice do modelo de dados
@return:    lRetorno - verdadeiro ou falso
@author:    Marlon Richard Trettin
@since:     24/01/2015
@Uso:       OGA250 - Romaneio
*/
Static Function OG410WHMAR(oModel)
    Local lRetorno  := .T.

    If oModel:GetValue("NK7MASTER","NK7_UTILIZ" ) == 'M'
    	lRetorno  := .T.
    Else
    	lRetorno  := .F.
    EndIf
Return( lRetorno )

/*{Protheus.doc} PosModelo
Função de pós-validação do modelo. 
A função recebe como parâmetro o objeto de Model e deve retornar um valor lógico. 
A função será invocada antes da persistência dos dados para validar o model. 
Se o retorno for verdadeiro e não houver nenhum submodelo inválido, será feita a gravação dos dados.
Se retornar falso, não será possível realizar a gravação e um erro será atribuído ao model, 
sendo necessário indicar a natureza do erro através da função Help.

@author 	ana.olegini
@since 		26/09/2016
@version 	1.0
@param 		oModel	, objeto, Modelo de Dados
@return 	lRetorno, lógico, Retorna .T. para verdadeiro e .F. para falso.
*/
Static Function PosModelo( oModel )
	Local lRetorno		:= .T.
	Local nOperation	:= oModel:GetOperation()
	Local cNk7Utiliz	:= oModel:GetValue("NK7MASTER","NK7_UTILIZ" )	//N=Normal;M=Margem
	Local cNk7GerFin	:= oModel:GetValue("NK7MASTER","NK7_GERFIN" )	//1=Nao;2=Compra;3=Venda;4=Ambos
	
	//--Se a operação do modelo for inclusão ou alteração
	If nOperation == MODEL_OPERATION_INSERT .Or. nOperation == MODEL_OPERATION_UPDATE
		//--Se a Utilização for igual a M=Margem .E. Gera Financeiro for diferente a 1=Não
		IF  cNk7Utiliz == 'M' .AND. cNk7GerFin != '1'
			//--Retorna Falso
			lRetorno := .F.
			//oModel:SetValue("NK7MASTER","NK7_GERFIN" , '1' )
			//--Mensagem de Erro na tela.
			oModel:GetModel():SetErrorMessage( , , oModel:GetId(), "", "", STR0016, STR0017, "", "")	//"Não foi possível confirmar o componente de preço."#"A Utilização do tipo Margem não permite Gerar Financeiro. Favor, ajustar o tipo de Utilização."
		EndIF
	EndIF
		
Return(lRetorno)
