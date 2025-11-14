#INCLUDE "BIXDEFS.CH"
#include "BIXMsgRej.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXRecNota
Função de acesso direto ao método de processamento do extrator.
	
@author  Valdiney V GOMES
@version P12 
@since   11/03/2014
/*/
//-------------------------------------------------------------------
Function BIXRecNota( aParam )
	BIXRecNota():BIXRecNota( aParam )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXRecNota
Representação do extrator.

@author  Valdiney V GOMES
@version P12 
@since   11/03/2014
/*/
//-------------------------------------------------------------------
Class BIXRecNota from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXRecNota() CONSTRUCTOR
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
Method New() class BIXRecNota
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
Method BIXNoSX() class BIXRecNota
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
Method BIXNoSXTable() class BIXRecNota 
    Local aFields   := {}  
    Local aIndexes := {}  
	 
	aAdd( aFields, {"HOG_EMPRES"   	, "C", 32, 0, UK} ) //Empresa
	aAdd( aFields, {"HOG_ESTABL"   	, "C", 32, 0, UK} ) //Estabelecimento
	aAdd( aFields, {"HOG_UNDNEG"   	, "C", 32, 0, UK} ) //Unidade de Negócio
	aAdd( aFields, {"HOG_TIPTRA"   	, "C", 32, 0, UK} ) //Tipo de Transporte
	aAdd( aFields, {"HOG_SERTRA"   	, "C", 32, 0, UK} ) //Serviço de Transporte	  
	aAdd( aFields, {"HOG_CLIREM"   	, "C", 32, 0, UK} ) //Cliente Remetente
	aAdd( aFields, {"HOG_CLIDES"   	, "C", 32, 0, UK} ) //Cliente Destinatário
	aAdd( aFields, {"HOG_CLIDEV"   	, "C", 32, 0, UK} ) //Cliente Devedor
	aAdd( aFields, {"HOG_REGTRA"   	, "C", 32, 0, FK, "DUY"} ) //Região de Transporte de Origem
	aAdd( aFields, {"HOG_REGDES"   	, "C", 32, 0, UK} ) //Região Transporte Destino 
	
	aAdd( aFields, {"HOG_DATA"   	, "D", 08, 0} ) 
	aAdd( aFields, {"HOG_DTEXPE"   	, "D", 08, 0} ) 
	aAdd( aFields, {"HOG_QTDREC"   	, "N", 04, 0} ) 
	aAdd( aFields, {"HOG_QTDEXP"   	, "N", 04, 0} ) 

	aAdd( aIndexes, {"HOG_ISTCIA", "HOG_LINPRO", "HOG_FILIAL"} )  	
Return { aFields, aIndexes }
   
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXRecNota
Apresenta informações relacionadas a mercadoria recebida pela transportadora 
para transporte e as notas fiscais emitidas quando as mercadorias foram 
embarcadas em viagem para entrega em cliente, para identificação de mercadoria 
parada na transportadora.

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
Method BIXRecNota(aParam) class BIXRecNota
	Self:BIXProcess( aParam, Nil, "HOG" )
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
Method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXRecNota    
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
	aAdd( aAlias, { "DUY" , 1 , {"(cTemp)->DTC_CDRORI" }  , "HO0", {"DUY_GRPVEN"}, .T. } ) //Região de Transporte de Origem
	aAdd( aAliasOf, { "SA1" , 1 , {"(cTemp)->DTC_CLIREM","(cTemp)->DTC_LOJREM"} , ID_MSGCLIREM, {"HOG_CLIREM"} , .T. } ) //Cliente Remetente  
	aAdd( aAliasOf, { "SA1" , 1 , {"(cTemp)->DTC_CLIDES","(cTemp)->DTC_LOJDES"} , ID_MSGCLIDES, {"HOG_CLIDES"} , .T. } ) //Cliente Destinatário     
	aAdd( aAliasOf, { "SA1" , 1 , {"(cTemp)->DTC_CLIDEV","(cTemp)->DTC_LOJDEV"} , ID_MSGCLIDEV, {"HOG_CLIDEV"} , .T. } ) //Cliente Devedor    
	aAdd( aAliasOf, { "DUY" , 1 , {"(cTemp)->DTC_CDRDES" }  , ID_MSGREGTDE, {"HOG_REGDES"}, .T. } ) //Região Transporte Destino
	
	//-------------------------------------------------------------------
	// Itera por todos os registros do fluxo principal. 
	//-------------------------------------------------------------------  
 	While ! (cTemp)->( Eof() ) 
 		//-------------------------------------------------------------------
 		// Deverá ser considerado o parâmetro BIXINTREC que determinará até 
 		// quantos meses anteriores, em relação a data da extração, serão 
 		// considerados para atualização da tabela fato. No período determinado 
 		// pelo parâmetro, fora do período normal de extração, deverão ser extraídos 
 		// apenas os registros cuja a Quantidade Expedida for igual 0. 
		//-------------------------------------------------------------------
 		If ( (cTemp)->EXPEDIDO == 0 .Or. ( (cTemp)->DTC_DATENT >= SToD( cDataDe ) .And. (cTemp)->DTC_DATENT <= SToD( cDataAte ) ) )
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
			(cAlias)->HOG_TIPTRA  	:= (cTemp)->DTC_TIPTRA 
			(cAlias)->HOG_SERTRA	:= (cTemp)->DTC_SERTMS  
	
	   		//-------------------------------------------------------------------
			// Grava a Quantidade Recebida e Quantidade Expedida. 
			//-------------------------------------------------------------------   			
	 		(cAlias)->HOG_QTDREC  	:= 1 
	 		(cAlias)->HOG_QTDEXP	:= (cTemp)->EXPEDIDO
	   	 
	   	 	//-------------------------------------------------------------------
			// Grava os campos data. 
			//------------------------------------------------------------------- 	
	     	(cAlias)->HOG_DATA   	:= (cTemp)->DTC_DATENT   
	     	
	  		If ( DUD->( DBSeek( xFilial("DUD") + (cTemp)->DTC_FILDOC + (cTemp)->DTC_DOC + (cTemp)->DTC_SERIE ) ) ) 
	  			While ( ! DUD->( Eof() ) .And. DUD->DUD_FILDOC == (cTemp)->DTC_FILDOC .And. DUD->DUD_DOC == (cTemp)->DTC_DOC .And. DUD->DUD_SERIE == (cTemp)->DTC_SERIE )
		  		  	If ( DUD->DUD_STATUS $ "2|4" .And. ! Empty( DUD->DUD_VIAGEM ) )  
			  		  	DTQ->( DBSetOrder( 2 ) ) 
			   			    
			   			If ( DTQ->( DBSeek( xFilial("DTQ") + DUD->DUD_FILORI + DUD->DUD_VIAGEM ) ) ) 
			   	  			(cAlias)->HOG_DTEXPE := DTQ->DTQ_DATGER	
							Exit
			   			EndIf
		   			EndIf 
		   			
		   			DUD->( DBSkip() ) 
	   			EndDo	   		 
	   		EndIf  	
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
	Local nInterval		:= BIXParInfo( "BIX_INTREC", "N", 0 )
	Local cInterval		:= DToS( SToD( cDataAte ) - ( nBIVal( nInterval ) * ( 30 ) ) )    
	Local cFlow    		:= ""  
	
	//-------------------------------------------------------------------
	// Define a data inicial da extração de acordo com o BIXINTREC. 
	//-------------------------------------------------------------------                    
	cDataDe := If ( cDataDe > cInterval, cInterval, cDataDe )	

	cFlow += " SELECT" 
	cFlow += " 		DTC.DTC_TIPTRA,"
	cFlow += " 		DTC.DTC_SERTMS,"
	cFlow += " 		DTC.DTC_CLIREM,"
	cFlow += " 		DTC.DTC_LOJREM,"
	cFlow += " 		DTC.DTC_CLIDES," 
	cFlow += " 		DTC.DTC_LOJDES,"
	cFlow += " 		DTC.DTC_CLIDEV," 
	cFlow += " 		DTC.DTC_LOJDEV,"
	cFlow += " 		DTC.DTC_CDRORI,"
	cFlow += " 		DTC.DTC_CDRDES,"
	cFlow += " 		DTC.DTC_DATENT,"  
	cFlow += " 		DTC.DTC_FILDOC,"  
	cFlow += " 		DTC.DTC_DOC,"  
	cFlow += " 		DTC.DTC_SERIE,"  	
	cFlow += " 		("     
	cFlow += " 			SELECT COUNT(*) FROM " + RetSQLName("DUD") + " DUD"  
	cFlow += " 			WHERE "  
	cFlow += " 	   			DUD.DUD_FILIAL = '" + xFilial("DUD") + "'"
	cFlow += " 	   			AND"	
	cFlow += " 				DUD.DUD_FILDOC = DTC.DTC_FILDOC"
	cFlow += " 				AND"
	cFlow += " 				DUD.DUD_DOC = DTC.DTC_DOC"
	cFlow += " 	   			AND"
	cFlow += " 	   			DUD.DUD_SERIE = DTC.DTC_SERIE"
	cFlow += " 				AND"
	cFlow += " 				DUD_STATUS IN (2,4)" 
	cFlow += " 	   			AND" 
	cFlow += " 	   			DUD.D_E_L_E_T_ = ''"
	cFlow += " 		) AS EXPEDIDO"
	cFlow += " 	FROM " + RetSQLName("DTC") + " DTC" 
	cFlow += " 	WHERE " 
	cFlow += "		DTC.DTC_FILIAL = '" + xFilial("DT6") + "'"
	cFlow += "	   	AND"                   
	cFlow += "		DTC.DTC_DATENT BETWEEN '" + cDataDe + "' AND '" + cDataAte + "'"               
	cFlow += "		AND" 
	cFlow += "	   	DTC.D_E_L_E_T_ = ''"   	 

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
	TcSetField( cTemp, "DTC_DATENT", "D", 8, 0 )     
Return Nil