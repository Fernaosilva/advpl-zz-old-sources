User Function PEV033()

Local nParam	:= PARAMIXB[1]
Local aReturn 	:= {}

Do Case
	Case nParam == 1
	Case nParam == 2
	Case nParam == 3
		AAdd( aReturn, "PRODUCTCODE" )
		AAdd( aReturn, "QUANTITY" )
		AAdd( aReturn, "CURRENCY" )
		AAdd( aReturn, "CURRENCYSIMBOL" )
		AAdd( aReturn, "TYPEOFBALANCE" )
		AAdd( aReturn, "DESCRIPTIONTYPEOFBALANCE" )
		AAdd( aReturn, "WAREHOUSE" )
EndCase

Return aReturn