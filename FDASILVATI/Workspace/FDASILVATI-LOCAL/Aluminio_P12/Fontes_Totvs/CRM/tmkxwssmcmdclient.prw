#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    http://localhost:8080/axis/SmartCTIWSCommand.jws?wsdl
Gerado em        05/07/13 08:28:11
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.120703
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _NTMGJZY ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSSmartCTIWSCommandService
------------------------------------------------------------------------------- */

WSCLIENT WSSmartCTIWSCommandService

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD AgentInService
	WSMETHOD AgentOutOfService
	WSMETHOD ConnectionClear
	WSMETHOD OneStepCallTransfer
	WSMETHOD ImmediateTransfer
	WSMETHOD queryAgentState
	WSMETHOD GetInfoChamAtiv
	WSMETHOD getActiveCallInfo
	WSMETHOD Logon
	WSMETHOD showVersion
	WSMETHOD selfTest
	WSMETHOD LogonPass
	WSMETHOD Logoff
	WSMETHOD LogoffPass
	WSMETHOD Ready
	WSMETHOD ReadyPass
	WSMETHOD NotReady
	WSMETHOD NotReadyPass
	WSMETHOD MakeCall
	WSMETHOD MakeCallPass
	WSMETHOD Answer
	WSMETHOD Transfer
	WSMETHOD Conference
	WSMETHOD Consultation
	WSMETHOD Hold
	WSMETHOD Retrieve
	WSMETHOD Alternate
	WSMETHOD Redirect
	WSMETHOD StartRec
	WSMETHOD StopRec
	WSMETHOD SystemStatus
	WSMETHOD GetCallList

	WSDATA   _URL                      AS String
	WSDATA   _HEADOUT                  AS Array of String
	WSDATA   _COOKIES                  AS Array of String
	WSDATA   cdevice                   AS string
	WSDATA   cipaddress                AS string
	WSDATA   nAgentInServiceReturn     AS int
	WSDATA   nAgentOutOfServiceReturn  AS int
	WSDATA   cCallID                   AS string
	WSDATA   nConnectionClearReturn    AS int
	WSDATA   cdeviceTo                 AS string
	WSDATA   nOneStepCallTransferReturn AS int
	WSDATA   nImmediateTransferReturn  AS int
	WSDATA   ccDevice                  AS string
	WSDATA   nqueryAgentStateReturn    AS int
	WSDATA   cGetInfoChamAtivReturn    AS string
	WSDATA   cgetActiveCallInfoReturn  AS string
	WSDATA   cagentID                  AS string
	WSDATA   cgroupID                  AS string
	WSDATA   nLogonReturn              AS int
	WSDATA   cshowVersionReturn        AS string
	WSDATA   nselfTestReturn           AS int
	WSDATA   cagentPass                AS string
	WSDATA   nLogonPassReturn          AS int
	WSDATA   nLogoffReturn             AS int
	WSDATA   nLogoffPassReturn         AS int
	WSDATA   nReadyReturn              AS int
	WSDATA   nReadyPassReturn          AS int
	WSDATA   nNotReadyReturn           AS int
	WSDATA   nNotReadyPassReturn       AS int
	WSDATA   ctelephoneNumber          AS string
	WSDATA   nMakeCallReturn           AS int
	WSDATA   croute                    AS string
	WSDATA   nMakeCallPassReturn       AS int
	WSDATA   nAnswerReturn             AS int
	WSDATA   nTransferReturn           AS int
	WSDATA   nConferenceReturn         AS int
	WSDATA   nConsultationReturn       AS int
	WSDATA   nHoldReturn               AS int
	WSDATA   nRetrieveReturn           AS int
	WSDATA   nAlternateReturn          AS int
	WSDATA   nRedirectReturn           AS int
	WSDATA   nStartRecReturn           AS int
	WSDATA   nStopRecReturn            AS int
	WSDATA   nSystemStatusReturn       AS int
	WSDATA   cGetCallListReturn        AS string

ENDWSCLIENT

WSMETHOD NEW WSSEND _URL WSCLIENT WSSmartCTIWSCommandService
::_URL := _URL
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.121227P-20130402] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSSmartCTIWSCommandService
Return

WSMETHOD RESET WSCLIENT WSSmartCTIWSCommandService
	::cdevice            := NIL 
	::cipaddress         := NIL 
	::nAgentInServiceReturn := NIL 
	::nAgentOutOfServiceReturn := NIL 
	::cCallID            := NIL 
	::nConnectionClearReturn := NIL 
	::cdeviceTo          := NIL 
	::nOneStepCallTransferReturn := NIL 
	::nImmediateTransferReturn := NIL 
	::ccDevice           := NIL 
	::nqueryAgentStateReturn := NIL 
	::cGetInfoChamAtivReturn := NIL 
	::cgetActiveCallInfoReturn := NIL 
	::cagentID           := NIL 
	::cgroupID           := NIL 
	::nLogonReturn       := NIL 
	::cshowVersionReturn := NIL 
	::nselfTestReturn    := NIL 
	::cagentPass         := NIL 
	::nLogonPassReturn   := NIL 
	::nLogoffReturn      := NIL 
	::nLogoffPassReturn  := NIL 
	::nReadyReturn       := NIL 
	::nReadyPassReturn   := NIL 
	::nNotReadyReturn    := NIL 
	::nNotReadyPassReturn := NIL 
	::ctelephoneNumber   := NIL 
	::nMakeCallReturn    := NIL 
	::croute             := NIL 
	::nMakeCallPassReturn := NIL 
	::nAnswerReturn      := NIL 
	::nTransferReturn    := NIL 
	::nConferenceReturn  := NIL 
	::nConsultationReturn := NIL 
	::nHoldReturn        := NIL 
	::nRetrieveReturn    := NIL 
	::nAlternateReturn   := NIL 
	::nRedirectReturn    := NIL 
	::nStartRecReturn    := NIL 
	::nStopRecReturn     := NIL 
	::nSystemStatusReturn := NIL 
	::cGetCallListReturn := NIL 
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSSmartCTIWSCommandService
Local oClone := WSSmartCTIWSCommandService():New()
	oClone:_URL          := ::_URL 
	oClone:cdevice       := ::cdevice
	oClone:cipaddress    := ::cipaddress
	oClone:nAgentInServiceReturn := ::nAgentInServiceReturn
	oClone:nAgentOutOfServiceReturn := ::nAgentOutOfServiceReturn
	oClone:cCallID       := ::cCallID
	oClone:nConnectionClearReturn := ::nConnectionClearReturn
	oClone:cdeviceTo     := ::cdeviceTo
	oClone:nOneStepCallTransferReturn := ::nOneStepCallTransferReturn
	oClone:nImmediateTransferReturn := ::nImmediateTransferReturn
	oClone:ccDevice      := ::ccDevice
	oClone:nqueryAgentStateReturn := ::nqueryAgentStateReturn
	oClone:cGetInfoChamAtivReturn := ::cGetInfoChamAtivReturn
	oClone:cgetActiveCallInfoReturn := ::cgetActiveCallInfoReturn
	oClone:cagentID      := ::cagentID
	oClone:cgroupID      := ::cgroupID
	oClone:nLogonReturn  := ::nLogonReturn
	oClone:cshowVersionReturn := ::cshowVersionReturn
	oClone:nselfTestReturn := ::nselfTestReturn
	oClone:cagentPass    := ::cagentPass
	oClone:nLogonPassReturn := ::nLogonPassReturn
	oClone:nLogoffReturn := ::nLogoffReturn
	oClone:nLogoffPassReturn := ::nLogoffPassReturn
	oClone:nReadyReturn  := ::nReadyReturn
	oClone:nReadyPassReturn := ::nReadyPassReturn
	oClone:nNotReadyReturn := ::nNotReadyReturn
	oClone:nNotReadyPassReturn := ::nNotReadyPassReturn
	oClone:ctelephoneNumber := ::ctelephoneNumber
	oClone:nMakeCallReturn := ::nMakeCallReturn
	oClone:croute        := ::croute
	oClone:nMakeCallPassReturn := ::nMakeCallPassReturn
	oClone:nAnswerReturn := ::nAnswerReturn
	oClone:nTransferReturn := ::nTransferReturn
	oClone:nConferenceReturn := ::nConferenceReturn
	oClone:nConsultationReturn := ::nConsultationReturn
	oClone:nHoldReturn   := ::nHoldReturn
	oClone:nRetrieveReturn := ::nRetrieveReturn
	oClone:nAlternateReturn := ::nAlternateReturn
	oClone:nRedirectReturn := ::nRedirectReturn
	oClone:nStartRecReturn := ::nStartRecReturn
	oClone:nStopRecReturn := ::nStopRecReturn
	oClone:nSystemStatusReturn := ::nSystemStatusReturn
	oClone:cGetCallListReturn := ::cGetCallListReturn
Return oClone

// WSDL Method AgentInService of Service WSSmartCTIWSCommandService

WSMETHOD AgentInService WSSEND cdevice,cipaddress WSRECEIVE nAgentInServiceReturn WSCLIENT WSSmartCTIWSCommandService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<q1:AgentInService xmlns:q1="http://DefaultNamespace">'
cSoap += WSSoapValue("device", ::cdevice, cdevice , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += WSSoapValue("ipaddress", ::cipaddress, cipaddress , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += "</q1:AgentInService>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"",; 
	"RPCX",::_URL,,,; 
	::_URL)

::Init()
::nAgentInServiceReturn :=  WSAdvValue( oXmlRet,"_AGENTINSERVICERETURN","int",NIL,NIL,NIL,"N",NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method AgentOutOfService of Service WSSmartCTIWSCommandService

WSMETHOD AgentOutOfService WSSEND cdevice WSRECEIVE nAgentOutOfServiceReturn WSCLIENT WSSmartCTIWSCommandService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<q1:AgentOutOfService xmlns:q1="http://www.w3.org/2001/XMLSchema">'
cSoap += WSSoapValue("device", ::cdevice, cdevice , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += "</q1:AgentOutOfService>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"",; 
	"RPCX",::_URL,,,; 
	::_URL)

::Init()
::nAgentOutOfServiceReturn :=  WSAdvValue( oXmlRet,"_AGENTOUTOFSERVICERETURN","int",NIL,NIL,NIL,"N",NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method ConnectionClear of Service WSSmartCTIWSCommandService

WSMETHOD ConnectionClear WSSEND cdevice,cCallID WSRECEIVE nConnectionClearReturn WSCLIENT WSSmartCTIWSCommandService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<q1:ConnectionClear xmlns:q1="http://DefaultNamespace">'
cSoap += WSSoapValue("device", ::cdevice, cdevice , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += WSSoapValue("CallID", ::cCallID, cCallID , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += "</q1:ConnectionClear>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"",; 
	"RPCX",::_URL,,,; 
	::_URL)

::Init()
::nConnectionClearReturn :=  WSAdvValue( oXmlRet,"_CONNECTIONCLEARRETURN","int",NIL,NIL,NIL,"N",NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method OneStepCallTransfer of Service WSSmartCTIWSCommandService

WSMETHOD OneStepCallTransfer WSSEND cdevice,cdeviceTo WSRECEIVE nOneStepCallTransferReturn WSCLIENT WSSmartCTIWSCommandService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<q1:OneStepCallTransfer xmlns:q1="http://DefaultNamespace">'
cSoap += WSSoapValue("device", ::cdevice, cdevice , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += WSSoapValue("deviceTo", ::cdeviceTo, cdeviceTo , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += "</q1:OneStepCallTransfer>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"",; 
	"RPCX",::_URL,,,; 
	::_URL)

::Init()
::nOneStepCallTransferReturn :=  WSAdvValue( oXmlRet,"_ONESTEPCALLTRANSFERRETURN","int",NIL,NIL,NIL,"N",NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method ImmediateTransfer of Service WSSmartCTIWSCommandService

WSMETHOD ImmediateTransfer WSSEND cdevice,cdeviceTo WSRECEIVE nImmediateTransferReturn WSCLIENT WSSmartCTIWSCommandService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<q1:ImmediateTransfer xmlns:q1="http://DefaultNamespace">'
cSoap += WSSoapValue("device", ::cdevice, cdevice , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += WSSoapValue("deviceTo", ::cdeviceTo, cdeviceTo , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += "</q1:ImmediateTransfer>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"",; 
	"RPCX",::_URL,,,; 
	::_URL)

::Init()
::nImmediateTransferReturn :=  WSAdvValue( oXmlRet,"_IMMEDIATETRANSFERRETURN","int",NIL,NIL,NIL,"N",NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method queryAgentState of Service WSSmartCTIWSCommandService

WSMETHOD queryAgentState WSSEND ccDevice WSRECEIVE nqueryAgentStateReturn WSCLIENT WSSmartCTIWSCommandService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<q1:queryAgentState xmlns:q1="http://www.w3.org/2001/XMLSchema">'
cSoap += WSSoapValue("cDevice", ::ccDevice, ccDevice , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += "</q1:queryAgentState>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"",; 
	"RPCX",::_URL,,,; 
	::_URL)

::Init()
::nqueryAgentStateReturn :=  WSAdvValue( oXmlRet,"_QUERYAGENTSTATERETURN","int",NIL,NIL,NIL,"N",NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method GetInfoChamAtiv of Service WSSmartCTIWSCommandService

WSMETHOD GetInfoChamAtiv WSSEND ccDevice WSRECEIVE cGetInfoChamAtivReturn WSCLIENT WSSmartCTIWSCommandService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<q1:GetInfoChamAtiv xmlns:q1="http://www.w3.org/2001/XMLSchema">'
cSoap += WSSoapValue("cDevice", ::ccDevice, ccDevice , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += "</q1:GetInfoChamAtiv>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"",; 
	"RPCX",::_URL,,,; 
	::_URL)

::Init()
::cGetInfoChamAtivReturn :=  WSAdvValue( oXmlRet,"_GETINFOCHAMATIVRETURN","string",NIL,NIL,NIL,"S",NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method getActiveCallInfo of Service WSSmartCTIWSCommandService

WSMETHOD getActiveCallInfo WSSEND ccDevice WSRECEIVE cgetActiveCallInfoReturn WSCLIENT WSSmartCTIWSCommandService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<q1:getActiveCallInfo xmlns:q1="http://www.w3.org/2001/XMLSchema">'
cSoap += WSSoapValue("cDevice", ::ccDevice, ccDevice , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += "</q1:getActiveCallInfo>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"",; 
	"RPCX",::_URL,,,; 
	::_URL)

::Init()
::cgetActiveCallInfoReturn :=  WSAdvValue( oXmlRet,"_GETACTIVECALLINFORETURN","string",NIL,NIL,NIL,"S",NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method Logon of Service WSSmartCTIWSCommandService

WSMETHOD Logon WSSEND cdevice,cagentID,cgroupID WSRECEIVE nLogonReturn WSCLIENT WSSmartCTIWSCommandService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<q1:Logon xmlns:q1="http://DefaultNamespace">'
cSoap += WSSoapValue("device", ::cdevice, cdevice , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += WSSoapValue("agentID", ::cagentID, cagentID , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += WSSoapValue("groupID", ::cgroupID, cgroupID , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += "</q1:Logon>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"",; 
	"RPCX",::_URL,,,; 
	::_URL)

::Init()
::nLogonReturn       :=  WSAdvValue( oXmlRet,"_LOGONRETURN","int",NIL,NIL,NIL,"N",NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method showVersion of Service WSSmartCTIWSCommandService

WSMETHOD showVersion WSSEND NULLPARAM WSRECEIVE cshowVersionReturn WSCLIENT WSSmartCTIWSCommandService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<q1:showVersion xmlns:q1="http://DefaultNamespace">'
cSoap += "</q1:showVersion>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"",; 
	"RPCX",::_URL,,,; 
	::_URL)

::Init()
::cshowVersionReturn :=  WSAdvValue( oXmlRet,"_SHOWVERSIONRETURN","string",NIL,NIL,NIL,"S",NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method selfTest of Service WSSmartCTIWSCommandService

WSMETHOD selfTest WSSEND NULLPARAM WSRECEIVE nselfTestReturn WSCLIENT WSSmartCTIWSCommandService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<q1:selfTest xmlns:q1="http://DefaultNamespace">'
cSoap += "</q1:selfTest>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"",; 
	"RPCX",::_URL,,,; 
	::_URL)

::Init()
::nselfTestReturn    :=  WSAdvValue( oXmlRet,"_SELFTESTRETURN","int",NIL,NIL,NIL,"N",NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method LogonPass of Service WSSmartCTIWSCommandService

WSMETHOD LogonPass WSSEND cdevice,cagentID,cgroupID,cagentPass WSRECEIVE nLogonPassReturn WSCLIENT WSSmartCTIWSCommandService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<q1:LogonPass xmlns:q1="http://DefaultNamespace">'
cSoap += WSSoapValue("device", ::cdevice, cdevice , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += WSSoapValue("agentID", ::cagentID, cagentID , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += WSSoapValue("groupID", ::cgroupID, cgroupID , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += WSSoapValue("agentPass", ::cagentPass, cagentPass , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += "</q1:LogonPass>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"",; 
	"RPCX",::_URL,,,; 
	::_URL)

::Init()
::nLogonPassReturn   :=  WSAdvValue( oXmlRet,"_LOGONPASSRETURN","int",NIL,NIL,NIL,"N",NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method Logoff of Service WSSmartCTIWSCommandService

WSMETHOD Logoff WSSEND cdevice,cagentID,cgroupID WSRECEIVE nLogoffReturn WSCLIENT WSSmartCTIWSCommandService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<q1:Logoff xmlns:q1="http://DefaultNamespace">'
cSoap += WSSoapValue("device", ::cdevice, cdevice , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += WSSoapValue("agentID", ::cagentID, cagentID , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += WSSoapValue("groupID", ::cgroupID, cgroupID , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += "</q1:Logoff>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"",; 
	"RPCX",::_URL,,,; 
	::_URL)

::Init()
::nLogoffReturn      :=  WSAdvValue( oXmlRet,"_LOGOFFRETURN","int",NIL,NIL,NIL,"N",NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method LogoffPass of Service WSSmartCTIWSCommandService

WSMETHOD LogoffPass WSSEND cdevice,cagentID,cgroupID,cagentPass WSRECEIVE nLogoffPassReturn WSCLIENT WSSmartCTIWSCommandService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<q1:LogoffPass xmlns:q1="http://DefaultNamespace">'
cSoap += WSSoapValue("device", ::cdevice, cdevice , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += WSSoapValue("agentID", ::cagentID, cagentID , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += WSSoapValue("groupID", ::cgroupID, cgroupID , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += WSSoapValue("agentPass", ::cagentPass, cagentPass , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += "</q1:LogoffPass>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"",; 
	"RPCX",::_URL,,,; 
	::_URL)

::Init()
::nLogoffPassReturn  :=  WSAdvValue( oXmlRet,"_LOGOFFPASSRETURN","int",NIL,NIL,NIL,"N",NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method Ready of Service WSSmartCTIWSCommandService

WSMETHOD Ready WSSEND cdevice,cagentID,cgroupID WSRECEIVE nReadyReturn WSCLIENT WSSmartCTIWSCommandService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<q1:Ready xmlns:q1="http://DefaultNamespace">'
cSoap += WSSoapValue("device", ::cdevice, cdevice , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += WSSoapValue("agentID", ::cagentID, cagentID , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += WSSoapValue("groupID", ::cgroupID, cgroupID , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += "</q1:Ready>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"",; 
	"RPCX",::_URL,,,; 
	::_URL)

::Init()
::nReadyReturn       :=  WSAdvValue( oXmlRet,"_READYRETURN","int",NIL,NIL,NIL,"N",NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method ReadyPass of Service WSSmartCTIWSCommandService

WSMETHOD ReadyPass WSSEND cdevice,cagentID,cgroupID,cagentPass WSRECEIVE nReadyPassReturn WSCLIENT WSSmartCTIWSCommandService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<q1:ReadyPass xmlns:q1="http://DefaultNamespace">'
cSoap += WSSoapValue("device", ::cdevice, cdevice , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += WSSoapValue("agentID", ::cagentID, cagentID , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += WSSoapValue("groupID", ::cgroupID, cgroupID , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += WSSoapValue("agentPass", ::cagentPass, cagentPass , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += "</q1:ReadyPass>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"",; 
	"RPCX",::_URL,,,; 
	::_URL)

::Init()
::nReadyPassReturn   :=  WSAdvValue( oXmlRet,"_READYPASSRETURN","int",NIL,NIL,NIL,"N",NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method NotReady of Service WSSmartCTIWSCommandService

WSMETHOD NotReady WSSEND cdevice,cagentID,cgroupID WSRECEIVE nNotReadyReturn WSCLIENT WSSmartCTIWSCommandService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<q1:NotReady xmlns:q1="http://DefaultNamespace">'
cSoap += WSSoapValue("device", ::cdevice, cdevice , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += WSSoapValue("agentID", ::cagentID, cagentID , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += WSSoapValue("groupID", ::cgroupID, cgroupID , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += "</q1:NotReady>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"",; 
	"RPCX",::_URL,,,; 
	::_URL)

::Init()
::nNotReadyReturn    :=  WSAdvValue( oXmlRet,"_NOTREADYRETURN","int",NIL,NIL,NIL,"N",NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method NotReadyPass of Service WSSmartCTIWSCommandService

WSMETHOD NotReadyPass WSSEND cdevice,cagentID,cgroupID,cagentPass WSRECEIVE nNotReadyPassReturn WSCLIENT WSSmartCTIWSCommandService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<q1:NotReadyPass xmlns:q1="http://DefaultNamespace">'
cSoap += WSSoapValue("device", ::cdevice, cdevice , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += WSSoapValue("agentID", ::cagentID, cagentID , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += WSSoapValue("groupID", ::cgroupID, cgroupID , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += WSSoapValue("agentPass", ::cagentPass, cagentPass , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += "</q1:NotReadyPass>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"",; 
	"RPCX",::_URL,,,; 
	::_URL)

::Init()
::nNotReadyPassReturn :=  WSAdvValue( oXmlRet,"_NOTREADYPASSRETURN","int",NIL,NIL,NIL,"N",NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method MakeCall of Service WSSmartCTIWSCommandService

WSMETHOD MakeCall WSSEND cdevice,ctelephoneNumber WSRECEIVE nMakeCallReturn WSCLIENT WSSmartCTIWSCommandService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<q1:MakeCall xmlns:q1="http://DefaultNamespace">'
cSoap += WSSoapValue("device", ::cdevice, cdevice , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += WSSoapValue("telephoneNumber", ::ctelephoneNumber, ctelephoneNumber , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += "</q1:MakeCall>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"",; 
	"RPCX",::_URL,,,; 
	::_URL)

::Init()
::nMakeCallReturn    :=  WSAdvValue( oXmlRet,"_MAKECALLRETURN","int",NIL,NIL,NIL,"N",NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method MakeCallPass of Service WSSmartCTIWSCommandService

WSMETHOD MakeCallPass WSSEND cdevice,ctelephoneNumber,cagentID,cagentPass,croute WSRECEIVE nMakeCallPassReturn WSCLIENT WSSmartCTIWSCommandService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<q1:MakeCallPass xmlns:q1="http://DefaultNamespace">'
cSoap += WSSoapValue("device", ::cdevice, cdevice , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += WSSoapValue("telephoneNumber", ::ctelephoneNumber, ctelephoneNumber , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += WSSoapValue("agentID", ::cagentID, cagentID , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += WSSoapValue("agentPass", ::cagentPass, cagentPass , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += WSSoapValue("route", ::croute, croute , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += "</q1:MakeCallPass>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"",; 
	"RPCX",::_URL,,,; 
	::_URL)

::Init()
::nMakeCallPassReturn :=  WSAdvValue( oXmlRet,"_MAKECALLPASSRETURN","int",NIL,NIL,NIL,"N",NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method Answer of Service WSSmartCTIWSCommandService

WSMETHOD Answer WSSEND cdevice WSRECEIVE nAnswerReturn WSCLIENT WSSmartCTIWSCommandService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<q1:Answer xmlns:q1="http://www.w3.org/2001/XMLSchema">'
cSoap += WSSoapValue("device", ::cdevice, cdevice , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += "</q1:Answer>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"",; 
	"RPCX",::_URL,,,; 
	::_URL)

::Init()
::nAnswerReturn      :=  WSAdvValue( oXmlRet,"_ANSWERRETURN","int",NIL,NIL,NIL,"N",NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method Transfer of Service WSSmartCTIWSCommandService

WSMETHOD Transfer WSSEND cdevice WSRECEIVE nTransferReturn WSCLIENT WSSmartCTIWSCommandService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<q1:Transfer xmlns:q1="http://www.w3.org/2001/XMLSchema">'
cSoap += WSSoapValue("device", ::cdevice, cdevice , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += "</q1:Transfer>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"",; 
	"RPCX",::_URL,,,; 
	::_URL)

::Init()
::nTransferReturn    :=  WSAdvValue( oXmlRet,"_TRANSFERRETURN","int",NIL,NIL,NIL,"N",NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method Conference of Service WSSmartCTIWSCommandService

WSMETHOD Conference WSSEND cdevice WSRECEIVE nConferenceReturn WSCLIENT WSSmartCTIWSCommandService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<q1:Conference xmlns:q1="http://www.w3.org/2001/XMLSchema">'
cSoap += WSSoapValue("device", ::cdevice, cdevice , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += "</q1:Conference>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"",; 
	"RPCX",::_URL,,,; 
	::_URL)

::Init()
::nConferenceReturn  :=  WSAdvValue( oXmlRet,"_CONFERENCERETURN","int",NIL,NIL,NIL,"N",NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method Consultation of Service WSSmartCTIWSCommandService

WSMETHOD Consultation WSSEND cdevice,cdeviceTo,cRoute WSRECEIVE nConsultationReturn WSCLIENT WSSmartCTIWSCommandService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<q1:Consultation xmlns:q1="http://DefaultNamespace">'
cSoap += WSSoapValue("device", ::cdevice, cdevice , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += WSSoapValue("deviceTo", ::cdeviceTo, cdeviceTo , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += WSSoapValue("Route", ::cRoute, cRoute , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += "</q1:Consultation>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"",; 
	"RPCX",::_URL,,,; 
	::_URL)

::Init()
::nConsultationReturn :=  WSAdvValue( oXmlRet,"_CONSULTATIONRETURN","int",NIL,NIL,NIL,"N",NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method Hold of Service WSSmartCTIWSCommandService

WSMETHOD Hold WSSEND cdevice WSRECEIVE nHoldReturn WSCLIENT WSSmartCTIWSCommandService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<q1:Hold xmlns:q1="http://www.w3.org/2001/XMLSchema">'
cSoap += WSSoapValue("device", ::cdevice, cdevice , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += "</q1:Hold>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"",; 
	"RPCX",::_URL,,,; 
	::_URL)

::Init()
::nHoldReturn        :=  WSAdvValue( oXmlRet,"_HOLDRETURN","int",NIL,NIL,NIL,"N",NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method Retrieve of Service WSSmartCTIWSCommandService

WSMETHOD Retrieve WSSEND cdevice WSRECEIVE nRetrieveReturn WSCLIENT WSSmartCTIWSCommandService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<q1:Retrieve xmlns:q1="http://www.w3.org/2001/XMLSchema">'
cSoap += WSSoapValue("device", ::cdevice, cdevice , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += "</q1:Retrieve>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"",; 
	"RPCX",::_URL,,,; 
	::_URL)

::Init()
::nRetrieveReturn    :=  WSAdvValue( oXmlRet,"_RETRIEVERETURN","int",NIL,NIL,NIL,"N",NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method Alternate of Service WSSmartCTIWSCommandService

WSMETHOD Alternate WSSEND cdevice WSRECEIVE nAlternateReturn WSCLIENT WSSmartCTIWSCommandService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<q1:Alternate xmlns:q1="http://www.w3.org/2001/XMLSchema">'
cSoap += WSSoapValue("device", ::cdevice, cdevice , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += "</q1:Alternate>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"",; 
	"RPCX",::_URL,,,; 
	::_URL)

::Init()
::nAlternateReturn   :=  WSAdvValue( oXmlRet,"_ALTERNATERETURN","int",NIL,NIL,NIL,"N",NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method Redirect of Service WSSmartCTIWSCommandService

WSMETHOD Redirect WSSEND cdevice,cdeviceTo WSRECEIVE nRedirectReturn WSCLIENT WSSmartCTIWSCommandService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<q1:Redirect xmlns:q1="http://DefaultNamespace">'
cSoap += WSSoapValue("device", ::cdevice, cdevice , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += WSSoapValue("deviceTo", ::cdeviceTo, cdeviceTo , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += "</q1:Redirect>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"",; 
	"RPCX",::_URL,,,; 
	::_URL)

::Init()
::nRedirectReturn    :=  WSAdvValue( oXmlRet,"_REDIRECTRETURN","int",NIL,NIL,NIL,"N",NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method StartRec of Service WSSmartCTIWSCommandService

WSMETHOD StartRec WSSEND cdevice WSRECEIVE nStartRecReturn WSCLIENT WSSmartCTIWSCommandService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<q1:StartRec xmlns:q1="http://www.w3.org/2001/XMLSchema">'
cSoap += WSSoapValue("device", ::cdevice, cdevice , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += "</q1:StartRec>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"",; 
	"RPCX",::_URL,,,; 
	::_URL)

::Init()
::nStartRecReturn    :=  WSAdvValue( oXmlRet,"_STARTRECRETURN","int",NIL,NIL,NIL,"N",NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method StopRec of Service WSSmartCTIWSCommandService

WSMETHOD StopRec WSSEND cdevice WSRECEIVE nStopRecReturn WSCLIENT WSSmartCTIWSCommandService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<q1:StopRec xmlns:q1="http://www.w3.org/2001/XMLSchema">'
cSoap += WSSoapValue("device", ::cdevice, cdevice , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += "</q1:StopRec>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"",; 
	"RPCX",::_URL,,,; 
	::_URL)

::Init()
::nStopRecReturn     :=  WSAdvValue( oXmlRet,"_STOPRECRETURN","int",NIL,NIL,NIL,"N",NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method SystemStatus of Service WSSmartCTIWSCommandService

WSMETHOD SystemStatus WSSEND NULLPARAM WSRECEIVE nSystemStatusReturn WSCLIENT WSSmartCTIWSCommandService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<q1:SystemStatus xmlns:q1="http://DefaultNamespace">'
cSoap += "</q1:SystemStatus>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"",; 
	"RPCX",::_URL,,,; 
	::_URL)

::Init()
::nSystemStatusReturn :=  WSAdvValue( oXmlRet,"_SYSTEMSTATUSRETURN","int",NIL,NIL,NIL,"N",NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method GetCallList of Service WSSmartCTIWSCommandService

WSMETHOD GetCallList WSSEND cgroupID WSRECEIVE cGetCallListReturn WSCLIENT WSSmartCTIWSCommandService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<q1:GetCallList xmlns:q1="http://www.w3.org/2001/XMLSchema">'
cSoap += WSSoapValue("groupID", ::cgroupID, cgroupID , "string", .T. , .T. , 0 , NIL, .F.) 
cSoap += "</q1:GetCallList>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"",; 
	"RPCX",::_URL,,,; 
	::_URL)

::Init()
::cGetCallListReturn :=  WSAdvValue( oXmlRet,"_GETCALLLISTRETURN","string",NIL,NIL,NIL,"S",NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.



