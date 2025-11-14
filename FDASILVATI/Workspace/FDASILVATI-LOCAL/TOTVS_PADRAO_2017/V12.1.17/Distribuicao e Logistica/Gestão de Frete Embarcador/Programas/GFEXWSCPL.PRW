#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"
 
#DEFINE VARIAVEIS_TAM  10
#DEFINE VAR_VALORFIXO  1
#DEFINE VAR_FRETEPESO  2
#DEFINE VAR_FRETEVALOR 3
#DEFINE VAR_SUBTOTFRET 4
#DEFINE VAR_VALORMIN   5
#DEFINE VAR_FRACAO     6
#DEFINE VAR_VOLUME     7
#DEFINE VAR_QTDEITENS  8
#DEFINE VAR_QTDEENTRG  9
#DEFINE VAR_DISTANCIA  10

#DEFINE PERCIMPOS_TAM  7
#DEFINE PER_TIPORIGEM  1
#DEFINE PER_CONTORIG   2
#DEFINE PER_TIPODESTI  3
#DEFINE PER_CONTDEST   4
#DEFINE PER_ADDISS     5
#DEFINE PER_ADDICMS    6
#DEFINE PER_TRANSPOR   7

#DEFINE DS_LOCALPADRAO "|Padrão"

User Function _QFRRMJK ; Return  // "dummy" function - Internal Use 

/* -------------------------------------------------------------------------------
WSDL Service WSFreightRuleAcquisitionService
------------------------------------------------------------------------------- */

WSCLIENT WSFreightRuleAcquisitionService

	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD RESET
	WSMETHOD CLONE
	WSMETHOD Envia
	WSMETHOD AddGrupo
	WSMETHOD NovoGrupoFrete
	WSMETHOD NovoItem
	WSMETHOD VerificaLimite
	WSMETHOD ConverteData

	WSDATA   _URL                      AS String
	WSDATA   _HEADOUT                  AS Array of String
	WSDATA   _COOKIES                  AS Array of String
	WSDATA   oWSfreightRuleGroups      AS FreightRuleAcquisitionService_ArrayOfFreightRuleGroup
	WSDATA   oWSresult                 AS FreightRuleAcquisitionService_resultList
	WSDATA	  oXMLRESULT					AS OBJECT
	WSDATA	  cEnderecoWs					AS String
	WSDATA	  cXmlEnviado					AS String
	WSDATA   lLimiteVerificado			AS BOOLEAN
	WSDATA   nLimite						AS INTEGER
	WSDATA	  lLiberado					AS BOOLEAN
	WSDATA   nQtdItens					AS INTEGER
	
ENDWSCLIENT

WSMETHOD NEW WSCLIENT WSFreightRuleAcquisitionService
::Init()
If !FindFunction("XMLCHILDEX")
	UserException("O Código-Fonte Client atual requer os executáveis do Protheus Build [7.00.131227A-20150107] ou superior. Atualize o Protheus ou gere o Código-Fonte novamente utilizando o Build atual.")
EndIf
Return Self

WSMETHOD INIT WSCLIENT WSFreightRuleAcquisitionService
	::oWSfreightRuleGroups := FreightRuleAcquisitionService_ARRAYOFFREIGHTRULEGROUP():New()
	::oWSresult          := FreightRuleAcquisitionService_RESULTLIST():New()
	::cXmlEnviado := ""
	::lLimiteVerificado := .F.
	::lLiberado := .T.
	::nLimite := 500
	::nQtdItens := 0
Return

WSMETHOD RESET WSCLIENT WSFreightRuleAcquisitionService
	::oWSfreightRuleGroups := NIL 
	::oWSresult          := NIL 
	::Init()
Return

WSMETHOD CLONE WSCLIENT WSFreightRuleAcquisitionService
Local oClone := WSFreightRuleAcquisitionService():New()
	oClone:_URL          := ::_URL 
	oClone:oWSfreightRuleGroups :=  IIF(::oWSfreightRuleGroups = NIL , NIL ,::oWSfreightRuleGroups:Clone() )
	oClone:oWSresult     :=  IIF(::oWSresult = NIL , NIL ,::oWSresult:Clone() )
Return oClone

WSMETHOD AddGrupo WSSEND oGrupo WSCLIENT WSFreightRuleAcquisitionService
	aAdd(::oWSfreightRuleGroups:oWSfreightRuleGroup,oGrupo)
Return

WSMETHOD NovoGrupoFrete WSCLIENT WSFreightRuleAcquisitionService
	
	Local oObj := FreightRuleAcquisitionService_freightRuleGroup():New()
	oObj:cregionSourceId := SuperGetMv("MV_CPLREG",.T.,"")
	
Return oObj

WSMETHOD NovoItem WSSEND cAliasTab WSCLIENT WSFreightRuleAcquisitionService
	//Padrões novo item
	Local oObj := FreightRuleAcquisitionService_freightRule():NEW()
	oObj:cshipperSourceId := SuperGetMv("MV_CPLEMB",.T.,"")
	oObj:cAliasTab := cAliasTab
	::nQtdItens++
Return oObj

WSMETHOD VerificaLimite WSCLIENT WSFreightRuleAcquisitionService

	If !::lLimiteVerificado .And. ::nQtdItens > ::nLimite 
		
		If !IsBlind()
			::lLiberado := MsgYesNo("O limite estimado de envio de registros das regras de frete foi atingido." + CRLF +;
										"Dependendo do tamanho total da mensagem, não será possível enviar a tabela ao Cockpit Logístico." + CRLF +;
										"Continuar?")
		Else
			::lLiberado := .T.
		EndIf
	Else
		::lLiberado := .T.
	EndIf

	::lLimiteVerificado := .T.
	
Return (::lLimiteVerificado == .T. .And. ::lLiberado == .T.)

WSMETHOD ConverteData WSSEND xData,cTempo WSCLIENT WSFreightRuleAcquisitionService
	Local cData := ""
	
	If !Empty(xData)
		
		If Empty(cTempo)
			cTempo := "00:00:00"
		EndIf
	
		If VALTYPE(xData) == "D"
			xData := DTOS(xData)
		EndIf
	
		cData := SubStr(xData,1,4) + '-' + SubStr(xData,5,2) + '-' + SubStr(xData,7,2) + "T" + cTempo
		
	EndIf
Return cData


// WSDL Method Envia of Service WSFreightRuleAcquisitionService

WSMETHOD Envia WSSEND oWSfreightRuleGroups WSRECEIVE oWSresult WSCLIENT WSFreightRuleAcquisitionService
Local cSoap := "" , oXmlRet, cSoapPE

BEGIN WSMETHOD

If ::VerificaLimite()

	cSoap += '<replaceFreightRules xmlns="http://www.neolog.com.br/cpl/acquisition/freightRule/">'
	cSoap += WSSoapValue("freightRuleGroups", ::oWSfreightRuleGroups, oWSfreightRuleGroups , "ArrayOfFreightRuleGroup", .T. , .F., 0 , NIL, .F.) 
	cSoap += "</replaceFreightRules>"
	
	::_URL := ::cEnderecoWs
	
	If ExistBlock("GFEXWSCPL1")
		cSoapPE := ExecBlock('GFEXWSCPL1',.F.,.F.,{cSoap})
	EndIf
	
	If !Empty(cSoapPE)
		cSoap := cSoapPE
	EndIf
	
	oXmlRet := SvcSoapCall(	Self,cSoap,; 
		"",; 
		"DOCUMENT","http://www.neolog.com.br/cpl/acquisition/freightRule/",,,; 
		::_URL)
	
	::Init()
	::oXMLRESULT := oXmlRet
	::cXmlEnviado := cSoap
	::oWSresult:SoapRecv( WSAdvValue( oXmlRet,"_REPLACEFREIGHTRULESRESPONSE:_RESULT","resultList",NIL,NIL,NIL,NIL,NIL,"xsd") )
EndIf

END WSMETHOD

oXmlRet := NIL
Return .T.


// WSDL Data Structure ArrayOfFreightRuleGroup

WSSTRUCT FreightRuleAcquisitionService_ArrayOfFreightRuleGroup
	WSDATA   oWSfreightRuleGroup       AS FreightRuleAcquisitionService_freightRuleGroup OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT FreightRuleAcquisitionService_ArrayOfFreightRuleGroup
	::Init()
Return Self

WSMETHOD INIT WSCLIENT FreightRuleAcquisitionService_ArrayOfFreightRuleGroup
	::oWSfreightRuleGroup  := {} // Array Of  FreightRuleAcquisitionService_FREIGHTRULEGROUP():New()
Return

WSMETHOD CLONE WSCLIENT FreightRuleAcquisitionService_ArrayOfFreightRuleGroup
	Local oClone := FreightRuleAcquisitionService_ArrayOfFreightRuleGroup():NEW()
	oClone:oWSfreightRuleGroup := NIL
	If ::oWSfreightRuleGroup <> NIL 
		oClone:oWSfreightRuleGroup := {}
		aEval( ::oWSfreightRuleGroup , { |x| aadd( oClone:oWSfreightRuleGroup , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPSEND WSCLIENT FreightRuleAcquisitionService_ArrayOfFreightRuleGroup
	Local cSoap := ""
	Private nX := 1
	aEval( ::oWSfreightRuleGroup , {|x| cSoap := cSoap  +  WSSoapValue("freightRuleGroup", x , x , "freightRuleGroup", .F. , .F., 0 , NIL, .F.)  } ) 
Return cSoap

// WSDL Data Structure resultList

WSSTRUCT FreightRuleAcquisitionService_resultList
	WSDATA   oWSresults                AS FreightRuleAcquisitionService_ArrayOfResult OPTIONAL
	WSDATA   lsuccess                  AS boolean OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT FreightRuleAcquisitionService_resultList
	::Init()
Return Self

WSMETHOD INIT WSCLIENT FreightRuleAcquisitionService_resultList
Return

WSMETHOD CLONE WSCLIENT FreightRuleAcquisitionService_resultList
	Local oClone := FreightRuleAcquisitionService_resultList():NEW()
	oClone:oWSresults           := IIF(::oWSresults = NIL , NIL , ::oWSresults:Clone() )
	oClone:lsuccess             := ::lsuccess
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT FreightRuleAcquisitionService_resultList
	Local oNode1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNode1 :=  WSAdvValue( oResponse,"_RESULTS","ArrayOfResult",NIL,NIL,NIL,"O",NIL,"xsd") 
	If oNode1 != NIL
		::oWSresults := FreightRuleAcquisitionService_ArrayOfResult():New()
		::oWSresults:SoapRecv(oNode1)
	EndIf
	::lsuccess           :=  WSAdvValue( oResponse,"_SUCCESS","boolean",NIL,NIL,NIL,"L",NIL,"xsd") 
Return

// WSDL Data Structure freightRuleGroup

WSSTRUCT FreightRuleAcquisitionService_freightRuleGroup
	WSDATA   cdescription              AS string OPTIONAL
	WSDATA   oWSfreightRules           AS FreightRuleAcquisitionService_ArrayOfFreightRule OPTIONAL
	WSDATA   cname                     AS string OPTIONAL
	WSDATA   cregionSourceId           AS string OPTIONAL
	WSDATA   cfreightRuleGroupName     AS string OPTIONAL
	WSDATA   cvalidityFinalDate        AS dateTime OPTIONAL
	WSDATA   cvigencyInitialDate       AS dateTime OPTIONAL
	WSDATA   cNrNegociacao			   AS string OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
	WSMETHOD ADDITEM
	WSMETHOD CodigoGrupo
	WSMETHOD Transportador
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT FreightRuleAcquisitionService_freightRuleGroup
	::Init()
Return Self

WSMETHOD INIT WSCLIENT FreightRuleAcquisitionService_freightRuleGroup
	::oWSfreightRules := FreightRuleAcquisitionService_ArrayOfFreightRule():NEW()
	::cNrNegociacao := ""
Return

WSMETHOD CLONE WSCLIENT FreightRuleAcquisitionService_freightRuleGroup
	Local oClone := FreightRuleAcquisitionService_freightRuleGroup():NEW()
	oClone:cdescription         := ::cdescription
	oClone:oWSfreightRules      := IIF(::oWSfreightRules = NIL , NIL , ::oWSfreightRules:Clone() )
	oClone:cname                := ::cname
	oClone:cregionSourceId      := ::cregionSourceId
	oClone:cfreightRuleGroupName := ::cfreightRuleGroupName
	oClone:cvalidityFinalDate   := ::cvalidityFinalDate
	oClone:cvigencyInitialDate  := ::cvigencyInitialDate
Return oClone

WSMETHOD SOAPSEND WSCLIENT FreightRuleAcquisitionService_freightRuleGroup
	Local cSoap := ""
	nX := 1
	cSoap += WSSoapValue("description", ::cdescription, ::cdescription , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("freightRules", ::oWSfreightRules, ::oWSfreightRules , "ArrayOfFreightRule", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("name", ::cname, ::cname , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("regionSourceId", ::cregionSourceId, ::cregionSourceId , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("freightRuleGroupName", ::cfreightRuleGroupName, ::cfreightRuleGroupName , "string", .F. , .F., 0 , NIL, .F.)
	If !Empty(::cvalidityFinalDate) 
		cSoap += WSSoapValue("validityFinalDate", ::cvalidityFinalDate, ::cvalidityFinalDate , "dateTime", .F. , .F., 0 , NIL, .F.)
	EndIf 
	cSoap += WSSoapValue("vigencyInitialDate", ::cvigencyInitialDate, ::cvigencyInitialDate , "dateTime", .F. , .F., 0 , NIL, .F.) 
Return cSoap

WSMETHOD ADDITEM WSSEND oItem,cTipoLotacao WSCLIENT FreightRuleAcquisitionService_freightRuleGroup
	
	If cTipoLotacao == "1"
		oItem:cvehicleSourceId := SuperGetMv("MV_CPLTVF",.F.,"")		
	EndIf
	
	aAdd(::oWSfreightRules:oWSfreightRule,oItem)
Return .T.

WSMETHOD CodigoGrupo WSSEND cEmitente,cNumero WSCLIENT FreightRuleAcquisitionService_freightRuleGroup
	Local cCodigo := ""
	cCodigo := AllTrim(cEmitente) + "|" + AllTrim(cNumero)
Return cCodigo

WSMETHOD Transportador WSSEND cCdEmit WSCLIENT FreightRuleAcquisitionService_freightRuleGroup
	
	Local cTrp := AllTrim(Posicione("GU3",1,xFilial("GU3") + cCdEmit,"GU3_CDTERP"))
	
Return cTrp

// WSDL Data Structure ArrayOfResult

WSSTRUCT FreightRuleAcquisitionService_ArrayOfResult
	WSDATA   oWSresult                 AS FreightRuleAcquisitionService_result OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT FreightRuleAcquisitionService_ArrayOfResult
	::Init()
Return Self

WSMETHOD INIT WSCLIENT FreightRuleAcquisitionService_ArrayOfResult
	::oWSresult            := {} // Array Of  FreightRuleAcquisitionService_RESULT():New()
Return

WSMETHOD CLONE WSCLIENT FreightRuleAcquisitionService_ArrayOfResult
	Local oClone := FreightRuleAcquisitionService_ArrayOfResult():NEW()
	oClone:oWSresult := NIL
	If ::oWSresult <> NIL 
		oClone:oWSresult := {}
		aEval( ::oWSresult , { |x| aadd( oClone:oWSresult , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT FreightRuleAcquisitionService_ArrayOfResult
	Local nRElem1, oNodes1, nTElem1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNodes1 :=  WSAdvValue( oResponse,"_RESULT","result",{},NIL,.T.,"O",NIL,"xsd") 
	nTElem1 := len(oNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( oNodes1[nRElem1] )
			aadd(::oWSresult , FreightRuleAcquisitionService_result():New() )
			::oWSresult[len(::oWSresult)]:SoapRecv(oNodes1[nRElem1])
		Endif
	Next
Return

// WSDL Data Structure ArrayOfFreightRule

WSSTRUCT FreightRuleAcquisitionService_ArrayOfFreightRule
	WSDATA   oWSfreightRule            AS FreightRuleAcquisitionService_freightRule
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT FreightRuleAcquisitionService_ArrayOfFreightRule
	::Init()
Return Self

WSMETHOD INIT WSCLIENT FreightRuleAcquisitionService_ArrayOfFreightRule
	::oWSfreightRule       := {} // Array Of  FreightRuleAcquisitionService_FREIGHTRULE():New()
Return

WSMETHOD CLONE WSCLIENT FreightRuleAcquisitionService_ArrayOfFreightRule
	Local oClone := FreightRuleAcquisitionService_ArrayOfFreightRule():NEW()
	oClone:oWSfreightRule := NIL
	If ::oWSfreightRule <> NIL 
		oClone:oWSfreightRule := {}
		aEval( ::oWSfreightRule , { |x| aadd( oClone:oWSfreightRule , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPSEND WSCLIENT FreightRuleAcquisitionService_ArrayOfFreightRule
	Local cSoap := ""
	nX :=1 
	aEval( ::oWSfreightRule , {|x| cSoap := cSoap  +  WSSoapValue("freightRule", x , x , "freightRule", .T. , .F., 0 , NIL, .F.)  } ) 
Return cSoap

// WSDL Data Structure result

WSSTRUCT FreightRuleAcquisitionService_result
	WSDATA   oWSerrorCodes             AS FreightRuleAcquisitionService_ArrayOfErrorCode OPTIONAL
	WSDATA   cerrorMessage             AS string OPTIONAL
	WSDATA   oWSidentifier             AS SCHEMA OPTIONAL
	WSDATA   lsucess                   AS boolean OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT FreightRuleAcquisitionService_result
	::Init()
Return Self

WSMETHOD INIT WSCLIENT FreightRuleAcquisitionService_result
Return

WSMETHOD CLONE WSCLIENT FreightRuleAcquisitionService_result
	Local oClone := FreightRuleAcquisitionService_result():NEW()
	oClone:oWSerrorCodes        := IIF(::oWSerrorCodes = NIL , NIL , ::oWSerrorCodes:Clone() )
	oClone:cerrorMessage        := ::cerrorMessage
	oClone:oWSidentifier        := IIF(::oWSidentifier = NIL , NIL , ::oWSidentifier:Clone() )
	oClone:lsucess              := ::lsucess
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT FreightRuleAcquisitionService_result
	Local oNode1
	Local oNode3
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNode1 :=  WSAdvValue( oResponse,"_ERRORCODES","ArrayOfErrorCode",NIL,NIL,NIL,"O",NIL,"xsd") 
	If oNode1 != NIL
		::oWSerrorCodes := FreightRuleAcquisitionService_ArrayOfErrorCode():New()
		::oWSerrorCodes:SoapRecv(oNode1)
	EndIf
	::cerrorMessage      :=  WSAdvValue( oResponse,"_ERRORMESSAGE","string",NIL,NIL,NIL,"S",NIL,"xsd") 
	oNode3 :=  WSAdvValue( oResponse,"_IDENTIFIER","SCHEMA",NIL,NIL,NIL,"O",NIL,"xsd") 
	If oNode3 != NIL
		::oWSidentifier := SCHEMA():New()
		::oWSidentifier:SoapRecv(oNode3)
	EndIf
	::lsucess            :=  WSAdvValue( oResponse,"_SUCESS","boolean",NIL,NIL,NIL,"L",NIL,"xsd") 
Return

// WSDL Data Structure freightRule

WSSTRUCT FreightRuleAcquisitionService_freightRule
	WSDATA   ccarrierSourceId          AS string OPTIONAL
	WSDATA   cdestinationCarrierZoneSourceId AS string OPTIONAL
	WSDATA   cdestinationSourceId      AS string OPTIONAL
	WSDATA   coriginCarrierZoneSourceId AS string OPTIONAL
	WSDATA   coriginSourceId           AS string OPTIONAL
	WSDATA   cpriority                 AS string OPTIONAL
	WSDATA   cserviceType              AS string OPTIONAL
	WSDATA   cshipperSourceId          AS string OPTIONAL
	WSDATA   cvariable1                AS string OPTIONAL
	WSDATA   cvariable10               AS string OPTIONAL
	WSDATA   cvariable11               AS string OPTIONAL
	WSDATA   cvariable12               AS string OPTIONAL
	WSDATA   cvariable13               AS string OPTIONAL
	WSDATA   cvariable14               AS string OPTIONAL
	WSDATA   cvariable15               AS string OPTIONAL
	WSDATA   cvariable16               AS string OPTIONAL
	WSDATA   cvariable17               AS string OPTIONAL
	WSDATA   cvariable18               AS string OPTIONAL
	WSDATA   cvariable19               AS string OPTIONAL
	WSDATA   cvariable2                AS string OPTIONAL
	WSDATA   cvariable20               AS string OPTIONAL
	WSDATA   cvariable3                AS string OPTIONAL
	WSDATA   cvariable4                AS string OPTIONAL
	WSDATA   cvariable5                AS string OPTIONAL
	WSDATA   cvariable6                AS string OPTIONAL
	WSDATA   cvariable7                AS string OPTIONAL
	WSDATA   cvariable8                AS string OPTIONAL
	WSDATA   cvariable9                AS string OPTIONAL
	WSDATA   cvehicleSourceId          AS string OPTIONAL
	WSDATA   cAliasTab					AS string OPTIONAL
	WSDATA   lSameOrgDest				AS BOOLEAN OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPSEND
	WSMETHOD TipoServico
	WSMETHOD ZonaOrigem
	WSMETHOD ZonaDestino
	WSMETHOD LocalidadeOrigem
	WSMETHOD LocalidadeDestino
	WSMETHOD Cabecalho
	WSMETHOD DefineLocaiseZona
	WSMETHOD AdicionaComponentes
	WSMETHOD TrataComponente
	WSMETHOD CompAdicionais
	WSMETHOD AdicionaImposto // Desativado
	WSMETHOD PercImposto
	WSMETHOD AdicionaFatorCubagem
	WSMETHOD AdicionaFaixa
ENDWSSTRUCT

WSMETHOD NEW  WSCLIENT FreightRuleAcquisitionService_freightRule
	::Init()
Return Self

WSMETHOD INIT WSCLIENT FreightRuleAcquisitionService_freightRule
	::lSameOrgDest := .F.
Return

WSMETHOD CLONE WSCLIENT FreightRuleAcquisitionService_freightRule
	Local oClone := FreightRuleAcquisitionService_freightRule():NEW()
	oClone:ccarrierSourceId     := ::ccarrierSourceId
	oClone:cdestinationCarrierZoneSourceId := ::cdestinationCarrierZoneSourceId
	oClone:cdestinationSourceId := ::cdestinationSourceId
	oClone:coriginCarrierZoneSourceId := ::coriginCarrierZoneSourceId
	oClone:coriginSourceId      := ::coriginSourceId
	oClone:cpriority            := ::cpriority
	oClone:cserviceType         := ::cserviceType
	oClone:cshipperSourceId     := ::cshipperSourceId
	oClone:cvariable1           := ::cvariable1
	oClone:cvariable10          := ::cvariable10
	oClone:cvariable11          := ::cvariable11
	oClone:cvariable12          := ::cvariable12
	oClone:cvariable13          := ::cvariable13
	oClone:cvariable14          := ::cvariable14
	oClone:cvariable15          := ::cvariable15
	oClone:cvariable16          := ::cvariable16
	oClone:cvariable17          := ::cvariable17
	oClone:cvariable18          := ::cvariable18
	oClone:cvariable19          := ::cvariable19
	oClone:cvariable2           := ::cvariable2
	oClone:cvariable20          := ::cvariable20
	oClone:cvariable3           := ::cvariable3
	oClone:cvariable4           := ::cvariable4
	oClone:cvariable5           := ::cvariable5
	oClone:cvariable6           := ::cvariable6
	oClone:cvariable7           := ::cvariable7
	oClone:cvariable8           := ::cvariable8
	oClone:cvariable9           := ::cvariable9
	oClone:cvehicleSourceId     := ::cvehicleSourceId
	oClone:cAliasTab				:= ::cAliasTab
Return oClone

WSMETHOD SOAPSEND WSCLIENT FreightRuleAcquisitionService_freightRule
	Local cSoap := ""
	cSoap += WSSoapValue("carrierSourceId", ::ccarrierSourceId, ::ccarrierSourceId , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("destinationCarrierZoneSourceId", ::cdestinationCarrierZoneSourceId, ::cdestinationCarrierZoneSourceId , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("destinationSourceId", ::cdestinationSourceId, ::cdestinationSourceId , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("originCarrierZoneSourceId", ::coriginCarrierZoneSourceId, ::coriginCarrierZoneSourceId , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("originSourceId", ::coriginSourceId, ::coriginSourceId , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("priority", ::cpriority, ::cpriority , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("serviceType", ::cserviceType, ::cserviceType , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("shipperSourceId", ::cshipperSourceId, ::cshipperSourceId , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("variable1", ::cvariable1, ::cvariable1 , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("variable10", ::cvariable10, ::cvariable10 , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("variable11", ::cvariable11, ::cvariable11 , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("variable12", ::cvariable12, ::cvariable12 , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("variable13", ::cvariable13, ::cvariable13 , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("variable14", ::cvariable14, ::cvariable14 , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("variable15", ::cvariable15, ::cvariable15 , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("variable16", ::cvariable16, ::cvariable16 , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("variable17", ::cvariable17, ::cvariable17 , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("variable18", ::cvariable18, ::cvariable18 , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("variable19", ::cvariable19, ::cvariable19 , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("variable2", ::cvariable2, ::cvariable2 , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("variable20", ::cvariable20, ::cvariable20 , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("variable3", ::cvariable3, ::cvariable3 , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("variable4", ::cvariable4, ::cvariable4 , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("variable5", ::cvariable5, ::cvariable5 , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("variable6", ::cvariable6, ::cvariable6 , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("variable7", ::cvariable7, ::cvariable7 , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("variable8", ::cvariable8, ::cvariable8 , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("variable9", ::cvariable9, ::cvariable9 , "string", .F. , .F., 0 , NIL, .F.) 
	cSoap += WSSoapValue("vehicleSourceId", ::cvehicleSourceId, ::cvehicleSourceId , "string", .F. , .F., 0 , NIL, .F.) 
Return cSoap

WSMETHOD TipoServico WSSEND cTpServ,cCdTpOp WSCLIENT FreightRuleAcquisitionService_freightRule
	Local cTipoServico := ""
	
	If Empty(cTpServ)
		cTipoServico := cCdTpOp
	Else
		cTipoServico := cTpServ
	EndIf
	
Return AllTrim(cTipoServico)

WSMETHOD ZonaOrigem WSCLIENT FreightRuleAcquisitionService_freightRule
	Local cZonaOrigem := Nil
	If (::cAliasTab)->GV8_TPORIG == "0"
		cZonaOrigem := "||" + SuperGetMv("MV_CPLZTO",.F.,"")
	ElseIf (::cAliasTab)->GV8_TPORIG != "5"
		If (::cAliasTab)->GV8_TPORIG == "2"
			MsgAlert("Distância não implementado")
		Else
			cZonaOrigem := CPLZona((::cAliasTab)->GV8_TPORIG,(::cAliasTab)->GV8_NRCIOR,(::cAliasTab)->GV8_NRREOR,::ccarrierSourceId,(::cAliasTab)->GV8_CDUFOR,(::cAliasTab)->GV8_CDEMIT)
		EndIf
	EndIf
Return cZonaOrigem

WSMETHOD ZonaDestino WSCLIENT FreightRuleAcquisitionService_freightRule
	Local cZonaDestino := Nil
	If (::cAliasTab)->GV8_TPDEST == "0"
		cZonaDestino := "||" + SuperGetMv("MV_CPLZTD",.F.,"")
	ElseIf (::cAliasTab)->GV8_TPDEST != "5"
		If (::cAliasTab)->GV8_TPDEST	 == "2"
			MsgAlert("Distância não implementado")
		Else
			cZonaDestino := CPLZona((::cAliasTab)->GV8_TPDEST,(::cAliasTab)->GV8_NRCIDS,(::cAliasTab)->GV8_NRREDS,::ccarrierSourceId,(::cAliasTab)->GV8_CDUFDS,(::cAliasTab)->GV8_CDEMIT)
		EndIf
	EndIf
Return cZonaDestino

WSMETHOD LocalidadeOrigem WSCLIENT FreightRuleAcquisitionService_freightRule
	Local cLcOrigem := Nil
	If (::cAliasTab)->GV8_TPORIG == "5"
		cLcOrigem := LocalRemetente((::cAliasTab)->GV8_CDREM)
	EndIf
Return cLcOrigem

WSMETHOD LocalidadeDestino WSSEND cLocalDestino WSCLIENT FreightRuleAcquisitionService_freightRule
	Local cLcDestino := Nil
	
	If Empty(cLocalDestino)
		cLocalDestino := (::cAliasTab)->GV8_CDDEST
	Else
		cLcDestino := LocalRemetente(cLocalDestino)
	EndIf
	
	If Empty(cLcDestino) .And. (::cAliasTab)->GV8_TPDEST == "5"
		cLcDestino := LocalRemetente(cLocalDestino)
	EndIf
	
Return cLcDestino

WSMETHOD Cabecalho WSSEND oGrupo WSCLIENT FreightRuleAcquisitionService_freightRule

	::cserviceType         := ::TipoServico((::cAliasTab)->GV9_CPLTS,(::cAliasTab)->GV9_CDTPOP)
	::ccarrierSourceId     := oGrupo:Transportador((::cAliasTab)->GV9_CDEMIT)
	::cvehicleSourceId     := AllTrim((::cAliasTab)->GV7_CDTPVC)
	
Return

WSMETHOD DefineLocaiseZona WSSEND lInverte, cLocalDest WSCLIENT FreightRuleAcquisitionService_freightRule

	If !lInverte
		
		//ZonaTransporte
		::coriginCarrierZoneSourceId := ::ZonaOrigem()
		::cdestinationCarrierZoneSourceId := ::ZonaDestino()
		//Localidade
		::coriginSourceId      := ::LocalidadeOrigem()
		::cdestinationSourceId := ::LocalidadeDestino(cLocalDest)
		
	Else
		
		//ZonaTransporte
		::coriginCarrierZoneSourceId := ::ZonaDestino()
		::cdestinationCarrierZoneSourceId := ::ZonaOrigem()
		//Localidade
		::coriginSourceId      := ::LocalidadeDestino(cLocalDest)
		::cdestinationSourceId := ::LocalidadeOrigem()
		
	EndIf
	
	If !Empty(::coriginCarrierZoneSourceId) .And. !Empty(::cdestinationCarrierZoneSourceId)
	
		If At("|",::coriginCarrierZoneSourceId) > 0 .Or. At("|",::cdestinationCarrierZoneSourceId) > 0
			If !Empty(cLocalDest)
				::cpriority := "2"
			Else
				::cpriority := "1"
			EndIf
		Else
			If !Empty(cLocalDest)
				::cpriority := "4"
			Else
				::cpriority := "3"
			EndIf
		EndIf
	
	ElseIf !Empty(::coriginCarrierZoneSourceId) .And. !Empty(::cdestinationSourceId)

		If At("|",::coriginCarrierZoneSourceId) > 0
			If !Empty(cLocalDest)
				::cpriority := "6"
			Else
				::cpriority := "5"
			EndIf
		Else
			If !Empty(cLocalDest)
				::cpriority := "8"
			Else
				::cpriority := "7"
			EndIf
		EndIf

	ElseIf !Empty(::coriginSourceId) .And. !Empty(::cdestinationCarrierZoneSourceId)
		
		If At("|",::cdestinationCarrierZoneSourceId) > 0
			If !Empty(cLocalDest)
				::cpriority := "10"
			Else
				::cpriority := "9"
			EndIf
		Else
			If !Empty(cLocalDest)
				::cpriority := "12"
			Else
				::cpriority := "11"
			EndIf
		EndIf

	ElseIf !Empty(::coriginSourceId) .And. !Empty(::cdestinationSourceId)

		If !Empty(cLocalDest)
			::cpriority := "14"
		Else
			::cpriority := "13"
		EndIf
	Else
		::cpriority := "0"
	EndIf
	
	If At("|",::coriginCarrierZoneSourceId) > 0
		::coriginCarrierZoneSourceId := subStr(::coriginCarrierZoneSourceId,3)
	EndIf 
		
	If At("|",::cdestinationCarrierZoneSourceId) > 0
		::cdestinationCarrierZoneSourceId := subStr(::cdestinationCarrierZoneSourceId,3)
	EndIf
	
	//Quando a localidade e a zona estão definidas ao mesmo tempo, prevalece a localidade
	
	If  ::coriginCarrierZoneSourceId != Nil .And. ::coriginSourceId != Nil
		::coriginCarrierZoneSourceId := Nil
	EndIf
	
	If  ::cdestinationCarrierZoneSourceId != Nil .And. ::cdestinationSourceId != Nil
		::cdestinationCarrierZoneSourceId := Nil
	EndIf
	
	If !Empty(::coriginSourceId) .And. !Empty(::cdestinationSourceId) .And. ::coriginSourceId == ::cdestinationSourceId
		::lSameOrgDest := .T.
	ElseIf !Empty(::coriginSourceId) .And. !Empty(::cdestinationCarrierZoneSourceId) .And. ::coriginSourceId == ::cdestinationCarrierZoneSourceId
		::lSameOrgDest := .T.
	ElseIf !Empty(::coriginCarrierZoneSourceId) .And. !Empty(::cdestinationSourceId) .And. ::coriginCarrierZoneSourceId == ::cdestinationSourceId
		::lSameOrgDest := .T.
	ElseIf !Empty(::coriginCarrierZoneSourceId) .And. !Empty(::cdestinationCarrierZoneSourceId) .And. ::coriginCarrierZoneSourceId == ::cdestinationCarrierZoneSourceId
		::lSameOrgDest := .T.
	EndIf
	
	If SuperGetMv("MV_ERPGFE",.F.,"1") == "1"
		If !Empty(::coriginSourceId)
			 ::coriginSourceId += DS_LOCALPADRAO
		EndIf
		
		If !Empty(::cdestinationSourceId)
			::cdestinationSourceId += DS_LOCALPADRAO
		EndIf
	EndIf
	
Return

//Desativado
WSMETHOD AdicionaImposto WSSEND cCdDest WSCLIENT FreightRuleAcquisitionService_freightRule 
	Local aParImp := Array(PERCIMPOS_TAM)
	
	aParImp[PER_TIPORIGEM] := (::cAliasTab)->GV8_TPORIG
	
	If aParImp[PER_TIPORIGEM] == '1'
		aParImp[PER_CONTORIG] := (::cAliasTab)->GV8_NRCIOR
	ElseIf aParImp[PER_TIPORIGEM] == '3'
		aParImp[PER_CONTORIG] := (::cAliasTab)->GV8_NRREOR
	ElseIf aParImp[PER_TIPORIGEM] == '4'
		aParImp[PER_CONTORIG] := (::cAliasTab)->GV8_CDUFOR
	ElseIf aParImp[PER_TIPORIGEM] == '5'
		aParImp[PER_CONTORIG] := (::cAliasTab)->GV8_CDREM
	EndIf
	
	aParImp[PER_TIPODESTI] := (::cAliasTab)->GV8_TPDEST
	
	If aParImp[PER_TIPODESTI] == '1'
		aParImp[PER_CONTDEST] := (::cAliasTab)->GV8_NRCIDS
	ElseIf aParImp[PER_TIPODESTI] == '3'
		aParImp[PER_CONTDEST] := (::cAliasTab)->GV8_NRREDS
	ElseIf aParImp[PER_TIPODESTI] == '4'
		aParImp[PER_CONTDEST] := (::cAliasTab)->GV8_CDUFDS
	ElseIf aParImp[PER_TIPODESTI] == '5'
		If Empty(cCdDest)
			aParImp[PER_CONTDEST] := (::cAliasTab)->GV8_CDDEST
		Else
			aParImp[PER_CONTDEST] := cCdDest
		EndIf
	EndIf
	
	aParImp[PER_ADDISS   ] := (::cAliasTab)->GV9_ADISS
	aParImp[PER_ADDICMS  ] := (::cAliasTab)->GV9_ADICMS
	aParImp[PER_TRANSPOR ] := GVA->GVA_CDEMIT
	
	If aParImp[PER_TIPORIGEM] == '2' .Or. aParImp[PER_TIPODESTI] == '2' // Distância não é determinado.
		::cvariable7 := TrataNumerico(0)
	Else
		::cvariable7 := TrataNumerico(::PercImposto(aParImp))
	EndIf
	
	aSize(aParImp,0)
Return

//Retorna o percentual de imposto simplificado para tabela de frete. Retorna nulo quando não se aplica.
WSMETHOD PercImposto WSSEND aParam WSCLIENT FreightRuleAcquisitionService_freightRule
	
	Local nPercImp := 0
	Local lPodeIss := .F.
	Local cPesqOrig := ""
	Local cPesqDest := ""
	
	If '[' + aParam[PER_TIPORIGEM] + ']' $ '[1][5]' .And. '[' + aParam[PER_TIPODESTI] + ']' $ '[1][5]' .And. aParam[PER_ADDISS   ] == '1'
		
		//Verificar se são da mesma cidade
		If aParam[PER_TIPORIGEM] == '1'
			cPesqOrig := aParam[PER_CONTORIG]
		Else
			cPesqOrig := Posicione("GU3",1,xFilial("GU3") + aParam[PER_CONTORIG], "GU3_NRCID")
		EndIf
		
		If aParam[PER_TIPODESTI] == '1'
			cPesqDest := aParam[PER_CONTDEST]
		Else
			cPesqDest := Posicione("GU3",1,xFilial("GU3") + aParam[PER_CONTDEST], "GU3_NRCID")
		EndIf
		
		If AllTrim(cPesqDest) == cPesqOrig // Cidades iguais
			lPodeIss := .T.
		EndIf
		
	EndIf
	
	If lPodeIss
		
		dbSelectArea("GU3")
		GU3->(dbSetOrder(1))
		GU3->(MsSeek(xFilial("GU3") + aParam[PER_TRANSPOR ]))
		
		If GU3->GU3_TPTRIB == "2" .AND. GU3->GU3_CONISS == "1"
		
			If GU3->GU3_PCISS == 0
				nPercImp := Posicione("GU7",1,xFilial("GU7") + cPesqDest,"GU7_PCISS")
			Else
				nPercImp := GU3->GU3_PCISS
			EndIf
			
		EndIf
		
	Else // Verificar se icms
		
		If aParam[PER_ADDICMS  ] == '1'
			
			//descobrir as uf a seguir
			If !Empty(cPesqDest + cPesqOrig) // Direto pelas cidades já pesquisada
			
				cPesqOrig := Posicione("GU7",1,xFilial("GU7") + cPesqOrig,"GU7_CDUF")
				cPesqDest := Posicione("GU7",1,xFilial("GU7") + cPesqDest,"GU7_CDUF")
				
			Else// Outros tipos combinados ou não com cidade/remetente/destinatario
				
				If aParam[PER_TIPORIGEM] == '1'
					cPesqOrig := Posicione("GU7",1,xFilial("GU7") + aParam[PER_CONTORIG],"GU7_CDUF")
				ElseIf aParam[PER_TIPORIGEM] == '4'
					cPesqOrig := aParam[PER_CONTORIG]
				ElseIf aParam[PER_TIPORIGEM] == '5'
					cPesqOrig := Posicione("GU3",1,xFilial("GU3") + aParam[PER_CONTORIG], "GU3_NRCID")
					cPesqOrig := Posicione("GU7",1,xFilial("GU7") + cPesqOrig,"GU7_CDUF")
				EndIf
				
				If aParam[PER_TIPODESTI] == '1'
					cPesqDest := Posicione("GU7",1,xFilial("GU7") + aParam[PER_CONTDEST],"GU7_CDUF")
				ElseIf aParam[PER_TIPODESTI] == '4'
					cPesqDest := aParam[PER_CONTDEST]
				ElseIf aParam[PER_TIPODESTI] == '5'
					cPesqDest := Posicione("GU3",1,xFilial("GU3") + aParam[PER_CONTDEST], "GU3_NRCID")
					cPesqDest := Posicione("GU7",1,xFilial("GU7") + cPesqDest,"GU7_CDUF")
				EndIf
				
			EndIf
			
			If !Empty(cPesqDest) .And. !Empty(cPesqOrig) 
			
				If cPesqOrig == cPesqDest //Mesmo estado
					nPercImp := Posicione("GUT",1,xFilial("GUT") + cPesqOrig, "GUT_PCEC")
				Else
					nPercImp := Posicione("GUT",1,xFilial("GUT") + cPesqOrig, "GUT_PCIC")
				EndIf
			
			EndIf
			
		EndIf
		
	EndIf
	
	If Empty(nPercImp)
		nPercImp := 0
	EndIf
	
Return nPercImp

WSMETHOD AdicionaFatorCubagem WSCLIENT FreightRuleAcquisitionService_freightRule

	::cvariable11 			:= TrataNumerico((::cAliasTab)->GV9_QTKGM3)
	
Return

WSMETHOD AdicionaFaixa WSCLIENT FreightRuleAcquisitionService_freightRule
	Local cFaixa
	Local cFaixaDef
	Local nTamGV7_CDFXTV := TamSx3("GV7_CDFXTV")[1]
	
	If (::cAliasTab)->GV9_TPLOTA == '1' // Fracionado
		
		dbselectArea("GV7")
		GV7->(dbSetOrder(1))
		
		//Posiciona na faixa anterior
		cFaixa := Strzero(Val((::cAliasTab)->GV7_CDFXTV) - 1,nTamGV7_CDFXTV)
		
		If cFaixa == Strzero(0,nTamGV7_CDFXTV)
			
			cFaixaDef := "0-" + If((::cAliasTab)->GV7_QTFXFI == 0,"0",TrataNumerico((::cAliasTab)->GV7_QTFXFI)) + '-' + AllTrim((::cAliasTab)->GV9_UNIFAI) + '-' + AllTrim((::cAliasTab)->GV9_ATRFAI)
		
		Else
		
			GV7->(MsSeek((::cAliasTab)->(GV7_FILIAL+GV7_CDEMIT+GV7_NRTAB+GV7_NRNEG+GV7_CDFXTV)))
			GV7->(DbSkip(-1)) //Utilizado dbskip pois as faixas podem não estar sequenciais
		
			cFaixaDef := If(GV7->GV7_QTFXFI == 0,"0",TrataNumerico(GV7->GV7_QTFXFI)) + '-' + If((::cAliasTab)->GV7_QTFXFI == 0,"0",TrataNumerico((::cAliasTab)->GV7_QTFXFI)) + '-' + AllTrim((::cAliasTab)->GV9_UNIFAI) + '-' + AllTrim((::cAliasTab)->GV9_ATRFAI)
			
		EndIf
		
	EndIf
	
	::cvariable12 := cFaixaDef
Return

WSMETHOD AdicionaComponentes WSSEND aComp WSCLIENT FreightRuleAcquisitionService_freightRule
	
	Local nPesoFrete
	
	If Empty(aComp)
		aComp := CompNormal(::cAliasTab)
	EndIf
	
	aComp := ::TrataComponente(aComp)
	
	If aComp[VAR_FRETEPESO ] != Nil
		nPesoFrete := Val(aComp[VAR_FRETEPESO ])
		If AllTrim((::cAliasTab)->GV7_UNICAL) != AllTrim(SuperGetMv("MV_UMPESO",.F.,"KG"))
			
			//GFEConvUM
			dbSelectArea("GUV")
			GUV->(dbSetOrder(01))
			If GUV->(msSeek(xFilial("GUV") + (::cAliasTab)->GV7_UNICAL +  AllTrim(SuperGetMv("MV_UMPESO",.F.,"KG"))))
				nPesoFrete := (nPesoFrete/GUV->GUV_QTDDE) * GUV->GUV_QTDPAR
			Else
				If GUV->(msSeek(xFilial("GUV") + AllTrim(SuperGetMv("MV_UMPESO",.F.,"KG")) + (::cAliasTab)->GV7_UNICAL ))
					nPesoFrete := (nPesoFrete/GUV->GUV_QTDPAR) * GUV->GUV_QTDDE
				EndIf
			EndIf
			
			If nPesoFrete != 0
				aComp[VAR_FRETEPESO ] := cValToChar(nPesoFrete)
			Else
				aComp[VAR_FRETEPESO ] := Nil
			EndIf
			
		EndIf
	EndIf
	
	::cvariable1 := aComp[VAR_VALORFIXO ]
	::cvariable2 := aComp[VAR_FRETEPESO ]
	::cvariable3 := aComp[VAR_FRETEVALOR]
	::cvariable4 := aComp[VAR_SUBTOTFRET]
	::cvariable5 := aComp[VAR_VALORMIN  ]
	::cvariable6 := aComp[VAR_FRACAO    ]
	::cvariable7 := aComp[VAR_VOLUME    ]
	::cvariable8 := aComp[VAR_QTDEITENS ]
	::cvariable9 := aComp[VAR_QTDEENTRG ]
	::cvariable10:= aComp[VAR_DISTANCIA ]
		
Return

WSMETHOD TrataComponente WSSEND aComp WSCLIENT FreightRuleAcquisitionService_freightRule
	Local nX
	For nX := 1 To VARIAVEIS_TAM
		aComp[nX] := TrataNumerico(aComp[nX])
	Next nX
Return aComp

Static Function TrataNumerico(nValor)
	If ValType(nValor) != "C" //tratado
		If nValor == 0
			nValor := Nil
		ElseIf nValor != Nil
			nValor := cValToChar(nValor)
		EndIf
	EndIf
Return nValor


WSMETHOD CompAdicionais WSCLIENT FreightRuleAcquisitionService_freightRule
	Local cQuery :=""
	Local cAliasQry 
	Local aCompsAdds := {}
	Local aComp
	Local cUltimoDest := ""
	Local nX
	
	If !GUC->(Eof())
		cAliasQry := GetNextAlias()
		cQuery+="select	GUC_EMICOM DESTINA, GVB_CDCOMP,"
		cQuery+="   (GUC_VLFIXN*Coalesce(GVB_VLMULT,1)) + Coalesce(GVB_VLADIC,0) VALORFIXO,                                   "
		cQuery+="	CASE WHEN GV2_ATRCAL IN ('1','1 ',' 1','10') THEN (GUC_VLUNIN*Coalesce(GVB_VLMULT,1)) + Coalesce(GVB_VLADIC,0) ELSE 0 END FRETEPESO, "
		cQuery+="	CASE WHEN GV2_ATRCAL IN ('2','2 ',' 2') THEN (GUC_PCNORM*Coalesce(GVB_VLMULT,1)) + Coalesce(GVB_VLADIC,0) ELSE 0 END FRETEVALOR,"
		cQuery+="	CASE WHEN GV2_ATRCAL IN ('9','9 ',' 9') THEN (GUC_PCNORM*Coalesce(GVB_VLMULT,1)) + Coalesce(GVB_VLADIC,0) ELSE 0 END SUBTOTFRET,"
		cQuery+="	GUC_VLFRAC FRACAO,                            "
		cQuery+="	CASE WHEN GV2_ATRCAL IN ('4','4 ',' 4') THEN (GUC_VLUNIN*Coalesce(GVB_VLMULT,1)) + Coalesce(GVB_VLADIC,0) ELSE 0 END VOLUME, "
		cQuery+="	CASE WHEN GV2_ATRCAL IN ('3','3 ',' 3','5','5 ',' 5') THEN (GUC_VLUNIN*Coalesce(GVB_VLMULT,1)) + Coalesce(GVB_VLADIC,0) ELSE 0 END QTDEITENS, "
		cQuery+="	CASE WHEN GV2_ATRCAL IN ('7','7 ',' 7') THEN (GUC_VLUNIN*Coalesce(GVB_VLMULT,1)) + Coalesce(GVB_VLADIC,0) ELSE 0 END QTDEENTRG, "
		cQuery+="	CASE WHEN GV2_ATRCAL IN ('6','6 ',' 6') THEN (GUC_VLUNIN*Coalesce(GVB_VLMULT,1)) + Coalesce(GVB_VLADIC,0) ELSE 0 END DISTANCIA "
		cQuery+="	from " + RetSqlName("GUC") + "                 "
		cQuery+="inner join " + RetSqlName("GV2") + "            "
		cQuery+="on gv2_cdcomp = guc_cdcomp                      "
		cQuery+="and gv2_filial = '" + xFilial("GV2") + "'       "
		cQuery+="and GV2_ATRCAL <> '11'                          "
		cQuery+="and GV2_SERVI <> '1'                            "
		cQuery+="left join " + RetSqlName("GVB") + "             "
		cQuery+="on '" + GVA->GVA_TPTAB + "' = '2'               "
		cQuery+="and gvb_filial = '" + GVA->GVA_FILIAL + "'      "
		cQuery+="and gvb_cdemit = '" + GVA->GVA_CDEMIT + "'      "
		cQuery+="and gvb_nrtab  = '" + GVA->GVA_NRTAB  + "'      "
		cQuery+="and gvb_CDCOMP  = guc_cdcomp                    "
		cQuery+="and " + RetSqlName("GVB") + ".d_e_l_e_t_ = '' "
		cQuery+="where " + RetSqlName("GUC") + ".d_e_l_e_t_ = '' and " + RetSqlName("GV2") + ".d_e_l_e_t_ = ''                "
		cQuery+="and guc_filial = '" + GUC->GUC_FILIAL + "'                          "
		cQuery+="and guc_cdemit = '" + GUC->GUC_CDEMIT + "'                          "
		cQuery+="and guc_nrtab  = '" + GUC->GUC_NRTAB  + "'                          "
		cQuery+="and guc_nrneg  = '" + GUC->GUC_NRNEG  + "'                          "
		cQuery+="and guc_cdfxtv = '" + GUC->GUC_CDFXTV + "'                          "
		cQuery+="and guc_nrrota = '" + GUC->GUC_NRROTA + "'                          "
		cQuery+="and guc_cdcomp <> '" + (::cAliasTab)->GV6_COMFRG + "'					"
		cQuery+="ORDER BY GUC_EMICOM "
		
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,ChangeQuery(cQuery)),cAliasQry, .F., .T.)
		
		While !(cAliasQry)->(Eof())
			If (cAliasQry)->DESTINA != cUltimoDest
				aComp := NovoComps()
				aComp[VAR_VALORFIXO ] := 0
				aComp[VAR_FRETEPESO ] := 0
				aComp[VAR_FRETEVALOR] := 0
				aComp[VAR_SUBTOTFRET] := 0
				aComp[VAR_VALORMIN  ] := 0
				aComp[VAR_FRACAO    ] := 0
				aComp[VAR_VOLUME    ] := 0
				aComp[VAR_QTDEITENS ] := 0
				aComp[VAR_QTDEENTRG ] := 0
				aComp[VAR_DISTANCIA ] := 0
				aAdd(aCompsAdds,{(cAliasQry)->DESTINA,aComp})
				cUltimoDest := (cAliasQry)->DESTINA
			EndIf
			
			aComp[VAR_VALORFIXO ] += ValorVinc((cAliasQry)->VALORFIXO ,(cAliasQry)->GVB_CDCOMP)
			aComp[VAR_FRETEPESO ] += ValorVinc((cAliasQry)->FRETEPESO ,(cAliasQry)->GVB_CDCOMP)
			aComp[VAR_FRETEVALOR] += ValorVinc((cAliasQry)->FRETEVALOR,(cAliasQry)->GVB_CDCOMP)
			aComp[VAR_SUBTOTFRET] += ValorVinc((cAliasQry)->SUBTOTFRET,(cAliasQry)->GVB_CDCOMP)
			aComp[VAR_VALORMIN  ] := (::cAliasTab)->GV6_FRMIN  
			aComp[VAR_FRACAO    ] += (cAliasQry)->FRACAO
			aComp[VAR_VOLUME    ] += ValorVinc((cAliasQry)->VOLUME   ,(cAliasQry)->GVB_CDCOMP)
			aComp[VAR_QTDEITENS ] += ValorVinc((cAliasQry)->QTDEITENS,(cAliasQry)->GVB_CDCOMP)
			aComp[VAR_QTDEENTRG ] += ValorVinc((cAliasQry)->QTDEENTRG,(cAliasQry)->GVB_CDCOMP)
			aComp[VAR_DISTANCIA ] += ValorVinc((cAliasQry)->DISTANCIA,(cAliasQry)->GVB_CDCOMP)
			
			(cAliasQry)->(dbSkip())
		EndDo
		(cAliasQry)->(dbCloseArea())
	EndIf
	
	For nX := 1 To Len(aCompsAdds)
		If aCompsAdds[nX,2,VAR_FRETEVALOR] > 0
			aCompsAdds[nX,2,VAR_FRETEVALOR] := aCompsAdds[nX,2,VAR_FRETEVALOR]/100
		EndIf
		
		If aCompsAdds[nX,2,VAR_SUBTOTFRET] > 0
			aCompsAdds[nX,2,VAR_SUBTOTFRET] := aCompsAdds[nX,2,VAR_SUBTOTFRET]/100
		EndIf
	Next nX

	
	If EmptY(aCompsAdds)
		aComp := NovoComps()
		aComp[VAR_VALORFIXO ] := 0
		aComp[VAR_FRETEPESO ] := 0
		aComp[VAR_FRETEVALOR] := 0
		aComp[VAR_SUBTOTFRET] := 0
		aComp[VAR_VALORMIN  ] := 0
		aComp[VAR_FRACAO    ] := 0
		aComp[VAR_VOLUME    ] := 0
		aComp[VAR_QTDEITENS ] := 0
		aComp[VAR_QTDEENTRG ] := 0
		aComp[VAR_DISTANCIA ] := 0
		aCompsAdds := {"",aComp}
	EndIf
	
Return aCompsAdds

Static Function NovoComps()
Return Array(VARIAVEIS_TAM)

Static Function CompNormal(cAlGV9)
	Local cQuery:=""
	Local cAliasQry := GetNextAlias()
	Local aValComp := NovoComps()
	
	cQuery+="select	 (GV1_VLFIXN*Coalesce(GVB_VLMULT,1)) + Coalesce(GVB_VLADIC,0)  VALORFIXO, GVB_CDCOMP, "
	cQuery+="	CASE WHEN GV2_ATRCAL IN ('1','1 ',' 1','10') THEN (GV1_VLUNIN*Coalesce(GVB_VLMULT,1)) + Coalesce(GVB_VLADIC,0) ELSE 0 END FRETEPESO, "
	cQuery+="	CASE WHEN GV2_ATRCAL IN ('2','2 ',' 2') THEN (GV1_PCNORM*Coalesce(GVB_VLMULT,1)) + Coalesce(GVB_VLADIC,0) ELSE 0 END FRETEVALOR,"
	cQuery+="	CASE WHEN GV2_ATRCAL IN ('9','9 ',' 9') THEN (GV1_PCNORM*Coalesce(GVB_VLMULT,1)) + Coalesce(GVB_VLADIC,0) ELSE 0 END SUBTOTFRET,"
	cQuery+="	GV1_VLFRAC FRACAO,                             "
	cQuery+="	CASE WHEN GV2_ATRCAL IN ('4','4 ',' 4') THEN (GV1_VLUNIN*Coalesce(GVB_VLMULT,1)) + Coalesce(GVB_VLADIC,0) ELSE 0 END VOLUME, "
	cQuery+="	CASE WHEN GV2_ATRCAL IN ('3','3 ',' 3','5','5 ',' 5') THEN (GV1_VLUNIN*Coalesce(GVB_VLMULT,1)) + Coalesce(GVB_VLADIC,0) ELSE 0 END QTDEITENS, "
	cQuery+="	CASE WHEN GV2_ATRCAL IN ('7','7 ',' 7') THEN (GV1_VLUNIN*Coalesce(GVB_VLMULT,1)) + Coalesce(GVB_VLADIC,0) ELSE 0 END QTDEENTRG, "
	cQuery+="	CASE WHEN GV2_ATRCAL IN ('6','6 ',' 6') THEN (GV1_VLUNIN*Coalesce(GVB_VLMULT,1)) + Coalesce(GVB_VLADIC,0) ELSE 0 END DISTANCIA "
	cQuery+="	from " + RetSqlName("GV1") + "                 "
	cQuery+="inner join " + RetSqlName("GV2") + "            "
	cQuery+="on gv2_cdcomp = gv1_cdcomp                      "
	cQuery+="and gv2_filial = '" + xFilial("GV2") + "'       "
	cQuery+="and GV2_ATRCAL <> '11'                          "
	cQuery+="and GV2_SERVI <> '1'                            "
	cQuery+="left join " + RetSqlName("GVB") + "                 "
	cQuery+="on '" + GVA->GVA_TPTAB + "' = '2' "
	cQuery+="and gvb_filial = '" + GVA->GVA_FILIAL + "'                          "
	cQuery+="and gvb_cdemit = '" + GVA->GVA_CDEMIT + "'                          "
	cQuery+="and gvb_nrtab  = '" + GVA->GVA_NRTAB  + "'                          "
	cQuery+="and gvb_CDCOMP  = gv1_cdcomp                          "
	cQuery+="and " + RetSqlName("GVB") + ".d_e_l_e_t_ = '' "
	cQuery+="where " + RetSqlName("GV1") + ".d_e_l_e_t_ = '' and " + RetSqlName("GV2") + ".d_e_l_e_t_ = ''                "
	cQuery+="and gv1_filial = '" + (cAlGV9)->GV9_FILIAL + "'                          "
	cQuery+="and gv1_cdemit = '" + (cAlGV9)->GV9_CDEMIT + "'                          "
	cQuery+="and gv1_nrtab  = '" + (cAlGV9)->GV9_NRTAB  + "'                          "
	cQuery+="and gv1_nrneg  = '" + (cAlGV9)->GV9_NRNEG  + "'                          "
	cQuery+="and gv1_cdfxtv = '" + (cAlGV9)->GV7_CDFXTV + "'                          "
	cQuery+="and gv1_nrrota = '" + (cAlGV9)->GV8_NRROTA + "'                          "
	cQuery+="and gv1_cdcomp <> '" + (cAlGV9)->GV6_COMFRG + "'					"

	dbUseArea( .T., "TOPCONN", TCGENQRY(,,ChangeQuery(cQuery)),cAliasQry, .F., .T.)                                                            
	
	aValComp[VAR_VALORFIXO ] := 0
	aValComp[VAR_FRETEPESO ] := 0
	aValComp[VAR_FRETEVALOR] := 0
	aValComp[VAR_SUBTOTFRET] := 0
	aValComp[VAR_VALORMIN  ] := 0
	aValComp[VAR_FRACAO    ] := 0
	aValComp[VAR_VOLUME    ] := 0 
	aValComp[VAR_QTDEITENS ] := 0 
	aValComp[VAR_QTDEENTRG ] := 0 
	aValComp[VAR_DISTANCIA ] := 0 
	
	While !(cAliasQry)->(Eof())
		aValComp[VAR_VALORFIXO ] += ValorVinc((cAliasQry)->VALORFIXO ,(cAliasQry)->GVB_CDCOMP)
		aValComp[VAR_FRETEPESO ] += ValorVinc((cAliasQry)->FRETEPESO ,(cAliasQry)->GVB_CDCOMP)
		aValComp[VAR_FRETEVALOR] += ValorVinc((cAliasQry)->FRETEVALOR,(cAliasQry)->GVB_CDCOMP)
		aValComp[VAR_SUBTOTFRET] += ValorVinc((cAliasQry)->SUBTOTFRET,(cAliasQry)->GVB_CDCOMP)
		aValComp[VAR_VALORMIN  ] := (cAlGV9)->GV6_FRMIN
		aValComp[VAR_FRACAO    ] += (cAliasQry)->FRACAO
		aValComp[VAR_VOLUME    ] += ValorVinc((cAliasQry)->VOLUME   ,(cAliasQry)->GVB_CDCOMP)
		aValComp[VAR_QTDEITENS ] += ValorVinc((cAliasQry)->QTDEITENS,(cAliasQry)->GVB_CDCOMP)
		aValComp[VAR_QTDEENTRG ] += ValorVinc((cAliasQry)->QTDEENTRG,(cAliasQry)->GVB_CDCOMP)
		aValComp[VAR_DISTANCIA ] += ValorVinc((cAliasQry)->DISTANCIA,(cAliasQry)->GVB_CDCOMP)

		(cAliasQry)->(dbSkip())
	EndDo
	
	If aValComp[VAR_FRETEVALOR] > 0
		aValComp[VAR_FRETEVALOR] := aValComp[VAR_FRETEVALOR]/100
	EndIf
	
	If aValComp[VAR_SUBTOTFRET] > 0
		aValComp[VAR_SUBTOTFRET] := aValComp[VAR_SUBTOTFRET]/100
	EndIf
	
	(cAliasQry)->(dbCloseArea())      
Return aValComp

Static Function ValorVinc(nValor,cCdComp)
	If GVA->GVA_TPTAB == '2' .And. Empty(cCdComp)
		nValor := (nValor * GVA->GVA_VLMULT) + GVA->GVA_VLADIC
	EndIf
Return nValor

Static Function CPLZona(cOrigem,cCidade,cRegiao,cTrp,cUf,cCdEmit)

	If cOrigem == "1"
		cRet := ZonaCidade(cCidade)
	ElseIf cOrigem == "3"
		
		If Empty(cTrp)
			cTrp := Posicione("GU3", 1, xFilial("GU3") + cCdEmit, "GU3_CDTERP")
		EndIf
		cRet := ZonaRegiao(cRegiao,cTrp)
		
	ElseIf cOrigem == "4"
		cRet := ZonaUf(cUf)
	Else
		MsgInfo("cOrigem " + cOrigem + " Não implementado ")  
	EndIf

Return cRet

Static Function ZonaCidade(cCidade)
	Local cZonaCidade := ""
	dbSelectArea("GU7")
	GU7->(dbSetOrder(1))
	GU7->(MsSeek(xFilial("GU7") + cCidade))
	cZonaCidade := AllTrim(GU7->GU7_NMCID) + "-" + GU7->GU7_CDUF
Return cZonaCidade

Static Function ZonaRegiao(cRegiao,cTrp)
	Local cZonaRegiao := ""
	dbSelectArea("GU9")
	GU9->(dbSetOrder(1))
	GU9->(MsSeek(xFilial("GU9") + cRegiao))
	If !Empty(GU9->GU9_CPLZT)
		cZonaRegiao := GU9->GU9_CPLZT
	Else
		cZonaRegiao := AllTrim(cTrp) + '-' + AllTrim(GU9->GU9_NMREG)
	EndIf
Return cZonaRegiao

Static Function ZonaUf(cUf)
Return cUf

Static Function LocalRemetente(cCdEmit)

Return AllTrim(cCdEmit)


// WSDL Data Structure ArrayOfErrorCode

WSSTRUCT FreightRuleAcquisitionService_ArrayOfErrorCode
	WSDATA   oWSerrorCode              AS FreightRuleAcquisitionService_errorCode OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT FreightRuleAcquisitionService_ArrayOfErrorCode
	::Init()
Return Self

WSMETHOD INIT WSCLIENT FreightRuleAcquisitionService_ArrayOfErrorCode
	::oWSerrorCode         := {} // Array Of  FreightRuleAcquisitionService_ERRORCODE():New()
Return

WSMETHOD CLONE WSCLIENT FreightRuleAcquisitionService_ArrayOfErrorCode
	Local oClone := FreightRuleAcquisitionService_ArrayOfErrorCode():NEW()
	oClone:oWSerrorCode := NIL
	If ::oWSerrorCode <> NIL 
		oClone:oWSerrorCode := {}
		aEval( ::oWSerrorCode , { |x| aadd( oClone:oWSerrorCode , x:Clone() ) } )
	Endif 
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT FreightRuleAcquisitionService_ArrayOfErrorCode
	Local nRElem1, oNodes1, nTElem1
	::Init()
	If oResponse = NIL ; Return ; Endif 
	oNodes1 :=  WSAdvValue( oResponse,"_ERRORCODE","errorCode",{},NIL,.T.,"O",NIL,"xsd") 
	nTElem1 := len(oNodes1)
	For nRElem1 := 1 to nTElem1 
		If !WSIsNilNode( oNodes1[nRElem1] )
			aadd(::oWSerrorCode , FreightRuleAcquisitionService_errorCode():New() )
			::oWSerrorCode[len(::oWSerrorCode)]:SoapRecv(oNodes1[nRElem1])
		Endif
	Next
Return

// WSDL Data Structure errorCode

WSSTRUCT FreightRuleAcquisitionService_errorCode
	WSDATA   cvalue                    AS string OPTIONAL
	WSMETHOD NEW
	WSMETHOD INIT
	WSMETHOD CLONE
	WSMETHOD SOAPRECV
ENDWSSTRUCT

WSMETHOD NEW WSCLIENT FreightRuleAcquisitionService_errorCode
	::Init()
Return Self

WSMETHOD INIT WSCLIENT FreightRuleAcquisitionService_errorCode
Return

WSMETHOD CLONE WSCLIENT FreightRuleAcquisitionService_errorCode
	Local oClone := FreightRuleAcquisitionService_errorCode():NEW()
	oClone:cvalue               := ::cvalue
Return oClone

WSMETHOD SOAPRECV WSSEND oResponse WSCLIENT FreightRuleAcquisitionService_errorCode
	::Init()
	If oResponse == NIL 
		Return
	Endif 
	::cvalue := WSAdvValue(oResponse,"_VALUE","string",,,,"S",,"xsd")
Return

Function NovoEnvioGrupoFrete()
	Local oWs := WSFreightRuleAcquisitionService():New()
	oWs:cEnderecoWs := SuperGetMv("MV_CPLURL",.T.,"")
	
	If Rat("/",oWs:cEnderecoWs) == Len(oWs:cEnderecoWs)
		oWs:cEnderecoWs := SubStr(oWs:cEnderecoWs,1,Len(oWs:cEnderecoWs)-1)
	EndIf
	
	oWs:cEnderecoWs += "/FreightRuleAcquisitionService"
	
Return oWs
