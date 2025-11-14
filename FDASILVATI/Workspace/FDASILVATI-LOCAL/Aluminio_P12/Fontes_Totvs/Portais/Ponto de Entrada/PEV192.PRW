User Function PEV192()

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
		aAdd( aReturn, { "SELLERCODE", "D" } )
		aAdd( aReturn, { "REGISTERDATE", "D" } )
		aAdd( aReturn, { "CONTACTSEQUENCE", "D" } )
		aAdd( aReturn, { "CUSTOMERCODE", "N", { "BRWCUSTOMER", ;
														{ "CCUSTOMERCODE", "CCODE" }, ;
														{ "CCUSTOMERUNIT", "CUNIT" } ;
													}, ;
													{ "CCODE", "CUNIT", "CDESCRIPTION" } } )
		aAdd( aReturn, "CUSTOMERUNIT" )
		aAdd( aReturn, "EVENTCODE" )
		aAdd( aReturn, "OPPORTUNITYID" )
	
EndCase

Return aReturn