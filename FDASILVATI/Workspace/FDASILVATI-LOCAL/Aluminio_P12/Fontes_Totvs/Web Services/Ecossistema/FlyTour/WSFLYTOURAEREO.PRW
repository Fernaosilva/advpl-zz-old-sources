#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"
                    

/*
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±…ÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕª±±       
±±∫Programa. ≥WSFLYTOURAEREO                                                  ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕ—ÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±       
±±∫Autor     ≥Marcelo Custodio      ≥Data   10/05/05                          ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Desc.     ≥Fonte gerada por ADVPL WSDL Cliente                             ∫±±
±±∫          ≥Inclusao manual da Function "_WSFTDU" para                      ∫±±
±±∫          ≥controle sobre geracao de patches                               ∫±±
±±ÃÕÕÕÕÕÕÕÕÕÕÿÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕπ±±
±±∫Uso       ≥ AP                                                             ∫±±
±±»ÕÕÕÕÕÕÕÕÕÕœÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕÕº±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
*/


/* ===============================================================================
WSDL Location    http://www.e-flytour.com.br/flytourwebservices/wsflytouraereo.asmx?WSDL
Gerado em        01/28/04 09:59:18
ObservaÁıes      CÛdigo-Fonte gerado por ADVPL WSDL Client 1.040127
                 AlteraÁıes neste arquivo podem causar funcionamento incorreto
                 e ser„o perdidas caso o cÛdigo-fonte seja gerado novamente.
=============================================================================== */               
                      
Function _WSFTDU() ; Return // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSWSFlytourAereo
------------------------------------------------------------------------------- */

WSCLIENT WSWSFlytourAereo

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD Login
	WSMETHOD CloseSession
	WSMETHOD ValuePricer
	WSMETHOD Availability
	WSMETHOD MoveUp
	WSMETHOD MoveDown

	WSDATA   _URL                      AS String
	WSDATA   cuser                     AS string
	WSDATA   cpassword                 AS string
	WSDATA   oWSLoginResult            AS WSFlytourAereo_WSFlytourAereo_LoginResponseData
	WSDATA   csessionId                AS string
	WSDATA   camadeusSessionId         AS string
	WSDATA   oWSflights                AS WSFlytourAereo_ArrayOfWSFlytourAereo_SearchFlight
	WSDATA   ccarrierCode              AS string
	WSDATA   oWSValuePricerResult      AS WSFlytourAereo_WSFlytourAereo_ValuePricerResponseData
	WSDATA   corigin                   AS string
	WSDATA   cdestination              AS string
	WSDATA   cdate                     AS string
	WSDATA   ccabine                   AS string
	WSDATA   oWSAvailabilityResult     AS WSFlytourAereo_WSFlytourAereo_AvailabilityResponseData
	WSDATA   oWSMoveUpResult           AS WSFlytourAereo_WSFlytourAereo_AvailabilityResponseData
	WSDATA   oWSMoveDownResult         AS WSFlytourAereo_WSFlytourAereo_AvailabilityResponseData

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSWSFlytourAereo
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O CÛdigo-Fonte Client atual requer um Protheus Build [7.00.040121P] ou superior. Atualize o Protheus ou gere o CÛdigo-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSWSFlytourAereo
	::oWSLoginResult     := WSFlytourAereo_WSFLYTOURAEREO_LOGINRESPONSEDATA():New()
	::oWSflights         := WSFlytourAereo_ARRAYOFWSFLYTOURAEREO_SEARCHFLIGHT():New()
	::oWSValuePricerResult := WSFlytourAereo_WSFLYTOURAEREO_VALUEPRICERRESPONSEDATA():New()
	::oWSAvailabilityResult := WSFlytourAereo_WSFLYTOURAEREO_AVAILABILITYRESPONSEDATA():New()
	::oWSMoveUpResult    := WSFlytourAereo_WSFLYTOURAEREO_AVAILABILITYRESPONSEDATA():New()
	::oWSMoveDownResult  := WSFlytourAereo_WSFLYTOURAEREO_AVAILABILITYRESPONSEDATA():New()
Return

WSMETHOD RESET WSCLIENT WSWSFlytourAereo
	::cuser              := NIL 
	::cpassword          := NIL 
	::oWSLoginResult     := NIL 
	::csessionId         := NIL 
	::camadeusSessionId  := NIL 
	::oWSflights         := NIL 
	::ccarrierCode       := NIL 
	::oWSValuePricerResult := NIL 
	::corigin            := NIL 
	::cdestination       := NIL 
	::cdate              := NIL 
	::ccabine            := NIL 
	::oWSAvailabilityResult := NIL 
	::oWSMoveUpResult    := NIL 
	::oWSMoveDownResult  := NIL 
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSWSFlytourAereo
Local oClone := WSWSFlytourAereo():New()
	oClone:_URL          := ::_URL 
	oClone:cuser         := ::cuser
	oClone:cpassword     := ::cpassword
	oClone:oWSLoginResult :=  IIF(::oWSLoginResult = NIL , NIL ,::oWSLoginResult:Clone() )
	oClone:csessionId    := ::csessionId
	oClone:camadeusSessionId := ::camadeusSessionId
	oClone:oWSflights    :=  IIF(::oWSflights = NIL , NIL ,::oWSflights:Clone() )
	oClone:ccarrierCode  := ::ccarrierCode
	oClone:oWSValuePricerResult :=  IIF(::oWSValuePricerResult = NIL , NIL ,::oWSValuePricerResult:Clone() )
	oClone:corigin       := ::corigin
	oClone:cdestination  := ::cdestination
	oClone:cdate         := ::cdate
	oClone:ccabine       := ::ccabine
	oClone:oWSAvailabilityResult :=  IIF(::oWSAvailabilityResult = NIL , NIL ,::oWSAvailabilityResult:Clone() )
	oClone:oWSMoveUpResult :=  IIF(::oWSMoveUpResult = NIL , NIL ,::oWSMoveUpResult:Clone() )
	oClone:oWSMoveDownResult :=  IIF(::oWSMoveDownResult = NIL , NIL ,::oWSMoveDownResult:Clone() )
Return oClone

/* -------------------------------------------------------------------------------
WSDL Method Login of Service WSWSFlytourAereo
------------------------------------------------------------------------------- */

WSMETHOD Login WSSEND cuser,cpassword WSRECEIVE oWSLoginResult WSCLIENT WSWSFlytourAereo
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<Login xmlns="http://www.e-flytour.com.br/FlytourWebServices">'
cSoap += WSSoapValue("user", ::cuser, cuser , "string", .F. , .F. )
cSoap += WSSoapValue("password", ::cpassword, cpassword , "string", .F. , .F. )
cSoap += "</Login>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://www.e-flytour.com.br/FlytourWebServices/Login",; 
	"DOCUMENT","http://www.e-flytour.com.br/FlytourWebServices",,,; 
	"http://www.e-flytour.com.br/flytourwebservices/wsflytouraereo.asmx")

::Init()
::oWSLoginResult:SoapRecv( WSAdvValue( oXmlRet,"_LOGINRESPONSE:_LOGINRESULT","WSFlytourAereo_LoginResponseData",NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

/* -------------------------------------------------------------------------------
WSDL Method CloseSession of Service WSWSFlytourAereo
------------------------------------------------------------------------------- */

WSMETHOD CloseSession WSSEND csessionId,camadeusSessionId WSRECEIVE NULLPARAM WSCLIENT WSWSFlytourAereo
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<CloseSession xmlns="http://www.e-flytour.com.br/FlytourWebServices">'
cSoap += WSSoapValue("sessionId", ::csessionId, csessionId , "string", .F. , .F. )
cSoap += WSSoapValue("amadeusSessionId", ::camadeusSessionId, camadeusSessionId , "string", .F. , .F. )
cSoap += "</CloseSession>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://www.e-flytour.com.br/FlytourWebServices/CloseSession",; 
	"DOCUMENT","http://www.e-flytour.com.br/FlytourWebServices",,,; 
	"http://www.e-flytour.com.br/flytourwebservices/wsflytouraereo.asmx")

::Init()

END WSMETHOD

oXmlRet := NIL
Return .T.

/* -------------------------------------------------------------------------------
WSDL Method ValuePricer of Service WSWSFlytourAereo
------------------------------------------------------------------------------- */

WSMETHOD ValuePricer WSSEND csessionId,camadeusSessionId,oWSflights,ccarrierCode WSRECEIVE oWSValuePricerResult WSCLIENT WSWSFlytourAereo
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<ValuePricer xmlns="http://www.e-flytour.com.br/FlytourWebServices">'
cSoap += WSSoapValue("sessionId", ::csessionId, csessionId , "string", .F. , .F. )
cSoap += WSSoapValue("amadeusSessionId", ::camadeusSessionId, camadeusSessionId , "string", .F. , .F. )
cSoap += WSSoapValue("flights", ::oWSflights, oWSflights , "ArrayOfWSFlytourAereo_SearchFlight", .F. , .F. )
cSoap += WSSoapValue("carrierCode", ::ccarrierCode, ccarrierCode , "string", .F. , .F. )
cSoap += "</ValuePricer>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://www.e-flytour.com.br/FlytourWebServices/ValuePricer",; 
	"DOCUMENT","http://www.e-flytour.com.br/FlytourWebServices",,,; 
	"http://www.e-flytour.com.br/flytourwebservices/wsflytouraereo.asmx")

::Init()
::oWSValuePricerResult:SoapRecv( WSAdvValue( oXmlRet,"_VALUEPRICERRESPONSE:_VALUEPRICERRESULT","WSFlytourAereo_ValuePricerResponseData",NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

/* -------------------------------------------------------------------------------
WSDL Method Availability of Service WSWSFlytourAereo
------------------------------------------------------------------------------- */

WSMETHOD Availability WSSEND csessionId,camadeusSessionId,corigin,cdestination,cdate,ccarrierCode,ccabine WSRECEIVE oWSAvailabilityResult WSCLIENT WSWSFlytourAereo
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<Availability xmlns="http://www.e-flytour.com.br/FlytourWebServices">'
cSoap += WSSoapValue("sessionId", ::csessionId, csessionId , "string", .F. , .F. )
cSoap += WSSoapValue("amadeusSessionId", ::camadeusSessionId, camadeusSessionId , "string", .F. , .F. )
cSoap += WSSoapValue("origin", ::corigin, corigin , "string", .F. , .F. )
cSoap += WSSoapValue("destination", ::cdestination, cdestination , "string", .F. , .F. )
cSoap += WSSoapValue("date", ::cdate, cdate , "string", .F. , .F. )
cSoap += WSSoapValue("carrierCode", ::ccarrierCode, ccarrierCode , "string", .F. , .F. )
cSoap += WSSoapValue("cabine", ::ccabine, ccabine , "string", .F. , .F. )
cSoap += "</Availability>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://www.e-flytour.com.br/FlytourWebServices/Availability",; 
	"DOCUMENT","http://www.e-flytour.com.br/FlytourWebServices",,,; 
	"http://www.e-flytour.com.br/flytourwebservices/wsflytouraereo.asmx")

::Init()
::oWSAvailabilityResult:SoapRecv( WSAdvValue( oXmlRet,"_AVAILABILITYRESPONSE:_AVAILABILITYRESULT","WSFlytourAereo_AvailabilityResponseData",NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

/* -------------------------------------------------------------------------------
WSDL Method MoveUp of Service WSWSFlytourAereo
------------------------------------------------------------------------------- */

WSMETHOD MoveUp WSSEND csessionId,camadeusSessionId WSRECEIVE oWSMoveUpResult WSCLIENT WSWSFlytourAereo
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<MoveUp xmlns="http://www.e-flytour.com.br/FlytourWebServices">'
cSoap += WSSoapValue("sessionId", ::csessionId, csessionId , "string", .F. , .F. )
cSoap += WSSoapValue("amadeusSessionId", ::camadeusSessionId, camadeusSessionId , "string", .F. , .F. )
cSoap += "</MoveUp>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://www.e-flytour.com.br/FlytourWebServices/MoveUp",; 
	"DOCUMENT","http://www.e-flytour.com.br/FlytourWebServices",,,; 
	"http://www.e-flytour.com.br/flytourwebservices/wsflytouraereo.asmx")

::Init()
::oWSMoveUpResult:SoapRecv( WSAdvValue( oXmlRet,"_MOVEUPRESPONSE:_MOVEUPRESULT","WSFlytourAereo_AvailabilityResponseData",NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

/* -------------------------------------------------------------------------------
WSDL Method MoveDown of Service WSWSFlytourAereo
------------------------------------------------------------------------------- */

WSMETHOD MoveDown WSSEND csessionId,camadeusSessionId WSRECEIVE oWSMoveDownResult WSCLIENT WSWSFlytourAereo
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<MoveDown xmlns="http://www.e-flytour.com.br/FlytourWebServices">'
cSoap += WSSoapValue("sessionId", ::csessionId, csessionId , "string", .F. , .F. )
cSoap += WSSoapValue("amadeusSessionId", ::camadeusSessionId, camadeusSessionId , "string", .F. , .F. )
cSoap += "</MoveDown>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://www.e-flytour.com.br/FlytourWebServices/MoveDown",; 
	"DOCUMENT","http://www.e-flytour.com.br/FlytourWebServices",,,; 
	"http://www.e-flytour.com.br/flytourwebservices/wsflytouraereo.asmx")

::Init()
::oWSMoveDownResult:SoapRecv( WSAdvValue( oXmlRet,"_MOVEDOWNRESPONSE:_MOVEDOWNRESULT","WSFlytourAereo_AvailabilityResponseData",NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.


/* -------------------------------------------------------------------------------
WSDL Data Structure WSFlytourAereo_LoginResponseData
------------------------------------------------------------------------------- */

WSSTRUCT WSFlytourAereo_WSFlytourAereo_LoginResponseData
	WSDATA   oWSErrors                 AS WSFlytourAereo_ArrayOfString OPTIONAL
	WSDATA   cSessionId                AS string OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSFlytourAereo_WSFlytourAereo_LoginResponseData
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSFlytourAereo_WSFlytourAereo_LoginResponseData
Return

WSMETHOD CLONE WSCLIENT WSFlytourAereo_WSFlytourAereo_LoginResponseData
	Local oClone := WSFlytourAereo_WSFlytourAereo_LoginResponseData():NEW()
	oClone:oWSErrors            := IIF(::oWSErrors = NIL , NIL , ::oWSErrors:Clone() )
	oClone:cSessionId           := ::cSessionId
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSFlytourAereo_WSFlytourAereo_LoginResponseData
	Local oNode1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNode1 :=  WSAdvValue( oResponse,"_ERRORS","ArrayOfString",NIL,NIL,NIL,"O",NIL) 
	If oNode1 != NIL
		::oWSErrors := WSFlytourAereo_ArrayOfString():New()
		::oWSErrors:SoapRecv(oNode1)
	EndIf
	::cSessionId         :=  WSAdvValue( oResponse,"_SESSIONID","string",NIL,NIL,NIL,"S",NIL) 
Return

/* -------------------------------------------------------------------------------
WSDL Data Structure ArrayOfWSFlytourAereo_SearchFlight
------------------------------------------------------------------------------- */

WSSTRUCT WSFlytourAereo_ArrayOfWSFlytourAereo_SearchFlight
	WSDATA   oWSWSFlytourAereo_SearchFlight AS WSFlytourAereo_WSFlytourAereo_SearchFlight OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSFlytourAereo_ArrayOfWSFlytourAereo_SearchFlight
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSFlytourAereo_ArrayOfWSFlytourAereo_SearchFlight
	::oWSWSFlytourAereo_SearchFlight := {} // Array Of  WSFlytourAereo_WSFLYTOURAEREO_SEARCHFLIGHT():New()
Return

WSMETHOD CLONE WSCLIENT WSFlytourAereo_ArrayOfWSFlytourAereo_SearchFlight
	Local oClone := WSFlytourAereo_ArrayOfWSFlytourAereo_SearchFlight():NEW()
	oClone:oWSWSFlytourAereo_SearchFlight := NIL
	If ::oWSWSFlytourAereo_SearchFlight <> NIL 
		oClone:oWSWSFlytourAereo_SearchFlight := {}
		aEval( ::oWSWSFlytourAereo_SearchFlight , { |x| aadd( oClone:oWSWSFlytourAereo_SearchFlight , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPSEND WSCLIENT WSFlytourAereo_ArrayOfWSFlytourAereo_SearchFlight
	Local cSoap := ""
	aEval( ::oWSWSFlytourAereo_SearchFlight , {|x| cSoap := cSoap  +  WSSoapValue("WSFlytourAereo_SearchFlight", x , x , "WSFlytourAereo_SearchFlight", .F. , .F. )  } ) 
Return cSoap

/* -------------------------------------------------------------------------------
WSDL Data Structure WSFlytourAereo_ValuePricerResponseData
------------------------------------------------------------------------------- */

WSSTRUCT WSFlytourAereo_WSFlytourAereo_ValuePricerResponseData
	WSDATA   oWSErrors                 AS WSFlytourAereo_ArrayOfString OPTIONAL
	WSDATA   cSessionId                AS string OPTIONAL
	WSDATA   cAmadeusSessionId         AS string OPTIONAL
	WSDATA   oWSRecomendations         AS WSFlytourAereo_ArrayOfWSFlytourAereo_ValuePricerRecomentation OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSFlytourAereo_WSFlytourAereo_ValuePricerResponseData
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSFlytourAereo_WSFlytourAereo_ValuePricerResponseData
Return

WSMETHOD CLONE WSCLIENT WSFlytourAereo_WSFlytourAereo_ValuePricerResponseData
	Local oClone := WSFlytourAereo_WSFlytourAereo_ValuePricerResponseData():NEW()
	oClone:oWSErrors            := IIF(::oWSErrors = NIL , NIL , ::oWSErrors:Clone() )
	oClone:cSessionId           := ::cSessionId
	oClone:cAmadeusSessionId    := ::cAmadeusSessionId
	oClone:oWSRecomendations    := IIF(::oWSRecomendations = NIL , NIL , ::oWSRecomendations:Clone() )
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSFlytourAereo_WSFlytourAereo_ValuePricerResponseData
	Local oNode1
	Local oNode4
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNode1 :=  WSAdvValue( oResponse,"_ERRORS","ArrayOfString",NIL,NIL,NIL,"O",NIL) 
	If oNode1 != NIL
		::oWSErrors := WSFlytourAereo_ArrayOfString():New()
		::oWSErrors:SoapRecv(oNode1)
	EndIf
	::cSessionId         :=  WSAdvValue( oResponse,"_SESSIONID","string",NIL,NIL,NIL,"S",NIL) 
	::cAmadeusSessionId  :=  WSAdvValue( oResponse,"_AMADEUSSESSIONID","string",NIL,NIL,NIL,"S",NIL) 
	oNode4 :=  WSAdvValue( oResponse,"_RECOMENDATIONS","ArrayOfWSFlytourAereo_ValuePricerRecomentation",NIL,NIL,NIL,"O",NIL) 
	If oNode4 != NIL
		::oWSRecomendations := WSFlytourAereo_ArrayOfWSFlytourAereo_ValuePricerRecomentation():New()
		::oWSRecomendations:SoapRecv(oNode4)
	EndIf
Return

/* -------------------------------------------------------------------------------
WSDL Data Structure WSFlytourAereo_AvailabilityResponseData
------------------------------------------------------------------------------- */

WSSTRUCT WSFlytourAereo_WSFlytourAereo_AvailabilityResponseData
	WSDATA   oWSErrors                 AS WSFlytourAereo_ArrayOfString OPTIONAL
	WSDATA   cSessionId                AS string OPTIONAL
	WSDATA   cAmadeusSessionId         AS string OPTIONAL
	WSDATA   oWSFlightGroups           AS WSFlytourAereo_ArrayOfWSFlytourAereo_FlightGroup OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSFlytourAereo_WSFlytourAereo_AvailabilityResponseData
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSFlytourAereo_WSFlytourAereo_AvailabilityResponseData
Return

WSMETHOD CLONE WSCLIENT WSFlytourAereo_WSFlytourAereo_AvailabilityResponseData
	Local oClone := WSFlytourAereo_WSFlytourAereo_AvailabilityResponseData():NEW()
	oClone:oWSErrors            := IIF(::oWSErrors = NIL , NIL , ::oWSErrors:Clone() )
	oClone:cSessionId           := ::cSessionId
	oClone:cAmadeusSessionId    := ::cAmadeusSessionId
	oClone:oWSFlightGroups      := IIF(::oWSFlightGroups = NIL , NIL , ::oWSFlightGroups:Clone() )
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSFlytourAereo_WSFlytourAereo_AvailabilityResponseData
	Local oNode1
	Local oNode4
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNode1 :=  WSAdvValue( oResponse,"_ERRORS","ArrayOfString",NIL,NIL,NIL,"O",NIL) 
	If oNode1 != NIL
		::oWSErrors := WSFlytourAereo_ArrayOfString():New()
		::oWSErrors:SoapRecv(oNode1)
	EndIf
	::cSessionId         :=  WSAdvValue( oResponse,"_SESSIONID","string",NIL,NIL,NIL,"S",NIL) 
	::cAmadeusSessionId  :=  WSAdvValue( oResponse,"_AMADEUSSESSIONID","string",NIL,NIL,NIL,"S",NIL) 
	oNode4 :=  WSAdvValue( oResponse,"_FLIGHTGROUPS","ArrayOfWSFlytourAereo_FlightGroup",NIL,NIL,NIL,"O",NIL) 
	If oNode4 != NIL
		::oWSFlightGroups := WSFlytourAereo_ArrayOfWSFlytourAereo_FlightGroup():New()
		::oWSFlightGroups:SoapRecv(oNode4)
	EndIf
Return

/* -------------------------------------------------------------------------------
WSDL Data Structure ArrayOfString
------------------------------------------------------------------------------- */

WSSTRUCT WSFlytourAereo_ArrayOfString
	WSDATA   cstring                   AS string OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSFlytourAereo_ArrayOfString
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSFlytourAereo_ArrayOfString
	::cstring              := {} // Array Of  ""
Return

WSMETHOD CLONE WSCLIENT WSFlytourAereo_ArrayOfString
	Local oClone := WSFlytourAereo_ArrayOfString():NEW()
	oClone:cstring              := IIf(::cstring <> NIL , aClone(::cstring) , NIL )
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSFlytourAereo_ArrayOfString
	Local oNodes1 :=  WSAdvValue( oResponse,"_STRING","string",{},NIL,.T.,"S",NIL) 
	::Init()
	If oResponse = NIL ; Return ; Endif 
	aEval(oNodes1 , { |x| aadd(::cstring ,  x:TEXT  ) } )
Return

/* -------------------------------------------------------------------------------
WSDL Data Structure WSFlytourAereo_SearchFlight
------------------------------------------------------------------------------- */

WSSTRUCT WSFlytourAereo_WSFlytourAereo_SearchFlight
	WSDATA   cOrigin                   AS string OPTIONAL
	WSDATA   cDestination              AS string OPTIONAL
	WSDATA   cDepartureDate            AS string OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSFlytourAereo_WSFlytourAereo_SearchFlight
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSFlytourAereo_WSFlytourAereo_SearchFlight
Return

WSMETHOD CLONE WSCLIENT WSFlytourAereo_WSFlytourAereo_SearchFlight
	Local oClone := WSFlytourAereo_WSFlytourAereo_SearchFlight():NEW()
	oClone:cOrigin              := ::cOrigin
	oClone:cDestination         := ::cDestination
	oClone:cDepartureDate       := ::cDepartureDate
Return oClone

WSMETHOD SOAPSEND WSCLIENT WSFlytourAereo_WSFlytourAereo_SearchFlight
	Local cSoap := ""
	cSoap += WSSoapValue("Origin", ::cOrigin, ::cOrigin , "string", .F. , .F. )
	cSoap += WSSoapValue("Destination", ::cDestination, ::cDestination , "string", .F. , .F. )
	cSoap += WSSoapValue("DepartureDate", ::cDepartureDate, ::cDepartureDate , "string", .F. , .F. )
Return cSoap

/* -------------------------------------------------------------------------------
WSDL Data Structure ArrayOfWSFlytourAereo_ValuePricerRecomentation
------------------------------------------------------------------------------- */

WSSTRUCT WSFlytourAereo_ArrayOfWSFlytourAereo_ValuePricerRecomentation
	WSDATA   oWSWSFlytourAereo_ValuePricerRecomentation AS WSFlytourAereo_WSFlytourAereo_ValuePricerRecomentation OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSFlytourAereo_ArrayOfWSFlytourAereo_ValuePricerRecomentation
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSFlytourAereo_ArrayOfWSFlytourAereo_ValuePricerRecomentation
	::oWSWSFlytourAereo_ValuePricerRecomentation := {} // Array Of  WSFlytourAereo_WSFLYTOURAEREO_VALUEPRICERRECOMENTATION():New()
Return

WSMETHOD CLONE WSCLIENT WSFlytourAereo_ArrayOfWSFlytourAereo_ValuePricerRecomentation
	Local oClone := WSFlytourAereo_ArrayOfWSFlytourAereo_ValuePricerRecomentation():NEW()
	oClone:oWSWSFlytourAereo_ValuePricerRecomentation := NIL
	If ::oWSWSFlytourAereo_ValuePricerRecomentation <> NIL 
		oClone:oWSWSFlytourAereo_ValuePricerRecomentation := {}
		aEval( ::oWSWSFlytourAereo_ValuePricerRecomentation , { |x| aadd( oClone:oWSWSFlytourAereo_ValuePricerRecomentation , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSFlytourAereo_ArrayOfWSFlytourAereo_ValuePricerRecomentation
	Local nRElem1, oNodes1, nTElem1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNodes1 :=  WSAdvValue( oResponse,"_WSFLYTOURAEREO_VALUEPRICERRECOMENTATION","WSFlytourAereo_ValuePricerRecomentation",{},NIL,.T.,"O",NIL) 
	nTElem1 := len(oNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( oNodes1[nRElem1] )
			aadd(::oWSWSFlytourAereo_ValuePricerRecomentation , WSFlytourAereo_WSFlytourAereo_ValuePricerRecomentation():New() )
			::oWSWSFlytourAereo_ValuePricerRecomentation[len(::oWSWSFlytourAereo_ValuePricerRecomentation)]:SoapRecv(oNodes1[nRElem1])
		Endif
	Next
Return

/* -------------------------------------------------------------------------------
WSDL Data Structure ArrayOfWSFlytourAereo_FlightGroup
------------------------------------------------------------------------------- */

WSSTRUCT WSFlytourAereo_ArrayOfWSFlytourAereo_FlightGroup
	WSDATA   oWSWSFlytourAereo_FlightGroup AS WSFlytourAereo_WSFlytourAereo_FlightGroup OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSFlytourAereo_ArrayOfWSFlytourAereo_FlightGroup
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSFlytourAereo_ArrayOfWSFlytourAereo_FlightGroup
	::oWSWSFlytourAereo_FlightGroup := {} // Array Of  WSFlytourAereo_WSFLYTOURAEREO_FLIGHTGROUP():New()
Return

WSMETHOD CLONE WSCLIENT WSFlytourAereo_ArrayOfWSFlytourAereo_FlightGroup
	Local oClone := WSFlytourAereo_ArrayOfWSFlytourAereo_FlightGroup():NEW()
	oClone:oWSWSFlytourAereo_FlightGroup := NIL
	If ::oWSWSFlytourAereo_FlightGroup <> NIL 
		oClone:oWSWSFlytourAereo_FlightGroup := {}
		aEval( ::oWSWSFlytourAereo_FlightGroup , { |x| aadd( oClone:oWSWSFlytourAereo_FlightGroup , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSFlytourAereo_ArrayOfWSFlytourAereo_FlightGroup
	Local nRElem1, oNodes1, nTElem1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNodes1 :=  WSAdvValue( oResponse,"_WSFLYTOURAEREO_FLIGHTGROUP","WSFlytourAereo_FlightGroup",{},NIL,.T.,"O",NIL) 
	nTElem1 := len(oNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( oNodes1[nRElem1] )
			aadd(::oWSWSFlytourAereo_FlightGroup , WSFlytourAereo_WSFlytourAereo_FlightGroup():New() )
			::oWSWSFlytourAereo_FlightGroup[len(::oWSWSFlytourAereo_FlightGroup)]:SoapRecv(oNodes1[nRElem1])
		Endif
	Next
Return

/* -------------------------------------------------------------------------------
WSDL Data Structure WSFlytourAereo_ValuePricerRecomentation
------------------------------------------------------------------------------- */

WSSTRUCT WSFlytourAereo_WSFlytourAereo_ValuePricerRecomentation
	WSDATA   nTotalPrice               AS double
	WSDATA   nTotalTax                 AS double
	WSDATA   oWSFlightGroups           AS WSFlytourAereo_ArrayOfWSFlytourAereo_FlightGroup OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSFlytourAereo_WSFlytourAereo_ValuePricerRecomentation
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSFlytourAereo_WSFlytourAereo_ValuePricerRecomentation
Return

WSMETHOD CLONE WSCLIENT WSFlytourAereo_WSFlytourAereo_ValuePricerRecomentation
	Local oClone := WSFlytourAereo_WSFlytourAereo_ValuePricerRecomentation():NEW()
	oClone:nTotalPrice          := ::nTotalPrice
	oClone:nTotalTax            := ::nTotalTax
	oClone:oWSFlightGroups      := IIF(::oWSFlightGroups = NIL , NIL , ::oWSFlightGroups:Clone() )
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSFlytourAereo_WSFlytourAereo_ValuePricerRecomentation
	Local oNode3
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::nTotalPrice        :=  WSAdvValue( oResponse,"_TOTALPRICE","double",NIL,"Property nTotalPrice as s:double on SOAP Response not found.",NIL,"N",NIL) 
	::nTotalTax          :=  WSAdvValue( oResponse,"_TOTALTAX","double",NIL,"Property nTotalTax as s:double on SOAP Response not found.",NIL,"N",NIL) 
	oNode3 :=  WSAdvValue( oResponse,"_FLIGHTGROUPS","ArrayOfWSFlytourAereo_FlightGroup",NIL,NIL,NIL,"O",NIL) 
	If oNode3 != NIL
		::oWSFlightGroups := WSFlytourAereo_ArrayOfWSFlytourAereo_FlightGroup():New()
		::oWSFlightGroups:SoapRecv(oNode3)
	EndIf
Return

/* -------------------------------------------------------------------------------
WSDL Data Structure WSFlytourAereo_FlightGroup
------------------------------------------------------------------------------- */

WSSTRUCT WSFlytourAereo_WSFlytourAereo_FlightGroup
	WSDATA   oWSFlights                AS WSFlytourAereo_ArrayOfWSFlytourAereo_Flight OPTIONAL
	WSDATA   cOrigin                   AS string OPTIONAL
	WSDATA   cDestination              AS string OPTIONAL
	WSDATA   nDurationMinutes          AS int
	WSDATA   nDurationHours            AS int
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSFlytourAereo_WSFlytourAereo_FlightGroup
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSFlytourAereo_WSFlytourAereo_FlightGroup
Return

WSMETHOD CLONE WSCLIENT WSFlytourAereo_WSFlytourAereo_FlightGroup
	Local oClone := WSFlytourAereo_WSFlytourAereo_FlightGroup():NEW()
	oClone:oWSFlights           := IIF(::oWSFlights = NIL , NIL , ::oWSFlights:Clone() )
	oClone:cOrigin              := ::cOrigin
	oClone:cDestination         := ::cDestination
	oClone:nDurationMinutes     := ::nDurationMinutes
	oClone:nDurationHours       := ::nDurationHours
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSFlytourAereo_WSFlytourAereo_FlightGroup
	Local oNode1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNode1 :=  WSAdvValue( oResponse,"_FLIGHTS","ArrayOfWSFlytourAereo_Flight",NIL,NIL,NIL,"O",NIL) 
	If oNode1 != NIL
		::oWSFlights := WSFlytourAereo_ArrayOfWSFlytourAereo_Flight():New()
		::oWSFlights:SoapRecv(oNode1)
	EndIf
	::cOrigin            :=  WSAdvValue( oResponse,"_ORIGIN","string",NIL,NIL,NIL,"S",NIL) 
	::cDestination       :=  WSAdvValue( oResponse,"_DESTINATION","string",NIL,NIL,NIL,"S",NIL) 
	::nDurationMinutes   :=  WSAdvValue( oResponse,"_DURATIONMINUTES","int",NIL,"Property nDurationMinutes as s:int on SOAP Response not found.",NIL,"N",NIL) 
	::nDurationHours     :=  WSAdvValue( oResponse,"_DURATIONHOURS","int",NIL,"Property nDurationHours as s:int on SOAP Response not found.",NIL,"N",NIL) 
Return

/* -------------------------------------------------------------------------------
WSDL Data Structure ArrayOfWSFlytourAereo_Flight
------------------------------------------------------------------------------- */

WSSTRUCT WSFlytourAereo_ArrayOfWSFlytourAereo_Flight
	WSDATA   oWSWSFlytourAereo_Flight  AS WSFlytourAereo_WSFlytourAereo_Flight OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSFlytourAereo_ArrayOfWSFlytourAereo_Flight
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSFlytourAereo_ArrayOfWSFlytourAereo_Flight
	::oWSWSFlytourAereo_Flight := {} // Array Of  WSFlytourAereo_WSFLYTOURAEREO_FLIGHT():New()
Return

WSMETHOD CLONE WSCLIENT WSFlytourAereo_ArrayOfWSFlytourAereo_Flight
	Local oClone := WSFlytourAereo_ArrayOfWSFlytourAereo_Flight():NEW()
	oClone:oWSWSFlytourAereo_Flight := NIL
	If ::oWSWSFlytourAereo_Flight <> NIL 
		oClone:oWSWSFlytourAereo_Flight := {}
		aEval( ::oWSWSFlytourAereo_Flight , { |x| aadd( oClone:oWSWSFlytourAereo_Flight , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSFlytourAereo_ArrayOfWSFlytourAereo_Flight
	Local nRElem1, oNodes1, nTElem1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNodes1 :=  WSAdvValue( oResponse,"_WSFLYTOURAEREO_FLIGHT","WSFlytourAereo_Flight",{},NIL,.T.,"O",NIL) 
	nTElem1 := len(oNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( oNodes1[nRElem1] )
			aadd(::oWSWSFlytourAereo_Flight , WSFlytourAereo_WSFlytourAereo_Flight():New() )
			::oWSWSFlytourAereo_Flight[len(::oWSWSFlytourAereo_Flight)]:SoapRecv(oNodes1[nRElem1])
		Endif
	Next
Return

/* -------------------------------------------------------------------------------
WSDL Data Structure WSFlytourAereo_Flight
------------------------------------------------------------------------------- */

WSSTRUCT WSFlytourAereo_WSFlytourAereo_Flight
	WSDATA   cAircraftType             AS string OPTIONAL
	WSDATA   cCiaCode                  AS string OPTIONAL
	WSDATA   cDestination              AS string OPTIONAL
	WSDATA   cOrigin                   AS string OPTIONAL
	WSDATA   cFlightNumber             AS string OPTIONAL
	WSDATA   cOperatedBy               AS string OPTIONAL
	WSDATA   cClassOfService           AS string OPTIONAL
	WSDATA   nNumberOfStops            AS int
	WSDATA   cArrivalDateTime          AS string OPTIONAL
	WSDATA   cDepartureDateTime        AS string OPTIONAL
	WSDATA   oWSClasses                AS WSFlytourAereo_ArrayOfWSFlytourAereo_FlightClass OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSFlytourAereo_WSFlytourAereo_Flight
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSFlytourAereo_WSFlytourAereo_Flight
Return

WSMETHOD CLONE WSCLIENT WSFlytourAereo_WSFlytourAereo_Flight
	Local oClone := WSFlytourAereo_WSFlytourAereo_Flight():NEW()
	oClone:cAircraftType        := ::cAircraftType
	oClone:cCiaCode             := ::cCiaCode
	oClone:cDestination         := ::cDestination
	oClone:cOrigin              := ::cOrigin
	oClone:cFlightNumber        := ::cFlightNumber
	oClone:cOperatedBy          := ::cOperatedBy
	oClone:cClassOfService      := ::cClassOfService
	oClone:nNumberOfStops       := ::nNumberOfStops
	oClone:cArrivalDateTime     := ::cArrivalDateTime
	oClone:cDepartureDateTime   := ::cDepartureDateTime
	oClone:oWSClasses           := IIF(::oWSClasses = NIL , NIL , ::oWSClasses:Clone() )
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSFlytourAereo_WSFlytourAereo_Flight
	Local oNode11
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cAircraftType      :=  WSAdvValue( oResponse,"_AIRCRAFTTYPE","string",NIL,NIL,NIL,"S",NIL) 
	::cCiaCode           :=  WSAdvValue( oResponse,"_CIACODE","string",NIL,NIL,NIL,"S",NIL) 
	::cDestination       :=  WSAdvValue( oResponse,"_DESTINATION","string",NIL,NIL,NIL,"S",NIL) 
	::cOrigin            :=  WSAdvValue( oResponse,"_ORIGIN","string",NIL,NIL,NIL,"S",NIL) 
	::cFlightNumber      :=  WSAdvValue( oResponse,"_FLIGHTNUMBER","string",NIL,NIL,NIL,"S",NIL) 
	::cOperatedBy        :=  WSAdvValue( oResponse,"_OPERATEDBY","string",NIL,NIL,NIL,"S",NIL) 
	::cClassOfService    :=  WSAdvValue( oResponse,"_CLASSOFSERVICE","string",NIL,NIL,NIL,"S",NIL) 
	::nNumberOfStops     :=  WSAdvValue( oResponse,"_NUMBEROFSTOPS","int",NIL,"Property nNumberOfStops as s:int on SOAP Response not found.",NIL,"N",NIL) 
	::cArrivalDateTime   :=  WSAdvValue( oResponse,"_ARRIVALDATETIME","string",NIL,NIL,NIL,"S",NIL) 
	::cDepartureDateTime :=  WSAdvValue( oResponse,"_DEPARTUREDATETIME","string",NIL,NIL,NIL,"S",NIL) 
	oNode11 :=  WSAdvValue( oResponse,"_CLASSES","ArrayOfWSFlytourAereo_FlightClass",NIL,NIL,NIL,"O",NIL) 
	If oNode11 != NIL
		::oWSClasses := WSFlytourAereo_ArrayOfWSFlytourAereo_FlightClass():New()
		::oWSClasses:SoapRecv(oNode11)
	EndIf
Return

/* -------------------------------------------------------------------------------
WSDL Data Structure ArrayOfWSFlytourAereo_FlightClass
------------------------------------------------------------------------------- */

WSSTRUCT WSFlytourAereo_ArrayOfWSFlytourAereo_FlightClass
	WSDATA   oWSWSFlytourAereo_FlightClass AS WSFlytourAereo_WSFlytourAereo_FlightClass OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSFlytourAereo_ArrayOfWSFlytourAereo_FlightClass
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSFlytourAereo_ArrayOfWSFlytourAereo_FlightClass
	::oWSWSFlytourAereo_FlightClass := {} // Array Of  WSFlytourAereo_WSFLYTOURAEREO_FLIGHTCLASS():New()
Return

WSMETHOD CLONE WSCLIENT WSFlytourAereo_ArrayOfWSFlytourAereo_FlightClass
	Local oClone := WSFlytourAereo_ArrayOfWSFlytourAereo_FlightClass():NEW()
	oClone:oWSWSFlytourAereo_FlightClass := NIL
	If ::oWSWSFlytourAereo_FlightClass <> NIL 
		oClone:oWSWSFlytourAereo_FlightClass := {}
		aEval( ::oWSWSFlytourAereo_FlightClass , { |x| aadd( oClone:oWSWSFlytourAereo_FlightClass , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSFlytourAereo_ArrayOfWSFlytourAereo_FlightClass
	Local nRElem1, oNodes1, nTElem1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNodes1 :=  WSAdvValue( oResponse,"_WSFLYTOURAEREO_FLIGHTCLASS","WSFlytourAereo_FlightClass",{},NIL,.T.,"O",NIL) 
	nTElem1 := len(oNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( oNodes1[nRElem1] )
			aadd(::oWSWSFlytourAereo_FlightClass , WSFlytourAereo_WSFlytourAereo_FlightClass():New() )
			::oWSWSFlytourAereo_FlightClass[len(::oWSWSFlytourAereo_FlightClass)]:SoapRecv(oNodes1[nRElem1])
		Endif
	Next
Return

/* -------------------------------------------------------------------------------
WSDL Data Structure WSFlytourAereo_FlightClass
------------------------------------------------------------------------------- */

WSSTRUCT WSFlytourAereo_WSFlytourAereo_FlightClass
	WSDATA   cQuantity                 AS char
	WSDATA   cClass                    AS char
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSFlytourAereo_WSFlytourAereo_FlightClass
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSFlytourAereo_WSFlytourAereo_FlightClass
Return

WSMETHOD CLONE WSCLIENT WSFlytourAereo_WSFlytourAereo_FlightClass
	Local oClone := WSFlytourAereo_WSFlytourAereo_FlightClass():NEW()
	oClone:cQuantity            := ::cQuantity
	oClone:cClass               := ::cClass
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSFlytourAereo_WSFlytourAereo_FlightClass
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cQuantity          :=  WSAdvValue( oResponse,"_QUANTITY","char",NIL,"Property cQuantity as s1:char on SOAP Response not found.",NIL,"SC",NIL) 
	::cClass             :=  WSAdvValue( oResponse,"_CLASS","char",NIL,"Property cClass as s1:char on SOAP Response not found.",NIL,"SC",NIL) 
Return