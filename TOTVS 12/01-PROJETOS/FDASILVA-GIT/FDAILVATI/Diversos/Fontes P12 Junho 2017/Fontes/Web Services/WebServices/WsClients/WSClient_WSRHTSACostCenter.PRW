#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    http://localhost:8080/tsa-ejb-11.5.0/CostCenterIntegrationServiceBean?wsdl
Gerado em        06/13/11 19:13:16
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.110315
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _KIPZZZM ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSCostCenterIntegrationServiceBeanService
------------------------------------------------------------------------------- */

WSCLIENT WSCostCenterIntegrationServiceBeanService

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD insertOrUpdate
	WSMETHOD remove

	WSDATA   _URL                      AS String
	WSDATA   _HEADOUT                  AS Array of String
	WSDATA   carg0                     AS string
	WSDATA   oWSarg0                   AS CostCenterIntegrationServiceBeanService_costCenterDTO
	WSDATA   oWScostCenterDTO          AS CostCenterIntegrationServiceBeanService_costCenterDTO
	WSDATA   oWSstatusDTO              AS CostCenterIntegrationServiceBeanService_statusDTO

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSCostCenterIntegrationServiceBeanService
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.101202A-20110330] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSCostCenterIntegrationServiceBeanService
	::oWSarg0            := {} // Array Of  CostCenterIntegrationServiceBeanService_COSTCENTERDTO():New()
	::oWScostCenterDTO   := {} // Array Of  CostCenterIntegrationServiceBeanService_COSTCENTERDTO():New()
	::oWSstatusDTO       := {} // Array Of  CostCenterIntegrationServiceBeanService_STATUSDTO():New()
Return

WSMETHOD RESET WSCLIENT WSCostCenterIntegrationServiceBeanService
	::carg0              := NIL 
	::oWSarg0            := NIL 
	::oWScostCenterDTO   := NIL 
	::oWSstatusDTO       := NIL 
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSCostCenterIntegrationServiceBeanService
Local oClone := WSCostCenterIntegrationServiceBeanService():New()
	oClone:_URL          := ::_URL 
	oClone:carg0         := ::carg0
	oClone:oWSarg0       :=  IIF(::oWSarg0 = NIL , NIL ,::oWSarg0:Clone() )
	oClone:oWScostCenterDTO :=  IIF(::oWScostCenterDTO = NIL , NIL ,::oWScostCenterDTO:Clone() )
	oClone:oWSstatusDTO  :=  IIF(::oWSstatusDTO = NIL , NIL ,::oWSstatusDTO:Clone() )
Return oClone

// WSDL Method insertOrUpdate of Service WSCostCenterIntegrationServiceBeanService

WSMETHOD insertOrUpdate WSSEND oWSarg0 WSRECEIVE oWScostCenterDTO WSCLIENT WSCostCenterIntegrationServiceBeanService
Local cSoap := "" , oXmlRet
BEGIN WSMETHOD

cSoap += '<insertOrUpdate xmlns="http://costcenter.tsa.totvs.com/">'
cSoap += WSSoapValue("arg0", ::oWSarg0, oWSarg0 , "costCenterDTO", .F. , .F., 0 , NIL, .T.) 
cSoap += "</insertOrUpdate>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"",; 
	"DOCUMENT","http://costcenter.tsa.totvs.com/",,,; 
	"http://localhost:8080/tsa-ejb-11.5.0/CostCenterIntegrationServiceBean")

If valtype(oXmlRet)="O"
	::oWSCostCenterDTO := CostCenterIntegrationServiceBeanService_costCenterDTO():New()
	::oWSCostCenterDTO:SOAPRECV(oXmlRet:_NS1_INSERTORUPDATERESPONSE:_RETURN)
Endif

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method remove of Service WSCostCenterIntegrationServiceBeanService

WSMETHOD remove WSSEND carg0 WSRECEIVE oWSstatusDTO WSCLIENT WSCostCenterIntegrationServiceBeanService
Local cSoap := "" , oXmlRet
BEGIN WSMETHOD

cSoap += '<remove xmlns="http://costcenter.tsa.totvs.com/">'
cSoap += WSSoapValue("arg0", ::carg0, carg0 , "string", .F. , .F., 0 , NIL, .T.) 
cSoap += "</remove>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"",; 
	"DOCUMENT","http://costcenter.tsa.totvs.com/",,,; 
	"http://localhost:8080/tsa-ejb-11.5.0/CostCenterIntegrationServiceBean")

::Init()
::oWSstatusDTO := WSAdvValue( oXmlRet,"_NS1_REMOVERESPONSE:_RETURN","statusDTO",NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.


// WSDL Data Structure costCenterDTO

WSSTRUCT CostCenterIntegrationServiceBeanService_costCenterDTO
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

WSMETHOD NEW WSCLIENT CostCenterIntegrationServiceBeanService_costCenterDTO
	::Init()
Return Self

WSMETHOD INIT WSCLIENT CostCenterIntegrationServiceBeanService_costCenterDTO
Return

WSMETHOD CLONE WSCLIENT CostCenterIntegrationServiceBeanService_costCenterDTO
	Local oClone := CostCenterIntegrationServiceBeanService_costCenterDTO():NEW()
	oClone:cstatuscode          := ::cstatuscode
	oClone:cstatusdescription   := ::cstatusdescription
	oClone:cdescription         := ::cdescription
	oClone:cexternalKey         := ::cexternalKey
Return oClone

WSMETHOD SOAPSEND WSCLIENT CostCenterIntegrationServiceBeanService_costCenterDTO
	Local cSoap := ""
	cSoap += WSSoapValue("statuscode", ::cstatuscode, ::cstatuscode , "string", .F. , .F., 0 , NIL, .T.) 
	cSoap += WSSoapValue("statusdescription", ::cstatusdescription, ::cstatusdescription , "string", .F. , .F., 0 , NIL, .T.) 
	cSoap += WSSoapValue("description", ::cdescription, ::cdescription , "string", .F. , .F., 0 , NIL, .T.) 
	cSoap += WSSoapValue("externalKey", ::cexternalKey, ::cexternalKey , "string", .F. , .F., 0 , NIL, .T.) 
Return cSoap

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT CostCenterIntegrationServiceBeanService_costCenterDTO
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cstatuscode        :=  WSAdvValue( oResponse,"_STATUSCODE","string",NIL,NIL,NIL,"S",NIL,"tns") 
	::cstatusdescription :=  WSAdvValue( oResponse,"_STATUSDESCRIPTION","string",NIL,NIL,NIL,"S",NIL,"tns") 
	::cdescription       :=  WSAdvValue( oResponse,"_DESCRIPTION","string",NIL,NIL,NIL,"S",NIL,"tns") 
	::cexternalKey       :=  WSAdvValue( oResponse,"_EXTERNALKEY","string",NIL,NIL,NIL,"S",NIL,"tns") 
Return

// WSDL Data Structure statusDTO

WSSTRUCT CostCenterIntegrationServiceBeanService_statusDTO
	WSDATA   cexternalKey              AS string OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT CostCenterIntegrationServiceBeanService_statusDTO
	::Init()
Return Self

WSMETHOD INIT WSCLIENT CostCenterIntegrationServiceBeanService_statusDTO
Return

WSMETHOD CLONE WSCLIENT CostCenterIntegrationServiceBeanService_statusDTO
	Local oClone := CostCenterIntegrationServiceBeanService_statusDTO():NEW()
	oClone:cexternalKey         := ::cexternalKey
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT CostCenterIntegrationServiceBeanService_statusDTO
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cexternalKey       :=  WSAdvValue( oResponse,"_EXTERNALKEY","string",NIL,NIL,NIL,"S",NIL,"tns") 
Return


