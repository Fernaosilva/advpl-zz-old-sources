#Include "Totvs.ch"
#Include "FWMVCDef.ch"
#Include "FWEditPanel.ch"
#Include "Tura039h.ch"

Static oTblHeader	:= nil //Tabela temporária com os campos referente a pesquisa
Static oTblDetail	:= nil //Tabela temporária com os campos referente aos DR's encontrados

/*/{Protheus.doc} ModelDef
ModelDef para pesquisa de documentos de Reserva
@type function
@author Anderson Toledo
@since 24/03/2016
@version 1.0
/*/
Static Function ModelDef()
	Local oModel		:= MPFormModel():New( "TURA039H", /*bPreValidacao*/, /*bPosValidacao*/,{|| .T.}, /*bCancel*/ )

	Local oStructCab 	:= FWFormModelStruct():New()
	Local oStructDet 	:= FWFormModelStruct():New()

	TA039HCrTb()

	oStructCab:AddTable( oTblHeader:GetAlias(), , STR0001	, {|| oTblHeader:GetRealName() }) //"Inconsistência" 
	oStructDet:AddTable( oTblDetail:GetAlias(), , STR0002 	, {|| oTblDetail:GetRealName() }) //"Mensagens" 

	AddFldCab( oStructCab, 1 )
	AddFldDet( oStructDet, 1 )

	oModel:AddFields( "TMP_MASTER", /*cOwner*/, oStructCab )

	oModel:AddGrid( 	"TMP_DETAIL", "TMP_MASTER", oStructDet, /*bLinePre*/, /*bLinePost*/, /*bPre*/, /*bLinePost*/, /*bLoad*/)
	oModel:SetRelation( "TMP_DETAIL", { }, ( oTblDetail:GetAlias() )->( IndexKey( 1 ) ) )

	oModel:GetModel("TMP_DETAIL"):SetNoInsertLine(.T.)
	oModel:GetModel("TMP_DETAIL"):SetNoDeleteLine(.T.)

	
	oModel:SetDeActivate( {|| TA039HDestroy() } )
	oModel:SetPrimaryKey({})

Return oModel

/*/{Protheus.doc} ViewDef
ViewDef para pesquisa de documentos de Reserva
@type function
@author Anderson Toledo
@since 24/03/2016
@version 1.0
/*/
Static Function ViewDef()
	Local oModel   	:= FWLoadModel( "TURA039H" )
	Local oView		:= FWFormView():New()
	Local oStructDet 	:= FWFormViewStruct():New()

	oView:SetModel( oModel )

	AddFldDet( oStructDet, 2 )

	oView:AddGrid( "VIEW_TMPD", oStructDet, "TMP_DETAIL" )

	oView:CreateHorizontalBox( "INFERIOR"	, 100 )

	oView:SetOwnerView( "VIEW_TMPD"	, "INFERIOR" )

	oView:showInsertMsg( .F. )

Return oView

/*/{Protheus.doc} TA039HDestroy
Função para desalocar objetos instanciados
@type function
@author Anderson Toledo
@since 24/03/2016
@version 1.0
/*/
Function TA039HDestroy()


	//É necessário verificar se a chamada veio do botão 'Salvar' da tela apresentada no botão cancelar
	//fechando as tabelas temporárias somente na última chamada
	If !FwIsInCallStack( 'FwAlertExitPage' )
	
		//Verifica se o objeto FwTemporaryTable está instanciado
		If ValType( oTblHeader ) == "O"
			oTblHeader:Delete()
			FreeObj( oTblHeader )
		EndIf
	
		//Verifica se o objeto FwTemporaryTable está instanciado
		If ValType( oTblDetail ) == "O"
			oTblDetail:Delete()
			FreeObj( oTblDetail )
		EndIf

	EndIf

Return .T.



/*/{Protheus.doc} TA042ECrTb
Criação das tabelas temporárias
@type function
@author Anderson Toledo
@since 24/03/2016
@version 1.0
/*/
Static Function TA039HCrTb()
	Local aStruHeader	:= {}
	Local aStruDetail	:= {}
	Local aDetFields	:= { "G6I_ITEM", "G6I_NUMID", "G6I_IDITEM", "G6I_NUMSEQ" }
	
	Local nX	:= 0

	AAdd(aStruHeader,{"TMP_CONCIL"	,"C",TAMSX3('G6J_CONCIL')[1],TAMSX3('G6J_CONCIL')[2]})
	
	oTblHeader := FWTemporaryTable():New()

	oTblHeader:SetFields( aStruHeader )
	oTblHeader:AddIndex( "index1", {"TMP_CONCIL"} )
	oTblHeader:Create()

	SX3->( dbSetOrder(2) )
	For nX := 1 to len(aDetFields)
		If SX3->( dbSeek( aDetFields[nX] ) )
			AAdd(aStruDetail,{AllTrim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
		EndIf
	Next

	AAdd(aStruDetail,{'TMP_MSG','C',200,0})

	oTblDetail := FWTemporaryTable():New()

	oTblDetail:SetFields( aStruDetail )
	oTblDetail:AddIndex( "index1", {"G6I_ITEM"} )
	oTblDetail:Create()

Return


/*/{Protheus.doc} AddFldCab
Criação dos campos referente ao cabeçalho
@type function
@author Anderson Toledo
@since 24/03/2016
@version 1.0
/*/
Static Function AddFldCab( oStruct, nOpc )
	If nOpc == 1
		oStruct:AddField(	; 						// Ord. Tipo Desc.
							STR0003			,; // [01] C Titulo do campo //"Conciliação"
							STR0003		 	,; // [02] C ToolTip do campo //"Conciliação"
							"TMP_CONCIL" 		,; // [03] C identificador (ID) do Field
							"C"					,; // [04] C Tipo do campo
							TAMSX3('G6J_CONCIL')[1] 		,; // [05] N Tamanho do campo
							TAMSX3('G6J_CONCIL')[2] 		,; // [06] N Decimal do campo
							{|| .T.}			,; // [07] B Code-block de validação do campo
							NIL 				,; // [08] B Code-block de validação When do campo
							nil 				,; // [09] A Lista de valores permitido do campo //'1=Aereo'###'2=Terrestre'
							.F. 				,; // [10] L Indica se o campo tem preenchimento obrigatório
							nil 				,; // [11] B Code-block de inicializacao do campo
							NIL 				,; // [12] L Indica se trata de um campo chave
							NIL 				,; // [13] L Indica se o campo pode receber valor em uma operação de update.
							.T. ) 				   // [14] L Indica se o campo é virtual
		
	Else

		oStruct:AddField( ; // Ord. Tipo Desc.
							"TMP_XGRPPR" 		,; // [01] C Nome do Campo
							"01"				,; // [02] C Ordem
							STR0003 			,; // [03] C Titulo do campo //"Conciliação"
							STR0003		 	,; // [04] C Descrição do campo //"Conciliação"
							{} 					,; // [05] A Array com Help
							"C"			 		,; // [06] C Tipo do campo
							"@!" 				,; // [07] C Picture
							NIL 				,; // [08] B Bloco de Picture Var
							"" 					,; // [09] C Consulta F3
							.F. 				,; // [10] L Indica se o campo é editável
							NIL 				,; // [11] C Pasta do campo
							NIL 				,; // [12] C Agrupamento do campo
							NIL 				,; // [13] A Lista de valores permitido do campo (Combo) //'1=Aereo'###'2=Terrestre'
							NIL 				,; // [14] N Tamanho Máximo da maior opção do combo
							NIL 				,; // [15] C Inicializador de Browse
							.T. 				,; // [16] L Indica se o campo é virtual
							NIL ) 				// [17] C Picture Variável

							
	EndIf

Return


/*/{Protheus.doc} AddFldDet
Adiciona os campos referenes a detalhes no cabeçalho no model/view
@type function
@author Anderson Toledo
@since 09/11/2015
@version 12.1.7
/*/
Static Function AddFldDet( oStructDet, nOpc )
	Local aStruHis	:= ( oTblDetail:GetAlias() )->( dbStruct() )
	Local aFields		:= {}
	Local nX			:= 0

	SX3->( dbSetOrder(2) )

	//Adiciona os demais campos da tabela
	For nX := 1 to len( aStruHis )
		If SX3->( dbSeek( aStruHis[nX][1] ) )

			If nOpc == 1
				oStructDet:AddField( ; // Ord. Tipo Desc.
										X3Titulo() , ; // [01] C Titulo do campo
										"" 				, ; // [02] C ToolTip do campo
										AllTrim(SX3->X3_CAMPO) , ; // [03] C identificador (ID) do Field
										SX3->X3_TIPO 	, ; // [04] C Tipo do campo
										SX3->X3_TAMANHO 	, ; // [05] N Tamanho do campo
										SX3->X3_DECIMAL 	, ; // [06] N Decimal do campo
										NIL				, ; // [07] B Code-block de validação do campo
										NIL 			, ; // [08] B Code-block de validação When do campoz
										NIL 			, ; // [09] A Lista de valores permitido do campo
										NIL 			, ; // [10] L Indica se o campo tem preenchimento obrigatório
										NIL				, ; // [11] B Code-block de inicializacao do campo
										NIL 			, ; // [12] L Indica se trata de um campo chave
										.F. 			, ; // [13] L Indica se o campo pode receber valor em uma operação de update.
										.F. 			) // [14] L Indica se o campo é virtual


			ElseIf nOpc == 2
				If !Empty(X3CBOX())
					aCBox := Separa(X3CBOX(),";")
				Else
					aCBox := nil
				Endif
				
				oStructDet:AddField( ; // Ord. Tipo Desc.
										AllTrim(SX3->X3_CAMPO) 	, ; // [01] C Nome do Campo
										StrZero(nX, 2)			, ; // [02] C Ordem
										X3Titulo()	, ; // [03] C Titulo do campo
										X3Titulo()	, ; // [04] C Descrição do campo
										NIL			, ; // [05] A Array com Help
										SX3->X3_TIPO 		, ; // [06] C Tipo do campo
										SX3->X3_PICTURE	, ; // [07] C Picture
										NIL 			, ; // [08] B Bloco de Picture Var
										"" 				, ; // [09] C Consulta F3
										.F. 			, ; // [10] L Indica se o campo é editável
										NIL 			, ; // [11] C Pasta do campo
										NIL 			, ; // [12] C Agrupamento do campo
										aCBox			, ; // [13] A Lista de valores permitido do campo (Combo)
										NIL 			, ; // [14] N Tamanho Máximo da maior opção do combo
										NIL 			, ; // [15] C Inicializador de Browse
										.F. 			, ; // [16] L Indica se o campo é virtual
										NIL 			) 	// [17] C Picture Variável


			EndIf
		EndIf
	Next

	//Adiciona o campo OK
	If nOpc == 1

		oStructDet:AddField( ; // Ord. Tipo Desc.
								STR0004		, ; // [01] C Titulo do campo //"Mensagem"
								"" 				, ; // [02] C ToolTip do campo
								"TMP_MSG"		, ; // [03] C identificador (ID) do Field
								"C"				, ; // [04] C Tipo do campo
								200				, ; // [05] N Tamanho do campo
								0				, ; // [06] N Decimal do campo
								NIL				, ; // [07] B Code-block de validação do campo
								NIL 			, ; // [08] B Code-block de validação When do campoz
								NIL 			, ; // [09] A Lista de valores permitido do campo
								NIL 			, ; // [10] L Indica se o campo tem preenchimento obrigatório
								NIL				, ; // [11] B Code-block de inicializacao do campo
								NIL 			, ; // [12] L Indica se trata de um campo chave
								.T. 			, ; // [13] L Indica se o campo pode receber valor em uma operação de update.
								.T. 			) // [14] L Indica se o campo é virtual
		
	Else
		oStructDet:AddField( ; // Ord. Tipo Desc.
								"TMP_MSG" 	, ; // [01] C Nome do Campo
								StrZero(nX, 2)		, ; // [02] C Ordem
								STR0004	, ; // [03] C Titulo do campo//"Mensagem"
								STR0004	, ; // [04] C Descrição do campo //"Mensagem"
								NIL			, ; // [05] A Array com Help
								"C" 		, ; // [06] C Tipo do campo
								NIL			, ; // [07] C Picture
								NIL 		, ; // [08] B Bloco de Picture Var
								"" 			, ; // [09] C Consulta F3
								.T. 		, ; // [10] L Indica se o campo é editável
								NIL 		, ; // [11] C Pasta do campo
								NIL 		, ; // [12] C Agrupamento do campo
								NIL 		, ; // [13] A Lista de valores permitido do campo (Combo)
								NIL 		, ; // [14] N Tamanho Máximo da maior opção do combo
								NIL 		, ; // [15] C Inicializador de Browse
								.T. 		, ; // [16] L Indica se o campo é virtual
								NIL 		) 	// [17] C Picture Variável
	
	EndIf

Return