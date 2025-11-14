User Function PEC073()

Local cParam := PARAMIXB[1]
Local aReturn  := {}
 

Do Case
	Case cParam == 1
		AAdd( aReturn, { "ORDERID", "D" } )
		AAdd( aReturn, { "ORDERTYPECODE", "D" } )               		//C5_REAJUST
		AAdd( aReturn, { "CUSTOMERCODE", "D" } )               			//C5_TIPLIB
	Case cParam == 2
		AAdd( aReturn, { "ORDERID", "D" } )          					//C6_PEDCLI
		AAdd( aReturn, { "ORDERITEM", "D" } )                 			//C6_ENTREG
		AAdd( aReturn, { "PRODUCTID", "D" } )           				//C6_DESCONT
		AAdd( aReturn, { "C6_QTDENT", "N", { "GETCARRIER", ;
											{ "CCARRIERCODE", "CCODE" } ;
											}, ;
											{ "CCODE", "CDESCRIPTION" } } )
	Case cParam == 3
EndCase

Return aReturn