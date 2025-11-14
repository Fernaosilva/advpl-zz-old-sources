#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    http://localhost:8111/tsm/TSMNFE.apw?WSDL
Gerado em        08/12/10 14:46:04
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.100712
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _CYWWXIM ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSTSMNFE
------------------------------------------------------------------------------- */

WSCLIENT WSTSMNFE

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD TRANSMITENFE

	WSDATA   _URL                      AS String
	WSDATA   cUSERTOKEN                AS string
	WSDATA   cURL                      AS string
	WSDATA   cCNPJ                     AS string
	WSDATA   cCPF                      AS string
	WSDATA   cIE                       AS string
	WSDATA   cUF                       AS string
	WSDATA   oWSNFE                    AS TSMNFE_NFE
	WSDATA   oWSTRANSMITENFERESULT     AS TSMNFE_ARRAYOFNFESID

	// Estruturas mantidas por compatibilidade - NÃO USAR
	//WSDATA   oWSNFE                    AS TSMNFE_NFE

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSTSMNFE
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.100601A-20100707] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSTSMNFE
	::oWSNFE             := TSMNFE_NFE():New()
	::oWSTRANSMITENFERESULT := TSMNFE_ARRAYOFNFESID():New()

	// Estruturas mantidas por compatibilidade - NÃO USAR
	::oWSNFE             := ::oWSNFE
Return

WSMETHOD RESET WSCLIENT WSTSMNFE
	::cUSERTOKEN         := NIL 
	::cURL               := NIL 
	::cCNPJ              := NIL 
	::cCPF               := NIL 
	::cIE                := NIL 
	::cUF                := NIL 
	::oWSNFE             := NIL 
	::oWSTRANSMITENFERESULT := NIL 

	// Estruturas mantidas por compatibilidade - NÃO USAR
	::oWSNFE             := NIL
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSTSMNFE
Local oClone := WSTSMNFE():New()
	oClone:_URL          := ::_URL 
	oClone:cUSERTOKEN    := ::cUSERTOKEN
	oClone:cURL          := ::cURL
	oClone:cCNPJ         := ::cCNPJ
	oClone:cCPF          := ::cCPF
	oClone:cIE           := ::cIE
	oClone:cUF           := ::cUF
	oClone:oWSNFE        :=  IIF(::oWSNFE = NIL , NIL ,::oWSNFE:Clone() )
	oClone:oWSTRANSMITENFERESULT :=  IIF(::oWSTRANSMITENFERESULT = NIL , NIL ,::oWSTRANSMITENFERESULT:Clone() )

	// Estruturas mantidas por compatibilidade - NÃO USAR
	oClone:oWSNFE        := oClone:oWSNFE
Return oClone

// WSDL Method TRANSMITENFE of Service WSTSMNFE

WSMETHOD TRANSMITENFE WSSEND cUSERTOKEN,cURL,cCNPJ,cCPF,cIE,cUF,oWSNFE WSRECEIVE oWSTRANSMITENFERESULT WSCLIENT WSTSMNFE
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<TRANSMITENFE xmlns="http://localhost:8111/tsmnfe.apw">'
cSoap += WSSoapValue("USERTOKEN", ::cUSERTOKEN, cUSERTOKEN , "string", .T. , .F., 0 , NIL, .T.) 
cSoap += WSSoapValue("URL", ::cURL, cURL , "string", .F. , .F., 0 , NIL, .T.) 
cSoap += WSSoapValue("CNPJ", ::cCNPJ, cCNPJ , "string", .F. , .F., 0 , NIL, .T.) 
cSoap += WSSoapValue("CPF", ::cCPF, cCPF , "string", .F. , .F., 0 , NIL, .T.) 
cSoap += WSSoapValue("IE", ::cIE, cIE , "string", .F. , .F., 0 , NIL, .T.) 
cSoap += WSSoapValue("UF", ::cUF, cUF , "string", .T. , .F., 0 , NIL, .T.) 
cSoap += WSSoapValue("NFE", ::oWSNFE, oWSNFE , "NFE", .T. , .F., 0 , NIL, .T.) 
cSoap += "</TRANSMITENFE>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://localhost:8111/tsmnfe.apw/TRANSMITENFE",; 
	"DOCUMENT","http://localhost:8111/tsmnfe.apw",,"1.031217",; 
	"http://localhost:8111/tsm/TSMNFE.apw")

::Init()
::oWSTRANSMITENFERESULT:SoapRecv( WSAdvValue( oXmlRet,"_TRANSMITENFERESPONSE:_TRANSMITENFERESULT","ARRAYOFNFESID",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.


// WSDL Data Structure NFE

WSSTRUCT TSMNFE_NFE
	WSDATA   oWSNOTAS                  AS TSMNFE_ARRAYOFNFES
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT TSMNFE_NFE
	::Init()
Return Self

WSMETHOD INIT WSCLIENT TSMNFE_NFE
Return

WSMETHOD CLONE WSCLIENT TSMNFE_NFE
	Local oClone := TSMNFE_NFE():NEW()
	oClone:oWSNOTAS             := IIF(::oWSNOTAS = NIL , NIL , ::oWSNOTAS:Clone() )
Return oClone

WSMETHOD SOAPSEND WSCLIENT TSMNFE_NFE
	Local cSoap := ""
	cSoap += WSSoapValue("NOTAS", ::oWSNOTAS, ::oWSNOTAS , "ARRAYOFNFES", .T. , .F., 0 , NIL, .T.) 
Return cSoap

// WSDL Data Structure ARRAYOFNFESID

WSSTRUCT TSMNFE_ARRAYOFNFESID
	WSDATA   oWSNFESID                 AS TSMNFE_NFESID OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT TSMNFE_ARRAYOFNFESID
	::Init()
Return Self

WSMETHOD INIT WSCLIENT TSMNFE_ARRAYOFNFESID
	::oWSNFESID            := {} // Array Of  TSMNFE_NFESID():New()
Return

WSMETHOD CLONE WSCLIENT TSMNFE_ARRAYOFNFESID
	Local oClone := TSMNFE_ARRAYOFNFESID():NEW()
	oClone:oWSNFESID := NIL
	If ::oWSNFESID <> NIL 
		oClone:oWSNFESID := {}
		aEval( ::oWSNFESID , { |x| aadd( oClone:oWSNFESID , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT TSMNFE_ARRAYOFNFESID
	Local nRElem1, oNodes1, nTElem1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNodes1 :=  WSAdvValue( oResponse,"_NFESID","NFESID",{},NIL,.T.,"O",NIL,NIL) 
	nTElem1 := len(oNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( oNodes1[nRElem1] )
			aadd(::oWSNFESID , TSMNFE_NFESID():New() )
			::oWSNFESID[len(::oWSNFESID)]:SoapRecv(oNodes1[nRElem1])
		Endif
	Next
Return

// WSDL Data Structure ARRAYOFNFES

WSSTRUCT TSMNFE_ARRAYOFNFES
	WSDATA   oWSNFES                   AS TSMNFE_NFES OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT TSMNFE_ARRAYOFNFES
	::Init()
Return Self

WSMETHOD INIT WSCLIENT TSMNFE_ARRAYOFNFES
	::oWSNFES              := {} // Array Of  TSMNFE_NFES():New()
Return

WSMETHOD CLONE WSCLIENT TSMNFE_ARRAYOFNFES
	Local oClone := TSMNFE_ARRAYOFNFES():NEW()
	oClone:oWSNFES := NIL
	If ::oWSNFES <> NIL 
		oClone:oWSNFES := {}
		aEval( ::oWSNFES , { |x| aadd( oClone:oWSNFES , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPSEND WSCLIENT TSMNFE_ARRAYOFNFES
	Local cSoap := ""
	aEval( ::oWSNFES , {|x| cSoap := cSoap  +  WSSoapValue("NFES", x , x , "NFES", .F. , .F., 0 , NIL, .T.)  } ) 
Return cSoap

// WSDL Data Structure NFESID

WSSTRUCT TSMNFE_NFESID
	WSDATA   cID                       AS string OPTIONAL
	WSDATA   cMSG                      AS string OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT TSMNFE_NFESID
	::Init()
Return Self

WSMETHOD INIT WSCLIENT TSMNFE_NFESID
Return

WSMETHOD CLONE WSCLIENT TSMNFE_NFESID
	Local oClone := TSMNFE_NFESID():NEW()
	oClone:cID                  := ::cID
	oClone:cMSG                 := ::cMSG
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT TSMNFE_NFESID
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cID                :=  WSAdvValue( oResponse,"_ID","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cMSG               :=  WSAdvValue( oResponse,"_MSG","string",NIL,NIL,NIL,"S",NIL,NIL) 
Return

// WSDL Data Structure NFES

WSSTRUCT TSMNFE_NFES
	WSDATA   cID                       AS string
	WSDATA   cNFEXML                   AS base64Binary
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT TSMNFE_NFES
	::Init()
Return Self

WSMETHOD INIT WSCLIENT TSMNFE_NFES
Return

WSMETHOD CLONE WSCLIENT TSMNFE_NFES
	Local oClone := TSMNFE_NFES():NEW()
	oClone:cID                  := ::cID
	oClone:cNFEXML              := ::cNFEXML
Return oClone

WSMETHOD SOAPSEND WSCLIENT TSMNFE_NFES
	Local cSoap := ""
	cSoap += WSSoapValue("ID", ::cID, ::cID , "string", .T. , .F., 0 , NIL, .T.) 
	cSoap += WSSoapValue("NFEXML", ::cNFEXML, ::cNFEXML , "base64Binary", .T. , .F., 0 , NIL, .T.) 
Return cSoap


