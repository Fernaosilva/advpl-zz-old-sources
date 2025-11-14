User Function PEV031()

Local cParam 	:= PARAMIXB[1]
Local aReturn 	:= {}

Do Case
	Case cParam == 1
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Campos a serem mostrados             									³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aadd( aReturn, "PRODUCTCODE" )
			aadd( aReturn, "DESCRIPTION" )
			aadd( aReturn, "SCIENCEDESCRIPTION" )
			aadd( aReturn, "DESCRIPTIONMEASUREUNIT" )
			aadd( aReturn, "DESCRIPTIONSECONDMEASUREUNIT" )
			aadd( aReturn, "DESCRIPTIONTYPEOFPRODUCT" )
			aadd( aReturn, "DESCRIPTIONGROUPOFPRODUCT" )
			aadd( aReturn, "NCM" )
			aadd( aReturn, "QUANTITYPERPACKAGE" )
			aadd( aReturn, "ORDERPOINT" )
			aadd( aReturn, "NETWEIGHT" )
			aadd( aReturn, "GROSSWEIGHT" )
			aadd( aReturn, "LEADTIME" )
			aadd( aReturn, "TYPEOFLEADTIME" )
			aadd( aReturn, "ECONOMICLOT" )
			aadd( aReturn, "MINIMUMLOT" )
			aadd( aReturn, "MINIMUMGRADE" )
			aadd( aReturn, "TERMOFVALIDATY" )
			aadd( aReturn, "BARCODE" )
			aadd( aReturn, "STORAGELENGHT" )
			aadd( aReturn, "STORAGEWIDTH" )
			aadd( aReturn, "STORAGEHEIGHT" )
			aadd( aReturn, "STORAGEMAXIMUMPILING" )
			aadd( aReturn, "STANDARDWAREHOUSE" )
	Case cParam == 2

	Case cParam == 3
	

EndCase

Return aReturn