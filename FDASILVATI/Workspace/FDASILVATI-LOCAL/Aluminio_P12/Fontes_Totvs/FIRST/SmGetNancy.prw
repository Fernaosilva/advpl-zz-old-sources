#include 'totvs.ch'

Function SmGetNancy(nNancyNumber)
Local cFile
Local cError     := ""
Local cWarning   := ""
Local cHost      := ""
Local nPort      := 0
Local oXml
Local aAux
Local aSrvInfo
Default nNancyNumber := ""

If nNancyNumber == "1"
	cFile := "\system\libcontrol\TOTVS.S1.GenericCallerService.exe.config"
Else
	cFile := "\system\libcontrol\lic\TOTVS.S1.LicenseManager.ServerService.exe.config"
EndIf

oXml := XmlParserFile ( cFile, "_", @cError, @cWarning )

If !SmSafeExec("GetSrvInfo",, @aAux)
	Final("Necessário atualizar o binário! Por favor contate o suporte.")
	Return .F.
EndIf
aSrvInfo := aAux

If ValType(oXml) == "O"
	cHost := SmXF(oXml:_configuration:_appSettings:_add, {"key=serverHost"})
	If ValType(cHost) == "O"
		cHost := cHost:_VALUE:TEXT
	EndIf
	nPort := SmXF(oXml:_configuration:_appSettings:_add, {"key=serverPort"})
	If ValType(nPort) == "O"
		nPort := Val(nPort:_VALUE:TEXT)
	EndIf
ElseIf !File(cFile)
	cHost := "localhost"
	If nNancyNumber == "1"
		nPort := 12345
	Else
		nPort := 40123
	EndIf
	MakeDir("\system\libcontrol\lic")
	MemoWrite(cFile,	'<?xml version="1.0" encoding="utf-8" ?>'+CRLF+;
						'<configuration>'+CRLF+;
						'	<appSettings>'+CRLF+;
						'		<add key="serverHost" value="'+cHost+'"/>'+CRLF+;
						'		<add key="serverPort" value="'+cValToChar(nPort)+'"/>'+CRLF+;
						'	</appSettings>'+CRLF+;
						'</configuration>')
EndIf

Return SmRestClient():New("http://" + cHost + ":" + cValtoChar(nPort),, 2, 1) //REST de JSON