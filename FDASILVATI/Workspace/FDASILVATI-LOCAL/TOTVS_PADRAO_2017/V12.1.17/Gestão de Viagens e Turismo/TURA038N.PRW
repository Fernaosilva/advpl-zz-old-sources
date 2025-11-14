#INCLUDE 'TOTVS.CH'
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'TURA038N.CH'
#INCLUDE 'FILEIO.CH'
#DEFINE GRIDMAXLIN 99999

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TURA038N
Totalizador da Fatura por Iata
@author    Bruno Rosa
@version   1.00
@since     11/07/2017
/*/
//--------------------------------------------------------------------------------------------------------------------
Function TURA038N()
	
	FWExecView(STR0001, "TURA038N", MODEL_OPERATION_VIEW)
	
Return

//+----------------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Função responsável pela criação do modelo de dados.

@type 		Function
@author 	Bruno Rosa
@since 		11/07/2017
@version 	1.00
/*/
//+----------------------------------------------------------------------------------------
Static Function ModelDef()
	
	Local oModel   		:= MPFormModel():New('TURA038N')
	Local oStruG6H		:= FWFormStruct(1, 'G6H')
	//Local oStruG6I		:= FWFormStruct(1, 'G6I', {|cField| AllTrim(cField) $ 'G6I_ITEM,G6I_TIPOIT,G6I_BILHET,G6I_LOCALI,G6I_MOEDA,G6I_TARIFA,G6I_TAXAS,G6I_TAXADU,' + ;
	//																		  'G6I_VLRCOM,G6I_VLRINC,G6I_VLRREE,G6I_VLRLIQ,G6I_TPOPER,G6I_SITUAC,G6I_TPFOP,G6I_TXREE,' + ;
	//																		  'G6I_TXCCDU,G6I_IATA,G6I_LIQCAL'}, .F.)
	Local oStruIata		:= FWFormStruct(1, 'G6I', {|cField| AllTrim(cField) $ 'G6I_FATURA'})
	
	oStruIata:AddField( ; 				//  Ord. Tipo Desc.
		'IATA'						, ; // [01] C Titulo do campo
		'IATA'						, ; // [02] C ToolTip do campo
		'G6I_IATA' 					, ; // [03] C identificador (ID) do Field
		'C' 						, ; // [04] C Tipo do campo
		TamSX3("G6I_IATA")[1]		, ; // [05] N Tamanho do campo
		0 							, ; // [06] N Decimal do campo
		NIL							, ; // [07] B Code-block de validação do campo
		NIL 						, ; // [08] B Code-block de validação When do campo
		NIL 						, ; // [09] A Lista de valores permitido do campo
		NIL 						, ; // [10] L Indica se o campo tem preenchimento obrigatório
		NIL 						, ; // [11] B Code-block de inicializacao do campo
		NIL 						, ; // [12] L Indica se trata de um campo chave
		NIL 						, ; // [13] L Indica se o campo pode receber valor em uma operação de update.
		.T. 						) 	// [14] L Indica se o campo é virtual
	
	oStruIata:AddField( ; 				//  Ord. Tipo Desc.
		'Valor Liquido'				, ; // [01] C Titulo do campo
		'Valor Liquido'				, ; // [02] C ToolTip do campo
		'G6I_VLRLIQ' 				, ; // [03] C identificador (ID) do Field
		'N' 						, ; // [04] C Tipo do campo
		TamSX3("G6I_VLRLIQ")[1]		, ; // [05] N Tamanho do campo
		TamSX3("G6I_VLRLIQ")[2]		, ; // [06] N Decimal do campo
		NIL							, ; // [07] B Code-block de validação do campo
		NIL 						, ; // [08] B Code-block de validação When do campo
		NIL 						, ; // [09] A Lista de valores permitido do campo
		NIL 						, ; // [10] L Indica se o campo tem preenchimento obrigatório
		NIL 						, ; // [11] B Code-block de inicializacao do campo
		NIL 						, ; // [12] L Indica se trata de um campo chave
		NIL 						, ; // [13] L Indica se o campo pode receber valor em uma operação de update.
		.T. 						) 	// [14] L Indica se o campo é virtual
	
	//Model G6H_MASTER
	oModel:AddFields('G6H_MASTER',, oStruG6H)	
	oModel:GetModel ('G6H_MASTER'):SetDescription(STR0002)//Cabeçalho da Fatura
	
	//Model TMP_DETAIL
	oModel:AddGrid('TMP_DETAIL', 'G6H_MASTER', oStruIata, /*bLinePre*/, /*bLinePost*/, /*bPreVal*/, /*bPosVal*/,{||TA38NCalc()})
	oModel:GetModel ('TMP_DETAIL'):SetDescription(STR0003)//Totalizador por IATA
	oModel:SetRelation( 'TMP_DETAIL', { { 'G6I_FATURA', 'G6H_FATURA' } }, G6I->( IndexKey( 1 ) ) )
	
	//Model G6I_DETAIL
	//oModel:AddGrid('G6I_DETAIL', 'TMP_DETAIL', oStruG6I)
	//oModel:GetModel ('G6I_DETAIL'):SetDescription("Itens da Fatura")
	//oModel:SetRelation( 'G6I_DETAIL', { { 'G6I_FATURA', 'G6H_FATURA' }, {'G6I_IATA', 'G6I_IATA'} }, G6I->( IndexKey( 1 ) ) )

	oModel:SetPrimaryKey({})
				
Return oModel

//---------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
Rotina responsável pela criação do modelo de interface com o usuário.

@sample	ViewDef()
@return	oView: objeto do modelo de interface
@author 	Bruno Rosa
@since 		11/07/2017
@version 	1.00
/*/
//---------------------------------------------------------------------------------
Static Function ViewDef()
	
	Local oModel   		:= FWLoadModel('TURA038N')
	Local oStruG6H		:= FWFormStruct(2, 'G6H')
	//Local oStruG6I		:= FWFormStruct(2, 'G6I', {|cField| AllTrim(cField) $ 'G6I_ITEM,G6I_TIPOIT,G6I_BILHET,G6I_LOCALI,G6I_MOEDA,G6I_TARIFA,G6I_TAXAS,G6I_TAXADU,' + ;
	//																		  'G6I_VLRCOM,G6I_VLRINC,G6I_VLRREE,G6I_VLRLIQ,G6I_TPOPER,G6I_SITUAC,G6I_TPFOP,G6I_TXREE,' + ;
	//																		  'G6I_TXCCDU,G6I_IATA,G6I_LIQCAL'})
	Local oStruIata		:= FWFormStruct(2, 'G6I', {|cField| AllTrim(cField) $ ''})
	Local oView       	:= FWFormView():New()
	
	//oStruG6I:RemoveField('G6I_FATURA')
	
	oStruIata:AddField(   ; // Ord. Tipo Desc.
		"G6I_IATA" 		, ; // [01] C Nome do Campo
		"00"			, ; // [02] C Ordem
		"IATA"			, ; // [03] C Titulo do campo
		"IATA"			, ; // [04] C Descrição do campo
		NIL				, ; // [05] A Array com Help
		"C" 			, ; // [06] C Tipo do campo
		NIL				, ; // [07] C Picture
		NIL 			, ; // [08] B Bloco de Picture Var
		"" 				, ; // [09] C Consulta F3
		.F. 			, ; // [10] L Indica se o campo é editável
		NIL 			, ; // [11] C Pasta do campo
		NIL 			, ; // [12] C Agrupamento do campo
		NIL 			, ; // [13] A Lista de valores permitido do campo (Combo)
		NIL 			, ; // [14] N Tamanho Máximo da maior opção do combo
		NIL 			, ; // [15] C Inicializador de Browse
		.T. 			, ; // [16] L Indica se o campo é virtual
		NIL 			) 	// [17] C Picture Variável
		
	oStruIata:AddField(   	; // Ord. Tipo Desc.
		"G6I_VLRLIQ" 		, ; // [01] C Nome do Campo
		"01"				, ; // [02] C Ordem
		"Valor Liquido"		, ; // [03] C Titulo do campo
		"Valor Liquido"		, ; // [04] C Descrição do campo
		NIL					, ; // [05] A Array com Help
		"N" 				, ; // [06] C Tipo do campo
		"@E 999,999,999.99"	, ; // [07] C Picture
		NIL 				, ; // [08] B Bloco de Picture Var
		"" 					, ; // [09] C Consulta F3
		.F. 				, ; // [10] L Indica se o campo é editável
		NIL 				, ; // [11] C Pasta do campo
		NIL 				, ; // [12] C Agrupamento do campo
		NIL 				, ; // [13] A Lista de valores permitido do campo (Combo)
		NIL 				, ; // [14] N Tamanho Máximo da maior opção do combo
		NIL 				, ; // [15] C Inicializador de Browse
		.T. 				, ; // [16] L Indica se o campo é virtual
		NIL 				) 	// [17] C Picture Variável
	
	oStruIata:setProperty('G6I_IATA', MVC_VIEW_ORDEM, '00')
	
	oView:SetModel(oModel)
	
	oView:AddField( 'VIEW_G6H_MASTER' , oStruG6H   , 'G6H_MASTER' )
	oView:AddGrid ( 'VIEW_TMP_DETAIL' , oStruIata  , 'TMP_DETAIL' )
	//oView:AddGrid ( 'VIEW_G6I_DETAIL' , oStruG6I   , 'G6I_DETAIL' )
	
	//+--------------------------+
	//|Cabecalho Superior da Tela|
	//+--------------------------+
	oView:CreateHorizontalBox( 'SUPERIOR', 100)
	
	oView:CreateVerticalBox( 'SUPERIORESQ', 50, 'SUPERIOR' )
	oView:CreateVerticalBox( 'SUPERIORDIR', 50, 'SUPERIOR' )
	
	oView:SetOwnerView( 'VIEW_G6H_MASTER', 'SUPERIORESQ' )
	oView:SetOwnerView( 'VIEW_TMP_DETAIL', 'SUPERIORDIR' )
	
	oView:EnableTitleView( 'VIEW_G6H_MASTER', STR0004 )//DETALHES
	oView:EnableTitleView( 'VIEW_TMP_DETAIL', STR0005 )//IATA x TOTAL
	
	//+------------------------+
	//|Detalhe Inferior da Tela|
	//+------------------------+
	
	//oView:CreateHorizontalBox( 'INFERIOR', 50)
	
	//oView:SetOwnerView( 'VIEW_G6I_DETAIL', 'INFERIOR' )
	
	//oView:EnableTitleView( 'VIEW_G6I_DETAIL', 'ITENS x IATA' )	
	
	
Return oView

//--------------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} TA38NCalc
Função que faz o calculo de totalização do IATA
@author    Bruno Rosa
@version   1.00
@since     11/07/2017
/*/
//--------------------------------------------------------------------------------------------------------------------
Function TA38NCalc()
	
	Local oModel	 := FWModelActive()
	Local oModelG6I  := oModel:GetModel( 'G6IDETAIL' )
	Local nI         := 0
	Local nValItem   := 0
	Local aSaveLines := FWSaveRows() 
	Local nIata		 := 0
	Local nPos		 := 0
	Local aLista	 := {}
	Local aLoad		 := {}
					
	For nI := 1 To oModelG6I:Length()
		
		oModelG6I:GoLine( nI )
		
		If oModelG6I:GetValue('G6I_STATUS') <> '2'
		
			nIata := oModelG6I:GetValue('G6I_IATA')
			
			If oModelG6I:GetValue('G6I_TPOPER') == '2'  
				nValItem := (oModelG6I:GetValue('G6I_VLRLIQ')*-1)	//2-CRED
			Else
				nValItem := oModelG6I:GetValue('G6I_VLRLIQ')		//1-DEB
			EndIf
		
			//Verifica um item existente dentro do array
			nPos := AScan(aLista,{|x| x[2] == nIata })
			
			If nPos > 0  
				aLista[nPos, 3] += nValItem			
			Else
				//Insere um item no array
				AAdd(aLista, {'',nIata, nValItem})
			EndIf
			
		EndIf
		
	Next
	
	For nI := 1 To LEN(aLista)
		AAdd(aLoad, {0,aLista[nI]})
	Next
	
	FWRestRows( aSaveLines )

Return aLoad


