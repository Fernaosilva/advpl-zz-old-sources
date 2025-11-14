#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH" 

/* ===============================================================================
WSDL Location    http://localhost:8081/nfe/SPEDADM.apw?WSDL
Gerado em        09/29/10 10:37:20
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.060117
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
================================================================================ */

User Function _NXULZID ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSSPEDADM
------------------------------------------------------------------------------- */

WSCLIENT WSSPEDADM

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD ADDENTFILE
	WSMETHOD ADMCLEAR
	WSMETHOD ADMEMISS
	WSMETHOD ADMEMPRESAS
	WSMETHOD ADMPARTICIPANTES
	WSMETHOD ADMSIGNATARIOS
	WSMETHOD CONSULTEMISS
	WSMETHOD ENTIDADEATIVA
	WSMETHOD ENTIDADECLEAR
	WSMETHOD GETADMEMPRESAS
	WSMETHOD GETADMEMPRESASID
	WSMETHOD GETINFOPEDNFE
	WSMETHOD GETPASSENT

	WSDATA   _URL                      AS String
	WSDATA   cUSERTOKEN                AS string
	WSDATA   cKEYPASS                  AS string
	WSDATA   cCNPJ                     AS string
	WSDATA   cNOME                     AS string
	WSDATA   cADDENTFILERESULT         AS string
	WSDATA   cID_ENT                   AS string
	WSDATA   nORDEM                    AS integer
	WSDATA   cIND_ESC                  AS string
	WSDATA   cCLEAR_ALL                AS string
	WSDATA   lPROCCAD                  AS boolean
	WSDATA   lPROCSALD                 AS boolean
	WSDATA   lPROCMOV                  AS boolean
	WSDATA   lPROCDEM                  AS boolean
	WSDATA   cADMCLEARRESULT           AS string
	WSDATA   cCPF                      AS string
	WSDATA   cIE                       AS string
	WSDATA   cUF                       AS string
	WSDATA   nOPC                      AS integer
	WSDATA   oWSARQUIVO                AS SPEDADM_ARQUIVOAUT
	WSDATA   cPARTNER                  AS string
	WSDATA   oWSADMEMISSRESULT         AS SPEDADM_AUTEMP_EMISSAO
	WSDATA   oWSEMPRESA                AS SPEDADM_SPED_ENTIDADE
	WSDATA   oWSOUTRASINSCRICOES       AS SPEDADM_SPED_ENTIDADEREFERENCIAL
	WSDATA   cADMEMPRESASRESULT        AS string
	WSDATA   oWSPARTICIPANTE           AS SPEDADM_SPED_PARTICIPANTE
	WSDATA   cADMPARTICIPANTESRESULT   AS string
	WSDATA   oWSSIGNATARIO             AS SPEDADM_SPED_SIGNATARIO
	WSDATA   cADMSIGNATARIOSRESULT     AS string
	WSDATA   cPEDIDO                   AS string
	WSDATA   cIDINICIAL                AS string
	WSDATA   cIDFINAL                  AS string
	WSDATA   oWSCONSULTEMISSRESULT     AS SPEDADM_ARRAYOFCONTROLENFEEMISS
	WSDATA   cENTIDADEATIVARESULT      AS string
	WSDATA   cENTIDADECLEARRESULT      AS string
	WSDATA   cIDEMPRESA                AS string
	WSDATA   oWSGETADMEMPRESASRESULT   AS SPEDADM_ARRAYOFSPED_ENTIDADE
	WSDATA   cGETADMEMPRESASIDRESULT   AS string
	WSDATA   oWSGETINFOPEDNFERESULT    AS SPEDADM_PEDIDOSNFE
	WSDATA   cNEWPASS                  AS string
	WSDATA   cGETPASSENTRESULT         AS string

	// Estruturas mantidas por compatibilidade - NÃO USAR
	WSDATA   oWSARQUIVOAUT             AS SPEDADM_ARQUIVOAUT
	WSDATA   oWSSPED_ENTIDADE          AS SPEDADM_SPED_ENTIDADE
	WSDATA   oWSSPED_ENTIDADEREFERENCIAL AS SPEDADM_SPED_ENTIDADEREFERENCIAL
	WSDATA   oWSSPED_PARTICIPANTE      AS SPEDADM_SPED_PARTICIPANTE
	WSDATA   oWSSPED_SIGNATARIO        AS SPEDADM_SPED_SIGNATARIO

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSSPEDADM
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.100812P-20100901] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSSPEDADM
	::oWSARQUIVO         := SPEDADM_ARQUIVOAUT():New()
	::oWSADMEMISSRESULT  := SPEDADM_AUTEMP_EMISSAO():New()
	::oWSEMPRESA         := SPEDADM_SPED_ENTIDADE():New()
	::oWSOUTRASINSCRICOES := SPEDADM_SPED_ENTIDADEREFERENCIAL():New()
	::oWSPARTICIPANTE    := SPEDADM_SPED_PARTICIPANTE():New()
	::oWSSIGNATARIO      := SPEDADM_SPED_SIGNATARIO():New()
	::oWSCONSULTEMISSRESULT := SPEDADM_ARRAYOFCONTROLENFEEMISS():New()
	::oWSGETADMEMPRESASRESULT := SPEDADM_ARRAYOFSPED_ENTIDADE():New()
	::oWSGETINFOPEDNFERESULT := SPEDADM_PEDIDOSNFE():New()

	// Estruturas mantidas por compatibilidade - NÃO USAR
	::oWSARQUIVOAUT      := ::oWSARQUIVO
	::oWSSPED_ENTIDADE   := ::oWSEMPRESA
	::oWSSPED_ENTIDADEREFERENCIAL := ::oWSOUTRASINSCRICOES
	::oWSSPED_PARTICIPANTE := ::oWSPARTICIPANTE
	::oWSSPED_SIGNATARIO := ::oWSSIGNATARIO
Return

WSMETHOD RESET WSCLIENT WSSPEDADM
	::cUSERTOKEN         := NIL 
	::cKEYPASS           := NIL 
	::cCNPJ              := NIL 
	::cNOME              := NIL 
	::cADDENTFILERESULT  := NIL 
	::cID_ENT            := NIL 
	::nORDEM             := NIL 
	::cIND_ESC           := NIL 
	::cCLEAR_ALL         := NIL 
	::lPROCCAD           := NIL 
	::lPROCSALD          := NIL 
	::lPROCMOV           := NIL 
	::lPROCDEM           := NIL 
	::cADMCLEARRESULT    := NIL 
	::cCPF               := NIL 
	::cIE                := NIL 
	::cUF                := NIL 
	::nOPC               := NIL 
	::oWSARQUIVO         := NIL 
	::cPARTNER           := NIL 
	::oWSADMEMISSRESULT  := NIL 
	::oWSEMPRESA         := NIL 
	::oWSOUTRASINSCRICOES := NIL 
	::cADMEMPRESASRESULT := NIL 
	::oWSPARTICIPANTE    := NIL 
	::cADMPARTICIPANTESRESULT := NIL 
	::oWSSIGNATARIO      := NIL 
	::cADMSIGNATARIOSRESULT := NIL 
	::cPEDIDO            := NIL 
	::cIDINICIAL         := NIL 
	::cIDFINAL           := NIL 
	::oWSCONSULTEMISSRESULT := NIL 
	::cENTIDADEATIVARESULT := NIL 
	::cENTIDADECLEARRESULT := NIL 
	::cIDEMPRESA         := NIL 
	::oWSGETADMEMPRESASRESULT := NIL 
	::cGETADMEMPRESASIDRESULT := NIL 
	::oWSGETINFOPEDNFERESULT := NIL 
	::cNEWPASS           := NIL 
	::cGETPASSENTRESULT  := NIL 

	// Estruturas mantidas por compatibilidade - NÃO USAR
	::oWSARQUIVOAUT      := NIL
	::oWSSPED_ENTIDADE   := NIL
	::oWSSPED_ENTIDADEREFERENCIAL := NIL
	::oWSSPED_PARTICIPANTE := NIL
	::oWSSPED_SIGNATARIO := NIL
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSSPEDADM
Local oClone := WSSPEDADM():New()
	oClone:_URL          := ::_URL 
	oClone:cUSERTOKEN    := ::cUSERTOKEN
	oClone:cKEYPASS      := ::cKEYPASS
	oClone:cCNPJ         := ::cCNPJ
	oClone:cNOME         := ::cNOME
	oClone:cADDENTFILERESULT := ::cADDENTFILERESULT
	oClone:cID_ENT       := ::cID_ENT
	oClone:nORDEM        := ::nORDEM
	oClone:cIND_ESC      := ::cIND_ESC
	oClone:cCLEAR_ALL    := ::cCLEAR_ALL
	oClone:lPROCCAD      := ::lPROCCAD
	oClone:lPROCSALD     := ::lPROCSALD
	oClone:lPROCMOV      := ::lPROCMOV
	oClone:lPROCDEM      := ::lPROCDEM
	oClone:cADMCLEARRESULT := ::cADMCLEARRESULT
	oClone:cCPF          := ::cCPF
	oClone:cIE           := ::cIE
	oClone:cUF           := ::cUF
	oClone:nOPC          := ::nOPC
	oClone:oWSARQUIVO    :=  IIF(::oWSARQUIVO = NIL , NIL ,::oWSARQUIVO:Clone() )
	oClone:cPARTNER      := ::cPARTNER
	oClone:oWSADMEMISSRESULT :=  IIF(::oWSADMEMISSRESULT = NIL , NIL ,::oWSADMEMISSRESULT:Clone() )
	oClone:oWSEMPRESA    :=  IIF(::oWSEMPRESA = NIL , NIL ,::oWSEMPRESA:Clone() )
	oClone:oWSOUTRASINSCRICOES :=  IIF(::oWSOUTRASINSCRICOES = NIL , NIL ,::oWSOUTRASINSCRICOES:Clone() )
	oClone:cADMEMPRESASRESULT := ::cADMEMPRESASRESULT
	oClone:oWSPARTICIPANTE :=  IIF(::oWSPARTICIPANTE = NIL , NIL ,::oWSPARTICIPANTE:Clone() )
	oClone:cADMPARTICIPANTESRESULT := ::cADMPARTICIPANTESRESULT
	oClone:oWSSIGNATARIO :=  IIF(::oWSSIGNATARIO = NIL , NIL ,::oWSSIGNATARIO:Clone() )
	oClone:cADMSIGNATARIOSRESULT := ::cADMSIGNATARIOSRESULT
	oClone:cPEDIDO       := ::cPEDIDO
	oClone:cIDINICIAL    := ::cIDINICIAL
	oClone:cIDFINAL      := ::cIDFINAL
	oClone:oWSCONSULTEMISSRESULT :=  IIF(::oWSCONSULTEMISSRESULT = NIL , NIL ,::oWSCONSULTEMISSRESULT:Clone() )
	oClone:cENTIDADEATIVARESULT := ::cENTIDADEATIVARESULT
	oClone:cENTIDADECLEARRESULT := ::cENTIDADECLEARRESULT
	oClone:cIDEMPRESA    := ::cIDEMPRESA
	oClone:oWSGETADMEMPRESASRESULT :=  IIF(::oWSGETADMEMPRESASRESULT = NIL , NIL ,::oWSGETADMEMPRESASRESULT:Clone() )
	oClone:cGETADMEMPRESASIDRESULT := ::cGETADMEMPRESASIDRESULT
	oClone:oWSGETINFOPEDNFERESULT :=  IIF(::oWSGETINFOPEDNFERESULT = NIL , NIL ,::oWSGETINFOPEDNFERESULT:Clone() )
	oClone:cNEWPASS      := ::cNEWPASS
	oClone:cGETPASSENTRESULT := ::cGETPASSENTRESULT

	// Estruturas mantidas por compatibilidade - NÃO USAR
	oClone:oWSARQUIVOAUT := oClone:oWSARQUIVO
	oClone:oWSSPED_ENTIDADE := oClone:oWSEMPRESA
	oClone:oWSSPED_ENTIDADEREFERENCIAL := oClone:oWSOUTRASINSCRICOES
	oClone:oWSSPED_PARTICIPANTE := oClone:oWSPARTICIPANTE
	oClone:oWSSPED_SIGNATARIO := oClone:oWSSIGNATARIO
Return oClone

/* -------------------------------------------------------------------------------
WSDL Method ADDENTFILE of Service WSSPEDADM
------------------------------------------------------------------------------- */

WSMETHOD ADDENTFILE WSSEND cUSERTOKEN,cKEYPASS,cCNPJ,cNOME WSRECEIVE cADDENTFILERESULT WSCLIENT WSSPEDADM
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<ADDENTFILE xmlns="http://webservices.totvs.com.br/spedadm.apw">'
cSoap += WSSoapValue("USERTOKEN", ::cUSERTOKEN, cUSERTOKEN , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("KEYPASS", ::cKEYPASS, cKEYPASS , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("CNPJ", ::cCNPJ, cCNPJ , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("NOME", ::cNOME, cNOME , "string", .T. , .F., 0 ) 
cSoap += "</ADDENTFILE>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://webservices.totvs.com.br/spedadm.apw/ADDENTFILE",; 
	"DOCUMENT","http://webservices.totvs.com.br/spedadm.apw",,"1.031217",; 
	"http://localhost:8081/nfe/SPEDADM.apw")

::Init()
::cADDENTFILERESULT  :=  WSAdvValue( oXmlRet,"_ADDENTFILERESPONSE:_ADDENTFILERESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

/* -------------------------------------------------------------------------------
WSDL Method ADMCLEAR of Service WSSPEDADM
------------------------------------------------------------------------------- */

WSMETHOD ADMCLEAR WSSEND cUSERTOKEN,cID_ENT,nORDEM,cIND_ESC,cCLEAR_ALL,lPROCCAD,lPROCSALD,lPROCMOV,lPROCDEM WSRECEIVE cADMCLEARRESULT WSCLIENT WSSPEDADM
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<ADMCLEAR xmlns="http://webservices.totvs.com.br/spedadm.apw">'
cSoap += WSSoapValue("USERTOKEN", ::cUSERTOKEN, cUSERTOKEN , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("ID_ENT", ::cID_ENT, cID_ENT , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("ORDEM", ::nORDEM, nORDEM , "integer", .F. , .F., 0 ) 
cSoap += WSSoapValue("IND_ESC", ::cIND_ESC, cIND_ESC , "string", .F. , .F., 0 ) 
cSoap += WSSoapValue("CLEAR_ALL", ::cCLEAR_ALL, cCLEAR_ALL , "string", .F. , .F., 0 ) 
cSoap += WSSoapValue("PROCCAD", ::lPROCCAD, lPROCCAD , "boolean", .T. , .F., 0 ) 
cSoap += WSSoapValue("PROCSALD", ::lPROCSALD, lPROCSALD , "boolean", .T. , .F., 0 ) 
cSoap += WSSoapValue("PROCMOV", ::lPROCMOV, lPROCMOV , "boolean", .T. , .F., 0 ) 
cSoap += WSSoapValue("PROCDEM", ::lPROCDEM, lPROCDEM , "boolean", .T. , .F., 0 ) 
cSoap += "</ADMCLEAR>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://webservices.totvs.com.br/spedadm.apw/ADMCLEAR",; 
	"DOCUMENT","http://webservices.totvs.com.br/spedadm.apw",,"1.031217",; 
	"http://localhost:8081/nfe/SPEDADM.apw")

::Init()
::cADMCLEARRESULT    :=  WSAdvValue( oXmlRet,"_ADMCLEARRESPONSE:_ADMCLEARRESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

/* -------------------------------------------------------------------------------
WSDL Method ADMEMISS of Service WSSPEDADM
------------------------------------------------------------------------------- */

WSMETHOD ADMEMISS WSSEND cUSERTOKEN,cID_ENT,cCNPJ,cCPF,cIE,cUF,nOPC,oWSARQUIVO,cPARTNER WSRECEIVE oWSADMEMISSRESULT WSCLIENT WSSPEDADM
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<ADMEMISS xmlns="http://webservices.totvs.com.br/spedadm.apw">'
cSoap += WSSoapValue("USERTOKEN", ::cUSERTOKEN, cUSERTOKEN , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("ID_ENT", ::cID_ENT, cID_ENT , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("CNPJ", ::cCNPJ, cCNPJ , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("CPF", ::cCPF, cCPF , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("IE", ::cIE, cIE , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("UF", ::cUF, cUF , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("OPC", ::nOPC, nOPC , "integer", .T. , .F., 0 ) 
cSoap += WSSoapValue("ARQUIVO", ::oWSARQUIVO, oWSARQUIVO , "ARQUIVOAUT", .T. , .F., 0 ) 
cSoap += WSSoapValue("PARTNER", ::cPARTNER, cPARTNER , "string", .F. , .F., 0 ) 
cSoap += "</ADMEMISS>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://webservices.totvs.com.br/spedadm.apw/ADMEMISS",; 
	"DOCUMENT","http://webservices.totvs.com.br/spedadm.apw",,"1.031217",; 
	"http://localhost:8081/nfe/SPEDADM.apw")

::Init()
::oWSADMEMISSRESULT:SoapRecv( WSAdvValue( oXmlRet,"_ADMEMISSRESPONSE:_ADMEMISSRESULT","AUTEMP_EMISSAO",NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

/* -------------------------------------------------------------------------------
WSDL Method ADMEMPRESAS of Service WSSPEDADM
------------------------------------------------------------------------------- */

WSMETHOD ADMEMPRESAS WSSEND cUSERTOKEN,oWSEMPRESA,oWSOUTRASINSCRICOES WSRECEIVE cADMEMPRESASRESULT WSCLIENT WSSPEDADM
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<ADMEMPRESAS xmlns="http://webservices.totvs.com.br/spedadm.apw">'
cSoap += WSSoapValue("USERTOKEN", ::cUSERTOKEN, cUSERTOKEN , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("EMPRESA", ::oWSEMPRESA, oWSEMPRESA , "SPED_ENTIDADE", .T. , .F., 0 ) 
cSoap += WSSoapValue("OUTRASINSCRICOES", ::oWSOUTRASINSCRICOES, oWSOUTRASINSCRICOES , "SPED_ENTIDADEREFERENCIAL", .T. , .F., 0 ) 
cSoap += "</ADMEMPRESAS>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://webservices.totvs.com.br/spedadm.apw/ADMEMPRESAS",; 
	"DOCUMENT","http://webservices.totvs.com.br/spedadm.apw",,"1.031217",; 
	"http://localhost:8081/nfe/SPEDADM.apw")

::Init()
::cADMEMPRESASRESULT :=  WSAdvValue( oXmlRet,"_ADMEMPRESASRESPONSE:_ADMEMPRESASRESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

/* -------------------------------------------------------------------------------
WSDL Method ADMPARTICIPANTES of Service WSSPEDADM
------------------------------------------------------------------------------- */

WSMETHOD ADMPARTICIPANTES WSSEND cUSERTOKEN,oWSPARTICIPANTE WSRECEIVE cADMPARTICIPANTESRESULT WSCLIENT WSSPEDADM
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<ADMPARTICIPANTES xmlns="http://webservices.totvs.com.br/spedadm.apw">'
cSoap += WSSoapValue("USERTOKEN", ::cUSERTOKEN, cUSERTOKEN , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("PARTICIPANTE", ::oWSPARTICIPANTE, oWSPARTICIPANTE , "SPED_PARTICIPANTE", .T. , .F., 0 ) 
cSoap += "</ADMPARTICIPANTES>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://webservices.totvs.com.br/spedadm.apw/ADMPARTICIPANTES",; 
	"DOCUMENT","http://webservices.totvs.com.br/spedadm.apw",,"1.031217",; 
	"http://localhost:8081/nfe/SPEDADM.apw")

::Init()
::cADMPARTICIPANTESRESULT :=  WSAdvValue( oXmlRet,"_ADMPARTICIPANTESRESPONSE:_ADMPARTICIPANTESRESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

/* -------------------------------------------------------------------------------
WSDL Method ADMSIGNATARIOS of Service WSSPEDADM
------------------------------------------------------------------------------- */

WSMETHOD ADMSIGNATARIOS WSSEND cUSERTOKEN,oWSSIGNATARIO WSRECEIVE cADMSIGNATARIOSRESULT WSCLIENT WSSPEDADM
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<ADMSIGNATARIOS xmlns="http://webservices.totvs.com.br/spedadm.apw">'
cSoap += WSSoapValue("USERTOKEN", ::cUSERTOKEN, cUSERTOKEN , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("SIGNATARIO", ::oWSSIGNATARIO, oWSSIGNATARIO , "SPED_SIGNATARIO", .T. , .F., 0 ) 
cSoap += "</ADMSIGNATARIOS>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://webservices.totvs.com.br/spedadm.apw/ADMSIGNATARIOS",; 
	"DOCUMENT","http://webservices.totvs.com.br/spedadm.apw",,"1.031217",; 
	"http://localhost:8081/nfe/SPEDADM.apw")

::Init()
::cADMSIGNATARIOSRESULT :=  WSAdvValue( oXmlRet,"_ADMSIGNATARIOSRESPONSE:_ADMSIGNATARIOSRESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

/* -------------------------------------------------------------------------------
WSDL Method CONSULTEMISS of Service WSSPEDADM
------------------------------------------------------------------------------- */

WSMETHOD CONSULTEMISS WSSEND cUSERTOKEN,cID_ENT,cPEDIDO,cIDINICIAL,cIDFINAL WSRECEIVE oWSCONSULTEMISSRESULT WSCLIENT WSSPEDADM
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<CONSULTEMISS xmlns="http://webservices.totvs.com.br/spedadm.apw">'
cSoap += WSSoapValue("USERTOKEN", ::cUSERTOKEN, cUSERTOKEN , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("ID_ENT", ::cID_ENT, cID_ENT , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("PEDIDO", ::cPEDIDO, cPEDIDO , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("IDINICIAL", ::cIDINICIAL, cIDINICIAL , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("IDFINAL", ::cIDFINAL, cIDFINAL , "string", .T. , .F., 0 ) 
cSoap += "</CONSULTEMISS>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://webservices.totvs.com.br/spedadm.apw/CONSULTEMISS",; 
	"DOCUMENT","http://webservices.totvs.com.br/spedadm.apw",,"1.031217",; 
	"http://localhost:8081/nfe/SPEDADM.apw")

::Init()
::oWSCONSULTEMISSRESULT:SoapRecv( WSAdvValue( oXmlRet,"_CONSULTEMISSRESPONSE:_CONSULTEMISSRESULT","ARRAYOFCONTROLENFEEMISS",NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

/* -------------------------------------------------------------------------------
WSDL Method ENTIDADEATIVA of Service WSSPEDADM
------------------------------------------------------------------------------- */

WSMETHOD ENTIDADEATIVA WSSEND cUSERTOKEN,cID_ENT,nOPC WSRECEIVE cENTIDADEATIVARESULT WSCLIENT WSSPEDADM
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<ENTIDADEATIVA xmlns="http://webservices.totvs.com.br/spedadm.apw">'
cSoap += WSSoapValue("USERTOKEN", ::cUSERTOKEN, cUSERTOKEN , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("ID_ENT", ::cID_ENT, cID_ENT , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("OPC", ::nOPC, nOPC , "integer", .T. , .F., 0 ) 
cSoap += "</ENTIDADEATIVA>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://webservices.totvs.com.br/spedadm.apw/ENTIDADEATIVA",; 
	"DOCUMENT","http://webservices.totvs.com.br/spedadm.apw",,"1.031217",; 
	"http://localhost:8081/nfe/SPEDADM.apw")

::Init()
::cENTIDADEATIVARESULT :=  WSAdvValue( oXmlRet,"_ENTIDADEATIVARESPONSE:_ENTIDADEATIVARESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

/* -------------------------------------------------------------------------------
WSDL Method ENTIDADECLEAR of Service WSSPEDADM
------------------------------------------------------------------------------- */

WSMETHOD ENTIDADECLEAR WSSEND cUSERTOKEN,cID_ENT WSRECEIVE cENTIDADECLEARRESULT WSCLIENT WSSPEDADM
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<ENTIDADECLEAR xmlns="http://webservices.totvs.com.br/spedadm.apw">'
cSoap += WSSoapValue("USERTOKEN", ::cUSERTOKEN, cUSERTOKEN , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("ID_ENT", ::cID_ENT, cID_ENT , "string", .T. , .F., 0 ) 
cSoap += "</ENTIDADECLEAR>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://webservices.totvs.com.br/spedadm.apw/ENTIDADECLEAR",; 
	"DOCUMENT","http://webservices.totvs.com.br/spedadm.apw",,"1.031217",; 
	"http://localhost:8081/nfe/SPEDADM.apw")

::Init()
::cENTIDADECLEARRESULT :=  WSAdvValue( oXmlRet,"_ENTIDADECLEARRESPONSE:_ENTIDADECLEARRESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

/* -------------------------------------------------------------------------------
WSDL Method GETADMEMPRESAS of Service WSSPEDADM
------------------------------------------------------------------------------- */

WSMETHOD GETADMEMPRESAS WSSEND cUSERTOKEN,cCNPJ,cCPF,cIE,cUF,cIDEMPRESA WSRECEIVE oWSGETADMEMPRESASRESULT WSCLIENT WSSPEDADM
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<GETADMEMPRESAS xmlns="http://webservices.totvs.com.br/spedadm.apw">'
cSoap += WSSoapValue("USERTOKEN", ::cUSERTOKEN, cUSERTOKEN , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("CNPJ", ::cCNPJ, cCNPJ , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("CPF", ::cCPF, cCPF , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("IE", ::cIE, cIE , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("UF", ::cUF, cUF , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("IDEMPRESA", ::cIDEMPRESA, cIDEMPRESA , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</GETADMEMPRESAS>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://webservices.totvs.com.br/spedadm.apw/GETADMEMPRESAS",; 
	"DOCUMENT","http://webservices.totvs.com.br/spedadm.apw",,"1.031217",; 
	"http://localhost:8081/nfe/SPEDADM.apw")

::Init()
::oWSGETADMEMPRESASRESULT:SoapRecv( WSAdvValue( oXmlRet,"_GETADMEMPRESASRESPONSE:_GETADMEMPRESASRESULT","ARRAYOFSPED_ENTIDADE",NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

/* -------------------------------------------------------------------------------
WSDL Method GETADMEMPRESASID of Service WSSPEDADM
------------------------------------------------------------------------------- */

WSMETHOD GETADMEMPRESASID WSSEND cUSERTOKEN,cCNPJ,cCPF,cIE,cUF,cIDEMPRESA WSRECEIVE cGETADMEMPRESASIDRESULT WSCLIENT WSSPEDADM
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<GETADMEMPRESASID xmlns="http://webservices.totvs.com.br/spedadm.apw">'
cSoap += WSSoapValue("USERTOKEN", ::cUSERTOKEN, cUSERTOKEN , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("CNPJ", ::cCNPJ, cCNPJ , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("CPF", ::cCPF, cCPF , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("IE", ::cIE, cIE , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("UF", ::cUF, cUF , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("IDEMPRESA", ::cIDEMPRESA, cIDEMPRESA , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</GETADMEMPRESASID>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://webservices.totvs.com.br/spedadm.apw/GETADMEMPRESASID",; 
	"DOCUMENT","http://webservices.totvs.com.br/spedadm.apw",,"1.031217",; 
	"http://localhost:8081/nfe/SPEDADM.apw")

::Init()
::cGETADMEMPRESASIDRESULT :=  WSAdvValue( oXmlRet,"_GETADMEMPRESASIDRESPONSE:_GETADMEMPRESASIDRESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

/* -------------------------------------------------------------------------------
WSDL Method GETINFOPEDNFE of Service WSSPEDADM
------------------------------------------------------------------------------- */

WSMETHOD GETINFOPEDNFE WSSEND cUSERTOKEN,cID_ENT,cKEYPASS WSRECEIVE oWSGETINFOPEDNFERESULT WSCLIENT WSSPEDADM
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<GETINFOPEDNFE xmlns="http://webservices.totvs.com.br/spedadm.apw">'
cSoap += WSSoapValue("USERTOKEN", ::cUSERTOKEN, cUSERTOKEN , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("ID_ENT", ::cID_ENT, cID_ENT , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("KEYPASS", ::cKEYPASS, cKEYPASS , "string", .T. , .F., 0 ) 
cSoap += "</GETINFOPEDNFE>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://webservices.totvs.com.br/spedadm.apw/GETINFOPEDNFE",; 
	"DOCUMENT","http://webservices.totvs.com.br/spedadm.apw",,"1.031217",; 
	"http://localhost:8081/nfe/SPEDADM.apw")

::Init()
::oWSGETINFOPEDNFERESULT:SoapRecv( WSAdvValue( oXmlRet,"_GETINFOPEDNFERESPONSE:_GETINFOPEDNFERESULT","PEDIDOSNFE",NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

/* -------------------------------------------------------------------------------
WSDL Method GETPASSENT of Service WSSPEDADM
------------------------------------------------------------------------------- */

WSMETHOD GETPASSENT WSSEND cUSERTOKEN,cID_ENT,cNEWPASS,nOPC WSRECEIVE cGETPASSENTRESULT WSCLIENT WSSPEDADM
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<GETPASSENT xmlns="http://webservices.totvs.com.br/spedadm.apw">'
cSoap += WSSoapValue("USERTOKEN", ::cUSERTOKEN, cUSERTOKEN , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("ID_ENT", ::cID_ENT, cID_ENT , "string", .T. , .F., 0 ) 
cSoap += WSSoapValue("NEWPASS", ::cNEWPASS, cNEWPASS , "string", .F. , .F., 0 ) 
cSoap += WSSoapValue("OPC", ::nOPC, nOPC , "integer", .T. , .F., 0 ) 
cSoap += "</GETPASSENT>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://webservices.totvs.com.br/spedadm.apw/GETPASSENT",; 
	"DOCUMENT","http://webservices.totvs.com.br/spedadm.apw",,"1.031217",; 
	"http://localhost:8081/nfe/SPEDADM.apw")

::Init()
::cGETPASSENTRESULT  :=  WSAdvValue( oXmlRet,"_GETPASSENTRESPONSE:_GETPASSENTRESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.


/* -------------------------------------------------------------------------------
WSDL Data Structure ARQUIVOAUT
------------------------------------------------------------------------------- */

WSSTRUCT SPEDADM_ARQUIVOAUT
	WSDATA   cCNPJ                     AS string OPTIONAL
	WSDATA   cCPF                      AS string OPTIONAL
	WSDATA   dDATAPED                  AS date
	WSDATA   cIE                       AS string OPTIONAL
	WSDATA   cPEDIDO                   AS string
	WSDATA   nQTDPED                   AS integer
	WSDATA   cUF                       AS string
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT SPEDADM_ARQUIVOAUT
	::Init()
Return Self

WSMETHOD INIT WSCLIENT SPEDADM_ARQUIVOAUT
Return

WSMETHOD CLONE WSCLIENT SPEDADM_ARQUIVOAUT
	Local oClone := SPEDADM_ARQUIVOAUT():NEW()
	oClone:cCNPJ                := ::cCNPJ
	oClone:cCPF                 := ::cCPF
	oClone:dDATAPED             := ::dDATAPED
	oClone:cIE                  := ::cIE
	oClone:cPEDIDO              := ::cPEDIDO
	oClone:nQTDPED              := ::nQTDPED
	oClone:cUF                  := ::cUF
Return oClone

WSMETHOD SOAPSEND WSCLIENT SPEDADM_ARQUIVOAUT
	Local cSoap := ""
	cSoap += WSSoapValue("CNPJ", ::cCNPJ, ::cCNPJ , "string", .F. , .F., 0 ) 
	cSoap += WSSoapValue("CPF", ::cCPF, ::cCPF , "string", .F. , .F., 0 ) 
	cSoap += WSSoapValue("DATAPED", ::dDATAPED, ::dDATAPED , "date", .T. , .F., 0 ) 
	cSoap += WSSoapValue("IE", ::cIE, ::cIE , "string", .F. , .F., 0 ) 
	cSoap += WSSoapValue("PEDIDO", ::cPEDIDO, ::cPEDIDO , "string", .T. , .F., 0 ) 
	cSoap += WSSoapValue("QTDPED", ::nQTDPED, ::nQTDPED , "integer", .T. , .F., 0 ) 
	cSoap += WSSoapValue("UF", ::cUF, ::cUF , "string", .T. , .F., 0 ) 
Return cSoap

/* -------------------------------------------------------------------------------
WSDL Data Structure AUTEMP_EMISSAO
------------------------------------------------------------------------------- */

WSSTRUCT SPEDADM_AUTEMP_EMISSAO
	WSDATA   cCNPJ                     AS string OPTIONAL
	WSDATA   cCPF                      AS string OPTIONAL
	WSDATA   cID_ENT                   AS string OPTIONAL
	WSDATA   cIE                       AS string OPTIONAL
	WSDATA   nQTDE                     AS integer OPTIONAL
	WSDATA   nSALDO                    AS integer OPTIONAL
	WSDATA   cUF                       AS string
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT SPEDADM_AUTEMP_EMISSAO
	::Init()
Return Self

WSMETHOD INIT WSCLIENT SPEDADM_AUTEMP_EMISSAO
Return

WSMETHOD CLONE WSCLIENT SPEDADM_AUTEMP_EMISSAO
	Local oClone := SPEDADM_AUTEMP_EMISSAO():NEW()
	oClone:cCNPJ                := ::cCNPJ
	oClone:cCPF                 := ::cCPF
	oClone:cID_ENT              := ::cID_ENT
	oClone:cIE                  := ::cIE
	oClone:nQTDE                := ::nQTDE
	oClone:nSALDO               := ::nSALDO
	oClone:cUF                  := ::cUF
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT SPEDADM_AUTEMP_EMISSAO
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cCNPJ              :=  WSAdvValue( oResponse,"_CNPJ","string",NIL,NIL,NIL,"S",NIL) 
	::cCPF               :=  WSAdvValue( oResponse,"_CPF","string",NIL,NIL,NIL,"S",NIL) 
	::cID_ENT            :=  WSAdvValue( oResponse,"_ID_ENT","string",NIL,NIL,NIL,"S",NIL) 
	::cIE                :=  WSAdvValue( oResponse,"_IE","string",NIL,NIL,NIL,"S",NIL) 
	::nQTDE              :=  WSAdvValue( oResponse,"_QTDE","integer",NIL,NIL,NIL,"N",NIL) 
	::nSALDO             :=  WSAdvValue( oResponse,"_SALDO","integer",NIL,NIL,NIL,"N",NIL) 
	::cUF                :=  WSAdvValue( oResponse,"_UF","string",NIL,"Property cUF as s:string on SOAP Response not found.",NIL,"S",NIL) 
Return

/* -------------------------------------------------------------------------------
WSDL Data Structure SPED_ENTIDADEREFERENCIAL
------------------------------------------------------------------------------- */

WSSTRUCT SPEDADM_SPED_ENTIDADEREFERENCIAL
	WSDATA   oWSINSCRICAO              AS SPEDADM_ARRAYOFSPED_GENERICSTRUCT OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT SPEDADM_SPED_ENTIDADEREFERENCIAL
	::Init()
Return Self

WSMETHOD INIT WSCLIENT SPEDADM_SPED_ENTIDADEREFERENCIAL
Return

WSMETHOD CLONE WSCLIENT SPEDADM_SPED_ENTIDADEREFERENCIAL
	Local oClone := SPEDADM_SPED_ENTIDADEREFERENCIAL():NEW()
	oClone:oWSINSCRICAO         := IIF(::oWSINSCRICAO = NIL , NIL , ::oWSINSCRICAO:Clone() )
Return oClone

WSMETHOD SOAPSEND WSCLIENT SPEDADM_SPED_ENTIDADEREFERENCIAL
	Local cSoap := ""
	cSoap += WSSoapValue("INSCRICAO", ::oWSINSCRICAO, ::oWSINSCRICAO , "ARRAYOFSPED_GENERICSTRUCT", .F. , .F., 0 ) 
Return cSoap

/* -------------------------------------------------------------------------------
WSDL Data Structure SPED_PARTICIPANTE
------------------------------------------------------------------------------- */

WSSTRUCT SPEDADM_SPED_PARTICIPANTE
	WSDATA   cBAIRRO                   AS string OPTIONAL
	WSDATA   cCEP                      AS string
	WSDATA   cCEP_CP                   AS string OPTIONAL
	WSDATA   cCNPJ                     AS string OPTIONAL
	WSDATA   cCOD_MUN                  AS string
	WSDATA   cCOD_PAIS                 AS string
	WSDATA   cCOD_REL                  AS string OPTIONAL
	WSDATA   cCOMPL                    AS string OPTIONAL
	WSDATA   cCP                       AS string OPTIONAL
	WSDATA   cCPF                      AS string OPTIONAL
	WSDATA   cDDD                      AS string OPTIONAL
	WSDATA   dDTFIM                    AS date OPTIONAL
	WSDATA   dDTINI                    AS date
	WSDATA   cENDERECO                 AS string
	WSDATA   cFAX                      AS string OPTIONAL
	WSDATA   cFONE                     AS string OPTIONAL
	WSDATA   cID_ENT                   AS string
	WSDATA   cID_PART                  AS string OPTIONAL
	WSDATA   cIE                       AS string OPTIONAL
	WSDATA   cIE_ST                    AS string OPTIONAL
	WSDATA   cIM                       AS string OPTIONAL
	WSDATA   cMUN                      AS string OPTIONAL
	WSDATA   cNIT                      AS string OPTIONAL
	WSDATA   cNOME                     AS string
	WSDATA   cNUM                      AS string OPTIONAL
	WSDATA   cSUFRAMA                  AS string OPTIONAL
	WSDATA   cUF                       AS string
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT SPEDADM_SPED_PARTICIPANTE
	::Init()
Return Self

WSMETHOD INIT WSCLIENT SPEDADM_SPED_PARTICIPANTE
Return

WSMETHOD CLONE WSCLIENT SPEDADM_SPED_PARTICIPANTE
	Local oClone := SPEDADM_SPED_PARTICIPANTE():NEW()
	oClone:cBAIRRO              := ::cBAIRRO
	oClone:cCEP                 := ::cCEP
	oClone:cCEP_CP              := ::cCEP_CP
	oClone:cCNPJ                := ::cCNPJ
	oClone:cCOD_MUN             := ::cCOD_MUN
	oClone:cCOD_PAIS            := ::cCOD_PAIS
	oClone:cCOD_REL             := ::cCOD_REL
	oClone:cCOMPL               := ::cCOMPL
	oClone:cCP                  := ::cCP
	oClone:cCPF                 := ::cCPF
	oClone:cDDD                 := ::cDDD
	oClone:dDTFIM               := ::dDTFIM
	oClone:dDTINI               := ::dDTINI
	oClone:cENDERECO            := ::cENDERECO
	oClone:cFAX                 := ::cFAX
	oClone:cFONE                := ::cFONE
	oClone:cID_ENT              := ::cID_ENT
	oClone:cID_PART             := ::cID_PART
	oClone:cIE                  := ::cIE
	oClone:cIE_ST               := ::cIE_ST
	oClone:cIM                  := ::cIM
	oClone:cMUN                 := ::cMUN
	oClone:cNIT                 := ::cNIT
	oClone:cNOME                := ::cNOME
	oClone:cNUM                 := ::cNUM
	oClone:cSUFRAMA             := ::cSUFRAMA
	oClone:cUF                  := ::cUF
Return oClone

WSMETHOD SOAPSEND WSCLIENT SPEDADM_SPED_PARTICIPANTE
	Local cSoap := ""
	cSoap += WSSoapValue("BAIRRO", ::cBAIRRO, ::cBAIRRO , "string", .F. , .F., 0 ) 
	cSoap += WSSoapValue("CEP", ::cCEP, ::cCEP , "string", .T. , .F., 0 ) 
	cSoap += WSSoapValue("CEP_CP", ::cCEP_CP, ::cCEP_CP , "string", .F. , .F., 0 ) 
	cSoap += WSSoapValue("CNPJ", ::cCNPJ, ::cCNPJ , "string", .F. , .F., 0 ) 
	cSoap += WSSoapValue("COD_MUN", ::cCOD_MUN, ::cCOD_MUN , "string", .T. , .F., 0 ) 
	cSoap += WSSoapValue("COD_PAIS", ::cCOD_PAIS, ::cCOD_PAIS , "string", .T. , .F., 0 ) 
	cSoap += WSSoapValue("COD_REL", ::cCOD_REL, ::cCOD_REL , "string", .F. , .F., 0 ) 
	cSoap += WSSoapValue("COMPL", ::cCOMPL, ::cCOMPL , "string", .F. , .F., 0 ) 
	cSoap += WSSoapValue("CP", ::cCP, ::cCP , "string", .F. , .F., 0 ) 
	cSoap += WSSoapValue("CPF", ::cCPF, ::cCPF , "string", .F. , .F., 0 ) 
	cSoap += WSSoapValue("DDD", ::cDDD, ::cDDD , "string", .F. , .F., 0 ) 
	cSoap += WSSoapValue("DTFIM", ::dDTFIM, ::dDTFIM , "date", .F. , .F., 0 ) 
	cSoap += WSSoapValue("DTINI", ::dDTINI, ::dDTINI , "date", .T. , .F., 0 ) 
	cSoap += WSSoapValue("ENDERECO", ::cENDERECO, ::cENDERECO , "string", .T. , .F., 0 ) 
	cSoap += WSSoapValue("FAX", ::cFAX, ::cFAX , "string", .F. , .F., 0 ) 
	cSoap += WSSoapValue("FONE", ::cFONE, ::cFONE , "string", .F. , .F., 0 ) 
	cSoap += WSSoapValue("ID_ENT", ::cID_ENT, ::cID_ENT , "string", .T. , .F., 0 ) 
	cSoap += WSSoapValue("ID_PART", ::cID_PART, ::cID_PART , "string", .F. , .F., 0 ) 
	cSoap += WSSoapValue("IE", ::cIE, ::cIE , "string", .F. , .F., 0 ) 
	cSoap += WSSoapValue("IE_ST", ::cIE_ST, ::cIE_ST , "string", .F. , .F., 0 ) 
	cSoap += WSSoapValue("IM", ::cIM, ::cIM , "string", .F. , .F., 0 ) 
	cSoap += WSSoapValue("MUN", ::cMUN, ::cMUN , "string", .F. , .F., 0 ) 
	cSoap += WSSoapValue("NIT", ::cNIT, ::cNIT , "string", .F. , .F., 0 ) 
	cSoap += WSSoapValue("NOME", ::cNOME, ::cNOME , "string", .T. , .F., 0 ) 
	cSoap += WSSoapValue("NUM", ::cNUM, ::cNUM , "string", .F. , .F., 0 ) 
	cSoap += WSSoapValue("SUFRAMA", ::cSUFRAMA, ::cSUFRAMA , "string", .F. , .F., 0 ) 
	cSoap += WSSoapValue("UF", ::cUF, ::cUF , "string", .T. , .F., 0 ) 
Return cSoap

/* -------------------------------------------------------------------------------
WSDL Data Structure SPED_SIGNATARIO
------------------------------------------------------------------------------- */

WSSTRUCT SPEDADM_SPED_SIGNATARIO
	WSDATA   cCOD_ASSIN                AS string
	WSDATA   cCRC                      AS string
	WSDATA   cID_ENT                   AS string
	WSDATA   cID_PART                  AS string
	WSDATA   cIDENT_QUALIF             AS string
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT SPEDADM_SPED_SIGNATARIO
	::Init()
Return Self

WSMETHOD INIT WSCLIENT SPEDADM_SPED_SIGNATARIO
Return

WSMETHOD CLONE WSCLIENT SPEDADM_SPED_SIGNATARIO
	Local oClone := SPEDADM_SPED_SIGNATARIO():NEW()
	oClone:cCOD_ASSIN           := ::cCOD_ASSIN
	oClone:cCRC                 := ::cCRC
	oClone:cID_ENT              := ::cID_ENT
	oClone:cID_PART             := ::cID_PART
	oClone:cIDENT_QUALIF        := ::cIDENT_QUALIF
Return oClone

WSMETHOD SOAPSEND WSCLIENT SPEDADM_SPED_SIGNATARIO
	Local cSoap := ""
	cSoap += WSSoapValue("COD_ASSIN", ::cCOD_ASSIN, ::cCOD_ASSIN , "string", .T. , .F., 0 ) 
	cSoap += WSSoapValue("CRC", ::cCRC, ::cCRC , "string", .T. , .F., 0 ) 
	cSoap += WSSoapValue("ID_ENT", ::cID_ENT, ::cID_ENT , "string", .T. , .F., 0 ) 
	cSoap += WSSoapValue("ID_PART", ::cID_PART, ::cID_PART , "string", .T. , .F., 0 ) 
	cSoap += WSSoapValue("IDENT_QUALIF", ::cIDENT_QUALIF, ::cIDENT_QUALIF , "string", .T. , .F., 0 ) 
Return cSoap

/* -------------------------------------------------------------------------------
WSDL Data Structure ARRAYOFCONTROLENFEEMISS
------------------------------------------------------------------------------- */

WSSTRUCT SPEDADM_ARRAYOFCONTROLENFEEMISS
	WSDATA   oWSCONTROLENFEEMISS       AS SPEDADM_CONTROLENFEEMISS OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT SPEDADM_ARRAYOFCONTROLENFEEMISS
	::Init()
Return Self

WSMETHOD INIT WSCLIENT SPEDADM_ARRAYOFCONTROLENFEEMISS
	::oWSCONTROLENFEEMISS  := {} // Array Of  SPEDADM_CONTROLENFEEMISS():New()
Return

WSMETHOD CLONE WSCLIENT SPEDADM_ARRAYOFCONTROLENFEEMISS
	Local oClone := SPEDADM_ARRAYOFCONTROLENFEEMISS():NEW()
	oClone:oWSCONTROLENFEEMISS := NIL
	If ::oWSCONTROLENFEEMISS <> NIL 
		oClone:oWSCONTROLENFEEMISS := {}
		aEval( ::oWSCONTROLENFEEMISS , { |x| aadd( oClone:oWSCONTROLENFEEMISS , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT SPEDADM_ARRAYOFCONTROLENFEEMISS
	Local nRElem1, oNodes1, nTElem1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNodes1 :=  WSAdvValue( oResponse,"_CONTROLENFEEMISS","CONTROLENFEEMISS",{},NIL,.T.,"O",NIL) 
	nTElem1 := len(oNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( oNodes1[nRElem1] )
			aadd(::oWSCONTROLENFEEMISS , SPEDADM_CONTROLENFEEMISS():New() )
			::oWSCONTROLENFEEMISS[len(::oWSCONTROLENFEEMISS)]:SoapRecv(oNodes1[nRElem1])
		Endif
	Next
Return

/* -------------------------------------------------------------------------------
WSDL Data Structure ARRAYOFSPED_ENTIDADE
------------------------------------------------------------------------------- */

WSSTRUCT SPEDADM_ARRAYOFSPED_ENTIDADE
	WSDATA   oWSSPED_ENTIDADE          AS SPEDADM_SPED_ENTIDADE OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT SPEDADM_ARRAYOFSPED_ENTIDADE
	::Init()
Return Self

WSMETHOD INIT WSCLIENT SPEDADM_ARRAYOFSPED_ENTIDADE
	::oWSSPED_ENTIDADE     := {} // Array Of  SPEDADM_SPED_ENTIDADE():New()
Return

WSMETHOD CLONE WSCLIENT SPEDADM_ARRAYOFSPED_ENTIDADE
	Local oClone := SPEDADM_ARRAYOFSPED_ENTIDADE():NEW()
	oClone:oWSSPED_ENTIDADE := NIL
	If ::oWSSPED_ENTIDADE <> NIL 
		oClone:oWSSPED_ENTIDADE := {}
		aEval( ::oWSSPED_ENTIDADE , { |x| aadd( oClone:oWSSPED_ENTIDADE , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT SPEDADM_ARRAYOFSPED_ENTIDADE
	Local nRElem1, oNodes1, nTElem1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNodes1 :=  WSAdvValue( oResponse,"_SPED_ENTIDADE","SPED_ENTIDADE",{},NIL,.T.,"O",NIL) 
	nTElem1 := len(oNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( oNodes1[nRElem1] )
			aadd(::oWSSPED_ENTIDADE , SPEDADM_SPED_ENTIDADE():New() )
			::oWSSPED_ENTIDADE[len(::oWSSPED_ENTIDADE)]:SoapRecv(oNodes1[nRElem1])
		Endif
	Next
Return

/* -------------------------------------------------------------------------------
WSDL Data Structure PEDIDOSNFE
------------------------------------------------------------------------------- */

WSSTRUCT SPEDADM_PEDIDOSNFE
	WSDATA   oWSPEDIDOS                AS SPEDADM_ARRAYOFENTPEDNFE OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT SPEDADM_PEDIDOSNFE
	::Init()
Return Self

WSMETHOD INIT WSCLIENT SPEDADM_PEDIDOSNFE
Return

WSMETHOD CLONE WSCLIENT SPEDADM_PEDIDOSNFE
	Local oClone := SPEDADM_PEDIDOSNFE():NEW()
	oClone:oWSPEDIDOS           := IIF(::oWSPEDIDOS = NIL , NIL , ::oWSPEDIDOS:Clone() )
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT SPEDADM_PEDIDOSNFE
	Local oNode1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNode1 :=  WSAdvValue( oResponse,"_PEDIDOS","ARRAYOFENTPEDNFE",NIL,NIL,NIL,"O",NIL) 
	If oNode1 != NIL
		::oWSPEDIDOS := SPEDADM_ARRAYOFENTPEDNFE():New()
		::oWSPEDIDOS:SoapRecv(oNode1)
	EndIf
Return

/* -------------------------------------------------------------------------------
WSDL Data Structure ARRAYOFSPED_GENERICSTRUCT
------------------------------------------------------------------------------- */

WSSTRUCT SPEDADM_ARRAYOFSPED_GENERICSTRUCT
	WSDATA   oWSSPED_GENERICSTRUCT     AS SPEDADM_SPED_GENERICSTRUCT OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT SPEDADM_ARRAYOFSPED_GENERICSTRUCT
	::Init()
Return Self

WSMETHOD INIT WSCLIENT SPEDADM_ARRAYOFSPED_GENERICSTRUCT
	::oWSSPED_GENERICSTRUCT := {} // Array Of  SPEDADM_SPED_GENERICSTRUCT():New()
Return

WSMETHOD CLONE WSCLIENT SPEDADM_ARRAYOFSPED_GENERICSTRUCT
	Local oClone := SPEDADM_ARRAYOFSPED_GENERICSTRUCT():NEW()
	oClone:oWSSPED_GENERICSTRUCT := NIL
	If ::oWSSPED_GENERICSTRUCT <> NIL 
		oClone:oWSSPED_GENERICSTRUCT := {}
		aEval( ::oWSSPED_GENERICSTRUCT , { |x| aadd( oClone:oWSSPED_GENERICSTRUCT , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPSEND WSCLIENT SPEDADM_ARRAYOFSPED_GENERICSTRUCT
	Local cSoap := ""
	aEval( ::oWSSPED_GENERICSTRUCT , {|x| cSoap := cSoap  +  WSSoapValue("SPED_GENERICSTRUCT", x , x , "SPED_GENERICSTRUCT", .F. , .F., 0 )  } ) 
Return cSoap

/* -------------------------------------------------------------------------------
WSDL Data Structure CONTROLENFEEMISS
------------------------------------------------------------------------------- */

WSSTRUCT SPEDADM_CONTROLENFEEMISS
	WSDATA   cCNPJDEST                 AS string
	WSDATA   dDATE_NFE                 AS date
	WSDATA   nERROS                    AS integer
	WSDATA   cNFE_ID                   AS string
	WSDATA   cPED_DPEC                 AS string
	WSDATA   cPED_NFE                  AS string
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT SPEDADM_CONTROLENFEEMISS
	::Init()
Return Self

WSMETHOD INIT WSCLIENT SPEDADM_CONTROLENFEEMISS
Return

WSMETHOD CLONE WSCLIENT SPEDADM_CONTROLENFEEMISS
	Local oClone := SPEDADM_CONTROLENFEEMISS():NEW()
	oClone:cCNPJDEST            := ::cCNPJDEST
	oClone:dDATE_NFE            := ::dDATE_NFE
	oClone:nERROS               := ::nERROS
	oClone:cNFE_ID              := ::cNFE_ID
	oClone:cPED_DPEC            := ::cPED_DPEC
	oClone:cPED_NFE             := ::cPED_NFE
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT SPEDADM_CONTROLENFEEMISS
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cCNPJDEST          :=  WSAdvValue( oResponse,"_CNPJDEST","string",NIL,"Property cCNPJDEST as s:string on SOAP Response not found.",NIL,"S",NIL) 
	::dDATE_NFE          :=  WSAdvValue( oResponse,"_DATE_NFE","date",NIL,"Property dDATE_NFE as s:date on SOAP Response not found.",NIL,"D",NIL) 
	::nERROS             :=  WSAdvValue( oResponse,"_ERROS","integer",NIL,"Property nERROS as s:integer on SOAP Response not found.",NIL,"N",NIL) 
	::cNFE_ID            :=  WSAdvValue( oResponse,"_NFE_ID","string",NIL,"Property cNFE_ID as s:string on SOAP Response not found.",NIL,"S",NIL) 
	::cPED_DPEC          :=  WSAdvValue( oResponse,"_PED_DPEC","string",NIL,"Property cPED_DPEC as s:string on SOAP Response not found.",NIL,"S",NIL) 
	::cPED_NFE           :=  WSAdvValue( oResponse,"_PED_NFE","string",NIL,"Property cPED_NFE as s:string on SOAP Response not found.",NIL,"S",NIL) 
Return

/* -------------------------------------------------------------------------------
WSDL Data Structure SPED_ENTIDADE
------------------------------------------------------------------------------- */

WSSTRUCT SPEDADM_SPED_ENTIDADE
	WSDATA   cBAIRRO                   AS string OPTIONAL
	WSDATA   cCEP                      AS string
	WSDATA   cCEP_CP                   AS string OPTIONAL
	WSDATA   cCNPJ                     AS string OPTIONAL
	WSDATA   cCOD_MUN                  AS string
	WSDATA   cCOD_PAIS                 AS string
	WSDATA   cCOMPL                    AS string OPTIONAL
	WSDATA   cCP                       AS string OPTIONAL
	WSDATA   cCPF                      AS string OPTIONAL
	WSDATA   cDDD                      AS string OPTIONAL
	WSDATA   dDTRE                     AS date OPTIONAL
	WSDATA   cEMAIL                    AS string OPTIONAL
	WSDATA   cENDERECO                 AS string
	WSDATA   cFANTASIA                 AS string OPTIONAL
	WSDATA   cFAX                      AS string OPTIONAL
	WSDATA   cFONE                     AS string OPTIONAL
	WSDATA   cID_MATRIZ                AS string OPTIONAL
	WSDATA   cIDEMPRESA                AS string OPTIONAL
	WSDATA   cIE                       AS string OPTIONAL
	WSDATA   cIM                       AS string OPTIONAL
	WSDATA   cINDSITESP                AS string OPTIONAL
	WSDATA   cMUN                      AS string OPTIONAL
	WSDATA   cNIRE                     AS string
	WSDATA   cNIT                      AS string OPTIONAL
	WSDATA   cNOME                     AS string
	WSDATA   cNUM                      AS string OPTIONAL
	WSDATA   cSUFRAMA                  AS string OPTIONAL
	WSDATA   cUF                       AS string
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT SPEDADM_SPED_ENTIDADE
	::Init()
Return Self

WSMETHOD INIT WSCLIENT SPEDADM_SPED_ENTIDADE
Return

WSMETHOD CLONE WSCLIENT SPEDADM_SPED_ENTIDADE
	Local oClone := SPEDADM_SPED_ENTIDADE():NEW()
	oClone:cBAIRRO              := ::cBAIRRO
	oClone:cCEP                 := ::cCEP
	oClone:cCEP_CP              := ::cCEP_CP
	oClone:cCNPJ                := ::cCNPJ
	oClone:cCOD_MUN             := ::cCOD_MUN
	oClone:cCOD_PAIS            := ::cCOD_PAIS
	oClone:cCOMPL               := ::cCOMPL
	oClone:cCP                  := ::cCP
	oClone:cCPF                 := ::cCPF
	oClone:cDDD                 := ::cDDD
	oClone:dDTRE                := ::dDTRE
	oClone:cEMAIL               := ::cEMAIL
	oClone:cENDERECO            := ::cENDERECO
	oClone:cFANTASIA            := ::cFANTASIA
	oClone:cFAX                 := ::cFAX
	oClone:cFONE                := ::cFONE
	oClone:cID_MATRIZ           := ::cID_MATRIZ
	oClone:cIDEMPRESA           := ::cIDEMPRESA
	oClone:cIE                  := ::cIE
	oClone:cIM                  := ::cIM
	oClone:cINDSITESP           := ::cINDSITESP
	oClone:cMUN                 := ::cMUN
	oClone:cNIRE                := ::cNIRE
	oClone:cNIT                 := ::cNIT
	oClone:cNOME                := ::cNOME
	oClone:cNUM                 := ::cNUM
	oClone:cSUFRAMA             := ::cSUFRAMA
	oClone:cUF                  := ::cUF
Return oClone

WSMETHOD SOAPSEND WSCLIENT SPEDADM_SPED_ENTIDADE
	Local cSoap := ""
	cSoap += WSSoapValue("BAIRRO", ::cBAIRRO, ::cBAIRRO , "string", .F. , .F., 0 ) 
	cSoap += WSSoapValue("CEP", ::cCEP, ::cCEP , "string", .T. , .F., 0 ) 
	cSoap += WSSoapValue("CEP_CP", ::cCEP_CP, ::cCEP_CP , "string", .F. , .F., 0 ) 
	cSoap += WSSoapValue("CNPJ", ::cCNPJ, ::cCNPJ , "string", .F. , .F., 0 ) 
	cSoap += WSSoapValue("COD_MUN", ::cCOD_MUN, ::cCOD_MUN , "string", .T. , .F., 0 ) 
	cSoap += WSSoapValue("COD_PAIS", ::cCOD_PAIS, ::cCOD_PAIS , "string", .T. , .F., 0 ) 
	cSoap += WSSoapValue("COMPL", ::cCOMPL, ::cCOMPL , "string", .F. , .F., 0 ) 
	cSoap += WSSoapValue("CP", ::cCP, ::cCP , "string", .F. , .F., 0 ) 
	cSoap += WSSoapValue("CPF", ::cCPF, ::cCPF , "string", .F. , .F., 0 ) 
	cSoap += WSSoapValue("DDD", ::cDDD, ::cDDD , "string", .F. , .F., 0 ) 
	cSoap += WSSoapValue("DTRE", ::dDTRE, ::dDTRE , "date", .F. , .F., 0 ) 
	cSoap += WSSoapValue("EMAIL", ::cEMAIL, ::cEMAIL , "string", .F. , .F., 0 ) 
	cSoap += WSSoapValue("ENDERECO", ::cENDERECO, ::cENDERECO , "string", .T. , .F., 0 ) 
	cSoap += WSSoapValue("FANTASIA", ::cFANTASIA, ::cFANTASIA , "string", .F. , .F., 0 ) 
	cSoap += WSSoapValue("FAX", ::cFAX, ::cFAX , "string", .F. , .F., 0 ) 
	cSoap += WSSoapValue("FONE", ::cFONE, ::cFONE , "string", .F. , .F., 0 ) 
	cSoap += WSSoapValue("ID_MATRIZ", ::cID_MATRIZ, ::cID_MATRIZ , "string", .F. , .F., 0 ) 
	cSoap += WSSoapValue("IDEMPRESA", ::cIDEMPRESA, ::cIDEMPRESA , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("IE", ::cIE, ::cIE , "string", .F. , .F., 0 ) 
	cSoap += WSSoapValue("IM", ::cIM, ::cIM , "string", .F. , .F., 0 ) 
	cSoap += WSSoapValue("INDSITESP", ::cINDSITESP, ::cINDSITESP , "string", .F. , .F., 0 ) 
	cSoap += WSSoapValue("MUN", ::cMUN, ::cMUN , "string", .F. , .F., 0 ) 
	cSoap += WSSoapValue("NIRE", ::cNIRE, ::cNIRE , "string", .T. , .F., 0 ) 
	cSoap += WSSoapValue("NIT", ::cNIT, ::cNIT , "string", .F. , .F., 0 ) 
	cSoap += WSSoapValue("NOME", ::cNOME, ::cNOME , "string", .T. , .F., 0 ) 
	cSoap += WSSoapValue("NUM", ::cNUM, ::cNUM , "string", .F. , .F., 0 ) 
	cSoap += WSSoapValue("SUFRAMA", ::cSUFRAMA, ::cSUFRAMA , "string", .F. , .F., 0 ) 
	cSoap += WSSoapValue("UF", ::cUF, ::cUF , "string", .T. , .F., 0 ) 
Return cSoap

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT SPEDADM_SPED_ENTIDADE
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cBAIRRO            :=  WSAdvValue( oResponse,"_BAIRRO","string",NIL,NIL,NIL,"S",NIL) 
	::cCEP               :=  WSAdvValue( oResponse,"_CEP","string",NIL,"Property cCEP as s:string on SOAP Response not found.",NIL,"S",NIL) 
	::cCEP_CP            :=  WSAdvValue( oResponse,"_CEP_CP","string",NIL,NIL,NIL,"S",NIL) 
	::cCNPJ              :=  WSAdvValue( oResponse,"_CNPJ","string",NIL,NIL,NIL,"S",NIL) 
	::cCOD_MUN           :=  WSAdvValue( oResponse,"_COD_MUN","string",NIL,"Property cCOD_MUN as s:string on SOAP Response not found.",NIL,"S",NIL) 
	::cCOD_PAIS          :=  WSAdvValue( oResponse,"_COD_PAIS","string",NIL,"Property cCOD_PAIS as s:string on SOAP Response not found.",NIL,"S",NIL) 
	::cCOMPL             :=  WSAdvValue( oResponse,"_COMPL","string",NIL,NIL,NIL,"S",NIL) 
	::cCP                :=  WSAdvValue( oResponse,"_CP","string",NIL,NIL,NIL,"S",NIL) 
	::cCPF               :=  WSAdvValue( oResponse,"_CPF","string",NIL,NIL,NIL,"S",NIL) 
	::cDDD               :=  WSAdvValue( oResponse,"_DDD","string",NIL,NIL,NIL,"S",NIL) 
	::dDTRE              :=  WSAdvValue( oResponse,"_DTRE","date",NIL,NIL,NIL,"D",NIL) 
	::cEMAIL             :=  WSAdvValue( oResponse,"_EMAIL","string",NIL,NIL,NIL,"S",NIL) 
	::cENDERECO          :=  WSAdvValue( oResponse,"_ENDERECO","string",NIL,"Property cENDERECO as s:string on SOAP Response not found.",NIL,"S",NIL) 
	::cFANTASIA          :=  WSAdvValue( oResponse,"_FANTASIA","string",NIL,NIL,NIL,"S",NIL) 
	::cFAX               :=  WSAdvValue( oResponse,"_FAX","string",NIL,NIL,NIL,"S",NIL) 
	::cFONE              :=  WSAdvValue( oResponse,"_FONE","string",NIL,NIL,NIL,"S",NIL) 
	::cID_MATRIZ         :=  WSAdvValue( oResponse,"_ID_MATRIZ","string",NIL,NIL,NIL,"S",NIL) 
	::cIDEMPRESA         :=  WSAdvValue( oResponse,"_IDEMPRESA","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cIE                :=  WSAdvValue( oResponse,"_IE","string",NIL,NIL,NIL,"S",NIL) 
	::cIM                :=  WSAdvValue( oResponse,"_IM","string",NIL,NIL,NIL,"S",NIL) 
	::cINDSITESP         :=  WSAdvValue( oResponse,"_INDSITESP","string",NIL,NIL,NIL,"S",NIL) 
	::cMUN               :=  WSAdvValue( oResponse,"_MUN","string",NIL,NIL,NIL,"S",NIL) 
	::cNIRE              :=  WSAdvValue( oResponse,"_NIRE","string",NIL,"Property cNIRE as s:string on SOAP Response not found.",NIL,"S",NIL) 
	::cNIT               :=  WSAdvValue( oResponse,"_NIT","string",NIL,NIL,NIL,"S",NIL) 
	::cNOME              :=  WSAdvValue( oResponse,"_NOME","string",NIL,"Property cNOME as s:string on SOAP Response not found.",NIL,"S",NIL) 
	::cNUM               :=  WSAdvValue( oResponse,"_NUM","string",NIL,NIL,NIL,"S",NIL) 
	::cSUFRAMA           :=  WSAdvValue( oResponse,"_SUFRAMA","string",NIL,NIL,NIL,"S",NIL) 
	::cUF                :=  WSAdvValue( oResponse,"_UF","string",NIL,"Property cUF as s:string on SOAP Response not found.",NIL,"S",NIL) 
Return

/* -------------------------------------------------------------------------------
WSDL Data Structure ARRAYOFENTPEDNFE
------------------------------------------------------------------------------- */

WSSTRUCT SPEDADM_ARRAYOFENTPEDNFE
	WSDATA   oWSENTPEDNFE              AS SPEDADM_ENTPEDNFE OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT SPEDADM_ARRAYOFENTPEDNFE
	::Init()
Return Self

WSMETHOD INIT WSCLIENT SPEDADM_ARRAYOFENTPEDNFE
	::oWSENTPEDNFE         := {} // Array Of  SPEDADM_ENTPEDNFE():New()
Return

WSMETHOD CLONE WSCLIENT SPEDADM_ARRAYOFENTPEDNFE
	Local oClone := SPEDADM_ARRAYOFENTPEDNFE():NEW()
	oClone:oWSENTPEDNFE := NIL
	If ::oWSENTPEDNFE <> NIL 
		oClone:oWSENTPEDNFE := {}
		aEval( ::oWSENTPEDNFE , { |x| aadd( oClone:oWSENTPEDNFE , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT SPEDADM_ARRAYOFENTPEDNFE
	Local nRElem1, oNodes1, nTElem1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNodes1 :=  WSAdvValue( oResponse,"_ENTPEDNFE","ENTPEDNFE",{},NIL,.T.,"O",NIL) 
	nTElem1 := len(oNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( oNodes1[nRElem1] )
			aadd(::oWSENTPEDNFE , SPEDADM_ENTPEDNFE():New() )
			::oWSENTPEDNFE[len(::oWSENTPEDNFE)]:SoapRecv(oNodes1[nRElem1])
		Endif
	Next
Return

/* -------------------------------------------------------------------------------
WSDL Data Structure SPED_GENERICSTRUCT
------------------------------------------------------------------------------- */

WSSTRUCT SPEDADM_SPED_GENERICSTRUCT
	WSDATA   cCODE                     AS string
	WSDATA   cDESCRIPTION              AS string
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT SPEDADM_SPED_GENERICSTRUCT
	::Init()
Return Self

WSMETHOD INIT WSCLIENT SPEDADM_SPED_GENERICSTRUCT
Return

WSMETHOD CLONE WSCLIENT SPEDADM_SPED_GENERICSTRUCT
	Local oClone := SPEDADM_SPED_GENERICSTRUCT():NEW()
	oClone:cCODE                := ::cCODE
	oClone:cDESCRIPTION         := ::cDESCRIPTION
Return oClone

WSMETHOD SOAPSEND WSCLIENT SPEDADM_SPED_GENERICSTRUCT
	Local cSoap := ""
	cSoap += WSSoapValue("CODE", ::cCODE, ::cCODE , "string", .T. , .F., 0 ) 
	cSoap += WSSoapValue("DESCRIPTION", ::cDESCRIPTION, ::cDESCRIPTION , "string", .T. , .F., 0 ) 
Return cSoap

/* -------------------------------------------------------------------------------
WSDL Data Structure ENTPEDNFE
------------------------------------------------------------------------------- */

WSSTRUCT SPEDADM_ENTPEDNFE
	WSDATA   dDATAPED                  AS date
	WSDATA   cNFE_ID                   AS string
	WSDATA   cPEDIDO                   AS string
	WSDATA   nQTDPED                   AS integer
	WSDATA   nSALDO                    AS integer
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT SPEDADM_ENTPEDNFE
	::Init()
Return Self

WSMETHOD INIT WSCLIENT SPEDADM_ENTPEDNFE
Return

WSMETHOD CLONE WSCLIENT SPEDADM_ENTPEDNFE
	Local oClone := SPEDADM_ENTPEDNFE():NEW()
	oClone:dDATAPED             := ::dDATAPED
	oClone:cNFE_ID              := ::cNFE_ID
	oClone:cPEDIDO              := ::cPEDIDO
	oClone:nQTDPED              := ::nQTDPED
	oClone:nSALDO               := ::nSALDO
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT SPEDADM_ENTPEDNFE
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::dDATAPED           :=  WSAdvValue( oResponse,"_DATAPED","date",NIL,"Property dDATAPED as s:date on SOAP Response not found.",NIL,"D",NIL) 
	::cNFE_ID            :=  WSAdvValue( oResponse,"_NFE_ID","string",NIL,"Property cNFE_ID as s:string on SOAP Response not found.",NIL,"S",NIL) 
	::cPEDIDO            :=  WSAdvValue( oResponse,"_PEDIDO","string",NIL,"Property cPEDIDO as s:string on SOAP Response not found.",NIL,"S",NIL) 
	::nQTDPED            :=  WSAdvValue( oResponse,"_QTDPED","integer",NIL,"Property nQTDPED as s:integer on SOAP Response not found.",NIL,"N",NIL) 
	::nSALDO             :=  WSAdvValue( oResponse,"_SALDO","integer",NIL,"Property nSALDO as s:integer on SOAP Response not found.",NIL,"N",NIL) 
Return




