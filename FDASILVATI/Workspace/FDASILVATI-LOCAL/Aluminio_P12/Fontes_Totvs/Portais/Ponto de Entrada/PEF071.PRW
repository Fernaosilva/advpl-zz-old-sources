User Function PEF071()

Local cParam 	:= PARAMIXB[1]
Local aReturn 	:= {}         

Do Case
	Case cParam == 1
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Campos a serem mostrados             									³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aAdd( aReturn, "SERIALNUMBER" )
		aAdd( aReturn, "INVOICENUMBER" )
		aAdd( aReturn, { "DOCUMENTTYPE", "D" } )
		aAdd( aReturn, { "INVOICETYPE", "D" } )
		aAdd( aReturn, "REGISTERDATE" )
		aAdd( aReturn, "INVOICEDATE" )
		aAdd( aReturn, "DELIVERYDATE" )
		aAdd( aReturn, "EXPENSESVALUE" )
		aAdd( aReturn, "INSURANCEVALUE" )
		aAdd( aReturn, "FREIGHTVALUE" )
	Case cParam == 2     
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Campos a serem mostrados             									³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aAdd( aReturn, { "CODE", "N", { "GETCARRIER", ;
											{ "CCODE_1", "CCODE" }, ;
											{ "CDESCRIPTION_1", "CDESCRIPTION" } ;
										}, ;
										{ "CCODE", "CDESCRIPTION" } } )
		aAdd( aReturn, "DESCRIPTION" )
	Case cParam == 3     
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Campos a serem mostrados             									³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aAdd( aReturn, { "TAXCODE", IIf( nPos > 0, "D", "N" ), { "BRWTAXES", ;
															{ "CTAXCODE_6", "CCODE" } ;
														 }, ;
														 { "CCODE", "CDESCRIPTION" } } )
		aAdd( aReturn, "TAXBASE" )
		aAdd( aReturn, "TAXRATE" )
		aAdd( aReturn, "TAXAMOUNT" )
EndCase
						
Return aReturn