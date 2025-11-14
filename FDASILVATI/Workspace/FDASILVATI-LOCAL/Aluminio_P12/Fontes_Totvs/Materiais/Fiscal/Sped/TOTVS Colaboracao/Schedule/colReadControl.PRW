#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "TBICONN.CH"  
#INCLUDE "PARMTYPE.CH"

#DEFINE FT_NAME	1
#DEFINE FT_DATE	3
#DEFINE FT_TIME	4

Static __cDirIn	:= ""
Static __cDirLido	:= ""
Static __cDirOut	:= ""
Static __lGeraLog	:= .F.
//------------------------------------------------------------------
/*/{Protheus.doc} colReadDocs
Raliza o controle de leitura dos documentos.

@author  Rafael Iaquinto
@since   30/01/2014
@version 12
/*/
//------------------------------------------------------------------
function colReadDocs()

local cBarra		:= If(isSrvUnix(),"/","\")
local cProcesso	:= "colabautoread"
local cLockFile 	:= ""
local cDirIn		:= Alltrim( GetNewPar("MV_NGINN","\Neogrid\bin\IN") )
local cDirOut		:= Alltrim( GetNewPar("MV_NGOUT","\Neogrid\bin\OUT") )
local cDirLido	:= Alltrim( GetNewPar("MV_NGLIDOS","\Neogrid\bin\LIDOS") )


local nX			:= 0
local nHdlJob		:= 0

__lGeraLog	:= getSrvProfString( "COLAUTOREAD_DEBUG" , "0" ) == "1" 

// Valida parametro MV_NGINN e MV_NGLIDOS
if Empty( Alltrim( cDirIn ) ) .Or. !ExistDir(cDirIn) 
	
	ColReadMsg( 'Parametro [ MV_NGINN ] nao configurado ou diretorio configurado nao existe.' )

elseif Empty( Alltrim( cDirLido ) ) .Or. !ExistDir( cDirLido )
	
	ColReadMsg( 'Parametro [ MV_NGLIDOS ] nao configurado ou diretorio configurado nao existe.'  )
	
else
	
	//-------------------------------------------
	// Inicializacao das variaveis
	//-------------------------------------------
	
	//Verifica os diretórios
	if SubStr( cDirIn, Len(cDirIn) )<> cBarra
		__cDirIn := cDirIn+cBarra
	Else
		__cDirIn := cDirIn
	endif
	
	if SubStr( cDirLido, Len(cDirLido) )<> cBarra
		__cDirLido := cDirLido+cBarra
	else
		__cDirLido := cDirLido
	endif
	
	if SubStr( cDirOut, Len(cDirOut) )<> cBarra
		__cDirOut := cDirOut+cBarra
	else
		__cDirOut := cDirOut
	endif
	
	cProcName	:= cProcesso
	cLockFile 	:= ""	
	
	//-------------------------------------------
	// Montagem do arquivo do job principal
	//-------------------------------------------
	cLockFile := lower( cProcName ) + ".lck"
	
	//---------------------------------------------
	// Verifica se a thread principal esta rodando
	//---------------------------------------------
	for nX := 1 To 2
	
		if !jobIsRunning( cLockFile )
		
			nHdlJob := JobSetRunning( cLockFile, .T. )
			
			If ( nHdlJob > 0 )
		
				ColReadMsg( "Iniciando o processo principal de " + cProcName ) 
				
				colReadControl()
				
			Endif
			
			//-------------------------------------------
			// Libera o Lock
			//-------------------------------------------
			JobSetRunning( cLockFile, .F., nHdlJob )
			
			ColReadMsg( "Finalizando o processo principal de " + cProcName ) 
				
			Exit
				
		Else
			
			//-------------------------------------------
			// Thread principal em Lock
			//-------------------------------------------
			ColReadMsg( "Falha na inicialização do processo de " + cProcName + ", outro processo já iniciado." ) 
			
			sleep( 3000 )
			
		Endif
	
	next
	
endif

return

//-------------------------------------------------------------------
/*/{Protheus.doc} colReadControl
Funcao que controla a execucao dos jobs dos processos do Schedule do 
TOTVS Colaboração.
  

@author  Rafael Iaquinto
@since   24/07/2014
@version 11.8
/*/
//-------------------------------------------------------------------
static function colReadControl( )

local aDocs			:= {}
Local aCodEdi			:=  &(GetNewPar("MV_COLEDI",'{}'))  //verifica qual modelo de documento sera utilizado no schedulle
										
local nX			:= 0
local ny			:= 0

local lProcessa	:= .F.

local cMsgProc	:= ""

If Empty(aCodEdi)
	aCodEdi := {"ALL"} 
Endif	


ColReadMsg( "JOB Iniciado" )
for nX := 1 to len(aCodEdi)
	
	aDocs	:= {}
	cMsgProc := ""
	// Executa o filtro no diretório
	aDocs := executeFilter( aCodEdi[nX] )
		
	if len( aDocs ) > 0 
		
		ColReadMsg( "Iniciando processamento dos arquivos - " + aCodEdi[nX] )
		
		for ny := 1 to len( aDocs )						
			
			ColReadMsg( "Adicionando arquivo ["+ aDocs[ny][1] +"] a base de dados( Contagem: "+allTrim(str(ny))+" )" )
			
			if processaarquivo( aDocs[nY] ,@cMsgProc )
				ColReadMsg( "Arquivo ["+ aDocs[ny][1] +"] adicionado com sucesso." )
				
				ColReadMsg( "Movendo arquivo ["+ aDocs[ny][1] +"] para diretorio de arquivos lidos." )
				
				if movearquivo(  aDocs[nY][FT_NAME] , @cMsgProc)
					ColReadMsg( "Arquivo ["+ aDocs[ny][FT_NAME] +"] movido!"  )
				else
					ColReadMsg( "Arquivo ["+ aDocs[ny][FT_NAME] +"] não foi movido! " + cMsgProc )
				endif				
							
			else
				ColReadMsg( "Arquivo ["+ aDocs[ny][1] +"] não foi adiconado - "+ cMsgProc  )
			endif		
		
		next ny
		
		ColReadMsg( "Finalizado processamento dos arquivos - "+ aCodEdi[nX]  )
	else
		ColReadMsg( "Sem documentos a serem processados!"  )	
	endif
	
next nx	
	
ColReadMsg( "JOB Finalizado" )

return

//-----------------------------------------------------------------------
/*/{Protheus.doc} executeFilter
Funcao Converte arquivo XML em String

@author  Rafael Iaquinto
@since   24.07.2014
@version 11.9

@param	cCodEdi	Codigo iniical do documento da neogrid, se for passado
					'ALL' será considerado todos e o fitro será *.xml.

@return aDocs 
/*/
//-----------------------------------------------------------------------
static function executeFilter( cCodEdi )

local cFiltro	:= ""
local aDocs	:= {}

if cCodEdi == "ALL"
	cFiltro := "*.xml"	
else
	cFiltro := cCodEdi+"*"
endif

aDocs	:= Directory( __cDirIn+cFiltro )

aSort(aDocs,,,{|x,y| DToC(x[3])+x[4] < DToC(y[3])+y[4]})

return aDocs
//-------------------------------------------------------------------
/*/{Protheus.doc} processaarquivo
Processa o arquivo passado, gravando na tabela CKO 

TOTVS Colaboração.

@param	 aDadosArq		Dados do arquivo retornado da função Directory.  
@param	 cMsg			Mensagem para retornar o erro caso ocorra algum.  

@return lOk			.T. se conseguir processar o arquivo.

@author  Rafael Iaquinto
@since   24/07/2014
@version 11.8
/*/
//-------------------------------------------------------------------
static function processaarquivo( aDadosArq, cMsg )

local lOk	:= .T.
local lNewReg	:= .T.

local nOrder1	:= 0
local nRecno1	:= 0

local cXMl		:= ""

if convfile( @cXMl, aDadosArq[FT_NAME],__cDirIn, @cMsg )
	
	nOrder1	:= CKO->( indexOrd() )
	nRecno1	:= CKO->( recno() )
			
	CKO->(dbSetorder(1))
	
if CKO->(dbseek(PadR(lower(SubStr(aDadosArq[1],1,26)+".xml"),LEN(CKO->CKO_ARQUIV))))
		lNewReg	:= .F.	
	endif
	
	Begin Transaction
		
		reclock("CKO",lNewReg)						
		CKO->CKO_ARQUIV	:= lower(SubStr(aDadosArq[1],1,26)+".xml")
		CKO->CKO_CODEDI	:= SubStr(aDadosArq[FT_NAME],1,3)
		CKO->CKO_XMLRET	:= cXMl
		CKO->CKO_DT_RET	:= aDadosArq[FT_DATE] //Data do arquivo 			
		CKO->CKO_HR_RET	:= aDadosArq[FT_TIME] //Hora do arquivo
		CKO->CKO_DT_IMP	:= Date() //Data da importacao pelo Schedule
		CKO->CKO_HR_IMP	:= Time() //Hora da importacao pelo Schedule
		CKO->CKO_STATUS	:= ColCKOStatus()[2][1]
		CKO->CKO_DESSTA	:= ColCKOStatus()[2][2]
		CKO->CKO_FLAG		:= "0"							
		CKO->( msUnlock() )
					
	End Transaction		
	
	CKQ->( dbSetOrder( nOrder1 ) )
	CKQ->( dbGoTo( nRecno1 ) )
	
	MsUnLockAll()
else
	lOk := .F.
endif

return ( lOk )


//-----------------------------------------------------------------------
/*/{Protheus.doc} convfile
Funcao Converte arquivo XML em String

@author  Rafael Iaquinto
@since   24.07.2014
@version 11.9
/*/
//-----------------------------------------------------------------------
Static Function convfile(cXml,cFile,cDir,cMsg)

Local lRet	:= .T.
Local cLine	:= ""

PARAMTYPE 0 VAR cXml	AS CHARACTER
PARAMTYPE 1 VAR cDir	AS CHARACTER
PARAMTYPE 2 VAR cFile AS CHARACTER
PARAMTYPE 3 VAR cMsg  AS CHARACTER

If FT_FUse( cDir + cFile ) >= 0

	cLine	:= ""
	cXml	:= ""
		
	While !FT_FEof() 
		cLine := FT_FReadLn()
		If ( Len(cLine) < 1023 )
			cXml += Alltrim(cLine)
		Else
			cLine := ""
			While .T.
				If ( Len(FT_fReadLn()) < 1023 )
					cLine	+= FT_FReadLn()
					cXml	+= cLine
					Exit
				Else
					cLine += FT_FReadLn()				
					FT_FSkip()
				Endif
			Enddo
		Endif
		FT_FSkip()
	Enddo
	
	//-- Fecha o arquivo aberto
	FT_FUSE()
				
Else
	
	lRet := .F.
	cMsg := "Nao foi possível ralizar a abertura do arquivo."
	
Endif
	
Return( lRet )

//-------------------------------------------------------------------
/*/{Protheus.doc} movearquivo
Move o arquivo passado, para a pasta de arquivos lidos. 

@param	 cNomeArq		Nome do arquivo.  
@param	 cMsg			Mensagem para retornar o erro caso ocorra algum.

@return lOk			.T. se conseguir processar o arquivo.

@author  Rafael Iaquinto
@since   24/07/2014
@version 11.8
/*/
//-------------------------------------------------------------------
static function movearquivo(cNomeArq , cMsg)

local lOk	:= .T.

if ( __CopyFile( __cDirIn+cNomeArq, __cDirLido+cNomeArq  ) )
	Ferase( __cDirIn+cNomeArq )
	
else
	lOk	:= .F.
	cMsg := "Não foi possível mover o arquivo.)	
endif

return lOk

//-------------------------------------------------------------------
/*/{Protheus.doc} ColReadMsg
Funcao que executa conout

@param cMessage		Mensagem que sera apresentada no conout

@author  Rafael Iaquinto
@since   25/07/2014
@version 11.8
/*/
//-------------------------------------------------------------------
function ColReadMsg( cMessage )

if ( __lGeraLog )
	
	conout( "[COLABORACAO " + DtoC( date() ) + " - " + time() + " ] " + allTrim(cMessage) + CRLF )		

endif 

return
