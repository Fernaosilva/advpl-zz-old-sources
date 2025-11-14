#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH" 

/* ===============================================================================
WSDL Location    http://localhost:8011/WSCLE.apw?WSDL
Gerado em        10/07/11 08:45:52
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.110425
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
================================================================================ */

User Function _MXNMQKI ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSWSCLE
------------------------------------------------------------------------------- */

WSCLIENT WSWSCLE

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD CONFIGCLE
	WSMETHOD DELETACLE
	WSMETHOD REMESSACLE
	WSMETHOD RETORNACLE
	WSMETHOD RETORNAFAIXA
	WSMETHOD RETORNAFAIXANFE
	WSMETHOD RETORNATEMPONFE
	WSMETHOD SCHEMACLE

	WSDATA   _URL                      AS String
	WSDATA   _HEADOUT                  AS Array of String
	WSDATA   cUSERTOKEN                AS string
	WSDATA   cID_ENT                   AS string
	WSDATA   nNAMBIENTECLE             AS integer
	WSDATA   cCVERSAOCLE               AS string
	WSDATA   oWSCONFIGCLERESULT        AS WSCLE_CONFIG
	WSDATA   cID_INI                   AS string
	WSDATA   cID_FIN                   AS string
	WSDATA   oWSDELETACLERESULT        AS WSCLE_DELCLE
	WSDATA   cCLE_ID                   AS string
	WSDATA   cCLE                      AS base64Binary
	WSDATA   cCTRAN                    AS string
	WSDATA   cREMESSACLERESULT         AS string
	WSDATA   oWSRETORNACLE             AS WSCLE_RETORNACLE
	WSDATA   oWSRETORNACLERESULT       AS WSCLE_CLERETORNO
	WSDATA   oWSRETORNAFAIXARESULT     AS WSCLE_CLERETORNO
	WSDATA   oWSRETORNAFAIXANFERESULT  AS WSCLE_CLERETORNO
	WSDATA   nINTERVALO                AS integer
	WSDATA   oWSRETORNATEMPONFERESULT  AS WSCLE_CLERETORNO
	WSDATA   cSCHEMACLERESULT          AS string

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSWSCLE
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.101202A-20110330] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSWSCLE
	::oWSCONFIGCLERESULT := WSCLE_CONFIG():New()
	::oWSDELETACLERESULT := WSCLE_DELCLE():New()
	::oWSRETORNACLE      := WSCLE_RETORNACLE():New()
	::oWSRETORNACLERESULT := WSCLE_CLERETORNO():New()
	::oWSRETORNAFAIXARESULT := WSCLE_CLERETORNO():New()
	::oWSRETORNAFAIXANFERESULT := WSCLE_CLERETORNO():New()
	::oWSRETORNATEMPONFERESULT := WSCLE_CLERETORNO():New()
Return

WSMETHOD RESET WSCLIENT WSWSCLE
	::cUSERTOKEN         := NIL 
	::cID_ENT            := NIL 
	::nNAMBIENTECLE      := NIL 
	::cCVERSAOCLE        := NIL 
	::oWSCONFIGCLERESULT := NIL 
	::cID_INI            := NIL 
	::cID_FIN            := NIL 
	::oWSDELETACLERESULT := NIL 
	::cCLE_ID            := NIL 
	::cCLE               := NIL 
	::cCTRAN             := NIL 
	::cREMESSACLERESULT  := NIL 
	::oWSRETORNACLE      := NIL 
	::oWSRETORNACLERESULT := NIL 
	::oWSRETORNAFAIXARESULT := NIL 
	::oWSRETORNAFAIXANFERESULT := NIL 
	::nINTERVALO         := NIL 
	::oWSRETORNATEMPONFERESULT := NIL 
	::cSCHEMACLERESULT   := NIL 
Return

WSMETHOD CLONE WSCLIENT WSWSCLE
Local oClone := WSWSCLE():New()
	oClone:_URL          := ::_URL 
	oClone:cUSERTOKEN    := ::cUSERTOKEN
	oClone:cID_ENT       := ::cID_ENT
	oClone:nNAMBIENTECLE := ::nNAMBIENTECLE
	oClone:cCVERSAOCLE   := ::cCVERSAOCLE
	oClone:oWSCONFIGCLERESULT :=  IIF(::oWSCONFIGCLERESULT = NIL , NIL ,::oWSCONFIGCLERESULT:Clone() )
	oClone:cID_INI       := ::cID_INI
	oClone:cID_FIN       := ::cID_FIN
	oClone:oWSDELETACLERESULT :=  IIF(::oWSDELETACLERESULT = NIL , NIL ,::oWSDELETACLERESULT:Clone() )
	oClone:cCLE_ID       := ::cCLE_ID
	oClone:cCLE          := ::cCLE
	oClone:cCTRAN        := ::cCTRAN
	oClone:cREMESSACLERESULT := ::cREMESSACLERESULT
	oClone:oWSRETORNACLE :=  IIF(::oWSRETORNACLE = NIL , NIL ,::oWSRETORNACLE:Clone() )
	oClone:oWSRETORNACLERESULT :=  IIF(::oWSRETORNACLERESULT = NIL , NIL ,::oWSRETORNACLERESULT:Clone() )
	oClone:oWSRETORNAFAIXARESULT :=  IIF(::oWSRETORNAFAIXARESULT = NIL , NIL ,::oWSRETORNAFAIXARESULT:Clone() )
	oClone:oWSRETORNAFAIXANFERESULT :=  IIF(::oWSRETORNAFAIXANFERESULT = NIL , NIL ,::oWSRETORNAFAIXANFERESULT:Clone() )
	oClone:nINTERVALO    := ::nINTERVALO
	oClone:oWSRETORNATEMPONFERESULT :=  IIF(::oWSRETORNATEMPONFERESULT = NIL , NIL ,::oWSRETORNATEMPONFERESULT:Clone() )
	oClone:cSCHEMACLERESULT := ::cSCHEMACLERESULT
Return oClone

// WSDL Method CONFIGCLE of Service WSWSCLE

WSMETHOD CONFIGCLE WSSEND cUSERTOKEN,cID_ENT,nNAMBIENTECLE,cCVERSAOCLE WSRECEIVE oWSCONFIGCLERESULT WSCLIENT WSWSCLE
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<CONFIGCLE xmlns="http://localhost:8011/">'
cSoap += WSSoapValue("USERTOKEN", ::cUSERTOKEN, cUSERTOKEN , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("ID_ENT", ::cID_ENT, cID_ENT , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("NAMBIENTECLE", ::nNAMBIENTECLE, nNAMBIENTECLE , "integer", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("CVERSAOCLE", ::cCVERSAOCLE, cCVERSAOCLE , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += "</CONFIGCLE>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://localhost:8011/CONFIGCLE",; 
	"DOCUMENT","http://localhost:8011/",,"1.031217",; 
	"http://localhost:8011/WSCLE.apw")

::Init()
::oWSCONFIGCLERESULT:SoapRecv( WSAdvValue( oXmlRet,"_CONFIGCLERESPONSE:_CONFIGCLERESULT","CONFIG",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method DELETACLE of Service WSWSCLE

WSMETHOD DELETACLE WSSEND cUSERTOKEN,cID_ENT,cID_INI,cID_FIN WSRECEIVE oWSDELETACLERESULT WSCLIENT WSWSCLE
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<DELETACLE xmlns="http://localhost:8011/">'
cSoap += WSSoapValue("USERTOKEN", ::cUSERTOKEN, cUSERTOKEN , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("ID_ENT", ::cID_ENT, cID_ENT , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("ID_INI", ::cID_INI, cID_INI , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("ID_FIN", ::cID_FIN, cID_FIN , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += "</DELETACLE>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://localhost:8011/DELETACLE",; 
	"DOCUMENT","http://localhost:8011/",,"1.031217",; 
	"http://localhost:8011/WSCLE.apw")

::Init()
::oWSDELETACLERESULT:SoapRecv( WSAdvValue( oXmlRet,"_DELETACLERESPONSE:_DELETACLERESULT","DELCLE",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method REMESSACLE of Service WSWSCLE

WSMETHOD REMESSACLE WSSEND cUSERTOKEN,cID_ENT,cCLE_ID,cCLE,cCTRAN WSRECEIVE cREMESSACLERESULT WSCLIENT WSWSCLE
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<REMESSACLE xmlns="http://localhost:8011/">'
cSoap += WSSoapValue("USERTOKEN", ::cUSERTOKEN, cUSERTOKEN , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("ID_ENT", ::cID_ENT, cID_ENT , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("CLE_ID", ::cCLE_ID, cCLE_ID , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("CLE", ::cCLE, cCLE , "base64Binary", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("CTRAN", ::cCTRAN, cCTRAN , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</REMESSACLE>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://localhost:8011/REMESSACLE",; 
	"DOCUMENT","http://localhost:8011/",,"1.031217",; 
	"http://localhost:8011/WSCLE.apw")

::Init()
::cREMESSACLERESULT  :=  WSAdvValue( oXmlRet,"_REMESSACLERESPONSE:_REMESSACLERESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method RETORNACLE of Service WSWSCLE

WSMETHOD RETORNACLE WSSEND cUSERTOKEN,cID_ENT,oWSRETORNACLE WSRECEIVE oWSRETORNACLERESULT WSCLIENT WSWSCLE
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<RETORNACLE xmlns="http://localhost:8011/">'
cSoap += WSSoapValue("USERTOKEN", ::cUSERTOKEN, cUSERTOKEN , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("ID_ENT", ::cID_ENT, cID_ENT , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("RETORNACLE", ::oWSRETORNACLE, oWSRETORNACLE , "RETORNACLE", .T. , .F., 0 , NIL, .F.) 
cSoap += "</RETORNACLE>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://localhost:8011/RETORNACLE",; 
	"DOCUMENT","http://localhost:8011/",,"1.031217",; 
	"http://localhost:8011/WSCLE.apw")

::Init()
::oWSRETORNACLERESULT:SoapRecv( WSAdvValue( oXmlRet,"_RETORNACLERESPONSE:_RETORNACLERESULT","CLERETORNO",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method RETORNAFAIXA of Service WSWSCLE

WSMETHOD RETORNAFAIXA WSSEND cUSERTOKEN,cID_ENT,cID_INI,cID_FIN WSRECEIVE oWSRETORNAFAIXARESULT WSCLIENT WSWSCLE
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<RETORNAFAIXA xmlns="http://localhost:8011/">'
cSoap += WSSoapValue("USERTOKEN", ::cUSERTOKEN, cUSERTOKEN , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("ID_ENT", ::cID_ENT, cID_ENT , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("ID_INI", ::cID_INI, cID_INI , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("ID_FIN", ::cID_FIN, cID_FIN , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += "</RETORNAFAIXA>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://localhost:8011/RETORNAFAIXA",; 
	"DOCUMENT","http://localhost:8011/",,"1.031217",; 
	"http://localhost:8011/WSCLE.apw")

::Init()
::oWSRETORNAFAIXARESULT:SoapRecv( WSAdvValue( oXmlRet,"_RETORNAFAIXARESPONSE:_RETORNAFAIXARESULT","CLERETORNO",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method RETORNAFAIXANFE of Service WSWSCLE

WSMETHOD RETORNAFAIXANFE WSSEND cUSERTOKEN,cID_ENT,cID_INI,cID_FIN WSRECEIVE oWSRETORNAFAIXANFERESULT WSCLIENT WSWSCLE
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<RETORNAFAIXANFE xmlns="http://localhost:8011/">'
cSoap += WSSoapValue("USERTOKEN", ::cUSERTOKEN, cUSERTOKEN , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("ID_ENT", ::cID_ENT, cID_ENT , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("ID_INI", ::cID_INI, cID_INI , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("ID_FIN", ::cID_FIN, cID_FIN , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += "</RETORNAFAIXANFE>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://localhost:8011/RETORNAFAIXANFE",; 
	"DOCUMENT","http://localhost:8011/",,"1.031217",; 
	"http://localhost:8011/WSCLE.apw")

::Init()
::oWSRETORNAFAIXANFERESULT:SoapRecv( WSAdvValue( oXmlRet,"_RETORNAFAIXANFERESPONSE:_RETORNAFAIXANFERESULT","CLERETORNO",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method RETORNATEMPONFE of Service WSWSCLE

WSMETHOD RETORNATEMPONFE WSSEND cUSERTOKEN,cID_ENT,nINTERVALO WSRECEIVE oWSRETORNATEMPONFERESULT WSCLIENT WSWSCLE
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<RETORNATEMPONFE xmlns="http://localhost:8011/">'
cSoap += WSSoapValue("USERTOKEN", ::cUSERTOKEN, cUSERTOKEN , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("ID_ENT", ::cID_ENT, cID_ENT , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("INTERVALO", ::nINTERVALO, nINTERVALO , "integer", .T. , .F., 0 , NIL, .F.) 
cSoap += "</RETORNATEMPONFE>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://localhost:8011/RETORNATEMPONFE",; 
	"DOCUMENT","http://localhost:8011/",,"1.031217",; 
	"http://localhost:8011/WSCLE.apw")

::Init()
::oWSRETORNATEMPONFERESULT:SoapRecv( WSAdvValue( oXmlRet,"_RETORNATEMPONFERESPONSE:_RETORNATEMPONFERESULT","CLERETORNO",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method SCHEMACLE of Service WSWSCLE

WSMETHOD SCHEMACLE WSSEND cUSERTOKEN,cID_ENT,cCLE_ID,cCLE WSRECEIVE cSCHEMACLERESULT WSCLIENT WSWSCLE
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<SCHEMACLE xmlns="http://localhost:8011/">'
cSoap += WSSoapValue("USERTOKEN", ::cUSERTOKEN, cUSERTOKEN , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("ID_ENT", ::cID_ENT, cID_ENT , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("CLE_ID", ::cCLE_ID, cCLE_ID , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("CLE", ::cCLE, cCLE , "base64Binary", .T. , .F., 0 , NIL, .F.) 
cSoap += "</SCHEMACLE>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://localhost:8011/SCHEMACLE",; 
	"DOCUMENT","http://localhost:8011/",,"1.031217",; 
	"http://localhost:8011/WSCLE.apw")

::Init()
::cSCHEMACLERESULT   :=  WSAdvValue( oXmlRet,"_SCHEMACLERESPONSE:_SCHEMACLERESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.


// WSDL Data Structure CONFIG

WSSTRUCT WSCLE_CONFIG
	WSDATA   cAMBIENTE                 AS string OPTIONAL
	WSDATA   cVERSAO                   AS string OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSCLE_CONFIG
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSCLE_CONFIG
Return

WSMETHOD CLONE WSCLIENT WSCLE_CONFIG
	Local oClone := WSCLE_CONFIG():NEW()
	oClone:cAMBIENTE            := ::cAMBIENTE
	oClone:cVERSAO              := ::cVERSAO
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSCLE_CONFIG
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cAMBIENTE          :=  WSAdvValue( oResponse,"_AMBIENTE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cVERSAO            :=  WSAdvValue( oResponse,"_VERSAO","string",NIL,NIL,NIL,"S",NIL,NIL) 
Return

// WSDL Data Structure DELCLE

WSSTRUCT WSCLE_DELCLE
	WSDATA   oWSCLES                   AS WSCLE_ARRAYOFCLE OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSCLE_DELCLE
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSCLE_DELCLE
Return

WSMETHOD CLONE WSCLIENT WSCLE_DELCLE
	Local oClone := WSCLE_DELCLE():NEW()
	oClone:oWSCLES              := IIF(::oWSCLES = NIL , NIL , ::oWSCLES:Clone() )
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSCLE_DELCLE
	Local oNode1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNode1 :=  WSAdvValue( oResponse,"_CLES","ARRAYOFCLE",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode1 != NIL
		::oWSCLES := WSCLE_ARRAYOFCLE():New()
		::oWSCLES:SoapRecv(oNode1)
	EndIf
Return

// WSDL Data Structure RETORNACLE

WSSTRUCT WSCLE_RETORNACLE
	WSDATA   oWSCLEID                  AS WSCLE_ARRAYOFIDS
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSCLE_RETORNACLE
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSCLE_RETORNACLE
Return

WSMETHOD CLONE WSCLIENT WSCLE_RETORNACLE
	Local oClone := WSCLE_RETORNACLE():NEW()
	oClone:oWSCLEID             := IIF(::oWSCLEID = NIL , NIL , ::oWSCLEID:Clone() )
Return oClone

WSMETHOD SOAPSEND WSCLIENT WSCLE_RETORNACLE
	Local cSoap := ""
	cSoap += WSSoapValue("CLEID", ::oWSCLEID, ::oWSCLEID , "ARRAYOFIDS", .T. , .F., 0 , NIL, .F.) 
Return cSoap

// WSDL Data Structure CLERETORNO

WSSTRUCT WSCLE_CLERETORNO
	WSDATA   oWSCLEDADOS               AS WSCLE_ARRAYOFCLERET OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSCLE_CLERETORNO
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSCLE_CLERETORNO
Return

WSMETHOD CLONE WSCLIENT WSCLE_CLERETORNO
	Local oClone := WSCLE_CLERETORNO():NEW()
	oClone:oWSCLEDADOS          := IIF(::oWSCLEDADOS = NIL , NIL , ::oWSCLEDADOS:Clone() )
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSCLE_CLERETORNO
	Local oNode1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNode1 :=  WSAdvValue( oResponse,"_CLEDADOS","ARRAYOFCLERET",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode1 != NIL
		::oWSCLEDADOS := WSCLE_ARRAYOFCLERET():New()
		::oWSCLEDADOS:SoapRecv(oNode1)
	EndIf
Return

// WSDL Data Structure ARRAYOFCLE

WSSTRUCT WSCLE_ARRAYOFCLE
	WSDATA   oWSCLE                    AS WSCLE_CLE OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSCLE_ARRAYOFCLE
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSCLE_ARRAYOFCLE
	::oWSCLE               := {} // Array Of  WSCLE_CLE():New()
Return

WSMETHOD CLONE WSCLIENT WSCLE_ARRAYOFCLE
	Local oClone := WSCLE_ARRAYOFCLE():NEW()
	oClone:oWSCLE := NIL
	If ::oWSCLE <> NIL 
		oClone:oWSCLE := {}
		aEval( ::oWSCLE , { |x| aadd( oClone:oWSCLE , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSCLE_ARRAYOFCLE
	Local nRElem1, oNodes1, nTElem1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNodes1 :=  WSAdvValue( oResponse,"_CLE","CLE",{},NIL,.T.,"O",NIL,NIL) 
	nTElem1 := len(oNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( oNodes1[nRElem1] )
			aadd(::oWSCLE , WSCLE_CLE():New() )
			::oWSCLE[len(::oWSCLE)]:SoapRecv(oNodes1[nRElem1])
		Endif
	Next
Return

// WSDL Data Structure ARRAYOFIDS

WSSTRUCT WSCLE_ARRAYOFIDS
	WSDATA   oWSIDS                    AS WSCLE_IDS OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSCLE_ARRAYOFIDS
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSCLE_ARRAYOFIDS
	::oWSIDS               := {} // Array Of  WSCLE_IDS():New()
Return

WSMETHOD CLONE WSCLIENT WSCLE_ARRAYOFIDS
	Local oClone := WSCLE_ARRAYOFIDS():NEW()
	oClone:oWSIDS := NIL
	If ::oWSIDS <> NIL 
		oClone:oWSIDS := {}
		aEval( ::oWSIDS , { |x| aadd( oClone:oWSIDS , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPSEND WSCLIENT WSCLE_ARRAYOFIDS
	Local cSoap := ""
	aEval( ::oWSIDS , {|x| cSoap := cSoap  +  WSSoapValue("IDS", x , x , "IDS", .F. , .F., 0 , NIL, .F.)  } ) 
Return cSoap

// WSDL Data Structure ARRAYOFCLERET

WSSTRUCT WSCLE_ARRAYOFCLERET
	WSDATA   oWSCLERET                 AS WSCLE_CLERET OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSCLE_ARRAYOFCLERET
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSCLE_ARRAYOFCLERET
	::oWSCLERET            := {} // Array Of  WSCLE_CLERET():New()
Return

WSMETHOD CLONE WSCLIENT WSCLE_ARRAYOFCLERET
	Local oClone := WSCLE_ARRAYOFCLERET():NEW()
	oClone:oWSCLERET := NIL
	If ::oWSCLERET <> NIL 
		oClone:oWSCLERET := {}
		aEval( ::oWSCLERET , { |x| aadd( oClone:oWSCLERET , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSCLE_ARRAYOFCLERET
	Local nRElem1, oNodes1, nTElem1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNodes1 :=  WSAdvValue( oResponse,"_CLERET","CLERET",{},NIL,.T.,"O",NIL,NIL) 
	nTElem1 := len(oNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( oNodes1[nRElem1] )
			aadd(::oWSCLERET , WSCLE_CLERET():New() )
			::oWSCLERET[len(::oWSCLERET)]:SoapRecv(oNodes1[nRElem1])
		Endif
	Next
Return

// WSDL Data Structure CLE

WSSTRUCT WSCLE_CLE
	WSDATA   cID                       AS string OPTIONAL
	WSDATA   cMSG                      AS string OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSCLE_CLE
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSCLE_CLE
Return

WSMETHOD CLONE WSCLIENT WSCLE_CLE
	Local oClone := WSCLE_CLE():NEW()
	oClone:cID                  := ::cID
	oClone:cMSG                 := ::cMSG
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSCLE_CLE
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cID                :=  WSAdvValue( oResponse,"_ID","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cMSG               :=  WSAdvValue( oResponse,"_MSG","string",NIL,NIL,NIL,"S",NIL,NIL) 
Return

// WSDL Data Structure IDS

WSSTRUCT WSCLE_IDS
	WSDATA   cID                       AS string
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSCLE_IDS
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSCLE_IDS
Return

WSMETHOD CLONE WSCLIENT WSCLE_IDS
	Local oClone := WSCLE_IDS():NEW()
	oClone:cID                  := ::cID
Return oClone

WSMETHOD SOAPSEND WSCLIENT WSCLE_IDS
	Local cSoap := ""
	cSoap += WSSoapValue("ID", ::cID, ::cID , "string", .T. , .F., 0 , NIL, .F.) 
Return cSoap

// WSDL Data Structure CLERET

WSSTRUCT WSCLE_CLERET
	WSDATA   nAMBIENTE                 AS integer
	WSDATA   nCHVCLE                   AS integer
	WSDATA   dDATACLE                  AS date OPTIONAL
	WSDATA   dDATAERP                  AS date OPTIONAL
	WSDATA   cDESCRICAO                AS string
	WSDATA   cID                       AS string
	WSDATA   nSTATUS_SEF               AS integer
	WSDATA   nSTATUS_TSS               AS integer
	WSDATA   cXML_ERP                  AS base64Binary
	WSDATA   cXML_RET                  AS base64Binary OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT WSCLE_CLERET
	::Init()
Return Self

WSMETHOD INIT WSCLIENT WSCLE_CLERET
Return

WSMETHOD CLONE WSCLIENT WSCLE_CLERET
	Local oClone := WSCLE_CLERET():NEW()
	oClone:nAMBIENTE            := ::nAMBIENTE
	oClone:nCHVCLE              := ::nCHVCLE
	oClone:dDATACLE             := ::dDATACLE
	oClone:dDATAERP             := ::dDATAERP
	oClone:cDESCRICAO           := ::cDESCRICAO
	oClone:cID                  := ::cID
	oClone:nSTATUS_SEF          := ::nSTATUS_SEF
	oClone:nSTATUS_TSS          := ::nSTATUS_TSS
	oClone:cXML_ERP             := ::cXML_ERP
	oClone:cXML_RET             := ::cXML_RET
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT WSCLE_CLERET
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::nAMBIENTE          :=  WSAdvValue( oResponse,"_AMBIENTE","integer",NIL,"Property nAMBIENTE as s:integer on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::nCHVCLE            :=  WSAdvValue( oResponse,"_CHVCLE","integer",NIL,"Property nCHVCLE as s:integer on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::dDATACLE           :=  WSAdvValue( oResponse,"_DATACLE","date",NIL,NIL,NIL,"D",NIL,NIL) 
	::dDATAERP           :=  WSAdvValue( oResponse,"_DATAERP","date",NIL,NIL,NIL,"D",NIL,NIL) 
	::cDESCRICAO         :=  WSAdvValue( oResponse,"_DESCRICAO","string",NIL,"Property cDESCRICAO as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cID                :=  WSAdvValue( oResponse,"_ID","string",NIL,"Property cID as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::nSTATUS_SEF        :=  WSAdvValue( oResponse,"_STATUS_SEF","integer",NIL,"Property nSTATUS_SEF as s:integer on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::nSTATUS_TSS        :=  WSAdvValue( oResponse,"_STATUS_TSS","integer",NIL,"Property nSTATUS_TSS as s:integer on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::cXML_ERP           :=  WSAdvValue( oResponse,"_XML_ERP","base64Binary",NIL,"Property cXML_ERP as s:base64Binary on SOAP Response not found.",NIL,"SB",NIL,NIL) 
	::cXML_RET           :=  WSAdvValue( oResponse,"_XML_RET","base64Binary",NIL,NIL,NIL,"SB",NIL,NIL) 
Return
