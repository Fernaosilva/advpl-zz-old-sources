User Function PEV153()

Local cParam 	:= PARAMIXB[1]
Local aReturn 	:= {}

Do Case
	Case cParam == 1
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Campos a serem mostrados             									Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			aAdd( aReturn, "COMPETITORCODE" )
			aAdd( aReturn, "PRICE" )
			aAdd( aReturn, "CURRENCY" )
			aAdd( aReturn, "CRITICALSUCCESSFACTOR" )
			aAdd( aReturn, "CRITICALFAILUREFACTOR" )
	Case cParam == 2
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Campos a serem mostrados             									Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			aAdd( aReturn, "COMPETITORCODE" )
			aAdd( aReturn, "PRICE" )
			aAdd( aReturn, "CURRENCY" )
			aAdd( aReturn, "CRITICALSUCCESSFACTOR" )
			aAdd( aReturn, "CRITICALFAILUREFACTOR" )

EndCase

Return aReturn