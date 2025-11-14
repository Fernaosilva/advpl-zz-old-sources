#Include "Protheus.Ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณDNF2010   บAutor  ณErica E. Souza      บ Data ณ 12/01/2011  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGeracao dos movimentos de saida por filial para o meio      บฑฑ
ฑฑบ          ณmagnetico DNF2010.                                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSigaFis                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function DNF2010(dDtInicial,dDtFinal,cFilIni,cFilFim, aFilsSel)

Local aTRBS 	:= DNF2010TRB()
Default aFilsSel	:= {}

cFilIni := Iif(Empty(cFilIni),PadR("01",FWGETTAMFILIAL),cFilIni)
cFilFim := Iif(Empty(cFilFim),PadR("99",FWGETTAMFILIAL),cFilFim)

DNF2010Proc(dDtInicial,dDtFinal,cFilIni,cFilFim, aFilsSel) 
	
Return(aTRBs)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณDNF2010ProcบAutor  ณErica E. Souza      บ Data ณ 12/01/2011  บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณProcessa os movimentos por filial                            บฑฑ
ฑฑบ          ณ                                                             บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณDNF2010                                                      บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function DNF2010Proc(dDtInicial,dDtFinal,cFilIni,cFilFim,aFilsSel)

	Local cTrabalho	:= ""
	Local cProdDNF	:= GetNewPar("MV_PRODDNF","")
	Local cConvDNF	:= GetNewPar("MV_CONVDNF","")
	Local cVolDNF	:= GetNewPar("MV_VOLDNF","")
	Local cTpCvDNF  := GetNewPar("MV_TPCVDNF","")
	Local cNF		:= ""
	Local cSerie	:= ""
	Local cCliente	:= ""
	Local cLoja		:= ""
	Local cFild2	:= ""
    Local cFilOri	:= SM0->M0_CODFIL
	Local nReg		:= 0   
	Local nEmp		:= 0
	Default aFilsSel:= {}

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณAreas e indices de trabalhoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	dbSelectArea("SF3")
	SF3->(dbSetOrder(5))
	dbSelectArea("SD2")
	SD2->(dbSetOrder(3))
	dbSelectArea("SB5")
	SB5->(dbSetOrder(1))
	dbSelectArea("SB1")
	SB1->(dbSetOrder(1)) 

	#IFDEF TOP
		cFilIni	:= Space(FWGETTAMFILIAL)
		cFilFim	:= Replicate('Z',FWGETTAMFILIAL)	
	#ENDIF 
    
	#IFDEF TOP
		For nEmp := 1 to Len(aFilsSel)
			If aFilsSel[ nEmp, 1 ]
				cFilAnt := aFilsSel[ nEmp, 2 ]
            	cFilAtu := aFilsSel[ nEmp, 2 ]
		
				// Se nใo aglutina, tratarแ somente a filial corrente
				If MV_PAR10 == "1"
					If !aFilsSel[nEmp][1]
						Loop
					EndIf
					SM0->(dbSeek(cEmpAnt+aFilsSel[nEmp][2],.F.))
				EndIf	
	#ELSE
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณUm meio magnetico contendo a matriz e todas as filiais.ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		dbSelectArea("SM0")
		SM0->(dbSeek(cEmpAnt+cFilIni,.T.))
	
		While ! SM0->(Eof()) .And. SM0->M0_CODIGO == cEmpAnt .And. SM0->M0_CODFIL <= cFilFim
	#ENDIF
	
			dbSelectArea("SM0")
	       SM0->(dbSeek(cEmpAnt+cFilAtu,.T.))
	       	
	       cFilAnt := SM0->M0_CODFIL
			cNF		:= ""
			cSerie	:= ""
			cCliente:= ""
			cLoja	:= ""
			cFild2	:= ""
		
			cTrabalho := CriaTrab(Nil, .F.)
			IndRegua("SD2",cTrabalho,SD2->(IndexKey()),,"SD2->D2_FILIAL == '" + xFilial("SD2") + "' .AND. DTOS(SD2->D2_EMISSAO) >= '" + DTOS(dDtInicial) + "' .AND. DTOS(SD2->D2_EMISSAO) <= '" + DTOS(dDtFinal) + "' .AND. SUBSTR(SD2->D2_CF,1,1) >= '5' .AND. SD2->D2_TIPO <> 'S'")
			Do While ! SD2->(Eof())
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณSomente serใo processados notas fiscais que possuํrem ณ
				//ณprodutos com o codigo da DNF.                         ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		   		SF3->(dbSeek(xFilial("SF3")+SD2->D2_SERIE+SD2->D2_DOC))
				SB1->(dbSeek(xFilial("SB1") + SD2->D2_COD))
				SB5->(dbSeek(xFilial("SB5") + SD2->D2_COD))
				If SD2->D2_TIPO$"DB"
					SA2->(dbSeek(xFilial("SA2")+SD2->D2_CLIENTE+SD2->D2_LOJA))
				Else
					SA1->(dbSeek(xFilial("SA1")+SD2->D2_CLIENTE+SD2->D2_LOJA))
				Endif
					
				If SD2->D2_TIPO $ "ICSP" .Or. Empty(&(cProdDNF)) .Or. !Empty(SD2->D2_PDV)
					SD2->(dbSkip())
					Loop
				Endif
				
		        If SD2->D2_DOC <> cNF .Or. SD2->D2_SERIE <> cSerie .Or. ;
		        	SD2->D2_CLIENTE <> cCliente .Or. SD2->D2_LOJA <> cLoja .Or.;
		        	SD2->D2_FILIAL <> cFild2
					cNF			:= SD2->D2_DOC
					cSerie		:= SD2->D2_SERIE
					cCliente	:= SD2->D2_CLIENTE
					cLoja		:= SD2->D2_LOJA
					cFild2		:= SD2->D2_FILIAL
					nReg		+= 1
		
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณRegistro 0 - Dados da Nota Fiscalณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
					RecLock("R00",.T.)
					R00->A00_PER	:= StrZero(Year(dDtFinal),4) + StrZero(Month(dDtFinal),2)
					R00->A00_EMITE	:= StrZero(Val(SM0->M0_CGC),14) 
					R00->A00_NF		:= StrZero(Val(SD2->D2_DOC),TamSX3("F2_DOC")[1])
					R00->A00_SERIE	:= If(Empty(SD2->D2_SERIE),"000",SD2->D2_SERIE)
					R00->A00_EMIS	:= SD2->D2_EMISSAO
					R00->A00_SAI	:= SD2->D2_EMISSAO
					If Substr(SD2->D2_CF,1,1) == "7"
						R00->A00_DEST	:= ""
					Else				
						If SD2->D2_TIPO$"DB"
							R00->A00_DEST :=SA2->A2_CGC
						Else
							R00->A00_DEST :=SA1->A1_CGC
						Endif
						//Comparacao de CNPJs
						If AllTrim(SM0->M0_CGC) == AllTrim(R00->A00_DEST)
							R00->A00_DEST := replicate("9",14)
						Endif 
					Endif
					R00->A00_OBSERV	:= SF3->F3_OBSERV
					R00->A00_REG 	:= nReg
					MsUnLock()		 		
				Endif
		
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณRegistro 1 - Itens do Documento Fiscalณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				RecLock("R01",.T.)
				R01->A01_PER  	:= StrZero(Year(dDtFinal),4) + StrZero(Month(dDtFinal),2)
				R01->A01_EMITE	:= StrZero(Val(SM0->M0_CGC),14) 
				R01->A01_NF		:= StrZero(Val(SD2->D2_DOC),TamSX3("F2_DOC")[1])
				R01->A01_SERIE	:= If(Empty(SD2->D2_SERIE),"000",SD2->D2_SERIE)
				R01->A01_EMIS	:= SD2->D2_EMISSAO
				R01->A01_ITEM	:= SD2->D2_ITEM
				R01->A01_PROD	:= &(cProdDNF)
				R01->A01_CAPAC	:= &(cVolDNF)
				R01->A01_CFOP	:= SD2->D2_CF
				R01->A01_UN		:= SD2->D2_UM
				R01->A01_QUANT	:= SD2->D2_QUANT
				R01->A01_UNIT	:= SD2->D2_PRCVEN
				R01->A01_TOTAL	:= SD2->D2_TOTAL
				R01->A01_IPI	:= SD2->D2_IPI
				If &(cConvDNF) == 0  .Or. Empty(&(cConvDNF))
					R01->A01_ESTAT := 0
				Else
					If &(cTpCvDNF) == ""
						If (SB1->B1_TIPCONV)=="M"
							R01->A01_ESTAT := &(cConvDNF) * SD2->D2_QUANT
						Else
							R01->A01_ESTAT := &(cConvDNF) / SD2->D2_QUANT
				   		Endif
				   	Else
				   		If &(cTpCvDNF)=="M"
							R01->A01_ESTAT := &(cConvDNF) * SD2->D2_QUANT
						Else
							R01->A01_ESTAT := &(cConvDNF) / SD2->D2_QUANT
				   		Endif
				   	Endif	
				Endif			       
				R01->A01_REG 	:= nReg
				MsUnLock()
				SD2->(dbSkip())
			Enddo
	
	#IFDEF TOP  
				// Se nใo aglutina, aborta o Loop
				If MV_PAR10 == "2"
					Exit
				EndIf	
			EndIf
		Next
	#ELSE
		SM0->(dbSkip())
	Enddo
	#ENDIF

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณVolta a empresa anteriormente selecionada.ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	dbSelectArea("SM0")
	SM0->(dbSeek(cEmpAnt+cFilOri,.T.))
	cFilAnt := SM0->M0_CODFIL

	#IFNDEF TOP
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณDeletando os Indices                                                    ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		dbSelectArea("SD2")
		RetIndex("SD2")
		dbClearFilter()
		Ferase(cTrabalho+OrdBagExt())
	#ENDIF
	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณDNF2010TRBบAutor  ณErica E. Souza      บ Data ณ 12/01/2011  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณCria tabelas temporarias para processamento por filial      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณDNF2010                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function DNF2010TRB()

	Local cArq00		:= ""
	Local cArq01		:= ""
	Local aStru00  	:= {}
	Local aStru01  	:= {}
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณCriacao os arquivos de trabalho                                         ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณRegistro 0 - Dados das Notas Fiscais                                    ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	AADD(aStru00,{"A00_REG"		,"N",020,0})
	AADD(aStru00,{"A00_PER"		,"C",006,0})
	AADD(aStru00,{"A00_EMITE"	,"C",014,0})
	AADD(aStru00,{"A00_NF"		,"C",TamSX3("F2_DOC")[1],0})
	AADD(aStru00,{"A00_SERIE"	,"C",003,0})
	AADD(aStru00,{"A00_EMIS"	,"D",008,0})
	AADD(aStru00,{"A00_SAI"		,"D",008,0})
	AADD(aStru00,{"A00_DEST"	,"C",014,0})
	AADD(aStru00,{"A00_OBSERV"	,"C",070,0})
	//
	cArq00	:=	CriaTrab(aStru00)
	dbUseArea(.T.,__LocalDriver,cArq00,"R00")
	IndRegua("R00",cArq00,"A00_REG")

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณRegistro 1 - Itens das Notas Fiscais                                    ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	AADD(aStru01,{"A01_REG"		,"N",020,0})
	AADD(aStru01,{"A01_PER"		,"C",006,0})
	AADD(aStru01,{"A01_EMITE"	,"C",014,0})
	AADD(aStru01,{"A01_NF"		,"C",TamSX3("F2_DOC")[1],0})
	AADD(aStru01,{"A01_SERIE"	,"C",003,0})
	AADD(aStru01,{"A01_EMIS"	,"D",008,0})
	AADD(aStru01,{"A01_ITEM"	,"C",003,0}) 
	AADD(aStru01,{"A01_PROD"	,"N",003,0}) 	
	AADD(aStru01,{"A01_CAPAC"	,"N",005,0}) 
	AADD(aStru01,{"A01_CFOP"	,"C",004,0}) 
	AADD(aStru01,{"A01_UN"		,"C",002,0})
	AADD(aStru01,{"A01_QUANT"	,"N",014,3}) 
	AADD(aStru01,{"A01_UNIT"	,"N",016,6}) 
	AADD(aStru01,{"A01_TOTAL"	,"N",014,2}) 
	AADD(aStru01,{"A01_IPI"		,"N",006,2}) 
	AADD(aStru01,{"A01_ESTAT"	,"N",014,3}) 
    //
	cArq01	:=	CriaTrab(aStru01)
	dbUseArea(.T.,__LocalDriver,cArq01,"R01")
	IndRegua("R01",cArq01,"A01_REG")

	aTrbs	:=	{{cArq00,"R00"},{cArq01,"R01"}}

Return(aTrbs)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษอออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao   ณDNF2010Del บAutor  ณ Erica E. Souza     บ Data ณ 12/01/2011  บฑฑ
ฑฑฬอออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.    ณApaga arquivos temporarios criados para gerar o arquivo      บฑฑ
ฑฑบ         ณMagnetico                                                    บฑฑ
ฑฑฬอออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso      ณDNF2010                                                      บฑฑ
ฑฑศอออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function DNF2010Del(aDelArqs)

	Local aAreaDel 	:= GetArea()
	Local nI 		:= 0
	
	For nI:= 1 To Len(aDelArqs)
		If File(aDelArqs[ni,1]+GetDBExtension())
			dbSelectArea(aDelArqs[ni,2])
			dbCloseArea()
			Ferase(aDelArqs[ni,1]+GetDBExtension())
			Ferase(aDelArqs[ni,1]+OrdBagExt())
		Endif	
	Next
	
	RestArea(aAreaDel)
	
Return
