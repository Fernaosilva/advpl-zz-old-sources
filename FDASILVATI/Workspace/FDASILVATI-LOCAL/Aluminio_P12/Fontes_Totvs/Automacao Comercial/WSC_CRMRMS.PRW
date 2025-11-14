#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    http://saln0003/RMS.WS.Credito/Services/CreditoService.svc?wsdl
Gerado em        08/27/14 14:18:54
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.120703
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _NXTWPAR ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSCreditoService
------------------------------------------------------------------------------- */

WSCLIENT WSCreditoService

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD TestConnectionService
	WSMETHOD GetCustomer
	WSMETHOD SetCustomer
	WSMETHOD GetCheckAuthorization
	WSMETHOD GetPointsAuthorization
	WSMETHOD GetPrivateLabelAuthorization
	WSMETHOD GetAgreementCardAuthorization
	WSMETHOD GetCadernetaEletronicaAuthorization
	WSMETHOD GetFoodCardAuthorization
	WSMETHOD GetSporadicCardAuthorization
	WSMETHOD GetSeasonalCardAuthorization
	WSMETHOD GetReturnTicketAuthorization
	WSMETHOD SetCheckPayment
	WSMETHOD SetPointsPayment
	WSMETHOD SetPrivateLabelPayment
	WSMETHOD SetAgreementCardPayment
	WSMETHOD SetCadernetaEletronicaPayment
	WSMETHOD SetFoodCardPayment
	WSMETHOD SetSporadicCardPayment
	WSMETHOD SetSeasonalCardPayment
	WSMETHOD SetReturnTicket
	WSMETHOD SetNotifySaleToEarnPoints
	WSMETHOD GetPrivateLabelTotal
	WSMETHOD SetPrivateLabelTotal
	WSMETHOD ChangeCardPassword
	WSMETHOD FastRegistration

	WSDATA   _URL                      AS String
	WSDATA   _HEADOUT                  AS Array of String
	WSDATA   _COOKIES                  AS Array of String
	WSDATA   lTestConnectionServiceResult AS boolean
	WSDATA   npStoreCode               AS int
	WSDATA   npDocumentType            AS int
	WSDATA   cpDocumentNumber          AS string
	WSDATA   oWSGetCustomerResult      AS CreditoService_CustomerDTO
	WSDATA   npPOSNumber               AS int
	WSDATA   npCOO                     AS int
	WSDATA   cpOperatorId              AS string
	WSDATA   oWSpCustomerDTO           AS CreditoService_CustomerDTO
	WSDATA   oWSSetCustomerResult      AS CreditoService_StatusCRMDTO
	WSDATA   npAmount                  AS decimal
	WSDATA   oWSGetCheckAuthorizationResult AS CreditoService_AuthorizationDTO
	WSDATA   oWSGetPointsAuthorizationResult AS CreditoService_AuthorizationDTO
	WSDATA   oWSGetPrivateLabelAuthorizationResult AS CreditoService_AuthorizationDTO
	WSDATA   oWSGetAgreementCardAuthorizationResult AS CreditoService_AuthorizationDTO
	WSDATA   oWSGetCadernetaEletronicaAuthorizationResult AS CreditoService_AuthorizationDTO
	WSDATA   oWSGetFoodCardAuthorizationResult AS CreditoService_AuthorizationDTO
	WSDATA   oWSGetSporadicCardAuthorizationResult AS CreditoService_AuthorizationDTO
	WSDATA   oWSGetSeasonalCardAuthorizationResult AS CreditoService_AuthorizationDTO
	WSDATA   oWSGetReturnTicketAuthorizationResult AS CreditoService_AuthorizationDTO
	WSDATA   cpCheckDate               AS string
	WSDATA   cpBankNumber              AS string
	WSDATA   cpBankAg                  AS string
	WSDATA   cpAccountNumber           AS string
	WSDATA   cpCheckNumber             AS string
	WSDATA   npAuthorizationID         AS int
	WSDATA   cpCheckHolderFIN          AS string
	WSDATA   cpSupervisor              AS string
	WSDATA   oWSSetCheckPaymentResult  AS CreditoService_StatusCRMDTO
	WSDATA   oWSSetPointsPaymentResult AS CreditoService_StatusCRMDTO
	WSDATA   oWSSetPrivateLabelPaymentResult AS CreditoService_StatusCRMDTO
	WSDATA   oWSSetAgreementCardPaymentResult AS CreditoService_StatusCRMDTO
	WSDATA   oWSSetCadernetaEletronicaPaymentResult AS CreditoService_StatusCRMDTO
	WSDATA   oWSSetFoodCardPaymentResult AS CreditoService_StatusCRMDTO
	WSDATA   oWSSetSporadicCardPaymentResult AS CreditoService_StatusCRMDTO
	WSDATA   oWSSetSeasonalCardPaymentResult AS CreditoService_StatusCRMDTO
	WSDATA   oWSpModalidade            AS CreditoService_ModalType
	WSDATA   oWSSetReturnTicketResult  AS CreditoService_StatusCRMDTO
	WSDATA   oWSSetNotifySaleToEarnPointsResult AS CreditoService_StatusCRMDTO
	WSDATA   oWSGetPrivateLabelTotalResult AS CreditoService_AuthorizationDTO
	WSDATA   oWSSetPrivateLabelTotalResult AS CreditoService_StatusCRMDTO
	WSDATA   cpNewPassword             AS string
	WSDATA   oWSChangeCardPasswordResult AS CreditoService_StatusCRMDTO
	WSDATA   npOperador                AS int
	WSDATA   oWSFastRegistrationResult AS CreditoService_StatusCRMDTO

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSCreditoService
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.121227P-20131106] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
If val(right(GetWSCVer(),8)) < 1.040504
	UserException("O Código-Fonte Client atual requer a versão de Lib para WebServices igual ou superior a ADVPL WSDL Client 1.040504. Atualize o repositório ou gere o Código-Fonte novamente utilizando o repositório atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSCreditoService
	::oWSGetCustomerResult := CreditoService_CUSTOMERDTO():New()
	::oWSpCustomerDTO    := CreditoService_CUSTOMERDTO():New()
	::oWSSetCustomerResult := CreditoService_STATUSCRMDTO():New()
	::oWSGetCheckAuthorizationResult := CreditoService_AUTHORIZATIONDTO():New()
	::oWSGetPointsAuthorizationResult := CreditoService_AUTHORIZATIONDTO():New()
	::oWSGetPrivateLabelAuthorizationResult := CreditoService_AUTHORIZATIONDTO():New()
	::oWSGetAgreementCardAuthorizationResult := CreditoService_AUTHORIZATIONDTO():New()
	::oWSGetCadernetaEletronicaAuthorizationResult := CreditoService_AUTHORIZATIONDTO():New()
	::oWSGetFoodCardAuthorizationResult := CreditoService_AUTHORIZATIONDTO():New()
	::oWSGetSporadicCardAuthorizationResult := CreditoService_AUTHORIZATIONDTO():New()
	::oWSGetSeasonalCardAuthorizationResult := CreditoService_AUTHORIZATIONDTO():New()
	::oWSGetReturnTicketAuthorizationResult := CreditoService_AUTHORIZATIONDTO():New()
	::oWSSetCheckPaymentResult := CreditoService_STATUSCRMDTO():New()
	::oWSSetPointsPaymentResult := CreditoService_STATUSCRMDTO():New()
	::oWSSetPrivateLabelPaymentResult := CreditoService_STATUSCRMDTO():New()
	::oWSSetAgreementCardPaymentResult := CreditoService_STATUSCRMDTO():New()
	::oWSSetCadernetaEletronicaPaymentResult := CreditoService_STATUSCRMDTO():New()
	::oWSSetFoodCardPaymentResult := CreditoService_STATUSCRMDTO():New()
	::oWSSetSporadicCardPaymentResult := CreditoService_STATUSCRMDTO():New()
	::oWSSetSeasonalCardPaymentResult := CreditoService_STATUSCRMDTO():New()
	::oWSpModalidade     := CreditoService_MODALTYPE():New()
	::oWSSetReturnTicketResult := CreditoService_STATUSCRMDTO():New()
	::oWSSetNotifySaleToEarnPointsResult := CreditoService_STATUSCRMDTO():New()
	::oWSGetPrivateLabelTotalResult := CreditoService_AUTHORIZATIONDTO():New()
	::oWSSetPrivateLabelTotalResult := CreditoService_STATUSCRMDTO():New()
	::oWSChangeCardPasswordResult := CreditoService_STATUSCRMDTO():New()
	::oWSFastRegistrationResult := CreditoService_STATUSCRMDTO():New()
Return

WSMETHOD RESET WSCLIENT WSCreditoService
	::lTestConnectionServiceResult := NIL 
	::npStoreCode        := NIL 
	::npDocumentType     := NIL 
	::cpDocumentNumber   := NIL 
	::oWSGetCustomerResult := NIL 
	::npPOSNumber        := NIL 
	::npCOO              := NIL 
	::cpOperatorId       := NIL 
	::oWSpCustomerDTO    := NIL 
	::oWSSetCustomerResult := NIL 
	::npAmount           := NIL 
	::oWSGetCheckAuthorizationResult := NIL 
	::oWSGetPointsAuthorizationResult := NIL 
	::oWSGetPrivateLabelAuthorizationResult := NIL 
	::oWSGetAgreementCardAuthorizationResult := NIL 
	::oWSGetCadernetaEletronicaAuthorizationResult := NIL 
	::oWSGetFoodCardAuthorizationResult := NIL 
	::oWSGetSporadicCardAuthorizationResult := NIL 
	::oWSGetSeasonalCardAuthorizationResult := NIL 
	::oWSGetReturnTicketAuthorizationResult := NIL 
	::cpCheckDate        := NIL 
	::cpBankNumber       := NIL 
	::cpBankAg           := NIL 
	::cpAccountNumber    := NIL 
	::cpCheckNumber      := NIL 
	::npAuthorizationID  := NIL 
	::cpCheckHolderFIN   := NIL 
	::cpSupervisor       := NIL 
	::oWSSetCheckPaymentResult := NIL 
	::oWSSetPointsPaymentResult := NIL 
	::oWSSetPrivateLabelPaymentResult := NIL 
	::oWSSetAgreementCardPaymentResult := NIL 
	::oWSSetCadernetaEletronicaPaymentResult := NIL 
	::oWSSetFoodCardPaymentResult := NIL 
	::oWSSetSporadicCardPaymentResult := NIL 
	::oWSSetSeasonalCardPaymentResult := NIL 
	::oWSpModalidade     := NIL 
	::oWSSetReturnTicketResult := NIL 
	::oWSSetNotifySaleToEarnPointsResult := NIL 
	::oWSGetPrivateLabelTotalResult := NIL 
	::oWSSetPrivateLabelTotalResult := NIL 
	::cpNewPassword      := NIL 
	::oWSChangeCardPasswordResult := NIL 
	::npOperador         := NIL 
	::oWSFastRegistrationResult := NIL 
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSCreditoService
Local oClone := WSCreditoService():New()
	oClone:_URL          := ::_URL 
	oClone:lTestConnectionServiceResult := ::lTestConnectionServiceResult
	oClone:npStoreCode   := ::npStoreCode
	oClone:npDocumentType := ::npDocumentType
	oClone:cpDocumentNumber := ::cpDocumentNumber
	oClone:oWSGetCustomerResult :=  IIF(::oWSGetCustomerResult = NIL , NIL ,::oWSGetCustomerResult:Clone() )
	oClone:npPOSNumber   := ::npPOSNumber
	oClone:npCOO         := ::npCOO
	oClone:cpOperatorId  := ::cpOperatorId
	oClone:oWSpCustomerDTO :=  IIF(::oWSpCustomerDTO = NIL , NIL ,::oWSpCustomerDTO:Clone() )
	oClone:oWSSetCustomerResult :=  IIF(::oWSSetCustomerResult = NIL , NIL ,::oWSSetCustomerResult:Clone() )
	oClone:npAmount      := ::npAmount
	oClone:oWSGetCheckAuthorizationResult :=  IIF(::oWSGetCheckAuthorizationResult = NIL , NIL ,::oWSGetCheckAuthorizationResult:Clone() )
	oClone:oWSGetPointsAuthorizationResult :=  IIF(::oWSGetPointsAuthorizationResult = NIL , NIL ,::oWSGetPointsAuthorizationResult:Clone() )
	oClone:oWSGetPrivateLabelAuthorizationResult :=  IIF(::oWSGetPrivateLabelAuthorizationResult = NIL , NIL ,::oWSGetPrivateLabelAuthorizationResult:Clone() )
	oClone:oWSGetAgreementCardAuthorizationResult :=  IIF(::oWSGetAgreementCardAuthorizationResult = NIL , NIL ,::oWSGetAgreementCardAuthorizationResult:Clone() )
	oClone:oWSGetCadernetaEletronicaAuthorizationResult :=  IIF(::oWSGetCadernetaEletronicaAuthorizationResult = NIL , NIL ,::oWSGetCadernetaEletronicaAuthorizationResult:Clone() )
	oClone:oWSGetFoodCardAuthorizationResult :=  IIF(::oWSGetFoodCardAuthorizationResult = NIL , NIL ,::oWSGetFoodCardAuthorizationResult:Clone() )
	oClone:oWSGetSporadicCardAuthorizationResult :=  IIF(::oWSGetSporadicCardAuthorizationResult = NIL , NIL ,::oWSGetSporadicCardAuthorizationResult:Clone() )
	oClone:oWSGetSeasonalCardAuthorizationResult :=  IIF(::oWSGetSeasonalCardAuthorizationResult = NIL , NIL ,::oWSGetSeasonalCardAuthorizationResult:Clone() )
	oClone:oWSGetReturnTicketAuthorizationResult :=  IIF(::oWSGetReturnTicketAuthorizationResult = NIL , NIL ,::oWSGetReturnTicketAuthorizationResult:Clone() )
	oClone:cpCheckDate   := ::cpCheckDate
	oClone:cpBankNumber  := ::cpBankNumber
	oClone:cpBankAg      := ::cpBankAg
	oClone:cpAccountNumber := ::cpAccountNumber
	oClone:cpCheckNumber := ::cpCheckNumber
	oClone:npAuthorizationID := ::npAuthorizationID
	oClone:cpCheckHolderFIN := ::cpCheckHolderFIN
	oClone:cpSupervisor  := ::cpSupervisor
	oClone:oWSSetCheckPaymentResult :=  IIF(::oWSSetCheckPaymentResult = NIL , NIL ,::oWSSetCheckPaymentResult:Clone() )
	oClone:oWSSetPointsPaymentResult :=  IIF(::oWSSetPointsPaymentResult = NIL , NIL ,::oWSSetPointsPaymentResult:Clone() )
	oClone:oWSSetPrivateLabelPaymentResult :=  IIF(::oWSSetPrivateLabelPaymentResult = NIL , NIL ,::oWSSetPrivateLabelPaymentResult:Clone() )
	oClone:oWSSetAgreementCardPaymentResult :=  IIF(::oWSSetAgreementCardPaymentResult = NIL , NIL ,::oWSSetAgreementCardPaymentResult:Clone() )
	oClone:oWSSetCadernetaEletronicaPaymentResult :=  IIF(::oWSSetCadernetaEletronicaPaymentResult = NIL , NIL ,::oWSSetCadernetaEletronicaPaymentResult:Clone() )
	oClone:oWSSetFoodCardPaymentResult :=  IIF(::oWSSetFoodCardPaymentResult = NIL , NIL ,::oWSSetFoodCardPaymentResult:Clone() )
	oClone:oWSSetSporadicCardPaymentResult :=  IIF(::oWSSetSporadicCardPaymentResult = NIL , NIL ,::oWSSetSporadicCardPaymentResult:Clone() )
	oClone:oWSSetSeasonalCardPaymentResult :=  IIF(::oWSSetSeasonalCardPaymentResult = NIL , NIL ,::oWSSetSeasonalCardPaymentResult:Clone() )
	oClone:oWSpModalidade :=  IIF(::oWSpModalidade = NIL , NIL ,::oWSpModalidade:Clone() )
	oClone:oWSSetReturnTicketResult :=  IIF(::oWSSetReturnTicketResult = NIL , NIL ,::oWSSetReturnTicketResult:Clone() )
	oClone:oWSSetNotifySaleToEarnPointsResult :=  IIF(::oWSSetNotifySaleToEarnPointsResult = NIL , NIL ,::oWSSetNotifySaleToEarnPointsResult:Clone() )
	oClone:oWSGetPrivateLabelTotalResult :=  IIF(::oWSGetPrivateLabelTotalResult = NIL , NIL ,::oWSGetPrivateLabelTotalResult:Clone() )
	oClone:oWSSetPrivateLabelTotalResult :=  IIF(::oWSSetPrivateLabelTotalResult = NIL , NIL ,::oWSSetPrivateLabelTotalResult:Clone() )
	oClone:cpNewPassword := ::cpNewPassword
	oClone:oWSChangeCardPasswordResult :=  IIF(::oWSChangeCardPasswordResult = NIL , NIL ,::oWSChangeCardPasswordResult:Clone() )
	oClone:npOperador    := ::npOperador
	oClone:oWSFastRegistrationResult :=  IIF(::oWSFastRegistrationResult = NIL , NIL ,::oWSFastRegistrationResult:Clone() )
Return oClone

// WSDL Method TestConnectionService of Service WSCreditoService

WSMETHOD TestConnectionService WSSEND NULLPARAM WSRECEIVE lTestConnectionServiceResult WSCLIENT WSCreditoService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<TestConnectionService xmlns="http://tempuri.org/">'
cSoap += "</TestConnectionService>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/ICreditoService/TestConnectionService",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	"http://saln0003/RMS.WS.Credito/Services/CreditoService.svc")

::Init()
::lTestConnectionServiceResult :=  WSAdvValue( oXmlRet,"_TESTCONNECTIONSERVICERESPONSE:_TESTCONNECTIONSERVICERESULT:TEXT","boolean",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method GetCustomer of Service WSCreditoService

WSMETHOD GetCustomer WSSEND npStoreCode,npDocumentType,cpDocumentNumber WSRECEIVE oWSGetCustomerResult WSCLIENT WSCreditoService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<GetCustomer xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("pStoreCode", ::npStoreCode, npStoreCode , "int", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pDocumentType", ::npDocumentType, npDocumentType , "int", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pDocumentNumber", ::cpDocumentNumber, cpDocumentNumber , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</GetCustomer>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/ICreditoService/GetCustomer",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	"http://saln0003/RMS.WS.Credito/Services/CreditoService.svc")

::Init()
::oWSGetCustomerResult:SoapRecv( WSAdvValue( oXmlRet,"_GETCUSTOMERRESPONSE:_GETCUSTOMERRESULT","CustomerDTO",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method SetCustomer of Service WSCreditoService

WSMETHOD SetCustomer WSSEND npStoreCode,npPOSNumber,npCOO,cpOperatorId,oWSpCustomerDTO WSRECEIVE oWSSetCustomerResult WSCLIENT WSCreditoService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<SetCustomer xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("pStoreCode", ::npStoreCode, npStoreCode , "int", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pPOSNumber", ::npPOSNumber, npPOSNumber , "int", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pCOO", ::npCOO, npCOO , "int", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pOperatorId", ::cpOperatorId, cpOperatorId , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pCustomerDTO", ::oWSpCustomerDTO, oWSpCustomerDTO , "CustomerDTO", .F. , .F., 0 , "http://tempuri.org/", .F.) 
cSoap += "</SetCustomer>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/ICreditoService/SetCustomer",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	"http://saln0003/RMS.WS.Credito/Services/CreditoService.svc")

::Init()
::oWSSetCustomerResult:SoapRecv( WSAdvValue( oXmlRet,"_SETCUSTOMERRESPONSE:_SETCUSTOMERRESULT","StatusCRMDTO",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method GetCheckAuthorization of Service WSCreditoService

WSMETHOD GetCheckAuthorization WSSEND npStoreCode,cpDocumentNumber,npAmount WSRECEIVE oWSGetCheckAuthorizationResult WSCLIENT WSCreditoService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<GetCheckAuthorization xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("pStoreCode", ::npStoreCode, npStoreCode , "int", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pDocumentNumber", ::cpDocumentNumber, cpDocumentNumber , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pAmount", ::npAmount, npAmount , "decimal", .F. , .F., 0 , NIL, .F.) 
cSoap += "</GetCheckAuthorization>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/ICreditoService/GetCheckAuthorization",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	"http://saln0003/RMS.WS.Credito/Services/CreditoService.svc")

::Init()
::oWSGetCheckAuthorizationResult:SoapRecv( WSAdvValue( oXmlRet,"_GETCHECKAUTHORIZATIONRESPONSE:_GETCHECKAUTHORIZATIONRESULT","AuthorizationDTO",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method GetPointsAuthorization of Service WSCreditoService

WSMETHOD GetPointsAuthorization WSSEND npStoreCode,npDocumentType,cpDocumentNumber,npAmount WSRECEIVE oWSGetPointsAuthorizationResult WSCLIENT WSCreditoService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<GetPointsAuthorization xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("pStoreCode", ::npStoreCode, npStoreCode , "int", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pDocumentType", ::npDocumentType, npDocumentType , "int", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pDocumentNumber", ::cpDocumentNumber, cpDocumentNumber , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pAmount", ::npAmount, npAmount , "decimal", .F. , .F., 0 , NIL, .F.) 
cSoap += "</GetPointsAuthorization>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/ICreditoService/GetPointsAuthorization",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	"http://saln0003/RMS.WS.Credito/Services/CreditoService.svc")

::Init()
::oWSGetPointsAuthorizationResult:SoapRecv( WSAdvValue( oXmlRet,"_GETPOINTSAUTHORIZATIONRESPONSE:_GETPOINTSAUTHORIZATIONRESULT","AuthorizationDTO",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method GetPrivateLabelAuthorization of Service WSCreditoService

WSMETHOD GetPrivateLabelAuthorization WSSEND npStoreCode,npDocumentType,cpDocumentNumber,npAmount WSRECEIVE oWSGetPrivateLabelAuthorizationResult WSCLIENT WSCreditoService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<GetPrivateLabelAuthorization xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("pStoreCode", ::npStoreCode, npStoreCode , "int", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pDocumentType", ::npDocumentType, npDocumentType , "int", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pDocumentNumber", ::cpDocumentNumber, cpDocumentNumber , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pAmount", ::npAmount, npAmount , "decimal", .F. , .F., 0 , NIL, .F.) 
cSoap += "</GetPrivateLabelAuthorization>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/ICreditoService/GetPrivateLabelAuthorization",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	"http://saln0003/RMS.WS.Credito/Services/CreditoService.svc")

::Init()
::oWSGetPrivateLabelAuthorizationResult:SoapRecv( WSAdvValue( oXmlRet,"_GETPRIVATELABELAUTHORIZATIONRESPONSE:_GETPRIVATELABELAUTHORIZATIONRESULT","AuthorizationDTO",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method GetAgreementCardAuthorization of Service WSCreditoService

WSMETHOD GetAgreementCardAuthorization WSSEND npStoreCode,npDocumentType,cpDocumentNumber,npAmount WSRECEIVE oWSGetAgreementCardAuthorizationResult WSCLIENT WSCreditoService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<GetAgreementCardAuthorization xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("pStoreCode", ::npStoreCode, npStoreCode , "int", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pDocumentType", ::npDocumentType, npDocumentType , "int", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pDocumentNumber", ::cpDocumentNumber, cpDocumentNumber , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pAmount", ::npAmount, npAmount , "decimal", .F. , .F., 0 , NIL, .F.) 
cSoap += "</GetAgreementCardAuthorization>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/ICreditoService/GetAgreementCardAuthorization",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	"http://saln0003/RMS.WS.Credito/Services/CreditoService.svc")

::Init()
::oWSGetAgreementCardAuthorizationResult:SoapRecv( WSAdvValue( oXmlRet,"_GETAGREEMENTCARDAUTHORIZATIONRESPONSE:_GETAGREEMENTCARDAUTHORIZATIONRESULT","AuthorizationDTO",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method GetCadernetaEletronicaAuthorization of Service WSCreditoService

WSMETHOD GetCadernetaEletronicaAuthorization WSSEND npStoreCode,cpDocumentNumber,npAmount WSRECEIVE oWSGetCadernetaEletronicaAuthorizationResult WSCLIENT WSCreditoService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<GetCadernetaEletronicaAuthorization xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("pStoreCode", ::npStoreCode, npStoreCode , "int", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pDocumentNumber", ::cpDocumentNumber, cpDocumentNumber , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pAmount", ::npAmount, npAmount , "decimal", .F. , .F., 0 , NIL, .F.) 
cSoap += "</GetCadernetaEletronicaAuthorization>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/ICreditoService/GetCadernetaEletronicaAuthorization",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	"http://saln0003/RMS.WS.Credito/Services/CreditoService.svc")

::Init()
::oWSGetCadernetaEletronicaAuthorizationResult:SoapRecv( WSAdvValue( oXmlRet,"_GETCADERNETAELETRONICAAUTHORIZATIONRESPONSE:_GETCADERNETAELETRONICAAUTHORIZATIONRESULT","AuthorizationDTO",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method GetFoodCardAuthorization of Service WSCreditoService

WSMETHOD GetFoodCardAuthorization WSSEND npStoreCode,cpDocumentNumber,npAmount WSRECEIVE oWSGetFoodCardAuthorizationResult WSCLIENT WSCreditoService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<GetFoodCardAuthorization xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("pStoreCode", ::npStoreCode, npStoreCode , "int", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pDocumentNumber", ::cpDocumentNumber, cpDocumentNumber , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pAmount", ::npAmount, npAmount , "decimal", .F. , .F., 0 , NIL, .F.) 
cSoap += "</GetFoodCardAuthorization>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/ICreditoService/GetFoodCardAuthorization",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	"http://saln0003/RMS.WS.Credito/Services/CreditoService.svc")

::Init()
::oWSGetFoodCardAuthorizationResult:SoapRecv( WSAdvValue( oXmlRet,"_GETFOODCARDAUTHORIZATIONRESPONSE:_GETFOODCARDAUTHORIZATIONRESULT","AuthorizationDTO",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method GetSporadicCardAuthorization of Service WSCreditoService

WSMETHOD GetSporadicCardAuthorization WSSEND npStoreCode,cpDocumentNumber,npAmount WSRECEIVE oWSGetSporadicCardAuthorizationResult WSCLIENT WSCreditoService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<GetSporadicCardAuthorization xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("pStoreCode", ::npStoreCode, npStoreCode , "int", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pDocumentNumber", ::cpDocumentNumber, cpDocumentNumber , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pAmount", ::npAmount, npAmount , "decimal", .F. , .F., 0 , NIL, .F.) 
cSoap += "</GetSporadicCardAuthorization>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/ICreditoService/GetSporadicCardAuthorization",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	"http://saln0003/RMS.WS.Credito/Services/CreditoService.svc")

::Init()
::oWSGetSporadicCardAuthorizationResult:SoapRecv( WSAdvValue( oXmlRet,"_GETSPORADICCARDAUTHORIZATIONRESPONSE:_GETSPORADICCARDAUTHORIZATIONRESULT","AuthorizationDTO",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method GetSeasonalCardAuthorization of Service WSCreditoService

WSMETHOD GetSeasonalCardAuthorization WSSEND npStoreCode,cpDocumentNumber,npAmount WSRECEIVE oWSGetSeasonalCardAuthorizationResult WSCLIENT WSCreditoService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<GetSeasonalCardAuthorization xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("pStoreCode", ::npStoreCode, npStoreCode , "int", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pDocumentNumber", ::cpDocumentNumber, cpDocumentNumber , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pAmount", ::npAmount, npAmount , "decimal", .F. , .F., 0 , NIL, .F.) 
cSoap += "</GetSeasonalCardAuthorization>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/ICreditoService/GetSeasonalCardAuthorization",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	"http://saln0003/RMS.WS.Credito/Services/CreditoService.svc")

::Init()
::oWSGetSeasonalCardAuthorizationResult:SoapRecv( WSAdvValue( oXmlRet,"_GETSEASONALCARDAUTHORIZATIONRESPONSE:_GETSEASONALCARDAUTHORIZATIONRESULT","AuthorizationDTO",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method GetReturnTicketAuthorization of Service WSCreditoService

WSMETHOD GetReturnTicketAuthorization WSSEND npStoreCode,npDocumentType,cpDocumentNumber,cpCOO WSRECEIVE oWSGetReturnTicketAuthorizationResult WSCLIENT WSCreditoService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<GetReturnTicketAuthorization xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("pStoreCode", ::npStoreCode, npStoreCode , "int", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pDocumentType", ::npDocumentType, npDocumentType , "int", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pDocumentNumber", ::cpDocumentNumber, cpDocumentNumber , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pCOO", ::cpCOO, cpCOO , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</GetReturnTicketAuthorization>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/ICreditoService/GetReturnTicketAuthorization",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	"http://saln0003/RMS.WS.Credito/Services/CreditoService.svc")

::Init()
::oWSGetReturnTicketAuthorizationResult:SoapRecv( WSAdvValue( oXmlRet,"_GETRETURNTICKETAUTHORIZATIONRESPONSE:_GETRETURNTICKETAUTHORIZATIONRESULT","AuthorizationDTO",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method SetCheckPayment of Service WSCreditoService

WSMETHOD SetCheckPayment WSSEND npStoreCode,npPOSNumber,npCOO,cpOperatorId,cpCheckDate,cpBankNumber,cpBankAg,cpAccountNumber,cpCheckNumber,npAuthorizationID,cpDocumentNumber,npAmount,cpCheckHolderFIN,cpSupervisor WSRECEIVE oWSSetCheckPaymentResult WSCLIENT WSCreditoService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<SetCheckPayment xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("pStoreCode", ::npStoreCode, npStoreCode , "int", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pPOSNumber", ::npPOSNumber, npPOSNumber , "int", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pCOO", ::npCOO, npCOO , "int", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pOperatorId", ::cpOperatorId, cpOperatorId , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pCheckDate", ::cpCheckDate, cpCheckDate , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pBankNumber", ::cpBankNumber, cpBankNumber , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pBankAg", ::cpBankAg, cpBankAg , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pAccountNumber", ::cpAccountNumber, cpAccountNumber , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pCheckNumber", ::cpCheckNumber, cpCheckNumber , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pAuthorizationID", ::npAuthorizationID, npAuthorizationID , "int", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pDocumentNumber", ::cpDocumentNumber, cpDocumentNumber , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pAmount", ::npAmount, npAmount , "decimal", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pCheckHolderFIN", ::cpCheckHolderFIN, cpCheckHolderFIN , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pSupervisor", ::cpSupervisor, cpSupervisor , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</SetCheckPayment>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/ICreditoService/SetCheckPayment",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	"http://saln0003/RMS.WS.Credito/Services/CreditoService.svc")

::Init()
::oWSSetCheckPaymentResult:SoapRecv( WSAdvValue( oXmlRet,"_SETCHECKPAYMENTRESPONSE:_SETCHECKPAYMENTRESULT","StatusCRMDTO",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method SetPointsPayment of Service WSCreditoService

WSMETHOD SetPointsPayment WSSEND npStoreCode,npPOSNumber,npCOO,cpOperatorId,npAuthorizationID,npDocumentType,cpDocumentNumber,npAmount,cpSupervisor WSRECEIVE oWSSetPointsPaymentResult WSCLIENT WSCreditoService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<SetPointsPayment xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("pStoreCode", ::npStoreCode, npStoreCode , "int", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pPOSNumber", ::npPOSNumber, npPOSNumber , "int", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pCOO", ::npCOO, npCOO , "int", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pOperatorId", ::cpOperatorId, cpOperatorId , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pAuthorizationID", ::npAuthorizationID, npAuthorizationID , "int", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pDocumentType", ::npDocumentType, npDocumentType , "int", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pDocumentNumber", ::cpDocumentNumber, cpDocumentNumber , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pAmount", ::npAmount, npAmount , "decimal", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pSupervisor", ::cpSupervisor, cpSupervisor , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</SetPointsPayment>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/ICreditoService/SetPointsPayment",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	"http://saln0003/RMS.WS.Credito/Services/CreditoService.svc")

::Init()
::oWSSetPointsPaymentResult:SoapRecv( WSAdvValue( oXmlRet,"_SETPOINTSPAYMENTRESPONSE:_SETPOINTSPAYMENTRESULT","StatusCRMDTO",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method SetPrivateLabelPayment of Service WSCreditoService

WSMETHOD SetPrivateLabelPayment WSSEND npStoreCode,npPOSNumber,npCOO,cpOperatorId,npAuthorizationID,npDocumentType,cpDocumentNumber,npAmount,cpSupervisor WSRECEIVE oWSSetPrivateLabelPaymentResult WSCLIENT WSCreditoService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<SetPrivateLabelPayment xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("pStoreCode", ::npStoreCode, npStoreCode , "int", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pPOSNumber", ::npPOSNumber, npPOSNumber , "int", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pCOO", ::npCOO, npCOO , "int", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pOperatorId", ::cpOperatorId, cpOperatorId , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pAuthorizationID", ::npAuthorizationID, npAuthorizationID , "int", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pDocumentType", ::npDocumentType, npDocumentType , "int", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pDocumentNumber", ::cpDocumentNumber, cpDocumentNumber , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pAmount", ::npAmount, npAmount , "decimal", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pSupervisor", ::cpSupervisor, cpSupervisor , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</SetPrivateLabelPayment>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/ICreditoService/SetPrivateLabelPayment",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	"http://saln0003/RMS.WS.Credito/Services/CreditoService.svc")

::Init()
::oWSSetPrivateLabelPaymentResult:SoapRecv( WSAdvValue( oXmlRet,"_SETPRIVATELABELPAYMENTRESPONSE:_SETPRIVATELABELPAYMENTRESULT","StatusCRMDTO",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method SetAgreementCardPayment of Service WSCreditoService

WSMETHOD SetAgreementCardPayment WSSEND npStoreCode,npPOSNumber,npCOO,cpOperatorId,npAuthorizationID,npDocumentType,cpDocumentNumber,npAmount,cpSupervisor WSRECEIVE oWSSetAgreementCardPaymentResult WSCLIENT WSCreditoService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<SetAgreementCardPayment xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("pStoreCode", ::npStoreCode, npStoreCode , "int", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pPOSNumber", ::npPOSNumber, npPOSNumber , "int", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pCOO", ::npCOO, npCOO , "int", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pOperatorId", ::cpOperatorId, cpOperatorId , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pAuthorizationID", ::npAuthorizationID, npAuthorizationID , "int", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pDocumentType", ::npDocumentType, npDocumentType , "int", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pDocumentNumber", ::cpDocumentNumber, cpDocumentNumber , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pAmount", ::npAmount, npAmount , "decimal", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pSupervisor", ::cpSupervisor, cpSupervisor , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</SetAgreementCardPayment>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/ICreditoService/SetAgreementCardPayment",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	"http://saln0003/RMS.WS.Credito/Services/CreditoService.svc")

::Init()
::oWSSetAgreementCardPaymentResult:SoapRecv( WSAdvValue( oXmlRet,"_SETAGREEMENTCARDPAYMENTRESPONSE:_SETAGREEMENTCARDPAYMENTRESULT","StatusCRMDTO",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method SetCadernetaEletronicaPayment of Service WSCreditoService

WSMETHOD SetCadernetaEletronicaPayment WSSEND npStoreCode,npPOSNumber,npCOO,cpOperatorId,npAuthorizationID,cpDocumentNumber,npAmount,cpSupervisor WSRECEIVE oWSSetCadernetaEletronicaPaymentResult WSCLIENT WSCreditoService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<SetCadernetaEletronicaPayment xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("pStoreCode", ::npStoreCode, npStoreCode , "int", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pPOSNumber", ::npPOSNumber, npPOSNumber , "int", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pCOO", ::npCOO, npCOO , "int", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pOperatorId", ::cpOperatorId, cpOperatorId , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pAuthorizationID", ::npAuthorizationID, npAuthorizationID , "int", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pDocumentNumber", ::cpDocumentNumber, cpDocumentNumber , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pAmount", ::npAmount, npAmount , "decimal", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pSupervisor", ::cpSupervisor, cpSupervisor , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</SetCadernetaEletronicaPayment>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/ICreditoService/SetCadernetaEletronicaPayment",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	"http://saln0003/RMS.WS.Credito/Services/CreditoService.svc")

::Init()
::oWSSetCadernetaEletronicaPaymentResult:SoapRecv( WSAdvValue( oXmlRet,"_SETCADERNETAELETRONICAPAYMENTRESPONSE:_SETCADERNETAELETRONICAPAYMENTRESULT","StatusCRMDTO",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method SetFoodCardPayment of Service WSCreditoService

WSMETHOD SetFoodCardPayment WSSEND npStoreCode,npPOSNumber,npCOO,cpOperatorId,npAuthorizationID,cpDocumentNumber,npAmount,cpSupervisor WSRECEIVE oWSSetFoodCardPaymentResult WSCLIENT WSCreditoService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<SetFoodCardPayment xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("pStoreCode", ::npStoreCode, npStoreCode , "int", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pPOSNumber", ::npPOSNumber, npPOSNumber , "int", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pCOO", ::npCOO, npCOO , "int", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pOperatorId", ::cpOperatorId, cpOperatorId , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pAuthorizationID", ::npAuthorizationID, npAuthorizationID , "int", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pDocumentNumber", ::cpDocumentNumber, cpDocumentNumber , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pAmount", ::npAmount, npAmount , "decimal", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pSupervisor", ::cpSupervisor, cpSupervisor , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</SetFoodCardPayment>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/ICreditoService/SetFoodCardPayment",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	"http://saln0003/RMS.WS.Credito/Services/CreditoService.svc")

::Init()
::oWSSetFoodCardPaymentResult:SoapRecv( WSAdvValue( oXmlRet,"_SETFOODCARDPAYMENTRESPONSE:_SETFOODCARDPAYMENTRESULT","StatusCRMDTO",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method SetSporadicCardPayment of Service WSCreditoService

WSMETHOD SetSporadicCardPayment WSSEND npStoreCode,npPOSNumber,npCOO,cpOperatorId,npAuthorizationID,cpDocumentNumber,npAmount,cpSupervisor WSRECEIVE oWSSetSporadicCardPaymentResult WSCLIENT WSCreditoService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<SetSporadicCardPayment xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("pStoreCode", ::npStoreCode, npStoreCode , "int", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pPOSNumber", ::npPOSNumber, npPOSNumber , "int", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pCOO", ::npCOO, npCOO , "int", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pOperatorId", ::cpOperatorId, cpOperatorId , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pAuthorizationID", ::npAuthorizationID, npAuthorizationID , "int", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pDocumentNumber", ::cpDocumentNumber, cpDocumentNumber , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pAmount", ::npAmount, npAmount , "decimal", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pSupervisor", ::cpSupervisor, cpSupervisor , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</SetSporadicCardPayment>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/ICreditoService/SetSporadicCardPayment",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	"http://saln0003/RMS.WS.Credito/Services/CreditoService.svc")

::Init()
::oWSSetSporadicCardPaymentResult:SoapRecv( WSAdvValue( oXmlRet,"_SETSPORADICCARDPAYMENTRESPONSE:_SETSPORADICCARDPAYMENTRESULT","StatusCRMDTO",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method SetSeasonalCardPayment of Service WSCreditoService

WSMETHOD SetSeasonalCardPayment WSSEND npStoreCode,npPOSNumber,npCOO,cpOperatorId,npAuthorizationID,cpDocumentNumber,npAmount,cpSupervisor WSRECEIVE oWSSetSeasonalCardPaymentResult WSCLIENT WSCreditoService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<SetSeasonalCardPayment xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("pStoreCode", ::npStoreCode, npStoreCode , "int", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pPOSNumber", ::npPOSNumber, npPOSNumber , "int", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pCOO", ::npCOO, npCOO , "int", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pOperatorId", ::cpOperatorId, cpOperatorId , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pAuthorizationID", ::npAuthorizationID, npAuthorizationID , "int", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pDocumentNumber", ::cpDocumentNumber, cpDocumentNumber , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pAmount", ::npAmount, npAmount , "decimal", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pSupervisor", ::cpSupervisor, cpSupervisor , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</SetSeasonalCardPayment>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/ICreditoService/SetSeasonalCardPayment",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	"http://saln0003/RMS.WS.Credito/Services/CreditoService.svc")

::Init()
::oWSSetSeasonalCardPaymentResult:SoapRecv( WSAdvValue( oXmlRet,"_SETSEASONALCARDPAYMENTRESPONSE:_SETSEASONALCARDPAYMENTRESULT","StatusCRMDTO",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method SetReturnTicket of Service WSCreditoService

WSMETHOD SetReturnTicket WSSEND oWSpModalidade,npStoreCode,npPOSNumber,npCOO,cpOperatorId,npAuthorizationID,cpDocumentNumber,npAmount,cpSupervisor WSRECEIVE oWSSetReturnTicketResult WSCLIENT WSCreditoService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<SetReturnTicket xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("pModalidade", ::oWSpModalidade, oWSpModalidade , "ModalType", .F. , .F., 0 , "http://tempuri.org/", .F.) 
cSoap += WSSoapValue("pStoreCode", ::npStoreCode, npStoreCode , "int", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pPOSNumber", ::npPOSNumber, npPOSNumber , "int", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pCOO", ::npCOO, npCOO , "int", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pOperatorId", ::cpOperatorId, cpOperatorId , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pAuthorizationID", ::npAuthorizationID, npAuthorizationID , "int", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pDocumentNumber", ::cpDocumentNumber, cpDocumentNumber , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pAmount", ::npAmount, npAmount , "decimal", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pSupervisor", ::cpSupervisor, cpSupervisor , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</SetReturnTicket>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/ICreditoService/SetReturnTicket",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	"http://saln0003/RMS.WS.Credito/Services/CreditoService.svc")

::Init()
::oWSSetReturnTicketResult:SoapRecv( WSAdvValue( oXmlRet,"_SETRETURNTICKETRESPONSE:_SETRETURNTICKETRESULT","StatusCRMDTO",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method SetNotifySaleToEarnPoints of Service WSCreditoService

WSMETHOD SetNotifySaleToEarnPoints WSSEND oWSpModalidade,npStoreCode,npPOSNumber,npCOO,cpOperatorId,npDocumentType,cpDocumentNumber,npAmount WSRECEIVE oWSSetNotifySaleToEarnPointsResult WSCLIENT WSCreditoService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<SetNotifySaleToEarnPoints xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("pModalidade", ::oWSpModalidade, oWSpModalidade , "ModalType", .F. , .F., 0 , "http://tempuri.org/", .F.) 
cSoap += WSSoapValue("pStoreCode", ::npStoreCode, npStoreCode , "int", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pPOSNumber", ::npPOSNumber, npPOSNumber , "int", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pCOO", ::npCOO, npCOO , "int", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pOperatorId", ::cpOperatorId, cpOperatorId , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pDocumentType", ::npDocumentType, npDocumentType , "int", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pDocumentNumber", ::cpDocumentNumber, cpDocumentNumber , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pAmount", ::npAmount, npAmount , "decimal", .F. , .F., 0 , NIL, .F.) 
cSoap += "</SetNotifySaleToEarnPoints>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/ICreditoService/SetNotifySaleToEarnPoints",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	"http://saln0003/RMS.WS.Credito/Services/CreditoService.svc")

::Init()
::oWSSetNotifySaleToEarnPointsResult:SoapRecv( WSAdvValue( oXmlRet,"_SETNOTIFYSALETOEARNPOINTSRESPONSE:_SETNOTIFYSALETOEARNPOINTSRESULT","StatusCRMDTO",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method GetPrivateLabelTotal of Service WSCreditoService

WSMETHOD GetPrivateLabelTotal WSSEND npStoreCode,npDocumentType,cpDocumentNumber WSRECEIVE oWSGetPrivateLabelTotalResult WSCLIENT WSCreditoService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<GetPrivateLabelTotal xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("pStoreCode", ::npStoreCode, npStoreCode , "int", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pDocumentType", ::npDocumentType, npDocumentType , "int", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pDocumentNumber", ::cpDocumentNumber, cpDocumentNumber , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</GetPrivateLabelTotal>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/ICreditoService/GetPrivateLabelTotal",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	"http://saln0003/RMS.WS.Credito/Services/CreditoService.svc")

::Init()
::oWSGetPrivateLabelTotalResult:SoapRecv( WSAdvValue( oXmlRet,"_GETPRIVATELABELTOTALRESPONSE:_GETPRIVATELABELTOTALRESULT","AuthorizationDTO",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method SetPrivateLabelTotal of Service WSCreditoService

WSMETHOD SetPrivateLabelTotal WSSEND npStoreCode,npPOSNumber,npCOO,cpOperatorId,npDocumentType,cpDocumentNumber,npAmount WSRECEIVE oWSSetPrivateLabelTotalResult WSCLIENT WSCreditoService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<SetPrivateLabelTotal xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("pStoreCode", ::npStoreCode, npStoreCode , "int", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pPOSNumber", ::npPOSNumber, npPOSNumber , "int", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pCOO", ::npCOO, npCOO , "int", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pOperatorId", ::cpOperatorId, cpOperatorId , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pDocumentType", ::npDocumentType, npDocumentType , "int", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pDocumentNumber", ::cpDocumentNumber, cpDocumentNumber , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pAmount", ::npAmount, npAmount , "decimal", .F. , .F., 0 , NIL, .F.) 
cSoap += "</SetPrivateLabelTotal>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/ICreditoService/SetPrivateLabelTotal",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	"http://saln0003/RMS.WS.Credito/Services/CreditoService.svc")

::Init()
::oWSSetPrivateLabelTotalResult:SoapRecv( WSAdvValue( oXmlRet,"_SETPRIVATELABELTOTALRESPONSE:_SETPRIVATELABELTOTALRESULT","StatusCRMDTO",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method ChangeCardPassword of Service WSCreditoService

WSMETHOD ChangeCardPassword WSSEND cpDocumentNumber,cpNewPassword WSRECEIVE oWSChangeCardPasswordResult WSCLIENT WSCreditoService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<ChangeCardPassword xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("pDocumentNumber", ::cpDocumentNumber, cpDocumentNumber , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pNewPassword", ::cpNewPassword, cpNewPassword , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</ChangeCardPassword>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/ICreditoService/ChangeCardPassword",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	"http://saln0003/RMS.WS.Credito/Services/CreditoService.svc")

::Init()
::oWSChangeCardPasswordResult:SoapRecv( WSAdvValue( oXmlRet,"_CHANGECARDPASSWORDRESPONSE:_CHANGECARDPASSWORDRESULT","StatusCRMDTO",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method FastRegistration of Service WSCreditoService

WSMETHOD FastRegistration WSSEND npStoreCode,npPOSNumber,npOperador,oWSpCustomerDTO,npAuthorizationID,npAmount WSRECEIVE oWSFastRegistrationResult WSCLIENT WSCreditoService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<FastRegistration xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("pStoreCode", ::npStoreCode, npStoreCode , "int", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pPOSNumber", ::npPOSNumber, npPOSNumber , "int", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pOperador", ::npOperador, npOperador , "int", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pCustomerDTO", ::oWSpCustomerDTO, oWSpCustomerDTO , "CustomerDTO", .F. , .F., 0 , "http://tempuri.org/", .F.) 
cSoap += WSSoapValue("pAuthorizationID", ::npAuthorizationID, npAuthorizationID , "int", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pAmount", ::npAmount, npAmount , "decimal", .F. , .F., 0 , NIL, .F.) 
cSoap += "</FastRegistration>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/ICreditoService/FastRegistration",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	"http://saln0003/RMS.WS.Credito/Services/CreditoService.svc")

::Init()
::oWSFastRegistrationResult:SoapRecv( WSAdvValue( oXmlRet,"_FASTREGISTRATIONRESPONSE:_FASTREGISTRATIONRESULT","StatusCRMDTO",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.


// WSDL Data Structure CustomerDTO

WSSTRUCT CreditoService_CustomerDTO
	WSDATA   cAddress                  AS string OPTIONAL
	WSDATA   cAddress2                 AS string OPTIONAL
	WSDATA   cAddressNumber            AS string OPTIONAL
	WSDATA   cAgreementCardPassword    AS string OPTIONAL
	WSDATA   nBalanceAgreementCard     AS decimal OPTIONAL
	WSDATA   nBalanceCadernetaEletronica AS decimal OPTIONAL
	WSDATA   nBalanceCheck             AS decimal OPTIONAL
	WSDATA   nBalanceFoodCard          AS decimal OPTIONAL
	WSDATA   nBalancePoints            AS decimal OPTIONAL
	WSDATA   nBalancePrivateLabel      AS decimal OPTIONAL
	WSDATA   nBalanceSeasonalCard      AS decimal OPTIONAL
	WSDATA   nBalanceSporadicCard      AS decimal OPTIONAL
	WSDATA   cBirthday                 AS string OPTIONAL
	WSDATA   cCardNumber               AS string OPTIONAL
	WSDATA   cCategory                 AS string OPTIONAL
	WSDATA   cCity                     AS string OPTIONAL
	WSDATA   cCompany                  AS string OPTIONAL
	WSDATA   cDiscountCampaign         AS string OPTIONAL
	WSDATA   cEmail                    AS string OPTIONAL
	WSDATA   cFIN                      AS string OPTIONAL
	WSDATA   oWSFINType                AS CreditoService_FINType OPTIONAL
	WSDATA   cFoodCardPassword         AS string OPTIONAL
	WSDATA   cID                       AS string OPTIONAL
	WSDATA   oWSIdentifiedDocument     AS CreditoService_DocumentType OPTIONAL
	WSDATA   cName                     AS string OPTIONAL
	WSDATA   cNeighborhood             AS string OPTIONAL
	WSDATA   cNewPassword              AS string OPTIONAL
	WSDATA   cPointsPassword           AS string OPTIONAL
	WSDATA   cPostalCode               AS string OPTIONAL
	WSDATA   cPrivateLabelPassword     AS string OPTIONAL
	WSDATA   cSeasonalCardPassword     AS string OPTIONAL
	WSDATA   cSporadicCardPassword     AS string OPTIONAL
	WSDATA   cState                    AS string OPTIONAL
	WSDATA   oWSStatus                 AS CreditoService_CustomerStatus OPTIONAL
	WSDATA   cTelephone                AS string OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT CreditoService_CustomerDTO
	::Init()
Return Self

WSMETHOD INIT WSCLIENT CreditoService_CustomerDTO
Return

WSMETHOD CLONE WSCLIENT CreditoService_CustomerDTO
	Local oClone := CreditoService_CustomerDTO():NEW()
	oClone:cAddress             := ::cAddress
	oClone:cAddress2            := ::cAddress2
	oClone:cAddressNumber       := ::cAddressNumber
	oClone:cAgreementCardPassword := ::cAgreementCardPassword
	oClone:nBalanceAgreementCard := ::nBalanceAgreementCard
	oClone:nBalanceCadernetaEletronica := ::nBalanceCadernetaEletronica
	oClone:nBalanceCheck        := ::nBalanceCheck
	oClone:nBalanceFoodCard     := ::nBalanceFoodCard
	oClone:nBalancePoints       := ::nBalancePoints
	oClone:nBalancePrivateLabel := ::nBalancePrivateLabel
	oClone:nBalanceSeasonalCard := ::nBalanceSeasonalCard
	oClone:nBalanceSporadicCard := ::nBalanceSporadicCard
	oClone:cBirthday            := ::cBirthday
	oClone:cCardNumber          := ::cCardNumber
	oClone:cCategory            := ::cCategory
	oClone:cCity                := ::cCity
	oClone:cCompany             := ::cCompany
	oClone:cDiscountCampaign    := ::cDiscountCampaign
	oClone:cEmail               := ::cEmail
	oClone:cFIN                 := ::cFIN
	oClone:oWSFINType           := IIF(::oWSFINType = NIL , NIL , ::oWSFINType:Clone() )
	oClone:cFoodCardPassword    := ::cFoodCardPassword
	oClone:cID                  := ::cID
	oClone:oWSIdentifiedDocument := IIF(::oWSIdentifiedDocument = NIL , NIL , ::oWSIdentifiedDocument:Clone() )
	oClone:cName                := ::cName
	oClone:cNeighborhood        := ::cNeighborhood
	oClone:cNewPassword         := ::cNewPassword
	oClone:cPointsPassword      := ::cPointsPassword
	oClone:cPostalCode          := ::cPostalCode
	oClone:cPrivateLabelPassword := ::cPrivateLabelPassword
	oClone:cSeasonalCardPassword := ::cSeasonalCardPassword
	oClone:cSporadicCardPassword := ::cSporadicCardPassword
	oClone:cState               := ::cState
	oClone:oWSStatus            := IIF(::oWSStatus = NIL , NIL , ::oWSStatus:Clone() )
	oClone:cTelephone           := ::cTelephone
Return oClone

WSMETHOD SOAPSEND WSCLIENT CreditoService_CustomerDTO
	Local cSoap := ""
	cSoap += WSSoapValue("Address", ::cAddress, ::cAddress , "string", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.CRM.DataTypes", .F.) 
	cSoap += WSSoapValue("Address2", ::cAddress2, ::cAddress2 , "string", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.CRM.DataTypes", .F.) 
	cSoap += WSSoapValue("AddressNumber", ::cAddressNumber, ::cAddressNumber , "string", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.CRM.DataTypes", .F.) 
	cSoap += WSSoapValue("AgreementCardPassword", ::cAgreementCardPassword, ::cAgreementCardPassword , "string", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.CRM.DataTypes", .F.) 
	cSoap += WSSoapValue("BalanceAgreementCard", ::nBalanceAgreementCard, ::nBalanceAgreementCard , "decimal", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.CRM.DataTypes", .F.) 
	cSoap += WSSoapValue("BalanceCadernetaEletronica", ::nBalanceCadernetaEletronica, ::nBalanceCadernetaEletronica , "decimal", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.CRM.DataTypes", .F.) 
	cSoap += WSSoapValue("BalanceCheck", ::nBalanceCheck, ::nBalanceCheck , "decimal", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.CRM.DataTypes", .F.) 
	cSoap += WSSoapValue("BalanceFoodCard", ::nBalanceFoodCard, ::nBalanceFoodCard , "decimal", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.CRM.DataTypes", .F.) 
	cSoap += WSSoapValue("BalancePoints", ::nBalancePoints, ::nBalancePoints , "decimal", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.CRM.DataTypes", .F.) 
	cSoap += WSSoapValue("BalancePrivateLabel", ::nBalancePrivateLabel, ::nBalancePrivateLabel , "decimal", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.CRM.DataTypes", .F.) 
	cSoap += WSSoapValue("BalanceSeasonalCard", ::nBalanceSeasonalCard, ::nBalanceSeasonalCard , "decimal", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.CRM.DataTypes", .F.) 
	cSoap += WSSoapValue("BalanceSporadicCard", ::nBalanceSporadicCard, ::nBalanceSporadicCard , "decimal", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.CRM.DataTypes", .F.) 
	cSoap += WSSoapValue("Birthday", ::cBirthday, ::cBirthday , "string", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.CRM.DataTypes", .F.) 
	cSoap += WSSoapValue("CardNumber", ::cCardNumber, ::cCardNumber , "string", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.CRM.DataTypes", .F.) 
	cSoap += WSSoapValue("Category", ::cCategory, ::cCategory , "string", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.CRM.DataTypes", .F.) 
	cSoap += WSSoapValue("City", ::cCity, ::cCity , "string", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.CRM.DataTypes", .F.) 
	cSoap += WSSoapValue("Company", ::cCompany, ::cCompany , "string", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.CRM.DataTypes", .F.) 
	cSoap += WSSoapValue("DiscountCampaign", ::cDiscountCampaign, ::cDiscountCampaign , "string", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.CRM.DataTypes", .F.) 
	cSoap += WSSoapValue("Email", ::cEmail, ::cEmail , "string", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.CRM.DataTypes", .F.) 
	cSoap += WSSoapValue("FIN", ::cFIN, ::cFIN , "string", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.CRM.DataTypes", .F.) 
	cSoap += WSSoapValue("FINType", ::oWSFINType, ::oWSFINType , "FINType", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.CRM.DataTypes", .F.) 
	cSoap += WSSoapValue("FoodCardPassword", ::cFoodCardPassword, ::cFoodCardPassword , "string", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.CRM.DataTypes", .F.) 
	cSoap += WSSoapValue("ID", ::cID, ::cID , "string", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.CRM.DataTypes", .F.) 
	cSoap += WSSoapValue("IdentifiedDocument", ::oWSIdentifiedDocument, ::oWSIdentifiedDocument , "DocumentType", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.CRM.DataTypes", .F.) 
	cSoap += WSSoapValue("Name", ::cName, ::cName , "string", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.CRM.DataTypes", .F.) 
	cSoap += WSSoapValue("Neighborhood", ::cNeighborhood, ::cNeighborhood , "string", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.CRM.DataTypes", .F.) 
	cSoap += WSSoapValue("NewPassword", ::cNewPassword, ::cNewPassword , "string", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.CRM.DataTypes", .F.) 
	cSoap += WSSoapValue("PointsPassword", ::cPointsPassword, ::cPointsPassword , "string", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.CRM.DataTypes", .F.) 
	cSoap += WSSoapValue("PostalCode", ::cPostalCode, ::cPostalCode , "string", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.CRM.DataTypes", .F.) 
	cSoap += WSSoapValue("PrivateLabelPassword", ::cPrivateLabelPassword, ::cPrivateLabelPassword , "string", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.CRM.DataTypes", .F.) 
	cSoap += WSSoapValue("SeasonalCardPassword", ::cSeasonalCardPassword, ::cSeasonalCardPassword , "string", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.CRM.DataTypes", .F.) 
	cSoap += WSSoapValue("SporadicCardPassword", ::cSporadicCardPassword, ::cSporadicCardPassword , "string", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.CRM.DataTypes", .F.) 
	cSoap += WSSoapValue("State", ::cState, ::cState , "string", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.CRM.DataTypes", .F.) 
	cSoap += WSSoapValue("Status", ::oWSStatus, ::oWSStatus , "CustomerStatus", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.CRM.DataTypes", .F.) 
	cSoap += WSSoapValue("Telephone", ::cTelephone, ::cTelephone , "string", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.CRM.DataTypes", .F.) 
Return cSoap

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT CreditoService_CustomerDTO
	Local oNode21
	Local oNode24
	Local oNode34
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cAddress           :=  WSAdvValue( oResponse,"_ADDRESS","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cAddress2          :=  WSAdvValue( oResponse,"_ADDRESS2","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cAddressNumber     :=  WSAdvValue( oResponse,"_ADDRESSNUMBER","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cAgreementCardPassword :=  WSAdvValue( oResponse,"_AGREEMENTCARDPASSWORD","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::nBalanceAgreementCard :=  WSAdvValue( oResponse,"_BALANCEAGREEMENTCARD","decimal",NIL,NIL,NIL,"N",NIL,NIL) 
	::nBalanceCadernetaEletronica :=  WSAdvValue( oResponse,"_BALANCECADERNETAELETRONICA","decimal",NIL,NIL,NIL,"N",NIL,NIL) 
	::nBalanceCheck      :=  WSAdvValue( oResponse,"_BALANCECHECK","decimal",NIL,NIL,NIL,"N",NIL,NIL) 
	::nBalanceFoodCard   :=  WSAdvValue( oResponse,"_BALANCEFOODCARD","decimal",NIL,NIL,NIL,"N",NIL,NIL) 
	::nBalancePoints     :=  WSAdvValue( oResponse,"_BALANCEPOINTS","decimal",NIL,NIL,NIL,"N",NIL,NIL) 
	::nBalancePrivateLabel :=  WSAdvValue( oResponse,"_BALANCEPRIVATELABEL","decimal",NIL,NIL,NIL,"N",NIL,NIL) 
	::nBalanceSeasonalCard :=  WSAdvValue( oResponse,"_BALANCESEASONALCARD","decimal",NIL,NIL,NIL,"N",NIL,NIL) 
	::nBalanceSporadicCard :=  WSAdvValue( oResponse,"_BALANCESPORADICCARD","decimal",NIL,NIL,NIL,"N",NIL,NIL) 
	::cBirthday          :=  WSAdvValue( oResponse,"_BIRTHDAY","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cCardNumber        :=  WSAdvValue( oResponse,"_CARDNUMBER","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cCategory          :=  WSAdvValue( oResponse,"_CATEGORY","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cCity              :=  WSAdvValue( oResponse,"_CITY","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cCompany           :=  WSAdvValue( oResponse,"_COMPANY","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cDiscountCampaign  :=  WSAdvValue( oResponse,"_DISCOUNTCAMPAIGN","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cEmail             :=  WSAdvValue( oResponse,"_EMAIL","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cFIN               :=  WSAdvValue( oResponse,"_FIN","string",NIL,NIL,NIL,"S",NIL,NIL) 
	oNode21 :=  WSAdvValue( oResponse,"_FINTYPE","FINType",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode21 != NIL
		::oWSFINType := CreditoService_FINType():New()
		::oWSFINType:SoapRecv(oNode21)
	EndIf
	::cFoodCardPassword  :=  WSAdvValue( oResponse,"_FOODCARDPASSWORD","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cID                :=  WSAdvValue( oResponse,"_ID","string",NIL,NIL,NIL,"S",NIL,NIL) 
	oNode24 :=  WSAdvValue( oResponse,"_IDENTIFIEDDOCUMENT","DocumentType",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode24 != NIL
		::oWSIdentifiedDocument := CreditoService_DocumentType():New()
		::oWSIdentifiedDocument:SoapRecv(oNode24)
	EndIf
	::cName              :=  WSAdvValue( oResponse,"_NAME","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cNeighborhood      :=  WSAdvValue( oResponse,"_NEIGHBORHOOD","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cNewPassword       :=  WSAdvValue( oResponse,"_NEWPASSWORD","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cPointsPassword    :=  WSAdvValue( oResponse,"_POINTSPASSWORD","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cPostalCode        :=  WSAdvValue( oResponse,"_POSTALCODE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cPrivateLabelPassword :=  WSAdvValue( oResponse,"_PRIVATELABELPASSWORD","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cSeasonalCardPassword :=  WSAdvValue( oResponse,"_SEASONALCARDPASSWORD","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cSporadicCardPassword :=  WSAdvValue( oResponse,"_SPORADICCARDPASSWORD","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cState             :=  WSAdvValue( oResponse,"_STATE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	oNode34 :=  WSAdvValue( oResponse,"_STATUS","CustomerStatus",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode34 != NIL
		::oWSStatus := CreditoService_CustomerStatus():New()
		::oWSStatus:SoapRecv(oNode34)
	EndIf
	::cTelephone         :=  WSAdvValue( oResponse,"_TELEPHONE","string",NIL,NIL,NIL,"S",NIL,NIL) 
Return

// WSDL Data Structure StatusCRMDTO

WSSTRUCT CreditoService_StatusCRMDTO
	WSDATA   cAuthorizationID          AS string OPTIONAL
	WSDATA   cErrorMessage             AS string OPTIONAL
	WSDATA   nStatus                   AS int OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT CreditoService_StatusCRMDTO
	::Init()
Return Self

WSMETHOD INIT WSCLIENT CreditoService_StatusCRMDTO
Return

WSMETHOD CLONE WSCLIENT CreditoService_StatusCRMDTO
	Local oClone := CreditoService_StatusCRMDTO():NEW()
	oClone:cAuthorizationID     := ::cAuthorizationID
	oClone:cErrorMessage        := ::cErrorMessage
	oClone:nStatus              := ::nStatus
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT CreditoService_StatusCRMDTO
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cAuthorizationID   :=  WSAdvValue( oResponse,"_AUTHORIZATIONID","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cErrorMessage      :=  WSAdvValue( oResponse,"_ERRORMESSAGE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::nStatus            :=  WSAdvValue( oResponse,"_STATUS","int",NIL,NIL,NIL,"N",NIL,NIL) 
Return

// WSDL Data Structure AuthorizationDTO

WSSTRUCT CreditoService_AuthorizationDTO
	WSDATA   nAmount                   AS decimal OPTIONAL
	WSDATA   nAuthorizationID          AS int OPTIONAL
	WSDATA   cDate                     AS string OPTIONAL
	WSDATA   cErrorMessage             AS string OPTIONAL
	WSDATA   nStatus                   AS int OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT CreditoService_AuthorizationDTO
	::Init()
Return Self

WSMETHOD INIT WSCLIENT CreditoService_AuthorizationDTO
Return

WSMETHOD CLONE WSCLIENT CreditoService_AuthorizationDTO
	Local oClone := CreditoService_AuthorizationDTO():NEW()
	oClone:nAmount              := ::nAmount
	oClone:nAuthorizationID     := ::nAuthorizationID
	oClone:cDate                := ::cDate
	oClone:cErrorMessage        := ::cErrorMessage
	oClone:nStatus              := ::nStatus
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT CreditoService_AuthorizationDTO
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::nAmount            :=  WSAdvValue( oResponse,"_AMOUNT","decimal",NIL,NIL,NIL,"N",NIL,NIL) 
	::nAuthorizationID   :=  WSAdvValue( oResponse,"_AUTHORIZATIONID","int",NIL,NIL,NIL,"N",NIL,NIL) 
	::cDate              :=  WSAdvValue( oResponse,"_DATE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cErrorMessage      :=  WSAdvValue( oResponse,"_ERRORMESSAGE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::nStatus            :=  WSAdvValue( oResponse,"_STATUS","int",NIL,NIL,NIL,"N",NIL,NIL) 
Return

// WSDL Data Enumeration ModalType

WSSTRUCT CreditoService_ModalType
	WSDATA   Value                     AS string
	WSDATA   cValueType                AS string
	WSDATA   aValueList                AS Array Of string
	WSMETHOD NEW
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT CreditoService_ModalType
	::Value := NIL
	::cValueType := "string"
	::aValueList := {}
	aadd(::aValueList , "Check" )
	aadd(::aValueList , "" )
	aadd(::aValueList , "CadernetaEletronica" )
	aadd(::aValueList , "" )
	aadd(::aValueList , "AgreementCard" )
	aadd(::aValueList , "" )
	aadd(::aValueList , "PrivateLabel" )
	aadd(::aValueList , "" )
	aadd(::aValueList , "FoodCard" )
	aadd(::aValueList , "" )
	aadd(::aValueList , "SporadicCard" )
	aadd(::aValueList , "" )
	aadd(::aValueList , "SeasonalCard" )
	aadd(::aValueList , "" )
	aadd(::aValueList , "Cash" )
	aadd(::aValueList , "" )
	aadd(::aValueList , "CreditCard" )
	aadd(::aValueList , "" )
	aadd(::aValueList , "DeditCard" )
	aadd(::aValueList , "" )
	aadd(::aValueList , "Voucher" )
	aadd(::aValueList , "" )
	aadd(::aValueList , "Points" )
	aadd(::aValueList , "" )
Return Self

WSMETHOD SOAPSEND WSCLIENT CreditoService_ModalType
	Local cSoap := "" 
	cSoap += WSSoapValue("Value", ::Value, NIL , "string", .F. , .F., 3 , NIL, .F.) 
Return cSoap

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT CreditoService_ModalType
	::Value := NIL
	If oResponse = NIL ; Return ; Endif 
	::Value :=  oResponse:TEXT
Return 

WSMETHOD CLONE WSCLIENT CreditoService_ModalType
Local oClone := CreditoService_ModalType():New()
	oClone:Value := ::Value
Return oClone

// WSDL Data Enumeration FINType

WSSTRUCT CreditoService_FINType
	WSDATA   Value                     AS string
	WSDATA   cValueType                AS string
	WSDATA   aValueList                AS Array Of string
	WSMETHOD NEW
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT CreditoService_FINType
	::Value := NIL
	::cValueType := "string"
	::aValueList := {}
	aadd(::aValueList , "CPF" )
	aadd(::aValueList , "CNPJ" )
Return Self

WSMETHOD SOAPSEND WSCLIENT CreditoService_FINType
	Local cSoap := "" 
	cSoap += WSSoapValue("Value", ::Value, NIL , "string", .F. , .F., 3 , NIL, .F.) 
Return cSoap

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT CreditoService_FINType
	::Value := NIL
	If oResponse = NIL ; Return ; Endif 
	::Value :=  oResponse:TEXT
Return 

WSMETHOD CLONE WSCLIENT CreditoService_FINType
Local oClone := CreditoService_FINType():New()
	oClone:Value := ::Value
Return oClone

// WSDL Data Enumeration DocumentType

WSSTRUCT CreditoService_DocumentType
	WSDATA   Value                     AS string
	WSDATA   cValueType                AS string
	WSDATA   aValueList                AS Array Of string
	WSMETHOD NEW
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT CreditoService_DocumentType
	::Value := NIL
	::cValueType := "string"
	::aValueList := {}
	aadd(::aValueList , "ID" )
	aadd(::aValueList , "FIN" )
	aadd(::aValueList , "CardNumber" )
Return Self

WSMETHOD SOAPSEND WSCLIENT CreditoService_DocumentType
	Local cSoap := "" 
	cSoap += WSSoapValue("Value", ::Value, NIL , "string", .F. , .F., 3 , NIL, .F.) 
Return cSoap

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT CreditoService_DocumentType
	::Value := NIL
	If oResponse = NIL ; Return ; Endif 
	::Value :=  oResponse:TEXT
Return 

WSMETHOD CLONE WSCLIENT CreditoService_DocumentType
Local oClone := CreditoService_DocumentType():New()
	oClone:Value := ::Value
Return oClone

// WSDL Data Enumeration CustomerStatus

WSSTRUCT CreditoService_CustomerStatus
	WSDATA   Value                     AS string
	WSDATA   cValueType                AS string
	WSDATA   aValueList                AS Array Of string
	WSMETHOD NEW
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT CreditoService_CustomerStatus
	::Value := NIL
	::cValueType := "string"
	::aValueList := {}
	aadd(::aValueList , "Enabled" )
	aadd(::aValueList , "Disabled" )
Return Self

WSMETHOD SOAPSEND WSCLIENT CreditoService_CustomerStatus
	Local cSoap := "" 
	cSoap += WSSoapValue("Value", ::Value, NIL , "string", .F. , .F., 3 , NIL, .F.) 
Return cSoap

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT CreditoService_CustomerStatus
	::Value := NIL
	If oResponse = NIL ; Return ; Endif 
	::Value :=  oResponse:TEXT
Return 

WSMETHOD CLONE WSCLIENT CreditoService_CustomerStatus
Local oClone := CreditoService_CustomerStatus():New()
	oClone:Value := ::Value
Return oClone
