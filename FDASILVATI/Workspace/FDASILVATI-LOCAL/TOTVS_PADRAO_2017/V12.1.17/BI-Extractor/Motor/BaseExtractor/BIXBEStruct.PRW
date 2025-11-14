#include "BIXDefs.ch"
#include "BIXBASEEXTRACTOR.CH"

#DEFINE FIELD_KEY		5    
#DEFINE FIELD_TRANSFORM	6    
#DEFINE FIELD_LINK		6  

Static aPrimaryKey  	:= {}

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXBECheck
Responsável pela verificação da tabela, ou seja, cria quando não existir
e caso contrário verifica pela sua estrutura
@param cTablename	Nome da tabela no Protheus
@param aFields		Definição dos campos da tabela
@param aIndexes		Definição dos índices da tabela

@protected
@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
function BIXBECheck( cTable, aFields, aIndexes )  
	Local oTable		:= TBITable():New( cTable, cTable ) 
	Local aKey			:= {}
	Local nField		:= 0  
	Local nIndex		:= 0  

	//-------------------------------------------------------------------
	// Habilita o log da TBITable. 
	//-------------------------------------------------------------------       
	oTable:bLogger( {|x| BIXSysOut("BIXEXTRACTOR", cTable + " " + x, INFO )} )

	//-------------------------------------------------------------------
	// Recupera os campos e os índices da tabela. 
	//-------------------------------------------------------------------
	If ( aFields == Nil )
	   	aFields := BIXBEFields( cTable ) 		
	EndIf

	If ( aIndexes == Nil )
		aIndexes := BIXBEIndex( cTable )
	EndIf
            
	//-------------------------------------------------------------------
	// Verifica a integridade da estrutura da tabela. 
	//-------------------------------------------------------------------  
 	If ( aFields == Nil .Or. Len( aFields ) == 0 )  
 		BIXSysOut( "BIXEXTRACTOR", cTable + STR0007, ERROR ) //" estrutura de campos não encontrada!" 
 		Return  
 	EndIf           
    
 	If ( aIndexes == Nil .Or. Len( aIndexes ) == 0 )
 		BIXSysOut( "BIXEXTRACTOR", cTable + STR0008, ERROR ) //" estrutura de índices não encontrada!"
 		Return 
 	EndIf

	//-------------------------------------------------------------------
	// Monta a estrutura de campos da tabela. 
	//-------------------------------------------------------------------
	For nField := 1 To Len( aFields )
 		oTable:addField( TBIField():New( aFields[nField][FIELD_NAME], aFields[nField][FIELD_TYPE], aFields[nField][FIELD_SIZE], aFields[nField][FIELD_DECIMAL] ))		
	Next nField    

	//-------------------------------------------------------------------
	// Monta a estrutura de índices da tabela. 
	//-------------------------------------------------------------------
	For nIndex := 1 To Len( aIndexes )  
		If ( ValType( aIndexes[nIndex] ) == "C" ) 
			aKey := aBIToken( aIndexes[nIndex], "+", .F. )  
		Else
			aKey := aIndexes[nIndex]	
		EndIf 

		oTable:addIndex(TBIIndex():New( cTable + cBIStr(nIndex), aKey, .F.) )  
	Next nIndex
 
	//-------------------------------------------------------------------
	// Cria/Atualiza a tabela no banco. 
	//-------------------------------------------------------------------	             
	oTable:ChkStruct( .F., .F., .T., .T., .T. )
Return Nil

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXBEFields
Recupera os campos de uma tabela da Fluig Smart Data. 

@param cTable, caracter, Nome da tabela. 
@return aField, Campos da tabela no formato { NOME, TIPO, TAMANHO, DECIMAL }

@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
function BIXBEFields( cTable )
	Local aField 		:= {}
	Local aNoSXStruct	:= {}
	Local lNoSX			:= .F.

	Default cTable 	:= ""

	//-------------------------------------------------------------------
	// Recupera o modelo de dados. 
	//------------------------------------------------------------------- 
	aNoSXStruct := BIXBENSXStruct( cTable ) 

	//-------------------------------------------------------------------
	// Identifica a origem do modelo de dados. 
	//------------------------------------------------------------------- 
	If ( ! Empty( aNoSXStruct ) )
		lNoSX := ! Empty( aNoSXStruct[1] )
	EndIf 
	
	If( lNoSX )
	   	//-------------------------------------------------------------------
		// Recupera os campos da tabela NoSX. 
		//------------------------------------------------------------------- 	 
	 	If cTable $ 'HJ4|HK2|HJ1'
			aField	:= BIXBENSXField( aNoSXStruct[1], cTable, .F. )
		Else
			aField	:= BIXBENSXField( aNoSXStruct[1], cTable )		
		EndIf
	 	
	Else
		DBSelectArea("SX3")
		SX3->( DBSetOrder(1) )
	
		//-------------------------------------------------------------------
		// Procura pela tabela no dicionário de dados. 
		//------------------------------------------------------------------- 
		If ( SX3->( DBSeek( cTable ) ) )
			While ( ! SX3->( EoF() ) .And. SX3->X3_ARQUIVO == cTable )
				//-------------------------------------------------------------------
		   		// Recupera os campos da tabela.  
				//------------------------------------------------------------------- 			
				aAdd( aField, { AllTrim( SX3->X3_CAMPO ), SX3->X3_TIPO, SX3->X3_TAMANHO, SX3->X3_DECIMAL } )
				SX3->( DBSkip() )
			EndDo 
		EndIf 	
	EndIf
return aField

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXBEIndex
Recupera os indexes de uma tabela da Fluig Smart Data. 

@param cTable, caracter, Nome da tabela
@return aIndex,	Indexes da tabela. 

@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
function BIXBEIndex( cTable )
	Local aIndex 		:= {}
	Local aNoSXStruct 	:= {}
	Local lNoSX			:= .F. 

	Default cTable 	:= ""

	//-------------------------------------------------------------------
	// Recupera o modelo de dados. 
	//------------------------------------------------------------------- 
	aNoSXStruct := BIXBENSXStruct( cTable ) 

	//-------------------------------------------------------------------
	// Identifica a origem do modelo de dados. 
	//------------------------------------------------------------------- 
	If ( ! Empty( aNoSXStruct ) )
		lNoSX := ! Empty( aNoSXStruct[2] )
	EndIf 
	
	If( lNoSX )
	   	//-------------------------------------------------------------------
		// Recupera os indexes da tabela. 
		//------------------------------------------------------------------- 	 
	 	aIndex	:= BIXBENSXIndex( aNoSXStruct[2] )  	
	Else
		DBSelectArea( "SIX" )
		SIX->( DBSetOrder( 1 ) )
	
		//-------------------------------------------------------------------
		// Procura pela tabela no dicionário de dados. 
		//------------------------------------------------------------------- 
		If ( SIX->( DBSeek( cTable ) ) )
			While ( ! SIX->( EoF() ) .And. SIX->INDICE == cTable )
				//-------------------------------------------------------------------
		   		// Recupera os indexes da tabela.  
				//------------------------------------------------------------------- 
				aAdd( aIndex, AllTrim(SIX->CHAVE) )
				SIX->( dbSkip() )
			EndDo
		EndIf	
	EndIf
return aIndex

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXBEX2Unico
Recupera o campo chave primária (Primary Key - PK)
@param cSXTablename	Nome da tabela no SX
@param lFunction 	Define se adiciona funções na expressão

@protected
@author  Márcia Junko
@version P12 
@since   03/07/2015
@return cReturn		Retorna a chave única cadastrada
/*/
//-------------------------------------------------------------------
function BIXBEX2Unico(cSXTablename, lFunction)
  	Local cReturn := ""
  	Local nInd
  	Local aAux
  	Local cAux
	Local nPos 	  := 0
	
  	Default lFunction := .F.

	If (nPos := Ascan(aPrimaryKey, {|x| x[1] == cSXTablename } ) ) == 0

	  	if cSXTablename != "SX5"
	    	dbSelectArea("SX2")
	    	SX2->( dbSetOrder(1) )
	
	    	If SX2->( dbSeek(cSXTablename) )
	      		cReturn := AllTrim(SX2->X2_UNICO)
	
				// Tratamento caso o campo X2_UNICO não esteja preenchido, busca do SIX
	      		If Empty(cReturn)
	        		dbSelectArea("SIX")
	        		SIX->( dbSetOrder(1) )
	        		If SIX->( dbSeek(cSXTablename) )
	          			cReturn := AllTrim(SIX->CHAVE)
	        		EndIf
	      		EndIf
	
	      		If !lFunction
					// verifica a existência de alguma função na chave primária
	        		If at("(", cReturn) > 0 .AND. at(")", cReturn) > 0
	          			aAux := aBIToken(cReturn, '+')
	          			cReturn := ""
	          			For nInd := 1 to len(aAux)
	            			cAux := aAux[nInd]
	            			If at("(", cAux) > 0 .AND. at(")", cAux) > 0
	              				cAux := substr( cAux, at("(", cAux) + 1 )
	
	              				If at(",", cAux) > 0
	                				cAux := substr( cAux, 0, at(",", cAux) - 1 )
	              				Else
	                				cAux := substr( cAux, 0, at(")", cAux) - 1 )
	              				EndIf
	            			EndIf
	            			cReturn += '+' + cAux
	          			Next
	          			cReturn := subStr(cReturn, 2)
	        		EndIf
	      		EndIf
	    	EndIf
	  	Else
	    	cReturn := "X5_FILIAL+X5_CHAVE"
	  	EndIf
		Aadd(aPrimaryKey, {cSXTablename, cReturn})
	Else
		cReturn := aPrimaryKey[nPos][2]
	EndIF
return cReturn

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXBESxUnq
Retorna a lista de campos que fazem parte da chave única da tabela, 
os campos incluídos nesta lista são os campo que era incluídos no X2_UNICO. 

@param 	paFields 	Lista com a estrutura de campos da tabela. 
@return	aUnq   		Lista com os campos que fazem parte da chave única.  

@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------   
Function BIXBESxUnq( paFields )
	Local nField 		:= 1 
	Local aUnq			:= {}
	
	Default paFields 	:= {}
	
	For nField := 1 To Len( paFields )
		If ( Len( paFields[ nField ] ) >= FIELD_KEY )  
			If ( paFields[ nField ][FIELD_KEY] == UK  )
				If ( Len( paFields[ nField ] ) >= FIELD_TRANSFORM ) 
		     		aAdd( aUnq, paFields[ nField ][FIELD_TRANSFORM] ) 
		     	Else
		     		aAdd( aUnq, paFields[ nField ][FIELD_NAME] ) 
		  		EndIf
		  	ElseIf( paFields[ nField ][FIELD_KEY] == FK )
		  		aAdd( aUnq, paFields[ nField ][FIELD_NAME] ) 	
		 	EndIf 
		EndIf 	
	Next nField
Return aUnq

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXBESxFK
Retorna a lista de campos no formato {CAMPO_DESTINO, TABEL_ORIGEM} que 
fazem parte da chave estrangeira da tabela.                   

@param 	paFields 	Lista com a estrutura de campos da tabela.
@return	aFk  		Lista com os campos que fazem parte da chave estrangeira.  

@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------   
Function BIXBESxFK( paFields )
	Local nField 	:= 1 
	Local aFk		:= {}

	Default paFields 	:= {}

	For nField := 1 To Len( paFields )
		If ( Len( paFields[ nField ] ) >= FIELD_KEY )  
			If ( paFields[ nField ][FIELD_KEY] == FK )
		     	aAdd( aFk, { paFields[ nField ][FIELD_NAME],;
		     				 paFields[ nField ][FIELD_LINK] } )
		 	EndIf 
		EndIf 	
	Next nField
Return aFk 
                                                                     	
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXBENSXField
Retorna a lista de campos da tabela no formato {NOME, TIPO, TAMANHO, DECIMAIS}.

@param paFields, array, Lista com a estrutura de campos da tabela. 
@param cTable, caracter, Nome da tabela.
@param lStandartStruct, boolean, identifica se a estrutura da entidade é padrão.

@return	aFields, array, Lista com os campos da tabela.   

@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------   
Function BIXBENSXField( paFields, cTable, lStdStruct )
	Local nField 	:= 1
	Local aFields	:= {}
	Local lFact		:= AScan( BIXGetFato() ,{|x| x[1] == cTable } ) > 0

	Default paFields 	:= {}
	Default cTable		:= ""
	Default lStdStruct	:= .T.

	If lStdStruct
		//-------------------------------------------------------------------
		// Adiciona os campos obrigatórios.
		//-------------------------------------------------------------------
	 	aAdd( aFields, { AllTrim( cTable ) + "_ISTCIA"   	, "C", 02, 0} )
		aAdd( aFields, { AllTrim( cTable ) + "_LINPRO"   	, "C", 02, 0} )
		aAdd( aFields, { AllTrim( cTable ) + "_FILIAL"   	, "C", FWSizeFilial(), 0} )

	 	If ! ( lFact )
		    aAdd( aFields, { AllTrim( cTable ) + "_GRPEMP"   	, "C", 10, 0} )
		    aAdd( aFields, { AllTrim( cTable ) + "_CDUNEG"   	, "C", 10, 0} )
		    aAdd( aFields, { AllTrim( cTable ) + "_CDEMPR"   	, "C", 10, 0} )
		EndIf
	Else
		//-------------------------------------------------------------------
		// Adiciona os campos obrigatórios.
		//-------------------------------------------------------------------
		aAdd( aFields, { AllTrim( cTable ) + "_FILIAL"   	, "C", FWSizeFilial(), 0} )
	EndIf

	//-------------------------------------------------------------------
	// Adiciona os campos de negócio. 
	//-------------------------------------------------------------------
	For nField := 1 To Len( paFields )  
		If ( AScan( aFields, {|x| x[1] == paFields[ nField ][FIELD_NAME] } ) == 0 )
			aAdd( aFields, { paFields[ nField ][FIELD_NAME],;
							 paFields[ nField ][FIELD_TYPE],;
							 paFields[ nField ][FIELD_SIZE],;
							 paFields[ nField ][FIELD_DECIMAL] } )  
		EndIf
	Next nField 
	
	//-------------------------------------------------------------------
	// Adiciona os campos livres. 
	//-------------------------------------------------------------------	      
 	If ( lFact )
	 	aAdd( aFields, { AllTrim( cTable ) + "_LIVRE0"	, "N", 16, 4} )
	    aAdd( aFields, { AllTrim( cTable ) + "_LIVRE1"	, "N", 16, 4} )
	    aAdd( aFields, { AllTrim( cTable ) + "_LIVRE2"	, "N", 16, 4} )
	    aAdd( aFields, { AllTrim( cTable ) + "_LIVRE3"	, "N", 16, 4} )
	    aAdd( aFields, { AllTrim( cTable ) + "_LIVRE4"	, "N", 16, 4} )
	    aAdd( aFields, { AllTrim( cTable ) + "_LIVRE5"	, "D", 08, 0} )
	    aAdd( aFields, { AllTrim( cTable ) + "_LIVRE6"	, "D", 08, 0} )	 
		aAdd( aFields, { AllTrim( cTable ) + "_LIVRE7"	, "D", 08, 0} )	
		aAdd( aFields, { AllTrim( cTable ) + "_LIVRE8"	, "C", 50, 0} )
		aAdd( aFields, { AllTrim( cTable ) + "_LIVRE9"	, "C", 50, 0} )  
	Else
		aAdd( aFields, { AllTrim( cTable ) + "_LIVRE0"	, "C", 50, 0} )
	    aAdd( aFields, { AllTrim( cTable ) + "_LIVRE1"	, "C", 50, 0} )
	    aAdd( aFields, { AllTrim( cTable ) + "_LIVRE2"	, "C", 50, 0} )
	    aAdd( aFields, { AllTrim( cTable ) + "_LIVRE3"	, "C", 50, 0} )
	    aAdd( aFields, { AllTrim( cTable ) + "_LIVRE4"	, "C", 50, 0} )
	    aAdd( aFields, { AllTrim( cTable ) + "_LIVRE5"	, "C", 50, 0} )
	    aAdd( aFields, { AllTrim( cTable ) + "_LIVRE6"	, "C", 50, 0} )	 
		aAdd( aFields, { AllTrim( cTable ) + "_LIVRE7"	, "C", 50, 0} )	
		aAdd( aFields, { AllTrim( cTable ) + "_LIVRE8"	, "C", 50, 0} )
		aAdd( aFields, { AllTrim( cTable ) + "_LIVRE9"	, "C", 50, 0} ) 	
	EndIf  	
Return aFields


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXBENSXIndex
Retorna a lista de índices da tabela.  

@param 	paIndexes 	Lista com a estrutura de índices da tabela.
@return	aIndexes    Lista com os índices da tabela.   

@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------   
Function BIXBENSXIndex( paIndexes )
	Local nIndex 		:= 1 
	Local aIndexes		:= {}   
	
	Default paIndexes 	:= {}

	For nIndex := 1 To Len( paIndexes )
		aAdd( aIndexes, paIndexes[ nIndex ] )
	Next nIndex
Return aIndexes   


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXBENSXStruct
Retorna a estrutura da tabela.  

@param 	cTable 		Nome da tabela.
@return	aStruct   	Lista com a estrutura de índices da tabela.  

@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------   
Function BIXBENSXStruct( cTable )  
	Local oEntity	:= Nil 
	Local bErro 	:= ErrorBlock( { || } )  
	Local aEntity   := {}
	Local aStruct	:= {,}
	Local nEntity	:= 0 
	Local cClass	:= ""
	Local lFound	:= .F.   
	
	Default cTable	:= ""

	//-------------------------------------------------------------------
	// Pesquisa pela tabela na lista de dimensões.  
	//-------------------------------------------------------------------      
    aEntity	:= BIXGetDimensao()       
 	nEntity	:= aScan( aEntity, { |x| x[1] == cTable } )
	lFound 	:= ! ( nEntity == 0 )

	//-------------------------------------------------------------------
	// Pesquisa pela tabela na lista de fatos.  
	//-------------------------------------------------------------------
    If ! ( lFound ) 
    	aEntity	:= BIXGetFato() 
		nEntity	:= aScan( aEntity, { |x| x[1] == cTable } )
		lFound 	:= !( nEntity == 0 )
 	EndIf

	//-------------------------------------------------------------------
	// Recupera a estrutura da tabela.  
	//------------------------------------------------------------------- 	
 	If ( lFound )                      
 		BEGIN SEQUENCE
	   		cClass 	:= aEntity[nEntity][2]		
	   		oEntity := &( AllTrim( cClass ) + "():New()" )   
	   		
			If ! ( oEntity == Nil ) 
				aStruct := oEntity:BIXNoSXTable() 
			EndIf 
			
			FreeObj( oEntity )
   		END SEQUENCE
		ErrorBlock(bErro)	
 	EndIf   
Return aStruct     
