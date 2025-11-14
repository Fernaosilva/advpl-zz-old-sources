#include "BIXDefs.ch"
#include "BIXBASEEXTRACTOR.CH"


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXBEEmpty
Insere o registro INDEFINIDO, FORMULA e COMPARTILHADO em um dimensão. 

@param cEntity			Dimensão na qual o registro INDEFINIDO, FORMULA e COMPARTILHADO será inserido.
@param cPrimaryKey	Chave primária da origem da dimensão. 	
@param aFields			Lista de campos da dimensão
					
@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
Function BIXBEEmpty( cEntity, cPrimaryKey, aFields )
	Local aFieldsList		:= {}
   	Local aFieldsValue		:= {} 	
	Local aDimension		:= BIXGetDimensao()
	Local nDimension		:= 0 
	Local nField			:= 0
	Local nValue			:= 0
	Local nHandle			:= ""	
	Local cLock 			:= BIXLock( "EMPTY", cEntity, .F. )	
	Local cQuery 			:= ""
	Local lPeriod 			:= ( cEntity == "HK2" )
	
	Default cEntity 		:= ""
	Default cPrimaryKey 	:= ""
	Default aFields 		:= {}
	
	nDimension		:= aScan( aDimension, {|x| x[1] == AllTrim( cEntity ) } ) 
	
	If ( nDimension > 0 .And. ! lPeriod )
	   	//-------------------------------------------------------------------
		// Lock.
	   	//-------------------------------------------------------------------                              
		While ( ( nHandle := FCreate( cLock, 1 ) ) == -1 )
			Sleep( 5000 ) 
		EndDo 	
	
		//-------------------------------------------------------------------
		// Lista de campos.
		//-------------------------------------------------------------------
		For nField := 1 to len( aFields )
			aAdd( aFieldsList, aFields[nField, FIELD_NAME] ) 
		Next nField

		//-------------------------------------------------------------------
		// Remove os registros INDEFINIDO, FORMULA e COMPARTILHADO.
		//-------------------------------------------------------------------	
		BIXBEDelEmpty( cEntity )

		//-------------------------------------------------------------------
		// Insere o registro INDEFINIDO.
		//-------------------------------------------------------------------	
		BIXBEUndef( cEntity, cPrimaryKey, aFields, aFieldsValue )
		
		//-------------------------------------------------------------------
		// Insere o registro FORMULA.
		//-------------------------------------------------------------------
		BIXBEForm( cEntity, cPrimaryKey, aFields, aFieldsValue )
		
		//-------------------------------------------------------------------
		// Insere o registro COMPARTILHADO.
		//-------------------------------------------------------------------
		BIXBEShared( cEntity, cPrimaryKey, aFields, aFieldsValue )
		
		//-------------------------------------------------------------------
		// Lista de valores.
		//-------------------------------------------------------------------
		For nValue := 1 To Len( aFieldsValue )
			//-------------------------------------------------------------------
			// Formata a instrução.
			//-------------------------------------------------------------------
			cFields 	:= cBIConcatWSep( ",", aFieldsList )
	  		cValues 	:= cBIConcatWSep( ",", aFieldsValue[nValue] )		   		
	  		cQuery 	:= " INSERT INTO " + cEntity 
	  		cQuery 	+= " (" + cFields + ")"
			cQuery 	+= " VALUES (" + cValues + ")" 		
		
	       //--------------------------------------------------------------------
			// Executa a instrução. 
			//--------------------------------------------------------------------
  			If ( TCSQLExec( cQuery ) < 0 )
  				BIXSysOut("BIXBEEmpty", TCSQLError() )
  			EndIf 	
		Next nField
		
		//-------------------------------------------------------------------
		// Unlock.
	   	//------------------------------------------------------------------- 
		FClose( nHandle )  
		FErase( cLock )
	EndIf 
Return cQuery 

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXRemoveEmpty
Responsável pela limpeza do registro indefinido da tabela do Stage.

@param cEntity	 	Dimensão na qual os registros INDEFINIDO seão removidos. 
@return cQuery		Instrução SQL para remoção dos registros.

@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
Static Function BIXBEDelEmpty( cEntity )
   	Local cQuery		:= ""

   	Default cEntity	:= ""

	//-------------------------------------------------------------------	
	// Instrução de remoção de INDEFINIDO, FORMULA e COMPARTILHADO.. 
	//-------------------------------------------------------------------	
   	cQuery += " DELETE FROM " + cEntity
	cQuery += " WHERE "
	cQuery += 		cEntity + "_FILIAL = '__'" 
	cQuery += " AND "
	cQuery += "(" 
	cQuery +=  	cEntity + "_GRPEMP = '" + cEmpAnt + "'" 
	cQuery += " 	OR " 
	cQuery += 		cEntity + "_GRPEMP = 'INDEFINIDO'" 
	cQuery += " 	OR " 
	cQuery += 		cEntity + "_GRPEMP = 'FORMULA'" 
	cQuery += " 	OR " 
	cQuery +=    	cEntity + "_GRPEMP = 'COMPARTILH'" 
	cQuery += ")"				
	
	//-------------------------------------------------------------------	
	// Executa a instrução. 
	//-------------------------------------------------------------------			
	If ( TcSQLExec( cQuery ) < 0 )
		BIXSysOut("BIXBEDelEmpty", TCSQLError())
	EndIf
return cQuery
