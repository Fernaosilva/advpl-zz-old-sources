#INCLUDE "BIXDEFS.CH"          
#INCLUDE "BIXPARAMETER.CH" 

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSavePeriodo
Grava o periodo de extração na tabela HJJ (utilizado posteriormente no DM)

@param cEntity		Entidade que terá o período salvo. 
@param aParam		Parâmetros para extração. 
@param lSnapshot	Identifica se a entidade é snapshot  

@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
function BIXSavePeriodo( cEntity, aPeriod, lSnapShot )
	Local aArea   	:= getArea()
	Local aFact 	:= BIXGetFato() 	
	Local cCompany	:= ""
	Local cBranch	:= ""
	Local nFact		:= 0
	Local lInsert	:= .F. 

	Default cEntity	:= ""
	Default lSnapshot := .F.

	//-------------------------------------------------------------------
	// Loga o período de extração de entidades. 
	//-------------------------------------------------------------------	
	BIXLogAdd( EVENT_RUNNING, cEntity, SToD( aPeriod[1] ), SToD( aPeriod[2] ) )	

	//-------------------------------------------------------------------
	// Identifica se a entidade é uma fato. 
	//-------------------------------------------------------------------	
	nFact := aScan( aFact, {|x| x[1] == AllTrim( cEntity ) } ) 

	If ! ( nFact == 0 )
		//-------------------------------------------------------------------
		// Recupera a informação da empresa e filial.  
		//-------------------------------------------------------------------			
		cCompany 	:= BIXCompany()
		cBranch		:= BIXBranch( cEntity ) 
	
		//-------------------------------------------------------------------
		// Conecta na Fluig Smart Data. 
		//-------------------------------------------------------------------	
		If ! ( BIXBELinkFSD() == 0 )
			BIXBECheck("HJJ")

			//-------------------------------------------------------------------
			// Abre a tabela. 
			//-------------------------------------------------------------------	
			DBUseArea(.T., "TOPCONN", "HJJ", "HJJ", .T., .F.)

			//-------------------------------------------------------------------
			// Seleciona o índice. 
			//-------------------------------------------------------------------	
			HJJ->( dbSetIndex("HJJ1") )
			HJJ->( dbSetIndex("HJJ2") )
			HJJ->( DBSetOrder( 2 ) )
		
			//-------------------------------------------------------------------
			// Identifica se insere ou atualiza um período. 
			//------------------------------------------------------------------- 	
			lInsert := !( HJJ->( dbSeek(xFilial("HJJ") + cCompany + cBranch + cEntity) ) )
			
			//-------------------------------------------------------------------
			// Grava os intervalos das fatos. 
			//------------------------------------------------------------------- 			
			RecLock( "HJJ", lInsert )
	 			If lSnapShot 
	 				HJJ->HJJ_INFPER := 'F' 		//F = Não informa período. 				
				Else
					HJJ->HJJ_INFPER := 'T'  		//T = Informa período.
					HJJ->HJJ_PERINI := aPeriod[1]  
					HJJ->HJJ_PERFIN := aPeriod[2] 	 
				EndIf  
		       
				HJJ->HJJ_EMPRES	:= cCompany				
				HJJ->HJJ_ESTABL	:= cBranch
				HJJ->HJJ_CDFATO := cEntity      
				HJJ->HJJ_TIPFXA := 'I' 		   //I = Faixa de período informada.        
		 	MsUnlock()

			HJJ->( DBCloseArea() )
			BIXBEUnlinkFSD()
		EndIf
	EndIf 	
	
	RestArea( aArea )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXPerFinal
Retorna a data final do período de extração para uma fato.

@param cEntity, caracter, Fato que queremos saber quando foi extraída. 
@return cFinal, caracter, Data final do período de extração. 

@author  Márcia Junko
@version P12 
@since   03/07/2015
/*/
//-------------------------------------------------------------------
Function BIXPerFinal( cEntity )
	Local cFinal	:= ""
	Local cCompany	:= ""
	Local cBranch	:= ""
	
	Default cEntity := ""
	
	//-------------------------------------------------------------------
	// Recupera a informação da empresa e filial.  
	//-------------------------------------------------------------------	
	cCompany 	:= BIXCompany()
	cBranch		:= BIXBranch( cEntity ) 	
	
	//-------------------------------------------------------------------
	// Conecta na Fluig Smart Data. 
	//-------------------------------------------------------------------
	If ! ( BIXBELinkFSD() == 0 )
		BIXBECheck("HJJ")
		
		//-------------------------------------------------------------------
		// Abre a tabela. 
		//-------------------------------------------------------------------	
		DBUseArea(.T., "TOPCONN", "HJJ", "HJJ", .T., .F.)
		
		//-------------------------------------------------------------------
		// Seleciona o índice. 
		//-------------------------------------------------------------------	
		HJJ->( dbSetIndex("HJJ1") )
		HJJ->( dbSetIndex("HJJ2") )
		HJJ->( DBSetOrder( 2 ) )
		
		//-------------------------------------------------------------------
		// Localiza a informação do período final. 
		//-------------------------------------------------------------------		
		If ( HJJ->( DBSeek(xFilial("HJJ") + cCompany + cBranch + cEntity  ) ) )
			cFinal := HJJ->HJJ_PERFIN 
		EndIf
		
		HJJ->(dbCloseArea())
		BIXBEUnlinkFSD()
	EndIf
Return SToD( cFinal )

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCompany
Retorna a BK do campo empresa. 

@return cKey, caracter, retorna a chave. 

@author  Valdiney V GOMES
@version P12 
@since   08/06/2012
/*/
//-------------------------------------------------------------------
Static Function BIXCompany()
  	Local cKey 		:= ""

	//-------------------------------------------------------------------
	// Recupera a informação do grupo de empresa e empresa.   
	//-------------------------------------------------------------------
 	cKey := FWGrpCompany() + "|" + FWCompany() + "|"	

	//-------------------------------------------------------------------
	// Verifica se a empresa é vazia.   
	//-------------------------------------------------------------------
  	If ( Empty( AllTrim( Replace( cKey, "|", "" ) ) ) )
    	cKey 	:= LK_EMPTY
  	EndIf
  	
	//-------------------------------------------------------------------
	// Monta a chave para a empresa.   
	//-------------------------------------------------------------------
	cKey := BIXBEDoKey( cKey,,, ( cKey == LK_EMPTY ) ) 
Return cKey 

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXBranch
Retorna a BK do cammpo estabelecimento. 

@param cEntity, caracter, Tabela fato. 
@return cKey, caracter, retorna a chave. 

@author  Valdiney V GOMES
@version P12 
@since   08/06/2012
/*/
//-------------------------------------------------------------------
Static Function BIXBranch( cEntity )
	Local cKey					:= ""
	Local _cFilial				:= ""
	Local cBranch 				:= ""
	Local cTable				:= ""
	Local cTableBranch			:= ""
	Local cTableCompany			:= ""
	Local cTableUnitBusiness	:= ""
	Local cLayoutCompany		:= ""
	Local cLayoutUnitBusiness	:= ""
	
	Default cEntity 	:= ""

	//-------------------------------------------------------------------
	// Recupera o layout da gestão de empresas.   
	//-------------------------------------------------------------------	
	cLayoutCompany	 		:= FWSM0Layout(, 1) 
	cLayoutUnitBusiness	 	:= FWSM0Layout(, 2) 
	
	//-------------------------------------------------------------------
	// Recupera a tabela principal da entidade.   
	//-------------------------------------------------------------------	
	cTable	:= BIXMainTable( cEntity )
	
	//-------------------------------------------------------------------
	// Recupera as informações da tabela principal.   
	//-------------------------------------------------------------------		
	_cFilial			:= If( ! Empty( xFilial( cTable ) ), xFilial( cTable ), cFilAnt )	
 	cBranch 			:= If( Empty( _cFilial ), "__|" , FWFilial() + "|") 
	cTableBranch		:= FWFilial( cTable ) + "|"
	cTableCompany		:= FWCompany( cTable ) 
	cTableUnitBusiness	:= FWUnitBusiness( cTable )

	//-------------------------------------------------------------------
	// Verifica se a filial é vazia.   
	//-------------------------------------------------------------------
  	If ( Empty( AllTrim( Replace( cBranch, "|", "" ) ) ) )
    	cBranch := LK_EMPTY
   	EndIf
  	
	If ( LK_EMPTY $ cBranch )
    	cTableBranch := cBranch
    EndIf

	//-------------------------------------------------------------------
	// Recupera a informação da empresa e unidade de negócio.   
	//-------------------------------------------------------------------
	If ( ! Empty( cLayoutCompany ) .Or. ! Empty( cLayoutUnitBusiness ) )
		If ! ( Empty( cTableCompany ) )
			cKey += cTableCompany + "|"
		EndIf

		If ! ( Empty( cTableUnitBusiness ) )
			cKey += cTableUnitBusiness + "|"
		EndIf
	EndIf

	//-------------------------------------------------------------------
	// Verifica se a filial é vazia.   
	//-------------------------------------------------------------------
  	If ( ! Empty( AllTrim( Replace( cTableBranch, "|", "" ) ) ) )
		cKey += cTableBranch
	Else
		cKey += "__|" 
  	EndIf

	//-------------------------------------------------------------------
	// Monta a chave para a filial.   
	//-------------------------------------------------------------------
	cKey := BIXBEDoKey( cKey ) 
Return cKey