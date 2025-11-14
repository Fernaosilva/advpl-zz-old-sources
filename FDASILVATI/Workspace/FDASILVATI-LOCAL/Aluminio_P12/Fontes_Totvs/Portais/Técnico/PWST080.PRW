#INCLUDE "PWST080.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBEX.CH"
#INCLUDE "AP5MAIL.CH"

#DEFINE CLIENTERP_ENTIDADE		1
#DEFINE CLIENTERP_CODIGO		2
#DEFINE CLIENTERP_NOMEFANT		3
#DEFINE CLIENTERP_RAZAOSOC		4
#DEFINE CLIENTERP_CPFCNPJ		5

#DEFINE CLIENT_CADASTRO			1
#DEFINE CLIENT_ENDERECOS		2
#DEFINE CLIENT_TELEFONES		3
#DEFINE CLIENT_OBJCUSTOMER		4

#DEFINE CONTACT_CADASTRO		1
#DEFINE CONTACT_ENDERECOS		2
#DEFINE CONTACT_TELEFONES		3
#DEFINE CONTACT_OBJCONTACT 	4

#DEFINE CLIENT_TYPEOFADDRESSES	1
#DEFINE CLIENT_TYPEOFPHONES		2

#DEFINE MYUSERCODE		GetUsrCode()

//**********************************************************************
Web Function PWST080()

Local cHtml := ""

WEB EXTENDED INIT cHtml START "InSite"

HttpPost->PWST020TEC	:= GetUserTec()

HttpSession->PWST020APH := {	STR0001 ,;		// Titulo //"Gerenciamento de Informações Cadastrais"
										"W_PWST083.APW"	,;			// Proxima Tela
										""	} 								// Msg de Erro
	
HttpSession->PWST080APH := {	STR0002 ,;		// Titulo //"Dados Cadastrais"
										""	} 								// Msg de Erro

If len(HttpPost->PWST020TEC) <= 1   
	HttpSession->PWST020APH[3] := STR0003		//"Não há clientes a consultar."
	cHtml += ExecInPage( "PWST020" )
ElseIF len(HttpPost->PWST020TEC) = 2 
	// Apenas 1 cliente . Define a navegação para pular a tela de seleção de cliente
	HttpPost->CODTECERP	:= HttpPost->PWST020TEC[2][CLIENTERP_CODIGO]
	cHtml += W_PWST081()
Else
	// Mais de 1 cliente ? Chama tela de seleção de CLientes
	cHtml += ExecInPage( "PWST020" )
Endif

WEB EXTENDED END

Return cHtml

// **********************************************************************
// Tela 02 : Dados Cadastrais , endereços e Telefones
// **********************************************************************
Web Function PWST081()

Local cHtml := ""
Local oObj
Local nPosCli := 0
Local aWebCols := {}
Local nX := 0

Private aJsGrid := {}

WEB EXTENDED INIT cHtml START "InSite"

HttpPost->PWST020TEC := GetUserCli()
HttpPost->_CustomerInfo := { { } , { { }, { }, { } } , { { }, { } } }

If !Empty(HttpPost->CODTECERP)
		HttpSession->PWST080APH[1] := STR0004	//"Dados Cadastrais : "

		oObj 	:= WSMTCUSTOMER():NEW()
		
		WsChgUrl(@oObj,"MTCUSTOMER.apw")

		If empty(Httpsession->PWST080TYPES)
			Httpsession->PWST080TYPES := { NIL , NIL }
		Endif
		
		// Busca os tipos de Endereços 
		If empty(HttpSession->PWST020APH[3]) .and. Httpsession->PWST080TYPES[1] = NIL 
			If oObj:GETTYPEOFADDRESS()
				Httpsession->PWST080TYPES[1] := oObj:oWSGETTYPEOFADDRESSRESULT:oWSGENERICSTRUCT
			Else
				HttpSession->PWST020APH[3] := PWSGetWSError()
			Endif
		Endif
		
		// Busca os tipos de Telefones
		If empty(HttpSession->PWST020APH[3]) .and. Httpsession->PWST080TYPES[2] = NIL 
			If oObj:GETTYPEOFPHONE()
				Httpsession->PWST080TYPES[2] := oObj:oWSGETTYPEOFPHONERESULT:oWSGENERICSTRUCT
			Else
				HttpSession->PWST020APH[3] := PWSGetWSError()
			Endif
		Endif

		If Empty(HttpSession->PWST080Info)
			HttpSession->PWST080Info 	:= { NIL , NIL , NIL , NIL }
		Endif
		
		// Busca definição de Header de Informações de Cliente
		If empty(HttpSession->PWST020APH[3]) .and. HttpSession->PWST080Info[CLIENT_CADASTRO] = NIL 
			If oObj:GETHEADER("CUSTOMERVIEW") //1
				HttpSession->PWST080Info[CLIENT_CADASTRO]	:= oObj:oWSGETHEADERRESULT:OWSBRWHEADER
			Else
				HttpSession->PWST020APH[3] := PWSGetWSError()
			Endif
		Endif
		
		// Busca definição de Header de Endereços
		If empty(HttpSession->PWST020APH[3]) .and. HttpSession->PWST080Info[CLIENT_ENDERECOS] = NIL 
			If oObj:GETHEADER("ADDRESSVIEW") //2
				HttpSession->PWST080Info[CLIENT_ENDERECOS] := oObj:oWSGETHEADERRESULT:OWSBRWHEADER
			Else
				HttpSession->PWST020APH[3] := PWSGetWSError()
			Endif
		Endif

		// Busca definição de Header de Telefones
		If empty(HttpSession->PWST020APH[3]) .and. HttpSession->PWST080Info[CLIENT_TELEFONES] = NIL 
			If oObj:GETHEADER("PHONEVIEW") //3
				HttpSession->PWST080Info[CLIENT_TELEFONES] := oObj:oWSGETHEADERRESULT:OWSBRWHEADER
			Else
				HttpSession->PWST020APH[3] := PWSGetWSError()
			Endif
		Endif

		// Busca dados do Cliente em si
		If empty(HttpSession->PWST020APH[3])
			If oObj:GETCUSTOMER( MYUSERCODE  , HttpPost->CODTECERP )
				HttpSession->PWST080Info[CLIENT_OBJCUSTOMER] := oObj:oWSGETCUSTOMERRESULT 
			Else
				HttpSession->PWST020APH[3] := PWSGetWSError()
			Endif
		Endif
			
	Else
		HttpSession->PWST020APH[3] := STR0005		//"ERRO PWST080#001 : Cliente Inválido"
	Endif
	
ElseIF empty(HttpSession->PWST080Info)

	HttpSession->PWST020APH[3] := STR0006			//"ERRO PWST080#002 : Acesso Inválido"

Endif

If !Empty(HttpSession->PWST020APH[3])

	// Houve ocorrÊncia de erro ? Volta para a Tela 020
	cHtml += ExecInPage( "PWST020" )

Else
	nX := aScan(HttpSession->PWST080Info[CLIENT_OBJCUSTOMER]:OWSADDRESSES:OWSADDRESSVIEW,{|x| x:cTYPEOFADDRESS == "1"})

	If nX == 0
		aadd( HttpSession->PWST080Info[CLIENT_OBJCUSTOMER]:OWSADDRESSES:OWSADDRESSVIEW, MTSUPPLIER_ADDRESSVIEW():New() )
		Atail(HttpSession->PWST080Info[CLIENT_OBJCUSTOMER]:OWSADDRESSES:OWSADDRESSVIEW):cTYPEOFADDRESS := "1"
	EndIf

	nX := aScan(HttpSession->PWST080Info[CLIENT_OBJCUSTOMER]:OWSADDRESSES:OWSADDRESSVIEW,{|x| x:cTYPEOFADDRESS == "2"})

	If nX == 0
		aadd( HttpSession->PWST080Info[CLIENT_OBJCUSTOMER]:OWSADDRESSES:OWSADDRESSVIEW, MTSUPPLIER_ADDRESSVIEW():New() )
		Atail(HttpSession->PWST080Info[CLIENT_OBJCUSTOMER]:OWSADDRESSES:OWSADDRESSVIEW):cTYPEOFADDRESS := "2"
	EndIf

	nX := aScan(HttpSession->PWST080Info[CLIENT_OBJCUSTOMER]:OWSADDRESSES:OWSADDRESSVIEW,{|x| x:cTYPEOFADDRESS == "3"})

	If nX == 0
		aadd( HttpSession->PWST080Info[CLIENT_OBJCUSTOMER]:OWSADDRESSES:OWSADDRESSVIEW, MTSUPPLIER_ADDRESSVIEW():New() )
		Atail(HttpSession->PWST080Info[CLIENT_OBJCUSTOMER]:OWSADDRESSES:OWSADDRESSVIEW):cTYPEOFADDRESS := "3"
	EndIf

	HttpSession->PWST080Info[CLIENT_OBJCUSTOMER]:OWSADDRESSES:OWSADDRESSVIEW := aSort(HttpSession->PWST080Info[CLIENT_OBJCUSTOMER]:OWSADDRESSES:OWSADDRESSVIEW,,,{|x,y| x:cTypeOfAddress < y:cTypeOfAddress })
	
	If Len( HttpSession->PWST080Info[CLIENT_OBJCUSTOMER]:OWSADDRESSES:OWSADDRESSVIEW ) < 3
		If Len( HttpSession->PWST080Info[CLIENT_OBJCUSTOMER]:OWSADDRESSES:OWSADDRESSVIEW ) == 1
			aadd( HttpSession->PWST080Info[CLIENT_OBJCUSTOMER]:OWSADDRESSES:OWSADDRESSVIEW, MTSUPPLIER_ADDRESSVIEW():New() )
			aadd( HttpSession->PWST080Info[CLIENT_OBJCUSTOMER]:OWSADDRESSES:OWSADDRESSVIEW, MTSUPPLIER_ADDRESSVIEW():New() )
		ElseIf Len( HttpSession->PWST080Info[CLIENT_OBJCUSTOMER]:OWSADDRESSES:OWSADDRESSVIEW ) == 2
			aadd( HttpSession->PWST080Info[CLIENT_OBJCUSTOMER]:OWSADDRESSES:OWSADDRESSVIEW, MTSUPPLIER_ADDRESSVIEW():New() )
		Else
			aadd( HttpSession->PWST080Info[CLIENT_OBJCUSTOMER]:OWSADDRESSES:OWSADDRESSVIEW, MTSUPPLIER_ADDRESSVIEW():New() )
			aadd( HttpSession->PWST080Info[CLIENT_OBJCUSTOMER]:OWSADDRESSES:OWSADDRESSVIEW, MTSUPPLIER_ADDRESSVIEW():New() )
			aadd( HttpSession->PWST080Info[CLIENT_OBJCUSTOMER]:OWSADDRESSES:OWSADDRESSVIEW, MTSUPPLIER_ADDRESSVIEW():New() )								
		EndIf
	EndIf

	nX := aScan(HttpSession->PWST080Info[CLIENT_OBJCUSTOMER]:OWSPHONES:OWSPHONEVIEW,{|x| x:cTYPEOFPHONE == "1"})
	If nX == 0
		aadd( HttpSession->PWST080Info[CLIENT_OBJCUSTOMER]:OWSPHONES:OWSPHONEVIEW, MTSUPPLIER_PHONEVIEW():New() )
		Atail(HttpSession->PWST080Info[CLIENT_OBJCUSTOMER]:OWSPHONES:OWSPHONEVIEW):cTYPEOFPHONE := "1"			
	EndIf
	nX := aScan(HttpSession->PWST080Info[CLIENT_OBJCUSTOMER]:OWSPHONES:OWSPHONEVIEW,{|x| x:cTYPEOFPHONE == "2"})
	If nX == 0
		aadd( HttpSession->PWST080Info[CLIENT_OBJCUSTOMER]:OWSPHONES:OWSPHONEVIEW, MTSUPPLIER_PHONEVIEW():New() )
		Atail(HttpSession->PWST080Info[CLIENT_OBJCUSTOMER]:OWSPHONES:OWSPHONEVIEW):cTYPEOFPHONE := "2"
	EndIf

	HttpSession->PWST080Info[CLIENT_OBJCUSTOMER]:OWSPHONES:OWSPHONEVIEW := aSort(HttpSession->PWST080Info[CLIENT_OBJCUSTOMER]:OWSPHONES:OWSPHONEVIEW,,,{|x,y| x:cTypeOfPhone < y:cTypeOfPhone })	
	
	aAdd( aWebCols, { "CUSTOMERCODE", "D" } )
	aAdd( aWebCols, { "UNITCUSTOMERCODE", "D" } )
	aAdd( aWebCols, "NAME" )
	aAdd( aWebCols, "NICKNAME" )
	aAdd( aWebCols, "FEDERALID" )
	aAdd( aWebCols, "STATEID" )
	aAdd( aWebCols, "DISTRICTID" )
	aAdd( aWebCols, "HOMEPAGE" )
	aAdd( aWebCols, "EMAIL" )

	GridLinesEx( { 	HttpPost->_CustomerInfo[1],;
					HttpSession->PWST080Info[CLIENT_CADASTRO],;
					HttpSession->PWST080Info[CLIENT_OBJCUSTOMER],;
					aWebCols, IIf( HttpPost->cEnvEmail == "1", .F., .T. ), "H", , 1  } )
	
	aadd( aJsGrid, GetJsGridLines() )

	aWebCols := {}
	
	aAdd( aWebCols, "ADDRESS" )
	aAdd( aWebCols, "ADDRESSNUMBER" )
	aAdd( aWebCols, "DISTRICT" )
	aAdd( aWebCols, { "STATE", "N", { "GETUF", ;
														{ "CSTATE_1", "CCODE" };
													}, ;
													{ "CCODE", "CDESCRIPTION" } } )
	aAdd( aWebCols, "ZIPCODE" )
	aAdd( aWebCols, "ZONE" )

	GridLines( HttpPost->_CustomerInfo[2][1], HttpSession->PWST080Info[CLIENT_ENDERECOS], HttpSession->PWST080Info[CLIENT_OBJCUSTOMER]:OWSADDRESSES:OWSADDRESSVIEW[1], aWebCols, IIf( HttpPost->cEnvEmail == "1", .F., .T. ), "H", "1", 3 )
	
	aadd( aJsGrid, GetJsGridLines() )

	aWebCols := {}
	
	aAdd( aWebCols, "ADDRESS" )
	aAdd( aWebCols, "ADDRESSNUMBER" )
	aAdd( aWebCols, "DISTRICT" )
	aAdd( aWebCols, { "STATE", "N", { "GETUF", ;
														{ "CSTATE_2", "CCODE" };
													}, ;
													{ "CCODE", "CDESCRIPTION" } } )
	aAdd( aWebCols, "ZIPCODE" )
	aAdd( aWebCols, "ZONE" )

	GridLines( HttpPost->_CustomerInfo[2][2], HttpSession->PWST080Info[CLIENT_ENDERECOS], HttpSession->PWST080Info[CLIENT_OBJCUSTOMER]:OWSADDRESSES:OWSADDRESSVIEW[2], aWebCols, IIf( HttpPost->cEnvEmail == "1", .F., .T. ), "H", "2" )

	aWebCols := {}
	
	aAdd( aWebCols, "ADDRESS" )
	aAdd( aWebCols, "ADDRESSNUMBER" )
	aAdd( aWebCols, "DISTRICT" )
	aAdd( aWebCols, { "STATE", "N", { "GETUF", ;
														{ "CSTATE_3", "CCODE" };
													}, ;
													{ "CCODE", "CDESCRIPTION" } } )
	aAdd( aWebCols, "ZIPCODE" )
	aAdd( aWebCols, "ZONE" )

	GridLines( HttpPost->_CustomerInfo[2][3], HttpSession->PWST080Info[CLIENT_ENDERECOS], HttpSession->PWST080Info[CLIENT_OBJCUSTOMER]:OWSADDRESSES:OWSADDRESSVIEW[3], aWebCols, IIf( HttpPost->cEnvEmail == "1", .F., .T. ), "H", "3" )

	aWebCols := {}
	
	aAdd( aWebCols, "COUNTRYAREACODE" )
	aAdd( aWebCols, "LOCALAREACODE" )
	aAdd( aWebCols, "PHONENUMBER" )

	GridLines( HttpPost->_CustomerInfo[3][1],	HttpSession->PWST080Info[CLIENT_TELEFONES], HttpSession->PWST080Info[CLIENT_OBJCUSTOMER]:OWSPHONES:OWSPHONEVIEW[1], aWebCols, IIf( HttpPost->cEnvEmail == "1", .F., .T. ), "H", "1" )

	aWebCols := {}
	
	aAdd( aWebCols, "PHONENUMBER" )
	
	GridLines( HttpPost->_CustomerInfo[3][2],	HttpSession->PWST080Info[CLIENT_TELEFONES], HttpSession->PWST080Info[CLIENT_OBJCUSTOMER]:OWSPHONES:OWSPHONEVIEW[2], aWebCols, IIf( HttpPost->cEnvEmail == "1", .F., .T. ), "H", "2" )
	
	If HttpPost->cEnvEmail == "1"
		cHtml += H_PWST082()
	Else
		cHtml += ExecInPage( "PWST080" )
	EndIf
Endif

WEB EXTENDED END

Return cHtml


/* --------------------------------------------------------------------------
					Função de Gravação de Alteração de Dados
-------------------------------------------------------------------------- */

Web Function PWST082()
Local cHtml := ""
Local cCustomerId
Local oObj, oChk, oObjCfg
Local nI

Private cMsg := ""

WEB EXTENDED INIT cHtml START "InSite"

PWSSetObjToPost( HttpSession->PWST080Info[CLIENT_OBJCUSTOMER], HttpSession->PWST080Info[CLIENT_CADASTRO], HttpPost->aPost )
PWSSetObjToPost( HttpSession->PWST080Info[CLIENT_OBJCUSTOMER]:OWSADDRESSES:OWSADDRESSVIEW[1], HttpSession->PWST080Info[CLIENT_ENDERECOS], HttpPost->aPost, "1" )
PWSSetObjToPost( HttpSession->PWST080Info[CLIENT_OBJCUSTOMER]:OWSADDRESSES:OWSADDRESSVIEW[2], HttpSession->PWST080Info[CLIENT_ENDERECOS], HttpPost->aPost, "2" )
PWSSetObjToPost( HttpSession->PWST080Info[CLIENT_OBJCUSTOMER]:OWSADDRESSES:OWSADDRESSVIEW[3], HttpSession->PWST080Info[CLIENT_ENDERECOS], HttpPost->aPost, "3" )
PWSSetObjToPost( HttpSession->PWST080Info[CLIENT_OBJCUSTOMER]:OWSPHONES:OWSPHONEVIEW[1], HttpSession->PWST080Info[CLIENT_TELEFONES], HttpPost->aPost, "1" )
PWSSetObjToPost( HttpSession->PWST080Info[CLIENT_OBJCUSTOMER]:OWSPHONES:OWSPHONEVIEW[2], HttpSession->PWST080Info[CLIENT_TELEFONES], HttpPost->aPost, "2" )

For nI := 1 To Len( HttpSession->PWST080Info[CLIENT_OBJCUSTOMER]:OWSADDRESSES:OWSADDRESSVIEW )
	If Empty( HttpSession->PWST080Info[CLIENT_OBJCUSTOMER]:OWSADDRESSES:OWSADDRESSVIEW[nI]:cTYPEOFADDRESS )
		HttpSession->PWST080Info[CLIENT_OBJCUSTOMER]:OWSADDRESSES:OWSADDRESSVIEW[nI]:cTYPEOFADDRESS := Str( nI, 1 )
	EndIf
Next

For nI := 1 To Len( HttpSession->PWST080Info[CLIENT_OBJCUSTOMER]:OWSPHONES:OWSPHONEVIEW )
	If nI > 1
		HttpSession->PWST080Info[CLIENT_OBJCUSTOMER]:OWSPHONES:OWSPHONEVIEW[nI]:cCOUNTRYAREACODE := HttpSession->PWST080Info[CLIENT_OBJCUSTOMER]:OWSPHONES:OWSPHONEVIEW[1]:cCOUNTRYAREACODE
		HttpSession->PWST080Info[CLIENT_OBJCUSTOMER]:OWSPHONES:OWSPHONEVIEW[nI]:cLOCALAREACODE := HttpSession->PWST080Info[CLIENT_OBJCUSTOMER]:OWSPHONES:OWSPHONEVIEW[1]:cLOCALAREACODE
	EndIf
	
	If Empty( HttpSession->PWST080Info[CLIENT_OBJCUSTOMER]:OWSPHONES:OWSPHONEVIEW[nI]:cTYPEOFPHONE )
		HttpSession->PWST080Info[CLIENT_OBJCUSTOMER]:OWSPHONES:OWSPHONEVIEW[nI]:cTYPEOFPHONE := Str( nI, 1 )
	EndIf
Next

oChk := WSCFGVALIDATION():NEW()
WsChgUrl(@oChk,"CFGVALIDATION.apw")

//cUSERCODE,cCOUNTRY,cFEDERALID
If !Empty( HttpSession->PWST080Info[CLIENT_OBJCUSTOMER]:cFEDERALID )
	If !oChk:CHECKFEDERALID( "MSALPHA", "BRA", HttpSession->PWST080Info[CLIENT_OBJCUSTOMER]:cFEDERALID )
		Return PWSHTMLALERT( "", "Erro", "", "W_PWST081.APW" )
	EndIf
EndIf

If !Empty( HttpSession->PWST080Info[CLIENT_OBJCUSTOMER]:cSTATEID )
	//cUSERCODE,cSTATE,cSTATEID
	If !oChk:CHECKSTATEID( "MSALPHA", HttpSession->PWST080Info[CLIENT_OBJCUSTOMER]:OWSADDRESSES:OWSADDRESSVIEW[1]:cSTATE, HttpSession->PWST080Info[CLIENT_OBJCUSTOMER]:cSTATEID )
		Return PWSHTMLALERT( "", "Erro", "", "W_PWST081.APW" )
	EndIf
EndIf

cCustomerId := HttpSession->PWST080Info[4]:cCustomerCode + ;
					HttpSession->PWST080Info[4]:cUnitCustomerCode

oObj := WSMTCUSTOMER():NEW()
oObjCfg := WSCFGDICTIONARY():New()

WsChgUrl(@oObj,"MTCUSTOMER.apw")
WsChgUrl(@oObjCfg,"CFGDICTIONARY.apw")

If oObjCfg:GETPARAM( "MSALPHA", "MV_POR001" )
	cEmail := oObjCfg:cGETPARAMRESULT
Else
	Return PWSHTMLALERT( "", "Erro", "", "W_PWST081.APW" )
EndIf

If oObjCfg:GETPARAM( "MSALPHA", "MV_POR002" )
	cEnvEmail := oObjCfg:cGETPARAMRESULT
Else
	Return PWSHTMLALERT( "", "Erro", "", "W_PWST081.APW" )
EndIf

If oObjCfg:GETPARAM( "MSALPHA", "MV_POR003" )
	cSMTP := oObjCfg:cGETPARAMRESULT
Else
	Return PWSHTMLALERT( "", "Erro", "", "W_PWST081.APW" )
EndIf

If oObjCfg:GETPARAM( "MSALPHA", "MV_POR004" )
	cContaEmail := oObjCfg:cGETPARAMRESULT
Else
	Return PWSHTMLALERT( "", "Erro", "", "W_PWST081.APW" )
EndIf

If oObjCfg:GETPARAM( "MSALPHA", "MV_POR005" )
	cSenhaEmail := oObjCfg:cGETPARAMRESULT
Else
	Return PWSHTMLALERT( "", "Erro", "", "W_PWST081.APW" )
EndIf

If cEnvEmail == "1"
	HttpPost->cEnvEmail := "1"
	HttpSetPart( .F. )
	cBody := W_PWST081()
	StrTran( cBody, "<br>", CRLF )
	fEnviaEmail( cSMTP, cContaEmail, cSenhaEmail, cEmail, "Gerenciamento de Informações - Atualização de Dados", cBody )
	Return PWSHTMLALERT( "", "Aviso", "Informações enviadas com SUCESSO!", "W_PWST080.APW" )
Else
	If oObj:PUTCUSTOMER( MYUSERCODE, cCustomerId, HttpSession->PWST080Info[CLIENT_OBJCUSTOMER] )
		HttpPost->CODTECERP := cCustomerId
		Return PWSHTMLALERT( "", "Dados Cadastrais", "Informações cadastradas com SUCESSO!", "W_PWST080.APW" )
	Else
		Return PWSHTMLALERT( "", "Erro", "", "W_PWST081.APW" )
	EndIf
EndIf

WEB EXTENDED END

Return cHtml


/**********************************************************************
	Verifica se cliente cadastro será de Dados Pessoais ou Contatos
**********************************************************************/
Web Function PWST083()                
   Local cHtml := ""
	
	WEB EXTENDED INIT cHtml START "InSite"
   	
		cHtml += ExecInPage( "PWST081" )
   	
	WEB EXTENDED END

Return cHtml 

/**********************************************************************
	Todos os CONTATOS
**********************************************************************/
Web Function PWST084()

Local oObj
Local cHtml := ""

WEB EXTENDED INIT cHtml START "InSite"

HttpPost->PWST020TEC := GetUserCli()

HttpSession->PWST084APH := { "Gerenciamento de Informações Cadastrais - CONTATOS", ;
									  "W_PWST085.APW", ;
									  "" }

HttpSession->PWST084INFO := { NIL, NIL }

If !Empty( HttpGet->CODTECERP )
	HttpPost->CODTECERP := HTTPGet->CODTECERP
EndIf

If !Empty( HttpPost->CODTECERP )
	nPosCli := ascan( HttpPost->PWST020TEC , { |x| x[CLIENTERP_CODIGO] == HttpPost->CODTECERP } )
EndIf

If nPosCli > 0
	oObj := WSCRMCUSTOMERCONTACT():New()
	
	WsChgUrl(@oObj,"CRMCUSTOMERCONTACT.apw")
	
	If oObj:GETHEADER( "CONTACTVIEW" )
		HttpSession->PWST084INFO[1] := oObj:oWSGETHEADERRESULT:oWSBRWHEADER
	EndIf
	
	If oObj:BRWCONTACT( MYUSERCODE, HttpPost->CODTECERP )
		HttpSession->PWST084INFO[2] := oObj:oWSBRWCONTACTRESULT:oWSCONTACTVIEW
//	Else
//		Return PWSHTMLALERT( "", "Erro", "", "W_PWST080.APW" )
	EndIf
EndIf

If Empty( HttpSession->PWST084INFO[2] )
	HttpSession->PWST084APH[3] := PWSGetWSError()
	cHtml := ExecInPage( "PWST084" )
Else
	cHtml := ExecInPage( "PWST084" )
EndIf

WEB EXTENDED END

Return cHtml

/**********************************************************************
	Dados Cadastrais dos CONTATOS
**********************************************************************/
Web Function PWST085()

Local cHtml := ""
Local oObj := Nil , nPosCli, nPosCon
Local aC40Headers := {}
Local n := 0
Local aWebCols := {}

Private aJsGrid := {}

WEB EXTENDED INIT cHtml START "InSite"

HttpPost->PWST085CLI := GetUserCli()

HttpSession->_ContactInfo := { { }, { { } }, { { }, { }, { }, { } } }
HttpSession->PWST085APH := { "", "", "" }
Httpsession->PWST085TYPES := { NIL, NIL }
HttpSession->PWST085INFO := { NIL , NIL , NIL , NIL }

If !Empty( HttpGet->CODTECERP ) .OR. !Empty( HttpGet->CODCONTACT ) .OR. !Empty( HttpGet->ACAO )
	HttpPost->CODTECERP := HttpGet->CODTECERP
	HttpPost->CODCONTACT := HttpGet->CODCONTACT
	HttpPost->ACAO := HttpGet->ACAO
EndIf

If !Empty( HttpPost->CODTECERP )
	nPosCli := ascan( HttpPost->PWST085CLI , { |x| x[CLIENTERP_CODIGO] == HttpPost->CODTECERP } )
EndIf

If !Empty( HttpPost->CODCONTACT )
	nPosCon := ascan( HttpSession->PWST084INFO[2], { |x| x:cCONTACTID == HttpPost->CODCONTACT } )
EndIf

If HttpPost->ACAO == "I"
	oObj := WSCRMCUSTOMERCONTACT():New()
	
	WsChgUrl(@oObj,"CRMCUSTOMERCONTACT.apw")
	
	// Busca os tipos de Endereços
	If Empty( Httpsession->PWST085TYPES[1] )
		If oObj:GETTYPEOFADDRESS()
			Httpsession->PWST085TYPES[1] := oObj:oWSGETTYPEOFADDRESSRESULT:oWSGENERICSTRUCT
		Else
			PWSGetWSError()
		Endif
	Endif
	
	// Busca os tipos de Telefones
	If Empty( Httpsession->PWST085TYPES[2] )
		If oObj:GETTYPEOFPHONE()
			Httpsession->PWST085TYPES[2] := oObj:oWSGETTYPEOFPHONERESULT:oWSGENERICSTRUCT
		Else
			PWSGetWSError()
		Endif
	Endif

	// Busca definição de Header de Informações de Cliente
	If oObj:GETHEADER( "CONTACTVIEW" ) //1
		HttpSession->PWST085Info[CONTACT_CADASTRO] := oObj:oWSGETHEADERRESULT:OWSBRWHEADER
	Else
		aadd( aC40Headers, {} )
		PWSGetWSError()		
	Endif
	
	// Busca definição de Header de Endereços
	If oObj:GETHEADER( "ADDRESSVIEW" ) //2
		HttpSession->PWST085Info[CONTACT_ENDERECOS] := oObj:oWSGETHEADERRESULT:OWSBRWHEADER
	Else
		aadd( aC40Headers, {} )
		PWSGetWSError()		
	Endif

	// Busca definição de Header de Telefones
	If oObj:GETHEADER( "PHONEVIEW" ) //3
		HttpSession->PWST085Info[CONTACT_TELEFONES] := oObj:oWSGETHEADERRESULT:OWSBRWHEADER
	Else
		aadd( aC40Headers, {} )
		PWSGetWSError()		
	Endif
	
	aadd( aWebCols, "NAME" )
	aadd( aWebCols, "FEDERALID" )
	aadd( aWebCols, "EMAIL" )
	aadd( aWebCols, "HOMEPAGE" )
	aAdd( aWebCols, { "POSITION", "N", { "GETPOSITION", ;
											{ "CPOSITION", "CCODE" };
										}, ;
										{ "CCODE", "CDESCRIPTION", "NVALUE" } } )
	aadd( aWebCols, { "POSITIONDESCRIPTION", "D" } )
	aAdd( aWebCols, { "GROUP", "N", { "GETGROUP", ;
											{ "CGROUP", "CCODE" };
										}, ;
										{ "CCODE", "CDESCRIPTION", "NVALUE" } } )
	aadd( aWebCols, { "GROUPDESCRIPTION", "D" } )
	aAdd( aWebCols, { "DEPARTMENT", "N", { "GETDEPARTMENT", ;
											{ "CDEPARTMENT", "CCODE" };
										}, ;
										{ "CCODE", "CDESCRIPTION", "NVALUE" } } )
	aadd( aWebCols, { "DEPARTMENTDESCRIPTION", "D" } )

	GridLines( HttpSession->_ContactInfo[1], HttpSession->PWST085Info[CONTACT_CADASTRO], CRMCUSTOMERCONTACT_CONTACTVIEW():New(), aWebCols, .T., "H", , 1 )
	
	aadd( aJsGrid, GetJsGridLines() )

	aWebCols := {}
	
	aadd( aWebCols, "ADDRESS" )
	aadd( aWebCols, "ADDRESSNUMBER" )
	aadd( aWebCols, "DISTRICT" )
	aAdd( aWebCols, { "STATE", "N", { "GETUF", ;
											{ "CSTATE_1", "CCODE" };
										}, ;
										{ "CCODE", "CDESCRIPTION" } } )
	aadd( aWebCols, "ZIPCODE" )
	aadd( aWebCols, "ZONE" )

	GridLines( HttpSession->_ContactInfo[2][1], HttpSession->PWST085Info[CONTACT_ENDERECOS], CRMCUSTOMERCONTACT_ADDRESSVIEW():New(), aWebCols, .T., "H", "1", 2 )
	
	aadd( aJsGrid, GetJsGridLines() )
	
	aWebCols := {}

	GridLines( HttpSession->_ContactInfo[3][1], HttpSession->PWST085Info[CONTACT_TELEFONES], CRMCUSTOMERCONTACT_PHONEVIEW():New(), aWebCols, .T., "H", "1", 2 )
	
	aadd( aJsGrid, GetJsGridLines() )

	For n := 2 To 4
		aWebCols := {}
		aadd( aWebCols, "PHONENUMBER" )

		GridLines( HttpSession->_ContactInfo[3][n], HttpSession->PWST085Info[CONTACT_TELEFONES], CRMCUSTOMERCONTACT_PHONEVIEW():New(), aWebCols, .T., "H", Str( n, 1 ), IIf( n == 4, 3, 2 ) )
		
		aadd( aJsGrid, GetJsGridLines() )
	Next n
	
	cHtml += ExecInPage( "PWST085" )
Else
	If nPosCon > 0
		HttpSession->PWST085APH[1] := "Dados Cadastrais : " + HttpSession->PWST084INFO[2][nPosCon]:cNAME
	
		oObj := WSCRMCUSTOMERCONTACT():New()
		
		WsChgUrl(@oObj,"CRMCUSTOMERCONTACT.apw")
	
		// Busca os tipos de Endereços
		If Empty( HttpSession->PWST085APH[3] ) .AND. Httpsession->PWST085TYPES[1] == NIL 
			If oObj:GETTYPEOFADDRESS()
				Httpsession->PWST085TYPES[1] := oObj:oWSGETTYPEOFADDRESSRESULT:oWSGENERICSTRUCT
			Else
				HttpSession->PWST085APH[3] := PWSGetWSError()
			Endif
		Endif
		
		// Busca os tipos de Telefones
		If Empty( HttpSession->PWST085APH[3] ) .AND. Httpsession->PWST085TYPES[2] == NIL 
			If oObj:GETTYPEOFPHONE()
				Httpsession->PWST085TYPES[2] := oObj:oWSGETTYPEOFPHONERESULT:oWSGENERICSTRUCT
			Else
				HttpSession->PWST085APH[3] := PWSGetWSError()
			Endif
		Endif
	
		// Busca definição de Header de Informações de Cliente
		If Empty( HttpSession->PWST085APH[3] ) .AND. HttpSession->PWST085INFO[CONTACT_CADASTRO] = NIL
			If oObj:GETHEADER( "CONTACTVIEW" ) //1
				HttpSession->PWST085Info[CONTACT_CADASTRO] := oObj:oWSGETHEADERRESULT:OWSBRWHEADER
			Else
				HttpSession->PWST085APH[3] := PWSGetWSError()
			Endif
		Endif
		
		// Busca definição de Header de Endereços
		If Empty( HttpSession->PWST085APH[3] ) .AND. HttpSession->PWST085INFO[CONTACT_ENDERECOS] = NIL
			If oObj:GETHEADER( "ADDRESSVIEW" ) //2
				HttpSession->PWST085Info[CONTACT_ENDERECOS] := oObj:oWSGETHEADERRESULT:OWSBRWHEADER
			Else
				HttpSession->PWST085APH[3] := PWSGetWSError()
			Endif
		Endif
	
		// Busca definição de Header de Telefones
		If Empty( HttpSession->PWST085APH[3] ) .AND. HttpSession->PWST085INFO[CONTACT_TELEFONES] = NIL
			If oObj:GETHEADER( "PHONEVIEW" ) //3
				HttpSession->PWST085Info[CONTACT_TELEFONES] := oObj:oWSGETHEADERRESULT:OWSBRWHEADER
			Else
				HttpSession->PWST085APH[3] := PWSGetWSError()
			Endif
		Endif
	
		If oObj:GETCONTACT( MYUSERCODE, HttpPost->CODTECERP, HttpPost->CODCONTACT )
			HttpSession->PWST085Info[CONTACT_OBJCONTACT] := oObj:oWSGETCONTACTRESULT
		Else
			HttpSession->PWST085APH[3] := PWSGetWSError()
		Endif
	Endif
	
	If !Empty( HttpSession->PWST085APH[3] )
		cHtml += ExecInPage( "PWST084" )
	Else
		If Len( HttpSession->PWST085Info[CONTACT_OBJCONTACT]:OWSADDRESSES:OWSADDRESSVIEW ) == 0
			aadd( HttpSession->PWST085Info[CONTACT_OBJCONTACT]:OWSADDRESSES:OWSADDRESSVIEW, CRMCUSTOMERCONTACT_ADDRESSVIEW():New() )
		EndIf
	
		nX := aScan(HttpSession->PWST085Info[CONTACT_OBJCONTACT]:OWSPHONES:OWSPHONEVIEW,{|x| x:cTYPEOFPHONE == "1"})
	
		If nX == 0
			aadd( HttpSession->PWST085Info[CONTACT_OBJCONTACT]:OWSPHONES:OWSPHONEVIEW, MTSUPPLIER_PHONEVIEW():New() )
			Atail(HttpSession->PWST085Info[CONTACT_OBJCONTACT]:OWSPHONES:OWSPHONEVIEW):cTYPEOFPHONE := "1"
		EndIf
	
		nX := aScan(HttpSession->PWST085Info[CONTACT_OBJCONTACT]:OWSPHONES:OWSPHONEVIEW,{|x| x:cTYPEOFPHONE == "2"})
	
		If nX == 0
			aadd( HttpSession->PWST085Info[CONTACT_OBJCONTACT]:OWSPHONES:OWSPHONEVIEW, MTSUPPLIER_PHONEVIEW():New() )
			Atail(HttpSession->PWST085Info[CONTACT_OBJCONTACT]:OWSPHONES:OWSPHONEVIEW):cTYPEOFPHONE := "2"
		EndIf

		nX := aScan(HttpSession->PWST085Info[CONTACT_OBJCONTACT]:OWSPHONES:OWSPHONEVIEW,{|x| x:cTYPEOFPHONE == "3"})
	
		If nX == 0
			aadd( HttpSession->PWST085Info[CONTACT_OBJCONTACT]:OWSPHONES:OWSPHONEVIEW, MTSUPPLIER_PHONEVIEW():New() )
			Atail(HttpSession->PWST085Info[CONTACT_OBJCONTACT]:OWSPHONES:OWSPHONEVIEW):cTYPEOFPHONE := "3"
		EndIf

		nX := aScan(HttpSession->PWST085Info[CONTACT_OBJCONTACT]:OWSPHONES:OWSPHONEVIEW,{|x| x:cTYPEOFPHONE == "4"})
	
		If nX == 0
			aadd( HttpSession->PWST085Info[CONTACT_OBJCONTACT]:OWSPHONES:OWSPHONEVIEW, MTSUPPLIER_PHONEVIEW():New() )
			Atail(HttpSession->PWST085Info[CONTACT_OBJCONTACT]:OWSPHONES:OWSPHONEVIEW):cTYPEOFPHONE := "4"
		EndIf

		HttpSession->PWST085Info[CONTACT_OBJCONTACT]:OWSPHONES:OWSPHONEVIEW := aSort(HttpSession->PWST085Info[CONTACT_OBJCONTACT]:OWSPHONES:OWSPHONEVIEW,,,{|x,y| x:CTYPEOFPHONE < y:CTYPEOFPHONE })

		aadd( aWebCols, { "CONTACTID", "D" } )
		aadd( aWebCols, "NAME" )
		aadd( aWebCols, "FEDERALID" )
		aadd( aWebCols, "EMAIL" )
		aadd( aWebCols, "HOMEPAGE" )
		aAdd( aWebCols, { "POSITION", "N", { "GETPOSITION", ;
												{ "CPOSITION", "CCODE" };
											}, ;
											{ "CCODE", "CDESCRIPTION", "NVALUE" } } )
		aadd( aWebCols, { "POSITIONDESCRIPTION", "D" } )
		aAdd( aWebCols, { "GROUP", "N", { "GETGROUP", ;
												{ "CGROUP", "CCODE" };
											}, ;
											{ "CCODE", "CDESCRIPTION", "NVALUE" } } )
		aadd( aWebCols, { "GROUPDESCRIPTION", "D" } )
		aAdd( aWebCols, { "DEPARTMENT", "N", { "GETDEPARTMENT", ;
												{ "CDEPARTMENT", "CCODE" };
											}, ;
											{ "CCODE", "CDESCRIPTION", "NVALUE" } } )
		aadd( aWebCols, { "DEPARTMENTDESCRIPTION", "D" } )

		GridLines( HttpSession->_ContactInfo[1], HttpSession->PWST085INFO[CONTACT_CADASTRO], HttpSession->PWST085INFO[CONTACT_OBJCONTACT], aWebCols, IIf( HttpPost->ACAO == "A", .T., .F. ), "H", , 1 )
		
		aadd( aJsGrid, GetJsGridLines() )
		
		aWebCols := {}
		
		aadd( aWebCols, "ADDRESS" )
		aadd( aWebCols, "ADDRESSNUMBER" )
		aadd( aWebCols, "DISTRICT" )
		aAdd( aWebCols, { "STATE", "N", { "GETUF", ;
												{ "CSTATE_1", "CCODE" };
											}, ;
											{ "CCODE", "CDESCRIPTION" } } )
		aadd( aWebCols, "ZIPCODE" )
		aadd( aWebCols, "ZONE" )

		For n := 1 To Len( HttpSession->PWST085INFO[CONTACT_OBJCONTACT]:OWSADDRESSES:OWSADDRESSVIEW )
			GridLines( HttpSession->_ContactInfo[2][n], HttpSession->PWST085INFO[CONTACT_ENDERECOS], HttpSession->PWST085INFO[CONTACT_OBJCONTACT]:OWSADDRESSES:OWSADDRESSVIEW[n], aWebCols, IIf( HttpPost->ACAO == "A", .T., .F. ), "H", Str( n, 1 ), 2 )
			
			aadd( aJsGrid, GetJsGridLines() )
		Next n
		
		GridLines( HttpSession->_ContactInfo[3][1], HttpSession->PWST085INFO[CONTACT_TELEFONES], HttpSession->PWST085INFO[CONTACT_OBJCONTACT]:OWSPHONES:OWSPHONEVIEW[1], {}, IIf( HttpPost->ACAO == "A", .T., .F. ), "H", "1", 2 )
		
		aadd( aJsGrid, GetJsGridLines() )

		For n := 2 To Len( HttpSession->PWST085INFO[CONTACT_OBJCONTACT]:OWSPHONES:OWSPHONEVIEW )
			aWebCols := {}
			aadd( aWebCols, "PHONENUMBER" )
			
			GridLines( HttpSession->_ContactInfo[3][n],	HttpSession->PWST085INFO[CONTACT_TELEFONES], HttpSession->PWST085INFO[CONTACT_OBJCONTACT]:OWSPHONES:OWSPHONEVIEW[n], aWebCols, IIf( HttpPost->ACAO == "A", .T., .F. ), "H", Str( n, 1 ), IIf( n == 4, 3, 2 ) )
			
			aadd( aJsGrid, GetJsGridLines() )
		Next n
		
		cHtml += ExecInPage( "PWST085" )
	EndIf
EndIf
	
WEB EXTENDED END

Return cHtml

/**********************************************************************
	Acao dos CONTATOS
**********************************************************************/
Web Function PWST086()

Local cHtml := ""
Local oObj := WSCRMCUSTOMERCONTACT():New()
Local oChk := WSCFGVALIDATION():NEW()

WEB EXTENDED INIT cHtml START "InSite"

WsChgUrl( @oObj, "CRMCUSTOMERCONTACT.apw" )
WsChgUrl( @oChk, "CFGVALIDATION.apw" )

If Empty( HttpSession->PWST085Info[CONTACT_OBJCONTACT] )
	HttpSession->PWST085Info[CONTACT_OBJCONTACT] := CRMCUSTOMERCONTACT_CONTACTVIEW():New()

	HttpSession->PWST085Info[CONTACT_OBJCONTACT]:OWSADDRESSES := CRMCUSTOMERCONTACT_ARRAYOFADDRESSVIEW():New()
	aadd( HttpSession->PWST085Info[CONTACT_OBJCONTACT]:OWSADDRESSES:oWSADDRESSVIEW, CRMCUSTOMERCONTACT_ADDRESSVIEW():New() )

	HttpSession->PWST085Info[CONTACT_OBJCONTACT]:OWSPHONES := CRMCUSTOMERCONTACT_ARRAYOFPHONEVIEW():New()
	aadd( HttpSession->PWST085Info[CONTACT_OBJCONTACT]:OWSPHONES:oWSPHONEVIEW, CRMCUSTOMERCONTACT_PHONEVIEW():New() )
	aadd( HttpSession->PWST085Info[CONTACT_OBJCONTACT]:OWSPHONES:oWSPHONEVIEW, CRMCUSTOMERCONTACT_PHONEVIEW():New() )
	aadd( HttpSession->PWST085Info[CONTACT_OBJCONTACT]:OWSPHONES:oWSPHONEVIEW, CRMCUSTOMERCONTACT_PHONEVIEW():New() )
	aadd( HttpSession->PWST085Info[CONTACT_OBJCONTACT]:OWSPHONES:oWSPHONEVIEW, CRMCUSTOMERCONTACT_PHONEVIEW():New() )
EndIf

PWSSetObjToPost( HttpSession->PWST085INFO[CONTACT_OBJCONTACT], HttpSession->PWST085INFO[1], HttpPost->aPost )
PWSSetObjToPost( HttpSession->PWST085INFO[CONTACT_OBJCONTACT]:OWSADDRESSES:OWSADDRESSVIEW[1], HttpSession->PWST085INFO[2], HttpPost->aPost, "1" )
PWSSetObjToPost( HttpSession->PWST085INFO[CONTACT_OBJCONTACT]:OWSPHONES:OWSPHONEVIEW[1], HttpSession->PWST085INFO[3], HttpPost->aPost, "1" )
PWSSetObjToPost( HttpSession->PWST085INFO[CONTACT_OBJCONTACT]:OWSPHONES:OWSPHONEVIEW[2], HttpSession->PWST085INFO[3], HttpPost->aPost, "2" )
PWSSetObjToPost( HttpSession->PWST085INFO[CONTACT_OBJCONTACT]:OWSPHONES:OWSPHONEVIEW[3], HttpSession->PWST085INFO[3], HttpPost->aPost, "3" )
PWSSetObjToPost( HttpSession->PWST085INFO[CONTACT_OBJCONTACT]:OWSPHONES:OWSPHONEVIEW[4], HttpSession->PWST085INFO[3], HttpPost->aPost, "4" )

HttpSession->PWST085INFO[CONTACT_OBJCONTACT]:OWSADDRESSES:OWSADDRESSVIEW[1]:cTYPEOFADDRESS := "1"

HttpSession->PWST085INFO[CONTACT_OBJCONTACT]:OWSPHONES:OWSPHONEVIEW[1]:cTYPEOFPHONE := "1"

HttpSession->PWST085INFO[CONTACT_OBJCONTACT]:OWSPHONES:OWSPHONEVIEW[2]:cTYPEOFPHONE := "2"
HttpSession->PWST085INFO[CONTACT_OBJCONTACT]:OWSPHONES:OWSPHONEVIEW[2]:cCOUNTRYAREACODE := HttpSession->PWST085INFO[CONTACT_OBJCONTACT]:OWSPHONES:OWSPHONEVIEW[1]:cCOUNTRYAREACODE
HttpSession->PWST085INFO[CONTACT_OBJCONTACT]:OWSPHONES:OWSPHONEVIEW[2]:cLOCALAREACODE := HttpSession->PWST085INFO[CONTACT_OBJCONTACT]:OWSPHONES:OWSPHONEVIEW[1]:cLOCALAREACODE

HttpSession->PWST085INFO[CONTACT_OBJCONTACT]:OWSPHONES:OWSPHONEVIEW[3]:cTYPEOFPHONE := "3"
HttpSession->PWST085INFO[CONTACT_OBJCONTACT]:OWSPHONES:OWSPHONEVIEW[3]:cCOUNTRYAREACODE := HttpSession->PWST085INFO[CONTACT_OBJCONTACT]:OWSPHONES:OWSPHONEVIEW[1]:cCOUNTRYAREACODE
HttpSession->PWST085INFO[CONTACT_OBJCONTACT]:OWSPHONES:OWSPHONEVIEW[3]:cLOCALAREACODE := HttpSession->PWST085INFO[CONTACT_OBJCONTACT]:OWSPHONES:OWSPHONEVIEW[1]:cLOCALAREACODE

HttpSession->PWST085INFO[CONTACT_OBJCONTACT]:OWSPHONES:OWSPHONEVIEW[4]:cTYPEOFPHONE := "4"
HttpSession->PWST085INFO[CONTACT_OBJCONTACT]:OWSPHONES:OWSPHONEVIEW[4]:cCOUNTRYAREACODE := HttpSession->PWST085INFO[CONTACT_OBJCONTACT]:OWSPHONES:OWSPHONEVIEW[1]:cCOUNTRYAREACODE
HttpSession->PWST085INFO[CONTACT_OBJCONTACT]:OWSPHONES:OWSPHONEVIEW[4]:cLOCALAREACODE := HttpSession->PWST085INFO[CONTACT_OBJCONTACT]:OWSPHONES:OWSPHONEVIEW[1]:cLOCALAREACODE

If HttpPost->ACAO == "A" .OR. HttpPost->ACAO == "I"
	//cUSERCODE,cCOUNTRY,cFEDERALID
	If !oChk:CHECKFEDERALID( "MSALPHA", "BRA", HttpSession->PWST085Info[CONTACT_OBJCONTACT]:cFEDERALID )
		Return PWSHTMLALERT( "", "Erro", "", "W_PWST085.APW?CODTECERP=" + HttpPost->CODTECERP + "&CODCONTACT=" + HttpPost->CODCONTACT + "&ACAO=" + HttpPost->ACAO )
	EndIf

	//cUSERCODE,cCUSTOMERID,oWSCONTACTVIEW
	oObj:cUSERCODE := MYUSERCODE
	oObj:cCUSTOMERID := HttpPost->CODTECERP
	oObj:oWSCONTACT := HttpSession->PWST085INFO[4]
	
	If oObj:PUTCONTACT()
		Return PWSHTMLALERT( "", "Dados Cadastrais - CONTATO", "Informações cadastradas com SUCESSO!", "W_PWST084.APW?CODTECERP=" + HttpPost->CODTECERP )
	Else
		Return PWSHTMLALERT( "", "Erro", "", "W_PWST085.APW?CODTECERP=" + HttpPost->CODTECERP + "&CODCONTACT=" + HttpPost->CODCONTACT + "&ACAO=" + HttpPost->ACAO )
	EndIf
EndIf

cHtml := W_PWST080()

WEB EXTENDED END

Return cHtml

/********************************************************************************/
Function fEnviaEmail( cSMTP, cConta, cSenha, cEmail, cSubject, cBody )

Local lRetorno := .T.

// Conecta com o Servidor SMTP
CONNECT SMTP SERVER cSMTP ;
	ACCOUNT cConta PASSWORD cSenha ;
	RESULT lRetorno

If lRetorno
	SEND MAIL FROM "portalprotheus@microsiga.com.br" ;
		TO cEmail SUBJECT cSubject ;
		BODY cBody ;
		RESULT lRetorno

		If !lRetorno
			GET MAIL ERROR cSmtpError
			Return PWSHTMLALERT( "", "Erro", cSmtpError, "W_PWST080.APW" )
		EndIf
		
		DISCONNECT SMTP SERVER
Else
	GET MAIL ERROR cSmtpError
	Return PWSHTMLALERT( "", "Erro", cSmtpError, "W_PWST080.APW" )
EndIf

Return lRetorno