#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"       

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ ALUFIS33 ³ AUTOR ³ Alex Borges(MRC)      ³ DATA ³ 31/07/15 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ Programa Conecta com WS com a Pibernat.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ SIGAEIC                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Importacao - PROJETO A008/15 - Chamado 328123              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function ALUFIS33 ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSWebServiceCrownPibernatService
------------------------------------------------------------------------------- */

WSCLIENT WSWebServiceCrownPibernatService

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD consultaDeclaracaoDespacho
	WSMETHOD consultaProcessosAverbados

	WSDATA   _URL                      AS String
	WSDATA   _HEADOUT                  AS Array of String
	WSDATA   _COOKIES                  AS Array of String
	WSDATA   cnrDeclaracaoDespacho     AS string
	WSDATA   cconsultaDeclaracaoDespachoReturn AS string
	WSDATA   cconsultaProcessosAverbadosReturn AS string

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSWebServiceCrownPibernatService
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.131227A-20140829] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSWebServiceCrownPibernatService
Return

WSMETHOD RESET WSCLIENT WSWebServiceCrownPibernatService
	::cnrDeclaracaoDespacho := NIL 
	::cconsultaDeclaracaoDespachoReturn := NIL 
	::cconsultaProcessosAverbadosReturn := NIL 
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSWebServiceCrownPibernatService
Local oClone := WSWebServiceCrownPibernatService():New()
	oClone:_URL          := ::_URL 
	oClone:cnrDeclaracaoDespacho := ::cnrDeclaracaoDespacho
	oClone:cconsultaDeclaracaoDespachoReturn := ::cconsultaDeclaracaoDespachoReturn
	oClone:cconsultaProcessosAverbadosReturn := ::cconsultaProcessosAverbadosReturn
Return oClone

// WSDL Method consultaDeclaracaoDespacho of Service WSWebServiceCrownPibernatService

WSMETHOD consultaDeclaracaoDespacho WSSEND cnrDeclaracaoDespacho WSRECEIVE cconsultaDeclaracaoDespachoReturn WSCLIENT WSWebServiceCrownPibernatService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<consultaDeclaracaoDespacho xmlns="http://integracaowebservice">'
cSoap += WSSoapValue("nrDeclaracaoDespacho", ::cnrDeclaracaoDespacho, cnrDeclaracaoDespacho , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</consultaDeclaracaoDespacho>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"",; 
	"DOCUMENT","http://integracaowebservice",,,; 
	"http://201.55.174.10:8088/IglobalWebService/services/WebServiceCrownPibernat")

::Init()
::cconsultaDeclaracaoDespachoReturn :=  WSAdvValue( oXmlRet,"_CONSULTADECLARACAODESPACHORESPONSE:_CONSULTADECLARACAODESPACHORETURN:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method consultaProcessosAverbados of Service WSWebServiceCrownPibernatService

WSMETHOD consultaProcessosAverbados WSSEND NULLPARAM WSRECEIVE cconsultaProcessosAverbadosReturn WSCLIENT WSWebServiceCrownPibernatService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<consultaProcessosAverbados xmlns="http://integracaowebservice">'
cSoap += "</consultaProcessosAverbados>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"",; 
	"DOCUMENT","http://integracaowebservice",,,; 
	"http://201.55.174.10:8088/IglobalWebService/services/WebServiceCrownPibernat")

::Init()
::cconsultaProcessosAverbadosReturn :=  WSAdvValue( oXmlRet,"_CONSULTAPROCESSOSAVERBADOSRESPONSE:_CONSULTAPROCESSOSAVERBADOSRETURN:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.



