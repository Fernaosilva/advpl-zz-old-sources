User Function PEC045()

Local cParam 	:= PARAMIXB[1]
Local aReturn 	:= {}

Do Case
	Case cParam == 1
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Campos a serem mostrados             									Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		aadd( aReturn, "NAME" )
		aadd( aReturn, "FEDERALID" )
		aadd( aReturn, "EMAIL" )
		aadd( aReturn, "HOMEPAGE" )
		aAdd( aReturn, { "POSITION", "N", { "GETPOSITION", ;
											{ "CPOSITION", "CCODE" };
										}, ;
										{ "CCODE", "CDESCRIPTION", "NVALUE" } } )
		aadd( aReturn, { "POSITIONDESCRIPTION", "D" } )
		aAdd( aReturn, { "GROUP", "N", { "GETGROUP", ;
											{ "CGROUP", "CCODE" };
										}, ;
										{ "CCODE", "CDESCRIPTION", "NVALUE" } } )
		aadd( aReturn, { "GROUPDESCRIPTION", "D" } )
		aAdd( aReturn, { "DEPARTMENT", "N", { "GETDEPARTMENT", ;
											{ "CDEPARTMENT", "CCODE" };
										}, ;
										{ "CCODE", "CDESCRIPTION", "NVALUE" } } )
		aadd( aReturn, { "DEPARTMENTDESCRIPTION", "D" } )
	Case cParam == 2
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Campos a serem mostrados             									Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
                     
		aadd( aReturn, "ADDRESS" )
		aadd( aReturn, "ADDRESSNUMBER" )
		aadd( aReturn, "DISTRICT" )
		aAdd( aReturn, { "STATE", "N", { "GETUF", ;
											{ "CSTATE_1", "CCODE" };
										}, ;
										{ "CCODE", "CDESCRIPTION" } } )
		aadd( aReturn, "ZIPCODE" )
		aadd( aReturn, "ZONE" )

	Case cParam == 3
		
		
	Case cParam == 4
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Campos a serem mostrados             									Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		aadd( aReturn, "PHONENUMBER") 
	
	Case cParam == 5
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Campos a serem mostrados             									Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		aadd( aReturn, { "CONTACTID", "D" } )
		aadd( aReturn, "NAME" )
		aadd( aReturn, "FEDERALID" )
		aadd( aReturn, "EMAIL" )
		aadd( aReturn, "HOMEPAGE" )
		aAdd( aReturn, { "POSITION", "N", { "GETPOSITION", ;
												{ "CPOSITION", "CCODE" };
											}, ;
											{ "CCODE", "CDESCRIPTION", "NVALUE" } } )
		aadd( aReturn, { "POSITIONDESCRIPTION", "D" } )
		aAdd( aReturn, { "GROUP", "N", { "GETGROUP", ;
												{ "CGROUP", "CCODE" };
											}, ;
											{ "CCODE", "CDESCRIPTION", "NVALUE" } } )
		aadd( aReturn, { "GROUPDESCRIPTION", "D" } )
		aAdd( aReturn, { "DEPARTMENT", "N", { "GETDEPARTMENT", ;
												{ "CDEPARTMENT", "CCODE" };
											}, ;
											{ "CCODE", "CDESCRIPTION", "NVALUE" } } )
		aadd( aReturn, { "DEPARTMENTDESCRIPTION", "D" } )   
		
	Case cParam == 6
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Campos a serem mostrados             									Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		aadd( aReturn, "ADDRESS" )
		aadd( aReturn, "ADDRESSNUMBER" )
		aadd( aReturn, "DISTRICT" )
		aAdd( aReturn, { "STATE", "N", { "GETUF", ;
												{ "CSTATE_1", "CCODE" };
											}, ;
											{ "CCODE", "CDESCRIPTION" } } )
		aadd( aReturn, "ZIPCODE" )
		aadd( aReturn, "ZONE" )  

	Case cParam == 7
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Campos a serem mostrados             									Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		aadd( aReturn, "ADDRESS" )
		aadd( aReturn, "ADDRESSNUMBER" )
		aadd( aReturn, "DISTRICT" )
		aAdd( aReturn, { "STATE", "N", { "GETUF", ;
												{ "CSTATE_1", "CCODE" };
											}, ;
											{ "CCODE", "CDESCRIPTION" } } )
		aadd( aReturn, "ZIPCODE" )
		aadd( aReturn, "ZONE" )  

	Case cParam == 8
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Campos a serem mostrados             									Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		aadd( aReturn, "PHONENUMBER") 

EndCase

Return aReturn