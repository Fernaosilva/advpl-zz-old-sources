#INCLUDE "BIXDEFS.CH"
#include "BIXMsgRej.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPendencia
Função de acesso direto ao método de processamento do extrator.
	
@author  Valdiney V GOMES
@version P12 
@since   10/03/2014
/*/
//-------------------------------------------------------------------
Function BIXPendencia( aParam )
	BIXPendencia():BIXPendencia( aParam )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPendencia
Representação do extrator.

@author  Valdiney V GOMES
@version P12 
@since   10/03/2014
/*/
//-------------------------------------------------------------------
Class BIXPendencia from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXPendencia() CONSTRUCTOR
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
Method New() class BIXPendencia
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
Method BIXNoSX() class BIXPendencia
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
Method BIXNoSXTable() class BIXPendencia 
    Local aFields   := {}  
    Local aIndexes := {}  
             
	aAdd( aFields, {"HOC_EMPRES"   	, "C", 32, 0, UK} ) //Empresa
	aAdd( aFields, {"HOC_ESTABL"   	, "C", 32, 0, UK} ) //Estabelecimento
	aAdd( aFields, {"HOC_UNDNEG"   	, "C", 32, 0, UK} ) //Unidade de Negócio 
	aAdd( aFields, {"HOC_TIPTRA"   	, "C", 32, 0, UK} )	//Tipo de Transporte  
	aAdd( aFields, {"HOC_SERTRA"   	, "C", 32, 0, UK} ) //Serviço de Transporte		
	aAdd( aFields, {"HOC_TIPOCO"   	, "C", 32, 0, UK} ) //Tipo de Ocorrência	
	aAdd( aFields, {"HOC_TIPPEN"   	, "C", 32, 0, UK} ) //Tipo de Pendência	
	aAdd( aFields, {"HOC_VEICLO"   	, "C", 32, 0, FK, "DA3"} ) //Veículo
	aAdd( aFields, {"HOC_ROTA"   	, "C", 32, 0, FK, "DA8"} ) //Rota	
	aAdd( aFields, {"HOC_REGTRA"   	, "C", 32, 0, FK, "DUY"} ) //Região Transporte Origem
	aAdd( aFields, {"HOC_REGDES"   	, "C", 32, 0, UK} ) //Região Transporte Destino
	aAdd( aFields, {"HOC_VIAGEM"   	, "C", 32, 0, FK, "DTQ"} ) //Viagem

	aAdd( aFields, {"HOC_DATA"   	, "D", 08, 0} ) 
	aAdd( aFields, {"HOC_VOLUME"   	, "N", 18, 4} ) 
	aAdd( aFields, {"HOC_PESO"   	, "N", 18, 4} ) 
	aAdd( aFields, {"HOC_QTDOCO"   	, "N", 04, 0} )

	aAdd( aIndexes, {"HOC_ISTCIA", "HOC_LINPRO", "HOC_FILIAL"} )  
Return { aFields, aIndexes }
   
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPendencia
Apresenta informações das mercadorias transportadas nas viagens que 
tiveram ocorrências que geraram pendências ou indenização.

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
Method BIXPendencia(aParam) class BIXPendencia
	Self:BIXProcess( aParam, Nil, "HOC" )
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
Method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXPendencia    
    Local aAlias	:= {} 
    Local aAliasOf	:= {}  
    	 
   	Private cTemp	:= GetNextAlias()

	//-------------------------------------------------------------------
	// Cria a área de trabalho temporária. 
	//------------------------------------------------------------------- 	  	  	 
	BIXMainFlow( cTemp, cDataDe, cDataAte )

	//-------------------------------------------------------------------
	// Define a regra de validação de integridade referencial. 
	//-------------------------------------------------------------------    
	aAdd( aAlias, { "DA3" , 1 , {"(cTemp)->DTR_CODVEI" }  	, "HHZ", {"DA3_COD" }	, .T. } ) //Veículo 	
	aAdd( aAlias, { "DA8" , 1 , {"(cTemp)->DTQ_ROTA" }  	, "HGI"  , {"DA8_COD"}	, .T. } ) //Rota
	aAdd( aAlias, { "DUY" , 1 , {"(cTemp)->DA8_CDRORI" }  	, "HO0", {"DUY_GRPVEN"}	, .T. } ) //Região Transporte Origem
	aAdd( aAlias, { "DTQ" , 1 , {"(cTemp)->DTQ_VIAGEM" }  	, "HO7", {"DTQ_VIAGEM" }, .T. } ) //Viagem 
	aAdd( aAliasOf, { "DUY" , 1 , {"(cTemp)->DUD_CDRDES" }  , ID_MSGREGTDE, {"HOC_REGDES"}	, .T. } ) //Região Transporte Destino
	
	//-------------------------------------------------------------------
	// Itera por todos os registros do fluxo principal. 
	//-------------------------------------------------------------------  
 	While ! (cTemp)->( Eof() ) 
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
		(cAlias)->HOC_TIPTRA  	:= (cTemp)->DTQ_TIPTRA  
   		(cAlias)->HOC_SERTRA  	:= (cTemp)->DUA_SERTMS 
   		(cAlias)->HOC_TIPOCO  	:= (cTemp)->DT2_TIPOCO 
    	(cAlias)->HOC_TIPPEN  	:= (cTemp)->DT2_TIPPND  
    		  		
   		//-------------------------------------------------------------------
		// Grava o Volume, Peso e Qtd Ocorrências. 
		//-------------------------------------------------------------------   			
 		(cAlias)->HOC_VOLUME  	:= (cTemp)->DUA_QTDOCO
  		(cAlias)->HOC_PESO  	:= (cTemp)->DUA_PESOCO
   		(cAlias)->HOC_QTDOCO  	:= 1
   		  	 
   	 	//-------------------------------------------------------------------
		// Grava os campos data. 
		//------------------------------------------------------------------- 	
   		(cAlias)->HOC_DATA   	:= (cTemp)->DUA_DATOCO        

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
No fluxo principal serão considerados todos os registros da tabela DUA 
(Registro de Ocorrência) da filial corrente que, quando realizada a 
relação entre os campos DUA_CODOCO (Código da Ocorrência) e o campo 
DT2_CODOCO através do índice 1 da tabela DT2(Tabela de Ocorrências), 
o conteúdo do campo DT2_TIPOCO for igual a "06" (Pendência) ou "09" 
(Indenização) e o conteúdo do campo DT2_TIPPND for igual a "01" (Falta), 
"02" (Avaria) ou "03" (Sobra).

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
	cFlow += " 		DUA.DUA_FILORI," 
	cFlow += " 		DUA.DUA_VIAGEM," 
	cFlow += " 		DUA.DUA_SERTMS,"
	cFlow += " 		DUA.DUA_DATOCO,"
	cFlow += " 		DUA.DUA_QTDOCO," 
	cFlow += " 		DUA.DUA_PESOCO," 
	cFlow += " 		DT2.DT2_TIPOCO," 
	cFlow += " 		DT2.DT2_TIPPND," 
	cFlow += " 		("
	cFlow += " 			SELECT "
	cFlow += " 				DTR.DTR_CODVEI " 
	cFlow += " 			FROM " + RetSQLName("DTR") + " DTR "
	cFlow += " 			WHERE" 
	cFlow += "				DTR.DTR_FILIAL = '" + xFilial("DTR") + "'"
	cFlow += "				AND" 
	cFlow += " 				DTR.DTR_FILORI = DUA.DUA_FILORI"
	cFlow += " 				AND"
	cFlow += " 				DTR.DTR_VIAGEM = DUA.DUA_VIAGEM"
	cFlow += " 				AND"
	cFlow += " 				DTR.D_E_L_E_T_ = ''"
	cFlow += " 		) DTR_CODVEI,"
	cFlow += " 		("
	cFlow += " 			SELECT "
	cFlow += " 		   		DTQ.DTQ_TIPTRA" 
	cFlow += " 			FROM " + RetSQLName("DTQ") + " DTQ "
	cFlow += " 			WHERE" 
	cFlow += "				DTQ.DTQ_FILIAL = '" + xFilial("DTQ") + "'"
	cFlow += "				AND" 
	cFlow += " 				DTQ.DTQ_FILORI = DUA.DUA_FILORI"
	cFlow += " 				AND"
	cFlow += " 				DTQ.DTQ_VIAGEM = DUA.DUA_VIAGEM"
	cFlow += " 				AND"
	cFlow += " 				DTQ.D_E_L_E_T_ = ''"
	cFlow += " 		) DTQ_TIPTRA,"
	cFlow += " 		("
	cFlow += " 			SELECT "
	cFlow += " 		   		DTQ.DTQ_ROTA"  
	cFlow += " 			FROM " + RetSQLName("DTQ") + " DTQ "
	cFlow += " 			WHERE" 
	cFlow += "				DTQ.DTQ_FILIAL = '" + xFilial("DTQ") + "'"
	cFlow += "				AND" 
	cFlow += " 				DTQ.DTQ_FILORI = DUA.DUA_FILORI"
	cFlow += " 				AND"
	cFlow += " 				DTQ.DTQ_VIAGEM = DUA.DUA_VIAGEM"
	cFlow += " 				AND"
	cFlow += " 				DTQ.D_E_L_E_T_ = ''"
	cFlow += " 		) DTQ_ROTA,"
	cFlow += " 		("
	cFlow += " 			SELECT "
	cFlow += " 		   		DTQ.DTQ_VIAGEM  "  
	cFlow += " 			FROM " + RetSQLName("DTQ") + " DTQ "
	cFlow += " 			WHERE" 
	cFlow += "				DTQ.DTQ_FILIAL = '" + xFilial("DTQ") + "'"
	cFlow += "				AND" 
	cFlow += " 				DTQ.DTQ_FILORI = DUA.DUA_FILORI"
	cFlow += " 				AND"
	cFlow += " 				DTQ.DTQ_VIAGEM = DUA.DUA_VIAGEM"
	cFlow += " 				AND"
	cFlow += " 				DTQ.D_E_L_E_T_ = ''"
	cFlow += " 		) DTQ_VIAGEM,"
	cFlow += " 		("
	cFlow += " 			SELECT "
	cFlow += " 		   		DUD.DUD_CDRDES"  
	cFlow += " 			FROM " + RetSQLName("DUD") + " DUD "
	cFlow += " 			WHERE  
	cFlow += "				DUD.DUD_FILIAL = '" + xFilial("DUD") + "'"
	cFlow += "				AND" 
	cFlow += " 				DUD.DUD_FILORI = DUA.DUA_FILORI"
	cFlow += " 				AND"
	cFlow += " 				DUD.DUD_VIAGEM = DUA.DUA_VIAGEM"
	cFlow += " 				AND"
	cFlow += " 				DUD.DUD_DOC = DUA.DUA_DOC"
	cFlow += " 				AND"
	cFlow += " 				DUD.D_E_L_E_T_ = ''"
	cFlow += " 		) DUD_CDRDES,"
	cFlow += " 		("
	cFlow += " 			SELECT "
	cFlow += " 		   		DA8.DA8_CDRORI"
	cFlow += " 			FROM " + RetSQLName("DA8") + " DA8 "
	cFlow += " 			LEFT JOIN " + RetSQLName("DTQ") + " DTQ "
	cFlow += " 			ON"   
	cFlow += "				DA8.DA8_FILIAL = '" + xFilial("DA8") + "'"
	cFlow += "				AND" 
	cFlow += " 				DA8.DA8_COD = DTQ.DTQ_ROTA"
	cFlow += " 				AND"
	cFlow += " 				DA8.D_E_L_E_T_ = ''"
	cFlow += " 			WHERE" 
	cFlow += "				DTQ.DTQ_FILIAL = '" + xFilial("DTQ") + "'"
	cFlow += "				AND" 
	cFlow += " 				DTQ.DTQ_FILORI = DUA.DUA_FILORI"
	cFlow += " 				AND"
	cFlow += " 				DTQ.DTQ_VIAGEM = DUA.DUA_VIAGEM"
	cFlow += " 				AND"
	cFlow += " 				DTQ.D_E_L_E_T_ = ''"
	cFlow += " 		) DA8_CDRORI"  
	cFlow += " FROM " 
	cFlow +=		RetSQLName("DUA") + " DUA, " 
	cFlow +=		RetSQLName("DT2") + " DT2 " 	
	cFlow += " WHERE " 
	cFlow += "		DUA.DUA_FILIAL = '" + xFilial("DUA") + "'"
	cFlow += "		AND" 
	cFlow += "		DT2.DT2_FILIAL = '" + xFilial("DT2") + "'"
	cFlow += "		AND"   
	cFlow += "		DUA.DUA_CODOCO = DT2.DT2_CODOCO" 
	cFlow += "		AND" 
	cFlow += "		DT2.DT2_TIPOCO IN('06','09')" 
	cFlow += "		AND"
	cFlow += "		DT2.DT2_TIPPND IN('01','02','03')"    
	cFlow += "		AND"         
	cFlow += "		DUA.DUA_DATOCO BETWEEN '" + cDataDe + "' AND '" + cDataAte + "'"              
	cFlow += "		AND" 
	cFlow += "		DUA.D_E_L_E_T_ = ''" 
	cFlow += "		AND" 
	cFlow += "		DT2.D_E_L_E_T_ = ''"   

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
	TcSetField( cTemp, "DUA_DATOCO", "D", 8, 0 ) 
Return Nil