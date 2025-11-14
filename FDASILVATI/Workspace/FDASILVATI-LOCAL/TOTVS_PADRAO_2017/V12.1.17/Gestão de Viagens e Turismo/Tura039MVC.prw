#Include "TOTVS.CH"
#Include "FWMVCDEF.CH"
#Include "Tura039MVC.ch"

/*/{Protheus.doc} Tura39Conc
Função para conciliação aérea, utilizando model reduzido
@type function
@author Anderson Toledo
@since 04/08/2016
@version 1.0
/*/
Function Tura39Conc( nOpc )
	Local aButtons := {	{.F.,Nil },; 
				       	{.F.,Nil },; 
				       	{.F.,Nil },; 
				       	{.F.,Nil },; 
				       	{.F.,Nil },; 
				       	{.F.,Nil },; 
				       	{.T.,STR0001 },; 
				       	{.F.,Nil },; 
				       	{.F.,Nil },; 
				       	{.F.,Nil },; 
				       	{.F.,Nil },; 
				       	{.F.,Nil },; 
				       	{.F.,Nil },; 
				       	{.F.,Nil } } 
				       		 
	//A variavel aTpAcd é private por questão de performance, pois é utilizada na carga dos totalizadores da conciliação	//A variavel aTpAcd é private por questão de performance, pois é utilizada na carga dos totalizadores 
	//e é executada a cada load de linha via OnDemand  
	Private aTpAcd	:= TurTpAcd( 1, .T. )

	
	//As FWTemporaryTable são privates pois são usadas pelo ModelDef e ViewDef, não são utilizadas variáveis static
	//pelo alto consumo de memória
	Private oTmpTotG3R	:= nil
	Private oTmpTotG3Q	:= nil
	
	
	nOpc := IIF( nOpc == 1, MODEL_OPERATION_VIEW, MODEL_OPERATION_UPDATE )
	
	//Criação da tabela temporária
	oTmpTotG3R := FWTemporaryTable():New() 
	oTmpTotG3R:SetFields( T39ViewStruct( T39MVCFields(1) ) )
	oTmpTotG3R:AddIndex( "index1", {"G3R_FILIAL","G3R_NUMID", "G3R_IDITEM"} )
	oTmpTotG3R:Create()

	oTmpTotG3Q := FWTemporaryTable():New() 
	oTmpTotG3Q:SetFields( T39ViewStruct( T39MVCFields(2) ) )
	oTmpTotG3Q:AddIndex( "index1", {"G3Q_FILIAL","G3Q_NUMID", "G3Q_IDITEM"} )
	oTmpTotG3Q:Create()
		
	FWExecView(STR0002,"TURA039MVC",nOpc,,{|| .T.},,,aButtons)	//"Conciliação Aérea"
	
	oTmpTotG3R:Delete()
	oTmpTotG3Q:Delete()
	oTmpTotG3R := nil
	oTmpTotG3Q := nil
	
Return

/*/{Protheus.doc} ModelDef
Modelo de dados reduzido para conciliação aérea
@type function
@author Anderson Toledo
@since 04/08/2016
@version 1.0
/*/
Static Function ModelDef()
	Local lExistTot	:= Type( 'oTmpTotG3R' ) == 'O' .And. Type( 'oTmpTotG3Q' ) == 'O'
	Local oModel   	:= Nil
	Local oStruG6J 	:= FWFormStruct( 1, 'G6J', /*bAvalCampo*/, .F. )
	Local oStruG6I 	:= FWFormStruct( 1, 'G6I', /*bAvalCampo*/, .F. )
	Local oStruG3R 	:= FWFormStruct( 1, 'G3R', /*bAvalCampo*/, .F. ) 
	Local oStruG3Q 	:= FWFormStruct( 1, 'G3Q', /*bAvalCampo*/, .F. )
	Local oStrTotG3R:= FWFormModelStruct():New()
	Local oStrTotG3Q:= FWFormModelStruct():New()
	Local bLoadG6J	:= { |oModel| T39ViewLoadGrid( oModel, 0 ) }
	Local bLoadG3R	:= { |oGrid| T39ViewLoadGrid( oGrid, 1 ) }
	Local bLoadG3Q	:= { |oGrid| T39ViewLoadGrid( oGrid, 2 ) }
	
	If lExistTot
		//Criação da estrutura da tabela de totalizadores
		oStrTotG3R:AddTable( oTmpTotG3R:GetAlias(), , STR0003, {|| oTmpTotG3R:GetRealName() }) //"Total"
		oStrTotG3Q:AddTable( oTmpTotG3Q:GetAlias(), , STR0003, {|| oTmpTotG3Q:GetRealName() }) //"Total"
		
		T39MVCFld( oStrTotG3R, 1, 1 )
		T39MVCFld( oStrTotG3Q, 1, 2 )
	EndIf

	//Criação dos campos virtuais da G6I
	T39VtFldM( oStruG6I )
	oStruG6I:SetProperty('*'	 		, MODEL_FIELD_WHEN, {|| .F. } )
	oStruG6I:SetProperty('TMP_OK'		, MODEL_FIELD_WHEN, {|| .T. } )
	oStruG6I:SetProperty('G6I_SITUAC'	, MODEL_FIELD_WHEN, {|| .T. } )

	// Cria o objeto do Modelo de Dados
	oModel := MPFormModel():New('TURA039MVC', /*bPreValidacao*/, /*bPosValid*/, /*bCommit*/, /*bCancel*/ )
		
	// Adiciona a descricao do Modelo de Dados
	oModel:SetDescription( STR0002 ) //"Conciliação Aérea"

	// Adiciona ao modelo uma estrutura de formulário de edição por campo
	oModel:AddFields( 'G6J_MASTER', /*cOwner*/, oStruG6J, /*bPreValidacao*/, /*bPosValidacao*/, bLoadG6J )
	oModel:GetModel( 'G6J_MASTER' ):SetDescription( STR0002 ) //"Conciliação Aérea"
	oModel:GetModel('G6J_MASTER'):SetOnlyView(.T.)		
	oModel:GetModel('G6J_MASTER'):SetOnlyQuery(.T.)

	oModel:AddGrid( 'G6I_ITENS', 'G6J_MASTER', oStruG6I, /*bLinePre*/, /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*bLoad*/ )
	oModel:SetRelation( 'G6I_ITENS', {	{ 'G6I_FILIAL', 'xFilial( "G6I" )' 	} ,;
										{ 'G6I_CONCIL', 'G6J_CONCIL'        } } , G6I->( IndexKey( 7 ) ) )
	oModel:GetModel( 'G6I_ITENS' ):SetOptional(.T.)
	oModel:GetModel( 'G6I_ITENS' ):SetOnlyQuery(.T.)
	oModel:GetModel( 'G6I_ITENS' ):SetNoInsertLine(.T.)
	oModel:GetModel( 'G6I_ITENS' ):SetNoDeleteLine(.T.)
	oModel:GetModel( 'G6I_ITENS' ):SetDescription( STR0004 ) //"Itens da Fatura (Bilhetes)"


	//Documento de reserva
	oModel:AddGrid( 'G3R_ITENS', 	'G6I_ITENS', oStruG3R, /*bLinePre*/, /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*bLoad*/ )
	oModel:SetRelation( 'G3R_ITENS', {	{ 'G3R_FILCON' 	, 'G6I_FILIAL' 			} ,;
										{ 'G3R_CONCIL' 	, 'G6I_CONCIL'        	} ,;
										{ 'G3R_MSFIL'	, 'G6I_FILDR'			} ,;
										{ 'G3R_NUMID'	, 'G6I_NUMID'			} ,;
										{ 'G3R_IDITEM' 	, 'G6I_IDITEM'			} } ,G3R->( IndexKey( 2 ) ) )
	oModel:GetModel( 'G3R_ITENS' ):SetOptional(.T.)
	oModel:GetModel( 'G3R_ITENS' ):SetOnlyView(.T.)		
	oModel:GetModel( 'G3R_ITENS' ):SetOnlyQuery(.T.)
	oModel:GetModel( 'G3R_ITENS' ):SetDescription( STR0005 ) //"Documentos de Reserva"

	//Obrigatoriamente a G3Q_ITENS será somente para consulta, este modelo está ligado diretamente a G6I ao invés de G3R
	oModel:AddGrid( 'G3Q_ITENS'	, 	'G3R_ITENS', oStruG3Q, /*bLinePre*/, /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, /*bLoad*/ )
	oModel:SetRelation( 'G3Q_ITENS', {	{ 'G3Q_FILIAL', 'G6I_FILDR'  },;
										{ 'G3Q_NUMID' , 'G6I_NUMID'  },;
										{ 'G3Q_IDITEM', 'G6I_IDITEM' } }, G3Q->( IndexKey( 1 ) ) )
	oModel:GetModel( 'G3Q_ITENS' ):SetOptional( .T. )
	oModel:GetModel( 'G3Q_ITENS' ):SetOnlyView(.T.)		
	oModel:GetModel( 'G3Q_ITENS' ):SetOnlyQuery(.T.)

	If lExistTot
		oModel:AddGrid( 'TOTAL_ITENS_G3R', 	'G6I_ITENS', oStrTotG3R, /*bLinePre*/, /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, bLoadG3R )
		oModel:SetRelation( 'TOTAL_ITENS_G3R', {	{ 'G3R_FILCON' 	, 'G6I_FILIAL' 			} ,;
													{ 'G3R_CONCIL' 	, 'G6I_CONCIL'        	} ,;
													{ 'G3R_MSFIL'	, 'G6I_FILDR'			} ,;
													{ 'G3R_NUMID'	, 'G6I_NUMID'			} ,;
													{ 'G3R_IDITEM' 	, 'G6I_IDITEM'			} }, "G3R_FILIAL+G3R_NUMID+G3R_IDITEM" )
		oModel:GetModel( 'TOTAL_ITENS_G3R' ):SetOptional( .T. )
		oModel:GetModel( 'TOTAL_ITENS_G3R' ):SetNoInsertLine(.T.)
		oModel:GetModel( 'TOTAL_ITENS_G3R' ):SetNoDeleteLine(.T.)
		oModel:GetModel( 'TOTAL_ITENS_G3R' ):SetOnlyQuery(.T.)
		
		oModel:AddCalc( 'VLRLIQ_G3R', 'G6I_ITENS', 'TOTAL_ITENS_G3R', 'G3R_TARIFA', 'XXX_VLRLIQ', 'FORMULA',{||.T.} /*bCondition*/, /*bInitValue*/,STR0006 /*cTitle*/, ; //"Valor Líquido"
							{|oModel| 	oModel:GetValue("TOTAL_ITENS_G3R","G3R_TARIFA")	+;   
										oModel:GetValue("TOTAL_ITENS_G3R", "G3R_TAXA")	+;
										oModel:GetValue("TOTAL_ITENS_G3R","G3R_TXREE")	+;
										oModel:GetValue("TOTAL_ITENS_G3R","G3R_TAXADU")	+;
										oModel:GetValue("TOTAL_ITENS_G3R","G3R_VLCOMI")	+;
										oModel:GetValue("TOTAL_ITENS_G3R","G3R_VLINCE")	+;
										oModel:GetValue("TOTAL_ITENS_G3R","G3R_TXFORN")	} )
	
		//Por utilizar uma tabela temporária com o resultado de uma query, possui campos da G3Q e G3R
		oModel:AddGrid( 'TOTAL_ITENS_G3Q', 	'G6I_ITENS', oStrTotG3Q, /*bLinePre*/, /*bLinePost*/, /*bPreVal*/, /*bPosVal*/, bLoadG3Q )
		oModel:SetRelation( 'TOTAL_ITENS_G3Q', {	{ 'G3R_FILCON' 	, 'G6I_FILIAL' 			} ,;
													{ 'G3R_CONCIL' 	, 'G6I_CONCIL'        	} ,;
													{ 'G3R_MSFIL'	, 'G6I_FILDR'			} ,;
													{ 'G3Q_NUMID'	, 'G6I_NUMID'			} ,;
													{ 'G3Q_IDITEM' 	, 'G6I_IDITEM'			} }, "G3Q_FILIAL+G3Q_NUMID+G3Q_IDITEM" )
		oModel:GetModel( 'TOTAL_ITENS_G3Q' ):SetOptional( .T. )
		oModel:GetModel( 'TOTAL_ITENS_G3Q' ):SetNoInsertLine(.T.)
		oModel:GetModel( 'TOTAL_ITENS_G3Q' ):SetNoDeleteLine(.T.)
		oModel:GetModel( 'TOTAL_ITENS_G3Q' ):SetOnlyQuery(.T.)
	
		oModel:AddCalc( 'VLRLIQ_G3Q', 'G6I_ITENS', 'TOTAL_ITENS_G3Q', 'G3Q_TARIFA', 'XXX_VLRLIQ', 'FORMULA',{||.T.} /*bCondition*/, /*bInitValue*/,STR0006 /*cTitle*/, ; //"Valor Líquido"
							{|oModel| 	oModel:GetValue("TOTAL_ITENS_G3Q","G3Q_TARIFA")	+;   
										oModel:GetValue("TOTAL_ITENS_G3Q","G3Q_MARKUP")	+;
										oModel:GetValue("TOTAL_ITENS_G3Q","G3Q_TAXA")	+;
										oModel:GetValue("TOTAL_ITENS_G3Q","G3Q_EXTRA")	+;
										oModel:GetValue("TOTAL_ITENS_G3Q","G3Q_TAXADU")	+;
										oModel:GetValue("TOTAL_ITENS_G3Q","G3Q_DESC")	+;
										oModel:GetValue("TOTAL_ITENS_G3Q","G3Q_TAXAAG")	+;
										oModel:GetValue("TOTAL_ITENS_G3Q","G3Q_FEE")	+;
										oModel:GetValue("TOTAL_ITENS_G3Q","G3Q_REPASS")	} )
	EndIf
					
	oModel:SetOnDemand( .T. )
	
	oModel:SetVldActivate( {|oModel| Tura039Act( oModel ) } )
	
Return oModel

/*/{Protheus.doc} ViewDef
Visão reduzida para conciliação aérea
@type function
@author Anderson Toledo
@since 04/08/2016
@version 1.0
/*/
Static Function ViewDef()
	Local lExistTot	:= Type( 'oTmpTotG3R' ) == 'O' .And. Type( 'oTmpTotG3Q' ) == 'O'
	Local oStruG6J  := FWFormStruct( 2, 'G6J' )
	Local oStruG6I  := FWFormStruct( 2, 'G6I' )
	Local oStruG3R  := FWFormStruct( 2, 'G3R' )
	Local oStruG3Q  := FWFormStruct( 2, 'G3Q' )
	Local oStrTotG3R := FWFormViewStruct():New()
	Local oStrTotG3Q := FWFormViewStruct():New()
	Local oModel  		:= FWLoadModel( "TURA039MVC" )
	Local oStrCalcG3R 	:= Nil
	Local oStrCalcG3Q 	:= Nil
	Local oView	   := Nil

	//Criação dos campos virtuais da G6I
	T39VtFldV( oStruG6I )

	If lExistTot
		oStrCalcG3R 	:= FWCalcStruct( oModel:GetModel('VLRLIQ_G3R') )
		oStrCalcG3Q 	:= FWCalcStruct( oModel:GetModel('VLRLIQ_G3Q') )

		//Criação dos campos virtuais de totalizadores
		T39MVCFld( oStrTotG3R, 2, 1 )
		T39MVCFld( oStrTotG3Q, 2, 2 )
	EndIf
	
	TA41ViewOrder(oStruG3R,"TURA039MVC","G3R_ITENS")
	
	// Cria o objeto de View
	oView := FWFormView():New()

	// Define qual o Modelo de dados será utilizado
	oView:SetModel( oModel )

	oView:AddUserButton(STR0007,STR0007,{|oModel| Tur039Des(), Tur39Refresh() 	},,,{MODEL_OPERATION_INSERT ,MODEL_OPERATION_UPDATE}) //"Desassociar"###"Desassociar"
	oView:AddUserButton(STR0008,STR0008,{|oModel| Tur039Apr() 					},,,{MODEL_OPERATION_INSERT ,MODEL_OPERATION_UPDATE}) //"Aprovar/Desaprovar"###"Aprovar/Desaprovar"
	oView:AddUserButton(STR0009,STR0009,{|| T039VMrAll() 						},,,{MODEL_OPERATION_INSERT ,MODEL_OPERATION_UPDATE}) //"Marcar todos"###"Marcar todos"
	oView:AddUserButton(STR0010,STR0010,{|| T039AltRV(), Tur39Refresh() 		},,,{MODEL_OPERATION_INSERT ,MODEL_OPERATION_UPDATE}) //"Alterar RV"###"Alterar RV" 
	oView:AddUserButton(STR0011,STR0011,{|| T039VisRV() 						},,,{MODEL_OPERATION_VIEW, MODEL_OPERATION_INSERT, MODEL_OPERATION_UPDATE})//"Visualizar RV"###"Visualizar RV" 
	oView:AddUserButton(STR0012,STR0012,{|| TA39AltFOP(), Tur39Refresh() 		},,,{ MODEL_OPERATION_INSERT, MODEL_OPERATION_UPDATE}) //"Alt. FOP/Moeda"###"Alt. FOP/Moeda"
	oView:AddUserButton(STR0013,STR0013,{|| TA39CAlFOP(), Tur39Refresh() 		},,,{ MODEL_OPERATION_INSERT, MODEL_OPERATION_UPDATE}) //"Canc. Alt. FOP/Moeda"###"Canc. Alt. FOP/Moeda"
	
	oView:AddUserButton(STR0022,STR0022,{|| TURA039K(), Tur39Refresh() 			},,,{ MODEL_OPERATION_INSERT, MODEL_OPERATION_UPDATE}) //"Naturezas"###"Naturezas"
	oView:AddUserButton(STR0014,STR0014,{|| Tur039Leg() }) //"Legendas"###"Legendas"

	oView:AddField( 'VIEW_G6J', oStruG6J, 'G6J_MASTER' )

	oView:AddGrid(  'VIEW_G6I', oStruG6I, 'G6I_ITENS' )
	oView:EnableTitleView( "VIEW_G6I", STR0004) //"Itens da Fatura(Bilhetes)"

	oView:AddGrid( 'VIEW_G3R', oStruG3R, 'G3R_ITENS' )
	oView:EnableTitleView( "VIEW_G3R", STR0005 ) //"Documentos de Reserva"
		
	oView:AddGrid( 'VIEW_G3Q', oStruG3Q, 'G3Q_ITENS' )
	oView:EnableTitleView( "VIEW_G3Q", STR0023 ) //STR0023
	
	If lExistTot
		oView:AddGrid( 'VIEW_TOTAL_G3R', oStrTotG3R, 'TOTAL_ITENS_G3R' )
		oView:EnableTitleView( "VIEW_TOTAL_G3R", IIf(G6J->G6J_TIPO == '2',STR0028,STR0015) ) //"Totais"

		oView:AddField('VIEW_CALC_G3R' ,oStrCalcG3R, 'VLRLIQ_G3R')
		oView:EnableTitleView( "VIEW_CALC_G3R", STR0024 ) //"Fornecedor"
	
		oView:AddGrid( 'VIEW_TOTAL_G3Q', oStrTotG3Q, 'TOTAL_ITENS_G3Q' )
		oView:EnableTitleView( "VIEW_TOTAL_G3Q", IIf(G6J->G6J_TIPO == '2',STR0028,STR0015) ) //"Totais"
	
		oView:AddField('VIEW_CALC_G3Q' ,oStrCalcG3Q, 'VLRLIQ_G3Q')
		oView:EnableTitleView( "VIEW_CALC_G3Q", STR0025 ) //"Cliente"
	EndIf

	// Divisão Horizontal
	oView:CreateHorizontalBox( 'ALL',100 )
	oView:CreateFolder('FOLDER_ALL'	,'ALL')

	// Pastas
	oView:AddSheet('FOLDER_ALL', 'ABA_ALL_CABEC', STR0017	) //"Conciliação" 
	oView:AddSheet('FOLDER_ALL', 'ABA_ALL_ITENS', STR0018	) //"Itens Conciliação" 
	
	oView:CreateHorizontalBox( 'BOX_G6J'		, 100, , , 'FOLDER_ALL','ABA_ALL_CABEC'		)
	oView:CreateHorizontalBox( 'BOX_G6I'		, 040, , , 'FOLDER_ALL','ABA_ALL_ITENS'		)
	oView:CreateHorizontalBox( 'BOX_DOWN'		, 060, , , 'FOLDER_ALL','ABA_ALL_ITENS'		)
	
	oView:CreateVerticalBox('BOX_DOWN_RV'		, 100, 'BOX_DOWN', .F., 'FOLDER_ALL','ABA_ALL_ITENS')
	oView:CreateVerticalBox('BOX_DOWN_TOTAL'	, 150, 'BOX_DOWN', .T., 'FOLDER_ALL','ABA_ALL_ITENS')
	
	oView:CreateHorizontalBox( 'BOX_CALC_G3R', 50, 'BOX_DOWN_TOTAL', .F., 'FOLDER_ALL', 'ABA_ALL_ITENS' )
	oView:CreateHorizontalBox( 'BOX_CALC_G3Q', 50, 'BOX_DOWN_TOTAL', .F., 'FOLDER_ALL', 'ABA_ALL_ITENS' )
	
	
	oView:CreateFolder('FOLDER_RV', 'BOX_DOWN_RV')
	oView:AddSheet('FOLDER_RV','SHEET_G3R',STR0026) //'Documento de reserva'
	oView:CreateHorizontalBox( 'BOX_G3R'		, 060, , , 'FOLDER_RV','SHEET_G3R'		)
	oView:CreateHorizontalBox( 'BOX_TOTAL_G3R'	, 040, , , 'FOLDER_RV','SHEET_G3R'		)
	
	oView:AddSheet('FOLDER_RV','SHEET_G3Q',STR0027) //'Item de venda'
	oView:CreateHorizontalBox( 'BOX_G3Q'		, 060, , , 'FOLDER_RV','SHEET_G3Q'		)
	oView:CreateHorizontalBox( 'BOX_TOTAL_G3Q'	, 040, , , 'FOLDER_RV','SHEET_G3Q'		)
	
	oView:SetOwnerView( 'VIEW_G6J' 	, 'BOX_G6J' )
	oView:SetOwnerView( 'VIEW_G6I' 	, 'BOX_G6I' )
	oView:SetOwnerView( 'VIEW_G3R' 	, 'BOX_G3R' )
	
	
	oView:SetOwnerView( 'VIEW_G3Q' 	, 'BOX_G3Q' )
	
	
	If lExistTot
		oView:SetOwnerView( 'VIEW_TOTAL_G3R', 'BOX_TOTAL_G3R' )
		oView:SetOwnerView( 'VIEW_TOTAL_G3Q', 'BOX_TOTAL_G3Q' )
		
		oView:SetOwnerView( 'VIEW_CALC_G3R'	, 'BOX_CALC_G3R' )
		oView:SetOwnerView( 'VIEW_CALC_G3Q'	, 'BOX_CALC_G3Q' )
	
	EndIf
	
	oView:SetAfterViewActivate( {|| T39MVCActivate() } ) 
	oView:SetViewProperty("VIEW_G6I", "GRIDDOUBLECLICK", {{|oGrid,cField,nLineGrid,nLineModel| Ta039DbClk(oGrid,cField,nLineGrid,nLineModel)}})
	
Return oView


/*/{Protheus.doc} T39MVCActivate
Função para manipular o modelo, evitar mensagem que não houve alteração ao clicar no botão OK.
@type function
@author Anderson Toledo
@since 04/08/2016
@version 1.0
/*/
Static Function T39MVCActivate()
	Local oModel := FwModelActive()
	Local oView := FwViewActive()
	
	oView:SetModified(.T.)
	oModel:lModify := .T.
Return .T.

/*/{Protheus.doc} T39ViewStruct
Retorna a estrutura dos campos utilizados na tabela temporária de total
@type function
@author Anderson Toledo
@since 04/08/2016
@version 1.0
/*/
Static Function T39ViewStruct( aFields )
	Local aAux  := {}
	Local nX	:= 0

	SX3->( dbSetOrder(2) )
	For nX := 1 to len( aFields )
		If SX3->( dbSeek( aFields[nX][1] ) )
			AAdd(aAux,{AllTrim(SX3->X3_CAMPO),SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
		EndIf
	Next

Return aAux

/*/{Protheus.doc} T39MVCFld
Adiciona os campos da tabela temporária ao metadados do model e view
@type function
@author Anderson Toledo
@since 04/08/2016
@version 1.0
/*/
Static Function T39MVCFld( oStr, nOpc, nTipo )
	Local aCBox			:= {}
	Local aStruTotal	:= T39MVCFields( nTipo )
	Local nX			:= 0

	SX3->( dbSetOrder(2) )

	//Adiciona os demais campos da tabela
	For nX := 1 to len( aStruTotal )
		If (nOpc == 1 .Or. aStruTotal[nX][2]) .And. SX3->( dbSeek( aStruTotal[nX][1] ) )

			If nOpc == 1
				oStr:AddField( ; // Ord. Tipo Desc.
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
				
				oStr:AddField( ; // Ord. Tipo Desc.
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

Return

/*/{Protheus.doc} T39ViewLoadGrid
Função para a carga de dados da tabela temporária de totalizadores
@type function
@author Anderson Toledo
@since 04/08/2016
@version 1.0
/*/
Static Function T39ViewLoadGrid( oObj, nOpc )
	Local cAliasTMP	:= ''
	Local oModel 	:= nil
	Local oMdlAux	:= nil	
	
	If nOpc == 0
		T39TMPG3R(G6J->G6J_FILIAL, G6J->G6J_CONCIL)
		T39TMPG3Q(G6J->G6J_FILIAL, G6J->G6J_CONCIL)
		
		Return FWLoadByAlias(oObj, 'G6J', RetSqlName('G6J'),/*Recno*/,/*lCopy*/,.F.)
		
	ElseIf nOpc == 1
		cAliasTMP	:= oTmpTotG3R:GetAlias()
		oModel 		:= FwModelActive()
		oMdlAux		:= oModel:GetModel( 'G6I_ITENS' )	
			
		( cAliasTMP )->( dbSetOrder(1) )
		If (cAliasTMP)->( dbSeek( oMdlAux:GetValue( 'G6I_FILDR' ) + oMdlAux:GetValue( 'G6I_NUMID' ) + oMdlAux:GetValue( 'G6I_IDITEM' ) ) )
		
			Return 	{ { ( cAliasTMP )->( Recno() ),; 
						{ 	( cAliasTMP )->G3R_FILIAL	,;
						 	( cAliasTMP )->G3R_NUMID	,;
						 	( cAliasTMP )->G3R_IDITEM	,;
						 	( cAliasTMP )->G3R_DOC		,;
						 	( cAliasTMP )->G3R_TARIFA	,;
						 	( cAliasTMP )->G3R_TAXA		,;
						 	( cAliasTMP )->G3R_TXREE	,;
						 	( cAliasTMP )->G3R_TAXADU	,;
						 	( cAliasTMP )->G3R_VLCOMI	,;
						 	( cAliasTMP )->G3R_VLINCE	,;
						 	( cAliasTMP )->G3R_TXFORN 	};
					} }
		EndIf
	
	Else
		cAliasTMP	:= oTmpTotG3Q:GetAlias()
		oModel 		:= FwModelActive()
		oMdlAux		:= oModel:GetModel( 'G6I_ITENS' )	
		
		( cAliasTMP )->( dbSetOrder(1) )
		If (cAliasTMP)->( dbSeek( oMdlAux:GetValue( 'G6I_FILDR' ) + oMdlAux:GetValue( 'G6I_NUMID' ) + oMdlAux:GetValue( 'G6I_IDITEM' ) ) )
		
			Return 	{ { ( cAliasTMP )->( Recno() ),; 
						{ 	( cAliasTMP )->G3R_FILCON	,;
							( cAliasTMP )->G3R_CONCIL	,;
							( cAliasTMP )->G3R_MSFIL	,;
							( cAliasTMP )->G3Q_FILIAL	,;
							( cAliasTMP )->G3Q_NUMID	,;
							( cAliasTMP )->G3Q_IDITEM	,;
							( cAliasTMP )->G3Q_DOC		,;
							( cAliasTMP )->G3Q_TARIFA	,;
							( cAliasTMP )->G3Q_MARKUP	,;
							( cAliasTMP )->G3Q_PRCBAS	,;
							( cAliasTMP )->G3Q_TAXA		,;
							( cAliasTMP )->G3Q_EXTRA	,;
							( cAliasTMP )->G3Q_TAXADU	,;
							( cAliasTMP )->G3Q_VLRSER	,;
							( cAliasTMP )->G3Q_DESC		,;
							( cAliasTMP )->G3Q_PRECAG	,;
							( cAliasTMP )->G3Q_TAXAAG	,;
							( cAliasTMP )->G3Q_FEE		,;
							( cAliasTMP )->G3Q_REPASS 	};
					} }
		EndIf
		
	EndIf
	
Return {}

/*/{Protheus.doc} T39MVCFields
Retorna vetor com os campos do metadados: 
	posição[1] Nome do campo
	posição[2] Valor lógico que indica se o campo pertence a View
@type function
@author Anderson Toledo
@since 04/08/2016
@version 1.0
/*/
Static Function T39MVCFields( nOpc )
	Local aFields := {}

	If nOpc == 1
		aFields := 	{	{"G3R_FILIAL"	, .F.}	,;
						{"G3R_NUMID"	, .F.}	,; 
						{"G3R_IDITEM"	, .F.}	,;
						{"G3R_DOC"		, .T.} 	,;				
						{"G3R_TARIFA"	, .T.}	,;
						{"G3R_TAXA"		, .T.}	,;
						{"G3R_TXREE"	, .T.}	,;
						{"G3R_TAXADU"	, .T.}	,;
						{"G3R_VLCOMI"	, .T.}	,;
						{"G3R_VLINCE"	, .T.}	,;
						{"G3R_TXFORN"	, .T.} }
	
	Else
		aFields := 	{	{"G3R_FILCON"	, .F.}	,;
						{"G3R_CONCIL"	, .F.}	,;
						{"G3R_MSFIL"	, .F.}	,;
						{"G3Q_FILIAL"	, .F.}	,;
						{"G3Q_NUMID"	, .F.}	,; 
						{"G3Q_IDITEM"	, .F.}	,;
						{"G3Q_DOC"		, .T.} 	,;				
						{"G3Q_TARIFA"	, .T.}	,;
						{"G3Q_MARKUP"	, .T.}	,;
						{"G3Q_PRCBAS"	, .T.}	,;
						{"G3Q_TAXA"		, .T.}	,;
						{"G3Q_EXTRA"	, .T.}	,;
						{"G3Q_TAXADU"	, .T.}	,;
						{"G3Q_VLRSER"	, .T.} 	,;
						{"G3Q_DESC"		, .T.} 	,; 
						{"G3Q_PRECAG"	, .T.} 	,; 
						{"G3Q_TAXAAG"	, .T.} 	,;
						{"G3Q_FEE"		, .T.} 	,;
						{"G3Q_REPASS"	, .T.} 	}
	EndIf					
	
Return aFields

/*/{Protheus.doc} T39SQLAC
Função para totalizar os itens de acordo com a classificação
@type function
@author Anderson Toledo
@since 04/08/2016
@version 1.0
/*/
Static Function T39SQLAC( cField, cTpAcd  )
	Local cAux 		:= ''
	Local cSqlAcd		:= "' '"
	Local nPos			:= 0
	
	If !Empty( cTpAcd )
		nPos := aScan( aTpAcd, {|x| x[1] == cTpAcd } )
	
		If nPos > 0
			cSqlAcd := aTpAcd[nPos][2]
		EndIf
		
		If G6J->G6J_TIPO == '2'
			cAux := 	"SUM( ( CASE " 
			cAux += 			"WHEN G4C_PAGREC = '2' AND G4C_CLASS IN (" + cSqlAcd + ") THEN " + cField + " "
			cAux += 			"WHEN G4C_PAGREC = '1' AND G4C_CLASS IN (" + cSqlAcd + ") THEN " + cField + " * -1 "
			cAux += 			"ELSE 0 "
			cAux += 			"END ) ) "
		Else
			cAux := 	"SUM( ( CASE " 
			cAux += 			"WHEN G4C_PAGREC = '2' AND G4C_CLASS IN (" + cSqlAcd + ") THEN " + cField + " * -1"
			cAux += 			"WHEN G4C_PAGREC = '1' AND G4C_CLASS IN (" + cSqlAcd + ") THEN " + cField + " "
			cAux += 			"ELSE 0 "
			cAux += 			"END ) ) "
		EndIf
					
	Else
		If cField == "G4C_TXRORI" 
			cAux := 	"SUM( ( CASE " 
			cAux += 			"WHEN (G4C_OPERAC = '2' AND G4C_PAGREC = '1') OR (G4C_OPERAC <> '2' AND G4C_PAGREC = '2') THEN " + cField + " "
			cAux += 			"ELSE " + cField + " * -1 "
			cAux += 			"END ) ) "	
		Else
			cAux := 	"SUM( ( CASE " 
			cAux += 			"WHEN (G4C_OPERAC = '2' AND G4C_PAGREC = '1') OR (G4C_OPERAC <> '2' AND G4C_PAGREC = '2') THEN " + cField + " * -1 "
			cAux += 			"ELSE " + cField + " "
			cAux += 			"END ) ) "	
		EndIf
	EndIf
	
Return cAux


/*/{Protheus.doc} T39VtFldM
Função para criação dos campos virtuais referente ao Model
@type function
@author Anderson Toledo
@since 10/08/2016
@version 1.0
/*/
Static Function T39VtFldM( oStruG6I )
	Local aAux	:= {}

	oStruG6I:AddField( ; // Ord. Tipo Desc.
						""			, ; // [01] C Titulo do campo
						"" 			, ; // [02] C ToolTip do campo
						"TMP_OK"	, ; // [03] C identificador (ID) do Field
						"L"			, ; // [04] C Tipo do campo
						1			, ; // [05] N Tamanho do campo
						0			, ; // [06] N Decimal do campo
						NIL			, ; // [07] B Code-block de validação do campo
						NIL 		, ; // [08] B Code-block de validação When do campoz
						NIL 		, ; // [09] A Lista de valores permitido do campo
						NIL 		, ; // [10] L Indica se o campo tem preenchimento obrigatório
						NIL			, ; // [11] B Code-block de inicializacao do campo
						.F. 		, ; // [12] L Indica se trata de um campo chave
						.F. 		, ; // [13] L Indica se o campo pode receber valor em uma operação de update.
						.F. 		) // [14] L Indica se o campo é virtual

	oStruG6I:AddField( ;
						"" 				, ; // [01] C Titulo do campo
						"" 				, ; // [02] C ToolTip do campo
						"G6I_LEGASS" 	, ; // [03] C identificador (ID) do Field
						"BT" 			, ; // [04] C Tipo do campo
						1 				, ; // [05] N Tamanho do campo
						0 				, ; // [06] N Decimal do campo
						{|| .T. }		, ; // [07] B Code-block de validação do campo
						NIL 			, ; // [08] B Code-block de validação When do campoz
						NIL 			, ; // [09] A Lista de valores permitido do campo
						.F. 			, ; // [10] L Indica se o campo tem preenchimento obrigatório
						{|| IIF( G6I->G6I_SITUAC == '1', 'BR_VERMELHO' , IIF(G6I->G6I_SITUAC == '2', 'BR_AMARELO', IIF(G6I->G6I_SITUAC $ '45', 'BR_LARANJA', 'BR_VERDE' ) ) ) }, ;
						NIL 			, ; // [12] L Indica se trata de um campo chave
						.T. 			, ; // [13] L Indica se o campo pode receber valor em uma operação de update.
						.T. 			) // [14] L Indica se o campo é virtual

Return


/*/{Protheus.doc} T39VtFldV
Função para criação dos campos virtuais referente a View
@type function
@author Anderson Toledo
@since 10/08/2016
@version 1.0
/*/
Static Function T39VtFldV( oStruG6I )

	oStruG6I:AddField( ; // Ord. Tipo Desc.
						"TMP_OK" 	, ; // [01] C Nome do Campo
						"00"		, ; // [02] C Ordem
						""			, ; // [03] C Titulo do campo
						""	, 		; // [04] C Descrição do campo
						NIL			, ; // [05] A Array com Help
						"L" 		, ; // [06] C Tipo do campo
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

	oStruG6I:AddField( ;
						"G6I_LEGASS" 	, ; // [01] C Nome do Campo
						"01" 			, ; // [02] C Ordem
						"" 				, ; // [03] C Titulo do campo
						""				, ; // [04] C Descrição do campo
						{}				, ; // [05] A Array com Help
						"BT" 			, ; // [06] C Tipo do campo
						"" 				, ; // [07] C Picture
						NIL 			, ; // [08] B Bloco de Picture Var
						NIL 			, ; // [09] C Consulta F3
						.F. 			, ; // [10] L Indica se o campo é editável
						"" 				, ; // [11] C Pasta do campo
						NIL 			, ; // [12] C Agrupamento do campo
						NIL 			, ; // [13] A Lista de valores permitido do caadampo (Combo)
						NIL 			, ; // [14] N Tamanho Máximo da maior opção do combo
						NIL 			, ; // [15] C Inicializador de Browse
						.T. 			, ; // [16] L Indica se o campo é virtual
						NIL 			) 	// [17] C Picture Variável

Return

/*/{Protheus.doc} Ta039DbClk
Função para visualizar as legendas quando clicado com duplo click no campo de legenda
@type function
@author Jacomo Lisa 
@since 19/01/2017
@version 1.0
/*/
Static Function Ta039DbClk(oGrid,cField,nLineGrid,nLineModel)

	If cField == "G6I_LEGASS"
		Tur039Leg()
	ElseIf cField == "G6I_BILHET" .Or. cField == "G6I_LOCALI"	
		CopyToClipboard( oGrid:GetModel():GetValue( cField ) )
	Endif
Return .T. 



Function Tur39Refresh()
	Local oModel := FwModelActive()
	Local oView	 := FwViewActive()

	oModel:DeActivate()
	oModel:Activate()
				
	oView:Refresh()

Return 

/*/{Protheus.doc} Tura039Act
Seta como alterado o model para quando clicar no botão fechar não tenha problema
caso não tenha alterado nada na tela.
@type Function
@author Anderson Toledo
@since 29/01/2016
@version 12.1.7
/*/
Function Tura039Act(oModel)
	Local nOperation := oModel:GetOperation()
	Local lRet	 := .T.

	If nOperation == MODEL_OPERATION_UPDATE

		If G6J->G6J_EFETIV == "1" .And. !FwIsInCallStack( "TA039DEfe" )
			TurHelp(STR0019,STR0021,"TURMVCACT1") //"Conciliação já efetivada, alteração não permitida."###"Estorne a efetivação para prosseguir."
			lRet := .F.
		Else
			oModel:lModify := .T.
		EndIf

	ElseIf nOperation == MODEL_OPERATION_DELETE

		If G6J->G6J_EFETIV = "1"
			TurHelp(STR0020,STR0021,"TURMVCACT2") //"Conciliação já efetivada, exclusão não permitida."###"Estorne a efetivação para prosseguir."
			lRet := .F.
		EndIf
	EndIf

Return lRet

/*/{Protheus.doc} T39TMPG3R
Função para adicionar informações na tabela temporária referente aos totais do documento de reserva
@type Function
@author Anderson Toledo
@since 10/10/2017
@version 12.1.7
/*/
Function T39TMPG3R( cFilCon, cConcil )
	Local cSts := ''
	
	( oTmpTotG3R:GetAlias() )->( __dbZap() )
	
	cSts := "INSERT INTO " + oTmpTotG3R:GetRealName() + " ( G3R_FILIAL, G3R_NUMID, G3R_IDITEM, G3R_DOC, G3R_TARIFA, G3R_TAXA, G3R_TXREE, G3R_TAXADU, G3R_VLCOMI, G3R_VLINCE, G3R_TXFORN )"
	cSts += 	" SELECT G3R_FILIAL," 
	cSts += 			" G3R_NUMID," 
	cSts += 			" G3R_IDITEM," 
	cSts += 			" G3R_DOC,"  
	cSts +=				T39SQLAC( 'G4C_TARIFA', ''  ) + ","
	cSts +=				T39SQLAC( '( G4C_TAXA + G4C_EXTRA )', ''  ) + ","
	cSts +=				T39SQLAC( 'G4C_TXRORI', ''  ) 	+ ","
	cSts +=				T39SQLAC( 'G4C_VALOR', "G3Q_TAXADU" ) + ","
	cSts +=				T39SQLAC( 'G4C_VALOR', "G3R_VLCOMI" ) + ","
	cSts +=				T39SQLAC( 'G4C_VALOR', "G3R_VLINCE" ) + ","
	cSts +=				T39SQLAC( 'G4C_VALOR', "G3R_TXFORN" ) + " "
	cSts += 		" FROM "+ RetSqlName( 'G3R' ) +" G3R"
	cSts += 			" INNER JOIN "+ RetSqlName( 'G6I' ) +" G6I "
	cSts += 			" ON G6I_CONCIL = G3R_CONCIL"
	cSts += 				" AND G6I_FILIAL = G3R_FILCON"
	cSts += 				" AND G6I_NUMID = G3R_NUMID"
	cSts += 				" AND G6I_IDITEM = G3R_IDITEM"
	cSts += 				" AND G6I.D_E_L_E_T_ = ' '"
	cSts +=			" INNER JOIN "+ RetSqlName( 'G4C' ) +" G4C"
	cSts +=				" ON G4C_FILIAL = G3R_FILIAL AND G4C_NUMID = G3R_NUMID"
	cSts +=					" AND G4C_IDITEM = G3R_IDITEM"
	cSts +=				 	" AND G4C_NUMSEQ = G3R_NUMSEQ"
	cSts +=				 	" AND ( (G4C_CODIGO = G3R_FORREP AND G4C_LOJA = G3R_LOJREP) "
	cSts +=				 		" OR (G4C_CODIGO = G3R_FORNEC AND G4C_LOJA = G3R_LOJA) ) "
	cSts += 				" AND ( G4C_STATUS = '1' OR G4C_TPCONC = '3' )"
	cSts += 				" AND G4C_CODAPU = ' '"
	cSts += 				" AND G4C_CLIFOR = '2'"
	cSts +=				 	" AND G4C.D_E_L_E_T_ = ' '"
	cSts += 		" WHERE G3R_CONCIL = '"+ cConcil +"'"
	cSts += 			" AND G3R_FILCON = '"+ cFilCon +"'"
	cSts += 			" AND G3R.D_E_L_E_T_ = ' '"
	cSts +=			" GROUP BY  G3R_FILIAL, G3R_NUMID, G3R_IDITEM, G3R_DOC "
	
Return TcSqlExec( cSts ) > 0

/*/{Protheus.doc} T39TMPG3Q
Função para adicionar informações na tabela temporária referente aos totais do item de venda
@type Function
@author Anderson Toledo
@since 10/10/2017
@version 12.1.7
/*/
Function T39TMPG3Q( cFilCon, cConcil )
	Local cSts := ''
	
	( oTmpTotG3Q:GetAlias() )->( __dbZap() )
		
	//Campos de somatória
	//G3Q_PRCBAS - Taxa Agência
	//G3Q_VLRSER - Valor de serviço
	//G3Q_PRECAG - Preço Agência
		
	//Na fórmula de campos de somátória, todos os valores são somados pois os campos de abatimento já estão com valor negativo	
	cSts := "INSERT INTO " + oTmpTotG3Q:GetRealName() + " ( G3R_FILCON,G3R_CONCIL,G3R_MSFIL,G3Q_FILIAL,G3Q_NUMID,G3Q_IDITEM,G3Q_DOC,G3Q_TARIFA,G3Q_MARKUP,G3Q_PRCBAS,G3Q_TAXA,G3Q_EXTRA,G3Q_TAXADU,G3Q_VLRSER,G3Q_DESC,G3Q_PRECAG,G3Q_TAXAAG,G3Q_FEE,G3Q_REPASS )"
	cSts += 	" SELECT G3R_FILCON,"
	cSts += 			" G3R_CONCIL,"
	cSts += 			" G3R_MSFIL,"
	cSts += 			" G3Q_FILIAL,"
	cSts += 			" G3Q_NUMID,"
	cSts += 			" G3Q_IDITEM,"
	cSts += 			" G3Q_DOC,"
	cSts += 			" G3Q_TARIFA,"
	cSts += 			" G3Q_MARKUP,"
	cSts += 			" (G3Q_TARIFA + G3Q_MARKUP) G3Q_PRCBAS,"
	cSts += 			" G3Q_TAXA,"
	cSts += 			" G3Q_EXTRA,"
	cSts += 			" G3Q_TAXADU,"
	cSts += 			" (G3Q_TARIFA + G3Q_MARKUP + G3Q_TAXA + G3Q_EXTRA + G3Q_TAXADU ) G3Q_VLRSER,"
	cSts += 			" G3Q_DESC,"
	cSts += 			" (G3Q_TARIFA + G3Q_MARKUP + G3Q_TAXA + G3Q_EXTRA + G3Q_TAXADU + G3Q_DESC) G3Q_PRECAG,"
	cSts += 			" G3Q_TAXAAG,"
	cSts += 			" G3Q_FEE,"
	cSts += 			" G3Q_REPASS"
	cSts +=			" FROM ( "
	cSts +=	 				" SELECT G3R_FILCON,"
	cSts += 						" G3R_CONCIL,"
	cSts += 						" G3R_MSFIL,"
	cSts += 						" G3Q_FILIAL,"
	cSts += 						" G3Q_NUMID,"
	cSts += 						" G3Q_IDITEM,"
	cSts += 						" G3Q_DOC,"
	cSts += 						T39SQLAC( 'G4C_TARIFA'	, ""  ) 			+ " G3Q_TARIFA,"
	cSts += 						T39SQLAC( 'G4C_VALOR'	, "G3Q_MARKUP"  ) 	+ " G3Q_MARKUP,"
	cSts += 						T39SQLAC( 'G4C_TAXA'	, ""  ) 			+ " G3Q_TAXA,"
	cSts += 						T39SQLAC( 'G4C_EXTRA'	, ""  ) 			+ " G3Q_EXTRA,"
	cSts += 						T39SQLAC( 'G4C_VALOR'	, "G3Q_TAXADU"  ) 	+ " G3Q_TAXADU,"
	cSts += 						T39SQLAC( 'G4C_VALOR'	, "G3Q_DESC"  ) 	+ " G3Q_DESC,"
	cSts += 						T39SQLAC( 'G4C_VALOR'	, "G3Q_TAXAAG"  ) 	+ " G3Q_TAXAAG,"
	cSts += 						T39SQLAC( 'G4C_VALOR'	, "G3Q_FEE" ) 		+ " G3Q_FEE,"
	cSts += 						T39SQLAC( 'G4C_VALOR'	, "G3Q_REPASS" ) 	+ " G3Q_REPASS"
	cSts += 					" FROM " + RetSqlName( 'G3R' ) + " G3R"
	cSts += 					" INNER JOIN "+ RetSqlName( 'G6I' ) +" G6I "
	cSts += 						" ON G6I_CONCIL = G3R_CONCIL"
	cSts += 							" AND G6I_FILIAL = G3R_FILCON"
	cSts += 							" AND G6I_NUMID = G3R_NUMID"
	cSts += 							" AND G6I_IDITEM = G3R_IDITEM"
	cSts += 							" AND G6I.D_E_L_E_T_ = ' '"
	cSts +=						" INNER JOIN " + RetSqlName( 'G3Q' ) + " G3Q"
	cSts +=							" ON G3Q_FILIAL = G3R_FILIAL"
	cSts +=								" AND G3Q_NUMID = G3R_NUMID"
	cSts +=								" AND G3Q_IDITEM = G3R_IDITEM"
	cSts +=								" AND G3Q_NUMSEQ = G3R_NUMSEQ"
	cSts +=								" AND G3Q.D_E_L_E_T_ = ' '"
	cSts +=						" INNER JOIN "+ RetSqlName( 'G4C' ) +" G4C"
	cSts +=							" ON G4C_FILIAL=G3Q_FILIAL AND G4C_NUMID = G3Q_NUMID"
	cSts +=								" AND G4C_IDITEM = G3Q_IDITEM"
	cSts +=				 				" AND G4C_NUMSEQ = G3Q_NUMSEQ"
	cSts += 							" AND G4C_CLIFOR = '1'"
	cSts +=				 				" AND G4C.D_E_L_E_T_ = ' '"
	cSts += 					" WHERE G3R_CONCIL = '"+ cConcil +"'"
	cSts += 						" AND G3R_FILCON = '"+ cFilCon +"'"
	cSts += 						" AND G3R.D_E_L_E_T_ = ' '"
	cSts +=						" GROUP BY  G3R_FILCON,G3R_CONCIL,G3R_MSFIL,G3Q_FILIAL,G3Q_NUMID,G3Q_IDITEM,G3Q_DOC "
	cSts +=		" ) TRB"
	
Return TcSqlExec( cSts ) > 0

