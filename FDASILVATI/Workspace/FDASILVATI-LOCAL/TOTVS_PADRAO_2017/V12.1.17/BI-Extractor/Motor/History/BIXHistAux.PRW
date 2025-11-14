#include "BIXDEFS.CH"
#include "BIXHISTORY.CH"      
 
 //-------------------------------------------------------------------
/*/{Protheus.doc} BIXHistCond
Identifica se pode ser executa extração condicional para um entidade .                                          

@param cEntity 	Fato ou dimensão analisada.    
@param cTable 	Tabela origem da entidade no ERP.   
@param nType 	Tipo de extração.   

@return lConditional 	Identifica se pode ser realizada extração condicional.  

@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------   
Function BIXHistCond( cEntity, cTable, nType ) 
	Local aDimension 	:= BIXGetDimensao() 
	Local nEntity		:= 0
	Local lConditional	:= .F.
	
	Default cEntity		:= ""
	Default nType		:= COMPLETE
	
	//-------------------------------------------------------------------
	// Identifica se a extração é condicional. 
	//-------------------------------------------------------------------
	lConditional := ( nType == CONDITIONAL )
	
	If ( lConditional )
		//-------------------------------------------------------------------
		// Identifica se a entidade é uma dimensão. 
		//-------------------------------------------------------------------
		lConditional	:= ( aScan( aDimension, {|x| x[1] == AllTrim( cEntity ) } )  > 0 )   
		
		If ( lConditional )
			//-------------------------------------------------------------------
			// Identifica se o fluxo principal é diferente de SX5 ou BIX. 
			//-------------------------------------------------------------------
			lConditional := ! ( cTable $ "SX5|BIX" )
		EndIf 
	EndIf 
Return lConditional  

       
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXHistChange
Retorna a maior data entre inclusão e alteração do log de registros
para um determinado registro do alias gerado pela função BIXGetLog
posicionado no momento da execução da função.                                          

@param cTable Tabela que será analisada.    

@return cUpdate Data da última alteração do registro.  

@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------   
Function BIXHistChange( cTable ) 
	Local cUpdate		:= ""
	Local nLog			:=  BIXHistCfg( cTable )  
	
	//-------------------------------------------------------------------
	// Log de alteração. 
	//-------------------------------------------------------------------
	If ( nLog == LOG_INSERT + LOG_UPDATE .Or. nLog == LOG_UPDATE ) 
		cUpdate := FWLeUserlg( "TRB_UPDATE", 2)	
	EndIf	   		 

	//-------------------------------------------------------------------
	// Log de inclusão. 
	//-------------------------------------------------------------------
	If ( nLog == LOG_INSERT + LOG_UPDATE .Or. nLog == LOG_INSERT ) 
		If ( Empty( cUpdate ) )
			cUpdate := FWLeUserlg( "TRB_INSERT" , 2)	
		EndIf
	EndIf
Return cUpdate  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXHistRecno  
Retorna o recno do registro posicionado. 

@param cTemp 	Alias gerado pela função BIXGetLog. 

@return cRecno 	Chave de alteração registro. 

@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------   
Function BIXHistRecno( cTemp ) 
	Local cRecno := ""
	
	cRecno += AllTrim( cBIStr( ( cTemp )->R_E_C_N_O_ ) ) 
Return cRecno

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXHistCfg  
Retorna os logs configurados para uma determinada tabela, podendo tra
tar qualquer configuração de log.

@param cTable Tabela que será analisada. 
     
@return nLog Indica qual log de registro foi configurado. 

@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------   
Function BIXHistCfg( cTable )  
	Local aArea			:= GetArea()
   	Local cInsertLog	:= BIXLGIField( cTable, "USERLGI" )      
   	Local cUpdateLog	:= BIXLGIField( cTable, "USERLGA" )  	
	Local nLog			:= LOG_NONE
   	Local lUpdateLog	:= .F. 
   	Local lInsertLog	:= .F. 
   	
   	Default cTable	:= ""
   	
	DBSelectArea( cTable ) 	
	
	//-------------------------------------------------------------------
	// Localiza os campos do log de registro. 
	//-------------------------------------------------------------------
   	lInsertLog := ( cTable )->( FieldPos( cInsertLog ) ) > 0
   	lUpdateLog := ( cTable )->( FieldPos( cUpdateLog ) ) > 0  
   	
	//-------------------------------------------------------------------
	// Identifica se os logs estão configurados. 
	//-------------------------------------------------------------------	       
    If ( lInsertLog .And. lUpdateLog  ) 
		nLog := LOG_INSERT + LOG_UPDATE
    ElseIf ( lUpdateLog )
      	nLog := LOG_UPDATE
    ElseIf ( lInsertLog )  
      	nLog := LOG_INSERT     
    EndIf 
	
	RestArea( aArea )
Return nLog


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXHistLog   
Retorna todos os logs de registro de uma determinada tabela ordenado
pelo R_E_C_N_O_ em ordem decrescente. Desta forma, caso tenha ocorri
do uma inclusão, não é necessário iterar por todos os registros. 

@param cTable, caracter, Tabela que será analisada. 
    
@return cTemp Alias aberto da lista de logs de registro.  

@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
Function BIXHistLog( cTable, nLog )
	Local cTemp			:= GetNextAlias() 
   	Local cInsertLog	:= BIXLGIField( cTable, "USERLGI" )      
   	Local cUpdateLog	:= BIXLGIField( cTable, "USERLGA" )
	
	Default cTable	:= ""
	Default nLog	:= BIXHistCfg( cTable, .T. )

	//-------------------------------------------------------------------
	// Monta a pesquisa para registros com log. 
	//-------------------------------------------------------------------
    If ! ( nLog == 0 )       
    	cQuery := " SELECT " 
    	
    	//-------------------------------------------------------------------
		// Verifica quais os campos de log. 
		//-------------------------------------------------------------------
    	Do Case
	   		Case ( nLog == LOG_INSERT + LOG_UPDATE )
				cQuery += cInsertLog + " TRB_INSERT , "
				cQuery += cUpdateLog + " TRB_UPDATE, R_E_C_N_O_ "
	   		Case ( nLog == LOG_INSERT )
				cQuery += cInsertLog + " TRB_INSERT , R_E_C_N_O_ "
	   		Case ( nLog == LOG_UPDATE )
				cQuery += cUpdateLog + " TRB_UPDATE , R_E_C_N_O_ "
	   	EndCase

    	cQuery += " FROM " + RetSqlName( cTable ) 
      	cQuery += " WHERE "
      
      	//-------------------------------------------------------------------
		// Verifica o conteúdo do log. 
		//-------------------------------------------------------------------
      	Do Case
	   		Case ( nLog == LOG_INSERT + LOG_UPDATE )
				cQuery += "(" + cInsertLog + " <> '' OR "	
	      		cQuery += cUpdateLog + " <> '') " 
	   		Case ( nLog == LOG_INSERT )
				cQuery += cInsertLog + " <> '' "	
	   		Case ( nLog == LOG_UPDATE )
				cQuery += cUpdateLog + " <> '' "		
	   	EndCase

		cQuery += " AND D_E_L_E_T_ = ' ' "      	     
      	cQuery += " ORDER BY R_E_C_N_O_ DESC" 

	 	DBUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cTemp, .T., .F. )
 	EndIf  	      	 
Return cTemp

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXGetFile  
Retorna o nome do arquivo físico de uma tabela do Protheus. Quando for 
informada uma tabela que não faz parte do dicionário do Protheus, será
retornada entidade da Fluig Smart Data concaternada com o grupo de em_
presa corrente. 

@param cTable, caracter, Alias de uma tabela do Protheus. 
@param cEntity, caracter, Entidade em processamento.   
@return cFile, Nome do arquivo no banco de dados.

@author  Valdiney V GOMES
@since   29/02/2015
/*/
//-------------------------------------------------------------------
Function BIXGetFile( cTable, cEntity )
	Local cGroup	:= PadR( FWGrpCompany(), 2 )
	Local cFile 	:= ""
	
	Default cTable	:= ""
	Default cEntity	:= ""
	
	//-------------------------------------------------------------------
	// Identifica se é uma tabela do Protheus.  
	//-------------------------------------------------------------------
	If ( ! cTable == "BIX" .And. AliasInDic( cTable ) )
		//-------------------------------------------------------------------
		// Retorna o nome do arquivo do alias.  
		//-------------------------------------------------------------------		
		SX2->( DBSetOrder(1) )
		
		If ( SX2->( MSSeek( cTable ) ) )
			cFile := AllTrim( SX2->X2_ARQUIVO )		
		EndIf	
	Else
		//-------------------------------------------------------------------
		// Retorna o próprio alias da entidade.  
		//-------------------------------------------------------------------	
		If ( cEntity == "HK2" )
			cFile := PadR( cEntity, 6, "0" ) 
		Else
			cFile := PadR( cEntity + cGroup, 6, "0" )
		EndIf			
	EndIf 
Return cFile 