#INCLUDE "BIXDEFS.CH"   
#INCLUDE "BIXEVOLUCAO.CH"

#DEFINE CLOSED	"|1|2|"        

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXEvolucao
Função de acesso direto ao método de processamento do extrator.
	
@author  Marcia Junko
@version P12 
@since   12/05/2014
/*/
//-------------------------------------------------------------------
Function BIXEvolucao( aParam )
	BIXEvolucao():BIXEvolucao( aParam )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXEvolucao
Representação do extrator.

@author  Marcia Junko
@version P12 
@since   12/05/2014
/*/
//-------------------------------------------------------------------
Class BIXEvolucao from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXEvolucao() CONSTRUCTOR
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
Method New() class BIXEvolucao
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
Method BIXNoSX() class BIXEvolucao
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
Method BIXNoSXTable() class BIXEvolucao 
    Local aFields   := {}  
    Local aIndexes := {}  
	 
	aAdd( aFields, {"HSS_EMPRES"   	, "C", 32, 0, UK} ) //Empresa
	aAdd( aFields, {"HSS_ESTABL"   	, "C", 32, 0, UK} ) //Estabelecimento  
	aAdd( aFields, {"HSS_STTOPO"   	, "C", 32, 0, UK} ) //Status da Oportunidade
	aAdd( aFields, {"HSS_STTEST"   	, "C", 32, 0, UK} ) //Status do Estágio
	aAdd( aFields, {"HSS_OPOVEN"   	, "C", 32, 0, FK, "AD1"} ) //Oportunidade de Venda
	aAdd( aFields, {"HSS_PROVEN"   	, "C", 32, 0, FK, "AC2"} ) //Processo de Venda	
	aAdd( aFields, {"HSS_UNICOM"   	, "C", 32, 0, FK, "ADK"} ) //Unidade Comercial	
	aAdd( aFields, {"HSS_EQUVEN"   	, "C", 32, 0, FK, "ACA"} ) //Equipe de Venda		
	aAdd( aFields, {"HSS_CLIENT"   	, "C", 32, 0, FK, "SA1"} ) //Cliente	
	aAdd( aFields, {"HSS_PROSPE"   	, "C", 32, 0, FK, "SUS"} ) //Prospect			
	If AliasInDic("CC2")
		aAdd( aFields, {"HSS_REGIAO"   	, "C", 32, 0, FK, "CC2"} ) //Regiao
	Else
		aAdd( aFields, {"HSS_REGIAO"   	, "C", 32, 0, UK} ) //Regiao
	EndIf			
	aAdd( aFields, {"HSS_AREA"   	, "C", 32, 0, FK, "SX5"} ) //Área	
	
	aAdd( aFields, {"HSS_QTDADE"   	, "N", 04, 0} ) 
	aAdd( aFields, {"HSS_QTMINT"   	, "N", 10, 0} )
	aAdd( aFields, {"HSS_DTINIE"   	, "D", 08, 0} ) 
	aAdd( aFields, {"HSS_HRINIE"   	, "C", 08, 0} )
	aAdd( aFields, {"HSS_DTFIME"   	, "D", 08, 0} ) 
	aAdd( aFields, {"HSS_HRFIME"   	, "C", 08, 0} )
	aAdd( aFields, {"HSS_ULTEST"   	, "C", 03, 0} ) 
	aAdd( aFields, {"HSS_DTINIO"   	, "D", 08, 0} ) 
	aAdd( aFields, {"HSS_DTFIMO"   	, "D", 08, 0} ) 

	aAdd( aIndexes, {"HSS_ISTCIA", "HSS_LINPRO", "HSS_FILIAL"} )  	
Return { aFields, aIndexes }
   
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXEvolucao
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
Method BIXEvolucao(aParam) class BIXEvolucao
	Self:BIXProcess( aParam, Nil, "HSS" )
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
Method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXEvolucao    
    Local aAlias			:= {} 
    Local aDinamicAlias 	:= {}   
    Local aRegion			:= {} 
    Local cArea				:= ""  
    Local dLastExtraction	:= BIXPerFinal( "HSS" )
    Local nVlReceita		:= 0
    Local nPercVend			:= 0
    Local cStatus			:= 0
    Local cDateExt			:= Date()
	Local cHoraExt			:= Time()
	Local dDataEnc			:= Nil
	Local nDayToMinute 		:= 0 
	Local nHourToMinute 	:= 0
	Local nMinute 			:= 0
	Local cUltEst			:= ""
	Local cHoraEnc			:= ""
    	 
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
	aAdd( aAlias, { "ADK" , 1 , {"(cTemp)->AO3_CODUND" }    , "HSP", {"ADK_COD"}	, .T. } ) //Unidade Comercial	
	aAdd( aAlias, { "ACA" , 1 , {"(cTemp)->AO3_CODEQP" }    , "HSO", {"ACA_GRPREP"}	, .T. } ) //Equipe de Venda				
	
	//-------------------------------------------------------------------
	// Itera por todos os registros do fluxo principal. 
	//-------------------------------------------------------------------  
 	While ! (cTemp)->( Eof() ) 
		aDinamicAlias	:= {}   
 		aRegion       	:= {}  
 		cArea			:= ""
		nVlReceita		:= 0
   		nPercVend		:= 0
   		nDayToMinute 	:= 0 
		nHourToMinute 	:= 0
		nMinute 		:= 0
		cUltEst			:= ""
		cHoraEnc		:= ""

 		//-------------------------------------------------------------------
		// No fluxo principal de dados são consideradas as informações de cada 
		// item da evolução de vendas com data de início entre o período 
		// indicado para extração. Além destes itens da evolução de vendas, 
		// também são considerados todos os itens de evolução com status do 
		// estágio em andamento e em atraso ou que foram encerradas (com valor 
		// 1 ou 2) após a data da última extração executada. 
		//-------------------------------------------------------------------  
 		If ( ( (cTemp)->AIJ_DTINIC >= SToD( cDataDe ) .And. (cTemp)->AIJ_DTENCE <= SToD( cDataAte ) ) .Or. Empty((cTemp)->AIJ_STATUS) .Or.;
 		   ( (cTemp)->AIJ_STATUS $ CLOSED .And. (cTemp)->AIJ_DTENCE >= dLastExtraction ) )

			(cAlias)->( dbAppend() )
 	
	 		//-------------------------------------------------------------------
			// Define a data e hora de encerramento 
			//-------------------------------------------------------------------   
	 		dDataEnc := If ( Empty((cTemp)->AIJ_DTENCE), cDateExt, (cTemp)->AIJ_DTENCE )
	 		cHrEnc := If ( Empty((cTemp)->AIJ_HRENCE), cHoraExt, (cTemp)->AIJ_HRENCE )
	 		
	 		Do Case
	 			Case Empty((cTemp)->AIJ_STATUS) .And. DToS((cTemp)->AIJ_DTLIMI) + (cTemp)->AIJ_HRLIMI > dtos(cDateExt) + cHoraExt
	 				cStatus := '1'	//Em andamento
	 			Case Empty((cTemp)->AIJ_STATUS) .And. DToS((cTemp)->AIJ_DTLIMI) + (cTemp)->AIJ_HRLIMI < dtos(cDateExt) + cHoraExt
	 				cStatus := '2'	//Em atraso
				Case (cTemp)->AIJ_STATUS == '1'
	 				cStatus := '3' 	//Encerrado sem atraso		
				Case (cTemp)->AIJ_STATUS == '2'
	 				cStatus := '4'	//Encerrado com atraso
	 		EndCase
	
 			//------------------------------------------------------------------------------
			// Caso a entidade seja o cliente utiliza-se os campos ADY_CODIGO + ADY_LOJA,  
			// caso contrário, o campo de cliente será preenchido com INDEFINIDO e o campo 
			// de Prospect terá seu valor preenchido.
			//------------------------------------------------------------------------------
	 		If ( !Empty( (cTemp)->AD1_CODCLI ) ) 
	 			If ( SA1->( DBSeek( xFilial("SA1") + (cTemp)->AD1_CODCLI + (cTemp)->AD1_LOJCLI ) ) )
	 				aDinamicAlias 	:= { { "SA1" , 1 , {"(cTemp)->AD1_CODCLI", "(cTemp)->AD1_LOJCLI" }  , "HJ7", {"A1_COD", "A1_LOJA"}, .T. } }  
	 			  	aRegion 		:= BIXVldRegGeo( "SA1", "HSE", SA1->A1_EST, SA1->A1_COD_MUN, SA1->A1_PAIS ) 

	 				aAdd( aDinamicAlias, { "SX5" , 1 , {"'A2'", "SA1->A1_REGIAO" }, "HOK", {"HSS_AREA"}	, .T. } ) //Área
	 			EndIf   			
	 		Else 
	 			If ( SUS->( DBSeek( xFilial("SUS") + (cTemp)->AD1_PROSPE + (cTemp)->AD1_LOJPRO ) ) )
	 				aDinamicAlias 	:= { { "SUS" , 1 , {"(cTemp)->AD1_PROSPE", "(cTemp)->AD1_LOJPRO" }  , "HSR", {"US_COD", "US_LOJA"}, .T. } }
	 				aRegion 		:= BIXVldRegGeo( "SUS", "HSE", SUS->US_EST, SUS->US_MUN, SUS->US_PAIS ) 
	
	 				aAdd( aDinamicAlias, { "SX5" , 1 , {"'A2'", "SUS->US_REGIAO"  }, "HOK", {"HSS_AREA"}	, .T. } ) //Área
	 			EndIf 
	 		EndIf   	
       	  
	 		//-------------------------------------------------------------------
			// Define o último estágio da Oportunidade 
			//-------------------------------------------------------------------
			If ( (cTemp)->AIJ_PROVEN == (cTemp)->AD1_PROVEN .And. (cTemp)->AIJ_STAGE == (cTemp)->AD1_STAGE )
				cUltEst := STR0001	//"Sim"
			Else
				cUltEst := STR0002	//"Não"
			EndIf   

	 		//-------------------------------------------------------------------
			// Define a duração em minutos 
			//-------------------------------------------------------------------   
			nDayToMinute   			:= ( nBIVal( dDataEnc - (cTemp)->AIJ_DTINIC ) ) * 1440 
	       	nHourToMinute  			:= ( nBIVal( Substr( cHrEnc, 1, 2 ) ) - nBIVal( Substr( (cTemp)->AIJ_HRINIC, 1, 2 ) ) ) * 60
	       	nMinute        			:= ( nBIVal( Substr( cHrEnc, 4, 2 ) ) - nBIVal( Substr( (cTemp)->AIJ_HRINIC, 4, 2 ) ) )
			 		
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
			(cAlias)->HSS_STTOPO  	:= (cTemp)->AD1_STATUS
			(cAlias)->HSS_STTEST  	:= cStatus    
			
	   		//-------------------------------------------------------------------
			// Grava a Quantidade. 
			//-------------------------------------------------------------------   			
	 		(cAlias)->HSS_QTDADE  	:= 1  
	 		
	   		//-------------------------------------------------------------------
			// Grava a Duraçao em Minutos. 
			//-------------------------------------------------------------------
	   	 	(cAlias)->HSS_QTMINT  	:= ( nDayToMinute + nHourToMinute + nMinute )    	

	   		//-------------------------------------------------------------------
			// Grava a Data de Inicio do Estagio 
			//-------------------------------------------------------------------
	   	 	(cAlias)->HSS_DTINIE  	:= (cTemp)->AIJ_DTINIC    	

	   		//-------------------------------------------------------------------
			// Grava a Hora de Inicio do Estagio 
			//-------------------------------------------------------------------
	   	 	(cAlias)->HSS_HRINIE  	:= (cTemp)->AIJ_HRINIC					

	   		//-------------------------------------------------------------------
			// Grava a Data de Encerramento do Estagio 
			//-------------------------------------------------------------------
	   	 	(cAlias)->HSS_DTFIME  	:= (cTemp)->AIJ_DTENCE    	

	   		//-------------------------------------------------------------------
			// Grava a Hora de Encerramento do Estagio 
			//-------------------------------------------------------------------
	   	 	(cAlias)->HSS_HRFIME  	:= (cTemp)->AIJ_HRENCE					

	   		//-------------------------------------------------------------------
			// Grava o Último Estágio da Oportunidade 
			//-------------------------------------------------------------------
	   	 	(cAlias)->HSS_ULTEST  	:= cUltEst

	   		//-------------------------------------------------------------------
			// Grava os campos de data. 
			//-------------------------------------------------------------------   			
	 		(cAlias)->HSS_DTINIO  	:= (cTemp)->AD1_DTINI   
	  		(cAlias)->HSS_DTFIMO  	:= If ( (cTemp)->AD1_STATUS $ '1|3', (cTemp)->AD1_DTPENC, (cTemp)->AD1_DTFIM )	
		EndIf  
	 	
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
	Local nInterval		:= BIXParInfo( "BIX_DIASEV", "N", 0 )
	Local cInterval		:= DToS( SToD( cDataAte ) - ( nBIVal( nInterval ) * ( 30 ) ) )    
	Local cFlow    		:= ""  
	
	//-------------------------------------------------------------------
	// Define a data inicial da extração de acordo com o BIXINTREC. 
	//-------------------------------------------------------------------                    
	cDataDe := If ( cDataDe > cInterval, cInterval, cDataDe )
	
	cFlow := "SELECT AD1_STATUS, AD1_NROPOR, AD1_PROVEN, AD1_CODCLI, AD1_LOJCLI, AD1_PROSPE, " + ;
		"AD1_LOJPRO, AD1_DTINI, AD1_DTPENC, AD1_DTFIM, AD1_STAGE, AD1_REVISA, AIJ_STATUS, AIJ_PROVEN, AIJ_STAGE, AIJ_DTLIMI, " + ;
		"AIJ_HRLIMI, AIJ_DTINIC, AIJ_HRINIC, AIJ_DTENCE, AIJ_HRENCE, AO3_CODUND, AO3_CODEQP " + ;
		"FROM " + RetSQLName("AIJ") + " AIJ " + ;
		"JOIN " + RetSQLName("AD1") + " AD1 " + ; 
		"ON AD1_NROPOR = AIJ_NROPOR " + ;
			"AND AD1_REVISA = AIJ_REVISA " + ; 
			"AND AD1_FILIAL = '" + xFilial("AD1") + "' " + ;
			"AND AD1.D_E_L_E_T_ = ' ' " + ;
		"LEFT JOIN  " + RetSQLName("AO3") + " AO3 " + ;
		"ON AO3_VEND = AD1_VEND " + ;
			"AND AO3_FILIAL = '" + xFilial("AO3") + "' " + ; 	
			"AND AO3.D_E_L_E_T_ = ' ' " + ;
		"WHERE AIJ_DTINIC BETWEEN '" + cDataDe + "' AND '" + cDataAte + "' " + ; 
			"AND AIJ_FILIAL = '" + xFilial("AIJ") + "' " + ;
			"AND AIJ.D_E_L_E_T_ = ' '"
		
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
	TcSetField( cTemp, "AIJ_DTINIC"	, "D", 8, 0 )
	TcSetField( cTemp, "AIJ_DTENCE"	, "D", 8, 0 )
	TcSetField( cTemp, "AIJ_DTLIMI"	, "D", 8, 0 )
	TcSetField( cTemp, "AD1_DTINI"	, "D", 8, 0 )
	TcSetField( cTemp, "AD1_DTFIM"	, "D", 8, 0 )      
	TcSetField( cTemp, "AD1_DTPENC", "D", 8, 0 )
Return Nil