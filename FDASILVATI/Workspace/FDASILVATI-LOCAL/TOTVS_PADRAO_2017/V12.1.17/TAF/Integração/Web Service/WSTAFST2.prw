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
#DEFINE N_ST2_OWNER		14
#DEFINE N_ST2_PREDECES	15
#DEFINE N_ST2_FILTRAN	16

#DEFINE N_TAM_RESPONSE 	16

STATIC MAXSIZE_FILE 		:= 850000 //bytes
STATIC MAXGET_EVENTOS	:= 500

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

	WSDATA ticketCode 		AS STRING
	WSDATA registryKey 		AS STRING
	WSDATA sourceBranch 		AS STRING
	WSDATA startRecNo			AS INTEGER
	WSDATA searchMode 		AS INTEGER 
	WSDATA queryElements 	AS INTEGER 
	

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
TAFTICKET diferentes

@sourceBranch	- Codigo da Filial do ERP (TAFFIL), opcional

@author Evandro dos Santos O. Teixeira
@since 02/01/2017
@version 1.0
/*/
//--------------------------------------------------------------------------- 
WSMETHOD GET QUERYPARAM ticketCode, registryKey, sourceBranch, startRecNo, searchMode, queryElements  WSREST  WSTAFST2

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
	
	cFuncIPC  	:= ""
	cFuncREST 	:= "TAFWST2GET"
	cUId 		:= FWUUID(AllTrim(Str(Randomize(1,999999))))
	cChave 	:= "GET"
	cValorR 	:= "respGET"
	
	VarSetUID(cUId, .T.)
	
	aQryParam	:= {}
	aRetorno	:= {}
	
	::SetContentType("application/json")
	
	aAdd(aQryParam,::ticketCode)
	aAdd(aQryParam,::registryKey)
	aAdd(aQryParam,::startRecNo)
	aAdd(aQryParam,::searchMode)
	aAdd(aQryParam,::sourceBranch)
	aAdd(aQryParam,::queryElements)
	
	::sourceBranch := IIf (ValType(::sourceBranch) == "U","",::sourceBranch)

	If WSST2ValFil(::sourceBranch,@cFuncIPC)

	   TAFCALLIPC(cFuncIPC,cFuncREST,cUId,cChave,cValorR,aQryParam)
	      
	  	lRet2 := VarGetAD(cUId,cValorR,@aRetorno) 
	  	
	  	If !Empty(aRetorno)
			If aRetorno[1]
				For nI := 1 To Len(aRetorno[2])
					::Self:SetResponse(aRetorno[2][nI])
				Next nI
				lRet := .T.
			Else
				SetRestFault(aRetorno[3],aRetorno[4])
				lRet := .F.
			EndIf
		EndIf
		
		aSize(aRetorno,0)
		VarCleanX(cUId)
	Else
		::Self:SetResponse(getErrResponse("803",STR0024 + "sourceBranch (TAFFIL) " + STR0025)) ////"O valor do campo "#" não está cadastro no complemento de empresas."  
		lRet := .T.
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

	Local cTabST2			as character 
	Local cTabXErp		as character
	Local cAliasTab		as character
	Local cMod				as character
	Local cMsgErr			as character
	Local cAliasTaf		as character
	Local cAliasSt2		as character
	Local cAliasTrb		as character
	Local cAliasXErp		as character
	Local ticketCode 		as character
	Local registryKey		as character
	Local sourceBranch 	as character
	Local queryElements	as character
	Local cFilTAF			as character
	Local cEmpTaf			as character
	Local cUUIDFil		as character
	Local cChaveFil		as character
	Local cStatusGov		as character
	Local cStsConsultar 	as character 
	Local aErros			as array 
	Local aResponse		as array
	Local aRetorno 		as array 
	Local aAuxRegs		as array 
	Local aErrosXErp 		as array 
	Local aErrosRET		as array
	Local aEmpresas		as array
	Local nX				as numeric
	Local nLastRecNo		as numeric
	Local nMaxRecNo		as numeric
	Local nSizeFile		as numeric
	Local startRecNo		as numeric
	Local searchMode		as numeric
	Local nCodErr			as numeric
	Local nPosStatus		as numeric 
	Local nQtdEvt			as numeric 
	Local lLastReg		as logical
	Local lValido			as logical
	Local lVirgula		as logical
	Local lLastReg		as logical
	Local lValido			as logical
	Local lOk				as logical
	Local lErpOwner		as logical
	Local lFilTran		as logical
	Local lCosultTrans  	as logical 
	Local lEnableQryElements as logical
	Local cIdEntidade 	as character 
	Local lPredeces		as logical
	
	cTabST2	  	:= 'TAFST2'
	cTabXErp	  	:= 'TAFXERP'
	cAliasTab	  	:= ''
	cMod		  	:= ''
	cMsgErr	  	:= ''
	cAliasTaf	  	:= ''
	cAliasSt2	  	:= getNextAlias()
	cAliasTrb	  	:= getNextAlias()
	cAliasXErp	  	:= getNextAlias()
	aErros		  	:= {}
	aAuxRegs	  	:= {}
	aErrosXErp	  	:= {}
	nX			  	:= 0
	nLastRecNo	  	:= 0
	nMaxRecNo	  	:= 0
	nSizeFile	  	:= 0
	nCodErr	  	:= 0
	nQtdEvt	  	:= 0
	lVirgula	  	:= .F.
	lLastReg 	  	:= .F.
	lValido	  	:= .F.
	lOk			  	:= .T.
	aRetorno	  	:= Array(4)
	ticketCode  	:= aQryParam[1]
	registryKey   := aQryParam[2]
	startRecNo 	:= aQryParam[3]
	searchMode	  	:= aQryParam[4]
	sourceBranch  := aQryParam[5]
	queryElements := aQryParam[6]
	cMsgErr 	  	:= ""
	aResponse	  	:= {}
	aEmpresas	  	:= {}
	lErpOwner	  	:= .F.
	lFilTran	  	:= .F.
	cFilTAF 	  	:= ""
	cUUIDFil      := "tafJobID"
	cChaveFil     := "keyTafJob"
	lCosultTrans  := SuperGetMv('MV_TAFWSCT',.F.,.F.) // Habilita consulta a regitros Transmitidos (Status Igual a 2), por default somente é consultado os inconsitentes
	lEnableQryElements := .T.
	cIdEntidade   := ' '
	lPredeces		:= .F.
	
	Do Case
		Case ValType(startRecNo) == "U" 
			nCodErr := 701 
			cMsgErr := STR0038 //"É obrigatório o envio do parâmetro startRecNo"
			lOk := .F.
		Case Empty(AllTrim(ticketCode)) .And. Empty(AllTrim(registryKey))
			nCodErr := 701
			cMsgErr := STR0006 //"É obrigatório o envio do parâmetro ticketCode ou registryKey"
			lOk := .F.
		Case !Empty(searchMode) 
			If searchMode != 1 .And. searchMode != 2
				nCodErr := 703
				cMsgErr := STR0009 //"O parâmetro searchMode deve ser preenchido com 1 ou 2."
				lOk := .F.
			Else 
				lLastReg := searchMode == 1 .Or. searchMode == 2
				lValido  := searchMode == 2
			EndIf
	EndCase

	If ValType(queryElements) == "N"
		lEnableQryElements := IIf(queryElements == 0,.F.,.T.)
	EndIf
	
	//Esse Trecho é executado somente para garantir que os campos TAFPRIORIT e TAFSTQUEUE
	//existem, quando o Release 12.1.7 não for mais suportado essa validação pode ser retirada.
	If lOk
		If openTabInteg(cTabST2,cAliasST2,@aErros)
			If openTabInteg(cTabXErp,cAliasXErp,@aErros)
				lErpOwner	:= (cAliasSt2)->(fieldPos("TAFOWNER"))
				lPredeces	:= (cAliasST2)->(fieldPos("TAFREGPRED"))
				lFilTran	:= (cAliasSt2)->(fieldPos("TAFFILTRAN"))
				(cAliasSt2)->(dbCloseArea())
			Else
				nCodErr := 702 
				cMsgErr := STR0008 //"Erro na Criacao/Abertura da tabela TAFXERP."
				lOk := .F.
			EndIf 
		Else
			nCodErr := 702 
			cMsgErr := STR0007 ///"Erro na Criacao/Abertura da tabela TAFST2."
			lOk := .F.
		EndIf
	EndIf	
  
	If lOk
	
		aErrosXErp	:= TAFCodErr()
		
		nMaxRecNo := getLastRcN(ticketCode,registryKey,lValido,startRecNo,sourceBranch)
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
		
		If nMaxRecNo > 0 .And. consultaRegs(ticketCode,registryKey,@cAliasTrb,lLastReg,lValido,startRecNo,sourceBranch,lErpOwner,lPredeces,lFilTran)
			
			While (cAliasTrb)->(!Eof())  
			
				If nSizeFile <= MAXSIZE_FILE .And. nQtdEvt <= MAXGET_EVENTOS
					aAuxRegs := Array(N_TAM_RESPONSE)
					//ConOut("Contador Thread " + AllTrim(Str(ThreadID())) + " : " + AllTrim(Str(nQtdEvt)))
					
					aAuxRegs[N_TAFKEY] 			:= (cAliasTrb)->TAFKEY
					aAuxRegs[N_TAFTICKET] 		:= (cAliasTrb)->TAFTICKET
					aAuxRegs[N_ST2_OK] 			:= .T.
					aAuxRegs[N_ST2_STATUS] 		:= (cAliasTrb)->ST2_STATUS
					
					If !Empty((cAliasTrb)->RECXERP)
						aAuxRegs[N_XERP_STATUS] 	:= (cAliasTrb)->XERP_STATUS
						
						If aAuxRegs[N_XERP_STATUS] $ "123" 
							aAuxRegs[N_XERP_OK] 		:= .T.
							seekTAF((cAliasTrb)->ALIAS_TAF,@cAliasTaf,(cAliasTrb)->RECNO_TAF) 
							if TAFColumnPos( cAliasTaf + "_STATUS" )
								aAuxRegs[N_TAF_STATUS] 	:= (cAliasTaf)->&(cAliasTaf+"_STATUS")
							else
								aAuxRegs[N_TAF_STATUS] 	:= "0"
							endif
							
							if TAFColumnPos( cAliasTaf + "_ATIVO" )
								aAuxRegs[N_TAF_ACTIVE] 	:= IIf((cAliasTaf)->&(cAliasTaf+"_ATIVO") == '2',.F.,.T.)
							else
								aAuxRegs[N_TAF_ACTIVE] 	:= .T.
							endif
						Else
							aAuxRegs[N_XERP_OK] 		:= .F.
							aAuxRegs[N_XERP_COD_ERR]	:= (cAliasTrb)->XERP_CODERR
							aAuxRegs[N_XERP_TIK_ERR]	:= getErrXERP((cAliasTrb)->XERP_CODERR,aErrosXErp)
							
							(cAliasXErp)->(dbGoTo((cAliasTrb)->RECXERP))
							aAuxRegs[N_XERP_DET_ERR] := (cAliasXErp)->TAFERR
							aAuxRegs[N_ST2_PRIORIT] := (cAliasTrb)->PRIORITY
							aAuxRegs[N_ST2_QUEUE] := (cAliasTrb)->STQUEUE
							
							If lErpOwner
								aAuxRegs[N_ST2_OWNER] := (cAliasTrb)->TAFOWNER
							EndIf
							
							If lPredeces
								aAuxRegs[N_ST2_PREDECES]	:= (cAliasTrb)->TAFREGPRED
							EndIf
							
							If lFilTran
								aAuxRegs[N_ST2_FILTRAN] := (cAliasTrb)->TAFFILTRAN
							EndIf

						EndIf
					Else
						aAuxRegs[N_XERP_OK] 		:= .F.
					EndIf
					
					IIf (lVirgula,setResponse(aResponse,',',@nSizeFile),lVirgula := .T.)
			
					setItensResponse(aResponse,aClone(aAuxRegs),cMod,ticketCode,registryKey,@nSizeFile,.F.)
					nLastRecNo := (cAliasTrb)->RECST2

					//Posição com erros retornados no RET/TSS
					setResponse(aResponse,',"streamingErrors" : ['	,@nSizeFile)
					
					If lEnableQryElements .And. !Empty((cAliasTrb)->RECXERP)

						If lCosultTrans
							cStsConsultar := "2|3"
						Else
							cStsConsultar := "3"
						EndIf 
					
						If aAuxRegs[N_XERP_STATUS] $ "123" .And. AllTrim(aAuxRegs[N_TAF_STATUS]) $ cStsConsultar 
							
							If Empty(cFilTAF) //Só preciso fazer 1 vez por lote
								IF VarGetA(cUUIDFil,cChaveFil,@aEmpresas)
									WsSearchDePara(sourceBranch,aEmpresas,@cEmpTaf,.T.,@cFilTAF)
								Else
									ConOut("Nao foi possivel localizar a Filial do TAF para o retorno das inconssistencias do RET. ")
								Endif
							EndIf
						
							//Retorna erros do RET/TSS
							aErrosRET := GetErroTSS(( cAliasTrb )->TAFTPREG,( cAliasTrb )->RECNO_TAF,cFilTAF,@cStatusGov,lCosultTrans,@cIdEntidade)
						
							For nX := 1 To Len(aErrosRET)
								If nX > 1
									setResponse(aResponse,','						,@nSizeFile)
								EndIf
								setResponse(aResponse,'{"streamingErrorCode" : "' + aErrosRET[nX][1] + '"' ,@nSizeFile)
								setResponse(aResponse,',"streamingErrorDetail" : "' + aErrosRET[nX][2] + '"}' ,@nSizeFile)
							Next

							If lCosultTrans .And. cStatusGov == "6" 
								
								//Se o Registro já estiver OK atualizo o status em tempo de execução.
								//Necessario que o parametro MV_TAFWSCT esteja habilitado.
								nPosStatus := aScan(aResponse,{|x|"statusCode" $ AllTrim(x)})
								If nPosStatus > 0
									aAuxRegs[N_TAF_STATUS] 	:= "4"
									aResponse[nPosStatus] 	:= ',"statusCode" : "4"'
									aResponse[nPosStatus+1] := ',"statusDescription" : "' + getTafDStatus("4") + '"'	
								EndIf 

							EndIf 

						EndIf
					EndIf
					
					setResponse(aResponse,']}',@nSizeFile)

					//Flag de Segurança, no BD Progress não consigo utilizar o SELECT TOP
					//por esse motivo tenho que abortar o laço quando é requisitado somente
					//o ultimo registro. (quando é enviado o parâmetro searchMode)
					If lLastReg
						Exit
					EndIf	
				Else
					Exit
				EndIf

				nQtdEvt++	
				(cAliasTrb)->(dbSkip())
				aSize(aAuxRegs,0)
			EndDo
			
			nLastRecNo := IIf (nLastRecNo == 0,nLastRecNo := nMaxRecNo,nLastRecNo)
					
		Else
		
			cMsgErr := STR0005 //"Chave de busca não encontrada na tabela compartilhada TAFST2. "
		
			aAuxRegs 					:= Array(N_TAM_RESPONSE)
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
/*/{Protheus.doc} GetErroTSS 
Função para buscar erros no retorno do RET, consulta no TSS

@param cEvento	 	- Evento para consulta
@param nRecno		- RecNo do Registro a ser posicionado
@param cFilTAF		- Codigo da Filial do TAF
@pram cStatus		- Status Retorno Governo (referencia)

@author Leonardo Kichitaro
@since 05/01/2018
@version 1.0
/*/
//---------------------------------------------------------------------------
Function GetErroTSS(cEvento,nRecno,cFilTAF,cStatusGov,lCosultTrans,cIdEntidade)

Local nX			as numeric
Local aRetErros	as array
Local cErrorXML 	as character
Local cWarningXML	as character
Local cXmlErros	as character
Local aRetGov		as array 

Private oXmlErros	as object

Default cFilTAF 		:= ""
Default cStatusGov 	:= ""

nX				:= 0
aRetErros		:= {}
aRetGov		:= {}
cXmlErros		:= ""
cErrorXML		:= ""
cWarningXML	:= "" 
oXmlErros		:= Nil
 
aRetGov := GetXmlTSS(cEvento,nRecno,cFilTAF,lCosultTrans,@cIdEntidade)
cXmlErros   := aRetGov[11]
cStatusGov	:= aRetGov[09]

If !Empty(cXmlErros)
	// --> Faz o "parse" do XML para pegar somente o bloco do eSocial, pois a tag possui o retorno do governo completo
	oXmlErros := XmlParser( encodeUtf8( cXmlErros ),"", @cErrorXML, @cWarningXML )

	If Empty(cErrorXML)
		If Type("oXmlErros:_OCORRENCIAS:_OCORRENCIA") <> "U" .And. Type("oXmlErros:_OCORRENCIAS:_OCORRENCIA") == "A"
			For nX := 1 To Len(oXmlErros:_OCORRENCIAS:_OCORRENCIA)
				aAdd(aRetErros,{oXmlErros:_OCORRENCIAS:_OCORRENCIA[nX]:_CODIGO:Text, oXmlErros:_OCORRENCIAS:_OCORRENCIA[nX]:_DESCRICAO:Text})
			Next
		ElseIf Type("oXmlErros:_OCORRENCIAS:_OCORRENCIA") <> "U" .And. Type("oXmlErros:_OCORRENCIAS:_OCORRENCIA") == "O"
			aAdd(aRetErros,{oXmlErros:_OCORRENCIAS:_OCORRENCIA:_CODIGO:Text, oXmlErros:_OCORRENCIAS:_OCORRENCIA:_DESCRICAO:Text})
		EndIf
	Else
	
	EndIf
EndIf

FreeObj(oXmlErros)
oXmlErros := Nil 

Return aRetErros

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
	Local cCodFilERP	as character	
	Local cCorErr		as character
	Local cDescErr	as character
	Local oSelf		as object
	Local nVal       	as numeric
	Local nI			as numeric	
	Local aResponse  	as array
	Local aRetorno	as array
	Local bBlock 		as codeblock 
	
	cFuncREST 	:= "TAFWST2POST"
	cChave		:= "POST"
	cUId 		:= FWUUID(AllTrim(Str(Randomize(1,999999))))
	cValorR 	:= 'respPOST'
	cCorErr 	:= ''
	cDescErr 	:= ''

	lRet := VarSetUID(cUId, .T.)
	lPost		:=	.T.
	cBody		:=	""
  	aRetorno	:= {}
  	nI 			:= 0
  
  	oSelf := ::Self
	cBody := ::GetContent()

	If Empty(cBody)
		SetRestFault(704,STR0010) //"Arquivo vazio. "
		lPost := .F.
	Else
		cCodFilERP := WSGetPostFil(cBody)
		If Empty(cCodFilERP)
			::Self:SetResponse(getErrResponse("811",STR0047 + "sourceBranch (TAFFIL) " + STR0048)) //"Não foi possível identificar a filial # " no corpo da mensagem."      
		Else
			If WSST2ValFil(cCodFilERP,@cFuncIPC,@cCorErr,@cDescErr) 

				oSelf:SetContentType("application/json")
				TAFCALLIPC(cFuncIPC,cFuncREST,cUId,cChave,cValorR,,cBody,cCodFilERP)
			Else
				::Self:SetResponse(getErrResponse("803",STR0024 + "sourceBranch (TAFFIL) " + STR0025)) //"O valor do campo "#" não está cadastro no complemento de empresas."  
			EndIf
		EndIf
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
	
	aSize(aRetorno,0)
	VarCleanX(cUId)
	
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
@cCodFilERP - Filial do ERP

@author Evandro dos Santos O. Teixeira
@since 30/05/2017
@version 1.0
/*/
//--------------------------------------------------------------------------- 		
Function TAFWST2POST(cUId,cChave,cValorR,aQryParam,cBody,cCodFilERP)
	
	Local cAliasST2	as character
	Local cTabST2		as character
	Local cMsgErr		as character
	Local aErros 		as array
	Local nCodErr		as numeric
	Local nRegsInc	as numeric
	Local oJson		as object
	Local aResponse 	as array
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

	If FWJsonDeserialize(cBody,@oJson)
		If openTabInteg(cTabST2,cAliasST2,@aErros)
			tafPutSt2(oJson,cAliasST2,@nRegsInc,@aResponse,cCodFilERP)
		Else
			nCodErr := 702 
			cMsgErr := STR0007 //"Erro na Criacao/Abertura da tabela TAFST2."
			ConOut(cMsgErr)
			lPost := .F.
		EndIf	
	Else
		nCodErr := 705 
		cMsgErr := STR0049 //"Erro ao realizar parser da mensagem"
		ConOut(cMsgErr)
		lPost := .F.
	EndIf
	
	aRetorno[1] := lPost
	aRetorno[2] := aResponse
	aRetorno[3] := nCodErr
	aRetorno[4] := cMsgErr
	lRet2 := VarSetAD(cUId,cValorR,aRetorno)
	
	If Select(cAliasST2) > 0
		(cAliasST2)->(dbCloseArea())
	EndIf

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
	Local nVal      	as numeric
	Local nI			as numeric	
	Local aResponse 	as array
	Local aRetorno	as array
	Local aTicket		as array
	
	Local bBlock as codeblock 
	
	Private oJson	as object
	
	cFuncIPC	:= "TAF_ACCEPT"
	cFuncREST 	:= "TAFWST2DEL"
	cChave		:= "DELETE"
	cUId 		:= "HTTPGET_" + AllTrim(Str(Randomize(1,999)))
	cValorR 	:= 'respDEL'

	lRet 		:= VarSetUID(cUId, .T.)
	lOk			:=	.T.
	cBody		:=	""
  	aRetorno	:= {}
  	aTicket	:= {}
  	nI 			:= 0
  
  	oSelf := ::Self
	cBody := ::GetContent()
	
	cJasonBody(cBody,@oJson)
	
	If Type("oJson:deleteTicket") == "U"
		SetRestFault(704,STR0013) //"Campo deleteTicket não declarado na raiz do arquivo."
		lOk := .F.
	Else
		For nI := 1 To Len(oJson:deleteTicket)
			If Type("oJson:deleteTicket[" + AllTrim(Str(nI)) + "]:ticketCode") == "U"
				SetRestFault(704,STR0014 + AllTrim(Str(nI)) + STR0015) //"Campo ticketCode não informado ou incorreto na posição " # " do arquivo."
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
	
	aSize(aRetorno,0)
	VarCleanX(cUId)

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
Static Function setItensResponse(aResponse,aAuxRegs,cMod,cTicket,cKey,nSizeFile,lFechaTag)

	Local nX as numeric
	Local nJ as numeric

	Default	lFechaTag	:= .T.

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
		
		setResponse(aResponse,',"statusCode" : "' 			+ aAuxRegs[N_TAF_STATUS] + '"'					,@nSizeFile)
		setResponse(aResponse,',"statusDescription" : "'	+ getTafDStatus(aAuxRegs[N_TAF_STATUS]) + '"'	,@nSizeFile)
		setResponse(aResponse,',"active" : '				+ IIf(aAuxRegs[N_TAF_ACTIVE],"true","false")	,@nSizeFile)
		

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
			setResponse(aResponse,',"registryPriority" : "' 	+ AllTrim(aAuxRegs[N_ST2_PRIORIT]) + '"',@nSizeFile)
		endif 
			
		if !empty(aResponse[N_ST2_QUEUE])
			setResponse(aResponse,',"integrationQueue" : "' 	+ AllTrim(aAuxRegs[N_ST2_QUEUE]) + '"',@nSizeFile)
		endif

		if !empty(aResponse[N_ST2_OWNER])
			setResponse(aResponse,',"erpOwner" : "' 	+ AllTrim(aAuxRegs[N_ST2_OWNER]) + '"',@nSizeFile)
		endif
		
		if !empty(aResponse[N_ST2_PREDECES])
			setResponse(aResponse,',"registryPredecessor" : "' 	+ AllTrim(aAuxRegs[N_ST2_PREDECES]) + '"',@nSizeFile)
		endif

		if !empty(aResponse[N_ST2_FILTRAN])
			setResponse(aResponse,',"transferBranch" : "' 	+ AllTrim(aAuxRegs[N_ST2_FILTRAN]) + '"',@nSizeFile)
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
	if lFechaTag
		setResponse(aResponse,'}',@nSizeFile)
	endif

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
@param nRegsInc		- Contador para o numero de registros incluidos.
@param oClass 		- Objeto da Classe (::Self)
@param cCodFilERP	- Codigo da Filial ERP

@return lPost		- Indica se o Post pode ser confirmado.

@author Evandro dos Santos O. Teixeira
@since 02/01/2017
@version 1.0
/*/
//--------------------------------------------------------------------------- 
Function tafPutSt2(oJson,cAliasST2,nRegsInc,aResponse,cCodFilERP)

	Local lPost		as logical 
	Local nZ 		as numeric 
	Local nE 		as numeric
	Local aError	as array
	Local cCodGrupo as character
	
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
		If st2PutField(oJson:ticketCode,oJson:lote[nZ],@aError,cAliasST2,cCodFilERP,@cCodGrupo) //st2PutField(oJson:ticketCode,oJson:lote[nZ],@aError,cAliasST2)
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
			lPost := .F.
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
@param cCodFilERP	- Codigo da filial do ERP
@param cCodGrupo	- Codigo do Grupo de Empresas TAF

@return lGrava		- Indica se o registro foi gravado com sucesso.

@author Evandro dos Santos O. Teixeira
@since 02/01/2017
@version 1.0
/*/
//--------------------------------------------------------------------------- 
Static Function  st2PutField(cTicket,oJsonSt2,aError,cAliasST2,cCodFilERP,cCodGrupo)

	Local lReturn 		as logical
	Local aJsToST 		as array
	Local nX			as numeric
	Local lGrava		as logical
	Local xVlrCmp	
	Local cFuncaoVal	as character
	Local lExistTag		as logical 
	Local lExistCmp		as logical 
	Private oJsonItem	as object
	
	Default aError	:= {}
	
	lReturn 	:= .F.
	aJsToST 	:= {}
	nX			:= 0	
	lGrava		:= .T.
	lExistTag   := .T.
	lExistCmp	:= .T. 
	cFuncaoVal	:= ""
	
	//Necessário para a utilização da função Type
	oJsonItem := oJsonSt2
	
	//[1]Nome do atributo json (tag)
	//[2]Nome do campo na tabela TAFST2
	//[3]Tipo do campo 
	//[4]Informa se o campo/atributo é obrigatório
	//[5]Função de validação do campo

	
	aJsToST	:=	{	{"sourceBranch"			, 	"TAFFIL"	 	,"C",.T.	,"xValidFil"}			,; 
						{"messageType"			, 	"TAFCODMSG"	,"C",.T.	,"xValTpMes"}			,;
						{"messageSequential"		, 	"TAFSEQ"		,"C",.T.	,"",.T.}				,;
						{"registryType"			, 	"TAFTPREG"		,"C",.T.	,"xValLayout"}		,;
						{"registryKey"			, 	"TAFKEY"		,"C",.T.	,""}					,;
						{"integrationMessage"	,	"TAFMSG"		,"C",.T.	,""}					,;
						{"integrationDate"		,	"TAFDATA"		,"D",.F.	,""}					,;
						{"integrationTime"		,	"TAFHORA"		,"C",.F.	,""}					,;
						{"registryPriority"		,	"TAFPRIORIT"	,"C",.F.	,"xValPriority"}		,;
						{"integrationQueue"		,	"TAFSTQUEUE"	,"C",.F.	,"xValQueue"}		 	,;
						{"erpOwner"				,	"TAFOWNER"		,"C",.F.	,""}					,;	
						{"registryPredecessor"	,	"TAFREGPRED"	,"C",.F.	,""}		 			,;	 			
						{"transferBranch"			,	"TAFFILTRAN"	,"C",.F.	,""}					}

	
	BEGIN TRANSACTION 
		If RecLock( cAliasST2, .T.)
			For nX := 1 To Len(aJsToST)
			
				xVlrCmp := ''
				lGrava  := .T.
				lExistTag := .T.
				
				If Type( "oJsonItem:" + aJsToST[ nX , 1 ] ) == "U"
					// 800 - Campo não existe na estrutura do JSON
					If aJsToST[ nX , 4 ]
						aAdd(aError,{"800",STR0021 + aJsToST[nX][2]+ " (" + aJsToST[nX][1] + ") " + STR0022}) //"Campo "#"não relacionado na estrutura do arquivo."
						lGrava := .F.
						//Devo sair do laço por que já na primeira ocorrência deste erro a mensagem fica invalida.
						Exit 
					Endif
					lExistTag   := .F.
				Else
					xVlrCmp := &("oJsonItem:" + aJsToST[nX][1])
				Endif
				
				// 808 - Valida a estrutura da tabela TAFST2 em relação aos campos enviados no JSON
				if lExistTag .And. !( cAliasST2 )->( fieldPos( aJsToST[ nX , 2 ] ) )
					aAdd( aError , { "808" , noAcento( STR0045 + aJsToST[ nX , 2 ] + " (" + aJsToST[nX][1] + ") " + STR0046  ) } ) //"Estrutura da tabela TAFST2 está desatualizada. Campo: # "não existe na estrutura." "
					lGrava := .F.
				endif
				
				If lGrava
					If aJsToST[nX][4]
						// 801 - Validação de campo obrigatório
						If Empty(AllTrim(xVlrCmp))
							aAdd(aError,{"801",STR0021 + aJsToST[nX][2]+ " (" + aJsToST[nX][1] + ") " + STR0023}) //"O campo "#" é Obrigatório."
							lGrava := .F.
						EndIf
					EndIf
				EndIf
				
				If lGrava .And. lExistTag
					// Validações/Tramentos especificos dos campos
					cFuncaoVal := aJsToST[nX][5]
					If !(Empty(aJsToST[nX][5]) .Or. &cFuncaoVal.(xVlrCmp,aJsToST[nX],aError,cCodFilERP,cCodGrupo))
						lGrava := .F.
					EndIf  
				Endif
						
				If lGrava
				
					if aJsToST[nX][2] == "TAFDATA"

						If Empty(AllTrim(xVlrCmp))
							xVlrCmp := dDataBase
						Else
							xVlrCmp := STOD( xVlrCmp )
						EndIf 
											
					elseIf aJsToST[nX][2] == "TAFHORA"
					
						If Empty(AllTrim(xVlrCmp))
							xVlrCmp := Time()
						EndIf 
					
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
								Exit
							EndIf
						Endif
					
					elseif aJsToST[nX][2] == "TAFPRIORIT" .And. empty(xVlrCmp) //tratamento para o default de prioridade do registro
						xVlrCmp := '5'
					
					elseif aJsToST[nX][2] == "TAFSTQUEUE" //tratamento para converter o campo de fila
						xVlrCmp := iif( xVlrCmp == '1' , 'F' , '' )
					endif

					(cAliasST2)->&(aJsToST[nX][2]) := xVlrCmp
				
				Else
					//Se houver inconsistências saio do laço
					Exit
				EndIf 
				
			Next nX
			
			If lGrava
				(cAliasST2)->TAFSTATUS := "1'
				(cAliasST2)->TAFTICKET := cTicket
				(cAliasST2)->(dbCommit(), MsUnLock())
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
@param aStruCmp		- Array com a estrutura do campo
@param aError		- Array para a gravação de possiveis erros na estrutura do
					  aquivo. (passagem por referência)
@param cCodFilERP 	- Filial do ERP
@param cCodGrupo	- Codigo do Grupo de Empresas TAF.

@return lReturn	- Indica se a filial está cadastrada no complemento de
					  empresa.

@author Evandro dos Santos O. Teixeira
@since 02/01/2017
@version 1.0
/*/
//--------------------------------------------------------------------------- 
Static Function xValidFil(xValor,aStruCmp,aError,cCodFilERP,cCodGrupo)

	Local lReturn 	as logical
	Local aCodFil	as array
	Local cUUIDFil  as character 
	Local cChaveFil as character 
	Local cEmpTAF	as character
	Local aEmpresas as array

	cUUIDFil     := "tafJobID"
	cChaveFil    := "keyTafJob"
	cEmpTAF		 := ""
	lReturn		 := .T.
	aEmpresas    := {}
	
	//Só realizo a verificação de o valor do registro atual for diferente do cCodFilERP
	//que é o valor da filial ERP do primeiro registro do lote que já foi previamente validado.
	If AllTrim(xValor) != cCodFilERP

		If VarGetA(cUUIDFil,cChaveFil, @aEmpresas)

			//Preciso pesquisar o código do Grupo de Empresas somente 1x
			If Empty(cCodGrupo)
				WsSearchDePara(AllTrim(cCodFilERP),aEmpresas,@cCodGrupo)
			EndIf 
			//Verifico se o Grupo de Empresas da filial do ERP é o mesmo para todas as mensagens
			//do lote, cCodFilERP é o valor da filial ERP do primeiro registro do lote por isso
			//o grupo de mensagens 
			If WsSearchDePara(AllTrim(xValor),aEmpresas,@cEmpTAF) 
				If cEmpTAF != cCodGrupo
					aAdd(aError,{"812",STR0056 + xValor + STR0057}) //"Código da Filial ERP#" não pertence ao mesmo Grupo de Empresas no TAF considerando os registros integrados anteriormente neste lote.""
					lReturn := .F.
				EndIf
			Else
				aAdd(aError,{"803",STR0024 + "sourceBranch (TAFFIL) " + STR0025}) ////"O valor do campo "#" não está cadastro no complemento de empresas."  
				lReturn := .F.
			EndIf 
		Else
			aAdd(aError,{"810",STR0043 + cChaveFil + STR0044}) //"Chave # de Identificação de filial não encontrada."
			lReturn := .F.
		EndIf
	EndIf

	aSize(aEmpresas,0)
	aEmpresas := Nil 
	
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

	Local lReturn 	as logical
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
@param sourceBranch 	- Filial do ERP
@param lErpOwner		- Informa se o campo TAFOWNER existe na tabela
@param lPredeces		- Informa se o campo TAFREGPRED existe na tabela
@param lFilTran		- Informa se o campo TAFFILTRAN existe na tabela

@return lRet	- Informa se a consulta retorno dados.

@author Evandro dos Santos O. Teixeira
@since 02/01/2017
@version 1.0
/*/
//--------------------------------------------------------------------------- 
Static Function consultaRegs(cTicket,cKey,cAliasTrb,lLast,lValido,nStartRecNo,sourceBranch,lErpOwner,lPredeces,lFilTran)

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
	
	Default lLast		 	:= .F.
	Default lValido		:= .F.
	Default cTicket 	 	:= ""
	Default cKey 	  	 	:= ""
	Default sourceBranch := ""
	Default lErpOwner		:= .F.
	Default lPredeces		:= .F.
	Default lFilTran		:= .F.

	cTafTicket	:= AllTrim(cTicket)
	cTafKey 	:= AllTrim(cKey)
	cBanco		:= Upper(AllTrim(TcGetDB()))
	
	If !Empty(cTafTicket) .And.  !Empty(cTafKey)

		cWhere := " ST2.TAFTICKET =  '" + cTafTicket +  "'"
		cWhere += " AND ST2.TAFKEY = '" + cTafKey + "'"
	
	ElseIf !Empty(cTafTicket)
	
		cWhere := " ST2.TAFTICKET =  '" + cTafTicket +  "'"
	
	Else 
	
		cWhere := " ST2.TAFKEY = '" + cTafKey + "'"
		cWhere += " AND ST2.D_E_L_E_T_ <> '*'"
	
	EndIf
	
	If !Empty(sourceBranch)
		cWhere += " AND ST2.TAFFIL = '" + sourceBranch + "'"
	EndIf
	
	If lValido
		cWhere += " AND ST2.TAFSTATUS = '3' AND XERP.TAFSTATUS = '1' "
	EndIf
	
	cWhere += " AND ST2.R_E_C_N_O_ >= " + AllTrim(Str(nStartRecNo))
	cWhere += " AND ST2.D_E_L_E_T_ <> '*'"
	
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
	cQry += ", ST2.TAFSTQUEUE 	STQUEUE "
	cQry += ", ST2.TAFPRIORIT 	PRIORITY "
	cQry += ", ST2.TAFTPREG		TAFTPREG"

	If lErpOwner
		cQry += ", ST2.TAFOWNER 	TAFOWNER "
	EndIf
	
	If lPredeces
		cQry += ", ST2.TAFREGPRED TAFREGPRED "
	EndIf
	
	If lFilTran
		cQry += ", ST2.TAFFILTRAN TAFFILTRAN "
	EndIf
	
	cQry += ", XERP.TAFCODERR 	XERP_CODERR "
	cQry += ", XERP.TAFSTATUS 	XERP_STATUS "
	cQry += ", XERP.TAFALIAS  	ALIAS_TAF "
	cQry += ", XERP.TAFRECNO	 	RECNO_TAF "
	
	cQry += " FROM TAFST2 ST2 "
	cQry += cJoin
 	cQry += " WHERE "
 	cQry += cWhere
 	
	cQry += " GROUP BY ST2.R_E_C_N_O_ "
	cQry += ", ST2.TAFFIL "
	cQry += ", XERP.R_E_C_N_O_ "
	cQry += ", ST2.TAFSTATUS "
	cQry += ", ST2.TAFSEQ "
	cQry += ", ST2.TAFKEY "
	cQry += ", ST2.TAFTICKET "
	cQry += ", XERP.TAFCODERR "
	cQry += ", XERP.TAFSTATUS "
	cQry += ", XERP.TAFALIAS "
	cQry += ", XERP.TAFRECNO "
	cQry += ", ST2.TAFSTQUEUE "
	cQry += ", ST2.TAFPRIORIT "
	cQry += ", ST2.TAFTPREG "

	If lErpOwner
		cQry += ", ST2.TAFOWNER "
	EndIf

	If lPredeces
		cQry += ", ST2.TAFREGPRED "
	EndIf

	If lFilTran
		cQry += ", ST2.TAFFILTRAN "
	EndIf	

	If lLast
		If cBanco == "DB2"
			//cQry += " ORDER BY ST2.R_E_C_N_O_ DESC  "			
			cQry += " ORDER BY XERP.R_E_C_N_O_ DESC  "			
			cQry += " FETCH FIRST 1 ROWS ONLY "

		Elseif cBanco $ "POSTGRES|MYSQL"
			//cQry += " ORDER BY ST2.R_E_C_N_O_ DESC LIMIT 1 "
			cQry += " ORDER BY XERP.R_E_C_N_O_ DESC LIMIT 1 "
		Else
			//cQry += " ORDER BY ST2.R_E_C_N_O_ DESC "
			cQry += " ORDER BY XERP.R_E_C_N_O_ DESC "
		Endif
	Else
		//cQry += " ORDER BY ST2.R_E_C_N_O_
		cQry += " ORDER BY XERP.R_E_C_N_O_
	EndIf
	
 	If lLast .And. cBanco == "ORACLE"
 	
 		cQryAux := cQry 
 		
 		//Para o Oracle preciso executar a query utilizando o DESC e só depois usar o ROWNUM 
 		//caso contrario ele primeiro pega a linha e depois ordena, retornando  o primeiro registro ao
 		//inves do ultimo.
 		
 		cQry := " SELECT * FROM ( " 
 		cQry += cQryAux
 		cQry += " ) TEMP " 
 		cQry += " WHERE  ROWNUM <= 1 " 

	EndIf
	
	cQry := ChangeQuery(cQry)
	dbUseArea( .T. , "TOPCONN" , TcGenQry(,,cQry) ,cAliasTrb)
	
	lRet := !Empty((cAliasTrb)->RECST2)
	
Return (lRet) 

//----------------------------------------------------------------------------
/*/{Protheus.doc} getLastRcN 
Retorna o Numero do Ultimo RecNo de acordo com a chave

@param cTicket 		- tafTicket enviado na requisição
@param cKey	 		- tafKey enviado na requisição
@param lValido		- Filtro para retorno somente dos registros válidos.
@param nStartRecNo	- RecNo Inicial para a consulta
@param sourceBranch - Filial do Erp

@return nMaxRec	- Maior RecNo da Consulta

@author Evandro dos Santos O. Teixeira
@since 02/01/2017
@version 1.0
/*/
//--------------------------------------------------------------------------- 
Static Function getLastRcN(cTicket,cKey,lValido,nStartRecNo,getLastRcN,sourceBranch)

	Local cQry 			as character
	Local cWhere 		as character
	Local cTafTicket	as character
	Local cTafKey 		as character
	Local cJoin 		as character
	Local nMaxRec		as numeric

	cQry 		:= ""
	cWhere 	:= ""
	cTafTicket	:= ""
	cTafKey 	:= ""
	nMaxRec	:= 0
	
	Default cTicket	:= ""
	Default cKey 	:= ""
	Default sourceBranch := ""
	
	cTafTicket	:= AllTrim(cTicket)
	cTafKey 	:= AllTrim(cKey)
	
	If !Empty(cTafTicket) .And.  !Empty(cTafKey)
	
		cWhere := " ST2.TAFTICKET =  '" + cTafTicket +  "'"
		cWhere += " AND ST2.TAFKEY = '" + cTafKey + "'"
	ElseIf !Empty(cTafTicket)
	
		cWhere := " ST2.TAFTICKET =  '" + cTafTicket +  "'"
	Else 
	
		cWhere := " ST2.TAFKEY = '" + cTafKey + "'"
	EndIf
	
	If !Empty(sourceBranch)
		cWhere += " AND ST2.TAFFIL = '" + sourceBranch + "'"
	EndIf
	
	If lValido
		cWhere += " AND ST2.TAFSTATUS = '3' AND XERP.TAFSTATUS = '1' "
	EndIf
	
	cWhere += " AND ST2.R_E_C_N_O_ >= " + AllTrim(Str(nStartRecNo))
	cWhere += " AND ST2.D_E_L_E_T_ <> '*'"
	
	cJoin := " LEFT JOIN TAFXERP XERP ON  ST2.TAFKEY = XERP.TAFKEY "
	cJoin += " AND ST2.TAFTICKET = XERP.TAFTICKET "
	cJoin += " AND XERP.D_E_L_E_T_ <> '*' "

	cQry := " SELECT MAX(ST2.R_E_C_N_O_) RECNO"
	cQry += " FROM TAFST2 ST2 "
	cQry += cJoin
 	cQry += " WHERE "
 	cQry += cWhere
	
	//cQry := ChangeQuery(cQry)
	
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

@param cAliasXErp 		- Alias da tabela no campo TAFALIAS na tabela TAFXERP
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

	Local nPos 		as numeric
	Local cDescErr 	as character
	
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
	Local cXmlRet 	as char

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
	
	aAdd( aError , { "805" , noAcento( STR0050 + xValor + STR0051 + cPrioritys ) } ) //"Código de Prioridade inválido! Código enviado: # . Códigos válidos:'"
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
	
	aAdd( aError , { "807" , noAcento( STR0052 + xValor + STR0053  + cQueueValues ) } ) //"Código de Fila inválido! Código enviado: '# . Códigos válidos: "
	lRet	:=	.F.

endif

return lRet

//----------------------------------------------------------------------------
/*/{Protheus.doc} openTabInteg 
Faz a abertura das tabelas auxiliares de integração (TAFST2,TAFXERP etc..)

@param cNomeTab  - Nome da Tabela 
@param cAliasTab - Alias da Tabela 


@return aErros	- Possiveis Erros na Criação/Abertura da Tabela.

@author Evandro dos Santos Oliveira
@since 18/09/2017
@version 1.0
/*/
//--------------------------------------------------------------------------- 
Static Function openTabInteg(cNomeTab,cAliasTab,aErros)

	Local nTry 	 as numeric
	Local nI	 as numeric
	Local lRet	 as logical
	
	Default cNomeTab  := ""
	Default cAliasTab := ""
	Default aErros    := {}
	
	nTry    := 5
	nCount	:= 1
	lRet 	:= .T.
	
	While nCount <= nTry
	
		//Tenho que zerar por que estara preenchido cada vez que falhar a abertura da tabela
		If !Empty(aErros)
			aSize(aErros,0)
		Endif
	
		xTAFCriaTB(,,cNomeTab,cAliasTab,,,,,,,, @aErros,)

		If Empty(aErros)
			Exit
		Else
			ConOut( STR0054 + cNomeTab +  " - "  + AllTrim(Str(nCount)) + "/" + AllTrim(Str(nTry))) //"Tentativa de abertura da tabela "
			//Espero meio segundo antes de uma nova tentativa
			Sleep(500)
			
			//Garanto que o Alias não está aberto
			If Select(cAliasTab) > 0
				(cAliasTab)->(dbCloseArea())
			EndIf
		EndIf
		nCount++
	EndDo
	
	If nCount >= nTry 
		ConOut(STR0055 + cNomeTab) //"Esgotadas as tentativas de abertura de tabela. Alias: "
		lRet := .F.
	EndIf

Return lRet

//----------------------------------------------------------------------------
/*/{Protheus.doc} WSST2ValFil 
Realiza a validação da Filial do ERP e determina qual empresa do TAF 
deve executar o processamento utilizado a Thread "startada" a mesma.

@sourceBranch - Filial do ERP
@cFuncIPC - Função utilizada para preparar o ambiente para a empresa TAF.


@author Evandro dos Santos O. Teixeira
@since 14/12/2017
@version 1.0
/*/
//--------------------------------------------------------------------------- 	
Function WSST2ValFil(sourceBranch,cFuncIPC,cCodErr,cDescription) 

	Local cUUIDFil		as character
	Local cChaveFil		as character
	Local cEmpTaf		as character
	Local aEmpresas     as array
	Local lValido		as logical 
	

	Default sourceBranch := "" 
	Default cCodErr		 := ""
	Default cDescription := ""

	cUUIDFil     := "tafJobID"
	cChaveFil    := "keyTafJob"
	cEmpTaf		 := ""
	aEmpresas	 := {}
	aRetorno	 := Array(4)

	lValido		 := .T. 
	
	If Empty(sourceBranch)
		//Para manter o legado quando não é informado o atributo sourceBranch
		//executo na empresa cadastrada na chave PrepareIn da seção TAF_CFGJOB
		If VarGetA(cUUIDFil,cChaveFil, @aEmpresas)
			If Len(aEmpresas) > 0
				cFuncIPC := "TAF_ACCEPT_" +  aEmpresas[1][1]
			Else
				cCodErr := "809"
				cDescription := STR0042 //"Não há configuração de empresas na chave PrepareIn seção TAF_CFGJOB."
				lValido := .F.
			EndIf
		Else
			cCodErr := "810"
			cDescription := STR0043 + cChaveFil + STR0044 // "Chave # de Identificação de filial não encontrada."
			lValido := .F.
		EndIf
	Else
		//Seção tafJobID (cUUIDFil) criada no fonte TAF_CFGJOB
		If VarGetA(cUUIDFil,cChaveFil, @aEmpresas)

			If WsSearchDePara(sourceBranch,aEmpresas,@cEmpTAF)
				cFuncIPC := "TAF_ACCEPT_" +  cEmpTaf
			Else
				lValido := .F.
			EndIf
		Else
			cCodErr := "810"
			cDescription := STR0043 + cChaveFil + STR0044 // "Chave # de Identificação de filial não encontrada."
			lValido := .F.
		EndIf
	EndIf

	aSize(aEmpresas,0)
	aEmpresas := Nil 

Return (lValido)

Function TAFSearchFils(sourceBranch,aEmpresas,cEmpTAF,lRetFilTAF,cFilTAF)
Return WsSearchDePara(sourceBranch,aEmpresas,cEmpTAF,lRetFilTAF,cFilTAF)

//----------------------------------------------------------------------------
/*/{Protheus.doc} WsSearchDePara
Realiza Busca da Filial no Cache criado pela função TAFGetDePara 
no fonte TAF_CFGJOB.

@sourceBranch - Filial do Erp
@aEmpresas - Array com o De/Para de Empresas TAF x ERP
@cEmpTAF - (referência) Variavel para retorno do Grupo de Empresas 
correspondente ao sourceBranch.
@lRetFilTAF - Define se deve retornar também a Filial do Taf no parametro cFilTAF
@cFilTAF 	- (referência) Filial do TAF se lRetFilTAF for True


@author Evandro dos Santos O. Teixeira
@since 14/12/2017
@version 1.0
/*/
//--------------------------------------------------------------------------- 
Static Function WsSearchDePara(sourceBranch,aEmpresas,cEmpTAF,lRetFilTAF,cFilTAF)

	Local nPosEmpTAF	as numeric 
	Local nX			as numeric
	Local lFound		as logical 
	Local aEmpsSM0		as array 
	Local aEmpsProf		as array 
	Local cCodEmp		as char 
	Local cNomeEmp		as char 
	Local cModoC1E		as char 
	Local cModoCR9		as char 
	Local cUUIDFil		as char 
	Local cChaveFil		as char 
	Local cEmpPos		as char

	cUUIDFil   := "tafJobID"
	cChaveFil  := "keyTafJob"

	Default cFilTAF := ""
	Default lRetFilTAF := .F.

	nPosEmpTAF   := 0
	nX			 := 0
	lFound		 := .F.
	aEmpsProf	 := {}

	lFound := foundBranch(sourceBranch,aEmpresas,lRetFilTAF,@cFilTaf,@cEmpTaf)

	If !lFound

		aEmpsSM0 := TafGetEmps()
		aEmpsProf := TafGetProfEmp(aEmpsSM0) 

		If Len(aEmpsProf) > 0

			For nX := 1 To Len(aEmpsProf)

				cCodEmp  := aEmpsProf[nX][1]
				cNomeEmp := aEmpsProf[nX][2]
				lFound := .F. 

				cEmpPos := aEmpsProf[1][1]
				RpcSetType( 3 )
				RpcSetEnv( cEmpPos , , , , , , , , , .T. , )

				If cCodEmp != cEmpPos
					EmpOpenFile("C1E","C1E",7,.T.,cCodEmp, @cModoC1E )
					EmpOpenFile("CR9","CR9",2,.T.,cCodEmp, @cModoCR9 )
				Else

					dbSelectArea("C1E")
					C1E->(dbSetOrder(7))

					dbSelectArea("CR9")
					CR9->(dbSetOrder(2))

				EndIf

				If C1E->(MsSeek(xFilial("C1E")+PADR(AllTrim(sourceBranch),GetSx3Cache("C1E_CODFIL","X3_TAMANHO"))+"1"))

					If getPosEmpresa(cCodEmp,aEmpresas,@nPosEmpTAF)
						cEmpTaf := cCodEmp
						aAdd(aEmpresas[nPosEmpTAF][2],{sourceBranch,C1E->C1E_FILTAF})
						lFound := .T. 
						nX := Len(aEmpsProf) + 1 
						Exit 
					EndIf 
				EndIf 

				If !lFound

					If CR9->(MsSeek(xFilial("CR9")+AllTrim(sourceBranch)))
						//Somente encontrar o item na CR9 não é garantia que a filial é valida
						//preciso posicionar na C1E utilizando o ID+VERSAO e verificar se a filial é ativa
						//e recuperar a filial do TAF
						C1E->(dbSetOrder(2))
						If C1E->(MsSeek(xFilial("C1E")+CR9->CR9_ID+CR9->CR9_VERSAO+"1"))

							If getPosEmpresa(cCodEmp,aEmpresas,@nPosEmpTAF)
								cEmpTaf := cCodEmp
								aAdd(aEmpresas[nPosEmpTAF][2],{sourceBranch,C1E->C1E_FILTAF})
								lFound := .T. 
								nX := Len(aEmpsProf) + 1 
								Exit 
							EndIf 
						EndIf 
					EndIf 

				EndIf 

				C1E->(dbCloseArea())
				CR9->(dbCloseArea())

			Next nX 
		EndIf 

		If lFound
			If VarSetAD(cUUIDFil, cChaveFil, aEmpresas)
				If findFunction('TAFCONOUT')
					TafConout("Atualizado De/Para de Filiais: " + cUUIDFil + " chave "+ cChaveFil + ". SourceBranch: " + sourceBranch)
				EndIf
			Else	
				If findFunction('TAFCONOUT')
					TafConout("Erro na Atualizacao do De/Para de Filiais: " + cUUIDFil + " chave "+ cChaveFil + ". SourceBranch: " + sourceBranch)
				EndIf
			EndIf   

		EndIf 

	EndIf 

	aSize(aEmpsProf,0)

Return (lFound)

//----------------------------------------------------------------------------
/*/{Protheus.doc} foundBranch
Realiza Busca da Filial no Cache criado pela função TAFGetDePara 
no fonte TAF_CFGJOB.

@sourceBranch - Filial do Erp
@aEmpresas - Array com o De/Para de Empresas TAF x ERP
@lRetFilTAF - Define se deve retornar também a Filial do Taf no parametro cFilTAF
@cFilTAF 	- (referência) Filial do TAF se lRetFilTAF for True
@cEmpTaf 	- (referência) Codigo do Grupo de Empresa


@author Evandro dos Santos O. Teixeira
@since 20/05/2018
@version 1.0
/*/
//--------------------------------------------------------------------------- 
Static Function foundBranch(sourceBranch,aEmpresas,lRetFilTAF,cFilTaf,cEmpTaf)

	Local nX as numeric 
	Local nPosEmpTAF as numeric 
	Local lReturn as logical 

	Default cFilTaf := ""
	Default cEmpTaf := ""

	nX := 0
	nPosEmpTAF := 0
	lReturn := .F. 

	/*+------------------------------------------------------------+
		| Estrutura do Array de De/Para:  		 				   |
		|											               |
		| aEmpresas[n] - Array						               |
		| aEmpresas[n][1] - Empresa     			               |	
		| aEmpresas[n][2] - Array					               |
		| aEmpresas[n][2][n][1] - Filial ERP  		               |
		| aEmpresas[n][2][n][2] - Filial TAF		               |	
		+----------------------------------------------------------+*/ 
	For nX := 1 To Len(aEmpresas)

		nPosEmpTAF := aScan(aEmpresas[nX][2],{|emps|AllTrim(emps[1]) == AllTrim(sourceBranch)}) 

		If (nPosEmpTAF > 0)
			cEmpTAF := aEmpresas[nX][1] //Tenho que pegar o Grupo de Empresas pq é o sufixo que 
			//está sendo utilizando para identificar as threads.
			
			If lRetFilTAF
				cFilTAF := aEmpresas[nX][2][nPosEmpTAF][2] // Filial do TAF
			EndIf
			
			nX := Len(aEmpresas) + 1 //força a saida do laço pq já achei a empresa
			lReturn := .T.
		EndIf

	Next nX

Return lReturn 

//----------------------------------------------------------------------------
/*/{Protheus.doc} getPosEmpresa
Retorna a Posicição no array da empresa informada em cCompany

@cCompany - Codigo da Empresa a ser pesquisada
@aEmpresas - Array com o De/Para de Empresas TAF x ERP
@nPosEmpTAF - Retorna posicação da empresa no array aEmpresas

@lReturn - Retorna se a empresa foi localizada no array

@author Evandro dos Santos O. Teixeira
@since 20/05/2018
@version 1.0
/*/
//--------------------------------------------------------------------------- 
Static Function getPosEmpresa(cCompany,aEmpresas,nPosEmpTAF)

	Local lReturn as logical 

	Default cCompany := ""
	Default nPosEmpTAF := 0

	nX := 0
	lReturn := .F. 

	/*+------------------------------------------------------------+
		| Estrutura do Array de De/Para:  		 				   |
		|											               |
		| aEmpresas[n] - Array						               |
		| aEmpresas[n][1] - Empresa     			               |	
		| aEmpresas[n][2] - Array					               |
		| aEmpresas[n][2][n][1] - Filial ERP  		               |
		| aEmpresas[n][2][n][2] - Filial TAF		               |	
		+----------------------------------------------------------+*/ 

		nPosEmpTAF := aScan(aEmpresas[1],{|emps|AllTrim(emps) == AllTrim(cCompany)}) 

		If (nPosEmpTAF > 0)
			lReturn := .T.
		EndIf

Return lReturn 

//----------------------------------------------------------------------------
/*/{Protheus.doc} WSGetPostFil
Recupera a filial do primeiro registro de um lote 
Obs: Essa função foi criada para evitar o uso do FWJsonDeserialize antes da
chamada IPC, evitando assim o uso da função 2x

@cJasonBody - Mensagem contida no body do POST

@author Evandro dos Santos O. Teixeira
@since 14/12/2017
@version 1.0
/*/
//--------------------------------------------------------------------------- 
Function WSGetPostFil(cJasonBody)

	Default  cJasonBody := ""

	nPos := At("sourceBranch",cJasonBody)
	cCodFil := Substr(cJasonBody,nPos-1)
	nPos := At(",",cCodFil)
	If nPos > 0
		cCodFil := Substr(cCodFil,1,nPos-1)
	Else
		nTamJson := Len(AllTrim(cJasonBody))
		cCodFil := Substr(cCodFil,1,nTamJson-2)
	EndIf 
	
	nPos := At(":",cCodFil)
	cCodFil := Substr(cCodFil,nPos+1)
	cCodFil := StrTran(cCodFil,'"','')
	cCodFil := AllTrim(cCodFil)

Return cCodFil 

//----------------------------------------------------------------------------
/*/{Protheus.doc} getErrResponse
Cria Json de resposta para as mensagens com erro.

@cCodErr - Codigo do Erro
@cDescription - Descrição do Erro

@author Evandro dos Santos O. Teixeira
@since 14/12/2017
@version 1.0
/*/
//--------------------------------------------------------------------------- 
Static Function getErrResponse(cCodErr,cDescription)

	Local cResponse := ""
	Default cCodErr := ""
	Default cDescription := ""

	cResponse := '{'
	cResponse += '"coderr" : ' + cCodErr
	cResponse += ','
	cResponse += '"description" : "' + cDescription  + '"'
	cResponse += '}'

Return (cResponse)
