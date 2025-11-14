User Function PEC041()

Local cParam 	:= PARAMIXB[1]
Local aReturn 	:= {}

Do Case
	Case cParam == 1
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Campos a serem mostrados             									Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		aAdd( aReturn, { "CUSTOMERCODE", "D" } )
		aAdd( aReturn, { "UNITCUSTOMERCODE", "D" } )
		aAdd( aReturn, "NAME" )
		aAdd( aReturn, "NICKNAME" )
		aAdd( aReturn, "FEDERALID" )
		aAdd( aReturn, "STATEID" )
		aAdd( aReturn, "DISTRICTID" )
		aAdd( aReturn, "HOMEPAGE" )
		aAdd( aReturn, "EMAIL" )
	Case cParam == 2
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Campos a serem mostrados             									Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
                     
		aAdd( aReturn, "ADDRESS" )
		aAdd( aReturn, "ADDRESSNUMBER" )
		aAdd( aReturn, "DISTRICT" )
		aAdd( aReturn, { "STATE", "N", { "GETUF", ;
														{ "CSTATE_1", "CCODE" };
													}, ;
													{ "CCODE", "CDESCRIPTION" } } )
		aAdd( aReturn, "ZIPCODE" )
		aAdd( aReturn, "ZONE" )

	Case cParam == 3
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Campos a serem mostrados             									Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		aAdd( aReturn, "ADDRESS" )
		aAdd( aReturn, "ADDRESSNUMBER" )
		aAdd( aReturn, "DISTRICT" )
		aAdd( aReturn, { "STATE", "N", { "GETUF", ;
														{ "CSTATE_2", "CCODE" };
													}, ;
													{ "CCODE", "CDESCRIPTION" } } )
		aAdd( aReturn, "ZIPCODE" )
		aAdd( aReturn, "ZONE" )
		
	Case cParam == 4
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Campos a serem mostrados             									Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		aAdd( aReturn, "ADDRESS" )
		aAdd( aReturn, "ADDRESSNUMBER" )
		aAdd( aReturn, "DISTRICT" )
		aAdd( aReturn, { "STATE", "N", { "GETUF", ;
														{ "CSTATE_3", "CCODE" };
													}, ;
													{ "CCODE", "CDESCRIPTION" } } )
		aAdd( aReturn, "ZIPCODE" )
		aAdd( aReturn, "ZONE" )
	
	Case cParam == 5
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Campos a serem mostrados             									Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		aAdd( aReturn, "COUNTRYAREACODE" )
		aAdd( aReturn, "LOCALAREACODE" )
		aAdd( aReturn, "PHONENUMBER" )    
		
	Case cParam == 6
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Campos a serem mostrados             									Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		aAdd( aReturn, "PHONENUMBER" )

EndCase

Return aReturn