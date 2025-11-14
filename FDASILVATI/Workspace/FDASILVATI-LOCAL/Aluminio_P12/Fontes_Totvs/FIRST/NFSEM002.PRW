#INCLUDE "PROTHEUS.CH"
#INCLUDE "COLORS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "ISAMQRY.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³NfdsXml001³ Autor ³ Roberto Souza         ³ Data ³21/05/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Exemplo de geracao da Nota Fiscal Digital de Serviços       ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Xml para envio                                              ³±±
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
 
User Function NfseM002(cCodMun,cTipo,dDtEmiss,cSerie,cNota,cClieFor,cLoja)


Local cString    := ""
Local cAliasSD1  := "SD1"
Local cAliasSD2  := "SD2"
Local cMensCli   := ""
Local cMensFis   := ""
Local cNFe       := ""

Local lQuery     := .F.
Local lEasy      := .F.
Local lEECFAT    := .F.
Local lSimples   := GetMV("MV_SIMPLES", .F., "N") == "S"

Local nAgrup     := AllTrim( GetMv("MV_AGRSERV") )
Local nValTrib   := 0
Local nValEst    := 0
Local nValMun    := 0

Local aNota     := {}
Local aDest     := {}
Local aProd     := {}
Local aICMS     := {}
Local aICMSST   := {}
Local aIPI      := {}
Local aPIS      := {}
Local aCOFINS   := {}
Local aPISST    := {}
Local aCOFINSST := {}
Local aISSQN    := {}
Local aCST      := {}
Local aRetido   := {}
Local aNewProd  := {}


Local aNfVinc   := {}
Local aTotal    := {0,0,"",0,0,0}
Local aOldReg   := {}
Local aOldReg2  := {}
Local aMed		:= {}
Local aArma		:= {}
Local aveicProd	:= {}
Local aDI		:= {}
Local aAdi		:= {}
Local aExp		:= {}
Local aPisAlqZ	:= {}
Local aCofAlqZ	:= {} 
Local cItem

Private cMunPrest := "" 
Private cDescMunP := ""


Private aUF     := {}         
Private aCadFil := FWFilManut(cFilAnt)//Filiais First. Rafael 31/02/2010
DEFAULT cCodMun := PARAMIXB[1]
DEFAULT cTipo   := PARAMIXB[2]
DEFAULT cSerie  := PARAMIXB[4]
DEFAULT cNota   := PARAMIXB[5]
DEFAULT cClieFor:= PARAMIXB[6]
DEFAULT cLoja   := PARAMIXB[7]


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Preenchimento do Array de UF                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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

If cTipo == "1"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posiciona NF                                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SF2")
	dbSetOrder(1)// F2_FILIAL, F2_DOC, F2_SERIE, F2_PESSOA, F2_LOJA, F2_FORMUL, R_E_C_N_O_, D_E_L_E_T_
	DbGoTop()
	If DbSeek(xFilial("SF2")+cNota+cSerie+cClieFor+cLoja)	

		aadd(aNota,SF2->F2_SERIE)
		aadd(aNota,IIF(Len(SF2->F2_DOC)==6,"000","")+SF2->F2_DOC)
		aadd(aNota,SF2->F2_EMISSAO)
		aadd(aNota,cTipo)
		aadd(aNota,SF2->F2_TIPO)
		aadd(aNota,"1")
		aadd(aNota,SF2->F2_CODOBRA)
		aadd(aNota,SF2->F2_CODART)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Posiciona cliente ou fornecedor                                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		
		dbSelectArea("SA1")
		dbSetOrder(1)
		DbSeek(xFilial("SA1")+SF2->F2_PESSOA)
		
		aadd(aDest,AllTrim(Ret_Pontos(SA1->A1_CGC)))
		aadd(aDest,SA1->A1_NOME)
		aadd(aDest,MyGetEnd(SA1->A1_END,"SA1")[1])
		aadd(aDest,ConvType(IIF(MyGetEnd(SA1->A1_END,"SA1")[2]<>0,MyGetEnd(SA1->A1_END,"SA1")[2],"SN")))
		aadd(aDest,IIF(SA1->(FieldPos("A1_COMPLEM")) > 0 .And. !Empty(SA1->A1_COMPLEM),SA1->A1_COMPLEM,MyGetEnd(SA1->A1_END,"SA1")[4]))
		aadd(aDest,SA1->A1_BAIRRO)
		
		If !Upper(SA1->A1_EST) == "EX"
			aadd(aDest,SA1->A1_COD_MUN)
			aadd(aDest,SA1->A1_MUN)				
		Else
			aadd(aDest,"99999")			
			aadd(aDest,"EXTERIOR")
		EndIf
		
		aadd(aDest,Upper(SA1->A1_EST))
		aadd(aDest,SA1->A1_CEP)
		aadd(aDest,"1058")
		aadd(aDest,"BRASIL")
		aadd(aDest,SA1->A1_FONE)
		aadd(aDest,VldIE(SA1->A1_INSCR,IIF(SA1->(FIELDPOS("A1_CONTRIB"))>0,SA1->A1_CONTRIB<>"2",.T.)))
		aadd(aDest,SA1->A1_SUFRAMA)
		aadd(aDest,SA1->A1_EMAIL)
		aadd(aDest,SA1->A1_INSCRM)
		aadd(aDest,SA1->A1_CODSIAF)
		aadd(aDest,"")
		aadd(aDest,Iif(SA1->(FieldPos("A1_OUTRMUN"))> 0 ,SA1->A1_OUTRMUN,""))	//20

		dbSelectArea("SF2")

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Analisa os impostos de retencao                                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		If SF2->(FieldPos("F2_VALPIS"))<>0 .and. SF2->F2_VALPIS>0
			aadd(aRetido,{"PIS",0,SF2->F2_VALPIS, ( ( SF2->F2_VALPIS / SF2->F2_BASEPIS) * 100) })
		EndIf
		If SF2->(FieldPos("F2_VALCOF"))<>0 .and. SF2->F2_VALCOF>0
			aadd(aRetido,{"COFINS",0,SF2->F2_VALCOF,( (SF2->F2_VALCOF / SF2->F2_BASECOF) * 100) })
		EndIf
		If SF2->(FieldPos("F2_VALCSLL"))<>0 .and. SF2->F2_VALCSLL>0
			aadd(aRetido,{"CSLL",0,SF2->F2_VALCSLL, ( (SF2->F2_VALCSLL / SF2->F2_BASECSL) * 100) })
		EndIf
		If SF2->(FieldPos("F2_IRRF"))<>0 .and. SF2->F2_IRRF>0
			aadd(aRetido,{"IRRF",SF2->F2_BASEIRR,SF2->F2_IRRF,0 })
		EndIf	
		If SF2->(FieldPos("F2_BASEINS"))<>0 .and. SF2->F2_BASEINS>0
			aadd(aRetido,{"INSS",SF2->F2_BASEINS,SF2->F2_INSS,0})
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Pesquisa itens de nota                                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		dbSelectArea("SD2")
		dbSetOrder(1)	

		DbSeek(xFilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_PESSOA)

		cItem := SD2->D2_ITEM
		
		While !Eof() .And. xFilial("SD2") == (cAliasSD2)->D2_FILIAL .And.;
			SF2->F2_SERIE == (cAliasSD2)->D2_SERIE .And.;
			SF2->F2_DOC == (cAliasSD2)->D2_DOC .And. ;
			(nAgrup == "1" .or. SD2->D2_ITEM == cItem) // Não cria o segundo item no xml caso o parâmetro MV_AGRSERV esteja marcado como 2 = SIM.
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica a natureza da operacao                                         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("SF4")
			dbSetOrder(1)
			DbSeek(xFilial("SF4")+(cAliasSD2)->D2_TES)				
			/*If !lNatOper
				If Empty(cNatOper)
					cNatOper := SF4->F4_TEXTO
				EndIf
			Else	
				dbSelectArea("SX5")
				dbSetOrder(1)
				dbSeek(xFilial("SX5")+"13"+SF4->F4_CF)
				If Empty(cNatOper)
					cNatOper := AllTrim(SubStr(SX5->X5_DESCRI,1,55))
    			EndIf
    		EndIf */
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica as notas vinculadas                                            ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !Empty((cAliasSD2)->D2_NFORI) 
				If (cAliasSD2)->D2_TIPO $ "DBN"
					dbSelectArea("SD1")
					dbSetOrder(1)
					If DbSeek(xFilial("SD1")+(cAliasSD2)->D2_NFORI+(cAliasSD2)->D2_SERIORI+(cAliasSD2)->D2_PESSOA+(cAliasSD2)->D2_CODPROD+(cAliasSD2)->D2_ITEMORI)
						dbSelectArea("SF1")
						dbSetOrder(1)
						DbSeek(xFilial("SF1")+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA+SD1->D1_TIPO)
						dbSelectArea("SA1")
						dbSetOrder(1)
						DbSeek(xFilial("SA1")+SD1->D1_FORNECE+SD1->D1_LOJA)
						
						aadd(aNfVinc,{SD1->D1_EMISSAO,SD1->D1_SERIE,SD1->D1_DOC,IIF(SF1->F1_FORMUL==1,aCadFil[3][1][4],SA1->A1_CGC),aCadFil[3][1][8],SF1->F1_ESPECIE})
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
						dbSelectArea("SA1")
						dbSetOrder(1)
						DbSeek(xFilial("SA1")+SD2->D2_PESSOA)
					
						aadd(aNfVinc,{SF2->F2_EMISSAO,SD2->D2_SERIE,SD2->D2_DOC,aCadFil[3][1][4],aCadFil[3][1][8],SF2->F2_ESPECIE})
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

			dbSelectArea("SF4")
			dbSetOrder(1)
			DbSeek(xFilial("SF4")+(cAliasSD2)->D2_TES)
			
			dbSelectArea("SF3")
			dbSetOrder(4)       

			If SF3->( DbSeek(xFilial("SF3")+SF2->F2_PESSOA+SF2->F2_DOC+Space(9-Len(SF2->F2_DOC))+SF2->F2_SERIE) )						
				//Se houver iss retido na nota
				If SF2->(FieldPos("F2_ISS"))<> 0 .And. SF2->F2_ISS>0 .And. ;
				  SF4->F4_RETISS=="1"
					aadd(aRetido,{"ISS",0,SF3->F3_VALICM,SD2->D2_ALIQISS,"S"})
				EndIf
			EndIf	


			cMensCli  := MensRPS()
			If cCodMun == "5208707" //Goiania
				cMunPrest := Alltrim(aDest[20])
				cDescMunP := aDest[08] 
			Else
				cMunPrest := SF2->F2_MUNPRES
				cDescMunP := SF2->F2_DESCMUN
			EndIf
			
			aNewProd :=	{Len(aProd)+1,;
							(cAliasSD2)->D2_CODPROD,;
							IIf(Val(SB1->B1_CODBAR)==0,"",Str(Val(SB1->B1_CODBAR),Len(SB1->B1_CODBAR),0)),;
							"",;
							/*SB1->B1_POSIPI*/,;
							SB1->B1_EX_NCM,;
							(cAliasSD2)->D2_CFOP,;
							SB1->B1_CODUM,;
							IIf(nAgrup == "2", 1 , (cAliasSD2)->D2_QUANT),;
							IIF(nAgrup == "2", SF2->F2_VALBRUT  , IIF(!(cAliasSD2)->D2_TIPO$"IP",(cAliasSD2)->D2_PRCUNI,0)),;
							SB1->B1_CODUM,;
							(cAliasSD2)->D2_QUANT,;
							/*(cAliasSD2)->D2_VALFRE*/0,;
							/*(cAliasSD2)->D2_SEGURO*/0,;
							(cAliasSD2)->D2_DESCONT,;
							IIF( !(cAliasSD2)->D2_TIPO$"IP" , (cAliasSD2)->D2_PRCUNI+ ( (cAliasSD2)->D2_DESCONT/(cAliasSD2)->D2_QUANT ), 0),;
							"",; //codigo ANP do combustivel
							"",; //CODIF
							SB1->B1_CNAE,;
							SF4->F4_RETISS,;
							/*SF3->F3_ISSSUB*/"",;
							/*SF3->F3_ISSMAT*/"",;
							SB1->B1_TRIBMUN   ,;
							VerPontua(SB1->B1_CODISS, SA1->A1_COD_MUN),;
							IIF(nAgrup == "2", SF2->F2_BASEISS, (cAliasSD2)->D2_BASEISS),;
							/*(cAliasSD2)->D2_VALFRE*/0,;
							IIF(nAgrup == "2", SF2->F2_VALMERC, IIF(!(cAliasSD2)->D2_TIPO$"IP",(cAliasSD2)->D2_PRCUNI,0) * (cAliasSD2)->D2_QUANT),; // Valor Liquido
							IIF(nAgrup == "2", SF2->F2_VALBRUT, IIF(!(cAliasSD2)->D2_TIPO$"IP",(cAliasSD2)->D2_PRCUNI,0) * (cAliasSD2)->D2_QUANT+((cAliasSD2)->D2_DESCONT/*+(cAliasSD2)->D2_DESCZFR*/)),; //Valor Total
							SF3->F3_ISSSUB;  //Valor Total de deducoes.
							}
							
			// Lei da transparência.				
			aAdd(aNewProd,IIF(!Empty((cAliasSD2)->D2_CLASFIS),SubStr((cAliasSD2)->D2_CLASFIS,1,1),'0'))
			aAdd(aNewProd, SB1->B1_TIPO)
			aAdd(aNewProd, SD2->D2_VALBRUT)				
			aAdd(aNewProd, SF4->F4_CONSUMO != "2") 																//33 - Determina se é material para consumidor final

				
			//Só deve imprimir informações de tributos aproximados
			//Se a nota for do tipo normal, ou seja, Venda
			aNewProd[33] := (aNewProd[33] .And. SD2->D2_TIPO == "1")
			
			If aNewProd[33]
				aAdd(aNewProd, SmAliqImp( , aNewProd[6], aNewProd[30], aNewProd[31], aNewProd[24], aNewProd[32],@nValTrib, @nValEst, @nValMun)) //34 - Alíquota dos tributos
				aAdd(aNewProd, nValTrib) //35 - Valor de total tributado
				
				If !Empty(aNewProd[35])
					aTotal[4] += aNewProd[35] //Valor dos tributos
					aTotal[5] += nValEst //Valor dos tributos estaduais
					aTotal[6] += nValMun //alor dos tributos municipais
				EndIf
			Else
				aAdd(aNewProd, 0) //34 - Alíquota dos tributos
				aAdd(aNewProd, 0) //35 - Valor de total tributado
			EndIf							
			
			aNewProd[4] := DiscriRPS(aTotal, cCodMun)
			
			aAdd(aProd, aNewProd)									

			
			aadd(aCST,{IIF(!Empty((cAliasSD2)->D2_CLASFIS),SubStr((cAliasSD2)->D2_CLASFIS,2,2),'50'),;
			           IIF(!Empty((cAliasSD2)->D2_CLASFIS),SubStr((cAliasSD2)->D2_CLASFIS,1,1),'0')})
			aadd(aICMS,{})
			aadd(aIPI,{})
			aadd(aICMSST,{})
			aadd(aPIS,{})
			aadd(aPISST,{})
			aadd(aCOFINS,{})
			aadd(aCOFINSST,{})
			aadd(aAdi,{})
			aadd(aDi,{})				
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Tratamento para TAG Exportação quando existe a integração com a EEC     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
			If lEECFAT .And. !Empty((cAliasSD2)->D2_PREEMB)
				aadd(aExp,(GETNFEEXP((cAliasSD2)->D2_PREEMB)))				
			Else
				aadd(aExp,{})
			EndIf

			aTotal[01] += (cAliasSD2)->D2_DESPESA
			aTotal[02] += (cAliasSD2)->D2_TOTAL	
			SF3->( dbSetOrder(4) )
			If SF3->( MsSeek(xFilial("SF3")+SF2->F2_PESSOA+SF2->F2_DOC+Space(9-Len(SF2->F2_DOC))+SF2->F2_SERIE) )
				aTotal[03] := SF3->F3_ISSST
				If !Empty(SF3->F3_CODISS)
						If aCadFil[3][1][16] $ Alltrim(GetMV("MV_ISSMV")) .And. SF4->F4_LFISS $ "2,3" .And. lSimples
						    aadd(aISSQN,{SF3->F3_BASEICM,IIF(!EMPTY(SD2->D2_ALIQISS),SD2->D2_ALIQISS, GETMV("MV_ALIQISS")),;
						    		SF3->F3_VALICM,"",VerPontua(SF3->F3_CODISS, SA1->A1_COD_MUN),SF3->F3_VALOBSE, SF3->F3_DESPESA})
						ElseIF aCadFil[3][1][16] $ "3513801" .And. lSimples
							aadd(aISSQN,{SF3->F3_BASEICM,SD2->D2_ALIQISS,SF3->F3_VALICM,"",VerPontua(SF3->F3_CODISS, SA1->A1_COD_MUN),SF3->F3_VALOBSE, SF3->F3_DESPESA})
						ElseIf cCodMun $ "3541406" 
							aadd(aISSQN,{SF3->F3_BASEICM,SD2->D2_ALIQISS,SD2->D2_VALISS,"",VerPontua(SF3->F3_CODISS, SA1->A1_COD_MUN),SF3->F3_VALOBSE, SF3->F3_DESPESA})
						Else	
							aadd(aISSQN,{SF3->F3_BASEICM,SF3->F3_ALIQICM,SF3->F3_VALICM,"",VerPontua(SF3->F3_CODISS, SA1->A1_COD_MUN),SF3->F3_VALOBSE, SF3->F3_DESPESA})
						EndIf
				Else
					aadd(aISSQN,{0,0,0,"","",0,0})
				EndIf
			Else
				aadd(aISSQN,{0,0,0,"",VerPontua(SB1->B1_CODISS, SA1->A1_COD_MUN),0,0})
			EndIf
			IF Empty(aPis[Len(aPis)]) .And. SF4->F4_CSTPIS=="06"
				aadd(aPisAlqZ,{SF4->F4_CSTPIS})
			Else
				aadd(aPisAlqZ,{})
			EndIf
			IF Empty(aCOFINS[Len(aCOFINS)]) .And. SF4->F4_CSTCOF=="06"
				aadd(aCofAlqZ,{SF4->F4_CSTCOF})
			Else 
				aadd(aCofAlqZ,{})
			EndIf				
							
			dbSelectArea(cAliasSD2)
			dbSkip()
	    EndDo
	    If lQuery
	    	dbSelectArea(cAliasSD2)
	    	dbCloseArea()
	    	dbSelectArea("SD2")
	    EndIf
	
	EndIf
Else
	dbSelectArea("SF1")
	dbSetOrder(1)
	If DbSeek(xFilial("SF1")+cNota+cSerie+cClieFor+cLoja)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Tratamento temporario do CTe                                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
		If FunName() == "SPEDCTE" .Or. AModNot(SF1->F1_ESPECIE)=="57"
			cNFe := "CTe35080944990901000143570000000000200000168648"
			cString := '<infNFe versao="T01.00">'
			cString += '<CTe xmlns="http://www.portalfiscal.inf.br/cte"><infCte Id="CTe35080944990901000143570000000000200000168648" versao="1.02"><ide><cUF>35</cUF><cCT>000016864</cCT><CFOP>6353</CFOP><natOp>ENTREGA NORMAL</natOp><forPag>1</forPag><mod>57</mod><serie>0</serie><nCT>20</nCT><dhEmi>2008-09-12T10:49:00</dhEmi><tpImp>2</tpImp><tpEmis>2</tpEmis><cDV>8</cDV><tpAmb>2</tpAmb><tpCTe>0</tpCTe><procEmi>0</procEmi><verProc>1.12a</verProc><cMunEmi>3550308</cMunEmi><xMunEmi>Sao Paulo</xMunEmi><UFEmi>SP</UFEmi><modal>01</modal><tpServ>0</tpServ><cMunIni>3550308</cMunIni><xMunIni>Sao Paulo</xMunIni><UFIni>SP</UFIni><cMunFim>3550308</cMunFim><xMunFim>Sao Paulo</xMunFim><UFFim>SP</UFFim><retira>1</retira><xDetRetira>TESTE</xDetRetira><toma03><toma>0</toma></toma03></ide><emit><CNPJ>44990901000143</CNPJ><IE>00000000000</IE><xNome>FILIAL SAO PAULO</xNome><xFant>Teste</xFant><enderEmit><xLgr>Av. Teste, S/N</xLgr><nro>0</nro><xBairro>Teste</xBairro><cMun>3550308</cMun><xMun>Sao Paulo</xMun><CEP>00000000</CEP><UF>SP</UF></enderEmit></emit><rem><CNPJ>58506155000184</CNPJ><IE>115237740114</IE><xNome>CLIENTE SP</xNome><xFant>CLIENTE SP</xFant><enderReme><xLgr>R</xLgr><nro>0</nro><xBairro>BAIRRO NAO CADASTRADO</xBairro><cMun>3550308</cMun><xMun>SAO PAULO</xMun><CEP>77777777</CEP><UF>SP</UF></enderReme><infOutros><tpDoc>00</tpDoc><dEmi>2008-09-17</dEmi></infOutros></rem><dest><CNPJ></CNPJ><IE></IE><xNome>CLIENTE RJ</xNome><enderDest><xLgr>R</xLgr><nro>0</nro><xBairro>BAIRRO NAO CADASTRADO</xBairro><cMun>3550308</cMun><xMun>RIO DE JANEIRO</xMun><CEP>44444444</CEP><UF>RJ</UF></enderDest></dest><vPrest><vTPrest>1.93</vTPrest><vRec>1.93</vRec></vPrest><imp><ICMS><CST00><CST>00</CST><vBC>250.00</vBC><pICMS>18.00</pICMS><vICMS>450.00</vICMS></CST00></ICMS></imp><infCteComp><chave>35080944990901000143570000000000200000168648</chave><vPresComp><vTPrest>10.00</vTPrest></vPresComp><impComp><ICMSComp><CST00Comp><CST>00</CST><vBC>10.00</vBC><pICMS>10.00</pICMS><vICMS>10.00</vICMS></CST00Comp></ICMSComp></impComp></infCteComp></infCte></CTe>'
			cString += '</infNFe>'
		Else				
			aadd(aNota,SF1->F1_SERIE)
			aadd(aNota,IIF(Len(SF1->F1_DOC)==6,"000","")+SF1->F1_DOC)
			aadd(aNota,SF1->F1_EMISSAO)
			aadd(aNota,cTipo)
			aadd(aNota,SF1->F1_TIPO)
			aadd(aNota,"1")			
		
			dbSelectArea("SA1")
			dbSetOrder(1)
			DbSeek(xFilial("SA1")+cClieFor+cLoja)
			
			aadd(aDest,AllTrim(SA1->A1_CGC))
			aadd(aDest,SA1->A1_NOME)
			aadd(aDest,MyGetEnd(SA1->A1_END,"SA1")[1])
			aadd(aDest,ConvType(IIF(MyGetEnd(SA1->A1_END,"SA1")[2]<>0,MyGetEnd(SA1->A1_END,"SA1")[2],"SN")))
			aadd(aDest,MyGetEnd(SA1->A1_END,"SA1")[4])
			aadd(aDest,SA1->A1_BAIRRO)
			If !Upper(SA1->A1_EST) == "EX"
				aadd(aDest,SA1->A1_COD_MUN)
				aadd(aDest,SA1->A1_MUN)				
			Else
				aadd(aDest,"99999")			
				aadd(aDest,"EXTERIOR")
			EndIf
			aadd(aDest,Upper(SA1->A1_EST))
			aadd(aDest,SA1->A1_CEP)
			aadd(aDest,"1058")
			aadd(aDest,"BRASIL")
			aadd(aDest,SA1->A1_FONE)
			aadd(aDest,VldIE(SA1->A1_INSCR,IIF(SA1->(FIELDPOS("A1_CONTRIB"))>0,SA1->A1_CONTRIB<>"2",.T.)))
			aadd(aDest,SA1->A1_SUFRAMA)
			aadd(aDest,SA1->A1_EMAIL)
								
					
			dbSelectArea("SA1")
			dbSetOrder(1)
			DbSeek(xFilial("SA1")+SF1->F1_FORNECE+SF1->F1_LOJA)	

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Analisa os impostos de retencao                                         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If SF1->(FieldPos("F1_VALPIS"))<>0 .And. SF1->F1_VALPIS>0
				aadd(aRetido,{"PIS",0,SF1->F1_VALPIS})
			EndIf
			If SF1->(FieldPos("F1_VALCOFI"))<>0 .And. SF1->F1_VALCOFI>0
				aadd(aRetido,{"COFINS",0,SF1->F1_VALCOFI})
			EndIf
			If SF1->(FieldPos("F1_VALCSLL"))<>0 .And. SF1->F1_VALCSLL>0
				aadd(aRetido,{"CSLL",0,SF1->F1_VALCSLL})
			EndIf
			If SF1->(FieldPos("F1_IRRF"))<>0 .And. SF1->F1_IRRF>0
				aadd(aRetido,{"IRRF",0,SF1->F1_IRRF})
			EndIf	
			If SF1->(FieldPos("F1_INSS"))<>0 .and. SF1->F1_INSS>0
				aadd(aRetido,{"INSS",SF1->F1_BASEINS,SF1->F1_INSS})
			EndIf
			dbSelectArea("SD1")
			dbSetOrder(1)	

			DbSeek(xFilial("SD1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA)

			While !Eof() .And. xFilial("SD1") == (cAliasSD1)->D1_FILIAL .And.;
				SF1->F1_SERIE == (cAliasSD1)->D1_SERIE .And.;
				SF1->F1_DOC == (cAliasSD1)->D1_DOC .And.;
				SF1->F1_FORNECE == (cAliasSD1)->D1_FORNECE .And.;
				SF1->F1_LOJA ==  (cAliasSD1)->D1_LOJA
				
	
				dbSelectArea("SF4")
				dbSetOrder(1)
				DbSeek(xFilial("SF4")+(cAliasSD1)->D1_TES)
				/*If !lNatOper
					If Empty(cNatOper)
						cNatOper := SF4->F4_TEXTO					
					EndIf
				Else
					dbSelectArea("SX5")
					dbSetOrder(1)
					dbSeek(xFilial("SX5")+"13"+SF4->F4_CF)
					If Empty(cNatOper)
						cNatOper := AllTrim(SubStr(SX5->X5_DESCRI,1,55))
	    			EndIf
	    		EndIf*/
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica as notas vinculadas                                            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
				If !Empty((cAliasSD1)->D1_NFORI) 
					If !(cAliasSD1)->D1_TIPO $ "DBN"
						aOldReg  := SD1->(GetArea())
						aOldReg2 := SF1->(GetArea())
						dbSelectArea("SD1")
						dbSetOrder(1)
						If DbSeek(xFilial("SD1")+(cAliasSD1)->D1_NFORI+(cAliasSD1)->D1_SERIORI+(cAliasSD1)->D1_FORNECE+(cAliasSD1)->D1_LOJA+(cAliasSD1)->D1_CODPROD+(cAliasSD1)->D1_ITEMORI)
							dbSelectArea("SF1")
							dbSetOrder(1)
							DbSeek(xFilial("SF1")+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_LOJA+SD1->D1_TIPO)
							dbSelectArea("SA1")
							dbSetOrder(1)
							DbSeek(xFilial("SA1")+SD1->D1_FORNECE+SD1->D1_LOJA)
							
							aadd(aNfVinc,{SD1->D1_EMISSAO,SD1->D1_SERIE,SD1->D1_DOC,IIF(SF1->F1_FORMUL==1,aCadFil[3][1][4],SA1->A1_CGC),aCadFil[3][1][8],SF1->F1_ESPECIE})
						EndIf
						RestArea(aOldReg)
						RestArea(aOldReg2)
					Else					
						dbSelectArea("SD2")
						dbSetOrder(3)
						If DbSeek(xFilial("SD2")+(cAliasSD1)->D1_NFORI+(cAliasSD1)->D1_SERIORI+(cAliasSD1)->D1_FORNECE+(cAliasSD1)->D1_LOJA+(cAliasSD1)->D1_CODPROD+(cAliasSD1)->D1_ITEMORI)
							dbSelectArea("SF2")
							dbSetOrder(1)
							DbSeek(xFilial("SF2")+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_PESSOA)

							dbSelectArea("SA1")
							dbSetOrder(1)
							DbSeek(xFilial("SA1")+SD2->D2_PESSOA)
							
							aadd(aNfVinc,{SD2->D2_EMISSAO,SD2->D2_SERIE,SD2->D2_DOC,aCadFil[3][1][4],aCadFil[3][1][8],SF2->F2_ESPECIE})
							
						EndIf
					EndIf
				
				EndIf
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Obtem os dados do produto                                               ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
				dbSelectArea("SB1")
				dbSetOrder(1)
				DbSeek(xFilial("SB1")+(cAliasSD1)->D1_CODPROD)
									
				aadd(aProd,	{Len(aProd)+1,;
								(cAliasSD1)->D1_CODPROD,;
								IIf(Val(SB1->B1_CODBAR)==0,"",Str(Val(SB1->B1_CODBAR),Len(SB1->B1_CODBAR),0)),;
								DiscriRPS(),;
								/*SB1->B1_POSIPI*/,;
								/*SB1->B1_EX_NCM*/,;
								(cAliasSD1)->D1_CF,;
								SB1->B1_CODUM,;
								(cAliasSD1)->D1_QUANT,;
								IIF(!(cAliasSD1)->D1_TIPO$"IP",(cAliasSD1)->D1_VUNIT,0),;
								SB1->B1_CODUM,;
								(cAliasSD1)->D1_QUANT,;
								/*(cAliasSD1)->D1_VALFRE*/0,;
								/*(cAliasSD1)->D1_SEGURO*/0,;
								(cAliasSD1)->D1_VALDESC,;
								IIF(!(cAliasSD1)->D1_TIPO$"IP",(cAliasSD1)->D1_VUNIT,0),;
								"",; //codigo ANP do combustivel
								"",; //CODIF
								SB1->B1_CNAE,;
								/*SF3->F3_RECISS*/"2",;
								/*SF3->F3_ISSSUB*/,;
								/*SF3->F3_ISSMAT*/,;
								IIF(SB1->(FieldPos("B1_TRIBMUN"))<>0,SB1->B1_TRIBMUN,""),;
								VerPontua(SB1->B1_CODISS, SA1->A1_COD_MUN),; 
								(cAliasSD1)->D1_BASEISS,;
								}) 


				aadd(aCST,{IIF(!Empty((cAliasSD1)->D1_CLASFIS),SubStr((cAliasSD1)->D1_CLASFIS,2,2),'50'),;
							IIF(!Empty((cAliasSD1)->D1_CLASFIS),SubStr((cAliasSD1)->D1_CLASFIS,1,1),'0')})
				aadd(aICMS,{})
				aadd(aIPI,{})
				aadd(aICMSST,{})
				aadd(aPIS,{})
				aadd(aPISST,{})
				aadd(aCOFINS,{})
				aadd(aCOFINSST,{})
				aadd(aISSQN,{})
				aadd(aExp,{})				
				If lEasy				
					If !(cAliasSD1)->D1_TIPO$"IP" 
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Tratamento para TAG Importação quando existe a integração com a EIC  (Se a nota for primeira ou unica)|
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						aadd(aDI,(GetNFEIMP(.F.,(cAliasSD1)->D1_DOC,(cAliasSD1)->D1_SERIE,(cAliasSD1)->D1_FORNECE,(cAliasSD1)->D1_LOJA,(cAliasSD1)->D1_TIPO_NF,(cAliasSD1)->D1_PEDIDO,(cAliasSD1)->D1_ITEMPC)))
					Else
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Tratamento para TAG Importação quando existe a integração com a EIC  (Se a nota for complementar)     |
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						aadd(aDI,(GetNFEIMP(.F.,(cAliasSD1)->D1_NFORI,(cAliasSD1)->D1_SERIORI,(cAliasSD1)->D1_FORNECE,(cAliasSD1)->D1_LOJA ,(cAliasSD1)->D1_TIPO_NF, ,(cAliasSD1)->D1_ITEMORI)))
					EndIf
					aAdi := aDI				
				Else
					aadd(aAdi,{})
					aadd(aDi,{})
				EndIf

				IF Empty(aPis[Len(aPis)]) .And. SF4->F4_CSTPIS=="06"
					aadd(aPisAlqZ,{SF4->F4_CSTPIS})
				Else
					aadd(aPisAlqZ,{})
				EndIf
				IF Empty(aCOFINS[Len(aCOFINS)]) .And. SF4->F4_CSTCOF=="06"
					aadd(aCofAlqZ,{SF4->F4_CSTCOF})
				Else 
					aadd(aCofAlqZ,{})
				EndIf								

				aTotal[01] += (cAliasSD1)->D1_DESPESA
				aTotal[02] += (cAliasSD1)->D1_TOTAL-(cAliasSD1)->D1_VALDESC+(cAliasSD1)->D1_DESPESA;
								+IIF((cAliasSD1)->D1_TIPO$"IP",0,(cAliasSD1)->D1_VALIPI)+(cAliasSD1)->D1_ICMSRET;
								+IIF(SF4->F4_AGREG$"I",(cAliasSD1)->D1_VALICM,0);
								+IIF(SF4->F4_AGRPIS=="1",(cAliasSD1)->D1_VALIMP6,0);
								+IIF(SF4->F4_AGRCOF=="1",(cAliasSD1)->D1_VALIMP5,0)
							SF3->( dbSetOrder(4) )

				If SF3->( MsSeek(xFilial("SF3")+SF1->F1_PESSOA+SF1->F1_DOC+SF1->F1_SERIE) )
					aTotal[03] := SF3->F3_ISSST
				EndIf

				dbSelectArea(cAliasSD1)
				dbSkip()
		    EndDo	
		    If lQuery
		    	dbSelectArea(cAliasSD1)
		    	dbCloseArea()
		    	dbSelectArea("SD1")
		    EndIf
		EndIf
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Geracao do arquivo XML                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If !Empty(aNota)
	cString := '<RPS Id="rps:'+AllTrim(Str(Val(aNota[02])))+'">'
	cString += NFSEAssina2(cCodMun,aNota,aProd,aTotal,aDest)
	cString += NFSECab2(cCodMun,aNota,aTotal,aProd,cMunPrest,aDest,aISSQN)
	cString += NFSEDest2(cCodMun,aDest)
	cString += NFSEConsCiv(aNota)
	cString += NFSEFat2(cCodMun)	
	cString += NFSEItem2(cCodMun,aProd,aICMS,aICMSST,aIPI,aPIS,aPISST,aCOFINS,aCOFINSST,aISSQN,aCST,aMed,aArma,aveicProd,aDI,aAdi,aExp,aPisAlqZ,aCofAlqZ,aDest, aNota,aTotal,aRetido,cMensCli,cMensFis,cMunPrest,cDescMunP)
	cString += NFSETransp2(cCodMun)
	cString += '</RPS>'
	//MemoWrite("C:\"+"RPS"+Strzero(Val(aNota[02]),9)+".XML",EncodeUTF8(cString)	)
EndIf	


Return ({SmNoAcento(cString,cCodMun), cNfe})


    

Static Function NFSEAssina2(cCodMun,aNota,aProd,aTotal,aDest)
Local cAssinatura := ""  
Local lSimples    := GetMV("MV_SIMPLES", .F., "N") == "S"

cAssinatura += StrZero(Val(Ret_Pontos(aCadFil[3][1][15])),11) 
cAssinatura += "NF   "  
cAssinatura += Strzero(Val(aNota[02]),12)       
cAssinatura += Dtos(aNota[03])

If lSimples .and. !(aTotal[3] $ "2")
	cAssinatura += "H "
Else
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
		OtherWise
			cAssinatura += "T "
	EndCase
EndIf

cAssinatura += "N"
cAssinatura += Iif((aProd[1][20])=='1',"S","N")
cAssinatura += StrZero(aTotal[2] *100,15)  //"000000001200012"
cAssinatura += "000000000000000"
cAssinatura += AllTrim(StrZero(Val(aProd[1][19]),10))
cAssinatura += AllTrim(StrZero(Val(aDest[01]),14))

cAssinatura := AllTrim(Lower(Sha1(AllTrim(cAssinatura),2)))
cAssinatura := '<Assinatura>'+cAssinatura+'</Assinatura>'

Return(cAssinatura)             

//Cabeçalho
Static Function NfseCab2(cCodMun,aNota,aTotal,aProd,cMunPrest,aDest,aISSQN)
Local cString := ""
Local cImPrestador:=AllTrim(aCadFil[3][1][15])
Local cCnpjPrestad:=AllTrim(Ret_Pontos(aCadFil[3][1][4]))         

Local lSimples    := GetMV("MV_SIMPLES", .F., "N") == "S"                                       

If SmInscrMun(aCadFil[3][1][15])
	cImPrestador := StrTran(cImPrestador,"-","")
EndIf
cImPrestador := StrTran(cImPrestador,"/","")
cImPrestador := StrTran(cImPrestador,".","")

cString += '<InscricaoMunicipalPrestador>'+cImPrestador+'</InscricaoMunicipalPrestador>'
cString += '<CPFCNPJPrestador>'+ Alltrim( cCnpjPrestad  ) + '</CPFCNPJPrestador>'
cString += '<RazaoSocialPrestador>'+ SmXmlScape(AllTrim(aCadFil[3][1][1])) +'</RazaoSocialPrestador>'
cString += '<NFantasiaPrestador>'+ SmXmlScape(AllTrim(aCadFil[3][1][14])) +'</NFantasiaPrestador>'
cString += '<CidadePrestador>'+ SmXmlScape(AllTrim(aCadFil[3][1][7])) +'</CidadePrestador>'  
cString += '<UFPrestador>'+AllTrim(aCadFil[3][1][8])+'</UFPrestador>'  
cString += '<EmailPrestador>'+ SmXmlScape(AllTrim(aCadFil[3][1][13]))+'</EmailPrestador>'  
cString += '<TipoRPS>1</TipoRPS>'
cString += '<SerieRPS>'+ AllTrim(aNota[01]) +'</SerieRPS>'
cString += '<NumeroRPS>'+AllTrim(Str(Val(aNota[02])))+'</NumeroRPS>'
cString += '<DataEmissaoRPS>'+Substr(Dtos(aNota[03]),1,4)+"-"+  Substr(Dtos(aNota[03]),5,2)+"-"+ Substr(Dtos(aNota[03]),7,2)+'T'+Time()+'</DataEmissaoRPS>'
cString += '<SituacaoRPS>N</SituacaoRPS>'
cString += '<NumeroRPSSubstituido>          </NumeroRPSSubstituido>'
cString += '<SerieRPSSubstituido></SerieRPSSubstituido>'
cString += '<TipoRPSSubstituido>1</TipoRPSSubstituido>'
cString += '<NfseIdSubstituido>            </NfseIdSubstituido>'
cString += '<DataEmissaoNFSeSubstituida>1900-01-01</DataEmissaoNFSeSubstituida>'
cString += '<SeriePrestacao>99</SeriePrestacao>'

Return(cString)


//Tomador
Static Function NFSEDest2(cCodMun,aDest)
Local cString := ""

If cCodMun == "3550308" // Para o município de SP a tag deve ser gerada com 8 zeros nos casos abaixo
	cString += '<InscricaoMunicipalTomador>'+Iif(Upper(aDest[17])=='ISENTO' .OR. Empty(aDest[17]),"00000000",aDest[17])+'</InscricaoMunicipalTomador>'
Else
	cString += '<InscricaoMunicipalTomador>'+Iif(Upper(aDest[17])=='ISENTO' .OR. Empty(aDest[17]),"0000000",aDest[17])+'</InscricaoMunicipalTomador>'
EndIf		

If aDest[09]<> "EX"
	cString += '<CPFCNPJTomador>'+AllTrim(aDest[01])+'</CPFCNPJTomador>'
Endif

cString += '<RazaoSocialTomador>'+ SmXmlScape(AllTrim(aDest[02])) +'</RazaoSocialTomador>'
cString += '<TipoLogradouroTomador>Rua</TipoLogradouroTomador>'
cString += '<LogradouroTomador>'+ SmXmlScape(AllTrim(aDest[03])) +'</LogradouroTomador>'
cString += '<NumeroEnderecoTomador>'+AllTrim(aDest[04])+'</NumeroEnderecoTomador>'
If !Empty(aDest[05])
	cString += '<ComplementoEnderecoTomador>'+ SmXmlScape(AllTrim(aDest[05])) +'</ComplementoEnderecoTomador>'
Else
	cString += '<ComplementoEnderecoTomador>-</ComplementoEnderecoTomador>'
EndIf
cCodTom := aDest[07] // SA1->A1_COD_MUN
//If Len( cCodTom ) <= 5
//	cCodTom := UFCodIBGE2(aDest[09]) + cCodTom
//EndIf

cString += '<TipoBairroTomador>Bairro</TipoBairroTomador>'
cString += '<BairroTomador>'+ SmXmlScape(AllTrim(aDest[06])) +'</BairroTomador>'

If cCodMun == "5208707"  //Goiania
	cString += '<CidadeTomadorPrefeitura>'+AllTrim(aDest[20])+'</CidadeTomadorPrefeitura>' 
EndIf

If TipoNfe(cCodMun) == "002" //modelo abrasf
	If UfCodIBGE2(aDest[09]) != "99"
		cString += '<CidadeTomador>'+UfCodIBGE2(aDest[09])+Alltrim(aDest[07])+'</CidadeTomador>' //repassa o codigo do ibge
	Else
		cString += '<CidadeTomador>'+Alltrim(aDest[07])+'</CidadeTomador>' //99999
	EndIf      
	If Empty(cMunPrest)
		cMunPrest:=UfCodIBGE2(aDest[09])+Alltrim(aDest[07])
	Endif	
Else
	cString += '<CidadeTomador>'+ StrZero(Val(aDest[18]),10)+'</CidadeTomador>'//repassa o codigo siafi
	If Empty(cMunPrest)
		cMunPrest:=StrZero(Val(aDest[18]),10)
	Endif	
EndIf
cString += '<CidadeTomadorDescricao>'+ SmXmlScape(AllTrim(aDest[08])) +'</CidadeTomadorDescricao>'   
If Empty (cDescMunP)
	cDescMunP:= SmXmlScape(AllTrim(aDest[08]))
Endif	
cString += '<UFTomador>'+AllTrim(aDest[09])+'</UFTomador>'
cString += '<CEPTomador>'+AllTrim(aDest[10])+'</CEPTomador>'
cString += '<EmailTomador>'+ SmXmlScape(AllTrim(aDest[16])) +'</EmailTomador>'
                                            

Return(cString)


//Fatura
Static Function NFSEFat2(cCodMun)
Local cString := ""
  
   
Return(cString)


//Serviço
Static Function NFSEItem2(cCodMun,aProd,aICMS,aICMSST,aIPI,aPIS,aPISST,aCOFINS,aCOFINSST,aISSQN,aCST,aMed,aArma,aveicProd,aDI,aAdi,aExp,aPisAlqZ,aCofAlqZ, aDest, aNota, aTotal,aRetido,cMensCli,cMensFis,cMunPrest,cDescMunP,cTipoSrv)
                      
Local cXml       := ""
Local cString    := ""
Local Nx         := 0
Local nDeduz     := 0
Local aPisXml    := {0,0}
Local aCofinsXml := {0,0}
Local aCSLLXml   := {0,0}
Local aIrrfXml   := {0,0}
Local aInssXml   := {0,0}
Local lSimples   := GetMV("MV_SIMPLES", .F., "N") == "S"  
Local cMVREGIESP :=	GetMV("MV_REGIESP",.F.,"")
Local cMVINCECUL :=	GetMV("MV_INCECUL",.F.,"2")
Local cMVINCEFIS := GetMV("MV_INCEFIS",.F.,"2") // Parâmetro até a presente data (19/09) não documentado no ATUSX, BOLETIM ou COMPATILIZADOR.
Local cMVNumProc := GetMV("MV_NUMPROC",.F.," ") // Parâmetro até a presente data (19/09) não documentado no ATUSX, BOLETIM ou COMPATILIZADOR.
Local aIssRet    := {0,"",0}
Local cIncCult   := ""   
Local nBaseIss   := 0
Local nOutRet    := 0  
Local nValLiq    := 0
Local cAuxMun    := ""
Local cAgrup     := AllTrim( GetMv("MV_AGRSERV") )
Local lDESCSRV   := GetMv("MV_DESCSRV")
Local nDesconto  := 0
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

If Len( cMunPrest ) <= 5 .And. cCodMun <> "5208707" //Goiania
	cMunPrest := UFCodIBGE2(aDest[09]) + cMunPrest
elseIf cCodMun == "5208707" .and. !Empty(aTotal[03])  	//Goiania
	cMunPrest := ( iif(aTotal[03]=='1', "025300" , cMunPrest ))
	cDescMunP := ( iif(aTotal[03]=='1', "Goiania", cDescMunP ))		
EndIf 

cString := ''
cString += '<CodigoAtividade>'+AllTrim(aProd[1][19])+'</CodigoAtividade>'                                                        
If cCodMun $ "3541406" // Presidente Prudente
	cString += '<AliquotaAtividade>'+ConvType(Iif(!Empty(aISSQN[1][02]),aISSQN[1][02],aIssRet[3]),15,4)+'</AliquotaAtividade>'
Else
	cString += '<AliquotaAtividade>'+ConvType(Iif(!Empty(aISSQN[1][02]),aISSQN[1][02],aIssRet[3])/100,15,4)+'</AliquotaAtividade>'
EndIf
cString += '<TipoRecolhimento>'+Iif((aProd[1][20])=='1',"R","A")+'</TipoRecolhimento>'
If len(Alltrim(cMunPrest)) == 5
	cMunPrest:=UfCodIBGE2(aDest[09])+cMunPrest
Endif	
cString += '<MunicipioPrestacao>'+cMunPrest+'</MunicipioPrestacao>'
cString += '<MunicipioPrestacaoDescricao>'+cDescMunP+'</MunicipioPrestacaoDescricao>'
Do Case
	Case aNota[4] $ "DB"
		cString += '<Operacao>D</Operacao>'
    Case aISSQN[1][02] <= 0
		cString += '<Operacao>C</Operacao>'
	OtherWise
		cString += '<Operacao>A</Operacao>'
EndCase

If lSimples .and. !(aTotal[3] $ "2")
	cString += '<Tributacao>1</Tributacao>'
Else
	cString += '<Tributacao>'+  Iif(Empty(aTotal[3]), "1", aTotal[3])+'</Tributacao>'
EndIf

    If !Empty(cMVREGIESP)
		cString += '<RegimeEspecialTributacao>'+cMVREGIESP+'</RegimeEspecialTributacao>'
	EndIf	
	
   	If lSimples
	cString += '<OptanteSimplesNacional>1</OptanteSimplesNacional>'
Else
	cString += '<OptanteSimplesNacional>2</OptanteSimplesNacional>'
EndIf

    cString += '<IncentivadorCultural>'+cMVINCECUL+'</IncentivadorCultural>'
	cString += '<Status>'+"1"+'</Status>'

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

//Outras retenções, sera colocado o valor 0 (zero), pois atualmente nao existe valor de Outras retencoes 
If Len(aRetido)>0     
	nOutRet    := 0
EndIf

cString += '<ValorISS>'+ConvType(aISSQN[1][03],15,2)+'</ValorISS>'
cString += '<ISSRetido>'+ConvType(aIssRet[1],15,2)+'</ISSRetido>'
cString += '<OutrasRetencoes>'+ConvType(nOutRet,15,2)+'</OutrasRetencoes>'

cString += '<ValorPIS>'+ConvType(aPisXml[1],15,2)+'</ValorPIS>'
cString += '<ValorCOFINS>'+ConvType(aCofinsXml[1],15,2)+'</ValorCOFINS>'
cString += '<ValorINSS>'+ConvType(aInssXml[1],15,2)+'</ValorINSS>'
cString += '<ValorIR>'+ConvType(aIRRFXml[1],15,2)+'</ValorIR>'
cString += '<ValorCSLL>'+ConvType(aCSLLXml[1],15,2)+'</ValorCSLL>'

If cCodMun $ "3541406" // Presidente Prudente
	cString += '<AliquotaISS>'+ConvType((Iif(!Empty(aISSQN[1][02]),aISSQN[1][02],aIssRet[3])),15,4)+'</AliquotaISS>'
Else
	cString += '<AliquotaISS>'+ConvType((Iif(!Empty(aISSQN[1][02]),aISSQN[1][02],aIssRet[3])/100),15,4)+'</AliquotaISS>'
EndIf
cString += '<AliquotaPIS>'+ConvType(aPisXml[2],15,4)+'</AliquotaPIS>'
cString += '<AliquotaCOFINS>'+ConvType(aCofinsXml[2],15,4)+'</AliquotaCOFINS>'
cString += '<AliquotaINSS>'+ConvType(aInssXml[2],15,4)+'</AliquotaINSS>'
cString += '<AliquotaIR>'+ConvType(aIrrfXml[2],15,4)+'</AliquotaIR>'
cString += '<AliquotaCSLL>'+ConvType(aCSLLXml[2],15,4)+'</AliquotaCSLL>'
cString += '<DescricaoRPS>'+cMensCli+Space(1)+cMensFis+'</DescricaoRPS>'
cString += '<DDDPrestador>'+AllTrim(Str(FisGetTel(aCadFil[3][1][5])[2],3))+'</DDDPrestador>'
cString += '<TelefonePrestador>'+AllTrim(Str(FisGetTel(aCadFil[3][1][5])[3],15))+'</TelefonePrestador>'
cString += '<DDDTomador>'+AllTrim(Str(Val(SubsTr(aDest[13],1,3))))+'</DDDTomador>'
cString += '<TelefoneTomador>'+AllTrim(Str(Val(SubsTr(aDest[13],4,15))))+'</TelefoneTomador>'
cString += '<MotCancelamento></MotCancelamento>'


//A operação J-Intermediação é utilizada apenas na prefeitura de Campo Grande, nas demais
//prefeituras não deve ser utilizada. Quando informado o tipo de operação J-Intermediação deve se
//informar o CPF/CNPJ do Intermediário

If cCodMun == "5002704" .And. cString $ '<Tributacao>J</Tributacao>'// Campo Grande - MS                  
	cString += '<CpfCnpjIntermediario>'+'00000000000191'+'</CpfCnpjIntermediario>'
EndIf
 
atel:= FisGetTel(aDest[13])

For Nx := 1 to Len(aProd)
	//nBaseIss := (aProd[Nx][10] * aProd[Nx][09]) - aProd[Nx][15] - aProd[Nx][21] - aProd[Nx][22]
	nBaseIss := aProd[Nx][25]
	//Valor Líquido, foi retirado o "nOutRet" do Valor Liquido, pois atualmente nao existe valor de Outras retencoes
	If nX > 1
		nValLiq    := (aProd[Nx][27]) - aPisXml[1] - aCofinsXml[1]  - aInssXml[1] - aIRRFXml[1] - aCSLLXml[1]
	Else
		If aISSQN[1][06] + aISSQN[1][07] > 0
			nValLiq    := (aProd[Nx][32]) - aPisXml[1] - aCofinsXml[1]  - aInssXml[1] - aIRRFXml[1] - aCSLLXml[1] - aIssRet[1]
		Else
			nValLiq    := (aProd[Nx][27]) - aPisXml[1] - aCofinsXml[1]  - aInssXml[1] - aIRRFXml[1] - aCSLLXml[1] - aIssRet[1]
		EndIf
	EndIf
	If cAgrup == "2"
		If !lDESCSRV
			nDesconto := SF2->F2_VALDESC
			nValLiq   := (aProd[Nx][27]) - aPisXml[1] - aCofinsXml[1]  -;
							aInssXml[1] - aIRRFXml[1] - aCSLLXml[1] - aIssRet[1]
			nBaseIss  += nDesconto
		EndIf
	EndIf

	cXml += '<Item>'
	If cCodMun == "2611606"      //Recife  - PE
		cXml += '<ItemListaServico>'+ConvType(aISSQN[nX][05],9)+'</ItemListaServico>'
	ElseIf cCodMun == "3501608" //Americana-SP
	    cAuxMun := AllTrim(StrTran(aISSQN[nX][05],".",""))
	    aProd[Nx][24] := cAuxMun	    
		cXml += '<ItemListaServico>'+ConvType(aISSQN[nX][05],9)+'</ItemListaServico>'   
	Else 
		cXml += '<ItemListaServico>'+ConvType(aISSQN[nX][05],9)+'</ItemListaServico>'   
	Endif
	If cCodMun $ "5201108-4104808-5103403-5208707" // Anápolis-GO, Cascavel-PR,Cuiabá-MT,Goiania-GO
		cXml += '<Aliquota>'+ConvType((Iif(!Empty(aISSQN[1][02]),aISSQN[1][02],aIssRet[3])),15,4)+'</Aliquota>'    	 
	ElseIf cCodMun $ "3503307-3515004-3541406" //MODELO SIMPLISS //Araras -SP //Embu das Artes - SP // Presidente Prudente - SP
		cXml += '<Aliquota>'+ConvType((Iif(!Empty(aISSQN[1][02]),aISSQN[1][02],aIssRet[3])),15,2)+'</Aliquota>'    	 
    Else
		cXml += '<Aliquota>'+ConvType((Iif(!Empty(aISSQN[1][02]),aISSQN[1][02],aIssRet[3])/100),15,4)+'</Aliquota>'
    EndIf
		
	cXml += '<DiscriminacaoServico>'+ConvType2(aProd[Nx][04],2000,,"|")+'</DiscriminacaoServico>'

//	cXml += '<CodigoTribMunic>' + AllTrim(aProd[nX][23])+'</CodigoTribMunic>'
   //	cXml += '<CodigoCNAE>'+AllTrim(aProd[nX][19])+'</CodigoCNAE>'
   //	cXml += '<Aliquota>'+ConvType(aISSQN[nX][02],5,2)+'</Aliquota>'
	cXml += '<Quantidade>'+AllTrim(Str(aProd[Nx][09]))+'</Quantidade>'
	cXml += '<ValorUnitario>'+AllTrim(ConvType(aProd[Nx][10],15,2))+'</ValorUnitario>'
	cXml += '<ValorTotal>'+AllTrim(ConvType((aProd[Nx][10] * aProd[Nx][09]) + nDesconto,15,2))+'</ValorTotal>'
	cXml += '<BaseCalculo>'+Alltrim(ConvType(nBaseIss,15,2))+'</BaseCalculo>'
	cXml += '<ISSRetido>'+Iif(!Empty(aIssRet[2]),"1","2")+'</ISSRetido>'
	cXml += '<ValorDeducoes>'+ConvType(aProd[Nx][29],15,2)+'</ValorDeducoes>' 
	cXml += '<ValorPIS>'+ConvType(aPisXml[1],15,2)+'</ValorPIS>'
	cXml += '<ValorCOFINS>'+ConvType(aCofinsXml[1],15,2)+'</ValorCOFINS>'
	cXml += '<ValorINSS>'+ConvType(aInssXml[1],15,2)+'</ValorINSS>'
	cXml += '<ValorIR>'+ConvType(aIRRFXml[1],15,2)+'</ValorIR>'
	cXml += '<ValorCSLL>'+ConvType(aCSLLXml[1],15,2)+'</ValorCSLL>'
	If 	cCodMun $ "3541406|3518800"
		cXml += '<ValorISS>'+ConvType(aISSQN[NX][03],15,5)+'</ValorISS>'
	Else
		cXml += '<ValorISS>'+ConvType((aISSQN[1][1]*aISSQN[1][2])/100,15,5)+'</ValorISS>'
	EndIf
	cXml += '<ValorISSRetido>'+ConvType(aIssRet[1],15,2)+'</ValorISSRetido>'
	cXml += '<OutrasRetencoes>'+ConvType(nOutRet,15,2)+'</OutrasRetencoes>'
	cXml += '<ValorLiquido>'+ConvType(nValLiq,15,2)+'</ValorLiquido>'
	cXml += '<DescontoCondicionado>0</DescontoCondicionado>'
	cXml += '<DescontoIncondicionado>'+ConvType(aISSQN[1][06],15,2)+'</DescontoIncondicionado>'
	cXml += '<CodigoCnae>'+ConvType(aProd[Nx][19],7)+'</CodigoCnae>'
	cXml += '<CodigoTribMunic>'+ConvType(aProd[Nx][23],20)+'</CodigoTribMunic>'	
	cXml += '</Item>'
//	nDeduz += aProd[Nx][21] + aProd[Nx][22]
Next
          

If nDeduz > 0
	For Nx := 1 to Len(aProd)
		cXml += '<Deducao>'
		cXml += '<CodigoObra> </CodigoObra>'
		cXml += '<Art> </Art>'
		cXml += '<DeducaoPor>Valor</DeducaoPor>'
		cXml += '<TipoDeducao>Despesas com Materiais</TipoDeducao>'
		cXml += '<CPFCNPJReferencia>00000000000191</CPFCNPJReferencia>'
		cXml += '<NumeroNFReferencia>1</NumeroNFReferencia><ValorTotalReferencia>0.00</ValorTotalReferencia>'
		cXml += '<NumeroNFReferencia>1</NumeroNFReferencia><ValorTotalReferencia>0.00</ValorTotalReferencia>'
		cXml += '<PercentualDeduzir>0.00</PercentualDeduzir>'
		cXml += '<ValorDeduzir>0.00</ValorDeduzir>'
		cXml += '</Deducao>'
		If Nx >=5
			Break
		EndIf
	Next
EndIf         


cString += '<Deducoes>'         
cString += ''
//cString += '<NumeroProcesso>'+cMVNumProc+'</NumeroProcesso>'
//cString += '<IncentivoFiscal>'+cMVINCEFIS+'</IncentivoFiscal>'
cString += '</Deducoes>'

cString += '<Itens>'                  
cString += cXml
cString += '</Itens>'       



Return(cString)




//Transportadora - Adicionais
Static Function NFSETransp2()
Local cString := ""

Return(cString)





Static Function ConvType2(xValor,nTam,nDec,cExcept)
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
		cNovo := AllTrim(EnCodeUtf8(NoAcento(SubStr(xValor,1,nTam),cExcept)))
EndCase
Return(cNovo)

Static Function VldIE2(cInsc,lContr)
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
                                   



static FUNCTION NoAcento2(cString,cExcept)
Local cChar  := ""
Local nX     := 0 
Local nY     := 0
Local cVogal := "aeiouAEIOU"
Local cAgudo := "áéíóú"+"ÁÉÍÓÚ"
Local cCircu := "âêîôû"+"ÂÊÎÔÛ"
Local cTrema := "äëïöü"+"ÄËÏÖÜ"
Local cCrase := "àèìòù"+"ÀÈÌÒÙ" 
Local cTio   := "ãõÃÕñÑ"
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
			cString := StrTran(cString,cChar,SubStr("aoAOnN",nY,1))
		EndIf		
		nY:= At(cChar,cCecid)
		If nY > 0
			cString := StrTran(cString,cChar,SubStr("cC",nY,1))
		EndIf
	Endif
Next
For nX:=1 To Len(cString)
	cChar:=SubStr(cString, nX, 1)
	If Asc(cChar) < 32 .Or. Asc(cChar) > 123 .Or. (!Empty(cExcept) .And. cChar$cExcept)
		cString:=StrTran(cString,cChar,".")
	Endif
Next nX
cString := _NoTags(cString)
Return cString

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MyGetEnd  ³ Autor ³ Liber De Esteban             ³ Data ³ 19/03/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica se o participante e do DF, ou se tem um tipo de endereco ³±±
±±³          ³ que nao se enquadra na regra padrao de preenchimento de endereco  ³±±
±±³          ³ por exemplo: Enderecos de Area Rural (essa verificção e feita     ³±±
±±³          ³ atraves do campo ENDNOT).                                         ³±±
±±³          ³ Caso seja do DF, ou ENDNOT = 'S', somente ira retornar o campo    ³±±
±±³          ³ Endereco (sem numero ou complemento). Caso contrario ira retornar ³±±
±±³          ³ o padrao do FisGetEnd                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Obs.     ³ Esta funcao so pode ser usada quando ha um posicionamento de      ³±±
±±³          ³ registro, pois será verificado o ENDNOT do registro corrente      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAFIS                                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function MyGetEnd2(cEndereco,cAlias)

Local cCmpEndN	:= SubStr(cAlias,2,2)+"_ENDNOT"
Local cCmpEst	:= SubStr(cAlias,2,2)+"_EST"
Local aRet		:= {"",0,"",""}

//Campo ENDNOT indica que endereco participante mao esta no formato <logradouro>, <numero> <complemento>
//Se tiver com 'S' somente o campo de logradouro sera atualizado (numero sera SN)
If (&(cAlias+"->"+cCmpEst) == "DF") .Or. ((cAlias)->(FieldPos(cCmpEndN)) > 0 .And. &(cAlias+"->"+cCmpEndN) == "1")
	aRet[1] := cEndereco
	aRet[3] := "SN"
Else
	aRet := FisGetEnd(cEndereco)
EndIf

Return aRet    
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  |UfCodIBGE ³ Autor ³ Microsiga             ³ Data ³26.05.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao que retorna o codigo da UF do participante, de acordo³±±
±±³          ³com a tabela disponibilizada pelo IBGE.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³cCod -> Codigo da UF                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros|cUf  -> Sigla da UF do cliente/fornecedor                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function UfCodIBGE2 (cUf,lForceUF)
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

STATIC FUNCTION NoAcento(cString,cExcept,cCodMun)
Local cChar  := ""
Local nX     := 0 
Local nY     := 0
Local cVogal := "aeiouAEIOU"
Local cAgudo := "áéíóú"+"ÁÉÍÓÚ"
Local cCircu := "âêîôû"+"ÂÊÎÔÛ"
Local cTrema := "äëïöü"+"ÄËÏÖÜ"
Local cCrase := "àèìòù"+"ÀÈÌÒÙ" 
Local cTio   := "ãõÃÕñÑ"
Local cCecid := "çÇ"  
DEFAULT cExcept := ""
DEFAULT cCodmun := ""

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
			cString := StrTran(cString,cChar,SubStr("aoAOnN",nY,1))
		EndIf		
		nY:= At(cChar,cCecid)
		If nY > 0
			cString := StrTran(cString,cChar,SubStr("cC",nY,1))
		EndIf
	Endif
Next
For nX:=1 To Len(cString)
	cChar:=SubStr(cString, nX, 1)
	If (Asc(cChar) < 32 .Or. Asc(cChar) > 124 .Or. cChar $ '&') .And.!( !Empty(cExcept) .And. cChar$cExcept)
		If cCodMun != "3106200" 
		 	cString:=StrTran(cString,cChar,".")
		 	ElseIf (Asc(cChar) < 32 .Or. Asc(cChar) > 124 .Or. cChar $ '&') .And.!( !Empty(cExcept) .And. cChar$cExcept)
		 	cString:=StrTran(cString,cChar,".")
		EndIf
	Endif
Next nX
cString := _NoTags(cString)
Return cString


//-------------------------------------------------------------------
/*/{Protheus.doc} DiscriRPS
Retorna o conteúdo da tag <DiscriminacaoServico>
@author Raphael Augustos
@since 11/03/2013
/*/
//-------------------------------------------------------------------
Function DiscriRPS(aTotal, cCodMun, nValTrib)

Local aAreaSF2   := SF2->( GetArea() )
Local aAreaSFT   := SFT->( GetArea() )
Local aAreaSB1   := SB1->( GetArea() )
Local cTpMsgNFe  := AllTrim( GetMv("MV_NFESERV") )
Local nAgrup     := AllTrim( GetMv("MV_AGRSERV") )
Local cObserv    := ""
Local cCRLF	   := GetMV("MV_QRNFSE")

Default aTotal   := {0,0,"",0}
Default nValTrib := 0
cDescrServ := ""

If Empty(cCRLF)
	cCRLF:= SmQuebra(cCodMun)
EndIf

If (cTpMsgNfe == "1" .Or. cTpMsgNfe == "2" ) .And. SX5->(dbSeek(xFilial("SX5")+"98"+SF3->F3_CODISS))
	cDescrServ := SX5->X5_DESCRI
Endif              

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Busca o pedido para discriminar os servicos prestados no documento³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

SF2->(dbSetOrder(1))

If cTpMsgNfe == "1"
	cObserv := cDescrServ
ElseIf cTpMsgNfe == "2"
	cObserv := cDescrServ + cCRLF + MensNota(cCRLF)
ElseIf cTpMsgNfe == "3"
	cObserv := cDescrServ + cCRLF + MsgNFSe(xFilial("SF2") , AllTrim( SF3->F3_NFISCAL ),SF3->F3_SERIE ,SF3->F3_CLIEFOR, VerPontua(SF3->F3_CODISS, SA1->A1_COD_MUN),.F., cCodMun )
ElseIf cTpMsgNfe == "4" .OR. cTpMsgNfe == "8"
	If nAgrup == "2"
	cObServ := DiscServ(SF2->F2_DOC, SF2->F2_SERIE)
	Else
	cObServ := IIF(Empty(SD2->D2_DESCRI),SB1->B1_DESCRI,SD2->D2_DESCRI)
	EndIf
ElseIf cTpMsgNfe == "5"
	cObserv := MsgNFSe(xFilial("SF2") , AllTrim( SF3->F3_NFISCAL ),SF3->F3_SERIE ,SF3->F3_CLIEFOR, SF3->F3_CODISS,.F., cTpMsgNfe, cCodMun )
ElseIf cTpMsgNfe == "6"
	cObserv := MensNota(cCRLF, .T.)
	cObserv +=  MsgNFSe(xFilial("SF2") , AllTrim( SF3->F3_NFISCAL ),SF3->F3_SERIE ,SF3->F3_CLIEFOR, SF3->F3_CODISS,.F. , cTpMsgNfe, cCodMun)
ElseIf cTpMsgNfe == "7" 
	cObserv := MsgNFSe(xFilial("SF2") , AllTrim( SF3->F3_NFISCAL ),SF3->F3_SERIE ,SF3->F3_CLIEFOR, SF3->F3_CODISS,.F. , cTpMsgNfe,cCodMun)
EndIf

cObserv := noAcento(cObserv,,cCodmun)
//Tratamento para Lei 12.741 - Destaque do total de impostos na nota
If Len(aTotal) == 6 .And. aTotal[4] + aTotal[5] + aTotal[6] > 0 //Novo tratamento que contem aliquota federal, estadual e municipal
	cObserv := Alltrim(cObserv)
	cObserv += " Valor Aprox dos Tributos: " + cCRLF
	//Nacional
	If aTotal[4] > 0
		cObserv +=  "R$: " + Alltrim(ApplyPict("D2_VALBRUT", "SD2", IIF(EMPTY(nValTrib),aTotal[4],nValTrib))) + ;
					" (" + ApplyPict("YD_ALIQIMP", "SYD", IIF(EMPTY(nValTrib), aTotal[4], nValTrib)*100/SD2->D2_VALBRUT) + "%) Federal"
	EndIf
	
	If aTotal[5] > 0
		If aTotal[4] > 0
			If aTotal[6] > 0
				cObserv += ", "
			Else
				cObserv  += " e "
			EndIf
		EndIf
		cObserv += "R$: " + Alltrim(ApplyPict("D2_VALBRUT", "SD2", IIF(EMPTY(nValTrib),aTotal[5],nValTrib))) + ;
					" (" + ApplyPict("YD_ALIQIMP", "SYD", IIF(EMPTY(nValTrib), aTotal[5], nValTrib)*100/SD2->D2_VALBRUT) + "%) Estadual"
	EndIf

	If aTotal[6] > 0
		If aTotal[4] + aTotal[5] > 0
			cObserv  += " e "
		EndIf
		cObserv += "R$: " + Alltrim(ApplyPict("D2_VALBRUT", "SD2", IIF(EMPTY(nValTrib),aTotal[6],nValTrib))) + ;
					" (" + ApplyPict("YD_ALIQIMP", "SYD", IIF(EMPTY(nValTrib), aTotal[6], nValTrib)*100/SD2->D2_VALBRUT) + "%) Municipal"
	EndIf
					
	cObserv += ". Fonte: IBPT."
ElseIf aTotal[4] > 0 //Tratamento antigo onde apenas a aliquota federal é usada
//É necessário formatar a mensagem concatenada com a função PrpMsgAdi, para que a tabulação
//Esteja de acordo com o layout esperado da DANFe (retrato ou paisagem)
	cObserv := Alltrim(cObserv)+ " Valor Aprox dos Tributos: R$ ";
							+ IIF(cTpMsgNfe == "8" , Alltrim(ApplyPict("D2_VALBRUT", "SD2", IIF(EMPTY(nValTrib),aTotal[4],nValTrib))) ,;
							ApplyPict("D2_VALBRUT", "SD2", IIF(EMPTY(nValTrib),aTotal[4],nValTrib))) +;
							" ("+	ApplyPict("YD_ALIQIMP", "SYD", IIF(EMPTY(nValTrib),aTotal[4],nValTrib)*100/SD2->D2_VALBRUT);
		 					+"%) Fonte: IBPT."
EndIf

	
RestArea (aAreaSB1)
RestArea (aAreaSFT)
RestArea (aAreaSF2)

Return cObserv

//-------------------------------------------------------------------
/*/{Protheus.doc} MensRPS
Retorna o conteúdo da tag <DescricaoRPS>
@author Raphael Augustos
@since 11/03/2013
/*/
//-------------------------------------------------------------------

Function MensRPS()
Local cMensCli   := ""
Local cMensAux   := ""

If !AllTrim(SF2->F2_MENNOTA) $ cMensCli
	cMensCli += AllTrim(SF2->F2_MENNOTA)
	If Mod(Len(cMensCli),70) > 0
		cMensCli += Space(70-Mod(Len(cMensCli),70))
	EndIf
EndIf

If !Empty(SF2->F2_MENPAD1)		
	cMensAux := Formula(SF2->F2_MENPAD1)
	If !(cMensAux $ cMensCli)
		cMensCli += Space(1)+AllTrim(cMensAux)
		If Mod(Len(cMensCli),70) > 0
			cMensCli += Space(70-Mod(Len(cMensCli),70))
		EndIf
	EndIf    
	cMensAux := ""

EndIf
			
If !Empty(SF2->F2_MENPAD2)
	cMensAux := Formula(SF2->F2_MENPAD2)
	If !(cMensAux $ cMensCli)
		cMensCli += Space(1)+AllTrim(cMensAux)
		If Mod(Len(cMensCli),70) > 0
			cMensCli += Space(70-Mod(Len(cMensCli),70))
		EndIf
	EndIf
	cMensAux := ""
	
EndIf
			
If !Empty(SF2->F2_MENPAD3)
	cMensAux := Formula(SF2->F2_MENPAD3)
	If !(cMensAux $ cMensCli)
		cMensCli += Space(1)+AllTrim(cMensAux)
		If Mod(Len(cMensCli),70) > 0
			cMensCli += Space(70-Mod(Len(cMensCli),70))
		EndIf
	EndIf
	cMensAux := ""
	
EndIf
			
If !Empty(SF2->F2_MENPAD4)                    
	cMensAux := Formula(SF2->F2_MENPAD4)
	If !(cMensAux $ cMensCli)
		cMensCli += Space(1)+AllTrim(cMensAux)
		If Mod(Len(cMensCli),70) > 0
			cMensCli += Space(70-Mod(Len(cMensCli),70))
		EndIf
	EndIf
	cMensAux := ""
	
EndIf
			
If !Empty(SF2->F2_MENPAD5)
	cMensAux := Formula(SF2->F2_MENPAD5)
	If !(cMensAux $ cMensCli)
		cMensCli += Space(1)+AllTrim(cMensAux)
		If Mod(Len(cMensCli),70) > 0
			cMensCli += Space(70-Mod(Len(cMensCli),70))
		EndIf
	EndIf
	cMensAux := ""
	
EndIf

Return cMensCli

//----------------------------------------------------------------------
/*/{Protheus.doc} DiscServ
Retorna o conteúdo da tag <DiscriminacaoServico> caso o parâmetro MV_AGRSERV
esteja preenchido como 2 = Sim. 
@author Rafael Santos Machado
@since 19/11/2013
/*/
//----------------------------------------------------------------------
Function DiscServ(cNota, cSerie)
Local cDiscrServ := XSELECT #(Alltrim(IIF(Empty(SD2->D2_DESCRI),SB1->B1_DESCRI,SD2->D2_DESCRI)) ;
									+ " - " + Transform(SD2->D2_QUANT, "@ 999,999,999") + " UNID" ;
									+ " - " + ApplyPict("D2_TOTAL") ) ;
								FROM (TAB SD2 ;
									WHERE D2_FILIAL == ?xFilial("SD2")? ;
										.And. D2_DOC == ?cNota? ;
										.And. D2_SERIE == ?cSerie? ;
									ORDER 1) ;
								PARAMS { { "cNota", cNota} ;
									, { "cSerie", cSerie } }
									
cDiscrServ := Join(cDiscrServ, "|")
Return cDiscrServ


//----------------------------------------------------------------------
/*/{Protheus.doc} NFSEConsCiv
Retorna o conteúdo da tag <ConstrucaoCivil>
@author Rafael Santos Machado
@since 23/04/2014
/*/
//----------------------------------------------------------------------

Function NFSEConsCiv(aNota)
Local cString := ""

If !Empty(aNota[07]) .And. !Empty(aNota[08])              
	cString += '<CodigoObra>'+AllTrim(aNota[07])+'</CodigoObra>'
	cString += '<Art>'+AllTrim(aNota[08])+'</Art>'
EndIf

Return(cString)

//----------------------------------------------------------------------
/*/{Protheus.doc} SmQuebra
Define quebra de texto pera determinado municipio
@param cCodMun  - código do municipio do prestador
@author Janaina de Jesus
@since 19/11/2014
/*/
//----------------------------------------------------------------------
Function SmQuebra(cCodMun)
Local cRet:= "|"

Do case
	Case cCodMun == "3525904"
		cRet:= "\n"
EndCase 

Return cRet