#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBEX.CH"

/***********************************************************************************************/
Web Function CADEC001()

Local cHtml := ""

WEB EXTENDED INIT cHtml START "INSITECAD"

cHtml += ExecInPage( "CADEC001" )

WEB EXTENDED END

Return cHtml

/***********************************************************************************************/
Function InSiteCad()

Local oObj := Nil
Local nI := 0

If Empty( HttpSession->cUserID )
	If Empty( HttpPost->cUserID )
		HttpPost->cMsg := "Digite seu usuário e senha para entrar no sistema."
		Return ExecInPage( "CADEC001" ) + "</html>"
	Else
		oObj := WSMSECOSYSTEM():New()
		WsChgURL( @oObj, "MSECOSYSTEM.APW" )
		
		If oObj:GETPARTNERS( HttpPost->cPartnerID )
			If Len( oObj:oWSGETPARTNERSRESULT:oWSECOPARTNERSVIEW ) > 0
				For nI := 1 To Len( oObj:oWSGETPARTNERSRESULT:oWSECOPARTNERSVIEW )
					If HttpPost->cUserID == oObj:oWSGETPARTNERSRESULT:oWSECOPARTNERSVIEW[nI]:cUSERID
						If HttpPost->cPassword == oObj:oWSGETPARTNERSRESULT:oWSECOPARTNERSVIEW[nI]:cPASSWORD
							HttpSession->cPartnerID := HttpPost->cPartnerID
							HttpSession->cUserID := HttpPost->cUserID
						Else
							HttpPost->cMsg := "Senha invalida"
							Return ExecInPage( "CADEC001" ) + "</html>"
						EndIf
					Else
						HttpPost->cMsg := "Usuario invalido"
						Return ExecInPage( "CADEC001" ) + "</html>"
					EndIf
				Next nI
			Else
				HttpPost->cMsg := "Dados invalidos"
				Return ExecInPage( "CADEC001" ) + "</html>"
			EndIf
		Else
			Return ExecInPage( "CADEC001" ) + "</html>"
		EndIf
	EndIf
EndIf

Return ""