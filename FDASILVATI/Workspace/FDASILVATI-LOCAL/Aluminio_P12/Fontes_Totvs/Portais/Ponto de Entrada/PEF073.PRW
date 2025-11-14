User Function PEF073()

Local cParam 	:= PARAMIXB[1]
Local aReturn 	:= {}         

Do Case
	Case cParam == 1
	Case cParam == 2	
	Case cParam == 3     
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Campos a serem mostrados             									³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
			aAdd( aReturn, { "TAXCODE", IIf( nPosImposto > 0, "D", "N" ), { "BRWTAXES", ;
																		{ "CTAXCODE", "CCODE" } ;
																	 }, ;
																	 { "CCODE", "CDESCRIPTION" } } )
			aAdd( aReturn, "TAXBASE" )
			aAdd( aReturn, "TAXRATE" )
			aAdd( aReturn, "TAXAMOUNT" )
							
EndCase
						
Return aReturn