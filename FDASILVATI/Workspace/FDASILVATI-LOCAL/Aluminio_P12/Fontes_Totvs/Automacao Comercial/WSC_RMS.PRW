#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    http://saln0003/RMS.WS.Import/Service/ImportService.svc?wsdl
Gerado em        08/20/14 16:26:15
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.120703
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _SMQGUSH ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSImportService
------------------------------------------------------------------------------- */

WSCLIENT WSImportService

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD TestConnectionService
	WSMETHOD SetInvoice
	WSMETHOD SetCancelledInvoice
	WSMETHOD SetZRead
	WSMETHOD SetLift
	WSMETHOD SetService
	WSMETHOD SetSupply

	WSDATA   _URL                      AS String
	WSDATA   _HEADOUT                  AS Array of String
	WSDATA   _COOKIES                  AS Array of String
	WSDATA   lTestConnectionServiceResult AS boolean
	WSDATA   oWSInvoiceDTO             AS ImportService_InvoiceDTO
	WSDATA   oWSSetInvoiceResult       AS ImportService_StatusImportDTO
	WSDATA   npStoreCode               AS int
	WSDATA   cpDate                    AS string
	WSDATA   npPOSNumber               AS int
	WSDATA   npCOO                     AS int
	WSDATA   oWSSetCancelledInvoiceResult AS ImportService_StatusImportDTO
	WSDATA   oWSZReadDTO               AS ImportService_ZReadDTO
	WSDATA   oWSSetZReadResult         AS ImportService_StatusImportDTO
	WSDATA   oWSLiftDTO                AS ImportService_LiftDTO
	WSDATA   oWSSetLiftResult          AS ImportService_StatusImportDTO
	WSDATA   oWSServiceDTO             AS ImportService_ServiceDTO
	WSDATA   oWSSetServiceResult       AS ImportService_StatusImportDTO
	WSDATA   oWSSupplyDTO              AS ImportService_SupplyDTO
	WSDATA   oWSSetSupplyResult        AS ImportService_StatusImportDTO

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSImportService
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.121227P-20131106] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSImportService
	::oWSInvoiceDTO      := ImportService_INVOICEDTO():New()
	::oWSSetInvoiceResult := ImportService_STATUSIMPORTDTO():New()
	::oWSSetCancelledInvoiceResult := ImportService_STATUSIMPORTDTO():New()
	::oWSZReadDTO        := ImportService_ZREADDTO():New()
	::oWSSetZReadResult  := ImportService_STATUSIMPORTDTO():New()
	::oWSLiftDTO         := ImportService_LIFTDTO():New()
	::oWSSetLiftResult   := ImportService_STATUSIMPORTDTO():New()
	::oWSServiceDTO      := ImportService_SERVICEDTO():New()
	::oWSSetServiceResult := ImportService_STATUSIMPORTDTO():New()
	::oWSSupplyDTO       := ImportService_SUPPLYDTO():New()
	::oWSSetSupplyResult := ImportService_STATUSIMPORTDTO():New()
Return

WSMETHOD RESET WSCLIENT WSImportService
	::lTestConnectionServiceResult := NIL 
	::oWSInvoiceDTO      := NIL 
	::oWSSetInvoiceResult := NIL 
	::npStoreCode        := NIL 
	::cpDate             := NIL 
	::npPOSNumber        := NIL 
	::npCOO              := NIL 
	::oWSSetCancelledInvoiceResult := NIL 
	::oWSZReadDTO        := NIL 
	::oWSSetZReadResult  := NIL 
	::oWSLiftDTO         := NIL 
	::oWSSetLiftResult   := NIL 
	::oWSServiceDTO      := NIL 
	::oWSSetServiceResult := NIL 
	::oWSSupplyDTO       := NIL 
	::oWSSetSupplyResult := NIL 
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSImportService
Local oClone := WSImportService():New()
	oClone:_URL          := ::_URL 
	oClone:lTestConnectionServiceResult := ::lTestConnectionServiceResult
	oClone:oWSInvoiceDTO :=  IIF(::oWSInvoiceDTO = NIL , NIL ,::oWSInvoiceDTO:Clone() )
	oClone:oWSSetInvoiceResult :=  IIF(::oWSSetInvoiceResult = NIL , NIL ,::oWSSetInvoiceResult:Clone() )
	oClone:npStoreCode   := ::npStoreCode
	oClone:cpDate        := ::cpDate
	oClone:npPOSNumber   := ::npPOSNumber
	oClone:npCOO         := ::npCOO
	oClone:oWSSetCancelledInvoiceResult :=  IIF(::oWSSetCancelledInvoiceResult = NIL , NIL ,::oWSSetCancelledInvoiceResult:Clone() )
	oClone:oWSZReadDTO   :=  IIF(::oWSZReadDTO = NIL , NIL ,::oWSZReadDTO:Clone() )
	oClone:oWSSetZReadResult :=  IIF(::oWSSetZReadResult = NIL , NIL ,::oWSSetZReadResult:Clone() )
	oClone:oWSLiftDTO    :=  IIF(::oWSLiftDTO = NIL , NIL ,::oWSLiftDTO:Clone() )
	oClone:oWSSetLiftResult :=  IIF(::oWSSetLiftResult = NIL , NIL ,::oWSSetLiftResult:Clone() )
	oClone:oWSServiceDTO :=  IIF(::oWSServiceDTO = NIL , NIL ,::oWSServiceDTO:Clone() )
	oClone:oWSSetServiceResult :=  IIF(::oWSSetServiceResult = NIL , NIL ,::oWSSetServiceResult:Clone() )
	oClone:oWSSupplyDTO  :=  IIF(::oWSSupplyDTO = NIL , NIL ,::oWSSupplyDTO:Clone() )
	oClone:oWSSetSupplyResult :=  IIF(::oWSSetSupplyResult = NIL , NIL ,::oWSSetSupplyResult:Clone() )
Return oClone

// WSDL Method TestConnectionService of Service WSImportService

WSMETHOD TestConnectionService WSSEND NULLPARAM WSRECEIVE lTestConnectionServiceResult WSCLIENT WSImportService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<TestConnectionService xmlns="http://tempuri.org/">'
cSoap += "</TestConnectionService>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/IImportService/TestConnectionService",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	"http://saln0003/RMS.WS.Import/Service/ImportService.svc")

::Init()
::lTestConnectionServiceResult :=  WSAdvValue( oXmlRet,"_TESTCONNECTIONSERVICERESPONSE:_TESTCONNECTIONSERVICERESULT:TEXT","boolean",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method SetInvoice of Service WSImportService

WSMETHOD SetInvoice WSSEND oWSInvoiceDTO WSRECEIVE oWSSetInvoiceResult WSCLIENT WSImportService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<SetInvoice xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("InvoiceDTO", ::oWSInvoiceDTO, oWSInvoiceDTO , "InvoiceDTO", .F. , .F., 0 , "http://tempuri.org/", .F.) 
cSoap += "</SetInvoice>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/IImportService/SetInvoice",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	"http://saln0003/RMS.WS.Import/Service/ImportService.svc")

::Init()
::oWSSetInvoiceResult:SoapRecv( WSAdvValue( oXmlRet,"_SETINVOICERESPONSE:_SETINVOICERESULT","StatusImportDTO",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method SetCancelledInvoice of Service WSImportService

WSMETHOD SetCancelledInvoice WSSEND npStoreCode,cpDate,npPOSNumber,npCOO WSRECEIVE oWSSetCancelledInvoiceResult WSCLIENT WSImportService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<SetCancelledInvoice xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("pStoreCode", ::npStoreCode, npStoreCode , "int", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pDate", ::cpDate, cpDate , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pPOSNumber", ::npPOSNumber, npPOSNumber , "int", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("pCOO", ::npCOO, npCOO , "int", .F. , .F., 0 , NIL, .F.) 
cSoap += "</SetCancelledInvoice>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/IImportService/SetCancelledInvoice",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	"http://saln0003/RMS.WS.Import/Service/ImportService.svc")

::Init()
::oWSSetCancelledInvoiceResult:SoapRecv( WSAdvValue( oXmlRet,"_SETCANCELLEDINVOICERESPONSE:_SETCANCELLEDINVOICERESULT","StatusImportDTO",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method SetZRead of Service WSImportService

WSMETHOD SetZRead WSSEND oWSZReadDTO WSRECEIVE oWSSetZReadResult WSCLIENT WSImportService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<SetZRead xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("ZReadDTO", ::oWSZReadDTO, oWSZReadDTO , "ZReadDTO", .F. , .F., 0 , "http://tempuri.org/", .F.) 
cSoap += "</SetZRead>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/IImportService/SetZRead",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	"http://saln0003/RMS.WS.Import/Service/ImportService.svc")

::Init()
::oWSSetZReadResult:SoapRecv( WSAdvValue( oXmlRet,"_SETZREADRESPONSE:_SETZREADRESULT","StatusImportDTO",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method SetLift of Service WSImportService

WSMETHOD SetLift WSSEND oWSLiftDTO WSRECEIVE oWSSetLiftResult WSCLIENT WSImportService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<SetLift xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("LiftDTO", ::oWSLiftDTO, oWSLiftDTO , "LiftDTO", .F. , .F., 0 , "http://tempuri.org/", .F.) 
cSoap += "</SetLift>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/IImportService/SetLift",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	"http://saln0003/RMS.WS.Import/Service/ImportService.svc")

::Init()
::oWSSetLiftResult:SoapRecv( WSAdvValue( oXmlRet,"_SETLIFTRESPONSE:_SETLIFTRESULT","StatusImportDTO",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method SetService of Service WSImportService

WSMETHOD SetService WSSEND oWSServiceDTO WSRECEIVE oWSSetServiceResult WSCLIENT WSImportService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<SetService xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("ServiceDTO", ::oWSServiceDTO, oWSServiceDTO , "ServiceDTO", .F. , .F., 0 , "http://tempuri.org/", .F.) 
cSoap += "</SetService>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/IImportService/SetService",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	"http://saln0003/RMS.WS.Import/Service/ImportService.svc")

::Init()
::oWSSetServiceResult:SoapRecv( WSAdvValue( oXmlRet,"_SETSERVICERESPONSE:_SETSERVICERESULT","StatusImportDTO",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method SetSupply of Service WSImportService

WSMETHOD SetSupply WSSEND oWSSupplyDTO WSRECEIVE oWSSetSupplyResult WSCLIENT WSImportService
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<SetSupply xmlns="http://tempuri.org/">'
cSoap += WSSoapValue("SupplyDTO", ::oWSSupplyDTO, oWSSupplyDTO , "SupplyDTO", .F. , .F., 0 , "http://tempuri.org/", .F.) 
cSoap += "</SetSupply>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://tempuri.org/IImportService/SetSupply",; 
	"DOCUMENT","http://tempuri.org/",,,; 
	"http://saln0003/RMS.WS.Import/Service/ImportService.svc")

::Init()
::oWSSetSupplyResult:SoapRecv( WSAdvValue( oXmlRet,"_SETSUPPLYRESPONSE:_SETSUPPLYRESULT","StatusImportDTO",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.


// WSDL Data Structure InvoiceDTO

WSSTRUCT ImportService_InvoiceDTO
	WSDATA   nAdditionAmount           AS decimal OPTIONAL
	WSDATA   nAdditionProductsAmount   AS decimal OPTIONAL
	WSDATA   cAdditionType             AS string OPTIONAL
	WSDATA   nCCF                      AS int OPTIONAL
	WSDATA   nCOO                      AS int OPTIONAL
	WSDATA   lCancelledFlag            AS boolean OPTIONAL
	WSDATA   nCancelledProductsAmount  AS decimal OPTIONAL
	WSDATA   nChange                   AS decimal OPTIONAL
	WSDATA   cCustomerAddress          AS string OPTIONAL
	WSDATA   cCustomerCRMID            AS string OPTIONAL
	WSDATA   cCustomerID               AS string OPTIONAL
	WSDATA   cCustomerName             AS string OPTIONAL
	WSDATA   cDate                     AS dateTime OPTIONAL
	WSDATA   nDiscountAmount           AS decimal OPTIONAL
	WSDATA   nDiscountProductsAmount   AS decimal OPTIONAL
	WSDATA   cDiscountType             AS string OPTIONAL
	WSDATA   cEndIssuanceDate          AS dateTime OPTIONAL
	WSDATA   cEndTime                  AS string OPTIONAL
	WSDATA   lExportedFlag             AS boolean OPTIONAL
	WSDATA   nGrossAmount              AS decimal OPTIONAL
	WSDATA   nID                       AS long OPTIONAL
	WSDATA   cInitialIssuanceDate      AS dateTime OPTIONAL
	WSDATA   oWSItems                  AS ImportService_ArrayOfInvoiceItemDTO OPTIONAL
	WSDATA   cMovDate                  AS dateTime OPTIONAL
	WSDATA   nNetAmount                AS decimal OPTIONAL
	WSDATA   nOperatorID               AS int OPTIONAL
	WSDATA   nPOSNumber                AS int OPTIONAL
	WSDATA   nSalesmanID               AS int OPTIONAL
	WSDATA   cStartTime                AS string OPTIONAL
	WSDATA   nStoreCode                AS int OPTIONAL
	WSDATA   oWSTender                 AS ImportService_ArrayOfTenderDTO OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT ImportService_InvoiceDTO
	::Init()
Return Self

WSMETHOD INIT WSCLIENT ImportService_InvoiceDTO
Return

WSMETHOD CLONE WSCLIENT ImportService_InvoiceDTO
	Local oClone := ImportService_InvoiceDTO():NEW()
	oClone:nAdditionAmount      := ::nAdditionAmount
	oClone:nAdditionProductsAmount := ::nAdditionProductsAmount
	oClone:cAdditionType        := ::cAdditionType
	oClone:nCCF                 := ::nCCF
	oClone:nCOO                 := ::nCOO
	oClone:lCancelledFlag       := ::lCancelledFlag
	oClone:nCancelledProductsAmount := ::nCancelledProductsAmount
	oClone:nChange              := ::nChange
	oClone:cCustomerAddress     := ::cCustomerAddress
	oClone:cCustomerCRMID       := ::cCustomerCRMID
	oClone:cCustomerID          := ::cCustomerID
	oClone:cCustomerName        := ::cCustomerName
	oClone:cDate                := ::cDate
	oClone:nDiscountAmount      := ::nDiscountAmount
	oClone:nDiscountProductsAmount := ::nDiscountProductsAmount
	oClone:cDiscountType        := ::cDiscountType
	oClone:cEndIssuanceDate     := ::cEndIssuanceDate
	oClone:cEndTime             := ::cEndTime
	oClone:lExportedFlag        := ::lExportedFlag
	oClone:nGrossAmount         := ::nGrossAmount
	oClone:nID                  := ::nID
	oClone:cInitialIssuanceDate := ::cInitialIssuanceDate
	oClone:oWSItems             := IIF(::oWSItems = NIL , NIL , ::oWSItems:Clone() )
	oClone:cMovDate             := ::cMovDate
	oClone:nNetAmount           := ::nNetAmount
	oClone:nOperatorID          := ::nOperatorID
	oClone:nPOSNumber           := ::nPOSNumber
	oClone:nSalesmanID          := ::nSalesmanID
	oClone:cStartTime           := ::cStartTime
	oClone:nStoreCode           := ::nStoreCode
	oClone:oWSTender            := IIF(::oWSTender = NIL , NIL , ::oWSTender:Clone() )
Return oClone

WSMETHOD SOAPSEND WSCLIENT ImportService_InvoiceDTO
	Local cSoap := ""
	cSoap += WSSoapValue("AdditionAmount", ::nAdditionAmount, ::nAdditionAmount , "decimal", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("AdditionProductsAmount", ::nAdditionProductsAmount, ::nAdditionProductsAmount , "decimal", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("AdditionType", ::cAdditionType, ::cAdditionType , "string", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("CCF", ::nCCF, ::nCCF , "int", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("COO", ::nCOO, ::nCOO , "int", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("CancelledFlag", ::lCancelledFlag, ::lCancelledFlag , "boolean", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("CancelledProductsAmount", ::nCancelledProductsAmount, ::nCancelledProductsAmount , "decimal", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("Change", ::nChange, ::nChange , "decimal", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("CustomerAddress", ::cCustomerAddress, ::cCustomerAddress , "string", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("CustomerCRMID", ::cCustomerCRMID, ::cCustomerCRMID , "string", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("CustomerID", ::cCustomerID, ::cCustomerID , "string", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("CustomerName", ::cCustomerName, ::cCustomerName , "string", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("Date", ::cDate, ::cDate , "dateTime", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("DiscountAmount", ::nDiscountAmount, ::nDiscountAmount , "decimal", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("DiscountProductsAmount", ::nDiscountProductsAmount, ::nDiscountProductsAmount , "decimal", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("DiscountType", ::cDiscountType, ::cDiscountType , "string", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("EndIssuanceDate", ::cEndIssuanceDate, ::cEndIssuanceDate , "dateTime", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("EndTime", ::cEndTime, ::cEndTime , "string", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("ExportedFlag", ::lExportedFlag, ::lExportedFlag , "boolean", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("GrossAmount", ::nGrossAmount, ::nGrossAmount , "decimal", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("ID", ::nID, ::nID , "long", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("InitialIssuanceDate", ::cInitialIssuanceDate, ::cInitialIssuanceDate , "dateTime", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("Items", ::oWSItems, ::oWSItems , "ArrayOfInvoiceItemDTO", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("MovDate", ::cMovDate, ::cMovDate , "dateTime", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("NetAmount", ::nNetAmount, ::nNetAmount , "decimal", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("OperatorID", ::nOperatorID, ::nOperatorID , "int", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("POSNumber", ::nPOSNumber, ::nPOSNumber , "int", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("SalesmanID", ::nSalesmanID, ::nSalesmanID , "int", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("StartTime", ::cStartTime, ::cStartTime , "string", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("StoreCode", ::nStoreCode, ::nStoreCode , "int", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("Tender", ::oWSTender, ::oWSTender , "ArrayOfTenderDTO", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
Return cSoap

// WSDL Data Structure StatusImportDTO

WSSTRUCT ImportService_StatusImportDTO
	WSDATA   cDescription              AS string OPTIONAL
	WSDATA   cErrorMessage             AS string OPTIONAL
	WSDATA   nStatus                   AS int OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT ImportService_StatusImportDTO
	::Init()
Return Self

WSMETHOD INIT WSCLIENT ImportService_StatusImportDTO
Return

WSMETHOD CLONE WSCLIENT ImportService_StatusImportDTO
	Local oClone := ImportService_StatusImportDTO():NEW()
	oClone:cDescription         := ::cDescription
	oClone:cErrorMessage        := ::cErrorMessage
	oClone:nStatus              := ::nStatus
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT ImportService_StatusImportDTO
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cDescription       :=  WSAdvValue( oResponse,"_DESCRIPTION","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cErrorMessage      :=  WSAdvValue( oResponse,"_ERRORMESSAGE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::nStatus            :=  WSAdvValue( oResponse,"_STATUS","int",NIL,NIL,NIL,"N",NIL,NIL) 
Return

// WSDL Data Structure ZReadDTO

WSSTRUCT ImportService_ZReadDTO
	WSDATA   nCOO                      AS int OPTIONAL
	WSDATA   nCRO                      AS int OPTIONAL
	WSDATA   nCRZ                      AS int OPTIONAL
	WSDATA   nCancelledAmount          AS decimal OPTIONAL
	WSDATA   cDate                     AS dateTime OPTIONAL
	WSDATA   nDiscountAmount           AS decimal OPTIONAL
	WSDATA   nFinalGT                  AS decimal OPTIONAL
	WSDATA   nGrossAmount              AS decimal OPTIONAL
	WSDATA   nID                       AS int OPTIONAL
	WSDATA   nInitialGT                AS decimal OPTIONAL
	WSDATA   cMovDate                  AS dateTime OPTIONAL
	WSDATA   nPOSNumber                AS int OPTIONAL
	WSDATA   nStoreCode                AS int OPTIONAL
	WSDATA   oWSTaxes                  AS ImportService_ArrayOfZReadTaxDTO OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT ImportService_ZReadDTO
	::Init()
Return Self

WSMETHOD INIT WSCLIENT ImportService_ZReadDTO
Return

WSMETHOD CLONE WSCLIENT ImportService_ZReadDTO
	Local oClone := ImportService_ZReadDTO():NEW()
	oClone:nCOO                 := ::nCOO
	oClone:nCRO                 := ::nCRO
	oClone:nCRZ                 := ::nCRZ
	oClone:nCancelledAmount     := ::nCancelledAmount
	oClone:cDate                := ::cDate
	oClone:nDiscountAmount      := ::nDiscountAmount
	oClone:nFinalGT             := ::nFinalGT
	oClone:nGrossAmount         := ::nGrossAmount
	oClone:nID                  := ::nID
	oClone:nInitialGT           := ::nInitialGT
	oClone:cMovDate             := ::cMovDate
	oClone:nPOSNumber           := ::nPOSNumber
	oClone:nStoreCode           := ::nStoreCode
	oClone:oWSTaxes             := IIF(::oWSTaxes = NIL , NIL , ::oWSTaxes:Clone() )
Return oClone

WSMETHOD SOAPSEND WSCLIENT ImportService_ZReadDTO
	Local cSoap := ""
	cSoap += WSSoapValue("COO", ::nCOO, ::nCOO , "int", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("CRO", ::nCRO, ::nCRO , "int", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("CRZ", ::nCRZ, ::nCRZ , "int", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("CancelledAmount", ::nCancelledAmount, ::nCancelledAmount , "decimal", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("Date", ::cDate, ::cDate , "dateTime", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("DiscountAmount", ::nDiscountAmount, ::nDiscountAmount , "decimal", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("FinalGT", ::nFinalGT, ::nFinalGT , "decimal", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("GrossAmount", ::nGrossAmount, ::nGrossAmount , "decimal", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("ID", ::nID, ::nID , "int", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("InitialGT", ::nInitialGT, ::nInitialGT , "decimal", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("MovDate", ::cMovDate, ::cMovDate , "dateTime", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("POSNumber", ::nPOSNumber, ::nPOSNumber , "int", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("StoreCode", ::nStoreCode, ::nStoreCode , "int", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("Taxes", ::oWSTaxes, ::oWSTaxes , "ArrayOfZReadTaxDTO", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
Return cSoap

// WSDL Data Structure LiftDTO

WSSTRUCT ImportService_LiftDTO
	WSDATA   nAmount                   AS decimal OPTIONAL
	WSDATA   nCOO                      AS int OPTIONAL
	WSDATA   cDate                     AS dateTime OPTIONAL
	WSDATA   lExportedFlag             AS boolean OPTIONAL
	WSDATA   nGNF                      AS int OPTIONAL
	WSDATA   cMovDate                  AS dateTime OPTIONAL
	WSDATA   nOperatorId               AS int OPTIONAL
	WSDATA   nPOSNumber                AS int OPTIONAL
	WSDATA   nStoreCode                AS int OPTIONAL
	WSDATA   cTenderCode               AS string OPTIONAL
	WSDATA   cTenderDescription        AS string OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT ImportService_LiftDTO
	::Init()
Return Self

WSMETHOD INIT WSCLIENT ImportService_LiftDTO
Return

WSMETHOD CLONE WSCLIENT ImportService_LiftDTO
	Local oClone := ImportService_LiftDTO():NEW()
	oClone:nAmount              := ::nAmount
	oClone:nCOO                 := ::nCOO
	oClone:cDate                := ::cDate
	oClone:lExportedFlag        := ::lExportedFlag
	oClone:nGNF                 := ::nGNF
	oClone:cMovDate             := ::cMovDate
	oClone:nOperatorId          := ::nOperatorId
	oClone:nPOSNumber           := ::nPOSNumber
	oClone:nStoreCode           := ::nStoreCode
	oClone:cTenderCode          := ::cTenderCode
	oClone:cTenderDescription   := ::cTenderDescription
Return oClone

WSMETHOD SOAPSEND WSCLIENT ImportService_LiftDTO
	Local cSoap := ""
	cSoap += WSSoapValue("Amount", ::nAmount, ::nAmount , "decimal", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("COO", ::nCOO, ::nCOO , "int", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("Date", ::cDate, ::cDate , "dateTime", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("ExportedFlag", ::lExportedFlag, ::lExportedFlag , "boolean", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("GNF", ::nGNF, ::nGNF , "int", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("MovDate", ::cMovDate, ::cMovDate , "dateTime", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("OperatorId", ::nOperatorId, ::nOperatorId , "int", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("POSNumber", ::nPOSNumber, ::nPOSNumber , "int", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("StoreCode", ::nStoreCode, ::nStoreCode , "int", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("TenderCode", ::cTenderCode, ::cTenderCode , "string", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("TenderDescription", ::cTenderDescription, ::cTenderDescription , "string", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
Return cSoap

// WSDL Data Structure ServiceDTO

WSSTRUCT ImportService_ServiceDTO
	WSDATA   nAmount                   AS decimal OPTIONAL
	WSDATA   nCOO                      AS int OPTIONAL
	WSDATA   cCPFCNPJCustomer          AS string OPTIONAL
	WSDATA   lCancelledFlag            AS boolean OPTIONAL
	WSDATA   nChange                   AS decimal OPTIONAL
	WSDATA   cCustomerAddress          AS string OPTIONAL
	WSDATA   cCustomerName             AS string OPTIONAL
	WSDATA   cDate                     AS dateTime OPTIONAL
	WSDATA   nDiscountAmount           AS decimal OPTIONAL
	WSDATA   cMovDate                  AS dateTime OPTIONAL
	WSDATA   nOperatorId               AS int OPTIONAL
	WSDATA   nPOSNumber                AS int OPTIONAL
	WSDATA   nStoreCode                AS int OPTIONAL
	WSDATA   cType                     AS string OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT ImportService_ServiceDTO
	::Init()
Return Self

WSMETHOD INIT WSCLIENT ImportService_ServiceDTO
Return

WSMETHOD CLONE WSCLIENT ImportService_ServiceDTO
	Local oClone := ImportService_ServiceDTO():NEW()
	oClone:nAmount              := ::nAmount
	oClone:nCOO                 := ::nCOO
	oClone:cCPFCNPJCustomer     := ::cCPFCNPJCustomer
	oClone:lCancelledFlag       := ::lCancelledFlag
	oClone:nChange              := ::nChange
	oClone:cCustomerAddress     := ::cCustomerAddress
	oClone:cCustomerName        := ::cCustomerName
	oClone:cDate                := ::cDate
	oClone:nDiscountAmount      := ::nDiscountAmount
	oClone:cMovDate             := ::cMovDate
	oClone:nOperatorId          := ::nOperatorId
	oClone:nPOSNumber           := ::nPOSNumber
	oClone:nStoreCode           := ::nStoreCode
	oClone:cType                := ::cType
Return oClone

WSMETHOD SOAPSEND WSCLIENT ImportService_ServiceDTO
	Local cSoap := ""
	cSoap += WSSoapValue("Amount", ::nAmount, ::nAmount , "decimal", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("COO", ::nCOO, ::nCOO , "int", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("CPFCNPJCustomer", ::cCPFCNPJCustomer, ::cCPFCNPJCustomer , "string", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("CancelledFlag", ::lCancelledFlag, ::lCancelledFlag , "boolean", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("Change", ::nChange, ::nChange , "decimal", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("CustomerAddress", ::cCustomerAddress, ::cCustomerAddress , "string", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("CustomerName", ::cCustomerName, ::cCustomerName , "string", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("Date", ::cDate, ::cDate , "dateTime", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("DiscountAmount", ::nDiscountAmount, ::nDiscountAmount , "decimal", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("MovDate", ::cMovDate, ::cMovDate , "dateTime", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("OperatorId", ::nOperatorId, ::nOperatorId , "int", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("POSNumber", ::nPOSNumber, ::nPOSNumber , "int", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("StoreCode", ::nStoreCode, ::nStoreCode , "int", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("Type", ::cType, ::cType , "string", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
Return cSoap

// WSDL Data Structure SupplyDTO

WSSTRUCT ImportService_SupplyDTO
	WSDATA   nAmount                   AS decimal OPTIONAL
	WSDATA   nCOO                      AS int OPTIONAL
	WSDATA   cDate                     AS dateTime OPTIONAL
	WSDATA   lExportedFlag             AS boolean OPTIONAL
	WSDATA   cMovDate                  AS dateTime OPTIONAL
	WSDATA   nOperatorId               AS int OPTIONAL
	WSDATA   nPOSNumber                AS int OPTIONAL
	WSDATA   nStoreCode                AS int OPTIONAL
	WSDATA   nSupervisorCode           AS int OPTIONAL
	WSDATA   cTenderCode               AS string OPTIONAL
	WSDATA   cTenderDescription        AS string OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT ImportService_SupplyDTO
	::Init()
Return Self

WSMETHOD INIT WSCLIENT ImportService_SupplyDTO
Return

WSMETHOD CLONE WSCLIENT ImportService_SupplyDTO
	Local oClone := ImportService_SupplyDTO():NEW()
	oClone:nAmount              := ::nAmount
	oClone:nCOO                 := ::nCOO
	oClone:cDate                := ::cDate
	oClone:lExportedFlag        := ::lExportedFlag
	oClone:cMovDate             := ::cMovDate
	oClone:nOperatorId          := ::nOperatorId
	oClone:nPOSNumber           := ::nPOSNumber
	oClone:nStoreCode           := ::nStoreCode
	oClone:nSupervisorCode      := ::nSupervisorCode
	oClone:cTenderCode          := ::cTenderCode
	oClone:cTenderDescription   := ::cTenderDescription
Return oClone

WSMETHOD SOAPSEND WSCLIENT ImportService_SupplyDTO
	Local cSoap := ""
	cSoap += WSSoapValue("Amount", ::nAmount, ::nAmount , "decimal", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("COO", ::nCOO, ::nCOO , "int", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("Date", ::cDate, ::cDate , "dateTime", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("ExportedFlag", ::lExportedFlag, ::lExportedFlag , "boolean", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("MovDate", ::cMovDate, ::cMovDate , "dateTime", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("OperatorId", ::nOperatorId, ::nOperatorId , "int", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("POSNumber", ::nPOSNumber, ::nPOSNumber , "int", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("StoreCode", ::nStoreCode, ::nStoreCode , "int", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("SupervisorCode", ::nSupervisorCode, ::nSupervisorCode , "int", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("TenderCode", ::cTenderCode, ::cTenderCode , "string", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("TenderDescription", ::cTenderDescription, ::cTenderDescription , "string", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
Return cSoap

// WSDL Data Structure ArrayOfInvoiceItemDTO

WSSTRUCT ImportService_ArrayOfInvoiceItemDTO
	WSDATA   oWSInvoiceItemDTO         AS ImportService_InvoiceItemDTO OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT ImportService_ArrayOfInvoiceItemDTO
	::Init()
Return Self

WSMETHOD INIT WSCLIENT ImportService_ArrayOfInvoiceItemDTO
	::oWSInvoiceItemDTO    := {} // Array Of  ImportService_INVOICEITEMDTO():New()
Return

WSMETHOD CLONE WSCLIENT ImportService_ArrayOfInvoiceItemDTO
	Local oClone := ImportService_ArrayOfInvoiceItemDTO():NEW()
	oClone:oWSInvoiceItemDTO := NIL
	If ::oWSInvoiceItemDTO <> NIL 
		oClone:oWSInvoiceItemDTO := {}
		aEval( ::oWSInvoiceItemDTO , { |x| aadd( oClone:oWSInvoiceItemDTO , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPSEND WSCLIENT ImportService_ArrayOfInvoiceItemDTO
	Local cSoap := ""
	aEval( ::oWSInvoiceItemDTO , {|x| cSoap := cSoap  +  WSSoapValue("InvoiceItemDTO", x , x , "InvoiceItemDTO", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.)  } ) 
Return cSoap

// WSDL Data Structure ArrayOfTenderDTO

WSSTRUCT ImportService_ArrayOfTenderDTO
	WSDATA   oWSTenderDTO              AS ImportService_TenderDTO OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT ImportService_ArrayOfTenderDTO
	::Init()
Return Self

WSMETHOD INIT WSCLIENT ImportService_ArrayOfTenderDTO
	::oWSTenderDTO         := {} // Array Of  ImportService_TENDERDTO():New()
Return

WSMETHOD CLONE WSCLIENT ImportService_ArrayOfTenderDTO
	Local oClone := ImportService_ArrayOfTenderDTO():NEW()
	oClone:oWSTenderDTO := NIL
	If ::oWSTenderDTO <> NIL 
		oClone:oWSTenderDTO := {}
		aEval( ::oWSTenderDTO , { |x| aadd( oClone:oWSTenderDTO , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPSEND WSCLIENT ImportService_ArrayOfTenderDTO
	Local cSoap := ""
	aEval( ::oWSTenderDTO , {|x| cSoap := cSoap  +  WSSoapValue("TenderDTO", x , x , "TenderDTO", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.)  } ) 
Return cSoap

// WSDL Data Structure ArrayOfZReadTaxDTO

WSSTRUCT ImportService_ArrayOfZReadTaxDTO
	WSDATA   oWSZReadTaxDTO            AS ImportService_ZReadTaxDTO OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT ImportService_ArrayOfZReadTaxDTO
	::Init()
Return Self

WSMETHOD INIT WSCLIENT ImportService_ArrayOfZReadTaxDTO
	::oWSZReadTaxDTO       := {} // Array Of  ImportService_ZREADTAXDTO():New()
Return

WSMETHOD CLONE WSCLIENT ImportService_ArrayOfZReadTaxDTO
	Local oClone := ImportService_ArrayOfZReadTaxDTO():NEW()
	oClone:oWSZReadTaxDTO := NIL
	If ::oWSZReadTaxDTO <> NIL 
		oClone:oWSZReadTaxDTO := {}
		aEval( ::oWSZReadTaxDTO , { |x| aadd( oClone:oWSZReadTaxDTO , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPSEND WSCLIENT ImportService_ArrayOfZReadTaxDTO
	Local cSoap := ""
	aEval( ::oWSZReadTaxDTO , {|x| cSoap := cSoap  +  WSSoapValue("ZReadTaxDTO", x , x , "ZReadTaxDTO", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.)  } ) 
Return cSoap

// WSDL Data Structure InvoiceItemDTO

WSSTRUCT ImportService_InvoiceItemDTO
	WSDATA   nAdditionAmount           AS decimal OPTIONAL
	WSDATA   nAutomationCode           AS long OPTIONAL
	WSDATA   nAutomationDigit          AS int OPTIONAL
	WSDATA   nCancelledAmount          AS decimal OPTIONAL
	WSDATA   lCancelledFlag            AS boolean OPTIONAL
	WSDATA   nCancelledQuantity        AS decimal OPTIONAL
	WSDATA   cDate                     AS dateTime OPTIONAL
	WSDATA   cDescription              AS string OPTIONAL
	WSDATA   nDigitID                  AS int OPTIONAL
	WSDATA   nDiscountAmount           AS decimal OPTIONAL
	WSDATA   nID                       AS int OPTIONAL
	WSDATA   cMeasureUnit              AS string OPTIONAL
	WSDATA   nPackQuantity             AS int OPTIONAL
	WSDATA   nQuantity                 AS decimal OPTIONAL
	WSDATA   nSeq                      AS int OPTIONAL
	WSDATA   nTaxAmount                AS decimal OPTIONAL
	WSDATA   cTaxCode                  AS string OPTIONAL
	WSDATA   nTaxPerc                  AS decimal OPTIONAL
	WSDATA   cTaxType                  AS string OPTIONAL
	WSDATA   cTime                     AS string OPTIONAL
	WSDATA   nTotalAmount              AS decimal OPTIONAL
	WSDATA   nUnitPrice                AS decimal OPTIONAL
	WSDATA   nValueTaxLaw              AS decimal OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT ImportService_InvoiceItemDTO
	::Init()
Return Self

WSMETHOD INIT WSCLIENT ImportService_InvoiceItemDTO
Return

WSMETHOD CLONE WSCLIENT ImportService_InvoiceItemDTO
	Local oClone := ImportService_InvoiceItemDTO():NEW()
	oClone:nAdditionAmount      := ::nAdditionAmount
	oClone:nAutomationCode      := ::nAutomationCode
	oClone:nAutomationDigit     := ::nAutomationDigit
	oClone:nCancelledAmount     := ::nCancelledAmount
	oClone:lCancelledFlag       := ::lCancelledFlag
	oClone:nCancelledQuantity   := ::nCancelledQuantity
	oClone:cDate                := ::cDate
	oClone:cDescription         := ::cDescription
	oClone:nDigitID             := ::nDigitID
	oClone:nDiscountAmount      := ::nDiscountAmount
	oClone:nID                  := ::nID
	oClone:cMeasureUnit         := ::cMeasureUnit
	oClone:nPackQuantity        := ::nPackQuantity
	oClone:nQuantity            := ::nQuantity
	oClone:nSeq                 := ::nSeq
	oClone:nTaxAmount           := ::nTaxAmount
	oClone:cTaxCode             := ::cTaxCode
	oClone:nTaxPerc             := ::nTaxPerc
	oClone:cTaxType             := ::cTaxType
	oClone:cTime                := ::cTime
	oClone:nTotalAmount         := ::nTotalAmount
	oClone:nUnitPrice           := ::nUnitPrice
	oClone:nValueTaxLaw         := ::nValueTaxLaw
Return oClone

WSMETHOD SOAPSEND WSCLIENT ImportService_InvoiceItemDTO
	Local cSoap := ""
	cSoap += WSSoapValue("AdditionAmount", ::nAdditionAmount, ::nAdditionAmount , "decimal", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("AutomationCode", ::nAutomationCode, ::nAutomationCode , "long", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("AutomationDigit", ::nAutomationDigit, ::nAutomationDigit , "int", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("CancelledAmount", ::nCancelledAmount, ::nCancelledAmount , "decimal", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("CancelledFlag", ::lCancelledFlag, ::lCancelledFlag , "boolean", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("CancelledQuantity", ::nCancelledQuantity, ::nCancelledQuantity , "decimal", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("Date", ::cDate, ::cDate , "dateTime", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("Description", ::cDescription, ::cDescription , "string", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("DigitID", ::nDigitID, ::nDigitID , "int", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("DiscountAmount", ::nDiscountAmount, ::nDiscountAmount , "decimal", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("ID", ::nID, ::nID , "int", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("MeasureUnit", ::cMeasureUnit, ::cMeasureUnit , "string", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("PackQuantity", ::nPackQuantity, ::nPackQuantity , "int", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("Quantity", ::nQuantity, ::nQuantity , "decimal", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("Seq", ::nSeq, ::nSeq , "int", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("TaxAmount", ::nTaxAmount, ::nTaxAmount , "decimal", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("TaxCode", ::cTaxCode, ::cTaxCode , "string", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("TaxPerc", ::nTaxPerc, ::nTaxPerc , "decimal", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("TaxType", ::cTaxType, ::cTaxType , "string", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("Time", ::cTime, ::cTime , "string", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("TotalAmount", ::nTotalAmount, ::nTotalAmount , "decimal", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("UnitPrice", ::nUnitPrice, ::nUnitPrice , "decimal", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("ValueTaxLaw", ::nValueTaxLaw, ::nValueTaxLaw , "decimal", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
Return cSoap

// WSDL Data Structure TenderDTO

WSSTRUCT ImportService_TenderDTO
	WSDATA   nAmount                   AS decimal OPTIONAL
	WSDATA   nBINCode                  AS long OPTIONAL
	WSDATA   nBandeiraCode             AS int OPTIONAL
	WSDATA   lCancelledFlag            AS boolean OPTIONAL
	WSDATA   nCardType                 AS int OPTIONAL
	WSDATA   nChange                   AS decimal OPTIONAL
	WSDATA   cCode                     AS string OPTIONAL
	WSDATA   nCompanyCode              AS long OPTIONAL
	WSDATA   cDate                     AS dateTime OPTIONAL
	WSDATA   cDescription              AS string OPTIONAL
	WSDATA   nGNF                      AS decimal OPTIONAL
	WSDATA   nID                       AS int OPTIONAL
	WSDATA   nNSUCode                  AS long OPTIONAL
	WSDATA   nNetworkCode              AS int OPTIONAL
	WSDATA   nSeq                      AS int OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT ImportService_TenderDTO
	::Init()
Return Self

WSMETHOD INIT WSCLIENT ImportService_TenderDTO
Return

WSMETHOD CLONE WSCLIENT ImportService_TenderDTO
	Local oClone := ImportService_TenderDTO():NEW()
	oClone:nAmount              := ::nAmount
	oClone:nBINCode             := ::nBINCode
	oClone:nBandeiraCode        := ::nBandeiraCode
	oClone:lCancelledFlag       := ::lCancelledFlag
	oClone:nCardType            := ::nCardType
	oClone:nChange              := ::nChange
	oClone:cCode                := ::cCode
	oClone:nCompanyCode         := ::nCompanyCode
	oClone:cDate                := ::cDate
	oClone:cDescription         := ::cDescription
	oClone:nGNF                 := ::nGNF
	oClone:nID                  := ::nID
	oClone:nNSUCode             := ::nNSUCode
	oClone:nNetworkCode         := ::nNetworkCode
	oClone:nSeq                 := ::nSeq
Return oClone

WSMETHOD SOAPSEND WSCLIENT ImportService_TenderDTO
	Local cSoap := ""
	cSoap += WSSoapValue("Amount", ::nAmount, ::nAmount , "decimal", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("BINCode", ::nBINCode, ::nBINCode , "long", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("BandeiraCode", ::nBandeiraCode, ::nBandeiraCode , "int", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("CancelledFlag", ::lCancelledFlag, ::lCancelledFlag , "boolean", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("CardType", ::nCardType, ::nCardType , "int", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("Change", ::nChange, ::nChange , "decimal", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("Code", ::cCode, ::cCode , "string", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("CompanyCode", ::nCompanyCode, ::nCompanyCode , "long", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("Date", ::cDate, ::cDate , "dateTime", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("Description", ::cDescription, ::cDescription , "string", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("GNF", ::nGNF, ::nGNF , "decimal", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("ID", ::nID, ::nID , "int", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("NSUCode", ::nNSUCode, ::nNSUCode , "long", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("NetworkCode", ::nNetworkCode, ::nNetworkCode , "int", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("Seq", ::nSeq, ::nSeq , "int", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
Return cSoap

// WSDL Data Structure ZReadTaxDTO

WSSTRUCT ImportService_ZReadTaxDTO
	WSDATA   nAmount                   AS decimal OPTIONAL
	WSDATA   nBaseCalc                 AS decimal OPTIONAL
	WSDATA   nCode                     AS int OPTIONAL
	WSDATA   nID                       AS int OPTIONAL
	WSDATA   nPercentage               AS decimal OPTIONAL
	WSDATA   cType                     AS string OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT ImportService_ZReadTaxDTO
	::Init()
Return Self

WSMETHOD INIT WSCLIENT ImportService_ZReadTaxDTO
Return

WSMETHOD CLONE WSCLIENT ImportService_ZReadTaxDTO
	Local oClone := ImportService_ZReadTaxDTO():NEW()
	oClone:nAmount              := ::nAmount
	oClone:nBaseCalc            := ::nBaseCalc
	oClone:nCode                := ::nCode
	oClone:nID                  := ::nID
	oClone:nPercentage          := ::nPercentage
	oClone:cType                := ::cType
Return oClone

WSMETHOD SOAPSEND WSCLIENT ImportService_ZReadTaxDTO
	Local cSoap := ""
	cSoap += WSSoapValue("Amount", ::nAmount, ::nAmount , "decimal", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("BaseCalc", ::nBaseCalc, ::nBaseCalc , "decimal", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("Code", ::nCode, ::nCode , "int", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("ID", ::nID, ::nID , "int", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("Percentage", ::nPercentage, ::nPercentage , "decimal", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
	cSoap += WSSoapValue("Type", ::cType, ::cType , "string", .F. , .F., 0 , "http://schemas.datacontract.org/2004/07/RMS.WS.Import.DataTypes", .F.) 
Return cSoap


