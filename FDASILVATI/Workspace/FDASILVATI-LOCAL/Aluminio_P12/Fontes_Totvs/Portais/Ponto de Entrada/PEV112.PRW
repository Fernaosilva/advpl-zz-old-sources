User Function PEV112()

Local cParam 	:= PARAMIXB[1]
Local aReturn 	:= {}

Do Case
	Case cParam == 1
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Campos a serem mostrados             									Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			
	Case cParam == 2
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Campos a serem mostrados             									Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			aAdd( aReturn, "SUBJECT" )
			aAdd( aReturn, "EVENTDATE" )
			aAdd( aReturn, "STARTTIME" )
			aAdd( aReturn, "ENDTIME" )
			aAdd( aReturn, "NOTE" )
			aAdd( aReturn, { "CUSTOMERCODE", "N", { "BRWCUSTOMER", ;
														{ "CCUSTOMERCODE", "CCODE" }, ;
														{ "CUNITCUSTOMERCODE", "CUNIT" } ;
													}, ;
													{ "CCODE", "CUNIT", "CDESCRIPTION" } } )
			aAdd( aReturn, "UNITCUSTOMERCODE" )
			aAdd( aReturn, "PROSPECTCODE" )
			aAdd( aReturn, "UNITPROSPECTCODE" )
			aAdd( aReturn, "OPORTUNITY" )
			aAdd( aReturn, "CONTACT" )
	Case cParam == 3
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Campos a serem mostrados             									Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			aAdd( aReturn, "SUBJECT" )
			aAdd( aReturn, "EVENTDATE" )
			aAdd( aReturn, "STARTTIME" )
			aAdd( aReturn, "ENDTIME" )
			aAdd( aReturn, "NOTE" )
			aAdd( aReturn, { "CUSTOMERCODE", "N", { "BRWCUSTOMER", ;
														{ "CCUSTOMERCODE", "CCODE" }, ;
														{ "CUNITCUSTOMERCODE", "CUNIT" } ;
													}, ;
													{ "CCODE", "CUNIT", "CDESCRIPTION" } } )
			aAdd( aReturn, "UNITCUSTOMERCODE" )
			aAdd( aReturn, "PROSPECTCODE" )
			aAdd( aReturn, "UNITPROSPECTCODE" )
			aAdd( aReturn, "OPORTUNITY" )
			aAdd( aReturn, "CONTACT" )
			
		Case cParam == 4
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Campos a serem mostrados             									Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			
EndCase

Return aReturn