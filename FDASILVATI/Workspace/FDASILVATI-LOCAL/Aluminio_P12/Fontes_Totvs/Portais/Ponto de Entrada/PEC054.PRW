User Function PEC054()

Local cParam 	:= PARAMIXB[1]
Local aReturn 	:= {}

Do Case
	Case cParam == 1
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Campos a serem mostrados             									Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		aAdd( aReturn, { "ORDERID", "D" } )
		aAdd( aReturn, { "CUSTOMERCODE", "D" } )
		aAdd( aReturn, { "CUSTOMERUNIT", "D" } )
		aAdd( aReturn, { "DELIVERYCUSTOMER", "D" } )
		aAdd( aReturn, { "DELIVERYUNITCODE", "D" } )
		aAdd( aReturn, { "CARRIERCODE", "N", { "GETCARRIER", ;
												{ "CCARRIERCODE", "CCODE" } ;
												}, ;
												{ "CCODE", "CDESCRIPTION" } } )
		aAdd( aReturn, { "PAYMENTPLANCODE", "D"  } )
		aAdd( aReturn, { "PRICELISTCODE", "D" } )
		aAdd( aReturn, { "DISCOUNT1", "D" } )
		aAdd( aReturn, { "DISCOUNT2", "D" } )
		aAdd( aReturn, { "DISCOUNT3", "D" } )
		aAdd( aReturn, { "DISCOUNT4", "D" } )
		aAdd( aReturn, "BANKCODE" )
		aAdd( aReturn, { "FINANCIALDISCOUNT", "D" } )
		aAdd( aReturn, { "REGISTERDATE", "D" } )
		aAdd( aReturn, "BIDNUMBER" )
		aAdd( aReturn, { "FREIGHTVALUE", "D" } )
		aAdd( aReturn, { "INSURANCEVALUE", "D" } )
		aAdd( aReturn, { "ADDITIONALEXPENSEVALUE", "D" } )
		aAdd( aReturn, { "INDEPENDENTFREIGHT", "D" } )
		aAdd( aReturn, { "ADJUSTMENTTYPE", "D" } )
		aAdd( aReturn, { "SALESORDERCURRENCY", "D" } )
		aAdd( aReturn, { "NETWEIGHT", "D" } )
		aAdd( aReturn, { "GROSSWEIGHT", "D" } )
		aAdd( aReturn, { "REDELIVERYCARRIERCODE", "D" } )
		aAdd( aReturn, { "FINANCIALINCREASE", "D" } )
		aAdd( aReturn, { "INVOICEMESSAGE", "D" } )
		aAdd( aReturn, { "STANDARDMESSAGE1", "D" } )
		aAdd( aReturn, { "INDEMNITYVALUE", "D" } )
		aAdd( aReturn, { "INDEMNITYPERCENTAGE", "D" } )
	Case cParam == 2
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Campos a serem mostrados             									Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		aAdd( aReturn, { "PRODUCTID", "N", { "GETCATALOG", ;
														{ "CPRODUCTID", "CPRODUCTCODE" } ;
													}, ;
													{ "CPRODUCTCODE", "CDESCRIPTION" }, 13 } )
		aAdd( aReturn, { "PRODUCTDESCRIPTION", "N", 0, .F. } )
		aAdd( aReturn, { "QUANTITY", "N", 3 } )
		aAdd( aReturn, { "NETUNITPRICE", "N", 0, .F. } )
		aAdd( aReturn, { "CUSTOMERORDERNUMBER", "N", 5 } )
		aAdd( aReturn, { "NETTOTAL", "N", 0, .F. } )
EndCase

Return aReturn