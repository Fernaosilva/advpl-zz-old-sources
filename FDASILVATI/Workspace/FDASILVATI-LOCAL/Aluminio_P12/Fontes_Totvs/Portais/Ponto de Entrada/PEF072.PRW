User Function PEF072()

Local cParam 	:= PARAMIXB[1]
Local aReturn 	:= {}         

Do Case
	Case cParam == 1

	Case cParam == 2     
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Campos a serem mostrados             									Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		aAdd( aReturn, { "PURCHASEORDERID", "N", { "BRWPURCHASEORDER", ;
														{ "CPURCHASEORDERID", "CPURCHASEORDERID" } ;
													}, ;
													{ "CPURCHASEORDERID" } } )
	Case cParam == 3     
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Campos a serem mostrados             									Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		aAdd( aReturn, { "PRODUCTCODE", "N", { "GETCATALOG", ;
																			{ "CPRODUCTCODE", "CPRODUCTCODE" }, ;
																			{ "CDESCRIPTIONPRODUCT", "CDESCRIPTION" } ;
																		}, ;
																		{ "CPRODUCTCODE", "CDESCRIPTION" } } )
		aAdd( aReturn, { "DESCRIPTIONPRODUCT", "D" } )
		aAdd( aReturn, "QUANTITY" )
EndCase
						
Return aReturn