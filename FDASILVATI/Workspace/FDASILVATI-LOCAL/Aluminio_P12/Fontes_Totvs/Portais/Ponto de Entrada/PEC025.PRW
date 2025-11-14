User Function PEC025()

Local cParam 	:= PARAMIXB[1]
Local aReturn 	:= {}

Do Case
	Case cParam == 1
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Campos a serem mostrados             									Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		aadd( aReturn , "PAIDDATE" )
		aadd( aReturn , "HISTORY" )
		aadd( aReturn , "CURRENCYSIMBOL" )
		aadd( aReturn , "CURRENCYVALUEPAID" )
	Case cParam == 2
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Campos a serem mostrados             									Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		aadd( aReturn , "PAIDDATE" )
		aadd( aReturn , "HISTORY" )
		aadd( aReturn , "CURRENCYSIMBOL" )
		aadd( aReturn , "CURRENCYVALUEPAID" )
EndCase

Return aReturn