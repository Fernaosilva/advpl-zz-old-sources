#INCLUDE "BIXDEFS.CH"
#INCLUDE "BIXRUNETL.CH"

Static cSST 	:= "" // Super Secure Token
Static cToken	:= "" // Temporary Token
Static cMsg	:= "" 

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXRunETL
Função responsável pela chamada do login, aquisição de token e execução de graph.

@author  Helio Leal
@version P12
@since   15/12/2015
/*/
//-------------------------------------------------------------------
Function BIXRunETL()
	Local lOk := .F.

	//-------------------------------------------------------------------
	// Loga o início do processo de ETL.
	//-------------------------------------------------------------------
	BIXLogAdd( EXT_ST_RUNNING, STR0014 ) // "Processo ETL"

	//-------------------------------------------------------------------
	// Efetua login no GoodData.
	//-------------------------------------------------------------------
	cSST := BIXLogin()

	If !Empty( cSST )
		cToken := BIXSetToken( cSST )

		If !Empty( cToken )
			lOk := BIXExecGrf( cToken )
		EndIf
	EndIf

	If lOk
		//-------------------------------------------------------------------
		// Loga o final do processo de ETL.
		//-------------------------------------------------------------------
		BIXLogAdd( EXT_ST_FINISH, STR0014, , , , , cMsg ) // "Processo ETL"
	Else
		//-------------------------------------------------------------------
		// Loga o final do processo de ETL.
		//-------------------------------------------------------------------
		BIXLogAdd( EXT_ST_ERROR, STR0014, , , , , cMsg ) // "Processo ETL"
	EndIf
Return lOk

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXLogin
Efetua o login no GoodData através do método POST.

@return cSST String com o código do Super Secure Token, este deverá ser usado para gerar o Token 'oficial'.
@author  Helio Leal
@version P12
@since   15/12/2015
/*/
//-------------------------------------------------------------------
Function BIXLogin()
	Local cLogin 		:= ""
	Local cPostPar	:= ""
	Local cUser		:= ""
	Local cPwd			:= ""
 	Local cHeader		:= ""
 	Local aHeader		:= {}
 	Local nPos			:= 0
 	Local lOk			:= .F.

	//-------------------------------------------------------------------
	// Cabeçalho da execução do Login - Cabeçalho JSON.
	//-------------------------------------------------------------------
	aAdd( aHeader, "Content-Type: application/json")
	aAdd( aHeader, "Accept: application/json")

	//-------------------------------------------------------------------
	// Parâmetros de usuário e senha.
	//-------------------------------------------------------------------
	cPwd	:= AllTrim( cBIUncripto( BIXAgntVal( 'HYM_PWD' ) ) )
	cUser 	:= BIXAgntVal( 'HYM_USER' )

	//-------------------------------------------------------------------
	// Estrutura JSON com usuário e senha.
	//-------------------------------------------------------------------
	cPostPar := '{'
	cPostPar += '	"postUserLogin": {'
	cPostPar += '		"login": "'+ cUser +'",'
	cPostPar += '		"password": "'+ cPwd +'",'
	cPostPar += '		"remember": 1'
	cPostPar += '	}'
	cPostPar += '}'

	//-------------------------------------------------------------------
	// Efetua LOGIN na API do GoodData.
	//-------------------------------------------------------------------
	cLogin := HttpPost(URL_LOGIN, , cPostPar, TIMEOUT, aHeader, @cHeader)

	If !Empty( cLogin )
		nPos := Rat( TAG_SST, cHeader)
		If nPos > 0
			cSST := SubStr(cHeader, nPos + LEN_TAG_SST, LEN_SUPER_TOKEN)
			lOk := .T.
		EndIf
	EndIf

	If lOk
		BIXSysOut("BIXLogin", STR0001, INFO) // "Login efetuado com sucesso no GoodData."
		//-------------------------------------------------------------------
		// Mensagem a ser adicionadca no monitor de extração.
		//-------------------------------------------------------------------
		cMsg += STR0001 + LF
	Else
		BIXSysOut("BIXLogin", STR0002, ERROR) // "Falha de LOGIN."
		BIXSysOut("BIXLogin", STR0003 + cValToChar( HttpGetStatus() ), ERROR) // "Erro: "
		If cLogin != Nil
			BIXSysOut("BIXLogin", STR0004 + cLogin, ERROR) // "Detalhes: "
		EndIf
		cSST := ""
		//-------------------------------------------------------------------
		// Mensagem a ser adicionadca no monitor de extração.
		//-------------------------------------------------------------------
		cMsg += STR0002 + LF // "Falha de LOGIN."
		cMsg += STR0003 + cValToChar( HttpGetStatus() ) + LF // "Erro: "
		If cLogin != Nil
			cMsg += STR0004 + cLogin + LF // "Detalhes: "
		EndIf
	EndIf
Return cSST

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXSetToken
Gera Token temporário que será válido por por alguns minutos, só poderá ser
utilizada a API caso tenha sido gerado este token.

@param cSST String que deve conter o número do Super Secure Token (Gerado a partir do Login na TAG GDCAuthSST).
@return cToken String com o Token temporário gerado.
@author  Helio Leal
@version P12
@since   16/12/2015
/*/
//-------------------------------------------------------------------
Function BIXSetToken( cSST )
 	Local aHeader	:= {}
 	Local cHeader	:= ""
 	Local nPos		:= 0
 	Local lOk		:= .F.

	//-------------------------------------------------------------------
	// Cabeçalho de requisição de Token.
	//-------------------------------------------------------------------
	aAdd( aHeader, "Cookie: $Version=0; GDCAuthSST=" + AllTrim( cSST ) + "; $Path=/gdc/account")
	aAdd( aHeader, "Content-Type: application/json")
	aAdd( aHeader, "Accept: application/json")

	//-------------------------------------------------------------------
	// Efetua a requisição para novo Token.
	//-------------------------------------------------------------------
	HttpGet( URL_TOKEN, , TIMEOUT, aHeader, @cHeader )

	nPos := At( TAG_TT, cHeader )
	If nPos > 0
		cToken := SubStr(cHeader, nPos + LEN_TAG_TT, LEN_TEMP_TOKEN)
		lOk := .T.
	EndIf

	If !lOk
		BIXSysOut("BIXSetToken", STR0005, ERROR) // "Falha ao gerar Temporary Token."
		BIXSysOut("BIXSetToken", STR0003 + cValToChar( HttpGetStatus() ), ERROR) // "Erro: "
		BIXSysOut("BIXSetToken", STR0004 + cHeader, ERROR) // "Detalhes: "
		cToken := ""
		//-------------------------------------------------------------------
		// Mensagem a ser adicionadca no monitor de extração.
		//-------------------------------------------------------------------
		cMsg += STR0005 + LF // "Falha ao gerar Temporary Token."
		cMsg += STR0003 + cValToChar( HttpGetStatus() ) + LF // "Erro: "
		cMsg += STR0004 + cHeader + LF // "Detalhes: "
	EndIf
Return cToken

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXExecGrf
Rotina que irá executar o Graph informado no configurador de parâmetros.

@param cToken String com o token temporário gerado.
@author  Helio Leal
@version P12
@since   16/12/2015
/*/
//-------------------------------------------------------------------
Function BIXExecGrf( cToken )
	Local cExec 		:= ""
	Local cPostPar	:= ""
	Local cHeader		:= ""
	Local cProject	:= ""
	Local cProcces	:= ""
	Local cGraph		:= ""
	Local cUserPwd	:= ""	
	Local cURI			:= URL_PROJECT
	Local nStatus		:= 0
 	Local lOk			:= .F.
 	Local aHeader		:= {}

 	//-------------------------------------------------------------------
	// Recebe Project ID, Process ID e GRAPH.
	//-------------------------------------------------------------------
	cProject	:= BIXAgntVal( 'HYM_PRJ' )
	cProcces	:= BIXAgntVal( 'HYM_PRO' )
	cGraph		:= BIXAgntVal( 'HYM_GRF' )

	//-------------------------------------------------------------------
	// Concatena nome do usuário + a senha no formato aceito.
	//-------------------------------------------------------------------
	cUserPwd := cBIURLEncode(BIXAgntVal( 'HYM_USER' )) + ":" + cBIURLEncode(AllTrim( cBIUncripto( BIXAgntVal( 'HYM_PWD' ) ) ))

	//-------------------------------------------------------------------
	// Seta URL para executar o graph.
	//-------------------------------------------------------------------
	cURI += cProject
	cURI += "/dataload/processes/"
	cURI += cProcces
	cURI += "/executions"

	//-------------------------------------------------------------------
	// Cabeçalho de requisição de execução de graph.
	//-------------------------------------------------------------------
	aAdd( aHeader, "Content-Type: application/json")
	aAdd( aHeader, "Cookie: GDCAuthTT="+ AllTrim( cToken ) +"; path=/gdc; secure; HttpOnly")
	aAdd( aHeader, "Accept: application/json")

	//-------------------------------------------------------------------
	// Estrutura para execução de graph.
	//-------------------------------------------------------------------
	cPostPar := '{'
	cPostPar += '	"execution": {'
	cPostPar += '		"executable": "'+ AllTrim( cGraph ) +'",'
	cPostPar += '		"params": {'
	cPostPar += '			"USER_PWD_SECURE_DI":"'+ cUserPwd +'", '
	cPostPar += '			"FILE_EXTENSION":"tar.gz", '
	cPostPar += '			"FILE_EXTENSION_PREFIX":"tgz" '
	cPostPar += '		}'
	cPostPar += '	}'
	cPostPar += '}'

	cExec := HttpPost( cURI, , cPostPar, TIMEOUT, aHeader, @cHeader)

	//-------------------------------------------------------------------
	// Verifica se execução ocorreu com sucesso.
	//-------------------------------------------------------------------
	If ( HttpGetStatus() == HTTP_CREATED ) .Or.;
	   ( HttpGetStatus() == HTTP_ACCEPTED ) .Or.;
	   ( HttpGetStatus() == HTTP_NO_CONTENT ) .Or.;
	   ( HttpGetStatus() >= HTTP_OK .And. HttpGetStatus() < HTTP_BAD_REQUEST )
		BIXSysOut("BIXExecGrf", STR0006, INFO) // "Iniciando Execucao do ETL."
		BIXSysOut("BIXExecGrf", "ProcessUri= "+ cURI, INFO)
		BIXSysOut("BIXExecGrf", "Graph= "+ cGraph, INFO)
		//-------------------------------------------------------------------
		// Mensagem a ser adicionadca no monitor de extração.
		//-------------------------------------------------------------------
		cMsg += STR0006 + LF
		cMsg += "ProcessUri= "+ cURI + LF
		cMsg += "Graph= "+ cGraph + LF
		//-------------------------------------------------------------------
		// Status da execução do Graph.
		//-------------------------------------------------------------------
		If BIXGrfStat( cExec )
			lOk := .T.
		EndIf
	Else
		BIXSysOut("BIXExecGrf", STR0007 + " (" + STR0003 + cValToChar( HttpGetStatus() ) + ")", ERROR) // "Erro ao tentar executar ETL." ### "Erro: "
		//-------------------------------------------------------------------
		// Mensagem a ser adicionadca no monitor de extração.
		//-------------------------------------------------------------------
		cMsg += STR0007 + LF
		cMsg += STR0003 + cValToChar( HttpGetStatus() ) + LF
	EndIf
Return lOk

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXGrfStat
Verifica se a execução do graph está concluída.

@param cJson String com o Json de resultado de status da execução do Graph.
@author  Helio Leal
@version P12
@since   18/12/2015
/*/
//-------------------------------------------------------------------
Function BIXGrfStat( cJson )
	Local cHeader		:= ""
	Local cStatus		:= ""
	Local cDetailURI	:= ""
	Local nLenJson 	:= 0
	Local nRetParser 	:= 0
	Local lRet 		:= .F.
	Local lOk			:= .F.
	Local aJsonfields	:= {}
	Local aHeader		:= {}
	Local oJHM 		:= Nil
	Local oJson 		:= Nil
	Local xGet 		:= Nil
	Local cGet 		:= Nil

	//-------------------------------------------------------------------
	// Cria o objeto para fazer o parser do Json
	//-------------------------------------------------------------------
	oJson := tJsonParser():New()
  	nLenJson := Len(cJson)
  	//-------------------------------------------------------------------
  	// Faz o Parser da mensagem JSon e extrai para Array (aJsonfields) e cria tambem um HashMap para os dados da mensagem (oJHM)
  	//-------------------------------------------------------------------
	lRet = oJson:Json_Hash(cJson, nLenJson, @aJsonfields, @nRetParser, @oJHM)

	If lRet
		//-------------------------------------------------------------------
		// Se nao for utilizar aJsonfields, libere o vetor
		//-------------------------------------------------------------------
		aJsonfields := {}
		//-------------------------------------------------------------------
		// Obtem o valor do campo 'detail' usando a chave.
		//-------------------------------------------------------------------
		cGet := "executionTask.links.detail"
		lRet := HMGet(oJHM, cGet, xGet)
		If lRet
			cDetailURI := xGet
			BIXSysOut("BIXExecGrf", STR0008 + cDetailURI, INFO) // "Recebendo Status de execucao do Graph na URI="
			//-------------------------------------------------------------------
			// Mensagem a ser adicionadca no monitor de extração.
			//-------------------------------------------------------------------
			cMsg += STR0008 + cDetailURI + LF
			//-------------------------------------------------------------------
			// Cabeçalho de requisição de execução de graph.
			//-------------------------------------------------------------------
			aAdd( aHeader, "Content-Type: application/json")
			aAdd( aHeader, "Cookie: GDCAuthTT="+ AllTrim( cToken ) +"; path=/gdc; secure; HttpOnly")
			aAdd( aHeader, "Accept: application/json")

			//-------------------------------------------------------------------
			// Loop que verifica o status da execução do Graph até que ele esteja ok ou com erro.
			//-------------------------------------------------------------------
			While !lOk
				cStatus := HttpGet( URL_ANALYTITCS + cDetailURI, , TIMEOUT, aHeader, @cHeader)
				If !Empty(cStatus)
					nLenJson := Len(cStatus)
					lRet = oJson:Json_Hash(cStatus, nLenJson, @aJsonfields, @nRetParser, @oJHM)
					If lRet
						aJsonfields := {}
						cGet := "executionDetail.status"
						lRet := HMGet(oJHM, cGet, xGet)
						If lRet
							If ( xGet != "RUNNING" ) .And. ( xGet != "QUEUED" )
								lOk := .T.
								If ( xGet == "ERROR" )
									//-------------------------------------------------------------------
									// Mensagem a ser adicionadca no monitor de extração.
									//-------------------------------------------------------------------
									cMsg += STR0015 + LF // "ETL Finalizado com erro."
									lRet := .F.
								EndIf								
							EndIf
						Else
							BIXSysOut("BIXGrfStat", STR0009 + cGet, ERROR) // "Erro ao obter: "
							lOk := .T.
						EndIf
					Else
						lOk := .T.
					EndIf
				Else
					//-------------------------------------------------------------------
					// Caso acabe a validade do token gerado, ele é renovado.
					//-------------------------------------------------------------------
					If ( HttpGetStatus() == HTTP_UNAUTHORIZED )
						cToken := BIXSetToken( cSST )
						aHeader := {}

						//-------------------------------------------------------------------
						// Cabeçalho de requisição de execução de graph. (Com novo Token)
						//-------------------------------------------------------------------
						aAdd( aHeader, "Content-Type: application/json")
						aAdd( aHeader, "Cookie: GDCAuthTT="+ AllTrim( cToken ) +"; path=/gdc; secure; HttpOnly")
						aAdd( aHeader, "Accept: application/json")
					Else
						lOk := .T.
					EndIf
				EndIf
				Sleep(30000)
			EndDo
		Else
			BIXSysOut("BIXGrfStat", STR0009 + cGet, ERROR) // "Erro ao obter: "
			//-------------------------------------------------------------------
			// Mensagem a ser adicionadca no monitor de extração.
			//-------------------------------------------------------------------
			cMsg += STR0009 + cGet + LF
		EndIf
	Else
		BIXSysOut("BIXGrfStat", STR0010, ERROR) // "Erro ao Parsear JSON."
		BIXSysOut("BIXGrfStat", STR0011 + AllTrim( Str(nLenJson)) + STR0012 + AllTrim(Str(nRetParser)), ERROR) // "Tamanho da Mensagem: " ### " bytes lidos: " 
		BIXSysOut("BIXGrfStat", STR0013 + SubStr(cJson, (nRetParser+1)), ERROR) // "Erro a partir: "
		//-------------------------------------------------------------------
		// Mensagem a ser adicionadca no monitor de extração.
		//-------------------------------------------------------------------
		cMsg += STR0010 + LF
		cMsg += STR0011 + AllTrim( Str(nLenJson)) + STR0012 + AllTrim(Str(nRetParser)) + LF
		cMsg += STR0013 + SubStr(cJson, (nRetParser+1)) + LF
	EndIf
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCheckProject
Verifica se o projeto que o usuário informou está correto.

@param cToken String com o token temporário gerado.
@author  Helio Leal
@version P12
@since   28/04/2016
/*/
//-------------------------------------------------------------------
Function BIXChkProject( cToken )
	Local cExec 		:= ""
	Local cPostPar	:= ""
	Local cHeader		:= ""
	Local cUserPwd	:= ""	
	Local cURI			:= URL_PROJECT
	Local nStatus		:= 0
 	Local lOk			:= .F.
 	Local aHeader		:= {}
 	Local oJson		:= Nil
 	Local nLenJson	:= 0
 	Local aJsonfields	:= {}
 	Local nRetParser	:= 0
	Local oJHM			:= Nil
	Local xGet			:= Nil
	Local cError		:= ""

	//-------------------------------------------------------------------
	// Concatena nome do usuário + a senha no formato aceito.
	//-------------------------------------------------------------------
	cUserPwd := cBIURLEncode(BIXAgntVal( 'HYM_USER' )) + ":" + cBIURLEncode(AllTrim( cBIUncripto( BIXAgntVal( 'HYM_PWD' ) ) ))

	//-------------------------------------------------------------------
	// Seta URL para verificar o project.
	//-------------------------------------------------------------------
	cURI += BIXAgntVal( 'HYM_PRJ' )

	//-------------------------------------------------------------------
	// Cabeçalho de requisição de execução de graph.
	//-------------------------------------------------------------------
	aAdd( aHeader, "Content-Type: application/json")
	aAdd( aHeader, "Cookie: GDCAuthTT="+ AllTrim( cToken ) +"; path=/gdc; secure; HttpOnly")
	aAdd( aHeader, "Accept: application/json")
	
	//-------------------------------------------------------------------
	// Verifica a existência do projeto informado.
	//-------------------------------------------------------------------	
	cExec := HttpGet( cURI, , TIMEOUT, aHeader, @cHeader)

	//-------------------------------------------------------------------
	// Cria o objeto para fazer o parser do Json
	//-------------------------------------------------------------------
	oJson := tJsonParser():New()
  	nLenJson := Len(cExec)

  	//-------------------------------------------------------------------
  	// Faz o Parser da mensagem JSon e extrai para Array (aJsonfields) e cria tambem um HashMap para os dados da mensagem (oJHM)
  	//-------------------------------------------------------------------
	lOk = oJson:Json_Hash(cExec, nLenJson, @aJsonfields, @nRetParser, @oJHM)

	If lOk
		//-------------------------------------------------------------------
		// Se nao for utilizar aJsonfields, libere o vetor
		//-------------------------------------------------------------------
		aJsonfields := {}
		//-------------------------------------------------------------------
		// Caso o usuário tenha achado erro o lOk deve ser falso pois foi encontrado erro.
		//-------------------------------------------------------------------
		cGet := "error.errorClass"
		lOk := !( HMGet(oJHM, cGet, xGet) )
	EndIf
Return lOk

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXChkProcess
Verifica se o process id que o usuário informou está correto.

@param cToken String com o token temporário gerado.
@author  Helio Leal
@version P12
@since   28/04/2016
/*/
//-------------------------------------------------------------------
Function BIXChkProcess( cToken )
	Local cExec 		:= ""
	Local cPostPar	:= ""
	Local cHeader		:= ""
	Local cUserPwd	:= ""	
	Local cURI			:= URL_PROJECT
	Local nStatus		:= 0
 	Local lOk			:= .F.
 	Local aHeader		:= {}
 	Local oJson		:= Nil
 	Local nLenJson	:= 0
 	Local aJsonfields	:= {}
 	Local nRetParser	:= 0
	Local oJHM			:= Nil
	Local xGet			:= Nil
	Local cError		:= ""

	//-------------------------------------------------------------------
	// Concatena nome do usuário + a senha no formato aceito.
	//-------------------------------------------------------------------
	cUserPwd := cBIURLEncode(BIXAgntVal( 'HYM_USER' )) + ":" + cBIURLEncode(AllTrim( cBIUncripto( BIXAgntVal( 'HYM_PWD' ) ) ))

	//-------------------------------------------------------------------
	// Seta URL para verificar o project.
	//-------------------------------------------------------------------
	cURI += BIXAgntVal( 'HYM_PRJ' )	
	cURI += "/dataload/processes/"
	cURI += BIXAgntVal( 'HYM_PRO' )

	//-------------------------------------------------------------------
	// Cabeçalho de requisição de execução de graph.
	//-------------------------------------------------------------------
	aAdd( aHeader, "Content-Type: application/json")
	aAdd( aHeader, "Cookie: GDCAuthTT="+ AllTrim( cToken ) +"; path=/gdc; secure; HttpOnly")
	aAdd( aHeader, "Accept: application/json")
	
	//-------------------------------------------------------------------
	// Verifica a existência do projeto informado.
	//-------------------------------------------------------------------	
	cExec := HttpGet( cURI, , TIMEOUT, aHeader, @cHeader)

	//-------------------------------------------------------------------
	// Cria o objeto para fazer o parser do Json
	//-------------------------------------------------------------------
	oJson := tJsonParser():New()
  	nLenJson := Len(cExec)

  	//-------------------------------------------------------------------
  	// Faz o Parser da mensagem JSon e extrai para Array (aJsonfields) e cria tambem um HashMap para os dados da mensagem (oJHM)
  	//-------------------------------------------------------------------
	lOk = oJson:Json_Hash(cExec, nLenJson, @aJsonfields, @nRetParser, @oJHM)

	If lOk
		//-------------------------------------------------------------------
		// Se nao for utilizar aJsonfields, libere o vetor
		//-------------------------------------------------------------------
		aJsonfields := {}
		//-------------------------------------------------------------------
		// Caso o usuário tenha achado erro o lOk deve ser falso pois foi encontrado erro.
		//-------------------------------------------------------------------
		cGet := "error.errorClass"
		lOk := !( HMGet(oJHM, cGet, xGet) )
	EndIf
Return lOk