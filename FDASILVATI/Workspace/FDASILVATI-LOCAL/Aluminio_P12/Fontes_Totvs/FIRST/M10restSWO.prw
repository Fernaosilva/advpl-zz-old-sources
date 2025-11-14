#Include 'Protheus.ch'

Function M10restSWO(cE1_DOCCHK, cE1_IDCNAB, cE1_RDNUMCV)
	Local cRetorno := "0";

	If !Empty(cE1_DOCCHK)
		cRetorno := "1" 
	ElseIf !(Empty(cE1_IDCNAB) .or. (AllTrim(GetMv( "MV_BXTITBO" )) == "1"))
		cRetorno := "2"
	ElseIf !Empty(cE1_RDNUMCV)	
		cRetorno := "3"		
	Endif
Return(cRetorno)