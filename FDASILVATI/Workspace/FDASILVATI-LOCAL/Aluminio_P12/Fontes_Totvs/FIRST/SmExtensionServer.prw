#include 'totvs.ch'
#include 'ISAMQry.ch'

#define PROXY_JSON "/system/libcontrol/lic/proxy.json"
Static oExtSrv

Main Function SmProxy()
Local oExt := SmExtensionServer():New()
Local oPanel := SmPanelUtil():New("FIRST - Configuração da Proxy",,, {0, 0, 370, 800})
Local cError
Local cJson
Local oJson

oPanel:lPixel := .T.
oPanel:AddLayerC("LCOL", 20)
oPanel:AddLayerC("INFO", 80)
oPanel:AddLayerL("HEADER", 30, "INFO")
oPanel:AddLayerL("DADOS", 60, "INFO")
oPanel:AddLayerL("BOTOES", 10, "INFO")

oPanel:AddMultiGet("EDTINFO", "HEADER", "Bem vindo à configuração de proxy! " ;
			+	"Nosso Sistema necessita de acesso eventual à Internet para validar e renovar a licença.";
			+	"Dependendo de suas configurações de rede, é necessário informar dados de Proxy para " + CRLF ;
			+	"que o Sistema possa ser utilizado normalmente. Caso não conheça estas informações," + CRLF ;
			+	"por favor, contate o técnico responsável pela sua rede." ;
			,,,,,,,,,,,,,,,,.T.)

If ValType(oJson := GetProxy()) != "O"
	oJson := Array(#)
	oJson[#"Domain"] := Space(60)
	oJson[#"Ip"] := Space(60)
	oJson[#"Port"] := Space(6)
	oJson[#"User"] := Space(60)
	oJson[#"Password"] := Space(60)
Else
	TreatJson(oJson)
EndIf

/*oObject[#"ProxyConfig"] := Array(#)
oObject[#"ProxyConfig", "Domain"] := "sp01"
oObject[#"ProxyConfig", "Enabled"] := .T.
oObject[#"ProxyConfig", "Ip"] := "proxy.sp01.local"
oObject[#"ProxyConfig", "Port"] := 8080
oObject[#"ProxyConfig", "RequireAuthentication"] := .t.
oObject[#"ProxyConfig", "User"] := "thiago.santos"
oObject[#"ProxyConfig", "Password"] := "testeQuines"*/

oPanel:addSay("LBLDOM", "DADOS",,,,, "Domínio:")
oPanel:addGet("GETDOM", "DADOS",,, 130, 10, SmHMGetSet(oJson, "Domain"))
oPanel:BreakLine("DADOS")
oPanel:addSay("LBLIP", "DADOS",,,,, "IP:")
oPanel:addGet("GETIP", "DADOS",,, 130, 10, SmHMGetSet(oJson, "Ip"))
oPanel:BreakLine("DADOS")
oPanel:addSay("LBLPORT", "DADOS",,,,, "Porta:")
oPanel:addGet("GETPORT", "DADOS",,, 130, 10, SmHMGetSet(oJson, "Port"))
oPanel:BreakLine("DADOS")
oPanel:addSay("LBLUSER", "DADOS",,,,, "Usuário:")
oPanel:addGet("GETUSER", "DADOS",,, 130, 10, SmHMGetSet(oJson, "User"))
oPanel:BreakLine("DADOS")
oPanel:addSay("LBLPASS", "DADOS",,,,, "Password:")
oPanel:addGet("GETPASS", "DADOS",,, 130, 10, SmHMGetSet(oJson, "Password"),,,,,,,,,,.T.)

oPanel:AddButton("BTNCONFIRMA", "BOTOES",,, "Confirmar",, {|| VldConfirma(oJson, oPanel, oExt) }, "30%", "100%")
oPanel:AddButton("BTNCANCELA", "BOTOES",,, "Cancelar",, {|| VldCancela(oJson, oPanel, oExt) }, "30%", "100%")
oPanel:AddButton("BTNAPAGA", "BOTOES",,, "Limpar Proxy",, {|| VldLimpa(oJson, oPanel, oExt) }, "30%", "100%")

oPanel:Activate()

Return

Function SmGetExtSrv()
Default oExtSrv := SmExtensionServer():New()

Return oExtSrv

Static Function VldConfirma(oJson, oPanel, oExt)
Local cError
Local lRet       := .T.
oJson[#"Domain"] := Alltrim(oJson[#"Domain"])
oJson[#"Ip"] := Alltrim(oJson[#"Ip"])
oJson[#"Port"] := Int(Val(oJson[#"Port"]))
oJson[#"User"] := Alltrim(oJson[#"User"])
oJson[#"Password"] := Alltrim(oJson[#"Password"])

If Empty(oJson[#"Ip"])
	Help(2,"noIp", "Ip não informado!", "Informe um IP, hostname ou URL")
	lRet := .F.
EndIf

If lRet .And. (Empty(oJson[#"Port"]) .Or. !Between(oJson[#"Port"], 1, 65535))
	Help(2,"noPort", "A porta inválida!", "Informe para a porta um valor entre 1 e 65535")
	lRet := .F.
EndIf

If lRet
	oJson[#"RequireAuthentication"] := !Empty(oJson[#"User"])
	oJson[#"Enabled"] := .T.
EndIf

oExt:SetProxy(oJson, @cError)

If !Empty(cError)
	Alert(cError)
	lRet := .F.
EndIf

If lRet
	MsgInfo("Dados de proxy salvos com sucesso!")
	oPanel:Close()
Else
	TreatJson(oJson)
EndIf

Return lRet

Static Function TreatJson(oJson)

oJson[#"Domain"] := Padr(oJson[#"Domain"], 60)
oJson[#"Ip"] := Padr(oJson[#"Ip"], 60)
oJson[#"Port"] := Padr(cValToChar(oJson[#"Port"]), 6)
oJson[#"User"] := Padr(oJson[#"User"], 60)
oJson[#"Password"] := Padr(oJson[#"Password"], 60)

Return

Static Function VldCancela(oJson, oPanel, oExt)

If MsgYesNo("Deseja realmente cancelar a operação?")
	oPanel:Close()
EndIf

Return .T.

Static Function VldLimpa(oJson, oPanel, oExt)
Local nTentativas := 10
If MsgYesNo("Esta operação fará com que o Sistema não utilize proxy para o acesso às rotinas de licenciamento. Deseja realmente continuar?")
	smSysDel(PROXY_JSON)
	oPanel:Close()
EndIf

Return

CLASS SmExtensionServer
	DATA cHost
	DATA nPort
	DATA cPath
	DATA oRestClient
	DATA aSrvInfo

	METHOD New() CONSTRUCTOR
	METHOD GetActvKey()
	METHOD DecryptKey()
	METHOD ModDetalhe()
	METHOD GetHostName()
	METHOD GetHDSerial()
	METHOD GetVersion()
	METHOD GetDBVersion()
	METHOD GetOS()
	METHOD RC4Encrypt()
	METHOD RC4Decrypt(cInfo, cKey, cError)
	METHOD RegTrack()
	METHOD SetProxy()
	METHOD Sync()
ENDCLASS

//-----------------------------------------------------------------
METHOD New() CLASS SmExtensionServer
	Local cFile      := "\system\libcontrol\lic\TOTVS.S1.LicenseManager.ServerService.exe.config"
	Local cError     := ""
	Local cWarning   := ""
	Local oXml := XmlParser( NVL(SmSysGet(cFile), ""), "_", @cError, @cWarning )
	Local aAux
	If !SmSafeExec("GetSrvInfo",, @aAux)
		Final("Necessário atualizar o binário! Por favor contate o suporte.")
		Return .F.
	EndIf
	self:aSrvInfo := aAux

	If ValType(oXml) == "O"
		self:cHost := SmXF(oXml:_configuration:_appSettings:_add, {"key=serverHost"})
		If ValType(self:cHost) == "O"
			self:cHost := self:cHost:_VALUE:TEXT
		EndIf
		Default self:cHost := "localhost"
		self:nPort := SmXF(oXml:_configuration:_appSettings:_add, {"key=serverPort"})
		If ValType(self:nPort) == "O"
			self:nPort := Val(self:nPort:_VALUE:TEXT)
		EndIf
		Default self:nPort := 40123
	ElseIf !SmSysFind(cFile)
		self:cHost := "localhost"
		self:nPort := 40123
		MakeDir("\system\libcontrol\lic")
		SmSysSet(cFile,	'<?xml version="1.0" encoding="utf-8" ?>'+CRLF+;
							'<configuration>'+CRLF+;
							'  <appSettings>'+CRLF+;
							'    <add key="serverHost" value="'+self:cHost+'"/>'+CRLF+;
							'    <add key="serverPort" value="'+cValToChar(self:nPort)+'"/>'+CRLF+;
							'  </appSettings>'+CRLF+;
							'</configuration>')
	EndIf
	self:oRestClient := SmRestClient():New("http://" + self:cHost + ":" + cValtoChar(self:nPort),, 2, 1) //REST de JSON
	self:oRestClient:nTimeOut := 30
Return

METHOD GetActvKey(cURL, nProdId, cPrdSerie, cError, cRaw) CLASS SmExtensionServer
Local oObject := Array(#)
Local oProxy
Local oRet

cError := ""
oProxy := GetProxy(@cError)

If Empty(cError)
	If ValType(oProxy) == "O"
		oObject[#"ProxyConfig"] := oProxy
	EndIf
	
	oObject[#"Url"] := cURL
	oObject[#"ProdutoId"] := nProdId
	oObject[#"NumeroSerie"] := cPrdSerie
	oObject[#"NumeroSerieHd"] := self:GetHDSerial()
	oObject[#"Versao"] := self:GetVersion()
	oObject[#"NomeComputador"] := self:GetHostName()
	oObject[#"sistemaOperacional"] := self:GetOS()
	oObject[#"BancoDados"] := self:GetDBVersion()
	oObject[#"Usuario"] := Alltrim(cUsuario())
	
	oRet := self:oRestClient:Post("LicenseManagerLibrary/GetActivationKey",, oObject, @cError, @cRaw)
EndIf

Return oRet

METHOD DecryptKey(cJSON, cError) CLASS SmExtensionServer
Local aObject := Array(#)

aObject[#"EncryptedKey"] := cJSON

Return self:oRestClient:Post("LicenseManagerLibrary/DecryptKey",, aObject, @cError)

METHOD ModDetalhe(cUrl, nProdId, cPrdSerie, cUsr, oModuloCode, cError) CLASS SmExtensionServer
Local aObject := Array(#)
Local oProxy
Local oRet

cError := ""
oProxy := GetProxy(@cError)

If Empty(cError)
	If ValType(oProxy) == "O"
		aObject[#"ProxyConfig"] := oProxy
	EndIf
	
	aObject[#"Url"] := cUrl 
	aObject[#"ProdutoId"] := nProdId
	aObject[#"NumeroSerie"] := cPrdSerie
	aObject[#"Usuario"] := cUsr 
	aObject[#"ModuloRestricaoDetalhe"] := oModuloCode 
	
	oRet := self:oRestClient:Post("LicenseManagerLibrary/PostModuloRestricaoDetalhe",, aObject, @cError)
EndIf

Return oRet

/*/{Protheus.doc} GetHostName
Retorna o nome da máquina que está tentando logar ou apenas SaaS, caso o cliente for deste tipo
	
@author thiago.santos
@since 07/04/2014
@version 1.0

@return character, o nome da máquina que está tentando logar
/*/
METHOD GetHostName() CLASS SmExtensionServer
Local cRet
//O nome deve estar sempre em caixa alta, para diferenciar do nome SaaS
If AllTrim(GetPvProfString("Environment","SCOPE","",GetADV97())) == "TOTVS_SAAS"
	cRet := "SaaS"
Else
	cRet := Upper(self:aSrvInfo[1])
EndIf

Return cRet

/*/{Protheus.doc} GetHDSerial
Retorna o número do serial onde está instalado o appserver
	
@author thiago.santos
@since 07/04/2014
@version 1.0

@return character, o número serial do hd
/*/
METHOD GetHDSerial() CLASS SmExtensionServer

Return SerialNumber()

/*/{Protheus.doc} GetVersion
Retorna a versão do produto
	
@author thiago.santos
@since 07/04/2014
@version 1.0

@return character, a versão do produto
/*/
METHOD GetVersion() CLASS SmExtensionServer
Local aVersao := StrTokArr(VersaoRPO(), ".")

//Trata para garantir que a licença tenha 3 sequências de números,
//o que é diferente do padrão do FIRST que só tem duas
While Len(aVersao) < 3
	aAdd(aVersao, "00")
End

Return Join(aVersao, ".")

/*/{Protheus.doc} GetDBVersion
Obter a versão do banco de dados em execução, CTREE ou CTREESERVER, dependendo do tipo
	
@author thiago.santos
@since 07/04/2014
@version 1.0

@return character, o nome da plataforma de execução do Sistema (SO ou browser)
/*/
METHOD GetDBVersion() CLASS SmExtensionServer
Local cRet
#IFDEF TOP
Local nHandle
Local cDataBase := GetSrvProfString("TOPDATABASE", "")
Local cBD       := GetSrvProfString("TOPALIAS", "")
Local cServer   := GetSrvProfString("TOPSERVER", "")
Local lNewConn
Local nPort
	//TODO: Implementar o retorno de Versão de todos os banco de dados homologados
	//Isso é para obter a versão do banco ex: Microsfot SQL SERver 2008 RC1 Enterprise edition
	cRet := TCGetDB ( )
	If lNewConn := Empty(cRet)
		If Empty(cDataBase)
			cDataBase := GetPvProfString(GetEnvServer(), "DataBase", "", "DBACCESS")
		EndIf
		If Empty(cBD)
			cBD := GetPvProfString(GetEnvServer(), "DBAlias", "", "DBACCESS")
		EndIf
		If Empty(cServer)
			cServer := GetPvProfString(GetEnvServer(), "Server", "", "DBACCESS")
		EndIf
		If Empty(nPort)
			nPort := Val(GetPvProfString(GetEnvServer(), "DBPort", "7890", "DBACCESS"))
		EndIf
	 	nHandle := TcLink(cDataBase + "/" + cBD, cServer, nPort)
	 	cRet := TCGetDB ( )
	 EndIf
	If Left(cRet, 5) == "MSSQL"
		//TCQUERY "SELECT CONVERT(VARCHAR(254), @@version) AS VERSION" ALIAS "TRB" NEW
	ElseIf cRet == "ORACLE"
		//TCQUERY "SELECT SERVERPROPERTY('productversion'), SERVERPROPERTY('productlevel'), SERVERPROPERTY('edition')" ALIAS "TRB" NEW
	ElseIf cRet == "POSTGRES"
		//TCQUERY "select * from v$version;" ALIAS "TRB" NEW
	ElseIf cRet == "MYSQL"
		//TCQUERY "SELECT CONVERT(VARCHAR(254), @@version) AS VERSION" ALIAS "TRB" NEW
	ElseIf cRet == "SYBASE"
		//TCQUERY "SELECT CONVERT(VARCHAR(254), @@version) AS VERSION" ALIAS "TRB" NEW
	ElseIf cRet == "INFORMIX"
		//TCQUERY "SELECT owner FROM systables WHERE TABNAME= ' VERSION';" ALIAS "TRB" NEW
	ElseIf cRet == "DB2/400"
		//TCQUERY "SELECT GETVARIABLE('SYSIBM.VERSION') FROM SYSIBM.SYSDUMMY1" ALIAS "TRB" NEW
	ElseIf cRet == "DB2"
		//TCQUERY "SELECT GETVARIABLE('SYSIBM.VERSION') FROM SYSIBM.SYSDUMMY1" ALIAS "TRB" NEW
	ElseIf Empty(cRet)
		cRet := "UNKNOWN"
	EndIf
	If select("TRB") > 0
		cRet := Alltrim(TRB->VERSION)
		dbCloseArea()
	EndIf
	If lNewConn
		TCUnlink(nHandle)
	EndIf
	//----------------------
#ELSE
	//Só usamos CTREE entre as tabelas ISAM e a tendência é acabar. Não há necessidade de checar outros tipo no momento
	If Empty(GetSrvProfString("CtreeRootPath", ""))
		cRet := "CTREE"
	Else
		cRet := "CTREESERVER"
	EndIf
#ENDIF

Return cRet

/*/{Protheus.doc} GetOS
Retorna o nome do Sistema Operacional onde o appserver está sendo executado
	
@author thiago.santos
@since 07/04/2014
@version 1.0

@return character, o nome da plataforma de execução do Sistema (SO ou browser)
/*/
METHOD GetOS() CLASS SmExtensionServer

Return self:aSrvInfo[2]+" "+self:aSrvInfo[3]

METHOD RC4Encrypt(cInfo, cKey, cError) CLASS SmExtensionServer
Local oObject := Array(#)
Local cRet
oObject[#"Text"] := cInfo
oObject[#"Password"] := cKey

If !Empty(cRet := self:oRestClient:Post("Cryptography/RC4Encrypt",, oObject, @cError))
	cRet := cRet[#"Response"]
EndIf

Return cRet

METHOD RC4Decrypt(cInfo, cKey, cError) CLASS SmExtensionServer
Local oObject := Array(#)
Local cRet

oObject[#"Crypted"] := cInfo
oObject[#"Password"] := cKey

If !Empty(cRet := self:oRestClient:Post("Cryptography/RC4Decrypt",, oObject, @cError))
	cRet := cRet[#"Response"]
EndIf

Return cRet

METHOD RegTrack(cUrl, nProdId, cNroSerie, cModulo, cRotina, cUsuario, cError) CLASS SmExtensionServer
Local oObject := Array(#)
Local oProxy
Local oRet

cError := ""
oProxy := GetProxy(@cError)

If Empty(cError)
	If ValType(oProxy) == "O"
		oObject[#"ProxyConfig"] := oProxy
	EndIf
	
	oObject[#"Url"] := cUrl
	oObject[#"ProdutoId"] := nProdId
	oObject[#"NumeroSerie"] := cNroSerie
	oObject[#"Usuario"] := Alltrim(cUsuario)
	oObject[#"Modulo"] := cModulo
	oObject[#"Rotina"] := cRotina
	 
	oRet := self:oRestClient:Post("LicenseManagerLibrary/RegisterTracking",, oObject, @cError,, .T.)
EndIf

Return oRet

Function SmGetProxy(cError)
Return GetProxy(cError)

Static Function GetProxy(cError)
Local cJson
Local oRet

cError := ""

/*oObject[#"ProxyConfig"] := Array(#)
oObject[#"ProxyConfig", "Domain"] := "sp01"
oObject[#"ProxyConfig", "Enabled"] := .T.
oObject[#"ProxyConfig", "Ip"] := "proxy.sp01.local"
oObject[#"ProxyConfig", "Port"] := 8080
oObject[#"ProxyConfig", "RequireAuthentication"] := .t.
oObject[#"ProxyConfig", "User"] := "thiago.santos"
oObject[#"ProxyConfig", "Password"] := "testeQuines"*/

cJson := SmSysGet(PROXY_JSON, .T.)
If cJson != nil
	If !SmJSON2Obj(cJson, @oRet, @cError)
		oRet := nil
	EndIf
EndIf

Return oRet

METHOD SetProxy(uJson, cError) CLASS SmExtensionServer
Local cJson
Local lRet
Local lOk:= .T.

cError := ""

If ValType(uJson) == "O"
	cJson := SmObj2JSON(uJson)
ElseIf ValType(uJson) == "C"
	cJson := uJson
EndIf

If lRet := (ValType(cJson) == "C")
	If !ExistDir("\system\libcontrol\lic\")
		If !xMakeDir("\system\libcontrol\lic\")
			SmHelp(2, "", "Não foi possível criar o diretório. Verifique o local informado. ")
			lOk:= .F.
		EndIf
	EndIf
	If lOk
		cJson := SmSysSet(PROXY_JSON, cJson, .T.)
	EndIf
EndIf
Return lRet

METHOD Sync(cError) CLASS SmExtensionServer

Return //self:oRestClient:Get("LicenseManagerLibrary/Sync",, @cError,, .T.)