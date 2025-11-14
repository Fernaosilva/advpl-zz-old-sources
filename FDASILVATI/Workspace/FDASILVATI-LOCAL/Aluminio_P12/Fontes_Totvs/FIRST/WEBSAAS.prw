#INCLUDE "TOTVS.CH"
#INCLUDE "APWEBSRV.CH"
#INCLUDE "ISAMQRY.CH"
#INCLUDE "RESTFUL.CH"

Static cIniFile          := GetADV97()

#xTranslate STRU_CLIENT => WSData Cnpj			As String ;; 
	WSData RazaoSocial	As String ;;
	WSData Endereco		As String OPTIONAL ;;
	WSData Bairro		As String OPTIONAL ;;
	WSData Cidade		As String OPTIONAL ;;
	WSData UF			As String OPTIONAL ;;
	WSData CEP			As String OPTIONAL ;;
	WSData IE			As String OPTIONAL ;;
	WSData Contato		As String OPTIONAL ;;
	WSData Telefone		As String OPTIONAL ;;
	WSData email		As String OPTIONAL ;;
	WSData CodigoTOTVS	As String OPTIONAL ;;
	WSData LojaTOTVS	As String OPTIONAL ;; 
	WSData License		As String OPTIONAL ;;
	WSData SerialKey	As String OPTIONAL ;;
	WSData Fly01		As String OPTIONAL ;; 
	WSData Pais			As String OPTIONAL ;;
	WSData Fax			As String OPTIONAL ;;
	WSData InscMun		As String OPTIONAL ;;
	WSData CodMun		As String OPTIONAL ;;
	WSData Nire			As String OPTIONAL ;;
	WSData DtNire		As String OPTIONAL ;;
	WSData Cnae			As String OPTIONAL ;;
	WSData Ramo			As String OPTIONAL

WSStruct aCliente 
	STRU_CLIENT
EndWSStruct

WSStruct aClienteAsync
	STRU_CLIENT
	WSData callback		As String
EndWSStruct


WSStruct Acesso
	WSData Cnpj				As String 
	WSData Msg				As String 
	WSData lExist			As Boolean
	WSData lCreated			As Boolean
	WSData UrlAcesso		As String
	WSData Servidor			As String
	WSData Porta			As String
	WSData Ambiente			As String
	WSData Programa			As String
	WSData Usuario			As String
	WSData Senha			As String
	WSData Conkey			As String
	WSData Consec			As String
EndWSStruct

WSStruct tuMovme
	WSData Token			As String
	WSDATA Ambiente			As String
EndWSStruct

WSStruct tuMovImage
	WSData CNPJ				As String
	WSDATA Entidade			As String
	WSDATA Codigo			As String
	WSDATA Image			As Base64Binary
	WSDATA Ext				As String
EndWSStruct

WSStruct tuMovImgChk
	WSData CNPJ				As String
	WSDATA Entidade			As String
	WSDATA Codigo			As String
EndWSStruct

WSStruct tuMovImgRet
	WSData Error			As String
	WSDATA Thread			As String
	WSDATA Codigo			As String
	WSDATA Image			As Base64Binary
	WSDATA Ext				As String
EndWSStruct

WSStruct AppIniInfo
	WSDATA info As String
EndWSStruct


// Declaração dos objetos é metodo desse Webservice que será gerado no endereço definido no INI do meu appserver.
WSService SAAS;
 	Description "<b>SAAS Create environment</b>"

	WSData Cliente				As aCliente
	WSData ClienteAsync			As aClienteAsync
	WSData CNPJ					As String
	WSData AppInfo				As String
	WSData Dados                As Acesso
	WSData AppIniRet            As AppIniInfo
	WSData uMovMe               As tuMovme
	WSData uMovImage			As tuMovImage
	WSData Mensagem				As String
	WSData uMovImgChk			As tuMovImgChk
	WSMethod CreateEnv             Description "<b>Create environment SAAS Serie One</b>"
	WSMethod CreateEnvAsync        Description "<b>Create environment SAAS Serie One</b>"
	WSMethod ConsultEnv            Description "<b>Consult environment created in SAAS Serie One</b>"
	WSMethod SetAppIni             Description "<b>Execute pre-programmed actions for appserver.ini maintenance</b>"
	WSMethod CreateUMovMe          Description "<b>Criacao do ambiente do uMov-me e obter o token do ambiente criado</b>"
	WSMethod SenduMovImage         Description "<b>Envio de foto para o umov.me</b>"
	WSMethod ChkuMovImage          Description "<b>Envio de foto para o umov.me</b>"
	
EndWSService 

//------------------- ChkuMovImage -----------------------------------------------------------------
WSMethod ChkuMovImage WSReceive uMovImgChk WSSend Mensagem WSService SAAS
Local cCSV
Local cMensagem
Local cRet

Begin sequence
OpenModulo()
If dbSeek(self:uMovImgChk:CNPJ)
	cAmbiente := Alltrim(MODULOS->AMBIENTE)
	cSenha    := Alltrim(MODULOS->SENHA)
	cToken    := Alltrim(MODULOS->TOKEN)
	dbCloseArea()

	If !FTPCONNECT("files.umov.me", 21, "master."+cAmbiente, cSenha)
		cMensagem := "Não foi possível estabelecer comunicação com serviço de mobilidade"
		Break
	EndIf
	
	If !FTPDIRCHANGE ( "/importacao/")
		cMensagem := "Problemas na comunicação com serviço de mobilidade"
		Break
	EndIf
	
	If self:uMovImgChk:Entidade == "item"
		cCSV := "ITE"
	ElseIf self:uMovImgChk:Entidade == "local"
		cCSV := "LOC"
	ElseIf self:uMovImgChk:Entidade == "user"
		cCSV := "PSA"
	EndIf
	
	cRet := ChkImgRet(@cMensagem, cCSV, self:uMovImgChk:Codigo)
Else
	cMensagem := "Não há ambiente de mobilidade para este CNPJ"
EndIf

End Sequence
dbCloseArea()

FTPDISCONNECT()

If !Empty(cMensagem)
	SetSoapFault( "ChkuMovImage", cCSV, cCont)
Else
	self:Mensagem := cRet
EndIf

Return Empty(cMensagem)

Static Function ChkImgRet(cMensagem, cCSV, cCont)
Local cRet
Local cFile

Begin Sequence
	If Empty(cCSV)
		cMensagem := "Entidade não definida para receber imagens"
		Break
	EndIf
	
	If Len(aRetDir := FTPDIRECTORY ( cCSV+cCont+"_v2.*")) == 0
		cRet := "Processando..."
		Break
	EndIf
	
	If JustExt(aRetDir[1, 1]) == "success"
		cRet := "Imagem enviada com sucesso!"
		FTPERASE(aRetDir[1, 1])
	elseIf JustExt(aRetDir[1, 1]) == "error"
		cMensagem := "Erro ao enviar imagem para o serviço de mobilidade:" + CRLF
		FTPDOWNLOAD(cFile := "/system/"+CriaTrab(, .F.), aRetDir[1, 1])
		cMensagem += MemoRead(cFile)
		FErase(cFile)
		FTPERASE(aRetDir[1, 1])
	EndIf

End Sequence

Return cRet
//------------------- SenduMovImage -----------------------------------------------------------------

WSMethod SenduMovImage WSReceive uMovImage WSSend Mensagem WSService SAAS
Local cUrlSaas := GetSrvProfString("URLSAAS", "")
Local cFolderImg := GetSrvProfString("HTTPFOLDER", "")
Local nChkRet    := 10
Local aImages
Local oRestClient
Local aError
Local oFile
Local cMensagem
Local cAmbiente
Local cToken
Local cImg
Local cSenha
Local cCSV
Local cFile
Local cCont
Local cCod
Local nI

Begin Sequence

OpenModulo()
If dbSeek(self:uMovImage:CNPJ)
	cAmbiente := Alltrim(MODULOS->AMBIENTE)
	cSenha    := Alltrim(MODULOS->SENHA)
	cToken    := Alltrim(MODULOS->TOKEN)
	dbCloseArea()

	//Salvar a imagem em um lugar que ela esteja visível publicamente
	MakeDir(cFolderImg+"\images")
	If !Empty(aImages := Directory(cFolderImg+"\images"))
		For nI := 1 To Len(aImages)
			If aImages[nI, 3] < date()-1
				FErase(aImages[nI, 1])
			EndIf
		Next
	EndIf
	cFile     := cFolderImg+"\images\"+(cImg := CriaTrab(, .F.)+"."+self:uMovImage:Ext)
	MemoWrite(cFile, self:uMovImage:Image)
	If !FTPCONNECT("files.umov.me", 21, "master."+cAmbiente, cSenha)
		cMensagem := "Não foi possível estabelecer comunicação com serviço de mobilidade"
		Break
	EndIf
	
	If !FTPDIRCHANGE ( "/importacao/")
		cMensagem := "Problemas na comunicação com serviço de mobilidade"
		Break
	EndIf
	
	If self:uMovImage:Entidade == "item"
		cCSV := "ITE"
	ElseIf self:uMovImage:Entidade == "local"
		cCSV := "LOC"
	ElseIf self:uMovImage:Entidade == "user"
		cCSV := "PSA"
	EndIf
	
	If Empty(cCSV)
		cMensagem := "Entidade não definida para receber imagens"
		Break
	EndIf
	aRetDir := FTPDIRECTORY ( cCSV+"*_v2.*" , )
	If Len(aRetDir) == 0
		cCont := "000001"
	Else
		cCont := XSELECT #MAX(pTab1[1]) FROM (ARR aRetDir)
		cCont := SubStr(cCont, 4)
		cCont := Left(cCont, At("_", cCont)-1)
		cCont := Soma1(cCont, Len(cCont))
	EndIf

	cCSV += cCont + "_v2.csv"
	oFile    :=  BufferedWriter():New("\system\"+cCSV)
	oFile:Write("C"+CRLF)
	oFile:Write("command;alternativeidentifier;image"+CRLF)
	cCod := umovScape(self:uMovimage:Codigo)
	If Empty(cUrlSaas)
		cMensagem := "Não configurado url saas!"
		Break
	EndIf
	If Right(cUrlSaas, 1) != "/"
		cUrlSaas += "/"
	EndIf
	//Url forçada para teste fora do saas
	//oFile:Write("I;" + cCod + ";"+ "http://ww2.baguete.com.br/admin//cache/image/noticias/2014/01/1390248783_totvs.jpg"+CRLF)
	//Url normal
	oFile:Write("I;" + cCod + ";"+ umovScape(cUrlSaas+"serie1/images/"+cImg)+CRLF)
	oFile:Close()
	If !FTPUpload("\system\"+cCSV, cCSV)
		cMensagem := "Problema ao enviar a solicitação"
		Break
	EndIf

	oRestClient := SmRestClient():New("http://api.umov.me/CenterWeb/api/"+cToken)
	If Empty(oRestClient:Post("importfiles.xml", ;
		, 'data=<import><files><entry name="'+cCSV+'"/></files></import>', @aError))
		//
		If aError[1] == "503"
			cMensagem := "Não foi possível concluir o envio da imagem ao serviço de mobildiade. Tente novamente mais tarde"
		Else
			cMensagem := aError[2]
		Endif
		Break
	EndIf
	
	//TODO - A idéia do código abaixo era evitar uma segunda chamada no WS, mas parece que o recurso só deixou o processo como um todo mais lento. O código vai ficar comentado para reavaliação futura 
	/*While nChkRet > 0 .And. !Empty(cRet := ChkImgRet(@cMensagem, cCSV, cCont)) ;
		.And. cRet == "Processando..."
		//
		nChkret--
		If nChkret > 0
			Sleep(100)
		EndIf
	End
	
	If cRet == "Imagem enviada com sucesso!"
		cCont := "ok!"
	EndIf*/
Else
	cMensagem := "Não há ambiente de mobilidade para este CNPJ"
EndIf

EndSequence

FTPDISCONNECT()

If !Empty(cMensagem)
	SetSoapFault( "SenduMovImage", cMensagem)
Else
	self:Mensagem := cCont //Contador para checar resultado da imagem
EndIf
dbCloseArea()

Return Empty(cMensagem)

Static Function umovScape(cInfo)
Local cCod := StrTran(cInfo, "\", "\\")

cCod := StrTran(cCod, ";", "\;")
cCod := StrTran(cCod, "#", "\#")
cCod := StrTran(cCod, "|", "\|")

Return cCod

//------------------- CreateUMovMe -----------------------------------------------------------------

WSMethod CreateUMovMe WSReceive CNPJ WSSend uMovMe WSService SAAS

Local cJSON       := MemoRead("\system\libControl\umovme.json")
Local oJSON       := nil //Objeto JSON
Local cMensagem   := ""  //Erro no processo da rotina
Local cToken      := ""  //Token padrao para poder gerar o Token do ambiente do Cliente
Local cEMail      := ""  //Email do Master do cliente
Local oRestClient := SmRestClient():New("https://api.umov.me/CenterWeb/api")
Local cAmbiente   := ""  //Ambiente do cliente
Local cSenha      := ""  //Senha do master do ambiente do cliente
Local cUrl        := ""  //URL do metodo webservice
Local cXMLa       := ""  //XML de criacao do ambiente
Local cXMLt       := ""  //XML de obtencao do Token
Local cError      := ""  //Erro na geracao do objeto JSON
Local aError      := {}  //Erro na geracao do objeto JSON
Local nCreated    := 0
Local cIncrement  := ""
Local nIncrement  := 0
Local lExistEnv

Begin Sequence

     If  Empty(cJSON)
        cMensagem := "Problema com o arquivo de configuração uMov-me no SaaS!"
        Break
    EndIf
    
    If  !( SmJSON2Obj(cJSON, @oJSON, @cError) )
        cMensagem := "Problema em transformar os dados de configuracao em objeto no SaaS!"
        Break
    EndIf
    
    If  Empty(self:CNPJ)
        cMensagem := "CNPJ do cliente em branco!"
        Break
    EndIf
    
//--------------------- Obtendo dados importantes ---------------------------------------------------------------
    
    //Token padrao para poder gerar o token do ambiente do Cliente
    cToken := oJSON[#"serie1manufatura"] //'10459ece4d259427d3ce2ec3518372a9019c6' 
    cEMail := oJSON[#"email"]  //e-mail do usuario master no ambiente do cliente.
    
    //Obtem a senha do usuario master
    If  !( smEncode(self:CNPJ, @cSenha, @cMensagem) )
        Break
    EndIf
    
    cSenha := Left(cSenha, 9)  //Tamanho maximo do uMov-me.
    
//--------------------- Processando o Token ---------------------------------------------------------------------
    OpenModulo()
    If lExistEnv := dbSeek(self:CNPJ)
    	cAmbiente := Alltrim(MODULOS->AMBIENTE)
    	cSenha    := Alltrim(MODULOS->SENHA)
    Else
    	cAmbiente := "sm"+Alltrim(self:CNPJ)
    EndIf
	While nCreated == 0
	    //XML do Token    
	    cXMLt := "<apiToken>"
	    cXMLt += StrTran("<domain>XDOMAINX</domain>"        , "XDOMAINX"  , cAmbiente )
	    cXMLt += StrTran("<login>XUSERNAMEX</login>"        , "XUSERNAMEX", "master"  )
	    cXMLt += StrTran("<password>XPASSWORDX</password>"  , "XPASSWORDX", SmXmlScape(cSenha) )
	    cXMLt += "</apiToken>"
	
	    cXMLt := "data="+EscapeGet(cXMLt)
	    
	    //Ok! Com os dados na mão, vamos verificar se o ambiente já existe tentando obter um novo Token.
	    
	    cUrl := "token.xml"
	
	    aError := {} //Limpa aError
	        
	    If  !( Empty(oRet := oRestClient:Post(cUrl,, cXMLt, @aError)) )
	        If  (oRet:_result:_statusCode:TEXT == "200")  
	            Self:uMovme:Token := oRet:_result:_message:TEXT  //Ok! Ambiente ja existe e retornara o Token novo!
	            Self:uMovme:Ambiente := cAmbiente
	            nCreated := 1
	            Break
	        EndIf
	    EndIf
	        
	//--------------------- Criando o ambiente ---------------------------------------------------------------------
	    
	    //Ok! Nao tenho ambiente criado, entao maos a obra.
	    
	    //XML do Ambiente
	    cXMLa := "<workspaceRequest>"
	    cXMLa += StrTran("<domain>XDOMAINX</domain>"                  , "XDOMAINX"  , cAmbiente )
	    cXMLa += StrTran("<username>XUSERNAMEX</username>"            , "XUSERNAMEX", "master"  )
	    cXMLa += StrTran("<password>XPASSWORDX</password>"            , "XPASSWORDX", cSenha    )
	    cXMLa += StrTran("<repeatPassword>XPASSWORDX</repeatPassword>", "XPASSWORDX", cSenha    )
	    cXMLa += StrTran("<email>XEMAILX</email>"                     , "XEMAILX"   , cEMail    )
	    cXMLa += "<copy>true</copy>"
	    cXMLa += "<copyItens>true</copyItens>"
	    cXMLa += "<copyServiceLocal>true</copyServiceLocal>"
	    cXMLa += "</workspaceRequest>"
	    
	    cXMLa := "data="+EscapeGet(cXMLa)
	    
	    cUrl := cToken + "/workspace.xml"
	
	    aError := {} //Limpa aError
	        
	    If  Empty(oRet := oRestClient:Post(cUrl,, cXMLa, @aError)) .And. !( Empty(aError) )
	    	If "ISDOMAINNOTUNIQUE" $ Upper(aError[2])
	    		If nIncrement < 10
		    		cIncrement := cValtoChar(nIncrement)
		    		nIncrement++
		    		cAmbiente := "sm"+Alltrim(self:CNPJ)+cIncrement
		    		Loop
		    	Else
		    		cMensagem := "Não foi possível criar o serviço de mobilidade automaticamente! Por favor, contate o suporte para executar a rotina de criação manual"
		    		nCreated := -1
		    	EndIf
	    	ElseIf aError[1] == "503"
	    		cMensagem := "Serviço temporariamente indisponível. Tente novamente mais tarde"
	    		nCreated := -3
	    	Else
		        cMensagem := "Problema para criar o ambiente do cliente: " + aError[2]
		        nCreated := -2
		        Break
			EndIf
	    EndIf
	    
	    If nCreated == 0
	    	Self:uMovme:Token := "criado"  //Define que o ambiente foi criado e que deve esperar o uMov-me liberá-lo.
	    	Self:uMovme:Ambiente := cAmbiente
	    	nCreated := 1
	    EndIf
	End
    
    Conout(".")
    Conout("...")
    Conout("WEBSAAS: CreateUMovMe: Ambiente criado: " + cAmbiente)    
    Conout("...")

End Sequence

If nCreated == 1
	DbClearIndex()
	If !lExistEnv
		DbAppend()
		MODULOS->CNPJ		:= self:CNPJ
		MODULOS->AMBIENTE	:= cAmbiente
		MODULOS->SENHA		:= cSenha
	Else
		MODULOS->(RLock())
	EndIf
	MODULOS->TOKEN		:= Self:uMovme:Token
EndIf
dbCloseArea()

If  !( Empty(cMensagem) )
    ConOut("WEBSAAS: CreateUMovMe: " + cMensagem)
    SetSoapFault( "CreateUMovMe", cMensagem)
EndIf

Return Empty(cMensagem)


//------------------- CreateEnv -----------------------------------------------------------------

WSMethod CreateEnv WSReceive Cliente WSSend Dados WSService SAAS
Local lRet       := .T.
Local aDados     := {}
Local aRet

aAdd(aDados, Self:Cliente:Cnpj)				//01
aAdd(aDados, Self:Cliente:RazaoSocial)		//02
aAdd(aDados, Self:Cliente:Endereco)			//03
aAdd(aDados, Self:Cliente:Bairro)			//04
aAdd(aDados, Self:Cliente:Cidade)			//05
aAdd(aDados, Self:Cliente:CEP)				//06
aAdd(aDados, Self:Cliente:UF)				//07
aAdd(aDados, Self:Cliente:IE)				//08
aAdd(aDados, Self:Cliente:Contato)			//09
aAdd(aDados, Self:Cliente:Telefone)			//10
aAdd(aDados, Self:Cliente:email)			//11
aAdd(aDados, Self:Cliente:CodigoTotvs)		//12
aAdd(aDados, Self:Cliente:LojaTotvs)		//13
aAdd(aDados, self:Cliente:License)			//14
aAdd(aDados, self:Cliente:SerialKey)		//15
aAdd(aDados, !Empty(self:Cliente:Fly01) .And. Upper(Alltrim(self:Cliente:Fly01)) == "TRUE")			//16
aAdd(aDados, self:Cliente:Pais)				//17
aAdd(aDados, self:Cliente:Fax)				//18
aAdd(aDados, self:Cliente:InscMun)			//19
aAdd(aDados, self:Cliente:CodMun)			//20
aAdd(aDados, self:Cliente:Nire)				//21
aAdd(aDados, self:Cliente:DtNire)			//22
aAdd(aDados, self:Cliente:Cnae)				//23
aAdd(aDados, nil)							//24
aAdd(aDados, self:Cliente:Ramo)				//25

aRet := SaaSLicAdd(aDados)

Self:Dados:Msg			:= aRet[1] 
Self:Dados:lExist		:= aRet[2]
Self:Dados:lCreated		:= aRet[3]
Self:Dados:Cnpj			:= aRet[4]
Self:Dados:UrlAcesso	:= aRet[5]
Self:Dados:Servidor		:= aRet[6]
Self:Dados:Porta		:= aRet[7]
Self:Dados:Ambiente		:= aRet[8]
Self:Dados:Programa		:= aRet[9]
Self:Dados:Usuario		:= aRet[10]
Self:Dados:Senha		:= aRet[11]
Self:Dados:Conkey		:= aRet[12]
Self:Dados:Consec		:= aRet[13]

lRet := aTail(aRet)

Return .T. //lRet

//------------------- CreateEnvAsync -----------------------------------------------------------------

WSMethod CreateEnvAsync WSReceive ClienteAsync WSSend AppInfo WSService SAAS
Local lRet       := .T.
Local aDados     := {}
Local cError

aAdd(aDados, Self:ClienteAsync:Cnpj)			//01
aAdd(aDados, Self:ClienteAsync:RazaoSocial)		//02
aAdd(aDados, Self:ClienteAsync:Endereco)		//03
aAdd(aDados, Self:ClienteAsync:Bairro)			//04
aAdd(aDados, Self:ClienteAsync:Cidade)			//05
aAdd(aDados, Self:ClienteAsync:CEP)				//06
aAdd(aDados, Self:ClienteAsync:UF)				//07
aAdd(aDados, Self:ClienteAsync:IE)				//08
aAdd(aDados, Self:ClienteAsync:Contato)			//09
aAdd(aDados, Self:ClienteAsync:Telefone)		//10
aAdd(aDados, Self:ClienteAsync:email)			//11
aAdd(aDados, Self:ClienteAsync:CodigoTotvs)		//12
aAdd(aDados, Self:ClienteAsync:LojaTotvs)		//13
aAdd(aDados, self:ClienteAsync:License)			//14
aAdd(aDados, self:ClienteAsync:SerialKey)		//15
aAdd(aDados, !Empty(self:ClienteAsync:Fly01) .And. Upper(Alltrim(self:ClienteAsync:Fly01)) == "TRUE")			//16
aAdd(aDados, self:ClienteAsync:Pais)			//17
aAdd(aDados, self:ClienteAsync:Fax)				//18
aAdd(aDados, self:ClienteAsync:InscMun)			//19
aAdd(aDados, self:ClienteAsync:CodMun)			//20
aAdd(aDados, self:ClienteAsync:Nire)			//21
aAdd(aDados, self:ClienteAsync:DtNire)			//22
aAdd(aDados, self:ClienteAsync:Cnae)			//23
aAdd(aDados, self:ClienteAsync:CallBack)		//24
aAdd(aDados, self:ClienteAsync:Ramo)			//25
//If Empty(self:ClienteAsync:Plataforma)
	aAdd(aDados, aDados[1])						//26
//Else
//	aAdd(aDados, self:ClienteAsync:Plataforma)	//26
//Endif

If initEnv(aDados, @cError)
	self:AppInfo := "ok"
Else
	self:AppInfo := cError
EndIf

Return lRet

//------------------- ConsultEnv -----------------------------------------------------------------

WSMethod ConsultEnv WSReceive CNPJ WSSend Dados WSService SAAS
Local lRet       := .F.
Local cUrlAcesso := AllTrim(GetPvProfString(GetEnvServer(),"URLACESSO","",cIniFile))
Local cProgram   := AllTrim(GetPvProfString(GetEnvServer(),"PROGRAM","",cIniFile))

OpenTable()
If dbSeek(Self:CNPJ)
	lRet := .T.
	Self:Dados:Msg			:= "Ambiente " + Self:CNPJ + " ja existe"
	Self:Dados:lExist		:= .T.
	Self:Dados:lCreated		:= .T.
	Self:Dados:UrlAcesso	:= cUrlAcesso
	Self:Dados:Servidor		:= AMBIENTE->SERVER
	Self:Dados:Porta		:= AMBIENTE->PORT
	Self:Dados:Ambiente		:= AllTrim(Self:CNPJ)
	Self:Dados:Programa		:= cProgram
	Self:Dados:Usuario		:= "Administrador"
	Self:Dados:Senha		:= ""
Else
	lRet := .T.
	Self:Dados:Msg			:= "Ambiente " + Self:CNPJ + " NÃO existe"
	Self:Dados:Cnpj			:= AllTrim(Self:CNPJ)
	Self:Dados:lExist		:= .F.
	Self:Dados:lCreated		:= .F.
	Self:Dados:UrlAcesso	:= ""
	Self:Dados:Servidor		:= ""
	Self:Dados:Porta		:= ""
	Self:Dados:Ambiente		:= AllTrim(Self:CNPJ)
	Self:Dados:Programa		:= ""
	Self:Dados:Usuario		:= ""
	Self:Dados:Senha		:= ""
EndIf

DbCloseArea()

Return  lRet

WSMethod SetAppIni WSReceive AppInfo WSSend AppIniRet WSService SAAS
Local aRet := AddSaaSChk()

self:AppIniRet:Info := "Atualizados " + cValToChar(aRet[1])+ " de "+ cValToChar(aRet[2])

Return aRet[1] >= aRet[2]


WSRESTFUL Platform DESCRIPTION "Criação de ambientes" 
	WSDATA model as string
	WSDATA idUrlParam as string
	WSDATA order AS STRING OPTIONAL
	WSDATA max as STRING OPTIONAL
	WSDATA page as STRING OPTIONAL
	WSDATA updatedAfter as STRING OPTIONAL
	WSDATA branches as STRING OPTIONAL

	WSMETHOD GET DESCRIPTION "Consulta os ambientes cadastrados plataforma" PATH "";
		PRODUCES APPLICATION_JSON

	WSMETHOD POST DESCRIPTION "Inclui uma nova plataforma" PATH "";
		PRODUCES APPLICATION_JSON

	WSMETHOD DELETE DESCRIPTION "Exclui uma plataforma fora de uso" PATH "{idUrlparam}";
		PRODUCES APPLICATION_JSON
END WSRESTFUL

WSMETHOD GET WSREST Platform
Local lRet       := .T.
Local cSelect
Local cQuery
Local cOrderBy
Local nTop
Local nPage
Local nMax

TRY
	isEnvCreator()

	Connect(, .T.)
	cSelect  := "SELECT"
	cQuery   := ""
	cOrderBy := ""
	If !Empty(::page)
		nPage := Val(::page)
	EndIf

	If Empty(npage)
		nPage := 1
	Endif

	If !Empty(::max)
		nMax := Val(nMax)
	EndIf
	
	If Empty(nMax)
		nMax := 10
	EndIf

	nTop := nMax
	nOffset := (nPage - 1) * nTop
	If nTop > 0 .And. (nOffset == 0 .Or. (SMSQLVersion()[1] == "MSSQL" .And. SMSQLVersion()[2] < "2012"))
		nTop := nTop +  nOffset
		cSelect += " TOP " + cvaltochar(nTop)
	EndIf

	cQuery += " PLATFORM AS plataforma, CNPJ, RAZAO, CEP, CIDADE"
	cQuery += ",EMAIL, EMAIL, DTINCL as inclusionDate, HRINCL inclusionHour"
	cQuery += ",LOJATOTVS, CODTOTVS AS CodigoTotvs"
	cQuery += ",'' License, '' SerialKey, 'BRASIL' Pais"
	cQuery += ",'' InscMun, '' CodMun, '' Nire, '' DtNire"
	cQuery += ",'' Cnae, '' CallBack, '' Ramo"
	cQuery += " FROM AMBIENTE"
	cQuery += " WHERE AMBIENTE.D_E_L_E_T_ = ' '"

	If !(empty(::order))
		cOrderBy += " ORDER BY " + ::order
	Else
		cOrderBy += " ORDER BY R_E_C_N_O_"
	EndIf

	If nOffSet > 0
		If SMSQLVersion()[1] == "MSSQL" .And. SMSQLVersion()[2] >= "2012"
			cOrderBy += " OFFSET (" + cValToChar(nOffset) + ") ROWS"
			cOrderBy += " FETCH NEXT " + cValToChar(nTop) + " ROWS ONLY"
			nTop := nTop +  nOffset
			nOffSet := 0 //Não precisa dar skip dentro do SmrestSet
		EndIf
	EndIf

	SmRestSet(self,, cSelect, cQuery, cOrderBy, nOffset, nTop, /*cAuxQry*/, /*lStatus*/, /*lJustArray*/, /*cCount*/, "AMBIENTE")
CATCH TO oErr
	SmRestError(self, @lRet, oErr)
ENDTRY

Return lRet

WSMETHOD POST WSREST Platform
Local lRet       := .T.
Local aDados     := {}
Local oJson
Local cError

TRY
	isEnvCreator()

	oJson := ::GetContent()
	If Empty(oJson)
		SMTHROW TYPE "INVALIDREQUEST" ERROR "Conteúdo em branco"
	Else
		ConOut("CRIAÇÃO DE AMBIENTE:")
		ConOut(oJson)
		oJson := SmGetJsonObj(oJson)
	EndIf

	If !Empty(oJson[#"Plataforma"]) .And. Len(Alltrim(oJson[#"Plataforma"])) > 60
		SMTHROW TYPE "INVALIDREQUEST" ERROR "O nome da plataforma não pode ter mais do que 60 caracteres"
	EndIf


	aAdd(aDados, oJson[#"Cnpj"])			//01
	aAdd(aDados, oJson[#"RazaoSocial"])		//02
	aAdd(aDados, oJson[#"Endereco"])		//03
	aAdd(aDados, oJson[#"Bairro"])			//04
	aAdd(aDados, oJson[#"Cidade"])			//05
	aAdd(aDados, oJson[#"CEP"])				//06
	aAdd(aDados, oJson[#"UF"])				//07
	aAdd(aDados, oJson[#"IE"])				//08
	aAdd(aDados, oJson[#"Contato"])			//09
	aAdd(aDados, oJson[#"Telefone"])		//10
	aAdd(aDados, oJson[#"email"])			//11
	aAdd(aDados, oJson[#"CodigoTotvs"])		//12
	aAdd(aDados, oJson[#"LojaTotvs"])		//13
	aAdd(aDados, oJson[#"License"])			//14
	aAdd(aDados, oJson[#"SerialKey"])		//15
	aAdd(aDados, ((!Empty(oJson[#"Fly01"]) .And. Upper(Alltrim(oJson[#"Fly01"])) == "TRUE") .Or. oJson[#"CodigoTotvs"] == "FLY01"))			//16
	aAdd(aDados, oJson[#"Pais"])			//17
	aAdd(aDados, oJson[#"Fax"])				//18
	aAdd(aDados, oJson[#"InscMun"])			//19
	aAdd(aDados, oJson[#"CodMun"])			//20
	aAdd(aDados, oJson[#"Nire"])			//21
	aAdd(aDados, oJson[#"DtNire"])			//22
	aAdd(aDados, oJson[#"Cnae"])			//23
	aAdd(aDados, oJson[#"CallBack"])		//24
	aAdd(aDados, oJson[#"Ramo"])			//25

	If Empty(oJson[#"Plataforma"])
		aAdd(aDados, aDados[1])						//26
	Else
		aAdd(aDados, oJson[#"Plataforma"])	//26
	Endif
	oJson:Finalize()

	If initEnv(aDados, @cError)
		HTTPSetStatus(200, "OK")
		::SetResponse('{"message":"ok"}')
	Else
		SMTHROW TYPE "INVALIDREQUEST" ERROR cError
	EndIf
CATCH TO oErr
	SmRestError(self, @lRet, oErr)
ENDTRY

Return lRet

WSMETHOD DELETE PATHPARAM idUrlParam WSREST Platform
Local lRet       := .T.
Local cError

TRY
	isEnvCreator()

	If exclEnv(::idUrlParam, @cError)
		HTTPSetStatus(200, "OK")
		::SetResponse('{"message":"ok"}')
	Else
		SMTHROW TYPE "INVALIDREQUEST" ERROR cError
	EndIf
CATCH TO oErr
	SmRestError(self, @lRet, oErr)
ENDTRY

Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CopyEnv   ºAutor  ³WILSON JORGE TEDOKONº Data ³  04/05/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Copia as pastas default do ambiente                         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
#IFNDEF TOP
Static Function CopyEnv(cCNPJ)

FWBeginCritical("COPYENV")

If ExistDir("\DATABASES\"+AllTrim(cCnpj))
	UserException("Ambiente em processo de criação! " + AllTrim(cCnpj))
EndIf

MAKEDIR("\DATABASES")
MAKEDIR("\DATABASES\"+AllTrim(cCnpj))
BTCopy("\DEFAULTDATA\","\DATABASES\"+AllTrim(cCnpj)+"\")
MakeDir("\DATABASES\"+AllTrim(cCnpj)+"\"+"CFG_EXPS3")
BTCopy("\DEFAULTDATA\\CFG_EXPS3\","\DATABASES\"+AllTrim(cCnpj)+"\CFG_EXPS3\")
MakeDir("\DATABASES\"+AllTrim(cCnpj)+"\"+"DATA")
BTCopy("\DEFAULTDATA\DATA\","\DATABASES\"+AllTrim(cCnpj)+"\DATA\")
MakeDir("\DATABASES\"+AllTrim(cCnpj)+"\"+"PROFILE")
BTCopy("\DEFAULTDATA\PROFILE\","\DATABASES\"+AllTrim(cCnpj)+"\PROFILE\")
MakeDir("\DATABASES\"+AllTrim(cCnpj)+"\"+"samples")
MakeDir("\DATABASES\"+AllTrim(cCnpj)+"\"+"samples\arqsconfig")
MakeDir("\DATABASES\"+AllTrim(cCnpj)+"\"+"samples\arqsconfig\exportacao")
BTCopy("\DEFAULTDATA\samples\arqsconfig\exportacao\","\DATABASES\"+AllTrim(cCnpj)+"\samples\arqsconfig\exportacao\")
MakeDir("\DATABASES\"+AllTrim(cCnpj)+"\"+"samples\documents")
MakeDir("\DATABASES\"+AllTrim(cCnpj)+"\"+"samples\documents\excel")
BTCopy("\DEFAULTDATA\samples\documents\excel\","\DATABASES\"+AllTrim(cCnpj)+"\samples\documents\excel\")
MakeDir("\DATABASES\"+AllTrim(cCnpj)+"\"+"samples\documents\word")
BTCopy("\DEFAULTDATA\samples\documents\word\","\DATABASES\"+AllTrim(cCnpj)+"\samples\documents\word\")
MakeDir("\DATABASES\"+AllTrim(cCnpj)+"\"+"samples\templates")
MakeDir("\DATABASES\"+AllTrim(cCnpj)+"\"+"samples\templates\ctree")
BTCopy("\DEFAULTDATA\samples\templates\ctree\","\DATABASES\"+AllTrim(cCnpj)+"\samples\templates\ctree\")	
MakeDir("\DATABASES\"+AllTrim(cCnpj)+"\"+"samples\templates\topconnect")
BTCopy("\DEFAULTDATA\samples\templates\topconnect\","\DATABASES\"+AllTrim(cCnpj)+"\samples\templates\topconnect\")
MakeDir("\DATABASES\"+AllTrim(cCnpj)+"\"+"SEMAFORO")
BTCopy("\DEFAULTDATA\SEMAFORO\","\DATABASES\"+AllTrim(cCnpj)+"\SEMAFORO\")
MakeDir("\DATABASES\"+AllTrim(cCnpj)+"\"+"SYSTEM")
BTCopy("\DEFAULTDATA\SYSTEM\","\DATABASES\"+AllTrim(cCnpj)+"\SYSTEM\")
MakeDir("\DATABASES\"+AllTrim(cCnpj)+"\"+"WORKFLOW")
MakeDir("\DATABASES\"+AllTrim(cCnpj)+"\"+"WORKFLOW\HTML")
BTCopy("\DEFAULTDATA\WORKFLOW\HTML\","\DATABASES\"+AllTrim(cCnpj)+"\WORKFLOW\HTML\")
MakeDir("\DATABASES\"+AllTrim(cCnpj)+"\"+"cfg_cnab")
BTCopy("\DEFAULTDATA\cfg_cnab\","\DATABASES\"+AllTrim(cCnpj)+"\cfg_cnab\")
MakeDir("\DATABASES\"+AllTrim(cCnpj)+"\"+"xml_boleto")
BTCopy("\DEFAULTDATA\xml_boleto\","\DATABASES\"+AllTrim(cCnpj)+"\xml_boleto\")
DefFolder(cCnpj, { "cfg_cnab", "xml_boleto" })
FWEndCritical("COPYENV")
Return .T.
#ENDIF
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UpEnv     ºAutor  ³WILSON JORGE TEDOKONº Data ³  04/05/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualiza os ambientes no appserver.ini dos servidores slavesº±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
#IFNDEF TOP
Static Function BTCopy(cDir,cTarget)
Local nI        := 0
Local aDir

//CONOUT("Copiar " + cDir + " para " + cTarget )   

aDir := Directory(cDir + "*.*")
For nI := 1 To Len(aDir)
	__CopyFile(cDir + aDir[ni][1],cTarget + aDir[ni][1])
Next
Return
#ENDIF

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UpEnv     ºAutor  ³WILSON JORGE TEDOKONº Data ³  04/05/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualiza os ambientes no appserver.ini dos servidores slavesº±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
#IFNDEF TOP
Static Function UpEnv(aServers, cRPCEnv, cCnpj, cRazao, cLicense, cHelpSrv, cDirFirst, lUpdLic, cBaseREST, cTopServer, nTopPort, cRestInstance, cDebug, cNomeBd)
Local nI         := 0
Local cSrvSlave  := ""
Local cPortSlave := ""
Local lRet       := .T.
Local oServer		:= Nil    

Default lUpdLic    := .F.

// Exemplo usando a classe TRPC
// Criando objeto do tipo tRpc
For nI := 1 to Len(aServers)

	cSrvSlave := aServers[nI, 1]
	cPortSlave := aServers[nI, 2]
	
	If !Empty(cSrvSlave) .And. !Empty(cPortSlave)
		ConOut("Criando objeto do tipo FWRpc...")
		oServer := FWRPC():New(cSrvSlave, Val(cPortSlave), cRPCEnv)
		oServer:AddServer(cSrvSlave, Val(cPortSlave), cRPCEnv)
		// Verificar função para Conectar em outro server
		// Conectar no server slave - server, porta
		Conout(" Server - " + cSrvSlave)
		Conout(" Porta  - " + cPortSlave)

		If oServer:Connect()
		
			// Conectando ao servidor
			ConOut("Conectando ao servidor: " + cSrvSlave + " - Porta: " + cPortSlave)
		 	// Executando Funcao

			If oServer:CallProc("U_UpEnvINI", cCnpj, cRazao, cLicense, cHelpSrv, cDirFirst, lUpdLic, cBaseREST, cTopServer, nTopPort, cRestInstance, cDebug, cNomeBd) == Nil
			 	ConOut("Não foi possível executar a função U_UpEnvINI ou função não compilada no ambiente " + cRPCEnv)
			EndIf
		
			// Desconectando do servidor    
		 	ConOut("Desconectando do servidor...")
			oServer:Disconnect()
		Else
			lRet := .F.
			ConOut("Conexao indisponivel com o servidor: " + cSrvSlave)
		EndIf
	EndIf
	
Next nI

Return lRet
#ENDIF
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³UpEnvINI  ºAutor  ³WILSON JORGE TEDOKONº Data ³  04/05/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualiza os ambientes no appserver.ini                      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function UpEnvINI(cCnpj, cRazao, cLicense, cHelpSrv, cDirFirst, lUpdLic, cBaseREST, cTopServer, nTopPort, cRestInstance, cDebug, cNomeBd)
	Default lUpdLic    := .F.
	Private __TTSINUSE := .F.
	Private __TTSPUSH := {}
	Private  __CLOGSIGA := ""

	If !lUpdLic
		FWWritePrfString(cCnpj,"SourcePath",cDirFirst+"apo", .T.)
		FWWritePrfString(cCnpj,"StartPath","\system\", .T.)
		
		#IFDEF TOP
			FWWritePrfString(cCnpj,"RootPath",cDirFirst+"databases\default", .T.)
			FWWritePrfString(cCnpj,"RpoDb","TOP", .T.)
			FWWritePrfString(cCnpj,"TOPDATABASE","MSSQL", .T.)
			FWWritePrfString(cCnpj,"TOPSERVER", cTopServer, .T.)
			FWWritePrfString(cCnpj,"TOPALIAS", cNomeBd, .T.)
			FWWritePrfString(cCnpj,"TOPPORT", cValToChar(nTopPort), .T.)
			FWWritePrfString(cCnpj,"topdll","dbapi.dll", .T.)
		#ELSE
			FWWritePrfString(cCnpj,"RootPath",cDirFirst+"databases\"+AllTrim(cCnpj), .T.)
			FWWritePrfString(cCnpj,"RpoDb","CTREE", .T.)
			FWWritePrfString(cCnpj,"CtreeRootPath",cDirFirst+"databases\"+AllTrim(cCnpj), .T.)
		#ENDIF
		
		If !Empty(cBaseREST)
			FWWritePrfString(cCnpj,"URLREST", cBaseREST + cCnpj, .T.)
		EndIf
		
		If !Empty(cDebug)
			FWWritePrfString(cCnpj,"Debug", "true", .T.)
		EndIf
		
		FWWritePrfString(cCnpj,"LocalFiles","CTREE", .T.)
		FWWritePrfString(cCnpj,"RpoLanguage","portuguese", .T.)
		FWWritePrfString(cCnpj,"RpoVersion","110", .T.)
		FWWritePrfString(cCnpj,"PictFormat","DEFAULT", .T.)
		FWWritePrfString(cCnpj,"DateFormat","DEFAULT", .T.)
		FWWritePrfString(cCnpj,"HelpServer",AllTrim(cHelpSrv), .T.)
		
		If !Empty(cRazao)
			FWWritePrfString(cCnpj,"Company",AllTrim(Upper(cRazao)), .T.)
		EndIf
		
		If !Empty(cLicense)
			FWWritePrfString(cCnpj,"License",AllTrim(Upper(StrTran(StrTran(StrTran(cLicense, ".", ""), "/", ""), "-", ""))), .T.)
		EndIf
		
		FWWritePrfString(cCnpj,"M0_CNPJ",Alltrim(cCnpj), .T.)
		FWWritePrfString(cCnpj, "DEFAULTTENANTID", "01,01", .T.)
	EndIf

Return .T.

Static Function OpenModulo()
Local aStr       := {}

IF !FILE("\CONTROL\MODULOS.DBF")
	aStr := {;
	    {'CNPJ'		,'C',014,0}, ;
	    {'AMBIENTE'	,'C',060,0}, ;
	    {'SENHA'	,'C',060,0}, ;
	    {'TOKEN'	,'C',200,0} ;
	  }
	
	// Cria a tabela com a RDD corrente
	DBCreate('\CONTROL\MODULOS.DBF', aStr)   
EndIf
USE "\CONTROL\MODULOS.DBF" ALIAS "MODULOS" SHARED NEW

IF !FILE('\CONTROL\MODULOS.CDX')
	DBCreateIndex('\CONTROL\MODULOS.CDX', "CNPJ", {|| CNPJ}, .T.)
EndIf

dbSelectArea("MODULOS")
dbSetIndex("\CONTROL\MODULOS.CDX")

Return

Static Function GetSlaves()
Local aSlaves := SmSlaves()
Local oRpcSrv
Local aSmartHtml := StrToKArr(GetPvProfString(GetEnvServer(),"SMARTHTML","",cIniFile), ":")
Local aExternal := SmSlaves("ExternalNetWork")
Local nI

If Len(aSmartHtml) > 1
	oRpcSrv := TRpc():New( GetEnvServer() )
	aAdd(aSlaves, aSmartHtml)
	If oRpcSrv:Connect(aSmartHtml[1], Val(aSmartHtml[2]))
		aEval(oRpcSrv:CallProc("SmSlaves"), {|aItem| aAdd(aSlaves, aItem)})
		oRpcSrv:Disconnect()
	EndIf
EndIf

If Len(aExternal) > 0
	aEval(aExternal, {|aItem| aAdd(aSlaves, aItem)})
EndIf
If !EMPTY(aExternal) 
	For nI := 1 To Len(aExternal)
		oRpcSrv := TRpc():New( GetEnvServer() )
		If oRpcSrv:Connect(aExternal[nI][1], Val(aExternal[nI][2]))
			aEval(oRpcSrv:CallProc("SmSlaves"), {|aItem| aAdd(aSlaves, aItem)})
			oRpcSrv:Disconnect()
		EndIf
	Next
EndIF

Conout("Slaves obtidos:")
For nI := 1 To Len(aSlaves)
	Conout("	IP: " + aSlaves[nI, 1] + " porta: " + aSlaves[nI, 2])
Next
Conout("Fim Slaves")

Return aSlaves

Function SmSlaves(cNetWork)
Local aRet       := {}
Local cNet
Default cNetWork := "ServerNetwork"
cNet       := AllTrim(GetPvProfString(cNetWork,"servers","",cIniFile))

If !Empty(cNet)
	aRet := XSELECT #(Upper(AllTrim(GetPvProfString(pTab1,"Server","",cIniFile)))) ;
				, #(Alltrim(GetPvProfString(pTab1,"Port","",cIniFile))) ;
			FROM (ARR StrToKArr(cNet, ","))
EndIf

Return aRet

#IFNDEF TOP
Static Function DefFolder(cCnpj, aFolders)
Local nI

For nI := 1 To Len(aFolders)
	MakeDir("\DATABASES\"+AllTrim(cCnpj)+"\"+aFolders[nI])
	BTCopy("\DEFAULTDATA\"+aFolders[nI],"\DATABASES\"+AllTrim(cCnpj)+aFolders[nI])
Next

Return
#ENDIF

Function SaaSLicAdd(aDados, lCadeia, lAchou)
Local aRet       		:= {}
Local lRet       		:= .T.
Local cDirFirst  		:= AllTrim(GetPvProfString(GetEnvServer(),"DIRFIRSTBT","D:\MP8FIRST",cIniFile))
Local cHelpSrv   		:= AllTrim(GetPvProfString(GetEnvServer(),"HelpServer","",cIniFile))
Local cUrlSrv    		:= AllTrim(GetPvProfString(GetEnvServer(),"URLSERVER","",cIniFile))
Local cUrlAcesso 		:= AllTrim(GetPvProfString(GetEnvServer(),"URLACESSO","",cIniFile))
Local cProgram   		:= AllTrim(GetPvProfString(GetEnvServer(),"PROGRAM","",cIniFile))
Local cBaseREST         := AllTrim(GetPvProfString(GetEnvServer(),"URLREST","",cIniFile))
Local cTopServer		:= AllTrim(GetPvProfString(GetEnvServer(),"TOPSERVER","",cIniFile))
Local nTopPort			:= Val(AllTrim(GetPvProfString(GetEnvServer(),"TOPPORT","7890",cIniFile)))
Local cRestInstance
Local cDebug			:= AllTrim(GetPvProfString(GetEnvServer(),"FIRSTDEBUG","",cIniFile))
Local cPorta     		:= AllTrim(GetPvProfString("TCP","PORT","",cIniFile))
Local cDataSource		:= AllTrim(GetPvProfString("DBCREATOR","DATASOURCE","",cIniFile))
Local cUserName			:= AllTrim(GetPvProfString("DBCREATOR","USERNAME","",cIniFile))
Local cPassword			:= AllTrim(GetPvProfString("DBCREATOR","PASSWORD","",cIniFile))
Local cLoginAut			:= AllTrim(GetPvProfString("DBCREATOR","LOGINAUTHENTICATION","",cIniFile))
Local cDriverName		:= AllTrim(GetPvProfString("DBCREATOR","DRIVERNAME","",cIniFile))
Local cServerOdbc		:= AllTrim(GetPvProfString("DBCREATOR","SERVERODBC","",cIniFile))
Local cServerStrCon		:= AllTrim(GetPvProfString("DBCREATOR","CONNECTIONSTRING","",cIniFile))
Local cDbPath           := AllTrim(GetPvProfString("DBCREATOR","DATABASEPATH","",cIniFile))
Local cNomeBd	 		:= "FIRST_" + aDados[26] //FIRST_CNPJ ou FIRST_PLATAFORMA
Local oBd		 		:= Nil
Local aError   			:= {}
Local cMsg		 		:= ""
Local aUrl				:= {}
Local aRet2
Local aIdleSlave		:= {}
Local cJsonCallBack		:= ""
Local cHeaderRet		:= ""
Local aHeader           := {}
Local oErr
Local nDBRetry          := 150
Local lDBRet
Local uAux
Local cSQL
Local cDbId
Local aEnv

TRY
	If !Empty(cBaseREST) .And. Right(cBaseREST, 1) != "/"
		cBaseREST += "/"
	EndIf
	
	//Default lCadeia := .F.
	lCadeia := .F.
	
	ConOut("Ambiente não encontrado! criando novo ambiente")
	
	If Right(cDirFirst,1)<>"\"
		cDirFirst:= cDirFirst+"\"
	EndIf

	#IFNDEF TOP
		CopyEnv(aDados[26]) // Cópia das pastas do ambiente default para criar um novo ambiente só se for ctree
	#ENDIF
	
	CONOUT("cDirFirst - " + cDirFirst)
	
	U_UpEnvINI(aDados[26], aDados[2], aDados[14], cHelpSrv, cDirFirst, .F., cBaseREST, cTopServer, nTopPort, cRestInstance, cDebug, cNomeBd) // Função para atualizar ambiente no appserver.ini do servidor master do balance

	#IFNDEF TOP
		If !Empty(aSlaves)
			If !UpEnv(aSlaves, cRPCEnv, aDados[26], aDados[2], aDados[14], cHelpSrv, cDirFirst, .F., cBaseREST, cTopServer, nTopPort, cRestInstance, cDebug, cNomeBd) // Atualiza os ambientes no appserver.ini dos servidores slaves do balance.
				lRet      := .F.
				CONOUT("Falha na criação do ambiente " +  aDados[26] )		
			EndIf
		EndIf
	#ENDIF

	aIdleSlave := SmIdleSlave()
	
	#IFDEF TOP
		If !Empty(cDbPath) .And. cNomeBD != "FIRST_EMPTYDATABASE" .And. !Empty(GetDbid("FIRST_EMPTYDATABASE"))
			Connect(, .T.)
			SmSQLRun("ALTER DATABASE FIRST_EMPTYDATABASE MODIFY NAME = " + cNomeBd)
			cDbId := GetDbid("FIRST_EMPTYDATABASE")
			dbCloseArea()
			If !Empty(cDbId)
				TRY
					//Deu deu
					cDbId := GetDbid(cNomeBd)
				CATCH
					//Não deu não vai dar mais
					cDbId := nil
				ENDTRY
				createEmpty()
			EndIf
		EndIf

		oBd := SmDbLib():New()
		If Empty(cDbId)
			If cNomeBD != "FIRST_EMPTYDATABASE" .Or. Empty(cDbPath)
				Connect(, .T.)
				lDBRet := Empty(GetDbid(cNomeBD))
				ConOut("Banco de dados não existe? " + cValToChar(lDbRet))
				If lDBRet
					SmSQLRun("CREATE DATABASE " + cNomeBD + "  COLLATE Latin1_General_CI_AI",, chkErr())
					lDBRet := Empty(GetDbid(cNomeBD))
					While lDBRet .And. nDBRetry > 0
					//While (lDBRet := Empty(oBd:CreateDb(cNomeBd, cDataSource, cUserName, cPassword, cLoginAut, @aError))) ;
						//.And. nDBRetry > 0
					//
					nDBRetry--
					ConOut("******TENTANDO CRIAR O BANCO DE NOVO************")
					Sleep(2000)
						SmSQLRun("CREATE DATABASE " + cNomeBD + "  COLLATE Latin1_General_CI_AI",, chkErr())
						lDBRet := Empty(GetDbid(cNomeBD))
				EndDo
				EndIf
			Else
				If Right(cDbPath, 1) != "\" .And. Right(cDbPath, 1) != "/"
					cDbpath += "\"
				EndIf
				ConOut("CRIANDO EMPTY ENVIRONMENT")
				uAux := FWUUIDV1()
				cSQL := "CREATE DATABASE " + cNomeBD
				cSQL += " ON (NAME = '" + cNomeBD + "', FILENAME = '" + cDbPath + uAux
				cSQL += ".mdf') LOG ON(NAME = '" + uAux+ "_log', FILENAME = '" + cDbPath + uAux
				cSQL += "_log.ldf')"
				SmSQLRun(cSQL)
				lDBRet := Empty(GetDbid(cNomeBD))
			EndIf
	
			If lDBRet
				UserException("Erro ao criar o Banco de Dados: " + cValtochar(aError[1]) + " - " + aError[2])
			Else
				ConOut("Banco de Dados criado com sucesso.")
			EndIf
		EndIf

		If Empty(oBd:CreateOdbc(cNomeBd, cServerOdbc, cDriverName, cLoginAut, @aError))
			UserException("Erro ao criar o ODBC: " + cValtochar(aError[1]) + " - " + aError[2])
		Else
			ConOut("ODBC criado com sucesso.")
		EndIf
	#ENDIF

	
	//Para garantir que o .ini já está atualizado no slave que receberá a chamada
	aEnv := FWDBEnvInfo(aDados[26])
	FWInsertEnv(aDados[26], aEnv)
	If callSlave(aIdleSlave, "Environment", "FWInsertEnv", aDados[26], aEnv)
		ConOut("Apserver.ini atualizado com sucesso")
	Else
		UserException("Erro ao tentar atualizar appserver.ini de slave")
	EndIf
	aSize(aEnv, 0)

	If cNomeBD != "FIRST_EMPTYDATABASE"
		If callSlave(aIdleSlave, aDados[26], "SmCreateLic", aDados[1], aDados[15])
			ConOut("Serial Key gravado com sucesso.")
		Else
			UserException("Erro ao gravar Serial Key. CNPJ: " + cValtoChar(aDados[1]) + ". chave: " + cValtoChar(aDados[15]))
		EndIf
	EndIf

	callSlave(aIdleSlave, aDados[26], "FirstImportDB")

	If cNomeBD != "FIRST_EMPTYDATABASE"
		If aDados[16]
			aUrl := STRTOKARR(cUrlAcesso, ":")
			If Empty(aUrl)
				aAdd(aUrl, "localhost")
			ElseIf Empty(aUrl[1])
				aUrl[1] := "localhost"
			EndIf
			If Len(aUrl) < 2
				aAdd(aUrl, "8080")
			EndIf
			aRet2 := callSlave(aIdleSlave, aDados[26], "FWAddOAuth", "Fly01", aUrl[1], Val(aUrl[2]), aUrl[1], Val(aUrl[2]))
			If ValType(aRet2) != "A" .Or. Len(aRet2) < 2 .Or. Empty(aRet2[1]) .Or. Empty(aRet2[2])
				Conout("[WEBSAAS] reposta inválida do FwAddOAuth: " + valtype(aRet2))
				ConOut("[WEBSAAS] Slave: " + aIdleSlave[1] + ":" + aIdleSlave[2])
				ConOut("[WEBSAAS] Slave: " + aIdleSlave[1] + ":" + aIdleSlave[2])
				ConOut("[WEBSAAS] URL: " + aUrl[1] + ":" + aUrl[2])
				UserException("Respsota inválida do FwAddOAuth: " + valtype(aRet2))
			Else
				Conout("[WEBSAAS] Oauth gerado com sucesso!")
			EndIf
			cTmp := ChgAdmPsw(aIdleSlave, AllTrim(aDados[26]), aDados[11])
		Else
			Conout("[WEBSAAS] Não foi solicitado fly01 para " + Alltrim(aDados[26]))
		EndIf
	Else
		cTmp := ""
	EndIf

	Default aRet2 := {"", "", ""}
	aAdd(aRet, "Ambiente Criado com Sucesso " + aDados[26])				//01 
	aAdd(aRet, .T.)															//02
	aAdd(aRet, .T.)															//03
	aAdd(aRet, AllTrim(aDados[1]))											//04
	aAdd(aRet, cUrlAcesso)													//05
	aAdd(aRet, cUrlSrv)														//06
	aAdd(aRet, cPorta)														//07
	aAdd(aRet, AllTrim(aDados[26]))											//08
	aAdd(aRet, cProgram)														//09
	aAdd(aRet, "Administrador")												//10
	aAdd(aRet, cTmp)		//11
	aAdd(aRet, aRet2[2]) //[12]: USR_CONKEY								//12
	aAdd(aRet, aRet2[3]) //[13]: USR_CONSEC								//13
	aAdd(aRet, cUrlSrv)	//14
	aAdd(aRet, cPorta)	//15

	ConOut("[WEBSAAS] Smchkver em " + aIdleSlave[1] + ":" + aIdleSlave[2]) 

	callSlaveAsync(aIdleSlave, aDados[26], "Smchkver", "01", "01", .T., aDados, aRet)
	
	aAdd(aRet, lRet)		//16
	If !Empty(cDbPath)
		createEmpty()
	EndIf
CATCH TO oErr
	cError := SmTrtMsgErr(oErr)
	ConOut("[WEBSAAS] Erro ao tentar criar " + AllTrim(aDados[26]))
	ConOut("[WEBSAAS] " + cError)
	DestroyEnv(aDados[26], aDados[1])
	lRet := .F.
ENDTRY

If !lRet
	If !Empty(aError)
		cMsg := aError[2]
	Else
		cMsg := ""
	EndIf
	
	aAdd(aRet, "Não foi possível criar ambiente " + aDados[26] + ":" + cMsg)	//01
	aAdd(aRet, .F.)																	//02
	aAdd(aRet, .F.)																	//03
	aAdd(aRet, AllTrim(aDados[1]))													//04
	aAdd(aRet, "")																	//05
	aAdd(aRet, "")																	//06
	aAdd(aRet, "")																	//07
	aAdd(aRet, AllTrim(aDados[26]))													//08
	aAdd(aRet, "")																	//09
	aAdd(aRet, "")																	//10
	aAdd(aRet, "")																	//11
	aAdd(aRet, "") //USR_CONKEY														//12
	aAdd(aRet, "") //USR_CONSEC														//13
	aAdd(aRet, cUrlSrv)	//14
	aAdd(aRet, cPorta)	//15
EndIf

If !lRet
	If Len(aDados) >= 24
		cJsonCallBack := '{'
		If Len(aRet) < 13
			cJsonCallBack += '"Msg":' + SmObj2Json(cError) + ','
			cJsonCallBack += '"lExist":' + SmObj2Json(.F.) + ','
			cJsonCallBack += '"lCreated":' + SmObj2Json(.F.) + ','
			cJsonCallBack += '"Cnpj":' + SmObj2Json(aDados[1]) + ','
			cJsonCallBack += '"plataforma":' + SmObj2Json(aDados[26]) + ','
			cJsonCallBack += '"serialKey":' + SmObj2Json(aDados[15]) + ','
		Else
			cJsonCallBack += '"Msg":' + SmObj2Json(aRet[1]) + ','
			cJsonCallBack += '"lExist":' + SmObj2Json(lAchou) + ','
			cJsonCallBack += '"lCreated":' + SmObj2Json(lRet) + ','
			cJsonCallBack += '"Cnpj":' + SmObj2Json(aRet[4]) + ','
			cJsonCallBack += '"plataforma":' + SmObj2Json(aDados[26]) + ','
			cJsonCallBack += '"UrlAcesso":' + SmObj2Json(aRet[5]) + ','
			cJsonCallBack += '"Servidor":' + SmObj2Json(aRet[6]) + ','
			cJsonCallBack += '"Porta":' + SmObj2Json(aRet[7]) + ','
			cJsonCallBack += '"Ambiente":' + SmObj2Json(aRet[8]) + ','
			cJsonCallBack += '"Programa":' + SmObj2Json(aRet[9]) + ','
			cJsonCallBack += '"Usuario":' + SmObj2Json(aRet[10]) + ','
			cJsonCallBack += '"Senha":' + SmObj2Json(aRet[11]) + ','
			cJsonCallBack += '"Conkey":' + SmObj2Json(aRet[12]) + ','
			cJsonCallBack += '"Consec":' + SmObj2Json(aRet[13]) + ','
			cJsonCallBack += '"serialKey":' + SmObj2Json(aDados[15]) + ','
		EndIf
		cJsonCallBack += '}'
		ConOut("[WEBSAAS] Enviando callback para " + aDados[24])
		ConOut(cJsonCallBack)
		cHeaderRet := ""
		aadd(aHeader,'User-Agent: Mozilla/4.0 (compatible; Protheus '+GetBuild()+')')
		aadd(aHeader,'Content-Type: application/json')
		HttpPost(aDados[24], "", cJsonCallBack,  120, aHeader, @cHeaderRet)
		Conout("Callback finalizado")
		Conout(cHeaderRet)
	EndIf
EndIf

Return aRet

Function SmEndCrt(aDados, aRet)
Local cHeader  := ""
Local cUri
Local cProxyServer
Local cParams
Local cRet

ConOut("FINALIZANDO CRIAÇÃO DE AMBIENTE " + aDados[26])
If Left(aDados[26], 13) != "EMPTYDATABASE"
	OpenTable()
	
	If ValType(aRet) == "A" .And. ValType(aTail(aRet)) == "L" ;
		.And. aTail(aRet) .And. dbSeek(Padr(aDados[26], 60))
		//
		cProxyServer := FWRestProxy()
		If !Empty(cProxyServer)
			cParams := '{"id":"' + cUri + '"}'
			cRet := HttpPost(cProxyServer + "/uri", "", cParams, 2, {"Content-Type: application/json"}, @cHeader)
			ConOut(cHeader)
			Conout(cRet) 
		EndIf
		//Se algum dos appservers compatilham a mesma protheus_data,
		//Então é necessário pesquisar novamente se o registro já foi incluído
		cUri := SmWriteUri(aDados[26]) //Gravar uris
		RecLock("AMBIENTE", .F.)
		AMBIENTE->SERVER	:= aRet[Len(aRet)-2]
		AMBIENTE->PORT		:= aRet[Len(aRet)-1]
		AMBIENTE->CNPJ		:= aDados[26] //Self:Cliente:Cnpj
		AMBIENTE->RAZAO		:= aDados[2] //Self:Cliente:RazaoSocial 
		AMBIENTE->ENDERECO	:= aDados[3] //Self:Cliente:Endereco
		AMBIENTE->BAIRRO 	:= aDados[4] //Self:Cliente:Bairro
		AMBIENTE->CIDADE 	:= aDados[5] //Self:Cliente:Cidade
		AMBIENTE->CEP   	:= aDados[6] //Self:Cliente:CEP
		AMBIENTE->UF 		:= aDados[7] //Self:Cliente:UF
		AMBIENTE->IE 		:= aDados[8] //Self:Cliente:IE
		AMBIENTE->CONTATO 	:= aDados[9] //Self:Cliente:Contato
		AMBIENTE->TELEFONE 	:= aDados[10] //Self:Cliente:Telefone
		AMBIENTE->EMAIL 	:= aDados[11] //Self:Cliente:email
		AMBIENTE->DTINCL 	:= MSDate()
		AMBIENTE->HRINCL    := Time()
		If aDados[16]
			AMBIENTE->CODTOTVS	:= "FLY01"
		Else
			AMBIENTE->CODTOTVS	:= aDados[12] //Self:Cliente:CodigoToHtvs
		EndIf
		Default aDados[13] := "01"
		AMBIENTE->LOJATOTVS	:= aDados[13] //Self:Cliente:LojaTotvs
		MSUnlock()
		ConOut("[SMCHKVER] Criação " + aDados[26] + " do ambiente finalizada com sucesso!")
	Else
		DestroyEnv(aDados[26], aDados[1])
	EndIf
	
USE
EndIf

Return

Function SmWriteUri(cPlataforma)
Local cRestInstance		:= AllTrim(GetPvProfString(GetEnvServer(),"RESTINSTANCE", "",cIniFile))
Local lRet              := .T.

Conout("[WEBSAAS] Criando uri para " + cPlataforma)

FWAddUri("URI" + cPlataforma, "/" + cPlataforma + "/", cRestInstance, cPlataforma, "2")

Return cPlataforma

Function AddSaaSChk()
Local aSlaves := GetSlaves()
Local nCount  := 1
Local nLen    := Len(aSlaves)
Local cNewServer := AllTrim(GetPvProfString(GetEnvServer(),"NEWSERVER","",cIniFile))
Local aNewServer := StrToKarr(cNewServer, ":")
Local oServer
Local aRet     := {0,0}
Local aRet0
Local nI

AddSaSChk2()
For nI := 1 to nLen
	If !Empty(aSlaves[nI, 1]) .And. !Empty(aSlaves[nI, 2])
		oServer := FWRPC():New(aSlaves[nI, 1], Val(aSlaves[nI, 2]), GetEnvServer())
		If oServer:Connect()
			oServer:CallProc("AddSaSChk2")
			oServer:Disconnect()
			nCount++
		EndIf
		FreeObj(oServer)
	EndIf
Next nI
aRet[1] += nCount
aRet[2] += nLen+1

If !Empty(cNewServer)
	oServer := TRpc():New( GetEnvServer() )
	If oServer:Connect(aNewServer[1], Val(aNewServer[2]))
		aRet0 := oServer:CallProc("AddSaaSChk")
		aRet[1] += aRet0[1]
		aRet[2] += aRet0[2]
		oServer:Disconnect()
	EndIf
	FreeObj(oServer)
EndIf
Return aRet

Function AddSaSChk2()
	FWWritePrfString("Environment","SCOPE","TOTVS_SAAS", .T.)
Return


//*** Provisoriamente static ate passar a funcao para outro programa tirando do smLogin.prw.
STATIC Function EscapeGET(cParam)
Local cRet       := ""
Local cHexa      := "0123456789ABCDEF"
Local cChar
Local nChar
Local nI

For nI := 1 To Len(cParam)
	cChar := SubStr(cParam, nI, 1)
	If cChar $ " :/<>#%{}|\^~[]`;?:@=&$"
		nChar := Asc(cChar)
		cRet += "%"+SubStr(cHexa, 1 + Int(nChar / 16), 1)+SubStr(cHexa, 1 + Int(nChar % 16), 1)
	Else
		cRet += cChar
	EndIf
Next

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ChgAdmPsw ºAutor  ³WILSON JORGE TEDOKONº Data ³  04/05/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualiza senha do ADM                                       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ChgAdmPsw(aIdleSlave, cCnpj, cEmail)
Local cSrvSlave  := ""
Local cPortSlave := ""
Local aChar      := {"!A","!B","!C","!D","!E","@A","@B","@C","@D","@E","#A","#B","#C","#D","#E","$A","$B","$C","$D","$E","&A","&B","&C","&D"}
Local cTime      := TIME()
Local cPsw       := Right(cTime,2)+ aChar[Val(Left(cTime,2))+1] + SubStr(cTime,4,2) // Segundos + Posição do Array aChar + Minutos
Local lRet       := .T.
Local oServer    

cSrvSlave := aIdleSlave[1]
cPortSlave := aIdleSlave[2]

If !Empty(cSrvSlave) .And. !Empty(cPortSlave)
	ConOut("Criando objeto do tipo FWRpc...")
	// Verificar função para Conectar em outro server
	// Conectar no server slave - server, porta
	Conout(" Server    - " + cSrvSlave)
	Conout(" Porta     - " + cPortSlave)
	Conout(" Ambiente  - " + cCnpj)

	oServer := TRpc():New( cCnpj )
	If oServer:Connect(cSrvSlave, Val(cPortSlave))
	
		// Conectando ao servidor
		ConOut("Conectando ao servidor: " + cSrvSlave + " - Porta: " + cPortSlave)
	 	// Executando Funcao
	 	If !oServer:CallProc("PswUserSave", "ADMIN", cPsw, "", "serie1@totvs.com.br")
		 	ConOut("Não foi possível executar a função PswUserSave  no ambiente " + cCnpj)
			lRet := .F.
		EndIf

		// Desconectando do servidor
	 	ConOut("Desconectando do servidor...")
		oServer:Disconnect()
	Else 
		lRet := .F.
		ConOut("Conexao indisponivel com o servidor: " + cSrvSlave)
	EndIf
EndIf

If !lRet 
	cPsw := ""
EndIf

Return cPsw

Static Function ReadURI(nCount, cHTTPREST)
Local aRet      := {}
Local nI        := 1

For nI := 1 to nCount
	aAdd(aRet,GetPvProfString(cHTTPREST, "URI_" + AllTrim(Str(nI)), "", cIniFile))
	ConOut(aRet[nI])
Next nI

Return aRet

Static Function DestroyEnv(cPlataforma, cCNPJ)
Local cName   := cCNPJ + IIF(cPlataforma == cCNPJ, "", "_" + cPlataforma)
Local cDBName := "FIRST_" + cName
Local nDB
Local aTables
Local nDomain

nDB := TCLink("@!!@MSSQL/"+cDBName)
aTables :={"SYS_GRP_ACCESS","SYS_GRP_ACCRESTRIC","SYS_GRP_ACESSIB","SYS_GRP_FILIAL","SYS_GRP_GROUP" ;
				,"SYS_GRP_MODULE","SYS_GRP_PRINTER","SYS_GRP_WORK_PAPER","SYS_POL_COMMUNIC","SYS_POL_FLG_IDENTY" ;
				,"SYS_POL_OAUTH","SYS_POL_POLICE","SYS_POL_PROTHEUS","SYS_POL_RULES_VIOL","SYS_POL_SAML" ;
				,"SYS_RULES","SYS_RULES_BUTTONS","SYS_RULES_FEATURES","SYS_RULES_GRP_GLO","SYS_RULES_GRP_RULES", ;
				"SYS_RULES_TRANSACT","SYS_RULES_USR_GLO","SYS_RULES_USR_RULES","SYS_USR","SYS_USR_ACCESS", ;
				"SYS_USR_ACCRESTRIC","SYS_USR_ACESSIB","SYS_USR_FILIAL","SYS_USR_GROUPS","SYS_USR_LOGCFG", ;
				"SYS_USR_MODULE","SYS_USR_OAUTH","SYS_USR_PAPER","SYS_USR_PRINTER","SYS_USR_SSIGNON", ;
				"SYS_USR_SUPER","SYS_USR_VINCFUNC","SYSTEM_INFO", ;
				"SIGAMAT","PROFILE","SX6","SYSMEMO","SYSTEM_INFO","XB4","XB5"}
ConOut(cDBName)
If nDB >= 0
	TCSQLExec("DELETE FROM SYSMEMO")
	TCSQLExec("DELETE FROM SYSTEM_INFO")
	AEval(aTables, {|ct| TCSQLExec("DROP TABLE " + ct), TCRefresh(ct)})
	TCUnlink(nDB)
Else
	ConOut("NÃO FOI POSSÍVEL DESTRUIR O BANCO DE DADOS")
EndIf

MakeDir("\ENVERRORS")
FRename("\DATABASES\"+AllTrim(cName), "\ENVERRORS\"+AllTrim(cName) + "_" + DTOS(DATE()) + STRTRAN(TIME(), ":", ""))
Connect(, .T.)
FWSetMainConn()
SmMemoWrite("\system\DROPDB.SQL", "DROP DATABASE FIRST_" + cName + ";" + CRLF, .T.)
nDomain   := FWDomainConn("AMBIENTE")
TCSQLExec("DELETE FROM AMBIENTE WHERE PLATFORM = " + Any2DbStr(cCNPJ))
//O comando abaixo pode ser que funcione, pode ser que não. Depende das permissões do usuário
ConOut("Dados do ambiente " + cName + " excluídos")
FWDomainConn(nDomain)
Return	


Static function callSlave(aIdleSlave, cEnv, cFunc, p1, p2, p3, p4, p5, p6, p7, p8)

Return _callSlave(aIdleSlave, cEnv, cFunc, .T., p1, p2, p3, p4, p5, p6, p7, p8)

Static function callSlaveAsync(aIdleSlave, cEnv, cFunc, p1, p2, p3, p4, p5, p6, p7, p8)

Return _callSlave(aIdleSlave, cEnv, cFunc, .F., p1, p2, p3, p4, p5, p6, p7, p8)

Static function _callSlave(aIdleSlave, cEnv, cFunc, lSync, p1, p2, p3, p4, p5, p6, p7, p8)
Local oRpcSrv
Local lLocal := Empty(aIdleSlave)
Local lRet   := .T.

If !lLocal
	oRpcSrv := TRpc():New(cEnv)
	lLocal := !oRpcSrv:Connect(aIdleSlave[1], Val(aIdleSlave[2]))
EndIf

If lLocal
	lRet := StartJob(cFunc, cEnv, lSync, p1, p2, p3, p4, p5, p6, p7, p8)
	oRpcSrv:Disconnect()
	FreeObj(oRPCSrv)
ElseIf lSync
	lRet := oRpcSrv:CallProc(cFunc, p1, p2, p3, p4, p5, p6, p7, p8)
Else
	lRet := oRpcSrv:StartJob(cFunc, .F., p1, p2, p3, p4, p5, p6, p7, p8)
EndIf

Return lRet

Static oTbFCab
Static Function OpenTable()
Local lRet     := .T.
Local aFields
Local aIndexes
Local nDomain

Connect(, .T.)
nDomain := FWDomainConn("AMBIENTE")
If Select("AMBIENTE") == 0
	dbSelectArea(0)
	If oTbFCab == Nil
		aFields  := { ;
			{'SERVER'	,'C',080,0}, ;
			{'PORT'		,'C',005,0}, ;
			{'CNPJ'		,'C',014,0}, ;
			{'RAZAO'	,'C',120,0}, ;
			{'ENDERECO'	,'C',070,0}, ;
			{'BAIRRO'	,'C',030,0}, ;
			{'CIDADE'	,'C',060,0}, ;
			{'CEP'		,'C',008,0}, ;
			{'UF'		,'C',002,0}, ;
			{'IE'		,'C',018,0}, ;
			{'CONTATO'	,'C',045,0}, ;
			{'TELEFONE'	,'C',015,0}, ;
			{'EMAIL'	,'C',040,0}, ;
			{'DTINCL'	,'D',008,0}, ;
			{'HRINCL'	,'C',005,0}, ;
			{'ULTACESSO','D',008,0}, ;
			{'HRULTACES','C',005,0}, ;
			{'CODTOTVS' ,'C',006,0}, ;
			{'LOJATOTVS','C',002,0}, ;
			{'PLATFORM' ,'C',060,0}  ;
		}

		aIndexes := {}
		aAdd(aIndexes, {"01",{"PLATFORM"}})
		aAdd(aIndexes, {"02",{"CNPJ"}})

		oTbFCab := FWBuildDDLTbl("AMBIENTE", aFields, aIndexes)
	EndIf
	lRet := oTbFCab:OpenTable()
EndIf
FWDomainConn(nDomain)

If lRet
	dbSelectArea("AMBIENTE")
	dbSetorder(1)
EndIf

Return lRet

//Inicia a criação de ambiente
Static Function initEnv(aDados, cError)
Local lRet := .T.

FWBeginCritical("CREATEENV")
If OpenTable() .And. dbSeek(Padr(aDados[26], 60))
	lRet := .F.
	If Empty(CNPJ)
		cError := "ambiente em processo de criação! " + AllTrim(aDados[26])
	Else
		cError := "ambiente já existe! " + AllTrim(aDados[26])
	EndIf
Else
	RecLock("AMBIENTE", .T.)
	PLATFORM := aDados[26]
	MSUnlock()
	StartJob("SaaSLicAdd", GetEnvServer(),.F., aDados)
EndIf
FWEndCritical("CREATEENV")

Return lRet

//Exclui um ambiente existente
Static Function exclEnv(cIdEnv, cError)
Local lRet := .F.

If !OpenTable()
	SMTHROW TYPE "SERVERERROR" ERROR "Não foi possível abrir a tabela de ambientes"
ElseIf !dbSeek(Padr(cIdEnv, 60))
	SMTHROW TYPE "NOTFOUND" ERROR "ambiente " + cIdEnv + " não encontrado!"
//ElseIf Empty(CNPJ)
//	cError := "ambiente em processo de criação! " + AllTrim(cIdEnv)
Else
	FWRemUri("URI" + cIdEnv)
	lRet := .T.
	DestroyEnv(cIdEnv, Alltrim(AMBIENTE->CNPJ))
Endif

Return lRet

Static Function isEnvCreator()

If Empty(GetPvProfString("DBCREATOR","DATASOURCE", "",cIniFile))
	SMTHROW TYPE "INVALIDREQUEST" ERROR "Este servidor não está habilitado a criar ambientes!"
EndIf

Return

Static Function CreateEmpty()
Local aEmptyDB          := {}

	FWBeginCritical("CREATEEMPTYDATABASE")
	If Empty(GetDbid("FIRST_EMPTYDATABASE"))
		aAdd(aEmptyDB, "EMPTYDATABASE")	//011
		aAdd(aEmptyDB, "")				//022
		aAdd(aEmptyDB, "")				//033
		aAdd(aEmptyDB, "")				//044
		aAdd(aEmptyDB, "")				//055
		aAdd(aEmptyDB, "")				//066
		aAdd(aEmptyDB, "")				//077
		aAdd(aEmptyDB, "")				//088
		aAdd(aEmptyDB, "")				//099
		aAdd(aEmptyDB, "")				//100
		aAdd(aEmptyDB, "")				//111
		aAdd(aEmptyDB, "")				//122
		aAdd(aEmptyDB, "")				//133
		aAdd(aEmptyDB, "")				//144
		aAdd(aEmptyDB, "")				//155
		aAdd(aEmptyDB, .T.)				//166
		aAdd(aEmptyDB, "")				//177
		aAdd(aEmptyDB, "")				//188
		aAdd(aEmptyDB, "")				//199
		aAdd(aEmptyDB, "")				//200
		aAdd(aEmptyDB, "")				//211
		aAdd(aEmptyDB, "")				//222
		aAdd(aEmptyDB, "")				//233
		aAdd(aEmptyDB, "")				//244
		aAdd(aEmptyDB, "001")			//255
		aAdd(aEmptyDB, "EMPTYDATABASE")	//266
		StartJob("SaaSLicAdd", GetEnvServer(),.F., aEmptyDB)
	EndIf
	FWEndCritical("CREATEEMPTYDATABASE")
Return

Static Function GetDbid(cDb)
Local cDbId
SmSQlExec("SELECT db_id('" + cDb + "') IDDB")
If !Eof() .And. !Empty(IDDB)
	cDbId := IDDB
Endif
ConOut("Id do banco de dados: " + cValTOcHAR(CdBiD))
dbCloseArea()

Return cDbid

Static Function chkErr()

Return {|cMsg| "COULD NOT OBTAIN EXCLUSIVE LOCK" $ Upper(cMsg)}