#Include "PROTHEUS.CH"
//-------------------------------------------------------------------
/*/{Protheus.doc} STBOpenECF
Function abertura ECF  
@author  Varejo
@version 	P11.8
@since   	03/07/2013
@return  	lRet - Abertura com sucesso
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function STBOpenECF()  
	Local aRet := {}  
	
	aRet := STFFireEvent(	ProcName(0)																,;		// Nome do processo
								"STOpenECF"																,;		// Nome do evento
								{})
	
	

Return ( Len(aRet) > 0 .and. aRet[1] == 0 )