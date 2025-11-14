#Include "Protheus.ch"
#Include "FWMVCDEF.CH"
#Include "TMSA055.CH"

#DEFINE CRLF Chr(13)+Chr(10)


/*/-----------------------------------------------------------
{Protheus.doc} TMSA055()
Cadastro de Etiquetas

Uso: SIGATMS

@sample
//TMSA055()                                                                                      

@author Paulo Henrique Correa Cardoso	
@since 21/11/2014
@version 1.0
-----------------------------------------------------------/*/
Function TMSA055()
Local oBrowse 	:= Nil			// Recebe o objeto do Browse

Private aRotina	:= MenuDef()


oBrowse := FWMBrowse():New() 
oBrowse:SetAlias('DDR') 
oBrowse:SetDescription(STR0001)	// "Cadastro de Etiquetas"
oBrowse:Activate()


Return NIL

/*/-----------------------------------------------------------
{Protheus.doc} MenuDef()
Utilizacao de menu Funcional  

Uso: TMSA055

@sample
//MenuDef()

@author Paulo Henrique Corrêa Cardoso.
@since 21/11/2014
@version 1.0
-----------------------------------------------------------/*/
Static Function MenuDef()
Local aRotina := {}			// Recebe as Rotinas do Menu

	ADD OPTION aRotina TITLE STR0008 ACTION "AxPesqui"         OPERATION 1 ACCESS 0 // "Pesquisar"
	ADD OPTION aRotina TITLE STR0003 ACTION "VIEWDEF.TMSA055"  OPERATION 2 ACCESS 0 // "Visualizar"
	ADD OPTION aRotina TITLE STR0004 ACTION "VIEWDEF.TMSA055"  OPERATION 4 ACCESS 0 // "Alterar"
	ADD OPTION aRotina TITLE STR0005 ACTION "VIEWDEF.TMSA055"  OPERATION 3 ACCESS 0 // "Incluir"
	ADD OPTION aRotina TITLE STR0006 ACTION 'VIEWDEF.TMSA055'  OPERATION 5 ACCESS 0 // "Excluir"
	
Return aRotina

/*/-----------------------------------------------------------
{Protheus.doc} ModelDef()
Definição do Modelo

Uso: TMSA055

@sample
//ModelDef()

@author Paulo Henrique Corrêa Cardoso.
@since 21/11/2014
@version 1.0
-----------------------------------------------------------/*/
Static Function ModelDef()
Local oStruDDR 		:= NIL 		// Recebe a Estrutura da tabela DDR
Local oStrDDRGrd 	:= NIL		// Recebe a Estrutura da tabela DDR
Local oStruDDW 		:= NIL 		// Recebe a Estrutura da tabela DDW
Local oStruADD 		:= NIL		// Recebe a Estrutura da Tabela Virtual - NEWETI 
Local oModel   		:= NIL 		// Objeto do Model
Local cCamposDDR	:= ""		// Recebe os campos da DDR
Local cRelatDDR 	:= ""		// Recebe o Relation da DDR	
Local cRelatDDW 	:= ""		// Recebe o Relation da DDW		

cCamposDDR := "DDR_FILNFC|DDR_NUMNFC|DDR_SERNFC|DDR_LOTNFC|DDR_CLIREM|DDR_LOJREM|"

cRelatDDR := "DDR_FILIAL+DDR_FILNFC+DDR_NUMNFC+DDR_SERNFC+DDR_LOTNFC"

cRelatDDW := "DDW_FILIAL+DDW_FILORI+DDW_CODETI"

oStruDDR   := FwFormStruct( 1,"DDR",{|cCampo| AllTrim(cCampo)+"|" $ cCamposDDR})
oStrDDRGrd := FWFormStruct( 1,"DDR",{|cCampo| !( AllTrim(cCampo)+"|" $ cCamposDDR ) })
oStruDDW   := FWFormStruct( 1, 'DDW' )
oStruADD   := FWFormModelStruct():New()

// Adiciona o campo de Marcação
oStrDDRGrd:AddField(	" "			, ; // Titulo do campo  ----- Selecionado
					" "			, ; // ToolTip do campo ----- Selecionado
					'DDR_MARC' 		, ; // Nome do Campo
					'L' 			, ; // Tipo do campo
					1	 			, ; // Tamanho do campo
					0 				, ; // Decimal do campo
					NIL				, ; // Code-block de validação do campo
					NIL				, ; // Code-block de validação When do campo
					{} 				, ; // Lista de valores permitido do campo
					.F.				, ; // Indica se o campo tem preenchimento obrigatório
					NIL				, ; // Code-block de inicializacao do campo
					NIL 			, ; // Indica se trata de um campo chave
					NIL 			, ; // Indica se o campo pode receber valor em uma operação de update.
					.T. 			) 	// Indica se o campo é virtual

oStruADD:AddTable("NEWETI",{},STR0002) //"Etiquetas"
LoadStrADD( oStruADD )

oModel := MPFormModel():New ( "TMSA055",,{|oModel| PosVldMdl(oModel)},{ |oModel| CommitMdl(oModel) } , /*bCancel*/ )

oModel:AddFields( 'MdFieldDDR',, oStruDDR )
oModel:AddFields( 'MdFieldADD','MdFieldDDR', oStruADD,,, {|| } )
oModel:AddGrid  ( 'MdGridDDR', 'MdFieldDDR', oStrDDRGrd,{|oModelGrid,nLine,cAction| PreVldMdl(oModelGrid,nLine,cAction)})
oModel:AddGrid  ( 'MdGridDDW', 'MdGridDDR' , oStruDDW)

// ----------------------------------------------------+
// NÃO GRAVA DADOS DE UM COMPONENTE DO MODELO DE DADOS |
// ----------------------------------------------------+
oModel:GetModel( 'MdFieldADD' ):SetOnlyQuery ( .T. ) 

oModel:SetRelation("MdGridDDR", { { "DDR_FILIAL", "FWxFilial( 'DDR' )"},  { "DDR_FILNFC", "DDR_FILNFC" } ,  { "DDR_NUMNFC", "DDR_NUMNFC" },  { "DDR_SERNFC", "DDR_SERNFC" }, { "DDR_LOTNFC", "DDR_LOTNFC" }}, cRelatDDR )
oModel:SetRelation("MdGridDDW", { { "DDW_FILIAL", "FWxFilial( 'DDW' )"},  { "DDW_FILORI", "DDR_FILORI" },  { "DDW_CODETI", "DDR_CODETI" } }, cRelatDDW )

oModel:GetModel ( 'MdFieldDDR'):SetDescription (STR0001) 	// "Cadastro de Etiquetas"
oModel:GetModel ( 'MdGridDDW' ):SetDescription (STR0007) 	// "Histórico"

oModel:GetModel( 'MdGridDDW'  ):SetOptional( .T. )
oModel:GetModel( 'MdFieldADD' ):SetOptional( .T. )

oModel:GetModel('MdGridDDW'):SetNoDeleteLine(.T.)

//Permite a Exclusão de Todas as Linhas do Grid
oModel:GetModel('MdGridDDR'):SetDelAllLine(.T.)
oModel:GetModel('MdGridDDW'):SetDelAllLine(.T.)

oModel:SetPrimaryKey( { 'DDR_FILIAL', 'DDR_FILORI','DDR_CODETI'} )

oModel:SetActivate( )

Return oModel


/*/-----------------------------------------------------------
{Protheus.doc} ViewDef()
Definição da View

Uso: TMSA055

@sample
//ViewDef()

@author Paulo Henrique Corrêa Cardoso.
@since 21/11/2014
@version 1.0
-----------------------------------------------------------/*/
Static Function ViewDef()
Local oView			:= NIL		// Recebe o objeto da View
Local oModel		:= NIL 		// Objeto do Model 
Local oStruDDR 		:= NIL 		// Recebe a Estrutura da tabela DDR
Local oStrDDRGrd 	:= NIL		// Recebe a Estrutura da tabela DDR
Local oStruDDW  	:= NIL 		// Recebe a Estrutura da tabela DDW
Local oStruADD 		:= NIL		// Recebe a Estrutura da Tabela Virtual - NEWETI
Local cCamposDDR	:= ""		// Recebe os campos da DDR

cCamposDDR := "DDR_FILNFC|DDR_NUMNFC|DDR_SERNFC|DDR_LOTNFC|DDR_CLIREM|DDR_LOJREM|"

oModel 	   := FwLoadModel( "TMSA055" )
oStruDDR   := FwFormStruct( 2,"DDR",{|cCampo| AllTrim(cCampo)+"|" $ cCamposDDR })
oStrDDRGrd := FWFormStruct( 2,"DDR",{|cCampo| !( AllTrim(cCampo)+"|" $cCamposDDR ) })
oStruDDW   := FwFormStruct( 2,"DDW" )
oStruADD   := FWFormViewStruct():New() 

// Adiciona o campo de marcação(CheckBox)
oStrDDRGrd:AddField('DDR_MARC' 	, ; // Nome do Campo
				'01' 			, ; // Ordem
				" "				, ; // Titulo do campo  ---- Selecionado
				" "				, ; // Descrição do campo  ---- Selecionado
				{" "}			, ; // Array com Help  ---- Selecionado
				'L' 			, ; // Tipo do campo
				'' 				, ; // Picture
				NIL 			, ; // Bloco de Picture Var
				'' 				, ; // Consulta F3
				.T. 			, ; // Indica se o campo é evitável
				NIL 			, ; // Pasta do campo
				NIL 			, ; // Agrupamento do campo
				{ }				, ; // Lista de valores permitido do campo (Combo)
				NIL 			, ; // Tamanho Maximo da maior opção do combo
				NIL 			, ; // Inicializador de Browse
				.T. 			, ; // Indica se o campo é virtual
				NIL 			  ) // Picture Variável

// Realiza a criação da estrutura com os campos que receberão as informações de novas etiquetas
LoadStrADD( oStruADD, .T. )

oStrDDRGrd:RemoveField("DDR_SEQIMP")

oView := FwFormView():New()
oView:SetModel(oModel)

// Desabilita os campos da view
oStruDDR:SetProperty( '*' , MVC_VIEW_CANCHANGE,.F.)
oStrDDRGrd:SetProperty( '*' , MVC_VIEW_CANCHANGE,.F.)
oStrDDRGrd:SetProperty( 'DDR_MARC' , MVC_VIEW_CANCHANGE,.T.)
oStruDDW:SetProperty( '*' , MVC_VIEW_CANCHANGE,.F.)

// Adicona o Botão de Impressão de Etiqueta
oView:AddUserButton( STR0029 , 'CLIPS', {|| A055ImpEtq()} )// "Imprimir Etiquetas"

// Adiciona as estruturas nas Views
oView:AddField( 'VwFieldDDR' , oStruDDR , 'MdFieldDDR' )
oView:AddField( 'VwFieldADD' , oStruADD , 'MdFieldADD' )
oView:AddGrid ( 'VwGridDDR'  , oStrDDRGrd , 'MdGridDDR' )
oView:AddGrid ( 'VwGridDDW'  , oStruDDW , 'MdGridDDW' )

// Monta a estrutura da Tela
oView:CreateHorizontalBox( 'CAB', 25)
oView:CreateHorizontalBox( 'CORPO', 75)

oView:CreateVerticalBox( 'CORPO2', 100, 'CORPO')

oView:CreateHorizontalBox( 'ETQ', 60, 'CORPO2')
oView:CreateHorizontalBox( 'HIST', 40, 'CORPO2')

oView:CreateVerticalBox( 'ETQ2', 100, 'ETQ')


oView:CreateHorizontalBox('ADD', 40 , 'ETQ2')
oView:CreateHorizontalBox('GRD', 60 , 'ETQ2')

oView:CreateVerticalBox( 'FLDCAB', 100, 'CAB')
oView:CreateVerticalBox( 'FLDADD', 100, 'ADD')
oView:CreateVerticalBox( 'GRDETQ', 100, 'GRD')
oView:CreateVerticalBox( 'GRDHIST', 100, 'HIST')

oView:EnableTitleView ('VwFieldDDR')
oView:EnableTitleView ('VwFieldADD')
oView:EnableTitleView ('VwGridDDW')

oView:SetOwnerView('VwFieldDDR','FLDCAB' )
oView:SetOwnerView('VwFieldADD','FLDADD' )
oView:SetOwnerView('VwGridDDR' ,'GRDETQ' )
oView:SetOwnerView('VwGridDDW' ,'GRDHIST')

If A055VldMnt()
	// Adiciona o objeto de inclusão de Etiquetas
	oView:AddOtherObject("OtherobjBtn", {|oPanel| AddBtnEtq(oPanel)})
	oView:SetOwnerView("OtherobjBtn",'FLDADD')
EndIf

oView:SetFieldAction( 'ADD_MRKTD'	, { || A055MrkAll() } )

// Fecha a tela ao confirmar
oView:SetCloseOnOk({|| .T. })

Return oView

/*/-----------------------------------------------------------
{Protheus.doc} A055VldMnt()
Valida a manutenção de etiquetas

Uso: TMSA055

@sample
//A055VldMnt()

@author Paulo Henrique Corrêa Cardoso.
@since 23/04/2015
@version 1.0
-----------------------------------------------------------/*/
Static Function A055VldMnt()

Local lMVTMSCOBR := SuperGetMv( "MV_TMSCOBR" , .F. , .F.,  )	// Verifica se a conferência das etiquetas é obrigatória antes do cálculo do frete.
Local nStatusLot := 0											// Recebe o Status do Lote
Local lContinua	 := .F.											// Verifica se continua a execução

If lMVTMSCOBR 
	nStatusLot := TMS050STLT(DTC->DTC_FILORI, DTC->DTC_LOTNFC)

	//Diferente de Calculado
	If nStatusLot != "3"
		lContinua := .T.
	EndIf
Else
	lContinua := .T.
Endif


Return lContinua

/*/-----------------------------------------------------------
{Protheus.doc} LoadStrADD()
Realiza a criação de campos para a estrutura De adição de Etiquetas.

Uso: TMSA055

@sample
//LoadStrADD(oStruct, lView)

@author Paulo Henrique Corrêa Cardoso.
@since 10/12/2014
@version 1.0
-----------------------------------------------------------/*/
Static Function LoadStrADD(oStruct, lView)
Local aArea    := GetArea()			// Recebe a Area Ativa
Local lExibAdd := .F.				// Verifica se exibe os campos de Adiconar etiquetas

DEFAULT lView := .F.				// Flag para campo da estrutura de View

lExibAdd := A055VldMnt()

//-------------------------------+
// lView = .T. - Estrutura Model |
//-------------------------------+
If !lView
	
	// ADD_MRKTD - Marcar Todos.
	oStruct:AddField( ;
	                STR0009     			, ;		// [01] Titulo do campo   	// "Marcar Todos"
	                STR0009     			, ;     // [02] ToolTip do campo 	// "Marcar Todos"
	                "ADD_MRKTD" 			, ;     // [03] Id do Field
	                'L'               		, ;     // [04] Tipo do campo
	                1, 						; 	    // [05] Tamanho do campo
	                0                 		, ;     // [06] Decimal do campo
	                Nil           		    , ;    	// [07] Code-block de validação do campo
	                Nil	           			, ;    	// [08] Code-block de validação When do campo
	                Nil             	 	, ;    	// [09] Lista de valores permitido do campo
	                Nil               		, ;     // [10] Indica se o campo tem preenchimento obrigatório
	                Nil                		, ;     // [11] Code-block de inicializacao do campo
	                Nil               		, ;    	// [12] Indica se trata-se de um campo chave
	                .F.                		, ;     // [13] Indica se o campo pode receber valor em uma operação de update.
	                .T.     )          				// [14] Indica se o campo é virtual
	
	If lExibAdd
		// ADD_QTD - Quantidade Etiq.
		oStruct:AddField( ;
		                STR0010         		, ;		// [01] Titulo do campo   	// "Quantidade Etiq."
		                STR0010         		, ;     // [02] ToolTip do campo 	// "Quantidade Etiq."
		                "ADD_QTD" 				, ;     // [03] Id do Field
		                'N'               		, ;     // [04] Tipo do campo
		                TamSX3("DTC_QTDUNI")[01], ;     // [05] Tamanho do campo
		                0                 		, ;     // [06] Decimal do campo
		                Nil           		    , ;    	// [07] Code-block de validação do campo
		                Nil	           			, ;    	// [08] Code-block de validação When do campo
		                Nil             	 	, ;    	// [09] Lista de valores permitido do campo
		                Nil               		, ;     // [10] Indica se o campo tem preenchimento obrigatório
		                Nil                		, ;     // [11] Code-block de inicializacao do campo
		                Nil               		, ;    	// [12] Indica se trata-se de um campo chave
		                .F.                		, ;     // [13] Indica se o campo pode receber valor em uma operação de update.
		                .T.     )          				// [14] Indica se o campo é virtual
		                
		// ADD_CODPRO - Cod. Prod.                
		oStruct:AddField( ;
		                STR0011 				, ;     // [01] Titulo do campo 	//"Cod. Prod."
		                STR0011					, ;     // [02] ToolTip do campo 	//"Cod. Prod."
		                "ADD_CODPRO" 			, ;     // [03] Id do Field
		                'C'             	  	, ;     // [04] Tipo do campo
		                TamSX3("DTC_CODPRO")[01], ;     // [05] Tamanho do campo
		                0                 		, ;     // [06] Decimal do campo
		                {|| .T. }             		, ;     // [07] Code-block de validação do campo VldPrdDTC()
		                Nil          			, ;     // [08] Code-block de validação When do campo
		                Nil              		, ;     // [09] Lista de valores permitido do campo
		                Nil               		, ;     // [10] Indica se o campo tem preenchimento obrigatório
		                Nil                		, ;     // [11] Code-block de inicializacao do campo
		                Nil               		, ;     // [12] Indica se trata-se de um campo chave
		                .F.                		, ;     // [13] Indica se o campo pode receber valor em uma operação de update.
		                .T.     )          				// [14] Indica se o campo é virtual
		                
	EndIf	
Else
//------------------------------+
// lView = .F. - Estrutura View |
//------------------------------+	
	
	// ADD_QTD - Quantidade Etiq.
	oStruct:AddField( ;
					"ADD_MRKTD"					 , ;    	// [01] Campo
					"01"           			 	 , ;    	// [02] Ordem
					STR0009           	 		, ;    		// [03] Titulo   	// "Marcar Todos"
					STR0009						 , ;   		// [04] Descricao	// "Marcar Todos"
					Nil	            			 , ;   		// [05] Help
					"CHECK"           			 , ;    	// [06] Tipo do campo   COMBO, Get ou CHECK
												 , ;    	// [07] Picture
							         			 , ;  	 	// [08] PictVar
									  			 , ;		// [09] F3
					.T. 	 		  			 , ;    	// [10] Editavel
						            			 , ;    	// [11] Folder
					  	           				 , ;    	// [12] Group
						 			 			 , ;     	// [13] Lista Combo
						            			 , ;    	// [14] Tam Max Combo
						         	  			 , ;    	// [15] Inic. Browse
					.T.     )				 				// [16] Virtual	
		
	If lExibAdd	
		// ADD_QTD - Quantidade Etiq.
		oStruct:AddField( ;
						"ADD_QTD"					 , ;    	// [01] Campo
						"02"           			 	 , ;    	// [02] Ordem
						STR0010          		  	 , ;    	// [03] Titulo   	// "Quantidade Etiq."
						STR0010         			 , ;   		// [04] Descricao	// "Quantidade Etiq."
						Nil	            			 , ;   		// [05] Help
						"GET"           			 , ;    	// [06] Tipo do campo   COMBO, Get ou CHECK
						PESQPICT("DTC","DTC_QTDUNI") , ;    	// [07] Picture
								         			 , ;  	 	// [08] PictVar
										  			 , ;		// [09] F3
						.T. 	 		  			 , ;    	// [10] Editavel
							            			 , ;    	// [11] Folder
						  	           				 , ;    	// [12] Group
							 			 			 , ;     	// [13] Lista Combo
							            			 , ;    	// [14] Tam Max Combo
							         	  			 , ;    	// [15] Inic. Browse
						.T.     )				 				// [16] Virtual	
	
		//  ADD_CODPRO - Cod. Prod.
		oStruct:AddField( ;
						"ADD_CODPRO"	  		, ;    	// [01] Campo
						"03"            		, ;    	// [02] Ordem
						STR0011  				, ;    	// [03] Titulo 		//"Cod. Prod."
						STR0011					, ; 	// [04] Descricao	//"Cod. Prod."
						Nil	            		, ;   	// [05] Help
						"GET"           		, ;    	// [06] Tipo do campo   COMBO, Get ou CHECK
						"@!"        	  		, ;    	// [07] Picture
								         		, ;  	// [08] PictVar
						"DTCDDR"  			  	, ;		// [09] F3
						.T. 	 		  		, ;    	// [10] Editavel
							            		, ;    	// [11] Folder
						  	           			, ;    	// [12] Group
							 			  		, ;    	// [13] Lista Combo
							            		, ;    	// [14] Tam Max Combo
							         	 		, ;    	// [15] Inic. Browse
						.T.     )				 		// [16] Virtual		 								
	EndIf	
EndIf

RestArea( aArea )


Return

/*/-----------------------------------------------------------
{Protheus.doc} AddBtnEtq()
Adiciona os botões de Novas Etiquetas

Uso: TMSA055

@sample
//AddBtnEtq(oPanel)

@author Paulo Henrique Corrêa Cardoso.
@since 10/12/2014
@version 1.0
-----------------------------------------------------------/*/
Static Function AddBtnEtq(oPanel)
@20, 390 Button STR0012 	Size 40, 11 Message STR0012		Pixel; // "Adicionar"
	Action A055NewEtq( FWFldGet("ADD_CODPRO") ,FWFldGet("ADD_QTD"),"TMSA055" ) of oPanel
		
Return

/*/-----------------------------------------------------------
{Protheus.doc} PreVldMdl
Valida a Linha de etiqueta

Uso: TMSA055

@sample
//PreVldMdl(oModelGrid)

@author Paulo Henrique Corrêa Cardoso.
@since 06/03/2014
@version 1.0
-----------------------------------------------------------/*/
Static Function PreVldMdl(oModelGrid,nLine,cAction)
Local lRet 		:= .T.				// Recebe o Retorno
Local aAreaDDR	:= DDR->(GetArea())	// Recebe a Area da tebela DDR

	If cAction == 'DELETE'
		oModelGrid:GoLine(nLine)
		DDR->(dbSetOrder(1))
		If DDR->( dbSeek(FwxFilial("DDR")+ oModelGrid:GetValue("DDR_FILORI")+ oModelGrid:GetValue("DDR_CODETI") ) )
		 	lRet := A055VldDel(, DDR->( RECNO() ) )
		Endif
		
	EndIf
RestArea(aAreaDDR)	
Return lRet

/*/-----------------------------------------------------------
{Protheus.doc} A055NewEtq()
Ação do Botão de Adicionar Etiquetas

Uso: TMSA055

@sample
//A055NewEtq(cProduto,nQtdEtq)

@author Paulo Henrique Corrêa Cardoso.
@since 11/12/2014
@version 1.0
-----------------------------------------------------------/*/
Function A055NewEtq(cProduto,nQtdEtq,cFunction)
Local oModel 	 := FWModelActive()				  // Recebe o Model Ativo
Local oView  	 := FWViewActive()				  // Recebe a View Ativa
Local oMdlGrdDDR := oModel:GetModel("MdGridDDR")  // Recebe o Modelo do Grid DDR	
Local oMdlGrdDDW := oModel:GetModel("MdGridDDW")  // Recebe o Modelo do Grid DDW	
Local oMdlFldDDR := oModel:GetModel("MdFieldDDR") // Recebe o Modelo do Field DDR
Local nCount	 := 0 							  // Recebe o contador
Local nLnGrdDDR  := 0							  // Recebe a Quantidade já inserida no Grid DDR
Local nLenGrdDDW := 0							  // Recebe a Quantidade já inserida no Grid DDW
Local lRet		 := .T.							  // Recebe o Retorno
Local lInteg	 := .F.							  // Verifica se avera integração com o PackLocator	

Default cProduto  := ""						      // Codigo do Produto
Default nQtdEtq   := 0						      // Quantidade de Etiquetas
Default cFunction := FUNNAME()					  // Recebe a Função que manipulou a etiqueta

// Valida se o Lote não esta calculado
If lRet :=  A055VldLot(oMdlFldDDR:GetValue("DDR_LOTNFC"))


	
	If !Empty(cProduto) .AND. !Empty(nQtdEtq)
		
		// Verifica se a integração esta ligada	
		dbSelectArea("DTC")
		DTC->( dbSetOrder(2) )
		// Busca a nota de cliente do grid
		If DTC->( dbSeek( FwxFilial("DTC")+oMdlFldDDR:GetValue("DDR_NUMNFC")+oMdlFldDDR:GetValue("DDR_SERNFC")+;
			oMdlFldDDR:GetValue("DDR_CLIREM")+oMdlFldDDR:GetValue("DDR_LOJREM")+cProduto+;
			oMdlFldDDR:GetValue("DDR_FILNFC")+oMdlFldDDR:GetValue("DDR_LOTNFC") ) )        
			
			lInteg := DTC->DTC_CNFCOL == '1'
		EndIf
		
		nLnGrdDDR := oMdlGrdDDR:Length()
		oMdlGrdDDR:GoLine(nLnGrdDDR)
			
		For nCount := 1 To nQtdEtq
					
					// adiciona novas linhas no Grid DDR
					If (nLnGrdDDR == 1 .AND. !oMdlGrdDDR:IsInserted()) .OR. nCount > 1 .OR. nLnGrdDDR > 1
						oMdlGrdDDR:AddLine()
						oMdlGrdDDR:GoLine(nLnGrdDDR += 1)
					EndIf	
					
					// Preenche o Grid DDR
					oMdlGrdDDR:LoadValue("DDR_CODETI",GetSX8Num("DDR", "DDR_CODETI"))			
					oMdlGrdDDR:LoadValue("DDR_CODPRO",cProduto)	
					oMdlGrdDDR:LoadValue("DDR_ORIGEM",Iif(IsInCallStack("A050MntEtq"),"1","0"))
					
					If lInteg
						oMdlGrdDDR:LoadValue("DDR_STATUS", "1" ) // Aguardando Conferencia
					Else
						oMdlGrdDDR:LoadValue("DDR_STATUS", "0" ) // Sem Conferência  
					EndIf
					
					nLenGrdDDW := oMdlGrdDDW:Length()
					
					// adiciona novas linhas no Grid DDW
					If (nLenGrdDDW == 1 .AND. !oMdlGrdDDW:IsInserted()) .OR. nLenGrdDDW > 1
						oMdlGrdDDW:AddLine()
						oMdlGrdDDW:GoLine( nLenGrdDDW +=  1)
					EndIf
					
					// Preenche o Grid DDR
					oMdlGrdDDW:LoadValue("DDW_FILORI", oMdlGrdDDR:GetValue("DDR_FILORI") )
					oMdlGrdDDW:LoadValue("DDW_CODETI", oMdlGrdDDR:GetValue("DDR_CODETI") )
					oMdlGrdDDW:LoadValue("DDW_CODOPE", "0" )
					oMdlGrdDDW:LoadValue("DDW_DATMOV", DDATABASE )
					oMdlGrdDDW:LoadValue("DDW_HORETI", TIME() )
					oMdlGrdDDW:LoadValue("DDW_CODUSR", RetCodUsr() )
					oMdlGrdDDW:LoadValue("DDW_NOMUSR", UsrFullName( RetCodUsr() ) )
					oMdlGrdDDW:LoadValue("DDW_FUNCAO", cFunction )
						
					If lInteg
						oMdlGrdDDW:LoadValue("DDW_STATUS", "1" ) // Aguardando Conferencia
					Else
						oMdlGrdDDW:LoadValue("DDW_STATUS", "0" ) // Sem Conferência  
					EndIf
					
		Next nCount
		
		LimpaCamp()
	Else
		Help( " ", 1, "TMSA055001",, STR0014, 1,0) //"Os valores de Produto e Qtd. devem ser Preenchidos"
		lRet := .F.
	EndIf
EndIf

oMdlGrdDDR:GoLine(1)
oView:Refresh()

Return lRet

/*/-----------------------------------------------------------
{Protheus.doc} A055VldDel()
Valida a Exclusão de Etiquetas

Uso: TMSA055

@sample
// A055VldDel(nQtdDel,nRec)

@author Paulo Henrique Corrêa Cardoso.
@since 06/03/2015
@version 1.0
-----------------------------------------------------------/*/
Function A055VldDel(nQtdDel,nRec)
Local lRet 		 := .T.					// Recebe o retorno
Local aAreaDDR	 := DDR->( GetArea() )	// Guarda a Area da DDR
Local cQuery	 :=	""					// Recebe a Query	
Local cAliasQry	 := ""					// Recebe o proximo alias disponivel				
Local nCountQtd	 := 0					// Recebe o Contador das etiquetas que podem ser excluidas
 
Default nQtdDel		:= 0
Default nRec		:= 0

If !Empty(nQtdDel)
	
	cAliasQry	 := GetNextAlias()
	
	cQuery := " SELECT COUNT(1) AS QTD  					  " + CRLF
	cQuery += " FROM " + RetSqlName("DDR") + " DDR 			  " + CRLF
	cQuery += " WHERE DDR_FILIAL = '" + FwxFilial("DDR") + "' " + CRLF
	cQuery += " 	  AND DDR_FILNFC = '"+ DDR->DDR_FILNFC +"'" + CRLF
	cQuery += " 	  AND DDR_NUMNFC = '"+ DDR->DDR_NUMNFC +"'" + CRLF
	cQuery += " 	  AND DDR_SERNFC = '"+ DDR->DDR_SERNFC +"'" + CRLF
	cQuery += " 	  AND DDR_LOTNFC = '"+ DDR->DDR_LOTNFC +"'" + CRLF
	cQuery += " 	  AND DDR_CODPRO = '"+ DDR->DDR_CODPRO +"'" + CRLF
	cQuery += " 	  AND DDR_STATUS IN ('0','1')			  " + CRLF
	cQuery += " 	  AND D_E_L_E_T_ = ' '					  "
	
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T., "TOPCONN", TCGENQRY(, , cQuery), cAliasQry, .F., .T.)
	
	If !(cAliasQry)->(Eof())
		
		nCountQtd := (cAliasQry)->QTD
		
		If nQtdDel > nCountQtd
			
			Help( " ", 1, "TMSA055002",, STR0030+ CRLF + STR0031 + cValToChar(nCountQtd) , 1,0) //"Não é possivel excluir esta quantidade de etiquetas." "Quantidade permitida é: " ###
			lRet := .F.
		EndIf
		
	EndIf	
	(cAliasQry)->( DbCloseArea() )
ElseIf !Empty(nRec)
		
	DDR->( dbGoTo(nRec) )
	// Valida se o Lote ja esta calculado.
	If lRet := A055VldLot(DDR->DDR_LOTNFC)
		
		// Verifica o Status da etiqueta
		If !(DDR->DDR_STATUS $ '0|1')
			Help( " ", 1, "TMSA055003",, STR0032, 1,0) //"A Etiqueta não pode ser excluida poís já foi conferida."
			lRet := .F.
		EndIf

	EndIf
EndIf

RestArea(aAreaDDR)

Return lRet

/*/-----------------------------------------------------------
{Protheus.doc} A055DelEtq()
Função de Exclusção de Etiquetas

Uso: TMSA055

@sample
//A055DelEtq(cProduto,nQtd)

@author Paulo Henrique Corrêa Cardoso.
@since 11/12/2014
@version 1.0
-----------------------------------------------------------/*/
Function A055DelEtq(cProduto,nQtd)
Local oModel 	 := FWModelActive()				  // Recebe o Model Ativo
Local oMdlGrdDDR := oModel:GetModel("MdGridDDR")  // Recebe o Modelo do Grid DDR	
Local nCount	 := 0 							  // Recebe o contador
Local nLnGrdDDR  := 0							  // Recebe a Quantidade já inserida no Grid DDR
Local lRet		 := .T.							  // Recebe o Retorno

Default cProduto := ""							  // Codigo do Produto
Default nQtd  := 0								  // Quantidade de Etiquetas

If !Empty(cProduto) .AND. !Empty(nQtd)
	
	nLnGrdDDR := oMdlGrdDDR:Length()
	
	// Exclui as Etiquetas Automaticamente	
	For nCount := nLnGrdDDR To 1 STEP -1
		oMdlGrdDDR:GoLine(nCount)
		If nQtd > 0 .AND. oMdlGrdDDR:GetValue("DDR_CODPRO") == cProduto .AND. !oMdlGrdDDR:IsDeleted() .AND. oMdlGrdDDR:GetValue("DDR_STATUS") $ "0|1"
			 oMdlGrdDDR:DeleteLine()
			 nQtd -= 1
		Endif
		
	Next nCount
	
Else
	Help( " ", 1, "TMSA055004",, STR0014, 1,0) //"Os valores de Produto e Qtd. devem ser Preenchidos"
	lRet := .F.
EndIf

oMdlGrdDDR:GoLine(1)

Return lRet

/*/-----------------------------------------------------------
{Protheus.doc} LimpaCamp()
Ação de limpar campos

Uso: TMSA055

@sample
//LimpaCamp()

@author Paulo Henrique Corrêa Cardoso.
@since 11/12/2014
@version 1.0
-----------------------------------------------------------/*/
Static Function LimpaCamp()
Local oModel 	:= FWModelActive()				  // Recebe o Model Ativo
Local oView  	:= FWViewActive()				  // Recebe a View Ativa
Local oMdlADD	:= oModel:GetModel( 'MdFieldADD') // Recebe o Modelo da Tabela NEWETI

// Limpa os Campos
oMdlADD:LoadValue("ADD_QTD",0)
oMdlADD:LoadValue("ADD_CODPRO",SPACE(TamSX3("DTC_CODPRO")[01]) )
oView:Refresh()
Return


/*/-----------------------------------------------------------
{Protheus.doc} PosVldMdl()
Pos Valid do Modelo

Uso: TMSA055

@sample
//PosVldMdl(oModel)

@author Paulo Henrique Corrêa Cardoso.
@since 21/11/2014
@version 1.0
-----------------------------------------------------------/*/
Static Function PosVldMdl(oModel)
Local oMdlFldDDR := NIL						// Recebe o Modelo da DDR
Local oMdlGrdDDR := NIL						// Recebe o Modelo do Grid DDR
Local lRet 		 := .T.						// Recebe o Retorno
Local nCount	 := 0						// Recebe o Contador

If oModel:GetOperation() != 5  // Exclusão

	oMdlFldDDR  := oModel:GetModel("MdFieldDDR")
	oMdlGrdDDR  := oModel:GetModel("MdGridDDR")
	
	//Verifica o Lote já esta calculado
	If lRet := A055VldLot(oMdlFldDDR:GetValue("DDR_LOTNFC"))
		oMdlFldDDR:LoadValue("DDR_FILNFC", oMdlFldDDR:GetValue("DDR_FILNFC") )
		
		//Não permitir Inclusão ou exclusão caso alguma etiqueta da nota esteja em conferencia
		If lRet := A055VlConf(oMdlFldDDR:GetValue("DDR_FILNFC"), oMdlFldDDR:GetValue("DDR_NUMNFC"), oMdlFldDDR:GetValue("DDR_SERNFC"),;
					  oMdlFldDDR:GetValue("DDR_CLIREM"), oMdlFldDDR:GetValue("DDR_LOJREM") ,oMdlFldDDR:GetValue("DDR_LOTNFC"),;
					  oMdlGrdDDR:GetValue("DDR_CODPRO")) 
		
			For nCount := 1	to oMdlGrdDDR:Length()
				oMdlGrdDDR:GoLine(nCount)
				
				// Atualiza o campo DTC_QTDETI
				If IsInCallStack("A050MntEtq")
					dbSelectArea("DTC")
					DTC->( dbSetOrder(2) )
					// Busca a nota de cliente do grid
					If DTC->( dbSeek( FwxFilial("DTC")+oMdlFldDDR:GetValue("DDR_NUMNFC")+oMdlFldDDR:GetValue("DDR_SERNFC")+;
						oMdlFldDDR:GetValue("DDR_CLIREM")+oMdlFldDDR:GetValue("DDR_LOJREM")+oMdlGrdDDR:GetValue("DDR_CODPRO")+;
						oMdlFldDDR:GetValue("DDR_FILNFC")+oMdlFldDDR:GetValue("DDR_LOTNFC") ) )        
							
						RecLock("DTC",.F.)
						
						// Atualiza a Quantidade
						If oMdlGrdDDR:IsInserted()                                                        
							DTC->DTC_QTDETI += 1
						ElseIf oMdlGrdDDR:IsDeleted()    
							DTC->DTC_QTDETI -= 1
						EndIf
						
						MsUnlock()
					EndIf
				EndIf
			
			Next nCount
		EndIf
	EndIf
EndIf
	
Return lRet

/*/-----------------------------------------------------------
{Protheus.doc} A055VldPrd()
Valida os Produtos, segundo a nota do Cliente

Uso: TMSA055

@sample
//A055VldPrd()

@author Paulo Henrique Corrêa Cardoso.
@since 27/11/2014
@version 1.0
-----------------------------------------------------------/*/
Function A055VldPrd()          
Local lRet := .F.   //Recebe o Retorno

// Filtra os produtos
If DTC->DTC_FILORI == FWFldGet("DDR_FILNFC")  .AND.  DTC->DTC_NUMNFC  == FWFldGet("DDR_NUMNFC")  .AND.   DTC->DTC_SERNFC   == FWFldGet("DDR_SERNFC")    .AND.  DTC->DTC_LOTNFC  == FWFldGet("DDR_LOTNFC")  
	lRet := .T.
EndIf

Return lRet

/*/-----------------------------------------------------------
{Protheus.doc} VldPrdDTC()
Valida os Produtos digitados no campo de inclução de etiquetas.

Uso: TMSA055

@sample
//VldPrdDTC()

@author Paulo Henrique Corrêa Cardoso.
@since 18/12/2014
@version 1.0
-----------------------------------------------------------/*/
Static Function VldPrdDTC()
Local lRet := .T.		// Recebe o Retorno

dbSelectArea("DTC")
DTC->( dbSetOrder(2) )

If !Empty( FWFldGet("ADD_CODPRO") )

	If ! DTC->(dbSeek(FWxFilial("DTC")+FWFldGet("DDR_NUMNFC")+FWFldGet("DDR_SERNFC")+FWFldGet("DDR_CLIREM")+FWFldGet("DDR_LOJREM")+FWFldGet("ADD_CODPRO") +FWFldGet("DDR_FILNFC") +FWFldGet("DDR_LOTNFC") ) )
		 lRet := .F.
		 Help( " ", 1, "TMSA055005",, STR0015, 1,0) //"Produto não pertence a Nota do Cliente"
	EndIf
EndIf

Return lRet

/*/-----------------------------------------------------------
{Protheus.doc} RetDDRStat()
Retorna as opções do status da etiqueta.

Uso: TMSA055

@sample
//RetDDRStat()

@author Alexandre Yukio Arume
@since 09/01/2015
@version 1.0
-----------------------------------------------------------/*/
Function RetDDRStat()
Local cRet := ""	// Recebe a String de Retorno

/*
0 - "Sem Conferência"
1 - "Aguardando Conferência NF"
2 - "Em Conferência"
3 - "Conferido NF"
4- 	"Falha Conferência NF"
5-  "Aguard.Envio Carregamento"
6 - "Aguardando Conferência Carregamento"
7 - "Carregado"
8 - "Falha Carregamento"
9 - "Aguardando Envio Descarregamento"
A - "Aguardando Conferência Descarregamento"
B - "Descarregado"
C - "Falha Descarregamento"
D - "Lib. Carrg. Falha"
E - "Lib. Descarrg. Falha"
F - "Entregue"
G - "Não Entregue"
*/

cRet := "0="+STR0016+";1="+STR0017+";2="+STR0033+";3="+STR0018+";4="+STR0019+";5="+STR0034+";6="+STR0020+";7="+STR0021+";8="+STR0022+;
		";9="+STR0035+";A="+STR0023+";B="+STR0024+";C="+STR0025+";D="+STR0026+";E="+STR0055+";F="+STR0027+";G="+STR0028

Return cRet


/*/-----------------------------------------------------------
{Protheus.doc} A055ImpEtq()
Imprime as Etiquetas.

Uso: TMSA055

@sample
//A055ImpEtq()

@author Paulo Henrique Correa Cardoso
@since 18/02/2015
@version 1.0
-----------------------------------------------------------/*/
Static Function A055ImpEtq()
Local aEtqts 		:= {}							// Recebe as Etiquetas
Local oModel		:= FwModelActive()				// Recebe o Model Ativo	
Local oView			:= FwViewActive()				// Recebe o Model Ativo	
Local oModelEtq		:= oModel:GetModel("MdGridDDR")	// Recebe o Model do Grid de Etiquetas
Local nCount		:= 0 							// Recebe o Contador
Local aEtqsImp		:= {}							// Recebe as Etiquetas que foram impressas

// Monta o Array de Etiquetas
For nCount := 1 To oModelEtq:Length()

	oModelEtq:GoLine( nCount )
	If !oModelEtq:IsDeleted() .AND. oModelEtq:GetValue("DDR_MARC")
		AADD(aEtqts,{oModelEtq:GetValue("DDR_CODETI"),oModelEtq:GetValue("DDR_FILORI")})
	EndIf
	
Next nCount

// Imprime as Etiquetas
If !Empty(aEtqts)
	aEtqsImp :=	U_RTMSR29I(aEtqts)
	
	// Muda a Flag de Impressão na Tela
	If !Empty(aEtqsImp)
		
		For nCount := 1 To Len(aEtqsImp)
			If oModelEtq:SeekLine({{"DDR_CODETI",aEtqsImp[nCount][1]},{"DDR_FILORI",aEtqsImp[nCount][2]}})
				oModelEtq:SetValue("DDR_FIMP","1")
				oModelEtq:SetValue("DDR_MARC",.F.)
			EndIf
		Next nCount
		FWFldPut("ADD_MRKTD",.F.)
		oView:Refresh("VwGridDDR")
	EndIf
EndIf

oModelEtq:GoLine( 1 )

Return

/*/-----------------------------------------------------------
{Protheus.doc} A055MrkAll()
Marca ou desmarca todos os itens do Grid

Uso: TMSA055

@sample
//A055MrkAll()

@author Paulo Henrique Correa Cardoso
@since 20/02/2015
@version 1.0
-----------------------------------------------------------/*/
Static Function A055MrkAll()
Local oModel		:= FwModelActive()				// Recebe o Model Ativo	
Local oView			:= FwViewActive()				// Recebe o Model Ativo	
Local oModelEtq		:= oModel:GetModel("MdGridDDR")	// Recebe o Model do Grid de Etiquetas	
Local nCount		:= 0 							// Recebe o Contador
Local lMark			:= FWFldGet("ADD_MRKTD")		// Recebe o Valor do Campo Marcar Todos

// Monta o Array de Etiquetas
For nCount := 1 To oModelEtq:Length()

	oModelEtq:GoLine( nCount )
	If !oModelEtq:IsDeleted() 
	
		oModelEtq:SetValue("DDR_MARC",lMark)
	EndIf
	
Next nCount

oModelEtq:GoLine( 1 )

oView:Refresh("VwGridDDR")

Return

/*/-----------------------------------------------------------
{Protheus.doc} IntegDef()
Função de Chamada do EAI

Uso: TMSA055

@sample
//IntegDef( cXml, nType, cTypeMsg )

@author Paulo Henrique Correa Cardoso
@since 06/03/2015
@version 1.0
-----------------------------------------------------------/*/
Static Function IntegDef( cXml, nType, cTypeMsg )
Local aRet := {}		// Recebe o Retorno

aRet:= TMSI055( cXml, nType, cTypeMsg )
	
Return aRet

/*/-----------------------------------------------------------
{Protheus.doc} CommitMdl()
Commit do Modelo.

Uso: TMSA055

@sample
//CommitMdl()

@author Paulo Henrique Correa Cardoso
@since 13/03/2015
@version 1.0
-----------------------------------------------------------/*/
Static Function CommitMdl(oModel)
Local lRet 		:= .F.	// Recebe o retorno
Local bIntegEAI	:= NIL	//Recebe o bloco so EAI -  se passado como vazio monta automaticamente o bloco.
Local oMdlFldDDR := NIL						// Recebe o Modelo da DDR
Local oMdlGrdDDR := NIL						// Recebe o Modelo do Grid DDR
Local lInteg	 := .F.						// Verifica se a Integração esta ligada para a nota

oMdlFldDDR  := oModel:GetModel("MdFieldDDR")
oMdlGrdDDR  := oModel:GetModel("MdGridDDR")

// Verifica se a integração esta ligada	
dbSelectArea("DTC")
DTC->( dbSetOrder(2) )
// Busca a nota de cliente do grid
If DTC->( dbSeek( FwxFilial("DTC")+oMdlFldDDR:GetValue("DDR_NUMNFC")+oMdlFldDDR:GetValue("DDR_SERNFC")+;
	oMdlFldDDR:GetValue("DDR_CLIREM")+oMdlFldDDR:GetValue("DDR_LOJREM")+oMdlGrdDDR:GetValue("DDR_CODPRO")+;
	oMdlFldDDR:GetValue("DDR_FILNFC")+oMdlFldDDR:GetValue("DDR_LOTNFC") ) )        
	
	lInteg := DTC->DTC_CNFCOL == '1'
EndIf

// Verifica se a chamada é feita pelas funções de inclusão ou exclusão de etiquetas.
If (!IsInCallStack("A050OpeEtq") .AND. FUNNAME() != "TMSA050") .OR. !lInteg
	bIntegEAI := {||0}
EndIf

// Realiza o Commit
lRet := FWFormCommit(oModel,,,,,,bIntegEAI)

Return lRet


/*/-----------------------------------------------------------
{Protheus.doc} A055VldLot()
Valida o Lote.

Uso: TMSA055

@sample
//A055VldLot(cLote)

@author Paulo Henrique Correa Cardoso
@since 13/03/2015
@version 1.0
-----------------------------------------------------------/*/
Static Function A055VldLot(cLote)
Local lRet 	:= .T.		// Recebe o Retorno

Default cLote := ""		// Recebe o Lote

If IsInCallStack("A050OpeEtq") .OR. FUNNAME() == "TMSA050"
	If  Posicione("DTP",1,FwxFilial("DTP")+ cLote , "DTP_STATUS" ) == "3"
		Help( " ", 1, "TMSA055006",, STR0036, 1,0) //"O lote já se encontra Calculado, não poderá sofrer alterações."
		lRet := .F.
	EndIf
EndIf

Return lRet

/*/-----------------------------------------------------------
{Protheus.doc} A055xAut()
Rotina automatica de Etiquetas

Uso: TMSA055

@sample
// A055xAut( cFilNfc, cNumNFC, cSerNfc, cCliRem, cLojRem ,cLotNfc, cCodPro, aEtqs, nOperat, lVisual )

@author Paulo Henrique Corrêa Cardoso.
@since 24/04/2015
@version 1.0
-----------------------------------------------------------/*/
Function  A055xAut( cFilNfc, cNumNFC, cSerNfc, cCliRem, cLojRem ,cLotNfc, cCodPro, aEtqs, nOperat, lVisual )
Local lRet			:= .F.						// Recebe o Retorno Logico
Local aAreas		:= {}						// Recebe as Areas Ativas
Local aErro			:= {}						// Recebe o Array de Erros do MVC 
Local aErroAuto 	:= {}						// Recebe o Array de Erros do GetAutoGRLog()
Local cRetErro		:= ""						// Recebe o Erro de Retorno
Local aCpo			:= {}						// Recebe os dados de cada etiqueta
Local nCount		:= 0   						// Recebe o Contador
Local nCount2		:= 0   						// Recebe o Contador 2
Local nLenGrdDDW	:= 0						// Recebe o Tamanho do Grid DDR
Local nLenGrdDDR	:= 0						// Recebe o Tamanho do Grid DDW
Local nPosDDW		:= 0						// Recebe a Posição de Inicio da Tabela DDR no Array aCpo
Local nPosDDR		:= 0						// Recebe a Posição de Inicio da Tabela DDW no Array aCpo
Local nPosCodEtq	:= 0						// Recebe a Posição do código da etiqueta
Local nPosFlOrEt	:= 0						// Recebe a Posição do Filial de Origem da etiqueta
Local oModel		:= Nil						// Recebe o Objeto do Modelo
Local oMdlGrdDDR	:= Nil						// Recebe o Objeto do Modelo do Grid DDR
Local oMdlGrdDDW	:= Nil						// Recebe o Objeto do Modelo do Grid DDW
Local oStrucDDR		:= Nil						// Recebe a Estrutura do Modelo do Grid DDR
Local oStrucDDW		:= Nil						// Recebe a Estrutura do Modelo do Grid DDW
Local aGrdDDR		:= {}						// Recebe os Campos do Grid DDR
Local aGrdDDW		:= {}						// Recebe os Campos do Grid DDW
							
Default cFilNfc		:= ""						// Recebe a Filial da NFC
Default cNumNFC		:= ""						// Recebe o Numero da NFC
Default cSerNfc		:= ""						// Recebe a Serie da NFC
Default cCliRem		:= ""						// Recebe o Cliente Remetente
Default cLojRem		:= ""						// Recebe a Loja do Cliente Remetente
Default cLotNfc		:= ""						// Recebe o Lote da NFC
Default cCodPro		:= ""						// Recebe o Codigo do Produto 
Default aEtqs		:= {}						// Recebe o Array com os dados das Etiquetas
Default nOperat		:= MODEL_OPERATION_UPDATE	// Recebe a Operação
Default lVisual		:= .F.						// Recebe Flag de Visual em tela

aAreas	:= { DDR->(GetArea()), DTC->(GetArea()), GetArea() }

DDR->( DbSetOrder(2) ) // DDR_FILIAL+DDR_FILNFC+DDR_NUMNFC+DDR_SERNFC+DDR_LOTNFC+DDR_CODPRO 
If !DDR->( MsSeek(xFilial("DDR") + cFilNfc + cNumNFC + cSerNfc + cLotNfc + cCodPro) )
	nOperat := MODEL_OPERATION_INSERT
	
	dbSelectArea("DTC")
	DTC->(dbSetOrder(2)) //DTC_FILIAL+DTC_NUMNFC+DTC_SERNFC+DTC_CLIREM+DTC_LOJREM+DTC_CODPRO+DTC_FILORI+DTC_LOTNFC
	DTC->(dbSeek( FwxFilial("DTC")+cNumNFC+cSerNfc+cCliRem+cLojRem+cCodPro+cFilNfc+cLotNfc))
EndIf
	
If  Len(aEtqs) > 0 

	// Inicializa o modelo
	oModel := FwLoadModel("TMSA055") 
	oModel:SetOperation(nOperat)
	oModel:Activate()

	// Pega o Modelo do Grid DDR
	oMdlGrdDDR := oModel:GetModel( "MdGridDDR" )
	oStrucDDR  := oMdlGrdDDR:GetStruct()
	aGrdDDR    := oStrucDDR:GetFields()

	// Pega o Modelo do Grid DDW
	oMdlGrdDDW := oModel:GetModel( "MdGridDDW" )
	oStrucDDW  := oMdlGrdDDW:GetStruct()
	aGrdDDW    := oStrucDDW:GetFields()	
	
	
	For nCount := 1 To Len(aEtqs)
		aCpo := {}
		aCpo := aEtqs[nCount]
		aCpo := aSort(aCpo, , , {|x,y| x[1] < y[1] })
		
		nPosFlOrEt	:= Ascan(aCpo, { |x| AllTrim(x[2]) == "DDR_FILORI" } )
		nPosCodEtq	:= Ascan(aCpo, { |x| AllTrim(x[2]) == "DDR_CODETI" } )
		nPosDDR		:= Ascan(aCpo, { |x| AllTrim(x[1]) == "DDR" } )
		nPosDDW		:= Ascan(aCpo, { |x| AllTrim(x[1]) == "DDW" } )
		
		If 	lRet := (nPosCodEtq > 0 .AND.  nPosFlOrEt > 0 .AND.  nPosDDR > 0)
			
			DDR->( DbSetOrder(1) ) //DDR_FILIAL+DDR_FILORI+DDR_CODETI 
			If DDR->( MsSeek(xFilial("DDR") + aCpo[nPosFlOrEt][3] + aCpo[nPosCodEtq][3]) )
				// Posiciona na etiqueta
				oMdlGrdDDR:SeekLine( {{ "DDR_FILORI", aCpo[nPosFlOrEt][3]},{ "DDR_CODETI", aCpo[nPosCodEtq][3]}} )
			Else
				// Adiciona uma nova linha no Grid DDR
				nLenGrdDDR := oMdlGrdDDR:AddLine()
				
				// Posiciona na linha
				oMdlGrdDDR:GoLine(nLenGrdDDR)
			EndIf
			
			// Insere os valores do Grid DDR
			For nCount2 := nPosDDR To Len( aCpo )
				If ( aScan( aGrdDDR, { |x| AllTrim( x[3] ) == AllTrim( aCpo[nCount2][2] ) } ) ) > 0
					If aCpo[nCount2][1] == "DDR"
						If !Empty( aCpo[nCount2][3])
							If !(oModel:SetValue( "MdGridDDR" , aCpo[nCount2][2], aCpo[nCount2][3]))
								lRet := .F.
								Exit
							EndIf
						EndIf
					Else
						Exit
					EndIf
				EndIf
			Next nCount2
			
			
			If lRet
				// Adiciona uma nova linha no Grid DDW
				nLenGrdDDW := oMdlGrdDDW:AddLine()
				
				// Posiciona na linha
				oMdlGrdDDW:GoLine(nLenGrdDDW)
				
				// Insere os valores do Grid DDW
				For nCount2 := nPosDDW To Len( aCpo )
					If ( aScan( aGrdDDW, { |x| AllTrim( x[3] ) == AllTrim( aCpo[nCount2][2] ) } ) ) > 0
						If aCpo[nCount2][1] == "DDW"
							If !Empty( aCpo[nCount2][3])
								If !(oModel:SetValue( "MdGridDDW" , aCpo[nCount2][2], aCpo[nCount2][3]))
									lRet := .F.
									Exit
								EndIf
							EndIf
						Else
							Exit
						EndIf
					EndIf
				Next nCount2
					
			EndIf
					
		Else
			AutoGrLog(STR0037) //"Campos obrigatórios não preenchidos."
			lRet := .F.
			Exit
		EndIf
	
	Next nCount
		
	// Valida e grava as informações.
	If (lRet := oModel:VldData())
		oModel:CommitData()
	EndIf

	If !lRet		
		// Se os dados não foram validados obtemos a descrição do erro para gerar LOG ou mensagem de aviso
		aErro := oModel:GetErrorMessage()
        
		If Len(aErro) > 0 
			AutoGrLog( STR0038 + ' [' + AllToChar(aErro[1] ) + ']' ) //"Id do formulário de origem:"
			AutoGrLog( STR0039 + ' [' + AllToChar(aErro[2] ) + ']' ) //"Id do campo de origem: "
			AutoGrLog( STR0040 + ' [' + AllToChar(aErro[3] ) + ']' ) //"Id do formulário de erro: " 
			AutoGrLog( STR0041 + ' [' + AllToChar(aErro[4] ) + ']' ) //"Id do campo de erro: "
			AutoGrLog( STR0042 + ' [' + AllToChar(aErro[5] ) + ']' ) //"Id do erro: " 
			AutoGrLog( STR0043 + ' [' + AllToChar(aErro[6] ) + ']' ) //"Mensagem do erro: "
			AutoGrLog( STR0044 + ' [' + AllToChar(aErro[7] ) + ']' ) //"Mensagem da solução: "
			AutoGrLog( STR0045 + ' [' + AllToChar(aErro[8] ) + ']' ) //"Valor atribuído: " 
			AutoGrLog( STR0046 + ' [' + AllToChar(aErro[9] ) + ']' ) //"Valor anterior: "
		EndIf	
		
		// Monta o Erro de Retorno	
		aErroAuto := GetAutoGRLog()	  
		For nCount := 1 To Len(aErroAuto)
			ConOut(aErroAuto[nCount])
			cRetErro += StrTran(StrTran(aErroAuto[nCount], "<", ""), "-", "") + (" ")
		Next
		cRetErro := EncodeUTF8(cRetErro)	
			
		// Exibe o Erro 	
		If lVisual
			MostraErro()
		EndIf
	EndIf
	
	oModel:DeActivate()
EndIf

AEval( aAreas, { |x| RestArea(x) } )

Return({lRet,cRetErro})

/*/-----------------------------------------------------------
{Protheus.doc} A055VlConf()
Valida se existe alguma etiqueta na nota que esteja em conferencia.

Uso: TMSA055

@sample
// A055VlConf(cFilNfc, cNumNFC, cSerNfc, cCliRem, cLojRem ,cLotNfc, cCodPro)

@author Paulo Henrique Corrêa Cardoso.
@since 207/05/2015
@version 1.0
-----------------------------------------------------------/*/
Function A055VlConf(cFilNfc, cNumNFC, cSerNfc, cCliRem, cLojRem ,cLotNfc, cCodPro)
Local lRet		:= .T.				// Recebe o Retorno	
Local cQuery	:= ""				// Recebe a Query
Local aAreaAtu	:= GetArea()		// Recebe a Area Atual
Local cAliasQry := GetNextAlias()	// Recebe o Proximo alias disponivel
Local nCountQtd	:= 0				// Recebe a quantidade de etiquetas que estão em processo de conferencia.

If IsInCallStack("A050OpeEtq") .OR. FUNNAME() == "TMSA050"
	cQuery += " SELECT COUNT(1) AS QTD                    		 " + CRLF
	cQuery += " FROM " + RetSqlName("DDR") + " DDR 			 	 " + CRLF
	cQuery += " WHERE DDR_FILIAL = '"+ FwxFilial("DDR") +"' AND  " + CRLF
	cQuery += " 	  DDR_FILNFC = '"+ cFilNfc +"'  AND          " + CRLF
	cQuery += " 	  DDR_NUMNFC = '"+ cNumNFC +"'  AND          " + CRLF
	cQuery += " 	  DDR_SERNFC = '"+ cSerNfc +"'  AND          " + CRLF
	cQuery += " 	  DDR_CLIREM = '"+ cCliRem +"'  AND          " + CRLF
	cQuery += " 	  DDR_LOJREM = '"+ cLojRem +"'  AND          " + CRLF
	cQuery += " 	  DDR_LOTNFC = '"+ cLotNfc +"'  AND          " + CRLF
	cQuery += " 	  DDR_CODPRO = '"+ cCodPro +"'  AND    		 " + CRLF
	cQuery += " 	  DDR_STATUS = '2' AND                 		 " + CRLF
	cQuery += " 	  D_E_L_E_T_ = ' '                     		 " + CRLF
	
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T., "TOPCONN", TCGENQRY(, , cQuery), cAliasQry, .F., .T.)
	
	If !(cAliasQry)->(Eof())
		
		nCountQtd := (cAliasQry)->QTD
				
		If nCountQtd == 0
			lRet := .T.
		Else
			Help( " ", 1, "TMSA055007",, STR0047, 1,0) //"Existem etiquetas em Conferência. Dados de etiquetas não serão gravados"
			lRet := .F.
		EndIf
	ELse
		lRet := .T.
	EndIf
	
	(cAliasQry)->( DbCloseArea() )	
EndIf
	
RestArea(aAreaAtu)

Return lRet

/*/-----------------------------------------------------------
{Protheus.doc} A055ProdNF()
Consulta Especifica para buscar os Produtos da Nota

Uso: TMSA055

@sample
// A055ProdNF()

@author Paulo Henrique Corrêa Cardoso.
@since 18/09/2015
@version 1.0
-----------------------------------------------------------/*/
Function A055ProdNF()
Local aAreaBKP     := GetArea()				// Recebe a Area Ativa
Local oDlg     	   := Nil  					// Recebe o objeto da Dialog				
Local oListBox     := Nil					// Recebe o objeto do ListBox
Local cQuery       := ""  					// Recebe a Query
Local aProdutos    := {}					// Recebe os Produtos
Local aDadosProd   := {"","","",""}			// Recebe as informações de Filtro da Query	
Local bQuery       := {|| Iif(Select("TRB_ENT") > 0, TRB_ENT->(dbCloseArea()), Nil), dbUseArea(.T.,"TOPCONN",TCGENQRY(,,cQuery),"TRB_ENT",.F.,.T.) , dbSelectArea("TRB_ENT"),TRB_ENT->(dbGoTop())}
Local cRet		   := ""	

aDadosProd[1] := FWFldGet("DDR_FILNFC")
aDadosProd[2] := FWFldGet("DDR_NUMNFC")
aDadosProd[3] := FWFldGet("DDR_SERNFC")
aDadosProd[4] := FWFldGet("DDR_LOTNFC") 


cQuery := " SELECT DTC_FILORI, DTC_CODPRO				   " + CRLF
cQuery += " FROM " + RetSQLName("DTC") 						 + CRLF
cQuery += " WHERE DTC_FILIAL ='" + FwxFilial("DTC") + "'   " + CRLF
cQuery += " 	  AND  DTC_FILORI = '" + aDadosProd[1] + "'" + CRLF
cQuery += " 	  AND  DTC_NUMNFC = '" + aDadosProd[2] + "'" + CRLF
cQuery += " 	  AND  DTC_SERNFC = '" + aDadosProd[3] + "'" + CRLF
cQuery += " 	  AND  DTC_LOTNFC = '" + aDadosProd[4] + "'" + CRLF
cQuery += " 	  AND D_E_L_E_T_ = ' '				  	   " + CRLF
cQuery += " ORDER BY DTC_CODPRO						  	   " + CRLF

LJMsgRun(STR0048,STR0049,bQuery) //"Aguarde, buscando produtos da nota..."##"Aguarde..."

If TRB_ENT->(Eof())
	Help( " ", 1, "TMSA055008",, STR0050, 1,0) //"Atenção, nenhum produto foi localizado para a nota selecionada"
	Return(.T.)
EndIf

While TRB_ENT->(!Eof())
	AAdd(aProdutos,{	TRB_ENT->DTC_FILORI,;
						TRB_ENT->DTC_CODPRO,;
						Posicione('SB1',1,FwxFilial("SB1")+TRB_ENT->DTC_CODPRO,"B1_DESC")})
	TRB_ENT->(dbSkip())
EndDo

 Define MSDialog oDlg title STR0051 From c( 180 ), c( 180 ) To c( 530 ), c( 910 ) Pixel //"Produtos da Nota"
 // Chamadas das Listbox do Sistema
 
 @ c( 005 ), c( 005 ) ListBox oListBox Fields ;
 Header STR0052,STR0053,STR0054; //"Fil. Origem"###"Cod. Produto"###"Descrição"
 Size c( 360 ), c( 150 ) Of oDlg Pixel 
 oListBox:SetArray( aProdutos )
 oListBox:bLine := {|| { 		aProdutos[oListBox:nAt][1],;
								aProdutos[oListBox:nAt][2],;
								aProdutos[oListBox:nAt][3]}}
								 
 // Cria componentes padroes do sistema
 Define SButton From c( 160 ), c( 300 ) Type 1 Enable Of oDlg Action (cRet := aProdutos[oListBox:nAt][2], oDlg:End() )
 Define SButton From c( 160 ), c( 335 ) Type 2 Enable Of oDlg Action (cRet := "", oDlg:End() )
  
 Activate MSDialog oDlg Centered

RestArea(aAreaBKP)

Return cRet
