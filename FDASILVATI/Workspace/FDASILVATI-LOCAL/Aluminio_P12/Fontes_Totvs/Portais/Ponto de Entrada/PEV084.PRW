User Function PEV084()

Local cParam    := PARAMIXB[1]
Local aReturn  := {}

Do Case
            Case cParam == 1
	            aAdd( aReturn, { 'BUDGETID', 'D' } )
                aAdd( aReturn, { 'REGISTERDATE', 'D' } )
                aAdd( aReturn, { 'CUSTOMERCODE', 'N', { 'BRWCUSTOMER', { 'CCUSTOMERCODE', 'CCODE' }, { 'CCUSTOMERUNIT', 'CUNIT' } }, { 'CCODE', 'CUNIT', 'CDESCRIPTION' } } )
                aAdd( aReturn, 'CUSTOMERUNIT' )
                aAdd( aReturn, { 'DELIVERYCUSTOMER', 'N', { 'BRWCUSTOMER', { 'CDELIVERYCUSTOMER', 'CCODE' }, { 'CDELIVERYUNITCODE', 'CUNIT' } }, { 'CCODE', 'CUNIT', 'CDESCRIPTION' } } )
                aAdd( aReturn, 'DELIVERYUNITCODE' )
                aAdd( aReturn, { 'PAYMENTPLANCODE', 'N', { 'BRWPAYMENTPLAN', { 'CPAYMENTPLANCODE', 'CPAYMENTPLANCODE' } }, { 'CPAYMENTPLANCODE', 'CDESCRIPTIONPAYMENTPLAN' } } )
                aAdd( aReturn, 'QUOTATIONORORDERID' )
				aAdd( aReturn, { "CJ_TRANSP", "N", { "GETCARRIER", ;
														{ "CCARRIERCODE", "CCODE" } ;
														}, ;
														{ "CCODE", "CDESCRIPTION" } } )


            Case cParam == 2                
  		        aAdd( aReturn, {'CBUDGETID','H'})
  		        aAdd( aReturn, {'CBUDGETITEM','H'})
  		        aAdd( aReturn, {'PRODUCTID','N', { 'GETCATALOG', { 'CPRODUCTID', 'CPRODUCTCODE' } }, { 'CPRODUCTCODE', 'CDESCRIPTION' }, 15 } )
  		        aAdd( aReturn, {'PRODUCTDESCRIPTION','N',20,.F.})
  		        aAdd( aReturn, {'UNITOFMEASURE','N',2,.T.})
  		        aAdd( aReturn, {'QUANTITY','N',10})
  		        aAdd( aReturn, {'NETUNITPRICE','N',10,.T.})
  		        aAdd( aReturn, {'NOTE','N',20,.T.})
  		        aAdd( aReturn, {'NETTOTAL','N',0,.F.})
EndCase
 
Return aReturn