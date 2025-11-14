#INCLUDE "PWSF0050.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBEX.CH"

//-------------------------------------------------------------------------------------------------------
// Tela de Seleção de Fornecedores - Para processamento de pedidos de compra
Web Function PWSF050()

Local cHtml := ""

WEB EXTENDED INIT cHtml START "InSite"

HTTPPOST->PWSF020FOR	:= GetUserFor()

HttpSession->PWSF020APH := {	STR0001 ,;	// Processamento de Pedidos //"Processamento de Pedidos de compra"
										"W_PWSF051.APW"	,;				// Proxima Tela
										""	} 									// Msg de Erro
	
If Len(HTTPPOST->PWSF020FOR) <= 1   

	HttpSession->PWSF020APH[3] := STR0002 //"Não há fornecedores a consultar."
	cHtml += ExecInPage( "PWSF020" )
	
ElseIF Len(HTTPPOST->PWSF020FOR) = 2

	// Apenas 1 fornecedor . Define a navegação para pular a tela de seleção de fornecedor
	
	HTTPPOST->CODFORERP	:= HTTPPOST->PWSF020FOR[2][2]
	
	cHtml += W_PWSF051()

Else

	// Mais de 1 fornecedor ? Chama tela de seleção de fornecedor
	
	cHtml += ExecInPage( "PWSF020" )

Endif

WEB EXTENDED END

Return cHtml


//-------------------------------------------------------------------------------------------------------
// Tela para escolha de pedidos de compras
Web Function PWSF051()

Local cHtml := ""
Local aWEBHeader := {}
Local oObj := WSMTSUPPLIERPURCHASEORDER():NEW()

Private cMsg := ""

WEB EXTENDED INIT cHtml START "InSite"

If Empty(HTTPSession->_BrwPedidos)
	HTTPSession->_BrwPedidos := {}
EndIf

If HTTPPOST->CODFORERP != Nil
	HttpSession->_CODFOR := HTTPPOST->CODFORERP
EndIf

If Empty(HttpPost->DataDe) .Or. Empty(HttpPost->DataAte)

	Return ExecInPage( "PWSF051" )

Else

	If Empty( HttpSession->FHEADER051_1 ) .Or. Empty( HttpSession->FHEADER051_2 ) .Or. Empty( HttpSession->FHEADER051_3 )
		HttpSession->FHEADER051_1 := {}
		HttpSession->FHEADER051_2 := {}
		HttpSession->FHEADER051_3 := {}

		If oObj:GETHEADER(1)
			HttpSession->FHEADER051_1 := oObj:oWSGETHEADERRESULT:OWSBRWHEADER

			If oObj:GETHEADER(2)
				HttpSession->FHEADER051_2 := oObj:oWSGETHEADERRESULT:OWSBRWHEADER

				If oObj:GETHEADER(3)
					HttpSession->FHEADER051_3 := oObj:oWSGETHEADERRESULT:OWSBRWHEADER
				Else
					PWSGetWSError()
				EndIf

			Else
				PWSGetWSError()
			EndIf

		Else
			PWSGetWSError()
		EndIf
	EndIf

	aAdd( aWEBHeader, "PURCHASEORDERID" )
	aAdd( aWEBHeader, "CONTACT" )
	aAdd( aWEBHeader, "CURRENCY" )
	aAdd( aWEBHeader, "REGISTERDATE" )

	GridHeader(	HTTPSession->_BrwPedidos ,;
					HttpSession->FHEADER051_1 ,;
					aWEBHeader )

	oObj:dDELIVERYDATEFROM	:= CtoD( HttpPost->DataDe )
	oObj:dDELIVERYDATETO 	:= CtoD( HttpPost->DataAte )

	If oObj:BRWPURCHASEORDER( GetUsrCode(), HttpSession->_CODFOR )

		HttpSession->_PEDIDOS := oObj:oWSBRWPURCHASEORDERRESULT:oWSPURCHASEORDERHEADERVIEW

		GridLines(	HTTPSession->_BrwPedidos ,;
						HttpSession->FHEADER051_1,;
						HttpSession->_PEDIDOS ,;
						aWEBHeader )
	Else
		cMsg := PWSGetWSError()
	EndIf

EndIf

cHtml += ExecInPage( "PWSF051" )

WEB EXTENDED END

Return cHtml


//-------------------------------------------------------------------------------------------------------
// Tela dos detalhes do pedido de compra
Web Function PWSF052()

Local cHtml := ""
Local aWEBHeader := {}
Local aWEBItens := {}
Local oObj := WSMTSUPPLIERPURCHASEORDER():NEW()

Private cMsg := ""

WEB EXTENDED INIT cHtml START "InSite"

If !Empty( HttpPost->radio )
	HTTPSession->_DetHPedidos := {}
	HTTPSession->_DetIPedidos := {}
	HTTPSession->_DetIDetPedidos := {}
	
	GridHeader(	HTTPSession->_DetHPedidos ,;
					HttpSession->FHEADER051_1 ,;
					aWEBHeader )
	
	If oObj:GETPURCHASEORDER( GetUsrCode(), HttpPost->radio, HttpSession->_CODFOR )
	
		GridLines(	HTTPSession->_DetHPedidos ,;
						HttpSession->FHEADER051_1,;
						oObj:oWSGETPURCHASEORDERRESULT:oWSPOHEADER ,;
						aWEBHeader )
	
		HTTPSession->_DetIDetPedidos := oObj:oWSGETPURCHASEORDERRESULT:oWSPOITEM:OWSPURCHASEORDERITEMVIEW
	
		aAdd( aWEBItens, "SEQUENTIALID" )
		aAdd( aWEBItens, "PRODUCTCODE" )
		aAdd( aWEBItens, "DESCRIPTIONPRODUCT" )
		aAdd( aWEBItens, "MEASUREUNIT" )
		aAdd( aWEBItens, "QUANTITY" )
		aAdd( aWEBItens, "UNITPRICE" )
		aAdd( aWEBItens, "TOTALVALUE" )
	
		GridHeader(	HTTPSession->_DetIPedidos ,;
					HttpSession->FHEADER051_2 ,;
					aWEBItens )
	
		GridLines(	HTTPSession->_DetIPedidos ,;
						HttpSession->FHEADER051_2,;
						oObj:oWSGETPURCHASEORDERRESULT:oWSPOITEM:OWSPURCHASEORDERITEMVIEW,;
						aWEBItens )
	
	Else
		cMsg := PWSGetWSError()
	EndIf

EndIf	

cHtml += ExecInPage( "PWSF052" )

WEB EXTENDED END

Return cHtml


//-------------------------------------------------------------------------------------------------------
// Tela dos detalhes do item do pedido de compra
Web Function PWSF053()

Local cHtml := ""
Local aWEBItens := {}
Local aWEBTaxas := {}

WEB EXTENDED INIT cHtml START "InSite"

	HTTPPost->_DetTmpI := {}

	GridHeader(	HTTPPost->_DetTmpI ,;
					HttpSession->FHEADER051_2 ,;
					aWEBItens )

	GridLines(	HTTPPost->_DetTmpI ,;
					HttpSession->FHEADER051_2,;
					HttpSession->_DetIDetPedidos[ Val(HttpPost->radio)-1 ],;
					aWEBItens )

	HTTPPost->_DetTmpT := {}

	GridHeader(	HTTPPost->_DetTmpT ,;
					HttpSession->FHEADER051_3 ,;
					aWEBTaxas )

	GridLines(	HTTPPost->_DetTmpT ,;
					HttpSession->FHEADER051_3,;
					HttpSession->_DetIDetPedidos[ Val(HttpPost->radio)-1 ]:OWSTAXES:OWSTAXESVIEW,;
					aWEBTaxas )

	cHtml += ExecInPage( "PWSF053" )

WEB EXTENDED END

Return cHtml