User Function PEF065()

Local cParam 	:= PARAMIXB[1]
Local aReturn 	:= {}         

Do Case
	Case cParam == 1
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Campos a serem mostrados             									Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		aAdd( aReturn, { "QUOTEID", "D" } )
		aAdd( aReturn, { "PROPOSALID", "D" } )
		aAdd( aReturn, { "SUPPLIER", "D" } )
		aAdd( aReturn, "REGISTERDATE" )
		aAdd( aReturn, "CONTACT" )
		aAdd( aReturn, { "PAYMENTPLANCODE", "N", { "BRWPAYMENTPLAN", ;
													{ "CPAYMENTPLANCODE", "CPAYMENTPLANCODE" } ;
													}, ;
													{ "CPAYMENTPLANCODE", "CDESCRIPTIONPAYMENTPLAN" } } )
		aAdd( aReturn, "CURRENCY" )
		aAdd( aReturn, "CURRENCYRATE" )
		aAdd( aReturn, "DISCOUNTINCASCADE1" )
		aAdd( aReturn, "DISCOUNTINCASCADE2" )
		aAdd( aReturn, "DISCOUNTINCASCADE3" )
		aAdd( aReturn, { "QUOTESTATUS", "D" } )
	Case cParam == 2     
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Campos a serem mostrados             									Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		aAdd( aReturn, { "PRODUCTCODE", "N", 0, .F. } )
		aAdd( aReturn, { "DESCRIPTIONPRODUCT", "N", 0, .F. } )
		aAdd( aReturn, { "QUANTITY", "N", 0, .F. } )
		aAdd( aReturn, { "UNITPRICE", "N", 3 } )
		aAdd( aReturn, { "DELIVERYDATE", "N", 8 } )
		aAdd( aReturn, { "DISCOUNTPERCENT", "N", 3 } )
		aAdd( aReturn, { "DISCOUNTVALUE", "N", 3 } )
		aAdd( aReturn, { "TOTALVALUE", "N", 5, .T. } )
EndCase
						
Return aReturn