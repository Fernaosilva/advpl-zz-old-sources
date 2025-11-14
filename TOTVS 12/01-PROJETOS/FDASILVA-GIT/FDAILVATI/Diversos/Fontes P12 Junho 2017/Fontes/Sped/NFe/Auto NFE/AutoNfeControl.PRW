#INCLUDE "PROTHEUS.CH" 
#INCLUDE "TOPCONN.CH"
#INCLUDE "TBICONN.CH"  

Static __cProcesso	:= "" 
Static __cEmpresa	:= ""
Static __cFilEmp	:= ""
Static __nLote		:= 0
Static __nThreads 	:= 0
Static __cSerie	:= ""

//------------------------------------------------------------------
/*/{Protheus.doc} validaAutoNfe
Valida o lock do processo principal.

@param cEmpresa				Emprsa
@param cFilEmp				Filial                          
@param cFilEmp				Serie
@param nLote				Numero de documentos por lote
@param nThreads				Numero de threads que serao abertas  

@author  Sergio S. Fuzinaka
@since   30/01/2014
@version 12

/*/
//------------------------------------------------------------------
function validaAutoNfe( cProcesso, cEmpresa, cFilEmp, cSerie, nLote, nThreads,lAutomato)

local nX			:= 0
local cUrl			:= Padr( GetNewPar("MV_SPEDURL",""), 250 )
local cProcName		:= ""
local cLockFile 	:= ""
local aJobsName 	:= {}
local nHdlJob		:= 0

Private lUsaColab	:= UsaColaboracao("1")
default nLote		:= 50
default nThreads	:= 3
Default lAutomato := .F.

//-----------------------------------------------
// Verifica se eh TC 2.0 e se executou o Update
//-----------------------------------------------
If lUsaColab
	lUsaColab := ColCheckUpd()
	
	If !lUsaColab
		conout("UPDATE do TOTVS Colaboração 2.0 não aplicado. Desativado o uso do TOTVS Colaboração 2.0")
	Endif	
Endif     

//-------------------------------------------------------
// Soh validara parametro MV_SPEDURL caso nao for TC 2.0 
//-------------------------------------------------------
if Empty( Alltrim( cUrl ) ) .and. !lUsaColab

	autoNfeMsg( 'Parâmtro "MV_SPEDURL" não configurado', .T., __cEmpresa, __cFilEmp, __cSerie , __cProcesso )
	
else

	//-------------------------------------------
	// Inicializacao das variaveis
	//-------------------------------------------
	__cProcesso	:= cProcesso
	__cEmpresa	:= cEmpresa
	__cFilEmp	:= cFilEmp
	__nLote		:= nLote
	__nThreads	:= nThreads
	__cSerie	:= cSerie
	
	cProcName	:= getProcName( cProcesso )
	cLockFile 	:= ""
	aJobsName 	:= { "autonfetrans", "autonfemon", "autonfecanc" }
	
	//-------------------------------------------
	// Montagem do arquivo do job principal
	//-------------------------------------------
	cLockFile := lower( aJobsName[val(__cProcesso)] + __cEmpresa + __cFilEmp + __cSerie ) + ".lck"
	
	//---------------------------------------------
	// Verifica se a thread principal esta rodando
	//---------------------------------------------
	for nX := 1 To 2
	
		if !jobIsRunning( cLockFile )
		
			nHdlJob := JobSetRunning( cLockFile, .T. )
			
			If ( nHdlJob >= 0 )
		
				autoNfeMsg( "Iniciando o processo principal de " + cProcName, .T., __cEmpresa, __cFilEmp, __cSerie , __cProcesso) 
				
				autoNfeControl( cUrl , lUsaColab,lAutomato )
				
			Endif
			
			//-------------------------------------------
			// Libera o Lock
			//-------------------------------------------
			JobSetRunning( cLockFile, .F., nHdlJob )
			
			autoNfeMsg( "Finalizando o processo principal de " + cProcName, .T., __cEmpresa, __cFilEmp, __cSerie , __cProcesso) 
				
			Exit
				
		Else
			
			//-------------------------------------------
			// Thread principal em Lock
			//-------------------------------------------
			autoNfeMsg( "Falha na inicialização do processo de " + cProcName, .T., __cEmpresa, __cFilEmp, __cSerie , __cProcesso) 
			
			IF lUsaColab
			sleep( 0 )
			EndIf 
			sleep( 3000 )
			
		Endif
	
	next
	
endif

aJobsName	:=	aSize( aJobsName , 0 )
aJobsName	:=	nil

__cProcesso	:= nil
__cEmpresa	:= nil
__cFilEmp	:= nil
__nLote		:= nil
__nThreads 	:= nil
__cSerie	:= nil

return

//-------------------------------------------------------------------
/*/{Protheus.doc} autoNfeControl
Funcao que controla a execucao dos jobs dos processos do autoNFe.

@param cEmpresa	Emprsa
@param cFilEmp	Filial                          
@param cProcesso			Processos:	1 - Transmissão
										2 - Monitoramento
										3 - Cancelamento

@param nLote				Numero de documentos por lote
@param nThreads				Numero de threads que serao abertas  

@author  Sergio S. Fuzinaka
@since   30/01/2014
@version 12
/*/
//-------------------------------------------------------------------
static function autoNfeControl( cUrl ,lUsaColab,lAutomato)

local aProcessa		:= {}
local aDocs			:= {}
Local aModelo			:=  &(GetNewPar("MV_MODTAUT",'{"55"}'))  //verifica qual modelo de documento sera utilizado no schedulle

local cAlias		:= "" 
local cIdEnt		:= ""
local cAviso		:= ""
local nCount		:= 0 
local nX			:= 0

local lProcessa		:= .F.
default lUsaColab		:= UsaColaboracao("1")	
default lAutomato    := .F.
cIdEnt := Iif (lUsaColab, "000000", getCfgEntidade() )
If Empty(aModelo)
	aModelo := {"55"} 
Endif	

delClassIntF()

for nX := 1 to len(aModelo)

	// Executa a query do processo
	cAlias := executeQuery( aModelo[nX],lAutomato )
		
	if ( !empty(cAlias) )
	
		autoNfeMsg( "Iniciando processo dos documentos", .T., __cEmpresa, __cFilEmp, __cSerie , __cProcesso)
	
		while (cAlias)->(!eof()) 
		
			lProcessa	:= .F.
				
			nCount++
			
			aDocs := preparaDocumento( cAlias, __cProcesso, cIdEnt, @cAviso )
	
			if !empty(cAviso)
	
				autoNfeMsg( cAviso )
	
			endif
			
			delClassIntF()
			
			if len(aDocs) > 0
	
				autoNfeMsg( "Adicionando documento no lote ( Contagem: "+allTrim(str(nCount))+" )", .T., __cEmpresa, __cFilEmp, __cSerie , __cProcesso)
	
				aAdd( aProcessa, aDocs )
				
			endif	
	
			(cAlias)->(dbSkip())
		
			if ( nCount == __nLote ) .Or. ( (cAlias)->(eof()) .And. ( !lProcessa .and. len(aProcessa) > 0 ) )
			
				lProcessa	:= .T. 
			
				autoNfeMsg( "Inicio do processamento do documento", .T., __cEmpresa, __cFilEmp, __cSerie , __cProcesso)
			
				processaDocumento( aProcessa, cIdEnt, cUrl, aModelo[nX],nil,lAutomato )	
					
				delClassIntF()
	
				aProcessa 	:= {} 
				nCount		:= 0
				
			endif						
				
		enddo
		
		(cAlias)->(dbCloseArea())
		
	endif
next

autoNfeMsg( "JOB Finalizado", .T., __cEmpresa, __cFilEmp, __cSerie , __cProcesso)

aProcessa	:=	aSize( aProcessa , 0 )
aProcessa	:=	nil
aDocs		:=	aSize( aDocs , 0 )
aDocs		:=	nil
aModelo		:=	aSize( aModelo , 0 )
aModelo		:=	nil

return

//-------------------------------------------------------------------
/*/{Protheus.doc} getQuery
Funcao retorna a query.

@param cProcesso	Tipo do processo     
					1 - Transmissao
					2 - Monitoramento
					3 - Cancelamento

@return cQuery		Query que sera executada

@author  Sergio S. Fuzinaka
@since   30/01/2014
@version 12
/*/
//-------------------------------------------------------------------
static function getQuery(cModelo,lAutomato)
      
local cQuery	:= ""
Default lAutomato := .F.

if ( __cProcesso == "1" )		// Transmissao
	If !lAutomato
		cQuery := retQueryTrans( .T./*lAutoNFe*/, /*cNotaIni*/, /*cNotaFim*/, __cSerie, cModelo )
	Else
   		If FindFunction("GetParAuto")
			aRetAuto	:= GetParAuto("AUTONFETestCase")	
			cQuery := retQueryTrans( .T./*lAutoNFe*/, aRetAuto[4], aRetAuto[4], __cSerie, cModelo, lAutomato )
		else
			cQuery := retQueryTrans( .T./*lAutoNFe*/, /*cNotaIni*/, /*cNotaFim*/, __cSerie, cModelo )
		Endif
	Endif

elseif ( __cProcesso == "2" )

	cQuery := retQueryMon( __cSerie, cModelo)
	
elseif ( __cProcesso == "3" )

       cQuery := retQueryCanc( __cSerie, cModelo )

endif

autoNfeMsg( "Query do processo de " + getProcName( __cProcesso ) + ": " + allTrim( cQuery ) )

return cQuery

//-------------------------------------------------------------------
/*/{Protheus.doc} executeQuery
Funcao executa a query.

@param cQuery		Query que sera executada
@param cProcesso	Processo: 	1 - Transmissao
								2 - Monitoramento
								3 - Cancelamento			

@return cAlias		Alias da query executada

@author  Sergio S. Fuzinaka
@since   30/01/2014
@version 12
/*/
//-------------------------------------------------------------------
static function executeQuery( cModelo,lAutomato )

local cAlias	:= ""
local cQuery	:= ""
local cProcName	:= getProcName( __cProcesso )
Default lAutomato := .F.
// Retorna a query do processo
cQuery := getQuery( cModelo,lAutomato )

if !empty(cQuery)
	
	autoNfeMsg( "Executando query do processo de " + cProcName + " do modelo " + cModelo, .T., __cEmpresa, __cFilEmp, __cSerie , __cProcesso)

	cAlias := getNextAlias()
	
	cQuery := ChangeQuery( cQuery )
	
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cAlias, .F., .T.)

	if __cProcesso == "1"
	
		TcSetField(cAlias,"F3_ENTRADA","D",08,0)

		TcSetField(cAlias,"F3_DTCANC","D",08,0)
	
	endif
		
	if ( (cAlias)->(eof()) )
	
		(cAlias)->(dbCloseArea())
		
		cAlias := ""

		autoNfeMsg( "Query nao retornou registros do processo " + cProcName + " do modelo " + cModelo, .T., __cEmpresa, __cFilEmp, __cSerie, __cProcesso) 
		
	endif  

else

	autoNfeMsg( "Falha no retorno da query do processo " + cProcName + " do modelo " + cModelo, .T., __cEmpresa, __cFilEmp, __cSerie , __cProcesso) 	
	
endif

return cAlias

//-------------------------------------------------------------------
/*/{Protheus.doc} preparaAmbiente
Funcao que prepara o ambiente.

@param cEmpresa		Emprsa
@param cFilEmp		Filial 

@author  Henrique Brugugnoli
@since   27/11/2012
@version 11.8
/*/
//-------------------------------------------------------------------
function preparaAmbiente( cEmpresa, cFilEmp, cSerie , lUsaColab )
Local cCko := "" 
Local cCkp := "" 
local cCkq := ""
                                                                                                                       
autoNfeMsg( "Preparando ambiente", .T., cEmpresa, cFilEmp, cSerie )

if lUsaColab
	cCko := "CKOCOL" 
	cCkp := "CKP" 
	cCkq := "CKQ"
endif
RpcSetType(3)
PREPARE ENVIRONMENT EMPRESA cEmpresa FILIAL cFilEmp MODULO "FAT" TABLES "SF1","SF2","SD1","SD2","SB1","SB5","SF3","SF4","DT6",cCko,cCkp,cCkq

autoNfeMsg( "Ambiente preparado" )

return

//-------------------------------------------------------------------
/*/{Protheus.doc} preparaDocumento
Funcao que prepara os documentos a serem enviados.

@param cAlias		Alis da tabela
@param cProcesso	Tipo do processo     
					1-Transmissão
					2-Monitoramento
					3-Cancelamento
					
@return aProcessa	Arrays com os dados do documentos a ser processado

@author  Henrique Brugugnoli
@since   27/11/2012
@version 11.8
/*/
//-------------------------------------------------------------------
static function preparaDocumento( cAlias, cProcesso, cIdEnt, cAviso )

	local aProcessa	:= {}
				
	if ( cProcesso == "1" )	// Transmissao
	
		aProcessa := retDocsTrans( cAlias )
	
	elseif ( cProcesso == "2" )
	
		aProcessa := retDocsMon( cAlias )// Monitoramento
	
	elseif ( cProcesso == "3" )
	
		aProcessa := retDocsCan( cAlias) // Cancelamento
	
	endif

return aProcessa 

//-------------------------------------------------------------------
/*/{Protheus.doc} processaDocumento
Funcao que processa os documentos a serem enviados.

@param aProcessa	Arrays com os dados do documentos a ser processado  
@param cProcesso	Tipo do processo     
					1-Transmissão
					2-Monitoramento
					3-Cancelamento

@author  Henrique Brugugnoli
@since   27/11/2012
@version 11.8
/*/
//-------------------------------------------------------------------
static function processaDocumento( aProcessa, cIdEnt, cUrl, cModelo, lUsaColab, lAutomato) 

local lProcessou	:= .F.
local cLockFile		:= ""
local nX			:= 0
local aJobsName 	:= {}
default lUsaColab  	:= UsaColaboracao("1")
default lAutomato    := .F.

autoNfeMsg( "Inicializando o processo de " + getProcName( __cProcesso ), .T., __cEmpresa, __cFilEmp, __cSerie , __cProcesso) 

aJobsName := getJobsSecName()

while !lProcessou

	for nX:= 1 To Len( aJobsName )
	
		cLockFile := aJobsName[nX]
	
		//-------------------------------------------
		// Verifica se a thread esta rodando
		//-------------------------------------------
		if !jobIsRunning( cLockFile )

			lProcessou	:= .T.
			
			
			If lUsaColab .or. lAutomato
				execJobAuto( cLockFile, __cProcesso, aProcessa, __cEmpresa, __cFilEmp, cIdEnt, cUrl, cModelo, __cSerie , lUsaColab,lAutomato )
			Else
				startJob( "execJobAuto", getEnvServer(), .F., cLockFile, __cProcesso, aProcessa, __cEmpresa, __cFilEmp, cIdEnt, cUrl, cModelo, __cSerie, lUsaColab,lAutomato)
			EndIf
			
			Exit
				
		Endif
		
	next

	if !lProcessou
	
		If lUsaColab
		Sleep( 0 )
		EndIF
		Sleep( 3000 )
		
	endif
	
enddo

return    

//-------------------------------------------------------------------
/*/{Protheus.doc} execJobAuto
Executa os jobs dos processos do Auto NF-e.

@author  Sergio S. Fuzinaka
@since   30/01/2014
@version 12
/*/
//-------------------------------------------------------------------
Function execJobAuto( cLockFile, cProcesso, aProcessa, cEmpresa, cFilEmp, cIdEnt, cUrl, cModelo, cSerie , lUsaColab ,lAutomato )

local nHdlJob		:= 0
local aJobSecExec	:= { "transmiteAutoNFE", "monitoraAutoNFe", "cancelaAutoNFe" }
Local cJobSecExec	:= ""  
local bBlock		:= {||}
local cFunc			:= ""
default lUsaColab  	:= .F.
default lAutomato    := .F.

//-------------------------------------------
// Controle do Lock
//-------------------------------------------
nHdlJob	:= JobSetRunning( cLockFile, .T. )
         
If ( nHdlJob >= 0 )

	cFunc	:= aJobSecExec[val(cProcesso)]

	preparaAmbiente( cEmpresa, cFilEmp, cSerie , lUsaColab )

	autoNfeMsg( "Executando a thread " + cLockFile + " do processo de " + getProcName( cProcesso ), .T., cEmpresa, cFilEmp, cSerie , cProcesso )


	bBlock	:= &("{|| " + cFunc + "( cLockFile, cProcesso, aProcessa, cEmpresa, cFilEmp, cIdEnt, cUrl, cModelo, cSerie, lAutomato) }")
	
	
	eval(bBlock)

	autoNfeMsg( "Finalizando a thread " + cLockFile + " do processo de " + getProcName(cProcesso ), .T., cEmpresa, cFilEmp, cSerie , cProcesso) 
	
	If !(UsaColaboracao("1")) .AND. !lAutomato
		RESET ENVIRONMENT
	EndIf

	//-------------------------------------------
	// Libera o Lock
	//-------------------------------------------
	JobSetRunning( cLockFile, .F., nHdlJob )
	
	delClassIntF()

Endif

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} getProcName
Retorna o nome do processo

@param cProcesso		Codigo do processo:	1 - Transmissao
											2 - Monitoramento
											3 - Cancelamento

@return cProcName		Nome do processo

@author  Sergio S. Fuzinaka
@since   30/01/2014
@version 12
/*/
//-------------------------------------------------------------------
function getProcName( cProcesso )

local cProcName := ""

if ( cProcesso == "1" )

	cProcName := "Transmissao"
	
elseif ( cProcesso == "2" )

	cProcName := "Monitoramento"
	
elseif ( cProcesso == "3" )

	cProcName := "Cancelamento"
	
endif

return( cProcName )

//-------------------------------------------------------------------
/*/{Protheus.doc} autoNfeMsg
Funcao que executa conout

@param cMessage		Mensagem que sera apresentada no conout

@author  Sergio S. Fuzinaka
@since   30/01/2014
@version 12
/*/
//-------------------------------------------------------------------
function autoNfeMsg( cMessage, lCompleto, cEmpresa, cFilEmp, cSerie, cProcesso )

default lCompleto	:= .F.

if ( getSrvProfString( "AUTONFE_DEBUG" , "0" ) == "1" )

	if ( lCompleto )
		conout( "[AUTO NFE " + DtoC( date() ) + " - " + time() + " ( Processo: " + allTrim(cProcesso) + " Empresa: " + allTrim(cEmpresa) + " Filial: " + allTrim(cFilEmp) + " Serie: " + allTrim(cSerie) + " ) ] " + allTrim(cMessage)+CRLF )
	else
		conout( "[AUTO NFE " + DtoC( date() ) + " - " + time() + " ] " + allTrim(cMessage)+CRLF )
	endif
	
endif 

return

//-------------------------------------------------------------------
/*/{Protheus.doc} getJobsSecName
Retorna os nomes dos jobs secundarios para execucao

@param cProcesso		Codigo do processo:	1 - Transmissao
											2 - Monitoramento
											3 - Cancelamento
@param cEmpresa			Codigo da Empresa
@param cFilial			Codigo da Filial da Empresa
@param cSerie			Serie do documento

@return aReturn			Array com os nomes do jobs secundarios

@author  Sergio S. Fuzinaka
@since   30/01/2014
@version 12
/*/
//-------------------------------------------------------------------
static function getJobsSecName()

local nX		:= 0
local aReturn	:= {}
local aJobsName	:= { "autonfetrans", "autonfemon", "autonfecanc" }

for nX := 1 To  __nThreads

	aadd( aReturn, lower( aJobsName[val(__cProcesso)] + __cEmpresa + __cFilEmp + __cSerie + StrZero(nX,2) + ".lck" ) )

next

return( aReturn )



