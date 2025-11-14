#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'GTPA002.CH'


Static nTamSeq 	:= TamSx3("G5I_SEQ")[1]
Static aTrechoAlt	:= {}// Armazena os trechos alterados da G5I
//------------------------------------------------------------------------------------------
/*/{Protheus.doc} GTPA002()
Cadastro de Linhas
 
@sample	GTPA002()
 
@return	oBrowse  Retorna o Cadastro de Linhas
 
@author	Lucas Brustolin -  Inovação
@since		09/10/2014
@version	P12
/*/
//------------------------------------------------------------------------------------------
Function GTPA002()

Local oBrowse		:= Nil		

Private aRotina 	:= MenuDef()

oBrowse := FWMBrowse():New()

oBrowse:SetAlias("GI2")
oBrowse:SetDescription(STR0001)	//Cadastro de Linhas
oBrowse:Activate()

Return ( oBrowse )


//------------------------------------------------------------------------------------------
/*/{Protheus.doc} ModelDef()
Definição do modelo de Dados
 
@sample	ModelDef()
 
@return	oModel - Objeto do Model
 
@author	Lucas Brustolin -  Inovação
@since		09/10/2014
@version	P12
/*/
//------------------------------------------------------------------------------------------
Static Function ModelDef()

Local oModel	:= Nil
Local oStruGI2	:= FWFormStruct(1,'GI2')	 //-- Recebe a estrututa da Tabela de Linha
Local oStruZTP	:= FWFormModelStruct():New() //-- Recebe a Estrutura da Tabela Virtual - DefStrModel
Local oStruItem	:= FWFormStruct( 1,"G5I" )   //-- Recebe a estrututa da Tabela de Secoes da Linha

Local bPreValid	:= {|oModel| GTPA2Pre(oModel)}
Local bPosValid	:= {|oModel| GTPA2Vld(oModel)}
Local bCommit		:= {|oModel| GTPA2GRV(oModel)}

oStruZTP:AddTable("ZTP",{},STR0014)	//"Inserir Trecho"
LoadStruZTP( oStruZTP )

oStruItem:SetProperty('G5I_CODIGO', MODEL_FIELD_INIT,{|| StrZero(1,TamSx3("G5I_CODIGO")[1]) } )

	
oModel := MPFormModel():New('GTPA002',bPreValid, bPosValid , bCommit)

oModel:AddFields('FIELDGI2',/*cOwner*/,oStruGI2)
oModel:AddFields('FIELDZTP','FIELDGI2', oStruZTP,,, {|| } )
oModel:AddGrid('GRIDG5I','FIELDGI2', oStruItem, , {|| GTPA2LinOK() })
oModel:SetRelation( 'GRIDG5I', { { 'G5I_FILIAL', 'xFilial( "GI2" )' }, { 'G5I_CODLIN', 'GI2_COD' }}, G5I->(IndexKey(1))) // Adiciona Relacionamento

//-- Define a chave primaria da tabela GI2
oModel:SetPrimaryKey({"GI2_FILIAL","GI2_COD"})

// Liga o controle de nao repeticao da linha com a mesma localidade
oModel:GetModel( 'GRIDG5I' ):SetUniqueLine( { 'G5I_LOCALI' } )

//Desabilita a Gravação automatica do Model FIELDZTP 
oModel:GetModel( 'FIELDZTP'):SetOnlyQuery ( .T. )

// define o numero maximo de linhas, de acordo com a define MAXGETDAD
oModel:GetModel( 'GRIDG5I' ):SetMaxLine(999999)


oModel:SetDescription(STR0001)
oModel:GetModel('FIELDGI2'):SetDescription(STR0002)//"Dados da Linha"
oModel:GetModel('GRIDG5I'):SetDescription(STR0015)//"Trecho da Linha"

Return ( oModel )


//------------------------------------------------------------------------------------------
/*/{Protheus.doc} ViewDef()
Definição da interface
 
@sample	ViewDef()
 
@return	oView - Objeto View
 
@author	Lucas Brustolin -  Inovação
@since		09/10/2014
@version	P12
/*/
//------------------------------------------------------------------------------------------
Static Function ViewDef()
	
Local oModel		:= ModelDef()
Local oView		:= FWFormView():New()
Local oStruGI2	:= FWFormStruct(2, 'GI2')
Local oStruZTP  	:= FWFormViewStruct():New() 
Local oStruItem	:= FWFormStruct(2,'G5I')


LoadStruZTP( oStruZTP, .T. )

oStruGI2:RemoveField('GI2_DTINC')
oStruGI2:RemoveField('GI2_DTALT')

oStruItem:RemoveField('G5I_CODIGO')
oStruItem:RemoveField('G5I_CODLIN')

oStruItem:SetProperty('G5I_ITEM',	MVC_VIEW_CANCHANGE , .F. )
oStruItem:SetProperty('G5I_SEQ', 	MVC_VIEW_CANCHANGE , .F. )
oStruItem:SetProperty('G5I_LOCALI', MVC_VIEW_CANCHANGE , .F. )
oStruItem:SetProperty('G5I_DESLOC', MVC_VIEW_CANCHANGE , .F. )

oView:SetModel(oModel)
oView:SetDescription(STR0001) 

oView:AddField('VIEW_GI2' , oStruGI2,	'FIELDGI2')
oView:AddField('VIEW_ZTP' ,	oStruZTP,	'FIELDZTP')
oView:AddGrid('VIEW_G5I'	 ,	oStruItem,	'GRIDG5I')

oView:SetFieldAction( 'GI2_LOCINI', { |oView, cIDView, cField, xValue| SetTrecho(oView, cIDView, cField, xValue)  } )
oView:SetFieldAction( 'GI2_LOCFIM', { |oView, cIDView, cField, xValue| SetTrecho(oView, cIDView, cField, xValue)  } )

// Formata campo
oView:SetFieldAction('ZTP_SEQ', { |oView, cIDView, cField, xValue| FormataSeq(oView, cIDView, cField, xValue)  } )

oView:AddIncrementField('VIEW_G5I','G5I_ITEM')


oView:CreateHorizontalBox('SUPERIOR',40)	
oView:CreateHorizontalBox('MEIO',15)
oView:CreateVerticalBox('MEIOESQ'	, 50, 'MEIO')
oView:CreateVerticalBox('MEIODIR'	, 50, 'MEIO')
oView:CreateHorizontalBox('INFERIOR',45)

oView:SetOwnerView('VIEW_GI2','SUPERIOR')
oView:SetOwnerView('VIEW_ZTP','MEIOESQ' )
oView:AddOtherObject("OTHER_PANEL1", {|oPanel| InsButton(oPanel)})
oView:SetOwnerView("OTHER_PANEL1",'MEIODIR')
oView:SetOwnerView('VIEW_G5I','INFERIOR')

// Liga a identificacao do componente
oView:EnableTitleView('VIEW_GI2',STR0016)	//"Definir Linha"
oView:EnableTitleView('VIEW_ZTP',STR0017)	//"Inserir Trecho"
oView:EnableTitleView('OTHER_PANEL1',STR0018)	//"_"
oView:EnableTitleView('VIEW_G5I',STR0019)	//"Trechos da Linha."

Return ( oView )


//------------------------------------------------------------------------------------------
/*/{Protheus.doc} MenuDef()
Definição do Menu
 
@sample	MenuDef()
 
@return	aRotina - Array com opções do menu
 
@author	Lucas Brustolin -  Inovação
@since		09/10/2014
@version	P12
/*/
//------------------------------------------------------------------------------------------

Static Function MenuDef()

Local aRotina	:= {}
Local oModel	:= FwModelActive()

ADD OPTION aRotina TITLE STR0003 	ACTION 'VIEWDEF.GTPA002' OPERATION 2 ACCESS 0 // #Visualizar
ADD OPTION aRotina TITLE STR0004	ACTION 'VIEWDEF.GTPA002' OPERATION 3 ACCESS 0 // #Incluir
ADD OPTION aRotina TITLE STR0005   ACTION 'VIEWDEF.GTPA002' OPERATION 4 ACCESS 0 // #Alterar
ADD OPTION aRotina TITLE STR0006   ACTION 'VIEWDEF.GTPA002' OPERATION 5 ACCESS 0 // #Excluir

Return ( aRotina )

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} GTPA2Pre()

Habilita  manipulacao do Grid, Pre-valid edição do modelo.

@Param		oModel = Modelo de dados
@sample	GTPA2Pre(oModel)
 
@return	
 
@author	Lucas Brustolin -  Inovação
@since		25/03/2015
@version	P12
/*/
//------------------------------------------------------------------------------------------
Static Function GTPA2Pre(oModel)

Local nOpc := oModel:GetOperation()

If nOpc = MODEL_OPERATION_UPDATE

	oModel:GetModel('GRIDG5I'):SetNoInsertLine()// Nao Permite inclusao no grid
	oModel:GetModel('GRIDG5I'):SetNoUpdateLine(.F.)// Permite Alteração no grid
	oModel:GetModel('GRIDG5I'):SetNoDeleteLine()// Nao Permite exclusao no grid

EndIf

Return(.T.)

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} GTPA002()
Rotina responsavel em bloquear a exclusão da linha caso a mesma esteja sendo usada
no cadastro de horários/servicos, caso contrário a mesma será excluída com suas seções (GI3/GI4)

@sample	GTPA002()
 
@return	lRet Retorna valor logico da validacao do modelo.
 
@author	Lucas Brustolin -  Inovação
@since		25/03/2015
@version	P12
/*/
//------------------------------------------------------------------------------------------

Static Function GTPA2Vld(oModel)

Local aArea		:= GetArea()
Local nOperation	:= oModel:GetOperation()
Local cLinha		:= oModel:GetValue('FIELDGI2','GI2_COD')
Local oMdl003		:= Nil
Local lRet			:= .T.

If nOperation == MODEL_OPERATION_DELETE

 
	DbSelectArea("GIE")
	DbSetOrder(2) // GIE_FILIAL+GIE_LINHA+GIE_SENTID+GIE_HORCAB

	If GIE->( DbSeek(xFilial("GIE") + cLinha ) )
		Help( ,, 'Help',"GTPA002", STR0026, 1, 0 )// "A linha não poderá ser excluída enquanto estiver relacionada com o cadastro de Horários/Serviços"
		lRet := .F.
	EndIf		

	DbSelectArea("GI3")
	DbSetOrder(1)
	
	If lRet .And. GI3->( DbSeek(xFilial("GI3") + cLinha) )
		
		// Caso deseja sinalizar o usuario sobre exclusão dos trechos, descomentar o codido abaixo
		//If MsgYesNo("Os trechos da linha também serão excluídos, deseja confirmar a exclusão?","Atenção")
				
			oMdl003 := FwLoadModel("GTPA003")
			oMdl003:SetOperation(MODEL_OPERATION_DELETE)	
			oMdl003:Activate()	
			
			If oMdl003:VldData()
				FwFormCommit(oMdl003)		
			Else
				JurShowErro( oMdl003:GetModel():GetErrormessage() )
				lRet := .F.
			EndIf
		//Else
			//lRet := .F.
		//EndIf 
		
	EndIf

EndIf   

RestArea(aArea)

Return ( lRet )

//+--------------------------------------------------------------------------
/*/{Protheus.doc} 
LoadStruZTP
Description
Cria estrutura no (Model,View) virtual. Estrutura para auxiliar na inserção dos trechos  
@owner lucas.brustolin
@author lucas.brustolin
@since 11/02/2015
@param 	oPar1  --> Objeto com a estrutura dos dados para alteração
			a passagem deve ocorrer por parametro
		lPar1  --> indica qual tipo de estrutura carregar
			-----> .T. = Model (Default)
			-----> .F. = View

@sample Samples
@version P12
/*/
//+--------------------------------------------------------------------------

Static Function LoadStruZTP(oStruct, lView)

Local aArea   := GetArea()
Local bVld1	:= FwBuildFeature(1, "Vazio() .Or. Positivo( Val(FwFldGet('ZTP_SEQ')) ) ")	
Local bVld2	:= FwBuildFeature(1, "Vazio() .Or. ExistCpo('GI1')")	
Local bRelac  := { || }

DEFAULT lView := .F.

//-------------------------------+
// lView = .T. - Estrutura Model |
//-------------------------------+
If !lView
	
	// ZTP_SEQ - Sequencia do trecho
	oStruct:AddField( ;
	                "Seq."       		, ;              	// [01] Titulo do campo
	                "Seq."         		, ;              	// [02] ToolTip do campo
	                "ZTP_SEQ" 			, ;              	// [03] Id do Field
	                'C'               	, ;              	// [04] Tipo do campo
	                nTamSeq           	, ;              	// [05] Tamanho do campo
	                0                 	, ;              	// [06] Decimal do campo
	                bVld1				, ;              	// [07] Code-block de validação do campo
	                Nil	           	, ;              	// [08] Code-block de validação When do campo
	                Nil              	, ;        		// [09] Lista de valores permitido do campo
	                Nil               	, ;              	// [10] Indica se o campo tem preenchimento obrigatório
	                Nil                , ;              	// [11] Code-block de inicializacao do campo
	                Nil               , ;              	// [12] Indica se trata-se de um campo chave
	                .F.                , ;              	// [13] Indica se o campo pode receber valor em uma operação de update.
	                .T.     )          				  	// [14] Indica se o campo é virtual
	
	
	
	// ZTP_TRECHO - CODIGO DA LOCALIDADE
	oStruct:AddField( ;
	                "Trecho"       		, ;              	// [01] Titulo do campo
	                "Trecho"         	, ;              	// [02] ToolTip do campo
	                "ZTP_TRECHO" 		, ;              	// [03] Id do Field
	                'C'               	, ;              	// [04] Tipo do campo
	                TamSx3("GI1_COD")[1] 					,;             // [05] Tamanho do campo
	                0                 	, ;              	// [06] Decimal do campo
	                bVld2			    , ;             // [07] Code-block de validação do campo
	                Nil	           	, ;              	// [08] Code-block de validação When do campo
	                Nil              	, ;        		// [09] Lista de valores permitido do campo
	                Nil               	, ;              	// [10] Indica se o campo tem preenchimento obrigatório
	                Nil                , ;              	// [11] Code-block de inicializacao do campo
	                Nil               , ;              	// [12] Indica se trata-se de um campo chave
	                .F.                , ;              	// [13] Indica se o campo pode receber valor em uma operação de update.
	                .T.     )          				  	// [14] Indica se o campo é virtual
	                
	               
	// ZTP_DESC - DESCRIÇÃO DA ROTA                 
	oStruct:AddField( ;
	                "Desc. Local." 		, ;              	// [01] Titulo do campo
	                "Desc. Local."		, ;        	// [02] ToolTip do campo
	                "ZTP_DESC" 			, ;              	// [03] Id do Field
	                'C'               	, ;              	// [04] Tipo do campo
	                TamSx3("GI1_DESCRI")[1], ;          	// [05] Tamanho do campo
	                0                 	, ;              	// [06] Decimal do campo
	                Nil             	, ;              	// [07] Code-block de validação do campo
	                Nil          		, ;              	// [08] Code-block de validação When do campo
	                Nil              	, ;        		// [09] Lista de valores permitido do campo
	                Nil               	, ;              	// [10] Indica se o campo tem preenchimento obrigatório
	                Nil                , ;              	// [11] Code-block de inicializacao do campo
	                Nil               	, ;              	// [12] Indica se trata-se de um campo chave
	                .F.                , ;              	// [13] Indica se o campo pode receber valor em uma operação de update.
	                .T.     )          				  	// [14] Indica se o campo é virtual
	                
	
	// GATILHO - ZTP_ROTA                
	oStruct:AddTrigger( ;
		'ZTP_TRECHO'  , ;                  	// [01] Id do campo de origem
		'ZTP_DESC'  , ;                  	// [02] Id do campo de destino
		 { || .T. } , ; 						// [03] Bloco de codigo de validação da execução do gatilho
		 { || Posicione('GI1',1,xFilial('GI1') + FwFldGet('ZTP_TRECHO'), 'GI1_DESCRI') } ) // [04] Bloco de codigo de execução do gatilho
		 

Else
//------------------------------+
// lView = .F. - Estrutura View |
//------------------------------+	

	// ZTP_TRECHO - Sequencia do Trecho 
	oStruct:AddField( ;
					"ZTP_SEQ"		  , ;    	// [01] Campo
					"01"            , ;    	// [02] Ordem
					"Seq."          , ;    	// [03] Titulo
					"Seq."          , ;   	// [04] Descricao
					Nil	            , ;   	// [05] Help
					"GET"           , ;    	// [06] Tipo do campo   COMBO, Get ou CHECK
					"999"    	  	, ;    	// [07] Picture
							         , ;  	// [08] PictVar
					""			 	 , ;		// [09] F3
					.T. 	 		  ,	;    	// [10] Editavel
						            , ;    	// [11] Folder
					  	           , ;    	// [12] Group
						 			  , ;    	// [13] Lista Combo
						            , ;    	// [14] Tam Max Combo
						         	  , ;    	// [15] Inic. Browse
					.T.     )				 	// [16] Virtual
		
	// ZTP_TRECHO - CODIGO DA Trecho 
	oStruct:AddField( ;
					"ZTP_TRECHO"		  , ;    	// [01] Campo
					"02"            , ;    	// [02] Ordem
					"Trecho"          , ;    // [03] Titulo
					"Trecho"          , ;   	// [04] Descricao
					Nil	            , ;   	// [05] Help
					"GET"           , ;    	// [06] Tipo do campo   COMBO, Get ou CHECK
					"@!"        	  , ;    	// [07] Picture
							         , ;  	// [08] PictVar
					"GI1"			  , ;		// [09] F3
					.T. 	 		  ,	;    	// [10] Editavel
						            , ;    	// [11] Folder
					  	           , ;    	// [12] Group
						 			  , ;    	// [13] Lista Combo
						            , ;    	// [14] Tam Max Combo
						         	  , ;    	// [15] Inic. Browse
					.T.     )				 	// [16] Virtual	

	// ZTP_DESC - DESCRIÇÃO DA Trecho 
	oStruct:AddField( ;
					"ZTP_DESC"	 , ;    	// [01] Campo
					"03"            , ;    	// [02] Ordem
					"Desc. Trecho"  , ;    	// [03] Titulo
					"Desc. Trecho"	, ; // [04] Descricao
					Nil	            , ;   	// [05] Help
					"GET"           , ;    	// [06] Tipo do campo   COMBO, Get ou CHECK
					"@!"        	  , ;    	// [07] Picture
							         , ;  	// [08] PictVar
					""  			  , ;		// [09] F3
					.F. 	 		  ,	;    	// [10] Editavel
						            , ;    	// [11] Folder
					  	           , ;    	// [12] Group
						 			  , ;    	// [13] Lista Combo
						            , ;    	// [14] Tam Max Combo
						         	  , ;    	// [15] Inic. Browse
					.T.     )				 	// [16] Virtual		 								
	
EndIf
	
RestArea( aArea )

Return

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} InsButton()
Insere os botões para manipulação dos trechos. 
Inserir, Alterar e Remover
 
@sample	GTPA002()
  
@author	Lucas Brustolin -  Inovação
@since		09/10/2014
@version	P12
/*/
//------------------------------------------------------------------------------------------

Static Function InsButton( oPanel )

Local lExclui := .T.


		//-- Insere botao no objeto oPanel
		@ 23, 010 Button STR0027 	Size 40, 15 Message STR0027		Pixel; // "Inserir"
			Action  InsTrecho() of oPanel

		//-- Insere botao no objeto oPanel
		@ 23, 060 Button STR0028 	Size 40, 15 Message STR0028		Pixel; // "Alterar"
			Action  AltExcTrecho(4) of oPanel
			
		//-- Insere botao no objeto oPanel
		@ 23, 110 Button STR0029 	Size 40, 15 Message STR0029		Pixel; // "Remover"
			Action  AltExcTrecho(5) of oPanel	
			
			
Return


//------------------------------------------------------------------------------------------
/*/{Protheus.doc} InsTrecho()
Insere um novo trecho na grid em sequencia, com base no campo SEQ.
 
@sample	GTPA002()
  
@author	Lucas Brustolin -  Inovação
@since		09/10/2014
@version	P12
/*/
//------------------------------------------------------------------------------------------

Static Function InsTrecho()

Local oView		:= FwViewActive()
Local oModel		:= oView:GetModel()
Local oField		:= oView:GetModel('FIELDZTP')
Local cSeq			:= AllTrim(oField:GetValue("ZTP_SEQ"))
Local cTrecho		:= AllTrim(oField:GetValue("ZTP_TRECHO"))
Local oTrecho		:= oView:GetModel('GRIDG5I')
Local aTrecho		:= {}
Local nI			:= 0
Local nA			:= 0
Local nY			:= 0


oModel:GetModel('GRIDG5I'):SetNoInsertLine(.F.)// permite inclusao no grid
oModel:GetModel('GRIDG5I'):SetNoDeleteLine(.F.)// permite exclusao no grid
oModel:GetModel('GRIDG5I'):SetNoUpdateLine(.F.)// permite alteração no grid

If !Empty(cSeq) .And. !Empty(cTrecho)	

	// -- Avalia se a sequencia informada é valida
	If VldZTPSeq(3)	
		//-- Adiciona o novo trecho na grid Secoes
		oTrecho:AddLine()
		oTrecho:SetValue("G5I_SEQ", cSeq)
		oTrecho:SetValue("G5I_LOCALI", cTrecho)
		oTrecho:SetValue("G5I_STATUS", "1")
		
		//-- Carrega os trechos da grid Secoes para o array
		For nI := 1 To oTrecho:Length()
			oTrecho:GoLine(nI)
				aAdd(aTrecho,{oTrecho:GetValue("G5I_SEQ"), ;
								oTrecho:GetValue("G5I_LOCALI"), ;
								oTrecho:GetValue("G5I_KM"), ;
								oTrecho:GetValue("G5I_STATUS"), ;
								oTrecho:GetLine()	,;
								oTrecho:IsDeleted() } )
			
		Next nI
		
		//-- Ordena array com base no campo sequencia	
		aSort(aTrecho,,,{|x,y| x[1] < y[1] })
		
		
		For nY := 1 To Len(aTrecho)	
			//-- Reposiciona na linha do Grid 
				oTrecho:GoLine(nY)
				
				//-- LINHA GRID DELETADO POREM Reg. NAO DELETADO
				If oTrecho:IsDeleted() .And. !aTrecho[nY][6]
					oTrecho:UnDeleteLine()
		
					oTrecho:SetValue("G5I_SEQ"		, aTrecho[nY][1])
					oTrecho:SetValue("G5I_LOCALI"	, aTrecho[nY][2])
					oTrecho:SetValue("G5I_KM"		, aTrecho[nY][3])
					oTrecho:SetValue("G5I_STATUS"	, aTrecho[nY][4])	
	
				//-- LINHA GRID NAO DELETADO POREM Reg. DELETADO
				ElseIf !oTrecho:IsDeleted() .And. aTrecho[nY][6]

					oTrecho:SetValue("G5I_SEQ"		, aTrecho[nY][1])
					oTrecho:SetValue("G5I_LOCALI"	, aTrecho[nY][2])
					oTrecho:SetValue("G5I_KM"		, aTrecho[nY][3])
					oTrecho:SetValue("G5I_STATUS"	, aTrecho[nY][4])
					
					oTrecho:DeleteLine()								 

				Else
				
					oTrecho:SetValue("G5I_SEQ"		, aTrecho[nY][1])
					oTrecho:SetValue("G5I_LOCALI"	, aTrecho[nY][2])
					oTrecho:SetValue("G5I_KM"		, aTrecho[nY][3])
					oTrecho:SetValue("G5I_STATUS"	, aTrecho[nY][4])	
				
				EndIf
							
		Next 
		
		oTrecho:GoLine(1)
		
		//-- Limpa os campos apos insercao
		oField:ClearField("ZTP_SEQ")
		oField:ClearField("ZTP_TRECHO")
		oField:ClearField("ZTP_DESC")
					
		oView:Refresh()		
	EndIf
EndIf	

oModel:GetModel('GRIDG5I'):SetNoInsertLine()// Nao permite inclusao no grid
oModel:GetModel('GRIDG5I'):SetNoDeleteLine()// Nao permite exclusao no grid
	
Return
//------------------------------------------------------------------------------------------
/*/{Protheus.doc} InsTrecho()
Altera e Exclui um trecho na grid.
 
@sample	GTPA002()
  
@author	Lucas Brustolin -  Inovação
@since		09/10/2014
@version	P12
/*/
//------------------------------------------------------------------------------------------
Static Function AltExcTrecho(nOpc)

Local oView		:= FwViewActive()
Local oModel		:= oView:GetModel()
Local oField		:= oView:GetModel('FIELDZTP')
Local cSeq			:= AllTrim(oField:GetValue("ZTP_SEQ"))
Local cTrecho		:= AllTrim(oField:GetValue("ZTP_TRECHO"))
Local oTrecho		:= oView:GetModel('GRIDG5I')

oModel:GetModel('GRIDG5I'):SetNoInsertLine(.F.)// permite inclusao no grid
oModel:GetModel('GRIDG5I'):SetNoDeleteLine(.F.)// permite exclusao no grid
oModel:GetModel('GRIDG5I'):SetNoUpdateLine(.F.)// permite alteração no grid

// nOpc : 4 - Alteração 5 - Exclusão

If nOpc = 4

	If !Empty(cSeq) .And. !Empty(cTrecho)	
	
		If VldZTPSeq(nOpc) 
			//-- Procura a sequencia no grid  na qual deseja alterar o registro
			If oTrecho:SeekLine({ {"G5I_SEQ",cSeq} })
				aAdd(aTrechoAlt, oTrecho:GetValue("G5I_LOCALI") )
				oTrecho:SetValue("G5I_LOCALI",cTrecho )					
			EndIf		
		EndIf
	EndIf
		
ElseIf nOpc = 5

	If !Empty(cSeq)
	
		If VldZTPSeq(nOpc) 
			//-- Procura a sequencia nno grid  na qual deseja alterar o registro
			If oTrecho:SeekLine({ {"G5I_SEQ",cSeq} })
				oTrecho:DeleteLine()					
			EndIf		
		EndIf
	
	EndIf

EndIf


//-- Limpa os campos apos insercao
oField:ClearField("ZTP_SEQ")
oField:ClearField("ZTP_TRECHO")
oField:ClearField("ZTP_DESC")

oModel:GetModel('GRIDG5I'):SetNoInsertLine()// permite inclusao no grid
oModel:GetModel('GRIDG5I'):SetNoDeleteLine()// permite exclusao no grid


//-- Posiciona na primeira linha.
oTrecho:GoLine(1)
oView:Refresh()	
	
Return



//------------------------------------------------------------------------------------------
/*/{Protheus.doc} SetTrecho()
Realiza o gatilho do cabeçalho para grid. Onde é definido 
a localidade de origem e destino da linha.
 
@sample	GTPA002()
  
@author	Lucas Brustolin -  Inovação
@since		09/10/2014
@version	P12
/*/
//------------------------------------------------------------------------------------------

Static Function SetTrecho(oView, cIDView, cField, xValue)

Local oModel		:= oView:GetModel()
Local nOpc			:= oModel:GetOperation()
Local oTrecho		:= oModel:GetModel('GRIDG5I')

oModel:GetModel('GRIDG5I'):SetNoInsertLine(.F.)// permite inclusao no grid
oModel:GetModel('GRIDG5I'):SetNoDeleteLine(.F.)// permite exclusao no grid
oModel:GetModel('GRIDG5I'):SetNoUpdateLine(.F.)// permite alteração no grid

If !oTrecho:SeekLine({{ "G5I_LOCALI", xValue }}) 

	If cField = "GI2_LOCINI"
		oTrecho:GoLine(1)	
		
		// Guarda a localidades em caso de alteracao
		If nOpc = MODEL_OPERATION_UPDATE .And. !Empty(oTrecho:GetValue("G5I_LOCALI"))
			aAdd(aTrechoAlt,oTrecho:GetValue("G5I_LOCALI"))
		EndIf
		
		oTrecho:SetValue("G5I_SEQ", StrZero(1,nTamSeq) )
		oTrecho:SetValue("G5I_LOCALI",xValue)
		oTrecho:SetValue("G5I_STATUS", "1")
	ElseIf cField = "GI2_LOCFIM"		
		If !oTrecho:SeekLine({{ "G5I_SEQ", Replicate("9",nTamSeq ) }}) 
			If oTrecho:Length() >= 1 
				oTrecho:GoLine( oTrecho:AddLine() )
			EndIf		
		EndIf			
		
		// Guarda a localidades em caso de alteracao
		If nOpc = MODEL_OPERATION_UPDATE .And. !Empty(oTrecho:GetValue("G5I_LOCALI"))
			aAdd(aTrechoAlt,oTrecho:GetValue("G5I_LOCALI"))
		EndIf
		
		oTrecho:SetValue("G5I_SEQ", Replicate("9",nTamSeq ) )
		oTrecho:SetValue("G5I_LOCALI",xValue)
		oTrecho:SetValue("G5I_STATUS", "1")
		oTrecho:GoLine(1)
	
	EndIf

	oView:Refresh()
	
Else
	
	Help( ,, 'Help',"GTPA002", STR0023, 1, 0 )//O trecho informado já foi definido para uma outra sequência.

EndIf

oModel:GetModel('GRIDG5I'):SetNoInsertLine()// permite inclusao no grid
oModel:GetModel('GRIDG5I'):SetNoDeleteLine()// permite exclusao no grid


Return()

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} FormataSeq()
Formata a sequencia digitada, exemplo: tamanho do campo com zero a esquerda.
 
@sample	GTPA002()
  
@author	Lucas Brustolin -  Inovação
@since		09/10/2014
@version	P12
/*/
//------------------------------------------------------------------------------------------
Static Function FormataSeq(oView, cIDView, cField, xValue)

Local oModel	:= oView:GetModel()
Local oField	:= oModel:GetModel('FIELDZTP')
Local oTrecho	:= oView:GetModel('GRIDG5I')

// Formata valor da Sequencia
oField:SetValue("ZTP_SEQ", StrZero(Val(xValue), nTamSeq) )
// Refresh na tela

oTrecho:GoLine(1)

oView:Refresh()

Return 

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} VldZTPSeq()
Valida a sequencia digitada conforme ação executada (Inserção/Alteração/Remoção)
 
@sample	GTPA002()
  
@author	Lucas Brustolin -  Inovação
@since		09/10/2014
@version	P12
/*/
//------------------------------------------------------------------------------------------

Static Function VldZTPSeq(nOpc)

Local oView		:= FwViewActive()
Local oField		:= oView:GetModel('FIELDZTP')
Local oTrecho		:= oView:GetModel('GRIDG5I')
Local cSeq			:= AllTrim(oField:GetValue("ZTP_SEQ"))
Local cTrecho		:= AllTrim(oField:GetValue("ZTP_TRECHO")) 
Local nSeq			:= Val(cSeq)
Local lRet			:= .T.


//-- Avalia Sequencia: Não poderá definir sendo igual a 0, 001 ou Fim 999.
If nSeq = 0 .Or. cSeq = StrZero(1, nTamSeq).Or. cSeq = Replicate("9",nTamSeq)
	Help( ,, 'Help',"GTPA002", STR0021, 1, 0 )//A sequência informada não poderá ser igual a de inicio, fim ou zero.
	lRet := .F.
EndIf


//-- Validação da inserção do trecho
If lRet .And. nOpc = 3
	//-- Avalia Sequencia: Nao podera ter sido definida por algum trecho.
	If oTrecho:SeekLine( {{"G5I_SEQ",StrZero(nSeq, nTamSeq)}}) 
		Help( ,, 'Help',"GTPA002", STR0022, 1, 0 )//A sequência informada já foi definida para um outro trecho.
		lRet := .F.
	EndIf
	
	If lRet 
		//-- Avalia Trecho: Se o mesmo já foi inserido.
		If oTrecho:SeekLine( {{"G5I_LOCALI", cTrecho}})  
			Help( ,, 'Help',"GTPA002", STR0023, 1, 0 )//O trecho informado já foi definido para uma outra sequência.
			lRet := .F.
		EndIf
	EndIf
	
//-- Validação da alteração do trecho
ElseIf lRet .And. nOpc = 4
	
	//--Avalia Sequencia e Trecho: Se os dados de alteracao sao os mesmos no qual se deseja alterar.
	If lRet .And. oTrecho:SeekLine({ {"G5I_SEQ",cSeq},{"G5I_LOCALI", cTrecho} })  
		Help( ,, 'Help',"GTPA002", STR0024, 1, 0 ) //Sequência e Trecho já foram definidos na seção abaixo.
		lRet := .F.
	EndIf
	
	//-- Avalia Sequencia: Se a sequencia informada consta no trecho para efetuar alteracao da mesma.
	If lRet .And. !oTrecho:SeekLine({ {"G5I_SEQ",cSeq} })
		Help( ,, 'Help',"GTPA002", STR0025, 1, 0 )//A sequência informada não consta em nenhum trecho abaixo:
		lRet := .F.
	EndIf

//-- Validação da remoção do trecho
ElseIf nOpc = 5

	//-- Avalia Sequencia: Se a sequencia informada consta no trecho para efetuar o delete da mesma.
	If lRet .And. !oTrecho:SeekLine({ {"G5I_SEQ",cSeq} })
		Help( ,, 'Help',"GTPA002", STR0025, 1, 0 )//A sequência informada não consta em nenhum trecho abaixo:
		lRet := .F.
	EndIf

EndIf

oTrecho:GoLine(1)

Return(lRet)

//------------------------------------------------------------------------------------------
/*/{Protheus.doc} GTPA2GRV()
Realiza a gravação da linha e gera os possiveis trechos (Sentido IDA/VOLTAA) na GI3,GI4 
com base nos trechos da linha.

@sample	GTPA002()
  
@author	Inovação
@since		09/10/2014
@version	P12
/*/
//------------------------------------------------------------------------------------------

Static Function GTPA2GRV(oModel)

//--Bk Area
Local aArea		:= GetArea()
Local aAreaGI3	:= GI3->(GetArea())
Local aAreaGI4	:= GI4->(GetArea())
Local aAreaGID	:= GID->(GetArea())

//--Var do fonte GTPA003
Local oGTPA003	:= Nil
Local oFieldGI3	:= Nil
Local oGridGI4	:= Nil
//---------------------
Local oGridG5I	:= Nil
Local cLinha		:= ""
Local cSecao		:= ""
Local cLocOri		:= ""
Local cUltItem	:= ""
Local cStatus		:= ""
Local cStatus1	:= ""
Local cStatus2	:= ""
Local nItem   	:= 1
Local nTamItem	:= 1
Local nOpcx		:= 1
Local aTreSec		:= {}
Local aTrecho		:= {}
Local aDelete		:= {}
Local aTrechoAtu := {}
Local nPos			:= 1
Local nA			:= 1
Local nB			:= 1
Local nC			:= 1
Local n1			:= 1
Local n2			:= 1
Local n3			:= 1
Local n4			:= 1
Local n5			:= 1
Local lAlterado	:= .F.
Local lRet			:= .T.


Begin Transaction 

	oModel:Activate(.T.)
		
	oModel:GetModel('GRIDG5I'):SetNoInsertLine(.F.)// permite inclusao no grid
	oModel:GetModel('GRIDG5I'):SetNoUpdateLine(.F.)// permite inclusao no grid
	oModel:GetModel('GRIDG5I'):SetNoDeleteLine(.F.)// permite exclusao no grid

	nOpcx		:= oModel:GetOperation()	
	oGridG5I	:= oModel:GetModel('GRIDG5I')
	cLinha		:= FwFldGet("GI2_COD")
	nTamItem	:= TamSx3("GI4_ITEM")[1]
	
	//---------------------------------------------------------------------------+ 
	// MONTA ARRAY COM ITINERARIO DE IDA/VOLTA COM BASE NA G5I (SECOES DA LINHA) |
	// ESTE ARRAY SERA UTILIZADO PARA GRAVAR OS TRECHOS DA LINHA GI3/GI4         |
	//---------------------------------------------------------------------------+
	If nOpcx == MODEL_OPERATION_INSERT .Or. nOpcx == MODEL_OPERATION_UPDATE	.Or. nOpcx == MODEL_OPERATION_DELETE	
		
		Do While n1 <= oGridG5I:Length()
			oGridG5I:GoLine(n1)
								
		   	If !oGridG5I:IsDeleted( n1 )   	
				n2 := 1
				cSecOri := StrZero(n1,nTamItem) 			// Sequencia Loc. Origem
				cLocOri := oGridG5I:GetValue('G5I_LOCALI') // Local origem
				cStatus1 := oGridG5I:GetValue('G5I_STATUS') 
								
				aAdd(aTrechoAtu, cLocOri ) 
												   						   
				Do While n2 <= oGridG5I:Length()
					oGridG5I:GoLine(n2)
			   		If !oGridG5I:IsDeleted( n2 )	
						If n2 > n1
					    	cLocDes := oGridG5I:GetValue('G5I_LOCALI') // Locais Destino
					     	cStatus2 := oGridG5I:GetValue('G5I_STATUS')
					     	cSecDes := StrZero(n2,nTamItem)			
					     				
							
							IIf(cStatus1 == "2" .Or. cStatus2 == "2", cStatus := "2", cStatus := "1")
																										
																					
							//-- ITEM + SEQUENCIA ORIGEM + SEQUENCIA DESTINO + TRECHO ORIGEM + TRECHO DESTINO    
						  	Aadd(aTreSec,{STRZERO(nItem++,nTamItem), cSecOri, cSecDes, cLocOri, cLocDes, cStatus })
					  
					  		//-- ITEM + SEQUENCIA DESTINO + SEQUENCIA ORIGEM + TRECHO DESTINO + TRECHO ORIGEM
					     	Aadd(aTreSec,{STRZERO(nItem++,nTamItem), cSecDes, cSecOri, cLocDes, cLocOri, cStatus  }) 			     		
	
							//-- ITEM + SEQUENCIA ORIGEM + SEQUENCIA DESTINO + TRECHO ORIGEM + TRECHO DESTINO    
						  	Aadd(aTrecho,{STRZERO(nItem++,nTamItem), cSecDes, cSecOri, cLocDes, cLocOri, cStatus })
					  
					  		//-- ITEM + SEQUENCIA DESTINO + SEQUENCIA ORIGEM + TRECHO DESTINO + TRECHO ORIGEM
					     	Aadd(aTrecho,{STRZERO(nItem++,nTamItem), cSecOri, cSecDes, cLocOri, cLocDes, cStatus  }) 					     	
					  	
					  	EndIf 	
					 EndIf
					 n2++	  
				EndDo
			Else
				Aadd(aDelete,oGridG5I:GetValue('G5I_LOCALI', n1 ))// Trechos que foram deletados	
			EndIf	  
			n1++ 
		EndDo
	
	
		//------------------------------------------------------------------------------------------+
		// Verifica se os trechos alterados permanecem na grid GI5.                                 |	
		// Caso nao permanecerem os mesmos serao armazenados no aDelete para serem excluidos na GI4 |
		//------------------------------------------------------------------------------------------+
		nPos := 0
		For n1 := 1 To Len(aTrechoAlt)
			If ( nPos := aScan(aTrechoAtu, aTrechoAlt[n1] ) ) == 0
				Aadd(aDelete,aTrechoAlt[n1])
			EndIf
		Next 		
						
		If nOpcx == MODEL_OPERATION_UPDATE		
			DbSelectArea("GI3")
			DbSetOrder(1)
			DbSeek(xFilial("GI3") + cLinha + cSecao  )
		EndIf
		
		//-----------------------------------------------------------------------------------+ 
		// Carrega modelo de dados do cadastro Secoes de uma Linha pois o mesmo será setado  |
		// para receber os dados do ARRAY com todos os possiveis trechos de IDA/VOLTA.       |
		// ----------------------------------------------------------------------------------+
		oGTPA003	:= FwLoadModel("GTPA003")
		oGTPA003:SetOperation(nOpcx)	
		lRet 		:= oGTPA003:Activate()
	
		oFieldGI3	:= oGTPA003:GetModel('GI3MASTER')
		oGridGI4	:= oGTPA003:GetModel('GI4DETAIL')
		
		oGTPA003:GetModel('GI4DETAIL'):SetNoInsertLine(.F.)// permite inclusao no grid
		oGTPA003:GetModel('GI4DETAIL'):SetNoUpdatetLine(.F.)// alteracao no grid
		oGTPA003:GetModel('GI4DETAIL'):SetNoDeleteLine(.F.)// exclusao no grid
			
	
	EndIf
	
//-------------------+
// BLOCO DE INCLUSAO |
// ------------------+
	If lRet .And. nOpcx == MODEL_OPERATION_INSERT 
		
		cSecao		:= GetSxEnum("GI3","GI3_SECAO")
			
		oFieldGI3:SetValue('GI3_LINHA'	, cLinha)
		oFieldGI3:SetValue('GI3_SECAO'	, cSecao)
		oFieldGI3:SetValue('GI3_VIGENC'	, Date())
		
		//Grava trechos da linha
		For n3 := 1 To Len(aTreSec)
			//Sentido de Ida.			
			oGridGI4:GoLine(n3)
			oGridGI4:SetValue('GI4_ITEM'	, AllToChar( aTreSec[n3][1] ) )
			oGridGI4:SetValue('GI4_LINHA'	, cLinha  )
			oGridGI4:SetValue('GI4_SECAO' 	, cSecao  )
			oGridGI4:SetValue('GI4_SECORI'	, aTreSec[n3][2] )
			oGridGI4:SetValue('GI4_SECDES'	, aTreSec[n3][3] )
			oGridGI4:SetValue('GI4_LOCORI'	, aTreSec[n3][4] )
			oGridGI4:SetValue('GI4_LOCDES'	, aTreSec[n3][5] )
			oGridGI4:SetValue('GI4_VIGENC'	, Date() )
			oGridGI4:SetValue('GI4_SENTID'	, '1')
			oGridGI4:SetValue('GI4_STATUS'	, aTreSec[n3][6] )
			oGridGI4:AddLine()
		Next n3

		For n5 := 1 To Len(aTrecho)
			//Sentido de Volta.
			oGridGI4:SetValue('GI4_ITEM'	, AllToChar( aTrecho[n5][1] ) )
			oGridGI4:SetValue('GI4_LINHA'	, cLinha  )
			oGridGI4:SetValue('GI4_SECAO' 	, cSecao  )
			oGridGI4:SetValue('GI4_SECORI'	, aTrecho[n5][2] )
			oGridGI4:SetValue('GI4_SECDES'	, aTrecho[n5][3] )
			oGridGI4:SetValue('GI4_LOCORI'	, aTrecho[n5][4] )
			oGridGI4:SetValue('GI4_LOCDES'	, aTrecho[n5][5] )
			oGridGI4:SetValue('GI4_VIGENC'	, Date() )
			oGridGI4:SetValue('GI4_SENTID'	, '2')
			oGridGI4:SetValue('GI4_STATUS'	, aTrecho[n5][6])
			oGridGI4:AddLine()
		Next n5
		
//--------------------+
// BLOCO DE ALTERAÇÃO |
// -------------------+					
	ElseIf lRet .And. nOpcx == MODEL_OPERATION_UPDATE	
		
		// -------------------------------------------------------------------+
		// Verifica se houve Inclusão/Alteração/Exclusão nos Trechos da Linha.|
		// Verifica se o trecho alterado foi novamente incluido, para que o   | 
		// mesmo não seja (regerado) ou seja excluido e incluido novamente.   |
		//--------------------------------------------------------------------+
		For n1 := 1 To oGridG5I:Length()
			oGridG5I:GoLine(n1)
			If oGridG5I:IsInserted() .Or. oGridG5I:IsDeleted() 
				lAlterado := .T.
				Exit
			ElseIf oGridG5I:IsFieldupdated("G5I_LOCALI")
				//-- Verifica se o trecho alterado foi incluido novamente na grid.
				If (nPos := aScan(aTrechoAlt, oGridG5I:GetValue("G5I_LOCALI") ) ) = 0
					lAlterado := .T.
					Exit
				EndIf
				//-- Verifica se o status do trecho foi atualizado.
			ElseIf oGridG5I:IsFieldupdated("G5I_STATUS") 
				lAlterado := .T.
				Exit
			EndIf
		Next
		
		aTrechoAlt := {}
		
		// -------------------------------------------------------------------------------+
		// Toda alteração efetuafa na G5I é gerado um novo array com os possiveis trechos |
		// consequentemente gerando(Incluindo/Alterando/Excluindo) os dados na GI4.       |
		// -------------------------------------------------------------------------------+
		If lAlterado 
		
			cLinha		:= GI3->GI3_LINHA
			cSecao		:= GI3->GI3_SECAO 
			
			oFieldGI3:SetValue('GI3_DTALT'	, Date())
			//-------------------------------------------------------------------+		
			//-- Os trechos deletados/Substituidos na G5I serão deletados da GI4 |
			// ------------------------------------------------------------------+
			For nA := 1 To Len(aDelete) 
				For nB := 1 To oGridGI4:Length()	
					If oGridGI4:SeekLine({{'GI4_LOCORI', aDelete[nA]}}) .Or. oGridGI4:SeekLine({{'GI4_LOCDES', aDelete[nA]}}) 
						oGridGI4:DeleteLine()						
					EndIf		
				Next nB
			Next nA	
			
	 		DbSelectArea("GI4") // Trechos do cadastro de Seções de uma Linha.
			GI4->( DbSetOrder(1) ) // GI4_FILIAL+GI4_LINHA+GI4_SECAO+GI4_LOCORI+GI4_LOCDES+GI4_SENTID
			 
			//Grava trechos da linha
			For n3 := 1 To Len(aTreSec)
							
				If !oGridGI4:SeekLine({ {"GI4_LINHA",cLinha },{"GI4_SECAO", cSecao },{"GI4_LOCORI",aTreSec[n3][4]},{"GI4_LOCDES",aTreSec[n3][5]},{"GI4_SENTID",'1' } })
					oGridGI4:AddLine()									
					oGridGI4:SetValue('GI4_ITEM'	, aTreSec[n3][1] )
					oGridGI4:SetValue('GI4_LINHA'	, cLinha  )
					oGridGI4:SetValue('GI4_SECAO' 	, cSecao  )
					oGridGI4:SetValue('GI4_SECORI'	, aTreSec[n3][2] )
					oGridGI4:SetValue('GI4_SECDES'	, aTreSec[n3][3] )
					oGridGI4:SetValue('GI4_LOCORI'	, aTreSec[n3][4] )
					oGridGI4:SetValue('GI4_LOCDES'	, aTreSec[n3][5] )
					oGridGI4:SetValue('GI4_VIGENC'	, Date() )
					oGridGI4:SetValue('GI4_SENTID'	, '1' )
					oGridGI4:SetValue('GI4_STATUS'	, aTreSec[n3][6] )
				Else
					oGridGI4:SetValue('GI4_ITEM'	, aTreSec[n3][1] )
					oGridGI4:SetValue('GI4_STATUS'	, aTreSec[n3][6] )
				EndIf 
				
			Next n3
	
			For n5 := 1 To Len(aTrecho)
					
				If !oGridGI4:SeekLine({ {"GI4_LINHA",cLinha },{"GI4_SECAO", cSecao },{"GI4_LOCORI",aTrecho[n5][4]},{"GI4_LOCDES",aTrecho[n5][5] },{"GI4_SENTID",'2' } })
					oGridGI4:AddLine()	 
					oGridGI4:SetValue('GI4_ITEM'	, aTrecho[n5][1] )
					oGridGI4:SetValue('GI4_LINHA'	, cLinha  )
					oGridGI4:SetValue('GI4_SECAO' 	, cSecao  )
					oGridGI4:SetValue('GI4_SECORI'	, aTrecho[n5][2] )
					oGridGI4:SetValue('GI4_SECDES'	, aTrecho[n5][3] )
					oGridGI4:SetValue('GI4_LOCORI'	, aTrecho[n5][4] )
					oGridGI4:SetValue('GI4_LOCDES'	, aTrecho[n5][5] )
					oGridGI4:SetValue('GI4_VIGENC'	, Date() )
					oGridGI4:SetValue('GI4_SENTID'	, '2')
					oGridGI4:SetValue('GI4_STATUS'	, aTrecho[n5][6])
				Else
					oGridGI4:SetValue('GI4_ITEM'	, aTrecho[n5][1] )
					oGridGI4:SetValue('GI4_STATUS'	, aTrecho[n5][6])
				EndIf
				
			Next n5
			
			//-----------------------------------------------------------------------------+
			// Sinaliza ao cadastro de horarios/servicos que o mesmo deve ser atualizado.  |
			// por conta da alteração nos trechos da Linha.                                |
			// ----------------------------------------------------------------------------+
		
			//-- Posiciona registros da GID para o modelo abrir
			DbSelectArea("GID") //-- Cabeçalho do cadastro de horarios/servicos
			DbSetOrder(2) //-- GID_FILIAL+GID_LINHA+GID_SENTID+GID_HORCAB
			DbSeek(xFilial("GID") + cLinha)
			
			While !Eof() .And. ( GID->GID_FILIAL + GID->GID_LINHA == xFilial("GID") + cLinha )
				RecLock("GID", .F. ) 
				GID->GID_ATUALI := '1'
				GID->( MsUnlock() )
				GID->( DbSkip() )
			EndDo
			
		EndIf
		
	EndIf
	

	//---------------------------------------+
	// REALIZA A GRAVACAO DOS DADOS GI3 e GI4|
	// --------------------------------------+
 	If lRet .And. (lAlterado .Or. nOpcx == MODEL_OPERATION_INSERT)		
		If oGTPA003:VldData() 		
			FwFormCommit(oGTPA003)				
			//-- Desativa o Objeto
			oGTPA003:DeActivate()
			oGTPA003:Destroy()									
		Else
			JurShowErro( oGTPA003:GetModel():GetErrormessage() )
			lRet := .F.			
		EndIf		
	EndIf 

	//---------------------------------------+
	// REALIZA A GRAVACAO DOS DADOS GI2 e G5I|
	// --------------------------------------+	
	If lRet .And. oModel:VldData()
		FwFormCommit(oModel)
		oModel:DeActivate()
	Else
		JurShowErro( oModel:GetModel():GetErrormessage() )	
		lRet := .F.		
	EndIf
	
End Transaction


RestArea( aAreaGI3 )
RestArea( aAreaGI4 )	
RestArea( aAreaGID )	
RestArea(aArea)

Return(lRet)	


//-------------------------------------------------------------------
/*/{Protheus.doc} AF036VLBEM

Valida digitação do Status do Trecho.(Tabela G5I). 

@author Totvs
@since 14/01/2014
@version 1.0
/*/

*/
//-------------------------------------------------------------------
Static Function GTPA2LinOK()

Local oModel			:= FWModelActive()
Local oTrechos		:= oModel:GetModel("GRIDG5I")
Local cSequencia		:= oTrechos:GetValue("G5I_SEQ")
Local cStatus			:= oTrechos:GetValue("G5I_STATUS")
Local lRet 			:= .T.

If ( cSequencia == StrZero(1,nTamSeq) .Or. cSequencia == Replicate("9",nTamSeq) ) .And. cStatus == "2"  

	Help(" ",1,"GTPA002",,STR0030,1,0)//"O trecho de origem/destino da linha não pode ser desativado."
	lRet := .F.

EndIf	

Return lRet