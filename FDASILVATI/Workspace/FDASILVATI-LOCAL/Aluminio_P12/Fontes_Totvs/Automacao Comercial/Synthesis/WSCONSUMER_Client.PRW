#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    http://172.16.36.114:8101/ws/WSCONSUMER.apw?WSDL
Generado en        05/12/14 10:05:34
Observaciones      Codigo Fuente generado por ADVPL WSDL Client 1.120703
                 Modificaciones en este archivo pueden causar funcionamiento incorrecto
                 y se perderan en caso de que se genere nuevamente el codigo fuente.
=============================================================================== */

User Function _PEAKYSU ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSWSCONSUMER
------------------------------------------------------------------------------- */

WSCLIENT WSWSCONSUMER

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD LISTCUSTOMER
	WSMETHOD SENDCUSTOMER
	WSMETHOD UPDCUSTOMER

	WSDATA   _URL                      AS String
	WSDATA   _HEADOUT                  AS Array of String
	WSDATA   _COOKIES                  AS Array of String
	WSDATA   oWSLISTCUSTOMER           AS WSCONSUMER_STLTCUSTOMER
	WSDATA   oWSLISTCUSTOMERRESULT     AS WSCONSUMER_STLTCRET
	WSDATA   oWSCUSTOMER               AS WSCONSUMER_STCUSTOMER
	WSDATA   oWSSENDCUSTOMERRESULT     AS WSCONSUMER_STSCRET
	WSDATA   oWSUPDCUSTOMERRESULT      AS WSCONSUMER_STSCRET

	// Estruturas mantidas por compatibilidade - NÃO USAR
	WSDATA   oWSSTLTCUSTOMER           AS WSCONSUMER_STLTCUSTOMER
	WSDATA   oWSSTCUSTOMER             AS WSCONSUMER_STCUSTOMER

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSWSCONSUMER
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.120420A-20120726] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSWSCONSUMER
	::oWSLISTCUSTOMER    := WSCONSUMER_STLTCUSTOMER():New()
	::oWSLISTCUSTOMERRESULT := WSCONSUMER_STLTCRET():New()
	::oWSCUSTOMER        := WSCONSUMER_STCUSTOMER():New()
	::oWSSENDCUSTOMERRESULT := WSCONSUMER_STSCRET():New()
	::oWSUPDCUSTOMERRESULT := WSCONSUMER_STSCRET():New()

	// Estruturas mantidas por compatibilidade - NÃO USAR
	::oWSSTLTCUSTOMER    := ::oWSLISTCUSTOMER
	::oWSSTCUSTOMER      := ::oWSCUSTOMER
Return

WSMETHOD RESET WSCLIENT WSWSCONSUMER
	::oWSLISTCUSTOMER    := NIL 
	::oWSLISTCUSTOMERRESULT := NIL 
	::oWSCUSTOMER        := NIL 
	::oWSSENDCUSTOMERRESULT := NIL 
	::oWSUPDCUSTOMERRESULT := NIL 

	// Estruturas mantidas por compatibilidade - NÃO USAR
	::oWSSTLTCUSTOMER    := NIL
	::oWSSTCUSTOMER      := NIL
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSWSCONSUMER
Local oClone := WSWSCONSUMER():New()
	oClone:_URL          := ::_URL 
	oClone:oWSLISTCUSTOMER :=  IIF(::oWSLISTCUSTOMER = NIL , NIL ,::oWSLISTCUSTOMER:Clone() )
	oClone:oWSLISTCUSTOMERRESULT :=  IIF(::oWSLISTCUSTOMERRESULT = NIL , NIL ,::oWSLISTCUSTOMERRESULT:Clone() )
	oClone:oWSCUSTOMER   :=  IIF(::oWSCUSTOMER = NIL , NIL ,::oWSCUSTOMER:Clone() )
	oClone:oWSSENDCUSTOMERRESULT :=  IIF(::oWSSENDCUSTOMERRESULT = NIL , NIL ,::oWSSENDCUSTOMERRESULT:Clone() )
	oClone:oWSUPDCUSTOMERRESULT :=  IIF(::oWSUPDCUSTOMERRESULT = NIL , NIL ,::oWSUPDCUSTOMERRESULT:Clone() )

	// Estruturas mantidas por compatibilidade - NÃO USAR
	oClone:oWSSTLTCUSTOMER := oClone:oWSLISTCUSTOMER
	oClone:oWSSTCUSTOMER := oClone:oWSCUSTOMER
Return oClone

// WSDL Method LISTCUSTOMER of Service WSWSCONSUMER

WSMETHOD LISTCUSTOMER WSSEND oWSLISTCUSTOMER WSRECEIVE oWSLISTCUSTOMERRESULT WSCLIENT WSWSCONSUMER
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<LISTCUSTOMER xmlns="http://172.16.36.114:8101/">'
cSoap += WSSoapValue("LISTCUSTOMER", ::oWSLISTCUSTOMER, oWSLISTCUSTOMER , "STLTCUSTOMER", .T. , .F., 0 , NIL, .F.) 
cSoap += "</LISTCUSTOMER>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://172.16.36.114:8101/LISTCUSTOMER",; 
	"DOCUMENT","http://172.16.36.114:8101/",,"1.031217",; 
	"http://172.16.36.114:8101/ws/WSCONSUMER.apw")

::Init()
::oWSLISTCUSTOMERRESULT:SoapRecv( WSAdvValue( oXmlRet,"_LISTCUSTOMERRESPONSE:_LISTCUSTOMERRESULT","STLTCRET",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method SENDCUSTOMER of Service WSWSCONSUMER

WSMETHOD SENDCUSTOMER WSSEND oWSCUSTOMER WSRECEIVE oWSSENDCUSTOMERRESULT WSCLIENT WSWSCONSUMER
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<SENDCUSTOMER xmlns="http://172.16.36.114:8101/">'
cSoap += WSSoapValue("CUSTOMER", ::oWSCUSTOMER, oWSCUSTOMER , "STCUSTOMER", .T. , .F., 0 , NIL, .F.) 
cSoap += "</SENDCUSTOMER>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://172.16.36.114:8101/SENDCUSTOMER",; 
	"DOCUMENT","http://172.16.36.114:8101/",,"1.031217",; 
	"http://172.16.36.114:8101/ws/WSCONSUMER.apw")

::Init()
::oWSSENDCUSTOMERRESULT:SoapRecv( WSAdvValue( oXmlRet,"_SENDCUSTOMERRESPONSE:_SENDCUSTOMERRESULT","STSCRET",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method UPDCUSTOMER of Service WSWSCONSUMER

WSMETHOD UPDCUSTOMER WSSEND oWSCUSTOMER WSRECEIVE oWSUPDCUSTOMERRESULT WSCLIENT WSWSCONSUMER
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<UPDCUSTOMER xmlns="http://172.16.36.114:8101/">'
cSoap += WSSoapValue("CUSTOMER", ::oWSCUSTOMER, oWSCUSTOMER , "STCUSTOMER", .T. , .F., 0 , NIL, .F.) 
cSoap += "</UPDCUSTOMER>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://172.16.36.114:8101/UPDCUSTOMER",; 
	"DOCUMENT","http://172.16.36.114:8101/",,"1.031217",; 
	"http://172.16.36.114:8101/ws/WSCONSUMER.apw")

::Init()
::oWSUPDCUSTOMERRESULT:SoapRecv( WSAdvValue( oXmlRet,"_UPDCUSTOMERRESPONSE:_UPDCUSTOMERRESULT","STSCRET",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.


// WSDL Data Structure STLTCUSTOMER

WSSTRUCT WSCONSUMER_STLTCUSTOMER
	WSDATA   cID_BRANCH                AS string
	WSDATA   cID_CUSTOMER              AS string
	WSDATA   cID_RETAIL_STORE          AS string
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSCONSUMER_STLTCUSTOMER
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSCONSUMER_STLTCUSTOMER
Return

WSMETHOD CLONE WSCLIENT WSCONSUMER_STLTCUSTOMER
	Local oClone := WSCONSUMER_STLTCUSTOMER():NEW()
	oClone:cID_BRANCH           := ::cID_BRANCH
	oClone:cID_CUSTOMER         := ::cID_CUSTOMER
	oClone:cID_RETAIL_STORE     := ::cID_RETAIL_STORE
Return oClone

WSMETHOD SOAPSEND WSCLIENT WSCONSUMER_STLTCUSTOMER
	Local cSoap := ""
	cSoap += WSSoapValue("ID_BRANCH", ::cID_BRANCH, ::cID_BRANCH , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("ID_CUSTOMER", ::cID_CUSTOMER, ::cID_CUSTOMER , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("ID_RETAIL_STORE", ::cID_RETAIL_STORE, ::cID_RETAIL_STORE , "string", .T. , .F., 0 , NIL, .F.) 
Return cSoap

// WSDL Data Structure STLTCRET

WSSTRUCT WSCONSUMER_STLTCRET
	WSDATA   oWSCUSTOMER               AS WSCONSUMER_STCUSTOMER OPTIONAL
	WSDATA   oWSSTATUS                 AS WSCONSUMER_STSCRET
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSCONSUMER_STLTCRET
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSCONSUMER_STLTCRET
Return

WSMETHOD CLONE WSCLIENT WSCONSUMER_STLTCRET
	Local oClone := WSCONSUMER_STLTCRET():NEW()
	oClone:oWSCUSTOMER          := IIF(::oWSCUSTOMER = NIL , NIL , ::oWSCUSTOMER:Clone() )
	oClone:oWSSTATUS            := IIF(::oWSSTATUS = NIL , NIL , ::oWSSTATUS:Clone() )
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSCONSUMER_STLTCRET
	Local oNode1
	Local oNode2
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNode1 :=  WSAdvValue( oResponse,"_CUSTOMER","STCUSTOMER",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode1 != NIL
		::oWSCUSTOMER := WSCONSUMER_STCUSTOMER():New()
		::oWSCUSTOMER:SoapRecv(oNode1)
	EndIf
	oNode2 :=  WSAdvValue( oResponse,"_STATUS","STSCRET",NIL,"Property oWSSTATUS as s0:STSCRET on SOAP Response not found.",NIL,"O",NIL,NIL) 
	If oNode2 != NIL
		::oWSSTATUS := WSCONSUMER_STSCRET():New()
		::oWSSTATUS:SoapRecv(oNode2)
	EndIf
Return

// WSDL Data Structure STCUSTOMER

WSSTRUCT WSCONSUMER_STCUSTOMER
	WSDATA   cADDRESS_CUSTOMER         AS string
	WSDATA   cAGENTE_IVA               AS string OPTIONAL
	WSDATA   dBIRTH_DATE               AS date OPTIONAL
	WSDATA   cCGC_CUSTOMER             AS string OPTIONAL
	WSDATA   cCITY_CUSTOMER            AS string
	WSDATA   cCOMPLEMENTE_ADDRESS      AS string
	WSDATA   cCORPORATE_NAME           AS string
	WSDATA   cCOUNTRY_CUSTOMER         AS string OPTIONAL
	WSDATA   cCUSTOMER_CONTACT         AS string OPTIONAL
	WSDATA   cCUSTOMER_PERSON          AS string
	WSDATA   cCUSTOMER_TYPE            AS string OPTIONAL
	WSDATA   cDDD_PHONE                AS string OPTIONAL
	WSDATA   cDDI_PHONE                AS string OPTIONAL
	WSDATA   cDISTRICT_CUSTOMER        AS string OPTIONAL
	WSDATA   cEMAIL_CUSTOMER           AS string OPTIONAL
	WSDATA   cENTRANCE_NUMBER          AS string OPTIONAL
	WSDATA   cFAX_CUSTOMER             AS string OPTIONAL
	WSDATA   dFINLATTCHMDT             AS date OPTIONAL
	WSDATA   dFINLDED                  AS date OPTIONAL
	WSDATA   cFOREIGN_ID               AS string OPTIONAL
	WSDATA   cHOMEPAGE_CUSTOMER        AS string OPTIONAL
	WSDATA   cIB                       AS string OPTIONAL
	WSDATA   cID_BRANCH                AS string
	WSDATA   cID_CUSTOMER              AS string
	WSDATA   cID_RETAIL_STORE          AS string
	WSDATA   dINITATTCHMDT             AS date OPTIONAL
	WSDATA   dINITDED                  AS date OPTIONAL
	WSDATA   nINS_TAX                  AS float OPTIONAL
	WSDATA   cIVA                      AS string OPTIONAL
	WSDATA   cN_BRUTOS                 AS string OPTIONAL
	WSDATA   cNAME_CUSTOMER            AS string
	WSDATA   cPECENT_TAX_RET           AS string OPTIONAL
	WSDATA   cPHONE_CUSTOMER           AS string OPTIONAL
	WSDATA   cRET_IG                   AS string OPTIONAL
	WSDATA   cRG_1415                  AS string OPTIONAL
	WSDATA   cSTATE_CUSTOMER           AS string
	WSDATA   cTARE                     AS string OPTIONAL
	WSDATA   cTAXCERTIFICATE           AS string OPTIONAL
	WSDATA   cTES                      AS string OPTIONAL
	WSDATA   cTP_PERSON                AS string OPTIONAL
	WSDATA   cTYPE_CUSTOMER            AS string
	WSDATA   oWSUSERFIELDS             AS WSCONSUMER_ARRAYOFUSERFIELD OPTIONAL
	WSDATA   cZIP_CODE                 AS string OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSCONSUMER_STCUSTOMER
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSCONSUMER_STCUSTOMER
Return

WSMETHOD CLONE WSCLIENT WSCONSUMER_STCUSTOMER
	Local oClone := WSCONSUMER_STCUSTOMER():NEW()
	oClone:cADDRESS_CUSTOMER    := ::cADDRESS_CUSTOMER
	oClone:cAGENTE_IVA          := ::cAGENTE_IVA
	oClone:dBIRTH_DATE          := ::dBIRTH_DATE
	oClone:cCGC_CUSTOMER        := ::cCGC_CUSTOMER
	oClone:cCITY_CUSTOMER       := ::cCITY_CUSTOMER
	oClone:cCOMPLEMENTE_ADDRESS := ::cCOMPLEMENTE_ADDRESS
	oClone:cCORPORATE_NAME      := ::cCORPORATE_NAME
	oClone:cCOUNTRY_CUSTOMER    := ::cCOUNTRY_CUSTOMER
	oClone:cCUSTOMER_CONTACT    := ::cCUSTOMER_CONTACT
	oClone:cCUSTOMER_PERSON     := ::cCUSTOMER_PERSON
	oClone:cCUSTOMER_TYPE       := ::cCUSTOMER_TYPE
	oClone:cDDD_PHONE           := ::cDDD_PHONE
	oClone:cDDI_PHONE           := ::cDDI_PHONE
	oClone:cDISTRICT_CUSTOMER   := ::cDISTRICT_CUSTOMER
	oClone:cEMAIL_CUSTOMER      := ::cEMAIL_CUSTOMER
	oClone:cENTRANCE_NUMBER     := ::cENTRANCE_NUMBER
	oClone:cFAX_CUSTOMER        := ::cFAX_CUSTOMER
	oClone:dFINLATTCHMDT        := ::dFINLATTCHMDT
	oClone:dFINLDED             := ::dFINLDED
	oClone:cFOREIGN_ID          := ::cFOREIGN_ID
	oClone:cHOMEPAGE_CUSTOMER   := ::cHOMEPAGE_CUSTOMER
	oClone:cIB                  := ::cIB
	oClone:cID_BRANCH           := ::cID_BRANCH
	oClone:cID_CUSTOMER         := ::cID_CUSTOMER
	oClone:cID_RETAIL_STORE     := ::cID_RETAIL_STORE
	oClone:dINITATTCHMDT        := ::dINITATTCHMDT
	oClone:dINITDED             := ::dINITDED
	oClone:nINS_TAX             := ::nINS_TAX
	oClone:cIVA                 := ::cIVA
	oClone:cN_BRUTOS            := ::cN_BRUTOS
	oClone:cNAME_CUSTOMER       := ::cNAME_CUSTOMER
	oClone:cPECENT_TAX_RET      := ::cPECENT_TAX_RET
	oClone:cPHONE_CUSTOMER      := ::cPHONE_CUSTOMER
	oClone:cRET_IG              := ::cRET_IG
	oClone:cRG_1415             := ::cRG_1415
	oClone:cSTATE_CUSTOMER      := ::cSTATE_CUSTOMER
	oClone:cTARE                := ::cTARE
	oClone:cTAXCERTIFICATE      := ::cTAXCERTIFICATE
	oClone:cTES                 := ::cTES
	oClone:cTP_PERSON           := ::cTP_PERSON
	oClone:cTYPE_CUSTOMER       := ::cTYPE_CUSTOMER
	oClone:oWSUSERFIELDS        := IIF(::oWSUSERFIELDS = NIL , NIL , ::oWSUSERFIELDS:Clone() )
	oClone:cZIP_CODE            := ::cZIP_CODE
Return oClone

WSMETHOD SOAPSEND WSCLIENT WSCONSUMER_STCUSTOMER
	Local cSoap := ""
	cSoap += WSSoapValue("ADDRESS_CUSTOMER", ::cADDRESS_CUSTOMER, ::cADDRESS_CUSTOMER , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("AGENTE_IVA", ::cAGENTE_IVA, ::cAGENTE_IVA , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("BIRTH_DATE", ::dBIRTH_DATE, ::dBIRTH_DATE , "date", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("CGC_CUSTOMER", ::cCGC_CUSTOMER, ::cCGC_CUSTOMER , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("CITY_CUSTOMER", ::cCITY_CUSTOMER, ::cCITY_CUSTOMER , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("COMPLEMENTE_ADDRESS", ::cCOMPLEMENTE_ADDRESS, ::cCOMPLEMENTE_ADDRESS , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("CORPORATE_NAME", ::cCORPORATE_NAME, ::cCORPORATE_NAME , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("COUNTRY_CUSTOMER", ::cCOUNTRY_CUSTOMER, ::cCOUNTRY_CUSTOMER , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("CUSTOMER_CONTACT", ::cCUSTOMER_CONTACT, ::cCUSTOMER_CONTACT , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("CUSTOMER_PERSON", ::cCUSTOMER_PERSON, ::cCUSTOMER_PERSON , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("CUSTOMER_TYPE", ::cCUSTOMER_TYPE, ::cCUSTOMER_TYPE , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("DDD_PHONE", ::cDDD_PHONE, ::cDDD_PHONE , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("DDI_PHONE", ::cDDI_PHONE, ::cDDI_PHONE , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("DISTRICT_CUSTOMER", ::cDISTRICT_CUSTOMER, ::cDISTRICT_CUSTOMER , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("EMAIL_CUSTOMER", ::cEMAIL_CUSTOMER, ::cEMAIL_CUSTOMER , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("ENTRANCE_NUMBER", ::cENTRANCE_NUMBER, ::cENTRANCE_NUMBER , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("FAX_CUSTOMER", ::cFAX_CUSTOMER, ::cFAX_CUSTOMER , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("FINLATTCHMDT", ::dFINLATTCHMDT, ::dFINLATTCHMDT , "date", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("FINLDED", ::dFINLDED, ::dFINLDED , "date", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("FOREIGN_ID", ::cFOREIGN_ID, ::cFOREIGN_ID , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("HOMEPAGE_CUSTOMER", ::cHOMEPAGE_CUSTOMER, ::cHOMEPAGE_CUSTOMER , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("IB", ::cIB, ::cIB , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("ID_BRANCH", ::cID_BRANCH, ::cID_BRANCH , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("ID_CUSTOMER", ::cID_CUSTOMER, ::cID_CUSTOMER , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("ID_RETAIL_STORE", ::cID_RETAIL_STORE, ::cID_RETAIL_STORE , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("INITATTCHMDT", ::dINITATTCHMDT, ::dINITATTCHMDT , "date", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("INITDED", ::dINITDED, ::dINITDED , "date", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("INS_TAX", ::nINS_TAX, ::nINS_TAX , "float", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("IVA", ::cIVA, ::cIVA , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("N_BRUTOS", ::cN_BRUTOS, ::cN_BRUTOS , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("NAME_CUSTOMER", ::cNAME_CUSTOMER, ::cNAME_CUSTOMER , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("PECENT_TAX_RET", ::cPECENT_TAX_RET, ::cPECENT_TAX_RET , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("PHONE_CUSTOMER", ::cPHONE_CUSTOMER, ::cPHONE_CUSTOMER , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("RET_IG", ::cRET_IG, ::cRET_IG , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("RG_1415", ::cRG_1415, ::cRG_1415 , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("STATE_CUSTOMER", ::cSTATE_CUSTOMER, ::cSTATE_CUSTOMER , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("TARE", ::cTARE, ::cTARE , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("TAXCERTIFICATE", ::cTAXCERTIFICATE, ::cTAXCERTIFICATE , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("TES", ::cTES, ::cTES , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("TP_PERSON", ::cTP_PERSON, ::cTP_PERSON , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("TYPE_CUSTOMER", ::cTYPE_CUSTOMER, ::cTYPE_CUSTOMER , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("USERFIELDS", ::oWSUSERFIELDS, ::oWSUSERFIELDS , "ARRAYOFUSERFIELD", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("ZIP_CODE", ::cZIP_CODE, ::cZIP_CODE , "string", .F. , .F., 0 , NIL, .F.) 
Return cSoap

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSCONSUMER_STCUSTOMER
	Local oNode42
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cADDRESS_CUSTOMER  :=  WSAdvValue( oResponse,"_ADDRESS_CUSTOMER","string",NIL,"Property cADDRESS_CUSTOMER as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cAGENTE_IVA        :=  WSAdvValue( oResponse,"_AGENTE_IVA","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::dBIRTH_DATE        :=  WSAdvValue( oResponse,"_BIRTH_DATE","date",NIL,NIL,NIL,"D",NIL,NIL) 
	::cCGC_CUSTOMER      :=  WSAdvValue( oResponse,"_CGC_CUSTOMER","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cCITY_CUSTOMER     :=  WSAdvValue( oResponse,"_CITY_CUSTOMER","string",NIL,"Property cCITY_CUSTOMER as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cCOMPLEMENTE_ADDRESS :=  WSAdvValue( oResponse,"_COMPLEMENTE_ADDRESS","string",NIL,"Property cCOMPLEMENTE_ADDRESS as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cCORPORATE_NAME    :=  WSAdvValue( oResponse,"_CORPORATE_NAME","string",NIL,"Property cCORPORATE_NAME as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cCOUNTRY_CUSTOMER  :=  WSAdvValue( oResponse,"_COUNTRY_CUSTOMER","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cCUSTOMER_CONTACT  :=  WSAdvValue( oResponse,"_CUSTOMER_CONTACT","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cCUSTOMER_PERSON   :=  WSAdvValue( oResponse,"_CUSTOMER_PERSON","string",NIL,"Property cCUSTOMER_PERSON as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cCUSTOMER_TYPE     :=  WSAdvValue( oResponse,"_CUSTOMER_TYPE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cDDD_PHONE         :=  WSAdvValue( oResponse,"_DDD_PHONE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cDDI_PHONE         :=  WSAdvValue( oResponse,"_DDI_PHONE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cDISTRICT_CUSTOMER :=  WSAdvValue( oResponse,"_DISTRICT_CUSTOMER","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cEMAIL_CUSTOMER    :=  WSAdvValue( oResponse,"_EMAIL_CUSTOMER","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cENTRANCE_NUMBER   :=  WSAdvValue( oResponse,"_ENTRANCE_NUMBER","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cFAX_CUSTOMER      :=  WSAdvValue( oResponse,"_FAX_CUSTOMER","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::dFINLATTCHMDT      :=  WSAdvValue( oResponse,"_FINLATTCHMDT","date",NIL,NIL,NIL,"D",NIL,NIL) 
	::dFINLDED           :=  WSAdvValue( oResponse,"_FINLDED","date",NIL,NIL,NIL,"D",NIL,NIL) 
	::cFOREIGN_ID        :=  WSAdvValue( oResponse,"_FOREIGN_ID","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cHOMEPAGE_CUSTOMER :=  WSAdvValue( oResponse,"_HOMEPAGE_CUSTOMER","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cIB                :=  WSAdvValue( oResponse,"_IB","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cID_BRANCH         :=  WSAdvValue( oResponse,"_ID_BRANCH","string",NIL,"Property cID_BRANCH as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cID_CUSTOMER       :=  WSAdvValue( oResponse,"_ID_CUSTOMER","string",NIL,"Property cID_CUSTOMER as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cID_RETAIL_STORE   :=  WSAdvValue( oResponse,"_ID_RETAIL_STORE","string",NIL,"Property cID_RETAIL_STORE as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::dINITATTCHMDT      :=  WSAdvValue( oResponse,"_INITATTCHMDT","date",NIL,NIL,NIL,"D",NIL,NIL) 
	::dINITDED           :=  WSAdvValue( oResponse,"_INITDED","date",NIL,NIL,NIL,"D",NIL,NIL) 
	::nINS_TAX           :=  WSAdvValue( oResponse,"_INS_TAX","float",NIL,NIL,NIL,"N",NIL,NIL) 
	::cIVA               :=  WSAdvValue( oResponse,"_IVA","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cN_BRUTOS          :=  WSAdvValue( oResponse,"_N_BRUTOS","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cNAME_CUSTOMER     :=  WSAdvValue( oResponse,"_NAME_CUSTOMER","string",NIL,"Property cNAME_CUSTOMER as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cPECENT_TAX_RET    :=  WSAdvValue( oResponse,"_PECENT_TAX_RET","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cPHONE_CUSTOMER    :=  WSAdvValue( oResponse,"_PHONE_CUSTOMER","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cRET_IG            :=  WSAdvValue( oResponse,"_RET_IG","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cRG_1415           :=  WSAdvValue( oResponse,"_RG_1415","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cSTATE_CUSTOMER    :=  WSAdvValue( oResponse,"_STATE_CUSTOMER","string",NIL,"Property cSTATE_CUSTOMER as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cTARE              :=  WSAdvValue( oResponse,"_TARE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cTAXCERTIFICATE    :=  WSAdvValue( oResponse,"_TAXCERTIFICATE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cTES               :=  WSAdvValue( oResponse,"_TES","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cTP_PERSON         :=  WSAdvValue( oResponse,"_TP_PERSON","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cTYPE_CUSTOMER     :=  WSAdvValue( oResponse,"_TYPE_CUSTOMER","string",NIL,"Property cTYPE_CUSTOMER as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	oNode42 :=  WSAdvValue( oResponse,"_USERFIELDS","ARRAYOFUSERFIELD",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode42 != NIL
		::oWSUSERFIELDS := WSCONSUMER_ARRAYOFUSERFIELD():New()
		::oWSUSERFIELDS:SoapRecv(oNode42)
	EndIf
	::cZIP_CODE          :=  WSAdvValue( oResponse,"_ZIP_CODE","string",NIL,NIL,NIL,"S",NIL,NIL) 
Return

// WSDL Data Structure STSCRET

WSSTRUCT WSCONSUMER_STSCRET
	WSDATA   cID_CUSTOMER              AS string
	WSDATA   nID_OPERATION             AS float
	WSDATA   cMESSAGE                  AS string
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSCONSUMER_STSCRET
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSCONSUMER_STSCRET
Return

WSMETHOD CLONE WSCLIENT WSCONSUMER_STSCRET
	Local oClone := WSCONSUMER_STSCRET():NEW()
	oClone:cID_CUSTOMER         := ::cID_CUSTOMER
	oClone:nID_OPERATION        := ::nID_OPERATION
	oClone:cMESSAGE             := ::cMESSAGE
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSCONSUMER_STSCRET
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cID_CUSTOMER       :=  WSAdvValue( oResponse,"_ID_CUSTOMER","string",NIL,"Property cID_CUSTOMER as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::nID_OPERATION      :=  WSAdvValue( oResponse,"_ID_OPERATION","float",NIL,"Property nID_OPERATION as s:float on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::cMESSAGE           :=  WSAdvValue( oResponse,"_MESSAGE","string",NIL,"Property cMESSAGE as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
Return

// WSDL Data Structure ARRAYOFUSERFIELD

WSSTRUCT WSCONSUMER_ARRAYOFUSERFIELD
	WSDATA   oWSUSERFIELD              AS WSCONSUMER_USERFIELD OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSCONSUMER_ARRAYOFUSERFIELD
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSCONSUMER_ARRAYOFUSERFIELD
	::oWSUSERFIELD         := {} // Array Of  WSCONSUMER_USERFIELD():New()
Return

WSMETHOD CLONE WSCLIENT WSCONSUMER_ARRAYOFUSERFIELD
	Local oClone := WSCONSUMER_ARRAYOFUSERFIELD():NEW()
	oClone:oWSUSERFIELD := NIL
	If ::oWSUSERFIELD <> NIL 
		oClone:oWSUSERFIELD := {}
		aEval( ::oWSUSERFIELD , { |x| aadd( oClone:oWSUSERFIELD , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPSEND WSCLIENT WSCONSUMER_ARRAYOFUSERFIELD
	Local cSoap := ""
	aEval( ::oWSUSERFIELD , {|x| cSoap := cSoap  +  WSSoapValue("USERFIELD", x , x , "USERFIELD", .F. , .F., 0 , NIL, .F.)  } ) 
Return cSoap

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSCONSUMER_ARRAYOFUSERFIELD
	Local nRElem1, oNodes1, nTElem1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNodes1 :=  WSAdvValue( oResponse,"_USERFIELD","USERFIELD",{},NIL,.T.,"O",NIL,NIL) 
	nTElem1 := len(oNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( oNodes1[nRElem1] )
			aadd(::oWSUSERFIELD , WSCONSUMER_USERFIELD():New() )
			::oWSUSERFIELD[len(::oWSUSERFIELD)]:SoapRecv(oNodes1[nRElem1])
		Endif
	Next
Return

// WSDL Data Structure USERFIELD

WSSTRUCT WSCONSUMER_USERFIELD
	WSDATA   cUSERCOMBOBOX             AS string OPTIONAL
	WSDATA   nUSERDEC                  AS integer OPTIONAL
	WSDATA   cUSERF3                   AS string OPTIONAL
	WSDATA   cUSERNAME                 AS string
	WSDATA   lUSEROBLIG                AS boolean OPTIONAL
	WSDATA   cUSERPICTURE              AS string OPTIONAL
	WSDATA   nUSERSIZE                 AS integer OPTIONAL
	WSDATA   cUSERTAG                  AS string OPTIONAL
	WSDATA   cUSERTITLE                AS string OPTIONAL
	WSDATA   cUSERTYPE                 AS string
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSCONSUMER_USERFIELD
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSCONSUMER_USERFIELD
Return

WSMETHOD CLONE WSCLIENT WSCONSUMER_USERFIELD
	Local oClone := WSCONSUMER_USERFIELD():NEW()
	oClone:cUSERCOMBOBOX        := ::cUSERCOMBOBOX
	oClone:nUSERDEC             := ::nUSERDEC
	oClone:cUSERF3              := ::cUSERF3
	oClone:cUSERNAME            := ::cUSERNAME
	oClone:lUSEROBLIG           := ::lUSEROBLIG
	oClone:cUSERPICTURE         := ::cUSERPICTURE
	oClone:nUSERSIZE            := ::nUSERSIZE
	oClone:cUSERTAG             := ::cUSERTAG
	oClone:cUSERTITLE           := ::cUSERTITLE
	oClone:cUSERTYPE            := ::cUSERTYPE
Return oClone

WSMETHOD SOAPSEND WSCLIENT WSCONSUMER_USERFIELD
	Local cSoap := ""
	cSoap += WSSoapValue("USERCOMBOBOX", ::cUSERCOMBOBOX, ::cUSERCOMBOBOX , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("USERDEC", ::nUSERDEC, ::nUSERDEC , "integer", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("USERF3", ::cUSERF3, ::cUSERF3 , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("USERNAME", ::cUSERNAME, ::cUSERNAME , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("USEROBLIG", ::lUSEROBLIG, ::lUSEROBLIG , "boolean", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("USERPICTURE", ::cUSERPICTURE, ::cUSERPICTURE , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("USERSIZE", ::nUSERSIZE, ::nUSERSIZE , "integer", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("USERTAG", ::cUSERTAG, ::cUSERTAG , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("USERTITLE", ::cUSERTITLE, ::cUSERTITLE , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("USERTYPE", ::cUSERTYPE, ::cUSERTYPE , "string", .T. , .F., 0 , NIL, .F.) 
Return cSoap

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSCONSUMER_USERFIELD
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cUSERCOMBOBOX      :=  WSAdvValue( oResponse,"_USERCOMBOBOX","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::nUSERDEC           :=  WSAdvValue( oResponse,"_USERDEC","integer",NIL,NIL,NIL,"N",NIL,NIL) 
	::cUSERF3            :=  WSAdvValue( oResponse,"_USERF3","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cUSERNAME          :=  WSAdvValue( oResponse,"_USERNAME","string",NIL,"Property cUSERNAME as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::lUSEROBLIG         :=  WSAdvValue( oResponse,"_USEROBLIG","boolean",NIL,NIL,NIL,"L",NIL,NIL) 
	::cUSERPICTURE       :=  WSAdvValue( oResponse,"_USERPICTURE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::nUSERSIZE          :=  WSAdvValue( oResponse,"_USERSIZE","integer",NIL,NIL,NIL,"N",NIL,NIL) 
	::cUSERTAG           :=  WSAdvValue( oResponse,"_USERTAG","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cUSERTITLE         :=  WSAdvValue( oResponse,"_USERTITLE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cUSERTYPE          :=  WSAdvValue( oResponse,"_USERTYPE","string",NIL,"Property cUSERTYPE as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
Return