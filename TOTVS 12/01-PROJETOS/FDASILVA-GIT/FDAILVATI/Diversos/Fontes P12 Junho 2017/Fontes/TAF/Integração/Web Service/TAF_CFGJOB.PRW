#INCLUDE "TOTVS.CH"

//----------------------------------------------------------------------------
/*/{Protheus.doc} TAF_CFGJOB 

@author Evandro dos Santos O. Teixeira
@since 29/05/2017
@version 1.0
/*/
//--------------------------------------------------------------------------- 
Main Function TAF_CFGJOB()

	Local cJobName 		as character
	Local cSecao 			as character
	Local cInstances		as character
	Local cArqAppSrv		as character
	Local nMin				as numeric
	Local nMax				as numeric
	Local nMinFree		as numeric
	Local nInc				as numeric
	Local nRefreshRate 	as numeric
	Local aInstances		as array
	
	cJobName := "TAF_ACCEPT"
	cSecao	  := "TAF_CFGJOB"
	cArqAppSrv := getAdv97()
	
	cInstances := getPvProfString(cSecao,'Instances','',cArqAppSrv)
	aInstances := StrTokArr(cInstances,",")
	
	nMin 		:= IIf(Len(aInstances) > 0,Val(aInstances[1]),1)
	nMax 		:= IIf(Len(aInstances) > 1,Val(aInstances[2]),1)
	nMinFree 	:= IIf(Len(aInstances) > 2,Val(aInstances[3]),0)
	nInc 		:= IIf(Len(aInstances) > 3,Val(aInstances[4]),0)
	nRefreshRate := Val(getPvProfString( cSecao , 'RefreshRate' , '' , cArqAppSrv ))
	
	ManualJob(cJobName,;
		GetEnvServer(),;
		"IPC"/*Type*/,;
		"TAF_START"/*OnStart*/,;
		"TAF_CONNECT"/*OnConnect*/,;
		""/*OnExit*/,;
		""/*SessionKey*/,;
		nRefreshRate,;
		nMin,;
		nMax,;
		nMinFree,;
		nInc)

Return Nil 

//----------------------------------------------------------------------------
/*/{Protheus.doc} TAF_START 
Função executada na abertura do TAF_ACCEPT.

@author Evandro dos Santos O. Teixeira
@since 29/05/2017
@version 1.0
/*/
//--------------------------------------------------------------------------- 
Function TAF_START()

	Local cSecao 		as character
	Local cArqAppSrv	as character
	Local cEmpresa 		as character
	
	cSecao	 	:= "TAF_CFGJOB"
	cArqAppSrv	:= getAdv97()
	cEmpresa 	:= getPvProfString( cSecao , 'PrepareIn' , '' , cArqAppSrv )
	
	ConOut( "[TAF_CFGJOB][TAF_START] Starting JobTafWS - Thread: " + allTrim( str( ThreadId() ) ) )
	
	RpcSetType( 3 )
	RpcSetEnv( cEmpresa , , , , , , , , , .T. , )
	
	ConOut( "[TAF_CFGJOB][TAF_START] Started [RpcSetEnv] JobTafWS - Thread: " +  allTrim( str( ThreadId() ) ) )

Return .T.

//----------------------------------------------------------------------------
/*/{Protheus.doc} TAF_CONNECT 
Função de conexão com as threads criadas pela função TAF_START sob custódia do 
TAF_CFGJOB.

@cFunction - Nome da Função que a cFuncIPC irá executar
@cUId	- Identificador da sessão de Variáveis Globais.
@cChave - Identificador da chave (tabela X) HashMap
@cValorR - Variável onde será armazenado o valor da chave ("Tabela A").
@aQryParam - Parâmetros de entrada do WSREST (Header)
@cBody - Mensagem enviada no Body dos métodos WSREST (body)

@author Evandro dos Santos O. Teixeira
@since 29/05/2017
@version 1.0
/*/
//--------------------------------------------------------------------------- 
Function TAF_CONNECT( cFunction , cUId , cChave , cValorR , aQryParam , cBody )

	Local oBlock as object 

	Default aQryParam := {}
	Default cChave := ""
	Default cBody := ""
	
	oBlock := nil

    ConOut("[TAF_CFGJOB][TAF_CONNECT] Started IPCGo [InitializeProcess]")
	lRet := VarBeginT(cUId,cChave)
	lRet := VarSetXD(cUId,cChave,1)
	
	oBlock := ErrorBlock( { |e|jobCfgErro(e) , TAFFinishWS( cChave , cUId , cValorR , {} , 9 )  } )
	
	BEGIN SEQUENCE
	    ConOut("[TAF_CFGJOB][TAF_CONNECT] Calling " + cFunction + "- TAF_Connect")
		&cFunction.(cUId,cChave,cValorR,aQryParam,cBody)
	RECOVER
		//lRet := VarBeginT(cUId,cChave)
	    //lRet := VarSetXD(cUId,cChave,9)
	    //lRet := VarEndT(cUId,cChave)
	    TAFFinishWS( cChave , cUId , cValorR , aRetorno , 9 )
	    
	END SEQUENCE
	
	ErrorBlock( oBlock )	

Return .T.

//----------------------------------------------------------------------------
/*/{Protheus.doc} jobCfgErro 
Função executada pelo ErrorBlock da função TAF_CONNECT.

@author Evandro dos Santos O. Teixeira
@since 29/05/2017
@version 1.0
/*/
//--------------------------------------------------------------------------- 
Static Function jobCfgErro(e)
	conOut( '[TAF_CFGJOB][TAF_CONNECT][ERROR] ' + Chr(10)+ e:Description + Chr(10)+ e:ErrorStack)
Return Nil

//----------------------------------------------------------------------------
/*/{Protheus.doc} TAFCALLIPC 
Executa o IPCGo nas Theads criadas pelo Job TAF_CFGJOB.

@cFuncIPC	- Nome da função(Job) para execução do IPGGo (pool de Jobs)
@cFuncREST - Nome da Função que a cFuncIPC irá executar
@cUId	- Identificador da sessão de Variáveis Globais.
@cChave - Identificador da chave (tabela X) HashMap
@cValorR - Variável onde será armazenado o valor da chave ("Tabela A").
@aQryParam - Parâmetros de entrada do WSREST (Header)
@cBody - Mensagem enviada no Body dos métodos WSREST (body)

@author Evandro dos Santos O. Teixeira
@since 29/05/2017
@version 1.0
/*/
//--------------------------------------------------------------------------- 
Function TAFCALLIPC(cFuncIPC,cFuncREST,cUId,cChave,cValorR,aQryParam,cBody)

	Local nTry	as numeric
	Local bBlock as codeblock 
	Local nVal as numeric 

	Default aQryParam := {}
	Default cBody := ""
	
	nTry := 0

	ConOut("[TAF_CFGJOB][TAFCALLIPC] Calling IPCGo - " + cFuncREST )

	lRet := IPCGo(cFuncIPC,cFuncREST,cUId,cChave,cValorR,aQryParam,cBody)
	
	ConOut( "[TAF_CFGJOB][TAFCALLIPC] Waiting IPCGo - " + cFuncREST)
	
	if lRet
		
		lRet := .F.
		
		while(lRet == .F.)
			
		  	lRet := VarGetXD(cUId,cChave,@nVal)
		  	  	
		  	if nTry >= 150
				TAFFinishWS(cChave,cUId,'',{},9)
				Exit
			endif
			
			If checkBeginCall(lRet,@nTry) 		
		  		lRet := checkEndCall(cUId,cChave,@nTry)
		   	EndIf
		end
	else
		ConOut( "[TAF_CFGJOB][TAFCALLIPC][ERROR] IPCGo - " + cFuncREST)
	endIf
	   
	ConOut( "[TAF_CFGJOB][TAFCALLIPC] Finished IPCGo - " + cFuncREST)
	
Return Nil

//----------------------------------------------------------------------------
/*/{Protheus.doc} checkEndCall 
Verifica se o processamento do Job em execução foi Finalizada.
obs. A utilização do VarBeginT é para verificar se a seção (cUId) teve a transação
finalizada.

@cUId	- Identificador da sessão de Variáveis Globais.
@cChave - Identificador da chave (tabela X) HashMap.
@nTry - Numero de verificações de finalização do Job.

@author Evandro dos Santos O. Teixeira
@since 29/05/2017
@version 1.0
/*/
//--------------------------------------------------------------------------- 
Static Function checkEndCall(cUId,cChave,nTry)

	Local nVal as numeric 
	Local lRetEnd as logical
		
	lRetEnd := .F.
	nVal := 0
	
	lRetEnd :=  VarBeginT(cUId,cChave) .and. VarGetXD(cUId,cChave,@nVal) .and. ( nVal == 3 .or. nVal == 9 )
	
	If !lRetEnd
		Sleep(100)
		nTry++
	Else
		nTry := 0
	EndIf

Return lRetEnd

//----------------------------------------------------------------------------
/*/{Protheus.doc} checkBeginCall 
Verifica se o Job foi iniciado, caso contratio soma +1 em nTry

@lRetGet - Retorno da função VarGetXD (verifica se houve inserção de conteudo
na varialve nVal)
@nTry - Numero de verificações de inicio do Job.

@author Evandro dos Santos O. Teixeira
@since 29/05/2017
@version 1.0
/*/
//--------------------------------------------------------------------------- 
Static Function checkBeginCall(lRetGet,nTry)
	If !lRetGet
		Sleep(100)
		nTry++
	Else 
		nTry := 0
	Endif
Return (lRetGet)

//----------------------------------------------------------------------------
/*/{Protheus.doc} TAFFinishWS 
Seta os valores de retorno e de finalização do Job

@cChave - Identificador da chave (tabela X) HashMap
@cUId	- Identificador da sessão de Variáveis Globais.
@cValorR - Variável onde será armazenado o valor da chave ("Tabela A").
@aRetorno - Array de Retorno para a Thread principal.
@nVal - Valor de estado com o estado da chave (cChave).
1 - Job Iniciado
3 - Job Finalizado
9 - Encerramento em virtude de Erros

@author Luccas Curcio
@since 29/05/2017
@version 1.0
/*/
//--------------------------------------------------------------------------- 
function TAFFinishWS( cChave, cUId , cValorR , aRetorno , nVal)

local lRet as logical

lRet := VarSetAD( cUId , cValorR , aRetorno )
lRet := VarSetXD( cUId , cChave , nVal )
lRet := VarEndT( cUId , cChave )

return lRet