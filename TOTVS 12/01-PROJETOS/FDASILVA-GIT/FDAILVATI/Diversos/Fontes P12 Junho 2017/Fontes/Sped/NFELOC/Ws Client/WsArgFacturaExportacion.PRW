#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    http://wswhomo.afip.gov.ar/wsfex/service.asmx?wsdl
Gerado em        03/31/10 15:02:37
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.090116
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _BSPVFJQ ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSArgFacturaExport
------------------------------------------------------------------------------- */

WSCLIENT WSArgFacturaExport

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD FEXAuthorize
	WSMETHOD FEXGetCMP
	WSMETHOD FEXGetPARAM_Tipo_Cbte
	WSMETHOD FEXGetPARAM_Tipo_Expo
	WSMETHOD FEXGetPARAM_Incoterms
	WSMETHOD FEXGetPARAM_Idiomas
	WSMETHOD FEXGetPARAM_UMed
	WSMETHOD FEXGetPARAM_DST_pais
	WSMETHOD FEXGetPARAM_DST_CUIT
	WSMETHOD FEXGetPARAM_MON
	WSMETHOD FEXGetLast_CMP
	WSMETHOD FEXDummy
	WSMETHOD FEXGetPARAM_Ctz
	WSMETHOD FEXGetLast_ID
	WSMETHOD FEXGetPARAM_PtoVenta
	WSMETHOD FEXCheck_Permiso

	WSDATA   _URL                      AS String
	WSDATA   oWSAuth                   AS Service_ClsFEXAuthRequest
	WSDATA   cWSCmp                    AS STRING
	WSDATA   oWSFEXAuthorizeResult     AS Service_FEXResponseAuthorize
	WSDATA   oWSFEXGetCMPResult        AS Service_FEXGetCMPResponse
	WSDATA   oWSFEXGetPARAM_Tipo_CbteResult AS Service_FEXResponse_Tipo_Cbte
	WSDATA   oWSFEXGetPARAM_Tipo_ExpoResult AS Service_FEXResponse_Tex
	WSDATA   oWSFEXGetPARAM_IncotermsResult AS Service_FEXResponse_Inc
	WSDATA   oWSFEXGetPARAM_IdiomasResult AS Service_FEXResponse_Idi
	WSDATA   oWSFEXGetPARAM_UMedResult AS Service_FEXResponse_Umed
	WSDATA   oWSFEXGetPARAM_DST_paisResult AS Service_FEXResponse_DST_pais
	WSDATA   oWSFEXGetPARAM_DST_CUITResult AS Service_FEXResponse_DST_cuit
	WSDATA   oWSFEXGetPARAM_MONResult  AS Service_FEXResponse_Mon
	WSDATA   oWSFEXGetLast_CMPResult   AS Service_FEXResponseLast_CMP
	WSDATA   oWSFEXDummyResult         AS Service_DummyResponse
	WSDATA   cMon_id                   AS string
	WSDATA   oWSFEXGetPARAM_CtzResult  AS Service_FEXResponse_Ctz
	WSDATA   oWSFEXGetLast_IDResult    AS Service_FEXResponse_LastID
	WSDATA   oWSFEXGetPARAM_PtoVentaResult AS Service_FEXResponse_PtoVenta
	WSDATA   cID_Permiso               AS string
	WSDATA   nDst_merc                 AS int
	WSDATA   oWSFEXCheck_PermisoResult AS Service_FEXResponse_CheckPermiso

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSArgFacturaExport
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.090818P-20100325] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSArgFacturaExport
	::oWSAuth            := Service_CLSFEXAUTHREQUEST():New()
	::oWSFEXAuthorizeResult := Service_FEXRESPONSEAUTHORIZE():New()
	::oWSFEXGetCMPResult := Service_FEXGETCMPRESPONSE():New()
	::oWSFEXGetPARAM_Tipo_CbteResult := Service_FEXRESPONSE_TIPO_CBTE():New()
	::oWSFEXGetPARAM_Tipo_ExpoResult := Service_FEXRESPONSE_TEX():New()
	::oWSFEXGetPARAM_IncotermsResult := Service_FEXRESPONSE_INC():New()
	::oWSFEXGetPARAM_IdiomasResult := Service_FEXRESPONSE_IDI():New()
	::oWSFEXGetPARAM_UMedResult := Service_FEXRESPONSE_UMED():New()
	::oWSFEXGetPARAM_DST_paisResult := Service_FEXRESPONSE_DST_PAIS():New()
	::oWSFEXGetPARAM_DST_CUITResult := Service_FEXRESPONSE_DST_CUIT():New()
	::oWSFEXGetPARAM_MONResult := Service_FEXRESPONSE_MON():New()
	::oWSFEXGetLast_CMPResult := Service_FEXRESPONSELAST_CMP():New()
	::oWSFEXDummyResult  := Service_DUMMYRESPONSE():New()
	::oWSFEXGetPARAM_CtzResult := Service_FEXRESPONSE_CTZ():New()
	::oWSFEXGetLast_IDResult := Service_FEXRESPONSE_LASTID():New()
	::oWSFEXGetPARAM_PtoVentaResult := Service_FEXRESPONSE_PTOVENTA():New()
	::oWSFEXCheck_PermisoResult := Service_FEXRESPONSE_CHECKPERMISO():New()
Return

WSMETHOD RESET WSCLIENT WSArgFacturaExport
	::oWSAuth            := NIL 
	::cWSCmp             := NIL 
	::oWSFEXAuthorizeResult := NIL 
	::oWSFEXGetCMPResult := NIL 
	::oWSFEXGetPARAM_Tipo_CbteResult := NIL 
	::oWSFEXGetPARAM_Tipo_ExpoResult := NIL 
	::oWSFEXGetPARAM_IncotermsResult := NIL 
	::oWSFEXGetPARAM_IdiomasResult := NIL 
	::oWSFEXGetPARAM_UMedResult := NIL 
	::oWSFEXGetPARAM_DST_paisResult := NIL 
	::oWSFEXGetPARAM_DST_CUITResult := NIL 
	::oWSFEXGetPARAM_MONResult := NIL 
	::oWSFEXGetLast_CMPResult := NIL 
	::oWSFEXDummyResult  := NIL 
	::cMon_id            := NIL 
	::oWSFEXGetPARAM_CtzResult := NIL 
	::oWSFEXGetLast_IDResult := NIL 
	::oWSFEXGetPARAM_PtoVentaResult := NIL 
	::cID_Permiso        := NIL 
	::nDst_merc          := NIL 
	::oWSFEXCheck_PermisoResult := NIL 
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSArgFacturaExport
Local oClone := WSArgFacturaExport():New()
	oClone:_URL          := ::_URL 
	oClone:oWSAuth       :=  IIF(::oWSAuth = NIL , NIL ,::oWSAuth:Clone() )
	oClone:cWSCmp        :=  IIF(::oWSCmp = NIL , NIL ,::oWSCmp:Clone() )
	oClone:oWSFEXAuthorizeResult :=  IIF(::oWSFEXAuthorizeResult = NIL , NIL ,::oWSFEXAuthorizeResult:Clone() )
	oClone:oWSFEXGetCMPResult :=  IIF(::oWSFEXGetCMPResult = NIL , NIL ,::oWSFEXGetCMPResult:Clone() )
	oClone:oWSFEXGetPARAM_Tipo_CbteResult :=  IIF(::oWSFEXGetPARAM_Tipo_CbteResult = NIL , NIL ,::oWSFEXGetPARAM_Tipo_CbteResult:Clone() )
	oClone:oWSFEXGetPARAM_Tipo_ExpoResult :=  IIF(::oWSFEXGetPARAM_Tipo_ExpoResult = NIL , NIL ,::oWSFEXGetPARAM_Tipo_ExpoResult:Clone() )
	oClone:oWSFEXGetPARAM_IncotermsResult :=  IIF(::oWSFEXGetPARAM_IncotermsResult = NIL , NIL ,::oWSFEXGetPARAM_IncotermsResult:Clone() )
	oClone:oWSFEXGetPARAM_IdiomasResult :=  IIF(::oWSFEXGetPARAM_IdiomasResult = NIL , NIL ,::oWSFEXGetPARAM_IdiomasResult:Clone() )
	oClone:oWSFEXGetPARAM_UMedResult :=  IIF(::oWSFEXGetPARAM_UMedResult = NIL , NIL ,::oWSFEXGetPARAM_UMedResult:Clone() )
	oClone:oWSFEXGetPARAM_DST_paisResult :=  IIF(::oWSFEXGetPARAM_DST_paisResult = NIL , NIL ,::oWSFEXGetPARAM_DST_paisResult:Clone() )
	oClone:oWSFEXGetPARAM_DST_CUITResult :=  IIF(::oWSFEXGetPARAM_DST_CUITResult = NIL , NIL ,::oWSFEXGetPARAM_DST_CUITResult:Clone() )
	oClone:oWSFEXGetPARAM_MONResult :=  IIF(::oWSFEXGetPARAM_MONResult = NIL , NIL ,::oWSFEXGetPARAM_MONResult:Clone() )
	oClone:oWSFEXGetLast_CMPResult :=  IIF(::oWSFEXGetLast_CMPResult = NIL , NIL ,::oWSFEXGetLast_CMPResult:Clone() )
	oClone:oWSFEXDummyResult :=  IIF(::oWSFEXDummyResult = NIL , NIL ,::oWSFEXDummyResult:Clone() )
	oClone:cMon_id       := ::cMon_id
	oClone:oWSFEXGetPARAM_CtzResult :=  IIF(::oWSFEXGetPARAM_CtzResult = NIL , NIL ,::oWSFEXGetPARAM_CtzResult:Clone() )
	oClone:oWSFEXGetLast_IDResult :=  IIF(::oWSFEXGetLast_IDResult = NIL , NIL ,::oWSFEXGetLast_IDResult:Clone() )
	oClone:oWSFEXGetPARAM_PtoVentaResult :=  IIF(::oWSFEXGetPARAM_PtoVentaResult = NIL , NIL ,::oWSFEXGetPARAM_PtoVentaResult:Clone() )
	oClone:cID_Permiso   := ::cID_Permiso
	oClone:nDst_merc     := ::nDst_merc
	oClone:oWSFEXCheck_PermisoResult :=  IIF(::oWSFEXCheck_PermisoResult = NIL , NIL ,::oWSFEXCheck_PermisoResult:Clone() )
Return oClone

// WSDL Method FEXAuthorize of Service WSArgFacturaExport

WSMETHOD FEXAuthorize WSSEND oWSAuth,cWSCmp WSRECEIVE oWSFEXAuthorizeResult WSCLIENT WSArgFacturaExport
Local cSoap := "" , oXmlRet		

BEGIN WSMETHOD

cSoap += '<FEXAuthorize xmlns="http://ar.gov.afip.dif.fex/">'
cSoap += WSSoapValue("Auth", ::oWSAuth, oWSAuth , "ClsFEXAuthRequest", .F. , .F., 0 , NIL, .F.) 
cSoap += ::cWSCmp
//cSoap += WSSoapValue("Cmp", ::cWSCmp, cWSCmp , "String", .F. , .F., 0 , NIL, .F.) 
cSoap += "</FEXAuthorize>"      	

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://ar.gov.afip.dif.fex/FEXAuthorize",; 
	"DOCUMENT","http://ar.gov.afip.dif.fex/",,,; 
	"http://wswhomo.afip.gov.ar/wsfex/service.asmx")

::Init()
::oWSFEXAuthorizeResult:SoapRecv( WSAdvValue( oXmlRet,"_FEXAUTHORIZERESPONSE:_FEXAUTHORIZERESULT","FEXResponseAuthorize",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method FEXGetCMP of Service WSArgFacturaExport

WSMETHOD FEXGetCMP WSSEND oWSAuth,cWSCmp WSRECEIVE oWSFEXGetCMPResult WSCLIENT WSArgFacturaExport
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<FEXGetCMP xmlns="http://ar.gov.afip.dif.fex/">'
cSoap += WSSoapValue("Auth", ::oWSAuth, oWSAuth , "ClsFEXAuthRequest", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("Cmp", ::cWSCmp, cWSCmp , "String", .F. , .F., 0 , NIL, .F.) 
cSoap += "</FEXGetCMP>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://ar.gov.afip.dif.fex/FEXGetCMP",; 
	"DOCUMENT","http://ar.gov.afip.dif.fex/",,,; 
	"http://wswhomo.afip.gov.ar/wsfex/service.asmx")

::Init()
::oWSFEXGetCMPResult:= ( WSAdvValue( oXmlRet,"_FEXGETCMPRESPONSE:_FEXGETCMPRESULT","String",NIL,NIL,NIL,NIL,NIL,NIL) )


END WSMETHOD
oXmlRet := NIL
Return .T.

// WSDL Method FEXGetPARAM_Tipo_Cbte of Service WSArgFacturaExport

WSMETHOD FEXGetPARAM_Tipo_Cbte WSSEND oWSAuth WSRECEIVE oWSFEXGetPARAM_Tipo_CbteResult WSCLIENT WSArgFacturaExport
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<FEXGetPARAM_Tipo_Cbte xmlns="http://ar.gov.afip.dif.fex/">'
cSoap += WSSoapValue("Auth", ::oWSAuth, oWSAuth , "ClsFEXAuthRequest", .F. , .F., 0 , NIL, .F.) 
cSoap += "</FEXGetPARAM_Tipo_Cbte>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://ar.gov.afip.dif.fex/FEXGetPARAM_Tipo_Cbte",; 
	"DOCUMENT","http://ar.gov.afip.dif.fex/",,,; 
	"http://wswhomo.afip.gov.ar/wsfex/service.asmx")

::Init()
::oWSFEXGetPARAM_Tipo_CbteResult:SoapRecv( WSAdvValue( oXmlRet,"_FEXGETPARAM_TIPO_CBTERESPONSE:_FEXGETPARAM_TIPO_CBTERESULT","FEXResponse_Tipo_Cbte",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method FEXGetPARAM_Tipo_Expo of Service WSArgFacturaExport

WSMETHOD FEXGetPARAM_Tipo_Expo WSSEND oWSAuth WSRECEIVE oWSFEXGetPARAM_Tipo_ExpoResult WSCLIENT WSArgFacturaExport
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<FEXGetPARAM_Tipo_Expo xmlns="http://ar.gov.afip.dif.fex/">'
cSoap += WSSoapValue("Auth", ::oWSAuth, oWSAuth , "ClsFEXAuthRequest", .F. , .F., 0 , NIL, .F.) 
cSoap += "</FEXGetPARAM_Tipo_Expo>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://ar.gov.afip.dif.fex/FEXGetPARAM_Tipo_Expo",; 
	"DOCUMENT","http://ar.gov.afip.dif.fex/",,,; 
	"http://wswhomo.afip.gov.ar/wsfex/service.asmx")

::Init()
::oWSFEXGetPARAM_Tipo_ExpoResult:SoapRecv( WSAdvValue( oXmlRet,"_FEXGETPARAM_TIPO_EXPORESPONSE:_FEXGETPARAM_TIPO_EXPORESULT","FEXResponse_Tex",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method FEXGetPARAM_Incoterms of Service WSArgFacturaExport

WSMETHOD FEXGetPARAM_Incoterms WSSEND oWSAuth WSRECEIVE oWSFEXGetPARAM_IncotermsResult WSCLIENT WSArgFacturaExport
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<FEXGetPARAM_Incoterms xmlns="http://ar.gov.afip.dif.fex/">'
cSoap += WSSoapValue("Auth", ::oWSAuth, oWSAuth , "ClsFEXAuthRequest", .F. , .F., 0 , NIL, .F.) 
cSoap += "</FEXGetPARAM_Incoterms>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://ar.gov.afip.dif.fex/FEXGetPARAM_Incoterms",; 
	"DOCUMENT","http://ar.gov.afip.dif.fex/",,,; 
	"http://wswhomo.afip.gov.ar/wsfex/service.asmx")

::Init()
::oWSFEXGetPARAM_IncotermsResult:SoapRecv( WSAdvValue( oXmlRet,"_FEXGETPARAM_INCOTERMSRESPONSE:_FEXGETPARAM_INCOTERMSRESULT","FEXResponse_Inc",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method FEXGetPARAM_Idiomas of Service WSArgFacturaExport

WSMETHOD FEXGetPARAM_Idiomas WSSEND oWSAuth WSRECEIVE oWSFEXGetPARAM_IdiomasResult WSCLIENT WSArgFacturaExport
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<FEXGetPARAM_Idiomas xmlns="http://ar.gov.afip.dif.fex/">'
cSoap += WSSoapValue("Auth", ::oWSAuth, oWSAuth , "ClsFEXAuthRequest", .F. , .F., 0 , NIL, .F.) 
cSoap += "</FEXGetPARAM_Idiomas>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://ar.gov.afip.dif.fex/FEXGetPARAM_Idiomas",; 
	"DOCUMENT","http://ar.gov.afip.dif.fex/",,,; 
	"http://wswhomo.afip.gov.ar/wsfex/service.asmx")

::Init()
::oWSFEXGetPARAM_IdiomasResult:SoapRecv( WSAdvValue( oXmlRet,"_FEXGETPARAM_IDIOMASRESPONSE:_FEXGETPARAM_IDIOMASRESULT","FEXResponse_Idi",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method FEXGetPARAM_UMed of Service WSArgFacturaExport

WSMETHOD FEXGetPARAM_UMed WSSEND oWSAuth WSRECEIVE oWSFEXGetPARAM_UMedResult WSCLIENT WSArgFacturaExport
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<FEXGetPARAM_UMed xmlns="http://ar.gov.afip.dif.fex/">'
cSoap += WSSoapValue("Auth", ::oWSAuth, oWSAuth , "ClsFEXAuthRequest", .F. , .F., 0 , NIL, .F.) 
cSoap += "</FEXGetPARAM_UMed>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://ar.gov.afip.dif.fex/FEXGetPARAM_UMed",; 
	"DOCUMENT","http://ar.gov.afip.dif.fex/",,,; 
	"http://wswhomo.afip.gov.ar/wsfex/service.asmx")

::Init()
::oWSFEXGetPARAM_UMedResult:SoapRecv( WSAdvValue( oXmlRet,"_FEXGETPARAM_UMEDRESPONSE:_FEXGETPARAM_UMEDRESULT","FEXResponse_Umed",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method FEXGetPARAM_DST_pais of Service WSArgFacturaExport

WSMETHOD FEXGetPARAM_DST_pais WSSEND oWSAuth WSRECEIVE oWSFEXGetPARAM_DST_paisResult WSCLIENT WSArgFacturaExport
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<FEXGetPARAM_DST_pais xmlns="http://ar.gov.afip.dif.fex/">'
cSoap += WSSoapValue("Auth", ::oWSAuth, oWSAuth , "ClsFEXAuthRequest", .F. , .F., 0 , NIL, .F.) 
cSoap += "</FEXGetPARAM_DST_pais>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://ar.gov.afip.dif.fex/FEXGetPARAM_DST_pais",; 
	"DOCUMENT","http://ar.gov.afip.dif.fex/",,,; 
	"http://wswhomo.afip.gov.ar/wsfex/service.asmx")

::Init()
::oWSFEXGetPARAM_DST_paisResult:SoapRecv( WSAdvValue( oXmlRet,"_FEXGETPARAM_DST_PAISRESPONSE:_FEXGETPARAM_DST_PAISRESULT","FEXResponse_DST_pais",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method FEXGetPARAM_DST_CUIT of Service WSArgFacturaExport

WSMETHOD FEXGetPARAM_DST_CUIT WSSEND oWSAuth WSRECEIVE oWSFEXGetPARAM_DST_CUITResult WSCLIENT WSArgFacturaExport
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<FEXGetPARAM_DST_CUIT xmlns="http://ar.gov.afip.dif.fex/">'
cSoap += WSSoapValue("Auth", ::oWSAuth, oWSAuth , "ClsFEXAuthRequest", .F. , .F., 0 , NIL, .F.) 
cSoap += "</FEXGetPARAM_DST_CUIT>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://ar.gov.afip.dif.fex/FEXGetPARAM_DST_CUIT",; 
	"DOCUMENT","http://ar.gov.afip.dif.fex/",,,; 
	"http://wswhomo.afip.gov.ar/wsfex/service.asmx")

::Init()
::oWSFEXGetPARAM_DST_CUITResult:SoapRecv( WSAdvValue( oXmlRet,"_FEXGETPARAM_DST_CUITRESPONSE:_FEXGETPARAM_DST_CUITRESULT","FEXResponse_DST_cuit",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method FEXGetPARAM_MON of Service WSArgFacturaExport

WSMETHOD FEXGetPARAM_MON WSSEND oWSAuth WSRECEIVE oWSFEXGetPARAM_MONResult WSCLIENT WSArgFacturaExport
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<FEXGetPARAM_MON xmlns="http://ar.gov.afip.dif.fex/">'
cSoap += WSSoapValue("Auth", ::oWSAuth, oWSAuth , "ClsFEXAuthRequest", .F. , .F., 0 , NIL, .F.) 
cSoap += "</FEXGetPARAM_MON>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://ar.gov.afip.dif.fex/FEXGetPARAM_MON",; 
	"DOCUMENT","http://ar.gov.afip.dif.fex/",,,; 
	"http://wswhomo.afip.gov.ar/wsfex/service.asmx")

::Init()
::oWSFEXGetPARAM_MONResult:SoapRecv( WSAdvValue( oXmlRet,"_FEXGETPARAM_MONRESPONSE:_FEXGETPARAM_MONRESULT","FEXResponse_Mon",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method FEXGetLast_CMP of Service WSArgFacturaExport

WSMETHOD FEXGetLast_CMP WSSEND cWSCmp WSRECEIVE oWSFEXGetLast_CMPResult WSCLIENT WSArgFacturaExport
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<FEXGetLast_CMP xmlns="http://ar.gov.afip.dif.fex/">'
//cSoap += WSSoapValue("Auth", ::oWSAuth, oWSAuth , "ClsFEX_LastCMP", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("Auth", ::cWSCmp, cWSCmp , "String", .F. , .F., 0 , NIL, .F.)  
cSoap += "</FEXGetLast_CMP>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://ar.gov.afip.dif.fex/FEXGetLast_CMP",; 
	"DOCUMENT","http://ar.gov.afip.dif.fex/",,,; 
	"http://wswhomo.afip.gov.ar/wsfex/service.asmx")

::Init()
::oWSFEXGetLast_CMPResult:SoapRecv( WSAdvValue( oXmlRet,"_FEXGETLAST_CMPRESPONSE:_FEXGETLAST_CMPRESULT","FEXResponseLast_CMP",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method FEXDummy of Service WSArgFacturaExport

WSMETHOD FEXDummy WSSEND NULLPARAM WSRECEIVE oWSFEXDummyResult WSCLIENT WSArgFacturaExport
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<FEXDummy xmlns="http://ar.gov.afip.dif.fex/">'
cSoap += "</FEXDummy>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://ar.gov.afip.dif.fex/FEXDummy",; 
	"DOCUMENT","http://ar.gov.afip.dif.fex/",,,; 
	"http://wswhomo.afip.gov.ar/wsfex/service.asmx")

::Init()
::oWSFEXDummyResult:SoapRecv( WSAdvValue( oXmlRet,"_FEXDUMMYRESPONSE:_FEXDUMMYRESULT","DummyResponse",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method FEXGetPARAM_Ctz of Service WSArgFacturaExport

WSMETHOD FEXGetPARAM_Ctz WSSEND oWSAuth,cMon_id WSRECEIVE oWSFEXGetPARAM_CtzResult WSCLIENT WSArgFacturaExport
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<FEXGetPARAM_Ctz xmlns="http://ar.gov.afip.dif.fex/">'
cSoap += WSSoapValue("Auth", ::oWSAuth, oWSAuth , "ClsFEXAuthRequest", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("Mon_id", ::cMon_id, cMon_id , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</FEXGetPARAM_Ctz>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://ar.gov.afip.dif.fex/FEXGetPARAM_Ctz",; 
	"DOCUMENT","http://ar.gov.afip.dif.fex/",,,; 
	"http://wswhomo.afip.gov.ar/wsfex/service.asmx")

::Init()
::oWSFEXGetPARAM_CtzResult:SoapRecv( WSAdvValue( oXmlRet,"_FEXGETPARAM_CTZRESPONSE:_FEXGETPARAM_CTZRESULT","FEXResponse_Ctz",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method FEXGetLast_ID of Service WSArgFacturaExport

WSMETHOD FEXGetLast_ID WSSEND oWSAuth WSRECEIVE oWSFEXGetLast_IDResult WSCLIENT WSArgFacturaExport
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<FEXGetLast_ID xmlns="http://ar.gov.afip.dif.fex/">'
cSoap += WSSoapValue("Auth", ::oWSAuth, oWSAuth , "ClsFEXAuthRequest", .F. , .F., 0 , NIL, .F.) 
cSoap += "</FEXGetLast_ID>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://ar.gov.afip.dif.fex/FEXGetLast_ID",; 
	"DOCUMENT","http://ar.gov.afip.dif.fex/",,,; 
	"http://wswhomo.afip.gov.ar/wsfex/service.asmx")

::Init()
::oWSFEXGetLast_IDResult:SoapRecv( WSAdvValue( oXmlRet,"_FEXGETLAST_IDRESPONSE:_FEXGETLAST_IDRESULT","FEXResponse_LastID",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method FEXGetPARAM_PtoVenta of Service WSArgFacturaExport

WSMETHOD FEXGetPARAM_PtoVenta WSSEND oWSAuth WSRECEIVE oWSFEXGetPARAM_PtoVentaResult WSCLIENT WSArgFacturaExport
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<FEXGetPARAM_PtoVenta xmlns="http://ar.gov.afip.dif.fex/">'
cSoap += WSSoapValue("Auth", ::oWSAuth, oWSAuth , "ClsFEXAuthRequest", .F. , .F., 0 , NIL, .F.) 
cSoap += "</FEXGetPARAM_PtoVenta>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://ar.gov.afip.dif.fex/FEXGetPARAM_PtoVenta",; 
	"DOCUMENT","http://ar.gov.afip.dif.fex/",,,; 
	"http://wswhomo.afip.gov.ar/wsfex/service.asmx")

::Init()
::oWSFEXGetPARAM_PtoVentaResult:SoapRecv( WSAdvValue( oXmlRet,"_FEXGETPARAM_PTOVENTARESPONSE:_FEXGETPARAM_PTOVENTARESULT","FEXResponse_PtoVenta",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method FEXCheck_Permiso of Service WSArgFacturaExport

WSMETHOD FEXCheck_Permiso WSSEND oWSAuth,cID_Permiso,nDst_merc WSRECEIVE oWSFEXCheck_PermisoResult WSCLIENT WSArgFacturaExport
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<FEXCheck_Permiso xmlns="http://ar.gov.afip.dif.fex/">'
cSoap += WSSoapValue("Auth", ::oWSAuth, oWSAuth , "ClsFEXAuthRequest", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("ID_Permiso", ::cID_Permiso, cID_Permiso , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("Dst_merc", ::nDst_merc, nDst_merc , "int", .T. , .F., 0 , NIL, .F.) 
cSoap += "</FEXCheck_Permiso>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://ar.gov.afip.dif.fex/FEXCheck_Permiso",; 
	"DOCUMENT","http://ar.gov.afip.dif.fex/",,,; 
	"http://wswhomo.afip.gov.ar/wsfex/service.asmx")

::Init()
::oWSFEXCheck_PermisoResult:SoapRecv( WSAdvValue( oXmlRet,"_FEXCHECK_PERMISORESPONSE:_FEXCHECK_PERMISORESULT","FEXResponse_CheckPermiso",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.


// WSDL Data Structure ClsFEXAuthRequest

WSSTRUCT Service_ClsFEXAuthRequest
	WSDATA   cToken                    AS string OPTIONAL
	WSDATA   cSign                     AS string OPTIONAL
	WSDATA   nCuit                     AS long
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT Service_ClsFEXAuthRequest
	::Init()
Return Self

WSMETHOD INIT WSCLIENT Service_ClsFEXAuthRequest
Return

WSMETHOD CLONE WSCLIENT Service_ClsFEXAuthRequest
	Local oClone := Service_ClsFEXAuthRequest():NEW()
	oClone:cToken               := ::cToken
	oClone:cSign                := ::cSign
	oClone:nCuit                := ::nCuit
Return oClone

WSMETHOD SOAPSEND WSCLIENT Service_ClsFEXAuthRequest
	Local cSoap := ""
	cSoap += WSSoapValue("Token", ::cToken, ::cToken , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("Sign", ::cSign, ::cSign , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("Cuit", ::nCuit, ::nCuit , "long", .T. , .F., 0 , NIL, .F.) 
Return cSoap

// WSDL Data Structure ClsFEXRequest

WSSTRUCT Service_ClsFEXRequest
	WSDATA   nId                       AS long
	WSDATA   cFecha_cbte               AS string OPTIONAL
	WSDATA   nTipo_cbte                AS short
	WSDATA   nPunto_vta                AS short
	WSDATA   nCbte_nro                 AS long
	WSDATA   nTipo_expo                AS short
	WSDATA   cPermiso_existente        AS string OPTIONAL
	WSDATA   oWSPermisos               AS Service_ArrayOfPermiso OPTIONAL
	WSDATA   nDst_cmp                  AS short
	WSDATA   cCliente                  AS string OPTIONAL
	WSDATA   nCuit_pais_cliente        AS long
	WSDATA   cDomicilio_cliente        AS string OPTIONAL
	WSDATA   cId_impositivo            AS string OPTIONAL
	WSDATA   cMoneda_Id                AS string OPTIONAL
	WSDATA   nMoneda_ctz               AS double
	WSDATA   cObs_comerciales          AS string OPTIONAL
	WSDATA   nImp_total                AS double
	WSDATA   cObs                      AS string OPTIONAL
	WSDATA   oWSCmps_asoc              AS Service_ArrayOfCmp_asoc OPTIONAL
	WSDATA   cForma_pago               AS string OPTIONAL
	WSDATA   cIncoterms                AS string OPTIONAL
	WSDATA   cIncoterms_Ds             AS string OPTIONAL
	WSDATA   nIdioma_cbte              AS short
	WSDATA   oWSItems                  AS Service_ArrayOfItem OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT Service_ClsFEXRequest
	::Init()
Return Self

WSMETHOD INIT WSCLIENT Service_ClsFEXRequest
Return

WSMETHOD CLONE WSCLIENT Service_ClsFEXRequest
	Local oClone := Service_ClsFEXRequest():NEW()
	oClone:nId                  := ::nId
	oClone:cFecha_cbte          := ::cFecha_cbte
	oClone:nTipo_cbte           := ::nTipo_cbte
	oClone:nPunto_vta           := ::nPunto_vta
	oClone:nCbte_nro            := ::nCbte_nro
	oClone:nTipo_expo           := ::nTipo_expo
	oClone:cPermiso_existente   := ::cPermiso_existente
	oClone:oWSPermisos          := IIF(::oWSPermisos = NIL , NIL , ::oWSPermisos:Clone() )
	oClone:nDst_cmp             := ::nDst_cmp
	oClone:cCliente             := ::cCliente
	oClone:nCuit_pais_cliente   := ::nCuit_pais_cliente
	oClone:cDomicilio_cliente   := ::cDomicilio_cliente
	oClone:cId_impositivo       := ::cId_impositivo
	oClone:cMoneda_Id           := ::cMoneda_Id
	oClone:nMoneda_ctz          := ::nMoneda_ctz
	oClone:cObs_comerciales     := ::cObs_comerciales
	oClone:nImp_total           := ::nImp_total
	oClone:cObs                 := ::cObs
	oClone:oWSCmps_asoc         := IIF(::oWSCmps_asoc = NIL , NIL , ::oWSCmps_asoc:Clone() )
	oClone:cForma_pago          := ::cForma_pago
	oClone:cIncoterms           := ::cIncoterms
	oClone:cIncoterms_Ds        := ::cIncoterms_Ds
	oClone:nIdioma_cbte         := ::nIdioma_cbte
	oClone:oWSItems             := IIF(::oWSItems = NIL , NIL , ::oWSItems:Clone() )
Return oClone

WSMETHOD SOAPSEND WSCLIENT Service_ClsFEXRequest
	Local cSoap := ""
	cSoap += WSSoapValue("Id", ::nId, ::nId , "long", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("Fecha_cbte", ::cFecha_cbte, ::cFecha_cbte , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("Tipo_cbte", ::nTipo_cbte, ::nTipo_cbte , "short", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("Punto_vta", ::nPunto_vta, ::nPunto_vta , "short", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("Cbte_nro", ::nCbte_nro, ::nCbte_nro , "long", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("Tipo_expo", ::nTipo_expo, ::nTipo_expo , "short", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("Permiso_existente", ::cPermiso_existente, ::cPermiso_existente , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("Permisos", ::oWSPermisos, ::oWSPermisos , "ArrayOfPermiso", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("Dst_cmp", ::nDst_cmp, ::nDst_cmp , "short", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("Cliente", ::cCliente, ::cCliente , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("Cuit_pais_cliente", ::nCuit_pais_cliente, ::nCuit_pais_cliente , "long", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("Domicilio_cliente", ::cDomicilio_cliente, ::cDomicilio_cliente , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("Id_impositivo", ::cId_impositivo, ::cId_impositivo , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("Moneda_Id", ::cMoneda_Id, ::cMoneda_Id , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("Moneda_ctz", ::nMoneda_ctz, ::nMoneda_ctz , "double", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("Obs_comerciales", ::cObs_comerciales, ::cObs_comerciales , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("Imp_total", ::nImp_total, ::nImp_total , "double", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("Obs", ::cObs, ::cObs , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("Cmps_asoc", ::oWSCmps_asoc, ::oWSCmps_asoc , "ArrayOfCmp_asoc", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("Forma_pago", ::cForma_pago, ::cForma_pago , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("Incoterms", ::cIncoterms, ::cIncoterms , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("Incoterms_Ds", ::cIncoterms_Ds, ::cIncoterms_Ds , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("Idioma_cbte", ::nIdioma_cbte, ::nIdioma_cbte , "short", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("Items", ::oWSItems, ::oWSItems , "ArrayOfItem", .F. , .F., 0 , NIL, .F.) 
Return cSoap

// WSDL Data Structure FEXResponseAuthorize

WSSTRUCT Service_FEXResponseAuthorize
	WSDATA   oWSFEXResultAuth          AS Service_ClsFEXOutAuthorize OPTIONAL
	WSDATA   oWSFEXErr                 AS Service_ClsFEXErr OPTIONAL
	WSDATA   oWSFEXEvents              AS Service_ClsFEXEvents OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT Service_FEXResponseAuthorize
	::Init()
Return Self

WSMETHOD INIT WSCLIENT Service_FEXResponseAuthorize
Return

WSMETHOD CLONE WSCLIENT Service_FEXResponseAuthorize
	Local oClone := Service_FEXResponseAuthorize():NEW()
	oClone:oWSFEXResultAuth     := IIF(::oWSFEXResultAuth = NIL , NIL , ::oWSFEXResultAuth:Clone() )
	oClone:oWSFEXErr            := IIF(::oWSFEXErr = NIL , NIL , ::oWSFEXErr:Clone() )
	oClone:oWSFEXEvents         := IIF(::oWSFEXEvents = NIL , NIL , ::oWSFEXEvents:Clone() )
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT Service_FEXResponseAuthorize
	Local oNode1
	Local oNode2
	Local oNode3
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNode1 :=  WSAdvValue( oResponse,"_FEXRESULTAUTH","ClsFEXOutAuthorize",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode1 != NIL
		::oWSFEXResultAuth := Service_ClsFEXOutAuthorize():New()
		::oWSFEXResultAuth:SoapRecv(oNode1)
	EndIf
	oNode2 :=  WSAdvValue( oResponse,"_FEXERR","ClsFEXErr",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode2 != NIL
		::oWSFEXErr := Service_ClsFEXErr():New()
		::oWSFEXErr:SoapRecv(oNode2)
	EndIf
	oNode3 :=  WSAdvValue( oResponse,"_FEXEVENTS","ClsFEXEvents",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode3 != NIL
		::oWSFEXEvents := Service_ClsFEXEvents():New()
		::oWSFEXEvents:SoapRecv(oNode3)
	EndIf
Return

// WSDL Data Structure FEXGetCMPResponse

WSSTRUCT Service_FEXGetCMPResponse
	WSDATA   oWSFEXResultGet           AS Service_ClsFEXGetCMPR OPTIONAL
	WSDATA   oWSFEXErr                 AS Service_ClsFEXErr OPTIONAL
	WSDATA   oWSFEXEvents              AS Service_ClsFEXEvents OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT Service_FEXGetCMPResponse
	::Init()
Return Self

WSMETHOD INIT WSCLIENT Service_FEXGetCMPResponse
Return

WSMETHOD CLONE WSCLIENT Service_FEXGetCMPResponse
	Local oClone := Service_FEXGetCMPResponse():NEW()
	oClone:oWSFEXResultGet      := IIF(::oWSFEXResultGet = NIL , NIL , ::oWSFEXResultGet:Clone() )
	oClone:oWSFEXErr            := IIF(::oWSFEXErr = NIL , NIL , ::oWSFEXErr:Clone() )
	oClone:oWSFEXEvents         := IIF(::oWSFEXEvents = NIL , NIL , ::oWSFEXEvents:Clone() )
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT Service_FEXGetCMPResponse
	Local oNode1
	Local oNode2
	Local oNode3
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNode1 :=  WSAdvValue( oResponse,"_FEXRESULTGET","ClsFEXGetCMPR",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode1 != NIL
		::oWSFEXResultGet := Service_ClsFEXGetCMPR():New()
		::oWSFEXResultGet:SoapRecv(oNode1)
	EndIf
	oNode2 :=  WSAdvValue( oResponse,"_FEXERR","ClsFEXErr",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode2 != NIL
		::oWSFEXErr := Service_ClsFEXErr():New()
		::oWSFEXErr:SoapRecv(oNode2)
	EndIf
	oNode3 :=  WSAdvValue( oResponse,"_FEXEVENTS","ClsFEXEvents",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode3 != NIL
		::oWSFEXEvents := Service_ClsFEXEvents():New()
		::oWSFEXEvents:SoapRecv(oNode3)
	EndIf
Return

// WSDL Data Structure FEXResponse_Tipo_Cbte

WSSTRUCT Service_FEXResponse_Tipo_Cbte
	WSDATA   oWSFEXResultGet           AS Service_ArrayOfClsFEXResponse_Tipo_Cbte OPTIONAL
	WSDATA   oWSFEXErr                 AS Service_ClsFEXErr OPTIONAL
	WSDATA   oWSFEXEvents              AS Service_ClsFEXEvents OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT Service_FEXResponse_Tipo_Cbte
	::Init()
Return Self

WSMETHOD INIT WSCLIENT Service_FEXResponse_Tipo_Cbte
Return

WSMETHOD CLONE WSCLIENT Service_FEXResponse_Tipo_Cbte
	Local oClone := Service_FEXResponse_Tipo_Cbte():NEW()
	oClone:oWSFEXResultGet      := IIF(::oWSFEXResultGet = NIL , NIL , ::oWSFEXResultGet:Clone() )
	oClone:oWSFEXErr            := IIF(::oWSFEXErr = NIL , NIL , ::oWSFEXErr:Clone() )
	oClone:oWSFEXEvents         := IIF(::oWSFEXEvents = NIL , NIL , ::oWSFEXEvents:Clone() )
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT Service_FEXResponse_Tipo_Cbte
	Local oNode1
	Local oNode2
	Local oNode3
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNode1 :=  WSAdvValue( oResponse,"_FEXRESULTGET","ArrayOfClsFEXResponse_Tipo_Cbte",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode1 != NIL
		::oWSFEXResultGet := Service_ArrayOfClsFEXResponse_Tipo_Cbte():New()
		::oWSFEXResultGet:SoapRecv(oNode1)
	EndIf
	oNode2 :=  WSAdvValue( oResponse,"_FEXERR","ClsFEXErr",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode2 != NIL
		::oWSFEXErr := Service_ClsFEXErr():New()
		::oWSFEXErr:SoapRecv(oNode2)
	EndIf
	oNode3 :=  WSAdvValue( oResponse,"_FEXEVENTS","ClsFEXEvents",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode3 != NIL
		::oWSFEXEvents := Service_ClsFEXEvents():New()
		::oWSFEXEvents:SoapRecv(oNode3)
	EndIf
Return

// WSDL Data Structure FEXResponse_Tex

WSSTRUCT Service_FEXResponse_Tex
	WSDATA   oWSFEXResultGet           AS Service_ArrayOfClsFEXResponse_Tex OPTIONAL
	WSDATA   oWSFEXErr                 AS Service_ClsFEXErr OPTIONAL
	WSDATA   oWSFEXEvents              AS Service_ClsFEXEvents OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT Service_FEXResponse_Tex
	::Init()
Return Self

WSMETHOD INIT WSCLIENT Service_FEXResponse_Tex
Return

WSMETHOD CLONE WSCLIENT Service_FEXResponse_Tex
	Local oClone := Service_FEXResponse_Tex():NEW()
	oClone:oWSFEXResultGet      := IIF(::oWSFEXResultGet = NIL , NIL , ::oWSFEXResultGet:Clone() )
	oClone:oWSFEXErr            := IIF(::oWSFEXErr = NIL , NIL , ::oWSFEXErr:Clone() )
	oClone:oWSFEXEvents         := IIF(::oWSFEXEvents = NIL , NIL , ::oWSFEXEvents:Clone() )
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT Service_FEXResponse_Tex
	Local oNode1
	Local oNode2
	Local oNode3
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNode1 :=  WSAdvValue( oResponse,"_FEXRESULTGET","ArrayOfClsFEXResponse_Tex",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode1 != NIL
		::oWSFEXResultGet := Service_ArrayOfClsFEXResponse_Tex():New()
		::oWSFEXResultGet:SoapRecv(oNode1)
	EndIf
	oNode2 :=  WSAdvValue( oResponse,"_FEXERR","ClsFEXErr",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode2 != NIL
		::oWSFEXErr := Service_ClsFEXErr():New()
		::oWSFEXErr:SoapRecv(oNode2)
	EndIf
	oNode3 :=  WSAdvValue( oResponse,"_FEXEVENTS","ClsFEXEvents",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode3 != NIL
		::oWSFEXEvents := Service_ClsFEXEvents():New()
		::oWSFEXEvents:SoapRecv(oNode3)
	EndIf
Return

// WSDL Data Structure FEXResponse_Inc

WSSTRUCT Service_FEXResponse_Inc
	WSDATA   oWSFEXResultGet           AS Service_ArrayOfClsFEXResponse_Inc OPTIONAL
	WSDATA   oWSFEXErr                 AS Service_ClsFEXErr OPTIONAL
	WSDATA   oWSFEXEvents              AS Service_ClsFEXEvents OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT Service_FEXResponse_Inc
	::Init()
Return Self

WSMETHOD INIT WSCLIENT Service_FEXResponse_Inc
Return

WSMETHOD CLONE WSCLIENT Service_FEXResponse_Inc
	Local oClone := Service_FEXResponse_Inc():NEW()
	oClone:oWSFEXResultGet      := IIF(::oWSFEXResultGet = NIL , NIL , ::oWSFEXResultGet:Clone() )
	oClone:oWSFEXErr            := IIF(::oWSFEXErr = NIL , NIL , ::oWSFEXErr:Clone() )
	oClone:oWSFEXEvents         := IIF(::oWSFEXEvents = NIL , NIL , ::oWSFEXEvents:Clone() )
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT Service_FEXResponse_Inc
	Local oNode1
	Local oNode2
	Local oNode3
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNode1 :=  WSAdvValue( oResponse,"_FEXRESULTGET","ArrayOfClsFEXResponse_Inc",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode1 != NIL
		::oWSFEXResultGet := Service_ArrayOfClsFEXResponse_Inc():New()
		::oWSFEXResultGet:SoapRecv(oNode1)
	EndIf
	oNode2 :=  WSAdvValue( oResponse,"_FEXERR","ClsFEXErr",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode2 != NIL
		::oWSFEXErr := Service_ClsFEXErr():New()
		::oWSFEXErr:SoapRecv(oNode2)
	EndIf
	oNode3 :=  WSAdvValue( oResponse,"_FEXEVENTS","ClsFEXEvents",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode3 != NIL
		::oWSFEXEvents := Service_ClsFEXEvents():New()
		::oWSFEXEvents:SoapRecv(oNode3)
	EndIf
Return

// WSDL Data Structure FEXResponse_Idi

WSSTRUCT Service_FEXResponse_Idi
	WSDATA   oWSFEXResultGet           AS Service_ArrayOfClsFEXResponse_Idi OPTIONAL
	WSDATA   oWSFEXErr                 AS Service_ClsFEXErr OPTIONAL
	WSDATA   oWSFEXEvents              AS Service_ClsFEXEvents OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT Service_FEXResponse_Idi
	::Init()
Return Self

WSMETHOD INIT WSCLIENT Service_FEXResponse_Idi
Return

WSMETHOD CLONE WSCLIENT Service_FEXResponse_Idi
	Local oClone := Service_FEXResponse_Idi():NEW()
	oClone:oWSFEXResultGet      := IIF(::oWSFEXResultGet = NIL , NIL , ::oWSFEXResultGet:Clone() )
	oClone:oWSFEXErr            := IIF(::oWSFEXErr = NIL , NIL , ::oWSFEXErr:Clone() )
	oClone:oWSFEXEvents         := IIF(::oWSFEXEvents = NIL , NIL , ::oWSFEXEvents:Clone() )
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT Service_FEXResponse_Idi
	Local oNode1
	Local oNode2
	Local oNode3
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNode1 :=  WSAdvValue( oResponse,"_FEXRESULTGET","ArrayOfClsFEXResponse_Idi",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode1 != NIL
		::oWSFEXResultGet := Service_ArrayOfClsFEXResponse_Idi():New()
		::oWSFEXResultGet:SoapRecv(oNode1)
	EndIf
	oNode2 :=  WSAdvValue( oResponse,"_FEXERR","ClsFEXErr",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode2 != NIL
		::oWSFEXErr := Service_ClsFEXErr():New()
		::oWSFEXErr:SoapRecv(oNode2)
	EndIf
	oNode3 :=  WSAdvValue( oResponse,"_FEXEVENTS","ClsFEXEvents",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode3 != NIL
		::oWSFEXEvents := Service_ClsFEXEvents():New()
		::oWSFEXEvents:SoapRecv(oNode3)
	EndIf
Return

// WSDL Data Structure FEXResponse_Umed

WSSTRUCT Service_FEXResponse_Umed
	WSDATA   oWSFEXResultGet           AS Service_ArrayOfClsFEXResponse_UMed OPTIONAL
	WSDATA   oWSFEXErr                 AS Service_ClsFEXErr OPTIONAL
	WSDATA   oWSFEXEvents              AS Service_ClsFEXEvents OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT Service_FEXResponse_Umed
	::Init()
Return Self

WSMETHOD INIT WSCLIENT Service_FEXResponse_Umed
Return

WSMETHOD CLONE WSCLIENT Service_FEXResponse_Umed
	Local oClone := Service_FEXResponse_Umed():NEW()
	oClone:oWSFEXResultGet      := IIF(::oWSFEXResultGet = NIL , NIL , ::oWSFEXResultGet:Clone() )
	oClone:oWSFEXErr            := IIF(::oWSFEXErr = NIL , NIL , ::oWSFEXErr:Clone() )
	oClone:oWSFEXEvents         := IIF(::oWSFEXEvents = NIL , NIL , ::oWSFEXEvents:Clone() )
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT Service_FEXResponse_Umed
	Local oNode1
	Local oNode2
	Local oNode3
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNode1 :=  WSAdvValue( oResponse,"_FEXRESULTGET","ArrayOfClsFEXResponse_UMed",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode1 != NIL
		::oWSFEXResultGet := Service_ArrayOfClsFEXResponse_UMed():New()
		::oWSFEXResultGet:SoapRecv(oNode1)
	EndIf
	oNode2 :=  WSAdvValue( oResponse,"_FEXERR","ClsFEXErr",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode2 != NIL
		::oWSFEXErr := Service_ClsFEXErr():New()
		::oWSFEXErr:SoapRecv(oNode2)
	EndIf
	oNode3 :=  WSAdvValue( oResponse,"_FEXEVENTS","ClsFEXEvents",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode3 != NIL
		::oWSFEXEvents := Service_ClsFEXEvents():New()
		::oWSFEXEvents:SoapRecv(oNode3)
	EndIf
Return

// WSDL Data Structure FEXResponse_DST_pais

WSSTRUCT Service_FEXResponse_DST_pais
	WSDATA   oWSFEXResultGet           AS Service_ArrayOfClsFEXResponse_DST_pais OPTIONAL
	WSDATA   oWSFEXErr                 AS Service_ClsFEXErr OPTIONAL
	WSDATA   oWSFEXEvents              AS Service_ClsFEXEvents OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT Service_FEXResponse_DST_pais
	::Init()
Return Self

WSMETHOD INIT WSCLIENT Service_FEXResponse_DST_pais
Return

WSMETHOD CLONE WSCLIENT Service_FEXResponse_DST_pais
	Local oClone := Service_FEXResponse_DST_pais():NEW()
	oClone:oWSFEXResultGet      := IIF(::oWSFEXResultGet = NIL , NIL , ::oWSFEXResultGet:Clone() )
	oClone:oWSFEXErr            := IIF(::oWSFEXErr = NIL , NIL , ::oWSFEXErr:Clone() )
	oClone:oWSFEXEvents         := IIF(::oWSFEXEvents = NIL , NIL , ::oWSFEXEvents:Clone() )
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT Service_FEXResponse_DST_pais
	Local oNode1
	Local oNode2
	Local oNode3
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNode1 :=  WSAdvValue( oResponse,"_FEXRESULTGET","ArrayOfClsFEXResponse_DST_pais",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode1 != NIL
		::oWSFEXResultGet := Service_ArrayOfClsFEXResponse_DST_pais():New()
		::oWSFEXResultGet:SoapRecv(oNode1)
	EndIf
	oNode2 :=  WSAdvValue( oResponse,"_FEXERR","ClsFEXErr",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode2 != NIL
		::oWSFEXErr := Service_ClsFEXErr():New()
		::oWSFEXErr:SoapRecv(oNode2)
	EndIf
	oNode3 :=  WSAdvValue( oResponse,"_FEXEVENTS","ClsFEXEvents",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode3 != NIL
		::oWSFEXEvents := Service_ClsFEXEvents():New()
		::oWSFEXEvents:SoapRecv(oNode3)
	EndIf
Return

// WSDL Data Structure FEXResponse_DST_cuit

WSSTRUCT Service_FEXResponse_DST_cuit
	WSDATA   oWSFEXResultGet           AS Service_ArrayOfClsFEXResponse_DST_cuit OPTIONAL
	WSDATA   oWSFEXErr                 AS Service_ClsFEXErr OPTIONAL
	WSDATA   oWSFEXEvents              AS Service_ClsFEXEvents OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT Service_FEXResponse_DST_cuit
	::Init()
Return Self

WSMETHOD INIT WSCLIENT Service_FEXResponse_DST_cuit
Return

WSMETHOD CLONE WSCLIENT Service_FEXResponse_DST_cuit
	Local oClone := Service_FEXResponse_DST_cuit():NEW()
	oClone:oWSFEXResultGet      := IIF(::oWSFEXResultGet = NIL , NIL , ::oWSFEXResultGet:Clone() )
	oClone:oWSFEXErr            := IIF(::oWSFEXErr = NIL , NIL , ::oWSFEXErr:Clone() )
	oClone:oWSFEXEvents         := IIF(::oWSFEXEvents = NIL , NIL , ::oWSFEXEvents:Clone() )
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT Service_FEXResponse_DST_cuit
	Local oNode1
	Local oNode2
	Local oNode3
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNode1 :=  WSAdvValue( oResponse,"_FEXRESULTGET","ArrayOfClsFEXResponse_DST_cuit",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode1 != NIL
		::oWSFEXResultGet := Service_ArrayOfClsFEXResponse_DST_cuit():New()
		::oWSFEXResultGet:SoapRecv(oNode1)
	EndIf
	oNode2 :=  WSAdvValue( oResponse,"_FEXERR","ClsFEXErr",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode2 != NIL
		::oWSFEXErr := Service_ClsFEXErr():New()
		::oWSFEXErr:SoapRecv(oNode2)
	EndIf
	oNode3 :=  WSAdvValue( oResponse,"_FEXEVENTS","ClsFEXEvents",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode3 != NIL
		::oWSFEXEvents := Service_ClsFEXEvents():New()
		::oWSFEXEvents:SoapRecv(oNode3)
	EndIf
Return

// WSDL Data Structure FEXResponse_Mon

WSSTRUCT Service_FEXResponse_Mon
	WSDATA   oWSFEXResultGet           AS Service_ArrayOfClsFEXResponse_Mon OPTIONAL
	WSDATA   oWSFEXErr                 AS Service_ClsFEXErr OPTIONAL
	WSDATA   oWSFEXEvents              AS Service_ClsFEXEvents OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT Service_FEXResponse_Mon
	::Init()
Return Self

WSMETHOD INIT WSCLIENT Service_FEXResponse_Mon
Return

WSMETHOD CLONE WSCLIENT Service_FEXResponse_Mon
	Local oClone := Service_FEXResponse_Mon():NEW()
	oClone:oWSFEXResultGet      := IIF(::oWSFEXResultGet = NIL , NIL , ::oWSFEXResultGet:Clone() )
	oClone:oWSFEXErr            := IIF(::oWSFEXErr = NIL , NIL , ::oWSFEXErr:Clone() )
	oClone:oWSFEXEvents         := IIF(::oWSFEXEvents = NIL , NIL , ::oWSFEXEvents:Clone() )
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT Service_FEXResponse_Mon
	Local oNode1
	Local oNode2
	Local oNode3
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNode1 :=  WSAdvValue( oResponse,"_FEXRESULTGET","ArrayOfClsFEXResponse_Mon",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode1 != NIL
		::oWSFEXResultGet := Service_ArrayOfClsFEXResponse_Mon():New()
		::oWSFEXResultGet:SoapRecv(oNode1)
	EndIf
	oNode2 :=  WSAdvValue( oResponse,"_FEXERR","ClsFEXErr",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode2 != NIL
		::oWSFEXErr := Service_ClsFEXErr():New()
		::oWSFEXErr:SoapRecv(oNode2)
	EndIf
	oNode3 :=  WSAdvValue( oResponse,"_FEXEVENTS","ClsFEXEvents",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode3 != NIL
		::oWSFEXEvents := Service_ClsFEXEvents():New()
		::oWSFEXEvents:SoapRecv(oNode3)
	EndIf
Return

// WSDL Data Structure FEXResponseLast_CMP

WSSTRUCT Service_FEXResponseLast_CMP
	WSDATA   oWSFEXResult_LastCMP      AS Service_ClsFEX_LastCMP_Response OPTIONAL
	WSDATA   oWSFEXErr                 AS Service_ClsFEXErr OPTIONAL
	WSDATA   oWSFEXEvents              AS Service_ClsFEXEvents OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT Service_FEXResponseLast_CMP
	::Init()
Return Self

WSMETHOD INIT WSCLIENT Service_FEXResponseLast_CMP
Return

WSMETHOD CLONE WSCLIENT Service_FEXResponseLast_CMP
	Local oClone := Service_FEXResponseLast_CMP():NEW()
	oClone:oWSFEXResult_LastCMP := IIF(::oWSFEXResult_LastCMP = NIL , NIL , ::oWSFEXResult_LastCMP:Clone() )
	oClone:oWSFEXErr            := IIF(::oWSFEXErr = NIL , NIL , ::oWSFEXErr:Clone() )
	oClone:oWSFEXEvents         := IIF(::oWSFEXEvents = NIL , NIL , ::oWSFEXEvents:Clone() )
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT Service_FEXResponseLast_CMP
	Local oNode1
	Local oNode2
	Local oNode3
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNode1 :=  WSAdvValue( oResponse,"_FEXRESULT_LASTCMP","ClsFEX_LastCMP_Response",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode1 != NIL
		::oWSFEXResult_LastCMP := Service_ClsFEX_LastCMP_Response():New()
		::oWSFEXResult_LastCMP:SoapRecv(oNode1)
	EndIf
	oNode2 :=  WSAdvValue( oResponse,"_FEXERR","ClsFEXErr",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode2 != NIL
		::oWSFEXErr := Service_ClsFEXErr():New()
		::oWSFEXErr:SoapRecv(oNode2)
	EndIf
	oNode3 :=  WSAdvValue( oResponse,"_FEXEVENTS","ClsFEXEvents",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode3 != NIL
		::oWSFEXEvents := Service_ClsFEXEvents():New()
		::oWSFEXEvents:SoapRecv(oNode3)
	EndIf
Return

// WSDL Data Structure DummyResponse

WSSTRUCT Service_DummyResponse
	WSDATA   cAppServer                AS string OPTIONAL
	WSDATA   cDbServer                 AS string OPTIONAL
	WSDATA   cAuthServer               AS string OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT Service_DummyResponse
	::Init()
Return Self

WSMETHOD INIT WSCLIENT Service_DummyResponse
Return

WSMETHOD CLONE WSCLIENT Service_DummyResponse
	Local oClone := Service_DummyResponse():NEW()
	oClone:cAppServer           := ::cAppServer
	oClone:cDbServer            := ::cDbServer
	oClone:cAuthServer          := ::cAuthServer
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT Service_DummyResponse
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cAppServer         :=  WSAdvValue( oResponse,"_APPSERVER","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cDbServer          :=  WSAdvValue( oResponse,"_DBSERVER","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cAuthServer        :=  WSAdvValue( oResponse,"_AUTHSERVER","string",NIL,NIL,NIL,"S",NIL,NIL) 
Return

// WSDL Data Structure FEXResponse_Ctz

WSSTRUCT Service_FEXResponse_Ctz
	WSDATA   oWSFEXResultGet           AS Service_ClsFEXResponse_Ctz OPTIONAL
	WSDATA   oWSFEXErr                 AS Service_ClsFEXErr OPTIONAL
	WSDATA   oWSFEXEvents              AS Service_ClsFEXEvents OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT Service_FEXResponse_Ctz
	::Init()
Return Self

WSMETHOD INIT WSCLIENT Service_FEXResponse_Ctz
Return

WSMETHOD CLONE WSCLIENT Service_FEXResponse_Ctz
	Local oClone := Service_FEXResponse_Ctz():NEW()
	oClone:oWSFEXResultGet      := IIF(::oWSFEXResultGet = NIL , NIL , ::oWSFEXResultGet:Clone() )
	oClone:oWSFEXErr            := IIF(::oWSFEXErr = NIL , NIL , ::oWSFEXErr:Clone() )
	oClone:oWSFEXEvents         := IIF(::oWSFEXEvents = NIL , NIL , ::oWSFEXEvents:Clone() )
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT Service_FEXResponse_Ctz
	Local oNode1
	Local oNode2
	Local oNode3
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNode1 :=  WSAdvValue( oResponse,"_FEXRESULTGET","ClsFEXResponse_Ctz",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode1 != NIL
		::oWSFEXResultGet := Service_ClsFEXResponse_Ctz():New()
		::oWSFEXResultGet:SoapRecv(oNode1)
	EndIf
	oNode2 :=  WSAdvValue( oResponse,"_FEXERR","ClsFEXErr",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode2 != NIL
		::oWSFEXErr := Service_ClsFEXErr():New()
		::oWSFEXErr:SoapRecv(oNode2)
	EndIf
	oNode3 :=  WSAdvValue( oResponse,"_FEXEVENTS","ClsFEXEvents",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode3 != NIL
		::oWSFEXEvents := Service_ClsFEXEvents():New()
		::oWSFEXEvents:SoapRecv(oNode3)
	EndIf
Return

// WSDL Data Structure FEXResponse_LastID

WSSTRUCT Service_FEXResponse_LastID
	WSDATA   oWSFEXResultGet           AS Service_ClsFEXResponse_LastID OPTIONAL
	WSDATA   oWSFEXErr                 AS Service_ClsFEXErr OPTIONAL
	WSDATA   oWSFEXEvents              AS Service_ClsFEXEvents OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT Service_FEXResponse_LastID
	::Init()
Return Self

WSMETHOD INIT WSCLIENT Service_FEXResponse_LastID
Return

WSMETHOD CLONE WSCLIENT Service_FEXResponse_LastID
	Local oClone := Service_FEXResponse_LastID():NEW()
	oClone:oWSFEXResultGet      := IIF(::oWSFEXResultGet = NIL , NIL , ::oWSFEXResultGet:Clone() )
	oClone:oWSFEXErr            := IIF(::oWSFEXErr = NIL , NIL , ::oWSFEXErr:Clone() )
	oClone:oWSFEXEvents         := IIF(::oWSFEXEvents = NIL , NIL , ::oWSFEXEvents:Clone() )
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT Service_FEXResponse_LastID
	Local oNode1
	Local oNode2
	Local oNode3
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNode1 :=  WSAdvValue( oResponse,"_FEXRESULTGET","ClsFEXResponse_LastID",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode1 != NIL
		::oWSFEXResultGet := Service_ClsFEXResponse_LastID():New()
		::oWSFEXResultGet:SoapRecv(oNode1)
	EndIf
	oNode2 :=  WSAdvValue( oResponse,"_FEXERR","ClsFEXErr",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode2 != NIL
		::oWSFEXErr := Service_ClsFEXErr():New()
		::oWSFEXErr:SoapRecv(oNode2)
	EndIf
	oNode3 :=  WSAdvValue( oResponse,"_FEXEVENTS","ClsFEXEvents",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode3 != NIL
		::oWSFEXEvents := Service_ClsFEXEvents():New()
		::oWSFEXEvents:SoapRecv(oNode3)
	EndIf
Return

// WSDL Data Structure FEXResponse_PtoVenta

WSSTRUCT Service_FEXResponse_PtoVenta
	WSDATA   oWSFEXResultGet           AS Service_ArrayOfClsFEXResponse_PtoVenta OPTIONAL
	WSDATA   oWSFEXErr                 AS Service_ClsFEXErr OPTIONAL
	WSDATA   oWSFEXEvents              AS Service_ClsFEXEvents OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT Service_FEXResponse_PtoVenta
	::Init()
Return Self

WSMETHOD INIT WSCLIENT Service_FEXResponse_PtoVenta
Return

WSMETHOD CLONE WSCLIENT Service_FEXResponse_PtoVenta
	Local oClone := Service_FEXResponse_PtoVenta():NEW()
	oClone:oWSFEXResultGet      := IIF(::oWSFEXResultGet = NIL , NIL , ::oWSFEXResultGet:Clone() )
	oClone:oWSFEXErr            := IIF(::oWSFEXErr = NIL , NIL , ::oWSFEXErr:Clone() )
	oClone:oWSFEXEvents         := IIF(::oWSFEXEvents = NIL , NIL , ::oWSFEXEvents:Clone() )
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT Service_FEXResponse_PtoVenta
	Local oNode1
	Local oNode2
	Local oNode3
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNode1 :=  WSAdvValue( oResponse,"_FEXRESULTGET","ArrayOfClsFEXResponse_PtoVenta",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode1 != NIL
		::oWSFEXResultGet := Service_ArrayOfClsFEXResponse_PtoVenta():New()
		::oWSFEXResultGet:SoapRecv(oNode1)
	EndIf
	oNode2 :=  WSAdvValue( oResponse,"_FEXERR","ClsFEXErr",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode2 != NIL
		::oWSFEXErr := Service_ClsFEXErr():New()
		::oWSFEXErr:SoapRecv(oNode2)
	EndIf
	oNode3 :=  WSAdvValue( oResponse,"_FEXEVENTS","ClsFEXEvents",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode3 != NIL
		::oWSFEXEvents := Service_ClsFEXEvents():New()
		::oWSFEXEvents:SoapRecv(oNode3)
	EndIf
Return

// WSDL Data Structure FEXResponse_CheckPermiso

WSSTRUCT Service_FEXResponse_CheckPermiso
	WSDATA   oWSFEXResultGet           AS Service_ClsFEXResponse_CheckPermiso OPTIONAL
	WSDATA   oWSFEXErr                 AS Service_ClsFEXErr OPTIONAL
	WSDATA   oWSFEXEvents              AS Service_ClsFEXEvents OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT Service_FEXResponse_CheckPermiso
	::Init()
Return Self

WSMETHOD INIT WSCLIENT Service_FEXResponse_CheckPermiso
Return

WSMETHOD CLONE WSCLIENT Service_FEXResponse_CheckPermiso
	Local oClone := Service_FEXResponse_CheckPermiso():NEW()
	oClone:oWSFEXResultGet      := IIF(::oWSFEXResultGet = NIL , NIL , ::oWSFEXResultGet:Clone() )
	oClone:oWSFEXErr            := IIF(::oWSFEXErr = NIL , NIL , ::oWSFEXErr:Clone() )
	oClone:oWSFEXEvents         := IIF(::oWSFEXEvents = NIL , NIL , ::oWSFEXEvents:Clone() )
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT Service_FEXResponse_CheckPermiso
	Local oNode1
	Local oNode2
	Local oNode3
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNode1 :=  WSAdvValue( oResponse,"_FEXRESULTGET","ClsFEXResponse_CheckPermiso",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode1 != NIL
		::oWSFEXResultGet := Service_ClsFEXResponse_CheckPermiso():New()
		::oWSFEXResultGet:SoapRecv(oNode1)
	EndIf
	oNode2 :=  WSAdvValue( oResponse,"_FEXERR","ClsFEXErr",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode2 != NIL
		::oWSFEXErr := Service_ClsFEXErr():New()
		::oWSFEXErr:SoapRecv(oNode2)
	EndIf
	oNode3 :=  WSAdvValue( oResponse,"_FEXEVENTS","ClsFEXEvents",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode3 != NIL
		::oWSFEXEvents := Service_ClsFEXEvents():New()
		::oWSFEXEvents:SoapRecv(oNode3)
	EndIf
Return

// WSDL Data Structure ClsFEXOutAuthorize

WSSTRUCT Service_ClsFEXOutAuthorize
	WSDATA   nId                       AS long
	WSDATA   nCuit                     AS long
	WSDATA   nPunto_vta                AS short
	WSDATA   nCbte_nro                 AS long
	WSDATA   cCae                      AS string OPTIONAL
	WSDATA   cFch_venc_Cae             AS string OPTIONAL
	WSDATA   cFch_cbte                 AS string OPTIONAL
	WSDATA   cResultado                AS string OPTIONAL
	WSDATA   cReproceso                AS string OPTIONAL
	WSDATA   cMotivos_Obs              AS string OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT Service_ClsFEXOutAuthorize
	::Init()
Return Self

WSMETHOD INIT WSCLIENT Service_ClsFEXOutAuthorize
Return

WSMETHOD CLONE WSCLIENT Service_ClsFEXOutAuthorize
	Local oClone := Service_ClsFEXOutAuthorize():NEW()
	oClone:nId                  := ::nId
	oClone:nCuit                := ::nCuit
	oClone:nPunto_vta           := ::nPunto_vta
	oClone:nCbte_nro            := ::nCbte_nro
	oClone:cCae                 := ::cCae
	oClone:cFch_venc_Cae        := ::cFch_venc_Cae
	oClone:cFch_cbte            := ::cFch_cbte
	oClone:cResultado           := ::cResultado
	oClone:cReproceso           := ::cReproceso
	oClone:cMotivos_Obs         := ::cMotivos_Obs
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT Service_ClsFEXOutAuthorize
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::nId                :=  WSAdvValue( oResponse,"_ID","long",NIL,"Property nId as s:long on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::nCuit              :=  WSAdvValue( oResponse,"_CUIT","long",NIL,"Property nCuit as s:long on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::nPunto_vta         :=  WSAdvValue( oResponse,"_PUNTO_VTA","short",NIL,"Property nPunto_vta as s:short on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::nCbte_nro          :=  WSAdvValue( oResponse,"_CBTE_NRO","long",NIL,"Property nCbte_nro as s:long on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::cCae               :=  WSAdvValue( oResponse,"_CAE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cFch_venc_Cae      :=  WSAdvValue( oResponse,"_FCH_VENC_CAE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cFch_cbte          :=  WSAdvValue( oResponse,"_FCH_CBTE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cResultado         :=  WSAdvValue( oResponse,"_RESULTADO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cReproceso         :=  WSAdvValue( oResponse,"_REPROCESO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cMotivos_Obs       :=  WSAdvValue( oResponse,"_MOTIVOS_OBS","string",NIL,NIL,NIL,"S",NIL,NIL) 
Return

// WSDL Data Structure ClsFEXErr

WSSTRUCT Service_ClsFEXErr
	WSDATA   nErrCode                  AS int
	WSDATA   cErrMsg                   AS string OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT Service_ClsFEXErr
	::Init()
Return Self

WSMETHOD INIT WSCLIENT Service_ClsFEXErr
Return

WSMETHOD CLONE WSCLIENT Service_ClsFEXErr
	Local oClone := Service_ClsFEXErr():NEW()
	oClone:nErrCode             := ::nErrCode
	oClone:cErrMsg              := ::cErrMsg
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT Service_ClsFEXErr
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::nErrCode           :=  WSAdvValue( oResponse,"_ERRCODE","int",NIL,"Property nErrCode as s:int on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::cErrMsg            :=  WSAdvValue( oResponse,"_ERRMSG","string",NIL,NIL,NIL,"S",NIL,NIL) 
Return

// WSDL Data Structure ClsFEXEvents

WSSTRUCT Service_ClsFEXEvents
	WSDATA   nEventCode                AS int
	WSDATA   cEventMsg                 AS string OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT Service_ClsFEXEvents
	::Init()
Return Self

WSMETHOD INIT WSCLIENT Service_ClsFEXEvents
Return

WSMETHOD CLONE WSCLIENT Service_ClsFEXEvents
	Local oClone := Service_ClsFEXEvents():NEW()
	oClone:nEventCode           := ::nEventCode
	oClone:cEventMsg            := ::cEventMsg
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT Service_ClsFEXEvents
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::nEventCode         :=  WSAdvValue( oResponse,"_EVENTCODE","int",NIL,"Property nEventCode as s:int on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::cEventMsg          :=  WSAdvValue( oResponse,"_EVENTMSG","string",NIL,NIL,NIL,"S",NIL,NIL) 
Return

// WSDL Data Structure ClsFEXGetCMPR

WSSTRUCT Service_ClsFEXGetCMPR
	WSDATA   nId                       AS long
	WSDATA   cFecha_cbte               AS string OPTIONAL
	WSDATA   nTipo_cbte                AS short
	WSDATA   nPunto_vta                AS short
	WSDATA   nCbte_nro                 AS long
	WSDATA   nTipo_expo                AS short
	WSDATA   cPermiso_existente        AS string OPTIONAL
	WSDATA   oWSPermisos               AS Service_ArrayOfPermiso OPTIONAL
	WSDATA   nDst_cmp                  AS short
	WSDATA   cCliente                  AS string OPTIONAL
	WSDATA   nCuit_pais_cliente        AS long
	WSDATA   cDomicilio_cliente        AS string OPTIONAL
	WSDATA   cId_impositivo            AS string OPTIONAL
	WSDATA   cMoneda_Id                AS string OPTIONAL
	WSDATA   nMoneda_ctz               AS double
	WSDATA   cObs_comerciales          AS string OPTIONAL
	WSDATA   nImp_total                AS double
	WSDATA   cObs                      AS string OPTIONAL
	WSDATA   oWSCmps_asoc              AS Service_ArrayOfCmp_asoc OPTIONAL
	WSDATA   cForma_pago               AS string OPTIONAL
	WSDATA   cIncoterms                AS string OPTIONAL
	WSDATA   cIncoterms_Ds             AS string OPTIONAL
	WSDATA   nIdioma_cbte              AS short
	WSDATA   oWSItems                  AS Service_ArrayOfItem OPTIONAL
	WSDATA   cFecha_cbte_cae           AS string OPTIONAL
	WSDATA   cFch_venc_Cae             AS string OPTIONAL
	WSDATA   cCae                      AS string OPTIONAL
	WSDATA   cResultado                AS string OPTIONAL
	WSDATA   cMotivos_Obs              AS string OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT Service_ClsFEXGetCMPR
	::Init()
Return Self

WSMETHOD INIT WSCLIENT Service_ClsFEXGetCMPR
Return

WSMETHOD CLONE WSCLIENT Service_ClsFEXGetCMPR
	Local oClone := Service_ClsFEXGetCMPR():NEW()
	oClone:nId                  := ::nId
	oClone:cFecha_cbte          := ::cFecha_cbte
	oClone:nTipo_cbte           := ::nTipo_cbte
	oClone:nPunto_vta           := ::nPunto_vta
	oClone:nCbte_nro            := ::nCbte_nro
	oClone:nTipo_expo           := ::nTipo_expo
	oClone:cPermiso_existente   := ::cPermiso_existente
	oClone:oWSPermisos          := IIF(::oWSPermisos = NIL , NIL , ::oWSPermisos:Clone() )
	oClone:nDst_cmp             := ::nDst_cmp
	oClone:cCliente             := ::cCliente
	oClone:nCuit_pais_cliente   := ::nCuit_pais_cliente
	oClone:cDomicilio_cliente   := ::cDomicilio_cliente
	oClone:cId_impositivo       := ::cId_impositivo
	oClone:cMoneda_Id           := ::cMoneda_Id
	oClone:nMoneda_ctz          := ::nMoneda_ctz
	oClone:cObs_comerciales     := ::cObs_comerciales
	oClone:nImp_total           := ::nImp_total
	oClone:cObs                 := ::cObs
	oClone:oWSCmps_asoc         := IIF(::oWSCmps_asoc = NIL , NIL , ::oWSCmps_asoc:Clone() )
	oClone:cForma_pago          := ::cForma_pago
	oClone:cIncoterms           := ::cIncoterms
	oClone:cIncoterms_Ds        := ::cIncoterms_Ds
	oClone:nIdioma_cbte         := ::nIdioma_cbte
	oClone:oWSItems             := IIF(::oWSItems = NIL , NIL , ::oWSItems:Clone() )
	oClone:cFecha_cbte_cae      := ::cFecha_cbte_cae
	oClone:cFch_venc_Cae        := ::cFch_venc_Cae
	oClone:cCae                 := ::cCae
	oClone:cResultado           := ::cResultado
	oClone:cMotivos_Obs         := ::cMotivos_Obs
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT Service_ClsFEXGetCMPR
	Local oNode8
	Local oNode19
	Local oNode24
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::nId                :=  WSAdvValue( oResponse,"_ID","long",NIL,"Property nId as s:long on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::cFecha_cbte        :=  WSAdvValue( oResponse,"_FECHA_CBTE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::nTipo_cbte         :=  WSAdvValue( oResponse,"_TIPO_CBTE","short",NIL,"Property nTipo_cbte as s:short on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::nPunto_vta         :=  WSAdvValue( oResponse,"_PUNTO_VTA","short",NIL,"Property nPunto_vta as s:short on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::nCbte_nro          :=  WSAdvValue( oResponse,"_CBTE_NRO","long",NIL,"Property nCbte_nro as s:long on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::nTipo_expo         :=  WSAdvValue( oResponse,"_TIPO_EXPO","short",NIL,"Property nTipo_expo as s:short on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::cPermiso_existente :=  WSAdvValue( oResponse,"_PERMISO_EXISTENTE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	oNode8 :=  WSAdvValue( oResponse,"_PERMISOS","ArrayOfPermiso",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode8 != NIL
		::oWSPermisos := Service_ArrayOfPermiso():New()
		::oWSPermisos:SoapRecv(oNode8)
	EndIf
	::nDst_cmp           :=  WSAdvValue( oResponse,"_DST_CMP","short",NIL,"Property nDst_cmp as s:short on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::cCliente           :=  WSAdvValue( oResponse,"_CLIENTE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::nCuit_pais_cliente :=  WSAdvValue( oResponse,"_CUIT_PAIS_CLIENTE","long",NIL,"Property nCuit_pais_cliente as s:long on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::cDomicilio_cliente :=  WSAdvValue( oResponse,"_DOMICILIO_CLIENTE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cId_impositivo     :=  WSAdvValue( oResponse,"_ID_IMPOSITIVO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cMoneda_Id         :=  WSAdvValue( oResponse,"_MONEDA_ID","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::nMoneda_ctz        :=  WSAdvValue( oResponse,"_MONEDA_CTZ","double",NIL,"Property nMoneda_ctz as s:double on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::cObs_comerciales   :=  WSAdvValue( oResponse,"_OBS_COMERCIALES","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::nImp_total         :=  WSAdvValue( oResponse,"_IMP_TOTAL","double",NIL,"Property nImp_total as s:double on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::cObs               :=  WSAdvValue( oResponse,"_OBS","string",NIL,NIL,NIL,"S",NIL,NIL) 
	oNode19 :=  WSAdvValue( oResponse,"_CMPS_ASOC","ArrayOfCmp_asoc",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode19 != NIL
		::oWSCmps_asoc := Service_ArrayOfCmp_asoc():New()
		::oWSCmps_asoc:SoapRecv(oNode19)
	EndIf
	::cForma_pago        :=  WSAdvValue( oResponse,"_FORMA_PAGO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cIncoterms         :=  WSAdvValue( oResponse,"_INCOTERMS","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cIncoterms_Ds      :=  WSAdvValue( oResponse,"_INCOTERMS_DS","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::nIdioma_cbte       :=  WSAdvValue( oResponse,"_IDIOMA_CBTE","short",NIL,"Property nIdioma_cbte as s:short on SOAP Response not found.",NIL,"N",NIL,NIL) 
	oNode24 :=  WSAdvValue( oResponse,"_ITEMS","ArrayOfItem",NIL,NIL,NIL,"O",NIL,NIL) 
	If oNode24 != NIL
		::oWSItems := Service_ArrayOfItem():New()
		::oWSItems:SoapRecv(oNode24)
	EndIf
	::cFecha_cbte_cae    :=  WSAdvValue( oResponse,"_FECHA_CBTE_CAE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cFch_venc_Cae      :=  WSAdvValue( oResponse,"_FCH_VENC_CAE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cCae               :=  WSAdvValue( oResponse,"_CAE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cResultado         :=  WSAdvValue( oResponse,"_RESULTADO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cMotivos_Obs       :=  WSAdvValue( oResponse,"_MOTIVOS_OBS","string",NIL,NIL,NIL,"S",NIL,NIL) 
Return

// WSDL Data Structure ArrayOfClsFEXResponse_Tipo_Cbte

WSSTRUCT Service_ArrayOfClsFEXResponse_Tipo_Cbte
	WSDATA   oWSClsFEXResponse_Tipo_Cbte AS Service_ClsFEXResponse_Tipo_Cbte OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT Service_ArrayOfClsFEXResponse_Tipo_Cbte
	::Init()
Return Self

WSMETHOD INIT WSCLIENT Service_ArrayOfClsFEXResponse_Tipo_Cbte
	::oWSClsFEXResponse_Tipo_Cbte := {} // Array Of  Service_CLSFEXRESPONSE_TIPO_CBTE():New()
Return

WSMETHOD CLONE WSCLIENT Service_ArrayOfClsFEXResponse_Tipo_Cbte
	Local oClone := Service_ArrayOfClsFEXResponse_Tipo_Cbte():NEW()
	oClone:oWSClsFEXResponse_Tipo_Cbte := NIL
	If ::oWSClsFEXResponse_Tipo_Cbte <> NIL 
		oClone:oWSClsFEXResponse_Tipo_Cbte := {}
		aEval( ::oWSClsFEXResponse_Tipo_Cbte , { |x| aadd( oClone:oWSClsFEXResponse_Tipo_Cbte , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT Service_ArrayOfClsFEXResponse_Tipo_Cbte
	Local nRElem1, oNodes1, nTElem1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNodes1 :=  WSAdvValue( oResponse,"_CLSFEXRESPONSE_TIPO_CBTE","ClsFEXResponse_Tipo_Cbte",{},NIL,.T.,"O",NIL,NIL) 
	nTElem1 := len(oNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( oNodes1[nRElem1] )
			aadd(::oWSClsFEXResponse_Tipo_Cbte , Service_ClsFEXResponse_Tipo_Cbte():New() )
			::oWSClsFEXResponse_Tipo_Cbte[len(::oWSClsFEXResponse_Tipo_Cbte)]:SoapRecv(oNodes1[nRElem1])
		Endif
	Next
Return

// WSDL Data Structure ArrayOfClsFEXResponse_Tex

WSSTRUCT Service_ArrayOfClsFEXResponse_Tex
	WSDATA   oWSClsFEXResponse_Tex     AS Service_ClsFEXResponse_Tex OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT Service_ArrayOfClsFEXResponse_Tex
	::Init()
Return Self

WSMETHOD INIT WSCLIENT Service_ArrayOfClsFEXResponse_Tex
	::oWSClsFEXResponse_Tex := {} // Array Of  Service_CLSFEXRESPONSE_TEX():New()
Return

WSMETHOD CLONE WSCLIENT Service_ArrayOfClsFEXResponse_Tex
	Local oClone := Service_ArrayOfClsFEXResponse_Tex():NEW()
	oClone:oWSClsFEXResponse_Tex := NIL
	If ::oWSClsFEXResponse_Tex <> NIL 
		oClone:oWSClsFEXResponse_Tex := {}
		aEval( ::oWSClsFEXResponse_Tex , { |x| aadd( oClone:oWSClsFEXResponse_Tex , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT Service_ArrayOfClsFEXResponse_Tex
	Local nRElem1, oNodes1, nTElem1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNodes1 :=  WSAdvValue( oResponse,"_CLSFEXRESPONSE_TEX","ClsFEXResponse_Tex",{},NIL,.T.,"O",NIL,NIL) 
	nTElem1 := len(oNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( oNodes1[nRElem1] )
			aadd(::oWSClsFEXResponse_Tex , Service_ClsFEXResponse_Tex():New() )
			::oWSClsFEXResponse_Tex[len(::oWSClsFEXResponse_Tex)]:SoapRecv(oNodes1[nRElem1])
		Endif
	Next
Return

// WSDL Data Structure ArrayOfClsFEXResponse_Inc

WSSTRUCT Service_ArrayOfClsFEXResponse_Inc
	WSDATA   oWSClsFEXResponse_Inc     AS Service_ClsFEXResponse_Inc OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT Service_ArrayOfClsFEXResponse_Inc
	::Init()
Return Self

WSMETHOD INIT WSCLIENT Service_ArrayOfClsFEXResponse_Inc
	::oWSClsFEXResponse_Inc := {} // Array Of  Service_CLSFEXRESPONSE_INC():New()
Return

WSMETHOD CLONE WSCLIENT Service_ArrayOfClsFEXResponse_Inc
	Local oClone := Service_ArrayOfClsFEXResponse_Inc():NEW()
	oClone:oWSClsFEXResponse_Inc := NIL
	If ::oWSClsFEXResponse_Inc <> NIL 
		oClone:oWSClsFEXResponse_Inc := {}
		aEval( ::oWSClsFEXResponse_Inc , { |x| aadd( oClone:oWSClsFEXResponse_Inc , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT Service_ArrayOfClsFEXResponse_Inc
	Local nRElem1, oNodes1, nTElem1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNodes1 :=  WSAdvValue( oResponse,"_CLSFEXRESPONSE_INC","ClsFEXResponse_Inc",{},NIL,.T.,"O",NIL,NIL) 
	nTElem1 := len(oNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( oNodes1[nRElem1] )
			aadd(::oWSClsFEXResponse_Inc , Service_ClsFEXResponse_Inc():New() )
			::oWSClsFEXResponse_Inc[len(::oWSClsFEXResponse_Inc)]:SoapRecv(oNodes1[nRElem1])
		Endif
	Next
Return

// WSDL Data Structure ArrayOfClsFEXResponse_Idi

WSSTRUCT Service_ArrayOfClsFEXResponse_Idi
	WSDATA   oWSClsFEXResponse_Idi     AS Service_ClsFEXResponse_Idi OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT Service_ArrayOfClsFEXResponse_Idi
	::Init()
Return Self

WSMETHOD INIT WSCLIENT Service_ArrayOfClsFEXResponse_Idi
	::oWSClsFEXResponse_Idi := {} // Array Of  Service_CLSFEXRESPONSE_IDI():New()
Return

WSMETHOD CLONE WSCLIENT Service_ArrayOfClsFEXResponse_Idi
	Local oClone := Service_ArrayOfClsFEXResponse_Idi():NEW()
	oClone:oWSClsFEXResponse_Idi := NIL
	If ::oWSClsFEXResponse_Idi <> NIL 
		oClone:oWSClsFEXResponse_Idi := {}
		aEval( ::oWSClsFEXResponse_Idi , { |x| aadd( oClone:oWSClsFEXResponse_Idi , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT Service_ArrayOfClsFEXResponse_Idi
	Local nRElem1, oNodes1, nTElem1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNodes1 :=  WSAdvValue( oResponse,"_CLSFEXRESPONSE_IDI","ClsFEXResponse_Idi",{},NIL,.T.,"O",NIL,NIL) 
	nTElem1 := len(oNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( oNodes1[nRElem1] )
			aadd(::oWSClsFEXResponse_Idi , Service_ClsFEXResponse_Idi():New() )
			::oWSClsFEXResponse_Idi[len(::oWSClsFEXResponse_Idi)]:SoapRecv(oNodes1[nRElem1])
		Endif
	Next
Return

// WSDL Data Structure ArrayOfClsFEXResponse_UMed

WSSTRUCT Service_ArrayOfClsFEXResponse_UMed
	WSDATA   oWSClsFEXResponse_UMed    AS Service_ClsFEXResponse_UMed OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT Service_ArrayOfClsFEXResponse_UMed
	::Init()
Return Self

WSMETHOD INIT WSCLIENT Service_ArrayOfClsFEXResponse_UMed
	::oWSClsFEXResponse_UMed := {} // Array Of  Service_CLSFEXRESPONSE_UMED():New()
Return

WSMETHOD CLONE WSCLIENT Service_ArrayOfClsFEXResponse_UMed
	Local oClone := Service_ArrayOfClsFEXResponse_UMed():NEW()
	oClone:oWSClsFEXResponse_UMed := NIL
	If ::oWSClsFEXResponse_UMed <> NIL 
		oClone:oWSClsFEXResponse_UMed := {}
		aEval( ::oWSClsFEXResponse_UMed , { |x| aadd( oClone:oWSClsFEXResponse_UMed , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT Service_ArrayOfClsFEXResponse_UMed
	Local nRElem1, oNodes1, nTElem1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNodes1 :=  WSAdvValue( oResponse,"_CLSFEXRESPONSE_UMED","ClsFEXResponse_UMed",{},NIL,.T.,"O",NIL,NIL) 
	nTElem1 := len(oNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( oNodes1[nRElem1] )
			aadd(::oWSClsFEXResponse_UMed , Service_ClsFEXResponse_UMed():New() )
			::oWSClsFEXResponse_UMed[len(::oWSClsFEXResponse_UMed)]:SoapRecv(oNodes1[nRElem1])
		Endif
	Next
Return

// WSDL Data Structure ArrayOfClsFEXResponse_DST_pais

WSSTRUCT Service_ArrayOfClsFEXResponse_DST_pais
	WSDATA   oWSClsFEXResponse_DST_pais AS Service_ClsFEXResponse_DST_pais OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT Service_ArrayOfClsFEXResponse_DST_pais
	::Init()
Return Self

WSMETHOD INIT WSCLIENT Service_ArrayOfClsFEXResponse_DST_pais
	::oWSClsFEXResponse_DST_pais := {} // Array Of  Service_CLSFEXRESPONSE_DST_PAIS():New()
Return

WSMETHOD CLONE WSCLIENT Service_ArrayOfClsFEXResponse_DST_pais
	Local oClone := Service_ArrayOfClsFEXResponse_DST_pais():NEW()
	oClone:oWSClsFEXResponse_DST_pais := NIL
	If ::oWSClsFEXResponse_DST_pais <> NIL 
		oClone:oWSClsFEXResponse_DST_pais := {}
		aEval( ::oWSClsFEXResponse_DST_pais , { |x| aadd( oClone:oWSClsFEXResponse_DST_pais , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT Service_ArrayOfClsFEXResponse_DST_pais
	Local nRElem1, oNodes1, nTElem1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNodes1 :=  WSAdvValue( oResponse,"_CLSFEXRESPONSE_DST_PAIS","ClsFEXResponse_DST_pais",{},NIL,.T.,"O",NIL,NIL) 
	nTElem1 := len(oNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( oNodes1[nRElem1] )
			aadd(::oWSClsFEXResponse_DST_pais , Service_ClsFEXResponse_DST_pais():New() )
			::oWSClsFEXResponse_DST_pais[len(::oWSClsFEXResponse_DST_pais)]:SoapRecv(oNodes1[nRElem1])
		Endif
	Next
Return

// WSDL Data Structure ArrayOfClsFEXResponse_DST_cuit

WSSTRUCT Service_ArrayOfClsFEXResponse_DST_cuit
	WSDATA   oWSClsFEXResponse_DST_cuit AS Service_ClsFEXResponse_DST_cuit OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT Service_ArrayOfClsFEXResponse_DST_cuit
	::Init()
Return Self

WSMETHOD INIT WSCLIENT Service_ArrayOfClsFEXResponse_DST_cuit
	::oWSClsFEXResponse_DST_cuit := {} // Array Of  Service_CLSFEXRESPONSE_DST_CUIT():New()
Return

WSMETHOD CLONE WSCLIENT Service_ArrayOfClsFEXResponse_DST_cuit
	Local oClone := Service_ArrayOfClsFEXResponse_DST_cuit():NEW()
	oClone:oWSClsFEXResponse_DST_cuit := NIL
	If ::oWSClsFEXResponse_DST_cuit <> NIL 
		oClone:oWSClsFEXResponse_DST_cuit := {}
		aEval( ::oWSClsFEXResponse_DST_cuit , { |x| aadd( oClone:oWSClsFEXResponse_DST_cuit , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT Service_ArrayOfClsFEXResponse_DST_cuit
	Local nRElem1, oNodes1, nTElem1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNodes1 :=  WSAdvValue( oResponse,"_CLSFEXRESPONSE_DST_CUIT","ClsFEXResponse_DST_cuit",{},NIL,.T.,"O",NIL,NIL) 
	nTElem1 := len(oNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( oNodes1[nRElem1] )
			aadd(::oWSClsFEXResponse_DST_cuit , Service_ClsFEXResponse_DST_cuit():New() )
			::oWSClsFEXResponse_DST_cuit[len(::oWSClsFEXResponse_DST_cuit)]:SoapRecv(oNodes1[nRElem1])
		Endif
	Next
Return

// WSDL Data Structure ArrayOfClsFEXResponse_Mon

WSSTRUCT Service_ArrayOfClsFEXResponse_Mon
	WSDATA   oWSClsFEXResponse_Mon     AS Service_ClsFEXResponse_Mon OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT Service_ArrayOfClsFEXResponse_Mon
	::Init()
Return Self

WSMETHOD INIT WSCLIENT Service_ArrayOfClsFEXResponse_Mon
	::oWSClsFEXResponse_Mon := {} // Array Of  Service_CLSFEXRESPONSE_MON():New()
Return

WSMETHOD CLONE WSCLIENT Service_ArrayOfClsFEXResponse_Mon
	Local oClone := Service_ArrayOfClsFEXResponse_Mon():NEW()
	oClone:oWSClsFEXResponse_Mon := NIL
	If ::oWSClsFEXResponse_Mon <> NIL 
		oClone:oWSClsFEXResponse_Mon := {}
		aEval( ::oWSClsFEXResponse_Mon , { |x| aadd( oClone:oWSClsFEXResponse_Mon , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT Service_ArrayOfClsFEXResponse_Mon
	Local nRElem1, oNodes1, nTElem1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNodes1 :=  WSAdvValue( oResponse,"_CLSFEXRESPONSE_MON","ClsFEXResponse_Mon",{},NIL,.T.,"O",NIL,NIL) 
	nTElem1 := len(oNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( oNodes1[nRElem1] )
			aadd(::oWSClsFEXResponse_Mon , Service_ClsFEXResponse_Mon():New() )
			::oWSClsFEXResponse_Mon[len(::oWSClsFEXResponse_Mon)]:SoapRecv(oNodes1[nRElem1])
		Endif
	Next
Return

// WSDL Data Structure ClsFEX_LastCMP_Response

WSSTRUCT Service_ClsFEX_LastCMP_Response
	WSDATA   nCbte_nro                 AS long
	WSDATA   cCbte_fecha               AS string OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT Service_ClsFEX_LastCMP_Response
	::Init()
Return Self

WSMETHOD INIT WSCLIENT Service_ClsFEX_LastCMP_Response
Return

WSMETHOD CLONE WSCLIENT Service_ClsFEX_LastCMP_Response
	Local oClone := Service_ClsFEX_LastCMP_Response():NEW()
	oClone:nCbte_nro            := ::nCbte_nro
	oClone:cCbte_fecha          := ::cCbte_fecha
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT Service_ClsFEX_LastCMP_Response
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::nCbte_nro          :=  WSAdvValue( oResponse,"_CBTE_NRO","long",NIL,"Property nCbte_nro as s:long on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::cCbte_fecha        :=  WSAdvValue( oResponse,"_CBTE_FECHA","string",NIL,NIL,NIL,"S",NIL,NIL) 
Return

// WSDL Data Structure ClsFEXResponse_Ctz

WSSTRUCT Service_ClsFEXResponse_Ctz
	WSDATA   nMon_ctz                  AS double
	WSDATA   cMon_fecha                AS string OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT Service_ClsFEXResponse_Ctz
	::Init()
Return Self

WSMETHOD INIT WSCLIENT Service_ClsFEXResponse_Ctz
Return

WSMETHOD CLONE WSCLIENT Service_ClsFEXResponse_Ctz
	Local oClone := Service_ClsFEXResponse_Ctz():NEW()
	oClone:nMon_ctz             := ::nMon_ctz
	oClone:cMon_fecha           := ::cMon_fecha
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT Service_ClsFEXResponse_Ctz
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::nMon_ctz           :=  WSAdvValue( oResponse,"_MON_CTZ","double",NIL,"Property nMon_ctz as s:double on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::cMon_fecha         :=  WSAdvValue( oResponse,"_MON_FECHA","string",NIL,NIL,NIL,"S",NIL,NIL) 
Return

// WSDL Data Structure ClsFEXResponse_LastID

WSSTRUCT Service_ClsFEXResponse_LastID
	WSDATA   nId                       AS long
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT Service_ClsFEXResponse_LastID
	::Init()
Return Self

WSMETHOD INIT WSCLIENT Service_ClsFEXResponse_LastID
Return

WSMETHOD CLONE WSCLIENT Service_ClsFEXResponse_LastID
	Local oClone := Service_ClsFEXResponse_LastID():NEW()
	oClone:nId                  := ::nId
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT Service_ClsFEXResponse_LastID
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::nId                :=  WSAdvValue( oResponse,"_ID","long",NIL,"Property nId as s:long on SOAP Response not found.",NIL,"N",NIL,NIL) 
Return

// WSDL Data Structure ArrayOfClsFEXResponse_PtoVenta

WSSTRUCT Service_ArrayOfClsFEXResponse_PtoVenta
	WSDATA   oWSClsFEXResponse_PtoVenta AS Service_ClsFEXResponse_PtoVenta OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT Service_ArrayOfClsFEXResponse_PtoVenta
	::Init()
Return Self

WSMETHOD INIT WSCLIENT Service_ArrayOfClsFEXResponse_PtoVenta
	::oWSClsFEXResponse_PtoVenta := {} // Array Of  Service_CLSFEXRESPONSE_PTOVENTA():New()
Return

WSMETHOD CLONE WSCLIENT Service_ArrayOfClsFEXResponse_PtoVenta
	Local oClone := Service_ArrayOfClsFEXResponse_PtoVenta():NEW()
	oClone:oWSClsFEXResponse_PtoVenta := NIL
	If ::oWSClsFEXResponse_PtoVenta <> NIL 
		oClone:oWSClsFEXResponse_PtoVenta := {}
		aEval( ::oWSClsFEXResponse_PtoVenta , { |x| aadd( oClone:oWSClsFEXResponse_PtoVenta , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT Service_ArrayOfClsFEXResponse_PtoVenta
	Local nRElem1, oNodes1, nTElem1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNodes1 :=  WSAdvValue( oResponse,"_CLSFEXRESPONSE_PTOVENTA","ClsFEXResponse_PtoVenta",{},NIL,.T.,"O",NIL,NIL) 
	nTElem1 := len(oNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( oNodes1[nRElem1] )
			aadd(::oWSClsFEXResponse_PtoVenta , Service_ClsFEXResponse_PtoVenta():New() )
			::oWSClsFEXResponse_PtoVenta[len(::oWSClsFEXResponse_PtoVenta)]:SoapRecv(oNodes1[nRElem1])
		Endif
	Next
Return

// WSDL Data Structure ClsFEXResponse_CheckPermiso

WSSTRUCT Service_ClsFEXResponse_CheckPermiso
	WSDATA   cStatus                   AS string OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT Service_ClsFEXResponse_CheckPermiso
	::Init()
Return Self

WSMETHOD INIT WSCLIENT Service_ClsFEXResponse_CheckPermiso
Return

WSMETHOD CLONE WSCLIENT Service_ClsFEXResponse_CheckPermiso
	Local oClone := Service_ClsFEXResponse_CheckPermiso():NEW()
	oClone:cStatus              := ::cStatus
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT Service_ClsFEXResponse_CheckPermiso
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cStatus            :=  WSAdvValue( oResponse,"_STATUS","string",NIL,NIL,NIL,"S",NIL,NIL) 
Return

// WSDL Data Structure ArrayOfPermiso

WSSTRUCT Service_ArrayOfPermiso
	WSDATA   oWSPermiso                AS Service_Permiso OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT Service_ArrayOfPermiso
	::Init()
Return Self

WSMETHOD INIT WSCLIENT Service_ArrayOfPermiso
	::oWSPermiso           := {} // Array Of  Service_PERMISO():New()
Return

WSMETHOD CLONE WSCLIENT Service_ArrayOfPermiso
	Local oClone := Service_ArrayOfPermiso():NEW()
	oClone:oWSPermiso := NIL
	If ::oWSPermiso <> NIL 
		oClone:oWSPermiso := {}
		aEval( ::oWSPermiso , { |x| aadd( oClone:oWSPermiso , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPSEND WSCLIENT Service_ArrayOfPermiso
	Local cSoap := ""
	aEval( ::oWSPermiso , {|x| cSoap := cSoap  +  WSSoapValue("Permiso", x , x , "Permiso", .F. , .F., 0 , NIL, .F.)  } ) 
Return cSoap

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT Service_ArrayOfPermiso
	Local nRElem1, oNodes1, nTElem1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNodes1 :=  WSAdvValue( oResponse,"_PERMISO","Permiso",{},NIL,.T.,"O",NIL,NIL) 
	nTElem1 := len(oNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( oNodes1[nRElem1] )
			aadd(::oWSPermiso , Service_Permiso():New() )
			::oWSPermiso[len(::oWSPermiso)]:SoapRecv(oNodes1[nRElem1])
		Endif
	Next
Return

// WSDL Data Structure ArrayOfCmp_asoc

WSSTRUCT Service_ArrayOfCmp_asoc
	WSDATA   oWSCmp_asoc               AS Service_Cmp_asoc OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT Service_ArrayOfCmp_asoc
	::Init()
Return Self

WSMETHOD INIT WSCLIENT Service_ArrayOfCmp_asoc
	::oWSCmp_asoc          := {} // Array Of  Service_CMP_ASOC():New()
Return

WSMETHOD CLONE WSCLIENT Service_ArrayOfCmp_asoc
	Local oClone := Service_ArrayOfCmp_asoc():NEW()
	oClone:oWSCmp_asoc := NIL
	If ::oWSCmp_asoc <> NIL 
		oClone:oWSCmp_asoc := {}
		aEval( ::oWSCmp_asoc , { |x| aadd( oClone:oWSCmp_asoc , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPSEND WSCLIENT Service_ArrayOfCmp_asoc
	Local cSoap := ""
	aEval( ::oWSCmp_asoc , {|x| cSoap := cSoap  +  WSSoapValue("Cmp_asoc", x , x , "Cmp_asoc", .F. , .F., 0 , NIL, .F.)  } ) 
Return cSoap

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT Service_ArrayOfCmp_asoc
	Local nRElem1, oNodes1, nTElem1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNodes1 :=  WSAdvValue( oResponse,"_CMP_ASOC","Cmp_asoc",{},NIL,.T.,"O",NIL,NIL) 
	nTElem1 := len(oNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( oNodes1[nRElem1] )
			aadd(::oWSCmp_asoc , Service_Cmp_asoc():New() )
			::oWSCmp_asoc[len(::oWSCmp_asoc)]:SoapRecv(oNodes1[nRElem1])
		Endif
	Next
Return

// WSDL Data Structure ArrayOfItem

WSSTRUCT Service_ArrayOfItem
	WSDATA   oWSItem                   AS Service_Item OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT Service_ArrayOfItem
	::Init()
Return Self

WSMETHOD INIT WSCLIENT Service_ArrayOfItem
	::oWSItem              := {} // Array Of  Service_ITEM():New()
Return

WSMETHOD CLONE WSCLIENT Service_ArrayOfItem
	Local oClone := Service_ArrayOfItem():NEW()
	oClone:oWSItem := NIL
	If ::oWSItem <> NIL 
		oClone:oWSItem := {}
		aEval( ::oWSItem , { |x| aadd( oClone:oWSItem , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPSEND WSCLIENT Service_ArrayOfItem
	Local cSoap := ""
	aEval( ::oWSItem , {|x| cSoap := cSoap  +  WSSoapValue("Item", x , x , "Item", .F. , .F., 0 , NIL, .F.)  } ) 
Return cSoap

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT Service_ArrayOfItem
	Local nRElem1, oNodes1, nTElem1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNodes1 :=  WSAdvValue( oResponse,"_ITEM","Item",{},NIL,.T.,"O",NIL,NIL) 
	nTElem1 := len(oNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( oNodes1[nRElem1] )
			aadd(::oWSItem , Service_Item():New() )
			::oWSItem[len(::oWSItem)]:SoapRecv(oNodes1[nRElem1])
		Endif
	Next
Return

// WSDL Data Structure ClsFEXResponse_Tipo_Cbte

WSSTRUCT Service_ClsFEXResponse_Tipo_Cbte
	WSDATA   nCbte_Id                  AS short
	WSDATA   cCbte_Ds                  AS string OPTIONAL
	WSDATA   cCbte_vig_desde           AS string OPTIONAL
	WSDATA   cCbte_vig_hasta           AS string OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT Service_ClsFEXResponse_Tipo_Cbte
	::Init()
Return Self

WSMETHOD INIT WSCLIENT Service_ClsFEXResponse_Tipo_Cbte
Return

WSMETHOD CLONE WSCLIENT Service_ClsFEXResponse_Tipo_Cbte
	Local oClone := Service_ClsFEXResponse_Tipo_Cbte():NEW()
	oClone:nCbte_Id             := ::nCbte_Id
	oClone:cCbte_Ds             := ::cCbte_Ds
	oClone:cCbte_vig_desde      := ::cCbte_vig_desde
	oClone:cCbte_vig_hasta      := ::cCbte_vig_hasta
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT Service_ClsFEXResponse_Tipo_Cbte
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::nCbte_Id           :=  WSAdvValue( oResponse,"_CBTE_ID","short",NIL,"Property nCbte_Id as s:short on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::cCbte_Ds           :=  WSAdvValue( oResponse,"_CBTE_DS","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cCbte_vig_desde    :=  WSAdvValue( oResponse,"_CBTE_VIG_DESDE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cCbte_vig_hasta    :=  WSAdvValue( oResponse,"_CBTE_VIG_HASTA","string",NIL,NIL,NIL,"S",NIL,NIL) 
Return

// WSDL Data Structure ClsFEXResponse_Tex

WSSTRUCT Service_ClsFEXResponse_Tex
	WSDATA   nTex_Id                   AS short
	WSDATA   cTex_Ds                   AS string OPTIONAL
	WSDATA   cTex_vig_desde            AS string OPTIONAL
	WSDATA   cTex_vig_hasta            AS string OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT Service_ClsFEXResponse_Tex
	::Init()
Return Self

WSMETHOD INIT WSCLIENT Service_ClsFEXResponse_Tex
Return

WSMETHOD CLONE WSCLIENT Service_ClsFEXResponse_Tex
	Local oClone := Service_ClsFEXResponse_Tex():NEW()
	oClone:nTex_Id              := ::nTex_Id
	oClone:cTex_Ds              := ::cTex_Ds
	oClone:cTex_vig_desde       := ::cTex_vig_desde
	oClone:cTex_vig_hasta       := ::cTex_vig_hasta
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT Service_ClsFEXResponse_Tex
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::nTex_Id            :=  WSAdvValue( oResponse,"_TEX_ID","short",NIL,"Property nTex_Id as s:short on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::cTex_Ds            :=  WSAdvValue( oResponse,"_TEX_DS","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cTex_vig_desde     :=  WSAdvValue( oResponse,"_TEX_VIG_DESDE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cTex_vig_hasta     :=  WSAdvValue( oResponse,"_TEX_VIG_HASTA","string",NIL,NIL,NIL,"S",NIL,NIL) 
Return

// WSDL Data Structure ClsFEXResponse_Inc

WSSTRUCT Service_ClsFEXResponse_Inc
	WSDATA   cInc_Id                   AS string OPTIONAL
	WSDATA   cInc_Ds                   AS string OPTIONAL
	WSDATA   cInc_vig_desde            AS string OPTIONAL
	WSDATA   cInc_vig_hasta            AS string OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT Service_ClsFEXResponse_Inc
	::Init()
Return Self

WSMETHOD INIT WSCLIENT Service_ClsFEXResponse_Inc
Return

WSMETHOD CLONE WSCLIENT Service_ClsFEXResponse_Inc
	Local oClone := Service_ClsFEXResponse_Inc():NEW()
	oClone:cInc_Id              := ::cInc_Id
	oClone:cInc_Ds              := ::cInc_Ds
	oClone:cInc_vig_desde       := ::cInc_vig_desde
	oClone:cInc_vig_hasta       := ::cInc_vig_hasta
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT Service_ClsFEXResponse_Inc
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cInc_Id            :=  WSAdvValue( oResponse,"_INC_ID","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cInc_Ds            :=  WSAdvValue( oResponse,"_INC_DS","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cInc_vig_desde     :=  WSAdvValue( oResponse,"_INC_VIG_DESDE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cInc_vig_hasta     :=  WSAdvValue( oResponse,"_INC_VIG_HASTA","string",NIL,NIL,NIL,"S",NIL,NIL) 
Return

// WSDL Data Structure ClsFEXResponse_Idi

WSSTRUCT Service_ClsFEXResponse_Idi
	WSDATA   nIdi_Id                   AS short
	WSDATA   cIdi_Ds                   AS string OPTIONAL
	WSDATA   cIdi_vig_desde            AS string OPTIONAL
	WSDATA   cIdi_vig_hasta            AS string OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT Service_ClsFEXResponse_Idi
	::Init()
Return Self

WSMETHOD INIT WSCLIENT Service_ClsFEXResponse_Idi
Return

WSMETHOD CLONE WSCLIENT Service_ClsFEXResponse_Idi
	Local oClone := Service_ClsFEXResponse_Idi():NEW()
	oClone:nIdi_Id              := ::nIdi_Id
	oClone:cIdi_Ds              := ::cIdi_Ds
	oClone:cIdi_vig_desde       := ::cIdi_vig_desde
	oClone:cIdi_vig_hasta       := ::cIdi_vig_hasta
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT Service_ClsFEXResponse_Idi
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::nIdi_Id            :=  WSAdvValue( oResponse,"_IDI_ID","short",NIL,"Property nIdi_Id as s:short on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::cIdi_Ds            :=  WSAdvValue( oResponse,"_IDI_DS","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cIdi_vig_desde     :=  WSAdvValue( oResponse,"_IDI_VIG_DESDE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cIdi_vig_hasta     :=  WSAdvValue( oResponse,"_IDI_VIG_HASTA","string",NIL,NIL,NIL,"S",NIL,NIL) 
Return

// WSDL Data Structure ClsFEXResponse_UMed

WSSTRUCT Service_ClsFEXResponse_UMed
	WSDATA   nUmed_Id                  AS short
	WSDATA   cUmed_Ds                  AS string OPTIONAL
	WSDATA   cUmed_vig_desde           AS string OPTIONAL
	WSDATA   cUmed_vig_hasta           AS string OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT Service_ClsFEXResponse_UMed
	::Init()
Return Self

WSMETHOD INIT WSCLIENT Service_ClsFEXResponse_UMed
Return

WSMETHOD CLONE WSCLIENT Service_ClsFEXResponse_UMed
	Local oClone := Service_ClsFEXResponse_UMed():NEW()
	oClone:nUmed_Id             := ::nUmed_Id
	oClone:cUmed_Ds             := ::cUmed_Ds
	oClone:cUmed_vig_desde      := ::cUmed_vig_desde
	oClone:cUmed_vig_hasta      := ::cUmed_vig_hasta
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT Service_ClsFEXResponse_UMed
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::nUmed_Id           :=  WSAdvValue( oResponse,"_UMED_ID","short",NIL,"Property nUmed_Id as s:short on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::cUmed_Ds           :=  WSAdvValue( oResponse,"_UMED_DS","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cUmed_vig_desde    :=  WSAdvValue( oResponse,"_UMED_VIG_DESDE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cUmed_vig_hasta    :=  WSAdvValue( oResponse,"_UMED_VIG_HASTA","string",NIL,NIL,NIL,"S",NIL,NIL) 
Return

// WSDL Data Structure ClsFEXResponse_DST_pais

WSSTRUCT Service_ClsFEXResponse_DST_pais
	WSDATA   cDST_Codigo               AS string OPTIONAL
	WSDATA   cDST_Ds                   AS string OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT Service_ClsFEXResponse_DST_pais
	::Init()
Return Self

WSMETHOD INIT WSCLIENT Service_ClsFEXResponse_DST_pais
Return

WSMETHOD CLONE WSCLIENT Service_ClsFEXResponse_DST_pais
	Local oClone := Service_ClsFEXResponse_DST_pais():NEW()
	oClone:cDST_Codigo          := ::cDST_Codigo
	oClone:cDST_Ds              := ::cDST_Ds
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT Service_ClsFEXResponse_DST_pais
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cDST_Codigo        :=  WSAdvValue( oResponse,"_DST_CODIGO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cDST_Ds            :=  WSAdvValue( oResponse,"_DST_DS","string",NIL,NIL,NIL,"S",NIL,NIL) 
Return

// WSDL Data Structure ClsFEXResponse_DST_cuit

WSSTRUCT Service_ClsFEXResponse_DST_cuit
	WSDATA   nDST_CUIT                 AS long
	WSDATA   cDST_Ds                   AS string OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT Service_ClsFEXResponse_DST_cuit
	::Init()
Return Self

WSMETHOD INIT WSCLIENT Service_ClsFEXResponse_DST_cuit
Return

WSMETHOD CLONE WSCLIENT Service_ClsFEXResponse_DST_cuit
	Local oClone := Service_ClsFEXResponse_DST_cuit():NEW()
	oClone:nDST_CUIT            := ::nDST_CUIT
	oClone:cDST_Ds              := ::cDST_Ds
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT Service_ClsFEXResponse_DST_cuit
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::nDST_CUIT          :=  WSAdvValue( oResponse,"_DST_CUIT","long",NIL,"Property nDST_CUIT as s:long on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::cDST_Ds            :=  WSAdvValue( oResponse,"_DST_DS","string",NIL,NIL,NIL,"S",NIL,NIL) 
Return

// WSDL Data Structure ClsFEXResponse_Mon

WSSTRUCT Service_ClsFEXResponse_Mon
	WSDATA   cMon_Id                   AS string OPTIONAL
	WSDATA   cMon_Ds                   AS string OPTIONAL
	WSDATA   cMon_vig_desde            AS string OPTIONAL
	WSDATA   cMon_vig_hasta            AS string OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT Service_ClsFEXResponse_Mon
	::Init()
Return Self

WSMETHOD INIT WSCLIENT Service_ClsFEXResponse_Mon
Return

WSMETHOD CLONE WSCLIENT Service_ClsFEXResponse_Mon
	Local oClone := Service_ClsFEXResponse_Mon():NEW()
	oClone:cMon_Id              := ::cMon_Id
	oClone:cMon_Ds              := ::cMon_Ds
	oClone:cMon_vig_desde       := ::cMon_vig_desde
	oClone:cMon_vig_hasta       := ::cMon_vig_hasta
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT Service_ClsFEXResponse_Mon
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cMon_Id            :=  WSAdvValue( oResponse,"_MON_ID","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cMon_Ds            :=  WSAdvValue( oResponse,"_MON_DS","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cMon_vig_desde     :=  WSAdvValue( oResponse,"_MON_VIG_DESDE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cMon_vig_hasta     :=  WSAdvValue( oResponse,"_MON_VIG_HASTA","string",NIL,NIL,NIL,"S",NIL,NIL) 
Return

// WSDL Data Structure ClsFEXResponse_PtoVenta

WSSTRUCT Service_ClsFEXResponse_PtoVenta
	WSDATA   nPve_Nro                  AS short
	WSDATA   cPve_Bloqueado            AS string OPTIONAL
	WSDATA   cPve_FchBaja              AS string OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT Service_ClsFEXResponse_PtoVenta
	::Init()
Return Self

WSMETHOD INIT WSCLIENT Service_ClsFEXResponse_PtoVenta
Return

WSMETHOD CLONE WSCLIENT Service_ClsFEXResponse_PtoVenta
	Local oClone := Service_ClsFEXResponse_PtoVenta():NEW()
	oClone:nPve_Nro             := ::nPve_Nro
	oClone:cPve_Bloqueado       := ::cPve_Bloqueado
	oClone:cPve_FchBaja         := ::cPve_FchBaja
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT Service_ClsFEXResponse_PtoVenta
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::nPve_Nro           :=  WSAdvValue( oResponse,"_PVE_NRO","short",NIL,"Property nPve_Nro as s:short on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::cPve_Bloqueado     :=  WSAdvValue( oResponse,"_PVE_BLOQUEADO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cPve_FchBaja       :=  WSAdvValue( oResponse,"_PVE_FCHBAJA","string",NIL,NIL,NIL,"S",NIL,NIL) 
Return

// WSDL Data Structure Permiso

WSSTRUCT Service_Permiso
	WSDATA   cId_permiso               AS string OPTIONAL
	WSDATA   nDst_merc                 AS int
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT Service_Permiso
	::Init()
Return Self

WSMETHOD INIT WSCLIENT Service_Permiso
Return

WSMETHOD CLONE WSCLIENT Service_Permiso
	Local oClone := Service_Permiso():NEW()
	oClone:cId_permiso          := ::cId_permiso
	oClone:nDst_merc            := ::nDst_merc
Return oClone

WSMETHOD SOAPSEND WSCLIENT Service_Permiso
	Local cSoap := ""
	cSoap += WSSoapValue("Id_permiso", ::cId_permiso, ::cId_permiso , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("Dst_merc", ::nDst_merc, ::nDst_merc , "int", .T. , .F., 0 , NIL, .F.) 
Return cSoap

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT Service_Permiso
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cId_permiso        :=  WSAdvValue( oResponse,"_ID_PERMISO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::nDst_merc          :=  WSAdvValue( oResponse,"_DST_MERC","int",NIL,"Property nDst_merc as s:int on SOAP Response not found.",NIL,"N",NIL,NIL) 
Return

// WSDL Data Structure Cmp_asoc

WSSTRUCT Service_Cmp_asoc
	WSDATA   nCBte_tipo                AS short
	WSDATA   nCbte_punto_vta           AS short
	WSDATA   nCbte_nro                 AS long
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT Service_Cmp_asoc
	::Init()
Return Self

WSMETHOD INIT WSCLIENT Service_Cmp_asoc
Return

WSMETHOD CLONE WSCLIENT Service_Cmp_asoc
	Local oClone := Service_Cmp_asoc():NEW()
	oClone:nCBte_tipo           := ::nCBte_tipo
	oClone:nCbte_punto_vta      := ::nCbte_punto_vta
	oClone:nCbte_nro            := ::nCbte_nro
Return oClone

WSMETHOD SOAPSEND WSCLIENT Service_Cmp_asoc
	Local cSoap := ""
	cSoap += WSSoapValue("CBte_tipo", ::nCBte_tipo, ::nCBte_tipo , "short", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("Cbte_punto_vta", ::nCbte_punto_vta, ::nCbte_punto_vta , "short", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("Cbte_nro", ::nCbte_nro, ::nCbte_nro , "long", .T. , .F., 0 , NIL, .F.) 
Return cSoap

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT Service_Cmp_asoc
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::nCBte_tipo         :=  WSAdvValue( oResponse,"_CBTE_TIPO","short",NIL,"Property nCBte_tipo as s:short on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::nCbte_punto_vta    :=  WSAdvValue( oResponse,"_CBTE_PUNTO_VTA","short",NIL,"Property nCbte_punto_vta as s:short on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::nCbte_nro          :=  WSAdvValue( oResponse,"_CBTE_NRO","long",NIL,"Property nCbte_nro as s:long on SOAP Response not found.",NIL,"N",NIL,NIL) 
Return

// WSDL Data Structure Item

WSSTRUCT Service_Item
	WSDATA   cPro_codigo               AS string OPTIONAL
	WSDATA   cPro_ds                   AS string OPTIONAL
	WSDATA   nPro_qty                  AS double
	WSDATA   nPro_umed                 AS int
	WSDATA   nPro_precio_uni           AS double
	WSDATA   nPro_total_item           AS double
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT Service_Item
	::Init()
Return Self

WSMETHOD INIT WSCLIENT Service_Item
Return

WSMETHOD CLONE WSCLIENT Service_Item
	Local oClone := Service_Item():NEW()
	oClone:cPro_codigo          := ::cPro_codigo
	oClone:cPro_ds              := ::cPro_ds
	oClone:nPro_qty             := ::nPro_qty
	oClone:nPro_umed            := ::nPro_umed
	oClone:nPro_precio_uni      := ::nPro_precio_uni
	oClone:nPro_total_item      := ::nPro_total_item
Return oClone

WSMETHOD SOAPSEND WSCLIENT Service_Item
	Local cSoap := ""
	cSoap += WSSoapValue("Pro_codigo", ::cPro_codigo, ::cPro_codigo , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("Pro_ds", ::cPro_ds, ::cPro_ds , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("Pro_qty", ::nPro_qty, ::nPro_qty , "double", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("Pro_umed", ::nPro_umed, ::nPro_umed , "int", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("Pro_precio_uni", ::nPro_precio_uni, ::nPro_precio_uni , "double", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("Pro_total_item", ::nPro_total_item, ::nPro_total_item , "double", .T. , .F., 0 , NIL, .F.) 
Return cSoap

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT Service_Item
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cPro_codigo        :=  WSAdvValue( oResponse,"_PRO_CODIGO","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cPro_ds            :=  WSAdvValue( oResponse,"_PRO_DS","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::nPro_qty           :=  WSAdvValue( oResponse,"_PRO_QTY","double",NIL,"Property nPro_qty as s:double on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::nPro_umed          :=  WSAdvValue( oResponse,"_PRO_UMED","int",NIL,"Property nPro_umed as s:int on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::nPro_precio_uni    :=  WSAdvValue( oResponse,"_PRO_PRECIO_UNI","double",NIL,"Property nPro_precio_uni as s:double on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::nPro_total_item    :=  WSAdvValue( oResponse,"_PRO_TOTAL_ITEM","double",NIL,"Property nPro_total_item as s:double on SOAP Response not found.",NIL,"N",NIL,NIL) 
Return


