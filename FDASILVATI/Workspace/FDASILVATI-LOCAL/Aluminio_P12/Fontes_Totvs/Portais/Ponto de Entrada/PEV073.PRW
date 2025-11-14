User Function PEV073()

Local cParam 	:= PARAMIXB[1]
Local aReturn 	:= {}

Do Case
	Case cParam == 1
		AAdd( aWebCols, "CUSTOMERCODE" )								//A1_COD
		AAdd( aWebCols, "UNITCUSTOMERCODE" )							//A1_LOJA
		AAdd( aWebCols, "NAME" )										//A1_NOME
		AAdd( aWebCols, "NICKNAME" )									//A1_NREDUZ
		AAdd( aWebCols, "FEDERALID" )									//A1_CGC
		AAdd( aWebCols, "STATEID" )										//A1_INSCR
		AAdd( aWebCols, "DISTRICTID" )									//A1_INSCRM
		AAdd( aWebCols, "HOMEPAGE" )									//A1_HPAGE
		AAdd( aWebCols, "EMAIL" )										//A1_EMAIL

	Case cParam == 2
		AAdd( aWebCols, "ADDRESS" )										//A1_END
		AAdd( aWebCols, "ADDRESSNUMBER" )								//A2_NR_END
		AAdd( aWebCols, "DISTRICT" )									//A1_MUN
		AAdd( aWebCols, { "STATE", "N", { "GETUF", ;
											{ "CSTATE", "CCODE" };
										}, ;
										{ "CCODE", "CDESCRIPTION" } } )	//A1_EST
		AAdd( aWebCols, "ZIPCODE" )										//A1_CEP
		AAdd( aWebCols, "ZONE" )										//A1_BAIRRO

	Case cParam == 3
		AAdd( aWebCols, "COUNTRYAREACODE" )								//A1_DDI
		AAdd( aWebCols, "LOCALAREACODE" )								//A1_DDD
		AAdd( aWebCols, "PHONENUMBER" )									//A1_TEL

	Case cParam == 4
		AAdd( aWebCols, "PHONENUMBER" )									//A1_TEL

EndCase

Return aReturn