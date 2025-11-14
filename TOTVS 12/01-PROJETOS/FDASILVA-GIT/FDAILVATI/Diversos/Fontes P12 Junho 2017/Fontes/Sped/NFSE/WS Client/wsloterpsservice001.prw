#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    http://200.201.194.78/WsNFe2/LoteRps.jws?wsdl
Gerado em        11/26/09 09:08:45
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.090116
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _LYMYDRH ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSLoteRpsService
------------------------------------------------------------------------------- */

WSCLIENT WSLoteRpsService001

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD uploadRPS
	WSMETHOD consultarSequencialRps
	WSMETHOD enviar
	WSMETHOD enviarAssincrono
	WSMETHOD consultarLote
	WSMETHOD consultarNota
	WSMETHOD setMsgAlerta                           
	WSMETHOD cancelar

	WSDATA   _URL                      AS String
	WSDATA   cmensagemXml              AS string
	WSDATA   cuploadRPSReturn          AS string
	WSDATA   cconsultarSequencialRpsReturn AS string
	WSDATA   cenviarReturn             AS string
	WSDATA   cenviarAssincronoReturn   AS string
	WSDATA   cconsultarLoteReturn      AS string
	WSDATA   cconsultarNotaReturn      AS string
	WSDATA   oWSsetMsgAlertamsgAlerta  AS LoteRpsService_Map
   	WSDATA   ccancelarReturn           AS string
   	
	/*Atributos de controle do certificado de comunicação SSL
	utilizado pelo server.(Controle do binário)*/
    WSDATA   _CERT                     AS string OPTIONAL 
    WSDATA   _PRIVKEY                  AS string OPTIONAL 
    WSDATA   _PASSPHRASE               AS string OPTIONAL    	
    
ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSLoteRpsService001
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.080806P-20090121] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSLoteRpsService001
	::oWSsetMsgAlertamsgAlerta := LoteRpsService_MAP():New()
Return

WSMETHOD RESET WSCLIENT WSLoteRpsService001
	::cmensagemXml       := NIL 
	::cuploadRPSReturn   := NIL 
	::cconsultarSequencialRpsReturn := NIL 
	::cenviarReturn      := NIL 
	::cenviarAssincronoReturn := NIL 
	::cconsultarLoteReturn := NIL 
	::cconsultarNotaReturn := NIL 
	::oWSsetMsgAlertamsgAlerta := NIL 
	::ccancelarReturn    := NIL 
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSLoteRpsService001
Local oClone := WSLoteRpsService001():New()
	oClone:_URL          := ::_URL 
	oClone:cmensagemXml  := ::cmensagemXml
	oClone:cuploadRPSReturn := ::cuploadRPSReturn
	oClone:cconsultarSequencialRpsReturn := ::cconsultarSequencialRpsReturn
	oClone:cenviarReturn := ::cenviarReturn
	oClone:cenviarAssincronoReturn := ::cenviarAssincronoReturn
	oClone:cconsultarLoteReturn := ::cconsultarLoteReturn
	oClone:cconsultarNotaReturn := ::cconsultarNotaReturn
	oClone:oWSsetMsgAlertamsgAlerta :=  IIF(::oWSsetMsgAlertamsgAlerta = NIL , NIL ,::oWSsetMsgAlertamsgAlerta:Clone() )
	oClone:ccancelarReturn := ::ccancelarReturn
Return oClone

// WSDL Method uploadRPS of Service WSLoteRpsService001

WSMETHOD uploadRPS WSSEND cmensagemXml WSRECEIVE cuploadRPSReturn WSCLIENT WSLoteRpsService001
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<q1:uploadRPS xmlns:q1="http://www.w3.org/2001/XMLSchema">'
cSoap += WSSoapValue("mensagemXml", ::cmensagemXml, cmensagemXml , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += "</q1:uploadRPS>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"",; 
	"RPCX","http://200.201.194.78/WsNFe2/LoteRps.jws",,,; 
	"http://200.201.194.78/WsNFe2/LoteRps.jws")

::Init()
::cuploadRPSReturn   :=  WSAdvValue( oXmlRet,"_UPLOADRPSRETURN","string",NIL,NIL,NIL,"S",NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method consultarSequencialRps of Service WSLoteRpsService001

WSMETHOD consultarSequencialRps WSSEND cmensagemXml WSRECEIVE cconsultarSequencialRpsReturn WSCLIENT WSLoteRpsService001
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<q1:consultarSequencialRps xmlns:q1="http://www.w3.org/2001/XMLSchema">'
cSoap += WSSoapValue("mensagemXml", ::cmensagemXml, cmensagemXml , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += "</q1:consultarSequencialRps>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"",; 
	"RPCX","http://200.201.194.78/WsNFe2/LoteRps.jws",,,; 
	"http://200.201.194.78/WsNFe2/LoteRps.jws")

::Init()
::cconsultarSequencialRpsReturn :=  WSAdvValue( oXmlRet,"_CONSULTARSEQUENCIALRPSRETURN","string",NIL,NIL,NIL,"S",NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method enviar of Service WSLoteRpsService001

WSMETHOD enviar WSSEND cmensagemXml WSRECEIVE cenviarReturn WSCLIENT WSLoteRpsService001
Local cSoap 	:= "" , oXmlRet 
Local cSave    	:= GetSrvProfString("SPED_SAVEWSDL"," ")
Local lGrava   	:= "1"$cSave .Or. "Y"$cSave

WSDLSaveXML(lGrava)

BEGIN WSMETHOD

cSoap += '<q1:enviar xmlns:q1="http://www.w3.org/2001/XMLSchema">'
cSoap += WSSoapValue("mensagemXml", ::cmensagemXml, cmensagemXml , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += "</q1:enviar>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"",; 
	"RPCX","http://200.201.194.78/WsNFe2/LoteRps.jws",,,; 
	"http://200.201.194.78/WsNFe2/LoteRps.jws")

::Init()
::cenviarReturn      :=  WSAdvValue( oXmlRet,"_ENVIARRETURN","string",NIL,NIL,NIL,"S",NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method enviarAssincrono of Service WSLoteRpsService001

WSMETHOD enviarAssincrono WSSEND cmensagemXml WSRECEIVE cenviarAssincronoReturn WSCLIENT WSLoteRpsService001
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<q1:enviarAssincrono xmlns:q1="http://www.w3.org/2001/XMLSchema">'
cSoap += WSSoapValue("mensagemXml", ::cmensagemXml, cmensagemXml , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += "</q1:enviarAssincrono>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"",; 
	"RPCX","http://200.201.194.78/WsNFe2/LoteRps.jws",,,; 
	"http://200.201.194.78/WsNFe2/LoteRps.jws")

::Init()
::cenviarAssincronoReturn :=  WSAdvValue( oXmlRet,"_ENVIARASSINCRONORETURN","string",NIL,NIL,NIL,"S",NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method consultarLote of Service WSLoteRpsService001

WSMETHOD consultarLote WSSEND cmensagemXml WSRECEIVE cconsultarLoteReturn WSCLIENT WSLoteRpsService001
Local cSoap 	:= "" , oXmlRet 
Local cSave    	:= GetSrvProfString("SPED_SAVEWSDL"," ")
Local lGrava   	:= "1"$cSave .Or. "Z"$cSave

WSDLSaveXML(lGrava)

BEGIN WSMETHOD

cSoap += '<q1:consultarLote xmlns:q1="http://www.w3.org/2001/XMLSchema">'
cSoap += WSSoapValue("mensagemXml", ::cmensagemXml, cmensagemXml , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += "</q1:consultarLote>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"",; 
	"RPCX","http://200.201.194.78/WsNFe2/LoteRps.jws",,,; 
	"http://200.201.194.78/WsNFe2/LoteRps.jws")

::Init()
::cconsultarLoteReturn :=  WSAdvValue( oXmlRet,"_CONSULTARLOTERETURN","string",NIL,NIL,NIL,"S",NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method consultarNota of Service WSLoteRpsService001

WSMETHOD consultarNota WSSEND cmensagemXml WSRECEIVE cconsultarNotaReturn WSCLIENT WSLoteRpsService001
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<q1:consultarNota xmlns:q1="http://www.w3.org/2001/XMLSchema">'
cSoap += WSSoapValue("mensagemXml", ::cmensagemXml, cmensagemXml , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += "</q1:consultarNota>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"",; 
	"RPCX","http://200.201.194.78/WsNFe2/LoteRps.jws",,,; 
	"http://200.201.194.78/WsNFe2/LoteRps.jws")

::Init()
::cconsultarNotaReturn :=  WSAdvValue( oXmlRet,"_CONSULTARNOTARETURN","string",NIL,NIL,NIL,"S",NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method setMsgAlerta of Service WSLoteRpsService001

WSMETHOD setMsgAlerta WSSEND oWSsetMsgAlertamsgAlerta WSRECEIVE NULLPARAM WSCLIENT WSLoteRpsService001
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<q1:setMsgAlerta xmlns:q1="http://xml.apache.org/xml-soap">'
cSoap += WSSoapValue("setMsgAlertamsgAlerta", ::oWSsetMsgAlertamsgAlerta, oWSsetMsgAlertamsgAlerta , "Map", .T. , .T. , 0 , NIL, .F.) 
cSoap += "</q1:setMsgAlerta>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"",; 
	"RPCX","http://200.201.194.78/WsNFe2/LoteRps.jws",,,; 
	"http://200.201.194.78/WsNFe2/LoteRps.jws")

::Init()

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method cancelar of Service WSLoteRpsService

WSMETHOD cancelar WSSEND cmensagemXml WSRECEIVE ccancelarReturn WSCLIENT WSLoteRpsService001
Local cSoap 	:= "" , oXmlRet
Local cSave    	:= GetSrvProfString("SPED_SAVEWSDL"," ")
Local lGrava   	:= "1"$cSave .Or. "@"$cSave

WSDLSaveXML(lGrava)

BEGIN WSMETHOD

cSoap += '<q1:cancelar xmlns:q1="http://www.w3.org/2001/XMLSchema">'
cSoap += WSSoapValue("mensagemXml", ::cmensagemXml, cmensagemXml , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += "</q1:cancelar>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"",; 
	"RPCX","http://200.201.194.78/WsNFe2/LoteRps.jws",,,; 
	"http://200.201.194.78/WsNFe2/LoteRps.jws")

::Init()
::ccancelarReturn    :=  WSAdvValue( oXmlRet,"_CANCELARRETURN","string",NIL,NIL,NIL,"S",NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Data Structure Map

WSSTRUCT LoteRpsService_Map
	WSDATA   oWSitem                   AS LoteRpsService_mapItem OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT LoteRpsService_Map
	::Init()
Return Self

WSMETHOD INIT WSCLIENT LoteRpsService_Map
	::oWSitem              := {} // Array Of  LoteRpsService_MAPITEM():New()
Return

WSMETHOD CLONE WSCLIENT LoteRpsService_Map
	Local oClone := LoteRpsService_Map():NEW()
	oClone:oWSitem := NIL
	If ::oWSitem <> NIL 
		oClone:oWSitem := {}
		aEval( ::oWSitem , { |x| aadd( oClone:oWSitem , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPSEND WSCLIENT LoteRpsService_Map
	Local cSoap := ""
	aEval( ::oWSitem , {|x| cSoap := cSoap  +  WSSoapValue("item", x , x , "mapItem", .F. , .T., 0 , NIL, .F.)  } ) 
Return cSoap

// WSDL Data Structure mapItem

WSSTRUCT LoteRpsService_mapItem
	WSDATA   oWSkey                    AS SCHEMA OPTIONAL
	WSDATA   oWSvalue                  AS SCHEMA OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT LoteRpsService_mapItem
	::Init()
Return Self

WSMETHOD INIT WSCLIENT LoteRpsService_mapItem
Return

WSMETHOD CLONE WSCLIENT LoteRpsService_mapItem
	Local oClone := LoteRpsService_mapItem():NEW()
	oClone:oWSkey               := IIF(::oWSkey = NIL , NIL , ::oWSkey:Clone() )
	oClone:oWSvalue             := IIF(::oWSvalue = NIL , NIL , ::oWSvalue:Clone() )
Return oClone

WSMETHOD SOAPSEND WSCLIENT LoteRpsService_mapItem
	Local cSoap := ""
	cSoap += WSSoapValue("key", ::oWSkey, ::oWSkey , "SCHEMA", .F. , .T., 0 , NIL, .F.) 
	cSoap += WSSoapValue("value", ::oWSvalue, ::oWSvalue , "SCHEMA", .F. , .T., 0 , NIL, .F.) 
Return cSoap
