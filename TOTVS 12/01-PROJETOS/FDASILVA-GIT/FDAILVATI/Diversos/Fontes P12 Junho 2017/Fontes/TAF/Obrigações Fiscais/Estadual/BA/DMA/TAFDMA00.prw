#Include 'Protheus.ch'

Function TAFDMA00(aWizard as array, aFiliais as array)
Local cTxtSys  	:= CriaTrab( , .F. ) + ".TXT"
Local nHandle  	:= MsFCreate( cTxtSys )

Local cNomeRep := ""
Local cCPF	   := ""

Begin Sequence
	DbSelectArea("C1E") //Representante Legal
	
	//REPRESENTANTE LEGAL
	C1E->( DBSetOrder( 3 ) ) //C1E_FILIAL + C1E_FILTAF + C1E_ATIVO
	If C1E->(DbSeek(xFilial("C1E") + aFiliais[1] + "1"))
		cNomeRep 	:= Substr(C1E->C1E_NOMCNT,1,35)
		cCPF 		:= C1E->C1E_CPFCNT	
	EndIf	
		
	cStrTxt := "00"
	cStrTxt += space(2) + "DMA" //Identificador da Declaração	
	cStrTxt += "O" 
	cStrTxt += trim(cCPF) + space(11 - len(trim(cCPF))) //CPF REPRESENTANTE LEGAL
	cStrTxt += trim(cNomeRep) + space(35 - len(trim(cNomeRep))) //NOME REPRESENTANTE LEGAL
	cStrTxt += "2010"	
	cStrTxt += CRLF
	
	WrtStrTxt( nHandle, cStrTxt )
		
	GerTxtDMA( nHandle, cTxtSys, aFiliais[1] + "_TIPO00")	

	Recover
	lFound := .F.
End Sequence
	
Return