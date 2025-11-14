#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    http://localhost:8080/tsa-ejb-11.5.0/NaturalPersonIntegrationServiceBean?wsdl
Gerado em        06/16/11 15:58:55
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.110315
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _PPGLNMB ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSNaturalPersonIntegrationServiceBeanService
------------------------------------------------------------------------------- */

WSCLIENT WSNaturalPersonIntegrationServiceBeanService

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD remove
	WSMETHOD insertOrUpdate

	WSDATA   _URL                      AS String
	WSDATA   _HEADOUT                  AS Array of String
	WSDATA   carg0                     AS string
	WSDATA   oWSarg0	               AS NaturalPersonIntegrationServiceBeanService_statusDTO
	WSDATA   oWSstatusDTO              AS NaturalPersonIntegrationServiceBeanService_statusDTO
	WSDATA   oWSnaturalPersonDTO       AS NaturalPersonIntegrationServiceBeanService_naturalPersonDTO

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSNaturalPersonIntegrationServiceBeanService
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.101202A-20110330] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSNaturalPersonIntegrationServiceBeanService
	::oWSarg0		      := {} // Array Of  NaturalPersonIntegrationServiceBeanService_STATUSDTO():New()
	::oWSstatusDTO        := {} // Array Of  NaturalPersonIntegrationServiceBeanService_STATUSDTO():New()
	::oWSnaturalPersonDTO := {} // Array Of  NaturalPersonIntegrationServiceBeanService_NATURALPERSONDTO():New()
Return

WSMETHOD RESET WSCLIENT WSNaturalPersonIntegrationServiceBeanService
	::carg0              := NIL 
	::oWSarg0       := NIL 
	::oWSstatusDTO       := NIL 
	::oWSnaturalPersonDTO := NIL 
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSNaturalPersonIntegrationServiceBeanService
Local oClone := WSNaturalPersonIntegrationServiceBeanService():New()
	oClone:_URL          := ::_URL 
	oClone:carg0         := ::carg0
	oClone:oWSarg0  :=  IIF(::oWSstatusDTO = NIL , NIL ,::oWSstatusDTO:Clone() )
	oClone:oWSstatusDTO  :=  IIF(::oWSstatusDTO = NIL , NIL ,::oWSstatusDTO:Clone() )
	oClone:oWSnaturalPersonDTO :=  IIF(::oWSnaturalPersonDTO = NIL , NIL ,::oWSnaturalPersonDTO:Clone() )
Return oClone

// WSDL Method remove of Service WSNaturalPersonIntegrationServiceBeanService

WSMETHOD remove WSSEND carg0 WSRECEIVE oWSstatusDTO WSCLIENT WSNaturalPersonIntegrationServiceBeanService
Local cSoap := "" , oXmlRet
Local oATmp01
BEGIN WSMETHOD

cSoap += '<remove xmlns="http://naturalperson.tsa.totvs.com/">'
cSoap += WSSoapValue("arg0", ::carg0, carg0 , "string", .F. , .F., 0 , NIL, .T.) 
cSoap += "</remove>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"",; 
	"DOCUMENT","http://naturalperson.tsa.totvs.com/",,,; 
	"http://localhost:8080/tsa-ejb-11.5.0/NaturalPersonIntegrationServiceBean")

::Init()
::oWSstatusDTO := WSAdvValue( oXmlRet,"_NS1_REMOVERESPONSE:_RETURN","statusDTO",NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method insertOrUpdate of Service WSNaturalPersonIntegrationServiceBeanService

WSMETHOD insertOrUpdate WSSEND oWSarg0 WSRECEIVE oWSnaturalPersonDTO WSCLIENT WSNaturalPersonIntegrationServiceBeanService
Local cSoap := "" , oXmlRet
BEGIN WSMETHOD

cSoap += '<insertOrUpdate xmlns="http://naturalperson.tsa.totvs.com/">'
cSoap += WSSoapValue("arg0", ::oWSarg0, oWSarg0 , "naturalPersonDTO", .F. , .F., 0 , NIL, .T.) 
cSoap += "</insertOrUpdate>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"",; 
	"DOCUMENT","http://naturalperson.tsa.totvs.com/",,,; 
	"http://localhost:8080/tsa-ejb-11.5.0/NaturalPersonIntegrationServiceBean")

If valtype(oXmlRet)="O"
	::oWSNaturalPersonDTO := NaturalPersonIntegrationServiceBeanService_NaturalPersonDTO():New()
	::oWSNaturalPersonDTO:SOAPRECV(oXmlRet:_NS1_INSERTORUPDATERESPONSE:_RETURN)
Endif

END WSMETHOD

oXmlRet := NIL
Return .T.


// WSDL Data Structure statusDTO

WSSTRUCT NaturalPersonIntegrationServiceBeanService_statusDTO
	WSDATA   cexternalKey              AS string OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT NaturalPersonIntegrationServiceBeanService_statusDTO
	::Init()
Return Self

WSMETHOD INIT WSCLIENT NaturalPersonIntegrationServiceBeanService_statusDTO
Return

WSMETHOD CLONE WSCLIENT NaturalPersonIntegrationServiceBeanService_statusDTO
	Local oClone := NaturalPersonIntegrationServiceBeanService_statusDTO():NEW()
	oClone:cexternalKey         := ::cexternalKey
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT NaturalPersonIntegrationServiceBeanService_statusDTO
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cexternalKey       :=  WSAdvValue( oResponse,"_EXTERNALKEY","string",NIL,NIL,NIL,"S",NIL,"tns") 
Return

// WSDL Data Structure naturalPersonDTO

WSSTRUCT NaturalPersonIntegrationServiceBeanService_naturalPersonDTO
	WSDATA   cstatuscode               AS string OPTIONAL
	WSDATA   cstatusdescription        AS string OPTIONAL
	WSDATA   caddress                  AS string OPTIONAL
	WSDATA   ccity                     AS string OPTIONAL
	WSDATA   ccountry                  AS string OPTIONAL
	WSDATA   cemail                    AS string OPTIONAL
	WSDATA   cexternalKey              AS string OPTIONAL
	WSDATA   cfederalId                AS string OPTIONAL
	WSDATA   cidCard                   AS string OPTIONAL
	WSDATA   cidCardDate               AS dateTime OPTIONAL
	WSDATA   cidCardEmitter            AS string OPTIONAL
	WSDATA   cidCardState              AS string OPTIONAL
	WSDATA   cimage                    AS base64Binary OPTIONAL
	WSDATA   cname                     AS string OPTIONAL
	WSDATA   cneighborhood             AS string OPTIONAL
	WSDATA   nphone1                   AS int OPTIONAL
	WSDATA   nphone2                   AS int OPTIONAL
	WSDATA   phoneCode1                AS int OPTIONAL
	WSDATA   phoneCode2                AS int OPTIONAL
	WSDATA   cstate                    AS string OPTIONAL
	WSDATA   czipCode                  AS string OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT NaturalPersonIntegrationServiceBeanService_naturalPersonDTO
	::Init()
Return Self

WSMETHOD INIT WSCLIENT NaturalPersonIntegrationServiceBeanService_naturalPersonDTO
Return

WSMETHOD CLONE WSCLIENT NaturalPersonIntegrationServiceBeanService_naturalPersonDTO
	Local oClone := NaturalPersonIntegrationServiceBeanService_naturalPersonDTO():NEW()
	oClone:cstatuscode          := ::cstatuscode
	oClone:cstatusdescription   := ::cstatusdescription
	oClone:caddress             := ::caddress
	oClone:ccity                := ::ccity
	oClone:ccountry             := ::ccountry
	oClone:cemail               := ::cemail
	oClone:cexternalKey         := ::cexternalKey
	oClone:cfederalId           := ::cfederalId
	oClone:cidCard              := ::cidCard
	oClone:cidCardDate          := ::cidCardDate
	oClone:cidCardEmitter       := ::cidCardEmitter
	oClone:cidCardState         := ::cidCardState
	oClone:cimage               := ::cimage
	oClone:cname                := ::cname
	oClone:cneighborhood        := ::cneighborhood
	oClone:nphone1              := ::nphone1
	oClone:nphone2              := ::nphone2
	oClone:phoneCode1          := ::phoneCode1
	oClone:phoneCode2          := ::phoneCode2
	oClone:cstate               := ::cstate
	oClone:czipCode             := ::czipCode
Return oClone

WSMETHOD SOAPSEND WSCLIENT NaturalPersonIntegrationServiceBeanService_naturalPersonDTO
	Local cSoap := ""
	cSoap += WSSoapValue("statuscode", ::cstatuscode, ::cstatuscode , "string", .F. , .F., 0 , NIL, .T.) 
	cSoap += WSSoapValue("statusdescription", ::cstatusdescription, ::cstatusdescription , "string", .F. , .F., 0 , NIL, .T.) 
	cSoap += WSSoapValue("address", ::caddress, ::caddress , "string", .F. , .F., 0 , NIL, .T.) 
	cSoap += WSSoapValue("city", ::ccity, ::ccity , "string", .F. , .F., 0 , NIL, .T.) 
	cSoap += WSSoapValue("country", ::ccountry, ::ccountry , "string", .F. , .F., 0 , NIL, .T.) 
	cSoap += WSSoapValue("email", ::cemail, ::cemail , "string", .F. , .F., 0 , NIL, .T.) 
	cSoap += WSSoapValue("externalKey", ::cexternalKey, ::cexternalKey , "string", .F. , .F., 0 , NIL, .T.) 
	cSoap += WSSoapValue("federalId", ::cfederalId, ::cfederalId , "string", .F. , .F., 0 , NIL, .T.) 
	cSoap += WSSoapValue("idCard", ::cidCard, ::cidCard , "string", .F. , .F., 0 , NIL, .T.) 
	cSoap += WSSoapValue("idCardDate", ::cidCardDate, ::cidCardDate , "dateTime", .F. , .F., 0 , NIL, .T.) 
	cSoap += WSSoapValue("idCardEmitter", ::cidCardEmitter, ::cidCardEmitter , "string", .F. , .F., 0 , NIL, .T.) 
	cSoap += WSSoapValue("idCardState", ::cidCardState, ::cidCardState , "string", .F. , .F., 0 , NIL, .T.) 
	cSoap += WSSoapValue("image", ::cimage, ::cimage , "base64Binary", .F. , .F., 0 , NIL, .T.) 
	cSoap += WSSoapValue("name", ::cname, ::cname , "string", .F. , .F., 0 , NIL, .T.) 
	cSoap += WSSoapValue("neighborhood", ::cneighborhood, ::cneighborhood , "string", .F. , .F., 0 , NIL, .T.) 
	cSoap += WSSoapValue("phone1", ::nphone1, ::nphone1 , "int", .F. , .F., 0 , NIL, .T.) 
	cSoap += WSSoapValue("phone2", ::nphone2, ::nphone2 , "int", .F. , .F., 0 , NIL, .T.) 
	cSoap += WSSoapValue("phoneCode1", ::phoneCode1, ::phoneCode1 , "int", .F. , .F., 0 , NIL, .T.) 
	cSoap += WSSoapValue("phoneCode2", ::phoneCode2, ::phoneCode2 , "int", .F. , .F., 0 , NIL, .T.) 
	cSoap += WSSoapValue("state", ::cstate, ::cstate , "string", .F. , .F., 0 , NIL, .T.) 
	cSoap += WSSoapValue("zipCode", ::czipCode, ::czipCode , "string", .F. , .F., 0 , NIL, .T.) 
Return cSoap

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT NaturalPersonIntegrationServiceBeanService_naturalPersonDTO
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cstatuscode        :=  WSAdvValue( oResponse,"_STATUSCODE","string",NIL,NIL,NIL,"S",NIL,"tns") 
	::cstatusdescription :=  WSAdvValue( oResponse,"_STATUSDESCRIPTION","string",NIL,NIL,NIL,"S",NIL,"tns") 
	::caddress           :=  WSAdvValue( oResponse,"_ADDRESS","string",NIL,NIL,NIL,"S",NIL,"tns") 
	::ccity              :=  WSAdvValue( oResponse,"_CITY","string",NIL,NIL,NIL,"S",NIL,"tns") 
	::ccountry           :=  WSAdvValue( oResponse,"_COUNTRY","string",NIL,NIL,NIL,"S",NIL,"tns") 
	::cemail             :=  WSAdvValue( oResponse,"_EMAIL","string",NIL,NIL,NIL,"S",NIL,"tns") 
	::cexternalKey       :=  WSAdvValue( oResponse,"_EXTERNALKEY","string",NIL,NIL,NIL,"S",NIL,"tns") 
	::cfederalId         :=  WSAdvValue( oResponse,"_FEDERALID","string",NIL,NIL,NIL,"S",NIL,"tns") 
	::cidCard            :=  WSAdvValue( oResponse,"_IDCARD","string",NIL,NIL,NIL,"S",NIL,"tns") 
	::cidCardDate        :=  WSAdvValue( oResponse,"_IDCARDDATE","dateTime",NIL,NIL,NIL,"S",NIL,"tns") 
	::cidCardEmitter     :=  WSAdvValue( oResponse,"_IDCARDEMITTER","string",NIL,NIL,NIL,"S",NIL,"tns") 
	::cidCardState       :=  WSAdvValue( oResponse,"_IDCARDSTATE","string",NIL,NIL,NIL,"S",NIL,"tns") 
	::cimage             :=  WSAdvValue( oResponse,"_IMAGE","base64Binary",NIL,NIL,NIL,"SB",NIL,"tns") 
	::cname              :=  WSAdvValue( oResponse,"_NAME","string",NIL,NIL,NIL,"S",NIL,"tns") 
	::cneighborhood      :=  WSAdvValue( oResponse,"_NEIGHBORHOOD","string",NIL,NIL,NIL,"S",NIL,"tns") 
	::nphone1            :=  WSAdvValue( oResponse,"_PHONE1","int",NIL,NIL,NIL,"N",NIL,"tns") 
	::nphone2            :=  WSAdvValue( oResponse,"_PHONE2","int",NIL,NIL,NIL,"N",NIL,"tns") 
	::phoneCode1        :=  WSAdvValue( oResponse,"_PHONECODE1","int",NIL,NIL,NIL,"N",NIL,"tns") 
	::phoneCode2        :=  WSAdvValue( oResponse,"_PHONECODE2","int",NIL,NIL,NIL,"N",NIL,"tns") 
	::cstate             :=  WSAdvValue( oResponse,"_STATE","string",NIL,NIL,NIL,"S",NIL,"tns") 
	::czipCode           :=  WSAdvValue( oResponse,"_ZIPCODE","string",NIL,NIL,NIL,"S",NIL,"tns") 
Return


