User Function PEV083()

Local cParam 	:= PARAMIXB[1]
Local aReturn 	:= {}

Do Case
	Case cParam == 1
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Campos a serem mostrados             									Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		aAdd( aReturn, { "BUDGETID", "D" } )
		aAdd( aReturn, { "REGISTERDATE", "D" } )
		aAdd( aReturn, { "CUSTOMERCODE", "N", { "BRWCUSTOMER", ;
														{ "CCUSTOMERCODE", "CCODE" }, ;
														{ "CCUSTOMERUNIT", "CUNIT" } ;
													}, ;
													{ "CCODE", "CUNIT", "CDESCRIPTION" } } )
		aAdd( aReturn, "CUSTOMERUNIT" )
		aAdd( aReturn, { "DELIVERYCUSTOMER", "N", { "BRWCUSTOMER", ;
														{ "CDELIVERYCUSTOMER", "CCODE" }, ;
														{ "CDELIVERYUNITCODE", "CUNIT" } ;
													}, ;
													{ "CCODE", "CUNIT", "CDESCRIPTION" } } )
		aAdd( aReturn, "DELIVERYUNITCODE" )
		aAdd( aReturn, { "PAYMENTPLANCODE", "N", { "BRWPAYMENTPLAN", ;
																{ "CPAYMENTPLANCODE", "CPAYMENTPLANCODE" } ;
															}, ;
															{ "CPAYMENTPLANCODE", "CDESCRIPTIONPAYMENTPLAN" } } )
		aAdd( aReturn, { "PRICELISTCODE", "D" } )
		aAdd( aReturn, { "DISCOUNT1", "D" } )
		aAdd( aReturn, { "DISCOUNT2", "D" } )
		aAdd( aReturn, { "DISCOUNT3", "D" } )
		aAdd( aReturn, { "DISCOUNT4", "D" } )
		aAdd( aReturn, "QUOTATIONORORDERID" )
		aAdd( aReturn, { "FREIGHTVALUE", "D" } )
		aAdd( aReturn, { "INSURANCEVALUE", "D" } )
		aAdd( aReturn, { "ADDITIONALEXPENSEVALUE", "D" } )
		aAdd( aReturn, { "INDEPENDENTFREIGHT", "D" } )
		aAdd( aReturn, { "EXPIRATIONDATE", "D" } )
		aAdd( aReturn, { "INDEMNITYVALUE", "D" } )
		aAdd( aReturn, { "INDEMNITYPERCENTAGE", "D" } )
		aAdd( aReturn, { "DESCRIPTIONSTATUS", "D" } )
		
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
		aAdd( aReturn, { "CUSTOMERBUDGETID", "N", 5 } )
		aAdd( aReturn, { "NETTOTAL", "N", 0, .F. } )
EndCase

Return aReturn