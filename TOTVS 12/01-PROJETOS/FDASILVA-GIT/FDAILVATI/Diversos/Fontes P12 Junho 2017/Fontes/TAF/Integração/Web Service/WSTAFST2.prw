#INCLUDE "TOTVS.CH"
#INCLUDE "RESTFUL.CH"
#INCLUDE "WSTAFST2.CH"

#DEFINE N_TAFKEY			01
#DEFINE N_TAFTICKET		02
#DEFINE N_ST2_OK			03
#DEFINE N_ST2_STATUS		04
#DEFINE N_XERP_OK			05
#DEFINE N_XERP_STATUS	06
#DEFINE N_XERP_COD_ERR	07
#DEFINE N_XERP_TIK_ERR	08
#DEFINE N_XERP_DET_ERR	09
#DEFINE N_TAF_STATUS		10
#DEFINE N_TAF_ACTIVE		11
#DEFINE N_ST2_PRIORIT	12
#DEFINE N_ST2_QUEUE		13

#DEFINE N_TAM_RESPONSE 	13
STATIC MAXSIZE_FILE := 850000 //bytes

//----------------------------------------------------------------------------
/*/{Protheus.doc} WSTAFST2 
WS para o recebimento de registros de integração para modulo TAF utilizando
a tabela compartilhada TAFST2.


@author Evandro dos Santos O. Teixeira
@since 02/01/2017
@version 1.0
@link http://tdn.totvs.com/pages/viewpage.action?spaceKey=TAF&title=Web+Service+REST

/*/
//--------------------------------------------------------------------------- 
WSRESTFUL WSTAFST2 DESCRIPTION STR0001 //"Serviço de Integração ERP x TAF" 

	WSDATA ticketCode 	AS STRING
	WSDATA registryKey 	AS STRING
	WSDATA startRecNo		AS INTEGER
	WSDATA searchMode 	AS INTEGER 
	

	WSMETHOD GET 		DESCRIPTION STR0002 PRODUCES APPLICATION_JSON //"Método para consulta dos registros integrados utilizando o TafTicket ou TafKey. "    
	WSMETHOD POST 	DESCRIPTION STR0003 PRODUCES APPLICATION_JSON //"Método de Remessa para integração de registros na tabela compartilhada TAFST2."   
	WSMETHOD DELETE 	DESCRIPTION STR0004 PRODUCES APPLICATION_JSON //"Método de Exclusão de registros utilizando o TafTicket."

END WSRESTFUL

//----------------------------------------------------------------------------
/*/{Protheus.doc} GET 
Método de consulta principal do Serviço WSTAFST2.

@ticketCode	- Parâmetro para retorno das informações filtrando o resultado 
pelo TAFTICKET, obrigatório caso registryKey não seja informado.

@registryKey	- Parâmetro para retorno das informações filtrando o resultado 
pelo TAFKEY, obrigatório caso ticketCode não seja informado.

@startRecNo	- RecNo Inicial que a consulta deve considerar para o filtro dos
Registros.

@searchMode 	- Modo de pesquisa, quando não informado o response retorna 
todos os TAFKEYs relacionados a busca, quando igual a 1 retorna a última 
ocorrência do TAFKEY, quando igual a 2 retorna a última ocorrência válida 
do TAFKEY. Este parâmetro é útil quando o mesmo TAFKEY é enviado em vários 
TAFTICKET diferentes. 

@author Evandro dos Santos O. Teixeira
@since 02/01/2017
@version 1.0
/*/
//--------------------------------------------------------------------------- 
WSMETHOD GET QUERYPARAM ticketCode, registryKey, startRecNo, searchMode  WSREST  WSTAFST2

	Local aQryParam	as array
	Local lRet 		as logical
	Local nVal			as numeric
	Local nI			as numeric
	Local cUId			as character
	Local aRetorno 	as array
	Local cFuncIPC	as character
	Local cFuncREST	as character
	Local cChave		as character
	Local cValorR		as character

	cFuncIPC := "TAF_ACCEPT"
	cFuncREST := "TAFWST2GET"
	cUId := "HTTPTAF_" + AllTrim(Str(Randomize(1,999)))
	cChave := "GET"
	cValorR := "respGET"
	
	lRet := VarSetUID(cUId, .T.)

	aQryParam	:= {}
	aRetorno	:= {}
	
	::SetContentType("application/json")
	
	aAdd(aQryParam,::ticketCode)
	aAdd(aQryParam,::registryKey)
	aAdd(aQryParam,::startRecNo)
	aAdd(aQryParam,::searchMode)
   
   TAFCALLIPC(cFuncIPC,cFuncREST,cUId,cChave,cValorR,aQryParam)
      
  	lRet2 := VarGetAD(cUId,cValorR,@aRetorno) 
  	
  	If !Empty(aRetorno)
		If aRetorno[1]
			For nI := 1 To Len(aRetorno[2])
				::Self:SetResponse(aRetorno[2][nI])
			Next nI
		Else
			SetRestFault(aRetorno[3],aRetorno[4])
			lRet := .F.
		EndIf
	EndIf
		
Return lRet  

//----------------------------------------------------------------------------
/*/{Protheus.doc} TAFWST2GET 
Função de consulta do serviço WSTAFST2.
Essa função é chamada pelo serviço TAF_CFGJOB via IPGo, está implementação
é utilizada exclusivamente nos serviços REST do TAF.

@cUId	- Identificador da sessão de Variáveis Globais.
@cChave - Identificador da chave (tabela X) HashMap
@cValorR - Variável onde será armazenado o valor da chave ("Tabela A").
@aQryParam - Parâmetros de entrada do método GET.

@author Evandro dos Santos O. Teixeira
@since 30/05/2017
@version 1.0
/*/
//--------------------------------------------------------------------------- 		
Function TAFWST2GET(cUId,cChave,cValorR,aQryParam)

	Local cTabST2		as character 
	Local cTabXErp	as character
	Local cAliasTab	as character
	Local cMod			as character
	Local cMsgErr		as character
	Local cAliasTaf	as character
	Local cAliasSt2	as character
	Local cAliasTrb	as character
	Local cAliasXErp	as character
	Local aErros		as array 
	Local aResponse	as array
	Local aRetorno 	as array 
	Local aAuxRegs	as array 
	Local aErrosXErp 	as array 
	Local nX			as numeric
	Local nLastRecNo	as numeric
	Local nMaxRecNo	as numeric
	Local nSizeFile	as numeric
	Local lLastReg	as logical
	Local lValido		as logical
	Local lVirgula	as logical
	Local lLastReg	as logical
	Local lValido		as logical
	Local lOk			as logical
	Local ticketCode 	as character
	Local registryKey	as character
	Local startRecNo	as numeric
	Local searchMode	as numeric
	Local nCodErr		as numeric
	Local lFldPriority	as logical
	Local lFldQueue		as logical
	
	cTabST2	:= 'TAFST2'
	cTabXErp	:= 'TAFXERP'
	cAliasTab	:= ''
	cMod		:= ''
	cMsgErr	:= ''
	cAliasTaf	:= ''
	cAliasSt2	:= getNextAlias()
	cAliasTrb	:= getNextAlias()
	cAliasXErp	:= getNextAlias()
	aErros		:= {}
	aAuxRegs	:= {}
	aErrosXErp	:= {}
	nX			:= 0
	nLastRecNo	:= 0
	nMaxRecNo	:= 0
	nSizeFile	:= 0
	nCodErr	:= 0
	lVirgula	:= .F.
	lLastReg 	:= .F.
	lValido	:= .F.
	lOk			:= .T.
	aRetorno	:= Array(4)
	ticketCode 	:= aQryParam[1]
	registryKey 	:= aQryParam[2]
	startRecNo 	:= aQryParam[3]
	searchMode		:= aQryParam[4]
	cMsgErr 		:= ""
	aResponse		:= {}
	lFldPriority	:= .F.
	lFldQueue		:= .F.
	
	Do Case
		Case ValType(startRecNo) == "U" 
			nCodErr := 101 
			cMsgErr := STR0038 //"É obrigatório o envio do parâmetro startRecNo"
			lOk := .F.
		Case Empty(AllTrim(ticketCode)) .And. Empty(AllTrim(registryKey))
			nCodErr := 101 
			cMsgErr := STR0006 //"É obrigatório o envio do parâmetro ticketCode ou registryKey"
			lOk := .F.
		Case !Empty(searchMode) 
			If searchMode != 1 .And. searchMode != 2
				nCodErr := 103
				cMsgErr := STR0009 //"O parâmetro searchMode deve ser preenchido com 1 ou 2."
				lOk := .F.
			Else 
				lLastReg := searchMode == 1 .Or. searchMode == 2
				lValido  := searchMode == 2
			EndIf
	EndCase
	
	If lOk
		xTAFCriaTB(,,cTabST2,cAliasST2,,,,,,,, @aErros,)
		If Len( aErros ) > 0
			nCodErr := 102 
			cMsgErr := STR0007 ///"Erro na Criacao/Abertura da tabela TAFST2."
			lOk := .F.
		Else
			xTAFCriaTB(,,cTabXErp,cAliasXErp,,,,,,,, @aErros,)
			If Len( aErros ) > 0
				nCodErr := 102 
				cMsgErr := STR0008 //"Erro na Criacao/Abertura da tabela TAFXERP."
				lOk := .F.
			EndIf 
		EndIf
		lFldPriority	:= ( cAliasSt2 )->( fieldPos( "TAFPRIORIT" ) )
		lFldQueue		:= ( cAliasSt2 )->( fieldPos( "TAFSTQUEUE" ) )
		(cAliasSt2)->(dbCloseArea())
	EndIf	
  
	If lOk
	
		aErrosXErp	:= TAFCodErr()
		
		nMaxRecNo := getLastRcN(ticketCode,registryKey,lValido,startRecNo)
		cMod := xSelMod(ticketCode,registryKey)
			
		setResponse(aResponse,'{',@nSizeFile)
		
		If cMod == "key"
			setResponse(aResponse,' "type" : "registryKey"'			,@nSizeFile)
			setResponse(aResponse,',"code" : "' + registryKey + '"'	,@nSizeFile)
		Else
			setResponse(aResponse,' "type" : "ticketCode"'				,@nSizeFile)
			setResponse(aResponse,',"code" : "' + ticketCode 	+ '"'	,@nSizeFile)
		EndIf
		
		setResponse(aResponse,',"items" : [',@nSizeFile)
		
		If nMaxRecNo > 0 .And. consultaRegs(ticketCode,registryKey,@cAliasTrb,lLastReg,lValido,startRecNo,lFldPriority,lFldQueue)
			
			While (cAliasTrb)->(!Eof())  
			
				If nSizeFile <= MAXSIZE_FILE
					aAuxRegs := Array(N_TAM_RESPONSE)
					
		
					aAuxRegs[N_TAFKEY] 			:= (cAliasTrb)->TAFKEY
					aAuxRegs[N_TAFTICKET] 		:= (cAliasTrb)->TAFTICKET
					aAuxRegs[N_ST2_OK] 			:= .T.
					aAuxRegs[N_ST2_STATUS] 		:= (cAliasTrb)->ST2_STATUS
					
					If !Empty((cAliasTrb)->RECXERP)
						aAuxRegs[N_XERP_STATUS] 	:= (cAliasTrb)->XERP_STATUS
						
						If aAuxRegs[N_XERP_STATUS] $ "123" 
							aAuxRegs[N_XERP_OK] 		:= .T.
							seekTAF((cAliasTrb)->ALIAS_TAF,@cAliasTaf,(cAliasTrb)->RECNO_TAF) 
							aAuxRegs[N_TAF_STATUS] 	:= (cAliasTaf)->&(cAliasTaf+"_STATUS")
							aAuxRegs[N_TAF_ACTIVE] 	:= IIf((cAliasTaf)->&(cAliasTaf+"_ATIVO") == '2',.F.,.T.)
						Else
							aAuxRegs[N_XERP_OK] 		:= .F.
							aAuxRegs[N_XERP_COD_ERR]	:= (cAliasTrb)->XERP_CODERR
							aAuxRegs[N_XERP_TIK_ERR]	:= getErrXERP((cAliasTrb)->XERP_CODERR,aErrosXErp)
							
							(cAliasXErp)->(dbGoTo((cAliasTrb)->RECXERP))
							aAuxRegs[N_XERP_DET_ERR] := (cAliasXErp)->TAFERR
							
							if lFldPriority
								aAuxRegs[N_ST2_PRIORIT] := (cAliasTrb)->PRIORITY
							endif 
								
							if lFldQueue
								aAuxRegs[N_ST2_QUEUE] := (cAliasTrb)->STQUEUE
							endif
							
						EndIf
					Else
						aAuxRegs[N_XERP_OK] 		:= .F.
					EndIf
					
					IIf (lVirgula,setResponse(aResponse,',',@nSizeFile),lVirgula := .T.)
			
					setItensResponse(aResponse,aClone(aAuxRegs),cMod,ticketCode,registryKey,@nSizeFile)
					aSize(aAuxRegs,0)
					nLastRecNo := (cAliasTrb)->RECST2
					
					//Flag de Segurança, no BD Progress não consigo utilizar o SELECT TOP
					//por esse motivo tenho que abortar o laço quando é requisitado somente
					//o ultimo registro. (quando é enviado o parâmetro searchMode)
					If lLastReg
						Exit
					EndIf	
				Else
					Exit
				EndIf
				
				(cAliasTrb)->(dbSkip())
			EndDo
			
			nLastRecNo := IIf (nLastRecNo == 0,nLastRecNo := nMaxRecNo,nLastRecNo)
					
		Else
		
			cMsgErr := STR0005 //"Chave de busca não encontrada na tabela compartilhada TAFST2. "
		
			aAuxRegs 						:= Array(N_TAM_RESPONSE)
			aAuxRegs[N_TAFKEY] 			:= ticketCode
			aAuxRegs[N_TAFTICKET] 		:= registryKey
			aAuxRegs[N_ST2_OK] 			:= .F.
			aAuxRegs[N_ST2_STATUS] 		:= .F.
			aAuxRegs[N_XERP_TIK_ERR] 	:= ''
			aAuxRegs[N_XERP_DET_ERR] 	:= cMsgErr
			
			setItensResponse(aResponse,aClone(aAuxRegs),cMod,ticketCode,registryKey,@nSizeFile)
			aSize(aAuxRegs,0)
			
		EndIf
		
		setResponse(aResponse,']'													,@nSizeFile)
		setResponse(aResponse,',"lastRecNo" : ' + AllTrim(Str(nLastRecNo))		,@nSizeFile)
		setResponse(aResponse,',"maxRecNo" : ' + AllTrim(Str(nMaxRecNo))		,@nSizeFile)
		setResponse(aResponse,'}'													,@nSizeFile)
	EndIf
	
	If Select(cAliasTrb) > 0
		(cAliasTrb)->(dbCloseArea())
	EndIf
	If Select(cAliasXErp) > 0
		(cAliasXErp)->(dbCloseArea())
	EndIf
	
	aRetorno[1] := lOk
	aRetorno[2] := aResponse
	aRetorno[3] := nCodErr
	aRetorno[4] := cMsgErr
							
	TAFFinishWS(cChave,cUId,cValorR,aRetorno ,3)
				
Return .T.

//----------------------------------------------------------------------------
/*/{Protheus.doc} POST 
O método POST segue o conceito do próprio método em qualquer outro tipo de
serviço REST, devendo seu conteúdo ser enviado no corpo da mensagem (body) 
no formato json.

@author Evandro dos Santos O. Teixeira
@since 02/01/2017
@version 1.0
/*/
//--------------------------------------------------------------------------- 
WSMETHOD POST WSREST WSTAFST2

	Local lPost		as logical
	Local lRet			as logical
	Local lRet2		as logical
	Local cBody		as character
	Local cChave		as character
	Local cFuncIPC	as character
	Local cFuncREST	as character
	Local cUId			as character
	Local cValorR		as character		
	Local oSelf		as object
	Local nVal       	as numeric
	Local nI			as numeric	
	Local aResponse  	as array
	Local aRetorno	as array
	Local bBlock as codeblock 
	
	cFuncIPC := "TAF_ACCEPT"
	cFuncREST := "TAFWST2POST"
	cChave	:= "POST"
	cUId := "HTTPGET_" + AllTrim(Str(Randomize(1,999)))
	cValorR := 'respPOST'

	lRet := VarSetUID(cUId, .T.)
	lPost		:=	.T.
	cBody		:=	""
  	aRetorno	:= {}
  	nI 			:= 0
  
  	oSelf := ::Self
	cBody := ::GetContent()
	
	If Empty(cBody)
		SetRestFault(104,STR0010) //"Arquivo vazio. "
		lPost := .F.
	Else
		oSelf:SetContentType("application/json")
		TAFCALLIPC(cFuncIPC,cFuncREST,cUId,cChave,cValorR,,cBody)
	EndIf

	lRet2 := VarGetAD(cUId,cValorR,@aRetorno)   
	
	If !Empty(aRetorno)
		If aRetorno[1]
			For nI := 1 To Len(aRetorno[2])
				oSelf:SetResponse(aRetorno[2][nI])
			Next nI
		Else
			SetRestFault(aRetorno[3],aRetorno[4])
			lPost := .F.
		EndIf
	EndIf
	
Return lPost

//----------------------------------------------------------------------------
/*/{Protheus.doc} TAFWST2POST 
Função para a execução do POST do serviço WSTAFST2.
Essa função é chamada pelo serviço TAF_CFGJOB via IPGo, está implementação
é utilizada exclusivamente nos serviços REST do TAF.

@cUId	- Identificador da sessão de Variáveis Globais.
@cChave - Identificador da chave (tabela X) HashMap.
@cValorR - Variável onde será armazenado o valor da chave ("Tabela A").
@aQryParam - Parâmetros de entrada do método GET.
@cBody - Mensagem enviada no Body do POST

@author Evandro dos Santos O. Teixeira
@since 30/05/2017
@version 1.0
/*/
//--------------------------------------------------------------------------- 		
Function TAFWST2POST(cUId,cChave,cValorR,aQryParam,cBody)
	
	Local cAliasST2	as character
	Local cTabST2		as character
	Local cMsgErr		as character
	Local aErros 		as array
	Local nCodErr		as numeric
	Local nRegsInc	as numeric
	Local oJson		as object
	Local aResponse  	as array
	Local aRetorno	as array
	Local lPost 		as logical
	Local lRet 		as logical
	Local lRet2 		as logical
	
	Default cBody		:=	""
	
	oJson		:=	Nil
	lPost		:=	.T.
	lRet 		:= .F.
	lRet2 		:= .F.

	cAliasST2	:= getNextAlias()
	cTabST2	:= 'TAFST2'
	cMsgErr	:= ""
	aErros		:= {}
	aRetorno	:= Array(4)
	aResponse 	:= {}
	nRegsInc	:= 0
	nCodErr	:= 0

	FWJsonDeserialize(cBody,@oJson)
		
	xTAFCriaTB(,,cTabST2,cAliasST2,,,,,,,, @aErros,)
	
	If Len( aErros ) > 0
		nCodErr := 102 
		cMsgErr := STR0007 //"Erro na Criacao/Abertura da tabela TAFST2."
		lPost := .F.
	Else
		If !tafPutSt2(oJson,cAliasST2,@nRegsInc,@aResponse)
			nCodErr := 103 
			cMsgErr := STR0009 //"Erro na gravacao na tabela TAFST2"
			lPost := .F.
		EndIf  
	EndIf	
	
	aRetorno[1] := lPost
	aRetorno[2] := aResponse
	aRetorno[3] := nCodErr
	aRetorno[4] := cMsgErr
	lRet2 := VarSetAD(cUId,cValorR,aRetorno)

	(cAliasST2)->(dbCloseArea())

	TAFFinishWS(cChave,cUId,cValorR,aRetorno ,3)
	
	FreeObj(oJson)

Return lPost 


//----------------------------------------------------------------------------
/*/{Protheus.doc} DELETE 
O método DELETE permite excluir toda a cadeia de integração de um TAFTICKET; 
Um ticket submetido a exclusão tem seus TAFKEYS avaliados, rastreados e 
excluídos, desde a sua inclusão na TAFST2 e TAFXERP até o cadastro no TAF 
caso já tenha ocorrido o Processamento.

@author Evandro dos Santos O. Teixeira
@since 02/01/2017
@version 1.0
/*/
//--------------------------------------------------------------------------- 
WSMETHOD DELETE WSREST WSTAFST2

	Local lPost		as logical
	Local lRet			as logical
	Local lOk			as logical
	Local cBody		as character
	Local cChave		as character
	Local cFuncIPC	as character
	Local cFuncREST	as character
	Local cUId			as character
	Local cValorR		as character		
	Local oSelf		as object
	Local nVal       	as numeric
	Local nI			as numeric	
	Local aResponse  	as array
	Local aRetorno	as array
	Local aTicket		as array
	
	Local bBlock as codeblock 
	
	Private oJson	as object
	
	cFuncIPC := "TAF_ACCEPT"
	cFuncREST := "TAFWST2DEL"
	cChave	:= "DELETE"
	cUId := "HTTPGET_" + AllTrim(Str(Randomize(1,999)))
	cValorR := 'respDEL'

	lRet := VarSetUID(cUId, .T.)
	lOk		:=	.T.
	cBody		:=	""
  	aRetorno	:= {}
  	aTicket	:= {}
  	nI 			:= 0
  
  	oSelf := ::Self
	cBody := ::GetContent()
	
	FWJsonDeserialize(cBody,@oJson)
	
	If Type("oJson:deleteTicket") == "U"
		SetRestFault(104,STR0013) //"Campo deleteTicket não declarado na raiz do arquivo."
		lOk := .F.
	Else
		For nI := 1 To Len(oJson:deleteTicket)
			If Type("oJson:deleteTicket[" + AllTrim(Str(nI)) + "]:ticketCode") == "U"
				SetRestFault(104,STR0014 + AllTrim(Str(nI)) + STR0015) //"Campo ticketCode não informado ou incorreto na posição " # " do arquivo."
				lOk := .F.
				Exit
			Else
				aAdd(aTicket,oJson:deleteTicket[nI]:ticketCode)
			EndIf
		Next nI
	EndIf   
	
	If lOK
	
		TAFCALLIPC(cFuncIPC,cFuncREST,cUId,cChave,cValorR,aTicket,cBody)
	
		lRet := VarGetAD(cUId,cValorR,@aRetorno) 
		
		TAFDelTicket( aTicket, .T. )
		If ValType(aRetorno) != "U"
			::SetResponse('{')
			If aRetorno[1]
				::SetResponse('"success" : true')
			Else
				::SetResponse('"success" : false')
			EndIf
			::SetResponse('}')
		Else
			::SetResponse('"success" : false')
			lOk := .F.
		EndIf 
	EndIf

Return (lOk)

//----------------------------------------------------------------------------
/*/{Protheus.doc} TAFWST2DEL 
Função para a execução do DELETE do serviço WSTAFST2.
Essa função é chamada pelo serviço TAF_CFGJOB via IPGo, está implementação
é utilizada exclusivamente nos serviços REST do TAF.

@cUId	- Identificador da sessão de Variáveis Globais.
@cChave - Identificador da chave (tabela X) HashMap.
@cValorR - Variável onde será armazenado o valor da chave ("Tabela A").
@aTicket - Tickets para exclusão
@cBody - Mensagem enviada no Body do POST

@author Evandro dos Santos O. Teixeira
@since 02/01/2017
@version 1.0
/*/
//--------------------------------------------------------------------------- 		
Function TAFWST2DEL(cUId,cChave,cValorR,aTicket,cBody)

	Local lRet	as logical
	lRet := .T.
		
	TAFDelTicket(aTicket,.T.)
	TAFFinishWS(cChave,cUId,cValorR,{.T.} ,3)

Return Nil 

//----------------------------------------------------------------------------
/*/{Protheus.doc} setItensResponse 
Função responsavel por criar os itens do response de acordo com o status
dos mesmos nas tabelas TAFST2, TAFXERP e Status do TAF. 

@param aResponse	- Array para atribuição do Json de Response
@param aAuxRegs	- Array com as informações para o Response
@param cMod		- Determina se chave do GET é por TafKey, TafTiket ou Ambos
@param cTicket		- TafTicket enviado na requisição
@param cKey		- TafKey enviado na requisição
@param nSizeFile	- Variavel para controle de paginação

@author Evandro dos Santos O. Teixeira
@since 02/01/2017
@version 1.0
/*/
//---------------------------------------------------------------------------- 
Static Function setItensResponse(aResponse,aAuxRegs,cMod,cTicket,cKey,nSizeFile)

	Local nX as numeric
	Local nJ as numeric

	nX	:= 0
	nJ	:= 0

	setResponse(aResponse,'{',@nSizeFile)
	
	If aAuxRegs[N_ST2_OK] .And. aAuxRegs[N_XERP_OK] 
	
		setResponse(aResponse,' "success" : true '					,@nSizeFile)
		setResponse(aResponse,',"proccessed" : true '					,@nSizeFile)
		setResponse(aResponse,',"description" : "' + STR0016 + '"'	,@nSizeFile) //Registro Processado.

		If cMod == "key"
			setResponse(aResponse,',"ticketCode" : "'  	+ AllTrim(aAuxRegs[N_TAFTICKET]) 	+ '"'	,@nSizeFile)
		Else
			setResponse(aResponse,',"registryKey" : "' 	+ AllTrim(aAuxRegs[N_TAFKEY]) 	+ '"'		,@nSizeFile)
		EndIf
		
		setResponse(aResponse,',"statusCode" : "' 		+ aAuxRegs[N_TAF_STATUS] + '"'						,@nSizeFile)
		setResponse(aResponse,',"statusDescription" : "'	+ getTafDStatus(aAuxRegs[N_TAF_STATUS]) + '"'	,@nSizeFile)
		setResponse(aResponse,',"active" : '				+ IIf(aAuxRegs[N_TAF_ACTIVE],"true","false")		,@nSizeFile)
		

	ElseIf aAuxRegs[N_ST2_OK]
	
		setResponse(aResponse,' "success" : true '		,@nSizeFile)
		setResponse(aResponse,',"proccessed" : false '	,@nSizeFile)
		
		If Empty(aAuxRegs[N_XERP_STATUS])	
		
			If aAuxRegs[N_ST2_STATUS] == "1"
				setResponse(aResponse,',"description" : "' + STR0017 + '" ',@nSizeFile) //Aguardando Processamento.
			ElseIf aAuxRegs[N_ST2_STATUS] == "2"
				setResponse(aResponse,',"description" : "' + STR0018 + '" ',@nSizeFile) //Erro no Processamento.
			Else
				setResponse(aResponse,',"description" : "' + STR0020 + '" ',@nSizeFile) //Registro não encontrado na tabela TAFXERP.
			EndIf
			
		Else
		
			If aAuxRegs[N_XERP_STATUS] == "9"
				setResponse(aResponse,',"description" : "' + STR0019 + '" ',@nSizeFile) //Registro Inconsistente.
			Else
				setResponse(aResponse,',"description" : " " ',@nSizeFile)
			EndIf
			
		EndIf 
		
		If cMod == "key"
			setResponse(aResponse,',"ticketCode" : "'  	+ AllTrim(aAuxRegs[N_TAFTICKET]) 	+ '"',@nSizeFile)
		Else
			setResponse(aResponse,',"registryKey" : "' 	+ AllTrim(aAuxRegs[N_TAFKEY]) 	+ '"',@nSizeFile)
		EndIf
		
		setResponse(aResponse,',"errorCode" : "' 			+ AllTrim(aAuxRegs[N_XERP_COD_ERR]) + '"',@nSizeFile)
		setResponse(aResponse,',"errorDescription" : "' 	+ AllTrim(aAuxRegs[N_XERP_TIK_ERR]) + '"',@nSizeFile)
		setResponse(aResponse,',"errorDetail" : "' 		+ AllTrim(aAuxRegs[N_XERP_DET_ERR]) + '"',@nSizeFile)
		
		if !empty(aResponse[N_ST2_PRIORIT])
			setResponse(aResponse,',"registryPriority" : "' 	+ AllTrim(aResponse[N_ST2_PRIORIT]) + '"',@nSizeFile)
		endif 
			
		if !empty(aResponse[N_ST2_QUEUE])
			setResponse(aResponse,',"integrationQueue" : "' 	+ AllTrim(aResponse[N_ST2_QUEUE]) + '"',@nSizeFile)
		endif
		
	Else
		setResponse(aResponse,' "success" : false'													,@nSizeFile)
		setResponse(aResponse,',"proccessed" : false '												,@nSizeFile)
		setResponse(aResponse,',"description" : "' + STR0039 + '"'									,@nSizeFile) //"Registro não encontrado na tabela TAFST2."
		
		If cMod == "key"
			setResponse(aResponse,',"ticketCode" : "'  	+ AllTrim(aAuxRegs[N_TAFTICKET]) + '"'	,@nSizeFile)
		Else
			setResponse(aResponse,',"registryKey" : "' 	+ AllTrim(aAuxRegs[N_TAFKEY]) + '"'		,@nSizeFile)
		EndIf

	EndIf
	setResponse(aResponse,'}',@nSizeFile)	

Return Nil  

//----------------------------------------------------------------------------
/*/{Protheus.doc} setResponse 
Realiza a atribuição do Response e soma o tamanho do conteúdo do atributo  
para controle da paginação prevenindo assim erros de estouro de memória.

@param aResponse 	- Array para atribuição do Json de Response
@param cContent	- Conteudo do Response
@param nSizeFile	- Variavel para soma do conteudo (bytes)

@return Nil

@author Evandro dos Santos O. Teixeira
@since 09/01/2017
@version 1.0
/*/
//--------------------------------------------------------------------------- 
Static Function setResponse(aResponse,cContent,nSizeFile)
	nSizeFile += Len(cContent)
	aAdd(aResponse,cContent)
Return Nil

//----------------------------------------------------------------------------
/*/{Protheus.doc} tafPutSt2 
Cria o Response para o método POST e realiza a chamada para a função responsavel
por gravar os dados no TAF.

@param oJson 		- Objeto com os dados do POST no formato Json.
@param cAliasST2	- Alias da tabela compartilhada TAFST2
@param nRegsInc	- Contador para o numero de registros incluidos.
@param oClass 		- Objeto da Classe (::Self)

@return lPost		- Indica se o Post pode ser confirmado.

@author Evandro dos Santos O. Teixeira
@since 02/01/2017
@version 1.0
/*/
//--------------------------------------------------------------------------- 
Function tafPutSt2(oJson,cAliasST2,nRegsInc,aResponse)

	Local lPost	as logical 
	Local nZ 		as numeric 
	Local nE 		as numeric
	Local aError	as array
	
	lPost 	:= .T.
	nZ 		:= 0
	nE 		:= 0
	aError	:= {}
	
	Private aRotinas	:= TafRotinas(,,.T.)
	
	aAdd(aResponse,'{"ticketCode" : "'  + oJson:ticketCode + '"')
	aAdd(aResponse,',"registryKey" : [')		
	
	dbSelectArea(cAliasST2)
	For nZ := 1 To Len(oJson:lote)
	
		If nZ > 1
			aAdd(aResponse,',')
		EndIf
	
		aAdd(aResponse,'{"key" : "' + oJson:lote[nZ]:registryKey + '"')
		If st2PutField(oJson:ticketCode,oJson:lote[nZ],@aError,cAliasST2) //st2PutField(oJson:ticketCode,oJson:lote[nZ],@aError,cAliasST2)
			aAdd(aResponse,',"success" : true')
		Else
			aAdd(aResponse,',"success" : false')
			aAdd(aResponse,',"error" : [')
			
			For nE := 1 To Len(aError)
				If nE > 1
					aAdd(aResponse,',')
				EndIf
				aAdd(aResponse,'{"coderr" : ' +  aError[nE][1] + ', "description" : "' +  aError[nE][2] + '"}')
			Next nE
			aAdd(aResponse,']')
			aSize(aError,0)
		EndIf
		aAdd(aResponse,'}') 
	Next nZ

	nRegsInc := nZ - 1
	aAdd(aResponse,']')
	aAdd(aResponse,', "keyAmount" : ' + AllTrim(Str(nRegsInc)) +  ' }')

	aSize(aRotinas,0)

Return lPost

//----------------------------------------------------------------------------
/*/{Protheus.doc} st2PutField 
Realiza a validação e grava os registros nos seus respectivos cadastros.

@param cTicket 	- tafTicket enviado na requisição
@param oJsonSt2	- Item do lote no formato Json
@param aError		- Array para a gravação de possiveis erros na estrutura do
					  aquivo. (passagem por referência)
@param cAliasST2 	- Alias da tabela compartilhada TAFST2.

@return lGrava		- Indica se o registro foi gravado com sucesso.

@author Evandro dos Santos O. Teixeira
@since 02/01/2017
@version 1.0
/*/
//--------------------------------------------------------------------------- 
Static Function  st2PutField(cTicket,oJsonSt2,aError,cAliasST2)

	Local lReturn 	as logical
	Local aJsToST 	as array
	Local nX			as numeric
	Local lGrava		as logical
	Local xVlrCmp	
	Local cFuncaoVal	as character
	Private oJsonItem	 as object
	
	lReturn 	:= .F.
	aJsToST 	:= {}
	nX			:= 0	
	lGrava		:= .T.
	cFuncaoVal	:= ""
	
	//Necessário para a utilização da função Type
	oJsonItem := oJsonSt2
	
	aJsToST	:=	{	{"sourceBranch"			, 	"TAFFIL"	 	,"C",.T.	,""/*"xValidFil"*/}	,; 
						{"messageType"			, 	"TAFCODMSG"	,"C",.T.	,"xValTpMes"}			,;
						{"messageSequential"		, 	"TAFSEQ"		,"C",.T.	,""}					,;
						{"registryType"			, 	"TAFTPREG"		,"C",.T.	,"xValLayout"}		,;
						{"registryKey"			, 	"TAFKEY"		,"C",.T.	,""}					,;
						{"integrationMessage"	,	"TAFMSG"		,"C",.T.	,""}					,;
						{"integrationDate"		,	"TAFDATA"		,"D",.F.	,""}					,;
						{"integrationTime"		,	"TAFHORA"		,"C",.F.	,""}					,;
						{"registryPriority"		,	"TAFPRIORIT"	,"C",.F.	,"xValPriority"}		,;
						{"integrationQueue"		,	"TAFSTQUEUE"	,"C",.F.	,"xValQueue"}		 	}
	
	Default aError	:= {}
	
	 
	BEGIN TRANSACTION 
		If RecLock( cAliasST2, .T.)
			For nX := 1 To Len(aJsToST)
			
				lSkip := .F.
				xVlrCmp := ''
				
				If Type( "oJsonItem:" + aJsToST[ nX , 1 ] ) == "U"
					
					// 800 - Campo não existe na estrutura do JSON
					if aJsToST[ nX , 4 ]
						aAdd(aError,{"800",STR0021 + aJsToST[nX][2]+ " (" + aJsToST[nX][1] + ") " + STR0022}) //"Campo "#"não relacionado na estrutura do arquivo."
						lGrava := .F.
					else
						lSkip := .T. // se o campo não for obrigatório e não for enviado na estrutura, apenas pulo para o próximo
					endif
				Endif
				
				If !lSkip

					// 808 - Valida a estrutura da tabela TAFST2 em relação aos campos enviados no JSON
					if !( cAliasST2 )->( fieldPos( aJsToST[ nX , 2 ] ) )
						aAdd( aError , { "808" , noAcento( "Estrutura da tabela TAFST2 está desatualizada. Campo: " + aJsToST[ nX , 2 ] + " (" + aJsToST[nX][1] + ") " + "não existe na estrutura." ) } )
						lGrava := .F.
					endif
					
					// 801 - Validação de campo obrigatório
					xVlrCmp := &("oJsonItem:" + aJsToST[nX][1])
					If aJsToST[nX][4]
						If Empty(AllTrim(xVlrCmp))
							aAdd(aError,{"801",STR0021 + aJsToST[nX][2]+ " (" + aJsToST[nX][1] + ") " + STR0023}) //"O campo "#" é Obrigatório."
							lGrava := .F.
						EndIf
					EndIf
					
					// Validações/Tramentos especificos dos campos
					cFuncaoVal := aJsToST[nX][5]
					If !(Empty(aJsToST[nX][5]) .Or. &cFuncaoVal.(xVlrCmp,aJsToST[nX],aError))
						lGrava := .F.
					EndIf  
						
				EndIf
				
				If lGrava
					
					if aJsToST[nX][3] == "D" //tratamento para campo data
						xVlrCmp := STOD( xVlrCmp )
					
					elseif aJsToST[nX][2] == "TAFMSG" //tratamento para Base64
					/*+------------------------------------------+
					  | Verificação de Codificação/Criptografia  |
					  +------------------------------------------+*/ 
						xVlrCmp := DeCode64(xVlrCmp)
						If isUTF8(xVlrCmp)
							xVlrCmp := RemoveUTF8(xVlrCmp)
							xVlrCmp := DeCodeUTF8(xVlrCmp)
							If xVlrCmp == Nil
								aAdd(aError,{"806",STR0040 + aJsToST[nX][2]+ " (" + aJsToST[nX][1] + ")" + STR0041}) //"O Xml Contido no campo # apresenta inconsistência na codificação ou criptografia."
								lGrava := .F.
							EndIf
						Endif
					
					elseif aJsToST[nX][2] == "TAFPRIORIT" .And. empty(xVlrCmp) //tratamento para o default de prioridade do registro
						xVlrCmp := '5'
					
					elseif aJsToST[nX][2] == "TAFSTQUEUE" //tratamento para converter o campo de fila
						xVlrCmp := iif( xVlrCmp == '1' , 'F' , '' )
					
					endif
					
					(cAliasST2)->&(aJsToST[nX][2]) := xVlrCmp
				EndIf 
		
			Next nX
			
			If lGrava
				(cAliasST2)->TAFSTATUS := "1'
				(cAliasST2)->TAFTICKET := cTicket
				(cAliasST2)->( dbCommit(), MsUnLock() )
			Else
				DISARMTRANSACTION() 
			EndIf
			
		Else
			lGrava := .F.
		EndIf
	END TRANSACTION 
	
	
	FreeObj(oJsonItem)
	
Return (lGrava)

//----------------------------------------------------------------------------
/*/{Protheus.doc} xValidFil 
Função de validação das Filiais.
Verifica se a filial enviada (sourceBranch)está cadastrada na tabela de 
complemento de empresa

@param xValor 		- Conteúdo do campo
@param aStruCmp	- Array com a estrutura do campo
@param aError		- Array para a gravação de possiveis erros na estrutura do
					  aquivo. (passagem por referência)


@return lReturn	- Indica se a filial está cadastrada no complemento de
					  empresa.

@author Evandro dos Santos O. Teixeira
@since 02/01/2017
@version 1.0
/*/
//--------------------------------------------------------------------------- 
Static Function xValidFil(xValor,aStruCmp,aError)

	Local lReturn as logical
	Local aCodFil	as array
	
	lReturn := .T.
	aCodFil :=	TAFCodFilErp()
	
	If aScan(aCodFil,{|cFil|AllTrim(cFil) == AllTrim(xValor)}) == 0
		aAdd(aError,{"803",STR0024 + aStruCmp[2]+ " (" + aStruCmp[1] + ") " + STR0025}) //"O valor do campo "#" não está cadastro no complemento de empresas."   
		lReturn := .F.
	EndIf
	
Return lReturn

//----------------------------------------------------------------------------
/*/{Protheus.doc} xValTpMes 
Valida o Tipo de Mensagem enviado no arquivo (messageType), o mesmo deve 
ser 1 ou 2.

@param xValor 		- Conteúdo do campo
@param aStruCmp	- Array com a estrutura do campo
@param aError		- Array para a gravação de possiveis erros na estrutura do
					  aquivo. (passagem por referência)


@return lReturn	- Indica se o tipo de mensagem é valido.

@author Evandro dos Santos O. Teixeira
@since 02/01/2017
@version 1.0
/*/
//--------------------------------------------------------------------------- 
Static Function xValTpMes(xValor,aStruCmp,aError)

	Local lReturn as logical
	Local cValor	as character
	
	lReturn := .T.
	cValor := AllTrim(xValor)

	If !(cValor $ "12")
		aAdd(aError,{"802",STR0024 + aStruCmp[2]+ " (" + aStruCmp[1] + ") " + STR0026}) //"O valor do campo "#"deve ser 1 ou 2 (1=txt/2=xml)."
		lReturn := .F.
	Endif

Return lReturn 

//----------------------------------------------------------------------------
/*/{Protheus.doc} xValLayout 
Realiza a validação do layout enviado na integração (registryType) utilizando
a rotina de controle de funções (TafRotinas).

@param xValor 		- Conteúdo do campo
@param aStruCmp	- Array com a estrutura do campo
@param aError		- Array para a gravação de possiveis erros na estrutura do
					  aquivo. (passagem por referência)


@return lReturn	- Indica se o tipo de mensagem é valido.

@author Evandro dos Santos O. Teixeira
@since 02/01/2017
@version 1.0
/*/
//--------------------------------------------------------------------------- 
Static Function xValLayout(xValor,aStruCmp,aError)

	Local lReturn := .T.

	If aScan(aRotinas,{|cLay|AllTrim(cLay[4]) == AllTrim(xValor)}) == 0
		aAdd(aError,{"804",STR0027 + AllTrim(xValor) + STR0028 + aStruCmp[2]+ " (" + aStruCmp[1] + ") " + STR0029 }) //"Layout "#" campo "#"Inválido."          
		lReturn := .F.
	EndIf
	
Return lReturn

//----------------------------------------------------------------------------
/*/{Protheus.doc} xSelMod 
Determina o modo de busca que foi requisitado, o mesmo pode ser por TAFKEY,
TAFTICKET ou TAFKEY + TAFTICKET.

@param cTicket 	- tafTicket informado na requisição
@param cKey		- tafKey informado na requisição 
					  
@return cMod		- Modo de Pesquisa

@author Evandro dos Santos O. Teixeira
@since 02/01/2017
@version 1.0
/*/
//--------------------------------------------------------------------------- 
Static Function xSelMod(cTicket,cKey)

	Local cMod as character
	
	Default cTicket 	:= ""
	Default cKey 		:= ""

	cMod := ""

	If !Empty(AllTrim(cTicket)) .And. !Empty(AllTrim(cKey)) 
		cMod := 'both'
	ElseIf !Empty(AllTrim(cTicket)) .And. Empty(AllTrim(cKey))
		cMod := 'ticket'
	Else
		cMod := 'key'
	EndIf
	
Return cMod

//----------------------------------------------------------------------------
/*/{Protheus.doc} consultaRegs 
Realiza a consulta dos registros para retorno do método GET.

@param cTicket 		- tafTicket enviado na requisição
@param cKey	 		- tafKey enviado na requisição
@param cAliasTrb 		- Alias que a consulta deve utilizar para retorno das informações
@param lLast			- Filtro para retorno somente do ultimo item.
@param lValido			- Filtro para retorno somente dos registros válidos.
@param nStartRecNo	- RecNo Inicial para a consulta

@return lRet		- Informa se a consulta retorno dados.

@author Evandro dos Santos O. Teixeira
@since 02/01/2017
@version 1.0
/*/
//--------------------------------------------------------------------------- 
Static Function consultaRegs(cTicket,cKey,cAliasTrb,lLast,lValido,nStartRecNo,lFldPriority,lFldQueue)

	Local cQry 		as character
	Local cTafTicket 	as character
	Local cTafKey		as character
	Local cWhere		as character
	Local cJoin		as character
	Local cBanco		as character
	Local aRecs		as array
	Local lRet			as logical

	cQry 		:= ""
	cTafTicket	:= ""
	cTafKey	:= ""
	cWhere		:= ""
	cJoin		:= ""
	cBanco		:= ""
	aRecs		:= {}
	lRet		:= .F.
	
	Default lLast		:= .F.
	Default lValido	:= .F.
	Default cTicket 	:= ""
	Default cKey 	  	:= ""

	cTafTicket	:= AllTrim(cTicket)
	cTafKey 	:= AllTrim(cKey)
	cBanco		:= Upper(AllTrim(TcGetDB()))
	
	If !Empty(cTafTicket) .And.  !Empty(cTafKey)
	
		cWhere := " ST2.TAFTICKET =  '" + cTafTicket +  "'"
		cWhere += " AND ST2.TAFKEY = '" + cTafKey + "'"
		cWhere += " AND ST2.D_E_L_E_T_ <> '*'"
		
	ElseIf !Empty(cTafTicket)
	
		cWhere := " ST2.TAFTICKET =  '" + cTafTicket +  "'"
		cWhere += " AND ST2.D_E_L_E_T_ <> '*'"
		
	Else 
	
		cWhere := " ST2.TAFKEY = '" + cTafKey + "'"
		cWhere += " AND ST2.D_E_L_E_T_ <> '*'"
		
	EndIf
	
	If lValido
		cWhere += " AND ST2.TAFSTATUS = '3' AND XERP.TAFSTATUS = '1' "
	EndIf
	
	cWhere += " AND ST2.R_E_C_N_O_ >= " + AllTrim(Str(nStartRecNo))
	
	cJoin := " LEFT JOIN TAFXERP XERP ON  ST2.TAFKEY = XERP.TAFKEY "
	cJoin += " AND ST2.TAFTICKET = XERP.TAFTICKET "
	cJoin += " AND XERP.D_E_L_E_T_ <> '*' "

	If lLast
		If !( cBanco $ ( "INFORMIX|ORACLE|DB2|OPENEDGE|MYSQL|POSTGRES" ) )
			cQry := " SELECT TOP 1 ST2.TAFFIL TAFFIL "
		ElseIf cBanco == "INFORMIX"
			cQry := " SELECT FIRST 1 ST2.TAFFIL TAFFIL "
		Else
			cQry := " SELECT ST2.TAFFIL TAFFIL "
		EndIf
	Else
		cQry := " SELECT ST2.TAFFIL TAFFIL "
	EndIf
	
	cQry += ", ST2.R_E_C_N_O_ 	RECST2 "
	cQry += ", XERP.R_E_C_N_O_ 	RECXERP "
	cQry += ", ST2.TAFSTATUS 	ST2_STATUS "
	cQry += ", ST2.TAFSEQ 		ST2_SEQ "
	cQry += ", ST2.TAFKEY 		TAFKEY "
	cQry += ", ST2.TAFTICKET 	TAFTICKET "
	
	if lFldQueue
		cQry += ", ST2.TAFSTQUEUE 	STQUEUE "
	endif
	
	if lFldPriority
		cQry += ", ST2.TAFPRIORIT 	PRIORITY "
	endif
	
	cQry += ", XERP.TAFCODERR 	XERP_CODERR "
	cQry += ", XERP.TAFSTATUS 	XERP_STATUS "
	cQry += ", XERP.TAFALIAS  	ALIAS_TAF "
	cQry += ", XERP.TAFRECNO	 	RECNO_TAF "
	
	cQry += " FROM TAFST2 ST2 "
	cQry += cJoin
 	cQry += " WHERE "
 	cQry += cWhere
 	
 	If lLast .And. cBanco == "ORACLE"
		cQry += " AND ROWNUM <= 1" 
	EndIf
	
	cQry += " GROUP BY ST2.R_E_C_N_O_ "
	cQry += " , ST2.TAFFIL "
	cQry += ", XERP.R_E_C_N_O_ "
	cQry += ", ST2.TAFSTATUS "
	cQry += ", ST2.TAFSEQ "
	cQry += ", ST2.TAFKEY "
	cQry += ", ST2.TAFTICKET "
	cQry += ", XERP.TAFCODERR "
	cQry += ", XERP.TAFSTATUS "
	cQry += ", XERP.TAFALIAS "
	cQry += ", XERP.TAFRECNO "
	
	if lFldQueue
		cQry += ", ST2.TAFSTQUEUE "
	endif
	
	if lFldPriority
		cQry += ", ST2.TAFPRIORIT "
	endif
	
	If lLast
		If cBanco == "DB2"
			cQry += " ORDER BY ST2.R_E_C_N_O_ DESC "
			cQry += " FETCH FIRST 1 ROWS ONLY "
		Elseif cBanco $ "POSTGRES|MYSQL"
			cQry += " ORDER BY ST2.R_E_C_N_O_ DESC LIMIT 1 "
		Else
			cQry += " ORDER BY ST2.R_E_C_N_O_ DESC "
		Endif
	Else
		cQry += " ORDER BY ST2.R_E_C_N_O_
	EndIf
	
	cQry := ChangeQuery(cQry)
	dbUseArea( .T. , "TOPCONN" , TcGenQry(,,cQry) ,cAliasTrb)
	
	lRet := !Empty((cAliasTrb)->RECST2)
	
Return (lRet) 

//----------------------------------------------------------------------------
/*/{Protheus.doc} getLastRcN 
Retorna o Numero do Ultimo RecNo de acordo com a chave

@param cTicket 	- tafTicket enviado na requisição
@param cKey	 	- tafKey enviado na requisição
@param lValido			- Filtro para retorno somente dos registros válidos.
@param nStartRecNo	- RecNo Inicial para a consulta

@return nMaxRec	- Maior RecNo da Consulta

@author Evandro dos Santos O. Teixeira
@since 02/01/2017
@version 1.0
/*/
//--------------------------------------------------------------------------- 
Static Function getLastRcN(cTicket,cKey,lValido,nStartRecNo)

	Local cQry 		as character
	Local cWhere 		as character
	Local cTafTicket	as character
	Local cTafKey 	as character
	Local cJoin 		as character
	Local nMaxRec		as numeric

	cQry 		:= ""
	cWhere 	:= ""
	cTafTicket	:= ""
	cTafKey 	:= ""
	nMaxRec	:= 0
	
	Default cTicket := ""
	Default cKey 	  := ""
	
	cTafTicket	:= AllTrim(cTicket)
	cTafKey 	:= AllTrim(cKey)
	
	If !Empty(cTafTicket) .And.  !Empty(cTafKey)
	
		cWhere := " ST2.TAFTICKET =  '" + cTafTicket +  "'"
		cWhere += " AND ST2.TAFKEY = '" + cTafKey + "'"
		cWhere += " AND ST2.D_E_L_E_T_ <> '*'"
	ElseIf !Empty(cTafTicket)
	
		cWhere := " ST2.TAFTICKET =  '" + cTafTicket +  "'"
		cWhere += " AND ST2.D_E_L_E_T_ <> '*'"
	Else 
	
		cWhere := " ST2.TAFKEY = '" + cTafKey + "'"
		cWhere += " AND ST2.D_E_L_E_T_ <> '*'"
	EndIf
	
	If lValido
		cWhere += " AND ST2.TAFSTATUS = '3' AND XERP.TAFSTATUS = '1' "
	EndIf
	
	cWhere += " AND ST2.R_E_C_N_O_ >= " + AllTrim(Str(nStartRecNo))
	
	cJoin := " LEFT JOIN TAFXERP XERP ON  ST2.TAFKEY = XERP.TAFKEY "
	cJoin += " AND ST2.TAFTICKET = XERP.TAFTICKET "
	cJoin += " AND XERP.D_E_L_E_T_ <> '*' "

	cQry := " SELECT MAX(ST2.R_E_C_N_O_) RECNO"
	cQry += " FROM TAFST2 ST2 "
	cQry += cJoin
 	cQry += " WHERE "
 	cQry += cWhere
	
	cQry := ChangeQuery(cQry)
	dbUseArea( .T. , "TOPCONN" , TcGenQry(,,cQry) ,"MAXST2")
	
	nMaxRec := MAXST2->RECNO

	MAXST2->(dbCloseArea())

Return (nMaxRec)

//----------------------------------------------------------------------------
/*/{Protheus.doc} seekTAF 
Realiza o posicionamento do registro no TAF.
Essa função é executada dentro de um laço que percorre a tabela TAFXERP,
por esse motivo é solicitado o TAFALIAS da TAFXERP e o alias a ser posicionado
evitando o uso desnecessário do dbSelectArea já que os registros costumam 
a estar em ordem de alias.

@param cAliasXErp 	- Alias da tabela no campo TAFALIAS na tabela TAFXERP
@param cAliasTaf	 	- Alias do registro a ser posicionado
@param nRecno		 	- RecNo do Registro a ser posicionado

@author Evandro dos Santos O. Teixeira
@since 02/01/2017
@version 1.0
/*/
//--------------------------------------------------------------------------- 
Static Function seekTAF(cAliasXErp,cAliasTaf,nRecno)

	//Evito ficar abrindo a área desnecessariamente
	If cAliasTaf != cAliasXErp
		cAliasTaf := cAliasXErp
		dbSelectArea(cAliasTaf)
		dbSetOrder(1)
	EndIf
	(cAliasTaf)->(dbGoTo(nRecno))

Return Nil 

//----------------------------------------------------------------------------
/*/{Protheus.doc} getErrXERP 
Retorna a descrição do erro conforme array aErrosErr alimentado pela função
TAFCodErr.

@param cCodErr 		- Código do Erro
@param aErrosXErp	 	- Array com a Descrição dos erros

@return cDescErr		- Descrição do Erro.

@author Evandro dos Santos O. Teixeira
@since 02/01/2017
@version 1.0
/*/
//--------------------------------------------------------------------------- 
Static Function getErrXERP(cCodErr,aErrosXErp)

	Local nPos 	as numeric
	Local cDescErr as character
	
	nPos := 0
	cDescErr := ""
	
	nPos :=  aScan(aErrosXErp,{|x|x[1] == AllTrim(cCodErr)})
	
	If nPos > 0
		cDescErr := aErrosXErp[nPos][2]
	EndIf

Return (cDescErr) 

//----------------------------------------------------------------------------
/*/{Protheus.doc} RemoveUTF8 
Retira a Identificação de codificação UTF8 do inicio do XML.
É realizado este tratamento para que os Xmls fiquem na TAFST2 iguais idependente
da tecnologia utilizada na integração.

@param cXml - Xml do Evento

@return cXmlRet - Xml Sem a Tag de Encode.

@author Evandro dos Santos O. Teixeira
@since 11/05/2017
@version 1.0
/*/
//--------------------------------------------------------------------------- 
Static Function RemoveUTF8(cXml)

	Local nStart 	as numeric
	Local cXmlRet as char

	nStart  := 0
	cXmlRet := ""

	nStart := AT(">",cXml) 
	cXmlRet := Substr(cXml,nStart+1,Len(cXml)-(nStart))
	cXmlRet := StrTran(cXmlRet,Chr(13),"")
	cXmlRet := StrTran(cXmlRet,Chr(10),"")
	
Return cXmlRet

//----------------------------------------------------------------------------
/*/{Protheus.doc} isUTF8 
Verifica se o Xml está com codificação UTF-8

@param cXml - Xml do Evento

@return logico - valor booleano

@author Evandro dos Santos O. Teixeira
@since 11/05/2017
@version 1.0
/*/
//--------------------------------------------------------------------------- 
Static Function isUTF8(cXml)
Return ('ENCODING="UTF-8"' $ Upper(cXml))

//----------------------------------------------------------------------------
/*/{Protheus.doc} xValPriority 
Valida o código de prioridade enviado na mensagem JSON

@param xValor 		- Conteúdo do campo
@param aStruCmp		- Array com a estrutura do campo
@param aError		- Array para a gravação de possiveis erros na estrutura do
					  aquivo. (passagem por referência)

@return lReturn	- Indica se o código de prioridade é valido.

@author Luccas Curcio
@since 08/05/2017
@version 1.0
/*/
//--------------------------------------------------------------------------- 
static function xValPriority( xValor , aStruCmp , aError )

local	lRet			as	boolean
local	aCodePriority	as	array
local	cPrioritys		as	char
local	nX				as	numeric

lRet			:=	.T.
aCodePriority	:=	{}
cPrioritys		:=	''
nX				:=	1

if findFunction('TAFIsPriority') .and. !( TAFIsPriority( xValor ) )
	
	aCodePriority	:=	TAFGetPriority()
	
	for nX := 1 to len( aCodePriority )
		cPrioritys += aCodePriority[ nX , 1 ] + ' - ' + aCodePriority[ nX , 2 ] + ', '
	next nX
	
	cPrioritys := subStr( cPrioritys , 1 , len( cPrioritys ) - 2 )
	
	aAdd( aError , { "805" , noAcento( "Código de Prioridade inválido! Código enviado: '" + xValor + "'. Códigos válidos: " + cPrioritys ) } )
	lRet	:=	.F.

endif

return lRet

//----------------------------------------------------------------------------
/*/{Protheus.doc} xValQueue 
Valida o código de fila enviado na mensagem JSON

@param xValor 		- Conteúdo do campo
@param aStruCmp		- Array com a estrutura do campo
@param aError		- Array para a gravação de possiveis erros na estrutura do
					  aquivo. (passagem por referência)

@return lReturn	- Indica se o código de fila é valido.

@author Luccas Curcio
@since 17/05/2017
@version 1.0
/*/
//--------------------------------------------------------------------------- 
static function xValQueue( xValor , aStruCmp , aError )

local	lRet			as	boolean
local	aQueueValues	as	array
local	cQueueValues	as	char
local	nX				as	numeric

lRet			:=	.T.
aQueueValues	:=	{}
cQueueValues	:=	''
nX				:=	0

if findFunction('TAFIsVldQueue') .and. !( TAFIsVldQueue( xValor , 'inputQueue' ) )

	aQueueValues	:=	TAFQueueValues( 'inputQueue' )
	
	for nX := 1 to len( aQueueValues )
		cQueueValues += aQueueValues[ nX , 1 ] + ' - ' + aQueueValues[ nX , 2 ] + ', '
	next nX
	
	cQueueValues := subStr( cQueueValues , 1 , len( cQueueValues ) - 2 )
	
	aAdd( aError , { "807" , noAcento( "Código de Fila inválido! Código enviado: '" + xValor + "'. Códigos válidos: " + cQueueValues ) } )
	lRet	:=	.F.

endif

return lRet

