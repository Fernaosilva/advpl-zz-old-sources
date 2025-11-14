#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/* ===============================================================================
WSDL Location    http://172.16.36.181:8013/SPEDCFGNFE.apw?WSDL
Gerado em        11/20/12 19:31:43
Observações      Código-Fonte gerado por ADVPL WSDL Client 1.110208
                 Alterações neste arquivo podem causar funcionamento incorreto
                 e serão perdidas caso o código-fonte seja gerado novamente.
=============================================================================== */

User Function _BKJXJSN ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSSPEDCFGNFE
------------------------------------------------------------------------------- */

WSCLIENT WSSPEDCFGNFE

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD CFGAMBIENTE
	WSMETHOD CFGAMBIENTEEX
	WSMETHOD CFGAMBIENTENSE
	WSMETHOD CFGAMBIENTENSEEX
	WSMETHOD CFGCANCEVEN
	WSMETHOD CFGCCE
	WSMETHOD CFGCERTIFICATE
	WSMETHOD CFGCERTIFICATEPFX
	WSMETHOD CFGCONNECT
	WSMETHOD CFGCONNECTEX
	WSMETHOD CFGHSM
	WSMETHOD CFGHSMEX
	WSMETHOD CFGMODALIDADE
	WSMETHOD CFGMODALIDADEEX
	WSMETHOD CFGMODALIDGRV
	WSMETHOD CFGNOTIFICACAO
	WSMETHOD CFGPARAMNSE
	WSMETHOD CFGPARAMSPED
	WSMETHOD CFGPOPMAIL
	WSMETHOD CFGPOPMAILNX
	WSMETHOD CFGREADY
	WSMETHOD CFGREADYEX
	WSMETHOD CFGSMTPMAIL
	WSMETHOD CFGSMTPMAILNX
	WSMETHOD CFGSTATUSCERTIFICATE
	WSMETHOD CFGTEMPOESPERA
	WSMETHOD CFGTSSVERSAO
	WSMETHOD CFGVERSAO
	WSMETHOD CFGVERSAOCTE
	WSMETHOD CFGVERSAODPEC
	WSMETHOD CFGVERSAONSE
	WSMETHOD GETDATECONT
	WSMETHOD GETPARAMNSE
	WSMETHOD GETPOPMAIL
	WSMETHOD GETSMTPMAIL
	WSMETHOD LOTCCE
	WSMETHOD TSSCFGFTP

	WSDATA   _URL                      AS String
	WSDATA   _HEADOUT                  AS Array of String
	WSDATA   cUSERTOKEN                AS string
	WSDATA   cID_ENT                   AS string
	WSDATA   nAMBIENTE                 AS integer
	WSDATA   cCFGAMBIENTERESULT        AS string
	WSDATA   nCFGAMBIENTEEXRESULT      AS integer
	WSDATA   nAMBIENTENSE              AS integer
	WSDATA   cCFGAMBIENTENSERESULT     AS string
	WSDATA   nCFGAMBIENTENSEEXRESULT   AS integer
	WSDATA   lCFGCANCEVENRESULT        AS boolean
	WSDATA   nAMBIENTECCE              AS integer
	WSDATA   cVERCCELAYOUT             AS string
	WSDATA   cVERCCELAYEVEN            AS string
	WSDATA   cVERCCEEVEN               AS string
	WSDATA   cVERCCE                   AS string
	WSDATA   cHORAVERAOCCE             AS string
	WSDATA   cHORARIOCCE               AS string
	WSDATA   nSEQLOTECCE               AS integer
	WSDATA   oWSCFGCCERESULT           AS SPEDCFGNFE_STRUCTCFGCCE
	WSDATA   cCERTIFICATE              AS base64Binary
	WSDATA   cPRIVATEKEY               AS base64Binary
	WSDATA   cPASSWORD                 AS base64Binary
	WSDATA   cCFGCERTIFICATERESULT     AS string
	WSDATA   cCFGCERTIFICATEPFXRESULT  AS string
	WSDATA   cCFGCONNECTRESULT         AS string
	WSDATA   nCFGCONNECTEXRESULT       AS integer
	WSDATA   cSLOT                     AS base64Binary
	WSDATA   cLABEL                    AS base64Binary
	WSDATA   cMODULE                   AS base64Binary
	WSDATA   cIDHEX                    AS base64Binary
	WSDATA   cCFGHSMRESULT             AS string
	WSDATA   cLABELKEY                 AS base64Binary
	WSDATA   cCFGHSMEXRESULT           AS string
	WSDATA   nMODALIDADE               AS integer
	WSDATA   cMODELO                   AS string
	WSDATA   cCFGMODALIDADERESULT      AS string
	WSDATA   nCFGMODALIDADEEXRESULT    AS integer
	WSDATA   cMOTIVO                   AS string
	WSDATA   oWSCFGMODALIDGRVRESULT    AS SPEDCFGNFE_MODALIDGRV
	WSDATA   nNOTIFICACAO              AS integer
	WSDATA   cCFGNOTIFICACAORESULT     AS string
	WSDATA   oWSPARNSE                 AS SPEDCFGNFE_PARAMNSE
	WSDATA   cCFGPARAMNSERESULT        AS string
	WSDATA   cUSACOLAB                 AS string
	WSDATA   nNUMRETNF                 AS integer
	WSDATA   cVERSAONFE                AS string
	WSDATA   cVERSAONSE                AS string
	WSDATA   cVERSAODPEC               AS string
	WSDATA   cVERSAOCTE                AS string
	WSDATA   cUSERNEOG                 AS string
	WSDATA   cCONFALL                  AS string
	WSDATA   cDOCSCOL                  AS string
	WSDATA   nAMBNFECOLAB              AS integer
	WSDATA   nAMBCTECOLAB              AS integer
	WSDATA   lNFECANCEVENTO            AS boolean
	WSDATA   cNFEDISTRDANFE            AS string
	WSDATA   cCFGPARAMSPEDRESULT       AS string
	WSDATA   oWSPOP                    AS SPEDCFGNFE_POPSERVER
	WSDATA   cCFGPOPMAILRESULT         AS string
	WSDATA   oWSPOPNX                  AS SPEDCFGNFE_POPSERVERNX
	WSDATA   lALTCONFIG                AS boolean
	WSDATA   cCFGPOPMAILNXRESULT       AS string
	WSDATA   cCFGREADYRESULT           AS string
	WSDATA   nCFGREADYEXRESULT         AS integer
	WSDATA   oWSSMTP                   AS SPEDCFGNFE_SMTPSERVER
	WSDATA   cCFGSMTPMAILRESULT        AS string
	WSDATA   oWSSMTPNX                 AS SPEDCFGNFE_SMTPSERVERNX
	WSDATA   cCFGSMTPMAILNXRESULT      AS string
	WSDATA   oWSCFGSTATUSCERTIFICATERESULT AS SPEDCFGNFE_ARRAYOFDIGITALCERTIFICATE
	WSDATA   nTEMPOESPERA              AS integer
	WSDATA   nCFGTEMPOESPERARESULT     AS integer
	WSDATA   cCFGTSSVERSAORESULT       AS string
	WSDATA   cVERSAO                   AS string
	WSDATA   cCFGVERSAORESULT          AS string
	WSDATA   cCFGVERSAOCTERESULT       AS string
	WSDATA   cCFGVERSAODPECRESULT      AS string
	WSDATA   cCFGVERSAONSERESULT       AS string
	WSDATA   dDATEINIC                 AS date
	WSDATA   dDATEFIM                  AS date
	WSDATA   oWSGETDATECONTRESULT      AS SPEDCFGNFE_ARRAYOFGETCONT
	WSDATA   oWSGETPARAMNSERESULT      AS SPEDCFGNFE_PARAMNSE
	WSDATA   oWSGETPOPMAILRESULT       AS SPEDCFGNFE_POPSERVER
	WSDATA   oWSGETSMTPMAILRESULT      AS SPEDCFGNFE_SMTPSERVER
	WSDATA   oWSLOTCCERESULT           AS SPEDCFGNFE_STRLOTCCE
	WSDATA   lFTPENABLE                AS boolean
	WSDATA   lTSSCFGFTPRESULT          AS boolean

	// Estruturas mantidas por compatibilidade - NÃO USAR
	WSDATA   oWSPARAMNSE               AS SPEDCFGNFE_PARAMNSE
	WSDATA   oWSPOPSERVER              AS SPEDCFGNFE_POPSERVER
	WSDATA   oWSPOPSERVERNX            AS SPEDCFGNFE_POPSERVERNX
	WSDATA   oWSSMTPSERVER             AS SPEDCFGNFE_SMTPSERVER
	WSDATA   oWSSMTPSERVERNX           AS SPEDCFGNFE_SMTPSERVERNX

ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSSPEDCFGNFE
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.120420A-20120726] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSSPEDCFGNFE
	::oWSCFGCCERESULT    := SPEDCFGNFE_STRUCTCFGCCE():New()
	::oWSCFGMODALIDGRVRESULT := SPEDCFGNFE_MODALIDGRV():New()
	::oWSPARNSE          := SPEDCFGNFE_PARAMNSE():New()
	::oWSPOP             := SPEDCFGNFE_POPSERVER():New()
	::oWSPOPNX           := SPEDCFGNFE_POPSERVERNX():New()
	::oWSSMTP            := SPEDCFGNFE_SMTPSERVER():New()
	::oWSSMTPNX          := SPEDCFGNFE_SMTPSERVERNX():New()
	::oWSCFGSTATUSCERTIFICATERESULT := SPEDCFGNFE_ARRAYOFDIGITALCERTIFICATE():New()
	::oWSGETDATECONTRESULT := SPEDCFGNFE_ARRAYOFGETCONT():New()
	::oWSGETPARAMNSERESULT := SPEDCFGNFE_PARAMNSE():New()
	::oWSGETPOPMAILRESULT := SPEDCFGNFE_POPSERVER():New()
	::oWSGETSMTPMAILRESULT := SPEDCFGNFE_SMTPSERVER():New()
	::oWSLOTCCERESULT    := SPEDCFGNFE_STRLOTCCE():New()

	// Estruturas mantidas por compatibilidade - NÃO USAR
	::oWSPARAMNSE        := ::oWSPARNSE
	::oWSPOPSERVER       := ::oWSPOP
	::oWSPOPSERVERNX     := ::oWSPOPNX
	::oWSSMTPSERVER      := ::oWSSMTP
	::oWSSMTPSERVERNX    := ::oWSSMTPNX
Return

WSMETHOD RESET WSCLIENT WSSPEDCFGNFE
	::cUSERTOKEN         := NIL 
	::cID_ENT            := NIL 
	::nAMBIENTE          := NIL 
	::cCFGAMBIENTERESULT := NIL 
	::nCFGAMBIENTEEXRESULT := NIL 
	::nAMBIENTENSE       := NIL 
	::cCFGAMBIENTENSERESULT := NIL 
	::nCFGAMBIENTENSEEXRESULT := NIL 
	::lCFGCANCEVENRESULT := NIL 
	::nAMBIENTECCE       := NIL 
	::cVERCCELAYOUT      := NIL 
	::cVERCCELAYEVEN     := NIL 
	::cVERCCEEVEN        := NIL 
	::cVERCCE            := NIL 
	::cHORAVERAOCCE      := NIL 
	::cHORARIOCCE        := NIL 
	::nSEQLOTECCE        := NIL 
	::oWSCFGCCERESULT    := NIL 
	::cCERTIFICATE       := NIL 
	::cPRIVATEKEY        := NIL 
	::cPASSWORD          := NIL 
	::cCFGCERTIFICATERESULT := NIL 
	::cCFGCERTIFICATEPFXRESULT := NIL 
	::cCFGCONNECTRESULT  := NIL 
	::nCFGCONNECTEXRESULT := NIL 
	::cSLOT              := NIL 
	::cLABEL             := NIL 
	::cMODULE            := NIL 
	::cIDHEX             := NIL 
	::cCFGHSMRESULT      := NIL 
	::cLABELKEY          := NIL 
	::cCFGHSMEXRESULT    := NIL 
	::nMODALIDADE        := NIL 
	::cMODELO            := NIL 
	::cCFGMODALIDADERESULT := NIL 
	::nCFGMODALIDADEEXRESULT := NIL 
	::cMOTIVO            := NIL 
	::oWSCFGMODALIDGRVRESULT := NIL 
	::nNOTIFICACAO       := NIL 
	::cCFGNOTIFICACAORESULT := NIL 
	::oWSPARNSE          := NIL 
	::cCFGPARAMNSERESULT := NIL 
	::cUSACOLAB          := NIL 
	::nNUMRETNF          := NIL 
	::cVERSAONFE         := NIL 
	::cVERSAONSE         := NIL 
	::cVERSAODPEC        := NIL 
	::cVERSAOCTE         := NIL 
	::cUSERNEOG          := NIL 
	::cCONFALL           := NIL 
	::cDOCSCOL           := NIL 
	::nAMBNFECOLAB       := NIL 
	::nAMBCTECOLAB       := NIL 
	::lNFECANCEVENTO     := NIL 
	::cNFEDISTRDANFE     := NIL 
	::cCFGPARAMSPEDRESULT := NIL 
	::oWSPOP             := NIL 
	::cCFGPOPMAILRESULT  := NIL 
	::oWSPOPNX           := NIL 
	::lALTCONFIG         := NIL 
	::cCFGPOPMAILNXRESULT := NIL 
	::cCFGREADYRESULT    := NIL 
	::nCFGREADYEXRESULT  := NIL 
	::oWSSMTP            := NIL 
	::cCFGSMTPMAILRESULT := NIL 
	::oWSSMTPNX          := NIL 
	::cCFGSMTPMAILNXRESULT := NIL 
	::oWSCFGSTATUSCERTIFICATERESULT := NIL 
	::nTEMPOESPERA       := NIL 
	::nCFGTEMPOESPERARESULT := NIL 
	::cCFGTSSVERSAORESULT := NIL 
	::cVERSAO            := NIL 
	::cCFGVERSAORESULT   := NIL 
	::cCFGVERSAOCTERESULT := NIL 
	::cCFGVERSAODPECRESULT := NIL 
	::cCFGVERSAONSERESULT := NIL 
	::dDATEINIC          := NIL 
	::dDATEFIM           := NIL 
	::oWSGETDATECONTRESULT := NIL 
	::oWSGETPARAMNSERESULT := NIL 
	::oWSGETPOPMAILRESULT := NIL 
	::oWSGETSMTPMAILRESULT := NIL 
	::oWSLOTCCERESULT    := NIL 
	::lFTPENABLE         := NIL 
	::lTSSCFGFTPRESULT   := NIL 

	// Estruturas mantidas por compatibilidade - NÃO USAR
	::oWSPARAMNSE        := NIL
	::oWSPOPSERVER       := NIL
	::oWSPOPSERVERNX     := NIL
	::oWSSMTPSERVER      := NIL
	::oWSSMTPSERVERNX    := NIL
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSSPEDCFGNFE
Local oClone := WSSPEDCFGNFE():New()
	oClone:_URL          := ::_URL 
	oClone:cUSERTOKEN    := ::cUSERTOKEN
	oClone:cID_ENT       := ::cID_ENT
	oClone:nAMBIENTE     := ::nAMBIENTE
	oClone:cCFGAMBIENTERESULT := ::cCFGAMBIENTERESULT
	oClone:nCFGAMBIENTEEXRESULT := ::nCFGAMBIENTEEXRESULT
	oClone:nAMBIENTENSE  := ::nAMBIENTENSE
	oClone:cCFGAMBIENTENSERESULT := ::cCFGAMBIENTENSERESULT
	oClone:nCFGAMBIENTENSEEXRESULT := ::nCFGAMBIENTENSEEXRESULT
	oClone:lCFGCANCEVENRESULT := ::lCFGCANCEVENRESULT
	oClone:nAMBIENTECCE  := ::nAMBIENTECCE
	oClone:cVERCCELAYOUT := ::cVERCCELAYOUT
	oClone:cVERCCELAYEVEN := ::cVERCCELAYEVEN
	oClone:cVERCCEEVEN   := ::cVERCCEEVEN
	oClone:cVERCCE       := ::cVERCCE
	oClone:cHORAVERAOCCE := ::cHORAVERAOCCE
	oClone:cHORARIOCCE   := ::cHORARIOCCE
	oClone:nSEQLOTECCE   := ::nSEQLOTECCE
	oClone:oWSCFGCCERESULT :=  IIF(::oWSCFGCCERESULT = NIL , NIL ,::oWSCFGCCERESULT:Clone() )
	oClone:cCERTIFICATE  := ::cCERTIFICATE
	oClone:cPRIVATEKEY   := ::cPRIVATEKEY
	oClone:cPASSWORD     := ::cPASSWORD
	oClone:cCFGCERTIFICATERESULT := ::cCFGCERTIFICATERESULT
	oClone:cCFGCERTIFICATEPFXRESULT := ::cCFGCERTIFICATEPFXRESULT
	oClone:cCFGCONNECTRESULT := ::cCFGCONNECTRESULT
	oClone:nCFGCONNECTEXRESULT := ::nCFGCONNECTEXRESULT
	oClone:cSLOT         := ::cSLOT
	oClone:cLABEL        := ::cLABEL
	oClone:cMODULE       := ::cMODULE
	oClone:cIDHEX        := ::cIDHEX
	oClone:cCFGHSMRESULT := ::cCFGHSMRESULT
	oClone:cLABELKEY     := ::cLABELKEY
	oClone:cCFGHSMEXRESULT := ::cCFGHSMEXRESULT
	oClone:nMODALIDADE   := ::nMODALIDADE
	oClone:cMODELO       := ::cMODELO
	oClone:cCFGMODALIDADERESULT := ::cCFGMODALIDADERESULT
	oClone:nCFGMODALIDADEEXRESULT := ::nCFGMODALIDADEEXRESULT
	oClone:cMOTIVO       := ::cMOTIVO
	oClone:oWSCFGMODALIDGRVRESULT :=  IIF(::oWSCFGMODALIDGRVRESULT = NIL , NIL ,::oWSCFGMODALIDGRVRESULT:Clone() )
	oClone:nNOTIFICACAO  := ::nNOTIFICACAO
	oClone:cCFGNOTIFICACAORESULT := ::cCFGNOTIFICACAORESULT
	oClone:oWSPARNSE     :=  IIF(::oWSPARNSE = NIL , NIL ,::oWSPARNSE:Clone() )
	oClone:cCFGPARAMNSERESULT := ::cCFGPARAMNSERESULT
	oClone:cUSACOLAB     := ::cUSACOLAB
	oClone:nNUMRETNF     := ::nNUMRETNF
	oClone:cVERSAONFE    := ::cVERSAONFE
	oClone:cVERSAONSE    := ::cVERSAONSE
	oClone:cVERSAODPEC   := ::cVERSAODPEC
	oClone:cVERSAOCTE    := ::cVERSAOCTE
	oClone:cUSERNEOG     := ::cUSERNEOG
	oClone:cCONFALL      := ::cCONFALL
	oClone:cDOCSCOL      := ::cDOCSCOL
	oClone:nAMBNFECOLAB  := ::nAMBNFECOLAB
	oClone:nAMBCTECOLAB  := ::nAMBCTECOLAB
	oClone:lNFECANCEVENTO := ::lNFECANCEVENTO
	oClone:cNFEDISTRDANFE := ::cNFEDISTRDANFE
	oClone:cCFGPARAMSPEDRESULT := ::cCFGPARAMSPEDRESULT
	oClone:oWSPOP        :=  IIF(::oWSPOP = NIL , NIL ,::oWSPOP:Clone() )
	oClone:cCFGPOPMAILRESULT := ::cCFGPOPMAILRESULT
	oClone:oWSPOPNX      :=  IIF(::oWSPOPNX = NIL , NIL ,::oWSPOPNX:Clone() )
	oClone:lALTCONFIG    := ::lALTCONFIG
	oClone:cCFGPOPMAILNXRESULT := ::cCFGPOPMAILNXRESULT
	oClone:cCFGREADYRESULT := ::cCFGREADYRESULT
	oClone:nCFGREADYEXRESULT := ::nCFGREADYEXRESULT
	oClone:oWSSMTP       :=  IIF(::oWSSMTP = NIL , NIL ,::oWSSMTP:Clone() )
	oClone:cCFGSMTPMAILRESULT := ::cCFGSMTPMAILRESULT
	oClone:oWSSMTPNX     :=  IIF(::oWSSMTPNX = NIL , NIL ,::oWSSMTPNX:Clone() )
	oClone:cCFGSMTPMAILNXRESULT := ::cCFGSMTPMAILNXRESULT
	oClone:oWSCFGSTATUSCERTIFICATERESULT :=  IIF(::oWSCFGSTATUSCERTIFICATERESULT = NIL , NIL ,::oWSCFGSTATUSCERTIFICATERESULT:Clone() )
	oClone:nTEMPOESPERA  := ::nTEMPOESPERA
	oClone:nCFGTEMPOESPERARESULT := ::nCFGTEMPOESPERARESULT
	oClone:cCFGTSSVERSAORESULT := ::cCFGTSSVERSAORESULT
	oClone:cVERSAO       := ::cVERSAO
	oClone:cCFGVERSAORESULT := ::cCFGVERSAORESULT
	oClone:cCFGVERSAOCTERESULT := ::cCFGVERSAOCTERESULT
	oClone:cCFGVERSAODPECRESULT := ::cCFGVERSAODPECRESULT
	oClone:cCFGVERSAONSERESULT := ::cCFGVERSAONSERESULT
	oClone:dDATEINIC     := ::dDATEINIC
	oClone:dDATEFIM      := ::dDATEFIM
	oClone:oWSGETDATECONTRESULT :=  IIF(::oWSGETDATECONTRESULT = NIL , NIL ,::oWSGETDATECONTRESULT:Clone() )
	oClone:oWSGETPARAMNSERESULT :=  IIF(::oWSGETPARAMNSERESULT = NIL , NIL ,::oWSGETPARAMNSERESULT:Clone() )
	oClone:oWSGETPOPMAILRESULT :=  IIF(::oWSGETPOPMAILRESULT = NIL , NIL ,::oWSGETPOPMAILRESULT:Clone() )
	oClone:oWSGETSMTPMAILRESULT :=  IIF(::oWSGETSMTPMAILRESULT = NIL , NIL ,::oWSGETSMTPMAILRESULT:Clone() )
	oClone:oWSLOTCCERESULT :=  IIF(::oWSLOTCCERESULT = NIL , NIL ,::oWSLOTCCERESULT:Clone() )
	oClone:lFTPENABLE    := ::lFTPENABLE
	oClone:lTSSCFGFTPRESULT := ::lTSSCFGFTPRESULT

	// Estruturas mantidas por compatibilidade - NÃO USAR
	oClone:oWSPARAMNSE   := oClone:oWSPARNSE
	oClone:oWSPOPSERVER  := oClone:oWSPOP
	oClone:oWSPOPSERVERNX := oClone:oWSPOPNX
	oClone:oWSSMTPSERVER := oClone:oWSSMTP
	oClone:oWSSMTPSERVERNX := oClone:oWSSMTPNX
Return oClone

// WSDL Method CFGAMBIENTE of Service WSSPEDCFGNFE

WSMETHOD CFGAMBIENTE WSSEND cUSERTOKEN,cID_ENT,nAMBIENTE WSRECEIVE cCFGAMBIENTERESULT WSCLIENT WSSPEDCFGNFE
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<CFGAMBIENTE xmlns="http://webservices.totvs.com.br/spedcfgnfe.apw">'
cSoap += WSSoapValue("USERTOKEN", ::cUSERTOKEN, cUSERTOKEN , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("ID_ENT", ::cID_ENT, cID_ENT , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("AMBIENTE", ::nAMBIENTE, nAMBIENTE , "integer", .T. , .F., 0 , NIL, .F.) 
cSoap += "</CFGAMBIENTE>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://webservices.totvs.com.br/spedcfgnfe.apw/CFGAMBIENTE",; 
	"DOCUMENT","http://webservices.totvs.com.br/spedcfgnfe.apw",,"1.031217",; 
	"http://172.16.36.181:8013/SPEDCFGNFE.apw")

::Init()
::cCFGAMBIENTERESULT :=  WSAdvValue( oXmlRet,"_CFGAMBIENTERESPONSE:_CFGAMBIENTERESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method CFGAMBIENTEEX of Service WSSPEDCFGNFE

WSMETHOD CFGAMBIENTEEX WSSEND cUSERTOKEN,cID_ENT,nAMBIENTE WSRECEIVE nCFGAMBIENTEEXRESULT WSCLIENT WSSPEDCFGNFE
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<CFGAMBIENTEEX xmlns="http://webservices.totvs.com.br/spedcfgnfe.apw">'
cSoap += WSSoapValue("USERTOKEN", ::cUSERTOKEN, cUSERTOKEN , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("ID_ENT", ::cID_ENT, cID_ENT , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("AMBIENTE", ::nAMBIENTE, nAMBIENTE , "integer", .T. , .F., 0 , NIL, .F.) 
cSoap += "</CFGAMBIENTEEX>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://webservices.totvs.com.br/spedcfgnfe.apw/CFGAMBIENTEEX",; 
	"DOCUMENT","http://webservices.totvs.com.br/spedcfgnfe.apw",,"1.031217",; 
	"http://172.16.36.181:8013/SPEDCFGNFE.apw")

::Init()
::nCFGAMBIENTEEXRESULT :=  WSAdvValue( oXmlRet,"_CFGAMBIENTEEXRESPONSE:_CFGAMBIENTEEXRESULT:TEXT","integer",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method CFGAMBIENTENSE of Service WSSPEDCFGNFE

WSMETHOD CFGAMBIENTENSE WSSEND cUSERTOKEN,cID_ENT,nAMBIENTENSE WSRECEIVE cCFGAMBIENTENSERESULT WSCLIENT WSSPEDCFGNFE
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<CFGAMBIENTENSE xmlns="http://webservices.totvs.com.br/spedcfgnfe.apw">'
cSoap += WSSoapValue("USERTOKEN", ::cUSERTOKEN, cUSERTOKEN , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("ID_ENT", ::cID_ENT, cID_ENT , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("AMBIENTENSE", ::nAMBIENTENSE, nAMBIENTENSE , "integer", .T. , .F., 0 , NIL, .F.) 
cSoap += "</CFGAMBIENTENSE>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://webservices.totvs.com.br/spedcfgnfe.apw/CFGAMBIENTENSE",; 
	"DOCUMENT","http://webservices.totvs.com.br/spedcfgnfe.apw",,"1.031217",; 
	"http://172.16.36.181:8013/SPEDCFGNFE.apw")

::Init()
::cCFGAMBIENTENSERESULT :=  WSAdvValue( oXmlRet,"_CFGAMBIENTENSERESPONSE:_CFGAMBIENTENSERESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method CFGAMBIENTENSEEX of Service WSSPEDCFGNFE

WSMETHOD CFGAMBIENTENSEEX WSSEND cUSERTOKEN,cID_ENT,nAMBIENTENSE WSRECEIVE nCFGAMBIENTENSEEXRESULT WSCLIENT WSSPEDCFGNFE
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<CFGAMBIENTENSEEX xmlns="http://webservices.totvs.com.br/spedcfgnfe.apw">'
cSoap += WSSoapValue("USERTOKEN", ::cUSERTOKEN, cUSERTOKEN , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("ID_ENT", ::cID_ENT, cID_ENT , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("AMBIENTENSE", ::nAMBIENTENSE, nAMBIENTENSE , "integer", .T. , .F., 0 , NIL, .F.) 
cSoap += "</CFGAMBIENTENSEEX>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://webservices.totvs.com.br/spedcfgnfe.apw/CFGAMBIENTENSEEX",; 
	"DOCUMENT","http://webservices.totvs.com.br/spedcfgnfe.apw",,"1.031217",; 
	"http://172.16.36.181:8013/SPEDCFGNFE.apw")

::Init()
::nCFGAMBIENTENSEEXRESULT :=  WSAdvValue( oXmlRet,"_CFGAMBIENTENSEEXRESPONSE:_CFGAMBIENTENSEEXRESULT:TEXT","integer",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method CFGCANCEVEN of Service WSSPEDCFGNFE

WSMETHOD CFGCANCEVEN WSSEND cUSERTOKEN,cID_ENT WSRECEIVE lCFGCANCEVENRESULT WSCLIENT WSSPEDCFGNFE
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<CFGCANCEVEN xmlns="http://webservices.totvs.com.br/spedcfgnfe.apw">'
cSoap += WSSoapValue("USERTOKEN", ::cUSERTOKEN, cUSERTOKEN , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("ID_ENT", ::cID_ENT, cID_ENT , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += "</CFGCANCEVEN>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://webservices.totvs.com.br/spedcfgnfe.apw/CFGCANCEVEN",; 
	"DOCUMENT","http://webservices.totvs.com.br/spedcfgnfe.apw",,"1.031217",; 
	"http://172.16.36.181:8013/SPEDCFGNFE.apw")

::Init()
::lCFGCANCEVENRESULT :=  WSAdvValue( oXmlRet,"_CFGCANCEVENRESPONSE:_CFGCANCEVENRESULT:TEXT","boolean",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method CFGCCE of Service WSSPEDCFGNFE

WSMETHOD CFGCCE WSSEND cUSERTOKEN,cID_ENT,nAMBIENTECCE,cVERCCELAYOUT,cVERCCELAYEVEN,cVERCCEEVEN,cVERCCE,cHORAVERAOCCE,cHORARIOCCE,nSEQLOTECCE WSRECEIVE oWSCFGCCERESULT WSCLIENT WSSPEDCFGNFE
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<CFGCCE xmlns="http://webservices.totvs.com.br/spedcfgnfe.apw">'
cSoap += WSSoapValue("USERTOKEN", ::cUSERTOKEN, cUSERTOKEN , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("ID_ENT", ::cID_ENT, cID_ENT , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("AMBIENTECCE", ::nAMBIENTECCE, nAMBIENTECCE , "integer", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("VERCCELAYOUT", ::cVERCCELAYOUT, cVERCCELAYOUT , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("VERCCELAYEVEN", ::cVERCCELAYEVEN, cVERCCELAYEVEN , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("VERCCEEVEN", ::cVERCCEEVEN, cVERCCEEVEN , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("VERCCE", ::cVERCCE, cVERCCE , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("HORAVERAOCCE", ::cHORAVERAOCCE, cHORAVERAOCCE , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("HORARIOCCE", ::cHORARIOCCE, cHORARIOCCE , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("SEQLOTECCE", ::nSEQLOTECCE, nSEQLOTECCE , "integer", .F. , .F., 0 , NIL, .F.) 
cSoap += "</CFGCCE>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://webservices.totvs.com.br/spedcfgnfe.apw/CFGCCE",; 
	"DOCUMENT","http://webservices.totvs.com.br/spedcfgnfe.apw",,"1.031217",; 
	"http://172.16.36.181:8013/SPEDCFGNFE.apw")

::Init()
::oWSCFGCCERESULT:SoapRecv( WSAdvValue( oXmlRet,"_CFGCCERESPONSE:_CFGCCERESULT","STRUCTCFGCCE",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method CFGCERTIFICATE of Service WSSPEDCFGNFE

WSMETHOD CFGCERTIFICATE WSSEND cUSERTOKEN,cID_ENT,cCERTIFICATE,cPRIVATEKEY,cPASSWORD WSRECEIVE cCFGCERTIFICATERESULT WSCLIENT WSSPEDCFGNFE
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<CFGCERTIFICATE xmlns="http://webservices.totvs.com.br/spedcfgnfe.apw">'
cSoap += WSSoapValue("USERTOKEN", ::cUSERTOKEN, cUSERTOKEN , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("ID_ENT", ::cID_ENT, cID_ENT , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("CERTIFICATE", ::cCERTIFICATE, cCERTIFICATE , "base64Binary", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("PRIVATEKEY", ::cPRIVATEKEY, cPRIVATEKEY , "base64Binary", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("PASSWORD", ::cPASSWORD, cPASSWORD , "base64Binary", .T. , .F., 0 , NIL, .F.) 
cSoap += "</CFGCERTIFICATE>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://webservices.totvs.com.br/spedcfgnfe.apw/CFGCERTIFICATE",; 
	"DOCUMENT","http://webservices.totvs.com.br/spedcfgnfe.apw",,"1.031217",; 
	"http://172.16.36.181:8013/SPEDCFGNFE.apw")

::Init()
::cCFGCERTIFICATERESULT :=  WSAdvValue( oXmlRet,"_CFGCERTIFICATERESPONSE:_CFGCERTIFICATERESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method CFGCERTIFICATEPFX of Service WSSPEDCFGNFE

WSMETHOD CFGCERTIFICATEPFX WSSEND cUSERTOKEN,cID_ENT,cCERTIFICATE,cPASSWORD WSRECEIVE cCFGCERTIFICATEPFXRESULT WSCLIENT WSSPEDCFGNFE
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<CFGCERTIFICATEPFX xmlns="http://webservices.totvs.com.br/spedcfgnfe.apw">'
cSoap += WSSoapValue("USERTOKEN", ::cUSERTOKEN, cUSERTOKEN , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("ID_ENT", ::cID_ENT, cID_ENT , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("CERTIFICATE", ::cCERTIFICATE, cCERTIFICATE , "base64Binary", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("PASSWORD", ::cPASSWORD, cPASSWORD , "base64Binary", .T. , .F., 0 , NIL, .F.) 
cSoap += "</CFGCERTIFICATEPFX>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://webservices.totvs.com.br/spedcfgnfe.apw/CFGCERTIFICATEPFX",; 
	"DOCUMENT","http://webservices.totvs.com.br/spedcfgnfe.apw",,"1.031217",; 
	"http://172.16.36.181:8013/SPEDCFGNFE.apw")

::Init()
::cCFGCERTIFICATEPFXRESULT :=  WSAdvValue( oXmlRet,"_CFGCERTIFICATEPFXRESPONSE:_CFGCERTIFICATEPFXRESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method CFGCONNECT of Service WSSPEDCFGNFE

WSMETHOD CFGCONNECT WSSEND cUSERTOKEN WSRECEIVE cCFGCONNECTRESULT WSCLIENT WSSPEDCFGNFE
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<CFGCONNECT xmlns="http://webservices.totvs.com.br/spedcfgnfe.apw">'
cSoap += WSSoapValue("USERTOKEN", ::cUSERTOKEN, cUSERTOKEN , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += "</CFGCONNECT>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://webservices.totvs.com.br/spedcfgnfe.apw/CFGCONNECT",; 
	"DOCUMENT","http://webservices.totvs.com.br/spedcfgnfe.apw",,"1.031217",; 
	"http://172.16.36.181:8013/SPEDCFGNFE.apw")

::Init()
::cCFGCONNECTRESULT  :=  WSAdvValue( oXmlRet,"_CFGCONNECTRESPONSE:_CFGCONNECTRESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method CFGCONNECTEX of Service WSSPEDCFGNFE

WSMETHOD CFGCONNECTEX WSSEND cUSERTOKEN WSRECEIVE nCFGCONNECTEXRESULT WSCLIENT WSSPEDCFGNFE
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<CFGCONNECTEX xmlns="http://webservices.totvs.com.br/spedcfgnfe.apw">'
cSoap += WSSoapValue("USERTOKEN", ::cUSERTOKEN, cUSERTOKEN , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += "</CFGCONNECTEX>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://webservices.totvs.com.br/spedcfgnfe.apw/CFGCONNECTEX",; 
	"DOCUMENT","http://webservices.totvs.com.br/spedcfgnfe.apw",,"1.031217",; 
	"http://172.16.36.181:8013/SPEDCFGNFE.apw")

::Init()
::nCFGCONNECTEXRESULT :=  WSAdvValue( oXmlRet,"_CFGCONNECTEXRESPONSE:_CFGCONNECTEXRESULT:TEXT","integer",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method CFGHSM of Service WSSPEDCFGNFE

WSMETHOD CFGHSM WSSEND cUSERTOKEN,cID_ENT,cSLOT,cLABEL,cMODULE,cPASSWORD,cIDHEX WSRECEIVE cCFGHSMRESULT WSCLIENT WSSPEDCFGNFE
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<CFGHSM xmlns="http://webservices.totvs.com.br/spedcfgnfe.apw">'
cSoap += WSSoapValue("USERTOKEN", ::cUSERTOKEN, cUSERTOKEN , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("ID_ENT", ::cID_ENT, cID_ENT , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("SLOT", ::cSLOT, cSLOT , "base64Binary", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("LABEL", ::cLABEL, cLABEL , "base64Binary", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("MODULE", ::cMODULE, cMODULE , "base64Binary", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("PASSWORD", ::cPASSWORD, cPASSWORD , "base64Binary", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("IDHEX", ::cIDHEX, cIDHEX , "base64Binary", .F. , .F., 0 , NIL, .F.) 
cSoap += "</CFGHSM>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://webservices.totvs.com.br/spedcfgnfe.apw/CFGHSM",; 
	"DOCUMENT","http://webservices.totvs.com.br/spedcfgnfe.apw",,"1.031217",; 
	"http://172.16.36.181:8013/SPEDCFGNFE.apw")

::Init()
::cCFGHSMRESULT      :=  WSAdvValue( oXmlRet,"_CFGHSMRESPONSE:_CFGHSMRESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method CFGHSMEX of Service WSSPEDCFGNFE

WSMETHOD CFGHSMEX WSSEND cUSERTOKEN,cID_ENT,cSLOT,cLABEL,cLABELKEY,cMODULE,cPASSWORD,cIDHEX WSRECEIVE cCFGHSMEXRESULT WSCLIENT WSSPEDCFGNFE
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<CFGHSMEX xmlns="http://webservices.totvs.com.br/spedcfgnfe.apw">'
cSoap += WSSoapValue("USERTOKEN", ::cUSERTOKEN, cUSERTOKEN , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("ID_ENT", ::cID_ENT, cID_ENT , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("SLOT", ::cSLOT, cSLOT , "base64Binary", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("LABEL", ::cLABEL, cLABEL , "base64Binary", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("LABELKEY", ::cLABELKEY, cLABELKEY , "base64Binary", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("MODULE", ::cMODULE, cMODULE , "base64Binary", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("PASSWORD", ::cPASSWORD, cPASSWORD , "base64Binary", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("IDHEX", ::cIDHEX, cIDHEX , "base64Binary", .F. , .F., 0 , NIL, .F.) 
cSoap += "</CFGHSMEX>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://webservices.totvs.com.br/spedcfgnfe.apw/CFGHSMEX",; 
	"DOCUMENT","http://webservices.totvs.com.br/spedcfgnfe.apw",,"1.031217",; 
	"http://172.16.36.181:8013/SPEDCFGNFE.apw")

::Init()
::cCFGHSMEXRESULT    :=  WSAdvValue( oXmlRet,"_CFGHSMEXRESPONSE:_CFGHSMEXRESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method CFGMODALIDADE of Service WSSPEDCFGNFE

WSMETHOD CFGMODALIDADE WSSEND cUSERTOKEN,cID_ENT,nMODALIDADE,cMODELO WSRECEIVE cCFGMODALIDADERESULT WSCLIENT WSSPEDCFGNFE
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<CFGMODALIDADE xmlns="http://webservices.totvs.com.br/spedcfgnfe.apw">'
cSoap += WSSoapValue("USERTOKEN", ::cUSERTOKEN, cUSERTOKEN , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("ID_ENT", ::cID_ENT, cID_ENT , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("MODALIDADE", ::nMODALIDADE, nMODALIDADE , "integer", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("MODELO", ::cMODELO, cMODELO , "string", .T. , .F., 0 , NIL, .F.)  
cSoap += "</CFGMODALIDADE>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://webservices.totvs.com.br/spedcfgnfe.apw/CFGMODALIDADE",; 
	"DOCUMENT","http://webservices.totvs.com.br/spedcfgnfe.apw",,"1.031217",; 
	"http://172.16.36.181:8013/SPEDCFGNFE.apw")

::Init()
::cCFGMODALIDADERESULT :=  WSAdvValue( oXmlRet,"_CFGMODALIDADERESPONSE:_CFGMODALIDADERESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method CFGMODALIDADEEX of Service WSSPEDCFGNFE

WSMETHOD CFGMODALIDADEEX WSSEND cUSERTOKEN,cID_ENT,nMODALIDADE WSRECEIVE nCFGMODALIDADEEXRESULT WSCLIENT WSSPEDCFGNFE
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<CFGMODALIDADEEX xmlns="http://webservices.totvs.com.br/spedcfgnfe.apw">'
cSoap += WSSoapValue("USERTOKEN", ::cUSERTOKEN, cUSERTOKEN , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("ID_ENT", ::cID_ENT, cID_ENT , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("MODALIDADE", ::nMODALIDADE, nMODALIDADE , "integer", .T. , .F., 0 , NIL, .F.) 
cSoap += "</CFGMODALIDADEEX>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://webservices.totvs.com.br/spedcfgnfe.apw/CFGMODALIDADEEX",; 
	"DOCUMENT","http://webservices.totvs.com.br/spedcfgnfe.apw",,"1.031217",; 
	"http://172.16.36.181:8013/SPEDCFGNFE.apw")

::Init()
::nCFGMODALIDADEEXRESULT :=  WSAdvValue( oXmlRet,"_CFGMODALIDADEEXRESPONSE:_CFGMODALIDADEEXRESULT:TEXT","integer",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method CFGMODALIDGRV of Service WSSPEDCFGNFE

WSMETHOD CFGMODALIDGRV WSSEND cUSERTOKEN,cID_ENT,nMODALIDADE,cMOTIVO WSRECEIVE oWSCFGMODALIDGRVRESULT WSCLIENT WSSPEDCFGNFE
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<CFGMODALIDGRV xmlns="http://webservices.totvs.com.br/spedcfgnfe.apw">'
cSoap += WSSoapValue("USERTOKEN", ::cUSERTOKEN, cUSERTOKEN , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("ID_ENT", ::cID_ENT, cID_ENT , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("MODALIDADE", ::nMODALIDADE, nMODALIDADE , "integer", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("MOTIVO", ::cMOTIVO, cMOTIVO , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</CFGMODALIDGRV>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://webservices.totvs.com.br/spedcfgnfe.apw/CFGMODALIDGRV",; 
	"DOCUMENT","http://webservices.totvs.com.br/spedcfgnfe.apw",,"1.031217",; 
	"http://172.16.36.181:8013/SPEDCFGNFE.apw")

::Init()
::oWSCFGMODALIDGRVRESULT:SoapRecv( WSAdvValue( oXmlRet,"_CFGMODALIDGRVRESPONSE:_CFGMODALIDGRVRESULT","MODALIDGRV",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method CFGNOTIFICACAO of Service WSSPEDCFGNFE

WSMETHOD CFGNOTIFICACAO WSSEND cUSERTOKEN,cID_ENT,nNOTIFICACAO WSRECEIVE cCFGNOTIFICACAORESULT WSCLIENT WSSPEDCFGNFE
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<CFGNOTIFICACAO xmlns="http://webservices.totvs.com.br/spedcfgnfe.apw">'
cSoap += WSSoapValue("USERTOKEN", ::cUSERTOKEN, cUSERTOKEN , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("ID_ENT", ::cID_ENT, cID_ENT , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("NOTIFICACAO", ::nNOTIFICACAO, nNOTIFICACAO , "integer", .T. , .F., 0 , NIL, .F.) 
cSoap += "</CFGNOTIFICACAO>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://webservices.totvs.com.br/spedcfgnfe.apw/CFGNOTIFICACAO",; 
	"DOCUMENT","http://webservices.totvs.com.br/spedcfgnfe.apw",,"1.031217",; 
	"http://172.16.36.181:8013/SPEDCFGNFE.apw")

::Init()
::cCFGNOTIFICACAORESULT :=  WSAdvValue( oXmlRet,"_CFGNOTIFICACAORESPONSE:_CFGNOTIFICACAORESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method CFGPARAMNSE of Service WSSPEDCFGNFE

WSMETHOD CFGPARAMNSE WSSEND cUSERTOKEN,cID_ENT,oWSPARNSE WSRECEIVE cCFGPARAMNSERESULT WSCLIENT WSSPEDCFGNFE
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<CFGPARAMNSE xmlns="http://webservices.totvs.com.br/spedcfgnfe.apw">'
cSoap += WSSoapValue("USERTOKEN", ::cUSERTOKEN, cUSERTOKEN , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("ID_ENT", ::cID_ENT, cID_ENT , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("PARNSE", ::oWSPARNSE, oWSPARNSE , "PARAMNSE", .T. , .F., 0 , NIL, .F.) 
cSoap += "</CFGPARAMNSE>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://webservices.totvs.com.br/spedcfgnfe.apw/CFGPARAMNSE",; 
	"DOCUMENT","http://webservices.totvs.com.br/spedcfgnfe.apw",,"1.031217",; 
	"http://172.16.36.181:8013/SPEDCFGNFE.apw")

::Init()
::cCFGPARAMNSERESULT :=  WSAdvValue( oXmlRet,"_CFGPARAMNSERESPONSE:_CFGPARAMNSERESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method CFGPARAMSPED of Service WSSPEDCFGNFE

WSMETHOD CFGPARAMSPED WSSEND cUSERTOKEN,cID_ENT,cUSACOLAB,nNUMRETNF,nAMBIENTE,nMODALIDADE,cVERSAONFE,cVERSAONSE,cVERSAODPEC,cVERSAOCTE,cUSERNEOG,cPASSWORD,cCONFALL,cDOCSCOL,nAMBNFECOLAB,nAMBCTECOLAB,lNFECANCEVENTO,cNFEDISTRDANFE WSRECEIVE cCFGPARAMSPEDRESULT WSCLIENT WSSPEDCFGNFE
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<CFGPARAMSPED xmlns="http://webservices.totvs.com.br/spedcfgnfe.apw">'
cSoap += WSSoapValue("USERTOKEN", ::cUSERTOKEN, cUSERTOKEN , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("ID_ENT", ::cID_ENT, cID_ENT , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("USACOLAB", ::cUSACOLAB, cUSACOLAB , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("NUMRETNF", ::nNUMRETNF, nNUMRETNF , "integer", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("AMBIENTE", ::nAMBIENTE, nAMBIENTE , "integer", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("MODALIDADE", ::nMODALIDADE, nMODALIDADE , "integer", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("VERSAONFE", ::cVERSAONFE, cVERSAONFE , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("VERSAONSE", ::cVERSAONSE, cVERSAONSE , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("VERSAODPEC", ::cVERSAODPEC, cVERSAODPEC , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("VERSAOCTE", ::cVERSAOCTE, cVERSAOCTE , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("USERNEOG", ::cUSERNEOG, cUSERNEOG , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("PASSWORD", ::cPASSWORD, cPASSWORD , "base64Binary", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("CONFALL", ::cCONFALL, cCONFALL , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("DOCSCOL", ::cDOCSCOL, cDOCSCOL , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("AMBNFECOLAB", ::nAMBNFECOLAB, nAMBNFECOLAB , "integer", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("AMBCTECOLAB", ::nAMBCTECOLAB, nAMBCTECOLAB , "integer", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("NFECANCEVENTO", ::lNFECANCEVENTO, lNFECANCEVENTO , "boolean", .F. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("NFEDISTRDANFE", ::cNFEDISTRDANFE, cNFEDISTRDANFE , "string", .F. , .F., 0 , NIL, .F.) 
cSoap += "</CFGPARAMSPED>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://webservices.totvs.com.br/spedcfgnfe.apw/CFGPARAMSPED",; 
	"DOCUMENT","http://webservices.totvs.com.br/spedcfgnfe.apw",,"1.031217",; 
	"http://172.16.36.181:8013/SPEDCFGNFE.apw")

::Init()
::cCFGPARAMSPEDRESULT :=  WSAdvValue( oXmlRet,"_CFGPARAMSPEDRESPONSE:_CFGPARAMSPEDRESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method CFGPOPMAIL of Service WSSPEDCFGNFE

WSMETHOD CFGPOPMAIL WSSEND cUSERTOKEN,cID_ENT,oWSPOP WSRECEIVE cCFGPOPMAILRESULT WSCLIENT WSSPEDCFGNFE
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<CFGPOPMAIL xmlns="http://webservices.totvs.com.br/spedcfgnfe.apw">'
cSoap += WSSoapValue("USERTOKEN", ::cUSERTOKEN, cUSERTOKEN , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("ID_ENT", ::cID_ENT, cID_ENT , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("POP", ::oWSPOP, oWSPOP , "POPSERVER", .T. , .F., 0 , NIL, .F.) 
cSoap += "</CFGPOPMAIL>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://webservices.totvs.com.br/spedcfgnfe.apw/CFGPOPMAIL",; 
	"DOCUMENT","http://webservices.totvs.com.br/spedcfgnfe.apw",,"1.031217",; 
	"http://172.16.36.181:8013/SPEDCFGNFE.apw")

::Init()
::cCFGPOPMAILRESULT  :=  WSAdvValue( oXmlRet,"_CFGPOPMAILRESPONSE:_CFGPOPMAILRESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method CFGPOPMAILNX of Service WSSPEDCFGNFE

WSMETHOD CFGPOPMAILNX WSSEND cUSERTOKEN,cID_ENT,oWSPOPNX,lALTCONFIG WSRECEIVE cCFGPOPMAILNXRESULT WSCLIENT WSSPEDCFGNFE
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<CFGPOPMAILNX xmlns="http://webservices.totvs.com.br/spedcfgnfe.apw">'
cSoap += WSSoapValue("USERTOKEN", ::cUSERTOKEN, cUSERTOKEN , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("ID_ENT", ::cID_ENT, cID_ENT , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("POPNX", ::oWSPOPNX, oWSPOPNX , "POPSERVERNX", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("ALTCONFIG", ::lALTCONFIG, lALTCONFIG , "boolean", .F. , .F., 0 , NIL, .F.) 
cSoap += "</CFGPOPMAILNX>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://webservices.totvs.com.br/spedcfgnfe.apw/CFGPOPMAILNX",; 
	"DOCUMENT","http://webservices.totvs.com.br/spedcfgnfe.apw",,"1.031217",; 
	"http://172.16.36.181:8013/SPEDCFGNFE.apw")

::Init()
::cCFGPOPMAILNXRESULT :=  WSAdvValue( oXmlRet,"_CFGPOPMAILNXRESPONSE:_CFGPOPMAILNXRESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method CFGREADY of Service WSSPEDCFGNFE

WSMETHOD CFGREADY WSSEND cUSERTOKEN,cID_ENT WSRECEIVE cCFGREADYRESULT WSCLIENT WSSPEDCFGNFE
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<CFGREADY xmlns="http://webservices.totvs.com.br/spedcfgnfe.apw">'
cSoap += WSSoapValue("USERTOKEN", ::cUSERTOKEN, cUSERTOKEN , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("ID_ENT", ::cID_ENT, cID_ENT , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += "</CFGREADY>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://webservices.totvs.com.br/spedcfgnfe.apw/CFGREADY",; 
	"DOCUMENT","http://webservices.totvs.com.br/spedcfgnfe.apw",,"1.031217",; 
	"http://172.16.36.181:8013/SPEDCFGNFE.apw")

::Init()
::cCFGREADYRESULT    :=  WSAdvValue( oXmlRet,"_CFGREADYRESPONSE:_CFGREADYRESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method CFGREADYEX of Service WSSPEDCFGNFE

WSMETHOD CFGREADYEX WSSEND cUSERTOKEN,cID_ENT WSRECEIVE nCFGREADYEXRESULT WSCLIENT WSSPEDCFGNFE
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<CFGREADYEX xmlns="http://webservices.totvs.com.br/spedcfgnfe.apw">'
cSoap += WSSoapValue("USERTOKEN", ::cUSERTOKEN, cUSERTOKEN , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("ID_ENT", ::cID_ENT, cID_ENT , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += "</CFGREADYEX>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://webservices.totvs.com.br/spedcfgnfe.apw/CFGREADYEX",; 
	"DOCUMENT","http://webservices.totvs.com.br/spedcfgnfe.apw",,"1.031217",; 
	"http://172.16.36.181:8013/SPEDCFGNFE.apw")

::Init()
::nCFGREADYEXRESULT  :=  WSAdvValue( oXmlRet,"_CFGREADYEXRESPONSE:_CFGREADYEXRESULT:TEXT","integer",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method CFGSMTPMAIL of Service WSSPEDCFGNFE

WSMETHOD CFGSMTPMAIL WSSEND cUSERTOKEN,cID_ENT,oWSSMTP WSRECEIVE cCFGSMTPMAILRESULT WSCLIENT WSSPEDCFGNFE
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<CFGSMTPMAIL xmlns="http://webservices.totvs.com.br/spedcfgnfe.apw">'
cSoap += WSSoapValue("USERTOKEN", ::cUSERTOKEN, cUSERTOKEN , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("ID_ENT", ::cID_ENT, cID_ENT , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("SMTP", ::oWSSMTP, oWSSMTP , "SMTPSERVER", .T. , .F., 0 , NIL, .F.) 
cSoap += "</CFGSMTPMAIL>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://webservices.totvs.com.br/spedcfgnfe.apw/CFGSMTPMAIL",; 
	"DOCUMENT","http://webservices.totvs.com.br/spedcfgnfe.apw",,"1.031217",; 
	"http://172.16.36.181:8013/SPEDCFGNFE.apw")

::Init()
::cCFGSMTPMAILRESULT :=  WSAdvValue( oXmlRet,"_CFGSMTPMAILRESPONSE:_CFGSMTPMAILRESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method CFGSMTPMAILNX of Service WSSPEDCFGNFE

WSMETHOD CFGSMTPMAILNX WSSEND cUSERTOKEN,cID_ENT,oWSSMTPNX,lALTCONFIG WSRECEIVE cCFGSMTPMAILNXRESULT WSCLIENT WSSPEDCFGNFE
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<CFGSMTPMAILNX xmlns="http://webservices.totvs.com.br/spedcfgnfe.apw">'
cSoap += WSSoapValue("USERTOKEN", ::cUSERTOKEN, cUSERTOKEN , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("ID_ENT", ::cID_ENT, cID_ENT , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("SMTPNX", ::oWSSMTPNX, oWSSMTPNX , "SMTPSERVERNX", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("ALTCONFIG", ::lALTCONFIG, lALTCONFIG , "boolean", .F. , .F., 0 , NIL, .F.) 
cSoap += "</CFGSMTPMAILNX>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://webservices.totvs.com.br/spedcfgnfe.apw/CFGSMTPMAILNX",; 
	"DOCUMENT","http://webservices.totvs.com.br/spedcfgnfe.apw",,"1.031217",; 
	"http://172.16.36.181:8013/SPEDCFGNFE.apw")

::Init()
::cCFGSMTPMAILNXRESULT :=  WSAdvValue( oXmlRet,"_CFGSMTPMAILNXRESPONSE:_CFGSMTPMAILNXRESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method CFGSTATUSCERTIFICATE of Service WSSPEDCFGNFE

WSMETHOD CFGSTATUSCERTIFICATE WSSEND cUSERTOKEN,cID_ENT WSRECEIVE oWSCFGSTATUSCERTIFICATERESULT WSCLIENT WSSPEDCFGNFE
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<CFGSTATUSCERTIFICATE xmlns="http://webservices.totvs.com.br/spedcfgnfe.apw">'
cSoap += WSSoapValue("USERTOKEN", ::cUSERTOKEN, cUSERTOKEN , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("ID_ENT", ::cID_ENT, cID_ENT , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += "</CFGSTATUSCERTIFICATE>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://webservices.totvs.com.br/spedcfgnfe.apw/CFGSTATUSCERTIFICATE",; 
	"DOCUMENT","http://webservices.totvs.com.br/spedcfgnfe.apw",,"1.031217",; 
	"http://172.16.36.181:8013/SPEDCFGNFE.apw")

::Init()
::oWSCFGSTATUSCERTIFICATERESULT:SoapRecv( WSAdvValue( oXmlRet,"_CFGSTATUSCERTIFICATERESPONSE:_CFGSTATUSCERTIFICATERESULT","ARRAYOFDIGITALCERTIFICATE",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method CFGTEMPOESPERA of Service WSSPEDCFGNFE

WSMETHOD CFGTEMPOESPERA WSSEND cUSERTOKEN,cID_ENT,nTEMPOESPERA WSRECEIVE nCFGTEMPOESPERARESULT WSCLIENT WSSPEDCFGNFE
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<CFGTEMPOESPERA xmlns="http://webservices.totvs.com.br/spedcfgnfe.apw">'
cSoap += WSSoapValue("USERTOKEN", ::cUSERTOKEN, cUSERTOKEN , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("ID_ENT", ::cID_ENT, cID_ENT , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("TEMPOESPERA", ::nTEMPOESPERA, nTEMPOESPERA , "integer", .T. , .F., 0 , NIL, .F.) 
cSoap += "</CFGTEMPOESPERA>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://webservices.totvs.com.br/spedcfgnfe.apw/CFGTEMPOESPERA",; 
	"DOCUMENT","http://webservices.totvs.com.br/spedcfgnfe.apw",,"1.031217",; 
	"http://172.16.36.181:8013/SPEDCFGNFE.apw")

::Init()
::nCFGTEMPOESPERARESULT :=  WSAdvValue( oXmlRet,"_CFGTEMPOESPERARESPONSE:_CFGTEMPOESPERARESULT:TEXT","integer",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method CFGTSSVERSAO of Service WSSPEDCFGNFE

WSMETHOD CFGTSSVERSAO WSSEND cUSERTOKEN WSRECEIVE cCFGTSSVERSAORESULT WSCLIENT WSSPEDCFGNFE
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<CFGTSSVERSAO xmlns="http://webservices.totvs.com.br/spedcfgnfe.apw">'
cSoap += WSSoapValue("USERTOKEN", ::cUSERTOKEN, cUSERTOKEN , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += "</CFGTSSVERSAO>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://webservices.totvs.com.br/spedcfgnfe.apw/CFGTSSVERSAO",; 
	"DOCUMENT","http://webservices.totvs.com.br/spedcfgnfe.apw",,"1.031217",; 
	"http://172.16.36.181:8013/SPEDCFGNFE.apw")

::Init()
::cCFGTSSVERSAORESULT :=  WSAdvValue( oXmlRet,"_CFGTSSVERSAORESPONSE:_CFGTSSVERSAORESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method CFGVERSAO of Service WSSPEDCFGNFE

WSMETHOD CFGVERSAO WSSEND cUSERTOKEN,cID_ENT,cVERSAO WSRECEIVE cCFGVERSAORESULT WSCLIENT WSSPEDCFGNFE
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<CFGVERSAO xmlns="http://webservices.totvs.com.br/spedcfgnfe.apw">'
cSoap += WSSoapValue("USERTOKEN", ::cUSERTOKEN, cUSERTOKEN , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("ID_ENT", ::cID_ENT, cID_ENT , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("VERSAO", ::cVERSAO, cVERSAO , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += "</CFGVERSAO>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://webservices.totvs.com.br/spedcfgnfe.apw/CFGVERSAO",; 
	"DOCUMENT","http://webservices.totvs.com.br/spedcfgnfe.apw",,"1.031217",; 
	"http://172.16.36.181:8013/SPEDCFGNFE.apw")

::Init()
::cCFGVERSAORESULT   :=  WSAdvValue( oXmlRet,"_CFGVERSAORESPONSE:_CFGVERSAORESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method CFGVERSAOCTE of Service WSSPEDCFGNFE

WSMETHOD CFGVERSAOCTE WSSEND cUSERTOKEN,cID_ENT,cVERSAO WSRECEIVE cCFGVERSAOCTERESULT WSCLIENT WSSPEDCFGNFE
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<CFGVERSAOCTE xmlns="http://webservices.totvs.com.br/spedcfgnfe.apw">'
cSoap += WSSoapValue("USERTOKEN", ::cUSERTOKEN, cUSERTOKEN , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("ID_ENT", ::cID_ENT, cID_ENT , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("VERSAO", ::cVERSAO, cVERSAO , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += "</CFGVERSAOCTE>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://webservices.totvs.com.br/spedcfgnfe.apw/CFGVERSAOCTE",; 
	"DOCUMENT","http://webservices.totvs.com.br/spedcfgnfe.apw",,"1.031217",; 
	"http://172.16.36.181:8013/SPEDCFGNFE.apw")

::Init()
::cCFGVERSAOCTERESULT :=  WSAdvValue( oXmlRet,"_CFGVERSAOCTERESPONSE:_CFGVERSAOCTERESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method CFGVERSAODPEC of Service WSSPEDCFGNFE

WSMETHOD CFGVERSAODPEC WSSEND cUSERTOKEN,cID_ENT,cVERSAO WSRECEIVE cCFGVERSAODPECRESULT WSCLIENT WSSPEDCFGNFE
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<CFGVERSAODPEC xmlns="http://webservices.totvs.com.br/spedcfgnfe.apw">'
cSoap += WSSoapValue("USERTOKEN", ::cUSERTOKEN, cUSERTOKEN , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("ID_ENT", ::cID_ENT, cID_ENT , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("VERSAO", ::cVERSAO, cVERSAO , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += "</CFGVERSAODPEC>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://webservices.totvs.com.br/spedcfgnfe.apw/CFGVERSAODPEC",; 
	"DOCUMENT","http://webservices.totvs.com.br/spedcfgnfe.apw",,"1.031217",; 
	"http://172.16.36.181:8013/SPEDCFGNFE.apw")

::Init()
::cCFGVERSAODPECRESULT :=  WSAdvValue( oXmlRet,"_CFGVERSAODPECRESPONSE:_CFGVERSAODPECRESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method CFGVERSAONSE of Service WSSPEDCFGNFE

WSMETHOD CFGVERSAONSE WSSEND cUSERTOKEN,cID_ENT,cVERSAO WSRECEIVE cCFGVERSAONSERESULT WSCLIENT WSSPEDCFGNFE
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<CFGVERSAONSE xmlns="http://webservices.totvs.com.br/spedcfgnfe.apw">'
cSoap += WSSoapValue("USERTOKEN", ::cUSERTOKEN, cUSERTOKEN , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("ID_ENT", ::cID_ENT, cID_ENT , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("VERSAO", ::cVERSAO, cVERSAO , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += "</CFGVERSAONSE>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://webservices.totvs.com.br/spedcfgnfe.apw/CFGVERSAONSE",; 
	"DOCUMENT","http://webservices.totvs.com.br/spedcfgnfe.apw",,"1.031217",; 
	"http://172.16.36.181:8013/SPEDCFGNFE.apw")

::Init()
::cCFGVERSAONSERESULT :=  WSAdvValue( oXmlRet,"_CFGVERSAONSERESPONSE:_CFGVERSAONSERESULT:TEXT","string",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method GETDATECONT of Service WSSPEDCFGNFE

WSMETHOD GETDATECONT WSSEND cUSERTOKEN,cID_ENT,dDATEINIC,dDATEFIM WSRECEIVE oWSGETDATECONTRESULT WSCLIENT WSSPEDCFGNFE
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<GETDATECONT xmlns="http://webservices.totvs.com.br/spedcfgnfe.apw">'
cSoap += WSSoapValue("USERTOKEN", ::cUSERTOKEN, cUSERTOKEN , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("ID_ENT", ::cID_ENT, cID_ENT , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("DATEINIC", ::dDATEINIC, dDATEINIC , "date", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("DATEFIM", ::dDATEFIM, dDATEFIM , "date", .T. , .F., 0 , NIL, .F.) 
cSoap += "</GETDATECONT>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://webservices.totvs.com.br/spedcfgnfe.apw/GETDATECONT",; 
	"DOCUMENT","http://webservices.totvs.com.br/spedcfgnfe.apw",,"1.031217",; 
	"http://172.16.36.181:8013/SPEDCFGNFE.apw")

::Init()
::oWSGETDATECONTRESULT:SoapRecv( WSAdvValue( oXmlRet,"_GETDATECONTRESPONSE:_GETDATECONTRESULT","ARRAYOFGETCONT",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method GETPARAMNSE of Service WSSPEDCFGNFE

WSMETHOD GETPARAMNSE WSSEND cUSERTOKEN,cID_ENT WSRECEIVE oWSGETPARAMNSERESULT WSCLIENT WSSPEDCFGNFE
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<GETPARAMNSE xmlns="http://webservices.totvs.com.br/spedcfgnfe.apw">'
cSoap += WSSoapValue("USERTOKEN", ::cUSERTOKEN, cUSERTOKEN , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("ID_ENT", ::cID_ENT, cID_ENT , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += "</GETPARAMNSE>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://webservices.totvs.com.br/spedcfgnfe.apw/GETPARAMNSE",; 
	"DOCUMENT","http://webservices.totvs.com.br/spedcfgnfe.apw",,"1.031217",; 
	"http://172.16.36.181:8013/SPEDCFGNFE.apw")

::Init()
::oWSGETPARAMNSERESULT:SoapRecv( WSAdvValue( oXmlRet,"_GETPARAMNSERESPONSE:_GETPARAMNSERESULT","PARAMNSE",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method GETPOPMAIL of Service WSSPEDCFGNFE

WSMETHOD GETPOPMAIL WSSEND cUSERTOKEN,cID_ENT WSRECEIVE oWSGETPOPMAILRESULT WSCLIENT WSSPEDCFGNFE
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<GETPOPMAIL xmlns="http://webservices.totvs.com.br/spedcfgnfe.apw">'
cSoap += WSSoapValue("USERTOKEN", ::cUSERTOKEN, cUSERTOKEN , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("ID_ENT", ::cID_ENT, cID_ENT , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += "</GETPOPMAIL>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://webservices.totvs.com.br/spedcfgnfe.apw/GETPOPMAIL",; 
	"DOCUMENT","http://webservices.totvs.com.br/spedcfgnfe.apw",,"1.031217",; 
	"http://172.16.36.181:8013/SPEDCFGNFE.apw")

::Init()
::oWSGETPOPMAILRESULT:SoapRecv( WSAdvValue( oXmlRet,"_GETPOPMAILRESPONSE:_GETPOPMAILRESULT","POPSERVER",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method GETSMTPMAIL of Service WSSPEDCFGNFE

WSMETHOD GETSMTPMAIL WSSEND cUSERTOKEN,cID_ENT WSRECEIVE oWSGETSMTPMAILRESULT WSCLIENT WSSPEDCFGNFE
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<GETSMTPMAIL xmlns="http://webservices.totvs.com.br/spedcfgnfe.apw">'
cSoap += WSSoapValue("USERTOKEN", ::cUSERTOKEN, cUSERTOKEN , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("ID_ENT", ::cID_ENT, cID_ENT , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += "</GETSMTPMAIL>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://webservices.totvs.com.br/spedcfgnfe.apw/GETSMTPMAIL",; 
	"DOCUMENT","http://webservices.totvs.com.br/spedcfgnfe.apw",,"1.031217",; 
	"http://172.16.36.181:8013/SPEDCFGNFE.apw")

::Init()
::oWSGETSMTPMAILRESULT:SoapRecv( WSAdvValue( oXmlRet,"_GETSMTPMAILRESPONSE:_GETSMTPMAILRESULT","SMTPSERVER",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method LOTCCE of Service WSSPEDCFGNFE

WSMETHOD LOTCCE WSSEND cUSERTOKEN,cID_ENT WSRECEIVE oWSLOTCCERESULT WSCLIENT WSSPEDCFGNFE
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<LOTCCE xmlns="http://webservices.totvs.com.br/spedcfgnfe.apw">'
cSoap += WSSoapValue("USERTOKEN", ::cUSERTOKEN, cUSERTOKEN , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("ID_ENT", ::cID_ENT, cID_ENT , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += "</LOTCCE>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://webservices.totvs.com.br/spedcfgnfe.apw/LOTCCE",; 
	"DOCUMENT","http://webservices.totvs.com.br/spedcfgnfe.apw",,"1.031217",; 
	"http://172.16.36.181:8013/SPEDCFGNFE.apw")

::Init()
::oWSLOTCCERESULT:SoapRecv( WSAdvValue( oXmlRet,"_LOTCCERESPONSE:_LOTCCERESULT","STRLOTCCE",NIL,NIL,NIL,NIL,NIL,NIL) )

END WSMETHOD

oXmlRet := NIL
Return .T.

// WSDL Method TSSCFGFTP of Service WSSPEDCFGNFE

WSMETHOD TSSCFGFTP WSSEND cUSERTOKEN,lFTPENABLE WSRECEIVE lTSSCFGFTPRESULT WSCLIENT WSSPEDCFGNFE
Local cSoap := "" , oXmlRet

BEGIN WSMETHOD

cSoap += '<TSSCFGFTP xmlns="http://webservices.totvs.com.br/spedcfgnfe.apw">'
cSoap += WSSoapValue("USERTOKEN", ::cUSERTOKEN, cUSERTOKEN , "string", .T. , .F., 0 , NIL, .F.) 
cSoap += WSSoapValue("FTPENABLE", ::lFTPENABLE, lFTPENABLE , "boolean", .F. , .F., 0 , NIL, .F.) 
cSoap += "</TSSCFGFTP>"

oXmlRet := SvcSoapCall(	Self,cSoap,; 
	"http://webservices.totvs.com.br/spedcfgnfe.apw/TSSCFGFTP",; 
	"DOCUMENT","http://webservices.totvs.com.br/spedcfgnfe.apw",,"1.031217",; 
	"http://172.16.36.181:8013/SPEDCFGNFE.apw")

::Init()
::lTSSCFGFTPRESULT   :=  WSAdvValue( oXmlRet,"_TSSCFGFTPRESPONSE:_TSSCFGFTPRESULT:TEXT","boolean",NIL,NIL,NIL,NIL,NIL,NIL) 

END WSMETHOD

oXmlRet := NIL
Return .T.


// WSDL Data Structure STRUCTCFGCCE

WSSTRUCT SPEDCFGNFE_STRUCTCFGCCE
	WSDATA   cAMBIENTE                 AS string OPTIONAL
	WSDATA   cHORARIOCCE               AS string OPTIONAL
	WSDATA   cHORAVERAOCCE             AS string OPTIONAL
	WSDATA   nSEQLOTECCE               AS integer OPTIONAL
	WSDATA   cVERCCE                   AS string OPTIONAL
	WSDATA   cVERCCEEVEN               AS string OPTIONAL
	WSDATA   cVERCCELAYEVEN            AS string OPTIONAL
	WSDATA   cVERCCELAYOUT             AS string OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT SPEDCFGNFE_STRUCTCFGCCE
	::Init()
Return Self

WSMETHOD INIT WSCLIENT SPEDCFGNFE_STRUCTCFGCCE
Return

WSMETHOD CLONE WSCLIENT SPEDCFGNFE_STRUCTCFGCCE
	Local oClone := SPEDCFGNFE_STRUCTCFGCCE():NEW()
	oClone:cAMBIENTE            := ::cAMBIENTE
	oClone:cHORARIOCCE          := ::cHORARIOCCE
	oClone:cHORAVERAOCCE        := ::cHORAVERAOCCE
	oClone:nSEQLOTECCE          := ::nSEQLOTECCE
	oClone:cVERCCE              := ::cVERCCE
	oClone:cVERCCEEVEN          := ::cVERCCEEVEN
	oClone:cVERCCELAYEVEN       := ::cVERCCELAYEVEN
	oClone:cVERCCELAYOUT        := ::cVERCCELAYOUT
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT SPEDCFGNFE_STRUCTCFGCCE
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cAMBIENTE          :=  WSAdvValue( oResponse,"_AMBIENTE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cHORARIOCCE        :=  WSAdvValue( oResponse,"_HORARIOCCE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cHORAVERAOCCE      :=  WSAdvValue( oResponse,"_HORAVERAOCCE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::nSEQLOTECCE        :=  WSAdvValue( oResponse,"_SEQLOTECCE","integer",NIL,NIL,NIL,"N",NIL,NIL) 
	::cVERCCE            :=  WSAdvValue( oResponse,"_VERCCE","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cVERCCEEVEN        :=  WSAdvValue( oResponse,"_VERCCEEVEN","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cVERCCELAYEVEN     :=  WSAdvValue( oResponse,"_VERCCELAYEVEN","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cVERCCELAYOUT      :=  WSAdvValue( oResponse,"_VERCCELAYOUT","string",NIL,NIL,NIL,"S",NIL,NIL) 
Return

// WSDL Data Structure MODALIDGRV

WSSTRUCT SPEDCFGNFE_MODALIDGRV
	WSDATA   cCODCONT                  AS string
	WSDATA   cMSG                      AS string
	WSDATA   cVALOR                    AS string
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT SPEDCFGNFE_MODALIDGRV
	::Init()
Return Self

WSMETHOD INIT WSCLIENT SPEDCFGNFE_MODALIDGRV
Return

WSMETHOD CLONE WSCLIENT SPEDCFGNFE_MODALIDGRV
	Local oClone := SPEDCFGNFE_MODALIDGRV():NEW()
	oClone:cCODCONT             := ::cCODCONT
	oClone:cMSG                 := ::cMSG
	oClone:cVALOR               := ::cVALOR
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT SPEDCFGNFE_MODALIDGRV
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cCODCONT           :=  WSAdvValue( oResponse,"_CODCONT","string",NIL,"Property cCODCONT as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cMSG               :=  WSAdvValue( oResponse,"_MSG","string",NIL,"Property cMSG as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cVALOR             :=  WSAdvValue( oResponse,"_VALOR","string",NIL,"Property cVALOR as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
Return

// WSDL Data Structure PARAMNSE

WSSTRUCT SPEDCFGNFE_PARAMNSE
	WSDATA   cINCCULT                  AS string
	WSDATA   cREGTRIB                  AS string
	WSDATA   cSIMPNAC                  AS string
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT SPEDCFGNFE_PARAMNSE
	::Init()
Return Self

WSMETHOD INIT WSCLIENT SPEDCFGNFE_PARAMNSE
Return

WSMETHOD CLONE WSCLIENT SPEDCFGNFE_PARAMNSE
	Local oClone := SPEDCFGNFE_PARAMNSE():NEW()
	oClone:cINCCULT             := ::cINCCULT
	oClone:cREGTRIB             := ::cREGTRIB
	oClone:cSIMPNAC             := ::cSIMPNAC
Return oClone

WSMETHOD SOAPSEND WSCLIENT SPEDCFGNFE_PARAMNSE
	Local cSoap := ""
	cSoap += WSSoapValue("INCCULT", ::cINCCULT, ::cINCCULT , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("REGTRIB", ::cREGTRIB, ::cREGTRIB , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("SIMPNAC", ::cSIMPNAC, ::cSIMPNAC , "string", .T. , .F., 0 , NIL, .F.) 
Return cSoap

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT SPEDCFGNFE_PARAMNSE
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cINCCULT           :=  WSAdvValue( oResponse,"_INCCULT","string",NIL,"Property cINCCULT as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cREGTRIB           :=  WSAdvValue( oResponse,"_REGTRIB","string",NIL,"Property cREGTRIB as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cSIMPNAC           :=  WSAdvValue( oResponse,"_SIMPNAC","string",NIL,"Property cSIMPNAC as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
Return

// WSDL Data Structure POPSERVER

WSSTRUCT SPEDCFGNFE_POPSERVER
	WSDATA   cLOGINACCOUNT             AS string
	WSDATA   cMAILPASSWORD             AS base64Binary
	WSDATA   cMAILSERVER               AS string
	WSDATA   lSSL                      AS boolean OPTIONAL
	WSDATA   lTLS                      AS boolean OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT SPEDCFGNFE_POPSERVER
	::Init()
Return Self

WSMETHOD INIT WSCLIENT SPEDCFGNFE_POPSERVER
Return

WSMETHOD CLONE WSCLIENT SPEDCFGNFE_POPSERVER
	Local oClone := SPEDCFGNFE_POPSERVER():NEW()
	oClone:cLOGINACCOUNT        := ::cLOGINACCOUNT
	oClone:cMAILPASSWORD        := ::cMAILPASSWORD
	oClone:cMAILSERVER          := ::cMAILSERVER
	oClone:lSSL                 := ::lSSL
	oClone:lTLS                 := ::lTLS
Return oClone

WSMETHOD SOAPSEND WSCLIENT SPEDCFGNFE_POPSERVER
	Local cSoap := ""
	cSoap += WSSoapValue("LOGINACCOUNT", ::cLOGINACCOUNT, ::cLOGINACCOUNT , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("MAILPASSWORD", ::cMAILPASSWORD, ::cMAILPASSWORD , "base64Binary", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("MAILSERVER", ::cMAILSERVER, ::cMAILSERVER , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("SSL", ::lSSL, ::lSSL , "boolean", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("TLS", ::lTLS, ::lTLS , "boolean", .F. , .F., 0 , NIL, .F.) 
Return cSoap

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT SPEDCFGNFE_POPSERVER
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cLOGINACCOUNT      :=  WSAdvValue( oResponse,"_LOGINACCOUNT","string",NIL,"Property cLOGINACCOUNT as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cMAILPASSWORD      :=  WSAdvValue( oResponse,"_MAILPASSWORD","base64Binary",NIL,"Property cMAILPASSWORD as s:base64Binary on SOAP Response not found.",NIL,"SB",NIL,NIL) 
	::cMAILSERVER        :=  WSAdvValue( oResponse,"_MAILSERVER","string",NIL,"Property cMAILSERVER as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::lSSL               :=  WSAdvValue( oResponse,"_SSL","boolean",NIL,NIL,NIL,"L",NIL,NIL) 
	::lTLS               :=  WSAdvValue( oResponse,"_TLS","boolean",NIL,NIL,NIL,"L",NIL,NIL) 
Return

// WSDL Data Structure POPSERVERNX

WSSTRUCT SPEDCFGNFE_POPSERVERNX
	WSDATA   cLOGINACCOUNT             AS string OPTIONAL
	WSDATA   cMAILPASSWORD             AS base64Binary OPTIONAL
	WSDATA   cMAILSERVER               AS string OPTIONAL
	WSDATA   lSSL                      AS boolean OPTIONAL
	WSDATA   lTLS                      AS boolean OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT SPEDCFGNFE_POPSERVERNX
	::Init()
Return Self

WSMETHOD INIT WSCLIENT SPEDCFGNFE_POPSERVERNX
Return

WSMETHOD CLONE WSCLIENT SPEDCFGNFE_POPSERVERNX
	Local oClone := SPEDCFGNFE_POPSERVERNX():NEW()
	oClone:cLOGINACCOUNT        := ::cLOGINACCOUNT
	oClone:cMAILPASSWORD        := ::cMAILPASSWORD
	oClone:cMAILSERVER          := ::cMAILSERVER
	oClone:lSSL                 := ::lSSL
	oClone:lTLS                 := ::lTLS
Return oClone

WSMETHOD SOAPSEND WSCLIENT SPEDCFGNFE_POPSERVERNX
	Local cSoap := ""
	cSoap += WSSoapValue("LOGINACCOUNT", ::cLOGINACCOUNT, ::cLOGINACCOUNT , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("MAILPASSWORD", ::cMAILPASSWORD, ::cMAILPASSWORD , "base64Binary", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("MAILSERVER", ::cMAILSERVER, ::cMAILSERVER , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("SSL", ::lSSL, ::lSSL , "boolean", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("TLS", ::lTLS, ::lTLS , "boolean", .F. , .F., 0 , NIL, .F.) 
Return cSoap

// WSDL Data Structure SMTPSERVER

WSSTRUCT SPEDCFGNFE_SMTPSERVER
	WSDATA   lAUTHENTICATIONREQUERED   AS boolean OPTIONAL
	WSDATA   cLOGINACCOUNT             AS string OPTIONAL
	WSDATA   cMAILACCOUNT              AS string
	WSDATA   cMAILADMIN                AS string OPTIONAL
	WSDATA   cMAILPASSWORD             AS base64Binary
	WSDATA   cMAILSERVER               AS string
	WSDATA   lSSL                      AS boolean OPTIONAL
	WSDATA   lTLS                      AS boolean OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT SPEDCFGNFE_SMTPSERVER
	::Init()
Return Self

WSMETHOD INIT WSCLIENT SPEDCFGNFE_SMTPSERVER
Return

WSMETHOD CLONE WSCLIENT SPEDCFGNFE_SMTPSERVER
	Local oClone := SPEDCFGNFE_SMTPSERVER():NEW()
	oClone:lAUTHENTICATIONREQUERED := ::lAUTHENTICATIONREQUERED
	oClone:cLOGINACCOUNT        := ::cLOGINACCOUNT
	oClone:cMAILACCOUNT         := ::cMAILACCOUNT
	oClone:cMAILADMIN           := ::cMAILADMIN
	oClone:cMAILPASSWORD        := ::cMAILPASSWORD
	oClone:cMAILSERVER          := ::cMAILSERVER
	oClone:lSSL                 := ::lSSL
	oClone:lTLS                 := ::lTLS
Return oClone

WSMETHOD SOAPSEND WSCLIENT SPEDCFGNFE_SMTPSERVER
	Local cSoap := ""
	cSoap += WSSoapValue("AUTHENTICATIONREQUERED", ::lAUTHENTICATIONREQUERED, ::lAUTHENTICATIONREQUERED , "boolean", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("LOGINACCOUNT", ::cLOGINACCOUNT, ::cLOGINACCOUNT , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("MAILACCOUNT", ::cMAILACCOUNT, ::cMAILACCOUNT , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("MAILADMIN", ::cMAILADMIN, ::cMAILADMIN , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("MAILPASSWORD", ::cMAILPASSWORD, ::cMAILPASSWORD , "base64Binary", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("MAILSERVER", ::cMAILSERVER, ::cMAILSERVER , "string", .T. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("SSL", ::lSSL, ::lSSL , "boolean", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("TLS", ::lTLS, ::lTLS , "boolean", .F. , .F., 0 , NIL, .F.) 
Return cSoap

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT SPEDCFGNFE_SMTPSERVER
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::lAUTHENTICATIONREQUERED :=  WSAdvValue( oResponse,"_AUTHENTICATIONREQUERED","boolean",NIL,NIL,NIL,"L",NIL,NIL) 
	::cLOGINACCOUNT      :=  WSAdvValue( oResponse,"_LOGINACCOUNT","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cMAILACCOUNT       :=  WSAdvValue( oResponse,"_MAILACCOUNT","string",NIL,"Property cMAILACCOUNT as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cMAILADMIN         :=  WSAdvValue( oResponse,"_MAILADMIN","string",NIL,NIL,NIL,"S",NIL,NIL) 
	::cMAILPASSWORD      :=  WSAdvValue( oResponse,"_MAILPASSWORD","base64Binary",NIL,"Property cMAILPASSWORD as s:base64Binary on SOAP Response not found.",NIL,"SB",NIL,NIL) 
	::cMAILSERVER        :=  WSAdvValue( oResponse,"_MAILSERVER","string",NIL,"Property cMAILSERVER as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::lSSL               :=  WSAdvValue( oResponse,"_SSL","boolean",NIL,NIL,NIL,"L",NIL,NIL) 
	::lTLS               :=  WSAdvValue( oResponse,"_TLS","boolean",NIL,NIL,NIL,"L",NIL,NIL) 
Return

// WSDL Data Structure SMTPSERVERNX

WSSTRUCT SPEDCFGNFE_SMTPSERVERNX
	WSDATA   lAUTHENTICATIONREQUERED   AS boolean OPTIONAL
	WSDATA   cLOGINACCOUNT             AS string OPTIONAL
	WSDATA   cMAILACCOUNT              AS string OPTIONAL
	WSDATA   cMAILADMIN                AS string OPTIONAL
	WSDATA   cMAILPASSWORD             AS base64Binary OPTIONAL
	WSDATA   cMAILSERVER               AS string OPTIONAL
	WSDATA   lSSL                      AS boolean OPTIONAL
	WSDATA   lTLS                      AS boolean OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT SPEDCFGNFE_SMTPSERVERNX
	::Init()
Return Self

WSMETHOD INIT WSCLIENT SPEDCFGNFE_SMTPSERVERNX
Return

WSMETHOD CLONE WSCLIENT SPEDCFGNFE_SMTPSERVERNX
	Local oClone := SPEDCFGNFE_SMTPSERVERNX():NEW()
	oClone:lAUTHENTICATIONREQUERED := ::lAUTHENTICATIONREQUERED
	oClone:cLOGINACCOUNT        := ::cLOGINACCOUNT
	oClone:cMAILACCOUNT         := ::cMAILACCOUNT
	oClone:cMAILADMIN           := ::cMAILADMIN
	oClone:cMAILPASSWORD        := ::cMAILPASSWORD
	oClone:cMAILSERVER          := ::cMAILSERVER
	oClone:lSSL                 := ::lSSL
	oClone:lTLS                 := ::lTLS
Return oClone

WSMETHOD SOAPSEND WSCLIENT SPEDCFGNFE_SMTPSERVERNX
	Local cSoap := ""
	cSoap += WSSoapValue("AUTHENTICATIONREQUERED", ::lAUTHENTICATIONREQUERED, ::lAUTHENTICATIONREQUERED , "boolean", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("LOGINACCOUNT", ::cLOGINACCOUNT, ::cLOGINACCOUNT , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("MAILACCOUNT", ::cMAILACCOUNT, ::cMAILACCOUNT , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("MAILADMIN", ::cMAILADMIN, ::cMAILADMIN , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("MAILPASSWORD", ::cMAILPASSWORD, ::cMAILPASSWORD , "base64Binary", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("MAILSERVER", ::cMAILSERVER, ::cMAILSERVER , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("SSL", ::lSSL, ::lSSL , "boolean", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("TLS", ::lTLS, ::lTLS , "boolean", .F. , .F., 0 , NIL, .F.) 
Return cSoap

// WSDL Data Structure ARRAYOFDIGITALCERTIFICATE

WSSTRUCT SPEDCFGNFE_ARRAYOFDIGITALCERTIFICATE
	WSDATA   oWSDIGITALCERTIFICATE     AS SPEDCFGNFE_DIGITALCERTIFICATE OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT SPEDCFGNFE_ARRAYOFDIGITALCERTIFICATE
	::Init()
Return Self

WSMETHOD INIT WSCLIENT SPEDCFGNFE_ARRAYOFDIGITALCERTIFICATE
	::oWSDIGITALCERTIFICATE := {} // Array Of  SPEDCFGNFE_DIGITALCERTIFICATE():New()
Return

WSMETHOD CLONE WSCLIENT SPEDCFGNFE_ARRAYOFDIGITALCERTIFICATE
	Local oClone := SPEDCFGNFE_ARRAYOFDIGITALCERTIFICATE():NEW()
	oClone:oWSDIGITALCERTIFICATE := NIL
	If ::oWSDIGITALCERTIFICATE <> NIL 
		oClone:oWSDIGITALCERTIFICATE := {}
		aEval( ::oWSDIGITALCERTIFICATE , { |x| aadd( oClone:oWSDIGITALCERTIFICATE , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT SPEDCFGNFE_ARRAYOFDIGITALCERTIFICATE
	Local nRElem1, oNodes1, nTElem1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNodes1 :=  WSAdvValue( oResponse,"_DIGITALCERTIFICATE","DIGITALCERTIFICATE",{},NIL,.T.,"O",NIL,NIL) 
	nTElem1 := len(oNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( oNodes1[nRElem1] )
			aadd(::oWSDIGITALCERTIFICATE , SPEDCFGNFE_DIGITALCERTIFICATE():New() )
			::oWSDIGITALCERTIFICATE[len(::oWSDIGITALCERTIFICATE)]:SoapRecv(oNodes1[nRElem1])
		Endif
	Next
Return

// WSDL Data Structure ARRAYOFGETCONT

WSSTRUCT SPEDCFGNFE_ARRAYOFGETCONT
	WSDATA   oWSGETCONT                AS SPEDCFGNFE_GETCONT OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT SPEDCFGNFE_ARRAYOFGETCONT
	::Init()
Return Self

WSMETHOD INIT WSCLIENT SPEDCFGNFE_ARRAYOFGETCONT
	::oWSGETCONT           := {} // Array Of  SPEDCFGNFE_GETCONT():New()
Return

WSMETHOD CLONE WSCLIENT SPEDCFGNFE_ARRAYOFGETCONT
	Local oClone := SPEDCFGNFE_ARRAYOFGETCONT():NEW()
	oClone:oWSGETCONT := NIL
	If ::oWSGETCONT <> NIL 
		oClone:oWSGETCONT := {}
		aEval( ::oWSGETCONT , { |x| aadd( oClone:oWSGETCONT , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT SPEDCFGNFE_ARRAYOFGETCONT
	Local nRElem1, oNodes1, nTElem1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNodes1 :=  WSAdvValue( oResponse,"_GETCONT","GETCONT",{},NIL,.T.,"O",NIL,NIL) 
	nTElem1 := len(oNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( oNodes1[nRElem1] )
			aadd(::oWSGETCONT , SPEDCFGNFE_GETCONT():New() )
			::oWSGETCONT[len(::oWSGETCONT)]:SoapRecv(oNodes1[nRElem1])
		Endif
	Next
Return

// WSDL Data Structure STRLOTCCE

WSSTRUCT SPEDCFGNFE_STRLOTCCE
	WSDATA   nSEQLOTCCE                AS integer
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT SPEDCFGNFE_STRLOTCCE
	::Init()
Return Self

WSMETHOD INIT WSCLIENT SPEDCFGNFE_STRLOTCCE
Return

WSMETHOD CLONE WSCLIENT SPEDCFGNFE_STRLOTCCE
	Local oClone := SPEDCFGNFE_STRLOTCCE():NEW()
	oClone:nSEQLOTCCE           := ::nSEQLOTCCE
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT SPEDCFGNFE_STRLOTCCE
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::nSEQLOTCCE         :=  WSAdvValue( oResponse,"_SEQLOTCCE","integer",NIL,"Property nSEQLOTCCE as s:integer on SOAP Response not found.",NIL,"N",NIL,NIL) 
Return

// WSDL Data Structure DIGITALCERTIFICATE

WSSTRUCT SPEDCFGNFE_DIGITALCERTIFICATE
	WSDATA   nCERTIFICATETYPE          AS integer
	WSDATA   cISSUER                   AS base64Binary
	WSDATA   cSUBJECT                  AS string
	WSDATA   dVALIDFROM                AS date
	WSDATA   dVALIDTO                  AS date
	WSDATA   cVERSION                  AS string
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT SPEDCFGNFE_DIGITALCERTIFICATE
	::Init()
Return Self

WSMETHOD INIT WSCLIENT SPEDCFGNFE_DIGITALCERTIFICATE
Return

WSMETHOD CLONE WSCLIENT SPEDCFGNFE_DIGITALCERTIFICATE
	Local oClone := SPEDCFGNFE_DIGITALCERTIFICATE():NEW()
	oClone:nCERTIFICATETYPE     := ::nCERTIFICATETYPE
	oClone:cISSUER              := ::cISSUER
	oClone:cSUBJECT             := ::cSUBJECT
	oClone:dVALIDFROM           := ::dVALIDFROM
	oClone:dVALIDTO             := ::dVALIDTO
	oClone:cVERSION             := ::cVERSION
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT SPEDCFGNFE_DIGITALCERTIFICATE
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::nCERTIFICATETYPE   :=  WSAdvValue( oResponse,"_CERTIFICATETYPE","integer",NIL,"Property nCERTIFICATETYPE as s:integer on SOAP Response not found.",NIL,"N",NIL,NIL) 
	::cISSUER            :=  WSAdvValue( oResponse,"_ISSUER","base64Binary",NIL,"Property cISSUER as s:base64Binary on SOAP Response not found.",NIL,"SB",NIL,NIL) 
	::cSUBJECT           :=  WSAdvValue( oResponse,"_SUBJECT","string",NIL,"Property cSUBJECT as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::dVALIDFROM         :=  WSAdvValue( oResponse,"_VALIDFROM","date",NIL,"Property dVALIDFROM as s:date on SOAP Response not found.",NIL,"D",NIL,NIL) 
	::dVALIDTO           :=  WSAdvValue( oResponse,"_VALIDTO","date",NIL,"Property dVALIDTO as s:date on SOAP Response not found.",NIL,"D",NIL,NIL) 
	::cVERSION           :=  WSAdvValue( oResponse,"_VERSION","string",NIL,"Property cVERSION as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
Return

// WSDL Data Structure GETCONT

WSSTRUCT SPEDCFGNFE_GETCONT
	WSDATA   cCODCONT                  AS string
	WSDATA   dDATEFIM                  AS date
	WSDATA   dDATEINIC                 AS date
	WSDATA   cTIMEFIM                  AS string
	WSDATA   cTIMEINIC                 AS string
	WSDATA   cXMOTIVO                  AS string
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT SPEDCFGNFE_GETCONT
	::Init()
Return Self

WSMETHOD INIT WSCLIENT SPEDCFGNFE_GETCONT
Return

WSMETHOD CLONE WSCLIENT SPEDCFGNFE_GETCONT
	Local oClone := SPEDCFGNFE_GETCONT():NEW()
	oClone:cCODCONT             := ::cCODCONT
	oClone:dDATEFIM             := ::dDATEFIM
	oClone:dDATEINIC            := ::dDATEINIC
	oClone:cTIMEFIM             := ::cTIMEFIM
	oClone:cTIMEINIC            := ::cTIMEINIC
	oClone:cXMOTIVO             := ::cXMOTIVO
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT SPEDCFGNFE_GETCONT
	::Init()
	If oResponse = NIL ; Return ; Endif 
	::cCODCONT           :=  WSAdvValue( oResponse,"_CODCONT","string",NIL,"Property cCODCONT as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::dDATEFIM           :=  WSAdvValue( oResponse,"_DATEFIM","date",NIL,"Property dDATEFIM as s:date on SOAP Response not found.",NIL,"D",NIL,NIL) 
	::dDATEINIC          :=  WSAdvValue( oResponse,"_DATEINIC","date",NIL,"Property dDATEINIC as s:date on SOAP Response not found.",NIL,"D",NIL,NIL) 
	::cTIMEFIM           :=  WSAdvValue( oResponse,"_TIMEFIM","string",NIL,"Property cTIMEFIM as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cTIMEINIC          :=  WSAdvValue( oResponse,"_TIMEINIC","string",NIL,"Property cTIMEINIC as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
	::cXMOTIVO           :=  WSAdvValue( oResponse,"_XMOTIVO","string",NIL,"Property cXMOTIVO as s:string on SOAP Response not found.",NIL,"S",NIL,NIL) 
Return


