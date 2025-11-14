#INCLUDE "BIXDEFS.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXEntregas
Função de acesso direto ao método de processamento do extrator.
	
@author  Valdiney V GOMES
@version P12 
@since   10/03/2014
/*/
//-------------------------------------------------------------------
Function BIXEntregas( aParam )
	BIXEntregas():BIXEntregas( aParam )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXEntregas
Representação do extrator.

@author  Valdiney V GOMES
@version P12 
@since   10/03/2014
/*/
//-------------------------------------------------------------------
Class BIXEntregas from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXEntregas() CONSTRUCTOR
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
Method New() class BIXEntregas
Return Self   
 
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSX
Identifica se é utilizado dicionário de dados.  
           
@Return lNoSX	Identifica se a tabela é criada via código. 

@author  Valdiney V GOMES
@version P12 
@since   10/03/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXEntregas
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Define a estrutura da tabela destino.  
           
@Return aStruct	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   10/03/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXEntregas 
    Local aFields   := {}  
    Local aIndexes := {}  
             
	aAdd( aFields, {"HOF_EMPRES"   	, "C", 32, 0, UK} ) //Empresa
	aAdd( aFields, {"HOF_ESTABL"   	, "C", 32, 0, UK} ) //Estabelecimento
	aAdd( aFields, {"HOF_UNDNEG"   	, "C", 32, 0, UK} ) //Unidade de Negócio
	aAdd( aFields, {"HOF_TIPTRA"   	, "C", 32, 0, UK} )	//Tipo de Transporte
	aAdd( aFields, {"HOF_CLIREM"   	, "C", 32, 0, UK} ) //Cliente Remetente
	aAdd( aFields, {"HOF_CLIDES"   	, "C", 32, 0, UK} ) //Cliente Destinatário
	aAdd( aFields, {"HOF_CLIDEV"   	, "C", 32, 0, UK} ) //Cliente Devedor
	aAdd( aFields, {"HOF_REGTRA"   	, "C", 32, 0, FK, "DUY"} ) //Região Transporte Origem
	aAdd( aFields, {"HOF_REGDES"   	, "C", 32, 0, UK} ) //Região Transporte Destino
	aAdd( aFields, {"HOF_ROTA"   	, "C", 32, 0, FK, "DA8"} ) //Rota
	aAdd( aFields, {"HOF_FILORI"   	, "C", 32, 0, UK} ) //Filial Origem	
	aAdd( aFields, {"HOF_VIAGEM"   	, "C", 32, 0, FK, "DTQ"} ) //Viagem	
	aAdd( aFields, {"HOF_STAENT"   	, "C", 32, 0, UK} ) //Status Entrega
	
	aAdd( aFields, {"HOF_DATA"   	, "D", 08, 0} ) 
	aAdd( aFields, {"HOF_DTPREV"   	, "D", 08, 0} ) 
	aAdd( aFields, {"HOF_QTDENT"   	, "N", 04, 0} ) 
	
	aAdd( aIndexes, {"HOF_ISTCIA", "HOF_LINPRO", "HOF_FILIAL"} )  
Return { aFields, aIndexes }
   
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXEntregas
Apresenta informações relacionadas as entregas realizadas pela transportadora 
para identificação de entregas que atendem ao prazo de entrega estipulado aos 
clientes.

@param aParam	Parâmetros para execução do extrator, onde: 
				aParam[1] -> Empresa
				aParam[2] -> Filial
				aParam[3] -> Período Inicial
				aParam[4] -> Período Final 
				
@author  Valdiney V GOMES
@version P12 
@since   10/03/2014  
/*/
//-------------------------------------------------------------------
Method BIXEntregas(aParam) class BIXEntregas
	Self:BIXProcess( aParam, Nil, "HOF" )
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
@since   10/03/2014  
/*/
//-------------------------------------------------------------------
Method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXEntregas    
    Local aAlias	:= {} 
    Local aAliasOf	:= {} 
    	 
   	Private cTemp 	:= GetNextAlias()

	//-------------------------------------------------------------------
	// Cria a área de trabalho temporária. 
	//------------------------------------------------------------------- 	  	  	 
	BIXMainFlow( cTemp, cDataDe, cDataAte )

	//-------------------------------------------------------------------
	// Define a regra de validação de integridade referencial. 
	//-------------------------------------------------------------------    
	aAdd( aAlias, { "DUY" , 1 , {"(cTemp)->DT6_CDRORI" }  , "HO0", {"DUY_GRPVEN"}	, .T. } ) //Região Transporte Origem
	aAdd( aAlias, { "DA8" , 1 , {"(cTemp)->DT6_ROTENT" }  , "HGI"	, {"DA8_COD"}	, .T. } ) //Rota
	aAdd( aAlias, { "DTQ" , 1 , {"(cTemp)->DUD_VIAGEM" }  , "HO7", {"DTQ_VIAGEM" }	, .T. } ) //Viagem 
	aAdd( aAliasOf, { "DUY" , 1 , {"(cTemp)->DT6_CDRDES" }  , "HO2", {"HOF_REGDES"}, .T. } ) //Tipo Documento de Transporte
	aAdd( aAliasOf, { "SA1" , 1 , {"(cTemp)->DT6_CLIREM","(cTemp)->DT6_LOJREM"} , ID_MSGCLIREM, {"HOF_CLIREM"} , .T. } ) //Cliente Remetente  
	aAdd( aAliasOf, { "SA1" , 1 , {"(cTemp)->DT6_CLIDES","(cTemp)->DT6_LOJDES"} , ID_MSGCLIDES, {"HOF_CLIDES"} , .T. } ) //Cliente Destinatário    
	aAdd( aAliasOf, { "SA1" , 1 , {"(cTemp)->DT6_CLIDEV","(cTemp)->DT6_LOJDEV"} , ID_MSGCLIDEV, {"HOF_CLIDEV"} , .T. } ) //Cliente Devedor

	//-------------------------------------------------------------------
	// Itera por todos os registros do fluxo principal. 
	//-------------------------------------------------------------------  
 	While ! ( cTemp )->( Eof() ) 
 		(cAlias)->( dbAppend() ) 
 		
		//-------------------------------------------------------------------
		// Valida integridade dos lookups... 
		//------------------------------------------------------------------- 
 		BIXVldIntegridade( cAlias, @aAlias )           
  		BIXVldIntegridade( cAlias, @aAliasOf )  
  				
		//-------------------------------------------------------------------
		// Grava os lookups validados... 
		//------------------------------------------------------------------- 
 		BIXGravaLookUp( cAlias, aAlias )   
 		BIXGravaLookUp( cAlias, aAliasOf, .T. )   
 		 		
  		//-------------------------------------------------------------------
		// ...e os lookups sem validação. 
		//-------------------------------------------------------------------  
		(cAlias)->HOF_TIPTRA  	:= ( cTemp )->DT6_TIPTRA 
   		(cAlias)->HOF_FILORI  	:= BIXVldFilial( ( cTemp )->DUD_FILORI, "DUD_FILORI" )  
   		(cAlias)->HOF_STAENT  	:= If( ( cTemp )->DT6_DATENT <= ( cTemp )->DT6_PRZENT, "1", "2" ) 
   		
   		//-------------------------------------------------------------------
		// Grava a Quantidade de Entregas. 
		//-------------------------------------------------------------------   			
 		(cAlias)->HOF_QTDENT  	:= 1
   	 
   	 	//-------------------------------------------------------------------
		// Grava os campos data. 
		//------------------------------------------------------------------- 	
   		(cAlias)->HOF_DTPREV   	:= ( cTemp )->DT6_PRZENT  
     	(cAlias)->HOF_DATA   	:= ( cTemp )->DT6_DATENT        

 		( cTemp )->( DBSkip() ) 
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
No fluxo principal serão considerados todos os registros da tabela DT6 
(Documento de Transporte), da filial corrente, cujo conteúdo do campo 
DT6_SERTMS (Serviço de Transporte) seja igual a 3 (Entrega). 

@param cDataDe	 Data inicial de extração. 
@param cDataAte	 Data final de extração. 

@author  Valdiney V GOMES
@version P12 
@since   10/03/2014  
/*/
//-------------------------------------------------------------------
Static Function BIXMainFlow( cTemp, cDataDe, cDataAte )
	Local cFlow 	:= ""  

	cFlow += " SELECT" 
	cFlow += " 		DT6.DT6_FILDOC," 
	cFlow += " 		DT6.DT6_DOC," 
	cFlow += " 		DT6.DT6_SERIE,"
	cFlow += " 		DT6.DT6_TIPTRA,"
	cFlow += " 		DT6.DT6_CLIREM," 
	cFlow += " 		DT6.DT6_LOJREM," 
	cFlow += " 		DT6.DT6_CLIDES," 
	cFlow += " 		DT6.DT6_LOJDES,"
	cFlow += " 		DT6.DT6_CLIDEV,"   
	cFlow += " 		DT6.DT6_LOJDEV," 
	cFlow += " 		DT6.DT6_CDRORI," 
	cFlow += " 		DT6.DT6_CDRDES," 
	cFlow += " 		DT6.DT6_ROTENT," 
	cFlow += " 		DT6.DT6_PRZENT," 
	cFlow += " 		DT6.DT6_DATENT,"		
	cFlow += " 		("   
	cFlow += " 			SELECT" 
	cFlow += " 		   		DUD.DUD_FILORI FROM " + RetSQLName("DUD") + " DUD"  
	cFlow += " 			WHERE"  
	cFlow += " 				DUD.DUD_FILIAL = '" + xFilial("DUD") + "'"
	cFlow += " 				AND"
	cFlow += " 				DUD.DUD_FILDOC = DT6.DT6_FILDOC" 
	cFlow += " 				AND"
	cFlow += " 				DUD.DUD_DOC = DT6.DT6_DOC" 
	cFlow += " 				AND"
	cFlow += " 				DUD.DUD_SERIE = DT6.DT6_SERIE"  
	cFlow += " 				AND"         
	cFlow += " 				DUD_SERTMS = '3'"
	cFlow += " 				AND"
	cFlow += " 				DUD_VIAGEM <> ''"
	cFlow += " 				AND"
	cFlow += " 				DUD.D_E_L_E_T_ = ''"
	cFlow += " 		) AS DUD_FILORI," 
	cFlow += " 		(" 
	cFlow += " 			SELECT" 
	cFlow += " 				DUD.DUD_VIAGEM FROM " + RetSQLName("DUD") + " DUD"  
	cFlow += " 		   	WHERE" 
	cFlow += " 				DUD.DUD_FILIAL = '" + xFilial("DUD") + "'"
	cFlow += " 				AND"
	cFlow += " 				DUD.DUD_FILDOC = DT6.DT6_FILDOC" 
	cFlow += " 				AND"
	cFlow += " 		   		DUD.DUD_DOC = DT6.DT6_DOC" 
	cFlow += " 				AND"
	cFlow += " 		   		DUD.DUD_SERIE = DT6.DT6_SERIE" 
	cFlow += " 		   		AND" 
	cFlow += " 		   		DUD_SERTMS = '3'"
	cFlow += " 		   		AND"
	cFlow += " 		   		DUD_VIAGEM <> ''"
	cFlow += " 				AND"
	cFlow += " 		   		DUD.D_E_L_E_T_ = ''" 
	cFlow += " 		) AS DUD_VIAGEM" 
	cFlow += " FROM " + RetSQLName("DT6") + " DT6"
	cFlow += " WHERE " 
	cFlow += "		DT6.DT6_FILIAL = '" + xFilial("DT6") + "'"
	cFlow += "		AND"                   
	cFlow += "		DT6.DT6_DATENT BETWEEN '" + cDataDe + "' AND '" + cDataAte + "'" 
	cFlow += "		AND"  
	cFlow += " 		DT6.DT6_SERTMS = 3"	                 
	cFlow += "		AND" 
	cFlow += "		DT6.D_E_L_E_T_ = ''"    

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
	TcSetField( cTemp, "DT6_PRZENT", "D", 8, 0 )
	TcSetField( cTemp, "DT6_DATENT", "D", 8, 0 )  
Return Nil
