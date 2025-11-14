#INCLUDE "PROTHEUS.CH"
#INCLUDE "COLORS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "ISAMQry.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³NfdsXml102³ Autor ³ Vitor Felipe          ³ Data ³24/11/2010³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Exemplo de geracao da Nota Fiscal Digital de Serviços, para ³±±
±±³          ³geracao de XML arquivo.                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Xml arquivo para envio.                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Tipo da NF                                           ³±±
±±³          ³       [0] Entrada                                          ³±±
±±³          ³       [1] Saida                                            ³±±
±±³          ³ExpC2: Serie da NF                                          ³±±
±±³          ³ExpC3: Numero da nota fiscal                                ³±±
±±³          ³ExpC4: Codigo do cliente ou fornecedor                      ³±±
±±³          ³ExpC5: Loja do cliente ou fornecedor                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function NFseM102(cCodMun,cTipo,dDtEmiss,cSerie,cNota,cClieFor,cLoja,cMotCanc)
                	
	Local aNota     	:= {}
	Local aDupl     	:= {}
	Local aDest     	:= {}
	Local aPrest     	:= {}
	Local aEntrega  	:= {}
	Local aProd     	:= {}
	Local aICMS     	:= {}
	Local aICMSST   	:= {}
	Local aIPI      	:= {}
	Local aPIS      	:= {}
	Local aCOFINS   	:= {}
	Local aPISST    	:= {}
	Local aCOFINSST 	:= {}
	Local aISSQN    	:= {}
	Local aISS      	:= {}
	Local aCST      	:= {}
	Local aRetido   	:= {}
	Local aTransp   	:= {}
	Local aImp      	:= {}
	Local aVeiculo  	:= {}
	Local aReboque  	:= {}
	Local aEspVol   	:= {}
	Local aNfVinc   	:= {}
	Local aPedido   	:= {}
	Local aTotal    	:= {0,0,""}
	Local aOldReg   	:= {}
	Local aOldReg2  	:= {}
	Local aMed			:= {}
	Local aArma			:= {}
	Local aveicProd		:= {}
	Local aIEST			:= {}
	Local aDI			:= {}
	Local aAdi			:= {}
	Local aExp			:= {}
	Local aPisAlqZ		:= {}
	Local aCofAlqZ		:= {}
	Local aDeduz    	:= {}
	Local aTelDest		:= {}
	Local aConstr 		:= {}
	Local aAux

	Local cString    	:= ""
	Local cAliasSE1  	:= "SE1"
	Local cAliasSD1  	:= "SD1"
	Local cAliasSD2  	:= "SD2"
	Local cAliasSF4  	:= "SF4"
	Local cModFrete  	:= ""
	Local cScan      	:= ""
	Local cEspecie   	:= ""
	Local cMensCli   	:= ""
	Local cMensFis   	:= ""
	Local cNFe       	:= ""
	Local cLJTPNFE	 	:= ""
	Local cWhere	 	:= ""
	Local cMunISS	 	:= ""
	Local cMunPrest 	:= ""
	Local cCodCli   	:= ''
	Local cDescMunP 	:= ''
	Local cFoneDest		:= ''
	Local cCFPS			:=""
	Local cCodObra		:= ""
	Local cArtObra		:= ""
	Local cField		:= ""

	Local lQuery    	:= .F.
	Local lCalSol		:= .F.
	Local lCmpFin  		:= .F.

	Local nX        	:= 0
	Local nPosI		 	:=	0
	Local nPosF	     	:=	0
	Local nBaseIrrf 	:=	0
	Local nValIrrf  	:= 	0
	Local nCst			:= 0

	Local oWSNfe

	Private aUF     	:= {}
	Private oFilial     := FilialHash():New()

	DEFAULT cCodMun 	:= PARAMIXB[1]
	DEFAULT cTipo   	:= PARAMIXB[2]
	DEFAULT dDtEmiss	:= PARAMIXB[3]
	DEFAULT cSerie  	:= PARAMIXB[4]
	DEFAULT cNota   	:= PARAMIXB[5]
	DEFAULT cClieFor	:= PARAMIXB[6]
	DEFAULT cLoja   	:= PARAMIXB[7]
	DEFAULT cMotCanc   	:= PARAMIXB[8]


//Preenchimento do Array de UF
	aadd(aUF,{"RO","11"})
	aadd(aUF,{"AC","12"})
	aadd(aUF,{"AM","13"})
	aadd(aUF,{"RR","14"})
	aadd(aUF,{"PA","15"})
	aadd(aUF,{"AP","16"})
	aadd(aUF,{"TO","17"})
	aadd(aUF,{"MA","21"})
	aadd(aUF,{"PI","22"})
	aadd(aUF,{"CE","23"})
	aadd(aUF,{"RN","24"})
	aadd(aUF,{"PB","25"})
	aadd(aUF,{"PE","26"})
	aadd(aUF,{"AL","27"})
	aadd(aUF,{"MG","31"})
	aadd(aUF,{"ES","32"})
	aadd(aUF,{"RJ","33"})
	aadd(aUF,{"SP","35"})
	aadd(aUF,{"PR","41"})
	aadd(aUF,{"SC","42"})
	aadd(aUF,{"RS","43"})
	aadd(aUF,{"MS","50"})
	aadd(aUF,{"MT","51"})
	aadd(aUF,{"GO","52"})
	aadd(aUF,{"DF","53"})
	aadd(aUF,{"SE","28"})
	aadd(aUF,{"BA","29"})
	aadd(aUF,{"EX","99"})


	lCmpFin := ( SE2->(FieldPos('E2_FIMP') ) > 0 .And. SE2->( FieldPos('E2_NFELETR') ) > 0 .And. FIM->( FieldPos('FIM_CDTRIB') ) > 0 )

//Posiciona NF 
	dbSelectArea("SF2")
	dbSetOrder(1)
	DbGoTop()
	If DbSeek(xFilial("SF2")+cNota+cSerie)

		aadd(aNota,SF2->F2_SERIE)
		aadd(aNota,IIF(Len(SF2->F2_DOC)==6,"000","")+SF2->F2_DOC)
		aadd(aNota,SF2->F2_EMISSAO)
		aadd(aNota,cTipo)
		aadd(aNota,SF2->F2_TIPO)
		aadd(aNota,"1")
		aadd(aNota,Space(Len(SF2->F2_DOC)))
		aadd(aNota,Space(Len(SF2->F2_SERIE)))

		cMunPrest :=  SF2->F2_MUNPRES
	//Posiciona cliente ou fornecedor
		cCodCli := SF2->F2_PESSOA
		dbSelectArea("SA1")
		dbSetOrder(1)
		DbSeek(xFilial("SA1")+cCodCli)
	
		aadd(aDest,SmJustDig(SA1->A1_CGC)) //1
		aadd(aDest,SA1->A1_NOME) //2
		aAux := FisGetEnd(SA1->A1_END) 
		aadd(aDest, aAux[1]) //3
		aadd(aDest,ConvType(IIF(aAux[2]<>0, aAux[3],"SN"))) //4
		aadd(aDest,aAux[4]) //5
		aadd(aDest,SA1->A1_BAIRRO) //6
		If !Upper(SA1->A1_EST) == "EX"
			aadd(aDest,SA1->A1_COD_MUN) //7
			aadd(aDest,SA1->A1_MUN) //8
		Else
			aadd(aDest,"99999") //7
			aadd(aDest,"EXTERIOR") //8
		EndIf
		aadd(aDest,Upper(SA1->A1_EST)) //9
		aadd(aDest,SmJustDig(SA1->A1_CEP)) //10
		aadd(aDest, "1058") //11
		aadd(aDest, "BRASIL") //12
		aadd(aDest,SA1->A1_FONE) //13
		aadd(aDest,VldIE(SA1->A1_INSCR,IIF(SA1->(FIELDPOS("A1_CONTRIB"))>0,SA1->A1_CONTRIB<>"2",.T.))) //14
		aadd(aDest,SA1->A1_SUFRAMA) //15
		aadd(aDest,SA1->A1_EMAIL) //16
		aadd(aDest,SA1->A1_INSCRM) //17
		aadd(aDest,SA1->A1_CODSIAF) //18
		aadd(aDest,"")//19 - SA1->A1_NATUREZ)
		If SA1->A1_PAIS == "1058"
			aadd(aDest,"BRASIL") //20
		ELSE
			aadd(aDest,"EXTERIOR") //20
		ENDIF
	
	//Carrega dados do Prestador
		aadd(aPrest, SmJustDig(oFilial:Get("CNPJ"))) //1
		aadd(aPrest, oFilial:Get("NOME")) //2
		aAux := FisGetEnd(oFilial:Get("ENDERECO"))
		aadd(aPrest, aAux[1]) //2
		aadd(aPrest, ConvType(IIF(aAux[2]<>0, aAux[3],"SN"))) //4
		aadd(aPrest, aAux[4]) //5
		aadd(aPrest, oFilial:Get("BAIRRO")) //6
		aadd(aPrest, oFilial:Get("CODIGO DO MUNICIPIO")) //7
		aadd(aPrest, oFilial:Get("MUNICIPIO")) //8
		aadd(aPrest, oFilial:Get("UF")) //9
		aadd(aPrest, SmJustDig(oFilial:Get("CEP"))) //10
		aadd(aPrest, "1058") //11
		aadd(aPrest, "BRASIL") //12
	//Informacoes de telefone
		aAux := FisGetTel( oFilial:Get("TELEFONE"))
		cFoneDest := IIF(aAux[1] > 0, ConvType(aAux[1], 3), "") // Código do Pais
		cFoneDest += IIF(aAux[2] > 0, ConvType(aAux[2], 3), "") // Código da Área
		cFoneDest += IIF(aAux[3] > 0, ConvType(aAux[3], 9), "") // Código do Telefone
		aadd(aPrest, cFoneDest) //13
		aadd(aPrest, VldIE(oFilial:Get("IE"))) //14
		aadd(aPrest,"") //15 - SUFRAMA
		aadd(aPrest, alltrim(GetMv("MV_RELFROM"))) //16 - EMAIL
		aadd(aPrest, oFilial:Get("IM")) //17
		aadd(aPrest,"") //23
		aadd(aPrest,"") //24
		aadd(aPrest,"BRASIL") //25
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posiciona transportador                                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty(SF2->F2_TRANSP)
			dbSelectArea("SA4")
			dbSetOrder(1)
			DbSeek(xFilial("SA4")+SF2->F2_TRANSP)
		
			aadd(aTransp,SmJustDig(SA4->A4_CGC))
			aadd(aTransp,SA4->A4_NOME)
			aadd(aTransp,SA4->A4_INSEST)
			aadd(aTransp,SA4->A4_END)
			aadd(aTransp,SA4->A4_MUN)
			aadd(aTransp,Upper(SA4->A4_EST)	)

			If !Empty(SF2->F2_VEICUL1)
				dbSelectArea("DA3")
				dbSetOrder(1)
				DbSeek(xFilial("DA3")+SF2->F2_VEICUL1)
			
				aadd(aVeiculo,DA3->DA3_PLACA)
				aadd(aVeiculo,DA3->DA3_ESTPLA)
				aadd(aVeiculo,"")//RNTC
			
				If !Empty(SF2->F2_VEICUL2)
			
					dbSelectArea("DA3")
					dbSetOrder(1)
					DbSeek(xFilial("DA3")+SF2->F2_VEICUL2)
			
					aadd(aReboque,DA3->DA3_PLACA)
					aadd(aReboque,DA3->DA3_ESTPLA)
					aadd(aReboque,"") //RNTC
				
				EndIf
			EndIf
		EndIf
		dbSelectArea("SF2")
	//Volumes
		SF2->(aadd(aEspVol,{ F2_ESPVOL, F2_QTDVOL, F2_PESLIQ, F2_PESBRUT}))

	//Procura duplicatas
		dbSelectArea("SE1")
		dbSetOrder(1)
		DbSeek(xFilial("SE1")+SF2->F2_DOC)
		While !Eof() .And. xFilial("SE1") == (cAliasSE1)->E1_FILIAL .And.;
				SF2->F2_DOC == (cAliasSE1)->E1_NUM
		//
			If 	(cAliasSE1)->(E1_TIPO = "2" .And. E1_ORIGEM == 'SM4M030 ' ;
					.And. E1_SERIE == SF2->F2_SERIE)
			//
				aadd(aDupl,{(cAliasSE1)->E1_NUM+(cAliasSE1)->E1_PARCELA,(cAliasSE1)->E1_VENCORI,(cAliasSE1)->E1_VALOR,(cAliasSE1)->E1_PARCELA})
			EndIf
			dbSelectArea(cAliasSE1)
			dbSkip()
		EndDo
		If lQuery
			dbSelectArea(cAliasSE1)
			dbCloseArea()
			dbSelectArea("SE1")
		EndIf

		dbSelectArea("SF3")
		dbSetOrder(4)
		If DbSeek(xFilial("SF3")+SF2->(F2_PESSOA+F2_DOC+F2_SERIE))

		// Verifica se recolhe ISS Retido 
			If SF3->(FieldPos("F3_RECISS"))>0
				If SF3->F3_RECISS $"1S"
					dbSelectArea("SD2")
					dbSetOrder(3)
					dbSeek(xFilial("SD2")+SF3->(F3_NFISCAL+F3_SERIE+F3_CLIEFOR))
				
					aadd(aRetido,{"ISS",0,SF3->F3_VALICM,SD2->D2_ALIQISS,SF3->F3_RECISS})
				Endif
			EndIf
		EndIf
	 		
	// Analisa os impostos de retencao 
		If SF2->F2_VALPIS > 0
			SF2->(aadd(aRetido,{"PIS",0, F2_VALPIS, Round(F2_VALPIS*100/F2_BASEPIS, 2)}))
		EndIf
		If SF2->F2_VALCOF > 0
			SF2->(aadd(aRetido,{"COFINS",0, F2_VALCOF, Round(F2_VALCOF*100/F2_BASECOF, 2)}))
		EndIf
		If SF2->F2_VALCSLL > 0
			SF2->(aadd(aRetido,{"CSLL",0, F2_VALCSLL, Round(F2_VALCSLL*100/F2_BASECSL, 2)}))
		EndIf
		If SF2->F2_IRRF > 0
			SF2->(aadd(aRetido,{"IRRF", F2_BASEIRR, F2_IRRF, Round(F2_IRRF*100/F2_BASEIRR, 2)}))
		EndIf
		If SF2->F2_INSS > 0
			SF2->(aadd(aRetido,{"INSS", F2_BASEINS, F2_INSS, Round(F2_INSS*100/F2_BASEINS, 2)}))
		EndIf
		If SF2->F2_ISS > 0
			SF2->(aadd(aRetido,{"ISSQN", F2_BASEISS, F2_ISS}))
		EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Pesquisa itens de nota                                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		dbSelectArea("SD2")
		dbSetOrder(1)
		DbSeek(xFilial("SD2")+SF2->(F2_DOC+F2_SERIE+F2_PESSOA))
		While !Eof() .And. (cAliasSD2)->D2_FILIAL == xFilial("SD2") .And.;
				(cAliasSD2)->D2_SERIE == SF2->F2_SERIE .And.;
				(cAliasSD2)->D2_DOC == SF2->F2_DOC
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica a natureza da operacao                                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("SF4")
			dbSetOrder(1)
			DbSeek(xFilial("SF4")+(cAliasSD2)->D2_TES)
			If Empty(cMunPrest)
				cMunPrest := aPrest[7]
			EndIf
			cCFPS := SmGetCFPS(	aPrest[7], UFCodIBGE2(aDest[09]) + Alltrim(aDest[07]), cMunPrest, SF4->F4_TCFPS)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica as notas vinculadas                                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !Empty((cAliasSD2)->D2_NFORI)
				If (cAliasSD2)->D2_TIPO $ "2"
					dbSelectArea("SD1")
					dbSetOrder(1)
					If DbSeek(xFilial("SD1")+(cAliasSD2)->D2_NFORI+(cAliasSD2)->D2_SERIORI+(cAliasSD2)->D2_PESSOA+(cAliasSD2)->D2_CODPROD+(cAliasSD2)->D2_ITEMORI)
						dbSelectArea("SF1")
						dbSetOrder(1)
						DbSeek(xFilial("SF1")+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_PESSOA+SD1->D1_TIPO)
						dbSelectArea("SA1")
						dbSetOrder(1)
						DbSeek(xFilial("SA1")+SD1->D1_PESSOA)
					
						aadd(aNfVinc,{SD1->D1_EMISSAO,SD1->D1_SERIE,SD1->D1_DOC,IIF(SD1->D1_TIPO $ "DB", ;
									SmJustDig(IIF(SD1->D1_FORMUL=="S",oFilial:Get("CNPJ"),SA1->A1_CGC)) ;
								,	SmJustDig(IIF(SD1->D1_FORMUL=="S",oFilial:Get("CNPJ"),SA1->A1_CGC)) ;
								),oFilial:Get("UF"), SF1->F1_ESPECIE})
					EndIf
				Else
					aOldReg  := SD2->(GetArea())
					aOldReg2 := SF2->(GetArea())
					dbSelectArea("SD2")
					dbSetOrder(3)
					If DbSeek(xFilial("SD2")+(cAliasSD2)->D2_NFORI+(cAliasSD2)->D2_SERIORI+(cAliasSD2)->D2_PESSOA+(cAliasSD2)->D2_CODPROD+(cAliasSD2)->D2_ITEMORI)
						dbSelectArea("SF2")
						dbSetOrder(1)
						DbSeek(xFilial("SF2")+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_PESSOA)
						If !SD2->D2_TIPO $ "24"
							dbSelectArea("SA1")
							dbSetOrder(1)
							DbSeek(xFilial("SA1")+SD2->D2_PESSOA)
						Else
							dbSelectArea("SA1")
							dbSetOrder(1)
							DbSeek(xFilial("SA1")+SD2->D2_PESSOA)
						EndIf
					
						aadd(aNfVinc,{SF2->F2_EMISSAO,SD2->D2_SERIE,SD2->D2_DOC,;
									SmJustDig(oFilial:Get("CNPJ")) ;
								,	oFilial:Get("UF"),SF2->F2_ESPECIE})
					EndIf
					RestArea(aOldReg)
					RestArea(aOldReg2)
				EndIf
			EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Obtem os dados do produto                                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
			dbSelectArea("SB1")
			dbSetOrder(1)
			DbSeek(xFilial("SB1")+(cAliasSD2)->D2_CODPROD)
		
		// Msg Zona Franca de Manaus / ALC
			dbSelectArea("SF3")
			dbSetOrder(4)
			If DbSeek(xFilial("SF3")+SF2->(F2_PESSOA+F2_DOC+F2_SERIE))
				If !SF3->F3_DESCZFR == 0
					cMensFis := "Total do desconto Ref. a Zona Franca de Manaus / ALC. R$ "+str(SF3->F3_VALOBSE-SF2->F2_DESCONT,13,2)
				EndIf
			EndIf
		
			dbSelectArea("SC5")
			dbSetOrder(1)
			DbSeek(xFilial("SC5")+(cAliasSD2)->D2_NUMPED)
		
			dbSelectArea("SC6")
			dbSetOrder(1)
			DbSeek(xFilial("SC6")+(cAliasSD2)->(D2_NUMPED+D2_ITEMPV+D2_CODPROD))
		
			If !AllTrim(SC5->C5_MENNOTA) $ cMensCli
				cMensCli += AllTrim(SC5->C5_MENNOTA)
			EndIf
			For nX := 1 To 5
				If !Empty(SC5->(&("C5_MENPAD"+Any2Str(nX)))) .And. !AllTrim(FORMULA(SC5->(&("C5_MENPAD"+Any2Str(nX))))) $ cMensFis
					cMensFis += AllTrim(FORMULA(SC5->(&("C5_MENPAD"+Any2Str(nX)))))
				EndIf
			next

			If Empty(aPedido)
				aPedido := {"",AllTrim(SC6->C6_PEDCLI),""}
			EndIf
	
			aadd(aProd,	{Len(aProd)+1,; //1
			(cAliasSD2)->D2_CODPROD,; //2
			IIf(Val(SB1->B1_CODBAR)==0,"",Str(Val(SB1->B1_CODBAR),Len(SB1->B1_CODBAR),0)),; //3
			IIF(Empty(SC6->C6_DESCRI),SB1->B1_DESCRI,SC6->C6_DESCRI),; //4
			nil,; // 4 B1_POSIPI
			SB1->B1_EX_NCM,; //5
			(cAliasSD2)->D2_CFOP,; //6
			SB1->B1_CODUM,; //7
			(cAliasSD2)->D2_QUANT,; //8
			IIF(!(cAliasSD2)->D2_TIPO $ "67",(cAliasSD2)->D2_PRCUNI,0),; //9
			SB1->B1_CODUM,; //10
			(cAliasSD2)->D2_QUANT,; //11
			(cAliasSD2)->D2_FRETE,; //12
			0,; //13
			(cAliasSD2)->D2_VALDESC,; //14
			(cAliasSD2)->(IIF(!D2_TIPO $ "67",D2_PRCUNI+(D2_VALDESC/D2_QUANT),0)),;
				"",; //codigo ANP do combustivel
			"",; //CODIF
			SB1->B1_CNAE,;   //19
			SF3->F3_RECISS,;
				SF3->F3_ISSSUB,;
				nil,;//SF3->F3_ISSMAT,;
				VerPontua(SF3->F3_CODISS, SA1->A1_COD_MUN),;  //23
			(cAliasSD2)->D2_ALIQISS,; //24
			(cAliasSD2)->D2_VALISS,;  //25
			(cAliasSD2)->D2_BASEISS,; //26
			(cAliasSD2)->D2_VALIMP1,; //27
			(cAliasSD2)->D2_VALIMP2,; //28
			(cAliasSD2)->D2_VALIMP3,; //29
			(cAliasSD2)->D2_VALIMP4,; //30
			(cAliasSD2)->D2_VALIMP5,; //31
			SB1->B1_TRIBMUN,; //32
			cCFPS,;//33
			})
			
			nCst := Val((cAliasSF4)->F4_CSTISS)
			
			aadd(aCST,{IIF(!Empty((cAliasSD2)->D2_CLASFIS),SubStr((cAliasSD2)->D2_CLASFIS,2,2),'50'),;
				IIF(!Empty((cAliasSD2)->D2_CLASFIS),SubStr((cAliasSD2)->D2_CLASFIS,1,1),'0'),;
				IIF(!Empty((cAliasSF4)->F4_CSTISS),Alltrim(STR(nCst)),'0')})
			aadd(aICMS,{})
			aadd(aIPI,{})
			aadd(aICMSST,{})
			aadd(aPIS,{})
			aadd(aPISST,{})
			aadd(aCOFINS,{})
			aadd(aCOFINSST,{})
			If (cAliasSD2)->D2_VALISS > 0
				aadd(aISSQN,{(cAliasSD2)->D2_BASEISS,;
					(cAliasSD2)->D2_ALIQISS,;
					(cAliasSD2)->D2_VALISS,;//MUN2
					ConvType(cMunPrest),;
					VerPontua(SB1->B1_CODISS, SA1->A1_COD_MUN),;//SF3->F3_CODISS
				})
			Else
				aadd(aISSQN,{0,0,0,"",""})
			EndIf

			aadd(aAdi,{})
			aadd(aDi,{})

			aTotal[01] += (cAliasSD2)->D2_DESPESA
			aTotal[02] += (cAliasSD2)->D2_TOTAL
			aTotal[03] := SF4->F4_ISSST
						
			dbSelectArea(cAliasSD2)
			dbSkip()
		EndDo
		If lQuery
			dbSelectArea(cAliasSD2)
			dbCloseArea()
			dbSelectArea("SD2")
		EndIf
	Else
		If ( !Empty(cMotCanc) )
			aadd(aNota,cSerie)
			aadd(aNota,IIF(Len(cNota)==6,"000","")+cNota)
			aadd(aNota,dDtEmiss)
			aadd(aNota,cTipo)
			aadd(aNota,"")
			aadd(aNota,"1")
		
			cString := '<RPS Id="rps:'+AllTrim(Str(Val(aNota[02])))+'">'
			cString += NFSECab(cCodMun,aNota)
			cString += '<MotCancelamento>'+cMotCanc+'</MotCancelamento>'
			cString += '</RPS>'
		EndIf
	EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Geracao do arquivo XML                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	If !Empty(aNota) .And. Empty(cMotCanc)
		cString := '<RPS Id="rps:'+AllTrim(Str(Val(aNota[02])))+'">'
		cString += NFSEAssina(cCodMun,aNota,aProd,aTotal,aDest,aDeduz)
		cString += NFSECab(cCodMun,aNota)
		cString += NFSEDest(cCodMun,aDest,cMunPrest)
		cString += NFSEConstr(cCodmun,aConstr)
		cString += NFSEPrest(cCodMun,aPrest)
		cString += NFSEItem(cCodMun,aProd,aICMS,aICMSST,aIPI,aPIS,aPISST,aCOFINS,aCOFINSST,aISSQN,aCST,aMed,aArma,aveicProd,aDI,aAdi,aExp,aPisAlqZ,aCofAlqZ,aDest, aNota,aTotal,aRetido,cMensCli,cMensFis,cMunPrest,cDescMunP,aDeduz,cMotCanc)
		cString += NFSEFat(cCodMun,aDupl)
		cString += NFSETransp(cCodMun)
		cString += '</RPS>'
	EndIf

Return ({SmNoAcento(cString), cNfe})

Static Function NFSEAssina(cCodMun,aNota,aProd,aTotal,aDest,aDeduz)
	Local cAssinatura := ""
	Local Nx := 0
	Local nDeduz := 0

	For Nx:=1 to Len(aDeduz)
		nDeduz += Iif(aDeduz[nx][1]=="2",aDeduz[nx][8],0)
	Next
	cAssinatura += StrZero(Val(oFilial:Get("IM")),11)
	cAssinatura += "NF   "
	cAssinatura += Strzero(Val(aNota[02]),12)
	cAssinatura += Dtos(aNota[03])

	Do Case
	Case aTotal[3] $ "2"
		cAssinatura += "E "
	Case aTotal[3] $ "3"
		cAssinatura += "C "
	Case aTotal[3] $ "4"
		cAssinatura += "F "
	Case aTotal[3] $ "5"
		cAssinatura += "K "
	Case aTotal[3] $ "6"
		cAssinatura += "K "
	Case aTotal[3] $ "7"
		cAssinatura += "N "
	Case aTotal[3] $ "8"
		cAssinatura += "M "
	OtherWise
		cAssinatura += "T "
	EndCase

	cAssinatura += "N"
	cAssinatura += Iif((aProd[1][20])=='1',"S","N")
	cAssinatura += StrZero((aTotal[2] - nDeduz )*100,15)  //"000000001200012"
	cAssinatura += StrZero(nDeduz *100,15)
	cAssinatura += AllTrim(StrZero(Val(aProd[1][19]),10))
	cAssinatura += AllTrim(StrZero(Val(aDest[01]),14))

	cAssinatura := AllTrim(Lower(Sha1(AllTrim(cAssinatura),2)))
	cAssinatura := '<Assinatura>'+cAssinatura+'</Assinatura>'

Return(cAssinatura)

//Cabeçalho
Static Function NfseCab(cCodMun,aNota)

	Local cString 		:= ""
	Local cTipDoc 		:= ""
                                       
	If Alltrim(cCodMun) $ "2607208-3305505" //IPOJUCA-PE # SAQUAREMA-RJ
		cString += '<TipoRPS>1</TipoRPS>'
	ElseIf Alltrim(cCodMun) $ "3550308-3304557" .And. aNota[04] == "0" .or. aNota[04] == "3" // NFTS - SP , Nfts - Rio de Janeiro-RJ
		cString += '<TipoRPS>4</TipoRPS>'
	Else
		cString += '<TipoRPS>RPS</TipoRPS>'
	EndIf
	cString += '<SerieRPS>'+AllTrim(aNota[01])+'</SerieRPS>'
	cString += '<NumeroRPS>'+AllTrim(Str(Val(aNota[02])))+'</NumeroRPS>'
	cString += '<DataEmissaoRPS>'+Substr(Dtos(aNota[03]),1,4)+"-"+  Substr(Dtos(aNota[03]),5,2)+"-"+ Substr(Dtos(aNota[03]),7,2)+'T'+Time()+'</DataEmissaoRPS>'
	cString += '<SituacaoRPS>N</SituacaoRPS>'
	If !cCodMun $ "4205407-3305505"
		cString += '<SerieRPSSubstituido></SerieRPSSubstituido>'
		cString += '<NumeroRPSSubstituido>0</NumeroRPSSubstituido>'
		cString += '<NumeroNFSeSubstituida>0</NumeroNFSeSubstituida>'
		cString += '<DataEmissaoNFSeSubstituida>1900-01-01</DataEmissaoNFSeSubstituida>'
	Else
		cString += '<SerieRPSSubstituido>'+AllTrim(aNota[08])+'</SerieRPSSubstituido>'
		cString += '<NumeroRPSSubstituido>'+aNota[07]+'</NumeroRPSSubstituido>'
		cString += '<NumeroNFSeSubstituida>0</NumeroNFSeSubstituida>'
		cString += '<DataEmissaoNFSeSubstituida>1900-01-01</DataEmissaoNFSeSubstituida>'
		cString += '<NfseIdSubstituido>'+aNota[08]+aNota[07]+'</NfseIdSubstituido>'
		cString += '<TipoRPSSubstituido>1</TipoRPSSubstituido>'
	EndIf
	cString += '<SeriePrestacao>99</SeriePrestacao>'
	if aNota[4] == "0"
		cString += '<TipoDoDocumento>02</TipoDoDocumento>'
	else
		cString += '<TipoDoDocumento>03</TipoDoDocumento>'
	endif

Return(cString)


//Tomador
Static Function NFSEDest(cCodMun,aDest,cMunPrest)
	Local cString := ""

	cString += '<InscricaoMunicipalTomador>'+Iif(Upper(aDest[17])=='ISENTO' .OR. Empty(aDest[17]),"0000000",aDest[17])+'</InscricaoMunicipalTomador>'
	cString += '<CPFCNPJTomador>'+AllTrim(aDest[01])+'</CPFCNPJTomador>'
	cString += '<RazaoSocialTomador>' + SmXmlScape(AllTrim(aDest[02])) + '</RazaoSocialTomador>'
	cString += '<TipoLogradouroTomador>Rua</TipoLogradouroTomador>'
	cString += '<LogradouroTomador>' + SmXmlScape(AllTrim(aDest[03])) + '</LogradouroTomador>'
	cString += '<NumeroEnderecoTomador>' + SmXmlScape(AllTrim(aDest[04])) + '</NumeroEnderecoTomador>'
	If !Empty(aDest[05])
		cString += '<ComplementoEnderecoTomador>' + SmXmlScape(AllTrim(aDest[05])) + '</ComplementoEnderecoTomador>'
	Else
		cString += '<ComplementoEnderecoTomador>-</ComplementoEnderecoTomador>'
	EndIf
	cString += '<TipoBairroTomador>Bairro</TipoBairroTomador>'
	cString += '<BairroTomador>' + SmXmlScape(AllTrim(aDest[06])) + '</BairroTomador>'
	If Alltrim(cCodMun) == "2607208" //IPOJUCA - PE
		cString += '<CidadeTomador>'+StrZero(Val( Iif( Empty(cMunPrest), aDest[07] ,cMunPrest ) ),10)+'</CidadeTomador>'
	ElseIf Alltrim(cCodMun) $ "4205407-3305505" //Florianopolis # Saquarema-RJ	   
		cString += '<CidadeTomador>'+ Iif(cMunPrest == "4205407",UFCodIBGE2(aDest[09]) + Alltrim(aDest[07]),cMunPrest ) +'</CidadeTomador>'
	ElseIf Alltrim(cCodMun) == "4299599" // Teixeira de Freitas -BA
		cString += '<CidadeTomador>'+aDest[07]+'</CidadeTomador>'
	Else
		cString += '<CidadeTomador>'+StrZero(Val(aDest[18]),10)+'</CidadeTomador>'
	EndIf
	cString += '<CidadeTomadorDescricao>' + SmXmlScape(AllTrim(aDest[08])) + '</CidadeTomadorDescricao>'
	cString += '<CEPTomador>'+AllTrim(aDest[10])+'</CEPTomador>'
	cString += '<EmailTomador>' + SmXmlScape(AllTrim(aDest[16])) + '</EmailTomador>'
	If cCodMun <> "3168705"
		If SA1->(FieldPos("A1_TPNFSE")) > 0
			cString += '<SituacaoEspecial>'+AllTrim(SA1->A1_TPNFSE)+'</SituacaoEspecial>'
		Else
			cString += '<SituacaoEspecial>0</SituacaoEspecial>'
		Endif
	EndIf
	cString += '<UfTomador>'+AllTrim(aDest[09])+'</UfTomador>'
	If cCodMun <> "4205407"
		cString += '<PaisTomador>'+AllTrim(aDest[20])+'</PaisTomador>'
	Else
		cString += '<PaisTomador>'+AllTrim(aDest[11])+'</PaisTomador>'
	EndIf

Return(cString)

	/* Construção Civil */
Static Function NFSEConstr(cCodmun,aConstr)
	Local cString := ""

	If !Empty(aConstr)
		cString += '<CodigoObra>'+AllTrim(aConstr[01])+'</CodigoObra>'
		cString += '<Art>'+AllTrim(aConstr[02])+'</Art>'
	EndIf
	
Return(cString)


//Fatura
Static Function NFSEFat(cCodMun,aDupl)

	Local nX:=0
	Local cString := ""
	If cCodMun $ "3201308" //Cariacica-3201308
		For nX:=1 To Len(aDupl)
			cString+='<Pagamentos>'
			cString+='<Pagamento>'
			cString+='<Parcela>'+If(!Empty(Alltrim(aDupl[nX][4])),Alltrim(aDupl[nX][4]),"1")+'</Parcela>'
			cString+='<DtVencimento>'+Substr(Dtos(aDupl[nX][2]),1,4)+"-"+  Substr(Dtos(aDupl[nX][2]),5,2)+"-"+ Substr(Dtos(aDupl[nX][2]),7,2)+'</DtVencimento>'
			cString+='<Valor>'+Alltrim(Str(aDupl[nX][3]))+'</Valor>'
			cString+='</Pagamento>'
			cString+='</Pagamentos>'
		Next
	EndIf
Return(cString)


//Serviço
Static Function NFSEItem(cCodMun,aProd,aICMS,aICMSST,aIPI,aPIS,aPISST,aCOFINS,aCOFINSST,aISSQN,aCST,aMed,aArma,aveicProd,aDI,aAdi,aExp,aPisAlqZ,aCofAlqZ, aDest, aNota, aTotal,aRetido,cMensCli,cMensFis,cMunPrest,cDescMunP,aDeduz,cMotCanc)
                      
	Local aPisXml    := {0,0}
	Local aCofinsXml := {0,0}
	Local aCSLLXml   := {0,0}
	Local aIrrfXml   := {0,0}
	Local aInssXml   := {0,0}
	Local aISSXml	 := {0,0}
	Local aIssRet    := {0,"",0}

	Local cXml       := ""
	Local cString    := ""
	Local cDeduz     := ""
	Local cMVREGIESP :=	AllTrim(GetMV("MV_REGIESP"))
	Local lSimples   := GetMV("MV_SIMPLES", .F., "N") == "S"
	Local cMVINCECUL :=	AllTrim(GetMV("MV_INCECUL"))
	Local cTributa   := ""

	Local Nx         := 0
	Local nDeduz     := 0
	Local nOutRet	 := 0
         
	DEFAULT aICMS    := {}
	DEFAULT aICMSST  := {}
	DEFAULT aIPI     := {}
	DEFAULT aPIS     := {}
	DEFAULT aPISST   := {}
	DEFAULT aCOFINS  := {}
	DEFAULT aCOFINSST:= {}
	DEFAULT aISSQN   := {}
	DEFAULT aMed     := {}
	DEFAULT aArma    := {}
	DEFAULT aveicProd:= {}
	DEFAULT aDI		 := {}
	DEFAULT aAdi	 := {}
	DEFAULT aExp	 := {}
	DEFAULT cMunPrest:= ""
	DEFAULT cDescMunP:= ""
	DEFAULT cMotCanc := ""

	cString := ''
	If Alltrim(cCodMun) == "2607208" //IPOJUCA - PE
		cString += '<CodigoAtividade>'+AllTrim(aProd[1][32])+'</CodigoAtividade>'
	Else
		cString += '<CodigoAtividade>'+AllTrim(aProd[1][19])+'</CodigoAtividade>'
	EndIf
	cString += '<AliquotaAtividade>'+ConvType(aISSQN[1][02],5)+'</AliquotaAtividade>'
	cString += '<TipoRecolhimento>'+Iif((aProd[1][20])=='1',"R","A")+'</TipoRecolhimento>'
	If Alltrim(cCodMun) == "3168705"
		cString += '<MunicipioPrestacao>'+StrZero(Val( Iif( Empty(cMunPrest), aDest[18] ,cMunPrest ) ),7)+'</MunicipioPrestacao>'
	ElseIf Alltrim(cCodMun) == "4299599" //Teixeira de freitas
		cString += '<MunicipioPrestacao>'+ Iif( Empty(cMunPrest),aDest[18],cMunPrest) +'</MunicipioPrestacao>'
	ElseIf Alltrim(cCodMun) $ "3305505-3152501" //Saquarema-RJ # Pouso Alegre
		cString += '<MunicipioPrestacao>'+Iif( Empty(cMunPrest), UFCodIBGE2(aDest[09]) +aDest[07] ,cMunPrest )+'</MunicipioPrestacao>'
	Else
		cString += '<MunicipioPrestacao>'+StrZero(Val( Iif( Empty(cMunPrest), aDest[18] ,cMunPrest ) ),10)+'</MunicipioPrestacao>'
	EndIf
	cString += '<MunicipioPrestacaoDescricao>' + SmXmlScape(AllTrim(Iif( Empty(cDescMunP), aDest[08] ,cDescMunP))) + '</MunicipioPrestacaoDescricao>'

	Do Case
	Case aNota[4] $ "DB"
		cString += '<Operacao>D</Operacao>'
	Case aISSQN[1][02] <= 0
		cString += '<Operacao>C</Operacao>'
	OtherWise
		cString += '<Operacao>A</Operacao>'
	EndCase
 
	If !Alltrim(cCodMun) $ "3305505-3152501"
		Do Case
		Case aTotal[3] $ "2"
			cString += '<Tributacao>E</Tributacao>'
		Case aTotal[3] $ "3"
			cString += '<Tributacao>C</Tributacao>'
		Case aTotal[3] $ "4"
			cString += '<Tributacao>F</Tributacao>'
		Case aTotal[3] $ "5"
			cString += '<Tributacao>K</Tributacao>'
		Case aTotal[3] $ "6"
			cString += '<Tributacao>K</Tributacao>'
		Case aTotal[3] $ "7"
			cString += '<Tributacao>N</Tributacao>'
		Case aTotal[3] $ "8"
			cString += '<Tributacao>M</Tributacao>'
		OtherWise
			cString += '<Tributacao>T</Tributacao>'
		EndCase
	Else
		cTributa := aTotal[3]
		cString += '<Tributacao>'+  Iif(Empty(cTributa), "1", cTributa)+'</Tributacao>'
	EndIf
	
	If Alltrim(cCodMun) $ "3168705-3305505" // Timoteo-MG # Saquarema-RJ
		If !Empty(cMVREGIESP)
			cString += '<RegimeEspecialTributacao>'+cMVREGIESP+'</RegimeEspecialTributacao>'
		EndIf
		//cString += '<OptanteSimplesNacional>'+cMVOPTSIMP+'</OptanteSimplesNacional>'
		If lSimples
			cString += '<OptanteSimplesNacional>1</OptanteSimplesNacional>'
		Else
			cString += '<OptanteSimplesNacional>2</OptanteSimplesNacional>'
		EndIf
		cString += '<IncentivadorCultural>'+cMVINCECUL+'</IncentivadorCultural>'
		If Alltrim(cCodMun) == "3305505"  //Saquarema-RJ
			cString += '<Status>'+"1"+'</Status>'
		EndIf
	EndIf

	nScan := aScan(aRetido,{|x| x[1] == "ISS"})
	If nScan > 0
		aIssRet[1] += aRetido[nScan][3]
		aIssRet[2] += aRetido[nScan][5]
		aIssRet[3] += aRetido[nScan][4]
	EndIf

	nScan := aScan(aRetido,{|x| x[1] == "PIS"})
	If nScan > 0
		aPisXml[1] := aRetido[nScan][3]
		aPisXml[2] += aRetido[nScan][4]
	EndIf

	nScan := aScan(aRetido,{|x| x[1] == "COFINS"})
	If nScan > 0
		aCofinsXml[1] := aRetido[nScan][3]
		aCofinsXml[2] += aRetido[nScan][4]
	EndIf
                                     
	nScan := aScan(aRetido,{|x| x[1] == "IRRF"})
	If nScan > 0
		aIrrfXml[1] := aRetido[nScan][3]
		aIrrfXml[2] += aRetido[nScan][4]
	EndIf
                                    
	nScan := aScan(aRetido,{|x| x[1] == "CSLL"})
	If nScan > 0
		aCSLLXml[1] := aRetido[nScan][3]
		aCSLLXml[2] += aRetido[nScan][4]
	EndIf
     
	nScan := aScan(aRetido,{|x| x[1] == "INSS"})
	If nScan > 0
		aInssXml[1] := aRetido[nScan][3]
		aInssXml[2] += aRetido[nScan][4]
	EndIf

	nScan := aScan(aRetido,{|x| x[1] == "ISSQN"})
	If nScan > 0
		aISSXml[1] := aRetido[nScan][3] //Valor ISS
		aISSXml[2] += aRetido[nScan][2] //Base ISS
	EndIf

	cString += '<DescricaoRPS>' + SmXmlScape(cMensCli+Space(1)+cMensFis) + '</DescricaoRPS>'
	cString += '<DDDTomador>'+AllTrim(Str(Val(SubsTr(aDest[13],1,3))))+'</DDDTomador>'
	cString += '<TelefoneTomador>'+AllTrim(Str(Val(SubsTr(aDest[13],4,15))))+'</TelefoneTomador>'
	cString += '<MotCancelamento>'+cMotCanc+'</MotCancelamento>'
//Inserida a mesma informação da tag <DescricaoRPS>, pois alguns municipios utiilizam a TAG Observacao, para levar a informacao.
	cString += '<Observacao>' + SmXmlScape(cMensCli+Space(1)+cMensFis) + '</Observacao>'

//Outras retenções, sera colocado o valor 0 (zero), pois atualmente nao existe valor de Outras retencoes 
	If Len(aRetido)>0
		nOutRet    := 	0
	EndIf

	cString += '<ValorISS>'+ConvType(aISSXml[1],15,2)+'</ValorISS>'
	cString += '<ISSRetido>'+ConvType(aIssRet[1],15,2)+'</ISSRetido>'
	cString += '<OutrasRetencoes>'+ConvType(nOutRet,15,2)+'</OutrasRetencoes>'
	cString += '<ValorPIS>'+ConvType(aPisXml[1],15,2)+'</ValorPIS>'
	cString += '<ValorCOFINS>'+ConvType(aCofinsXml[1],15,2)+'</ValorCOFINS>'
	cString += '<ValorINSS>'+ConvType(aInssXml[1],15,2)+'</ValorINSS>'
	cString += '<ValorIR>'+ConvType(aIRRFXml[1],15,2)+'</ValorIR>'
	cString += '<ValorCSLL>'+ConvType(aCSLLXml[1],15,2)+'</ValorCSLL>'
	cString += '<AliquotaISS>'+ConvType((Iif(!Empty(aISSQN[1][02]),aISSQN[1][02],aIssRet[3])/100),15,4)+'</AliquotaISS>'
	cString += '<AliquotaPIS>'+ConvType(aPisXml[2],15,4)+'</AliquotaPIS>'
	cString += '<AliquotaCOFINS>'+ConvType(aCofinsXml[2],15,4)+'</AliquotaCOFINS>'
	cString += '<AliquotaINSS>'+ConvType(aInssXml[2],15,4)+'</AliquotaINSS>'
	cString += '<AliquotaIR>'+ConvType(aIrrfXml[2],15,4)+'</AliquotaIR>'
	cString += '<AliquotaCSLL>'+ConvType(aCSLLXml[2],15,4)+'</AliquotaCSLL>'

//A operação J-Intermediação é utilizada apenas na prefeitura de Campo Grande, nas demais
//prefeituras não deve ser utilizada. Quando informado o tipo de operação J-Intermediação deve se
//informar o CPF/CNPJ do Intermediário

	If cCodMun == "5002704" .And. cString $ '<Tributacao>J</Tributacao>'
		cString += '<CpfCnpjIntermediario>'+'00000000000191'+'</CpfCnpjIntermediario>'
	EndIf
 
	atel:= FisGetTel(aDest[13])

//ITAJUBA

	For Nx := 1 to Len(aProd)

	//nBaseIss := (aProd[Nx][10] * aProd[Nx][09]) - aProd[Nx][15] - aProd[Nx][21] - aProd[Nx][22]
		nBaseIss := aProd[Nx][25]
	//Valor Líquido, foi retirado o "nOutRet" do Valor Liquido, pois atualmente nao existe valor de Outras retencoes
		nValLiq    := (aProd[Nx][27]) - aPisXml[1] - aCofinsXml[1]  - aInssXml[1] - aIRRFXml[1] - aCSLLXml[1] - aIssRet[1]

		cXml += '<Item>'
		cXml += '<DiscriminacaoServico>' + SmXmlScape(ConvType(aProd[Nx][04],120)) + '</DiscriminacaoServico>'
		cXml += '<Quantidade>'+AllTrim(Str(aProd[Nx][09]))+'</Quantidade>'
		If cCodMun $ "3201308"
			cXml += '<UnidMedida>'+Alltrim(aProd[Nx][08])+'</UnidMedida>'
		EndIF
		If Ccodmun <> "4205407"
			cXml += '<Aliquota>'+AllTrim(Str(aProd[Nx][24]))+'</Aliquota>'
		Else
			cXml += '<Aliquota>'+AllTrim(Str(aProd[Nx][24]/100))+'</Aliquota>'
		EndIf
		cXml += '<ValorISS>'+AllTrim(ConvType(aProd[Nx][25],15,2))+'</ValorISS>'
		cXml += '<ValorUnitario>'+AllTrim(ConvType(aProd[Nx][10],15,2))+'</ValorUnitario>'
		cXml += '<ValorTotal>'+AllTrim(ConvType((aProd[Nx][10] * aProd[Nx][09]),15,2))+'</ValorTotal>'
		If !cCodMun $"4205407-3132404"
			cXml += '<ItemListaServico>'+AllTrim(aProd[Nx][23])+'</ItemListaServico>'
		Else
			cXml += '<ItemListaServico>'+AllTrim(aProd[Nx][19])+'</ItemListaServico>'
		EndIf
		If Alltrim(cCodMun) $ "2607208-3550308-3304557" //IPOJUCA - PE # Sao Paulo - SP  # Rio de Janeiro - RJ
			cXml += '<ISSRetido>'+AllTrim(aProd[Nx][20])+'</ISSRetido>'
		ElseIf Alltrim(cCodMun) $ "3168705-3305505-3152501"  // Timoteo-MG # Saquarema-RJ # Pouso Alegre
			cXml += '<ISSRetido>'+Iif(!Empty(aIssRet[2]),"1","2")+'</ISSRetido>'
		Else
			cXml += '<ISSRetido>0</ISSRetido>'  //Alterar
		EndIf
	
		If ( Len(aProd[Nx]) >= 25 ) .And. aIssRet[1] > 0
			cXml += '<ValorISSRetido>'+AllTrim(ConvType(aProd[Nx][25],15,2))+'</ValorISSRetido>'
		EndIf
	
		cXml += '<ValorIR>'+ConvType(aIRRFXml[1],15,2)+'</ValorIR>'
		cXml += '<ValorPIS>'+ConvType(aPisXml[1],15,2)+'</ValorPIS>'
		cXml += '<ValorCOFINS>'+ConvType(aCofinsXml[1],15,2)+'</ValorCOFINS>'
		cXml += '<ValorINSS>'+ConvType(aInssXml[1],15,2)+'</ValorINSS>'
		cXml += '<ValorCSLL>'+ConvType(aCSLLXml[1],15,2)+'</ValorCSLL>'
		cXml +=	'<BaseCalculo>'+AllTrim(ConvType(aProd[Nx][26],15,2))+'</BaseCalculo>'
		cXml += '<ValorDeducoes>'+AllTrim(ConvType(aProd[Nx][22],15,2))+'</ValorDeducoes>'
		cXml += '<OutrasRetencoes>0</OutrasRetencoes>'
		cXml += '<CodigoTribMunic>'+Alltrim(ConvType(aProd[Nx][32],20))+'</CodigoTribMunic>'
		cXml += '<CFPS>'+Alltrim(aProd[Nx][33])+'</CFPS>'
		
		If !cCodMun $ "4205407
			cXml += '<CST>'+Alltrim(aCST[Nx][2])+'</CST>'
		Else	
			cXml += '<CST>'+Alltrim(aCST[Nx][3])+'</CST>'
		EndIf	
		
		cXml += '<IdCNAE>'+Alltrim(aProd[Nx][32])+'</IdCNAE>'
		cXml += '</Item>'
	Next

	If Len(aDeduz) > 0

		For Nx := 1 to Len(aDeduz)

			cdeduz += '<Deducao>'
			cdeduz += '<DeducaoPor>'+Iif(aDeduz[nx][1]=="1","Percentual","Valor")+'</DeducaoPor>'
			cdeduz += '<TipoDeducao>'+Iif(aDeduz[nx][2]=="1","Despesas com Materiais","Despesas com Sub-empreitada")+'</TipoDeducao>'
			cdeduz += '<CPFCNPJReferencia>'+Posicione("SA1",1,xFilial("SA1")+aDeduz[nx][3]+aDeduz[nx][4],"SmJustDig(A2_CGC)")+'</CPFCNPJReferencia>'
			cdeduz += '<NumeroNFReferencia>'+aDeduz[nx][6]+'</NumeroNFReferencia>
			cdeduz += '<ValorTotalReferencia>'+AllTrim(ConvType(aDeduz[nx][7],15,2))+'</ValorTotalReferencia>'
			cdeduz += '<PercentualDeduzir>'+Iif(aDeduz[nx][1]=="1",AllTrim(ConvType(aDeduz[nx][8],15,2)),"0.00")+'</PercentualDeduzir>'
			cdeduz += '<ValorDeduzir>'+Iif(aDeduz[nx][1]=="2",AllTrim(ConvType(aDeduz[nx][8],15,2)),"0.00")+'</ValorDeduzir>'
			cdeduz += '</Deducao>'
			If Nx >=5
				Break
			EndIf
		Next
	EndIf
	cString += '<Deducoes>'
	cString += cDeduz
	cString += '</Deducoes>'

	cString += '<Itens>'
	cString += cXml
	cString += '</Itens>'

Return(cString)

//Informações do Prestador
Static Function NFSEPrest(cCodMun,aPrest)

	Local cString    	:= ""
	Local cImPrestador	:= aPrest[17]
	
	If SmInscrMun(aCadFil[3][1][17])
		cImPrestador := StrTran(cImPrestador,"-","")
	EndIf
	cImPrestador := StrTran(cImPrestador,"/","")
	cImPrestador := StrTran(cImPrestador,".","")

	cString += '<InscricaoMunicipalPrestador>'+cImPrestador+'</InscricaoMunicipalPrestador>'
	cString += '<CpfCnpjPrestador>'+Alltrim(aPrest[1])+'</CpfCnpjPrestador>'
	cString += '<RazaoSocialPrestador>' + SmXmlScape(aPrest[2]) + '</RazaoSocialPrestador>'
	cString += '<DDDPrestador>'+AllTrim(Str(FisGetTel(aPrest[13])[2],3))+'</DDDPrestador>'
	cString += '<TelefonePrestador>'+AllTrim(Str(FisGetTel(aPrest[13])[3],15))+'</TelefonePrestador>'
	cString += '<TipoLogradouroPrestador>Rua</TipoLogradouroPrestador>'
	cString += '<LogradouroPrestador>'+ SmXmlScape(aPrest[03]) +'</LogradouroPrestador>'
	cString += '<NumeroEnderecoPrestador>'+aPrest[04]+'</NumeroEnderecoPrestador>
	cString += '<ComplementoEnderecoPrestador>'+aPrest[05]+'</ComplementoEnderecoPrestador>
	cString += '<BairroPrestador>' + SmXmlScape(aPrest[06]) + '</BairroPrestador>
	cString += '<CidadePrestadorDescricao>' + SmXmlScape(aPrest[08]) + '</CidadePrestadorDescricao>
	cString += '<CidadePrestador>'+ SmXmlScape(aPrest[07]) +'</CidadePrestador>
	cString += '<UFPrestador>'+aPrest[09]+'</UFPrestador>
	cString += '<CEPPrestador>'+aPrest[10]+'</CEPPrestador>
	cString += '<EmailPrestador>' + SmXmlScape(aPrest[16]) +'</EmailPrestador>

Return(cString)

//Transportadora - Adicionais
Static Function NFSETransp()
	Local cString := ""

Return(cString)





Static Function ConvType(xValor,nTam,nDec)
	Local cNovo := ""
	DEFAULT nDec := 0
	Do Case
	Case ValType(xValor)=="N"
		If xValor <> 0
			cNovo := AllTrim(Str(xValor,nTam,nDec))
			cNovo := StrTran(cNovo,",",".")
		Else
			cNovo := "0"
		EndIf
	Case ValType(xValor)=="D"
		cNovo := FsDateConv(xValor,"YYYYMMDD")
		cNovo := SubStr(cNovo,1,4)+"-"+SubStr(cNovo,5,2)+"-"+SubStr(cNovo,7)
	Case ValType(xValor)=="C"
		If nTam==Nil
			xValor := AllTrim(xValor)
		EndIf
		DEFAULT nTam := 60
		cNovo := AllTrim(EnCodeUtf8(NoAcento(SubStr(xValor,1,nTam))))
	EndCase
Return(cNovo)




Static Function NFSETag(cTag,cConteudo)
  

	Local cRetorno := ""

	If (!Empty(AllTrim(cConteudo)) .And. IsAlpha(AllTrim(cConteudo))) .Or. Val(AllTrim(cConteudo))<>0
		cRetorno := cTag+AllTrim(cConteudo)+SubStr(cTag,1,1)+"/"+SubStr(cTag,2)
	ElseIf Empty(AllTrim(cConteudo))
		cRetorno := cTag+AllTrim(cConteudo)+SubStr(cTag,1,1)+"/"+SubStr(cTag,2)
	EndIf

Return(cRetorno)




Static Function VldIE(cInsc,lContr)
	Local cRet	:=	""
	Local nI	:=	1
	DEFAULT lContr  :=      .T.
	For nI:=1 To Len(cInsc)
		If Isdigit(Subs(cInsc,nI,1)) .Or. IsAlpha(Subs(cInsc,nI,1))
			cRet+=Subs(cInsc,nI,1)
		Endif
	Next
	cRet := AllTrim(cRet)
	If "ISENT"$Upper(cRet)
		cRet := ""
	EndIf
	If !(lContr) .And. !Empty(cRet)
		cRet := "ISENTO"
	EndIf
Return(cRet)
                            



Static FUNCTION NoAcento(cString)
	Local cChar  := ""
	Local nX     := 0
	Local nY     := 0
	Local cVogal := "aeiouAEIOU"
	Local cAgudo := "áéíóú"+"ÁÉÍÓÚ"
	Local cCircu := "âêîôû"+"ÂÊÎÔÛ"
	Local cTrema := "äëïöü"+"ÄËÏÖÜ"
	Local cCrase := "àèìòù"+"ÀÈÌÒÙ"
	Local cTio   := "ãõ"
	Local cCecid := "çÇ"

	For nX:= 1 To Len(cString)
		cChar:=SubStr(cString, nX, 1)
		IF cChar$cAgudo+cCircu+cTrema+cCecid+cTio+cCrase
			nY:= At(cChar,cAgudo)
			If nY > 0
				cString := StrTran(cString,cChar,SubStr(cVogal,nY,1))
			EndIf
			nY:= At(cChar,cCircu)
			If nY > 0
				cString := StrTran(cString,cChar,SubStr(cVogal,nY,1))
			EndIf
			nY:= At(cChar,cTrema)
			If nY > 0
				cString := StrTran(cString,cChar,SubStr(cVogal,nY,1))
			EndIf
			nY:= At(cChar,cCrase)
			If nY > 0
				cString := StrTran(cString,cChar,SubStr(cVogal,nY,1))
			EndIf
			nY:= At(cChar,cTio)
			If nY > 0
				cString := StrTran(cString,cChar,SubStr("ao",nY,1))
			EndIf
			nY:= At(cChar,cCecid)
			If nY > 0
				cString := StrTran(cString,cChar,SubStr("cC",nY,1))
			EndIf
		Endif
	Next
	For nX:=1 To Len(cString)
		cChar:=SubStr(cString, nX, 1)
		If Asc(cChar) < 32 .Or. Asc(cChar) > 123
			cString:=StrTran(cString,cChar,".")
		Endif
	Next nX
	cString := _NoTags(cString)
Return cString

Static Function UfCodIBGE2 (cUf,lForceUF)
	Local nX         := 0
	Local cRetorno   := ""
	Local aUF        := {}

	DEFAULT lForceUF := .T.

	aadd(aUF,{"RO","11"})
	aadd(aUF,{"AC","12"})
	aadd(aUF,{"AM","13"})
	aadd(aUF,{"RR","14"})
	aadd(aUF,{"PA","15"})
	aadd(aUF,{"AP","16"})
	aadd(aUF,{"TO","17"})
	aadd(aUF,{"MA","21"})
	aadd(aUF,{"PI","22"})
	aadd(aUF,{"CE","23"})
	aadd(aUF,{"RN","24"})
	aadd(aUF,{"PB","25"})
	aadd(aUF,{"PE","26"})
	aadd(aUF,{"AL","27"})
	aadd(aUF,{"SE","28"})
	aadd(aUF,{"BA","29"})
	aadd(aUF,{"MG","31"})
	aadd(aUF,{"ES","32"})
	aadd(aUF,{"RJ","33"})
	aadd(aUF,{"SP","35"})
	aadd(aUF,{"PR","41"})
	aadd(aUF,{"SC","42"})
	aadd(aUF,{"RS","43"})
	aadd(aUF,{"MS","50"})
	aadd(aUF,{"MT","51"})
	aadd(aUF,{"GO","52"})
	aadd(aUF,{"DF","53"})
	aadd(aUF,{"EX","99"})

	If !Empty(cUF)
		nX := aScan(aUF,{|x| x[1] == cUF})
		If nX == 0
			nX := aScan(aUF,{|x| x[2] == cUF})
			If nX <> 0
				cRetorno := aUF[nX][1]
			EndIf
		Else
			cRetorno := aUF[nX][2]
		EndIf
	Else
		cRetorno := IIF(lForceUF,"",aUF)
	EndIf

Return(cRetorno)
