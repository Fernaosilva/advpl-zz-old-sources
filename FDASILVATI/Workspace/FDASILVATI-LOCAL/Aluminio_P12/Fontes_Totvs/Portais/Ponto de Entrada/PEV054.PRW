User Function PEV054()

Local aReturn 	:= {}   
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Campos a serem mostrados             									Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды                
              
		aAdd( aReturn, "INVOICENUMBER" ) //ESTE PARAMETRO NAO PODE SER TIRADO
		aAdd( aReturn, "SERIALNUMBER" )  //ESTE PARAMETRO NAO PODE SER TIRADO
		aAdd( aReturn, "INVOICETYPE" )   //ESTE PARAMETRO NAO PODE SER TIRADO
		aAdd( aReturn, "DOCUMENTTYPE" )
		aAdd( aReturn, "INVOICEDATE" )
		aAdd( aReturn, "EXPENSESVALUE" )
	
		

Return aReturn