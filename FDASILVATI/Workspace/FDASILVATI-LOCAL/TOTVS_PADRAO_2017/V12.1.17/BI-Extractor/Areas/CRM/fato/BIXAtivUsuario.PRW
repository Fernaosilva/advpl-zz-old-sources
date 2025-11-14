#INCLUDE "BIXDEFS.CH"   
  
#DEFINE OPENED		"|1|2|4|5|6|7|"   	
#DEFINE CLOSED 		"|3|8|"
#DEFINE TODAY 		Date()
#DEFINE NOW 			Substr( Time(), 1, 5 )

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAtivUsuario
Função de acesso direto ao método de processamento do extrator.
	
@author  Valdiney V GOMES
@version P12 
@since   11/03/2014
/*/
//-------------------------------------------------------------------
Function BIXAtivUsuario( aParam )
	BIXAtivUsuario():BIXAtivUsuario( aParam )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAtivUsuario
Representação do extrator.

@author  Valdiney V GOMES
@version P12 
@since   11/03/2014
/*/
//-------------------------------------------------------------------
Class BIXAtivUsuario from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXAtivUsuario() CONSTRUCTOR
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
Method New() class BIXAtivUsuario
Return Self   
 
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSX
Identifica se é utilizado dicionário de dados.  
           
@Return lNoSX	Identifica se a tabela é criada via código. 

@author  Valdiney V GOMES
@version P12 
@since   11/03/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXAtivUsuario
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Define a estrutura da tabela destino.  
           
@Return aStruct	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   11/03/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXAtivUsuario 
    Local aFields   := {}  
    Local aIndexes := {}  
	 
	aAdd( aFields, {"HSF_EMPRES"   	, "C", 32, 0, UK} ) //Empresa
	aAdd( aFields, {"HSF_ESTABL"   	, "C", 32, 0, UK} ) //Estabelecimento        
	aAdd( aFields, {"HSF_STTATI"   	, "C", 32, 0, UK} ) //Status da Atividade
	aAdd( aFields, {"HSF_TIPATI"   	, "C", 32, 0, UK} ) //Tipo de Atividade
	aAdd( aFields, {"HSF_REPRES"   	, "C", 32, 0, FK, "SA3"} ) //Representante 
	aAdd( aFields, {"HSF_USUARI"   	, "C", 32, 0, FK, "AO3"} ) //Usuário
	aAdd( aFields, {"HSF_UNICOM"   	, "C", 32, 0, FK, "ADK"} ) //Unidade Comercial
	aAdd( aFields, {"HSF_EQUVEN"   	, "C", 32, 0, FK, "ACA"} ) //Equipe de Venda

	aAdd( aFields, {"HSF_DTAINI"   	, "D", 08, 0} ) 
	aAdd( aFields, {"HSF_HORAIN"   	, "C", 08, 0} ) 
	aAdd( aFields, {"HSF_DTAFIM"   	, "D", 08, 0} ) 
	aAdd( aFields, {"HSF_HORAFI"   	, "C", 08, 0} ) 
	aAdd( aFields, {"HSF_QTATVI"   	, "N", 04, 0} ) 
	aAdd( aFields, {"HSF_QTMINT"   	, "N", 10, 0} ) 

	aAdd( aIndexes, {"HSF_ISTCIA", "HSF_LINPRO", "HSF_FILIAL"} )  	
Return { aFields, aIndexes }
   
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAtivUsuario
Apresenta informações dos registros de atividades inseridos pelo usuários. 
As atividades são tarefas que devem ser executadas pelo usuários afim de 
finalizar um trabalho.

@param aParam	Parâmetros para execução do extrator, onde: 
				aParam[1] -> Empresa
				aParam[2] -> Filial
				aParam[3] -> Período Inicial
				aParam[4] -> Período Final 
				
@author  Valdiney V GOMES
@version P12 
@since   11/03/2014  
/*/
//-------------------------------------------------------------------
Method BIXAtivUsuario(aParam) class BIXAtivUsuario
	Self:BIXProcess( aParam, Nil, "HSF" )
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
@since   11/03/2014  
/*/
//-------------------------------------------------------------------
Method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXAtivUsuario    
    Local aAlias			:= {} 
    Local nDayToMinute 		:= 0  
    Local nHourToMinute		:= 0   
    Local nMinute      		:= 0 
    Local dLastExtraction	:= BIXPerFinal( "HSF" ) 
    	 
   	Private cTemp 	:= GetNextAlias()

	//-------------------------------------------------------------------
	// Cria a área de trabalho temporária. 
	//------------------------------------------------------------------- 	  	  	 
	BIXMainFlow( cTemp, cDataDe, cDataAte )

	//-------------------------------------------------------------------
	// Define a regra de validação de integridade referencial. 
	//-------------------------------------------------------------------    
	aAdd( aAlias, { "SA3" , 1 , {"(cTemp)->AO3_VEND" }    , "HJC", {"A3_COD"}	, .T. } ) //Representante
	aAdd( aAlias, { "AO3" , 1 , {"(cTemp)->AOF_CODUSR" }  , "HSQ", {"AO3_CODUSR"}, .T. } ) //Usuário
	aAdd( aAlias, { "ADK" , 1 , {"(cTemp)->AO3_CODUND" }  , "HSP", {"ADK_COD"}	, .T. } ) //Unidade Comercial
	aAdd( aAlias, { "ACA" , 1 , {"(cTemp)->AO3_CODEQP" }  , "HSO", {"ACA_GRPREP"}, .T. } ) //Equipe de Venda
		
	//-------------------------------------------------------------------
	// Itera por todos os registros do fluxo principal. 
	//-------------------------------------------------------------------  
 	While ! (cTemp)->( Eof() ) 
 		//-------------------------------------------------------------------
 		// No fluxo principal de dados são consideradas as informações das Atividades 
 		// (AOF) com data de início da atividade (AOF_DTINIC) dentro do período indicado 
 		// para extração. Além das atividades dentro do período indicado, também são 
 		// consideradas as atividades abertas (AOF_STATUS com valores 1, 2, 4, 5, 6 e 7) 
 		// ou que foram Concluídas (AOF_STATUS com valores 3 e 8) após a última data de extração.
  		//-------------------------------------------------------------------	
 		If ( ( (cTemp)->AOF_DTINIC >= SToD( cDataDe ) .And. (cTemp)->AOF_DTINIC <= SToD( cDataAte ) ) .Or. (cTemp)->AOF_STATUS $ OPENED .Or.;
 		   ( (cTemp)->AOF_STATUS $ CLOSED .And. (cTemp)->AOF_DTFIM >= dLastExtraction ) )
	 	   
	 		(cAlias)->( dbAppend() ) 
	 		
			//-------------------------------------------------------------------
			// Valida integridade dos lookups... 
			//------------------------------------------------------------------- 
	 		BIXVldIntegridade( cAlias, @aAlias )
	 		 
	 		//-------------------------------------------------------------------
			// Grava os lookups validados... 
			//------------------------------------------------------------------- 
	 		BIXGravaLookUp( cAlias, aAlias )  
	 		
	  		//-------------------------------------------------------------------
			// ...e os lookups sem validação. 
			//-------------------------------------------------------------------  
			(cAlias)->HSF_STTATI  	:= (cTemp)->AOF_STATUS 
			(cAlias)->HSF_TIPATI	:= (cTemp)->AOF_TIPO  
	
	   		//-------------------------------------------------------------------
			// Grava a Quantidade de Atividades. 
			//-------------------------------------------------------------------   			
	 		(cAlias)->HSF_QTATVI  	:= 1 

	   	 	//-------------------------------------------------------------------
			// Grava a data de início e fim da atividade. 
			//------------------------------------------------------------------- 	
	     	(cAlias)->HSF_DTAINI   	:= (cTemp)->AOF_DTINIC
	     	(cAlias)->HSF_DTAFIM  	:= If( Empty( (cTemp)->AOF_DTFIM ), TODAY, (cTemp)->AOF_DTFIM )  
	     	
	   	 	//-------------------------------------------------------------------
			// Grava a hora de início e fim da atividade. 
			//------------------------------------------------------------------- 	     	
	     	(cAlias)->HSF_HORAIN	:= (cTemp)->AOF_HRINIC    
	     	(cAlias)->HSF_HORAFI 	:= If( Empty( (cTemp)->AOF_HRFIM ), NOW, (cTemp)->AOF_HRFIM )     
	     	
	  	   	//-------------------------------------------------------------------
			// Grava a Duração - em minutos. 
			//-------------------------------------------------------------------   
			nDayToMinute   			:= ( nBIVal( (cAlias)->HSF_DTAFIM  - (cAlias)->HSF_DTAINI ) ) * 1440 
	       	nHourToMinute  			:= ( nBIVal( Substr( (cAlias)->HSF_HORAFI, 1, 2 ) ) - nBIVal( Substr( (cAlias)->HSF_HORAIN, 1, 2 ) ) ) * 60
	       	nMinute        			:= ( nBIVal( Substr( (cAlias)->HSF_HORAFI, 3, 4 ) ) - nBIVal( Substr( (cAlias)->HSF_HORAIN, 3, 4 ) ) )  
	
	   	 	(cAlias)->HSF_QTMINT  	:= ( nDayToMinute + nHourToMinute + nMinute )    	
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

@author  Valdiney V GOMES
@version P12 
@since   10/03/2014  
/*/
//-------------------------------------------------------------------
Static Function BIXMainFlow( cTemp, cDataDe, cDataAte )
	Local nInterval		:= BIXParInfo( "BIX_DIASAT", "N", 0 ) 
	Local cInterval		:= DToS( SToD( cDataAte ) - ( nBIVal( nInterval ) * ( 30 ) ) )    
	Local cFlow    		:= ""  
	
	//-------------------------------------------------------------------
	// Define a data inicial da extração de acordo com o BIXINTREC. 
	//-------------------------------------------------------------------                    
	cDataDe := If ( cDataDe > cInterval, cInterval, cDataDe )	
      
	cFlow += " SELECT" 
	cFlow += " 		AOF.AOF_STATUS,"
	cFlow += " 		AOF.AOF_TIPO," 
	cFlow += " 		AOF.AOF_CODUSR,"
	cFlow += " 		AOF.AOF_DTINIC,"
	cFlow += " 		AOF.AOF_HRINIC,"
	cFlow += " 		AOF.AOF_DTFIM,"
	cFlow += " 		AOF.AOF_HRFIM,"
	cFlow += " 		AO3.AO3_VEND,"
	cFlow += " 		AO3.AO3_CODUND,"
	cFlow += " 		AO3.AO3_CODEQP" 
	cFlow += " FROM " 
	cFlow += 		RetSQLName("AOF") + " AOF, "
	cFlow +=  		RetSQLName("AO3") + " AO3 "   
	cFlow += " WHERE "
	cFlow += " 		AO3.AO3_CODUSR = AOF.AOF_CODUSR" 
	cFlow += "	   	AND"   
	cFlow += "		AO3.AO3_FILIAL = '" + xFilial("AO3") + "'" 
	cFlow += "	   	AND"   
	cFlow += "		AOF.AOF_FILIAL = '" + xFilial("AOF") + "'"
	cFlow += "	   	AND"                   
	cFlow += "		AOF.AOF_DTINIC BETWEEN '" + cDataDe + "' AND '" + cDataAte + "'"               
	cFlow += "		AND" 	
	cFlow += "	   	AOF.D_E_L_E_T_ = ''"   
	cFlow += "		AND" 
	cFlow += "	   	AO3.D_E_L_E_T_ = ''" 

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
	TcSetField( cTemp, "AOF_DTINIC"	, "D", 8, 0 )
	TcSetField( cTemp, "AOF_DTFIM"	, "D", 8, 0 )      
Return Nil