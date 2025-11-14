#Include 'Protheus.ch'
#Include 'ISAMQry.ch'
#Include 'topconn.ch'

/*/{Protheus.doc} FWSmAccess
Objeto para execução do WS de licença do First

@author thiago.santos
@since 07/04/2014
@version 1.0

@param nProdID, character, ID do produto (7 - first, a definir - fjuri)
@param nUsers, numeric, variável de saída para quantidade de usuários

@return numeric, número de dias restantes
/*/
Main Function FWSmAccess(lShow, lOffline)
Local oLicense
Local nRet
Default lShow := .T.
Default lOffline := .F.
oLicense := SmLicencaSerie1():New(, .T., lOffline)
nRet     := oLicense:GetDias()

If lShow .And. nRet >= 0
	If oLicense:HasError()
		oLicense:ShowError()
	EndIf
	
	If oLicense:HasAvisos()
		oLicense:ShowAvisos()
	EndIf
EndIf

Return IIF(nRet == -4, nil, oLicense)

Function SmGetLicense(lDailyEval, lForceOnline)
Local lOffline       := .F.
Local oLicStatic
Local oLicense
Default lForceOnline := .F.

If !Empty(lDailyEval)
	If !lForceOnline
		lOffline := (Left(SmSysDate("system\libcontrol\lastlicense.dat"), 8) == DTOS(Date()))
	EndIf
	oLicense := SmLicencaSerie1():New(, .T., lOffline)
	If oLicense:GetDias() < 0
		SMTHROW TYPE "ERROR" ERROR oLicense:cMsgError
	EndIf
	oLicStatic := SmLicencaSerie1():New()
	SmRestBuff("LICENSE", oLicStatic)
Else
	oLicStatic := SmRestBuff("LICENSE")
	If oLicStatic == nil
		oLicStatic := SmLicencaSerie1():New()
		SmRestBuff("LICENSE", oLicStatic)
	EndIf
EndIf

Return oLicStatic

/*/{Protheus.doc} SmLicencaSerie1
Objeto para execução do WS de licença do First

@author thiago.santos
@since 07/04/2014
@version 1.0
/*/
CLASS SmLicencaSerie1

	DATA cURL 
	DATA cMsgError
	DATA lCanLogin
	DATA aAvisos
	DATA nProdID
	DATA nMaxUsers
	DATA nDias
	DATA aSrvInfo
	DATA PrivateKey
	DATA oRestClient
	DATA lHomolog
	DATA oJSON
	DATA oExt

	METHOD New(nProdID, lExecute, lOffline) CONSTRUCTOR
	//Métodos de uso interno, para execução do WS
	METHOD GetHDSerial()
	METHOD GetDBVersion()
	METHOD GetOS()
	METHOD GetHostName()
	METHOD GetVersion()
	METHOD GetPrdSerie()
	//-------------------
	//Execução do WS
	METHOD Execute()
	//-------------------
	//Métodos para leitura do resultado do WS
	METHOD CanLogin()
	METHOD HasError()
	METHOD ShowError(lFinal)
	METHOD HasAvisos()
	METHOD ShowAvisos()
	METHOD GetMaxUsers()
	METHOD GetDias()
	METHOD Contracts()
	METHOD GetMaxMobi()
	METHOD GlobalNeeded()
	METHOD Fly01Module()
	METHOD HasProduction()
	METHOD HasServiceOrder()
	METHOD GetCNPJ()
	METHOD Load()
	METHOD uMovMeCPF()
	METHOD RegTrack()
	METHOD HasCiaShop()
	METHOD AddModule()
	METHOD GetIntFil()
	METHOD Homolog()
ENDCLASS

/*/{Protheus.doc} New
Construtor

@author thiago.santos
@since 07/04/2014
@version 1.0

@param nProdID, character, id do produto. (7 se for First, a definir se for FirstJuri)
@param lExecute, boolean, se deve executar o WS na criação do objeto (padrão .F.)
/*/
METHOD New(nProdID, lExecute, lOffline) CLASS SmlicencaSerie1
	Local aAux
	Default nProdID := IIF(FWGetProduct() == "JURI"	, 9 ; //ID do first Juri
													, 7) //ID DO FIRST
	Default lExecute := .F.
	If !SmSafeExec("GetSrvInfo",, @aAux)
		Final("Necessário atualizar o binário! Por favor contate o suporte.")
		Return .F.
	EndIf
	self:nMaxUsers := 0
	self:aSrvInfo := aAux
	self:nProdID := nProdID
	If self:Homolog()
		//URL de homologação
		self:cURL := "http://licenciamentohomolog.serie1.com.br/"
	//URL de produção
	Else
		self:cURL := "http://licenciamento.serie1.com.br/"
	EndIf
	self:oRestClient := SmRestClient():New(self:cUrl,, 2) //REST de JSON
	self:oExt := SmGetExtSrv()
	self:PrivateKey := "t0tv551"
	self:aAvisos := {}
	If lExecute
		self:Execute(lOffline) //Já chama o WS
	Else
		self:Load()
	EndIf
Return

/*/{Protheus.doc} GetHDSerial
Retorna o número do serial onde está instalado o appserver
	
@author thiago.santos
@since 07/04/2014
@version 1.0

@return character, o número serial do hd
/*/
METHOD GetHDSerial() CLASS SmLicencaSerie1

Return self:oExt:GetHDSerial()

/*/{Protheus.doc} GetDBVersion
Obter a versão do banco de dados em execução, CTREE ou CTREESERVER, dependendo do tipo
	
@author thiago.santos
@since 07/04/2014
@version 1.0

@return character, o nome da plataforma de execução do Sistema (SO ou browser)
/*/
METHOD GetDBVersion() CLASS SmLicencaSerie1

Return self:oExt:GetDBVersion()

/*/{Protheus.doc} GetOS
Retorna o nome do Sistema Operacional onde o appserver está sendo executado
	
@author thiago.santos
@since 07/04/2014
@version 1.0

@return character, o nome da plataforma de execução do Sistema (SO ou browser)
/*/
METHOD GetOS() CLASS SmLicencaSerie1

Return self:oExt:GetOS()

/*/{Protheus.doc} GetHostName
Retorna o nome da máquina que está tentando logar ou apenas SaaS, caso o cliente for deste tipo
	
@author thiago.santos
@since 07/04/2014
@version 1.0

@return character, o nome da máquina que está tentando logar
/*/
METHOD GetHostName() CLASS SmLicencaSerie1

Return self:oExt:GetHostName()

/*/{Protheus.doc} GetVersion
Retorna a versão do produto
	
@author thiago.santos
@since 07/04/2014
@version 1.0

@return character, a versão do produto
/*/
METHOD GetVersion() CLASS SmLicencaSerie1

Return self:oExt:GetVersion()

/*/{Protheus.doc} GetPrdSerie
Retorna o número de série do produto
	
@author thiago.santos
@since 07/04/2014
@version 1.0

@return character, o número de série da instalação (nova licença), em branco se não conseguiu determinar
/*/
METHOD GetPrdSerie(cError, oLicense, lOffline) CLASS SmLicencaSerie1
Local cRet       := ""
Local cCNPJ      := self:GetCNPJ()
Local nPrdId
Local cAux
Local oJSON
Default lOffline := .T.

If FindFunction("SmRC4Crypt")
	cJSON := smSysGet("\system\libControl\serialkey.dat", .T.)
	If cJson != nil
		cRet := "xxx" //Existindo licença nova, não deve continuar pela antiga licença nunca
		//A serial ficará guardada no arquivo acima criptografada com uma chave que envolve o hd da máquina.
		//a alteração de hd exigirá um novo licenciamento pois tornará o arquivo ilegível
		If Empty(cCNPJ)
			cError := "Licença de ambiente inválida!"
		Else
			If SmJSON2Obj(cJSON, @oJSON, @cError)
				If oJSON[#"cnpj"] != cCNPJ
					cError := "Licença de ambiente recusada!"
				ElseIf Empty(cAux := oJSON[#"serial"])
					cError := "Chave serial não detectada!"
				ElseIf !VldProdId(Val(SubStr(cAux, 4, 2)), self) //Verifica se o código do produto está correto na serial
					cError := "Licença inválida para este produto!!"
				Else
					cRet := cAux //Após todas as validações, a serial é aceita e retornada
				EndIf
			Else
				cError := "Arquivo de licença inválido!"
			EndIf
		EndIf
	Else
		cRet := "trial"
		//Se cair aqui, não há licença nova e nem antiga, ou seja: nova instalação
		//É necessário criar um mecanismo para solicitar o CNPJ e a chave serial para o cliente, assim,
		//Analisar como o SaaS deverá se comportar. Possibilidades:
		//1 - Pedir cnpj e serial do mesmo jeito que é no local
		//2 - O método de ws já criar isso
		If !lOffline .And. ValType(oLicense := GetCNPJSer(self)) == "O"
			cRet := oLicense[#"serial"]
		EndIf 
	EndIf
Else
	cError := "RC4Crypt não presente no binário atual. Não é possível utilizar a nova licença"
Endif

If !Empty(cError)
	smSysSet("/system/newlicense.log", cError)
EndIf

Return cRet //Exemplo de serial válida: "1330726942"

/*/{Protheus.doc} Execute
Executa o WS de licença do Série 1
	
@author thiago.santos
@since 07/04/2014
@version 1.0

@param lOffline, boolean, determina se a validação deverá ser feita exclusivamente offline
/*/
METHOD Execute(lOffline) CLASS SmLicencaSerie1
Local uRet

If lOffline .Or. GetRemoteType() == -1
	uRet := Execute(self, lOffline)
Else
	uRet := SmMSGRun(, {|| Execute(self, lOffline) }, "Verificando licença...")
EndIf

Return uRet

Static Function Execute(self, lOffLine)
Local cError
Local cParams    := ""
Local oLicense
Local cPrdSerie  := self:GetPrdSerie(@cError, @oLicense, lOffline)
Local nTries     := 0 //Para tentar a offline se houver erro na requisição
Local aAux
Local nAux
Local oObject
Local cJSON
Local cJSON0
Local cHeader
Local cAux
Local oKey
Local oCiaShop
Local aCiashop
Local cUrlCShop
Local cDepId
Default lOffline := .F.

If cPrdSerie == "xxx" //Se há licença nova e houve erro na obtenção da mesma
	self:cMsgError := cError
	self:nDias := -6
ElseIf cPrdSerie == "trial"
	self:nDias := -4
	IF lOffLine
		WriteCompInfo("Company"  ,"TRIAL")
	Else
		Connect()
		If FVerTrial()
			WriteCompInfo("Company"  ,"TRIAL")
		EndIf
	EndIf
ElseIf !Empty(cPrdSerie)
	If !lOffline
		oObject := self:oExt:GetActvKey(self:cUrl, self:nProdId, cPrdSerie, @cError, @cJSON0)
	EndIf
	If Empty(cJSON0) .and. smSysFind("\system\libControl\lastlicense.dat") //Obter última resposta recebida, caso exista
		nTries++ //A primeira tentativa já vai ser offline
	ElseIf ValType(cError) = "A"
		cError := SmIsNull(DecodeUTF8(cError[2]), cError[2]) //Pega a mensagem de erro do post
	EndIf

	While nTries < 2
		nTries++
		If nTries == 2 //Licença offline. Última chance
			cJSON0 := smSysGet("\system\libControl\lastlicense.dat")
			If cJSON0 != nil
				If !SmJSON2Obj(cJSON0, @oObject, @cError)
					If Empty(cError)
						cError := "Falha na leitura da licença"
					EndIf
					self:nDias := -1
					self:cMsgError := cError
					//Se é a segunda tentativa, está usando lastlicense.
					//Neste caso, é necessário apagar a licença baixada, porque ela é inválida
					FErase("/system/lib/lastlicense.dat")
				EndIf
				self:cMsgError := ""
			EndIf
		EndIf
		If Empty(cError) .And. ValType(oObject) == "O"
			If ValType(oObject[#"Error"]) != "O"
				//Há alguma coisa errada com o arquivo. Pode ser algum bug devido à conversão para
				//o licenciamento utilizando o serviço local. Devido a isso,
				//é necessário tentar novamente
				If nTries == 2
					self:nDias := -1
					self:cMsgError := "Erro de licença inválida!"
					//Se é a segunda tentativa, está usando lastlicense.
					//Neste caso, é necessário apagar a licença baixada, porque ela é inválida
					FErase("/system/lib/lastlicense.dat")
				EndIf
				cJSON0 := ""
				Loop
			EndIf
			If oObject[#"Error", "HasError"]
				If !Empty(oObject[#"Error", "ErrorMessage"])
					self:cMsgError := SmIsNull(DecodeUTF8(oObject[#"Error", "ErrorMessage"]), oObject[#"Error", "ErrorMessage"])
				EndIf
			EndIf
			If !(self:lCanLogin := oObject[#"Error", "CanLogin"]) //Se não puder logar
				self:nDias := -5
			ElseIf IsNull(cJSON := oObject[#"Key"])
				self:cMsgError := "Erro de licença: resposta inválida!"
				self:nDias := -1
				cJSON0 := ""
				If nTries == 1
					//Chave nula pode ser erro na requisição. É necessário tentar de novo com a offline
					Loop
				EndIf
			Else
				oKey := self:oExt:DecryptKey(cJSON, @cError)
				If ValType(oKey) != "O"
					If ValType(cError) = "A"
						cError := SmIsNull(DecodeUTF8(cError[2]), cError[2])
					EndIf
					self:cMsgError := "Erro de licença: resposta inválida! "+cError //Erro do Get
					self:nDias := -1
				Else
					self:oJSON := oKey
					If oKey[#"Error", "HasError"]
						self:cMsgError := SmIsNull(DecodeUTF8(oKey[#"Error", "ErrorMessage"]), oKey[#"Error", "ErrorMessage"])
					EndIf
					If !(self:lCanLogin := oKey[#"Error", "CanLogin"]) //Se não puder logar
						self:nDias := -5
					Else
						self:nDias := oKey[#"FimVigencia"][1] - oKey[#"CurrentDate"][1] + 1
						nAux := aScan(oKey[#"Restricoes"], {|oItem| oItem[#"Entidade"] == "UsuariosSimultaneos" })
						If nAux == 0
							self:nMaxUsers := 1
						else
							self:nMaxUsers := oKey[#"Restricoes"][nAux][#"QuantidadeMaxima"]
						EndIf
						//Transforma os avisos em um array para posterior utilização
						self:aAvisos := XSELECT #({pTab1[#"Codigo"], SmIsNull(DecodeUTF8(pTab1[#"Texto"]), pTab1[#"Texto"])}) ;
											FROM (ARR oKey[#"Avisos"])
					Endif
				EndIf
			EndIf
		Else
			self:cMsgError := "Erro na leitura da licença: " + cValToChar(cError)
			self:nDias := -3
			cJSON0 := ""
			If nTries == 1
				//Se o retorno não puder ser parseado, tentar chave offline
				Loop
			EndIf
		EndIf
		Exit //As chances para nova tentativas não existem se chegar aqui
	EndDo
	If self:nDias < 0
		smSysSet("/system/newlicense.log", iif(!empty(self:cMsgError), self:cMsgError, "Erro indeterminado (2)"))
	EndIf
Else
	self:nDias := -4 //-4 Significa que a validação antiga deverá ser usada
EndIf

If !lOffline
	If ValType(cJSON0) == "C" .And. !Empty(cJSON0)
		smSysSet("\system\libControl\lastlicense.dat", cJSON0)
	Endif
	self:oExt:Sync()
EndIf

//Se oLicense estiver preenchido, então os dados da licença foram colhidos neste momento.
//Os dados só serão gravados para arquivo se a validação foi bem sucedida, para dar a chance
//ao usuário de inserir os dados novamente
If self:nDias >= 0 .aND. ValType(oLicense) == "O"
	SmCreateLic(oLicense)
EndIf

If self:nDias >= 0
	If !lOffLine .And. self:HasCiaShop(, .T.)
		If !self:HasCiaShop()
			oCiaShop := SmGetCiaShop()
			aCiashop := oCiaShop:GetToken()
			If !Empty(aCiashop)
				cUrlCShop := aCiashop[#"url"]
				//cUrlCShop := SubStr(cUrlCShop, 1, at(".", curlCShop) - 1)
				SmTokenCShop(aCiashop[#"accessToken"],, cUrlCShop)
				oCiaShop := SmGetCiaShop()
				//Chamar o GetDepartmentList (o get deverá ser por departamentos não blocked)
				aRet := oCiaShop:GetDepList(@cError)
				If Empty(cError)
					//Se o retorno for vazio, chamar PostDepartment
					If !Empty(aRet)
						//Se o retorno do getdepartmentlist não for vazio, pegar o id do primeiro departamento e gravar em cdepid
						cDepId := aRet[1][#"id"]
					Else
						aRet := oCiaShop:PostDep(@cError)
						If !Empty(cError)
							cDepId := aRet[#"id"]
						EndIf
						
					EndIf
				EndIf
				//Verificar se precisa garantir que outras entidades existam (exemplo: installments)
				//Caso seja necessário, a lógica é a mesma: get list, post e passar o id para a função tokencshop
				//E, claro, alterar a função tokencshop para guardar estes dados dentro do json com as informações de integração
				If !Empty(cDepId)
					SmTokenCShop(aCiashop[#"accessToken"], cDepid)
				EndIf
			EndIf
		EndIf
	EndIf
EndIf

Return (self:nDias >= 0)

/*/{Protheus.doc} CanLogin
Determina se o login é permitido, segundo as regras do WS.
Veja que ainda pode haver algum bloqueio devido a limite de usuários logados, já que o WS
apenas retorna o limite, mas não trata quantos estão logados no momento
	
@author thiago.santos
@since 07/04/2014
@version 1.0

@return boolean, verdadeiro se o login for permitido pelo WS, falso caso contrário
/*/
METHOD CanLogin() CLASS SmLicencaSerie1

Return self:lCanLogin

/*/{Protheus.doc} HasError
Determina se há erro a exibir
	
@author thiago.santos
@since 07/04/2014
@version 1.0

@return boolean, verdadeiro se há erro, falso caso contrário
/*/
METHOD HasError() CLASS SmLicencaSerie1

Return !Empty(self:cMsgError)

/*/{Protheus.doc} ShowError
Exibe o erro retornado pelo WS, caso exista
	
@author thiago.santos
@since 07/04/2014
@version 1.0

@return character, a mensagem de erro exibida
/*/
METHOD ShowError(lFinal) CLASS SmLicencaSerie1
	Default lFinal := .F.
	
	If self:HasError()
		If lFinal
			If self:nDias == -1 ;
				.Or. self:nDias == -2 ;
				.Or. self:nDias == -3 ;
				.Or. self:nDias == -4 ;
				.Or. self:nDias == -6
				//
				Final(self:cMsgError)
			Else
				Alert(self:cMsgError)
				self:Contracts()
				Final("O Sistema será encerrado")
			EndIf
		Else
			Alert(self:cMsgError)
		EndIf
	EndIf

Return self:cMsgError

/*/{Protheus.doc} HasAvisos
Determina se há avisos a exibir
	
@author thiago.santos
@since 07/04/2014
@version 1.0

@return boolean, verdadeiro se há avisos a exibir, falso caso contrário 
/*/
METHOD HasAvisos() CLASS SmLicencaSerie1
Local lHasMsg		:= .T. //Exibir msg
Local aParam := {}
Local oJson := Array(#)
Local cJson
Local nX
Local cError

oJson[#"CodErro"] := Array(#)
oJson[#"Data"] := Array(#)

cJson:= smSysGet("hasavisos.json")
If cJson != nil //Se tiver o arquivo fazer a leitura
	If SmJson2Obj(cJSON, @oJson, @cError)
		For nX := 1 To Len(oJson) 	//para ler varios cods	
			cData := oJson[nX][#"Data"]
			If HasCod(oJson[nX][#"CodErro"], self:aAvisos) .And. (cData[1] + 2) > dDataBase() 
				lHasMsg := .F.
			EndIf		
		Next	
		If lHasMsg //Se não for mais válido o txt
			FErase("hasavisos.json")		
		Endif
	EndIf
Else	
	
	If (0 < self:nDias .And. self:nDias <= 30) .Or. Len(self:aAvisos) > 0
		//Criando o arquivo
		For nX := 1 To Len(self:aAvisos)				
			oJson[#"CodErro"] := self:aAvisos[nX][1]
			oJson[#"Data"] := Date()	
			Aadd(aParam, oJson)					
		Next
		
		If Len(self:aAvisos) > 0				
			smSysSet("hasavisos.json", SmObj2JSON(aParam))
		EndIf
		
	EndIf
EndIf

//Exibir a msg somente para grupo de adm
If !IsAdmin(cUsuario())
	lHasMsg := .F.
EndIf

Return (0 < self:nDias .And. self:nDias <= 30) .Or. Len(self:aAvisos) > 0 .And. lHasMsg

Static Function HasCod(nCodigo, aArray)
Local lRet := .F.
Local nX

For nX := 1 To Len(aArray)
	If aArray[nX][1] == nCodigo
		lRet := .T.
	EndIf
Next

Return lRet

Static Function HasCodJson(nCodigo, oJson)
Local lRet := .F.
Local nX

For nX := 1 To Len(oJson[#"Codigo"])
	If nCodigo == oJson[#"Codigo"]
		lRet := .T.
	EndIf
Next

Return lRet

/*/{Protheus.doc} ShowAvisos
Exibe os avisos recebidos pelo WS

@author thiago.santos
@since 07/04/2014
@version 1.0

@param nAviso, numeric, Número do aviso a exibir, zero se deve exibir todos (padrão 0)
@param lShow, boolean, Se deve exibir uma tela com o aviso ou apenas retornar o texto (padrão .T.)

@return boolean, os avisos
/*/
METHOD ShowAvisos(nAviso, lShow) CLASS SmLicencaSerie1
Local cAviso     := ""
Default nAviso   := 0
Default lShow     := .T.

If nAviso == 0
	cAviso := XSELECT #CONC(pTab1[2]+CRLF) FROM (ARR self:aAvisos)
	//Aviso de expiração. Sempre é exibido quando falta 30 dias ou menos para vencer
	If (0 < self:nDias .And. self:nDias <= 30)
		cAviso += SmMsgExpire(self:nDias)
	EndIf
ElseIf Len(self:aAvisos) >= nAviso
	cAviso := self:aAvisos[nAviso]
EndIf

If lShow .And. !Empty(cAviso)
	Aviso("Avisos", cAviso,{"Ok"})
EndIf

Return cAviso

/*/{Protheus.doc} GetMaxUsers
Retorna o número máximos de usuários simultâneos permitidos
	
@author thiago.santos
@since 07/04/2014
@version 1.0

@return numérico, número máximo de usuários
/*/
METHOD GetMaxUsers() CLASS SmLicencaSerie1

Return IIF(ValType(self:nMaxUsers) == "N" .And. self:nMaxUsers > 0, self:nMaxUsers, 0)

/*/{Protheus.doc} GetDias
Obtém o número de dias retornados pela licença
	
@author thiago.santos
@since 07/04/2014
@version 1.0

@return numeric, número de dias
/*/
METHOD GetDias() CLASS SmLicencaSerie1

Return self:nDias

METHOD Contracts() CLASS SmLicencaSerie1
Local oPanel     := SmPanelUtil():New(FWMarca() + " - Manufatura e Serviço: Contratos e boletos")
Local cPrdSerie  := self:GetPrdSerie()
Local cUrl1      := self:curl+"Financeiro/ConsultaTitulos?produtoId=" + cValtoChar(self:nProdId) ;
							+ "&numeroSerie=" + cPrdSerie
Local cUrl2      := self:curl+"Financeiro/ConsultaContratos?produtoId=" + cValtoChar(self:nProdId) ;
							+ "&numeroSerie=" + cPrdSerie
Local aButtons   := {}
Local oBrw
oPanel:lPixel := .T.
oPanel:nEspacoW := 0 //Sem margem
oPanel:nEspacoH := 0 //Sem margem
oPanel:AddLayerC("MENU", 15)
oPanel:AddLayerC("BODY", 85)
oPanel:AddLayerL("BROWSE", 97, "BODY")
oPanel:AddLayerL("BUTTONS", 10, "BODY")

aAdd(aButtons,{"TITULOS", "Títulos", "pedido.png"}) //"Títulos"
aAdd(aButtons,{"CONTRATOS", "Contratos", "cliente.png"}) //"Contratos"

oTRACKMENU := oPanel:AddTTrackMenu("MENU", "MENU", aButtons, {|o, cID| MenuContr(oBrw, cID, cUrl1, cUrl2) })
oBrw := oPanel:addIBrowse("IBROWSE", "BROWSE", cUrl1)
oPanel:AddButton("BTNSAIR", "BUTTONS",, (oPanel:GetPanel("BUTTONS"):nWidth/2)  - 50, "Sair",, {|| oPanel:Close() }, 40, 20)
oPanel:Activate()

Return 

METHOD GetMaxMobi(cXFilial) CLASS SmLicencaSerie1
Local aModulos := IIF(ValType(self:oJSON) == "O", self:oJSON[#"Modulos"], {})
Local cMobCod  := _mobi(self)
Local oRestri  := SmArrPesq(aModulos, {|oLine| oLine[#"Codigo"] == cMobCod})
Local aFil
Local nRet     := 0

If ValType(oRestri) == "O"
	oRestri := SmArrPesq(oRestri[#"Restricoes"], {|oLine| oLine[#"Entidade"] == "CPFMobilidade"})
	
	If ValType(oRestri) == "O"
		nRet := oRestri[#"QuantidadeMaxima"]
		If nRet > 0
			aFil := SmuMovFil()
			Default cXFilial := cFilAnt
			cXFilial := Alltrim(cXFilial)
			If cXFilial != Left(aFil[#"empresa"] + aFil[#"filial"], Len(cXFilial))
				nRet := 0 //Amarrar umov.me sempre à mesma filial
			EndIf
		EndIf
	EndIf
Endif

Return nRet

/*/{Protheus.doc} GlobalNeeded

Determina a necessidade mínima para o ambiente da configuração de variáveis globais.
O mínimo é todas as variaveis estarem como 2 (não). No entanto, de acordo com o tipo do produto
e com o estado atual dos cadastro, alguma variável obrigatoriamente precisará ser 1 (Sim)
para garantir a consistência do Sistem

@return object, Um objeto json com o detalhamento das necessidade mínima das variáveis globais

@author thiago.santos
@since 26/10/2016
@version 1.0
/*/
METHOD GlobalNeeded() CLASS SmLicencaSerie1
Local aRet := Array(#)
Local nSelect

aRet[#"stockControl"] := "2"
aRet[#"warehouseControl"] := "2"
aRet[#"batchControl"] := "2"

If self:nProdId != 18 ;//Se não for Fly01
	.Or. self:Fly01Module({"APP GESTÃO"})
	//
	aRet[#"stockControl"] := "1"
	aRet[#"warehouseControl"] := "1"
	aRet[#"batchControl"] := "1"
EndIf

#IFDEF TOP
	//Checa se há uso de lote ou outros armazéns ou saldos movidos
	If aRet[#"stockControl"] != "1" .Or. aRet[#"batchControl"] != "1" .Or. aRet[#"warehouseControl"] != "1"
		nSelect := Select()
		SmSQLExec("SELECT (SELECT TOP 1 1 QUANT FROM SB2 WHERE " + SmSubRegFil("SB2", cEmpAnt) ;
						+ " and (B2_QATU != 0 or B2_QFIM != 0 or B2_SALSC != 0 or B2_SALPC != 0 or B2_SALOPE != 0 " ;
						+ 	"or B2_SALOPS != 0 or B2_SALPV != 0 or B2_QTER != 0 or B2_QTNP != 0 or B2_QNPT != 0 or B2_SALOS != 0)) QUANT" ;
				+	",(SELECT TOP 1 B1_RASTRO FROM SB1 WHERE " + SmSubRegFil("SB1", cEmpAnt) + " and B1_RASTRO = 'L') LOTE";
				+	",(SELECT TOP 1 AG_LOCAL FROM SAG WHERE " + SmSubRegFil("SAG", cEmpAnt) + " and NOT AG_LOCAL IN ('01', 'CQ')) ARMAZEM";
			)
		If SmHasResult()
			If !Empty(QUANT)
				aRet[#"stockControl"] := "1"
			EndIf
			If !Empty(LOTE)
				aRet[#"batchControl"] := "1"
			EndIf
			If !Empty(ARMAZEM)
				aRet[#"warehouseControl"] := "1"
			EndIf
		EndIf
		dbCloseArea()
		dbSelectArea(nSelect)
	EndIf
#ENDIF

Return aRet

Static aModIds
Static Function ModulesIds()
If Empty(aModIds)
aModIds := {;
	 {"1",	"APP GESTÃO"};
	,{"2",	"APP TABLET VAREJO"};
	,{"3",	"APP PDV MÓVEL"};
	,{"4",	"APP PDV PAF-ECF"};
	,{"5",	"APP E-COMMERCE CIASHOP"};
	,{"6",	"APP FINANCEIRO"};
	,{"7",	"APP CADASTRO CLIENTE"};
	,{"8",	"APP LISTAGEM CLIENTE"};
	,{"9",	"APP BEMACASH"};
	,{"10",	"APP SAÚDE"};
	,{"11",	"APP BEMACASH STAGE"};
	,{"12",	"APP BEMACASH UAT"};
	,{"13",	"APP PEDIDO"};
	,{"14",	"APP FATURAMENTO"};
	,{"15",	"APP COMPRAS"};
	,{"16",	"APP ESTOQUE"};
}
EndIf

Return aModIds

METHOD Fly01Module(aModules) CLASS SmLicencaSerie1
Local aModulos := IIF(ValType(self:oJSON) == "O", self:oJSON[#"Modulos"], {})
Local aModulesIds := ModulesIds()
Local aCods := Array(Len(aModules))
Local cAux
Local lRet

//Trocando descrição por ID
aEval(aModules, {|c, n| aCods[n] := SmArrPesq(aModulesIds, 2, c, 1)})
lRet := (aScan(aModulos, {|oLine| cAux := oLine[#"Codigo"], aScan(aCods, {|c| c == cAux}) > 0}) > 0)
aSize(aCods, 0)
 
Return lRet

Static Function _mobi(self)

Return IIF(self:nProdId == 18, "0", "5") //Não há mobilidade no Fly01

METHOD HasProduction() CLASS SmLicencaSerie1
Local lRet    := (self:nProdId == 7 .Or. self:nProdId == 18)

Return lRet

METHOD HasServiceOrder() CLASS SmLicencaSerie1
Local lRet    := (self:nProdId == 7 .Or. self:nProdId == 18)

Return lRet

METHOD HasCiaShop(cError, lIgnoreToken, lOnlyEmp) CLASS SmLicencaSerie1
Local aModulos := IIF(ValType(self:oJSON) == "O", self:oJSON[#"Modulos"], {})
Local cShopCode := _cshop(self)
Local oRestri  := SmArrPesq(aModulos, {|oLine| oLine[#"Codigo"] == cShopCode})
Local lRet     := (ValType(oRestri) == "O")
Local oErr
Local aFil
Local oToken
Default lIgnoreToken := .F.

If lRet
	aFil := SmCShopFil()
	If Empty(lOnlyEmp)
		lRet := (cFilAnt == aFil[#"empresa"] + aFil[#"filial"])
	Else
		lRet := (cEmpAnt == aFil[#"empresa"])
	EndIf
	If !lRet
		cError := "Este módulo só pode ser acessado pela empresa " ;
			+ aFil[#"empresa"] + ", filial " + aFil[#"filial"] ;
			+ ". Caso necessite alterar esta configuração, contate o suporte"
	EndIf
Else
	cError := "Módulo ainda não ativo no Sistema. Contate o setor comercial"
EndIf
//Tentando obter token
If lRet .And. !lIgnoreToken
	TRY
		oToken := SmTokenCShop()
		lRet := !Empty(oToken) .And. !Empty(oToken[#"token"]) .And. !Empty(oToken[#"departmentId"])
		If !lRet
			cError := "Módulo ainda não ativo no Sistema. Necessário executar a rotina para solicitação de Token"
		EndIf
	CATCH TO oErr
		cError := SmTrtMsgErr(oErr)
		lRet := .F.
	ENDTRY
EndIf

If !lRet .And. GetRemoteType() == -1
	ConOut("[FWSMACCESS] " + cError)
EndIf

Return lRet

Static Function _cshop(self)

Return IIF(self:nProdId == 18, "5", "1")

METHOD GetIntFil(cId) CLASS SmLicencaSerie1
Local oInfo
Local cRet
Local aId := StrToKArr(cId, ";")


If Upper(aId[1]) == "FLY01"
	If Len(aId) > 1
		cRet := aId[2]
	EndIf
	If Empty(cRet)
		oInfo := SmCShopFil()
		cRet := oInfo[#"empresa"] + oInfo[#"filial"]
		oInfo:Finalize()
	EndIf
EndIf

Return cRet

/*/{Protheus.doc} Homolog
Retorna se a licença é ou não de homologação

@author thiago.santos
@since 25/05/2016
@version 1.0
		
@return boolean, se a licença é ou não de homologação
/*/
METHOD Homolog() CLASS SmLicencaSerie1
Default self:lHomolog := (Upper(MyGetSrvPString("DEBUG", "FALSE")) == "TRUE")

Return self:lHomolog

METHOD GetCNPJ() CLASS SmLicencaSerie1
Local cFilCNPJ := SmRestBuff("M0_CNPJ")
Local nTries := 3

If Empty(cFilCNPJ)
	cFilCNPJ := GetSmlString("M0_CNPJ", "")
	While Empty(cFilCNPJ) .And. nTries > 0
		Sleep(0.1)
		cFilCNPJ := GetSmlString("M0_CNPJ", "")
		nTries--
	End
	SmRestBuff("M0_CNPJ", cFilCNPJ)
EndIf

Return cFilCNPJ

METHOD Load() CLASS SmLicencaSerie1

Return self:Execute(.T.)

METHOD uMovMeCPF(aCPFs) CLASS SmLicencaSerie1
Local cPrdSerie  := self:GetPrdSerie()
Local aPost      := Array(#)
Local lRet       := .F.
Local aError
Local oRet

If cPrdSerie != "xxx" .And. cPrdSerie != "trial"
	aPost[#"ModuloCode"] := "5"
	aPost[#"EntidadeRestricao"] := "CPFMobilidade"
	aPost[#"Detalhes"] := aCPFs
	If !Empty(oRet := self:oExt:ModDetalhe(self:cUrl, self:nProdId, cPrdSerie, Alltrim(cUsuario()), aPost, @aError))
		lRet := !oRet[#"hasError"]
		If !lRet
			If !Empty(oRet[#"errorMessage"])
				self:cMsgError := SmIsNull(DecodeUTF8(oRet[#"errorMessage"]), oRet[#"errorMessage"])
			Else
				lRet := .T.
			EndIf
		EndIf
	Else
		self:cMsgError := aError[2] 
	EndIf
EndIf

Return lRet


METHOD RegTrack(cModulo, cRotina, cError) CLASS SmLicencaSerie1
Local cPrdSerie := self:GetPrdSerie()

If !Empty(cPrdSerie) .And. cPrdSerie != "xxx" .And. cPrdSerie != "trial"
	self:oExt:RegTrack(self:cUrl, self:nProdId, cPrdSerie, cModulo, cRotina, Alltrim(cUsuario()), @cError)
EndIf

Return

Static Function MenuContr(oBrw, cID, cUrl1, cUrl2)

If cID == "CONTRATOS"
	oBrw:Navigate(cUrl2)
Else
	oBrw:Navigate(cUrl1)
EndIf

Return

/*/{Protheus.doc} SmProdDesc
Retorna o nome do produto
	
@author thiago.santos
@since 08/05/2014
@version 1.0

@return character, O nome do produto
/*/
Function SmProdDesc()

Return IIf(FWGetProduct() == "JURI", "Jurídico", "Manufatura e Serviço")

/*/{Protheus.doc} SmMsgExpire
Retorna a mensagem de expiração do Sistema
	
@author thiago.santos
@since 08/05/2014
@version 1.0

@param nDias, numeric, número de dias que faltam para a expiração

@return character, a mensagem de expiração do Sistema
/*/
Static Function SmMsgExpire(nDias)
Local cRet := "O prazo para a utilização do produto "
//TODO: Rever mensagem
cRet += SmProdDesc()

cRet += " vai expirar em " + cValtoChar(nDias) + " dias."

cRet += " Favor entrar em contato com o nossa Central de Serviços TOTVS - CST pelo portal http://suporte.totvs.com"

Return cRet

Function SmCreateLic(xCNPJ, cChave)
	Local oChave
	Local lRet
	If GetRemoteType() == -1
		ConOut("Criando licença...")
	EndIf
	If ValType(xCNPJ) == "U"
		WriteCompInfo("Company"  , "TRIAL")
		lRet := .F.
		If GetRemoteType() == -1
			ConOut("Chamada inválida para gravação do serialkey!")
		EndIf
	Else
		If ValType(xCNPJ) == "O"
			oChave := xCNPJ
		Else
			oChave := Array(#)
			oChave[#"cnpj"] := xCNPJ
			oChave[#"serial"] := cChave
			oChave[#"razao"] := GetSmlString("Company", "Company")
		EndIf
		WriteCompInfo("Company"  , oChave[#"razao"])
		WriteSmlString("M0_CNPJ", oChave[#"cnpj"])
		smSysSet("\system\libControl\serialkey.dat", SmObj2JSON(oChave), .T.)
		lRet := .T.
		If GetRemoteType() == -1
			ConOut("SerialKey Gravado com sucesso!")
		EndIf
	EndIf
Return lRet

/*/{Protheus.doc} GetCNPJSer
Solicita CNPJ, Número de Série e razão social do usuário (para primeira execução do Sistema)
	
@author thiago.santos
@since 08/05/2014
@version 1.0

@param nProdID, numeric, ID do produto

@return character, a mensagem de expiração do Sistema
/*/
Function GetCNPJSer(self)
Local oPanel     := SmPanelUtil():New(FWMarca() + " - Manufatura e Serviço",,, {0, 0, 320, 480})
Local cText      := "Obrigado por escolher nosso Sistema! Por favor, informe os dados da sua empresa e o número de série fornecido na venda."
Local oHM        := Array(#)
Local oCSS       := Array(#)
Local lRet
oHM[#"cnpj"]     := Space(14)
oHM[#"razao"]   := Space(100)
oHM[#"serial"]   := Space(20)

oPanel:lPixel := .T.
oPanel:AddLayerC("LOGO", 20)
oPanel:AddLayerC("INFO", 80)
oPanel:AddLayerL("DADOS", 80, "INFO")
oPanel:AddLayerL("BOTOES", 20, "INFO")

oPaint := oPanel:AddPaintPanel("LOGOjpg","LOGO",,{"id=1;type=1;left=0;top=0;width=300;height=400;pen-width=0;"+;
		                "gradient=1,0,0,0,0,0.0,#CEDFEB;is-container=1;can-move=0;can-mark=0",;
		                "id=2;type=8;top=0;pen-width=0;"+;
		                "image-file=rpo:LOGO_TOTVS.PNG;can-move=0;can-mark=0"})


oPanel:addSay("EXPL", "DADOS",,, "100%", "30%", cText)
oPanel:addSay("LBLCNPJ", "DADOS",,,,, "Razão:")
oPanel:addGet("GETCNPJ", "DADOS",,, 130, 10, SmHMGetSet(oHM, "razao"))
oPanel:BreakLine("DADOS")
oPanel:addSay("LBLCNPJ", "DADOS",,,,, "CNPJ:")
oPanel:addGet("GETCNPJ", "DADOS",,, 100, 10, SmHMGetSet(oHM, "cnpj"), "@R 99.999.999/9999-99")
oPanel:BreakLine("DADOS")
oPanel:addSay("LBLSERIAL", "DADOS",,,,, "SERIAL:")
oPanel:addGet("GETSERIAL", "DADOS",,, 100, 10, SmHMGetSet(oHM, "serial"))

oPanel:AddButton("BTNCONFIRMA", "BOTOES",,, "Confirmar",, {|| IIF(VldConfirma(oHM, self), (lRet := .T., oPanel:Close()),) }, "30%", "100%")
oPanel:AddButton("BTNTRIAL", "BOTOES",,, "Continuar na versão trial",, {|| IIF(MsgYesNo("Tem certeza que deseja continuar com a versão de avaliação?"), (lRet := .F., oPanel:Close()),)}, "50%", "100%")

oPanel:Activate()
oPanel:Destroy()

If lRet
	oHM[#"cnpj"] := Alltrim(oHM[#"cnpj"])
	oHM[#"serial"] := Alltrim(oHM[#"serial"])
Else
	oHM := nil
EndIf

Return oHM

/*/{Protheus.doc} VldConfirma
Função executada ao clicar em confirmar na tela de inserção de licença
	
@author thiago.santos
@since 08/05/2014
@version 1.0

@param oHM, object, Hashmap com os campos fornecidos na tela
@param self, object, objeto de licença

@return boolean, se os dados são válidos ou não
/*/
Static Function VldConfirma(oHM, self)
Local lRet       := .T.
Local cAux

If  Empty(oHM[#"razao"])
	HELP(2,"RAZAO", "A razão social não foi informada!", "Informe a Razão social de sua empresa")
	lRet := .F.
ElseIf  Empty(oHM[#"cnpj"])
	HELP(2,"CGC", "O CNPJ não foi informado!", "Informe o CNPJ de sua empresa")
	lRet := .F.
ElseIf  lRet := cgc(oHM[#"cnpj"],"", .T.)
	If Empty(cAux := oHM[#"serial"])
		HELP(2,"Serial", "O número serial não foi informado!", "Informe o número serial disponibilizado pela equipe de vendas")
		lRet := .F.
	ElseIf !VldProdId(Val(SubStr(cAux, 4, 2)), self) //Verifica se o código do produto está correto na serial
		HELP(2,"Serial", "Licença inválida para este produto!!", "Verifique o número digitado")
		lRet := .F. 
	EndIf
EndIf

Return lRet

Static Function SmIsNull(uValue, uDefault)

Return IIF(ValType(uValue) == "U", uDefault, uValue)

Function FWSmTrack(aRet)
Local aMenu := GetMainMenu()
Local oLic := SmGetLicense()
Local cFName := FunName()
Local cDescription := ""
Local nI
Default aRet := {}

cError := ""

If Len(aRet) == 0
	nI := FindInChild(aMenu, cFName, @cDescription)
	If nI == 0
		//É necessário tratar opções do menu que não é o FIRST que define
		If cFName == "SLIB130"
			aAdd(aRet, "Miscelânea")
			aAdd(aRet, "Configurações (" + cFName + ")")
		ElseIf cFName == "OURSPOOL"
			aAdd(aRet, "Miscelânea")
			aAdd(aRet, "Spool (" + cFName + ")")
		Else
			aAdd(aRet, "Undefined")
			aAdd(aRet, "Undefined (" + cFName + ")")
		EndIf
	Else
		aAdd(aRet, aMenu[nI, 1])
		aAdd(aRet, cDescription + "(" + cFName + ")")
	EndIf
EndIf

oLic:RegTrack(aRet[1], aRet[2], @cError)

Return Empty(cError)

Static Function FindInChild(aArr, uVal, cDescription)
Local nLen       := Len(aArr)
Local cType      := ValType(uVal)
Local cType2
Local cAux
Local nI

For nI := 1 To nLen
	cType2 := ValType(aArr[nI, 2])
	If cType2 == "A"
		If FindInChild(aArr[nI, 2], uVal, @cDescription) > 0
			Exit
		Endif
	ElseIf cType2 == cType
		cAux := at("(", aArr[nI, 2])
		If cAux > 0
			cAux := Left(aArr[nI, 2], cAux-1)
		Else
			cAux := aArr[nI, 2]
		EndIf
		If Upper(Alltrim(cAux)) == Upper(Alltrim(uVal))
			cDescription := aArr[nI, 1]
			Exit
		EndIf
	EndIf
Next

If nI > nLen
	nI := 0
EndIf

Return nI

Static Function MyGetSrvPString(cProperty, cDefault)
Local cRet

If FindFunction("FWGetSrvPString")
	cRet := FWGetSrvPString(cProperty, cDefault)
Else
	cRet := GetSrvProfString(cProperty, cDefault)
EndIf

Return cRet

Static Function VldProdId(nNewProdId, self)
Local lRet       := .T.
//O FIRST deve aceitar, por compatibilidade, licença dos produtos de código:
//18 (Fly01)
//21 (Distribuição)
//7 (Manufatura e serviços)
If self:nProdId == 7 .And. (nNewProdId == 18 .Or. nNewProdId == 21)
	self:nProdId := nNewProdId
EndIf
lRet := (self:nProdId == nNewProdId)

Return lRet

Function SmHasModule(cModule)
Local oLic := SmGetLicense()
local lRet := .F.

cModule := Upper(cModule)

If cModule == "PRODUCTION"
	lret := oLic:HasProduction()
ElseIf cModule == "SERVICEORDER"
	lret := oLic:HasServiceOrder()
EndIf

Return lRet