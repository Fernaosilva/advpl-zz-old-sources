#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "APWEBSRV.CH"
#INCLUDE "OMSXCPL.CH"
//Fonte responsável por agrupar as funções de envio de dados para o cockpit logístico
#DEFINE CPL_SERVICE 1
#DEFINE CPL_INSERT 2
#DEFINE CPL_UPDATE 3
#DEFINE CPL_DELETE 4
#DEFINE CPL_XMLINS 5
#DEFINE CPL_TABELA 6

#DEFINE CPL_CAIXA 0
#DEFINE CPL_TUBO 1
#DEFINE CPL_BOBINA 2
#DEFINE CPL_LIQUIDO 3
#DEFINE CPL_INDEFINIDO 4

//Interno
Static _lFunTime := FindFunction("TimeGlbValue")

//Acessíveis externamente

//Lista de Unidades federativas reconhecidas até o momento
Static _aUfs := {"AC","AL","AM","AP","BA","CE","DF","ES","GO","MA","MG","MS","MT","PA","PB","PE","PI","PR","RJ","RN","RO","RR","RS","SC","SE","SP","TO"}
Static _cUfs := "AC,AL,AM,AP,BA,CE,DF,ES,GO,MA,MG,MS,MT,PA,PB,PE,PI,PR,RJ,RN,RO,RR,RS,SC,SE,SP,TO"

Static _aOMSXData
/*/{Protheus.doc} GetOmsxData
	Responsável por recupar um conteúdo de uma chave. Acessa o array estatico _aOMSXData, 
	depende dos dados adicionados pela AddOmsxData. Neste formato, não há necessidade de declara variável estática ou uma classe.
	Returna nulo quando não encontra
@author siegklenes.beulke
@since 06/09/2016
@version 1.0
@param cChave, characters, Chave de pesquisa, se não informado, retorna o array inteiro
@example
(examples)
@see (links_or_references)
/*/
Function GetOmsxData(cChave)
Local xRet := Nil
Local nPos
	If Empty(cChave)
		If Type("_aOMSXData") == "A"
			xRet := aClone(_aOMSXData)
		Else
			xRet := _aOMSXData
		EndIf
	Else
		If !Empty(_aOMSXData)
			nPos := aScan(_aOMSXData,{|x| x[1] == cChave})
			If nPos > 0
				xRet := _aOMSXData[nPos][2]
			EndIf
		EndIf
	EndIf
Return xRet
/*/{Protheus.doc} AddOmsxData
	Responsável por adicionar/atribuir dados no array estático.
@author siegklenes.beulke
@since 06/09/2016
@version 1.0
@param cChave, characters, Chave de relacionamento, utilizado pela GetOmsxData
@param xData, Qualquer, conteúdo a ser adicionado ou substituido
@example
(examples)
@see (links_or_references)
/*/
Function AddOmsxData(cChave,xData)
Local nPos
	If ValType(_aOMSXData) != "A"
		_aOMSXData := {}
	EndIf

	nPos := aScan(_aOMSXData,{|x| x[1] == cChave})
	If nPos > 0
		_aOMSXData[nPos][2] := xData
	Else
		aAdd(_aOMSXData, {cChave,xData} )
		nPos := Len(_aOMSXData)
	EndIf
Return nPos
/*/{Protheus.doc} ClrOmsxData
	Responsável por limpar o array estático.
@author siegklenes.beulke
@since 06/09/2016
@version 1.0
@example
(examples)
@see (links_or_references)
/*/
Function ClrOmsxData()
	If Type("_aOMSXData") == "A"
		aSize(_aOMSXData,0)
	Else
		_aOMSXData := Nil
	EndIf
Return
/*/{Protheus.doc} SetOmsxData
	Utilizado quando já possúi um array no formato {{"cChave",xConteudo}[,{"cChave",xConteudo}...]}}
@author siegklenes.beulke
@since 06/09/2016
@version undefined
@param aArray, array, Array que irá substituir o array estático _aOMSXData
@example
(examples)
@see (links_or_references)
/*/
Function SetOmsxData(aArray)
	_aOMSXData := aClone(aArray)
Return

/*/{Protheus.doc} lTestouCon
	Variáveis de teste de conexão, uso de envio batch
	_lTestouCon, Indica se já houve teste de conexão
	_lConectou , Indica se já está conectado
	OMSXGETCON() Retorna se está conectado após teste de conexão
	OMSXCLRCON() Seta a limpeza da variável, para que numa próxima execução possa retestar a conexão
@author siegklenes.beulke
@since 06/09/2016
@example
(examples)
@see (links_or_references)
/*/
Static _lTestouCon := .F.
Static _lConectou := .F.

Function OMSXGETCON()
Return _lConectou

Function OMSXCLRCON()
	If !_lConectou
		_lTestouCon := .F.
	EndIf
Return 

/*/{Protheus.doc} lRegFalha
	Variáveis de registro de falha, para indicar para a função que envia os dados que deve indicar a classe que grava registro de falha
	para não utilizar a tabela tradicional e realizar o tratamento internamente.
	_lRegFalha, Indica se deve registrar na tabela DJW o registro de falha.
	OMSXSETFAL(lFalha) seta se deverá gravar o registro de falha(.T.) na DJW ou não.
@author siegklenes.beulke
@since 06/09/2016
@example
(examples)
@see (links_or_references)
/*/
Static _lRegFalha := .T.

Function OMSXSETFAL(lFalha)
	_lRegFalha := lFalha
Return
/*/{Protheus.doc} OMSXCPLWS
	Classe cliente de webService para transmitir a mensagem ao cockpit logístico
@author siegklenes.beulke
@since 06/09/2016
@version undefined
@example
(examples)
@see (links_or_references)
/*/
WSCLIENT OMSXCPLWS
	
	WSMETHOD New
	WSMETHOD SetUrl
	WSMETHOD SetServico
	WSMETHOD SetMetodo
	WSMETHOD SetXmlNameSpace
	WSMETHOD SetParametros // Recebe um array com os dados de configuração e configura o serviço
	WSMETHOD AddSoap // Responsável por concatenar a string que será enviado ao CPL
	WSMETHOD Envia // Dispara o envio dos dados.
	
	WSDATA   _URL							AS String
	WSDATA   _HEADOUT						AS Array of String
	WSDATA   _COOKIES						AS Array of String
	WSDATA   cServico						AS String //Serviço de aquisição do lado cockpit logístico
	WSDATA   cMetodo						AS String //Método  de aquisição do lado cockpit logístico
	WSDATA   cxmlins						AS String //XmlNameSpace, uso do cockpit logístico
	WSDATA   cSoapAdd						AS STRING //Xml Adicionado para envio
	WSDATA   cIniMetodo						AS STRING //Gerado automaticamente utilizando ::cMetodo e ::cxmlins. Em caso de problemas, pode-se substituir diretamente o conteúdo 
	WSDATA   cFimMetodo						AS STRING //Gerado automaticamente utilizando ::cMetodo. Em caso de problemas, pode-se substituir diretamente o conteúdo
	WSDATA   lSucesso						AS BOOLEAN //Indica o resultado do método ENVIA
	WSDATA   cMsgRet						AS STRING //Indica a mensagem de retorno capturado pelo método envia
	WSDATA	 cTabEnv						AS STRING //Indica a tabela do Protheus que está sendo enviada. Usado para diferenciar para ponto de entrada 
	WSDATA   nOper							AS NUMERIC//Indica operação que está sendo enviada. Usado para diferenciar para chamada ponto de entrada
	WSDATA   oRetorno
ENDWSCLIENT

WSMETHOD NEW WSCLIENT OMSXCPLWS
	::cSoapAdd := ""
	::lSucesso := .F.
	::cMsgRet  := ""
Return Self

WSMETHOD SetUrl WSSEND cUrl WSCLIENT OMSXCPLWS

	::_URL := cUrl

Return

WSMETHOD SetServico WSSEND cTipoServ WSCLIENT OMSXCPLWS

	::cServico := cTipoServ

Return

WSMETHOD SetMetodo WSSEND cMetod WSCLIENT OMSXCPLWS

	::cMetodo := cMetod

Return

WSMETHOD SetXmlNameSpace WSSEND cXmlName WSCLIENT OMSXCPLWS

	::cxmlins := "http://www.neolog.com.br/cpl/acquisition/" +cXmlName + "/"

Return

WSMETHOD SetParametros WSSEND aParametros, nOperacao WSCLIENT OMSXCPLWS

	::SetServico(aParametros[CPL_SERVICE])
	::SetMetodo(aParametros[nOperacao])
	::SetXmlNameSpace(aParametros[CPL_XMLINS])
	
	If Rat("/",::_URL) == Len(::_URL)
		::_URL := SubStr(::_URL,1,Len(::_URL)-1)
	EndIf
	
	::_URL += "/" + ::cServico
	::cTabEnv := aParametros[CPL_TABELA]
	::nOper := nOperacao
Return

WSMETHOD AddSoap WSSEND cString WSCLIENT OMSXCPLWS

	::cSoapAdd += cString
	
Return

WSMETHOD Envia WSCLIENT OMSXCPLWS
	Local cSoap := ""
	Local oXmlRet
	Local aErros
	Local nX
	Local nY
	Local aItems
	Local cSoapPto
	Local cToken
	Local cSoapSend
	Local XMLHeadRet
	Local aHeadOut
	Local XMLPostRet
	Local oXmlRet
	Private XMLREC

	If ::nOper != CPL_DELETE .And. ::cTabEnv != "DJZ" .And. ExistBlock("OMSXCPL01")
		
		cSoapPto := ExecBlock("OMSXCPL01",.F.,.F.,{::cSoapAdd})
		If !Empty(cSoapPto)
			::cSoapAdd := cSoapPto
		EndIf
		
	EndIf
	
	
	BEGIN WSMETHOD
		
		
		
		If Empty(::cIniMetodo)
			cSoap += '<' + ::cMetodo + ' xmlns="' + ::cxmlins + '">'
		Else
			cSoap += ::cIniMetodo
		EndIf
		
		cSoap += ::cSoapAdd
		
		If Empty(::cFimMetodo)
			cSoap += "</" + ::cMetodo + ">"
		Else
			cSoap += ::cFimMetodo
		EndIf
		::cSoapAdd := cSoap
		cToken := OMGETTOKEN()
		If Empty(cToken) //Quando não há token
			oXmlRet := SvcSoapCall(	Self,cSoap,; 
				"",; 
				"DOCUMENT",::cxmlins,,,; 
				::_URL)
		Else
			cSoapSend := '<soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/">'
			cSoapSend += '<soapenv:Header/>'
			cSoapSend += '<soapenv:Body>'
			cSoapSend += cSoap
			cSoapSend += '</soapenv:Body>'
			cSoapSend += '</soapenv:Envelope>'
			XMLHeadRet:= ""
			aHeadOut  := {'user.token: ' + cToken ,'Content-Type: text/xml;charset=utf-8','SOAPAction: ""','User-Agent: Mozilla/4.0 (compatible; Protheus 7.00.100812P-20101227; ADVPL WSDL Client 1.101007)'}
			XMLPostRet := HTTPSPost(::_URL, "", "", "", "", cSoapSend, 30, aHeadOut, @XMLHeadRet)
			oXmlRet := XmlParser ( XMLPostRet, "NS1", "", "") 
			XMLREC := classdataarr(oXmlRet)[1][2]
			oXmlRet := TMSXGetItens("Body","O")
		EndIf
		XMLREC := classdataarr(oXmlRet)[1][2]
		aItems := TMSXGetAll("RESULT:RESULTS:RESULT")
		For nY := 1 To Len(aItems)
			If aItems[nY]:_SUCESS:TEXT == "false"
				::lSucesso := .F.
				::cMsgRet += REPLICATE("-",40) + CRLF + STR0007 +  aItems[nY]:_IDENTIFIER:TEXT + CRLF + STR0008 + CRLF // "Identificador :" ## "Código(s) de erro(s):" 
				XMLREC := aItems[nY]
				aErros := TMSXGetAll("ERRORCODES:ERRORCODE:VALUE")
				For nX := 1 To Len(aErros)
					::cMsgRet += aErros[nX]:TEXT + CRLF
				Next nX
			EndIf
		Next nY
	END WSMETHOD
	
	If !Empty(GetWSCError())
		::lSucesso := .F.
		::cMsgRet += cValToChar(GetWSCError() ) + CRLF
		::cMsgRet += cValToChar(GetWSCError(2)) + CRLF
		::cMsgRet += cValToChar(GetWSCError(3)) + CRLF
	ElseIf Empty(::cMsgRet)
		::lSucesso := .T.
	EndIf
	::oRetorno := oXmlRet
	
Return
/*/{Protheus.doc} CPLENVBATCH
	Abstração para não reconectar em um envio em batch depois de conectado.
	Preenche as variáveis com os parâmetros em formato Private.
@author siegklenes.beulke
@since 06/09/2016
@version undefined
@param cTabela, characters, Tabela a ser enviada
@param nOperacao, numeric, Operação de dados a ser enviado
@example
(examples)
@see (links_or_references)
/*/
Function CPLENVBATCH( cTabela, nOperacao)
	Local lEnviou := .F.
	Local lConectado := .F.
	Local oData
	Local aAreaTmp
	Private cRetCPLWST := ""
	Default nOperacao := MODEL_OPERATION_UPDATE
	_MV_CPLCAT := SuperGetMv("MV_CPLCAT",.F.,"2")
	_MV_CPLURL := SuperGetMv("MV_CPLURL",.F.,"")
	_MV_CPLIDS := StrTrim(SuperGetMv("MV_CPLIDS",.F.,"PROTHEUS"),30)
	_MV_CPLTP1 := StrTrim(SuperGetMv("MV_CPLTP1",.F.,""),30)
	_MV_CPLTP2 := StrTrim(SuperGetMv("MV_CPLTP2",.F.,""),30)
	_MV_CPLTP3 := StrTrim(SuperGetMv("MV_CPLTP3",.F.,""),30)
	_MV_CPLINV := SuperGetMv("MV_CPLINV",.F.,"")
	_MV_CPLREG := StrTrim(SuperGetMv("MV_CPLREG",.F.,""),30)
	_MV_CPLEMB := StrTrim(SuperGetMv("MV_CPLEMB",.F.,""),255)
	_MV_CPLDBG := SuperGetMv("MV_CPLDBG",.F.,"2")
	_MV_CPLLOG := SuperGetMv("MV_CPLLOG",.F.,"\system\")
	_MV_CPLENT := SuperGetMv("MV_CPLENT",.F.,"2")
	_MV_INTTMS := SuperGetMv("MV_INTTMS",.F.,"2")
	_MV_CPLTRA := SuperGetMv("MV_CPLTRA",.F.,"2")
	
	If IntegSusp(cTabela,nOperacao)
		Return .T.
	EndIf
	
	If !_lTestouCon
		lConectado := OMSXCPLWST(_MV_CPLURL,.F.)
		If !lConectado
			oData := OMSXCPL3CLS():New()
			
			oData:lDjw := _lRegFalha
			
			oData:ACAO := If(nOperacao == MODEL_OPERATION_DELETE,'2','1')
			
			If IsBlind()
				oData:USRREG := "ENVBATCH POR JOB"
			EndIf
			
			If (cTabela)->(IndexOrd()) != 1
				aAreaTmp := (cTabela)->(GetArea())
				(cTabela)->(dbSetOrder(1))
			EndIf
			
			oData:TABELA := cTabela
			oData:CHAVE  := (cTabela)->(&((cTabela)->(IndexKey())))
			
			If !Empty(aAreaTmp)
				RestArea(aAreaTmp)
			EndIf
			
			oData:RECTAB := (cTabela)->(RecNo())
			
			OMSXCPL3REG(oData,cRetCPLWST)
			FreeObj(oData)
		EndIf
		_lTestouCon := .T.
		_lConectou := lConectado
	Else
		lConectado := _lConectou
	EndIf
	
	If lConectado
	
		lEnviou := OMSXCPLENVIA(cTabela,nOperacao,lConectado,.T.)
		
	EndIf
	
Return lEnviou
/*/{Protheus.doc} OMSXJOBCAD
	Cadastra o consumo e a função passada cFunc como Job e reinicia job parados a determinado tempo.
	O Job consulta uma lista de pendências, consome e atualiza a lista. 
@author siegklenes.beulke
@since 06/09/2016
@version undefined
@param cTabela, characters, Alias de tabela quando um registro ou array no formato {{"TAB",nRecno}[,{"TAB",nRecno}...]}
@param nOperacao, numeric, Operação a ser realizada (Inserção, atualização, exclusão)
@param cFunc, characters, Nome da Função que será chamada na execução do Job
@example
(examples)
@see (links_or_references)
/*/
Function OMSXJOBCAD(cTabela,nOperacao,cFunc)
	Local cJobs
	Local aJobs
	Local nX
	Local aThreads      := GetUserInfoArray()
	Local cEnvServer    := GetEnvServer()   
	Local cComputerName := GetComputerName()
	Local nTenta		:= 5
	
	Default cFunc := "OMSXDOJOB"
	
	While GetGlbValue(cEnvServer + CEMPANT + cFunc + "LOCK") == "T"
		SLEEP(66)
		If OMSXTEMPO( cEnvServer + CEMPANT + cFunc + "LOCK") > 10
			OMSXCLRGLB(cEnvServer + CEMPANT + cFunc + "LOCK")
			Exit
		EndIf
	EndDo
	
	OMSXPUTGLB(cEnvServer + CEMPANT  + cFunc + "LOCK","T")
	
	cJobs := GetGlbValue(cEnvServer + CEMPANT  + cFunc ) + ""
	If cJobs == Nil
		cJobs := ""
	EndIf
	aJobs := StrToKarr(cJobs,"}")
	If Len(aJobs) == 1 .And. Empty(aJobs[1])
		If ValType(cTabela) == "C"
			aJobs[1] := cTabela + "|" + cValToChar(nOperacao) + "|" + cValToChar((cTabela)->(RecNo())) + "|" + CFILANT
		Else
			aJobs[1] := cTabela[1][1] + "|" + cValToChar(nOperacao) + "|" + cValToChar(cTabela[1][2]) + "|" + CFILANT
			For nX := 2 To Len(cTabela)
				aAdd(aJobs,cTabela[nX][1] + "|" + cValToChar(nOperacao) + "|" + cValToChar(cTabela[nX][2]) + "|" + CFILANT )
			Next nX 
		EndIf
	Else
		If ValType(cTabela) == "C"
			aAdd(aJobs,cTabela + "|" + cValToChar(nOperacao) + "|" + cValToChar((cTabela)->(RecNo())) + "|" + CFILANT )
		Else
			For nX := 1 To Len(cTabela)
				aAdd(aJobs,cTabela[nX][1] + "|" + cValToChar(nOperacao) + "|" + cValToChar(cTabela[nX][2]) + "|" + CFILANT )
			Next nX
		EndIf
	EndIf
	
	cJobs := ""
	
	For nX := 1 To Len(aJobs)
		If !Empty(aJobs[nX])
			cJobs += aJobs[nX] + '}'
		EndIf
	Next nX
	
	OMSXPUTGLB(cEnvServer + CEMPANT + cFunc , cJobs)
	OMSXPUTGLB(cEnvServer + CEMPANT + cFunc + "LOCK","F")
	
	nX := aScan(aThreads,{|x| x[2] == cComputerName .And. x[5] == cFunc .And. x[6] == cEnvServer})
	
	If nX == 0 .Or. OMSXTEMPO( cEnvServer + CEMPANT  + cFunc + "STARTED") == -1
		If OMSXTEMPO( cEnvServer + CEMPANT  + cFunc + "STARTED") > 900
			If !Empty(GetGlbValue(cEnvServer + CEMPANT  + cFunc + "STARTED"))
				aThread := StrToKarr(GetGlbValue(cEnvServer + CEMPANT  + cFunc + "STARTED"),"][")
				If !Empty(aThread) .And. Len(aThread) >= 4
					KillUser ( aThread[1], aThread[2], aThread[3], aThread[4] )
				EndIf
			EndIf
			OMSXCLRGLB( cEnvServer + CEMPANT  + cFunc + "STARTED")
		EndIf
		StartJob(cFunc ,cEnvServer, .F., CEMPANT, CFILANT, cEnvServer, cComputerName)
	EndIf
Return
/*/{Protheus.doc} JobStarted
	Indica que o Job Iniciou
@author siegklenes.beulke
@since 06/09/2016
@version undefined
@param cFunc, characters, Nome do Job
@param cEant, characters, Empresa do Job
@param cEServer, characters, Servidor do ambiente
@param cCName, characters, Nome do computador
@example
(examples)
@see (links_or_references)
/*/
Static Function JobStarted(cFunc,cEant,cEServer,cCName)
	Local aThreads
	aThreads := GetUserInfoArray()
	nX := aScan(aThreads,{|x| x[2] == cCName .And. x[5] == cFunc .And. x[6] == cEServer})
	OMSXPUTGLB(cEServer + cEant  + cFunc + "STARTED",aThreads[nX][1] + "][" + aThreads[nX][2] + "][" + cValToChar(aThreads[nX][3]) + "][" + aThreads[nX][4] + "][" )
	aSize(aThreads,0)
Return
/*/{Protheus.doc} VerifyJobs
	Recupera os afazeres do Job. Se alguma outra thread está atualizando/consumindo, aguarda o termino
@author siegklenes.beulke
@since 06/09/2016
@version undefined
@param cFunc, characters, Nome do Job
@param cEant, characters, Empresa do Job
@param cEServer, characters, Servidor do ambiente
@example
(examples)
@see (links_or_references)
/*/
Static Function VerifyJobs(cFunc,cEant,cEServer)
	Local cJobs
	
	While GetGlbValue(cEServer + cEant  + cFunc + "LOCK") == "T"
		SLEEP(250)
		If OMSXTEMPO( cEServer + cEant  + cFunc + "LOCK") > 10
			OMSXCLRGLB(cEServer + cEant  + cFunc + "LOCK")
			Exit
		EndIf
	EndDo
	
	OMSXPUTGLB(cEServer + cEant  + cFunc + "LOCK","T")
	cJobs := GetGlbValue(cEServer + cEant  + cFunc)
Return cJobs
/*/{Protheus.doc} SetJobWorking
	Indica o status de Working do Job
@author siegklenes.beulke
@since 06/09/2016
@version undefined
@param cFunc, characters, Nome do Job
@param cEant, characters, Empresa do Job
@param cEServer, characters, Servidor do ambiente
@param lWork, logical, Indica se irá iniciar seu afazeres ou se terminou seus afazeres
@param cInfo, characters, Variável "STARTED" Salva. o objetivo é atualizar a ultima iteração com a variável, quando lwork == .F.
@example
(examples)
@see (links_or_references)
/*/
Static Function SetJobWorking(cFunc,cEant,cEServer,lWork,cInfo)
	If lWork
		cInfo := GetGlbValue(cEServer + cEant  + cFunc + "STARTED")
		//OMSXCLRGLB( cEServer + cEant  + cFunc + "STARTED")
	Else
		OMSXPUTGLB(cEServer + cEant + cFunc + "STARTED",cInfo)
	EndIf
Return cInfo


//CEMPANT, CFILANT, cEnvServer, cComputerName
/*/{Protheus.doc} OMSXDOJOB
	Job responsável por envio assincrono de dados de cadastro
@author siegklenes.beulke
@since 06/09/2016
@version undefined
@param cPar1, characters, CEMPANT
@param cPar2, characters, CFILANT
@param cPar3, characters, cEnvServer
@param cPar4, characters, cComputerName
@example
(examples)
@see (links_or_references)
/*/
Function OMSXDOJOB(cPar1,cPar2,cPar3,cPar4)
	Local cJobs
	Local aJobs
	Local aJob
	Local cTabela,nOperacao,nRecNo
	Local aReg
	Local nX
	Local cInfo
	Local cFunc := "OMSXDOJOB"
	
	If TMSWSInit({cPar1,cPar2},cFunc)
		JobStarted(cFunc,cPar1,cPar3,cPar4)
		While .T.
			cJobs := VerifyJobs(cFunc,cPar1,cPar3)
			cInfo := SetJobWorking(cFunc,cPar1,cPar3,.T.)
			If !EmptY(cJobs)
				
				aJobs := StrToKarr(cJobs,"}")
				aReg  := StrToKarr(aJobs[Len(aJobs)],"|")
				cTabela := aReg[1]
				nOperacao := Val(aReg[2])
				nRecNo := Val(aReg[3])
				CFILANT := aReg[4]
				aDel(aJobs,Len(aJobs))
				cJobs := ""
				
				For nX := 1 To Len(aJobs)
					
					If aJobs[nX] != Nil 
						aJob := StrToKarr(aJobs[nX],"|")
						If aJob[1] != aReg[1] .Or. aJob[2] != aReg[2] .Or. aJob[3] != aReg[3] .Or. aJob[4] != aReg[4]
							cJobs += aJobs[nX] + '}'
						EndIf
					EndIf
				Next nX
				
				aSize(aReg,0)
				
				OMSXPUTGLB(cPar3 + cPar1  + cFunc ,cJobs)
				OMSXPUTGLB(cPar3 + cPar1  + cFunc + "LOCK","F")
				
				dbSelectArea(cTabela)
				(cTabela)->(dbGoTo(nRecNo))
				If !CPLENVBATCH(cTabela,nOperacao);
					.And. !OMSXGETCON()
					OMSXCLRCON()
				EndIf
				
				If !Empty(cJobs)
					Loop
				EndIf
			Else
				OMSXPUTGLB(cPar3 + cPar1 + cFunc + "LOCK","F")
			EndIf
			SetJobWorking(cFunc,cPar1,cPar3,.F.,cInfo)
			Sleep(500)
		EndDo
	EndIf
Return

/*/{Protheus.doc} OMSXDOJOB
	Job responsável por gerar viagem no TMS e liberar viagem no Cockpit Logístico 
@author siegklenes.beulke
@since 06/09/2016
@version undefined
@param cPar1, characters, CEMPANT
@param cPar2, characters, CFILANT
@param cPar3, characters, cEnvServer
@param cPar4, characters, cComputerName
@example
(examples)
@see (links_or_references)
/*/
Function TMSXDOJOB(cPar1,cPar2,cPar3,cPar4)
	Local cJobs
	Local aJobs
	Local aJob
	Local cTabela,nOperacao,nRecNo
	Local aReg
	Local nX
	Local cInfo
	Local cFunc := "TMSXDOJOB"
	
	If TMSWSInit({cPar1,cPar2},cFunc)
		JobStarted(cFunc,cPar1,cPar3,cPar4)
		While .T.
			cJobs := VerifyJobs(cFunc,cPar1,cPar3)
			cInfo := SetJobWorking(cFunc,cPar1,cPar3,.T.)
			If !EmptY(cJobs)
				
				aJobs := StrToKarr(cJobs,"}")
				aReg  := StrToKarr(aJobs[Len(aJobs)],"|")
				cTabela := aReg[1]
				nOperacao := Val(aReg[2])
				nRecNo := Val(aReg[3])
				CFILANT := aReg[4]
				aDel(aJobs,Len(aJobs))
				cJobs := ""
				
				For nX := 1 To Len(aJobs)
					
					If aJobs[nX] != Nil 
						aJob := StrToKarr(aJobs[nX],"|")
						If aJob[1] != aReg[1] .Or. aJob[2] != aReg[2] .Or. aJob[3] != aReg[3] .Or. aJob[4] != aReg[4]
							cJobs += aJobs[nX] + '}'
						EndIf
					EndIf
				Next nX
				
				aSize(aReg,0)
				OMSXPUTGLB(cPar3 + cPar1  + cFunc ,cJobs)
				OMSXPUTGLB(cPar3 + cPar1  + cFunc + "LOCK","F")
				
				dbSelectArea(cTabela)
				(cTabela)->(dbGoTo(nRecNo))
				INCLUI := .F.
				ALTERA := .T.
				TMSXCPL2GR()
				If !OMSXGETCON()
					OMSXCLRCON()
				EndIf
				If !Empty(cJobs)
					Loop
				EndIf
			Else
				OMSXPUTGLB(cPar3 + cPar1 + cFunc + "LOCK","F")
			EndIf
			SetJobWorking(cFunc,cPar1,cPar3,.F.,cInfo)
			Sleep(500)
		EndDo
	EndIf
Return

/*/{Protheus.doc} OMSXDOJOB
	Job responsável por cancelar documentos de viagem sendo canceladas pelo cockpit. 
	Possui caracteristica de execução atrasada, que seria o aguardo do cancelamente da viagem concluir no Cockpit Logístico.
	Caso não consiga desatualizar o documento, adiciona para o reenvio no final da fila
@author siegklenes.beulke
@since 06/09/2016
@version undefined
@param cPar1, characters, CEMPANT
@param cPar2, characters, CFILANT
@param cPar3, characters, cEnvServer
@param cPar4, characters, cComputerName
@example
(examples)
@see (links_or_references)
/*/
Function TMSXDOCAN(cPar1,cPar2,cPar3,cPar4)
	Local cJobs
	Local aJobs
	Local aJob
	Local cTabela,nOperacao,nRecNo
	Local aReg
	Local nX
	Local cInfo
	Local cFunc := "TMSXDOCAN"
	
	If TMSWSInit({cPar1,cPar2},cFunc)
		JobStarted(cFunc,cPar1,cPar3,cPar4)
		While .T.
			Sleep(900)
			cJobs := VerifyJobs(cFunc,cPar1,cPar3)
			cInfo := SetJobWorking(cFunc,cPar1,cPar3,.T.)
			While !EmptY(cJobs)
				
				aJobs := StrToKarr(cJobs,"}")
				aReg  := StrToKarr(aJobs[Len(aJobs)],"|")
				cTabela := aReg[1]
				nOperacao := Val(aReg[2])
				nRecNo := Val(aReg[3])
				CFILANT := aReg[4]
				aDel(aJobs,Len(aJobs))
				cJobs := ""
				
				For nX := 1 To Len(aJobs)
					
					If aJobs[nX] != Nil 
						aJob := StrToKarr(aJobs[nX],"|")
						If aJob[1] != aReg[1] .Or. aJob[2] != aReg[2] .Or. aJob[3] != aReg[3] .Or. aJob[4] != aReg[4]
							cJobs += aJobs[nX] + '}'
						EndIf
					EndIf
				Next nX
				
				OMSXPUTGLB(cPar3 + cPar1  + cFunc ,cJobs)
				OMSXPUTGLB(cPar3 + cPar1  + cFunc + "LOCK","F")
				
				dbSelectArea(cTabela)
				(cTabela)->(dbGoTo(nRecNo))
				If !CPLENVBATCH(cTabela,nOperacao)
					cJobs := VerifyJobs(cFunc,cPar1,cPar3)
					cInfo := SetJobWorking(cFunc,cPar1,cPar3,.T.)
					If !(aReg[1] + "|" + aReg[2] + "|" + aReg[3] + "|" + aReg[4] $ cJobs)
						cJobs += aReg[1] + "|" + aReg[2] + "|" + aReg[3] + "|" + aReg[4] + "}"
					EndIf
					OMSXPUTGLB(cPar3 + cPar1  + cFunc ,cJobs)
					OMSXPUTGLB(cPar3 + cPar1  + cFunc + "LOCK","F")
				EndIf
				If !OMSXGETCON()
					OMSXCLRCON()
				EndIf

				aSize(aReg,0)
				
			EndDo

			OMSXPUTGLB(cPar3 + cPar1 + cFunc + "LOCK","F")
			SetJobWorking(cFunc,cPar1,cPar3,.F.,cInfo)
			Sleep(500)
		EndDo
	EndIf
Return

Function OMGETTOKEN()
	Local cUsr
	Local cPsw
	Local cUrlAuth := SuperGetMv("MV_CPLUAUT",,"")
	Local cToken  := AllTrim(GetMv("MV_TOKCPL"))
	Local cDataHr :=  GetMv("MV_DTTOK")
	Local dData
	Local cHora
	Local nTempoPar  := GetMv("MV_EXPTOK")
	Local nTempo
	Local nHoras
	Local nMinutos
	Local nSegundos
	Local aDataHora := StrToKarr(cDataHr,"-")
	
	If Empty(cUrlAuth)
		Return ""
	EndIf


	
	If !Empty(aDataHora) .And. Len(aDataHora) == 2
		
		If nTempoPar >= 24
			nTempo := (Mod(nTempoPar,24))
			dData := Date() - nTempo
		EndIf
		
		If dData == CTOD(aDataHora[1])

			cHora := TIME()
			nHoras    := Val(SubStr(cHora,1,2))
			nMinutos  := Val(SubStr(cHora,4,2))
			nSegundos := Val(SubStr(cHora,7,2))
			
			nTempo := nHoras*3600 + nMinutos*60 + nSegundos
			
			cHora := aDataHora[2]
			nHoras    := Val(SubStr(cHora,1,2))
			nMinutos  := Val(SubStr(cHora,4,2))
			nSegundos := Val(SubStr(cHora,7,2))
			
			If ABS( (nTempo - (nHoras*3600 + nMinutos*60 + nSegundos)) / 3600 ) >= nTempoPar
				cToken := "" //Expirou o token
			EndIf
			
		Else
			cToken := "" //Expirou o token
		EndIf
	Else
		aDataHora := {}
	EndIf
	
	If Empty(cToken) .Or. Empty(aDataHora)
		cUsr := StrTran(SuperGetMv("MV_USRCPL",.F.,"")," ","")
		cPsw := AllTrim(SuperGetMv("MV_PSWCPL",.F.,""))
	EndIf
	
	If !Empty(cUsr) .And. !Empty(cPsw)
		
		cToken := OMCPLBuscaToken(cUrlAuth,cUsr,cPsw)
		
        PutMv("MV_TOKCPL",cToken)
        PutMv("MV_DTTOK",DTOC(DATE()) + '-' + TIME())
	EndIf
	
Return cToken

Function OMCPLBuscaToken(cUrlAuth,cUsr,cPsw)
	Local cToken
	Local cXMLPostRet
	Local cSoapSend
	Local XMLHeadRet
	Local aHeadOut
	aHeadOut  := {'Content-Type: text/xml;charset=utf-8','SOAPAction: ""','User-Agent: Mozilla/4.0 (compatible; Protheus 7.00.100812P-20101227; ADVPL WSDL Client 1.101007)'}
	XMLHeadRet:= ""
	
	cSoapSend := '<soapenv:Envelope xmlns:soapenv="http://schemas.xmlsoap.org/soap/envelope/" xmlns:aut="http://www.neolog.com.br/cpl/gateway/authentication/">'
	cSoapSend += '<soapenv:Header/>'
	cSoapSend += '<soapenv:Body>'
	cSoapSend += '<aut:credentials>'
	cSoapSend += '<username>' + cUsr + '</username>'
	cSoapSend += '<password>' + cPsw + '</password>'
	cSoapSend += '</aut:credentials>'
	cSoapSend += '</soapenv:Body>'
	cSoapSend += '</soapenv:Envelope>'
     
	cXMLPostRet := HTTPSPost(AllTrim(cUrlAuth), "", "", "", "", cSoapSend, 30, aHeadOut, @XMLHeadRet)
	
	oXmlSoap := XmlParser ( cXMLPostRet, "", "", "")
	If Type("oXmlSoap:_SOAP_ENV_ENVELOPE:_SOAP_ENV_BODY:_NS3_AUTHENTICATIONTOKEN") == "O"
		oToken := oXmlSoap:_SOAP_ENV_ENVELOPE:_SOAP_ENV_BODY:_NS3_AUTHENTICATIONTOKEN 
	ElseIf Type("oXmlSoap:_SOAP_ENV_ENVELOPE:_SOAP_ENV_BODY:_NS2_AUTHENTICATIONTOKEN") == "O"
		oToken := oXmlSoap:_SOAP_ENV_ENVELOPE:_SOAP_ENV_BODY:_NS2_AUTHENTICATIONTOKEN 
	ElseIf Type("oXmlSoap:_SOAP_ENV_ENVELOPE:_SOAP_ENV_BODY:_NS1_AUTHENTICATIONTOKEN") == "O"
		oToken := oXmlSoap:_SOAP_ENV_ENVELOPE:_SOAP_ENV_BODY:_NS1_AUTHENTICATIONTOKEN 
	ElseIf Type("oXmlSoap:_SOAP_ENV_ENVELOPE:_SOAP_ENV_BODY:_AUTHENTICATIONTOKEN") == "O"
		oToken := oXmlSoap:_SOAP_ENV_ENVELOPE:_SOAP_ENV_BODY:_AUTHENTICATIONTOKEN 
	Else
		MsgAlert(STR0018)
		Return ""
	EndIf
	
	If Type("oToken:_SUCCESSFUL") == "O"
		If UPPER(oToken:_SUCCESSFUL:TEXT) == "TRUE"
			cToken := oToken:_TOKEN:TEXT
		Else
			MsgAlert(STR0019)
			Return ""
		EndIf
	Else
		MsgAlert(STR0020)
		Return ""
	EndIf
Return cToken

/*/{Protheus.doc} OMSXCPLENVIA
	Responsável por enviar o registro para o CPL. Necessita do registro posicionado.
	Ignora requisições não suportadas;
	Configura o cliente de WebService
	Registra falha de conexão/transmissão;
	Registra xml enviado em caso de debug ativo;
	
@author siegklenes.beulke
@since 06/09/2016
@version undefined
@param cTabela, characters, Alias da Tabela
@param nOperacao, numeric, Operação de dados a ser executada
@param lConectado, logical, se não deve testar a conexão (uso CPLENVBATCH)
@param lBatch, logical, descricao, se foi executado pelo CPLENVBATCH
@example
(examples)
@see (links_or_references)
/*/
Function OMSXCPLENVIA(cTabela,nOperacao,lConectado,lBatch)
	Local lEnviou := .F.
	Local oWsCpl
	Local aConfig
	Local nDimPadrao := 0.001
	Local nAltura
	Local nLargura
	Local nComprimento
	Local cCodLocal
	Local cCodRel
	Local cCodTms
	Local cCodFlAtu
	Local cCodSol
	Local cAlsql
	Local dDataIni
	Local dDataFim
	Local cHoraIni
	Local cHoraFim
	Local cDudRecno
	Local cDudTipTra
	Local cFilBkp
	Local oData
	Local aAreaTmp
	Local cCodFlOri
	Local cCodFil
	Local nQtdVol
	Local cMunicipio := ""
    Local cFilSb1
	Local cTpPed
	Local cIdent
	Local cCode
	Local cPrior
	Local dDTCreat
	Local dPick
	Local dIniDeli
	Local dEndDeli
	Local cOrderId
	Local cSource
	Local cProdId
	Local nQde
	Local nPrice
	Local cOrigem
	Local cDestino
	Local nQdeLib
	Local nPeso
	Local cCplemb
	Local cModal
	Local cIncoterm
	Local cCplinv
	Local cStatusCan
	Local cRegId
	Local cViagId
	Local cSeqCar
	Local cPedido
	Local nMensagem

	Private cRetCPLWST := ""
	Default lConectado := .F.
	Default lBatch := .F.

    If(cStatusCan == "1")
        MsgInfo(STR0002)
		Return .F.
    EndIf
    
	If !lBatch
		If IntegSusp(cTabela,nOperacao)
			Return .T.
		EndIf
		_MV_CPLCAT := SuperGetMv("MV_CPLCAT",.F.,"2")
		_MV_CPLURL := SuperGetMv("MV_CPLURL",.F.,"")
		_MV_CPLIDS := StrTrim(SuperGetMv("MV_CPLIDS",.F.,"PROTHEUS"),30)
		_MV_CPLTP1 := StrTrim(SuperGetMv("MV_CPLTP1",.F.,""),30)
		_MV_CPLTP2 := StrTrim(SuperGetMv("MV_CPLTP2",.F.,""),30)
		_MV_CPLTP3 := StrTrim(SuperGetMv("MV_CPLTP3",.F.,""),30)
		_MV_CPLINV := SuperGetMv("MV_CPLINV",.F.,"")
		_MV_CPLREG := StrTrim(SuperGetMv("MV_CPLREG",.F.,""),30)
		_MV_CPLEMB := StrTrim(SuperGetMv("MV_CPLEMB",.F.,""),255)
		_MV_CPLDBG := SuperGetMv("MV_CPLDBG",.F.,"2")
		_MV_CPLLOG := SuperGetMv("MV_CPLLOG",.F.,"\system\")
		_MV_CPLENT := SuperGetMv("MV_CPLENT",.F.,"2")
	EndIf
	
	If !lConectado
		lConectado := OMSXCPLWST(_MV_CPLURL,.F.)
		If !lConectado
			oData := OMSXCPL3CLS():New()
			
			oData:lDjw := _lRegFalha
			
			oData:ACAO := If(nOperacao == MODEL_OPERATION_DELETE,'2','1')
			
			If IsBlind()
				oData:USRREG := "ENVIO POR JOB"
			EndIf
			
			If (cTabela)->(IndexOrd()) != 1
				aAreaTmp := (cTabela)->(GetArea())
				(cTabela)->(dbSetOrder(1))
			EndIf
			
			oData:TABELA := cTabela
			oData:CHAVE  := (cTabela)->(&((cTabela)->(IndexKey())))
			
			If !Empty(aAreaTmp)
				RestArea(aAreaTmp)
			EndIf
			
			oData:RECTAB := (cTabela)->(RecNo())
			
			OMSXCPL3REG(oData,cRetCPLWST)
			FreeObj(oData)
		EndIf
		_lConectou := lConectado
	EndIf
	
	
	If nOperacao == MODEL_OPERATION_INSERT
		nOperacao := CPL_INSERT
	ElseIf nOperacao == MODEL_OPERATION_UPDATE
		nOperacao := CPL_UPDATE
	ElseIf nOperacao == MODEL_OPERATION_DELETE
		nOperacao := CPL_DELETE
	Else
		MsgInfo(STR0009) // "Modo de operação não suportado"
		Return .F.
	EndIf
	
	If lConectado
		oWsCpl := OMSXCPLWS():New()
		oWsCpl:SetUrl(_MV_CPLURL)
		cCodFil := OMSXGTFIL(cTabela)
		cFilSb1 := OMSXGTFIL("SB1")
		Do Case
			
			Case cTabela == "DUT" 
				// Consultar OMSXCPL01.PRW
				aConfig := OMSXCPLLIST()[2]
				
				oWsCpl:AddSoap("<vehicles>")
				oWsCpl:AddSoap("<vehicles>")
				oWsCpl:AddSoap("<vehicle>")
				
				//WSSoapValue Cria a tag/conteúdo
				oWsCpl:AddSoap(WSSoapValue("description", ALLTRIM(DUT->DUT_DESCRI), ALLTRIM(DUT->DUT_DESCRI) , "string", .F. , .F., 0 , NIL, .F.))
				oWsCpl:AddSoap(WSSoapValue("name", ALLTRIM(DUT->DUT_DESCRI), ALLTRIM(DUT->DUT_DESCRI) , "string", .F. , .F., 0 , NIL, .F.)       )
				oWsCpl:AddSoap(RegionSourceId()                                                                                ) 
				oWsCpl:AddSoap(WSSoapValue("identifier", RTRIM(DUT->DUT_TIPVEI) + RTRIM(cCodFil), RTRIM(DUT->DUT_TIPVEI)  + RTRIM(cCodFil), "string", .F. , .F., 0 , NIL, .F.) )
				oWsCpl:AddSoap(WSSoapValue("priority", 0, 0 , "int", .F. , .F., 0 , NIL, .F.) )
				oWsCpl:AddSoap(WSSoapValue("similarity", 0, 0 , "int", .F. , .F., 0 , NIL, .F.) )
				
				oWsCpl:AddSoap("</vehicle>")
				oWsCpl:AddSoap("</vehicles>")
				oWsCpl:AddSoap("</vehicles>")
				
			Case cTabela == "SB1" 
				aConfig := OMSXCPLLIST()[3]
				
				oWsCpl:AddSoap("<product>")
				oWsCpl:AddSoap("<products>")
				oWsCpl:AddSoap("<product>")
				
				oWsCpl:AddSoap(RegionSourceId())
				oWsCpl:AddSoap(ShipperId())
				oWsCpl:AddSoap(WSSoapValue("identifier", StrTrim(RTRIM(SB1->B1_COD) + cCodFil,30), StrTrim(RTRIM(SB1->B1_COD) + cCodFil,30) , "string", .F. , .F., 0 , NIL, .F.)   )
				
				If nOperacao != CPL_DELETE
				
					If SB5->(IndexOrd()) != 1
						SB5->(DbSetOrder(1))
					EndIf
					
					If SB5->(dbSeek(xFilial("SB5") + SB1->B1_COD))
						
						nAltura      := Iif( SB5->B5_ALTURA == 0, Nil, SB5->B5_ALTURA )
						nLargura     := Iif( SB5->B5_LARG == 0, Nil, SB5->B5_LARG)
						nComprimento := Iif( SB5->B5_COMPR == 0, Nil, SB5->B5_COMPR )
						
					Else
					
						nAltura      := Nil
						nLargura     := Nil
						nComprimento := Nil
						
					EndIf
					dbSelectArea(cTabela)
					oWsCpl:AddSoap(WSSoapValue("description", SB1->B1_DESC, SB1->B1_DESC , "string", .F. , .F., 0 , NIL, .F.)                        )
					oWsCpl:AddSoap(WSSoapValue("height", nDimPadrao , nAltura, "double", .F. , .F., 0 , NIL, .F.)                                    )
					oWsCpl:AddSoap(WSSoapValue("length", nDimPadrao, nComprimento,  "double", .F. , .F., 0 , NIL, .F.)                               )
					oWsCpl:AddSoap(WSSoapValue("width", nDimPadrao, nLargura , "double", .F. , .F., 0 , NIL, .F.)                                    )
					
					If !Empty(SB1->B1_GRUPO) .And. _MV_CPLCAT == "1"
						oWsCpl:AddSoap(WSSoapValue("productCategoryId", SB1->B1_GRUPO, SB1->B1_GRUPO , "string", .F. , .F., 0 , NIL, .F.))
					EndIf
					
					oWsCpl:AddSoap(WSSoapValue("shape", CPL_CAIXA, CPL_CAIXA , "int", .F. , .F., 0 , NIL, .F.))
					oWsCpl:AddSoap(WSSoapValue("weight", nDimPadrao, IIf(Empty(SB1->B1_PESBRU),Nil,SB1->B1_PESBRU) , "double", .F. , .F., 0 , NIL, .F.))
				
				EndIf

				oWsCpl:AddSoap("</product>")
				oWsCpl:AddSoap("</products>")
				oWsCpl:AddSoap("</product>")
				
			Case cTabela == "SA1"
			
				nROTCEP := SuperGetMv("MV_ROTCEP",.F.,"1")
			
				aConfig := OMSXCPLLIST()[4]
				
				oWsCpl:AddSoap("<localities>")
				oWsCpl:AddSoap("<locality>")
				
				if nROTCEP == "2" .OR.;
				   nROTCEP == "3"
				   
					oWsCpl:AddSoap(WSSoapValue("addressCity", StrTrim(SA1->A1_MUNE,50), StrTrim(SA1->A1_MUNE,50) , "string", .F. , .F., 0 , NIL, .F.)              )
										
					cCodLocal := CodPaisCli(SA1->A1_PAIS)
					dbSelectArea(cTabela) 
					oWsCpl:AddSoap(WSSoapValue("addressCountryAcronym", cCodLocal,  cCodLocal , "string", .F. , .F., 0 , NIL, .F.)                                          )
					
					oWsCpl:AddSoap(WSSoapValue("addressDistrict", StrTrim(SA1->A1_BAIRROE,50), StrTrim(SA1->A1_BAIRROE,50) , "string", .F. , .F., 0 , NIL, .F.)    )
					
					cCodLocal := LjFiGetEnd(SA1->A1_ENDENT, SA1->A1_EST, .T.)				
					oWsCpl:AddSoap(WSSoapValue("addressNumber", StrTrim(cCodLocal[3],30), StrTrim(cCodLocal[3],30) , "string", .F. , .F., 0 , NIL, .F.))
					
					cCodLocal := CodEstado(SA1->A1_ESTE) 
					oWsCpl:AddSoap(WSSoapValue("addressStateAcronym", cCodLocal, cCodLocal , "string", .F. , .F., 0 , NIL, .F.)                    )
					
					oWsCpl:AddSoap(WSSoapValue("addressStreet", Transform(StrTrim(SA1->A1_ENDENT,200),"@!"), Transform(StrTrim(SA1->A1_ENDENT,200),"@!") , "string", .F. , .F., 0 , NIL, .F.)) 
					oWsCpl:AddSoap(WSSoapValue("addressZipCode", SA1->A1_CEPE, SA1->A1_CEPE , "string", .F. , .F., 0 , NIL, .F.)                         )
				   
				Else
				
					oWsCpl:AddSoap(WSSoapValue("addressCity", StrTrim(SA1->A1_MUN,50), StrTrim(SA1->A1_MUN,50) , "string", .F. , .F., 0 , NIL, .F.)              )
					oWsCpl:AddSoap(WSSoapValue("addressComplement", StrTrim(SA1->A1_COMPLEM,30), StrTrim(SA1->A1_COMPLEM,30) , "string", .F. , .F., 0 , NIL, .F.))
					
					cCodLocal := CodPaisCli(SA1->A1_PAIS)
					dbSelectArea(cTabela) 
					oWsCpl:AddSoap(WSSoapValue("addressCountryAcronym", cCodLocal,  cCodLocal , "string", .F. , .F., 0 , NIL, .F.)                                          )
					
					oWsCpl:AddSoap(WSSoapValue("addressDistrict", StrTrim(SA1->A1_BAIRRO,50), StrTrim(SA1->A1_BAIRRO,50) , "string", .F. , .F., 0 , NIL, .F.)    )
					
					cCodLocal := LjFiGetEnd(SA1->A1_END, SA1->A1_EST, .T.)				
					oWsCpl:AddSoap(WSSoapValue("addressNumber", StrTrim(cCodLocal[3],30), StrTrim(cCodLocal[3],30) , "string", .F. , .F., 0 , NIL, .F.))
					
					cCodLocal := CodEstado(SA1->A1_EST) 
					oWsCpl:AddSoap(WSSoapValue("addressStateAcronym", cCodLocal, cCodLocal , "string", .F. , .F., 0 , NIL, .F.)                    )
					
					oWsCpl:AddSoap(WSSoapValue("addressStreet", Transform(StrTrim(SA1->A1_END,200),"@!"), Transform(StrTrim(SA1->A1_END,200),"@!") , "string", .F. , .F., 0 , NIL, .F.)) 
					oWsCpl:AddSoap(WSSoapValue("addressZipCode", SA1->A1_CEP, SA1->A1_CEP , "string", .F. , .F., 0 , NIL, .F.)                         )
					
				Endif
								
				oWsCpl:AddSoap(WSSoapValue("description", Transform(SA1->A1_NOME,"@!"), Transform(SA1->A1_NOME,"@!") , "string", .F. , .F., 0 , NIL, .F.)                          )
				oWsCpl:AddSoap(WSSoapValue("logisticRoleId", 2, 2 , "int", .F. , .F., 0 , NIL, .F.)                                                )
				oWsCpl:AddSoap(WSSoapValue("name", Transform(SA1->A1_NREDUZ,"@!"), Transform(SA1->A1_NREDUZ,"@!") , "string", .F. , .F., 0 , NIL, .F.)                             )
				 
				oWsCpl:AddSoap(RegionSourceId())
				cCodLocal := "CLI-" + RTRIM(SA1->A1_COD) + "-" + RTRIM(SA1->A1_LOJA) + RTRIM(cCodFil)
				oWsCpl:AddSoap(WSSoapValue("identifier", cCodLocal, cCodLocal , "string", .F. , .F., 0 , NIL, .F.))
				
				oWsCpl:AddSoap("</locality>")
				
				oWsCpl:AddSoap("</localities>")
				
			Case cTabela == "SA2"
				If _MV_INTTMS == .T.
					aConfig := OMSXCPLLIST()[5]
					
					oWsCpl:AddSoap("<carriers>")
					oWsCpl:AddSoap("<carrier>")
					oWsCpl:AddSoap(RegionSourceId())
					
					cCodLocal := RTRIM(SA2->A2_COD) + '-' + RTRIM(SA2->A2_LOJA)
					oWsCpl:AddSoap(WSSoapValue("identifier"    , StrTrim(RTRIM(cCodLocal) + cCodFil,30), StrTrim(RTRIM(cCodLocal) + cCodFil,30) , "string", .F. , .F., 0 , NIL, .F.))
					
					cCodLocal := NoAcento(StrTrim(SA2->A2_EMAIL,100))
					
					If Empty(cCodLocal)
						cCodLocal := "naoinformado"
					EndIf
					
					oWsCpl:AddSoap(WSSoapValue("name"          , Transform(SA2->A2_NREDUZ,"@!"), Transform(SA2->A2_NREDUZ,"@!") , "string", .F. , .F., 0 , NIL, .F.))
					oWsCpl:AddSoap(WSSoapValue("description"   , Transform(SA2->A2_NOME,"@!"), Transform(SA2->A2_NOME,"@!") , "string", .F. , .F., 0 , NIL, .F.))
					oWsCpl:AddSoap(WSSoapValue("email"         , cCodLocal, cCodLocal , "string", .F. , .F., 0 , NIL, .F.))
					
					oWsCpl:AddSoap("</carrier>")
					oWsCpl:AddSoap("</carriers>")
				ElseIf Empty(SA2->A2_RNTRC) //Integração OMSvsCPL cadastro de fornecedores(OMS)->Localidades(CPL)			        
				        aConfig := OMSXCPLLIST()[4]
				        aNumberAddress := LjFiGetEnd( SA2->A2_END, SA2->A2_END, .T. )
				        
						oWsCpl:AddSoap("<localities>")
						oWsCpl:AddSoap("<locality>")
						oWsCpl:AddSoap(RegionSourceId())
						
						oWsCpl:AddSoap(WSSoapValue("regionSourceId",    _MV_CPLREG, _MV_CPLREG , "string", .F. , .F., 0 , NIL, .F.)) 
						oWsCpl:AddSoap(WSSoapValue("identifier",        "FOR-" + RTRIM(SA2->A2_COD) + "-" + RTRIM(SA2->A2_LOJA), "FOR-" + RTRIM(SA2->A2_COD) + "-" + RTRIM(SA2->A2_LOJA) + RTRIM(cCodFil), "string", .F. , .F., 0 , NIL, .F.))
						oWsCpl:AddSoap(WSSoapValue("name",              Transform(SA2->A2_NREDUZ,"@!"), Transform(SA2->A2_NREDUZ,"@!") , "string", .F. , .F., 0 , NIL, .F.))
						oWsCpl:AddSoap(WSSoapValue("description",       Transform(SA2->A2_NOME,"@!"), Transform(SA2->A2_NOME,"@!") , "string", .F. , .F., 0 , NIL, .F.))
						oWsCpl:AddSoap(WSSoapValue("addressStreet",     Transform(SA2->A2_END,"@!"), Transform(SA2->A2_END,"@!") , "string", .F. , .F., 0 , NIL, .F.))
						oWsCpl:AddSoap(WSSoapValue("addressNumber",     aNumberAddress[3], aNumberAddress[3], "string", .F. , .F., 0 , NIL, .F.))
						oWsCpl:AddSoap(WSSoapValue("addressComplement", Transform(SA2->A2_COMPLEM,"@!"), Transform(SA2->A2_COMPLEM,"@!") , "string", .F. , .F., 0 , NIL, .F.))
						oWsCpl:AddSoap(WSSoapValue("addressDistrict",   Transform(SA2->A2_BAIRRO,"@!"), Transform(SA2->A2_BAIRRO,"@!") , "string", .F. , .F., 0 , NIL, .F.))						
						oWsCpl:AddSoap(WSSoapValue("addressZipCode",    Transform(SA2->A2_CEP,"@!"), Transform(SA2->A2_CEP,"@!") , "string", .F. , .F., 0 , NIL, .F.))
						
						cMunicipio := Trim(Posicione('CC2',2,xFilial('CC2')+SA2->A2_MUN,'CC2_MUN'))
						
						If Empty(cMunicipio)
							cMunicipio := "naoinformado"
						EndIf
						
						oWsCpl:AddSoap(WSSoapValue("addressCity",           Transform(cMunicipio,"@!"), Transform(cMunicipio,"@!") , "string", .F. , .F., 0 , NIL, .F.))
						oWsCpl:AddSoap(WSSoapValue("addressStateAcronym",   Transform(SA2->A2_EST,"@!"), Transform(SA2->A2_EST,"@!") , "string", .F. , .F., 0 , NIL, .F.))
						oWsCpl:AddSoap(WSSoapValue("addressCountryAcronym", CodPaisCli(SA2->A2_PAIS), CodPaisCli(SA2->A2_PAIS), "string", .F. , .F., 0 , NIL, .F.))
						oWsCpl:AddSoap(WSSoapValue("logisticRoleId",        "2", "2" , "string", .F. , .F., 0 , NIL, .F.))

						oWsCpl:AddSoap("</locality>")
						oWsCpl:AddSoap("</localities>")
				        	
			    Else
			    	MsgInfo(STR0010) // "Cadastro de fornecedor não disponível quando a integração com o TMS está inativo"
			    	Return .F.
				Endif
			Case cTabela == "SA4"
				If nModulo == 39
					aConfig := OMSXCPLLIST()[5]
					
					oWsCpl:AddSoap("<carriers>")
					oWsCpl:AddSoap("<carrier>")
	
					cCodLocal := RTRIM(SA4->A4_COD)
					
					oWsCpl:AddSoap(WSSoapValue("description",    Transform(SA4->A4_NREDUZ,"@!"), Transform(SA4->A4_NREDUZ,"@!") , "string", .F. , .F., 0 , NIL, .F.))
	                oWsCpl:AddSoap(WSSoapValue("email",          NoAcento(StrTrim(SA4->A4_EMAIL,100)), NoAcento(StrTrim(SA4->A4_EMAIL,100)) , "string", .F. , .F., 0 , NIL, .F.))
	                oWsCpl:AddSoap(WSSoapValue("name",           Transform(SA4->A4_NOME,"@!"), Transform(SA4->A4_NOME,"@!") , "string", .F. , .F., 0 , NIL, .F.))
					oWsCpl:AddSoap(RegionSourceId())
	                oWsCpl:AddSoap(WSSoapValue("identifier"    , StrTrim(RTRIM(cCodLocal) + cCodFil,30), StrTrim(RTRIM(cCodLocal) + cCodFil,30) , "string", .F. , .F., 0 , NIL, .F.))
					
					oWsCpl:AddSoap("</carrier>")
					oWsCpl:AddSoap("</carriers>")
				Else
					MsgInfo(STR0001)
					Return .F.
				EndIf
			Case cTabela == "DUL"
			
				aConfig := OMSXCPLLIST()[4]
				
				oWsCpl:AddSoap("<localities>")
			
				OMSXADDDUL(oWsCpl) // Adiciona a string soap do solicitante posicionado
				
				oWsCpl:AddSoap("</localities>")
				
			Case cTabela == "DUE"
			
				aConfig := OMSXCPLLIST()[4]
				
				oWsCpl:AddSoap("<localities>")
			
				OMSXADDDUE(oWsCpl) // Adiciona a string soap do solicitante posicionado
				
				oWsCpl:AddSoap("</localities>")
				
			Case cTabela == "SM0"
			
				aConfig := OMSXCPLLIST()[4]
				
				oWsCpl:AddSoap("<localities>")
				oWsCpl:AddSoap("<locality>")
				
				oWsCpl:AddSoap(WSSoapValue("addressCity", StrTrim(SM0->M0_CIDENT,50), StrTrim(SM0->M0_CIDENT,50) , "string", .F. , .F., 0 , NIL, .F.)        )
				oWsCpl:AddSoap(WSSoapValue("addressComplement", StrTrim(SM0->M0_COMPENT,30), StrTrim(SM0->M0_COMPENT,30) , "string", .F. , .F., 0 , NIL, .F.))
				
				cCodLocal := CodPais(SM0->M0_ESTENT)
				oWsCpl:AddSoap(WSSoapValue("addressCountryAcronym", cCodLocal, cCodLocal , "string", .F. , .F., 0 , NIL, .F.)                                          )
				
				oWsCpl:AddSoap(WSSoapValue("addressDistrict", StrTrim(SM0->M0_BAIRENT,50), StrTrim(SM0->M0_BAIRENT,50) , "string", .F. , .F., 0 , NIL, .F.)  )
				
				cCodLocal := LjFiGetEnd(SM0->M0_ENDENT, SM0->M0_ESTENT, .T.)
				oWsCpl:AddSoap(WSSoapValue("addressNumber", StrTrim(cCodLocal[3],30), StrTrim(cCodLocal[3],30) , "string", .F. , .F., 0 , NIL, .F.)      )
				
				cCodLocal := CodEstado(SM0->M0_ESTENT)
				oWsCpl:AddSoap(WSSoapValue("addressStateAcronym", cCodLocal, cCodLocal , "string", .F. , .F., 0 , NIL, .F.)                    )
				
				oWsCpl:AddSoap(WSSoapValue("addressStreet", StrTrim(SM0->M0_ENDENT,200), StrTrim(SM0->M0_ENDENT,200) , "string", .F. , .F., 0 , NIL, .F.)) 
				oWsCpl:AddSoap(WSSoapValue("addressZipCode", SM0->M0_CEPENT, SM0->M0_CEPENT , "string", .F. , .F., 0 , NIL, .F.)                         )
				oWsCpl:AddSoap(WSSoapValue("description", SM0->M0_NOMECOM, SM0->M0_NOMECOM , "string", .F. , .F., 0 , NIL, .F.)                          )
				oWsCpl:AddSoap(WSSoapValue("logisticRoleId", 1, 1 , "int", .F. , .F., 0 , NIL, .F.)                                                      )//Ambos 
				oWsCpl:AddSoap(WSSoapValue("name", SM0->M0_FILIAL, SM0->M0_FILIAL , "string", .F. , .F., 0 , NIL, .F.)                                   )

				oWsCpl:AddSoap(RegionSourceId())
				cCodLocal := "FIL-" + RTRIM(FWCodFil(SM0->M0_CODFIL))
				oWsCpl:AddSoap(WSSoapValue("identifier", cCodLocal, cCodLocal , "string", .F. , .F., 0 , NIL, .F.))
				
				oWsCpl:AddSoap("</locality>")
				oWsCpl:AddSoap("</localities>")
			
			Case cTabela == "DUD"
			
				cFilBkp := cFilAnt
				
				If FWModeAccess("DT6")=="E"
					cFilAnt := DT6->DT6_FILIAL
				EndIf
				
				If Empty(_aOMSXData) .And. nOperacao != CPL_DELETE
					TMSXCPL1Inf(DT6->DT6_FILDOC,DT6->DT6_DOC,DT6->DT6_SERIE) 
				EndIf
				
				aConfig := OMSXCPLLIST()[6]
				
				oWsCpl:cIniMetodo := "<ord:" + aConfig[nOperacao] + " xmlns:ord='http://www.neolog.com.br/cpl/acquisition/order/'" +; 
							   " xmlns:att='http://www.neolog.com.br/cpl/acquisition/attribute/'"              +; 
							   " xmlns:clas='http://www.neolog.com.br/cpl/acquisition/classification/'"        +;
							   " xmlns:del='http://www.neolog.com.br/cpl/acquisition/deliveryUnit/'"           +;
							   " xmlns:ord1='http://www.neolog.com.br/cpl/acquisition/orderItemDu/'"           +;
							   " xmlns:ord2='http://www.neolog.com.br/cpl/acquisition/orderitem/'"             +; 
							   " xmlns:ord3='http://www.neolog.com.br/cpl/acquisition/orderItem/'>"
				
				oWsCpl:cFimMetodo := "</ord:" + aConfig[nOperacao] + ">"
				
				oWsCpl:AddSoap("<ord:orderList>")
				oWsCpl:AddSoap("<ord:orders>")
				oWsCpl:AddSoap("<ord:order>")
				
				oWsCpl:AddSoap(RegionSourceId("ord:"))
				
				cDudRecno := cValToChar(DUD->(RecNo()))
				
				cCodRel := cDudRecno + '-' + _MV_CPLIDS
				oWsCpl:AddSoap(WSSoapValue("ord:identifier", cCodRel, cCodRel , "string", .F. , .F., 0 , NIL, .F.))
				
				oWsCpl:AddSoap(ShipperId("ord:"))				
				
				
				If nOperacao != CPL_DELETE
					
					cCodFlOri := DUD->DUD_FILORI
					cCodLocal := Rtrim(DT6->DT6_FILDOC) + '-' + Rtrim(DT6->DT6_DOC) + '-' + Rtrim(DT6->DT6_SERIE) + '-' + RTRIM(cCodFlOri)
					oWsCpl:AddSoap(WSSoapValue("ord:code", cCodLocal, cCodLocal , "string", .F. , .F., 0 , NIL, .F.))
					
					cCodTms := DUD->DUD_SERTMS
					cCodFlAtu := DUD->DUD_FILATU
					
					If cCodTms == '1'
						If Empty(DT6->(DT6_FILDCO+DT6_DOCDCO+DT6_SERDCO))
							cAlsql := OMSXGetDum({xFilial("DUM"),DT6->DT6_FILORI,DT6->DT6_DOC})
						Else
							cAlsql := OMSXGetDum({xFilial("DUM"),DT6->DT6_FILDCO,DT6->DT6_DOCDCO})
						EndIf
					Else
						If Empty(DT6->(DT6_FILDCO+DT6_DOCDCO+DT6_SERDCO))
							cAlsql := OMSXGetDtc({DT6->DT6_FILIAL,DT6->DT6_DOC   ,DT6->DT6_SERIE ,DT6->DT6_FILDOC})
						Else
							cAlsql := OMSXGetDtc({DT6->DT6_FILIAL,DT6->DT6_DOCDCO,DT6->DT6_SERDCO,DT6->DT6_FILDCO})
						EndIf
					EndIf
					dbSelectarea(cTabela)
					dDataIni := GetOmsxData("dDataIni")
					dDataFim := GetOmsxData("dDataFim")
					cHoraIni := GetOmsxData("cHoraIni")
					cHoraFim := GetOmsxData("cHoraFim")
					cDudTipTra := DUD->DUD_TIPTRA
					
					If Empty(dDataIni)
						dDataIni := Date()
					EndIf
					
					If Empty(dDataFim)
						dDataFim := Date()
					EndIf
					
					If Empty(cHoraIni)
						cHoraIni := Time()
					EndIf
					
					If Empty(cHoraFim)
						cHoraFim := "23:59:59"
					EndIf
					
					cCodLocal := ConverteData(dDataFim,cHoraFim)
					oWsCpl:AddSoap(WSSoapValue("ord:deliveryEnd", cCodLocal, cCodLocal , "dateTime", .F. , .F., 0 , NIL, .F.))
				 
					cCodLocal := ConverteData(dDataIni,cHoraIni)
					oWsCpl:AddSoap(WSSoapValue("ord:deliveryStart", cCodLocal, cCodLocal , "dateTime", .F. , .F., 0 , NIL, .F.))
					
					cCodLocal := ConverteData(DATE(),TIME())
					oWsCpl:AddSoap(WSSoapValue("ord:erpCreationDt", cCodLocal, cCodLocal , "dateTime", .F. , .F., 0 , NIL, .F.))
					
					oWsCpl:AddSoap(WSSoapValue("ord:incoterm", "1", "1" , "string", .F. , .F., 0 , NIL, .F.))
					
					If cDudTipTra == '3' //Aquaviário/fluvial
						cDudTipTra := 2
					ElseIf cDudTipTra == '2'
						cDudTipTra := 4
					ElseIf cDudTipTra == '1' .Or. cDudTipTra == '4'
						cDudTipTra := 1
					EndIf
					
					oWsCpl:AddSoap(WSSoapValue("ord:modal", cDudTipTra, cDudTipTra , "int", .F. , .F., 0 , NIL, .F.))
					
					oWsCpl:AddSoap(WSSoapValue("ord:integrationDataSource", _MV_CPLIDS, _MV_CPLIDS , "string", .F. , .F., 0 , NIL, .F.))
					
					If cCodTms == "1" //Coleta
						cCodLocal := _MV_CPLTP1
					ElseIf cCodTms == "2" //Transporte
						cCodLocal := _MV_CPLTP2
					ElseIf cCodTms == "3" //Entrega
						cCodLocal := _MV_CPLTP3
					EndIf
					
					If Empty(cCodLocal)
						cCodLocal := Nil
					EndIf
					
					oWsCpl:AddSoap(WSSoapValue("ord:orderTypeSourceId", cCodLocal, cCodLocal , "string", .F. , .F., 0 , NIL, .F.))
					
					(cAlsql)->(dbGoTop())
					If cCodTms == '1'
						cCodLocal := 'FIL-' + RTrim(DT6->DT6_FILORI)
						
						cCodSol := GetOmsxData("DT5_SEQEND")
						If Empty(cCodSol)
							cCodFil := OMSXGTFIL("DUE")
							cCodSol := "SOL-" + RTRIM(GetOmsxData("DT5_DDD")) + '-' + RTRIM(GetOmsxData("DT5_TEL")) + RTRIM(cCodFil)
						Else
							cCodFil := OMSXGTFIL("DUL")
							cCodSol := "SOL-" + RTRIM(GetOmsxData("DT5_DDD")) + '-' + RTRIM(GetOmsxData("DT5_TEL")) + '-' + RTRIM(cCodSol) + RTRIM(cCodFil)
				 		EndIf
						
					ElseIf cCodTms == '2' .And. (_MV_CPLENT == "2" .Or. Empty(_MV_CPLENT))
						cCodLocal := 'FIL-' + RTrim(DT6->DT6_FILDES)
						cCodSol := ""
					Else
						cCodSol := ""
						If Empty((cAlsql)->SQEDES)
							cCodFil := OMSXGTFIL("SA1")
							cCodLocal := 'CLI-' + Rtrim(DT6->DT6_CLIDES) + '-' + Rtrim(DT6->DT6_LOJDES) + RTRIM(cCodFil)
						Else
							If DUL->(IndexOrd()) != 2
								DUL->(dbSetOrder(2))
							EndIf
							DUL->(DbSeek(xFilial('DUL')+ (cAlsql)->CLIDES + (cAlsql)->LOJDES + (cAlsql)->SQEDES))
							cCodFil := OMSXGTFIL("DUL")
							cCodLocal := 'SOL-' + Rtrim(DUL->DUL_DDD) + '-' + Rtrim(DUL->DUL_TEL) + '-' + Rtrim(DUL->DUL_SEQEND) + RTRIM(cCodFil)
						EndIf
					EndIf
					dbSelectArea(cTabela)
					oWsCpl:AddSoap(WSSoapValue("ord:destinationId", cCodLocal, cCodLocal, "string", .F. , .F., 0 , NIL, .F.))
	
					cCodLocal := ConverteData(DATE(),TIME())
					oWsCpl:AddSoap(WSSoapValue("ord:pickupStart", cCodLocal, cCodLocal, "dateTime", .F. , .F., 0 , NIL, .F.))
	
					oWsCpl:AddSoap(WSSoapValue("ord:priority", 0, 0, "int", .F. , .F., 0 , NIL, .F.))
					
					If !(cAlsql)->(Eof())
						oWsCpl:AddSoap("<ord:items>")
						oWsCpl:AddSoap("<ord2:orderItems>")
						While !(cAlsql)->(Eof())
							oWsCpl:AddSoap("<ord3:orderItem>")
							
							oWsCpl:AddSoap(WSSoapValue("ord3:orderId", cCodRel, cCodRel , "string", .F. , .F., 0 , NIL, .F.))
							
							If cCodTms $ '2;3'
								cCodLocal := "FIL-" + RTrim(cCodFlAtu)
							Else
								cCodLocal := cCodSol
								/*If Empty(cCodLocal)
									cCodLocal := "CLI-" + RTrim(DT6->DT6_CLIREM) + "-" + RTrim(DT6->DT6_LOJREM)
								EndIf*/
							EndIf
							
							oWsCpl:AddSoap(WSSoapValue("ord3:originId", cCodLocal, cCodLocal , "string", .F. , .F., 0 , NIL, .F.))
							
							oWsCpl:AddSoap(WSSoapValue("ord3:price", 0.01, Iif(Empty((cAlsql)->VALOR) .Or. (cAlsql)->VALOR == 0 ,Nil,(cAlsql)->VALOR) , "double", .F. , .F., 0 , NIL, .F.))
							
							cCodLocal := StrTrim((cAlsql)->CODPRO + cFilSB1,30)
							oWsCpl:AddSoap(WSSoapValue("ord3:productId", cCodLocal, cCodLocal , "string", .F. , .F., 0 , NIL, .F.))
							
							
							If Empty((cAlsql)->QTDVOL) .Or. (cAlsql)->QTDVOL == 0
								nQtdVol := 1
							Else
								nQtdVol := (cAlsql)->QTDVOL
							EndIf
							
							oWsCpl:AddSoap(WSSoapValue("ord3:quantity", nQtdVol, nQtdVol , "double", .F. , .F., 0 , NIL, .F.))
							oWsCpl:AddSoap(WSSoapValue("ord3:quantityInShipmentUnits", nQtdVol, nQtdVol , "double", .F. , .F., 0 , NIL, .F.))
							
							oWsCpl:AddSoap(WSSoapValue("ord3:shipmentUnitWrapperCode", _MV_CPLINV, _MV_CPLINV , "string", .F. , .F., 0 , NIL, .F.))
	
							cCodLocal := cDudRecno + '-' + RTRIM((cAlsql)->R_E_C_N_O_) + '-' +  _MV_CPLIDS
							
							If Len(cCodLocal) > 30
								cCodLocal := cDudRecno + '-' + RTRIM((cAlsql)->R_E_C_N_O_)
							EndIf
							
							oWsCpl:AddSoap(WSSoapValue("ord3:sourceId", cCodLocal, cCodLocal , "string", .F. , .F., 0 , NIL, .F.))
	
							oWsCpl:AddSoap(WSSoapValue("ord3:weight", 0.01, Iif(Empty((cAlsql)->PESO),Nil,(cAlsql)->PESO/nQtdVol) , "double", .F. , .F., 0 , NIL, .F.))
//							If lTemDte
							oWsCpl:AddSoap(WSSoapValue("ord3:height", nDimPadrao, Iif(Empty((cAlsql)->ALTURA),Nil,(cAlsql)->ALTURA) , "double", .F. , .F., 0 , NIL, .F.))
							oWsCpl:AddSoap(WSSoapValue("ord3:width", nDimPadrao, Iif(Empty((cAlsql)->LARGUR),Nil,(cAlsql)->LARGUR) , "double", .F. , .F., 0 , NIL, .F.))
							oWsCpl:AddSoap(WSSoapValue("ord3:length", nDimPadrao, Iif(Empty((cAlsql)->COMPRI),Nil,(cAlsql)->COMPRI) , "double", .F. , .F., 0 , NIL, .F.))
//							EndIf
	
							
							oWsCpl:AddSoap("</ord3:orderItem>")
							(cAlsql)->(dbSkip())
						EndDo
						oWsCpl:AddSoap("</ord2:orderItems>")
						oWsCpl:AddSoap("</ord:items>")
					EndIf
					(cAlsql)->(dbclosearea())
				EndIf
				oWsCpl:AddSoap("</ord:order>")
				oWsCpl:AddSoap("</ord:orders>")
				oWsCpl:AddSoap("</ord:orderList>")
				
				ClrOmsxData()
				cFilAnt := cFilBkp

			Case cTabela == "SC5"
            
				aConfig := OMSXCPLLIST()[6]
				If SC5->C5_TIPO == 'B' .Or. SC5->C5_TIPO == 'D' 
					cCodFil := OMSXGTFIL("SA2")
				Else
					cCodFil := OMSXGTFIL("SA1")
				EndIf 
	
				oWsCpl:cIniMetodo := "<ord:" + aConfig[nOperacao] + " xmlns:ord='http://www.neolog.com.br/cpl/acquisition/order/'" +; 
				" xmlns:att='http://www.neolog.com.br/cpl/acquisition/attribute/'"              +; 
				" xmlns:clas='http://www.neolog.com.br/cpl/acquisition/classification/'"        +;
				" xmlns:del='http://www.neolog.com.br/cpl/acquisition/deliveryUnit/'"           +;
				" xmlns:ord1='http://www.neolog.com.br/cpl/acquisition/orderItemDu/'"           +;
				" xmlns:ord2='http://www.neolog.com.br/cpl/acquisition/orderitem/'"             +; 
				" xmlns:ord3='http://www.neolog.com.br/cpl/acquisition/orderItem/'>"
	
				oWsCpl:cFimMetodo := "</ord:" + aConfig[nOperacao] + ">"
	
				oWsCpl:AddSoap("<ord:orderList>")
				oWsCpl:AddSoap("<ord:orders>")
				oWsCpl:AddSoap("<ord:order>")
	
				cTpPed    := "1"
				cIdent    := RTRIM(SC5->C5_FILIAL)+ "-" +RTRIM(SC5->C5_NUM)
				cCode     := RTRIM(SC5->C5_FILIAL)+ "-" +RTRIM(SC5->C5_NUM)
				cPrior    := "0"
				dDTCreat  := ConverteData(DATE(),TIME())
				dPick     := ConverteData(DATE(),TIME())
				dIniDeli  := ConverteData(DATE(),TIME())
				cIncoterm := IIF(Empty(SC5->C5_TPFRETE),"1",RTRIM(SC5->C5_TPFRETE))
				cModal    := "1"
				cCplemb   := _MV_CPLEMB
				cCplinv   := _MV_CPLIDS
				cOrigem   := "FIL-" + RTRIM(SC5->C5_FILIAL)
				
				If SC5->C5_TIPO == 'B' .Or. SC5->C5_TIPO == 'D' 
					cDestino  := "FOR-" + RTRIM(SC5->C5_CLIENT)+ "-" + RTRIM(SC5->C5_LOJAENT) + RTRIM(cCodFil)
				Else
					cDestino  := "CLI-" + RTRIM(SC5->C5_CLIENT)+ "-" + RTRIM(SC5->C5_LOJAENT) + RTRIM(cCodFil)
				EndIf 
	
				cAlsqlSC6 := OMSXSC6PV({SC5->C5_FILIAL,SC5->C5_NUM})
	
				cAlsqlSC9 := OMSXSC9PV({(cAlsqlSC6)->C6_FILIAL,(cAlsqlSC6)->C6_NUM,(cAlsqlSC6)->C6_ITEM,(cAlsqlSC6)->C6_PRODUTO})
				If(Empty(dEndDeli))	   
					dEndDeli := ConverteData((cAlsqlSC9)->C9_DATENT,TIME())
				ElseIf(Empty((cAlsqlSC9)->C9_DATENT))
					dEndDeli := ConverteData(DATE(),TIME())
				EndIf
	
				If(Empty((cAlsqlSC6)->C6_ENTREG))
					dEndDeli := ConverteData((cAlsqlSC9)->C9_DATENT,TIME())
				ElseIf(Empty((cAlsqlSC9)->C9_DATENT))
					dEndDeli := ConverteData(DATE(),TIME())
				Else 	
				    dEndDeli := ConverteData((cAlsqlSC6)->C6_ENTREG,TIME())
				EndIf
				(cAlsqlSC9)->(dbclosearea())
	
				oWsCpl:AddSoap(RegionSourceId("ord:"))
				oWsCpl:AddSoap(WSSoapValue("ord:identifier",             cIdent,     cIdent,    "string",   .F. , .F., 0 , NIL, .F.))
				oWsCpl:AddSoap(WSSoapValue("ord:shipperId",              cCplemb,    cCplemb,   "string",   .F. , .F., 0 , NIL, .F.))
				
				If nOperacao != CPL_DELETE
				
					oWsCpl:AddSoap(WSSoapValue("ord:code",                   cCode,      cCode,     "string",   .F. , .F., 0 , NIL, .F.))
					oWsCpl:AddSoap(WSSoapValue("ord:deliveryEnd",            dEndDeli,   dEndDeli,  "dateTime", .F. , .F., 0 , NIL, .F.))
					oWsCpl:AddSoap(WSSoapValue("ord:deliveryStart",          dIniDeli,   dIniDeli,  "dateTime", .F. , .F., 0 , NIL, .F.))
					oWsCpl:AddSoap(WSSoapValue("ord:erpCreationDt",          dDTCreat,   dDTCreat,  "dateTime", .F. , .F., 0 , NIL, .F.))
					oWsCpl:AddSoap(WSSoapValue("ord:incoterm",               cIncoterm,  cIncoterm, "string",   .F. , .F., 0 , NIL, .F.))
					oWsCpl:AddSoap(WSSoapValue("ord:modal",                  cModal,     cModal,    "string",   .F. , .F., 0 , NIL, .F.))
					oWsCpl:AddSoap(WSSoapValue("ord:integrationDataSource",  cCplinv,    cCplinv,   "string",   .F. , .F., 0 , NIL, .F.))
					oWsCpl:AddSoap(WSSoapValue("ord:orderTypeSourceId",      Nil,        Nil,       "string",   .F. , .F., 0 , NIL, .F.))
					oWsCpl:AddSoap(WSSoapValue("ord:destinationId",          cDestino,   cDestino,  "string",   .F. , .F., 0 , NIL, .F.))
					oWsCpl:AddSoap(WSSoapValue("ord:pickupStart",            dPick,      dPick,     "dateTime", .F. , .F., 0 , NIL, .F.))
					oWsCpl:AddSoap(WSSoapValue("ord:priority",               cPrior,     cPrior,    "string",   .F. , .F., 0 , NIL, .F.))
		
					
					(cAlsqlSC6)->(dbGoTop())
		
					If !(cAlsqlSC6)->(Eof())
						oWsCpl:AddSoap("<ord:items>")
							oWsCpl:AddSoap("<ord2:orderItems>")
							While !(cAlsqlSC6)->(Eof())
		
								cOrderId := cIdent 
		
								cAlsqlSC9 := OMSXSC9PV({(cAlsqlSC6)->C6_FILIAL,(cAlsqlSC6)->C6_NUM,(cAlsqlSC6)->C6_ITEM,(cAlsqlSC6)->C6_PRODUTO})
		                        cCodFil  := OMSXGTFIL("SB1")
								nPrice   := (cAlsqlSC9)->C9_PRCVEN
								cProdId  := StrTrim(AllTrim((cAlsqlSC9)->C9_PRODUTO) + cCodFil,30)
								cSource  := cOrderId +"-"+ (cAlsqlSC9)->C9_ITEM
								nQde     := (cAlsqlSC9)->C9_QTDLIB
								nQdeLib  := (cAlsqlSC9)->C9_QTDLIB
								(cAlsqlSC9)->(dbclosearea())
		
								cAlsqlSC5 := OMSXSB5PV({(cAlsqlSC6)->C6_FILIAL,(cAlsqlSC6)->C6_PRODUTO})
								nAltura  := (cAlsqlSC5)->B5_ALTURLC
								nLargura := (cAlsqlSC5)->B5_LARGLC
								nComprimento  := (cAlsqlSC5)->B5_COMPRLC
								(cAlsqlSC5)->(dbclosearea())
		
								cAlsqlSB1 := OMSXSB1PV({(cAlsqlSC6)->C6_FILIAL,(cAlsqlSC6)->C6_PRODUTO}) 
								nPeso  := IIF(Empty((cAlsqlSB1)->B1_PESO),(cAlsqlSB1)->B1_PESBRU,(cAlsqlSB1)->B1_PESO)
								(cAlsqlSB1)->(dbclosearea())
		
								oWsCpl:AddSoap("<ord3:orderItem>")
								oWsCpl:AddSoap(WSSoapValue("ord3:orderId",                  cOrderId,       cOrderId,                                           "string",   .F. , .F., 0 , NIL, .F.))
								oWsCpl:AddSoap(WSSoapValue("ord3:originId",                 cOrigem,        cOrigem,                                            "string",   .F. , .F., 0 , NIL, .F.))
								oWsCpl:AddSoap(WSSoapValue("ord3:price",                    0.01,           Iif(Empty(nPrice) .Or. nPrice == 0 ,Nil,nPrice),    "double",   .F. , .F., 0 , NIL, .F.))
								oWsCpl:AddSoap(WSSoapValue("ord3:productId",                cProdId,        cProdId,                                           "string",   .F. , .F., 0 , NIL, .F.))
								oWsCpl:AddSoap(WSSoapValue("ord3:quantity",                 nQde,           nQde,                                               "double",   .F. , .F., 0 , NIL, .F.))
								oWsCpl:AddSoap(WSSoapValue("ord3:quantityInShipmentUnits",  nQdeLib,        nQdeLib,                                            "double",   .F. , .F., 0 , NIL, .F.))
								oWsCpl:AddSoap(WSSoapValue("ord3:shipmentUnitWrapperCode",  _MV_CPLINV,     _MV_CPLINV,                                         "string",   .F. , .F., 0 , NIL, .F.))
								oWsCpl:AddSoap(WSSoapValue("ord3:sourceId",                 cSource,        cSource,                                            "string",   .F. , .F., 0 , NIL, .F.))
								oWsCpl:AddSoap(WSSoapValue("ord3:weight",                   0.01,           Iif(Empty(nPeso),Nil,nPeso),                        "double",   .F. , .F., 0 , NIL, .F.))
								oWsCpl:AddSoap(WSSoapValue("ord3:height",                   nDimPadrao,     Iif(Empty(nAltura),Nil,nAltura),                    "double",   .F. , .F., 0 , NIL, .F.))
								oWsCpl:AddSoap(WSSoapValue("ord3:width",                    nDimPadrao,     Iif(Empty(nLargura),Nil,nLargura),                  "double",   .F. , .F., 0 , NIL, .F.))
								oWsCpl:AddSoap(WSSoapValue("ord3:length",                   nDimPadrao,     Iif(Empty(nComprimento),Nil,nComprimento),          "double",   .F. , .F., 0 , NIL, .F.))
		
								oWsCpl:AddSoap("</ord3:orderItem>")
								(cAlsqlSC6)->(dbSkip())
							EndDo
							oWsCpl:AddSoap("</ord2:orderItems>")
						oWsCpl:AddSoap("</ord:items>")
					EndIf
					(cAlsqlSC6)->(dbclosearea())
				EndIf
				oWsCpl:AddSoap("</ord:order>")
				oWsCpl:AddSoap("</ord:orders>")
				oWsCpl:AddSoap("</ord:orderList>")
           
			Case cTabela == "DJZ"
				aConfig := OMSXCPLLIST()[7]
				
					oWsCpl:cIniMetodo := "<unb:" + aConfig[nOperacao] + ' xmlns:unb="http://www.neolog.com.br/cpl/acquisition/unblockRelTrip/" '+;
											'xmlns:erp="http://www.neolog.com.br/cpl/acquisition/eRPMessageResponse/" '+;
											'xmlns:ord="http://www.neolog.com.br/cpl/acquisition/orderBreakRemovalRequest/" '+;
											'xmlns:ord1="http://www.neolog.com.br/cpl/acquisition/orderBreakId/" '+;
											'xmlns:ord2="http://www.neolog.com.br/cpl/acquisition/orderBreakResponse/" '+;
											'xmlns:trip="http://www.neolog.com.br/cpl/acquisition/tripReleaseResponse/" '+;
											'xmlns:trip1="http://www.neolog.com.br/cpl/acquisition/tripLoadsSourceId/">'

				
				oWsCpl:cFimMetodo := "</unb:" + aConfig[nOperacao] + ">"
				
				oWsCpl:AddSoap("<unb:unblockReleasedTrips>")
				oWsCpl:AddSoap("<unb:unblockReleasedTrips>")
				oWsCpl:AddSoap("<unb:unblockReleasedTrip>")
				
				oWsCpl:AddSoap(WSSoapValue("unb:identifier", DJZ->DJZ_CPLMSG, DJZ->DJZ_CPLMSG , "int", .F. , .F., 0 , NIL, .F.))
				oWsCpl:AddSoap(RegionSourceId("unb:"))
				
				oWsCpl:AddSoap("<unb:tripReleaseResponses>")
				oWsCpl:AddSoap("<trip:tripReleaseResponseList>")
				
				cAlSql := GetDJY({xFilial("DJY"),DJZ->DJZ_RGSRID,DJZ->DJZ_VIAGID})
				dbSelectArea(cTabela)
				(cAlSql)->(dbGoTop())
				If !(cAlSql)->(Eof())
					oWsCpl:AddSoap("<trip:tripReleaseResponses>")
					
					While !(cAlSql)->(Eof())
					
						oWsCpl:AddSoap("<trip:tripReleaseResponse>")
						
						oWsCpl:AddSoap(WSSoapValue("trip:itemId", rTrim((cAlSql)->DJY_ORITID), rTrim((cAlSql)->DJY_ORITID) , "string", .F. , .F., 0 , NIL, .F.))
						oWsCpl:AddSoap(WSSoapValue("trip:orderSourceId", rTrim((cAlSql)->DJY_ORSRID), rTrim((cAlSql)->DJY_ORSRID) , "string", .F. , .F., 0 , NIL, .F.))
						oWsCpl:AddSoap(RegionSourceId("trip:"))
						oWsCpl:AddSoap(WSSoapValue("trip:status", 1, 1 , "int", .F. , .F., 0 , NIL, .F.))
						oWsCpl:AddSoap(WSSoapValue("trip:tripCode", rTrim(DJZ->DJZ_VIAGID), rTrim(DJZ->DJZ_VIAGID) , "string", .F. , .F., 0 , NIL, .F.))
						
						oWsCpl:AddSoap("</trip:tripReleaseResponse>")
						
						(cAlSql)->(dbSkip())
					EndDo
					oWsCpl:AddSoap("</trip:tripReleaseResponses>")
				EndIf
				oWsCpl:AddSoap("</trip:tripReleaseResponseList>")
				oWsCpl:AddSoap("</unb:tripReleaseResponses>")
				oWsCpl:AddSoap("</unb:unblockReleasedTrip>")
				oWsCpl:AddSoap("</unb:unblockReleasedTrips>")
				oWsCpl:AddSoap("</unb:unblockReleasedTrips>")
				(cAlsql)->(dbclosearea())
        Case cTabela == "DK0"
				aConfig := OMSXCPLLIST()[7]
	
				oWsCpl:cIniMetodo := "<unb:" + aConfig[nOperacao] + ' xmlns:unb="http://www.neolog.com.br/cpl/acquisition/unblockRelTrip/" '+;
				'xmlns:erp="http://www.neolog.com.br/cpl/acquisition/eRPMessageResponse/" '+;
				'xmlns:ord="http://www.neolog.com.br/cpl/acquisition/orderBreakRemovalRequest/" '+;
				'xmlns:ord1="http://www.neolog.com.br/cpl/acquisition/orderBreakId/" '+;
				'xmlns:ord2="http://www.neolog.com.br/cpl/acquisition/orderBreakResponse/" '+;
				'xmlns:trip="http://www.neolog.com.br/cpl/acquisition/tripReleaseResponse/" '+;
				'xmlns:trip1="http://www.neolog.com.br/cpl/acquisition/tripLoadsSourceId/">'
	
				oWsCpl:cFimMetodo := "</unb:" + aConfig[nOperacao] + ">"
	
				oWsCpl:AddSoap("<unb:unblockReleasedTrips>")
				oWsCpl:AddSoap("<unb:unblockReleasedTrips>")
				oWsCpl:AddSoap("<unb:unblockReleasedTrip>")
				
				cRegId     := RTRIM(DK0->DK0_REGID)
				cViagId    := RTRIM(DK0->DK0_VIAGID)
				nMensagem  := DK0->DK0_CPLMSG
	
				dbSelectArea("DK1")
				If(dbSeek(xFilial("DK1") + DK0->DK0_REGID + DK0->DK0_VIAGID))
				     cPedido    := DK1->DK1_PEDIDO
				EndIf
				DK1->(dbCloseArea())
	            
				oWsCpl:AddSoap(WSSoapValue("unb:identifier", nMensagem, nMensagem , "int", .F. , .F., 0 , NIL, .F.))
				oWsCpl:AddSoap(RegionSourceId("unb:"))
	
				oWsCpl:AddSoap("<unb:tripReleaseResponses>")
				oWsCpl:AddSoap("<trip:tripReleaseResponseList>")
				
				cAlSql := GetDK1({xFilial("DK1"),Trim(DK0->DK0_VIAGID),Trim(cPedido)})
				dbSelectArea(cTabela)
				(cAlSql)->(dbGoTop())
				
				If !(cAlSql)->(Eof())
					oWsCpl:AddSoap("<trip:tripReleaseResponses>")
	
					While !(cAlSql)->(Eof())
					
					   cSeqCar  := RTRIM((cAlSql)->(DK1_ORITID))
					   cOrderId := RTRIM((cAlSql)->(DK1_PEDROT)) 
	
						oWsCpl:AddSoap("<trip:tripReleaseResponse>")
	
						oWsCpl:AddSoap(WSSoapValue("trip:itemId", cSeqCar, cSeqCar, "string", .F. , .F., 0 , NIL, .F.))
						oWsCpl:AddSoap(WSSoapValue("trip:orderSourceId", cOrderId, cOrderId, "string", .F. , .F., 0 , NIL, .F.))
						oWsCpl:AddSoap(RegionSourceId("trip:"))
						oWsCpl:AddSoap(WSSoapValue("trip:status", 1, 1 , "int", .F. , .F., 0 , NIL, .F.))
						oWsCpl:AddSoap(WSSoapValue("trip:tripCode", cViagId, cViagId , "string", .F. , .F., 0 , NIL, .F.))
	
						oWsCpl:AddSoap("</trip:tripReleaseResponse>")
	
						(cAlSql)->(dbSkip())
					EndDo
					oWsCpl:AddSoap("</trip:tripReleaseResponses>")
				EndIf
	
				oWsCpl:AddSoap("</trip:tripReleaseResponseList>")
				oWsCpl:AddSoap("</unb:tripReleaseResponses>")
				oWsCpl:AddSoap("</unb:unblockReleasedTrip>")
				oWsCpl:AddSoap("</unb:unblockReleasedTrips>")
				oWsCpl:AddSoap("</unb:unblockReleasedTrips>")
				(cAlsql)->(dbclosearea())
			Otherwise
				MsgInfo(STR0015 + cTabela + STR0016) // "Tabela " ## " não implementada"
				Return .F.
		EndCase
		
		oWsCpl:SetParametros(aConfig,nOperacao)
		
		oWsCpl:Envia()
		
		If (cTabela)->(IndexOrd()) != 1
			aAreaTmp := (cTabela)->(GetArea())
			(cTabela)->(dbSetOrder(1))
		EndIf
		
		OMSXGRVLOG(aConfig[CPL_SERVICE],@oWsCpl:cSoapAdd,cTabela,(cTabela)->(&((cTabela)->(IndexKey()))))
		
		If !Empty(aAreaTmp)
			RestArea(aAreaTmp)
		EndIf
		
		aAreaTmp := {}
		
		oData := OMSXCPL3CLS():New()
		If !oWsCpl:lSucesso
			oData:lDjw := _lRegFalha
			oData:ACAO := If(nOperacao == CPL_DELETE,'2','1')
			If !Empty(GetWSCError())
				If IsBlind()
					oData:USRREG := "ENVBATCH POR JOB"
				EndIf
				
				If (cTabela)->(IndexOrd()) != 1
					aAreaTmp := (cTabela)->(GetArea())
					(cTabela)->(dbSetOrder(1))
				EndIf
				
				oData:TABELA := cTabela
				oData:CHAVE  := (cTabela)->(&((cTabela)->(IndexKey())))
				
				If !Empty(aAreaTmp)
					RestArea(aAreaTmp)
				EndIf
				
				oData:RECTAB := (cTabela)->(RecNo())
			
				OMSXCPL3REG(oData,cValToChar(GetWSCError()) + CRLF + cValToChar(GetWSCError(2)) + CRLF + cValToChar(GetWSCError(3)))
			Else
			
				If (cTabela)->(IndexOrd()) != 1
					aAreaTmp := (cTabela)->(GetArea())
					(cTabela)->(dbSetOrder(1))
				EndIf
				
				oData:TABELA := cTabela
				oData:CHAVE  := (cTabela)->(&((cTabela)->(IndexKey())))
				
				If !Empty(aAreaTmp)
					RestArea(aAreaTmp)
				EndIf
				
				oData:RECTAB := (cTabela)->(RecNo())
				
				oData:MSGREG := STR0011 + CRLF + oWsCpl:cMsgRet // "Ocorreu o(s) seguinte(s) erro(s) ao enviar o registro : "
				If IsBlind()
					oData:USRREG := "ENVIO POR JOB"
				EndIf
				OMSXCPL4REG(oData)
			EndIf
			FreeObj(oData)
		Else
			oData:TABELA := cTabela
			oData:RECTAB := (cTabela)->(RecNo())
			OMSXCPL4VER(oData)
			FreeObj(oData)
		EndIf
		
		lEnviou := oWsCpl:lSucesso
	EndIf
	
Return lEnviou
/*/{Protheus.doc} OMSXADDDUL
	Adiciona o xml de um endereço de  solicitante posicionado 'DUL'
@author siegklenes.beulke
@since 06/09/2016
@version undefined
@param oWsCpl, object, Cliente de webservice compativel
@example
(examples)
@see (links_or_references)
/*/
Function OMSXADDDUL(oWsCpl)
	Local cCodLocal
	Local xfSA1 := xFilial("SA1")
	Local cCodFil := OMSXGTFIL("DUL")
	Local cCdCli := DUL->DUL_CODCLI
	Local cLjCli := DUL->DUL_LOJCLI
	Local cTel   := DUL->DUL_TEL 
	Local cDDD   := DUL->DUL_DDD
	Local cQry	:= GetSlct("SA1")
	Local cSA1
	oWsCpl:AddSoap("<locality>")
						
	oWsCpl:AddSoap(WSSoapValue("addressCity", StrTrim(DUL->DUL_MUN,50), StrTrim(DUL->DUL_MUN,50) , "string", .F. , .F., 0 , NIL, .F.)          )
	
	cCodLocal := CodPais(DUL->DUL_EST)
	oWsCpl:AddSoap(WSSoapValue("addressCountryAcronym", cCodLocal, cCodLocal , "string", .F. , .F., 0 , NIL, .F.)                                        )
		
	oWsCpl:AddSoap(WSSoapValue("addressDistrict", StrTrim(DUL->DUL_BAIRRO,50), StrTrim(DUL->DUL_BAIRRO,50) , "string", .F. , .F., 0 , NIL, .F.))
	
	cCodLocal := LjFiGetEnd(DUL->DUL_END, DUL->DUL_EST, .T.)
	oWsCpl:AddSoap(WSSoapValue("addressNumber", StrTrim(cCodLocal[3],30), StrTrim(cCodLocal[3],30) , "string", .F. , .F., 0 , NIL, .F.)  )

	cCodLocal := CodEstado(DUL->DUL_EST)
	oWsCpl:AddSoap(WSSoapValue("addressStateAcronym", cCodLocal, cCodLocal , "string", .F. , .F., 0 , NIL, .F.)                    )
	
	oWsCpl:AddSoap(WSSoapValue("addressStreet", StrTrim(DUL->DUL_END,200), StrTrim(DUL->DUL_END,200) , "string", .F. , .F., 0 , NIL, .F.)) 
	oWsCpl:AddSoap(WSSoapValue("addressZipCode", ALLTRIM(DUL->DUL_CEP), ALLTRIM(DUL->DUL_CEP) , "string", .F. , .F., 0 , NIL, .F.)                         )
	oWsCpl:AddSoap(WSSoapValue("logisticRoleId", 2, 2 , "int", .F. , .F., 0 , NIL, .F.)                                                )//Ambos
	
	If SA1->A1_COD == cCdCli .And.  SA1->A1_LOJA == cLjCli .And. SA1->A1_FILIAL == xfSA1
		oWsCpl:AddSoap(WSSoapValue("description", Transform(SA1->A1_NOME,"@!"), Transform(SA1->A1_NOME,"@!") , "string", .F. , .F., 0 , NIL, .F.)                          )
		oWsCpl:AddSoap(WSSoapValue("name", Transform(SA1->A1_NREDUZ,"@!"), Transform(SA1->A1_NREDUZ,"@!") , "string", .F. , .F., 0 , NIL, .F.)                             )
	Else
		cSA1 := GetNextAlias()
		
		dbUseArea( .T., "TOPCONN", TCGenQry(,,cQry + " AND " + GetFiltro({"A1_FILIAL","A1_COD","A1_LOJA"},{xfSA1,cCdCli,cLjCli})), cSA1, .T., .T. )
		If !(cSA1)->(Eof()) .And. !Empty((cSA1)->A1_COD)
			oWsCpl:AddSoap(WSSoapValue("description", Transform((cSA1)->A1_NOME,"@!"), Transform((cSA1)->A1_NOME,"@!") , "string", .F. , .F., 0 , NIL, .F.)                          )
			oWsCpl:AddSoap(WSSoapValue("name", Transform((cSA1)->A1_NREDUZ,"@!"), Transform((cSA1)->A1_NREDUZ,"@!") , "string", .F. , .F., 0 , NIL, .F.)                             )
		Else
			(cSA1)->(dbCloseArea())
			dbUseArea( .T., "TOPCONN", TCGenQry(,,cQry + " AND " + GetFiltro({"A1_FILIAL","A1_TEL","A1_DDD"},{xfSA1,cTel,cDDD})), cSA1, .T., .T. )
			If !(cSA1)->(Eof()) .And. !Empty((cSA1)->A1_COD)
				oWsCpl:AddSoap(WSSoapValue("description", Transform((cSA1)->A1_NOME,"@!"), Transform((cSA1)->A1_NOME,"@!") , "string", .F. , .F., 0 , NIL, .F.)                          )
				oWsCpl:AddSoap(WSSoapValue("name", Transform((cSA1)->A1_NREDUZ,"@!"), Transform((cSA1)->A1_NREDUZ,"@!") , "string", .F. , .F., 0 , NIL, .F.)                             )
			Else
				oWsCpl:AddSoap(WSSoapValue("description", Transform(cTel + cDDD,"@!"), Transform(cTel + cDDD,"@!") , "string", .F. , .F., 0 , NIL, .F.)                          )
				oWsCpl:AddSoap(WSSoapValue("name", Transform(cTel + cDDD,"@!"), Transform(cTel + cDDD,"@!") , "string", .F. , .F., 0 , NIL, .F.)                             )
			EndIf
		EndIf
		(cSA1)->(dbCloseArea())
	EndIf
	dbSelectArea("DUL")
	oWsCpl:AddSoap(RegionSourceId())
	cCodLocal := "SOL-" + RTRIM(cDDD) + '-' + RTRIM(cTel) + '-' + RTRIM(DUL->DUL_SEQEND) + RTRIM(cCodFil)
	oWsCpl:AddSoap(WSSoapValue("identifier", cCodLocal, cCodLocal , "string", .F. , .F., 0 , NIL, .F.))
	
	oWsCpl:AddSoap("</locality>")
Return
/*/{Protheus.doc} OMSXADDDUE
	Adiciona o xml de um solicitante posicionado 'DUE'
@author siegklenes.beulke
@since 06/09/2016
@version undefined
@param oWsCpl, object, Cliente de webservice compativel
@example
(examples)
@see (links_or_references)
/*/
Function OMSXADDDUE(oWsCpl)
	Local cCodLocal
	Local cCodFil := OMSXGTFIL("DUE")
	oWsCpl:AddSoap("<locality>")
						
	oWsCpl:AddSoap(WSSoapValue("addressCity", StrTrim(DUE->DUE_MUN,50), StrTrim(DUE->DUE_MUN,50) , "string", .F. , .F., 0 , NIL, .F.)          )
	
	cCodLocal := CodPais(DUE->DUE_EST)
	oWsCpl:AddSoap(WSSoapValue("addressCountryAcronym", cCodLocal, cCodLocal , "string", .F. , .F., 0 , NIL, .F.)                                        )
		
	oWsCpl:AddSoap(WSSoapValue("addressDistrict", StrTrim(DUE->DUE_BAIRRO,50), StrTrim(DUE->DUE_BAIRRO,50) , "string", .F. , .F., 0 , NIL, .F.))
	
	cCodLocal := LjFiGetEnd(DUE->DUE_END, DUE->DUE_EST, .T.)
	oWsCpl:AddSoap(WSSoapValue("addressNumber", StrTrim(cCodLocal[3],30), StrTrim(cCodLocal[3],30) , "string", .F. , .F., 0 , NIL, .F.)  )

	cCodLocal := CodEstado(DUE->DUE_EST)
	oWsCpl:AddSoap(WSSoapValue("addressStateAcronym", cCodLocal, cCodLocal , "string", .F. , .F., 0 , NIL, .F.)                    )
	
	oWsCpl:AddSoap(WSSoapValue("addressStreet", StrTrim(DUE->DUE_END,200), StrTrim(DUE->DUE_END,200) , "string", .F. , .F., 0 , NIL, .F.)) 
	oWsCpl:AddSoap(WSSoapValue("addressZipCode", ALLTRIM(DUE->DUE_CEP), ALLTRIM(DUE->DUE_CEP) , "string", .F. , .F., 0 , NIL, .F.)                         )
	oWsCpl:AddSoap(WSSoapValue("logisticRoleId", 2, 2 , "int", .F. , .F., 0 , NIL, .F.)                                                )//Ambos
	
	oWsCpl:AddSoap(WSSoapValue("description", Transform(DUE->DUE_NOME,"@!"), Transform(DUE->DUE_NOME,"@!") , "string", .F. , .F., 0 , NIL, .F.)                          )
	oWsCpl:AddSoap(WSSoapValue("name", Transform(DUE->DUE_NOME,"@!"), Transform(DUE->DUE_NOME,"@!") , "string", .F. , .F., 0 , NIL, .F.)                             )
	 
	oWsCpl:AddSoap(RegionSourceId())
	cCodLocal := "SOL-" + RTRIM(DUE->DUE_DDD) + '-' + RTRIM(DUE->DUE_TEL) + RTRIM(cCodFil)
	oWsCpl:AddSoap(WSSoapValue("identifier", cCodLocal, cCodLocal , "string", .F. , .F., 0 , NIL, .F.))
	
	oWsCpl:AddSoap("</locality>")
Return 
/*/{Protheus.doc} RegionSourceId
	Retona a tag de regional
@author siegklenes.beulke
@since 06/09/2016
@version undefined
@param cPrx, characters, predixo usado no xml
@example
(examples)
@see (links_or_references)
/*/
Static Function RegionSourceId(cPrx)
Default cPrx := ""
Return WSSoapValue(cPrx + "regionSourceId", _MV_CPLREG, _MV_CPLREG, "string", .F. , .F., 0 , NIL, .F.)
/*/{Protheus.doc} ShipperId
	Retona a tag de embarcador
@author siegklenes.beulke
@since 06/09/2016
@version undefined
@param cPrx, characters, predixo usado no xml
@example
(examples)
@see (links_or_references)
/*/
Static Function ShipperId(cPrx)
Default cPrx := ""
Return WSSoapValue(cPrx + "shipperId", _MV_CPLEMB, _MV_CPLEMB , "string", .F. , .F., 0 , NIL, .F.)
/*/{Protheus.doc} ConverteData
	Converte uma data/hora para o formato aceito pelo Cockpit Logístico
@author siegklenes.beulke
@since 06/09/2016
@version undefined
@param xData, , Data em qualquer formato aceito pelo ADVPL
@param cTempo, characters, Tempo
@example
(examples)
@see (links_or_references)
/*/
Static Function ConverteData(xData,cTempo)
	Local cData := ""
	
	If !Empty(xData)
		
		If Empty(cTempo)
			cTempo := "00:00:00"
		EndIf
	
		If VALTYPE(xData) == "D"
			xData := DTOS(xData)
		EndIf
	
		cData := SubStr(xData,1,4) + '-' + SubStr(xData,5,2) + '-' + SubStr(xData,7,2) + "T" + cTempo
		
	EndIf
Return cData
/*/{Protheus.doc} CodPais
	Retorna a sigla de um país conforme a uf Passada
@author siegklenes.beulke
@since 06/09/2016
@version undefined
@param cEstado, characters
@example
(examples)
@see (links_or_references)
/*/
Static Function CodPais(cEstado)
	Local cEst := UPPER(cEstado)
	Local cRet := IIf ( Empty(cEst) .Or. aScan(_aUfs,{|x| x == cEst}) == 0 , "EX", "BR" )
Return cRet
/*/{Protheus.doc} CodPaisCli
	Retorna a sigla de um país conforme a uf passada consultando na tabela de paises para um clientes
@author siegklenes.beulke
@since 06/09/2016
@version undefined
@param cEstado, characters
@example
(examples)
@see (links_or_references)
/*/
Static Function CodPaisCli(cPais)
	Local cRet
	If Empty(cPais) .Or. cPais == '105'
		cRet := 'BR'
	Else
		dbselectarea('SYA')
		cRet := StrTrim(Posicione('SYA',1,xFilial('SYA')+cPais,'YA_SIGLA'),2)
	EndIf
Return cRet
/*/{Protheus.doc} CodEstado
	Retorna "EX" quando o estado não pertence a uma unidade federativa da república federativa do Brasil
@author siegklenes.beulke
@since 06/09/2016
@version undefined
@param cEstado, characters
@example
(examples)
@see (links_or_references)
/*/
Static Function CodEstado(cEstado)
	Local cEst := UPPER(cEstado)
	Local cRet := IIf ( Empty(cEst) .Or. aScan(_aUfs,{|x| x == cEst}) == 0 , "EX", cEstado )
Return cRet

/*/{Protheus.doc} OMSXCPLEST
	Retorna o código do estado conforme integração
@author siegklenes.beulke
@since 16/03/2016
@version 1.0
@param $cEstado, $Char, $UF do registro
@return cRet, EX se estado for do exterior, senão, cEstado
@example
(examples)
@see (links_or_references)
/*/
Function OMSXCPLEST(cEstado)
Return CodEstado(cEstado)

/*/{Protheus.doc} OMSXCPLGUf
	 Retorna as UF presentes neste PRW
@author siegklenes.beulke
@since 16/03/2016
@version 1.0
@return _aUfs, Retorna as UF presentes neste PRW
@example
(examples)
@see (links_or_references)
/*/
Function OMSXCPLGUf(cTipo)
	Default cTipo := "A"
	If cTipo == "C"
		Return  _cUfs
	Else
		Return  _aUfs
	EndIf
Return
/*/{Protheus.doc} OMSXGRV
	Classe que auxilia na gravação de logs em disco
@author siegklenes.beulke
@since 06/09/2016
@version undefined
@example
(examples)
@see (links_or_references)
/*/
CLASS OMSXGRV
	DATA cPasta
	DATA cTipo
	DATA cSeparador
	DATA cExtensao
	DATA cNome
	METHOD New() CONSTRUCTOR
	METHOD SetSeparador(cSeparador)
	METHOD SetPasta(cPasta)
	METHOD SetTipo(cTipo)
	METHOD SetExtensao(cExtensao)
	METHOD SetNome(cNome)
	METHOD Gravar(cConteudo)
	METHOD AddPasta(cPasta, cBarra)
	METHOD TratArq(cInfo)
ENDCLASS

METHOD New() Class OMSXGRV
	::SetSeparador("_")
	::SetExtensao(".xml")
	::SetNome()
Return Self

METHOD SetNome(cNome) Class OMSXGRV
	cNome := cValToChar(cNome)
	If Empty(::cNome)
		::cNome := cNome
	ElseIf !Empty(cNome)
		::cNome += ::cSeparador + cNome
	EndIf
Return

METHOD SetExtensao(cExtensao) Class OMSXGRV
	::cExtensao := cExtensao
Return

METHOD SetSeparador(cSeparador) Class OMSXGRV
	::cSeparador := cSeparador
Return

METHOD SetPasta(cPasta) Class OMSXGRV
	::cPasta := cPasta
Return

METHOD SetTipo(cTipo) Class OMSXGRV
	::cTipo := cTipo
	::cNome := ""
Return

METHOD TratArq(cInfo) Class OMSXGRV
	
	Local cRet := ""
	cInfo := cValToChar(cInfo)
	cRet := StrTran(StrTran(StrTran(StrTran(StrTran(StrTran(cInfo,":",::cSeparador),"/",::cSeparador)," ",::cSeparador),".",::cSeparador),",",::cSeparador),"\",::cSeparador)
	
Return cRet


METHOD AddPasta(cPasta, cBarra) Class OMSXGRV
	Local cPastaFinal := ""
	
	If !Empty(cPasta)
		cPastaFinal += cPasta
	EndIf
	
	If !Empty(cPastaFinal)
		cPastaFinal := AllTrim(cPastaFinal)
		If rat("\", cPastaFinal)  != Len(cPastaFinal)
			cPastaFinal += cBarra
		EndIf
	EndIf

Return cPastaFinal

METHOD Gravar(cConteudo) Class OMSXGRV
	Static _cBarra := Iif(IsSrvUnix(),"/","\")
	
	Local cPastaFinal := ""
	Local cArquivo
	cPastaFinal += ::AddPasta(::cPasta,_cBarra)
	cPastaFinal += ::AddPasta(::cTipo,_cBarra)
	If OMSXCRIFOL(cPastaFinal,_cBarra)
		cArquivo := cPastaFinal + ::cNome + ::cSeparador + ::TratArq(DTOC(Date()) + ::cSeparador + Time()) + ::cExtensao
		MemoWrite(cArquivo, @cConteudo)
		If Ferror() != 0
			ConOut(STR0012 + cArquivo + "." + CRLF + STR0014 + cValToChar(FError())) // "Não foi possível gravar o arquivo " ## "Erro "
		EndIf
	Else
		ConOut(STR0013 + cPastaFinal + ::cTipo + "." + CRLF + STR0014 + cValToChar(FError())) // "Não foi possível criar a pasta " ## "Erro "
	EndIf
Return
/*/{Protheus.doc} OMSXGRVLOG
	Facilitadora do uso da classe de gravar log
@author siegklenes.beulke
@since 06/09/2016
@version undefined
@param cTipo, characters, "Tipo" ou sub-pasta em que o log será inserido
@param cConteudo, characters, o conteúdo a ser gravado
@param cNome, characters, Descrição 1 do arquivo
@param cNome2, characters, Descrição 2 do arquivo
@example
(examples)
@see (links_or_references)
/*/
Function OMSXGRVLOG(cTipo,cConteudo,cNome,cNome2)
	Static _oGrava
	Default cNome2 := ""
	
	If Type("_MV_CPLDBG") == "U"
		_MV_CPLDBG := SuperGetMv("MV_CPLDBG",.F.,"2")
		_MV_CPLLOG := SuperGetMv("MV_CPLLOG",.F.,"\system\")
	EndIf
	
	If _MV_CPLDBG == "1"
		
		If Empty(_oGrava)
			_oGrava := OMSXGRV():New()
		EndIf
		_oGrava:SetPasta(_MV_CPLLOG)
		
		_oGrava:SetTipo(cTipo)
		_oGrava:SetNome(cNome)
		_oGrava:SetNome(cNome2)
		_oGrava:Gravar(@cConteudo)
	EndIf
	
Return
/*/{Protheus.doc} GetSlct
	Retorna um select Genérico
@author siegklenes.beulke
@since 06/09/2016
@version undefined
@param cTabela, characters, Alias de tabela
@param lWhere, logical, Se deve adicionar clausula where padrão.
@example
(examples)
@see (links_or_references)
/*/
Static Function GetSlct(cTabela,lWhere)
	Default lWhere := .T.
Return "SELECT * FROM "  + RetSqlName(cTabela) + " " + cTabela + IIf(lWhere," WHERE " + cTabela + ".D_E_L_E_T_ = '' ",'')
/*/{Protheus.doc} GetFiltro
	Converte um array de campos e valores para ser utilizado em query. O comparador lógico adicionado é sempre 'and'
@author siegklenes.beulke
@since 06/09/2016
@version undefined
@param aCampos, array, Array de uma dimensão com os campos
@param aFiltro, array, Array de uma dimensão com os valores
@example
(examples)
@see (links_or_references)
/*/
Static Function GetFiltro(aCampos,aFiltro)
	Local cFiltro := ""
	Local nX
	Local cCont
	For nX := 1 To Len(aCampos)
		If !Empty(cFiltro)
			cFiltro += " AND "
		EndIf
		If ValType("aFiltro[nX]") == "C"
			cCont := "'" + cValToChar(aFiltro[nX]) + "'"
		ElseIf ValType("aFiltro[nX]") == "D"
			cCont := "'" + DTOS(aFiltro[nX]) + "'"
		Else
			cCont := cValToChar(aFiltro[nX])
		EndIf
		cFiltro += aCampos[nX] + " = " + cCont + " "
	Next nX
Return cFiltro
/*/{Protheus.doc} OMSXGetDum
	Retorna os dados dos itens relacionados a uma coleta
@author siegklenes.beulke
@since 06/09/2016
@version undefined
@param aChave, array, Array de identificação do documento
@example
(examples)
@see (links_or_references)
/*/
Function OMSXGetDum(aChave)
	Local cAl := GetNextAlias()
	Local cQuery := ""
	Local aStru := DUM->(dbStruct())
	Local nI
	Local nT := len(aStru)
	
	cQuery += "SELECT DISTINCT '' SQEDES, '' CLIDES, '' LOJDES, DUM.DUM_VALMER VALOR, DUM.DUM_CODPRO CODPRO, COALESCE('DTE' + CAST(DTE.R_E_C_N_O_ AS VARCHAR),'DUM' + CAST(DUM.R_E_C_N_O_ AS VARCHAR)) R_E_C_N_O_, DUM.DUM_PESO PESO, "
	cQuery += " COALESCE(DTE.DTE_QTDVOL, DUM.DUM_QTDVOL)     QTDVOL,"
	cQuery += " COALESCE(DTE.DTE_ALTURA,SB5.B5_ALTURA,0.001) ALTURA,"
	cQuery += " COALESCE(DTE.DTE_LARGUR,SB5.B5_LARG,0.001)   LARGUR,"
	cQuery += " COALESCE(DTE.DTE_COMPRI,SB5.B5_COMPR,0.001)  COMPRI "
	cQuery += " FROM " + RetSqlName("DUM") + " DUM "
	cQuery += " LEFT JOIN " + RetSqlName("DTE") + " DTE "
	cQuery += " ON DTE_FILIAL = '" + xFilial('DTE') + "' "
	cQuery += "      AND DTE.DTE_FILORI = DUM.DUM_FILORI"
	cQuery += "      AND DTE.DTE_NUMSOL = DUM.DUM_NUMSOL"
	cQuery += "      AND DTE.DTE_ITESOL = DUM.DUM_ITEM "
	cQuery += "      AND DTE.D_E_L_E_T_ = ''            "
	cQuery += " LEFT JOIN " + RetSqlName("SB5") + " SB5 "
	cQuery += " ON SB5.B5_FILIAL = '" + xFilial('SB5') + "' "
	cQuery += "      AND SB5.B5_COD = DUM.DUM_CODPRO "
	cQuery += "      AND SB5.D_E_L_E_T_ = ''            "
	cQuery += " WHERE DUM.D_E_L_E_T_ = ''  "
	cQuery += " AND " + GetFiltro({"DUM.DUM_FILIAL","DUM.DUM_FILORI","DUM.DUM_NUMSOL"},aChave)
	cQuery += " AND DUM.DUM_CODPRO <> '' "
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cAl, .T., .T. )
	
	For nI := 1 to nT
		If ( aStru[nI][2] $ 'D') .And. (cAl)->(FieldPos(aStru[ni,1])) > 0
			TCSetField(cAl,aStru[ni,1], aStru[ni,2],aStru[ni,3],aStru[ni,4])   
		Endif
	Next nI
Return cAl
/*/{Protheus.doc} OMSXGetDtc
	Retorna os dados dos itens relacionados a um transporte ou entrega
@author siegklenes.beulke
@since 06/09/2016
@version undefined
@param aChave, array, Array de identificação do documento
@example
(examples)
@see (links_or_references)
/*/
Function OMSXGetDtc(aChave)
	Local cAl := GetNextAlias()
	Local cQuery := ""
	Local aStru := DTC->(dbStruct())
	Local nI
	Local nT := len(aStru)
	
	cQuery += "SELECT DISTINCT DTC.DTC_SQEDES SQEDES, DTC.DTC_CLIDES CLIDES, DTC.DTC_LOJDES LOJDES, DTC.DTC_VALOR VALOR, DTC.DTC_CODPRO CODPRO, COALESCE('DTE' + CAST(DTE.R_E_C_N_O_ AS VARCHAR),'DTC' + CAST(DTC.R_E_C_N_O_ AS VARCHAR)) R_E_C_N_O_, DTC.DTC_PESO PESO, DTE.DTE_NUMNFC,"
	cQuery += " COALESCE(DTE.DTE_QTDVOL,DTC.DTC_QTDVOL) QTDVOL,"
	cQuery += " COALESCE(DTE.DTE_ALTURA,SB5.B5_ALTURA,0.001) ALTURA,"
	cQuery += " COALESCE(DTE.DTE_LARGUR,SB5.B5_LARG,0.001) LARGUR,"
	cQuery += " COALESCE(DTE.DTE_COMPRI,SB5.B5_COMPR,0.001) COMPRI "
	cQuery += " FROM " + RetSqlName("DTC") + " DTC "
	cQuery += " LEFT JOIN " + RetSqlName("DTE") + " DTE "
	cQuery += " ON DTE_FILIAL = '" + xFilial('DTE') + "' "
	cQuery += "      AND DTE.DTE_FILORI = DTC.DTC_FILORI"
	cQuery += "      AND DTE.DTE_NUMNFC = DTC.DTC_NUMNFC"
	cQuery += "      AND DTE.DTE_SERNFC = DTC.DTC_SERNFC"
	cQuery += "      AND DTE.DTE_CLIREM = DTC.DTC_CLIREM"
	cQuery += "      AND DTE.DTE_LOJREM = DTC.DTC_LOJREM"
	cQuery += "      AND DTE.DTE_CODPRO = DTC.DTC_CODPRO"
	cQuery += "      AND DTE.D_E_L_E_T_ = ''            "
	cQuery += " LEFT JOIN " + RetSqlName("SB5") + " SB5 "
	cQuery += " ON SB5.B5_FILIAL = '" + xFilial('SB5') + "' "
	cQuery += "      AND SB5.B5_COD = DTC.DTC_CODPRO"
	cQuery += "      AND SB5.D_E_L_E_T_ = ''            "
	cQuery += " WHERE DTC.D_E_L_E_T_ = ''  "
	cQuery += " AND " + GetFiltro({"DTC.DTC_FILIAL","DTC.DTC_DOC","DTC.DTC_SERIE","DTC.DTC_FILDOC"},aChave)
	cQuery += " AND DTC.DTC_CODPRO <> '' "
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cAl, .T., .T. )

	For nI := 1 to nT
		If ( aStru[nI][2] $ 'D') .And. (cAl)->(FieldPos(aStru[ni,1])) > 0
			TCSetField(cAl,aStru[ni,1], aStru[ni,2],aStru[ni,3],aStru[ni,4])   
		Endif
	Next nI
Return cAl

/*/{Protheus.doc} OMSXSC6PV
Retorna a data da entrega do pedido
@author Mohamed S B Djalo
@since 17/10/2016
@version undefined
@param aChave, array, Array de identificação do documento
@example
(examples)
@see (links_or_references)
/*/
Function OMSXSC6PV(aChave)
	Local cAl := GetNextAlias()
	Local cQuery := ""
	Local aStru := SC6->(dbStruct())
	Local nI
	Local nT := len(aStru)

	cQuery += "SELECT SC6.C6_ENTREG, SC6.C6_PRODUTO, SC6.C6_FILIAL, SC6.C6_NUM, SC6.C6_ITEM "
	cQuery += " FROM " + RetSqlName("SC6") + " SC6 "
	cQuery += " WHERE SC6.D_E_L_E_T_ = ''  "
	cQuery += " AND " + GetFiltro({"SC6.C6_FILIAL","SC6.C6_NUM"},aChave)
	cQuery += " AND SC6.C6_NUM <> '' "
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cAl, .T., .T. )

	For nI := 1 to nT
		If ( aStru[nI][2] $ 'D') .And. (cAl)->(FieldPos(aStru[ni,1])) > 0
			TCSetField(cAl,aStru[ni,1], aStru[ni,2],aStru[ni,3],aStru[ni,4])   
		Endif
	Next nI
Return cAl

/*/{Protheus.doc} OMSXSC9PV
Retorna os dados dos itens relacionados a pedido de venda liberado
@author Mohamed S B Djalo
@since 17/10/2016
@version undefined
@param aChave, array, Array de identificação do documento
@example
(examples)
@see (links_or_references)
/*/
Function OMSXSC9PV(aChave)
	Local cAl := GetNextAlias()
	Local cQuery := ""
	Local aStru := SC9->(dbStruct())
	Local nI
	Local nT := len(aStru)

	cQuery += "SELECT SC9.C9_DATENT C9_DATENT, SC9.C9_PRODUTO C9_PRODUTO, SC9.C9_QTDLIB C9_QTDLIB, SC9.C9_PRCVEN C9_PRCVEN, SC9.C9_ITEM C9_ITEM "
	cQuery += " FROM " + RetSqlName("SC9") + " SC9 "
	cQuery += " WHERE SC9.D_E_L_E_T_ = ''  "
	cQuery += " AND " + GetFiltro({"SC9.C9_FILIAL","SC9.C9_PEDIDO","SC9.C9_ITEM","SC9.C9_PRODUTO"},aChave)
	cQuery += " AND SC9.C9_PEDIDO <> '' "
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cAl, .T., .T. )

	For nI := 1 to nT
		If ( aStru[nI][2] $ 'D') .And. (cAl)->(FieldPos(aStru[ni,1])) > 0
			TCSetField(cAl,aStru[ni,1], aStru[ni,2],aStru[ni,3],aStru[ni,4])   
		Endif
	Next nI
	
Return cAl


/*/{Protheus.doc} OMSXSB1PV
Retorna o peso ou o peso bruto de um produto do pedido
@author Mohamed S B Djalo
@since 17/10/2016
@version undefined
@param aChave, array, Array de identificação do documento
@example
(examples)
@see (links_or_references)
/*/
Function OMSXSB1PV(aChave)
	Local cAl := GetNextAlias()
	Local cQuery := ""
	Local aStru := DTC->(dbStruct())
	Local nI
	Local nT := len(aStru)

	cQuery += "SELECT DISTINCT SB1.B1_PESO B1_PESO, SB1.B1_PESBRU B1_PESBRU "
	cQuery += " FROM " + RetSqlName("SB1") + " SB1 "
	cQuery += " WHERE SB1.D_E_L_E_T_ = ''  "
	cQuery += " AND " + GetFiltro({"SB1.B1_FILIAL","SB1.B1_COD"},aChave)
	cQuery += " AND SB1.B1_COD <> '' "
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cAl, .T., .T. )

	For nI := 1 to nT
		If ( aStru[nI][2] $ 'D') .And. (cAl)->(FieldPos(aStru[ni,1])) > 0
			TCSetField(cAl,aStru[ni,1], aStru[ni,2],aStru[ni,3],aStru[ni,4])   
		Endif
	Next nI
Return cAl

/*/{Protheus.doc} OMSXSB5PV
Retorna os dados relacionado ao produto tais como: altura, largura e comprimento
@author Mohamed S B Djalo
@since 17/10/2016
@version undefined
@param aChave, array, Array de identificação do documento
@example
(examples)
@see (links_or_references)
/*/
Function OMSXSB5PV(aChave)
	Local cAl := GetNextAlias()
	Local cQuery := ""
	Local aStru := SB5->(dbStruct())
	Local nI
	Local nT := len(aStru)

	cQuery += "SELECT DISTINCT SB5.B5_ALTURLC B5_ALTURLC, SB5.B5_LARGLC B5_LARGLC, SB5.B5_COMPRLC B5_COMPRLC "
	cQuery += " FROM " + RetSqlName("SB5") + " SB5 "
	cQuery += " WHERE SB5.D_E_L_E_T_ = ''  "
	cQuery += " AND " + GetFiltro({"SB5.B5_FILIAL","SB5.B5_COD"},aChave)
	cQuery += " AND SB5.B5_COD <> '' "
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cAl, .T., .T. )
	For nI := 1 to nT
		If ( aStru[nI][2] $ 'D') .And. (cAl)->(FieldPos(aStru[ni,1])) > 0
			TCSetField(cAl,aStru[ni,1], aStru[ni,2],aStru[ni,3],aStru[ni,4])   
		Endif
	Next nI
Return cAl
/*/{Protheus.doc} GetDJY
	Retorna todos os documentos relacionados a uma viagem CPL
@author siegklenes.beulke
@since 06/09/2016
@version undefined
@param aChave, array, Array de identificação do documento
@example
(examples)
@see (links_or_references)
/*/
Static Function GetDJY(aChave)
	Local cAl := GetNextAlias()
	Local cQuery := GetSlct("DJY")
	Local aStru := DJY->(dbStruct())
	Local nI
	Local nT := len(aStru)
	Local aCmpo := {"DJY.DJY_FILIAL","DJY.DJY_RGSRID","DJY.DJY_VIAGID"}
	
	If Len(aChave) > 3
		aAdd(aCmpo,"DJY.DJY_SERTMS")
	EndIf
	
	cQuery += " AND " + GetFiltro(aCmpo,aChave)
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cAl, .T., .T. )
	
	For nI := 1 to nT
		If ( aStru[nI][2] $ 'D')      
			TCSetField(cAl,aStru[ni,1], aStru[ni,2],aStru[ni,3],aStru[ni,4])   
		Endif
	Next nI
Return cAl
/*/{Protheus.doc} GetDK1
Retorna todos os documentos relacionados a uma viagem CPL
@author Mohamed S B Djalo	
@since 25/10/2016
@version undefined
@param aChave, array, Array de identificação do documento
@example
(examples)
@see (links_or_references)
/*/
Function GetDK1(aChave)
	Local cAl := GetNextAlias()
	Local cQuery := ""
	Local aStru := DK1->(dbStruct())
	Local nI
	Local nT := len(aStru)
	
	cQuery += "SELECT DK1_PEDIDO, DK1_VIAGID, DK1_ORITID, DK1_PEDROT "
	cQuery += " FROM " +RetSqlName("DK1") 
	cQuery += " WHERE D_E_L_E_T_ = ' ' "
	cQuery += " AND " + GetFiltro({"DK1_FILIAL","DK1_VIAGID","DK1_PEDIDO"},aChave)

	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cAl, .T., .T. )

	For nI := 1 to nT
		If ( aStru[nI][2] $ 'D') .And. (cAl)->(FieldPos(aStru[ni,1])) > 0
			TCSetField(cAl,aStru[ni,1], aStru[ni,2],aStru[ni,3],aStru[ni,4])   
		Endif
	Next nI
Return cAl

/*/{Protheus.doc} StrTrim
	Realiza o corte da string no tamanho desejado.
	Aplica Rtrim.
@author siegklenes.beulke
@since 06/09/2016
@version undefined
@param cStr, characters, descricao
@param nTam, numeric, descricao
@example
(examples)
@see (links_or_references)
/*/
Function StrTrim(cStr,nTam)
	cStr := cValtoChar(cStr)
	If !Empty(nTam)
		cStr := SubStr(cStr,1,nTam)
	EndIf
	If cStr != Nil
		cStr := RTRIM(cStr)
	EndIf
Return cStr
/*/{Protheus.doc} OMSXCRIFOL
	Realiza a criação de uma pasta. Necessita do caminho completo.
	Cria toda a hierarquia de pastas necessárias
@author siegklenes.beulke
@since 06/09/2016
@version undefined
@param cPasta, characters, Caminho completo da pasta a ser criada
@param cBarra, characters, Barra utilizada pelo sistema operacional
@example
(examples)
@see (links_or_references)
/*/
Function OMSXCRIFOL(cPasta,cBarra)
	Local lAbsolute 
	Local cPastaT := ""
	Local aPasta
	Local nY
	Local nRet := 0
	Local lUnix := IsSrvUnix()
	
	Default cBarra := Iif(IsSrvUnix(),"/","\")
	
	lAbsolute := IIf(Substr(LTrim(cPasta),1,1) == cBarra, .F., .T.)
	
	If !ExistDir(cPasta)
		aPasta := StrtoKarr(cPasta,cBarra)
		
		For nY := 1 To Len(aPasta)
			If !Empty(aPasta[nY])
				If lUnix .Or. !lAbsolute
					cPastaT += cBarra + aPasta[nY]
				Else
					cPastaT += aPasta[nY] + cBarra
				EndIf
				If !ExistDir( cPastaT)
					nRet := MakeDir(cPastaT)
					If nRet != 0
						Exit
					EndIf
				EndIF
			EndIf
		Next nY
	EndIf
	
Return nRet == 0

//Limpeza de variáveis estáticas críticas
Function OMSXCLRCH()
	_lTestouCon := .F.
Return

//Integração suspensa
Static Function IntegSusp(cTabela,nOperacao)

Local oData
Local aAreaTmp := {}
Local cOper := ""
Local aList
Local nX

	If nOperacao == MODEL_OPERATION_DELETE	
		aList := OMSXCPLLIST()
		nX := aScan(aList,{|x| cTabela $ x[CPL_TABELA]})
		If nX > 0
			cOper := aList[nX][CPL_DELETE]
		EndIf
	EndIf
	
	If SuperGetMv("MV_CPLSTP",.F.,"2") == "1" .Or. nOperacao == 5 //Registra a integração para ser executada novamente em outro momento
		If IsBlind()
			oData := OMSXCPL3CLS():New()
			
			oData:ACAO := If(nOperacao == MODEL_OPERATION_DELETE ,'2','1')
			
			If (cTabela)->(IndexOrd()) != 1
				aAreaTmp := (cTabela)->(GetArea())
				(cTabela)->(dbSetOrder(1))
			EndIf
			
			oData:TABELA := cTabela
			oData:CHAVE  := (cTabela)->(&((cTabela)->(IndexKey())))
			
			If !Empty(aAreaTmp)
				RestArea(aAreaTmp)
			EndIf
			
			oData:RECTAB := (cTabela)->(RecNo())
			oData:MSGREG := STR0017 // "Integração suspensa."
			oData:USRREG := "ENVIO POR JOB"
			
			OMSXCPL4REG(oData)
			aSize(aAreaTmp,0)
			FreeObj(oData)
		EndIf
		
		If SuperGetMv("MV_CPLSTP",.F.,"2") != "1" .And. nOperacao == 5 .And. !Empty(cOper)
			Return .F.
		EndIf
		
		Return .T.
	EndIf
	
Return .F.
/*/{Protheus.doc} OMSXGTFIL
	Retorna filial para uso em códigos de relacionamento.
@author siegklenes.beulke
@since 06/09/2016
@version undefined
@param cTabela, characters, Alias da tabela
@example
(examples)
@see (links_or_references)
/*/
Static Function OMSXGTFIL(cTabela)
	Local cRet := ""
	If cTabela != "SM0"
		cRet := xFilial(cTabela)
		If !Empty(cRet)
			cRet := '-' + cRet
		EndIf 
	EndIf
Return cRet

//Funções de proteção da timeglbValue
Function OMSXTEMPO(cvarGlb)
	Local cHora
	Local nHoras
	Local nMins
	Local nSegs
	
	If _lFunTime
		Return TimeGlbValue(cvarGlb)
	Else
		cHora := GetGlbValue(cvarGlb + "TEMPO")
		If Empty(cHora)
			Return -1
		Else
			nHoras := Val(Substr(TIME(),1,2)) - Val(Substr(cHora,1,2))
			nMins := Val(Substr(TIME(),4,2)) - Val(Substr(cHora,4,2))
			nSegs := Val(Substr(TIME(),7,2)) - Val(Substr(cHora,7,2))
			
			If nHoras < 0
				nHoras += 24
			EndIf
			
			If nMins < 0
				nMins += 60
			Endif
			
			If nSegs < 0
				nSegs += 60
			EndIf
			
			Return nHoras*3600 + nMins*60 + nSegs
		EndIf
	EndIf
Return

Function OMSXSETTEMPO(cvarGlb)
	If !_lFunTime
		PutGlbValue(cvarGlb + "TEMPO", TIME())
	EndIf
Return

Function OMSXCLRGLB(cvarGlb)
	If !_lFunTime
		ClearGlbValue(cvarGlb + "TEMPO")
	EndIf
	ClearGlbValue(cvarGlb)
Return

Function OMSXPUTGLB(cvarGlb,xVal)
	OMSXSETTEMPO(cvarGlb)
	PutGlbValue(cvarGlb,xVal)
Return
