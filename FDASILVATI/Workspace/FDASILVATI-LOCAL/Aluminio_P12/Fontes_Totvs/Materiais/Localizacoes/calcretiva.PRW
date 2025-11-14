#Include "protheus.CH"
Function CalcDIOTMEX(cForDe,cLojaDe,cForAte,cLojaAte,dDataIni,dDataFim,cTipo)

Local nI:= 1
Local aImposto:={}
Local lAchouIva:=.T.
Local nHdl := -1            
Local lAchou:=.F.


dbSelectArea("SE5")  
dBSetOrder(1)
cArqInd  := CriaTrab(nil,.F.)
cChave   := "E5_FILIAL+E5_CLIFOR+E5_LOJA+DTOS(E5_DTDIGIT)+E5_TIPO"
IndRegua("SE5",cArqInd,cChave,,"Empty(SE5->E5_ORDREC)","Selecionando Registros...")  //"Selecionando Registros..."
nIndex := RetIndex("SE5")
dbSelectArea("SE5")
#IFNDEF TOP
	dbSetIndex(cArqInd+OrdBagExt())
#ENDIF
dbSelectArea("SE5")
dbSetOrder(nIndex+1)

SA2->(DbSetOrder(1))
SEK->(DbSetOrder(2))
SA1->(DbSetOrder(1))
SF1->(DbSetOrder(1)) 
SA2->(DbGotop())
SA1->(DbGotop())

aStruct := {}

Aadd(aStruct, {"CODIGO","C",6,0})
Aadd(aStruct, {"LOJA"  ,"C",2,0})
Aadd(aStruct, {"TPMOV"  ,"N",1,0})
Aadd(aStruct, {"BSIVA0" 	,"N",12,0})    //Aliquota Zero
Aadd(aStruct, {"BSIVA15"  	,"N",12,0})   //Valor de los actos 
Aadd(aStruct, {"VLIVA15"  	,"N",12,0})  //Monto
Aadd(aStruct, {"BSIVA10"  	,"N",12,0})   
Aadd(aStruct, {"VLIVA10"  	,"N",12,0})   
Aadd(aStruct, {"BSIVA15I" 	,"N",12,0})   
Aadd(aStruct, {"VLIVA15I"	,"N",12,0})   
Aadd(aStruct, {"BSIVA10I" 	,"N",12,0})   
Aadd(aStruct, {"VLIVA10I"	,"N",12,0})   
Aadd(aStruct, {"BSIVAIE" 	,"N",12,0})    //Exentos importacao
Aadd(aStruct, {"BSIVAI" 	,"N",12,0})    //Exentos no importacion
Aadd(aStruct, {"IVARET" 	,"N",12,0})    //Iva retenido
Aadd(aStruct, {"IVADEV" 	,"N",12,0})    //Iva Devolucoes
Aadd(aStruct, {"BSIVAIM"	,"N",12,0})
Aadd(aStruct, {"BSIVA"		,"N",12,0})
Aadd(aStruct, {"VLIVAIM"	,"N",12,0})
Aadd(aStruct, {"IVATRAS"	,"N",12,0})     //IVA Trasladado

If Select("DIO")>0
	DIO->(DbCloseArea())
EndIf

cArq  := CriaTrab(aStruct)
cInd := Left(cArq,7)+"A"
dbUseArea(.T.,, cArq, "DIO", .F., .F. )
IndRegua("DIO",cInd,"CODIGO+LOJA",,,"Selecionando Registros...")	//"Selecionando Registros..."
dbClearIndex()
dbSetIndex(cInd+OrdBagExt())


SA2->(DbSeek(xFilial("SA2")+cForDe+cLojaDe,.T.) )
While SA2->(!EOF()) .AND.SA2->A2_FILIAL == xFilial("SA2") .And.  SA2->A2_COD <= cForAte .And. SA2->A2_LOJA <= cLojaAte
	
	SEK->(DbSeek(xFilial("SEK")+SA2->A2_COD+SA2->A2_LOJA+Dtos(dDataIni),.T.) )

	While SEK->(!EOF()) .AND. SA2->A2_COD==SEK->EK_FORNECE .AND. SA2->A2_LOJA==SEK->EK_LOJA .And. SEK->EK_DTDIGIT <= dDataFim .And. SEK->EK_FILIAL==xFilial("SEK")
		
		DBSelectArea("SF1")
		DbSetOrder(1)
		
		If SF1->(DbSeek(xFilial("SF1")+SEK->EK_NUM+SEK->EK_PREFIXO+SEK->EK_FORNECE+SEK->EK_LOJA+SEK->EK_TIPO)) 
			nRateio := Round(xMoeda(SEK->EK_VALOR,Val(SEK->EK_MOEDA),1,SEK->EK_VENCTO,5),MsDecimais(1))/Round(xMoeda(SF1->F1_VALBRUT,SF1->F1_MOEDA,1,SF1->F1_DTDIGIT,5),MsDecimais(1))
			
			DBSelectArea("SD1")
			DbSetOrder(1)
			SD1->(DbSeek(xFilial("SD1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA))
			If SD1->(Found())
				Do while xFilial("SD1")==SD1->D1_FILIAL.And.SF1->F1_DOC==SD1->D1_DOC.AND.;
					SF1->F1_SERIE==SD1->D1_SERIE.AND.SF1->F1_FORNECE==SD1->D1_FORNECE;
					.AND.SF1->F1_LOJA==SD1->D1_LOJA.AND.!SD1->(EOF())
					
					If AllTrim(SD1->D1_ESPECIE)<>AllTrim(SF1->F1_ESPECIE)
						SD1->(DbSkip())
						Loop
					Endif
					cImport	:= SA2->A2_TIPOTER
					aImposto	:=	DefImposto(SD1->D1_TES)
					SF4->(DbSetOrder(1))
					SF4->(DbSeek(xFilial("SF4")+SD1->D1_TES))
					nPercIva :=	100-SF4->F4_PIVADED //% do iva creditavel
					lAchou	:=	.F.
					lAchouIva:=	.F.
				 	lIvaRet :=.F.
					For nI:=1 to Len(aImposto)
						If Subs(aImposto[nI][1],1,2)="IV"
							cCampoBase:="SD1->D1_"+ aImposto[nI][7]
							cCampoAliq:="SD1->D1_"+ aImposto[nI][8]
							cCampoVal :="SD1->D1_"+ aImposto[nI][2]
							lAchouIva:=.T.
						 	lAchou:=.T.
							If !DIO->(DbSeek(SEK->EK_FORNECE+SEK->EK_LOJA+Str(&cCampoAliq,8,2) ) )
						 		lAchou:=.F.
							EndIf
						ElseIf Subs(aImposto[nI][1],1,2)="RI"	
							cCampoIvaRet :="SD1->D1_"+ aImposto[nI][2]
							lAchouIva:=.T.
						 	lAchou:=.T.
						 	lIvaRet :=.T.
							If !DIO->(DbSeek(SEK->EK_FORNECE+SEK->EK_LOJA+Str(&cCampoAliq,8,2) ) )
						 		lAchou:=.F.
							EndIf	
						EndIf		
						RecLock("DIO",Iif(!lAchou,.T.,.F.))
						If !lAchou
							DIO->CODIGO	:=	SEK->EK_FORNECE
							DIO->LOJA	:=	SEK->EK_LOJA
						EndIf
				
						If cTipo == "1-Simplificada"
						
							If cImport=="04"
								DIO->BSIVA:= DIO->BSIVA+(&cCampoBase  * nRateio)
								DIO->BSIVA0	:=	DIO->BSIVA0+(&cCampoBase * nRateio)
	              			Else
								DIO->BSIVAIM:= DIO->BSIVAIM + (&cCampoBase * nRateio)
						  		DIO->VLIVAIM	:=	DIO->VLIVAIM +(&cCampoVal  * nRateio	* nPercIva/100)
							
							EndIf 
					  		
					  		If lIvaRet
							  	DIO->IVARET:= DIO->IVARET+(&cCampoIvaRet  * nRateio * nPercIva/100)	
					  		EndIf
						Else		
							Do Case 
								CASE &cCampoAliq == 0
									DIO->BSIVA0	:=	DIO->BSIVA0+(&cCampoBase * nRateio)
								CASE &cCampoAliq == 10 .And. cImport=="04"
									DIO->BSIVA10	:=	DIO->BSIVA10	+(&cCampoBase * nRateio)
									DIO->VLIVA10	:=	DIO->VLIVA10 	+(&cCampoVal  * nRateio	* nPercIva/100)
								CASE &cCampoAliq == 15 .And. cImport=="04"
									DIO->BSIVA15	:=	DIO->BSIVA15	+(&cCampoBase * nRateio)
									DIO->VLIVA15	:=	DIO->VLIVA15 	+(&cCampoVal  * nRateio * nPercIva/100)
								CASE &cCampoAliq == 10 .And. cImport<>"04"
									DIO->BSIVA10I	:=	DIO->BSIVA10I	+(&cCampoBase * nRateio)
									DIO->VLIVA10I	:=	DIO->VLIVA10I 	+(&cCampoVal  * nRateio * nPercIva/100)
								CASE &cCampoAliq == 15 .And. cImport<>"04"
									DIO->BSIVA15I	:=	DIO->BSIVA15I	+(&cCampoBase * nRateio)
									DIO->VLIVA15I	:=	DIO->VLIVA15I 	+(&cCampoVal  * nRateio * nPercIva/100)
							EndCase
				  	 		If lIvaRet
								DIO->IVARET:= DIO->IVARET+(&cCampoIvaRet  * nRateio * nPercIva/100)		
							EndIf	
						EndIf
						DIO->(MsUnlock())
					Next
					
					If !lAchouIva // Nao calculou Iva
						If !DIO->(DbSeek(SEK->EK_FORNECE+SEK->EK_LOJA) )
							lAchouArq:=.F.
						EndIf
						RecLock("DIO",Iif(!lAchouArq,.T.,.F.))
						If !lAchouArq
							DIO->CODIGO	:=	SEK->EK_FORNECE
							DIO->LOJA	:=	SEK->EK_LOJA
						EndIf
						If cImport<>"04"
							DIO->BSIVAIE	:=	DIO->BSIVAIE	+ (xMoeda(SD1->D1_TOTAL,SF1->F1_MOEDA,1,,5) * nRateio)
						Else						
							DIO->BSIVAI		:=	DIO->BSIVAI		+ (xMoeda(SD1->D1_TOTAL,SF1->F1_MOEDA,1,,5) * nRateio)
						Endif
						
						DIO->(MsUnlock())
					EndIf
					SD1->(DbSkip())
				EndDo
			EndIf
		EndIf
		SEK->(DbSkip())
	EndDo


// inicio da implementacao para os titulos baixados pela rotina de Compensacao CP    
	DbselectArea("SE5")
	SE5->(DbSeek(xFilial("SE5")+SA2->A2_COD+SA2->A2_LOJA+Dtos(dDataIni),.T.) )
  
	
	While SE5->(!EOF()) .AND. SA2->A2_COD==SE5->E5_CLIFOR .AND. SA2->A2_LOJA==SE5->E5_LOJA .And. SE5->E5_DTDIGIT <= dDataFim .And. SE5->E5_FILIAL==xFilial("SE5")
		If Empty(SE5->E5_ORDREC)
			If SE5->E5_TIPO$MV_CPNEG
				DBSelectArea("SF2")
				DbSetOrder(2)
	
				If SF2->(DbSeek(xFilial("SF2")+SE5->E5_CLIFOR+SE5->E5_LOJA+SE5->E5_NUMERO+SE5->E5_PREFIXO))  
	
			     	lAchou:=.F.
					While SF2->(!EOF()) .and. !lAchou 
						If (SF2->F2_CLIENTE==SE5->E5_CLIFOR .AND. SF2->F2_LOJA==SE5->E5_LOJA .And. SF2->F2_DOC==SE5->E5_NUMERO .And. Alltrim(SE5->E5_TIPO)<>Alltrim(SF2->F2_ESPECIE) .And. SF2->F2_FILIAL==xFilial("SF2"))
			       
					       	SF2->(DBSkip())
				       	Else
				      	 	lAchou:=.T.
				       EndIf
				   	EndDo                                                                                                                                                                                                        
					 
					If SF2->(!EOF())
					
						nRateio := Round(xMoeda(SE5->E5_VALOR,Val(SE5->E5_MOEDA),1,SE5->E5_VENCTO,5),MsDecimais(1))/Round(xMoeda(SF2->F2_VALBRUT,SF2->F2_MOEDA,1,SF2->F2_DTDIGIT,5),MsDecimais(1))
					
						DBSelectArea("SD2")
						DbSetOrder(3)
						SD2->(DbSeek(xFilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA))
					 
						If SD2->(Found())
						
							Do while xFilial("SD2")==SD2->D2_FILIAL.And.SF2->F2_DOC==SD2->D2_DOC.AND.;
								SF2->F2_SERIE==SD2->D2_SERIE.AND.SF2->F2_CLIENTE==SD2->D2_CLIENTE;
								.AND.SF2->F2_LOJA==SD2->D2_LOJA.AND.!SD2->(EOF())
							
								If AllTrim(SD2->D2_ESPECIE)<>AllTrim(SF2->F2_ESPECIE) 
									SD2->(DbSkip())
									Loop
								Endif
								aImposto	:=	DefImposto(SD2->D2_TES)
								SF4->(DbSetOrder(1))
								SF4->(DbSeek(xFilial("SF4")+SD2->D2_TES))
								nPercIva :=	100-SF4->F4_PIVADED //% do iva creditavel
								lAchou	:=	.F.
								lAchouIva:=	.F.
							 	lIvaRet :=.F.
							
								For nI:=1 to Len(aImposto)
									If Subs(aImposto[nI][1],1,2)="IV"  
								
										cValIvaDev :="SD2->D2_"+ aImposto[nI][2]
										lAchouIva:=.T.
									 	lAchou:=.T.
										If !DIO->(DbSeek(SE5->E5_CLIFOR+SE5->E5_LOJA+Str(&cValIvaDev,8,2)))
									 		lAchou:=.F.
										EndIf
									EndIf		
									RecLock("DIO",Iif(!lAchou,.T.,.F.))
									If !lAchou
										DIO->CODIGO	:=	SE5->E5_CLIFOR
										DIO->LOJA	:=	SE5->E5_LOJA
									EndIf
									If SE5->E5_TIPO$MV_CPNEG
									  	DIO->IVADEV	:=	DIO->IVADEV +(&cValIvaDev  * nRateio	* nPercIva/100)
		  							EndIf	
									DIO->(MsUnlock())	
								Next
							
								SD2->(DbSkip())
							EndDo
						EndIf
			   		EndIf
				EndIf
			Else
				DBSelectArea("SF1")
				DbSetOrder(1)
				
				If SF1->(DbSeek(xFilial("SF1")+SE5->E5_NUMERO+SE5->E5_PREFIXO+SE5->E5_CLIFOR+SE5->E5_LOJA+Padr(SE5->E5_TIPO, Len(SF2->F2_ESPECIE))))
					nRateio := Round(xMoeda(SE5->E5_VALOR,Val(SE5->E5_MOEDA),1,SE5->E5_VENCTO,5),MsDecimais(1))/Round(xMoeda(SF1->F1_VALBRUT,SF1->F1_MOEDA,1,SF1->F1_DTDIGIT,5),MsDecimais(1))
					
					DBSelectArea("SD1")
					DbSetOrder(1)
					SD1->(DbSeek(xFilial("SD1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA))
					If SD1->(Found())
						Do while xFilial("SD1")==SD1->D1_FILIAL.And.SF1->F1_DOC==SD1->D1_DOC.AND.;
							SF1->F1_SERIE==SD1->D1_SERIE.AND.SF1->F1_FORNECE==SD1->D1_FORNECE;
							.AND.SF1->F1_LOJA==SD1->D1_LOJA.AND.!SD1->(EOF())
					
							If AllTrim(SD1->D1_ESPECIE)<>AllTrim(SF1->F1_ESPECIE)
								SD1->(DbSkip())
								Loop
							Endif
							cImport	:= SA2->A2_TIPOTER
							aImposto	:=	DefImposto(SD1->D1_TES)
							SF4->(DbSetOrder(1))
							SF4->(DbSeek(xFilial("SF4")+SD1->D1_TES))
							nPercIva :=	100-SF4->F4_PIVADED //% do iva creditavel
							lAchou	:=	.F.
							lAchouIva:=	.F.
						 	lIvaRet :=.F.
							For nI:=1 to Len(aImposto)
								If Subs(aImposto[nI][1],1,2)="IV"
									cCampoBase:="SD1->D1_"+ aImposto[nI][7]
									cCampoAliq:="SD1->D1_"+ aImposto[nI][8]
									cCampoVal :="SD1->D1_"+ aImposto[nI][2]
									lAchouIva:=.T.
								 	lAchou:=.T.
									If !DIO->(DbSeek(SE5->E5_CLIFOR+SE5->E5_LOJA+Str(&cCampoAliq,8,2) ) )
								 		lAchou:=.F.
									EndIf
								ElseIf Subs(aImposto[nI][1],1,2)="RI"	
									cCampoIvaRet :="SD1->D1_"+ aImposto[nI][2]
									lAchouIva:=.T.
								 	lAchou:=.T.
								 	lIvaRet :=.T.
									If !DIO->(DbSeek(SE5->E5_CLIFOR+SE5->E5_LOJA+Str(&cCampoAliq,8,2) ) )
								 		lAchou:=.F.
									EndIf	
								EndIf		
								RecLock("DIO",Iif(!lAchou,.T.,.F.))
								If !lAchou
									DIO->CODIGO	:=	SE5->E5_CLIFOR
									DIO->LOJA	:=	SE5->E5_LOJA
								EndIf
								
								If cTipo == "1-Simplificada"
								
									If cImport=="04"
										DIO->BSIVA:= DIO->BSIVA+(&cCampoBase  * nRateio)
										DIO->BSIVA0	:=	DIO->BSIVA0+(&cCampoBase * nRateio)
			                  		Else
										DIO->BSIVAIM:= DIO->BSIVAIM + (&cCampoBase * nRateio)
									  	DIO->VLIVAIM	:=	DIO->VLIVAIM +(&cCampoVal  * nRateio	* nPercIva/100)
									EndIf 
								  	If lIvaRet
									  	DIO->IVARET:= DIO->IVARET+(&cCampoIvaRet  * nRateio * nPercIva/100)	
								  	EndIf
								Else		
									Do Case 
										CASE &cCampoAliq == 0
											DIO->BSIVA0	:=	DIO->BSIVA0+(&cCampoBase * nRateio)
										CASE &cCampoAliq == 10 .And. cImport=="04"
											DIO->BSIVA10	:=	DIO->BSIVA10	+(&cCampoBase * nRateio)
											DIO->VLIVA10	:=	DIO->VLIVA10 	+(&cCampoVal  * nRateio	* nPercIva/100)
										CASE &cCampoAliq == 15 .And. cImport=="04"
											DIO->BSIVA15	:=	DIO->BSIVA15	+(&cCampoBase * nRateio)
											DIO->VLIVA15	:=	DIO->VLIVA15 	+(&cCampoVal  * nRateio * nPercIva/100)
										CASE &cCampoAliq == 10 .And. cImport<>"04"
											DIO->BSIVA10I	:=	DIO->BSIVA10I	+(&cCampoBase * nRateio)
											DIO->VLIVA10I	:=	DIO->VLIVA10I 	+(&cCampoVal  * nRateio * nPercIva/100)
										CASE &cCampoAliq == 15 .And. cImport<>"04"
											DIO->BSIVA15I	:=	DIO->BSIVA15I	+(&cCampoBase * nRateio)
											DIO->VLIVA15I	:=	DIO->VLIVA15I 	+(&cCampoVal  * nRateio * nPercIva/100)
									EndCase
		
							  		If lIvaRet
										DIO->IVARET:= DIO->IVARET+(&cCampoIvaRet  * nRateio * nPercIva/100)		
									EndIf	
								EndIf
								DIO->(MsUnlock())
							Next
							
							If !lAchouIva // Nao calculou Iva
								If !DIO->(DbSeek(SE5->E5_CLIFOR+SE5->E5_LOJA) )
									lAchouArq:=.F.
								EndIf
								RecLock("DIO",Iif(!lAchouArq,.T.,.F.))
								If !lAchouArq
									DIO->CODIGO	:=	SE5->E5_CLIFOR
									DIO->LOJA	:=	SE5->E5_LOJA
								EndIf
								If cImport<>"04"
									DIO->BSIVAIE	:=	DIO->BSIVAIE	+ (xMoeda(SD1->D1_TOTAL,SF1->F1_MOEDA,1,,5) * nRateio)
								Else						
									DIO->BSIVAI		:=	DIO->BSIVAI		+ (xMoeda(SD1->D1_TOTAL,SF1->F1_MOEDA,1,,5) * nRateio)
								Endif
								
								DIO->(MsUnlock())
							EndIf
							SD1->(DbSkip())
						EndDo
					EndIf
				EndIf
			EndIf   
		Endif	
		SE5->(DbSkip())
	EndDo

	SA2->(DbSkip())
EndDo

DIO->(DbGotop())

FClose(nHdl)
Return()
