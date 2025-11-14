#Include 'Protheus.ch'

Function TAFDE0300(aWizard, nValor, nCont)
Local cTxtSys  	:= CriaTrab( , .F. ) + ".TXT"
Local nHandle   	:= MsFCreate( cTxtSys )
Local cREG 		:= "0300"

Local cID39		:= ""
Local cStrTxt 	:= ""

Begin Sequence
	
	DbSelectArea("T39")
	DbSetOrder(2)
	If DbSeek(xFilial("T39") + Substr(aWizard[2][1],1,4))
		While !EOF() .AND. Substr(aWizard[2][1],1,4) == T39->T39_ANOREF .AND. xFilial("T39") == T39->T39_filial 
		
			DbSelectArea("T35")
			DbSetOrder(1)
			If DbSeek(xFilial("T35")+T39->T39_ID)
				while !EOF() .AND. T35_ID == T39->T39_ID .AND. T35->T35_FILIAL == xFilial("T35") 
					cStrTxt := "0300"												//Tipo 							  	- Valor Fixo: 0200
					cStrTxt += "000000000000001"								//Número Seqüencial da Declaração	- Valor Fixo: 000000000000001
					
					//Regime do Registro	- N = Normal, Estimativa e Outros;S = Simples Nacional
					if T39->T39_TIPREG == '01'
						cStrTxt += "N"
					else
						cStrTxt += "S"
					end
					
					cStrTxt += StrZero(Val(POSICIONE("T34",1,xFilial("T34") + T35_IDCODA,"T34_CODAJU")),5)
					nValor  += T35_VLRAJU //Carrega parametro para contabilizar no registro 9999
					cStrTxt += StrTran(StrZero(T35_VLRAJU, 16, 2),".","")
					
					cStrTxt := Left(cStrTxt,48) + space(315)				//Filler 									- Preencher com espaços em branco
					
					nCont ++
					cStrTxt += StrZero(nCont,5) 							//Número da linha							- Número da linha
					cStrTxt += CRLF 											//Proxima Linha
					WrtStrTxt( nHandle, cStrTxt )
					T35->(DbSkip())
				EndDo
			EndIf
			T39->(DbSkip())	
		EndDo
	EndIf

	GerTxtDERJ( nHandle, cTxtSys, cReg )
	
	Recover
	
	lFound := .F.
	
End Sequence

Return

