User Function PEV152()

Local cParam 	:= PARAMIXB[1]
Local aReturn 	:= {}

Do Case
	Case cParam == 1
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Campos a serem mostrados             									³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aAdd( aReturn, "OPPORTUNITYID" )
				aAdd( aReturn, "DESCRIPTION" )
				aAdd( aReturn, "ISSUEDATE" )
				aAdd( aReturn, { "SELLERCODE", "D" } )
				aAdd( aReturn, "STARTDATE" )
				aAdd( aReturn, "GOALDATE" )
				aAdd( aReturn, "PROSPECTCODE" )
				aAdd( aReturn, "UNITPROSPECTCODE" )
				aAdd( aReturn, "SALESPROCESS" )
				aAdd( aReturn, "SALESSTAGE" )
				aAdd( aReturn, "ACCOMPLISHMENT" )
				aAdd( aReturn, "PROJECTALLOCATEDAMOUNT" )
				aAdd( aReturn, "CURRENCY" )
				aAdd( aReturn, "PRODUCTCODE" )
				aAdd( aReturn, "CRITICALSUCCESSFACTOR" )
				aAdd( aReturn, "CRITICALFAILUREFACTOR" )
				aAdd( aReturn, "PRIORITY" )
				aAdd( aReturn, "OPPORTUNITYSTATUS" )
				aAdd( aReturn, "BUDGETID" )
				aAdd( aReturn, "NOTES" )
	Case cParam == 2
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Campos a serem mostrados             									³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aAdd( aReturn, { "OPPORTUNITYID", "D" } )
				aAdd( aReturn, "DESCRIPTION" )
				aAdd( aReturn, "ISSUEDATE" )
				aAdd( aReturn, { "SELLERCODE", "D" } )
				aAdd( aReturn, "STARTDATE" )
				aAdd( aReturn, "GOALDATE" )
				aAdd( aReturn, "PROSPECTCODE" )
				aAdd( aReturn, "UNITPROSPECTCODE" )
				aAdd( aReturn, "SALESPROCESS" )
				aAdd( aReturn, "SALESSTAGE" )
				aAdd( aReturn, "ACCOMPLISHMENT" )
				aAdd( aReturn, "PROJECTALLOCATEDAMOUNT" )
				aAdd( aReturn, "CURRENCY" )
				aAdd( aReturn, "PRODUCTCODE" )
				aAdd( aReturn, "CRITICALSUCCESSFACTOR" )
				aAdd( aReturn, "CRITICALFAILUREFACTOR" )
				aAdd( aReturn, "PRIORITY" )
				aAdd( aReturn, "OPPORTUNITYSTATUS" )
				aAdd( aReturn, "BUDGETID" )
				aAdd( aReturn, "NOTES" )

EndCase

Return aReturn