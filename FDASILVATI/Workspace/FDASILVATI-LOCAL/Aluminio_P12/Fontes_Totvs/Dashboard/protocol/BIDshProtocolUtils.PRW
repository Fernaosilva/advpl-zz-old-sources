#include "bifwIncs.ch"
#include "BIDshProtocol.ch"
#include "DshProtoc.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIDshRetrieveNode
Recupera um nó específico, realizando a validação pela existência dese nó filho, e
retorna o seu conteúdo, ou conteúdos em um Array, caso tenha mais de um nó com o mesmo nome.
Caso não exista esse nó, será exibido uma mensagem de erro, que poderá ser customizada.

@author		2481 - Paulo R Vieira
@version	P11 
@since		17/11/2009
@return    	Retorno do conteúdo ou o objeto nó, depende do parâmetro lContent
@paramater 	Nó raiz aonde será procurado o nó filho
@paramater 	Nome do Nó que será procurado
@parameter	Sinaliza que o nó é opcional, podendo não estar no XML. Default: .F.
@parameter	Sinaliza se deve retornar o conteúdo (em caso de .T.) ou o objeto em si (caso
contrário). Default: .T.
@paramater 	Mensagem de Erro quaso não seja encontrado o nó filho. Default: String Genérica
/*/
//-------------------------------------------------------------------------------------
function BIDshRetrieveNode(oNode, cNodeName, lOptional, lContent, cErrorMessage)
	
	Local xReturn, nInd
	
	default lOptional		:= .F.
	default lContent 		:= .T.
	default cErrorMessage 	:= STR0004 + strTran(cNodeName, "_", "") + STR0005 //"Nó ... não informado"
	
	cNodeName := upper(cNodeName)
	
	xReturn := XmlChildEx(oNode, cNodeName)
	If valType(xReturn) == "U"
		If lOptional
			xReturn := ""
		Else
			ClassException ValidacaoXML Message cErrorMessage
		EndIf
	EndIf
	
	If lContent
		If valType(xReturn) == "O"
			xReturn := xReturn:TEXT
		ElseIf valType(xReturn) == "A"
			For nInd := 1 to len(xReturn)
				xReturn[nInd] := xReturn[nInd]:TEXT
			Next
		EndIf
	EndIf
	
return xReturn

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} BIDshValidXmlProtocol
Realiza as validações necessárias em um XML de protocolo para a integração do Dashboard
com aplicações externas

@author		2481 - Paulo R Vieira
@version	P11 
@since		17/11/2009
@return    	Objeto XML parseado
@paramater 	Conteúdo do XML a ser validado
/*/
//-------------------------------------------------------------------------------------
function BIDshValidXml(cXmlContent)

	Local oXml, cError := "", cWarning := ""
	Local oApp, cRootPath, cWebPath, cFile
	
	oApp 			:= HttpSession->WIApp
	cRootPath	:= GetPvProfString(getEnvServer(), "RootPath", "", GetADV97())
	cWebPath		:= GetPvProfString(oApp:webHost(), "Path"	 , "", GetADV97())
	cRootPath	:= substr(cWebPath, len(cRootPath)+1)
	
	cFile := cRootPath + "\xsd\dashboardProtocol.xsd"
	oXml := BIFWFileIO():BIFWFileIO(cFile)
	If valType(oXml) == "O" .AND. oXml:Exists()
		XmlSVldSchema(cXmlContent, cFile, @cError, @cWarning)
		
		If !empty(cError)
			ClassException BIDshValidXml Message cError
		ElseIf !empty(cWarning)
			ClassException BIDshValidXml Message cWarning
		EndIf
	Else
		conout(STR0006 + ": " + cFile) //"Validação Dashboard manual. Arquivo XML Schema não encontrado "
	EndIf 
	
	oXml := XmlParser(cXmlContent, '_', @cError, @cWarning)
	If !empty(cError)
		ClassException BIDshValidXml Message cError
	ElseIf !empty(cWarning)
		ClassException BIDshValidXml Message cWarning	
	ElseIf valType(oXml) == "U"
		ClassException BIDshValidXml Message STR0007  + cXmlContent //"Não foi possível criar o Objeto XML. Verifique o XML: "
	EndIf
	
	// verifica se ocorreu erros
	If ! empty( cError := BIDshRetrieveNode(oXml:_Dashboard, "_Error", .T.) )
		ClassException BIDshValidXml Message STR0008 + cError //"Erro ocorrido na aplicação externa: "
	EndIf
	
return oXml