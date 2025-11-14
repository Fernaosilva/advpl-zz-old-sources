#Include 'Protheus.ch'

//-------------------------------------------------------------------
/*/{Protheus.doc} Regt051

Realiza a geracao do registro T051 do TAF

@Param  nHdlTxt		-> Handle de Geracao do Arquivo
		aWizard		-> Informações da Wizard da rotina
		cTpSaida	-> Indica se a extração é para arquivo texto ou banco a banco
		aMovSemIe	-> Valores para operações interestaduais sem Inscrição de Substituto
		aIcmPago	-> Valores das guias geradas para o array aMovSemIe
		
@Return ( Nil )

@author Paulo Sergio V. B. Santana
@since  19/04/2013
@version 1.0

/*/
//-------------------------------------------------------------------
Function RegT051( nHdlTxt , aWizard , cTpSaida , aT051_300, aT051_310, aT051_311, aT051_312, aT051_313, aT051_316 )
Local aRegs 			:= {}
Local cReg     		:= "T051"
Local dDataDe   		:= aWizard[1][3]
Local dDataAte  		:= aWizard[1][4]
Local nX,nY,nZ,nW,nK	:= 0 

For Nx := 1 to len(aT051_300)
	aRegs := {}
	
	Aadd( aRegs,	{"T051",;					//01 - REG
		aT051_300[nX][2] ,; 					//02 - UF
		aT051_300[nX][3] ,; 					//03 - DT_INI
		aT051_300[nX][4] ,; 					//04 - DT_FIN
		aT051_310[nX][3] ,;					//05 - VL_SLD_CRED_ANT_DIFAL
		aT051_310[nX][4] ,;      			//06 - VL_TOT_DEBITOS_DIFAL
		aT051_310[nX][5] ,;					//07 - VL_OUT_DEB_DIFAL
		aT051_310[nX][6] ,;					//08 - VL_EST_CRED_DIFAL
		aT051_310[nX][7] ,;					//09 - VL_TOT_CREDITOS_DIFAL
		aT051_310[nX][8] ,;					//10 - VL_OUT_CRED_DIFAL
		aT051_310[nX][9] ,;					//11 - VL_EST_DEB_DIFAL
		aT051_310[nX][10] ,;					//12 - VL_SLD_DEV_ANT_DIFAL
		aT051_310[nX][11] ,;					//13 - VL_DEDUÇÕES_DIFAL
		aT051_310[nX][12] ,;					//14 - VL_RECOL_DIFAL
		aT051_310[nX][13] ,; 				//15 - VL_SLD_CRED_TRANSPORTAR_DIFAL
		aT051_310[nX][14] ,;					//16 - DEB_ESP_DIFAL
		aT051_310[nX][15] ,;         		//17 - VL_SLD_CRED_ANT_FCP
		aT051_310[nX][16] ,;					//18 - VL_TOT_DEB_FCP
		aT051_310[nX][17] ,;         		//19 - VL_OUT_DEB_FCP
		aT051_310[nX][18] ,;        		//20 - VL_EST_CRE_FCP
		aT051_310[nX][19] ,;        		//21 - VL_TOT_CRED_FCP
		aT051_310[nX][20] ,;					//22 - VL_OUT_CRED_FCP
		aT051_310[nX][21] ,; 				//23 - VL_EST_DEB_FCP
		aT051_310[nX][22] ,;             	//24 - VL_SLD_DEV_ANT_FCP
		aT051_310[nX][23] ,;					//25 - VL_DEDUÇÕES_FCP
		aT051_310[nX][24] ,;					//26 - VL_RECOL_FCP
		aT051_310[nX][25] ,;					//27 - VL_SLD_CRED_TRANSPORTAR_FCP
		aT051_310[nX][26] } )				//28 - DEB_ESP_FCP
	
		FConcTxt( aRegs, nHdlTxt )
					
	For nY := 1 to len(aT051_311)
		If aT051_311[nY][1] == Nx
			aRegs := {}
			Aadd( aRegs,	{"T051AA",;
					aT051_311[nY][3],;		//02 - COD_AJ_APUR
					aT051_311[nY][4],;		//03 - DESCR_COMPL_AJ
					aT051_311[nY][5]} )		//04 - VL_AJ_APUR
			FConcTxt( aRegs, nHdlTxt )
					
			For nZ := 1 to len(aT051_312)
				If aT051_312[nZ][1] == nY
					aRegs := {}
					Aadd( aRegs,	{"T051AB",;
							aT051_312[nZ][8],;
							aT051_312[nZ][3],;		//03 - NUM_DA
							aT051_312[nZ][4],;		//04 - NUM_PROC
							aT051_312[nZ][5],;		//05 - IND_PROC
							aT051_312[nZ][7]} )		//06 - TXT_COMPL
					FConcTxt( aRegs, nHdlTxt )
				Endif
			Next
			//INFORMAÇÕES ADICIONAIS DA NOTA
			For nK := 1 to len(aT051_313)
				If aT051_313[nK][1] == nY
					aRegs := {}
					Aadd( aRegs,	{"T051AC",;
							aT051_313[nK][3],;		//02 - COD_PART
							aT051_313[nK][4],;		//03 - COD_MOD
							aT051_313[nK][5],;		//04 - SER
							aT051_313[nK][6],;		//05 - SUB
							aT051_313[nK][7],;		//06 - NUM_DOC
							aT051_313[nK][8],;		//05 - CHV_DOCe
							aT051_313[nK][9],;		//05 - DT_DOC
							aT051_313[nK][10],;		//05 - COD_ITEM
							aT051_313[nK][11]} )		//06 - VL_AJ_ITEM
					FConcTxt( aRegs, nHdlTxt )
				Endif
			Next
		Endif				
	Next
	
	//GUIA DE RECOLHIMENTO				
	For nW := 1 to len(aT051_316)
		If aT051_316[nW][1] == Nx
			aRegs := {}
			Aadd( aRegs,	{"T051AD",;
					aT051_316[nW][12] ,;		//02 - COD_DA
					aT051_316[nW][13],;		//03 - NUM_DA
					aT051_316[nW][14],;		//04 - NUM_PROC
					aT051_316[nW][15]} )		//05 - IND_PROC		
			FConcTxt( aRegs, nHdlTxt )
		Endif				
	Next
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Grvava o registro na TABELA TAFST1 e limpa o array aDadosST1.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cTpSaida == "2" 
		FConcST1()
	EndIf
Next

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Libero Handle do Arquivo  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cTpSaida == "1" 
	FClose( nHdlTxt )
EndIf

Return
