#Include 'Protheus.ch'
#Include 'RwMake.ch'
#Include 'FwMvcDef.CH'
#Include 'Tafamon.ch'

#Define aTafSocial {   {"TAF050Grv","TAF050Vld", "TAF050Xml","C1E","S-1000"} ,; // 01 - 1000
						  {"TAF232Grv","TAF232Vld", "TAF232Xml","C8R","S-1010"} ,; // 02 - 1010
		                {"TAF246Grv","TAF246Vld", "TAF246Xml","C99","S-1020"} ,; // 03 - 1020
		                {"TAF235Grv","TAF235Vld", "TAF235Xml","C8V","S-1030"} ,; // 04 - 1030
		                {"TAF236Grv","TAF236Vld", "TAF236Xml","C8X","S-1040"} ,; // 05 - 1040
		                {"TAF238Grv","TAF238Vld", "TAF238Xml","C90","S-1050"} ,; // 06 - 1050
		                {"TAF253Grv","TAF253Vld", "TAF253Xml","C92","S-1060"} ,; // 07 - 1060
		                {"TAF245Grv","TAF245Vld", "TAF245Xml","C93","S-1070"} ,; // 08 - 1070
		                {"TAF248Grv","TAF248Vld", "TAF248Xml","C8W","S-1080"} ,; // 09 - 1080
		                {"TAF249Grv","TAF249Vld", "TAF249Xml","C8Y","S-1100"} ,; // 10 - 1100
		                {"TAF250Grv","TAF250Vld", "TAF250Xml","C91","S-1200"} ,; // 11 - 1200
		                {"TAF271Grv","TAF271Vld", "TAF271Xml","CMN","S-1310"} ,; // 12 - 1310
		                {"TAF288Grv","TAF288Vld", "TAF288Xml","CMN","S-1320"} ,; // 13 - 1320
		                {"TAF289Grv","TAF289Vld", "TAF289Xml","CMN","S-1330"} ,; // 14 - 1330
		                {"TAF290Grv","TAF290Vld", "TAF290Xml","CMN","S-1340"} ,; // 15 - 1340
		                {"TAF272Grv","TAF272Vld", "TAF272Xml","CMR","S-1350"} ,; // 16 - 1350
		                {"TAF252Grv","TAF252Vld", "TAF252Xml","C8Q","S-1360"} ,; // 17 - 1360
		                {"TAF255Grv","TAF255Vld", "TAF255Xml","C9B","S-1370"} ,; // 18 - 1370
		                {"TAF274Grv","TAF274Vld", "TAF274Xml","CMX","S-1400"} ,; // 19 - 1400
		                {"TAF256Grv","TAF256Vld", "TAF256Xml","C9V","S-2100"} ,; // 21 - 2100
		                {"TAF278Grv","TAF278Vld", "TAF278Xml","C9V","S-2200"} ,; // 22 - 2200
		                {"TAF275Grv","TAF275Vld", "TAF275Xml","CRA","S-2220"} ,; // 23 - 2220
		                {"TAF276Grv","TAF276Vld", "TAF276Xml","CRB","S-2240"} ,; // 24 - 2240
		                {"TAF257Grv","TAF257Vld", "TAF257Xml","CM0","S-2260"} ,; // 25 - 2260
		                {"TAF258Grv","TAF258Vld", "TAF258Xml","C8B","S-2280"} ,; // 26 - 2280
		                {"TAF259Grv","TAF259Vld", "TAF259Xml","CM4","S-2300"} ,; // 27 - 2300
		                {"TAF260Grv","TAF260Vld", "TAF260Xml","CM6","S-2320"} ,; // 28 - 2320
		                {"TAF281Grv","TAF281Vld", "TAF281Xml","CRE","S-2325"} ,; // 29 - 2325
		                {"TAF291Grv","TAF291Vld", "TAF291Xml","CRF","S-2330"} ,; // 30 - 2330
		                {"TAF260Grv","TAF260Vld", "TAF260Xml","CM5","S-2340"} ,; // 31 - 2340
		                {"TAF287Grv","TAF287Vld", "TAF287Xml","CRH","S-2345"} ,; // 32 - 2345
		                {"TAF264Grv","TAF264Vld", "TAF264Xml","CM9","S-2360"} ,; // 33 - 2360
		                {"TAF282Grv","TAF282Vld", "TAF282Xml","CRI","S-2365"} ,; // 34 - 2365
		                {"TAF263Grv","TAF263Vld", "TAF263Xml","CM8","S-2400"} ,; // 35 - 2400
		                {"TAF286Grv","TAF286Vld", "TAF286Xml","CRG","S-2405"} ,; // 36 - 2405
		                {"TAF268Grv","TAF268Vld", "TAF268Xml","CRK","S-2420"} ,; // 37 - 2420
		                {"TAF265Grv","TAF265Vld", "TAF265Xml","CMC","S-2440"} ,; // 38 - 2440
		                {"TAF279Grv","TAF279Vld", "TAF279Xml","C9V","S-2600"} ,; // 39 - 2600
		                {"TAF277Grv","TAF277Vld", "TAF277Xml","CRC","S-2620"} ,; // 40 - 2620
		                {"TAF280Grv","TAF280Vld", "TAF280Xml","CRD","S-2680"} ,; // 41 - 2680
		                {"TAF266Grv","TAF266Vld", "TAF266Xml","CMD","S-2800"} ,; // 42 - 2800
		                {"TAF267Grv","TAF267Vld", "TAF267Xml","CMF","S-2820"} ,; // 43 - 2820
		                {"TAF269Grv","TAF269Vld", "TAF269Xml","CMJ","S-2900"} ,; // 44 - 2900 
		                {"TAF303Grv","TAF303Vld", "TAF303Xml","CUO","S-1399"} ,; // 45 - 1399
		                {"","TAF026Vld", "","C0Q","",""},;
			            {"","TAF027Vld", "","C0R","",""},;
			            {"","TAF029Vld", "","C0T","",""},;
			            {"","TAF031Vld", "","C0W","",""},;
			            {"","TAF049Vld", "","C1Z","",""},;
			            {"","TAF050Vld", "","C1E","",""},;
			            {"","TAF051Vld", "","C1G","",""},;
			            {"","TAF052Vld", "","C2J","",""},;
			            {"","TAF053Vld", "","C1H","",""},;
			            {"","TAF054Vld", "","C2K","",""},;
			            {"","TAF055Vld", "","C1J","",""},;
			            {"","TAF056Vld", "","C1K","",""},;
			            {"","TAF057Vld", "","C1L","",""},;
			            {"","TAF058Vld", "","C2L","",""},;
			            {"","TAF059Vld", "","C1N","",""},;
			            {"","TAF060Vld", "","C1O","",""},;
			            {"","TAF086Vld", "","C55","",""},;
			            {"","TAF094Vld", "","C5A","",""},;
			            {"","TAF095Vld", "","C5Q","",""},;
			            {"","TAF062Vld", "","C20","",""},;
			            {"","TAF067Vld", "","C3B","",""},;
			            {"","TAF068Vld", "","C4I","",""},;
			            {"","TAF069Vld", "","C4L","",""},;
			            {"","TAF070Vld", "","C40","",""},;
			            {"","TAF071Vld", "","C5I","",""},;
			            {"","TAF072Vld", "","C4Q","",""},;
			            {"","TAF073Vld", "","C4B","",""},;
			            {"","TAF074Vld", "","C6M","",""},;
			            {"","TAF075Vld", "","C4R","",""},;
			            {"","TAF076Vld", "","C4E","",""},;
			            {"","TAF077Vld", "","C5E","",""},;
			            {"","TAF078Vld", "","C58","",""},;
			            {"","TAF081Vld", "","C5F","",""},;
			            {"","TAF082Vld", "","C4F","",""},;
			            {"","TAF085Vld", "","C4N","",""},;
			            {"","TAF087Vld", "","C5Z","",""},;
			            {"","TAF088Vld", "","C4X","",""},;
			            {"","TAF089Vld", "","C59","",""},;
			            {"","TAF091Vld", "","C53","",""},;
			            {"","TAF096Vld", "","C6N","",""},;
			            {"","TAF097Vld", "","C5M","",""},;
			            {"","TAF098Vld", "","C81","",""},;
			            {"","TAF180Vld", "","C3R","",""},;
			            {"","TAF187Vld", "","C6D","",""},;
			            {"","TAF063Vld", "","C2S","",""},;
			            {"","TAF065Vld", "","C49","",""},;
			            {"","TAF066Vld", "","C46","",""},;
			            {"","TAF083Vld", "","C50","",""},;
			            {"","TAF084Vld", "","C5J","",""},;
			            {"","TAF092Vld", "","C5H","",""},;
			            {"","TAF109Vld", "","C6Y","",""},;
			            {"","TAF159Vld", "","C6O","",""},;
			            {"","TAF200Vld", "","C7H","",""},;
			            {"","TAF201Vld", "","C7I","",""},;
			            {"","TAF202Vld", "","C7M","",""},;
			            {"","TAF204Vld", "","C7U","",""},;
			            {"","TAF205Vld", "","C7Z","",""},;
			            {"","TAF207Vld", "","C73","",""},;
			            {"","TAF208Vld", "","C77","",""},; 
			            {"","TAF311Vld", "","CAC","",""},;
			  				{"","TAF319Vld", "","CEA","",""},;
			  				{"","TAF321Vld", "","CEG","",""},;
			  				{"","TAF322Vld", "","CEN","",""},;
			  				{"","TAF323Vld", "","CEJ","",""},;
			  				{"","TAF324Vld", "","CEY","",""},;
			  				{"","TAF325Vld", "","CFK","",""},;  
		          			{"","TAF329Vld", "","CFQ","",""},;
		          			{"","TAF330Vld", "","CFR","",""},; 
		          			{"","TAF331Vld", "","CFS","",""},;
		          			{"","TAF332Vld", "","CFT","",""},; 
		          			{"","TAF334Vld", "","CAY","",""},; 
		   	       		{"","TAF335Vld", "","CFV","",""},; 
		    	      		{"","TAF336Vld", "","CFY","",""},; 
		       	   		{"","TAF337Vld", "","CG0","",""},; 
		          			{"","TAF338Vld", "","CG2","",""},;
			          		{"","TAF339Vld", "","CG3","",""},;
			          		{"","TAF340Vld", "","CG5","",""},;
			          		{"","TAF341Vld", "","CGH","",""},;
				  			{"","TAF342Vld", "","CGI","",""},; 
		       	   		{"","TAF343Vld", "","CGJ","",""},;
		          			{"","TAF344Vld", "","CGK","",""},; 
		          			{"","TAF345Vld", "","CGL","",""},;
			          		{"","TAF346Vld", "","CGM","",""},;
				  			{"","TAF349Vld", "","CEM","",""},; 
				  			{"","TAF350Vld", "","CEX","",""},;
		  		  			{"","TAF351Vld", "","CGO","",""},;
			  				{"","TAF352Vld", "","CGP","",""},; 
		          			{"","TAF353Vld", "","CGQ","",""},;
			          		{"","TAF354Vld", "","CGR","",""},; 
			          		{"","TAF355Vld", "","CGT","",""},; 
			          		{"","TAF356Vld", "","CGU","",""},;
				  			{"","TAF357Vld", "","CGV","",""},; 
		       	   		{"","TAF358Vld", "","CGW","",""},;
		          			{"","TAF359Vld", "","CGY","",""},; 
		          			{"","TAF360Vld", "","CGZ","",""},;
			          		{"","TAF361Vld", "","CAP","",""},;
			          		{"","TAF367Vld", "","CH9","",""},;
			          		{"","TAF372Vld", "","CHD","",""},;	
							{"","TAF064Vld", "","C2N","",""}}							
			            
		                
//-------------------------------------------------------------------
/*/{Protheus.doc} TAFAMON
Monitor de Integracao e validacao do E-Social

@author Rodrigo Aguilar
@since 01/11/2013
@version 1.0

/*/
//-------------------------------------------------------------------                                                   
Function TAFAMON( lIntegOnly )   

Local cNameFun 	 	:= 'TAFAMON'   //Nome da Funcao
Local cTitObrw 	 	:= STR0001     //Monitor de Integração e Validação
Local nOpc    		:= 4  
Local aBtn 		 	:= {{.T.,Nil},{.T.,Nil},{.T.,Nil},{.T.,Nil},{.T.,Nil},{.T.,Nil},{.F.,''},{.T.,STR0002} /*Sair*/,{.T.,Nil},{.T.,Nil},{.T.,Nil},{.T.,Nil},{.T.,Nil},{.T.,Nil} }
Private nServico 		:= 0
Private aFiliais 		:= {}
Private cAliasErr 	:= "CU0"

Default lIntegOnly := .F.
 
//Quando a chamada eh pelo Job2 sempre sera aberto o monitor com os erros de integracao apenas
If lIntegOnly 
	/*If "TAFA062" $ FunName() //NFE
		nServico := 3
	Else
		nServico := 1
	EndIf*/
	
	nServico := 1
	FWExecView( cTitObrw ,cNameFun , nOpc, , , , , aBtn )

//Funcao para chamada do fonte TAFAMON sem a necessidade da criacao de Browse
ElseIf TMONPerg()
	If nServico == 1
	
		//Garanto que a tabela CU0 seja criada caso nao exista
		DbSelectArea("CU0")
		
		//Verifica se a tabela TAFST2 existe no banco do TAF, caso contrario nao abro o monitor 
		If !TCCANOPEN( "TAFST2" )   
			MsgAlert( "Não foram executados os Job´s de integração até o momento, sendo assim, não existem informações a serem exibidas !" )
			Return ( Nil )
		EndIf  
	EndIf 
	FWExecView( cTitObrw ,cNameFun , nOpc, , , , , aBtn )  
EndIf

//Caso seja aberto o monitor com as inconsistencias da integracao preciso encerrar
//a tabela temporária utilizada.
If nServico == 1 
	(cAliasErr)->( DbCloseArea() )
EndIf

Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} ModelDef
Model do Monitor de Integracao e Validacao das informcoes

@Return
oModel - Model Criado 

@author Rodrigo Aguilar
@since 01/11/2013
@version 1.0

/*/
//-------------------------------------------------------------------                                                   
Static Function ModelDef()	                           

Local oStruCU0  := FWFormStruct( 1, 'CU0' )      										    //Estrutura ds Tabela CU0
Local oModel    := MPFormModel():New( 'TAFAMON', , , { |oModel| SaveModel( oModel ) } )   //Model do Monitor

//Realiza a carga dos filtros no Objeto oStruFilt
oStruFilt := FCrtFields( NIL, 1 )

//Cria os campos na tela com os filtros
oModel:AddFields( 'MODEL_FIL', /*cOwner*/, oStruFilt,,,{ |oField, lCopy| loadField(oField, nServico) } )

//Define a chave unica da Grid ( Obrigatorio no MVC, nao usada na aplicacao )
oModel:GetModel( 'MODEL_FIL' ):SetPrimaryKey( { 'INT_DTOCOI' } )

Return ( oModel ) 

//-------------------------------------------------------------------
/*/{Protheus.doc} ViewDef
View do Monitor de Integracao e Validacao das informacoes

@Return
oView - View Criado

@author Rodrigo Aguilar
@since 01/11/2013
@version 1.0

/*/
//-------------------------------------------------------------------                                                                           
Static Function ViewDef()

Local oModel	:= Nil
Local oStruCU0	:= Nil
Local oStruFilt	:= Nil
Local oView		:= Nil

Local cTitFilter := STR0004 						//Filtros Rápidos

Local oBrowse := Nil 								//Browse para a tabela CU0

Local lCheck01 := .T.  								//Variavel referente ao CheckBox 'Registros Integrados'
Local lCheck02 := .T.								//Variavel referente ao CheckBox 'Registros Integ. c/ Inconsistencias'
Local lCheck03 := .T.								//Variavel referente ao CheckBox 'Registros Trasmitidos'
Local lCheck04 := .T.								//Variavel referente ao CheckBox 'Registros Trans. c/Inconsistencias'
Local lCheck05 := .T.                               //Variavel referente ao CheckBox 'Nfe's Autorizadas'
Local lCheck06 := .T.                               //Variavel referente ao CheckBox 'Nfe's Canceladas'

oModel		:= FWLoadModel( 'TAFAMON' ) 		//Carrega Model do Monitor
oStruCU0	:= FWFormStruct( 2, 'CU0' )        	//Carrega estrutura da tabela CU0
oStruFilt	:= FWFormStruct( 2, '' )           	//Carrega estrutura dos filtros
oView		:= FWFormView():New()              	//View do Monitor

//Setando o Model que sera utilizado
oView:SetModel( oModel )

If nServico <> 1
	//Criando os campos de Filtro 
	oStruFilt := FCrtFields( NIL, 2 )               
	
	//Realizando a cricao dos Objetos que serao exiidos na Tela
	oView:AddField( 'VIEW_FIL', oStruFilt, 'MODEL_FIL' )  							  													  						//Campos de Filtro
	oView:AddOtherObject( 'PANEL_EMPTY',  { |oPanel|  } )												   								 						//Espaco em branco no canto superior direito
	oView:AddOtherObject( 'PANEL_STATUS', { |oPanel| FChBtkMon( oPanel, @oBrowse, @lCheck01, @lCheck02, @lCheck03, @lCheck04,@lCheck05,@lCheck06, 1 ) } )		//Status / Botao dos Registros  
	oView:AddOtherObject( 'PANEL_CU0',    { |oPanel| FBrowseMon( @oBrowse, oPanel ) } )							   					  							//Browse com Informacoes  
	oView:AddOtherObject( 'PANEL_BUTTONS',{ |oPanel| FChBtkMon( oPanel, oBrowse, @lCheck01, @lCheck02, @lCheck03, @lCheck04,@lCheck05,@lCheck06, 2 ) } )		//Botoes de Manipulacao das informacoes
	
	//Definicao do Posicionamento dos objetos ( Parte Superior da Tela )
	oView:CreateHorizontalBox( 'PAINEL_GERAL_01', 26 )
	oView:CreateVerticalBox( 'PAINEL_GERAL_01_ESQ', 50,'PAINEL_GERAL_01' )
	oView:CreateVerticalBox( 'PAINEL_GERAL_01_CEN', 42,'PAINEL_GERAL_01' )
	oView:CreateVerticalBox( 'PAINEL_GERAL_01_DIR', 08,'PAINEL_GERAL_01' )
	
	//Definicao do Posicionamento dos objetos ( Parte Inferior da Tela )
	oView:CreateHorizontalBox( 'PAINEL_GERAL_02', 74 )
	oView:CreateVerticalBox( 'PAINEL_GERAL_02_ESQ', 92,'PAINEL_GERAL_02' )
	oView:CreateVerticalBox( 'PAINEL_GERAL_02_DIR', 08,'PAINEL_GERAL_02' )
	
	//Exibe a tela Montada                              
	oView:EnableTitleView( 'VIEW_FIL', cTitFilter )	
	oView:EnableTitleView( 'PANEL_STATUS', Space(500) + "." )
	
	oView:SetOwnerView( 'VIEW_FIL' , 'PAINEL_GERAL_01_ESQ'  )    
	oView:SetOwnerView( 'PANEL_EMPTY' , 'PAINEL_GERAL_01_DIR'  )
	oView:SetOwnerView( 'PANEL_STATUS' , 'PAINEL_GERAL_01_CEN'  )
	oView:SetOwnerView( "PANEL_CU0", 'PAINEL_GERAL_02_ESQ' )    
	oView:SetOwnerView( "PANEL_BUTTONS", 'PAINEL_GERAL_02_DIR' )    
Else
	oView:AddOtherObject( 'PANEL_CU0',    { |oPanel| FBrowseMon( @oBrowse, oPanel ) } )							   					  							//Browse com Informacoes	
	
	oView:CreateHorizontalBox( 'PAINEL_GERAL_02', 100 )
	oView:CreateVerticalBox( 'PAINEL_GERAL_02_ESQ', 100,'PAINEL_GERAL_02' )
	
	oView:SetOwnerView( "PANEL_CU0", 'PAINEL_GERAL_02_ESQ' )
EndIf

Return ( oView )     

//-------------------------------------------------------------------
/*/{Protheus.doc} FChBtkMon
Realiza a criacao dos objetos TCheckBox e Botoes do monitor de integracao

@Param
oPanel   - Panel onde serao criados os objetos
oBrowse  - Objeto referente a Browse da tabela CU0          
lCheck01 - Variavel referente ao CheckBox 'Registros Integrados'
lCheck02 - Variavel referente ao CheckBox 'Registros Integ. c/ Inconsistencias'
lCheck03 - Variavel referente ao CheckBox 'Registros Trasmitidos'
lCheck04 - Variavel referente ao CheckBox 'Registros Trans. c/Inconsistencias'
lCheck05 - Variavel referente ao CheckBox 'Nfe's Autorizadas'
lCheck05 - Variavel referente ao CheckBox 'Nfe's Canceladas'
nOpc     - Opcao para criacao dos botoes

@author Rodrigo Aguilar
@since 06/11/2013
@version 1.0

/*/
//------------------------------------------------------------------- 
Static Function FChBtkMon( oPanel, oBrowse, lCheck01, lCheck02, lCheck03, lCheck04, lCheck05, lCheck06, nOpc )

Local nLinIni := 09     //Define a Linha Inicial dentro do Panel oPanel   
Local nColIni := 05     //Define a Coluna Inicial dentro do Panel oPanel       
Local oView :=	FWViewActive()	//Recuperando o View ativo da interface  

If nOpc == 1
	If nServico == 2
		TCheckBox():New( nLinIni + 10, nColIni + 2, STR0005 , {|| lCheck01 }, oPanel, 100, 210,,{|| lCheck01 := !lCheck01},,,,,,.T.,,, ) //"Registros Integrados" 	
		TCheckBox():New( nLinIni + 22, nColIni + 2, STR0006 , {|| lCheck02 }, oPanel, 100, 210,,{|| lCheck02 := !lCheck02},,,,,,.T.,,, ) //"Registros Integ. c/ Inconsistências"   	
		TCheckBox():New( nLinIni + 34, nColIni + 2, STR0007 , {|| lCheck03 }, oPanel, 100, 210,,{|| lCheck03 := !lCheck03},,,,,,.T.,,, ) //"Registros Transmitidos"  	   		
		TCheckBox():New( nLinIni + 46, nColIni + 2, STR0008 , {|| lCheck04 }, oPanel, 100, 210,,{|| lCheck04 := !lCheck04},,,,,,.T.,,, ) //"Registros Trans. c/ Inconsistências" 		
/*    ElseIf nServico == 3
		TCheckBox():New( nLinIni + 10, nColIni + 2, STR0049 , {|| lCheck02 }, oPanel, 100, 210,,{|| lCheck02 := !lCheck02},,,,,,.T.,,, ) //"Erro no Schema"	
		TCheckBox():New( nLinIni + 22, nColIni + 2, STR0050 , {|| lCheck03 }, oPanel, 100, 210,,{|| lCheck03 := !lCheck03},,,,,,.T.,,, ) //"Transmitido para o Sefaz" 	   		
		TCheckBox():New( nLinIni + 34, nColIni + 2, STR0051 , {|| lCheck04 }, oPanel, 100, 210,,{|| lCheck04 := !lCheck04},,,,,,.T.,,, ) //"Rejeitado pelo Sefaz"  		
		TCheckBox():New( nLinIni + 46, nColIni + 2, STR0052 , {|| lCheck05 }, oPanel, 100, 210,,{|| lCheck05 := !lCheck05},,,,,,.T.,,, ) //"Documento Autorizado" 			
		TCheckBox():New( nLinIni + 58, nColIni + 2, STR0053 , {|| lCheck06 }, oPanel, 100, 210,,{|| lCheck06 := !lCheck06},,,,,,.T.,,, ) //"Documento Cancelado"*/ //NFE	
   EndIf	
	
	If nServico <> 1
		//Criacao dos Botoes
		TButton():New( nLinIni + 10, nColIni + 105, STR0009, oPanel, { || FRenewMon( oBrowse, lCheck01, lCheck02, lCheck03, lCheck04,lCheck05,lCheck06 ) },50,10,,,.F.,.T.,.F.,,.F.,,,.F. )	//Filtrar Registros
		TButton():New( nLinIni + 22, nColIni + 105, STR0010, oPanel, { || FClearFil( @lCheck01, @lCheck02, @lCheck03, @lCheck04, @lCheck05, @lCheck06 ) },50,10,,,.F.,.T.,.F.,,.F.,,,.F. ) 		//Limpar Filtros 	
	EndIf
Else
	TButton():New( nLinIni, nColIni, STR0011, oPanel, { || oBrowse:Refresh()  },30,10,,,.F.,.T.,.F.,,.F.,,,.F. )   		   		//Atualizar
	TButton():New( nLinIni + 12, nColIni, STR0012, oPanel, { || FGoToMon( 2, oBrowse )  },30,10,,,.F.,.T.,.F.,,.F.,,,.F. )  	//Visualizar
 	If nServico == 2
  		TButton():New( nLinIni + 24, nColIni, STR0013, oPanel, { || FGoToMon( 1, oBrowse ) },30,10,,,.F.,.T.,.F.,,.F.,,,.F. )  	//Corrigir
   		TButton():New( nLinIni + 36, nColIni, STR0014, oPanel, { || FLegMon() },30,10,,,.F.,.T.,.F.,,.F.,,,.F. )  				//Legendas 
   	Else
   		TButton():New( nLinIni + 24, nColIni, STR0014, oPanel, { || FLegMon() },30,10,,,.F.,.T.,.F.,,.F.,,,.F. )  				//Legendas 
   	EndIf
EndIf
 
Return ( Nil )   

//-------------------------------------------------------------------
/*/{Protheus.doc} FBrowseMon
Realiza a criacao do Browse da tabela CU0 ( Inconsistencias do Monitor )

@Param
oBrowse  -> Variavel para criacao do Browser  
oPanel   -> Panel onde sera criada a Browse

@author Rodrigo Aguilar
@since 06/11/2013
@version 1.0

/*/
//-------------------------------------------------------------------   
Static Function FBrowseMon( oBrowse, oPanel )   

Local cTitPanel := STR0001	 //Monitor de Integração e Validação	
Local cTitObrw  := STR0015	 //Registros Encontrados

Local cRegInteg   := ""    		     
Local cRegIntcIn  := ""  
Local cRegTrans   := ""               
Local cRegTranIn  := ""  	
Local cExclCmp	 := ""
Local aFields     := {}
Local aAltOrd	    := {}     

Local cArq      := ""
Local aStru     := {} 
Local cAliasTrb := ""
Local aCodFil		:= TAFCodFilErp()

If nServico == 1 
	cRegInteg   := STR0005 //Registros Integrados     		     
	cRegIntcIn  := STR0006 //Registros Integ. c/ Inconsistências   
	cRegTrans   := STR0007 //Registros Transmitidos                
	cRegTranIn  := STR0008 //Registros Trans. c/ Inconsistências   
/*ElseIf nServico == 3    			     	
	cRegIntcIn  := STR0049 //"Erro no Schema"     						
	cRegTrans   := STR0050 //"Transmitido para o Sefaz"                  				
	cRegTranIn  := STR0051 //"Rejeitado pelo Sefaz"     						
	cRegAuto	:= STR0052 //"Documento Autorizado"                               	   
	cRegCanc	:= STR0053 //"Documento Cancelado" */ //NFE
EndIf

//Criacao do Browse
oBrowse:= FWmBrowse():New()
oBrowse:SetOwner( oPanel )

//Quando se tratar de erros na integracao ( TAFST2 X TAF ) eu monto uma tabela temporaria para ler a TAFST2
If nServico == 1

	cAliasErr := "TMP"
	cAliasTrb := GetNextAlias()
	
	aAdd( aStru, { "Tipo", "C", 8, 0 } )
	aAdd( aStru, { "Chave", "C", 30 , 0 } )
	aAdd( aStru, { "Erro", "C", 100, 0 } )
	
	cArq := CriaTrab(aStru,.T.) 
	DbUseArea( .T., __LocalDriver, cArq, cAliasErr, .F., .F. )
	IndRegua( cAliasErr, cArq, "TIPO",,,"Indexando registros..." ) 
	
	//Gera o Arquivo de Trabalho
	xTafSlice( "TAFST2", , "001",, .F., @cAliasTrb,,,aCodFil )
	
	While (cAliasTrb)->( !Eof() )	
		RecLock( cAliasErr, .T. )
			(cAliasErr)->TIPO  := (cAliasTrb)->TAFTPREG 
			(cAliasErr)->CHAVE := (cAliasTrb)->TAFKEY
			
			If (cAliasTrb)->TAFSTATUS == "9"
				(cAliasErr)->ERRO  := "Existem problemas na estrutura do arquivo enviado, consulte o Layout Totvs."
			Else
				(cAliasErr)->ERRO  := "A Filial '" + Alltrim( (cAliasTrb)->TAFFIL ) + "' não existe no cadastro de complemento de empresa."
			EndIf
		(cAliasErr)->( MsUnlock() )
		(cAliasTrb)->( DbSkip() )
	EndDo
	(cAliasTrb)->( DbCloseArea() )
EndIf

//Titulo da Browse
oBrowse:SetDescription( cTitObrw )
oBrowse:SetAlias( cAliasErr ) 

If nServico == 2
	cExclCmp := "CU0_PROTOC,CU0_SERIE,CU0_NUMDOC,CU0_TPMOV,CU0_DTPMOV,CU0_CHVNF,CU0_RECIBO"
/*ElseIf nServico == 3
	cExclCmp := "CU0_TPMOV,CU0_CODSEQ"*/ //NFE
EndIf  

If ( nServico == 2 /* .Or. nServico == 3 */ )
	//Carrega campos da tabela CU0
	aFields := xFunGetSX3( 'CU0', cExclCmp, .T. )
	oBrowse:DisableDetails( )
Else
	aFields := {}
	Aadd( aFields, { "Registro",{||(cAliasErr)->TIPO },"C","@!",,08, 0,,,,,,,,, })
	Aadd( aFields, { "Chave",{|| (cAliasErr)->CHAVE },"C","@!",,30, 0,,,,,,,,, })
	Aadd( aFields, { "Inconsistência",{|| (cAliasErr)->ERRO },"C","@!",,300, 0,,,,,,,,, })
EndIf

/*+-------------------------------------+
  | Altera a Ordem dos campos no Browse |   
  +-------------------------------------+*/
/*If nServico == 3
   	aAltOrd := {{"CU0_DTPMOV",2},{"CU0_SERIE",3},{"CU0_NUMDOC",4}}
	aFields := aClone(xAltOrdArr(aFields,aAltOrd))
EndIf*/ //NFE

//Coloquei essa função por que a rotina não estava respeitando o SetFields.
oBrowse:SetOnlyFields({''})

//Seta os campos da Browse 
oBrowse:SetFields(aFields) 

//Seta os campos do Menu  
oBrowse:SetMenuDef( 'TAFAMON' ) 

//Seta o Titulo da Browse
oBrowse:SetProfileID( cTitPanel )

//Adiciona as Legendas  
oBrowse:AddLegend( "EMPTY(CU0_STATUS)"	 	, "YELLOW"	, cRegInteg) 
oBrowse:AddLegend( "CU0_STATUS == '1' "	, "RED"	, cRegIntcIn)
oBrowse:AddLegend( "CU0_STATUS == '2' "	, "BLUE"	, cRegTrans)
oBrowse:AddLegend( "CU0_STATUS == '3' "	, "BLACK"	, cRegTranIn)

/*If nServico == 2                           
	oBrowse:AddLegend( "EMPTY(CU0_STATUS)"	, "YELLOW"	, cRegInteg) 
	oBrowse:AddLegend( "CU0_STATUS == '1' "	, "RED", cRegIntcIn)
	oBrowse:AddLegend( "CU0_STATUS == '2' "	, "BLUE"	, cRegTrans)
	oBrowse:AddLegend( "CU0_STATUS == '3' "	, "BLACK"	, cRegTranIn)
ElseIf nServico == 3   
	oBrowse:AddLegend( "CU0_STATUS == '1' "	, "RED"		, cRegIntcIn)
	oBrowse:AddLegend( "CU0_STATUS == '2' "	, "BLUE"	, cRegTrans)
	oBrowse:AddLegend( "CU0_STATUS == '3' "	, "BLACK"	, cRegTranIn)
	oBrowse:AddLegend( "CU0_STATUS == '4' "	, "GREEN"	, cRegAuto)    
	oBrowse:AddLegend( "CU0_STATUS == '5' "	, "BROWN"	, cRegCanc)
EndIf*/

oBrowse:Activate() 

If nServico == 2
	oBrowse:SetFilterDefault("( Empty(CU0_CHVNF))")  
/*ElseIf nServico == 3
	oBrowse:SetFilterDefault("(!Empty(CU0_CHVNF))")*/ //NFE 
EndIf   

Return ( Nil )     

//-------------------------------------------------------------------
/*/{Protheus.doc} FRenewMon
Realiza os filtros de acordo com as alteracoes realizadas nos parametros
do relatorio

@Param
oBrowse  -> Variavel para criacao do Browser  
lCheck01 - Variavel referente ao CheckBox 'Registros Integrados'
lCheck02 - Variavel referente ao CheckBox 'Registros Integ. c/ Inconsistencias'
lCheck03 - Variavel referente ao CheckBox 'Registros Trasmitidos'
lCheck04 - Variavel referente ao CheckBox 'Registros Trans. c/Inconsistencias'
lCheck05 - Variavel referente ao CheckBox 'Nfe's Autorizadas'
lCheck06 - Variavel referente ao CheckBox 'Nfe's Canceladas'

@author Rodrigo Aguilar
@since 05/11/2013
@version 1.0

/*/
//-------------------------------------------------------------------   
Static Function FRenewMon( oBrowse, lCheck01, lCheck02, lCheck03, lCheck04, lCheck05, lCheck06 )

Local oModel :=	FWModelActive()										//Recuperando o model ativo da interface

Local cFilter := ''                             					//Variavel que concatena os filtros a serem realizados 
Local lChkBox := .F.

Local oModelFil	:=	oModel:GetModel( 'MODEL_FIL' ) 					//Recuperando o Model do filtro do Monitor

Local cDtIni  := dToS( oModelFil:GetValue( 'INT_DTOCOI' ) )        //Data Inicial do Filtro
Local cDtFin  := dToS( oModelFil:GetValue( 'INT_DTOCOF' ) )        //Data Final do Filtro
Local cFilMon := oModelFil:GetValue( 'INT_FILCOR' )                //Filial escolhida para filtro  
Local cTpMovt := ""
Local lAux    := .F.   

/*If nServico == 3
	oModelFil:GetValue( 'INT_TPMOV' )                 				//Tipo de Movimento
EndIf*/


//Data Inicial e Final Preenchida
If !Empty( cDtIni  ) .And. !Empty( cDtFin  )
	cFilter += "dToS(CU0_DTOCOR) >= '" + cDtIni + "' .AND. dToS(CU0_DTOCOR) <= '" + cDtFin + "'" 
Else                
	//Somente data inicial
	If !Empty( cDtIni  )
		cFilter +=  "dToS(CU0_DTOCOR) >= '" + cDtIni + "'" 
	EndIf
	
	//Somente data final	
	If !Empty( cDtFin  )
		cFilter += "dToS(CU0_DTOCOR) <= '" + cDtFin + "'" 
	EndIf
EndIf   

If nServico == 1   
	//Registros Integrados ?
	If lCheck01	       		
		//Tratamento para verificar se existem filtros predecessores
		If !Empty( cFilter )
			cFilter += " .AND. ( "
		Else
			cFilter += " ( "
		EndIf            
		cFilter += " EMPTY( CU0_STATUS ) "	
		lChkBox := .T.	
	EndIf
EndIf 

//Registros Integ. c/ Inconsistencias
If lCheck02     
	//Tratamento para verificar se existem filtros predecessores
	If !Empty( cFilter )
		If lChkBox
			cFilter += " .OR.  "
		Else
			cFilter += " .AND. ( "
		EndIf
	Else
		cFilter += " ( "
	EndIf   
	cFilter += " CU0_STATUS == '1' "
	lChkBox := .T.	
EndIf
   
//Registros Trasmitidos
If lCheck03     
	//Tratamento para verificar se existem filtros predecessores
	If !Empty( cFilter )
		If lChkBox
			cFilter += " .OR.  "
		Else
			cFilter += " .AND. ( "
		EndIf
	Else
		cFilter += " ( "
	EndIf   
	cFilter += " CU0_STATUS == '2' "
	lChkBox := .T.	
EndIf
		
//Registros Trans. c/Inconsistencias
If lCheck04     
	//Tratamento para verificar se existem filtros predecessores
	If !Empty( cFilter )
		If lChkBox
			cFilter += " .OR.  "
		Else
			cFilter += " .AND. ( "
		EndIf
	Else
		cFilter += " ( "
	EndIf   
	cFilter += " CU0_STATUS == '3' "
	lChkBox := .T.	
EndIf  

//Nfe's Autorizadas
If lCheck05     
	//Tratamento para verificar se existem filtros predecessores
	If !Empty( cFilter )
		If lChkBox
			cFilter += " .OR.  "
		Else
			cFilter += " .AND. ( "
		EndIf
	Else
		cFilter += " ( "
	EndIf   
	cFilter += " CU0_STATUS == '4' "
	lChkBox := .T.	
EndIf	

//Nfe's Canceladas
If lCheck06     
	//Tratamento para verificar se existem filtros predecessores
	If !Empty( cFilter )
		If lChkBox
			cFilter += " .OR.  "
		Else
			cFilter += " .AND. ( "
		EndIf
	Else
		cFilter += " ( "
	EndIf   
	cFilter += " CU0_STATUS == '5' "
	lChkBox := .T.	
EndIf			
          
If !Empty( cFilter ) .And. lChkBox
	cFilter += " ) "
EndIf					       

/*If nServico == 3
	//Define a Filial a ser executado o filtro
	If !Empty( cFilMon )                                           
	
		//Tratamento para verificar se existem filtros predecessores
		If !Empty( cFilter )
			cFilter += " .AND. "
		EndIf  
		
		//Considera apenas 1 Filial ( Selecionada )
		If Alltrim( cFilMon ) <> 'Todas' 	
	
			cFilter += " ( CU0_FILIAL == Padr( '" + cFilMon + "', Len( CU0->CU0_FILIAL ) ) ) "
		//Considera Todas Filiais correntes
		Else
			cFilter += " ( CU0_FILIAL <> Padr( '" + cFilMon + "', Len( CU0->CU0_FILIAL ) ) ) "
		EndiF
	EndIf 
EndIf */ //NFE

If !Empty( cTpMovt )                                           

	//Tratamento para verificar se existem filtros predecessores
	If !Empty(AllTrim(cTpMovt))
		cFilter += " .AND. "
   		cFilter += " ( CU0_TPMOV == '" + Substr(AllTrim(cTpMovt),1,1) + "' ) "   
  	Else
  		cFilter += " ( CU0_TPMOV <> '' ) "
  	EndIf

EndIf    

//Determina o serviço dos registros a serem exibidos
If nServico <> 0 
	If !Empty( cFilter )	
		If nServico == 1   
	   		cFilter += " .AND. " +  " (  Empty(CU0->CU0_CHVNF) ) "		
		/*ElseIf nServico == 3
	   		cFilter +=  " .AND. " +  " ( !Empty(CU0->CU0_CHVNF) ) "*/ //NFE
		EndIf
	EndIf 
EndIf  

//Executa o Filtro na Browse
oBrowse:SetFilterDefault( cFilter )

Return ( Nil )                                     

//-------------------------------------------------------------------
/*/{Protheus.doc} FRenewMon
Realiza a abertura do cadastro selecionado pelo usuario para correcao 
atraves do acao do botao Corrigir    

@Param
nOpc - Define se a chamada eh do botao Corrigir ou do botao visualizar
oBrowse - Objeto do Browse para que seja realizada atualizacao da tela quando necessario

@author Rodrigo Aguilar
@since 05/11/2013
@version 1.0

/*/
//-------------------------------------------------------------------                           
Static Function FGoToMon( nOpc, oBrowse )    

Local cNomFonte := ''   						//Nome do Fonte a que se refere o registro inconsistente 
Local cFunc     := ''           				//Nome da Funcao de validacao a que se refere o registro inconsistente
Local nlI, nPos := 0            				//Variaveis para controle dos lacos de repeticao e aScan da funcao

Local aLogRegMon := {}         					//Array com as inconsistencias encontradas no Valid.
Local aDados     := {}         					//Array com as informacoes a serem gravadas na tabela CU0 ( Inconsistencias )

Local lOk := .F.               					//Retorno da aberura da tela do registro inconsistente para correcao ( 0 = Confirma )

Local cAliasMon := Alltrim( CU0->CU0_ALIAS ) 	//Tabela onde foi encontrada a inconsistencia
Local cXMLMon   := CU0->CU0_XML					//XML do Registro Inconsistente
Local nRecnoMon := CU0->CU0_RECNO				//Recno do Registro Inconsistente

//Verifico se o campo referente ao recno esta vazio, se sim, significa que
//o registro nao foi importado por problemas de estrutura
If CU0->( !Eof() ) .And. Empty( cXMLMon ) .And. nOpc == 1    
	DbSelectArea(cAliasMon)     
	(cAliasMon)->( DbGoTo( nRecnoMon )  )	    
 	If (cAliasMon)->( !Eof() ) 
 	
 		If ( nPos := aScan( aTafSocial, { |x| Alltrim( x[ 04 ] ) == cAliasMon  } ) ) > 0 
 		    
 			If (cAliasMon)->( !Deleted() ) 
		 		cNomFonte := Left( Alltrim( aTafSocial[ nPos, 2 ] ), 3 ) + 'A' + Substr( Alltrim( aTafSocial[ nPos, 2 ] ), 4, 3 )  //Nome do Fonte TAFA...			 		
				lOk := FWExecView( STR0001 , cNomFonte , 4,, {|| .T. } ) == 0 													  //Monitor de Integração e Validação
	            
				If lOk   //Usuario Confirmou a Tela de alteracao                                                    
				    
					If Aviso( "Atualizar Registros", "Deseja executar o processo de validação ?", { STR0018, STR0019 } , 3 ) == 1 			//Sim#Não												
						Processa( {|| TAFProc3( .F. ,500,"001") }, "Aguarde...", "Executando rotina." )												
						oBrowse:Refresh() 
					EndIf  
				EndIf
			Else
		 		If Aviso( STR0020, STR0047 , { STR0018, STR0019 } ) == 1 //"Registro Inválido"###"O registro com inconsistências foi excluído na origem, deseja realizar a exclusão desta inconsistência no Monitor ?"###"Sim"###"Não
					RecLock( "CU0", .F. )	
						CU0->( DbDelete() )
					CU0->( MsUnlock() )	  
					oBrowse:Refresh()	 		
		 		EndIf
			EndIf									    									
		Else
			Aviso( STR0026, STR0027, { STR0028 } , 3 ) //Erro no Processamento#Esta operação não pode ser realizada, erro de referência. #Retornar
		EndIf	
	Else
		Aviso( STR0029, STR0030, { STR0028 } , 3 ) //Registro não encontrado#A inconsistência selecionada se refere a um registro que não existe na base de dados.#Retornar
	EndIf
Else     	
	If CU0->( !Eof() )
		
		If nOpc == 2 //Botao Visualizar
			FWExecView( '' , 'TAFMONVIEW' , 1,, {|| .T. } )
		
		Else
			Aviso( STR0031, STR0032 , { STR0028 } , 3 ) //Registro Não Integrado#Foram encontrados erros na importação do arquivo XML referente a este registro, para mais informações visualize o XML em "Detalhes" do registro.#Retornar
		EndIf
	Else		
		Aviso( STR0033, STR0034, { STR0028 } , 3 ) //Sem Informações'#'Não existe informação para ser visualizada / corrigida.#Retornar
	EndIf	
EndIf

Return ( Nil )

//-------------------------------------------------------------------
/*/{Protheus.doc} FLegMon
Realiza a criacao da tela de exibicao das legendas do monitor de integracao
e validacao

@author Rodrigo Aguilar
@since 05/11/2013
@version 1.0

/*/
//-------------------------------------------------------------------  
Static Function FLegMon()

Local cTitulo := STR0001									//Monitor de Integração e Validação 	
Local cMensagem := STR0035									//Legendas

Local nX, nY := 0          									//Variavel de manipulacao dos lacos de repeticao

Local cRegInteg   := "" 				     		        //Registros Integrados
Local cRegIntcIn  := ""       								//Registros Integ. c/ Inconsistências
Local cRegTrans   := ""                   					//Registros Transmitidos
Local cRegTranIn  := ""      								//Registros Trans. c/ Inconsistências 
Local cRegAuto	  := ""                                     //Notas Fiscais Autorizadas    
Local cRegCanc	  := ""										//Notas Fiscais Canceladas"	
Local aCores	  := FCores(nServico)                                                                        					    
Local oPanel, oBold   := Nil        						
Local aBmp[Len(aCores)] 
Local aSays[Len(aCores)] 

Local nXSize := 14

Define MsDialog oPanel From 0,0 To ( Len( aCores ) * 20 ) +50, 320 Title cTitulo Of oMainWnd Pixel

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³No onclick do usuario a tela sera fechada³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oPanel:bLClicked:= {||oPanel:End()}
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Fonte especifico para a descricao das legendas³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Define Font oBold Name "Arial" Size 0, -13 Bold
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Desenho de fundo³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	@ 0, 0 BitMap RESNAME "PROJETOAP" Of oPanel Size 35,155 NOBORDER When .F. Pixel
	
	@ 11,35 To 013,400 LABEL '' Of oPanel Pixel
	@ 03,37 Say cMensagem Of oPanel Pixel Size 100,009 FONT oBold
	
	For nX := 1 to Len(aCores)
		@ 20+((nX-1)*10),43 BitMap aBmp[nX] RESNAME aCores[nX][1] Of oPanel Size 20,10 Pixel NOBORDER 
		@ 20+((nX-1)*10),(nXSize/2) + 46 Say If((nY+=1)==nY,aCores[nY][2]+If(nY==Len(aCores),If((nY:=0)==nY,"",""),""),"") Of oPanel Pixel
	Next nX
	
	nY := 0
	
Activate MsDialog oPanel Centered

Return( Nil )                   

//-------------------------------------------------------------------
/*/{Protheus.doc} FCrtFields
Criacao da estrutura dos campos de filtros

@Param
oStruFilt -> Objeto para criacao dos campos  
nTypeMV   -> Indica se esta na Estrutura 1 = Model, 2 = View

@Return
oStruFilt -> Objeto com os campos de filtros jah incluidos

@author Rodrigo Aguilar
@since 05/11/2013
@version 1.0

/*/
//-------------------------------------------------------------------   
Static Function FCrtFields( oStruFilt, nTypeMV )

Local aSM0 	:= FWLoadSM0()  

Local nlI := 1

aFiliais := { STR0003 } //Todas

For nlI := 1 To Len( aSM0 )
	Aadd( aFiliais, aSM0[ nlI, 2 ] ) 
Next

//Estrutura do Model
If nTypeMV == 1    
	oStruFilt := FWFormModelStruct():New()    
	oStruFilt:AddTable('FILTRO',,'Filtros')

	//Data De ?
	oStruFilt:AddField(	STR0036,; 	
						STR0036,;	
						'INT_DTOCOI',;										
						'D',;					
						8,;					
						0,;
						{|| .T. },;					
						Nil,;
						{},;
						Nil,;
						{|| '' },;
						Nil,;
						Nil,;
						.F. )		
	
	//Data Até ?
	oStruFilt:AddField(	STR0037,;  	
						STR0037,; 
						'INT_DTOCOF',;										
						'D',;					
						8,;					
						0,;
						{|| .T. },;					
						Nil,;
						{},;
						Nil,;
						{|| '' },;
						Nil,;
						Nil,;
						.F. )		

	//Filial ?
	oStruFilt:AddField(	STR0038,;
						STR0038,;	
						'INT_FILCOR',;										
						'C',;					
						Len( aFiliais[ 02 ] ) ,;					
						0,;
						{|| .T. },;					
						Nil,;
						aFiliais,;
						Nil,;
						{|| '' },;
						Nil,;
						Nil,;
						.F. )      
/*	If nServico == 3					
	    //Tipo de Movimento
		oStruFilt:AddField(	STR0056,;
							STR0056,;	
							'INT_TPMOV',;										
							'C',;					
							12 ,;					
							0,;
							{|| .T. },;					
							Nil,;
							{"","0" + STR0054,"1" + STR0055},;
							Nil,;
							{|| '' },;
							Nil,;
							Nil,;
							.F. )
	EndIf*/ //NFE 										
																	
//Estrutura do View						
Else  
	oStruFilt := FWFormViewStruct():New()

	//Data De ?
	oStruFilt:AddField( 'INT_DTOCOI',;
						'01',;
						STR0036,;	
						STR0036,;		
						{},;										
						'D',;					
						"@D",;					
						Nil,;
						'',;					
						.T.,;
						Nil,;
						Nil,;
						{},;
						Nil,;
						Nil,;
						.T.,;
						Nil )

	//Data Até ?
	oStruFilt:AddField( 'INT_DTOCOF',;
						'02',;
						STR0037,;	
						STR0037,;	
						{},;										
						'D',;					
						"@D",;					
						Nil,;
						'',;					
						.T.,;
						Nil,;
						Nil,;
						{},;
						Nil,;
						Nil,;
						.T.,;
						Nil )						

	//Filial ?			                
	oStruFilt:AddField( 'INT_FILCOR',;
						'03',;
						STR0038,;	
						STR0038,;	
						{},;										
						'C',;					
						"@!",;					
						Nil,;
						'',;					
						.T.,;
						Nil,;
						Nil,;
						aFiliais,;
						Nil,;
						Nil,;
						.T.,;
						Nil )   	  
						
/*	If nServico == 3					
	    //Tipo de Movimento		                
		oStruFilt:AddField( 'INT_TPMOV',;
							'04',;
							STR0056,;	
							STR0056,;	
							{},;										
							'C',;					
							"@!",;					
							Nil,;
							'',;					
							.T.,;
							Nil,;
							Nil,;
							{"","0" + STR0054,"1" + STR0055},;
							Nil,;
							Nil,;
							.T.,;
							Nil )   
	EndIf*/ //NFE
																										 						
EndIf	 

Return ( oStruFilt )       

//-------------------------------------------------------------------
/*/{Protheus.doc} FClearFil
Funcao que limpa os filtros definidos

@Param
lCheck01 - Variavel referente ao CheckBox 'Registros Integrados'
lCheck02 - Variavel referente ao CheckBox 'Registros Integ. c/ Inconsistencias'
lCheck03 - Variavel referente ao CheckBox 'Registros Trasmitidos'
lCheck04 - Variavel referente ao CheckBox 'Registros Trans. c/Inconsistencias'  
lCheck05 - Variavel referente ao CheckBox 'Nfe's Autorizadas'
lCheck06 - Variavel referente ao CheckBox 'Nfe's Canceladas'

@author Rodrigo Aguilar
@since 13/11/2013
@version 1.0

/*/
//-------------------------------------------------------------------                           
Static Function FClearFil( lCheck01, lCheck02, lCheck03, lCheck04, lCheck05, lCheck06 )

Local oModel :=	FWModelActive()										//Recuperando o model ativo da interface
Local oView :=	FWViewActive()										//Recuperando o View ativo da interface
Local oModelFil	:=	oModel:GetModel( 'MODEL_FIL' ) 					//Recuperando o Model do filtro do Monitor

//Setando os valores iniciais para as variaveis de filtro
oModelFil:LoadValue( "INT_FILCOR", STR0039 )  						//Todas
oModelFil:LoadValue( "INT_DTOCOF", cToD( '' ) )
oModelFil:LoadValue( "INT_DTOCOI", cToD( '' ) )    
/*If nServico == 3
	oModelFil:LoadValue( "INT_TPMOV" , "" )   
EndIf*/ //NFE 

lCheck01 := .F.
lCheck02 := .F.
lCheck03 := .F.
lCheck04 := .F.
lCheck05 := .F.
lCheck06 := .F.

//Atualizando a tela
oView:Refresh()

Return ( Nil )      

//-------------------------------------------------------------------
/*/{Protheus.doc} TMONPerg
Função de "Pergunta" para seleção do serviço a ser consultado.

@return lRet - Verifica se a função foi abortada ou executada. 

@author Evandro dos Santos Oliveira
@since 23/04/2014
@version 1.0
/*/
//-------------------------------------------------------------------    
Static Function TMONPerg()

	Local aPergs := {}
	Local aRet := {}
	Local lRet    
	
	//aAdd( aPergs ,{3,"Visualizar Inconsistências referentes a",1, {"Integração","Validação", "Nota Fiscal Eletrônica"}, 70,'.T.',.T.}) //
	aAdd( aPergs ,{3,"Visualizar Inconsistências referentes a",1, {"Integração","Validação"}, 70,'.T.',.T.})    
	
	If ParamBox(aPergs ,STR0046,@aRet)      
		nServico :=  mv_par01
		lRet 	 := .T.
	Else      
		lRet := .F.
	EndIf 

Return (lRet) 
           
//-------------------------------------------------------------------
/*/{Protheus.doc} xAltOrdArr
Altera a ordem do(s) campo(s) e reposiciona os demais. 

@Param aArrOri - Array que será aplicado o reposicionamento
@Param aArrAlt - Array com os campos e as novas ordens
		 		 aArrAlt[1] - Nome do campo (c)
		 		 aArrAlt[2] - Ordem(n)

@author Evandro dos Santos Oliveira
@since 24/05/2014
@version 1.0
/*/
//-------------------------------------------------------------------  
Static Function xAltOrdArr(aArrOri,aArrAlt)

	Local aArrOrd := Array(Len(aArrOri))
	Local nX 	  := 1 
	Local nY 	  := 1
	Local nPosOri := 0  
	
	
	/*+--------------------------------------------------------+
	  | Pego a posição do campo no array original e copio para |   
	  | um novo array utilizando o aCopy.                      |
	  +--------------------------------------------------------+*/  
	For nX := 1 To Len(aArrAlt)
		nPosOri := aScan(aArrOri,{|x|AllTrim(x[2]) == AllTrim(aArrAlt[nX][1])})  
		aCopy(aArrOri,aArrOrd,nPosOri,1,aArrAlt[nX][2])
		aDel (aArrOri,nPosOri)   
	Next nX 
	    
	/*+----------------------------------------------------------+
	  | Verifico as posições vazias no novo array e vou incluindo|   
	  | os Itens que não sofreram alteração.				     |
	  +----------------------------------------------------------+*/ 
	nX := 1
	aEval( aArrOrd,{|x|IIf(ValType(x) == "U",(aCopy(aArrOri,aArrOrd,nY,1,nX),nY++),),nX++} )
	
Return (aArrOrd)    

//-------------------------------------------------------------------
/*/{Protheus.doc} FCores
Cria Array com as cores para a Legenda

@Param nServico - Numero do Servico que está sendo executado
				  (1-e-Social,2-Nfe)
@Return aCores  - Array contendo as cores para a Legenda

@author Evandro dos Santos Oliveira
@since 24/05/2014
@version 1.0
/*/
//-------------------------------------------------------------------  
Static Function FCores(nServico) 

	Local aCores := {}
	
	aCores := {{"BR_AMARELO"	, STR0005},;  //Registros Integrados
				{"BR_VERMELHO"	, STR0006},;  //Registros Integ. c/ Inconsistências
				{ 	"BR_AZUL"		, STR0007},;  //Registros Transmitidos
				{ 	"BR_PRETO"		, STR0008}}   //Registros Trans. c/ Inconsistências
	
/*	If nServico == 1 
		 aCores   := {  { "BR_AMARELO"	, STR0005},;  //Registros Integrados
	                    { "BR_VERMELHO"	, STR0006},;  //Registros Integ. c/ Inconsistências
	                    { "BR_AZUL"		, STR0007},;  //Registros Transmitidos
	                    { "BR_PRETO"	, STR0008}}   //Registros Trans. c/ Inconsistências
			
	ElseIf nServico == 3 
		aCores   := {   { "BR_VERMELHO"	, STR0049},; //"Erro no Schema"
	                    { "BR_AZUL"		, STR0050},; //"Transmitido para o Sefaz"
	                    { "BR_PRETO"	, STR0051},; //"Rejeitado pelo Sefaz"   
	                    { "BR_VERDE"	, STR0052},; //"Documento Autorizado" 
	                    { "BR_MARROM"  	, STR0053}}  //"Documento Cancelado"	     
										 
	EndIf*/ //NFE

Return (aCores)

//-------------------------------------------------------------------
/*/{Protheus.doc} LoadField
Funcao criada para montar a estrutura da tabela de filtros,
foi necessaria apos a v12

@Param oFieldModel - Objeto ( Sem Funcao )
		nServico    - Tipo do monitor que sera aberto
				  
@Return aLoad  - Configuracoes para a abertura do motor

@author Rodrigo Aguilar
@since 17/11/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function LoadField( oFieldModel, nServico )
	
Local aLoad := {}

/*If nServico == 3   
   	aAdd(aLoad, {CTOD("  /  /    "),CTOD("  /  /    "), xfilial(), Space( 12 ) }) //NFE
Else
	aAdd(aLoad, {CTOD("  /  /    "),CTOD("  /  /    "), xfilial() }) 
EndIf*/

aAdd(aLoad, {CTOD("  /  /    "),CTOD("  /  /    "), xfilial() }) 
aAdd(aLoad, 1) //recno
      
Return aLoad