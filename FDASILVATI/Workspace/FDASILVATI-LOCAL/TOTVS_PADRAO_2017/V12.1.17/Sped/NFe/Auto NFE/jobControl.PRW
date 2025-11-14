#INCLUDE "PROTHEUS.CH"  

//-----------------------------------------------------------------
/*/{Protheus.doc} jobIsRunning
Verifica se o processo esta rodando. 

@param		cJob		Nome do processo

@return		lRunning	T - Esta rodando F - Nao esta rodando

@author		Henrique Brugugnoli
@since		    18/12/2012
/*/
//------------------------------------------------------------------

function jobIsRunning( cJob )

local cPath		:= getPathSemaforo() + cJob

local nHdl		:= 0

local lRunning	:= .T.

cPath := lower( cPath )  

if ( file( cPath ) )
	if ( (nHdl := fOpen(cPath)) > 0 )
		fClose( nHdl )
		lRunning := .F.
	endif
else
	lRunning := .F.
endif

return lRunning   

//-------------------------------------------------------------------
/*/{Protheus.doc} jobSetRunning
Seta o job para rodar. 

@param		cJob		Nome do processo
@param		lRunning	Set para rodar ou nao o processo
@param		nHandle		Handle do arquivo de semaforo

@return		nHdl		Handle do arquivo

@author		Henrique Brugugnoli
@since		18/12/2012
/*/
//-------------------------------------------------------------------
function jobSetRunning( cJob, lRunning, nHandle ) 

local cPath		:= getPathSemaforo() + cJob

local nHdl		:= 0

cPath := lower( cPath ) 

makeDir( getPathSemaforo() )

if ( lRunning )
	if ( file( cPath ) )
	   	if ( (nHdl := fOpen(cPath,16)) < 0 )
			nHdl := 0
		endif
	else
		if ( (nHdl := fCreate(cPath)) < 0 )
			nHdl := 0
		endif
	endif   
	
	if ( nHdl == 0 )
		conout( "Falha ao iniciar o processo: " + allTrim( cJob ) )
	endif
	
else
	if ( !fClose( nHandle ) )
		nHdl := 0  
		conout( "Falha ao finalizar o processo: " + allTrim( cJob ) )
	endif
endif

return nHdl