User Function PEV193A()

Local cParam 	:= PARAMIXB[1]
Local aReturn 	:= {}

Do Case
	Case cParam == 1
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Campos a serem mostrados             									Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			aAdd( aReturn, "ITEM" )
			aAdd( aReturn, "PRODUCTCODE" )
			aAdd( aReturn, "QUANTITY" )
			aAdd( aReturn, "UNITVALUE" )
			aAdd( aReturn, "TOTALVALUE" )
	Case cParam == 2
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Campos a serem mostrados             									Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			aAdd( aReturn, "ITEM" )
			aAdd( aReturn, "PRODUCTCODE" )
			aAdd( aReturn, "QUANTITY" )
			aAdd( aReturn, "UNITVALUE" )
			aAdd( aReturn, "TOTALVALUE" )
			
	
EndCase

Return aReturn