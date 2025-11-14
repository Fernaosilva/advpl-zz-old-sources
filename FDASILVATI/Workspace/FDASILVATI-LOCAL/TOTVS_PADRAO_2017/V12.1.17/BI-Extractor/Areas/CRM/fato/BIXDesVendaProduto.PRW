#INCLUDE "BIXDEFS.CH"   

#DEFINE OPENED	"|1|3|"   	
#DEFINE CLOSED	"|2|9|"        

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXDesVendaProduto
Função de acesso direto ao método de processamento do extrator.
	
@author  Valdiney V GOMES
@version P12 
@since   25/04/2014
/*/
//-------------------------------------------------------------------
Function BIXDesVendaProduto( aParam )
	BIXDesVendaProduto():BIXDesVendaProduto( aParam )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXDesVendaProduto
Representação do extrator.

@author  Valdiney V GOMES
@version P12 
@since   25/04/2014
/*/
//-------------------------------------------------------------------
Class BIXDesVendaProduto from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXDesVendaProduto() CONSTRUCTOR
	Method BIXAdvPL() 
	Method BIXNoSXTable()        
 	Method BIXNoSX()   
EndClass
         
//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Construtor padrão.  

@author  Valdiney V GOMES
@since   07/03/2014
/*/
//-------------------------------------------------------------------  
Method New() class BIXDesVendaProduto
Return Self   
 
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSX
Identifica se é utilizado dicionário de dados.  
           
@Return lNoSX	Identifica se a tabela é criada via código. 

@author  Valdiney V GOMES
@version P12 
@since   25/04/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXDesVendaProduto
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Define a estrutura da tabela destino.  
           
@Return aStruct	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   25/04/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXDesVendaProduto 
    Local aFields   := {}  
    Local aIndexes := {}  
	 
	aAdd( aFields, {"HST_EMPRES"   	, "C", 32, 0, UK} ) //Empresa
	aAdd( aFields, {"HST_ESTABL"   	, "C", 32, 0, UK} ) //Estabelecimento  
	aAdd( aFields, {"HST_STTPRO"   	, "C", 32, 0, UK} ) //Status da Proposta Comercial
	aAdd( aFields, {"HST_STTOPO"   	, "C", 32, 0, UK} ) //Status da Oportunidade
	aAdd( aFields, {"HST_PROBAB"   	, "C", 32, 0, UK} ) //Probabilidade de Sucesso   
	aAdd( aFields, {"HST_MOEDA"   	, "C", 32, 0, UK} ) //Moeda   
	aAdd( aFields, {"HST_AREA"   	, "C", 32, 0, FK, "SX5"} ) //Área	
	aAdd( aFields, {"HST_REGIAO"   	, "C", 32, 0, FK, "CC2"} ) //Regiao		
	aAdd( aFields, {"HST_ITEM"   	, "C", 32, 0, FK, "SB1"} ) //Item
	aAdd( aFields, {"HST_FAMCOM"   	, "C", 32, 0, FK, "ACU"} ) //Família Comercial
	aAdd( aFields, {"HST_GRPEST"   	, "C", 32, 0, FK, "SBM"} ) //Grupos de Estoque
	aAdd( aFields, {"HST_OPOVEN"   	, "C", 32, 0, FK, "AD1"} ) //Oportunidade de Venda	
	aAdd( aFields, {"HST_REPRES"   	, "C", 32, 0, FK, "SA3"} ) //Representante	
	aAdd( aFields, {"HST_PROVEN"   	, "C", 32, 0, FK, "AC2"} ) //Processo de Venda	
	aAdd( aFields, {"HST_UNICOM"   	, "C", 32, 0, FK, "ADK"} ) //Unidade Comercial	
	aAdd( aFields, {"HST_EQUVEN"   	, "C", 32, 0, FK, "ACA"} ) //Equipe de Venda		
	aAdd( aFields, {"HST_CLIENT"   	, "C", 32, 0, FK, "SA1"} ) //Cliente	
	aAdd( aFields, {"HST_PROSPE"   	, "C", 32, 0, FK, "SUS"} ) //Prospect			
	aAdd( aFields, {"HST_UNITEM"   	, "C", 32, 0, FK, "SAH"} ) //Unidade de Medida do Item 			
	aAdd( aFields, {"HST_PROCOM"   	, "C", 06, 0} ) 
	aAdd( aFields, {"HST_REVPRO"   	, "C", 02, 0} ) 

	aAdd( aFields, {"HST_QTITEM"   	, "N", 04, 0} ) 
	aAdd( aFields, {"HST_QTPROD"   	, "N", 10, 0} ) 
	aAdd( aFields, {"HST_VLVEND"   	, "N", 18, 4} ) 
	aAdd( aFields, {"HST_VLTABE"   	, "N", 18, 4} )   
	aAdd( aFields, {"HST_VLRTOT"   	, "N", 18, 4} )   
	aAdd( aFields, {"HST_VLPDES"   	, "N", 18, 4} ) 
	aAdd( aFields, {"HST_VLDESC"   	, "N", 18, 4} )    
	aAdd( aFields, {"HST_DTAINI"   	, "D", 08, 0} ) 
	aAdd( aFields, {"HST_DTAFIM"   	, "D", 08, 0} ) 
	
	aAdd( aIndexes, {"HST_ISTCIA", "HST_LINPRO", "HST_FILIAL"} )  	
Return { aFields, aIndexes }
   
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXDesVendaProduto
Apresenta informações de propostas comerciais vinculadas a oportunidade 
de vendas como quantidades e valores, segregados por produtos.

@param aParam	Parâmetros para execução do extrator, onde: 
				aParam[1] -> Empresa
				aParam[2] -> Filial
				aParam[3] -> Período Inicial
				aParam[4] -> Período Final 
				
@author  Valdiney V GOMES
@version P12 
@since   25/04/2014  
/*/
//-------------------------------------------------------------------
Method BIXDesVendaProduto(aParam) class BIXDesVendaProduto
	Self:BIXProcess( aParam, Nil, "HST" )
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela extração dos dados. 

@param cAlias	 Alias temporário. 
@param cDataDe	 Data inicial de extração. 
@param cDataAte	 Data final de extração. 
@param aStruct	 Estrutura da tabela origem.    

@author  Valdiney V GOMES
@version P12 
@since   25/04/2014  
/*/
//-------------------------------------------------------------------
Method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXDesVendaProduto    
    Local aAlias			:= {} 
    Local aDinamicAlias 	:= {}   
    Local aRegion			:= {} 
    Local aMoeda       		:= BIXGetMxF( ::cTabStage )  
    Local cArea				:= ""  
    Local cMoeda			:= "" 
    Local nMoeda			:= 1  
    Local dDate				:= Nil 
    Local dLastExtraction	:= BIXPerFinal( "HST" ) 
    	 
   	Private cTemp 	:= GetNextAlias()

	//-------------------------------------------------------------------
	// Cria a área de trabalho temporária. 
	//------------------------------------------------------------------- 	  	  	 
	BIXMainFlow( cTemp, cDataDe, cDataAte )

	//-------------------------------------------------------------------
	// Define a regra de validação de integridade referencial. 
	//-------------------------------------------------------------------    
	aAdd( aAlias, { "SB1" , 1 , {"(cTemp)->ADZ_PRODUT" }    , "HJ8", 	{"B1_COD"}	, .T. } ) //Item
	aAdd( aAlias, { "ACU" , 1 , {"(cTemp)->ACV_CATEGO" }    , "HG1", 	{"ACU_COD"}	, .T. } ) //Família Comercial
	aAdd( aAlias, { "SBM" , 1 , {"(cTemp)->B1_GRUPO" }    	, "HG3", 	{"BM_GRUPO"}, .T. } ) //Grupos de Estoque	
	aAdd( aAlias, { "AD1" , 1 , {"(cTemp)->AD1_NROPOR", "(cTemp)->AD1_REVISA"}, "HSM", {"AD1_NROPOR", "AD1_REVISA"}	, .T. } ) //Oportunidade de Venda	
	aAdd( aAlias, { "SA3" , 1 , {"(cTemp)->AO3_VEND" }    	, "HJC", {"A3_COD"}	, .T. } ) //Representante	
	aAdd( aAlias, { "AC2" , 1 , {"(cTemp)->AD1_PROVEN", "(cTemp)->AD1_STAGE" }, "HSN", {"AC2_PROVEN", "AC2_STAGE"}	, .T. } ) //Processo de Venda	
	aAdd( aAlias, { "ADK" , 1 , {"(cTemp)->AO3_CODUND" }    , "HSP", {"ADK_COD"}	, .T. } ) //Unidade Comercial	
	aAdd( aAlias, { "ACA" , 1 , {"(cTemp)->AO3_CODEQP" }    , "HSO", {"ACA_GRPREP"}	, .T. } ) //Equipe de Venda				
	aAdd( aAlias, { "SAH" , 1 , {"(cTemp)->B1_UM" }    		, "HHW", {"AH_UNIMED"}	, .T. } ) //Unidade de Medida do Item 
		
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
		
				//-------------------------------------------------------------------
				// Para o preenchimento do campo Cliente deve-se verificar se a entidade 
				// da proposta comercial é o cliente (ADY_ENTIDA = 1, a partir de ADZ_PROPOS 
				// utilizando índice 1). Caso a entidade seja o cliente utiliza-se os campos 
				// ADY_CODIGO + ADY_LOJA, caso contrário, o campo de cliente será preenchido 
				// com INDEFINIDO e o campo de Prospect terá seu valor preenchido.
				//------------------------------------------------------------------- 
		 		If ( ADY_ENTIDA == "1" ) 
		 			If ( SA1->( DBSeek( xFilial("SA1") + (cTemp)->ADY_CODIGO + (cTemp)->ADY_LOJA ) ) )
		 				aDinamicAlias 	:= { { "SA1" , 1 , {"(cTemp)->ADY_CODIGO", "(cTemp)->ADY_LOJA" }  , "HJ7", {"A1_COD", "A1_LOJA"}, .T. } }  
		 			  	aRegion 		:= BIXVldRegGeo( "SA1", "HST", SA1->A1_EST, SA1->A1_COD_MUN, SA1->A1_PAIS ) 
		 				cArea			:= SA1->A1_REGIAO 
		 			EndIf   			
		 		Else 
		 			If ( SUS->( DBSeek( xFilial("SUS") + (cTemp)->ADY_CODIGO + (cTemp)->ADY_LOJA ) ) )
		 				aDinamicAlias 	:= { { "SUS" , 1 , {"(cTemp)->ADY_CODIGO", "(cTemp)->ADY_LOJA" }  , "HSR", {"US_COD", "US_LOJA"}, .T. } }
		 				aRegion 		:= BIXVldRegGeo( "SUS", "HST", SUS->US_EST, SUS->US_MUN, SUS->US_PAIS ) 
		 				cArea			:= SUS->US_REGIAO   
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
				(cAlias)->HST_STTPRO  	:= (cTemp)->ADY_STATUS  
				(cAlias)->HST_STTOPO  	:= (cTemp)->AD1_STATUS  
				(cAlias)->HST_PROBAB  	:= (cTemp)->AD1_FEELIN  
				(cAlias)->HST_MOEDA  	:= aMoeda[nMoeda][2]
				(cAlias)->HST_AREA  	:= cArea	
				(cAlias)->HST_PROCOM	:= (cTemp)->ADZ_PROPOS 
				(cAlias)->HST_REVPRO	:= (cTemp)->ADZ_REVISA

		   		//-------------------------------------------------------------------
				// Grava a Quantidade de Itens. 
				//-------------------------------------------------------------------   			
		 		(cAlias)->HST_QTITEM  	:= 1  
		 		
		   		//-------------------------------------------------------------------
				// Grava a Quantidade de Produto. 
				//-------------------------------------------------------------------   			
		 		(cAlias)->HST_QTPROD  	:= (cTemp)->ADZ_QTDVEN
		 
		  		//-------------------------------------------------------------------
				// Grava o Preço de Venda. 
				//-------------------------------------------------------------------   			
		 		(cAlias)->HST_VLVEND  	:= BIXConvValor( (cTemp)->ADZ_PRCVEN, 1, cMoeda, dDate)  
		 		
		   		//-------------------------------------------------------------------
				// Grava o Preço de Tabela. 
				//-------------------------------------------------------------------   			
		 		(cAlias)->HST_VLTABE  	:= BIXConvValor( (cTemp)->ADZ_PRCTAB, 1, cMoeda, dDate)   
		 	
		   		//-------------------------------------------------------------------
				// Grava o Valor Total. 
				//-------------------------------------------------------------------   			
		 		(cAlias)->HST_VLRTOT  	:= BIXConvValor( (cTemp)->ADZ_TOTAL, 1, cMoeda, dDate)     
		 	
		   		//-------------------------------------------------------------------
				// Grava o Desconto em %. 
				//-------------------------------------------------------------------   			
		 		(cAlias)->HST_VLPDES  	:= (cTemp)->ADZ_DESCON
		 
		   		//-------------------------------------------------------------------
				// Grava o Valor de Desconto. 
				//-------------------------------------------------------------------   			
		 		(cAlias)->HST_VLDESC  	:= BIXConvValor( (cTemp)->ADZ_VALDES, 1, cMoeda, dDate)    
		   
		   		//-------------------------------------------------------------------
				// Grava os campos de data. 
				//-------------------------------------------------------------------   			
		 		(cAlias)->HST_DTAINI  	:= (cTemp)->AD1_DTINI   
		  		(cAlias)->HST_DTAFIM  	:= If ( (cTemp)->AD1_STATUS $ OPENED, (cTemp)->AD1_DTPENC, (cTemp)->AD1_DTFIM )	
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

@author  Valdiney V GOMES
@version P12 
@since   10/03/2014  
/*/
//-------------------------------------------------------------------
Static Function BIXMainFlow( cTemp, cDataDe, cDataAte )
	Local nInterval		:= BIXParInfo( "BIX_DIASPR", "N", 0 ) 
	Local cInterval		:= DToS( SToD( cDataAte ) - ( nBIVal( nInterval ) * ( 30 ) ) )    
	Local cFlow    		:= ""  
	
	//-------------------------------------------------------------------
	// Define a data inicial da extração de acordo com o BIXINTREC. 
	//-------------------------------------------------------------------                    
	cDataDe := If ( cDataDe > cInterval, cInterval, cDataDe )	
      
	cFlow += " SELECT"
	cFlow += " 		ADZ.ADZ_PRODUT," 
	cFlow += " 		ADZ.ADZ_PROPOS," 
	cFlow += " 		ADZ.ADZ_REVISA,"
	cFlow += " 		ADZ.ADZ_QTDVEN,"
	cFlow += " 		ADZ.ADZ_PRCVEN,"
	cFlow += " 		ADZ.ADZ_PRCTAB,"
	cFlow += " 		ADZ.ADZ_TOTAL,"
	cFlow += " 		ADZ.ADZ_DESCON,"
	cFlow += " 		ADZ.ADZ_VALDES,"
	cFlow += " 		ADY.ADY_STATUS,"
	cFlow += " 		ADY.ADY_OPORTU," 
	cFlow += " 		ADY.ADY_REVISA," 
	cFlow += " 		ADY.ADY_VEND,"
	cFlow += " 		ADY.ADY_ENTIDA,"
	cFlow += " 		ADY.ADY_CODIGO,"
	cFlow += " 		ADY.ADY_LOJA,"
	cFlow += " 		AD1.AD1_STATUS,"
	cFlow += " 		AD1.AD1_FEELIN,"
	cFlow += " 		AD1.AD1_NROPOR,"  
	cFlow += " 		AD1.AD1_REVISA,"
	cFlow += " 		AD1.AD1_PROVEN,"
	cFlow += " 		AD1.AD1_DTINI," 
	cFlow += " 		AD1.AD1_DTFIM,"
	cFlow += " 		AD1.AD1_DTPENC,"	 
	cFlow += " 		AD1.AD1_STAGE,"	
	cFlow += " 		AO3.AO3_CODUND,"
	cFlow += " 		AO3.AO3_CODEQP,"
	cFlow += " 		AO3.AO3_VEND," 
	cFlow += " 		SB1.B1_GRUPO,"
	cFlow += " 		SB1.B1_UM,"
	cFlow += " 		ACV.ACV_CATEGO" 
	cFlow += " FROM " + RetSQLName("ADZ") + " ADZ " 
	cFlow += " INNER JOIN " + RetSQLName("ADY") + " ADY "
	cFlow += " ON" 
	cFlow += " 		ADY.ADY_PROPOS = ADZ.ADZ_PROPOS"	
	cFlow += "	   	AND"   
	cFlow += "		ADY.ADY_FILIAL = '" + xFilial("ADY") + "'" 
	cFlow += " 		AND"
	cFlow += " 		ADY.D_E_L_E_T_ = ''"
	cFlow += " INNER JOIN  " + RetSQLName("AD1") + " AD1 "
	cFlow += " ON"
	cFlow += " 		AD1.AD1_NROPOR = ADY.ADY_OPORTU" 
	cFlow += " 		AND"
	cFlow += " 		AD1.AD1_REVISA = ADY.ADY_REVISA" 
	cFlow += " 		AND"
	cFlow += " 		AD1.AD1_DTINI BETWEEN '" + cDataDe + "' AND '" + cDataAte + "'" 
	cFlow += "	   	AND"   
	cFlow += "		AD1.AD1_FILIAL = '" + xFilial("AD1") + "'" 	
	cFlow += " 		AND"
	cFlow += " 		AD1.D_E_L_E_T_ = ''"
	cFlow += " LEFT JOIN  " + RetSQLName("AO3") + " AO3 "
	cFlow += " ON"
	cFlow += " 		AO3.AO3_VEND = ADY.ADY_VEND" 
	cFlow += "	   	AND"   
	cFlow += "		AO3.AO3_FILIAL = '" + xFilial("AO3") + "'" 	
	cFlow += " 		AND"
	cFlow += " 		AO3.D_E_L_E_T_ = ''"
	cFlow += " LEFT JOIN " + RetSQLName("SB1") + " SB1 "
	cFlow += " ON" 
	cFlow += " 		SB1.B1_COD = ADZ.ADZ_PRODUT" 
	cFlow += "	   	AND"   
	cFlow += "		SB1.B1_FILIAL = '" + xFilial("SB1") + "'"    
	cFlow += " 		AND"
	cFlow += " 		SB1.D_E_L_E_T_ = ''"
	cFlow += " LEFT JOIN " + RetSQLName("ACV") + " ACV "
	cFlow += " ON"	
	cFlow += " 		ACV.ACV_CODPRO = ADZ.ADZ_PRODUT"
	cFlow += "	   	AND"   
	cFlow += "		ACV.ACV_FILIAL = '" + xFilial("ACV") + "'"    
	cFlow += " 		AND"
	cFlow += " 		ACV.D_E_L_E_T_ = ''"		
	cFlow += " WHERE" 
	cFlow += " 		ADZ.D_E_L_E_T_ = ''" 
	cFlow += "	   	AND"   
	cFlow += "		ADZ.ADZ_FILIAL = '" + xFilial("ADZ") + "'"       
      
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