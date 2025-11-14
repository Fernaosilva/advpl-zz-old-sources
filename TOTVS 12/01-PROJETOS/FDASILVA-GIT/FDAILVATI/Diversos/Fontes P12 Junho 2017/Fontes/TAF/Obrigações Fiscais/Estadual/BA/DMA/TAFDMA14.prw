#Include 'Protheus.ch'

Function TAFDMA14(aWizard as array, aFiliais as array)
	
	Local cTxtSys  	:= CriaTrab( , .F. ) + ".TXT"
	Local nHandle   	:= MsFCreate( cTxtSys )
	Local cStrTxt		:= ""
	Local cData 		:= Substr(aWizard[1][2],4,4) + Substr(aWizard[1][2],1,2)	
	
	Begin Sequence
	
		DbSelectArea("C2S")		
		C2S->(DbSetOrder(2))
		If C2S->(DbSeek(xFilial("C2S")))
		 	While C2S->(!EOF()) .AND. xFilial("C2S") == aFiliais[1]
		 			 		
		 		If (!(	Substr(DtoS(C2S->C2S_DTINI),1,6) == cData .AND. ;
		 			  	Substr(DtoS(C2S->C2S_DTFIN),1,6) == cData))
	 				C2S->(dbSkip())
		 			Loop
		 		Endif
		 		
		 		cStrTxt += "14"                          		// 	Tipo  	
				cStrTxt += Substr(cData,1,4) 		 			// 	Ano de Referência
				cStrTxt += Substr(cData ,5,2) 		 			// 	Mês de Referência
				cStrTxt += StrZero(VAL(aFiliais[5]),9,0)  	// 	Inscrição Estadual				
				cStrTxt += StrZero(C2S->C2S_TOTDEB * 100, 12)	//	Valor Débito do Imposto Saídas Tributadas
				cStrTxt += StrZero(C2S->C2S_TAJUDB * 100, 12)	//	Valor Débito do Imposto Outros Débitos
				cStrTxt += StrZero(C2S->C2S_ESTCRE * 100, 12)	//	Valor Débito do Imposto Estorno de Crédito
				cStrTxt += StrZero(C2S->C2S_TOTCRE * 100, 12)	//	Valor Crédito do Imposto Entradas Tributadas
				cStrTxt += StrZero(C2S->C2S_AJUCRE * 100, 12)	//	Valor Crédito do Imposto Outros Créditos
				cStrTxt += StrZero(C2S->C2S_ESTDEB * 100, 12)	//	Valor Crédito do Imposto Estorno de Débito
				cStrTxt += StrZero(C2S->C2S_CREANT * 100, 12)	//	Valor Crédito do Imposto Saldo Credor Período Anterior
				cStrTxt += CRLF	   
					
				C2S->(dbSkip())
			EndDo
		EndIf		
	 	
	 	IF cStrTxt != ""
			WrtStrTxt( nHandle, cStrTxt )
			GerTxtDMA( nHandle, cTxtSys, aFiliais[1] + "_TIPO14")
		EndIf 
		
		Recover
		lFound := .F.
	End Sequence
	
Return
