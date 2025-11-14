#INCLUDE "PROTHEUS.CH"
#INCLUDE "COLORS.CH"
#INCLUDE "TBICONN.CH"

// -----------------------------------------------------------------------
/*/{Protheus.doc} NFSEXml003
Geração de XML para a Nota Fiscal de Serviços Eletrônica modelo 003.

@author Marcos Taranta
@since 16/06/2011
@version 1.0

@param  cCodMun  Código do município.
        cTipo    Tipo de nota (0 = entrada; 1 = saída).
        dDtEmiss Data da emissão da nota.
        cSerie   Série da nota.
        cNota    Número da nota.
        cClieFor Código do cliente/fornecedor.
        cLoja    Número da loja do cliente/fornecedor.

@return Array    {1} = XML da nota; {2} = Chave da nota
/*/
//-----------------------------------------------------------------------
User Function NfseM003(cCodMun,cTipo,dDtEmiss,cSerie,cNota,cClieFor,cLoja)

//Local nX        := 0

//Local oWSNfe
Local cString    := ""
Local cAliasSD1  := "SD1"
Local cAliasSD2  := "SD2"
Local cMensCli   := ""
Local cMensFis   := ""
Local cNFe       := ""
Local lQuery    := .F.
Local lEasy		:= .F.
Local lEECFAT	:= .F.
Local aDeduz    := {}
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


Local aNfVinc   := {}
Local aTotal    := {0,0,""}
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

Local nAgrup     := AllTrim( GetMv("MV_AGRSERV") )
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
			aadd(aDest,"9999999")			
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
			DbSeek(xFilial("SF3")+SF2->F2_PESSOA+SF2->F2_DOC+SF2->F2_SERIE)						
			
			cMensCli += MensRPS()

			cMunPrest := SF2->F2_MUNPRES
			cDescMunP := SF2->F2_DESCMUN

			aadd(aProd,	{Len(aProd)+1,;
							(cAliasSD2)->D2_CODPROD,;
							IIf(Val(SB1->B1_CODBAR)==0,"",Str(Val(SB1->B1_CODBAR),Len(SB1->B1_CODBAR),0)),;
							DiscriRPS(),;
							/*SB1->B1_POSIPI*/,;
							/*SB1->B1_EX_NCM*/,;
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
							(cAliasSD2)->D2_BASEISS,;
							/*(cAliasSD2)->D2_VALFRE*/0,;
							IIF(!(cAliasSD2)->D2_TIPO$"IP",(cAliasSD2)->D2_PRCUNI,0) * (cAliasSD2)->D2_QUANT,; // Valor Liquido
							IIF(!(cAliasSD2)->D2_TIPO$"IP",(cAliasSD2)->D2_PRCUNI,0) * (cAliasSD2)->D2_QUANT+((cAliasSD2)->D2_DESCONT/*+(cAliasSD2)->D2_DESCZFR*/),; //Valor Total
							SF3->F3_ISSSUB /*+ SF3->F3_ISSMAT*/}) //Valor Total de deducoes.
							
					
							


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
					aadd(aISSQN,{SF3->F3_BASEICM,SF3->F3_ALIQICM,SF3->F3_VALICM,"",VerPontua(SF3->F3_CODISS, SA1->A1_COD_MUN),SF3->F3_VALOBSE})
				Else
					aadd(aISSQN,{0,0,0,"","",0})
				EndIf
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
			cString += '<CTe xmlns="http://www.portalfiscal.inf.br/cte"><infCte Id="CTe35080944990901000143570000000000200000168648" versao="1.02">'
			cString += '<ide><cUF>35</cUF><cCT>000016864</cCT><CFOP>6353</CFOP><natOp>ENTREGA NORMAL</natOp><forPag>1</forPag><mod>57</mod><serie>0</serie>'
			cString += '<nCT>20</nCT><dhEmi>2008-09-12T10:49:00</dhEmi><tpImp>2</tpImp><tpEmis>2</tpEmis><cDV>8</cDV><tpAmb>2</tpAmb><tpCTe>0</tpCTe><procEmi>0</procEmi>'
			cString += '<verProc>1.12a</verProc><cMunEmi>3550308</cMunEmi><xMunEmi>Sao Paulo</xMunEmi><UFEmi>SP</UFEmi><modal>01</modal><tpServ>0</tpServ><cMunIni>3550308</cMunIni>'
			cString += '<xMunIni>Sao Paulo</xMunIni><UFIni>SP</UFIni><cMunFim>3550308</cMunFim><xMunFim>Sao Paulo</xMunFim><UFFim>SP</UFFim><retira>1</retira><xDetRetira>TESTE</xDetRetira>'
			cString += '<toma03><toma>0</toma></toma03></ide><emit><CNPJ>44990901000143</CNPJ><IE>00000000000</IE><xNome>FILIAL SAO PAULO</xNome><xFant>Teste</xFant><enderEmit>'
			cString += '<xLgr>Av. Teste, S/N</xLgr><nro>0</nro><xBairro>Teste</xBairro><cMun>3550308</cMun><xMun>Sao Paulo</xMun><CEP>00000000</CEP><UF>SP</UF></enderEmit></emit>'
			cString += '<rem><CNPJ>58506155000184</CNPJ><IE>115237740114</IE><xNome>CLIENTE SP</xNome><xFant>CLIENTE SP</xFant><enderReme><xLgr>R</xLgr><nro>0</nro>'
			cString += '<xBairro>BAIRRO NAO CADASTRADO</xBairro><cMun>3550308</cMun><xMun>SAO PAULO</xMun><CEP>77777777</CEP><UF>SP</UF></enderReme><infOutros>'
			cString += '<tpDoc>00</tpDoc><dEmi>2008-09-17</dEmi></infOutros></rem><dest><CNPJ></CNPJ><IE></IE><xNome>CLIENTE RJ</xNome><enderDest><xLgr>R</xLgr>'
			cString += '<nro>0</nro><xBairro>BAIRRO NAO CADASTRADO</xBairro><cMun>3550308</cMun><xMun>RIO DE JANEIRO</xMun><CEP>44444444</CEP><UF>RJ</UF></enderDest></dest>'
			cString += '<vPrest><vTPrest>1.93</vTPrest><vRec>1.93</vRec></vPrest><imp><ICMS><CST00><CST>00</CST><vBC>250.00</vBC><pICMS>18.00</pICMS><vICMS>450.00</vICMS></CST00></ICMS></imp>'
			cString += '<infCteComp><chave>35080944990901000143570000000000200000168648</chave><vPresComp><vTPrest>10.00</vTPrest></vPresComp><impComp><ICMSComp><CST00Comp><CST>00</CST>'
			cString += '<vBC>10.00</vBC><pICMS>10.00</pICMS><vICMS>10.00</vICMS></CST00Comp></ICMSComp></impComp></infCteComp></infCte></CTe>'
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
				aadd(aDest,"9999999")			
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
								SB1->B1_DESCRI,;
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

// Geracao do arquivo XML
If !Empty(aNota)
	cString := '<RPS Id="rps:'+AllTrim(Str(Val(aNota[02])))+'">'
	cString += NFSEAssina(cCodMun,aNota,aProd,aTotal,aDest)
	cString += NFSECab(cCodMun,aNota)
	cString += NFSEDest(cCodMun,aDest,cMunPrest)
	cString += NFSEFat(cCodMun)
	cString += NFSEItem(cCodMun,aProd,aICMS,aICMSST,aIPI,aPIS,aPISST,aCOFINS,aCOFINSST,aISSQN,aCST,aMed,aArma,aveicProd,aDI,aAdi,aExp,aPisAlqZ,aCofAlqZ,aDest, aNota,aTotal,aRetido,cMensCli,cMensFis,cMunPrest,cDescMunP,aDeduz)
	cString += NFSETransp(cCodMun)
	cString += '</RPS>'
EndIf

Return ({SmNoAcento(cString), cNfe})

    

Static Function NFSEAssina(cCodMun,aNota,aProd,aTotal,aDest)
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
    Case aTotal[3] $ "7"
		cAssinatura += "N "
    Case aTotal[3] $ "8"
		cAssinatura += "M "		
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

//MemoWrite("c:\p10\xml\"+"RPS"+Strzero(Val(aNota[02]),9)+".TXT",cAssinatura)

cAssinatura := AllTrim(Lower(Sha1(AllTrim(cAssinatura),2)))
cAssinatura := '<Assinatura>'+cAssinatura+'</Assinatura>'

Return(cAssinatura)             

//Cabeçalho
Static Function NfseCab(cCodMun,aNota)
Local cString := ""
Local cImPrestador:=AllTrim(aCadFil[3][1][15])
Local cCnpjPrestad:=AllTrim(Ret_Pontos(aCadFil[3][1][4]))         

//Local lSimples    := GetMV("MV_SIMPLES", .F., "N") == "S"                                       

If SmInscrMun(aCadFil[3][1][15])
	cImPrestador := StrTran(cImPrestador,"-","")
EndIf
cImPrestador := StrTran(cImPrestador,"/","")
cImPrestador := StrTran(cImPrestador,".","")

cString += '<InscricaoMunicipalPrestador>'+cImPrestador+'</InscricaoMunicipalPrestador>'
cString += '<CPFCNPJPrestador>'+ Alltrim( cCnpjPrestad  ) + '</CPFCNPJPrestador>'
cString += '<RazaoSocialPrestador>'+ SmXmlScape(AllTrim(aCadFil[3][1][1])) +'</RazaoSocialPrestador>'
cString += '<TipoRPS>1</TipoRPS>'
cString += '<SerieRPS>' + AllTrim(aNota[01]) + '</SerieRPS>'
cString += '<NumeroRPS>'+AllTrim(Str(Val(aNota[02])))+'</NumeroRPS>'
cString += '<DataEmissaoRPS>'+Substr(Dtos(aNota[03]),1,4)+"-"+  Substr(Dtos(aNota[03]),5,2)+"-"+ Substr(Dtos(aNota[03]),7,2)+'T'+Time()+'</DataEmissaoRPS>'
cString += '<SituacaoRPS>N</SituacaoRPS>'
cString += '<DataEmissaoNFSeSubstituida>1900-01-01</DataEmissaoNFSeSubstituida>'
cString += '<SeriePrestacao>99</SeriePrestacao>'

Return(cString)

//Tomador
Static Function NFSEDest(cCodMun,aDest,cMunPrest)
	
	Local cString := ""
	
	cString += '<InscricaoMunicipalTomador>'+Iif(Upper(aDest[17])=='ISENTO' .OR. Empty(aDest[17]),"0000000",aDest[17])+'</InscricaoMunicipalTomador>'
	cString += '<CPFCNPJTomador>'+AllTrim(aDest[01])+'</CPFCNPJTomador>'
	cString += '<RazaoSocialTomador>'+ SmXmlScape(AllTrim(aDest[02])) +'</RazaoSocialTomador>'
	cString += '<TipoLogradouroTomador>Rua</TipoLogradouroTomador>'
	cString += '<LogradouroTomador>'+ SmXmlScape(AllTrim(aDest[03])) +'</LogradouroTomador>'
	cString += '<NumeroEnderecoTomador>'+AllTrim(aDest[04])+'</NumeroEnderecoTomador>'
	If !Empty(aDest[05])
		cString += '<ComplementoEnderecoTomador>'+ SmXmlScape(AllTrim(aDest[05])) +'</ComplementoEnderecoTomador>'
	Else
		cString += '<ComplementoEnderecoTomador>-</ComplementoEnderecoTomador>'
	EndIf
	cString += '<TipoBairroTomador>Bairro</TipoBairroTomador>'
	cString += '<BairroTomador>'+ SmXmlScape(AllTrim(aDest[06])) +'</BairroTomador>'
	cString += '<CidadeTomador>'+StrZero(Val( Iif( Empty(cMunPrest), aDest[07] ,cMunPrest ) ),7)+'</CidadeTomador>'
	cString += '<CidadeTomadorDescricao>'+ SmXmlScape(AllTrim(aDest[08])) +'</CidadeTomadorDescricao>'
	cString += '<UfTomador>'+AllTrim(aDest[09])+'</UfTomador>'
	cString += '<CEPTomador>'+AllTrim(aDest[10])+'</CEPTomador>'
	cString += '<EmailTomador>'+ SmXmlScape(AllTrim(aDest[16])) +'</EmailTomador>'
	If Empty (aDest[16])
		cString += '<NotificaTomador>false</NotificaTomador>' //Manter o conteúdo em minúsculo
	Else
		cString += '<NotificaTomador>true</NotificaTomador>'
	EndIf
	cString += '<SituacaoEspecial>false</SituacaoEspecial>'
	cString += '<DescrPaisTomador>'+AllTrim(aDest[12])+'</DescrPaisTomador>'
	
Return(cString)


//Fatura
Static Function NFSEFat(cCodMun)
	
	Local cString := ""
	
Return(cString)


//Serviço
Static Function NFSEItem(cCodMun,aProd,aICMS,aICMSST,aIPI,aPIS,aPISST,aCOFINS,aCOFINSST,aISSQN,aCST,aMed,aArma,aveicProd,aDI,aAdi,aExp,aPisAlqZ,aCofAlqZ, aDest, aNota, aTotal,aRetido,cMensCli,cMensFis,cMunPrest,cDescMunP,aDeduz)
                      
Local cXml       := ""
Local cString    := ""
Local Nx         := 0
Local nDeduz     := 0
Local aPisXml    := {0,0}
Local aCofinsXml := {0,0}
Local aCSLLXml   := {0,0}
Local aIrrfXml   := {0,0}
Local aInssXml   := {0,0}
Local aISSXml	 :=	{0,0}
Local cDeduz     := ""         
Local aIssRet    := {0,"",0} 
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

cString := ''
cString += '<CodigoAtividade>'+AllTrim(aProd[1][19])+'</CodigoAtividade>'
cString += '<AliquotaAtividade>'+ConvType(Iif(!Empty(aISSQN[1][02]),aISSQN[1][02],aIssRet[3])/100,15,4)+'</AliquotaAtividade>'
cString += '<TipoRecolhimento>'+Iif((aProd[1][20])=='1',"R","A")+'</TipoRecolhimento>'
If len(Alltrim(cMunPrest)) == 5
	cMunPrest:=UfCodIBGE2(aDest[09])+cMunPrest
Endif	
cString += '<MunicipioPrestacao>'+cMunPrest+'</MunicipioPrestacao>'
cString += '<MunicipioPrestacaoDescricao>'+ SmXmlScape(cDescMunP) +'</MunicipioPrestacaoDescricao>'
Do Case
	Case aNota[4] $ "DB"
		cString += '<Operacao>D</Operacao>'
    Case aISSQN[1][02] <= 0
		cString += '<Operacao>C</Operacao>'
	OtherWise
		cString += '<Operacao>A</Operacao>'
EndCase
       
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

nScan := aScan(aRetido,{|x| x[1] == "ISS"})
If nScan > 0
	aISSXml[1] := aRetido[nScan][3] //Valor ISS
	aISSXml[1] += aRetido[nScan][2] //Base ISS
EndIf


nScan := aScan(aRetido,{|x| x[1] == "ISS"})
If nScan > 0
	aIssRet[1] += aRetido[nScan][3] 
	aIssRet[2] += aRetido[nScan][5] 
	aIssRet[3] += aRetido[nScan][4]
EndIf


//Outras retenções, sera colocado o valor 0 (zero), pois atualmente nao existe valor de Outras retencoes 
If Len(aRetido)>0     
	nOutRet    := 0
EndIf

cString += '<DescricaoRPS>'+ SmXmlScape(cMensCli+Space(1)+cMensFis) +'</DescricaoRPS>'
cString += '<DDDPrestador>'+AllTrim(Str(FisGetTel(aCadFil[3][1][5])[2],3))+'</DDDPrestador>'
cString += '<TelefonePrestador>'+AllTrim(Str(FisGetTel(aCadFil[3][1][5])[3],15))+'</TelefonePrestador>'
cString += '<DDDTomador>'+AllTrim(Str(Val(SubsTr(aDest[13],1,3))))+'</DDDTomador>'
cString += '<TelefoneTomador>'+AllTrim(Str(Val(SubsTr(aDest[13],4,15))))+'</TelefoneTomador>'
cString += '<MotCancelamento></MotCancelamento>'
If cCodMun == "3534401" .And. Len(aProd) > 0 // Se o municipio for Osasco
	cString += '<observacao>'+ SmXmlScape(aProd[1][04]) +'</observacao>'
Else
	cString += '<observacao>'+ SmXmlScape(cMensCli+Space(1)+cMensFis) +'</observacao>'
EndIf

//A operação J-Intermediação é utilizada apenas na prefeitura de Campo Grande, nas demais
//prefeituras não deve ser utilizada. Quando informado o tipo de operação J-Intermediação deve se
//informar o CPF/CNPJ do Intermediário

If cCodMun == "5002704" .And. cString $ '<Tributacao>J</Tributacao>'
	cString += '<CpfCnpjIntermediario>'+'00000000000191'+'</CpfCnpjIntermediario>'
EndIf
 
atel:= FisGetTel(aDest[13])

//ITAJUBA

For Nx := 1 to Len(aProd)
	cXml += '<Item>'
	cXml += '<DiscriminacaoServico>'+ SmXmlScape(ConvType(aProd[Nx][04],120)) +'</DiscriminacaoServico>'
	cXml += '<Quantidade>'+AllTrim(Str(aProd[Nx][09]))+'</Quantidade>'
	cXml += '<Aliquota>'+AllTrim(ConvType(aISSQN[nX][02],5,2))+'</Aliquota>'	//no Protheus é passado vazio aProd[x][24]
	cXml += '<ValorISS>'+ConvType((aISSQN[1][1]*aISSQN[1][2])/100,15,5)+'</ValorISS>'	
	cXml += '<ValorUnitario>'+AllTrim(ConvType(aProd[Nx][10],15,2))+'</ValorUnitario>'
	cXml += '<ValorTotal>'+AllTrim(ConvType((aProd[Nx][10] * aProd[Nx][09]),15,2))+'</ValorTotal>'
	cXml += '<ItemListaServico>'+ConvType(aISSQN[nX][05],5)+'</ItemListaServico>'
	cXml += '<ISSRetido>'+ConvType(aIssRet[1],15,2)+'</ISSRetido>'
	//If ( Len(aProd[Nx]) >= 25 ) 
		cXml += '<ValorISSRetido>'+ConvType(aIssRet[1],15,2)+'</ValorISSRetido>'
//	EndIf
	cXml += '<ValorIR>'+ConvType(aIRRFXml[1],15,2)+'</ValorIR>'
	cXml += '<ValorPIS>'+ConvType(aPisXml[1],15,2)+'</ValorPIS>'
	cXml += '<ValorCOFINS>'+ConvType(aCofinsXml[1],15,2)+'</ValorCOFINS>'
	cXml += '<ValorINSS>'+ConvType(aInssXml[1],15,2)+'</ValorINSS>'
	cXml += '<ValorCSLL>'+ConvType(aCSLLXml[1],15,2)+'</ValorCSLL>'
	cXml +=	'<BaseCalculo>'+AllTrim(ConvType((aProd[Nx][10] * aProd[Nx][09]),15,2))+'</BaseCalculo>'
	cXml += "<CodigoTribMunic>" + ConvType(aProd[Nx][23],20) + "</CodigoTribMunic>"
	cXml += '<ValorDeducoes>0.00</ValorDeducoes>' //Retirar
	cXml += '</Item>'
Next

If Len(aDeduz) > 0

	For Nx := 1 to Len(aDeduz)

		cdeduz += '<Deducao>'
		cdeduz += '<DeducaoPor>'+Iif(aDeduz[nx][1]=="1","Percentual","Valor")+'</DeducaoPor>'
		cdeduz += '<TipoDeducao>'+Iif(aDeduz[nx][2]=="1","Despesas com Materiais","Despesas com Sub-empreitada")+'</TipoDeducao>'
		cdeduz += '<CPFCNPJReferencia>'+Posicione("SA2",1,xFilial("SA2")+aDeduz[nx][3]+aDeduz[nx][4],"A2_CGC")+'</CPFCNPJReferencia>'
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
cString += cdeduz
cString += '</Deducoes>'

cString += '<Itens>'                  
cString += cXml
cString += '</Itens>'       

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

Static Function NoAcento(cString)
	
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
		If Asc(cChar) < 32 .Or. Asc(cChar) > 123
			cString:=StrTran(cString,cChar,".")
		Endif
	Next nX
	cString := _NoTags(cString)
	
Return cString

//-----------------------------------------------------------------------
/*/{Protheus.doc} NFSEXml003
Verifica se o participante e do DF, ou se tem um tipo de endereco
  que nao se enquadra na regra padrao de preenchimento de endereco
  por exemplo: Enderecos de Area Rural (essa verificção e feita
  atraves do campo ENDNOT).
Caso seja do DF, ou ENDNOT = 'S', somente ira retornar o campo
  Endereco (sem numero ou complemento). Caso contrario ira retornar
  o padrao do FisGetEnd
Esta funcao so pode ser usada quando ha um posicionamento de
  registro, pois será verificado o ENDNOT do registro corrente

@author Liber De Esteban
@since 19/03/09
@version 1.0 

@param  cEndereco Endereço
        cAlias    Alias posicionado no registro

@return Array    {1} = Logradouro; {2} = Número
/*/
//-----------------------------------------------------------------------
Static Function MyGetEnd(cEndereco,cAlias)
	
	Local cCmpEndN	:= SubStr(cAlias,2,2)+"_ENDNOT"
	Local cCmpEst	:= SubStr(cAlias,2,2)+"_EST"
	Local aRet		:= {"",0,"",""}
	
	// Campo ENDNOT indica que endereco participante mao esta no formato <logradouro>, <numero> <complemento>
	// Se tiver com 'S' somente o campo de logradouro sera atualizado (numero sera SN)
	If (&(cAlias+"->"+cCmpEst) == "DF") .Or. ((cAlias)->(FieldPos(cCmpEndN)) > 0 .And. &(cAlias+"->"+cCmpEndN) == "1")
		aRet[1] := cEndereco
		aRet[3] := "SN"
	Else
		aRet := FisGetEnd(cEndereco)
	EndIf
	
Return aRet 
