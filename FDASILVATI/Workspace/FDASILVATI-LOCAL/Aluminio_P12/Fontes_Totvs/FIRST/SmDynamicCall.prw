#include 'totvs.ch'
#include 'ISAMQry.ch'

CLASS SmDynamicCall
	DATA cNamespace
	DATA cFolder
	DATA oRestClient
	METHOD New() CONSTRUCTOR
	METHOD BaseRequest()
	METHOD PostObject()
ENDCLASS

//-----------------------------------------------------------------
METHOD New(cNameSpace, cFolder) CLASS SmDynamicCall
self:cNamespace := cNamespace
self:cFolder := cFolder
self:oRestClient := SmGetNancy("1")
Return

METHOD BaseRequest(aError) CLASS SmDynamicCall
Local aRequest := Array(#)

aRequest[#"NameSpace"] := self:cNamespace

If !Empty(self:cFolder)
	aRequest[#"Folder"] := self:cFolder
Endif

Return aRequest

METHOD PostObject(cClasse, cMetodo, aParam, aError) CLASS SmDynamicCall
Local aRequest := self:BaseRequest(@aError)

aRequest[#"Class"] := cClasse
aRequest[#"Method"] := cMetodo
aRequest[#"Parameters"] := aParam

oRet := self:oRestClient:Post("GenericCaller/Execute",, aRequest, @aError)

Return oRet

Static Function GetProxy(cError)

Return SmGetProxy(@cError)