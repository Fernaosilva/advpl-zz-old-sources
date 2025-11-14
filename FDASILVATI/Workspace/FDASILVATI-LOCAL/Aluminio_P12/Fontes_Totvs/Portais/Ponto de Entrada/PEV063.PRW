User Function PEV063()

Local cParam 	:= PARAMIXB[1]
Local aReturn 	:= {}

Do Case
	Case cParam == 1
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Campos a serem mostrados             									Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды                    
			aadd( aReturn, "CODE" )
			aadd( aReturn, "DESCRIPTION" )
			aadd( aReturn, "VALUE"	)
	Case cParam == 2
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Campos a serem mostrados             									Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			aadd( aReturn, "CODE" )
			aadd( aReturn, "DESCRIPTION" )
			aadd( aReturn, "VALUE"	)
	Case cParam == 3
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Campos a serem mostrados             									Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			aadd( aReturn, "CODE" )
			aadd( aReturn, "DESCRIPTION" )
			aadd( aReturn, "VALUE"	)

	Case cParam == 4
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Campos a serem mostrados             									Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			aadd( aReturn, "CODE" )
			aadd( aReturn, "DESCRIPTION" )
			aadd( aReturn, "VALUE"	)

EndCase

Return aReturn