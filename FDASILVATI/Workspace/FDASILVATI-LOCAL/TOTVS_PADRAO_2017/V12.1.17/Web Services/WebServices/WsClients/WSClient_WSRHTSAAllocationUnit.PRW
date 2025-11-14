#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    http://localhost:8080/tsa-ejb-11.5.0/AllocationUnitIntegrationServiceBean?wsdl
Gerado em        06/13/11 19:05:30
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.110315
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _JOIJYBU ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSAllocationUnitIntegrationServiceBeanService
------------------------------------------------------------------------------- */

WSCLIENT WSAllocationUnitIntegrationServiceBeanService

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD insertOrUpdate
	WSMETHOD remove

	WSDATA   _URL                      AS String
	WSDATA   _HEADOUT                  AS Array of String
	WSDATA   carg0                     AS string
	WSDATA   oWSarg0                   AS AllocationUnitIntegrationServiceBeanService_allocationUnitDTO
	WSDATA   oWSallocationUnitDTO      AS AllocationUnitIntegrationServiceBeanService_allocationUnitDTO
	WSDATA   oWSstatusDTO              AS AllocationUnitIntegrationServiceBeanService_statusDTO

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSAllocationUnitIntegrationServiceBeanService
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.101202A-20110330] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSAllocationUnitIntegrationServiceBeanService
	::oWSarg0            := {} // Array Of  AllocationUnitIntegrationServiceBeanService_ALLOCATIONUNITDTO():New()
	::oWSallocationUnitDTO := {} // Array Of  AllocationUnitIntegrationServiceBeanService_ALLOCATIONUNITDTO():New()
	::oWSstatusDTO       := {} // Array Of  AllocationUnitIntegrationServiceBeanService_STATUSDTO():New()
Return

WSMETHOD RESET WSCLIENT WSAllocationUnitIntegrationServiceBeanService
	::carg0              := NIL 
	::oWSarg0            := NIL 
	::oWSallocationUnitDTO := NIL 
	::oWSstatusDTO       := NIL 
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSAllocationUnitIntegrationServiceBeanService
Local oClone := WSAllocationUnitIntegrationServiceBeanService():New()
	oClone:_URL          := ::_URL 
	oClone:carg0         := ::carg0
	oClone:oWSarg0       :=  IIF(::oWSarg0 = NIL , NIL ,::oWSarg0:Clone() )
	oClone:oWSallocationUnitDTO :=  IIF(::oWSallocationUnitDTO = NIL , NIL ,::oWSallocationUnitDTO:Clone() )
	oClone:oWSstatusDTO  :=  IIF(::oWSstatusDTO = NIL , NIL ,::oWSstatusDTO:Clone() )
Return oClone

// WSDL Method insertOrUpdate of Service WSAllocationUnitIntegrationServiceBeanService

WSMETHOD insertOrUpdate WSSEND oWSarg0 WSRECEIVE oWSallocationUnitDTO WSCLIENT WSAllocationUnitIntegrationServiceBeanService
Local cSoap := "" , oXmlRet
BEGIN WSMETHOD

cSoap += '<insertOrUpdate xmlns="http://allocationunit.tsa.totvs.com/">'
cSoap += WSSoapValue("arg0", ::oWSarg0, oWSarg0 , "allocationUnitDTO", .F. , .F., 0 , NIL, .T.) 
cSoap += "</insertOrUpdate>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"",; 
	"DOCUMENT","http://allocationunit.tsa.totvs.com/",,,; 
	"http://localhost:8080/tsa-ejb-11.5.0/AllocationUnitIntegrationServiceBean")

If valtype(oXmlRet)="O"
	::oWSAllocationUnitDTO := AllocationUnitIntegrationServiceBeanService_allocationUnitDTO():New()
	::oWSAllocationUnitDTO:SOAPRECV(oXmlRet:_NS1_INSERTORUPDATERESPONSE:_RETURN)
Endif

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method remove of Service WSAllocationUnitIntegrationServiceBeanService

WSMETHOD remove WSSEND carg0 WSRECEIVE oWSstatusDTO WSCLIENT WSAllocationUnitIntegrationServiceBeanService
Local cSoap := "" , oXmlRet
Local oATmp01
BEGIN WSMETHOD

cSoap += '<remove xmlns="http://allocationunit.tsa.totvs.com/">'
cSoap += WSSoapValue("arg0", ::carg0, carg0 , "string", .F. , .F., 0 , NIL, .T.) 
cSoap += "</remove>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"",; 
	"DOCUMENT","http://allocationunit.tsa.totvs.com/",,,; 
	"http://localhost:8080/tsa-ejb-11.5.0/AllocationUnitIntegrationServiceBean")

::Init()
oATmp01 :=           WSAdvValue( oXmlRet,"_REMOVERESPONSE:_RETURN","statusDTO",NIL,NIL,NIL,NIL,NIL,"tns") 
If valtype(oATmp01)="A"
	aEval(oATmp01,{|x,y| ( aadd(::oWSstatusDTO,AllocationUnitIntegrationServiceBeanService_statusDTO():New()) , ::oWSstatusDTO[y]:SoapRecv(x) ) })
Endif

END WSMETHOD

oXmlRet := NIL
Return .T.


// WSDL Data Structure allocationUnitDTO

WSSTRUCT AllocationUnitIntegrationServiceBeanService_allocationUnitDTO
	WSDATA   cstatuscode               AS string OPTIONAL
	WSDATA   cstatusdescription        AS string OPTIONAL
	WSDATA   cdescription              AS string OPTIONAL
	WSDATA   cexternalKey              AS string OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT AllocationUnitIntegrationServiceBeanService_allocationUnitDTO
	::Init()
Return Self

WSMETHOD INIT WSCLIENT AllocationUnitIntegrationServiceBeanService_allocationUnitDTO
Return

WSMETHOD CLONE WSCLIENT AllocationUnitIntegrationServiceBeanService_allocationUnitDTO
	Local oClone := AllocationUnitIntegrationServiceBeanService_allocationUnitDTO():NEW()
	oClone:cstatuscode          := ::cstatuscode
	oClone:cstatusdescription   := ::cstatusdescription
	oClone:cdescription         := ::cdescription
	oClone:cexternalKey         := ::cexternalKey
Return oClone

WSMETHOD SOAPSEND WSCLIENT AllocationUnitIntegrationServiceBeanService_allocationUnitDTO
	Local cSoap := ""
	cSoap += WSSoapValue("statuscode", ::cstatuscode, ::cstatuscode , "string", .F. , .F., 0 , NIL, .T.) 
	cSoap += WSSoapValue("statusdescription", ::cstatusdescription, ::cstatusdescription , "string", .F. , .F., 0 , NIL, .T.) 
	cSoap += WSSoapValue("description", ::cdescription, ::cdescription , "string", .F. , .F., 0 , NIL, .T.) 
	cSoap += WSSoapValue("externalKey", ::cexternalKey, ::cexternalKey , "string", .F. , .F., 0 , NIL, .T.) 
Return cSoap

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT AllocationUnitIntegrationServiceBeanService_allocationUnitDTO
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cstatuscode        :=  WSAdvValue( oResponse,"_STATUSCODE","string",NIL,NIL,NIL,"S",NIL,"tns") 
	::cstatusdescription :=  WSAdvValue( oResponse,"_STATUSDESCRIPTION","string",NIL,NIL,NIL,"S",NIL,"tns") 
	::cdescription       :=  WSAdvValue( oResponse,"_DESCRIPTION","string",NIL,NIL,NIL,"S",NIL,"tns") 
	::cexternalKey       :=  WSAdvValue( oResponse,"_EXTERNALKEY","string",NIL,NIL,NIL,"S",NIL,"tns") 
Return

// WSDL Data Structure statusDTO

WSSTRUCT AllocationUnitIntegrationServiceBeanService_statusDTO
	WSDATA   cexternalKey              AS string OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT AllocationUnitIntegrationServiceBeanService_statusDTO
	::Init()
Return Self

WSMETHOD INIT WSCLIENT AllocationUnitIntegrationServiceBeanService_statusDTO
Return

WSMETHOD CLONE WSCLIENT AllocationUnitIntegrationServiceBeanService_statusDTO
	Local oClone := AllocationUnitIntegrationServiceBeanService_statusDTO():NEW()
	oClone:cexternalKey         := ::cexternalKey
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT AllocationUnitIntegrationServiceBeanService_statusDTO
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cexternalKey       :=  WSAdvValue( oResponse,"_EXTERNALKEY","string",NIL,NIL,NIL,"S",NIL,"tns") 
Return


