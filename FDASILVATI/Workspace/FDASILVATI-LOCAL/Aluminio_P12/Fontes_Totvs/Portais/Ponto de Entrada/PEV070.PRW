User Function PEV070()


Local aReturn 	:= {}


		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Campos a serem mostrados             									Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			aAdd( aReturn, { "CUSTOMERCODE", "N", { "BRWCUSTOMER", ;
																		{ "CCUSTOMERCODE", "CCODE" }, ;
																	{ "CUNITCUSTOMERCODE", "CUNIT" } ;
																	}, ;
																	{ "CCODE", "CUNIT", "CDESCRIPTION" } } )
			aAdd( aReturn, "UNITCUSTOMERCODE" )


Return aReturn