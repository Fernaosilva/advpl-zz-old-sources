User Function PEV193()

Local cParam 	:= PARAMIXB[1]
Local aReturn 	:= {}

Do Case
	Case cParam == 1
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Campos a serem mostrados             									Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		aAdd( aReturn, { "SELLERCODE", "D" } )
		aAdd( aReturn, "REGISTERDATE" )
		aAdd( aReturn, "CONTACTSEQUENCE" )
		aAdd( aReturn, { "CUSTOMERCODE", "N", { "BRWCUSTOMER", ;
														{ "CCUSTOMERCODE", "CCODE" }, ;
														{ "CCUSTOMERUNIT", "CUNIT" } ;
													}, ;
													{ "CCODE", "CUNIT", "CDESCRIPTION" } } )
		aAdd( aReturn, "CUSTOMERUNIT" )
		aAdd( aReturn, "EVENTCODE" )
		aAdd( aReturn, "OPPORTUNITYID" )
	Case cParam == 2
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Campos a serem mostrados             									Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			aAdd( aReturn, { "PRODUCTCODE", "N", { "GETCATALOG", ;
														{ "CPRODUCTCODE", "CPRODUCTCODE" } ;
													}, ;
													{ "CPRODUCTCODE", "CDESCRIPTION" } } )
			aAdd( aReturn, "QUANTITY" )
			aAdd( aReturn, "UNITVALUE" )
			aAdd( aReturn, { "TOTALVALUE", "D" } )
			
	Case cParam == 3
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Campos a serem mostrados             									Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		
		aAdd( aReturn, "SELLERCODE" )
		aAdd( aReturn, "REGISTERDATE" )
		aAdd( aReturn, "CONTACTSEQUENCE" )
		aAdd( aReturn, "CUSTOMERCODE" )
		aAdd( aReturn, "CUSTOMERUNIT" )
		aAdd( aReturn, "EVENTCODE" )
		aAdd( aReturn, "OPPORTUNITYID" )                
	
	
EndCase

Return aReturn