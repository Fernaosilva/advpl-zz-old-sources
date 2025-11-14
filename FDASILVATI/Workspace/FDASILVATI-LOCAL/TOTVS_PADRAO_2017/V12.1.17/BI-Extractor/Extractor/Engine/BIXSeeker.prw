#INCLUDE "PROTHEUS.CH"
#INCLUDE "BIXSEEKER.CH"
#INCLUDE "BIXDEFS.CH"

#DEFINE LOOKUP 	1
#DEFINE FILIAL 	2
#DEFINE SK 		3
#DEFINE BK 		4
#DEFINE UNIFIER	5

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSeeker  
Representa os lookups de uma entidade. Realiza a validação de integridade
por meio da pesquisa em uma entidade da Fluig Smart Data. Todas as pesquisas
são mantidas em memória, minimizando a necessidade de acesso constante ao 
banco de dados. 

@author  Valdiney V GOMES
@since   17/01/2017
/*/
//------------------------------------------------------------------- 
Class BIXSeeker
	Data oSeeker
	Data aLookup
 
	Method New( oModel )  CONSTRUCTOR
	Method Build( oEntity ) CONSTRUCTOR 
	Method Seek( cLookup, aKey ) 
	Method SeekDB( aKey, cLookup, _cFilial, cSK, aBK, lUnified ) 
	Method Destroy( ) 	
EndClass

//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Método contrutor.

@param oModel, objeto, Modelo de dados.
@Return Self, Instância da Classe.   

@author  Valdiney V GOMES
@since   17/01/2017
/*/
//------------------------------------------------------------------- 
Method New( oModel ) class BIXSeeker
	::oSeeker := THashMap():New()	 
	::aLookup := {}

	Default oModel := nil

	If ! ( Empty( oModel ) )
		::aLookup := oModel:GetLookup()
	EndIf
Return Self

//-------------------------------------------------------------------
/*/{Protheus.doc} Build  
Método contrutor.
 
@param oEntity, objeto, Objeto de uma entidade.
@Return Self, Instância da Classe.   

@author  Valdiney V GOMES
@since   16/01/2017
/*/
//------------------------------------------------------------------- 
Method Build( oEntity ) Class BIXSeeker
	Local oModel	:= nil
	
	Default oEntity	:= nil 
	
	If ! ( Empty( oEntity ) )
		oModel	:= oEntity:GetModel()

		::New( oModel )
	EndIf 
Return Self

//-------------------------------------------------------------------
/*/{Protheus.doc} Seek
Pesquisa uma chave em um lookup. 

@param cLookup, caracter, Lookup a ser pesquisado. 
@param aKey, array, Chave a ser pesquisada no lookup. 
@return cKey, Chave encontrada. 

@author  Valdiney V GOMES
@since   17/01/2017
/*/
//------------------------------------------------------------------- 
Method Seek( cLookup, aKey ) class BIXSeeker
	Local aBK		:= {}
	Local cKey		:= ""
	Local cEntity	:= ""
	Local _cFilial	:= ""
	Local cSK		:= ""
	Local nLookup	:= 0
	Local lUnified	:= .F.

	Default cLookup := ""
	Default aKey	:= {}
	
	nLookup := AScan( ::aLookup, { | x | x[LOOKUP] == cLookup } ) 
	
	If ! ( Empty( nLookup ) )	
		//-------------------------------------------------------------------
		// Procura pelo lookup em memória.
		//-------------------------------------------------------------------			
		If ! ( ::oSeeker:Get( cLookup + "|" + cBIConcatWSep( "|", aKey ), @cKey ) )	
			//-------------------------------------------------------------------
			// Conecta na Fluig Smart Data.
			//-------------------------------------------------------------------				
			If ! ( Empty( BIXBELinkFSD() ) )	
				//-------------------------------------------------------------------
				// Recupera os atributos do lookup.
				//-------------------------------------------------------------------				
				_cFilial	:= ::aLookup[nLookup][FILIAL]
				cEntity		:= ::aLookup[nLookup][LOOKUP]
				cSK			:= ::aLookup[nLookup][SK]
				aBK			:= ::aLookup[nLookup][BK]
				lUnified	:= ::aLookup[nLookup][UNIFIER]

				//-------------------------------------------------------------------
				// Procura pelo lookup na Fluig Smart Data.
				//-------------------------------------------------------------------
				cKey := ::SeekDB( aKey, cEntity, _cFilial, cSK, aBK, lUnified )
			
				//-------------------------------------------------------------------
				// Mantém a pesquisa em memmória
				//-------------------------------------------------------------------	
				::oSeeker:Set( cLookup + "|" + cBIConcatWSep( "|", aKey ), cKey )

				//-------------------------------------------------------------------
				// Desconecta na Fluig Smart Data.
				//-------------------------------------------------------------------					
				BIXBEUnlinkFSD()
			EndIf				
		EndIf 		
	EndIf
	
	//-------------------------------------------------------------------
	// Lança uma excessão quando um lookup não é encontrado.
	//-------------------------------------------------------------------		
	If ( Empty( cKey ) )
		UserException ( STR0001 + cLookup + STR0002 ) //"O lookup "###" não foi encontrado!"
	EndIf 
Return cKey

//-------------------------------------------------------------------
/*/{Protheus.doc} SeekDB
Pesquisa uma chave na tabela do lookup na Fluig Smart Data. 

@param aKey, array, Chave a ser pesquisada no lookup.
@param cLookup, caracter, Lookup a ser pesquisado. 
@param _cFilial, caracter, Filial no qual o dado será pesquisado.  
@param cSK, caracter, Campo no qual é armazenada a surrogate key. 
@param aBK, caracter, Campo no qual é armazenada a business key. 
@param lUnified, lógico, Identifica se a chave é consolidada. 
@return cKey, Chave encontrada. 

@author  Valdiney V GOMES
@since   17/01/2017
/*/
//------------------------------------------------------------------- 
Method SeekDB( aKey, cLookup, _cFilial, cSK, aBK, lUnified ) class BIXSeeker
	Local oKey		:= nil
	Local cTemp		:= ""
	Local cDML		:= ""
	Local cKey		:= ""
	Local nKey		:= 0
	
	Default aKey		:= {}
	Default aBK			:= {}
	Default cSK			:= ""	
	Default cLookup		:= ""
	Default _cFilial 	:= ""
	Default lUnified 	:= .F.

	//-------------------------------------------------------------------
	// Monta o DML para pesquisa no lookup.
	//-------------------------------------------------------------------					
	cDML := " SELECT " + cSK			
	cDML += " FROM 	 " + cLookup
	cDML += " WHERE  " + cLookup + "_ISTCIA = '" + BIXBEInstancia() + "'"		

	If ! ( lUnified )
		cDML += " AND " + cLookup + "_GRPEMP = '" + cEmpAnt + "'" 
		cDML += " AND " + cLookup + "_FILIAL = '" + _cFilial + "'"	
	EndIf

	For nKey := 1 To Len( aBK )
		cDML += " AND " 
		cDML +=   aBK[nKey] + " = '" + If( Len( aKey ) >= nKey, AllTrim( aKey[nKey] ), "" ) + "'"	
	Next nKey		

	//-------------------------------------------------------------------
	// Executa o DML.
	//-------------------------------------------------------------------
	DBUseArea( .T., "TOPCONN", TCGenQry( ,,cDML ), cTemp := GetNextAlias(), .T., .F. ) 	

	//-------------------------------------------------------------------
	// Recupera a chave do lookup.
	//-------------------------------------------------------------------
	If ! ( ( cTemp )->( Eof() ) )
		cKey := ( cTemp )->&( cSK )
	Else
		oKey := BIXKey():New()
		cKey := oKey:GetKey( { LK_EMPTY } )  
		
		FreeObj( oKey )
	EndIf
					
	//-------------------------------------------------------------------
	// Fecha a área temporária.
	//-------------------------------------------------------------------
	( cTemp )->( DBCloseArea() )
Return cKey

//-------------------------------------------------------------------
/*/{Protheus.doc} Destroy
Destroi o objeto e libera a memória alocada. 

@author  Valdiney V GOMES
@since   17/01/2017
/*/
//------------------------------------------------------------------- 
Method Destroy() class BIXSeeker
	aSize( ::aLookup, 0 )
	HMClean( ::oSeeker )
	
	::aLookup 	:= nil
	::oSeeker 	:= nil
Return