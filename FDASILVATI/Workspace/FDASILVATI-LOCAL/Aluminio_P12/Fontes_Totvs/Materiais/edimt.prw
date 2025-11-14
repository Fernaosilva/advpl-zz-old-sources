
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³EDIMT     ³ Autor ³  Cleber S. A. Santos  ³ Data ³ 28.09.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³EDIMT - Informações de Cargas Transportadas através do      ³±±
±±³          ³Estado de Mato Grosso - MT                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ProcDocMT(cTipMan,cFilori,cViagem)
Local aTrbs := {}
Local cCnpj := ""

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gera arquivos temporarios            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aTrbs := GeraTemp()

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Processa Registros                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cCnpj:= ProcReg(cTipMan,cFilori,cViagem)

	AADD(aTrbs,{cCnpj})

Return (aTrbs)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ProcReg    ³ Autor ³Cleber S. A. Santos    ³ Data ³ 28.09.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Processa os documentos contidos nas Cargas                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ProcReg(cTipMan,cFilori,cViagem)
Local cAliasDUD     := GetNextAlias()
Local cAliasDTX     := GetNextAlias()
Local cAliasDTC     := GetNextAlias()
Local aDud          := {"DUD","",cAliasDUD}
Local aDtx          := {"DTX","",cAliasDTX}
Local aDtc          := {"DTC","",cAliasDTC}
Local cCGCDest      := ""
Local cCGCRem       := ""
Local cIEDest       := ""
Local cIERem        := ""
Local cUFDest       := ""
Local cUFRem        := ""
Local nContDoc      := 0
Local nContIten     := 0
Local aTotais       := {}
Local aAreaSM0      := {}
Local cEstDes       := ""
Local cCnpjFil      := ""
Local aManif        := {}
Local aManifValid   := {}
Local lDTCICMRet    := DTC->(FieldPos("DTC_ICMRET")) > 0
Local lDTXTipMan    := DTX->(FieldPos('DTX_TIPMAN')) > 0
Local lCalcMan      := ExistBlock('EDIMTMAN')
Local lEDIReg40     := ExistBlock('EDIREG40')

FsQuery(aDtx,;
		1,;
		"DTX_FILIAL='"  + xFilial("DTX") + "' AND DTX_FILORI='"    + cFilori + "' AND DTX_VIAGEM='"    + cViagem + "'",;
		"DTX_FILIAL=='" + xFilial("DTX") + "' .AND. DTX_FILORI=='" + cFilori + "' .AND. DTX_VIAGEM=='" + cViagem + "'",;
		DTX->(IndexKey()) )

	//-- Carrego todos os manifestos referentes a viagem
	If lCalcMan
		Do While !(cAliasDTX)->(Eof())
			AADD(aManif,{(cAliasDTX)->DTX_MANIFE})
			(cAliasDTX)->(dbSkip())
		EndDo
		//-- Executo ponto de entrada
		aManif := ExecBlock('EDIMTMAN',.F.,.F.,aManif)
		(cAliasDTX)->(dbGotop())
	EndIf

	Do While !(cAliasDTX)->(Eof())
		//------------------------------------------------------------------------------------------
		//Este tratamento foi feito para que não ocorra a duplicidade na impressão dos manifestos 
		//no arquivo, quando o manifesto tiver algum campo CARACTERE devido a tratamentos diversos.
		//------------------------------------------------------------------------------------------
		If (aScan(aManifValid, { |x|  x[1] == VAL((cAliasDTX)->DTX_MANIFE) }) <= 0)
			AADD(aManifValid,{VAL((cAliasDTX)->DTX_MANIFE)})
		//------------------------------------------------------------------------------------------
			aAreaSM0 := SM0->(GetArea())
			SM0->(dbSeek(cEmpAnt+(cAliasDTX)->DTX_FILDCA))
			cEstDes := SM0->M0_ESTENT
			If cEstDes == "MT"
				cCnpjFil:= SM0->M0_CGC
			Endif
			RestArea(aAreaSM0)

			If (cEstDes == "MT" .AND. Substr(cTipMan,1,1)=="E") .Or. (cEstDes <> "MT" .AND. Substr(cTipMan,1,1)=="T")		

				//Se houver o Ponto de Entrada so executo os Manifestos que retornam dele
				If lCalcMan .And. !Empty(aManif)
					If aScan(aManif,(cAliasDTX)->DTX_MANIFE)== 0
						(cAliasDTX)->(dbSkip())
						Loop
					EndIf
				EndIf

				aTotais  := CalcDocsMT((cAliasDTX)->DTX_FILORI,(cAliasDTX)->DTX_VIAGEM,(cAliasDTX)->DTX_FILMAN,(cAliasDTX)->DTX_MANIFE)
				nContDoc := 0

				dbSelectArea("RT1")
				RecLock("RT1",.T.)
				RT1->TPOREG     := 30
				RT1->CHAVE      := " "
				RT1->ESP1       := " "
				RT1->NUMMAN     := VAL(Left((cAliasDTX)->DTX_MANIFE, 8))
				RT1->ESP2       := " "
				RT1->TPOMAN     := cTipMan		//-- Tipo do Manifesto
				RT1->ESP3       := " "
				RT1->VLRNF      := aTotais[2]	//-- Somatoria vlr das Notas Fiscais
				RT1->ESP4       := " "
				RT1->PESOTOT    := aTotais[3]	//-- Somatoria do Peso dos produtos constantes na NF.
				RT1->ESP5       := " "
				RT1->VOLTOT     := aTotais[4]	//-- Somatoria da quantidade de volumes  que acompanham as NF's.
				RT1->ESP6       := " "
				RT1->CUBTOT     := aTotais[5]	//-- Somatorio da cubagem da mercadorias que acompanham as NF's.
				RT1->ESP7       := " "
				RT1->QTDNOT     := aTotais[1]	//-- Qtde Notas Fiscais do Manifesto
				RT1->ESP8       := " "
				//-- Chave de Acesso do MDF-e
				If	lDTXTipMan .And. (cAliasDTX)->DTX_TIPMAN == '2' .And. (cAliasDTX)->DTX_STIMDF == '2'
					RT1->CHVMDFE:= (cAliasDTX)->DTX_CHVMDF
				Else
					RT1->CHVMDFE:= Space(Len(RT1->CHVMDFE))
				EndIf
				MsUnlock()

				FsQuery(aDud,1,"DUD_FILIAL='"+ xFilial("DUD") +"' AND DUD_FILORI='"+ (cAliasDTX)->DTX_FILORI +"' AND DUD_VIAGEM='"+ (cAliasDTX)->DTX_VIAGEM+"' AND DUD_FILMAN='"+ (cAliasDTX)->DTX_FILMAN+"' AND DUD_MANIFE='"+ (cAliasDTX)->DTX_MANIFE+"'","DUD_FILIAL=='"+xFilial("DUD")+"' .AND. DUD_FILORI=='"+ (cAliasDTX)->DTX_FILORI +"' .AND. DUD_VIAGEM=='"+ (cAliasDTX)->DTX_VIAGEM +"' .AND. DUD_FILMAN=='"+ (cAliasDTX)->DTX_FILMAN+"' .AND. DUD_MANIFE=='"+ (cAliasDTX)->DTX_MANIFE+"'",DUD->(IndexKey()))
				(cAliasDUD)->(dbGotop())
				Do While !(cAliasDUD)->(Eof())
					DT6->(dbSetOrder(1))
					DT6->(dbSeek(xFilial("DT6")+(cAliasDUD)->DUD_FILDOC+(cAliasDUD)->DUD_DOC+(cAliasDUD)->DUD_SERIE))
					SA1->(dbSetOrder(1))
					SB1->(dbSetOrder(1))

					FsQuery(aDtc,1,"DTC_FILIAL='"+ xFilial("DTC") +"' AND DTC_FILDOC='"+ DT6->DT6_FILDOC +"' AND DTC_DOC='"+ DT6->DT6_DOC +"' AND DTC_SERIE='"+ DT6->DT6_SERIE+"'","DTC_FILIAL=='"+xFilial("DTC")+"' .AND. DTC_FILDOC=='"+ DT6->DT6_FILDOC +"' .AND. DTC_DOC=='"+ DT6->DT6_DOC+"' .AND. DTC_SERIE=='"+ DT6->DT6_SERIE+"'",DTC->(IndexKey()))
					(cAliasDTC)->(dbGotop())
					Do While !(cAliasDTC)->(Eof())
						SA1->(dbSeek(xFilial("SA1")+DT6->DT6_CLIDES+DT6->DT6_LOJDES))
						SB1->(dbSeek(xFilial("SB1")+(cAliasDTC)->DTC_CODPRO))
						cUFDest  := SA1->A1_EST
						cCGCDest := SA1->A1_CGC
						cIEDest  := AllTrim(SA1->A1_INSCR)
						cIEDest  := If("ISENT"$cIEDest .Or. Empty(cIEDest), REPLICATE("0",11), cIEDest)

						SA1->(dbSeek(xFilial("SA1")+DT6->DT6_CLIREM+DT6->DT6_LOJREM))
						cUFRem   := SA1->A1_EST
						cCGCRem  := SA1->A1_CGC
						cIERem   := AllTrim(SA1->A1_INSCR)
						cIERem   := If("ISENT"$cIERem .Or. Empty(cIERem), REPLICATE("0",9), cIERem)

						If (("E"$cTipMan) .AND. (cUFDest=="MT").AND.(cUFRem<>"MT" )) .OR. (("T"$cTipMan) .AND. (cUFDest<>"MT"))
							SBM->(dbSeek(xFilial("SBM")+SB1->B1_GRUPO))
							dbSelectArea("RT2")
							RecLock("RT2",.T.)
							nContDoc++
							nContIten:=0
							RT2->TPOREG     := 40
							RT2->CHAVE      := " "
							RT2->ESP1       := " "
							RT2->NUMMAN     := VAL(Left((cAliasDTX)->DTX_MANIFE, 8))		//-- Numero do Manifesto
							RT2->ESP2       := " "
							RT2->SEQDOCM    := nContDoc										//-- Sequencial da NF no Manifesto
							RT2->ESP3       := " "
							RT2->TIPPROD    := VAL(SubStr(SBM->BM_TIPGRU,1,1))				//-- Tipo do Produto
							RT2->ESP4       := " "
							RT2->NATUOPE    := 1											//-- Natureza da Operação
							RT2->ESP5       := " "
							RT2->CNPJREM    := cCGCRem										//-- CNPJ/CPF do Remetente
							RT2->ESP6       := " "
							RT2->UFREM      := cUFRem										//-- UF do Remetente
							RT2->ESP7       := " "
							RT2->CNPJDES    := cCGCDest										//-- CNPJ/CPF do Destinatário
							RT2->ESP8       := " "
							RT2->UFDES      := cUFDest										//-- UF do Destinatário
							RT2->ESP9       := " "
							RT2->IESUTR     := Iif(IE(cIERem,"MT",.F.),Substr(cIERem,Len(cIERem)-8,Len(cIERem)),cIERem:="000000000")	//-- I.E. do Substituto Tributário
							RT2->ESP10      := " "
							RT2->IEDES      := Iif(Len(cIEDest)>11,Substr(cIEDest,Len(cIEDest)-11,Len(cIEDest)),cIEDest)				//-- I.E. do Destinatário
							RT2->ESP11      := " "
							RT2->NUMNF      := PADL((cAliasDTC)->DTC_NUMNFC,9)				//-- Nr. do Documento (Nota Fiscal)
							RT2->ESP12      := " "
							RT2->DATEMI     := DataInt((cAliasDTC)->DTC_EMINFC)			//-- Data de Emissão da Nota Fiscal
							RT2->ESP13      := " "
							RT2->VALNF      := (cAliasDTC)->DTC_VALOR						//-- Valor Total da Nota Fiscal
							RT2->ESP14      := " "
							RT2->ICMSSUB    := Iif(lDTCICMRet,(cAliasDTC)->DTC_ICMRET,0)	//-- Valor do ICMS Subst. Tributária
							RT2->ESP15      := " "
							RT2->TIPDOC     := Iif(Empty((cAliasDTC)->DTC_NFEID),"N","D")	//-- Tipo do Documento Fiscal - Informar "D" para DANFE ou "N" para qualquer outro tipo
							RT2->ESP16      := " "
							RT2->DESMERC    := Padr(SB1->B1_DESC,Len(RT2->DESMERC))		//-- Descrição da Mercadoria
							RT2->ESP17      := " "
							RT2->SERIENF    := (cAliasDTC)->DTC_SERNFC						//-- Série da Nota Fiscal
							RT2->ESP18      := " "
							RT2->NCFOP      := Substr((cAliasDTC)->DTC_CF,1,4)				//-- Codigo de CFOP
							RT2->ESP19      := " "
							// ICMS E BASE SUBSTITUTOS DEVEM SER DIFERENTES DE ZERO, CASO CONTRARIO DEVEM SEGUIR ZERADOS
							RT2->VICMSST    := Iif((cAliasDTC)->DTC_VALIST > 0 .And. (cAliasDTC)->DTC_BASESU > 0,;
													(cAliasDTC)->DTC_BASESU, REPLICATE("0",Len(RT2->VICMSST)))	//-- Valor BC ICMS Subst. Tributária
							RT2->ESP20      := " "
							//-- ICMS E BASE DA NOTA DEVEM SER DIFERENTES DE ZERO, CASO CONTRARIO DEVEM SEGUIR ZERADOS
							RT2->VALICMS    := Iif((cAliasDTC)->DTC_VALICM > 0 .And. (cAliasDTC)->DTC_BASICM > 0,;
													(cAliasDTC)->DTC_VALICM, REPLICATE("0",Len(RT2->VALICMS))) //-- Valor do ICMS
							RT2->ESP21      := " "
							RT2->VBICMS     := Iif((cAliasDTC)->DTC_VALICM > 0 .And. (cAliasDTC)->DTC_BASICM > 0,;
													(cAliasDTC)->DTC_BASICM, REPLICATE("0",Len(RT2->VBICMS))) //-- Valor Base de Cálculo do ICMS
							RT2->ESP22      := " "
							RT2->VALFRET    := REPLICATE("0",Len(RT2->VALFRET))			//-- Valor do Frete
							RT2->ESP23      := " "
							RT2->VALSEG     := REPLICATE("0",Len(RT2->VALSEG))				//-- Valor de Seguro
							RT2->ESP24      := " "
							RT2->DESPACE    := REPLICATE("0",Len(RT2->DESPACE))			//-- Outras despesas Acessorias
							RT2->ESP25      := " "
							RT2->VALIPI     := REPLICATE("0",Len(RT2->VALIPI))				//-- Valor de IPI
							RT2->ESP26      := " "
							RT2->PESMERC    := AllTrim(STR(DT6->DT6_PESO))					//-- Peso das Mercadorias
							RT2->ESP27      := " "
							RT2->QTDVNF     := AllTrim(STR(DT6->DT6_QTDVOL))				//-- Qtde de Volumes da Nota Fiscal
							RT2->ESP28      := " "
							RT2->CUBMER     := REPLICATE("0",Len(RT2->CUBMER))				//-- Cubagem das Mercadorias
							RT2->ESP29      := " "
							RT2->TIPFRE     := DT6->DT6_TIPFRE								//-- Tipo de Frete 1-CIF;2_FOB
							RT2->ESP30      := " "
							RT2->NDAR       := REPLICATE("0",Len(RT2->NDAR))				//-- Numero do DAR-1/AUT
							RT2->ESP31      := " "
							RT2->ACDANFE    := Iif(Empty((cAliasDTC)->DTC_NFEID), REPLICATE("0",Len(RT2->ACDANFE)), (cAliasDTC)->DTC_NFEID)	//-- Chave de Acesso da DANFE
							RT2->ESP32      := " "
							RT2->ACDACTE    := Iif(Empty(DT6->DT6_CHVCTE), REPLICATE("0",Len(RT2->ACDACTE)), DT6->DT6_CHVCTE)					//-- Chave de Acesso do DACTE
							//--Executo ponto de entrada para que seja possível verificar
							//--informações para registro 40 tabela RT2 antes do MsUnlock.
							If lEDIReg40
								ExecBlock('EDIREG40',.F.,.F.,)
							EndIf
							MsUnlock()
						EndIf
						(cAliasDTC)->(dbSkip())
					EndDo
					FsQuery (aDtc,2,)
					(cAliasDUD)->(dbSkip())
				EndDo
				FsQuery (aDud,2,)
			EndIf
		EndIf
		(cAliasDTX)->(dbSkip())
	EndDo
	FsQuery (aDtx,2,)
Return (cCnpjFil)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³GeraTemp   ³ Autor ³Cleber S. A. Santos    ³ Data ³ 22.03.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Gera arquivos temporarios                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GeraTemp()
Local aStru1 := {}
Local aStru2 := {}
Local aTrbs  := {}
Local cArq   := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Registro Tipo 30 - Informações dos Manifestos                                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aStru1	:= {}
cArq	:= ""
AADD(aStru1,{"TPOREG"		,"N",002,0})	//Tipo do Registro
AADD(aStru1,{"CHAVE"		,"C",033,0})	//Chave
AADD(aStru1,{"ESP1"			,"C",001,0})	//Epaco
AADD(aStru1,{"NUMMAN"		,"N",008,0})	//Numero do Manifesto
AADD(aStru1,{"ESP2"			,"C",001,0})	//Epaco
AADD(aStru1,{"TPOMAN"		,"C",001,0})	//TIPO DE MANIFESTO
AADD(aStru1,{"ESP3"			,"C",001,0})	//Epaco
AADD(aStru1,{"VLRNF"		,"N",015,2})	//VALOR TOTAL DAS NOTAS
AADD(aStru1,{"ESP4"			,"C",001,0})	//Epaco
AADD(aStru1,{"PESOTOT"		,"N",010,3})	//PESO TOTAL
AADD(aStru1,{"ESP5"			,"C",001,0})	//Epaco
AADD(aStru1,{"VOLTOT"		,"N",006,0})	//VOLUME TOTAL
AADD(aStru1,{"ESP6"			,"C",001,0})	//Epaco
AADD(aStru1,{"CUBTOT"		,"N",010,0})	//CUBAGEM TOTAL
AADD(aStru1,{"ESP7"			,"C",001,0})	//Epaco
AADD(aStru1,{"QTDNOT"		,"N",004,0})	//QTD NOTAS
AADD(aStru1,{"ESP8"			,"C",001,0})	//Epaco
AADD(aStru1,{"CHVMDFE"		,"C",044,0})	//Chave MDF-E
cArq := CriaTrab(aStru1)
dbUseArea(.T.,__LocalDriver,cArq,"RT1")
IndRegua("RT1",cArq,"Str(NUMMAN,8)")
AADD(aTrbs,{cArq,"RT1"})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Registro Tipo 40 - Informações das Notas Fiscais do Manifesto 											      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aStru2	:= {}
cArq	:= ""
AADD(aStru2,{"TPOREG"		,"N",002,0})	//Tipo do Registro
AADD(aStru2,{"CHAVE"		,"C",032,0})	//Chave
AADD(aStru2,{"ESP1"			,"C",001,0})	//Epaco
AADD(aStru2,{"NUMMAN"		,"N",008,0})	//Numero do Manifesto
AADD(aStru2,{"ESP2"			,"C",001,0})	//Epaco
AADD(aStru2,{"SEQDOCM"		,"N",004,0})	//Sequencia Documento Manifesto
AADD(aStru2,{"ESP3"			,"C",001,0})	//Epaco
AADD(aStru2,{"TIPPROD"		,"N",002,0})	//Tipo do Produto
AADD(aStru2,{"ESP4"			,"C",001,0})	//Epaco
AADD(aStru2,{"NATUOPE"		,"N",001,0})	//Natureza
AADD(aStru2,{"ESP5"			,"C",001,0})	//Epaco
AADD(aStru2,{"CNPJREM"		,"C",014,0})	//CNPJ REMETENTE
AADD(aStru2,{"ESP6"			,"C",001,0})	//Epaco
AADD(aStru2,{"UFREM"		,"C",002,0})	//UF REMETENTE
AADD(aStru2,{"ESP7"			,"C",001,0})	//Epaco
AADD(aStru2,{"CNPJDES"		,"C",014,0})	//CNPJ DESTINATARIO
AADD(aStru2,{"ESP8"			,"C",001,0})	//Epaco
AADD(aStru2,{"UFDES"		,"C",002,0})	//UF DESTINATARIO
AADD(aStru2,{"ESP9"			,"C",001,0})	//Epaco
AADD(aStru2,{"IESUTR"		,"C",009,0})	//INSCRICAO ESTADUAL SUBSTITUTO TRIBUTÁRIO
AADD(aStru2,{"ESP10"		,"C",001,0})	//Epaco
AADD(aStru2,{"IEDES"		,"C",011,0})	//INSCRICAO ESTADUAL DESTINATARIO
AADD(aStru2,{"ESP11"		,"C",001,0})	//Epaco
AADD(aStru2,{"NUMNF"		,"C",009,0})	//NOTA FISCAL
AADD(aStru2,{"ESP12"		,"C",001,0})	//Epaco
AADD(aStru2,{"DATEMI"		,"C",008,0})	//DATA EMISSAO NOTA FISCAL
AADD(aStru2,{"ESP13"		,"C",001,0})	//Epaco
AADD(aStru2,{"VALNF"		,"N",015,2})	//VALOR NOTA FISCAL
AADD(aStru2,{"ESP14"		,"C",001,0})	//Epaco
AADD(aStru2,{"ICMSSUB"		,"N",015,2})	//VALOR ICMS RETIDO SUBST. TRIB.
AADD(aStru2,{"ESP15"		,"C",001,0})	//Epaco
AADD(aStru2,{"TIPDOC"		,"C",001,0})	//TIPO DE DOCUMENTO
AADD(aStru2,{"ESP16"		,"C",001,0})	//Epaco
AADD(aStru2,{"DESMERC"		,"C",030,0})	//DESC. MERCADORIA       <-- OBRIGATORIO
AADD(aStru2,{"ESP17"		,"C",001,0})	//Epaco
AADD(aStru2,{"SERIENF"		,"C",003,0})	//SERIE DA NF
AADD(aStru2,{"ESP18"		,"C",001,0})	//Epaco
AADD(aStru2,{"NCFOP"		,"C",004,0})	//NUMERO DO CFOP
AADD(aStru2,{"ESP19"		,"C",001,0})	//Epaco
AADD(aStru2,{"VICMSST"		,"C",015,0})	//VALOR BC ICMS SUBST. TRIBUT.
AADD(aStru2,{"ESP20"		,"C",001,0})	//Epaco
AADD(aStru2,{"VALICMS"		,"C",015,0})	//VALOR ICMS
AADD(aStru2,{"ESP21"		,"C",001,0})	//Epaco
AADD(aStru2,{"VBICMS"		,"C",015,0})	//VALOR BASE DE CALCULO ICMS.
AADD(aStru2,{"ESP22"		,"C",001,0})	//Epaco
AADD(aStru2,{"VALFRET"		,"C",015,0})	//VALOR DO FRETE
AADD(aStru2,{"ESP23"		,"C",001,0})	//Epaco
AADD(aStru2,{"VALSEG"		,"C",015,0})	//VALOR DE SEGURO
AADD(aStru2,{"ESP24"		,"C",001,0})	//Epaco
AADD(aStru2,{"DESPACE"		,"C",015,0})	//OUTRAS DESPESAS ACESSÓRIAS
AADD(aStru2,{"ESP25"		,"C",001,0})	//Epaco
AADD(aStru2,{"VALIPI"		,"C",015,0})	//VALOR DE IPI
AADD(aStru2,{"ESP26"		,"C",001,0})	//Epaco
AADD(aStru2,{"PESMERC"		,"C",010,0})	//PESO DAS MERCADORIAS    <-- OBRIGATORIO
AADD(aStru2,{"ESP27"		,"C",001,0})	//Epaco
AADD(aStru2,{"QTDVNF"		,"C",006,0})	//QTD VOL DA NF           <-- OBRIGATORIO
AADD(aStru2,{"ESP28"		,"C",001,0})	//Epaco
AADD(aStru2,{"CUBMER"		,"C",010,0})	//CUBAGEM DAS MERCADORIAS
AADD(aStru2,{"ESP29"		,"C",001,0})	//Epaco
AADD(aStru2,{"TIPFRE"		,"C",001,0})	//TIPO DE FRETE           <-- OBRIGATORIO
AADD(aStru2,{"ESP30"		,"C",001,0})	//Epaco
AADD(aStru2,{"NDAR"			,"C",018,0})	//NUMERO DO DAR-1/AUT
AADD(aStru2,{"ESP31"		,"C",001,0})	//Epaco
AADD(aStru2,{"ACDANFE"		,"C",044,0})	//CHAVE DE ACESSO A DANFE
AADD(aStru2,{"ESP32"		,"C",001,0})	//Epaco
AADD(aStru2,{"ACDACTE"		,"C",044,0})	//CHAVE DE ACESSO A DACTE

cArq := CriaTrab(aStru2)
dbUseArea(.T.,__LocalDriver,cArq,"RT2")
IndRegua("RT2",cArq,"Str(NUMMAN,8)+Str(SEQDOCM,4)")
AADD(aTrbs,{cArq,"RT2"})

Return (aTrbs)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³EDIMTDel    ºAutor  ³Cleber S. A. Santos º Data ³ 28.09.2007  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Deleta os arquivos temporarios processados                    º±±
±±º          ³                                                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³EDIMTDel                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function EDIMTDel(aDelArqs)

Local aAreaDel := GetArea()
Local nI := 0

For nI:= 1 To Len(aDelArqs)
	If File(aDelArqs[nI,1]+GetDBExtension())
		dbSelectArea(aDelArqs[ni,2])
		dbCloseArea()
		Ferase(aDelArqs[nI,1]+GetDBExtension())
		Ferase(aDelArqs[nI,1]+OrdBagExt())
	EndIf
Next

RestArea(aAreaDel)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³CALCDOCSMT³ Autor ³Cleber Stenio A. Stos  ³ Data ³09/10/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Calcula o total de documentos(NF) do manifesto informado.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Total de registros                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CalcDocsMT(cCond1,cCond2,cCond3,cCond4)

Local cAliasDTC   := GetNextAlias()
Local cAliasDUD   := GetNextAlias()
Local aDud        := {"DUD","",cAliasDUD}
Local aDtc        := {"DTC","",cAliasDTC}
Local nRes        := {}
Local nContDOC    := 0
Local nSomaVal    := 0
Local nSomaPeso   := 0
Local nSomaVol    := 0
Local nSomaCub    := 0

FsQuery(aDud,1,"DUD_FILIAL='"+ xFilial("DUD") +"' AND DUD_FILORI='"+ cCond1+"' AND DUD_VIAGEM='"+ cCond2+"' AND DUD_FILMAN='"+ cCond3+"' AND DUD_MANIFE='"+ cCond4+"'","DUD_FILIAL=='"+xFilial("DUD")+"' .AND. DUD_FILORI=='"+ cCond1+"' .AND. DUD_VIAGEM=='"+ cCond2+"' .AND. DUD_FILMAN=='"+ cCond3+"' .AND. DUD_MANIFE=='"+ cCond4+"'",DUD->(IndexKey()))
(cAliasDUD)->(dbGotop())

Do While !(cAliasDUD)->(Eof())

	DbSelectArea ("DT6")
	DT6->(DbSetOrder (1))
	DT6->(dbSeek(xFilial("DT6")+(cAliasDUD)->DUD_FILDOC+(cAliasDUD)->DUD_DOC+(cAliasDUD)->DUD_SERIE))

	nSomaVal  := nSomaVal  + (DT6->DT6_VALMER)
	nSomaPeso := nSomaPeso + (DT6->DT6_PESO)
	nSomaVol  := nSomaVol  + (DT6->DT6_VOLORI)
	nSomaCub  := nSomaCub  + (DT6->DT6_METRO3)

	FsQuery(aDtc,1,"DTC_FILIAL='"+ xFilial("DTC") +"' AND DTC_FILDOC='"+ DT6->DT6_FILDOC +"' AND DTC_DOC='"+ DT6->DT6_DOC +"' AND DTC_SERIE='"+ DT6->DT6_SERIE+"'","DTC_FILIAL=='"+xFilial("DTC")+"' .AND. DTC_FILDOC=='"+ DT6->DT6_FILDOC +"' .AND. DTC_DOC=='"+ DT6->DT6_DOC+"' .AND. DTC_SERIE=='"+ DT6->DT6_SERIE+"'",DTC->(IndexKey()))
	(cAliasDTC)->(dbGotop())

	Do While !(cAliasDTC)->(Eof())
		nContDOC++
		cNumNF :=  ((cAliasDTC)->DTC_NUMNFC + (cAliasDTC)->DTC_SERNFC)

		If(cNumNF == ((cAliasDTC)->DTC_NUMNFC + (cAliasDTC)->DTC_SERNFC))
			(cAliasDTC)->(dbSkip())
		Endif

		//Pular o registro repetido
		Do while cNumNF  ==  ((cAliasDTC)->DTC_NUMNFC + (cAliasDTC)->DTC_SERNFC)
			(cAliasDTC)->(dbSkip())
		EndDo

	Enddo
	FsQuery (aDtc,2,)

	(cAliasDUD)->(dbSkip())
Enddo

nRes:= {nContDOC,nSomaVal,nSomaPeso,nSomaVol,nSomaCub}

FsQuery (aDud,2,)
dbCloseArea()
dbCloseArea()

Return(nRes)
