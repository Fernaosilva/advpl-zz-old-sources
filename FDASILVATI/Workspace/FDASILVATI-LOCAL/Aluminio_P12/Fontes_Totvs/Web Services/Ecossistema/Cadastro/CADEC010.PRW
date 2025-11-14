#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBEX.CH"

/***********************************************************************************************/
Web Function CADEC010()

Local cHtml := ""
Local oObj

WEB EXTENDED INIT cHtml START "INSITECAD"

oObj := WSPARTNERECOSYSTEM():New()
WsChgURL( @oObj, "PARTNERECOSYSTEM.APW" )

If oObj:GETPARTNERRECORD( HttpSession->cPartnerID, IIf( !Empty( HttpPost->cServiceID ) .AND. HttpPost->cBusca == "1", HttpPost->cServiceID, "" ) )
	HttpSession->CADEC010 := { oObj:oWSGETPARTNERRECORDRESULT }
Else
	conout( GetWSCError( 3 ) )
EndIf

cHtml += ExecInPage( "CADEC010" )

WEB EXTENDED END

Return cHtml

/***********************************************************************************************/
Web Function CADEC011()

Local cHtml := ""
Local oObj

WEB EXTENDED INIT cHtml START "INSITECAD"

oObj := WSPARTNERECOSYSTEM():New()
WsChgURL( @oObj, "PARTNERECOSYSTEM.APW" )

oObj:oWSPARTNERRECORD:cFEDERALID := HttpPost->cFederalID
oObj:oWSPARTNERRECORD:cHARDLOCK := HttpPost->cHardLock
oObj:oWSPARTNERRECORD:cPARTNERID :=HttpPost->cPartnerID
oObj:oWSPARTNERRECORD:cPASSWORD := HttpPost->cPassword
oObj:oWSPARTNERRECORD:cSERVICEID := HttpPost->cServiceID
oObj:oWSPARTNERRECORD:cUSERID := HttpPost->cUserID
oObj:oWSPARTNERRECORD:cURL := ""

If oObj:PUTPARTNERRECORD()
	conout( "Informacoes Cadastradas com SUCESSO!" )
Else
	conout( GetWSCError( 3 ) )
EndIf

cHtml += W_CADEC010()

WEB EXTENDED END

Return cHtml

/***********************************************************************************************/
Web Function CADEC012()

Local cHtml := ""
Local oObj
Local nI := 0
Local aDados := {}

WEB EXTENDED INIT cHtml START "INSITECAD"

oObj := WSPARTNERECOSYSTEM():New()
WsChgURL( @oObj, "PARTNERECOSYSTEM.APW" )

For nI := 1 To Len( HttpPost->aPost )
	If SubStr( HttpPost->aPost[nI], 1, 3 ) == "CHK"
		aDados := Separa( Substr( &( HttpPost->aPost[nI] ), 4 ), "|" )
	EndIf
Next nI

If Len( aDados ) > 0
	oObj:oWSPARTNERRECORD:cPARTNERID :=aDados[1]
	oObj:oWSPARTNERRECORD:cSERVICEID := aDados[2]
	oObj:oWSPARTNERRECORD:cFEDERALID := aDados[3]
	oObj:oWSPARTNERRECORD:cHARDLOCK := aDados[4]
	oObj:oWSPARTNERRECORD:cPASSWORD := ""
	oObj:oWSPARTNERRECORD:cUSERID := ""
	
	If oObj:DELPARTNERRECORD()
		conout( "Informacoes Excluidas com SUCESSO!" )
	Else
		conout( GetWSCError( 3 ) )
	EndIf
EndIf

cHtml += W_CADEC010()

WEB EXTENDED END

Return cHtml