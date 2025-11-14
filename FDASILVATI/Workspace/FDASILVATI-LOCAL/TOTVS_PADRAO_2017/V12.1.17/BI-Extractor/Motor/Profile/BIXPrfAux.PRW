#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWBROWSE.CH"
#INCLUDE "FWMVCDEF.CH"  
#INCLUDE "BIXPROFILE.CH"  
#include "BIXDefs.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPrfCountEntity
Retorna a quantidade de Entidades de um perfil. Ou seja, faz a contabilização
das área + fatos + dimensões.  

@param Array - Parametros da extração.
@return Numérico - Quantidade de entidades.

@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
Function BIXPrfCountEntity( aParameters )
	Local aArea			:= {}	
	Local aFact			:= {}
	Local aDimension	:= {}
	Local nEntities		:= 0
	
	//-------------------------------------------------------------------
	// Verifica se o perfil existe.
	//-------------------------------------------------------------------
	If ( BIXPrfHasProfile( aParameters ) )
		aArea		:= aBIToken( HRC->HRC_AREA	, "|" )
		aFact		:= aBIToken( HRC->HRC_FACT	, "|" )
		aDimension	:= aBIToken( HRC->HRC_DIMEN	, "|" )
		
		//-------------------------------------------------------------------
		// Contabilização Áreas + Fatos + Dimensões.
		//-------------------------------------------------------------------
		nEntities 	:= Len( aArea ) + Len( aFact ) + Len( aDimension)
	EndIf
Return nEntities

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPrfRelation
Retorna a relação entre qualquer entidade com uma outra de com base no
relacionamento definido no fonte BIXModelagem. 

@param xValue Entidade conhecida. 
@param cType Tipo da entidade conhecida	
@param cTypeSearched Tipo das entidades pesquisadas. 

@return aEntity Relação entre as entidades selecionadas. 

@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
Function BIXPrfRelation( xValue, cType, cTypeSearched, aAreas )	
	Local aEntity		:= {}  
	Local aAuxiliary   	:= {}
	Local aIdentifyer	:= {}
	Local cIdentifyer 	:= "" 
	Local nArea			:= 1	 
	Local nFact      	:= 1
	Local nDimension    := 1
        
	Default aAreas		:= BIXGetModInfo()// BIXLoadModelagem( .F. )
		
	cIdentifyer 		:= If( ValType( xValue ) == "A", cBIConcatWSep( "|", xValue ), xValue )
 	aIdentifyer			:= aBIToken( cIdentifyer, "|", .F. )

	Do Case    
		//-------------------------------------------------------------------
		// Lista entidades relacionadas com as áreas. 
		//------------------------------------------------------------------- 
		Case ( cType == AREA )
			If ( cTypeSearched == FACT )		
				For nArea := 1 To Len( aAreas )
					If ! ( aScan( aIdentifyer, {|x| AllTrim( x ) == aAreas[nArea][1] } ) == 0 )
						For nFact := 1 To Len( aAreas[nArea][2] ) 
							If ! ( aScan( aEntity, {|x| x == aAreas[nArea][2][nFact][1] } ) > 0 ) 
								aAdd( aEntity, aAreas[nArea][2][nFact][1] )   
							EndIf
						Next  				
					Endif   
				Next  		
			ElseIf ( cTypeSearched == DIMENSION ) 
				aAuxiliary 	:= BIXPrfRelation( xValue, AREA, FACT )
				aEntity		:= BIXPrfRelation( aAuxiliary, FACT, DIMENSION )
			EndIf
		//-------------------------------------------------------------------
		// Lista entidades relacionadas com os fatos. 
		//------------------------------------------------------------------- 
		Case ( cType == FACT ) 
			If ( cTypeSearched == AREA ) 
				For nArea := 1 To Len( aAreas )
					For nFact := 1 To Len( aAreas[nArea][2] )  
						If ( aAreas[nArea][2][nFact][1] $ cIdentifyer )
							If ! ( aScan( aEntity, {|x| x == aAreas[nArea][1] } ) > 0 )
								aAdd( aEntity, aAreas[nArea][1] )
							EndIf 				
						EndIf
					Next 
				Next 
			ElseIf ( cTypeSearched == DIMENSION )	
				For nArea := 1 To Len( aAreas )
					For nFact := 1 To Len( aAreas[nArea][2] )  
						If ( aAreas[nArea][2][nFact][1] $ cIdentifyer )
							For nDimension := 1 To Len( aAreas[nArea][2][nFact][6] )   
								If ! ( aScan( aEntity, {|x| x == aAreas[nArea][2][nFact][6][nDimension][1] } ) > 0 )
									aAdd( aEntity, aAreas[nArea][2][nFact][6][nDimension][1] )
								EndIf 
							Next  					
						EndIf
					Next 
				Next 
			EndIf
		//-------------------------------------------------------------------
		// Lista entidades relacionadas com as dimensões. 
		//------------------------------------------------------------------- 	
		Case ( cType == DIMENSION )
			If ( cTypeSearched == AREA ) 
				aAuxiliary 	:= BIXPrfRelation( xValue, DIMENSION, FACT )
				aEntity		:= BIXPrfRelation( aAuxiliary, FACT, AREA )
			ElseIf ( cTypeSearched == FACT )
				For nArea := 1 To Len( aAreas )
					For nFact := 1 To Len( aAreas[nArea][2] )  
						For nDimension := 1 To Len( aAreas[nArea][2][nFact][6] )   
							If ( aAreas[nArea][2][nFact][6][nDimension][1] $ cIdentifyer ) 
								If ! ( aScan( aEntity, {|x| x == aAreas[nArea][2][nFact][1] } ) > 0 ) 
									aAdd( aEntity, aAreas[nArea][2][nFact][1] )   
								EndIf			
							EndIf
						Next 
					Next 
				Next		
			EndIf
	EndCase
Return aEntity          


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPrfSXBProfile
Consulta específica para perfis de extração.

@param cVariable Variável que será atualizada pela consulta. 

@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
Function BIXPrfSXBProfile( cVariable )
	Local oDialog	:= Nil
    Local oBrowse   := Nil 
    Local aButtons	:= {}
	Local bOK  		:= {|| cVariable := HRC->HRC_ID, oDialog:End() }
	Local bCancel	:= {|| oDialog:End() }
	
	//-------------------------------------------------------------------
	// Abre o arquivo de perfis. 
	//-------------------------------------------------------------------		
	BIXOpenProfile()

	//-------------------------------------------------------------------
	// Inclui botões de CRUD para facilitar o acesso as operações. 
	//-------------------------------------------------------------------  
	Aadd( aButtons, {""	, {|| BIXPrfCrud( STR0004, MODEL_OPERATION_VIEW )	, oBrowse:Refresh()}, STR0004, STR0004 } ) 	//"Visualizar"
 	Aadd( aButtons, {"" , {|| BIXPrfCrud( STR0005, MODEL_OPERATION_INSERT ), oBrowse:Refresh()}, STR0005, STR0005 } )	//"Incluir"	  
  	Aadd( aButtons, {""	, {|| BIXPrfCrud( STR0006, MODEL_OPERATION_UPDATE ), oBrowse:Refresh()}, STR0006, STR0006 } ) 	//"Alterar"
  	Aadd( aButtons, {""	, {|| BIXPrfCrud( STR0007, MODEL_OPERATION_DELETE ), oBrowse:Refresh()}, STR0007, STR0007 } ) 	//"Excluir"
 
	//-------------------------------------------------------------------
	// Monta a lista de perfis. 
	//-------------------------------------------------------------------	
    DEFINE DIALOG oDialog TITLE STR0018 FROM 050, 150 TO 450,600 PIXEL //"Perfil de Extração"     
		DEFINE FWBROWSE oBrowse DATA TABLE ALIAS "HRC" DOUBLECLICK bOK NO SEEK NO CONFIG NO REPORT NO LOCATE  OF oDialog	
			oBrowse:SetDescription( STR0018 ) //"Perfil de Extração"
			
			ADD COLUMN oColumn DATA {||HRC->HRC_ID } 	TITLE STR0002	OF oBrowse 
			ADD COLUMN oColumn DATA {||HRC->HRC_TITLE} 	TITLE STR0003 OF oBrowse 
		ACTIVATE FWBROWSE oBrowse 
    ACTIVATE DIALOG oDialog CENTERED ON INIT EnchoiceBar( oDialog, bOK, bCancel, .F., aButtons,,,.F.,.F.,.F.,.T., .F. )
Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPrfCrud
Exibe o formulário para realização de operações de CRUD do profile.

@param nOPeration Operação que será realizada.  

@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
Function BIXPrfCrud( cTitle, nOPeration )  
	Local lContinue 	:= .T. 
	                	
	Default cTitle		:= ""
	Default nOPeration	:= ""	
	
	//-------------------------------------------------------------------
	// Verifica se há registros para ser modificado. 
	//-------------------------------------------------------------------	
	If ! ( nOPeration == MODEL_OPERATION_INSERT )
		lContinue := ( HRC->( RecCount() ) > 0 )  		 			
	EndIf 

	//-------------------------------------------------------------------
	// Exibe de tela de edição. 
	//-------------------------------------------------------------------	          
  	If ( lContinue ) 
		FWExecView( cTitle, "BIXPROFILE", nOPeration ) 
	EndIf
Return


//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPrfValid()
Avalia se o profile informado no campo perfil do agendamento no schedule
é válido.    

@return lProfile 	Indica se o profile informado é válido.  

@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
Function BIXPrfValid()  
	Local cProfile	:= MV_PAR05
	Local lValid 	:= .F. 
	                   
	BIXOpenProfile() 

   	//-------------------------------------------------------------------
	// Valida se não é utilizado profile. 
	//-------------------------------------------------------------------  	   
	lValid := Empty( cProfile ) 
	
	If ! ( lValid ) 
	   	//-------------------------------------------------------------------
		// Valida se o profile informado existe. 
		//------------------------------------------------------------------- 
	 	lValid := ( ExistCpo("HRC", cProfile, 1,,.F. ) ) 
	 	
	 	If ( lValid ) 
	 		//-------------------------------------------------------------------
			// Remove a configuração de extração por área. 
			//-------------------------------------------------------------------     
	 		MV_PAR04 	:= "" 
	 	Else
        	MsgAlert( STR0028 ) //"Perfil de extração inválido!"  
	 	EndIf
	EndIf
Return lValid 

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPrfHasProfile
Avalia se um agendamento do schedule contém o perfil de extração informado. 

@param aParameters 	Array obtido pela função BIXVerParam
 
@return lProfile 	Indica se há profile configurado.  

@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
Function BIXPrfHasProfile( aParameters ) 
  	Local lProfile		:= .F.  
  	
	Default aParameters	:= {}

 	//-------------------------------------------------------------------
	// Identifica a pergunta do profile existe. 
	//-------------------------------------------------------------------   
	lProfile := ( Len( aParameters ) >= 4 ) 
	
	If ( lProfile ) 		
		BIXOpenProfile() 
				
		//-------------------------------------------------------------------
		// Identifica se há profile configurado. 
		//-------------------------------------------------------------------  
		lProfile := HRC->( DBSeek( Padr( aParameters[4], 6 ) ) )  
	EndIf 			
Return lProfile   


//---------------------------------------------------------------------------------
/*/{Protheus.doc} BIXPrfAreaList
Gera a relação de áreas disponíveis para extração.

@protected
@author  Márcia Junko
@version P12 
@since   03/07/2015       	
@return aRet	Vetor com a relação de áreas de extração
/*/
//---------------------------------------------------------------------------------
Function BIXPrfAreaList()
	Local aArea			:= BIXAreas() 
	Local aListArea 	:= {}
	Local nArea			:= 0    

   //------------------------------------------------------------------- 
   // Lista o ID e código da área e acrescenta o campo de marca.  
   //------------------------------------------------------------------- 
	For nArea := 1 To Len(aArea)
		AAdd(aListArea, { .F., aArea[nArea][1], aArea[nArea][3]} )
	Next
Return aListArea
                  