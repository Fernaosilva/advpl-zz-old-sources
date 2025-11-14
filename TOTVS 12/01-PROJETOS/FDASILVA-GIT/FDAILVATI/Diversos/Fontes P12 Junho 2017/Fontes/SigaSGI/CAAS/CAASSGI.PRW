#include "protheus.ch"

#DEFINE ID 			1
#DEFINE CODIGO 		2   
#DEFINE PERIODO		3
#DEFINE VALOR 		4
#DEFINE META 		5 

user function ACAASSGI( cParametros )
	local oCAASSGI := CAASSGI():new( cParametros )
return oCAASSGI:getAIndicadores()

user function MCAASSGI( cParametros )
	local oCAASSGI := CAASSGI():new( cParametros )
return oCAASSGI:getMIndicadores()

class CAASSGI
	data faIndicadores
	data faParametros
	
	data fdDataIni
	data fdDataFin
	data fdDataMIN
	data fdDataMAX
	
	data faSaldos
	
	data fcIndicadores
	data fcID_ENT
	
	method new( cParametros )
	method verPeriodos()
	method getAIndicadores()
	method getMIndicadores()
	method getIndicadores()
	method addSaldo( cConta, nSaldoIni, nSaldoFin )
	method getSaldoIni( cConta )
	method getSaldoFin( cConta )
	
	method somaSaldo( cConta, dData )

	method getCAGR()
	method getCRL()
	method getLUCRO()
	method getWACC()
	method getRETCAP()
	method getRETCAPIR()
	method getEBITDA()
	method getDESPGERAISADM()
	method getDEPREAMORTIZ()
	method getGIROCAPITAL()
	method getGIROESTOQUE()
	method getPRAZOESTOCAGEM()
	method getPRAZOPGTO()
	method getPRAZORECEBIMENTO()
	method getPERMANENTEIMOB()
	method getOUTROSATIVOS()
	method getCMV()
	method getCAPITALCIRC()
	method getIRCS()
	
	method getParametro( cParametro, nValor )
	method getUltimoDia( nMes, nAno )
	method getSAZONAL( nAnoTotal )
endclass

method new( cParametros ) class CAASSGI
	local n
	local aItens
	local aParametros
	local cQuery 
	local cQAlias

	default cParametros := "periodos=2"
	
	aParametros := WFTokenChar( alltrim( lower( cParametros ) ), ";" )

	::faParametros := {}
	
	for n := 1 to len( aParametros )
	
		if len( aItens := WFTokenChar( aParametros[n], "=" ) ) > 0
		
			if len( aItens ) < 2
				aadd( aItens, "0" )
			endIf
			
			aadd( ::faParametros, { aItens[1], val( aItens[2] ) } )
		endIf
		
	next
			
	::faIndicadores := {}
	::faSaldos 	:= {}
	
	dbSelectArea( "SM0" )
	dbSeek( cEmpAnt + cFilAnt )

	cQuery := "select * from caas001 "
	cQuery += "where CNPJ = '" + SM0->M0_CGC + "' and "
	cQuery += "D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery( cQuery )

	cQAlias := GetNextAlias()

	dbUseArea( .T., "TOPCONN", TCGenQry(,, cQuery ), cQAlias, .F., .T. )
	dbSelectArea( cQAlias )
	::fcID_ENT := (cQAlias)->ID_ENT
	
	dbCloseArea()
return

method getAIndicadores() class CAASSGI
	::fcIndicadores := "A"	// Anual
return ::getIndicadores()

method getMIndicadores() class CAASSGI
	::fcIndicadores := "M"	// Mensal
return ::getIndicadores()

method getIndicadores() class CAASSGI
	local n1
	local n2
	local nMes
	local nAno
	local nValor
	local dPeriodoAnt
	local aContas := CAASCTASREF()
	
	::faIndicadores := {}
	::verPeriodos()
	
	if ( ::fcIndicadores == "A" )
		::faSaldos := {}
		
		for n1 := 1 to len( aContas )
		
			if year( ::fdDataMIN ) == year( ::fdDataMAX )
				::addSaldo( alltrim( aContas[ n1,1 ] ), 0 )
			else
				::addSaldo( alltrim( aContas[ n1,1 ] ) )
			endIf

		next
	
		aadd( ::faIndicadores, { "", "TOTVS_CB1_CAGR", 					::fdDataMAX, str( ::getCAGR() ),					"0" } )
		aadd( ::faIndicadores, { "", "TOTVS_CB1_CRL", 					::fdDataMAX, str( ::getCRL() ),					"0" } )
		aadd( ::faIndicadores, { "", "TOTVS_CB1_LUCRO", 				::fdDataMAX, str( ::getLUCRO() ), 				"0" } )
		aadd( ::faIndicadores, { "", "TOTVS_CB1_WACC", 					::fdDataMAX, str( ::getWACC() ), 				"0" } )
		aadd( ::faIndicadores, { "", "TOTVS_CB1_RETCAPI", 				::fdDataMAX, str( ::getRETCAP() ), 				"0" } )
		aadd( ::faIndicadores, { "", "TOTVS_CB1_EBITDA", 				::fdDataMAX, str( ::getEBITDA() ), 				"0" } )
		aadd( ::faIndicadores, { "", "TOTVS_CB1_DESPGERAISADM",		::fdDataMAX, str( ::getDESPGERAISADM() ),		"0" } )
		aadd( ::faIndicadores, { "", "TOTVS_CB1_AMORTDEPREC", 		::fdDataMAX, str( ::getDEPREAMORTIZ() ), 		"0" } )
		aadd( ::faIndicadores, { "", "TOTVS_CB1_GIROCAPITAL", 		::fdDataMAX, str( ::getGIROCAPITAL() ), 		"0" } )
		aadd( ::faIndicadores, { "", "TOTVS_CB1_CAPITALCIRC", 		::fdDataMAX, str( ::getCAPITALCIRC() ), 		"0" } )
		aadd( ::faIndicadores, { "", "TOTVS_CB1_GIROESTOQUE", 		::fdDataMAX, str( ::getGIROESTOQUE() ), 		"0" } )
		aadd( ::faIndicadores, { "", "TOTVS_CB1_PRAZOESTOCAGEM", 	::fdDataMAX, str( ::getPRAZOESTOCAGEM() ), 	"0" } )
		aadd( ::faIndicadores, { "", "TOTVS_CB1_PRAZOPAG", 			::fdDataMAX, str( ::getPRAZOPGTO() ), 			"0" } )
		aadd( ::faIndicadores, { "", "TOTVS_CB1_PRAZORECEBIMENTO", 	::fdDataMAX, str( ::getPRAZORECEBIMENTO() ),	"0" } )
		aadd( ::faIndicadores, { "", "TOTVS_CB1_PERMANENTEIMOB", 	::fdDataMAX, str( ::getPERMANENTEIMOB() ), 	"0" } )
		aadd( ::faIndicadores, { "", "TOTVS_CB1_OUTROSATIVOS", 		::fdDataMAX, str( ::getOUTROSATIVOS() ), 		"0" } )
		aadd( ::faIndicadores, { "", "TOTVS_CB1_CMV", 				::fdDataMAX, str( ::getCMV() ), 					"0" } )

	else
		nMes := month( ::fdDataMAX )
		nAno := year( ::fdDataMAX )
		
		if ( nMes > 0 ) .and. ( nAno > 0 )
			::fcIndicadores := "A"
	
			dPeriodoAnt := "01/01/"
			dPeriodoAnt += right( alltrim( str( nAno -1 ) ),2 )
			dPeriodoAnt := ctod( dPeriodoAnt )
			
			nValor := ::somaSaldo( "3010101", dPeriodoAnt ) + ::somaSaldo( "3050101", dPeriodoAnt )
			
			::fcIndicadores := "M"
	
			for n1 := 1 to nMes
				::fdDataMAX := "01/"
				::fdDataMAX += strzero( n1,2 ) + "/"
				::fdDataMAX += right( alltrim( str( nAno ) ),2 )
				::fdDataMAX := ctod( ::fdDataMAX )
	
				::faSaldos := {}
	
				for n2 := 1 to len( aContas )
				
					if year( ::fdDataMIN ) == year( ::fdDataMAX )
						::addSaldo( alltrim( aContas[ n2,1 ] ), 0 )
					else
						::addSaldo( alltrim( aContas[ n2,1 ] ) )
					endIf
				
				next
		
				aadd( ::faIndicadores, { "", "TOTVS_CB1_M_CAGR", 				::fdDataMAX, str( ::getCAGR() ),					"0" } )
				aadd( ::faIndicadores, { "", "TOTVS_CB1_M_CRL", 				::fdDataMAX, str( ::getCRL() ),					"0" } )
				aadd( ::faIndicadores, { "", "TOTVS_CB1_M_LUCRO", 				::fdDataMAX, str( ::getLUCRO() ), 				"0" } )
				aadd( ::faIndicadores, { "", "TOTVS_CB1_M_WACC", 				::fdDataMAX, str( ::getWACC() ), 				"0" } )
				aadd( ::faIndicadores, { "", "TOTVS_CB1_M_RETCAPI", 			::fdDataMAX, str( ::getRETCAP() ), 				"0" } )
				aadd( ::faIndicadores, { "", "TOTVS_CB1_M_EBITDA", 				::fdDataMAX, str( ::getEBITDA() ), 				"0" } )
				aadd( ::faIndicadores, { "", "TOTVS_CB1_M_DESPGERAISADM",		::fdDataMAX, str( ::getDESPGERAISADM() ),		"0" } )
				aadd( ::faIndicadores, { "", "TOTVS_CB1_M_AMORTDEPREC", 		::fdDataMAX, str( ::getDEPREAMORTIZ() ), 		"0" } )
				aadd( ::faIndicadores, { "", "TOTVS_CB1_M_GIROCAPITAL", 		::fdDataMAX, str( ::getGIROCAPITAL() ), 		"0" } )
				aadd( ::faIndicadores, { "", "TOTVS_CB1_M_CAPITALCIRC", 		::fdDataMAX, str( ::getCAPITALCIRC() ), 		"0" } )
				aadd( ::faIndicadores, { "", "TOTVS_CB1_M_GIROESTOQUE", 		::fdDataMAX, str( ::getGIROESTOQUE() ), 		"0" } )
				aadd( ::faIndicadores, { "", "TOTVS_CB1_M_PRAZOESTOCAGEM", 		::fdDataMAX, str( ::getPRAZOESTOCAGEM() ), 	"0" } )
				aadd( ::faIndicadores, { "", "TOTVS_CB1_M_PRAZOPAG", 			::fdDataMAX, str( ::getPRAZOPGTO() ), 			"0" } )
				aadd( ::faIndicadores, { "", "TOTVS_CB1_M_PRAZORECEBIMENTO",	::fdDataMAX, str( ::getPRAZORECEBIMENTO() ),	"0" } )
				aadd( ::faIndicadores, { "", "TOTVS_CB1_M_PERMANENTEIMOB", 		::fdDataMAX, str( ::getPERMANENTEIMOB() ), 	"0" } )
				aadd( ::faIndicadores, { "", "TOTVS_CB1_M_OUTROSATIVOS", 		::fdDataMAX, str( ::getOUTROSATIVOS() ), 		"0" } )
				aadd( ::faIndicadores, { "", "TOTVS_CB1_M_CMV", 				::fdDataMAX, str( ::getCMV() ), 					"0" } )
				aadd( ::faIndicadores, { "", "TOTVS_CB1_M_SAZONALIDADE", 		::fdDataMAX, str( ::getSAZONAL( nValor ) ),	"0" } )
			next
			
		else
			::fdDataMax := Ctod( "/" )
			
			aadd( ::faIndicadores, { "", "TOTVS_CB1_M_CAGR", 				::fdDataMAX, "0",	"0" } )
			aadd( ::faIndicadores, { "", "TOTVS_CB1_M_CRL", 				::fdDataMAX, "0",	"0" } )
			aadd( ::faIndicadores, { "", "TOTVS_CB1_M_LUCRO", 				::fdDataMAX, "0",	"0" } )
			aadd( ::faIndicadores, { "", "TOTVS_CB1_M_WACC", 				::fdDataMAX, "0",	"0" } )
			aadd( ::faIndicadores, { "", "TOTVS_CB1_M_RETCAPI", 			::fdDataMAX, "0",	"0" } )
			aadd( ::faIndicadores, { "", "TOTVS_CB1_M_EBITDA", 				::fdDataMAX, "0",	"0" } )
			aadd( ::faIndicadores, { "", "TOTVS_CB1_M_DESPGERAISADM",		::fdDataMAX, "0",	"0" } )
			aadd( ::faIndicadores, { "", "TOTVS_CB1_M_AMORTDEPREC", 		::fdDataMAX, "0",	"0" } )
			aadd( ::faIndicadores, { "", "TOTVS_CB1_M_GIROCAPITAL", 		::fdDataMAX, "0",	"0" } )
			aadd( ::faIndicadores, { "", "TOTVS_CB1_M_CAPITALCIRC", 		::fdDataMAX, "0",	"0" } )
			aadd( ::faIndicadores, { "", "TOTVS_CB1_M_GIROESTOQUE", 		::fdDataMAX, "0",	"0" } )
			aadd( ::faIndicadores, { "", "TOTVS_CB1_M_PRAZOESTOCAGEM", 		::fdDataMAX, "0",	"0" } )
			aadd( ::faIndicadores, { "", "TOTVS_CB1_M_PRAZOPAG", 			::fdDataMAX, "0",	"0" } )
			aadd( ::faIndicadores, { "", "TOTVS_CB1_M_PRAZORECEBIMENTO",	::fdDataMAX, "0",	"0" } )
			aadd( ::faIndicadores, { "", "TOTVS_CB1_M_PERMANENTEIMOB", 		::fdDataMAX, "0",	"0" } )
			aadd( ::faIndicadores, { "", "TOTVS_CB1_M_OUTROSATIVOS", 		::fdDataMAX, "0",	"0" } )
			aadd( ::faIndicadores, { "", "TOTVS_CB1_M_CMV", 				::fdDataMAX, "0",	"0" } )
			aadd( ::faIndicadores, { "", "TOTVS_CB1_M_SAZONALIDADE", 		::fdDataMAX, "0",	"0" } )
		endIf
	
	endIf 
	 		
return ::faIndicadores  

method addSaldo( cConta, nSaldoIni, nSaldoFin ) class CAASSGI
	local dPeriodoAnt
		
	if AScan( ::faSaldos, { |x| x[1] == cConta } ) == 0		

		if ( ::fcIndicadores == "A" ) // Anual
			dPeriodoAnt := "01/01/"
			dPeriodoAnt += right( alltrim( str( year( ::fdDataMAX ) -1 ) ),2 )
		else
			dPeriodoAnt := "01/"
			dPeriodoAnt += alltrim( strzero( month( ::fdDataMAX ),2 ) ) + "/"
			dPeriodoAnt += right( alltrim( str( year( ::fdDataMAX ) -1 ) ),2 )
		endIf
	
		dPeriodoAnt := ctod( dPeriodoAnt )
		
		default nSaldoIni := ::somaSaldo( cConta, dPeriodoAnt ), nSaldoFin := ::somaSaldo( cConta )
		
		aadd( ::faSaldos, { cConta, nSaldoIni, nSaldoFin } )
	endIf
	
return

method getSaldoIni( cConta ) class CAASSGI
	local nPos
	
	default cConta := ""
	
	if ( nPos := AScan( ::faSaldos, { |x| x[1] == cConta } ) ) > 0
		return ::faSaldos[ nPos,2 ]
	endIf
	
return 0

method getSaldoFin( cConta ) class CAASSGI
	local nPos
	
	default cConta := ""
	
	if ( nPos := AScan( ::faSaldos, { |x| x[1] == cConta } ) ) > 0
		return ::faSaldos[ nPos,3 ]
	endIf
	
return 0

method getCAGR() class CAASSGI
	local nPeriodos := ::getParametro( "periodos", 2 )
	local dPeriodo
	local nValor1
	local nValor2

	if ( ::fcIndicadores == "A" ) // Anual
		dPeriodo := "01/01/"
		dPeriodo += right( alltrim( str( year( ::fdDataMAX ) - nPeriodos ) ),2 )
	else
		dPeriodo := "01/"
		dPeriodo += alltrim( strzero( month( ::fdDataMAX ),2 ) ) + "/"
		dPeriodo += right( alltrim( str( year( ::fdDataMAX ) - nPeriodos ) ),2 ) 
	endIf

	dPeriodo := ctod( dPeriodo )
	nValor1  := ::getSaldoFin( "3010101" ) + ::getSaldoFin( "3050101" )
	nValor2  := ::somaSaldo( "3010101", dPeriodo ) + ::somaSaldo( "3050101", dPeriodo )

return if( nValor2 <> 0, ( ( nValor1 / nValor2 )^( 1 / nPeriodos ) ) -1, 0 )

method getCRL() class CAASSGI	
	local nValor1  := ::getSaldoFin( "3010101" ) + ::getSaldoFin( "3050101" )
	local nValor2  := ::getSaldoIni( "3010101" ) + ::getSaldoIni( "3050101" )
return if( nValor2 <> 0, ( nValor1 / nValor2 ) -1, 0 )

method getLUCRO() class CAASSGI	
return ( ::getRETCAP() - ::getWACC() )

method getWACC() class CAASSGI	
return ::getParametro( "TOTVS_CB1_WACC", 0 )

method getRETCAP() class CAASSGI	
return ::getRETCAPIR() - ( ::getIRCS() * ::getGIROCAPITAL() )


method getRETCAPIR() class CAASSGI	
return ::getEBITDA() * ::getGIROCAPITAL()

method getEBITDA() class CAASSGI	
return ( 1 - ::getCMV() - ::getDESPGERAISADM() + ::getDEPREAMORTIZ() )

method getDESPGERAISADM() class CAASSGI	
	local nValor1
	local nValor2
	
	nValor1  := ::getSaldoFin( "301010701" ) 	 + ::getSaldoFin( "3010109010900" )
	nValor1  += ::getSaldoFin( "3010109011000" ) + ::getSaldoFin( "3010109011100" )
	nValor1  += ::getSaldoFin( "30105" ) 		 + ::getSaldoFin( "3050107" )
	nValor1  += ::getSaldoFin( "3050109010900" ) + ::getSaldoFin( "3050109011000" )
	nValor1  += ::getSaldoFin( "3050109011100" ) + ::getSaldoFin( "30503" )
	nValor1  -= ::getSaldoFin( "3010105010900" ) - ::getSaldoFin( "3010105011000" )
	nValor1  -= ::getSaldoFin( "3010105011100" ) - ::getSaldoFin( "3010105011400" )
	nValor1  -= ::getSaldoFin( "3010105011500" ) - ::getSaldoFin( "3050105010900" )
	nValor1  -= ::getSaldoFin( "3050105011000" ) - ::getSaldoFin( "3050105011100" )
	nValor1  -= ::getSaldoFin( "3050105011400" ) - ::getSaldoFin( "3050105011500" )
	
	nValor2  := ::getSaldoFin( "3010101" ) + ::getSaldoFin( "3050101" )
	
return if( nValor2 <> 0, ( nValor1 / nValor2 ) * 100, 0 )

method getDEPREAMORTIZ() class CAASSGI	
	local nValor1
	local nValor2
	
	nValor1  := ::getSaldoFin( "3010103011200" ) + ::getSaldoFin( "3010103051100" )
	nValor1  += ::getSaldoFin( "3010107012200" ) + ::getSaldoFin( "3050103011200" ) + ::getSaldoFin( "3050107012200" )
	
	nValor2  := ::getSaldoFin( "3010101" ) + ::getSaldoFin( "3050101" )

return if( nValor2 <> 0, ( nValor1 / nValor2 ) * 100, 0 )

method getGIROCAPITAL() class CAASSGI
return ( 1 / ( ::getCAPITALCIRC() + ::getPERMANENTEIMOB() + ::getOUTROSATIVOS() ) )

method getGIROESTOQUE() class CAASSGI	
	local nValor1
	local nValor2
	
	nValor1 := ::getSaldoFin( "301010301" ) + ::getSaldoFin( "301010303" )
	nValor1 += ::getSaldoFin( "301010305" ) + ::getSaldoFin( "301010307" ) + ::getSaldoFin( "3050103" )

	nValor2 := ::getSaldoFin( "10103" ) + ::getSaldoIni( "10103" )
	nValor2 := ( nValor2 / 2 )
	
return if( nValor2 <> 0, ( nValor1 / nValor2 ), 0 )

method getPRAZOESTOCAGEM() class CAASSGI	
	local nValor1
	local nValor2
	
	nValor1 := ::getSaldoFin( "10103" ) + ::getSaldoIni( "10103" )
	nValor1 := ( nValor1 / 2 ) * 360

	nValor2 := ::getSaldoFin( "301010301" ) + ::getSaldoFin( "301010303" )
	nValor2 += ::getSaldoFin( "301010305" ) + ::getSaldoFin( "301010307" ) + ::getSaldoFin( "3050103" )

return if( nValor2 <> 0, ( nValor1 / nValor2 ), 0 )

method getPRAZOPGTO() class CAASSGI	
	local nValor1
	local nValor2
	
	nValor1 := ::getSaldoFin( "201010100" ) + ::getSaldoIni( "201010100" )
	nValor1 := ( nValor1 / 2 ) * 360

	nValor2 := ::getSaldoFin( "3010103010200" ) + ::getSaldoFin( "3010103010300" )
	nValor2 += ::getSaldoFin( "3010103030200" ) + ::getSaldoFin( "3010103030300" )
	nValor2 += ::getSaldoFin( "3010103050200" ) + ::getSaldoFin( "3010103070100" )
	nValor2 += ::getSaldoFin( "3050103010200" ) + ::getSaldoFin( "3050103010300" )
	
return if( nValor2 <> 0, ( nValor1 / nValor2 ), 0 )

method getPRAZORECEBIMENTO() class CAASSGI	
	local nValor1
	local nValor2
	
	nValor1 := ::getSaldoFin( "10105" ) + ::getSaldoFin( "10401" )
	nValor1 += ::getSaldoIni( "10105" ) + ::getSaldoIni( "10401" )
	nValor1 := ( nValor1 / 2 ) * 360

	nValor2 := ::getSaldoFin( "3010101" ) + ::getSaldoFin( "3050101" )
	
return if( nValor2 <> 0, ( nValor1 / nValor2 ), 0 )

method getPERMANENTEIMOB() class CAASSGI	
	local nValor1
	local nValor2
	
	nValor1 := ::getSaldoFin( "10704" ) + ::getSaldoIni( "10704" )
	nValor1 := ( nValor1 / 2 )
	
	nValor2 := ::getSaldoFin( "3010101" ) + ::getSaldoFin( "3050101" )
	
return if( nValor2 <> 0, ( nValor1 / nValor2 ) * 100, 0 )

method getOUTROSATIVOS() class CAASSGI	
	local nValor1
	local nValor2
	
	nValor1 := ::getSaldoFin( "104" ) + ::getSaldoFin( "10701" ) - ::getSaldoFin( "203010100" )
	nValor1 += ::getSaldoIni( "104" ) + ::getSaldoIni( "10701" )
	nValor1 += ::getSaldoFin( "10707" ) + ::getSaldoFin( "10710" ) - ::getSaldoIni( "203010100" )
	nValor1 += ::getSaldoIni( "10707" ) + ::getSaldoIni( "10710" )
	
	nValor1 := ( nValor1 / 2 )
	
	nValor2 := ::getSaldoFin( "3010101" ) + ::getSaldoFin( "3050101" )
	
return if( nValor2 <> 0, ( nValor1 / nValor2 ) * 100, 0 )

method getCMV() class CAASSGI	
	local nValor1
	local nValor2
	
	nValor1 := ::getSaldoFin( "301010301" ) + ::getSaldoFin( "301010303" )
	nValor1 += ::getSaldoFin( "301010305" ) + ::getSaldoFin( "301010307" ) + ::getSaldoFin( "3050103" )
	
	nValor2 := ::getSaldoFin( "3010101" ) + ::getSaldoFin( "3050101" )
	
return if( nValor2 <> 0, ( nValor1 / nValor2 ) * 100, 0 )

method getCAPITALCIRC() class CAASSGI	
	local nValor1
	local nValor2
	
	nValor1 := ::getSaldoFin( "101" ) - ::getSaldoFin( "20101" ) + ::getSaldoFin( "201010200" )
	nValor1 += ::getSaldoIni( "101" ) - ::getSaldoIni( "20101" ) + ::getSaldoIni( "201010200" )
	nValor1 := ( nValor1 / 2 )
	
	nValor2 := ::getSaldoFin( "3010101" ) + ::getSaldoFin( "3050101" )
	
return if( nValor2 <> 0, ( nValor1 / nValor2 ) * 100, 0 )

method getIRCS() class CAASSGI	
	local nValor1
	local nValor2
	local nValor3
	local nValor4
	local nValor5
	local nValor6

	nValor1 := ::getSaldoFin( "302" ) + ::getSaldoFin( "306" )

	nValor2 := ::getSaldoFin( "3010101" ) + ::getSaldoFin( "3010105" ) + ::getSaldoFin( "3010103" ) + ::getSaldoFin( "3010107" )
	nValor2 += ::getSaldoFin( "301010901" ) + ::getSaldoFin( "30103" ) + ::getSaldoFin( "30105" ) + ::getSaldoFin( "305" )
	
	nValor3 := ::getSaldoFin( "3010109010100" ) + ::getSaldoFin( "3010109010200" ) + ::getSaldoFin( "3010109010300" )
	nValor3 += ::getSaldoFin( "3010109010400" ) + ::getSaldoFin( "3010109010500" ) + ::getSaldoFin( "3010109010600" )
	nValor3 += ::getSaldoFin( "3010109010700" ) + ::getSaldoFin( "3010109010800" )
	nValor3 += ::getSaldoFin( "3050109010100" ) + ::getSaldoFin( "3050109010200" ) + ::getSaldoFin( "3050109010300" )
	nValor3 += ::getSaldoFin( "3050109010400" ) + ::getSaldoFin( "3050109010500" ) + ::getSaldoFin( "3050109010600" )
	nValor3 += ::getSaldoFin( "3050109010700" ) + ::getSaldoFin( "3050109010800" )

	nValor4 := ::getSaldoFin( "3010105010100" ) + ::getSaldoFin( "3010105010200" ) + ::getSaldoFin( "3010105010300" )
	nValor4 += ::getSaldoFin( "3010105010400" ) + ::getSaldoFin( "3010105010500" ) + ::getSaldoFin( "3010105010600" )
	nValor4 += ::getSaldoFin( "3010105010700" ) + ::getSaldoFin( "3010105010800" )
	nValor4 += ::getSaldoFin( "3050105010100" ) + ::getSaldoFin( "3050105010200" ) + ::getSaldoFin( "3050105010300" )
	nValor4 += ::getSaldoFin( "3050105010400" ) + ::getSaldoFin( "3050105010500" ) + ::getSaldoFin( "3050105010600" )
	nValor4 += ::getSaldoFin( "3050105010700" ) + ::getSaldoFin( "3050105010800" )
	
	nValor5 := ::getSaldoFin( "3010101" ) + ::getSaldoFin( "3050101" )
	
	nValor6 := nValor1
	nValor6 += ( if( nValor2 <> 0, nValor1 / nValor2, 0 ) * nValor3 )
	nValor6 -= ( if( nValor2 <> 0, nValor1 / nValor2, 0 ) * nValor4 )
	nValor6 /= nValor5
	
return nValor6 

method somaSaldo( cConta, dData ) class CAASSGI
	local nSaldo
	local cQuery 
	local cQAlias
	local dDataIni
	local dDataFin
	local cPicture 		:= "9-99-99-99-99-99-99-99-99-99"
	local cContaFormat 	:= AllTrim( cConta ) 
                                                                            
	cContaFormat := transform( val( cContaFormat ), left( cPicture, ( len( cContaFormat )/2 ) + len( cContaFormat ) ) )
	cContaFormat := strTran( cContaFormat, "-", "." )    
	
	default dData := ::fdDataMAX 
	
	if ( ::fcIndicadores == "A" )
		dDataIni := "01/01/"
		dDataIni += right( alltrim( str( year( dData ) ) ),2 )
		dDataIni := CtoD( dDataIni )
	
		dDataFin := "31/12/"
		dDataFin += right( alltrim( str( year( dData ) ) ),2 )
		dDataFin := CtoD( dDataFin )
	else
		dDataIni := "01/" + strzero( month( dData ),2 ) + "/"
		dDataIni += right( alltrim( str( year( dData ) ) ),2 )
		dDataIni := CtoD( dDataIni )
	
		dDataFin := alltrim( str( ::getUltimoDia( month( dData ), year( dData ) ) ) ) + "/"
		dDataFin += alltrim( str( month( dData ) ) ) + "/"
		dDataFin += right( alltrim( str( year( dData ) ) ),2 )
		dDataFin := CtoD( dDataFin )
	endIf
			
	cQuery := "select SUM(VLSLDFIN) SALDOFIN from caas100 "
	cQuery += "where ID_ENT = '" + ::fcID_ENT + "' and "
	cQuery += "DTINI >= '" + DtoS( dDataIni ) + "' and "
	cQuery += "DTFIM <= '" + DtoS( dDataFin ) + "' and "
	cQuery += "("
	cQuery += "CODCTA like '" + cConta + "%' OR "  
   	cQuery += "CODCTA like '" + cContaFormat + "%' "
	cQuery += ")"
	cQuery += "and D_E_L_E_T_ = ' '"

	cQuery := ChangeQuery( cQuery )
	cQAlias := GetNextAlias()

	dbUseArea( .T., "TOPCONN", TCGenQry(,, cQuery ), cQAlias, .F., .T. )
	
	dbSelectArea( cQAlias )
	nSaldo := SALDOFIN
	dbCloseArea()
	
return nSaldo

method getUltimoDia( nMes, nAno ) class CAASSGI
	local dData

	default nMes := Month( ::fdDataMAX ), nAno := Year( ::fdDataMAX )

	nMes++

	if ( nMes ) > 12
		nMes := 1
		nAno++
	endIf
	
	dData := CtoD( "01/" + alltrim( str( nMes ) ) + "/" + alltrim( str( nAno ) ) )
	
return Day( dData -1 )

method verPeriodos() class CAASSGI
	local cQuery 
	local cQAlias

	cQuery := "select min( DTINI ) DATMIN, max( DTFIM ) DATMAX from caas100 "
	cQuery += "where ID_ENT = '" + ::fcID_ENT + "' and "
	cQuery += "D_E_L_E_T_ = ' '"
	cQuery := ChangeQuery( cQuery )
	cQAlias := GetNextAlias()

	dbUseArea( .T., "TOPCONN", TCGenQry(,, cQuery ), cQAlias, .F., .T. )
	dbSelectArea( cQAlias )

	::fdDataMIN := stod( DATMIN )
	::fdDataMAX := stod( DATMAX )
	
	dbCloseArea()
return

method getParametro( cParametro, nValor ) class CAASSGI

	default cParametro := "", nValor := 0
	
	cParametro := alltrim( lower( cParametro ) )
	
	if len( ::faParametros ) > 0
	
		if ( nPos := AScan( ::faParametros, { |x| lower( x[1] ) == lower( cParametro ) } ) ) > 0
			nValor := ::faParametros[ nPos,2 ]
		endIf
		
	endIf
	
return nValor

method getSAZONAL( nAnoTotal ) class CAASSGI
	local nValor := ::getSaldoIni( "3010101" ) + ::getSaldoIni( "3050101" )
return if( nAnoTotal <> 0, nValor / nAnoTotal, 0 )   

/*-----------------------------------------------------
Gera o arquivo CSV para importação no SGI
@Param (Numérico) nFrequencia  Frequencia para geração do arquivo [1-Anual 2-Mensal].
@Param (Caracter) cParametros  Parametros de inicialização da classe CAASSGI.
@Return (Caracter) Nome qualificado do arquivo gerado.
@Autor
	Valdiney V GOMES 12/02/2010
-----------------------------------------------------*/
function CAASCreateCSV(nFrequencia, cParametros)
	/*Recebe o nome do arquivo a ser gerado.*/
	Local cArquivo 		:= ""							
	/*Recebe o conteúdo de cada linha a ser gravada no arquivo.*/
	Local cLinha 		:= ""  							  
	/*Recebe o caminho do diretório StartPath do Protheus.*/ 
	Local cStartPath	:= GetPvProfString(GetEnvServer(),"StartPath", "",GetADV97())
	/*Contador.*/
	Local nCount        := 1   	   						 
	/*Recebe o objeto do arquivo.*/
	Local oFileCSV      := Nil   	   					
    /*Recebe o objeto do CAASGI.*/
    Local oCassGI		:= CAASSGI():new(cParametros)   
    
   	Default nFrequencia := 1 
        
    /*Instancia o objeto de acordo com a frequência escolhida.*/
    If (nBIVal(nFrequencia) == 1) 
    	aIndicadores := oCassGI:getAIndicadores()
 	Else  
 		aIndicadores := oCassGI:getMIndicadores() 		
 	EndIf
    
	cArquivo:= cBIFixPath(cStartPath) + oCassGI:fcIndicadores + "caas.csv"

	oFileCSV := TBIFileIO():New(cArquivo)
    
   	If oFileCSV:lCreate() 
        
		oFileCSV:nWriteLN("Id; Código; Período; Valor; Meta; Descrição; Agregação")       

		For nCount = 1 To Len(aIndicadores)   
		
			cLinha := cBIConcatWSep(";", 	aIndicadores[nCount][ID],;  	//ID do indicador
											aIndicadores[nCount][CODIGO],; 	//Código de importação
											aIndicadores[nCount][PERIODO],;	//Período
											aIndicadores[nCount][VALOR],;  	//Real
											aIndicadores[nCount][META],;	//Meta
											"",;     						//Descrição
											"F")							//Agregação
															
			oFileCSV:nWriteLN(cLinha)
		Next nCount 
  
		oFileCSV:lClose()		
  	Else  	
  		Conout("O arquivo CSV não pode ser criado.")  	
  	EndIf 
  	
Return cArquivo

