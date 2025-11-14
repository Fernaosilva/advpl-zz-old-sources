#INCLUDE "BIXDEFS.CH"   

#DEFINE OPENED	"|1|3|"   	
#DEFINE CLOSED	"|2|9|"        

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXDesTimeVendas
Função de acesso direto ao método de processamento do extrator.
	
@author  Marcia Junko
@version P12 
@since   12/05/2014
/*/
//-------------------------------------------------------------------
Function BIXDesTimeVendas( aParam )
	BIXDesTimeVendas():BIXDesTimeVendas( aParam )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXDesTimeVendas
Representação do extrator.

@author  Marcia Junko
@version P12 
@since   12/05/2014
/*/
//-------------------------------------------------------------------
Class BIXDesTimeVendas from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXDesTimeVendas() CONSTRUCTOR
	Method BIXAdvPL() 
	Method BIXNoSXTable()        
 	Method BIXNoSX()   
EndClass
         
//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Construtor padrão.  

@author  Marcia Junko
@since   12/05/2014
/*/
//-------------------------------------------------------------------  
Method New() class BIXDesTimeVendas
Return Self   
 
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSX
Identifica se é utilizado dicionário de dados.  
           
@Return lNoSX	Identifica se a tabela é criada via código. 

@author  Marcia Junko
@version P12 
@since   12/05/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXDesTimeVendas
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Define a estrutura da tabela destino.  
           
@Return aStruct	Estrutura de campos e índices da tabela. 

@author  Marcia Junko
@version P12 
@since   12/05/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXDesTimeVendas 
    Local aFields   := {}  
    Local aIndexes := {}  
	 
	aAdd( aFields, {"HSE_EMPRES"   	, "C", 32, 0, UK} ) //Empresa
	aAdd( aFields, {"HSE_ESTABL"   	, "C", 32, 0, UK} ) //Estabelecimento  
	aAdd( aFields, {"HSE_STTOPO"   	, "C", 32, 0, UK} ) //Status da Oportunidade
	aAdd( aFields, {"HSE_PROBAB"   	, "C", 32, 0, UK} ) //Probabilidade de Sucesso   		
	aAdd( aFields, {"HSE_OPOVEN"   	, "C", 32, 0, FK, "AD1"} ) //Oportunidade de Venda
	aAdd( aFields, {"HSE_PROVEN"   	, "C", 32, 0, FK, "AC2"} ) //Processo de Venda	
	aAdd( aFields, {"HSE_REPRES"   	, "C", 32, 0, FK, "SA3"} ) //Representante	
	aAdd( aFields, {"HSE_UNICOM"   	, "C", 32, 0, FK, "ADK"} ) //Unidade Comercial	
	aAdd( aFields, {"HSE_EQUVEN"   	, "C", 32, 0, FK, "ACA"} ) //Equipe de Venda		
	aAdd( aFields, {"HSE_CLIENT"   	, "C", 32, 0, FK, "SA1"} ) //Cliente	
	aAdd( aFields, {"HSE_PROSPE"   	, "C", 32, 0, FK, "SUS"} ) //Prospect			
	
	If AliasInDic("CC2")
		aAdd( aFields, {"HSE_REGIAO"   	, "C", 32, 0, FK, "CC2"} ) //Regiao
	Else
		aAdd( aFields, {"HSE_REGIAO"   	, "C", 32, 0, UK} ) //Regiao
	EndIf			
	aAdd( aFields, {"HSE_MOEDA"   	, "C", 32, 0, UK} ) //Moeda   
	aAdd( aFields, {"HSE_AREA"   	, "C", 32, 0, FK, "SX5"} ) //Área	
	
	aAdd( aFields, {"HSE_QTDADE"   	, "N", 04, 0} ) 
	aAdd( aFields, {"HSE_VRECEI"   	, "N", 18, 4} ) 
	aAdd( aFields, {"HSE_PARTIC"   	, "N", 18, 4} )   
	aAdd( aFields, {"HSE_SUCESS"   	, "N", 18, 4} )   
	aAdd( aFields, {"HSE_PROCES"   	, "N", 18, 4} ) 
	aAdd( aFields, {"HSE_DTAINI"   	, "D", 08, 0} ) 
	aAdd( aFields, {"HSE_DTAFEC"   	, "D", 08, 0} ) 

	aAdd( aIndexes, {"HSE_ISTCIA", "HSE_LINPRO", "HSE_FILIAL"} )  	
Return { aFields, aIndexes }
   
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXDesTimeVendas
Apresenta informações de propostas comerciais vinculadas a oportunidade 
de vendas como quantidades e valores, segregados por produtos.

@param aParam	Parâmetros para execução do extrator, onde: 
				aParam[1] -> Empresa
				aParam[2] -> Filial
				aParam[3] -> Período Inicial
				aParam[4] -> Período Final 
				
@author  Marcia Junko
@version P12 
@since   12/05/2014
/*/
//-------------------------------------------------------------------
Method BIXDesTimeVendas(aParam) class BIXDesTimeVendas
	Self:BIXProcess( aParam, Nil, "HSE" )
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela extração dos dados. 

@param cAlias	 Alias temporário. 
@param cDataDe	 Data inicial de extração. 
@param cDataAte	 Data final de extração. 
@param aStruct	 Estrutura da tabela origem.    

@author  Marcia Junko
@version P12 
@since   12/05/2014
/*/
//-------------------------------------------------------------------
Method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXDesTimeVendas    
    Local aAlias			:= {} 
    Local aDinamicAlias 	:= {}   
    Local aRegion			:= {} 
    Local aMoeda       		:= BIXGetMxF( ::cTabStage )  
    Local cArea				:= ""  
    Local cMoeda			:= "" 
    Local nMoeda			:= 1  
    Local dDate				:= Nil 
    Local dLastExtraction	:= BIXPerFinal( "HSE" )
    Local nVlReceita		:= 0
    Local nPercVend			:= 0
    	 
   	Private cTemp 	:= GetNextAlias()

	//-------------------------------------------------------------------
	// Cria a área de trabalho temporária. 
	//------------------------------------------------------------------- 	  	  	 
	BIXMainFlow( cTemp, cDataDe, cDataAte )

	//-------------------------------------------------------------------
	// Define a regra de validação de integridade referencial. 
	//------------------------------------------------------------------- 
	aAdd( aAlias, { "AD1" , 1 , {"(cTemp)->AD1_NROPOR", "(cTemp)->AD1_REVISA"}, "HSM", {"AD1_NROPOR", "AD1_REVISA"}	, .T. } ) //Oportunidade de Venda
	aAdd( aAlias, { "AC2" , 1 , {"(cTemp)->AD1_PROVEN", "(cTemp)->AD1_STAGE" }, "HSN", {"AC2_PROVEN", "AC2_STAGE"}	, .T. } ) //Processo de Venda	
	
	//-------------------------------------------------------------------
	// Itera por todos os registros do fluxo principal. 
	//-------------------------------------------------------------------  
 	While ! (cTemp)->( Eof() ) 
 		//-------------------------------------------------------------------
		// Define a data para conversão de moeda. 
		//-------------------------------------------------------------------   
 		dDate	:= If ( (cTemp)->AD1_STATUS $ OPENED, Date(), (cTemp)->AD1_DTFIM ) 
 			 		
 		For nMoeda := 1 To Len( aMoeda ) 
  			cMoeda 			:= aMoeda[nMoeda][1]    
	 		aDinamicAlias	:= {}   
	 		aRegion       	:= {}  
	 		cArea			:= ""
			nVlReceita		:= 0
    		nPercVend		:= 0
    		
	 		//-------------------------------------------------------------------
			// No fluxo principal de dados são consideradas as informações de cada 
			// item das propostas comerciais com data de início entre o período 
			// indicado para extração. Além destes itens da proposta comercial, 
			// também são considerados todos os itens de oportunidades de vendas 
			// Abertas ou Suspensas (com valor 1 ou 3) ou que foram Ganha ou Perdidas 
			// (com valor 2 ou 9) após a data da última extração executada. 
			//-------------------------------------------------------------------  
	 		If ( ( (cTemp)->AD1_DTINI >= SToD( cDataDe ) .And. (cTemp)->AD1_DTFIM <= SToD( cDataAte ) ) .Or. (cTemp)->AD1_STATUS $ OPENED .Or.;
	 		   ( (cTemp)->AD1_STATUS $ CLOSED .And. (cTemp)->AD1_DTFIM >= dLastExtraction ) )
	 		   
		 		(cAlias)->( dbAppend() )
		
				//------------------------------------------------------------------------------
				// Caso a entidade seja o cliente utiliza-se os campos ADY_CODIGO + ADY_LOJA,  
				// caso contrário, o campo de cliente será preenchido com INDEFINIDO e o campo 
				// de Prospect terá seu valor preenchido.
				//------------------------------------------------------------------------------
		 		If ( !Empty( (cTemp)->AD1_CODCLI ) ) 
		 			If ( SA1->( DBSeek( xFilial("SA1") + (cTemp)->AD1_CODCLI + (cTemp)->AD1_LOJCLI ) ) )
		 				aDinamicAlias 	:= { { "SA1" , 1 , {"(cTemp)->AD1_CODCLI", "(cTemp)->AD1_LOJCLI" }  , "HJ7", {"A1_COD", "A1_LOJA"}, .T. } }  
		 			  	aRegion 		:= BIXVldRegGeo( "SA1", "HSE", SA1->A1_EST, SA1->A1_COD_MUN, SA1->A1_PAIS ) 

		 				aAdd( aDinamicAlias, { "SX5" , 1 , {"'A2'", "SA1->A1_REGIAO" }, "HOK", {"HSE_AREA"}	, .T. } ) //Área
		 			EndIf   			
		 		Else 
		 			If ( SUS->( DBSeek( xFilial("SUS") + (cTemp)->AD1_PROSPE + (cTemp)->AD1_LOJPRO ) ) )
		 				aDinamicAlias 	:= { { "SUS" , 1 , {"(cTemp)->AD1_PROSPE", "(cTemp)->AD1_LOJPRO" }  , "HSR", {"US_COD", "US_LOJA"}, .T. } }
		 				aRegion 		:= BIXVldRegGeo( "SUS", "HSE", SUS->US_EST, SUS->US_MUN, SUS->US_PAIS ) 
		 				aAdd( aDinamicAlias, { "SX5" , 1 , {"'A2'", "SUS->US_REGIAO"  }, "HOK", {"HSE_AREA"}	, .T. } ) //Área
		 			EndIf 
		 		EndIf   	

				//------------------------------------------------------------------------------
				// Caso haja time de venda para a oportunidade de venda, o representante   
				// deverá ser preenchido com o campo AD2_VEND, caso contrário, o campo de 
				// representante será preenchido com AD1_VEND.
				//------------------------------------------------------------------------------
		 		If ( !Empty( (cTemp)->AD2_VEND ) ) 
		 			If ( SA3->( DBSeek( xFilial("SA3") + (cTemp)->AD2_VEND  ) ) )
						aAdd( aDinamicAlias, { "SA3" , 1 , {"(cTemp)->AD2_VEND" }, "HJC", {"A3_COD"}	, .T. } ) //Representante
						aAdd( aDinamicAlias, { "ADK" , 1 , {"(cTemp)->AD2_VEND" }, "HSP", {"ADK_COD"}	, .T. } ) //Unidade Comercial	
						aAdd( aDinamicAlias, { "ACA" , 1 , {"(cTemp)->AD2_VEND" }, "HSO", {"ACA_GRPREP"}	, .T. } ) //Equipe de Venda				
		 			EndIf   			
		 		Else 
		 			If ( SA3->( DBSeek( xFilial("SA3") + (cTemp)->AD1_VEND ) ) )
						aAdd( aDinamicAlias, { "SA3" , 1 , {"(cTemp)->AD1_VEND" }, "HJC", {"A3_COD"}	, .T. } ) //Representante
						aAdd( aDinamicAlias, { "ADK" , 1 , {"(cTemp)->AD1_VEND" }, "HSP", {"ADK_COD"}	, .T. } ) //Unidade Comercial	
						aAdd( aDinamicAlias, { "ACA" , 1 , {"(cTemp)->AD1_VEND" }, "HSO", {"ACA_GRPREP"}	, .T. } ) //Equipe de Venda				
		 			EndIf 
		 		EndIf   		
		 		
				//-------------------------------------------------------------------
				// Valida integridade dos lookups... 
				//------------------------------------------------------------------- 
		 		BIXVldIntegridade( cAlias, @aAlias )
		 		BIXVldIntegridade( cAlias, @aDinamicAlias ) 
		 		BIXVldIntegridade( cAlias, @aRegion ) 
		
		 		//-------------------------------------------------------------------
				// Grava os lookups validados... 
				//------------------------------------------------------------------- 
		 		BIXGravaLookUp( cAlias, aAlias )  
		 		BIXGravaLookUp( cAlias, aDinamicAlias ) 	
		 	 	BIXGravaLookUp( cAlias, aRegion ) 
		
		  		//-------------------------------------------------------------------
				// ...e os lookups sem validação. 
				//-------------------------------------------------------------------  
				(cAlias)->HSE_STTOPO  	:= (cTemp)->AD1_STATUS  
				(cAlias)->HSE_PROBAB  	:= (cTemp)->AD1_FEELIN  
				(cAlias)->HSE_MOEDA  	:= aMoeda[nMoeda][2]

		   		//-------------------------------------------------------------------
				// Grava a Quantidade. 
				//-------------------------------------------------------------------   			
		 		(cAlias)->HSE_QTDADE  	:= 1  
		 		
		   		//-------------------------------------------------------------------
				// Grava a Receita. 
				//-------------------------------------------------------------------   			
				nVlReceita		:= If ( (cTemp)->AD1_STATUS $ OPENED, (cTemp)->AD1_VERBA, (cTemp)->AD1_RCREAL )
	    		nPercVend		:= If ( (cTemp)->AD2_PERC > 0 , (cTemp)->AD2_PERC, 100 )
		 		(cAlias)->HSE_VRECEI  	:= BIXConvValor( nVlReceita * (nPercVend / 100 ), 1, cMoeda, dDate)
		 
		  		//-------------------------------------------------------------------
				// Grava o Percentual de Participação. 
				//-------------------------------------------------------------------   			
		 		(cAlias)->HSE_PARTIC  	:= nPercVend  
		 		
		   		//-------------------------------------------------------------------
				// Grava o Percentual de Sucesso. 
				//-------------------------------------------------------------------
				If (cTemp)->AD1_FEELIN == '1'
					(cAlias)->HSE_SUCESS  	:= 30  
				ElseIf (cTemp)->AD1_FEELIN == '2'
					(cAlias)->HSE_SUCESS  	:= 60   
				ElseIf (cTemp)->AD1_FEELIN == '3'
					(cAlias)->HSE_SUCESS  	:= 90   
				EndIf
						 	
		   		//-------------------------------------------------------------------
				// Grava o Percentual do Processo de Venda. 
				//-------------------------------------------------------------------   			
		 		(cAlias)->HSE_PROCES  	:= (cTemp)->AC2_RELEVA     

		   		//-------------------------------------------------------------------
				// Grava os campos de data. 
				//-------------------------------------------------------------------   			
		 		(cAlias)->HSE_DTAINI  	:= (cTemp)->AD1_DTINI   
		  		(cAlias)->HSE_DTAFEC  	:= If ( (cTemp)->AD1_STATUS $ OPENED, (cTemp)->AD1_DTPENC, (cTemp)->AD1_DTFIM )	
		  	EndIf 
	 	Next nMoeda  
	 	
	 	(cTemp)->( DBSkip() ) 
 	EndDo 
 		  
  	//-------------------------------------------------------------------
	// Fecha a área de trabalho temporária. 
	//-------------------------------------------------------------------  		  
 	If ! ( Select( cTemp ) == 0 )
 		( cTemp )->( DBCloseArea() ) 
 	EndIf 				
return   
 
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMainFlow
No fluxo principal serão considerados todos os registros da tabela DTC 
(Doc. Cliente para Transporte) da filial corrente.

@param cDataDe	 Data inicial de extração. 
@param cDataAte	 Data final de extração. 

@author  Marcia Junko
@version P12 
@since   12/05/2014
/*/
//-------------------------------------------------------------------
Static Function BIXMainFlow( cTemp, cDataDe, cDataAte )
	Local nInterval		:= BIXParInfo( "BIX_DIASTM", "N", 0 )
	Local cInterval		:= DToS( SToD( cDataAte ) - ( nBIVal( nInterval ) * ( 30 ) ) )    
	Local cFlow    		:= ""  
	
	//-------------------------------------------------------------------
	// Define a data inicial da extração de acordo com o BIXINTREC. 
	//-------------------------------------------------------------------                    
	cDataDe := If ( cDataDe > cInterval, cInterval, cDataDe )
	
	cFlow := "SELECT AD1_STATUS, AD1_FEELIN, AD1_NROPOR, AD1_REVISA, AD1_PROVEN, AD1_STAGE, " + ;
		"AD1_CODCLI, AD1_LOJCLI, AD1_PROSPE, AD1_LOJPRO, AD1_VERBA, AD1_RCREAL, " + ;
		"AD1_DTINI, AD1_DTPENC, AD1_DTFIM, AD1_VEND, AD2_VEND, AD2_PERC, AC2_RELEVA " + ;
		"FROM " + RetSQLName("AD1") + " AD1 " + ;
		"LEFT JOIN " + RetSQLName("AD2") + " AD2 " + ;
		"ON AD2_NROPOR = AD1_NROPOR " + ;
			"AND AD2_REVISA = AD1_REVISA " + ;
			"AND AD2_FILIAL = '" + xFilial("AD2") + "' " + ;
			"AND AD2.D_E_L_E_T_= ' ' " + ;
		"INNER JOIN " + RetSQLName("AC2") + " AC2 " + ;
		"ON AC2_PROVEN = AD1_PROVEN " + ;
			"AND AC2_STAGE = AD1_STAGE " + ;
			"AND AC2_FILIAL = '" + xFilial("AC2") + "' " + ;
			"AND AC2.D_E_L_E_T_ = ' ' " + ;
		"WHERE AD1_DTINI BETWEEN '" + cDataDe + "' AND '" + cDataAte + "' " + ;
			"AND AD1_FILIAL = '" + xFilial("AD1") + "' " + ;
			"AND AD1.D_E_L_E_T_ = ' '" 	

	//-------------------------------------------------------------------
	// Transforma a query em ANSI. 
	//-------------------------------------------------------------------  	
	cFlow := ChangeQuery( cFlow )  

	//-------------------------------------------------------------------
	// Abre a área de trabalho temporária. 
	//-------------------------------------------------------------------  	
	DBUseArea( .T., "TOPCONN", TCGenQry( ,,cFlow ), cTemp, .T., .F. )

	//-------------------------------------------------------------------
	// Converte os campos do tipo data. 
	//-------------------------------------------------------------------  	
	TcSetField( cTemp, "AD1_DTINI"	, "D", 8, 0 )   
	TcSetField( cTemp, "AD1_DTFIM"	, "D", 8, 0 )   
	TcSetField( cTemp, "AD1_DTPENC", "D", 8, 0 )
Return Nil