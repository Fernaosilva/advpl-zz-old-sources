User Function PEC112()

Local cParam 	:= PARAMIXB[1]
Local aReturn 	:= {}

Do Case
	Case cParam == 1
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Campos a serem mostrados             									Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			aAdd( aReturn, "CODE" )
			aAdd( aReturn, "DESCRIPTION" )
			
	Case cParam == 2
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Campos a serem mostrados             									Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			aAdd( aReturn, "CODE" )
			aAdd( aReturn, "DESCRIPTION" )
			
	Case cParam == 3
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Campos a serem mostrados             									Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			aAdd( aReturn, "INVOICENUMBER" ) //ESTE PARAMETRO NAO PODE SER TIRADO
			aAdd( aReturn, "SERIALNUMBER" )  //ESTE PARAMETRO NAO PODE SER TIRADO
			aAdd( aReturn, "INVOICETYPE" )   //ESTE PARAMETRO NAO PODE SER TIRADO
			aAdd( aReturn, "REGISTERDATE" )
			aAdd( aReturn, "DELIVERYDATE" )
			aAdd( aReturn, "EXPENSESVALUE" )
			aAdd( aReturn, "FREIGHTVALUE" )
			aAdd( aReturn, "INSURANCEVALUE" )
			aAdd( aReturn, "TOTALVALUE" ) 
			
	Case cParam == 4
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Campos a serem mostrados             									Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			aAdd( aReturn, "CODE" )
			aAdd( aReturn, "DESCRIPTION" )
EndCase

Return aReturn