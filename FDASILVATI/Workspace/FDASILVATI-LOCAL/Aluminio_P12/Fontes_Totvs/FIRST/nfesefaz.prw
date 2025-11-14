#INCLUDE "PROTHEUS.CH" 
#INCLUDE "COLORS.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "ISAMQry.CH"

#define EspecieNfe "55"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³XmlNFeSef ³ Autor ³ Eduardo Riera         ³ Data ³13.02.2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rdmake de exemplo para geracao da Nota Fiscal Eletronica do ³±±
±±³          ³SEFAZ - Versao T01.00                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³String da Nota Fiscal Eletronica                            ³±±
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

Function XmlNfeSef(cTipo,cSerie,cNota,cClieFor,cVerAmb,aMotCont )

Local nX         := 0
Local cString    := ""
Local cAliasSD1  := "SD1"
Local cAliasSD2  := "SD2"
Local cNatOper   := ""
Local cModFrete  := "1"
Local cEspecie   := ""
Local cMensCli   := ""
Local cMensFis   := ""
Local cMensAux	 := ""
Local cNFe       := ""
Local cCSTPIS	:= ""
Local cCSTCOF	:= ""
Local cCSTIPI	:= ""
Local cMVSUBTRIB := ""
Local cCodForm   := ""
Local cIndPres	:= ""
Local cIndIss		:= ""

Local lQuery    := .F.

Local aNota     := {}
Local aDupl     := {}
Local aDest     := {}
Local aEntrega  := {}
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
Local aTransp   := {}
Local aImp      := {}
Local aVeiculo  := {}
Local aReboque  := {}
Local aEspVol   := {}
Local aNfVinc   := {}
Local aPedido   := {}
Local aTotal    := {0,0,0,0,0}
Local aAliq     := {"","",""} //Aliquota federal, aliquota estadual, aliquota municipal
Local aOldReg   := {}
Local aOldReg2  := {}        
Local aValIcmSt := {}
Local nAlqIcmSt := 0  
Local nPRedBsSt := 0           
Local aVol 		:= {}       
Local aMed 		:= {}
Local aExp      := {}
Local nPRedBC 	:= 0
Local aNotaServ := {}
Local nIrRet	:= 0
Local nCsllRet	:= 0
Local nPisRet	:= 0
Local nCofRet	:= 0
Local nInssRet	:= 0
Local nTotRet	:= 0                                                                 
Local cTribMun 	:= 0
Local nValCont	:= 0    
Local aRetServ  := {}
Local cModXml 	:= ""
Local nDedu		:= 0
Local nIssRet   := 0
Local cRetISS   := "2"               
Local cServ     := ""
Local lSimples  := GetMV("MV_SIMPLES", .F., "N") == "S"
Local nTamDesc  := GetMV("MV_DANTADE", .F., 45) //"Determina o tamanho da descrição do produto do item da DANFE para quebra de linha da descrição"
Local cTipoDesc := AllTrim(GetMV("MV_DANTIDE", .F., "1")) //"Determina a descrição do produto do item da DANFE a ser impressa (1-Item NF, 2-Item NF+Desc. Auxiliar, 3-Item NF+Desc. Auxiliar+NF Origem)"
Local nPos      := 0
Local cSitTrib	:= ""
Local lImpNF    := .F. //indicar se a nota e de importacao
Local aDI       := {}
Local cOptSimpl := ""
Local nPosI 	:= 0
Local nPosF		:= 0
Local cTES      := ""
Local cAreaSD1	:= ""
Local cAreaSD2	:= ""
Local cCodIncSol:= ""
Local cMensPed  := ""
Local cCalcIcm	:= ""
Local cModBCST	:= ""
Local aIEST			:= {}
Local aNfVincRur := {}
Local cChave := "" //Controla a duplicidade de notas referenciadas. O referenciamento ocorre por item (SD1/SD2)
Local cItemOr := ""
Local nSomaFt	:= 0
Local cBusca    := "SF2->F2_PESSOA+'2'+SF2->F2_ENDALT"   
Local lAjuste	:= .F.
Local nTamMsg   := 0
Local cOrigem   := ""
Local cInfAdic  := ""
Local cCSTrib   := ""
Local nDestaca  := 0 //Determina se o destaque de ICMS é feito mesmo no caso de Simples Nacional
Local aNewProd  := {}
Local nValTrib  := 0
Local cExNCM    := ""
Local cFCI      := ""
Local lImprFCI  := GetMV("MV_FCIDANF")
Local nAliICMSST:= 0
Local nPredTes  := ""
Local lImpCI    := GetMV("MV_IMPCI")
Local cParPrUn  := GetMV("MV_PRUNTNF")
Local cPrUnitNf := ""
Local nValEst   := 0
Local nValMun   := 0
Local cMensTrib := ""
Local nItem     := 0
Local nValFCP   := 0
Local nValICMDes:= 0
Local nValICMRem:= 0
Local cE1Venc
Local cE2Venc
Local cPercTrib := ""
Local aNFCupom  := {}
Local lImpArq   := .F.

Private aUF     := {}
Private cCPFCNPJ:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Dados da filial emitente. Rafael Almeida.                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aCadFil		:= FWFilManut( cFilAnt )							//Array com dados da filial.
Private cFilCnpj	:= AllTrim(aCadFil[3][1][4])						//CNPJ 
Private cFilIE		:= aCadFil[3][1][11]								//IE 
Private cFilIM		:= aCadFil[3][1][15]								//Insc. Municipal
Private cFilNome	:= aCadFil[3][1][1]									//Nome 
Private cFilFant	:= aCadFil[3][1][14]								//Fantasia
Private cFilEnd		:= FisGetEnd(aCadFil[3][1][3])[1]					//Endereco
Private cFilNum		:= FisGetEnd(aCadFil[3][1][3])[3]					//Numero 
Private cFilCmp		:= FisGetEnd(aCadFil[3][1][3])[4]					//Complemento
Private cFilEst		:= aCadFil[3][1][8]									//Estado
Private cFilCep		:= aCadFil[3][1][10]								//CEP
Private cFilCodMun	:= aCadFil[3][1][16]								//Código do múnicipio
Private cFilPais	:= "1058"                           				//Código do país
Private cFilBai		:= aCadFil[3][1][9]									//Bairro
Private cFilCid 	:= aCadFil[3][1][7]									//Cidade
Private cFilDDD 	:= Str(FisGetTel(aCadFil[3][1][5])[2],3)			//DDD
Private cFilFone	:= AllTrim(Str(FisGetTel(aCadFil[3][1][5])[3],15))	//Telefone
Private cFilFax		:= AllTrim(Str(FisGetTel(aCadFil[3][1][5])[3],15))	//Fax
Private cFilEmail	:= aCadFil[3][1][13]								//Email
Private cFilNIRE	:= aCadFil[3][1][17]								//NIRE
Private cFilDtNIRE	:= aCadFil[3][1][18]								//Data do NIRE
Private cFilCnae	:= AllTrim(aCadFil[3][1][19]) 						//CNAE

Default aMotCont    := {}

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

cFilCnpj := strtran(cFilCnpj, ".", "")
cFilCnpj := strtran(cFilCnpj, "-", "")
cFilCnpj := strtran(cFilCnpj, "/", "")

cFilIE	:= strtran(cFilIE, ".", "")
cFilIE	:= strtran(cFilIE, "-", "")
cFilIE	:= strtran(cFilIE, "/", "")

cFilCep := strtran(cFilCep, ".", "")
cFilCep := strtran(cFilCep, "-", "")
cFilCep := strtran(cFilCep, "/", "")

cFilIM	:= strtran(cFilIM, ".", "")
cFilIM	:= strtran(cFilIM, "-", "")
cFilIM	:= strtran(cFilIM, "/", "")
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Preenche a variavel de substituicao tributaria com o conteudo do parametro MV_SUBTRIB  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea ("SX6")
SX6->(DbSetOrder (1))
If (SX6->(DbSeek (cFilant+"MV_SUBTRIB")))
	Do While !SX6->(Eof ()) .And. cFilant==SX6->X6_FIL .And. "MV_SUBTRIB"$SX6->X6_VAR
		If !Empty(SX6->X6_CONTEUD)
			cMVSUBTRIB += "/"+AllTrim (SX6->X6_CONTEUD)
		EndIf
		SX6->(DbSkip ())
	EndDo
ElseIf (SX6->(DbSeek (SPACE(LEN(SX6->X6_FIL))+"MV_SUBTRIB")))
	Do While !SX6->(Eof ()) .And. "MV_SUBTRIB"$SX6->X6_VAR
		If !Empty(SX6->X6_CONTEUD)
			cMVSUBTRIB += "/"+AllTrim (SX6->X6_CONTEUD)
		EndIf
		SX6->(DbSkip ())
	EndDo
EndIf

nTamMsg := 69
If cTipo == "1"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posiciona NF                                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SF2")
	dbSetOrder(1)
	If MsSeek(xFilial("SF2")+cNota+cSerie+cClieFor)	  
		If FunName() == "SPEDNFSE"    //Nota fiscal de serviço. Rafael Almeida
	  	  	//Modelo do XML ISSNET ou BH
	  	  	cModXML:= mv_par04
	  	  	
			aadd(aNotaServ,SF2->F2_SERIE)
		  	aadd(aNotaServ,IIF(Len(SF2->F2_DOC)==6,"000","")+SF2->F2_DOC)
			aadd(aNotaServ,SF2->F2_EMISSAO)  
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Posiciona cliente ou fornecedor                                         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
			dbSelectArea("SA1")
			dbSetOrder(1)
			dbSeek(xFilial("SA1")+SF2->F2_PESSOA)    
			aadd(aDest,JustChars(AllTrim(SA1->A1_CGC),"0123456789"))
			aadd(aDest,SA1->A1_NOME)
			aadd(aDest,FisGetEnd(SA1->A1_END)[1])
			If FisGetEnd(SA1->A1_END)[2] == round(FisGetEnd(SA1->A1_END)[2],0)
				aadd(aDest,ConvType(IIF(FisGetEnd(SA1->A1_END)[2]<>0,FisGetEnd(SA1->A1_END)[2],"SN"),7))
			Else
				aadd(aDest,ConvType(IIF(FisGetEnd(SA1->A1_END)[2]<>0,FisGetEnd(SA1->A1_END)[2],"SN"),7,1))
			EndIf
			aadd(aDest,FisGetEnd(SA1->A1_END)[4])
			aadd(aDest,SA1->A1_BAIRRO)
			If !Upper(SA1->A1_EST) == "EX"
				aadd(aDest,SA1->A1_COD_MUN)
			Else
				aadd(aDest,"99999")			
			EndIf
			aadd(aDest,Upper(SA1->A1_EST))
			aadd(aDest,SA1->A1_CEP)
			aadd(aDest,JustChars(AllTrim(SA1->A1_FONE),"0123456789"))
			aadd(aDest,SA1->A1_INSCRM)
			addMail(aDest)
			cOptSimpl:= SA1->A1_SIMPLES			
			cCPFCNPJ := Iif(SA1->A1_TPCGC=="F","1","2")
			
			cTipoRps:="1" //RPS
		 	cMunPres:= aDest[07]
			cMunPres:= ConvType(aUF[aScan(aUF,{|x| x[1] == aDest[08]})][02]+cMunPres)
			
			 
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Posiciona nos itens da nota                                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("SD2")
			dbSetOrder(1)
			dbSeek(xFilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_PESSOA)
			 
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Posiciona na TES					                                       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			 dbSelectArea("SF4")
			 dbSetOrder(1)            
			 dbSeek(xFilial("SF4")+SD2->D2_TES)
			 cNatOper := SF4->F4_ISSST
			 
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Valores de impostos retidos.		                                       ³
			//³O First hoje não retem esses valores. Rafael Almeida.                   ³
			//³Poderá ser implementado futuramente.                                    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			 
			nIrRet		:= SF2->F2_IRRF
			nCsllRet	:= SF2->F2_VALCSLL
			nPisRet		:= SF2->F2_VALPIS
			nCofRet		:= SF2->F2_VALCOF
			nInssRet	:= SF2->F2_INSS                            
			nIssRet		:= Iif(SF4->F4_RETISS=="1",SF2->F2_ISS,0)              
			cRetIss		:= SF4->F4_RETISS
			lAjuste		:= SF4->F4_AJUSTE == "S"
			nTotRet		:= nIrRet+nCsllRet+nPisRet+nCofRet+nInssRet
            
			aadd(aRetServ,{nIrRet,nCsllRet,nPisRet,nCofRet,nInssRet,nTotRet})     
			                                                                            
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Posiciona no produto.    		                                       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("SB1")
			dbSetOrder(1)
			dbSeek(xFilial("SB1")+SD2->D2_CODPROD)	 
			 
            //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Posiciona no SX5 para buscar a descrição do código de serviço           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("SX5")
			dbSetOrder(1)
			dbSeek(xFilial("SX5")+"98"+SB1->B1_CODISS)
			If SX5->(!Eof())
		    	cServ := SX5->X5_DESCRI
			EndIf          
			
            //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Codigo tributario municipal                                             ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cTribMun := SB1->B1_TRIBMUN//"010100001"
			nValCont := xMoeda(SF2->F2_VALMERC,1,1,SF2->F2_EMISSAO,,)
			cCnae	 := ""			
			cCodIss	 := AllTrim(SB1->B1_CODISS)
			cCodIss	 := SubStr(cCodIss,1,Len(cCodIss)-2)+"."+SubStr(cCodIss,Len(cCodIss)-1,2)
			aadd(aISSQN,{cCodIss,nValCont,cCnae,SD2->D2_ALIQISS,SF2->F2_ISS,SF2->F2_VALDESC,cTribMun})
				
			cString := ""
			cString += NFSeIde(aNotaServ,cNatOper,cTipoRPS,cModXML)
			cString += NFSeServ(aISSQN[1],aRetServ[1],nDedu,nIssRet,cRetIss,cServ,cMunPres,cModXML)
			cString += NFSePrest(cModXML)
			cString += NFSeTom(aDest,cModXML)				  
			
		Else//Nota fiscal de produto
			aadd(aNota,SF2->F2_SERIE) //1
			aadd(aNota,IIF(Len(SF2->F2_DOC)==6,"000","")+SF2->F2_DOC) //2
			aadd(aNota,SF2->F2_EMISSAO) //3
			aadd(aNota,cTipo) //4
			aadd(aNota,SF2->F2_TIPO) //5  
			
			//Caso o usuário informou a data de saída mas não informou a hora de saída, preenche a hora de saída como a hora de transmissão
			If (Empty(SF2->F2_HRSAIDA) .Or. SF2->F2_HRSAIDA == "00:00") .And. !Empty(SF2->F2_DTSAIDA)
				RecLock("SF2",.F.)
				SF2->F2_HRSAIDA := SubStr(Time(),1,5)
				SF2->(MsUnlock())
			EndIf
			
			aadd(aNota,SF2->F2_HREMIS) //6
			aadd(aNota, SF2->F2_DTSAIDA) //7
			If Empty(StrTran(SF2->F2_HRSAIDA, ":", "")) .Or. SF2->F2_HRSAIDA == "00:00"
				aadd(aNota, "00:00:00") //8
			Else
				aadd(aNota,SF2->F2_HRSAIDA + ":00") //8
			EndIf
			aadd(aNota,SF2->F2_REFNFE) //9

						
			dbSelectArea("SA1")
			dbSetOrder(1)
			dbSeek(xFilial("SA1")+SF2->F2_TRANSP)
			If SA1->(!Eof())
				aTransp := {Alltrim(JustChars(SA1->A1_CGC,"0123456789")),;
							SA1->A1_NOME,;
							JustChars(SA1->A1_INSCR,"0123456789"),;
							SA1->A1_END,;
							SA1->A1_MUN,;
							SA1->A1_EST,;
							SA1->A1_ENFE}
			EndIf                   
			
			aVol := {SF2->F2_ESPVOL,;
					 SF2->F2_QTDVOL,;
					 SF2->F2_MARCA,;
					 SF2->F2_PESLIQ,;
					 SF2->F2_PESBRUT,;
 					 SF2->F2_NUMVOL}
	
			If !Empty(SF2->F2_PLACA)
			 	aVeiculo := {SF2->F2_PLACA,SF2->F2_UFPLACA,SF2->F2_CODANTT}
			EndIf
					 
			If !Empty(SF2->F2_UFEMB) .And. !Empty(SF2->F2_XLOCEMB)
				Aadd(aExp,{SF2->F2_UFEMB})
				Aadd(aExp,{SF2->F2_XLOCEMB})
			EndIf			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Posiciona cliente ou fornecedor                                         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
			If !SF2->F2_TIPO $ "DB" //FIRST utiliza a mesma tabela para For/Cli.
			    dbSelectArea("SA1")
				dbSetOrder(1)
				//MsSeek(xFilial("SA1")+SF2->F2_PESSOA+SF2->F2_LOJA)
				MsSeek(xFilial("SA1")+SF2->F2_PESSOA)
				
				//aadd(aDest,AllTrim(SA1->A1_CGC))
				aadd(aDest,AllTrim(Alltrim(JustChars(SA1->A1_CGC,"0123456789"))))
				aadd(aDest,SA1->A1_NOME)
				aadd(aDest,FisGetEnd(SA1->A1_END)[1])
				If FisGetEnd(SA1->A1_END)[2] == round(FisGetEnd(SA1->A1_END)[2],0)
					aadd(aDest,ConvType(IIF(FisGetEnd(SA1->A1_END)[2]<>0,FisGetEnd(SA1->A1_END)[2],"SN"),7))
				Else
					aadd(aDest,ConvType(IIF(FisGetEnd(SA1->A1_END)[2]<>0,FisGetEnd(SA1->A1_END)[2],"SN"),7,1))
				EndIf
				aadd(aDest,FisGetEnd(SA1->A1_END)[4])
				aadd(aDest,SA1->A1_BAIRRO)
				If !Upper(SA1->A1_EST) == "EX"
					aadd(aDest,SA1->A1_COD_MUN)
					aadd(aDest,SA1->A1_MUN)				
				Else
					aadd(aDest,"99999")			
					aadd(aDest,Iif(SubStr(SA1->A1_MUN,0,8) $ "EXTERIOR", SA1->A1_MUN, "EXTERIOR " + SA1->A1_MUN))
				EndIf
				aadd(aDest,Upper(SA1->A1_EST))
				aadd(aDest,SA1->A1_CEP)
				aadd(aDest,IIF(Empty(SA1->A1_PAIS),"1058",AllTrim(SA1->A1_PAIS) )) //IIF(Empty(SA1->A1_PAIS),"1058"  ,Posicione("SYA",1,xFilial("SYA")+SA1->A1_PAIS,"YA_SISEXP")))
				aadd(aDest,IIF(((Empty(SA1->A1_PAIS)) .OR. (SA1->A1_PAIS == "1058")), "BRASIL", "")) //IIF(Empty(SA1->A1_PAIS),"BRASIL",Posicione("SYA",1,xFilial("SYA")+SA1->A1_PAIS,"YA_DESCR" )))
				aadd(aDest,SA1->A1_FONE)
				aadd(aDest,VldIE(SA1->A1_INSCR,IIF(SA1->(FIELDPOS("A1_CONTRIB"))>0,SA1->A1_CONTRIB<>"2",.T.)))
				aadd(aDest,SA1->A1_SUFRAMA)
				addMail(aDest)
				aadd(aDest,SA1->A1_INSCRM)
				aadd(aDest,SA1->A1_TIPO) 
				aadd(aDest,SA1->A1_PFISICA) //19- Identificação estrangeiro
				If !Upper(SA1->A1_EST) == "EX"                                                      				
					aadd(aDest,SA1->A1_INSCR)	
				Else
					aadd(aDest,"")							
				EndIf					
				cOptSimpl:= SA1->A1_SIMPLES
				If SF2->(FieldPos("F2_CLIENT"))<>0 .And. !Empty(SF2->F2_CLIENT+SF2->F2_LOJENT) .And. SF2->F2_CLIENT+SF2->F2_LOJENT<>SF2->F2_PESSOA
				    dbSelectArea("SA1")
					dbSetOrder(1)
					MsSeek(xFilial("SA1")+SF2->F2_CLIENT+SF2->F2_LOJENT)
					
					aadd(aEntrega,Alltrim(JustChars(SA1->A1_CGC,"0123456789")))
					aadd(aEntrega,FisGetEnd(SA1->A1_END)[1])
					aadd(aEntrega,ConvType(IIF(FisGetEnd(SA1->A1_END)[2]<>0,FisGetEnd(SA1->A1_END)[2],"SN")))
					aadd(aEntrega,FisGetEnd(SA1->A1_END)[4])
					aadd(aEntrega,SA1->A1_BAIRRO)
					aadd(aEntrega,SA1->A1_COD_MUN)
					aadd(aEntrega,SA1->A1_MUN)
					aadd(aEntrega,Upper(SA1->A1_EST))
					
				EndIf
		
			EndIf
			
			dbSelectArea("SF2")
			aadd(aEspVol,{ EspecieNfe, 0 , SF2->F2_PESLIQ , SF2->F2_PESBRUT})
			
			If !Empty(SF2->F2_REFCUP)
				aadd(aNFCupom, SF2->F2_TPVENDA) //1 - tipo de venda: 1 = ECF; 2 = SAT; 3 = NFCe
				aadd(aNFCupom, SF2->F2_REFNFE)  //2 - Chave da nota emitida em SAT ou NFCe
				aadd(aNFCupom, SF2->F2_REFCUP)   //3 - Numero do cupom
				aadd(aNFCupom, SF2->F2_NUMECF)  //4 - Numero do ECF
			EndIf
			
			dbSelectArea("SE1")
			dbSetOrder(1)       
			Set SoftSeek On
			dbSeek(xFilial("SE1")+SF2->F2_DOC+Space(Len(SE1->E1_PARCELA))+"2"+SF2->F2_PESSOA+SF2->F2_SERIE,.T.)
			Set SoftSeek Off
			While SE1->(!Eof()) .And. xFilial("SE1") == SE1->E1_FILIAL .And. SE1->E1_NUM == SF2->F2_DOC 
					If !(SE1->E1_TIPO == "2" .And. SE1->E1_PESSOA == SF2->F2_PESSOA	.And. SE1->E1_SERIE == SF2->F2_SERIE)
						SE1->(dbSkip())
						Loop
					EndIf
					
					If SE1->E1_FILORIG == cFilAnt
						If GetMv("MV_VENCREA",.F.,.F.)
							cE1Venc := SE1->E1_VENCREA
						Else
							cE1Venc :=SE1->E1_VENCTO
						EndIf
						 
						aadd(aDupl,{SE1->E1_NUM+SE1->E1_PARCELA,cE1Venc,SE1->E1_VALOR})
					EndIf
					
					SE1->(dbSkip())
			EndDo
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Pesquisa itens de nota                                                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
			dbSelectArea("SD2")
			//dbSetOrder(3)	
			dbSetOrder(1)	
			MsSeek(xFilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_PESSOA+"")
			cNatOper := Posicione("SF4", 1, SD2->D2_TES, "F4_TEXTO")

			//-------------------------------------------------------------------
			//A mensagem deve ser ajustada para paisagem se e só se o primeiro
			//Item possuir lote, independente dos itens subsequentes terem ou não.
			//-------------------------------------------------------------------
			
			If GetMV("MV_TPDANFE") == 2 //Nova Danfe Retrato
				nTamMsg := 76
			ElseIf GetMV("MV_TPDANFE") == 3 //Nova Danfe Paisagem
				nTamMsg := 125
			Else
				nTamMsg := 69
				// Se alterar o valor de nTamMSG é necessário alterar no fonte DANFEII.PRW na função PrtDanfe()
				If SB1->B1_RASTRO == "L" .And. GetMV("MV_LTDANFE") == "S"
					nTamMsg     += 21
				EndIf
			EndIf
			
			While !Eof() .And. xFilial("SD2") == (cAliasSD2)->D2_FILIAL .And.;
				SF2->F2_SERIE == (cAliasSD2)->D2_SERIE .And.;
				SF2->F2_DOC == (cAliasSD2)->D2_DOC
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica a natureza da operacao                                         ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				dbSelectArea("SF4")
				dbSetOrder(1)
				MsSeek(xFilial("SF4")+(cAliasSD2)->D2_TES)
				If Empty(cNatOper)
					SFF->(dbSetOrder(1))
					SFF->(MsSeek(xFilial("SFF")+SD2->D2_CFOP))
					cNatOper := SFF->FF_DESCRI //SF4->F4_TEXTO
				EndIf
				cCSTPis	:= SF4->F4_CSTPIS
				cCSTCOF	:= SF4->F4_CSTCOF
				cCSTIPI := SF4->F4_CSTIPI
				cCodForm := SF4->F4_FORMULA
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica a fórmula                                         ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				dbSelectArea("SM4")
				dbSetOrder(1)
				MsSeek(xFilial("SM4")+cCodForm)
				cMensFis := &(SM4->M4_FORMULA)
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica as notas vinculadas                                            ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If !Empty((cAliasSD2)->D2_NFORI)
					If (cAliasSD2)->D2_TIPO $ "241"
						dbSelectArea("SD1")
						dbSetOrder(2)
						If MsSeek(xFilial("SD1")+(cAliasSD2)->D2_CODPROD+(cAliasSD2)->D2_NFORI+(cAliasSD2)->D2_SERIORI+(cAliasSD2)->D2_PESSOA+(cAliasSD2)->D2_ITEMORI)
							dbSelectArea("SF1")
							dbSetOrder(1)
							MsSeek(xFilial("SF1")+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_PESSOA+SD1->D1_TIPO)//2203 - IMPACTO
							If SD1->D1_TIPO $ "24"
								dbSelectArea("SA1")
								dbSetOrder(1)
								MsSeek(xFilial("SA1")+SD1->D1_PESSOA)
	
							EndIf
							
							If SF1->F1_ESPECIE <> "NFP"
								If cChave <> DTOS(SD1->D1_EMISSAO)+SD1->D1_SERIE+SD1->D1_DOC+IIF(SD1->D1_TIPO $ "24",IIF(SF1->F1_FORMUL=="1",cFilCnpj,SA1->A1_CGC),IIF(SF1->F1_FORMUL=="1",cFilCnpj,SA1->A1_CGC))+SF1->F1_EST+SF1->F1_ESPECIE+SF1->F1_CHVNFE
										aadd(aNfVinc,{SD1->D1_EMISSAO,SD1->D1_SERIE,SD1->D1_DOC,IIF(SD1->D1_TIPO $ "24",IIF(SF1->F1_FORMUL=="1",cFilCnpj,SA1->A1_CGC),IIF(SF1->F1_FORMUL=="1",cFilCnpj,SA1->A1_CGC)),SF1->F1_EST,SF1->F1_ESPECIE,SF1->F1_CHVNFE})//SF1->F1_ESPECIE
										cChave := DTOS(SD1->D1_EMISSAO)+SD1->D1_SERIE+SD1->D1_DOC+IIF(SD1->D1_TIPO $ "24",IIF(SF1->F1_FORMUL=="1",cFilCnpj,SA1->A1_CGC),IIF(SF1->F1_FORMUL=="1",cFilCnpj,SA1->A1_CGC))+SF1->F1_EST+SF1->F1_ESPECIE+SF1->F1_CHVNFE
								EndIf	
							cItemOr:=(cAliasSD2)->D2_ITEM
							EndIf
							
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Obtem os dados de nota fiscal de produtor rural referenciada                                  ³
							//³Temos duas situacoes:                                                                         ³
							//³A NF de saída é uma devolucao (Entrada), onde a NF original pode ser ou nao uma devolução.              ³
							//³1) Quando a NF original for uma devolucao, devemos utilizar o remetente do documento fiscal,  ³
							//³    podendo ser o sigamat.emp no caso de formulario proprio ou o proprio SA1 no caso de nf de ³
							//³    entrada com formulario proprio igual a NAO.                                               ³
							//³2) Quando a NF original NAO for uma devolucao, neste caso tambem pode variar conforme o       ³
							//³    formulario proprio igual a SIM ou NAO. No caso do NAO, os dados a serem obtidos retornara ³
							//³    da tabela SA2.                                                                            ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							//O Array retorna a mesma coisa em ambos os casos, entretanto a regra foi mantida para esclarecer o conceito
							If AllTrim(SF1->F1_ESPECIE)=="NFP"
								//para nota de entrada tipo devolucao o emitente eh o cliente ou o sigamat no caso de formulario proprio=sim
								If SD1->D1_TIPO$"DB" //Fornecedor 2 - DEVOLUÇÃO 4 - Beneficiamento
									aadd(aNfVincRur,{SD1->D1_EMISSAO,SD1->D1_SERIE,SD1->D1_DOC,SF1->F1_ESPECIE,;
										IIF(SF1->F1_FORMUL=="1",SM0->M0_CGC,SA1->A1_CGC),; 
										IIF(SF1->F1_FORMUL=="1",SM0->M0_ESTENT,SA1->A1_EST),; 
										IIF(SF1->F1_FORMUL=="1",SM0->M0_INSC,SA1->A1_INSCR)})
								
								//para nota de entrada normal o emitente eh o fornecedor ou o sigamat no caso de formulario proprio=sim
								Else //Cliente
									aadd(aNfVincRur,{SD1->D1_EMISSAO,SD1->D1_SERIE,SD1->D1_DOC,SF1->F1_ESPECIE,;
										IIF(SF1->F1_FORMUL=="1",SM0->M0_CGC,SA1->A1_CGC),; 
										IIF(SF1->F1_FORMUL=="1",SM0->M0_ESTENT,SA1->A1_EST),; 
										IIF(SF1->F1_FORMUL=="1",SM0->M0_INSC,SA1->A1_INSCR)})
								EndIf
							Endif

							ChkDestaca(@nDestaca, cTipo)
						EndIf
					Else
						aOldReg  := SD2->(GetArea())
						aOldReg2 := SF2->(GetArea())
						dbSelectArea("SD2")
						dbSetOrder(2)
						If MsSeek(xFilial("SD2")+(cAliasSD2)->D2_CODPROD+(cAliasSD2)->D2_NFORI+(cAliasSD2)->D2_SERIORI+(cAliasSD2)->D2_PESSOA+(cAliasSD2)->D2_ITEMORI)
							dbSelectArea("SF2")
							dbSetOrder(1)
							MsSeek(xFilial("SF2")+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_PESSOA)
							If !SD2->D2_TIPO $ "24"
								dbSelectArea("SA1")
								dbSetOrder(1)
								MsSeek(xFilial("SA1")+SD2->D2_PESSOA)
							EndIf
							
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Obtem os dados de nota fiscal de produtor rural referenciada                                  ³
							//³A NF de saída NAO EH uma devolucao, portanto eh uma nota de saida complementar. Para este tipo³
							//³ de nota, o emitente eh sempre o sigamat.emp                                                  ³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							If AllTrim(SF2->F2_ESPECIE)=="NFP"
								//para nota de saida normal o emitente eh o sigamat
								aadd(aNfVincRur,{SD2->D2_EMISSAO,SD2->D2_SERIE,SD2->D2_DOC,SF2->F2_ESPECIE,;
									SM0->M0_CGC,SM0->M0_ESTENT,SM0->M0_INSC})
							Endif
						
							If SF1->F1_ESPECIE <> "NFP" .And. cChave <> Dtos(SF2->F2_EMISSAO)+SD2->D2_SERIE+SD2->D2_DOC+cFilCnpj+cFilEst+SF2->F2_ESPECIE+SF2->F2_CHVNFE							
								aadd(aNfVinc,{SF2->F2_EMISSAO,SD2->D2_SERIE,SD2->D2_DOC,cFilCnpj,cFilEst,SF2->F2_ESPECIE,SF2->F2_CHVNFE})//SF2->F2_ESPECIE                         
								cChave := Dtos(SF2->F2_EMISSAO)+SD2->D2_SERIE+SD2->D2_DOC+cFilCnpj+cFilEst+SF2->F2_ESPECIE+SF2->F2_CHVNFE							
							EndIf
							
							//-------------------------------------------------------------------------
							// Se for nota complementar, verifica se a nota de origem é uma devolução
							// Neste caso, é necessário verificar se o destinatário não é simples nac.
							// pois, se não for, a nota deve ser emitida com os impostos destacados
							//-------------------------------------------------------------------------
							ChkDestaca(@nDestaca, cTipo) 
						EndIf
						RestArea(aOldReg)
						RestArea(aOldReg2)
					EndIf
				ElseIf !Empty((cAliasSD2)->D2_ORINFE)
					aadd(aNfVinc,{,,, Replicate("1", 14),,, (cAliasSD2)->D2_ORINFE})//SF1->F1_ESPECIE
				Else
					ChkDestaca(@nDestaca, cTipo)
				EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Obtem os dados do produto                                               ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				dbSelectArea("SB1")
				dbSetOrder(1)
				MsSeek(xFilial("SB1")+(cAliasSD2)->D2_CODPROD)
				
				dbSelectArea("SA2")
				dbSetOrder(1)

				If !Empty(SF2->F2_ENDALT) .And. MsSeek(xFilial("SA2")+&(cBusca))
					cMensAux := PrepMsgAdi("Endereço de Entrega", nTamMsg)
					cMensAux += PrepMsgAdi(SA2->A2_END, nTamMsg)
					cMensAux += PrepMsgAdi(AllTrim(SA2->A2_BAIRRO) + " CEP: " + SA2->A2_CEP + " / " + ;
												AllTrim(SA2->A2_MUN) + "-" + SA2->A2_EST, nTamMsg)
					cMensAux += Space(nTamMsg)
					If !AllTrim(cMensAux) $ cMensCli
						cMensCli += cMensAux
					EndIf
					cMensAux := ""
				EndIf
				
				If !Empty(SF2->F2_MENNOTA)
					cMensAux := PrepMsgAdi(AllTrim(SF2->F2_MENNOTA), nTamMsg, .T.)
					If !AllTrim(cMensAux) $ cMensCli
						cMensCli += cMensAux
					EndIf
					cMensAux := ""
				EndIf

				If !Empty(SF2->F2_MENPAD1)
					cMensAux := PrepMsgAdi(AllTrim(Formula(SF2->F2_MENPAD1)), nTamMsg)
					If !AllTrim(cMensAux) $ cMensCli
						cMensCli += cMensAux
					EndIf    
					cMensAux := ""
				EndIf

				If !Empty(SF2->F2_MENPAD2)
					cMensAux := PrepMsgAdi(AllTrim(Formula(SF2->F2_MENPAD2)), nTamMsg)
					If !AllTrim(cMensAux) $ cMensCli
						cMensCli += cMensAux
					EndIf
					cMensAux := ""
				EndIf

				If !Empty(SF2->F2_MENPAD3)
					cMensAux := PrepMsgAdi(AllTrim(Formula(SF2->F2_MENPAD3)), nTamMsg)
					If !AllTrim(cMensAux) $ cMensCli
						cMensCli += cMensAux
					EndIf
					cMensAux := ""
				EndIf
							
				If !Empty(SF2->F2_MENPAD4)
					cMensAux := PrepMsgAdi(AllTrim(Formula(SF2->F2_MENPAD4)), nTamMsg)
					If !AllTrim(cMensAux) $ cMensCli
						cMensCli += cMensAux
					EndIf
					cMensAux := ""
				EndIf
							
				If !Empty(SF2->F2_MENPAD5)
					cMensAux := PrepMsgAdi(AllTrim(Formula(SF2->F2_MENPAD5)), nTamMsg)
					If !AllTrim(cMensAux) $ cMensCli
						cMensCli += cMensAux
					EndIf
					cMensAux := ""
				EndIf
				
				//Pedido do cliente
				IF !Empty(Alltrim(SF2->F2_PEDCLI)) .And. !Alltrim(SF2->F2_PEDCLI) $ cMensCli
					cMensPed := PrepMsgAdi(AllTrim(" PEDIDO DO CLIENTE: "+AllTrim(SF2->F2_PEDCLI)), nTamMsg)
					If !(cMensPed $ cMensCli)
						cMensCli += cMensPed
					EndIf
				EndIf
				
				If SF2->F2_TPFRETE=="1"
					cModFrete := "0"
				ElseIf SF2->F2_TPFRETE=="2"
				 	cModFrete := "1"
				ElseIf SF2->F2_TPFRETE=="3"
				 	cModFrete := "2"
				ElseIf SF2->F2_TPFRETE=="4"
				 	cModFrete := "9"
			 	Else
			 		cModFrete := "0"
				EndIf 
				
				//Indicador de presença do comprador no estabelecimento comercial no momento da operação - VERSÃO 3.10
				If Val(SF2->F2_INDPRES) > 0
					 cIndPres := SF2->F2_INDPRES
				EndIf
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica se municipio de prestação foi informado no pedido ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If SC5->(FieldPos("C5_MUNPRES")) > 0 .And. !Empty(SC5->C5_MUNPRES)
					cMunPres  := SC5->C5_MUNPRES
				ElseIf Empty(aDest[09]) .Or. Empty(aDest[07])
					If GetRemoteType() != -1
						SmHelp(2, "invalidAddressForNFe", "Para envio de nota, o endereço da pessoa deve estar preenchido corretamente", "Preencha o endereço no cadastro da pessoa " + SF2->F2_PESSOA)
						Return nil
					Else
						SMTHROW TYPE "INVALIDREQUEST" ERROR "Para envio de nota, o endereço da pessoa deve estar preenchido corretamente. Preencha o endereço no cadastro da pessoa " + SF2->F2_PESSOA
					EndIf
				Else
					cMunPres := ConvType(aUF[aScan(aUF,{|x| x[1] == aDest[09]})][02]+aDest[07])
				EndIf
				
				//Valida o campo de Município Prestador para Notas de Serviço de Brasília.
				If cFilCodMun == "5300108" .And. cTipo == "1"
					If SF2->(FieldPos("F2_MUNPRES")) > 0 .And. !Empty(SF2->F2_MUNPRES)
						cMunPresB  := SF2->F2_MUNPRES
					Else
						cMunPresB := ConvType(aUF[aScan(aUF,{|x| x[1] == aDest[09]})][02]+aDest[07])
					EndIf
				EndIf
				  
				If Empty(aPedido)
					aPedido := {"",Space(Len(SC6->C6_NUM)),""}
				EndIf
	            cOrigem:= IIF(!Empty((cAliasSD2)->D2_CLASFIS),SubStr((cAliasSD2)->D2_CLASFIS,1,1),'0')
	            cCSTrib:= IIF(!Empty((cAliasSD2)->D2_CLASFIS),SubStr((cAliasSD2)->D2_CLASFIS,2,2),'50')

				//------------------------------------------------------------------------------
	            //				 Tratamento da Clausula Décima do Ajuste SINIEF 19/2012
	            //------------------------------------------------------------------------------
	            // Caso o produto seja importado ou importado adquirido nacional, o cliente
	            // deve informar o valor da importação. Caso seja de produção própria com conteúdo importado
	            // deve-se informar o número da FCI, o valor da parcela importada, e o percentual de conteúdo importado 
	            //------------------------------------------------------------------------------
	            cInfAdic := ""
	            cFCI := ""
				If	!Empty((cAliasSD2)->D2_FCICOD) ;
					//
					cFCI := Alltrim(ConvType(Alltrim((cAliasSD2)->D2_FCICOD), 50))
					If cOrigem $ "12358" .And. lImprFCI
						cInfAdic := "Resolucao do Senado Federal nº 13/12, "
						cInfAdic += " Número FCI: " + cFCI
						If lImpCI
							If cOrigem == "5"
								cInfAdic += ", Conteudo de Importacao: 0%"
							ElseIf cOrigem == "3"
								cInfAdic += ", Conteudo de Importacao: 50%"
							ElseIf cOrigem == "8"
								cInfAdic += ", Conteudo de Importacao: 100%"
							EndIf
						EndIf
					EndIf
					If !Empty(SB1->B1_CODPRF)
						cInfAdic += "REF: " + AllTrim(SB1->B1_CODPRF)
					EndIf
				EndIf

				cExNCM := Val(SB1->B1_EX_NCM)
				If cExNCM <= 0
					cExNCM := ""
				ElseIf cExNCM < 100
					cExNCM := PadL(cExNCM, 2, "0")
				Else
					cExNCM := PadL(cExNCM, 3, "0")
				EndIf
				
				If cParPrUn == "S"
					cPrUnitNf := (cAliasSD2)->(D2_TOTAL/Round(D2_QUANT, 4))
				Else
					cPrUnitNf := (cAliasSD2)->(D2_PRCUNI)
				EndIf
				
				aNewProd :=	{Len(aProd)+1,;
								(cAliasSD2)->D2_CODPROD,;
								AllTrim(SB1->B1_CODBAR),;
								AllTrim(Iif(Empty(SD2->D2_DESCRI),SB1->B1_DESCRI,SD2->D2_DESCRI)),;
								SB1->B1_NCM,;
								cExNCM,;      
								(cAliasSD2)->D2_CFOP,;
								SD2->D2_CODUM,;
								IIF(SF2->F2_TIPO=="3",1,(cAliasSD2)->D2_QUANT),;
								IIF(!(cAliasSD2)->D2_TIPO$"IP/6/7",(cAliasSD2)->D2_TOTAL,0),;
								SD2->D2_CODUM,;
								IIF(SF2->F2_TIPO=="3",1,(cAliasSD2)->D2_QUANT),;
								SD2->D2_FRETE,;
								(cAliasSD2)->D2_SEGURO,;
								(cAliasSD2)->D2_VALDESC,; //15
								IIF(!(cAliasSD2)->D2_TIPO$"IP/6/7",cPrUnitNf,0),;
								IIF( SB1->(FieldPos("B1_CODSIMP"))>0,SB1->B1_CODSIMP,""),; //Código ANP
								"",;//CODIF
								IIF(ALLTRIM((cAliasSD2)->D2_LOTE) != "",(cAliasSD2)->D2_LOTE,""),;//Informa o Lote do Produto                                
								IIF(!(Empty((cAliasSD2)->D2_DTVALID)),DtoS((cAliasSD2)->D2_DTVALID),"" ),; //Informa a Data de Validade do Lote
								IIF(!(Empty((cAliasSD2)->D2_DTFABRI)),DtoS((cAliasSD2)->D2_DTFABRI),"" ),; //Data de Fabricação do Produto
								0,;//Preço Máximo do Consumidor
								DescAux(cTipoDesc, cInfAdic, "SF1", (cAliasSD2)->D2_NFORI, (cAliasSD2)->D2_SERIORI, SF2->F2_PESSOA, SF2->F2_TIPO),; // 23 - Descrição auxiliar
								SD2->D2_DESPESA + SD2->D2_OUTDESP,;// outras despesas
								SD2->D2_CSOSN,;  // Código para icms simples nacional
								SD2->D2_BASICSN,;// base de calculo do icms simples nacional
								SD2->D2_VALICSN,;// val de calculo do icms simples nacional
								IIF(SF4->F4_AGREG='N' .Or. (SF4->F4_ISS='1' .And. SF4->F4_ICM='2'),"2","1"),;//,;// Tipo de agregação de valor ao total do documento
								SD2->D2_PEDCLI,;// Pedido de Compra do cliente
								SD2->D2_ITPEDCL,;// Item do pedido de compra do cliente
								SD2->D2_LOCAL,;
								SF4->F4_ART274,;
								cOrigem,; //33 - Origem do Produto na nota
								SB1->B1_TIPO,; //34 - Tipo do produto
								SB1->B1_CODISS; // 35 - Código de Serviço (NBS)
								}
				//Lei da transparência
				aAdd(aNewProd, SD2->D2_VALBRUT)
				aAdd(aNewProd, SF4->F4_CONSUMO != "2") //37 - Determina se é material para consumidor final
				
				//Só deve imprimir informações de tributos aproximados
				//Se a nota for do tipo normal, ou seja, Venda
				aNewProd[37] := (aNewProd[37] .And. SD2->D2_TIPO $ "1|6")
				
				If aNewProd[37]
					aAdd(aNewProd, SmAliqImp(aNewProd[5], aNewProd[6], aNewProd[33], aNewProd[34], aNewProd[35], aNewProd[36], @nValTrib, @nValEst, @nValMun, @aAliq[1], @aAliq[2], @aAliq[3])) //38 - Alíquota dos tributos
					aAdd(aNewProd, nValTrib) //39 - Valor de total tributado
	
					If (nValTrib + nValEst + nValMun) > 0
						aTotal[3] += aNewProd[39]
						aTotal[4] += nValEst
						aTotal[5] += nValMun
					EndIf
				Else
					aAdd(aNewProd, 0) //38 - Alíquota dos tributos
					aAdd(aNewProd, 0) //39 - Valor de total tributado
				EndIf

				aAdd(aNewProd, cFCI) //40
				aAdd(aNewProd, SD2->D2_DRAWEX) //41
				aAdd(aNewProd, cTribMun) //42
				aadd(aNewProd, SB1->B1_CEST) //43 - CEST - utilizado apenas para notas com ICMSST
				
				If EMPTY(SD2->D2_REFNFE) .and. Alltrim(SD2->D2_CFOP) $ "7501|3503" .and.;
						LEN(aNota) >= 9
					aadd(aNewProd, aNota[9]) //44 - chNFe - Apenas CFOP 7501 ou 3503
				Else
					aadd(aNewProd, SD2->D2_REFNFE) //44 - chNFe - Apenas CFOP 7501 ou 3503
				EndIf
				aadd(aNewProd, SD2->D2_NRE) //45 - NRE - Apenas CFOP 7501 ou 3503
				aadd(aNewProd, SD2->D2_QUANEXP) //46 - qExport - Apenas CFOP 7501 ou 3503
				aadd(aNewProd, SD2->D2_PICM) //47 - Aliquota de ICMS
				aadd(aNewProd, IIF(EMPTY(SD2->D2_RECOPI), SF2->F2_RECOPI, SD2->D2_RECOPI)) //48 - RECOPI
				aAdd(aProd, aNewProd)

				If !Empty(SD2->D2_LOTE) .And. SF2->F2_TIPO $ "3|6|7"
					aadd(aMed,{SD2->D2_LOTE,1            ,SD2->D2_DTFABRI,SD2->D2_DTVALID,SD2->D2_PRCUNI})
				ElseIf !Empty(SD2->D2_LOTE)
					aadd(aMed,{SD2->D2_LOTE,SD2->D2_QUANT,SD2->D2_DTFABRI,SD2->D2_DTVALID,SD2->D2_PRCUNI})
				EndIf
				aadd(aCST,{IIF(!Empty((cAliasSD2)->D2_CLASFIS),SubStr((cAliasSD2)->D2_CLASFIS,2,2),'50'),;
					           IIF(!Empty((cAliasSD2)->D2_CLASFIS),SubStr((cAliasSD2)->D2_CLASFIS,1,1),'0')})
				
				aValIcmSt := FRetIcmST(SD2->D2_CODPROD, SF2->F2_ESTORI, "S", cOptSimpl, SF2->F2_TIPO, SF2->F2_EST, ;
								SmGetGrpTES(SF2->F2_TIPO, "SD2",SD2->D2_TES, SD2->D2_PESSOA, ;
								SD2->D2_NFORI, SD2->D2_SERIORI, SD2->D2_ITEMORI, SD2->D2_CODPROD))
				
				cTes := SD2->D2_TES
				cAreaSD2 := GetArea()
				DbSelectArea("SF4")
				DBSetOrder(1)
				DbSeek(xFilial("SF4")+cTes)
				cCodIncSol := F4_INCSOL
				cCalcIcm   := F4_ICM
				nPredTes   := F4_BASEICM
				cModBCST   := F4_MODBCST
				RestArea(cAreaSD2)
				
				If !(cCodIncSol $ "3|4") .And. (aValIcmSt[1] > 0 .or. (cAliasSD2)->D2_ICMSRET > 0)

					nAlqIcmSt := Val(FAlqIcmSt(SF2->F2_EST))
					DbSelectArea("CD2")
					DbSetOrder(2)					
					If MsSeek(xFilial("CD2")+"S"+SF2->F2_SERIE+SF2->F2_DOC+cClieFor+"  "+PADR(SD2->D2_ITEM,4)+SD2->D2_CODPROD+"SOL")
						nPRedBsSt := 100 - CD2->CD2_PREDBC
					EndIf					
					nAliICMSST := AliqICMSST(cAliasSD2,SF2->F2_TIPO,SF2->F2_PESSOA,(cAliasSD2)->D2_CODPROD,(cAliasSD2)->D2_TOTAL,(cAliasSD2)->D2_DESCZF,(cAliasSD2)->D2_ICMSRET,(cAliasSD2)->D2_VALICM,(cAliasSD2)->D2_BRICMS,(cAliasSD2)->D2_TES ;
											, SD2->D2_NFORI, SD2->D2_SERIORI, SD2->D2_ITEMORI) 
					aadd(aICMSST,{Left((cAliasSD2)->D2_CLASFIS, 1),;//Origem do produto. 0 = Nacional, 1 = Estrageiro(Imp. Direta), 2 = Estrangeiro (Adquirido mercado interno) 
						SubStr((cAliasSD2)->D2_CLASFIS,2,2),;// Classificação fiscal
						cModBCST,;//Modalidade da base de cálculo
						nPRedBsSt,;//aValIcmSt[1],;// Percentual do ICMS ST
						(cAliasSD2)->D2_BRICMS,;// Base ICMS ST
						nAliICMSST,;//(cAliasSD2)->D2_PICM,;//Percentual do ICMS
						(cAliasSD2)->D2_ICMSRET,;//Valor do ICMS ST
						IIF((aValIcmSt[3]-100)==0,aValIcmSt[3],aValIcmSt[3]-100),;//Valor MVA                      18
						(cAliasSD2)->D2_QUANT,;//Quantidade de Produtos
						aValIcmSt[2]})//Valor da Pauta
				Else
					aadd(aICMSST,{})
						
				EndIf
				If (cAliasSD2)->D2_VALICM > 0 .Or. (cAliasSD2)->D2_BSICMDS > 0
					nPRedBC := IIF(nPredTes >= 100, 0, 100 - nPredTes)
					aadd(aICMS,{SB1->B1_ORIGEM,;//1 Origem do produto. 0 = Nacional, 1 = Estrageiro(Imp. Direta), 2 = Estrangeiro (Adquirido mercado interno) 
						SubStr((cAliasSD2)->D2_CLASFIS,2,2),;//2 Classificação fiscal
						"3",;//3 Modalidade da base de cálculo
						Iif(nPRedBC>0, nPRedBC, 0),;//4 aValIcmSt[1],;// Percentual do ICMS ST
						Iif(lSimples .And. Empty(nDestaca) .And. SF4->F4_CSOSN != "900",0,IIF((cAliasSD2)->D2_TIPO == "6", ((cAliasSD2)->D2_VALICM/(cAliasSD2)->D2_PICM) * 100,(cAliasSD2)->D2_BASEICM)),;//5 Base ICMS
						Iif(lSimples .And. Empty(nDestaca) .And. SF4->F4_CSOSN != "900",0,(cAliasSD2)->D2_PICM),;//6 Percentual do ICMS
						Iif(lSimples .And. Empty(nDestaca) .And. !(SF4->F4_CSOSN $ "102|103|202|300|400|500|900"),0,(cAliasSD2)->D2_VALICM);//7 Valor do ICMS
						,;//8
						,(cAliasSD2)->D2_QUANT ;//9 Quantidade de Produtos
						,aValIcmSt[2] ; //10 Valor da Pauta
						,SF4->F4_MOTICMS ; //11
						,SF4->F4_PICMDIF ; //12
						,(cAliasSD2)->D2_BSICMDS ; //13 Base ICMS UF destino
						,(cAliasSD2)->D2_PICMDES ; //14 Aliq. ICMS UF destino
						,(cAliasSD2)->D2_PERFCP ;//15 Percentual de ICMS referente ao FCP (Destino)
						,(cAliasSD2)->D2_VICMDES ;//16 Valor ICMS UF destino
						,SF4->F4_ICMSDIF ; //17 Tipo de diferimento (1 - Diferido, 2 - Não diferido, 3 - Diferimento de Redução, 4 - Diferimento Incentivo)
						,SF4->F4_COMPL ; //18 Indica se Calcula ICMS DIFAL.
						})  
				Else
					aadd(aICMS,{})				
	
				EndIf
				             
				aadd(aIPI,{Alltrim(SB1->B1_SELOEN),; 
						Alltrim(SB1->B1_CLASSE),;
						GetQTDSelo(Alltrim(SB1->B1_SELOEN), Alltrim(SB1->B1_CLASSE)),;
						IIF(EMPTY(SB1->B1_GRPCST),SF4->F4_GRPCST,SB1->B1_GRPCST),;
						cCSTIPI,;// Classificação fiscal
						(cAliasSD2)->D2_BASEIPI,;//Base de calculo do IPI
						(cAliasSD2)->D2_QUANT,;//Quantidade de Produtos   
						(cAliasSD2)->D2_VALIPI,;//Valor de pauta
						(cAliasSD2)->D2_IPI,;//Aliquota de IPI
						(cAliasSD2)->D2_VALIPI,;//Valor IPI
						3,;//Modalidade da base de cálculo
						0})//Percentual de reducao
						

				If (cAliasSD2)->D2_VALPIS > 0  
				
					aadd(aPIS,{cCSTPIS,;// Classificação fiscal
						(cAliasSD2)->D2_BASEPIS,;//Base de calculo do PIS
						(cAliasSD2)->D2_ALIQPIS,;//Aliquota de PIS
						(cAliasSD2)->D2_VALPIS,;//Valor PIS
						(cAliasSD2)->D2_QUANT,;//Quantidade de Produtos ,
						0})//Pauta

					// se houver retencao do PIS
					If SF4->F4_RETPIS == "1"

						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Analisa os impostos de retencao                                         ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
						If SD2->(FieldPos("D2_VALPIS")) <> 0 .And. SD2->D2_VALPIS > 0
							nPos := aScan(aRetido,{|x| x[1] == "PIS" } )
							If nPos > 0
								aRetido[nPos,2] += SD2->D2_BASEPIS
								aRetido[nPos,3] += SD2->D2_VALPIS
							Else
								aadd(aRetido,{"PIS",SD2->D2_BASEPIS,SD2->D2_VALPIS})
							EndIf
						EndIf

					EndIf
				Else
					aadd(aPIS,{cCSTPIS, 0, 0, 0, 0, 0})
						
				EndIf                                   
				
				If (cAliasSD2)->D2_VALCOF > 0 
					aadd(aCOFINS,{cCSTCOF,;// Classificação fiscal
								(cAliasSD2)->D2_BASECOF,;//Base de cálculo do Cofins	
								(cAliasSD2)->D2_ALIQCOF,;//Aliquota de Cofins
								(cAliasSD2)->D2_VALCOF,;//Valor de Cofins
								(cAliasSD2)->D2_QUANT,;//Quantidade de Produtos
								0})//Valor de Cofins

					// se houver retencao do cofins
					If SF4->F4_RETCOF == "1"

						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Analisa os impostos de retencao                                         ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			
						nPos := aScan(aRetido,{|x| x[1] == "COFINS" } )
						If nPos > 0
							aRetido[nPos,2] += SD2->D2_BASECOF
							aRetido[nPos,3] += SD2->D2_VALCOF
						Else
							Aadd(aRetido,{"COFINS",SD2->D2_BASECOF,SD2->D2_VALCOF})
						EndIf

					EndIf

				Else
					aadd(aCofins,{cCSTCOF, 0, 0, 0, 0, 0})
				EndIf

				If SD2->(FieldPos("D2_VALCSLL"))<>0 .and. SD2->D2_VALCSLL>0 .And. SF4->F4_RETCSL == "1"
					nPos := aScan(aRetido,{|x| x[1] == "CSLL" } )
					If nPos > 0
					aRetido[nPos,2] += SD2->D2_BASECSL
						If GetMV("MV_ALIQRED") .AND. !EMPTY(Posicione("SB1",1,SD2->D2_CODPROD,"B1_REDCSLL"))
							aRetido[nPos,3] += ROUND((SD2->D2_BASECSL * Posicione("SB1",1,;
									SD2->D2_CODPROD,"B1_REDCSLL") / 100),2)
						Else
							aRetido[nPos,3] += SD2->D2_VALCSLL
						EndIf
					Else
						If GetMV("MV_ALIQRED") .AND. !EMPTY(Posicione("SB1",1,SD2->D2_CODPROD,"B1_REDCSLL"))
							aadd(aRetido,{"CSLL",SD2->D2_BASECSL,ROUND((SD2->D2_BASECSL * Posicione("SB1",1,;
									SD2->D2_CODPROD,"B1_REDCSLL") / 100),2)})
						Else
							aadd(aRetido,{"CSLL",SD2->D2_BASECSL,SD2->D2_VALCSLL})
						EndIf
					EndIf
				EndIf
				
				If SD2->(FieldPos("D2_VALIRRF"))<>0 .and. SD2->D2_VALIRRF > 0 .And. SF4->F4_RETIRR == "1"
					nPos := aScan(aRetido,{|x| x[1] == "IRRF" } )
					If nPos > 0
						aRetido[nPos,2] += SD2->D2_BASEIRR
						If GetMV("MV_ALIQRED") .AND. !EMPTY(Posicione("SB1",1,SD2->D2_CODPROD,"B1_REDIRRF"))
							aRetido[nPos,3] += ROUND((SD2->D2_BASEIRR * Posicione("SB1",1,;
								SD2->D2_CODPROD,"B1_REDIRRF") / 100),2)
						Else
							aRetido[nPos,3] += SD2->D2_VALIRRF
						EndIf
					Else
						If GetMV("MV_ALIQRED") .AND. !EMPTY(Posicione("SB1",1,SD2->D2_CODPROD,"B1_REDIRRF"))
							aadd(aRetido,{"IRRF",SD2->D2_BASEIRR,ROUND((SD2->D2_BASECSL * Posicione("SB1",1,;
								SD2->D2_CODPROD,"B1_REDIRRF") / 100),2)})
						Else
							aadd(aRetido,{"IRRF",SD2->D2_BASEIRR,SD2->D2_VALIRRF})
						EndIf
					EndIf
				EndIf	

				If SD2->(FieldPos("D2_BASEINS")) <> 0 .And. SD2->D2_BASEINS > 0 .And.  SF4->F4_RETINS == "1"
					nPos := aScan(aRetido,{|x| x[1] == "INSS" } )
					If nPos > 0
						aRetido[nPos,2] += SD2->D2_BASEINS
						aRetido[nPos,3] += SD2->D2_VALINS
					Else
						aadd(aRetido,{"INSS", SD2->D2_BASEINS, SD2->D2_VALINS } )
					EndIf
				EndIf    
				If cCodIncSol=="1" .And. (cCalcIcm=="1" .OR. GETMV("MV_IESTICM"))
					dbSelectArea("SF2")
					dbSetOrder(1)
					MsSeek(xFilial("SF2")+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_PESSOA)
					If At (SF2->F2_EST, cMVSUBTRIB)>0
						nPosI	:=	At (SF2->F2_EST, cMVSUBTRIB)+2
						nPosF	:=	At ("/", SubStr (cMVSUBTRIB, nPosI))-1
						nPosF	:=	IIf(nPosF<=0,len(cMVSUBTRIB),nPosF)
						aAdd (aIEST, SubStr (cMVSUBTRIB, nPosI, nPosF))
					EndIf
			    Endif
				If (cAliasSD2)->D2_VALISS > 0     
				
					dbSelectArea("SF3")
					dbSetOrder(4)
					dbSeek(xFilial("SF3")+(cAliasSD2)->D2_PESSOA+PADR((cAliasSD2)->D2_DOC,LEN(SF3->F3_NFISCAL))+(cAliasSD2)->D2_SERIE+(cAliasSD2)->D2_CFOP)
					If SF3->F3_TIPO =="S"
						If SF3->F3_RECISS =="1"
							cSitTrib := "N"
						Elseif SF3->F3_RECISS =="2"
							cSitTrib:= "R"
						Elseif SF4->F4_LFISS =="2"
							cSitTrib:= "I"
						Else
							cSitTrib:= "N"
						Endif
					Endif
					
					IF SF4->F4_ISSST == "1" .or. Empty(SF4->F4_ISSST)
						cIndIss := "1" //1-Exigível;
					Else
						cIndIss := "2" //2-Não incidência
					EndIf
					
					If cFilCodMun == "5300108" .And. cTipo == "1"
						aadd(aISSQN,{(cAliasSD2)->D2_BASEISS,; 
									(cAliasSD2)->D2_ALIQISS,;
									(cAliasSD2)->D2_VALISS,;
									cMunPresB,;
									SB1->B1_CODISS,;//SF3->F3_CODISS
									cSitTrib,;
									0,;
									cIndIss,;
									nIssRet})
					Else
						aadd(aISSQN,{(cAliasSD2)->D2_BASEISS,; 
									(cAliasSD2)->D2_ALIQISS,;
									(cAliasSD2)->D2_VALISS,;
									ConvType(aUF[aScan(aUF,{|x| x[1] == aDest[09]})][02]+aDest[07]),;
									SB1->B1_CODISS,;//SF3->F3_CODISS
									cSitTrib,;
									0,;
									cIndIss,;
									0})	
					EndIf						
					
				Else
					aadd(aISSQN,{})
				
				EndIf
				
				aadd(aPISST,{})
				aadd(aCOFINSST,{})
				aTotal[01] += (cAliasSD2)->D2_DESPESA + (cAliasSD2)->D2_OUTDESP
				dbSelectArea(cAliasSD2)
				dbSkip()
		    EndDo

			If !(SF2->F2_TIPO $ "6") .Or. (Len(aICMSST) > 0 .And. Len(aICMSST[1]) > 6 .And. aICMSST[1,7] > 0) 
				aTotal[02] := SF2->F2_VALBRUT
			EndIf

			//Tratamento para Lei 12.741 - Destaque do total de impostos na nota
		    If (aTotal[3] + aTotal[4] + aTotal[5]) > 0 // 3 = Federal, 4 = Estadual, 5 = Municipal
		    	//É necessário formatar a mensagem concatenada com a função PrpMsgAdi, para que a tabulação
		    	//Esteja de acordo com o layout esperado da DANFe (retrato ou paisagem)
				cMensTrib += 'Valor Aproximado do(s) Tributo(s): '
				
				If aTotal[3] > 0
					//Percentual de Imposto na venda: R$ Valor Tributado / R$ Total da NFE => Aliquota Tributada %
					cPercTrib	:= transform(ConvType( ( aTotal[3] / aTotal[02] ) * 100, 15, 2 ), "@E 99.99%")
					cMensTrib += "R$: " + Alltrim(ApplyPict("D2_VALBRUT", "SD2", aTotal[3]));
								+" (" + cPercTrib + ") Federal"
				EndIf
				
				If aTotal[4] > 0
					//Percentual de Imposto na venda: R$ Valor Tributado / R$ Total da NFE => Aliquota Tributada %
					cPercTrib	:= transform(ConvType( ( aTotal[4] / aTotal[02] ) * 100, 15, 2 ), "@E 99.99%")
					If aTotal[3] > 0
						If aTotal[5] > 0
							cMensTrib += ", "
						Else
							cMensTrib += " e "
						EndIf
					EndIf
					cMensTrib += "R$: " + Alltrim(ApplyPict("D2_VALBRUT", "SD2", aTotal[4]));
								+" (" + cPercTrib + ") Estadual"
				EndIf
				
				If aTotal[5] > 0
					//Percentual de Imposto na venda: R$ Valor Tributado / R$ Total da NFE => Aliquota Tributada %
					cPercTrib	:= transform(ConvType( ( aTotal[5] / aTotal[02] ) * 100, 15, 2 ), "@E 99.99%")
					If (aTotal[3] + aTotal[4]) > 0
						cMensTrib += " e "
					EndIf
					cMensTrib += "R$: " + Alltrim(ApplyPict("D2_VALBRUT", "SD2", aTotal[5]));
								+" (" + cPercTrib + ") Municipal"
				EndIf

				cMensTrib += ". Fonte: IBPT. "
					 				
				
				cMensCli 	:= PrepMsgAdi(cMensTrib, nTamMsg) + cMensCli
			EndIf
			
			If !Empty(SF2->F2_REFCUP)
				cMensCli    := "* ICMS RECOLHIDO ATRAVÉS DO CUPOM SAT NRO.: " + AllTrim(SF2->F2_REFCUP) + " de " + DtoC(SF2->F2_REFEMIS) + " * " + cMensCli
			EndIf
			
			/*Os valores descritos no grupo de tributação do ICMS para a UF de destino, 
			visando facilitar o processo de controle realizado pelas equipes de fiscalização de mercadorias em trânsito.*/
			If SF2->F2_TIPO $ "1|6" .And. Empty(aDest[14]) .And. cFilEst != aDest[09] .And. VldANP(aNewProd[17])//Se é Consumidor Final
				For nItem:= 1 To Len(aProd)	
					If Len(aICMS) > 0 .And. !(lSimples)		        	        	
				       If Len(aICMS[nItem]) > 0 .And. aICMS[nItem][18] == "1" 
					      	nValFCP += aICMS[nItem][13]*(aICMS[nItem][15]/100)
					      	nValICMDes += ValICMDes(aICMS[nItem])
							nValICMRem += ValICMRem(aICMS[nItem])						
						EndIf
			        					
		        	ElseIf lSimples .And. Empty(nDestaca) .And. ((Alltrim(aProd[nItem][25]) $ "102|103|202|300|400|500|900") .Or. SF2->F2_TIPO == "6")	        	
				        If Len(aICMS[nItem]) > 0 .And. aICMS[nItem][18] == "1" 
					       nValFCP += aICMS[nItem][13]*(aICMS[nItem][15]/100)
					       nValICMDes += ValICMDes(aICMS[nItem])
							nValICMRem += ValICMRem(aICMS[nItem])
						EndIf	
		        	EndIf
	       	Next nItem 	
			EndIf
			If !Empty(nValICMDes) .Or. !Empty(nValICMRem) .Or. !Empty(nValFCP)
				cMensTrib:= ""
				cMensTrib += PrepMsgAdi("Valor do ICMS relativo ao Fundo de Combate à Pobreza (FCP) da UF de destino: " + ALLTRIM(Transform(nValFCP, "@ze 999,999,999.99")), nTamMsg) + " "
				cMensTrib += PrepMsgAdi("Valor do ICMS Interestadual para a UF de destino: R$" + ALLTRIM(Transform(nValICMDes, "@ze 999,999,999.99")), nTamMsg) + " " + CRLF
				cMensTrib += PrepMsgAdi("Valor de ICMS Interestadual para a UF de remetente: R$" + ALLTRIM(Transform(nValICMRem, "@ze 999,999,999.99")), nTamMsg) + " "
				cMensCli += cMensTrib	
			EndIf
			
		    If lQuery
		    	dbSelectArea(cAliasSD2)
		    	dbCloseArea()
		    	dbSelectArea("SD2")
		    EndIf
		EndIf
	EndIf
Else
	dbSelectArea("SF1")
	dbSetOrder(1)
	If MsSeek(xFilial("SF1")+cNota+cSerie+cClieFor)
	
		lImpArq := SF1->F1_IMPARQ
		
		
		aadd(aNota,SF1->F1_SERIE) //1
		aadd(aNota,IIF(Len(SF1->F1_DOC)==6,"000","")+SF1->F1_DOC) //2
		aadd(aNota,SF1->F1_EMISSAO) //3
		aadd(aNota,cTipo) //4
		aadd(aNota,SF1->F1_TIPO) //5
		aadd(aNota,SF1->F1_HREMIS) //6
		aadd(aNota,SF1->F1_DTENTR) //7
		aadd(aNota,SF1->F1_HRENTR + ":00") //8  
		aadd(aNota,SF1->F1_REFNFE) //9
		aadd(aNota,SF1->F1_UFREF) //10
		aadd(aNota,SF1->F1_AAMMREF) //11
		aadd(aNota,SF1->F1_CGCREF) //12
		aadd(aNota,SF1->F1_IEREF) //13
		aadd(aNota,SF1->F1_MODREF) //14
		aadd(aNota,SF1->F1_SERIERE) //15
		aadd(aNota,SF1->F1_NFREF) //16
		
		aVol := {SF1->F1_ESPVOL,;
				 SF1->F1_QTDVOL,;
				 SF1->F1_MARCA,;
				 SF1->F1_PESLIQ,;
				 SF1->F1_PESBRUT,;
				 SF1->F1_NUMVOL}
				 	    
	  	dbSelectArea("SE2")
		dbSetOrder(1)       
		Set SoftSeek On
		dbSeek(xFilial("SE2")+SF1->F1_DOC+Space(Len(SE2->E2_PARCELA))+"1"+SF1->F1_PESSOA+SF1->F1_SERIE,.T.)
		Set SoftSeek Off
		While SE1->(!Eof()) .And. xFilial("SE2") == SE2->E2_FILIAL .And. SE2->E2_NUM == SF1->F1_DOC 
				If !(SE2->E2_TIPO == "1" .And. SE2->E2_PESSOA == SF1->F1_PESSOA	.And. SE2->E2_SERIE == SF1->F1_SERIE)
					SE2->(dbSkip())
					Loop
				EndIf
					
				If SE2->E2_FILORIG == cFilAnt	
					If GetMv("MV_VENCREA",.F.,.F.)
						cE2Venc := SE2->E2_VENCREA
					Else
						cE2Venc :=SE2->E2_VENCTO
					EndIf		
					aadd(aDupl,{SE2->E2_NUM+SE2->E2_PARCELA,cE2Venc,SE2->E2_VALOR})
				EndIf
					
				SE2->(dbSkip())
		EndDo
	    
	    dbSelectArea("SA1")
		dbSetOrder(1)
		MsSeek(xFilial("SA1")+cClieFor)
		
		aadd(aDest,AllTrim(Alltrim(JustChars(SA1->A1_CGC,"0123456789"))))
		aadd(aDest,SA1->A1_NOME)
		aadd(aDest,FisGetEnd(SA1->A1_END)[1])
		If FisGetEnd(SA1->A1_END)[2] == round(FisGetEnd(SA1->A1_END)[2],0)
			aadd(aDest,ConvType(IIF(FisGetEnd(SA1->A1_END)[2]<>0,FisGetEnd(SA1->A1_END)[2],FisGetEnd(SA1->A1_END)[3]),7))
		Else
			aadd(aDest,ConvType(IIF(FisGetEnd(SA1->A1_END)[2]<>0,FisGetEnd(SA1->A1_END)[2],FisGetEnd(SA1->A1_END)[3]),7,1))
		EndIf
		aadd(aDest,FisGetEnd(SA1->A1_END)[4])
		aadd(aDest,SA1->A1_BAIRRO)
		If !Upper(SA1->A1_EST) == "EX"
			aadd(aDest,SA1->A1_COD_MUN)
			aadd(aDest,SA1->A1_MUN)
		Else
			lImpNF := .T.
			aadd(aDest,"99999")
			aadd(aDest,Iif(SubStr(SA1->A1_MUN,0,8) $ "EXTERIOR", SA1->A1_MUN, "EXTERIOR " + SA1->A1_MUN))
		EndIf
		aadd(aDest,Upper(SA1->A1_EST))
		aadd(aDest,SA1->A1_CEP)
		aadd(aDest,IIF(Empty(SA1->A1_PAIS),"1058",AllTrim(SA1->A1_PAIS)))
		aadd(aDest,"") //aadd(aDest,"BRASIL")//IIF(Empty(SA1->A1_PAIS),"BRASIL",Posicione("SYA",1,xFilial("SYA")+SA1->A1_PAIS,"YA_DESCR" )))
		aadd(aDest,SA1->A1_FONE)
		aadd(aDest,VldIE(SA1->A1_INSCR,IIF(SA1->(FIELDPOS("A1_CONTRIB"))>0,SA1->A1_CONTRIB<>"2",.T.)))
		aadd(aDest,SA1->A1_SUFRAMA)
		addMail(aDest)
		aadd(aDest,SA1->A1_INSCRM)
		aadd(aDest,SA1->A1_TIPO) 
		aadd(aDest,SA1->A1_PFISICA) //19- Identificação estrangeiro
		If !Upper(SA1->A1_EST) == "EX"                                                      				
			aadd(aDest,SA1->A1_INSCR)	
		Else
			aadd(aDest,"")							
		EndIf
		cOptSimpl:= SA1->A1_SIMPLES					
		dbSelectArea("SA1")
		dbSetOrder(1)
		dbSeek(xFilial("SA1")+SF1->F1_TRANSP)
		If SA1->(!Eof())
			aTransp := {Alltrim(JustChars(SA1->A1_CGC,"0123456789")),;
						SA1->A1_NOME,;
						JustChars(SA1->A1_INSCR,"0123456789"),;
						SA1->A1_END,;
						SA1->A1_MUN,;
						SA1->A1_EST,;
						SA1->A1_ENFE}
		EndIf                   
							
		dbSelectArea("SD1")
		dbSetOrder(1)	
		MsSeek(xFilial("SD1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_PESSOA)
		cNatOper := Posicione("SF4", 1, SD1->D1_TES, "F4_TEXTO")

		SF4->(DBSetOrder(1))
		SF4->(MsSeek(xFilial("SF4")+(cAliasSD1)->D1_TES))
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Analisa os impostos de retencao                                         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		If SF1->(FieldPos("F1_VALPIS"))<>0 .And. SF1->F1_VALPIS>0 .And. SF4->F4_RETPIS == "1"
			aadd(aRetido,{"PIS",SF1->F1_BASEPIS,SF1->F1_VALPIS})
		EndIf
		If SF1->(FieldPos("F1_VALCOF"))<>0 .And. SF1->F1_VALCOF>0 .And. SF4->F4_RETCOF == "1"
			aadd(aRetido,{"COFINS",SF1->F1_BASECOF,SF1->F1_VALCOF})
		EndIf
		If SF1->(FieldPos("F1_VALCSLL"))<>0 .And. SF1->F1_VALCSLL>0 .And. SF4->F4_RETCSL == "1"
			aadd(aRetido,{"CSLL",SF1->F1_BASECSL,SF1->F1_VALCSLL})
		EndIf
		If SF1->(FieldPos("F1_IRRF"))<>0 .And. SF1->F1_IRRF>0 .And. SF4->F4_RETIRR == "1"
			aadd(aRetido,{"IRRF",SF1->F1_BASEIRR,SF1->F1_IRRF})
		EndIf	
		If SF1->(FieldPos("F1_INSS"))<>0 .and. SF1->F1_INSS>0 .And. SF4->F4_RETINS == "1"
			aadd(aRetido,{"INSS",SF1->F1_BASEINS,SF1->F1_INSS})
		EndIf
				
		While !Eof() .And. xFilial("SD1") == (cAliasSD1)->D1_FILIAL .And.;
			SF1->F1_SERIE == (cAliasSD1)->D1_SERIE .And.;
			SF1->F1_DOC == (cAliasSD1)->D1_DOC .And.;
			SF1->F1_PESSOA == (cAliasSD1)->D1_PESSOA

			dbSelectArea("SF4")
			dbSetOrder(1)
			MsSeek(xFilial("SF4")+(cAliasSD1)->D1_TES)
			If Empty(cNatOper)
				SFF->(dbSetOrder(1))
				SFF->(MsSeek(xFilial("SFF")+SD1->D1_CFOP))
				cNatOper := SFF->FF_DESCRI
				//cNatOper := SF4->F4_DESCRI
			EndIf	
			If lImpArq
				cCSTPis	:= SD1->D1_CSTPIS
				cCSTCOF	:= SD1->D1_CSTCOF
				cCSTIPI := SD1->D1_CSTIPI
			Else
			cCSTPis	:= SF4->F4_CSTPIS
			cCSTCOF	:= SF4->F4_CSTCOF
			cCSTIPI := SF4->F4_CSTIPI			            
			lAjuste	:= SF4->F4_AJUSTE == "S" .And. Empty(SF4->F4_TEXTO) .And. Empty(SF4->F4_FORMULA) //Somente NFe de CIAP não apresenta aliquota  
				
			cCodForm := SF4->F4_FORMULA
				
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica a fórmula                                         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("SM4")
			dbSetOrder(1)
			MsSeek(xFilial("SM4")+cCodForm)			 
			cMensFis := &(SM4->M4_FORMULA)
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica as notas vinculadas                                            ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
			If !Empty((cAliasSD1)->D1_NFORI) 
				If !(cAliasSD1)->D1_TIPO $ "241"// Devolução - Beneficiamento - Normal
					aOldReg  := SD1->(GetArea())
					aOldReg2 := SF1->(GetArea())
					dbSelectArea("SD1")
					dbSetOrder(2)
					If MsSeek(xFilial("SD1")+(cAliasSD1)->D1_CODPROD+(cAliasSD1)->D1_NFORI+(cAliasSD1)->D1_SERIORI+(cAliasSD1)->D1_PESSOA+(cAliasSD1)->D1_ITEMORI)
						dbSelectArea("SF1")
						dbSetOrder(1)
						MsSeek(xFilial("SF1")+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_PESSOA)//2203 - IMPACTO
						If SD1->D1_TIPO $ "24"
							dbSelectArea("SA1")
							dbSetOrder(1)
							MsSeek(xFilial("SA1")+SD1->D1_PESSOA)
						Else
							dbSelectArea("SA1")
							dbSetOrder(1)
							MsSeek(xFilial("SA1")+SD1->D1_PESSOA)
						EndIf
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Obtem os dados de nota fiscal de produtor rural referenciada                                  ³
						//³Temos duas situacoes:                                                                         ³
						//³A NF de saída é uma devolucao, onde a NF original pode ser ou nao uma devolução.              ³
						//³1) Quando a NF original for uma devolucao, devemos utilizar o remetente do documento fiscal,  ³
						//³    podendo ser o sigamat.emp no caso de formulario proprio ou o proprio SA1 no caso de nf de ³
						//³    entrada com formulario proprio igual a NAO.                                               ³
						//³2) Quando a NF original NAO for uma devolucao, neste caso tambem pode variar conforme o       ³
						//³    formulario proprio igual a SIM ou NAO. No caso do NAO, os dados a serem obtidos retornara ³
						//³    da tabela SA2.                                                                            ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						//O Array retorna a mesma coisa em ambos os casos, entretanto a regra foi mantida para esclarecer o conceito
						If AllTrim(SF1->F1_ESPECIE)=="NFP" 
							//para nota de entrada tipo devolucao o emitente eh o cliente ou o sigamat no caso de formulario proprio=sim
							If SD1->D1_TIPO$"24" // O array de ambos os casos são identicos entretanto a estrutura foi preserve
								aadd(aNfVincRur,{SD1->D1_EMISSAO,SD1->D1_SERIE,SD1->D1_DOC,SF1->F1_ESPECIE,;
									IIF(SF1->F1_FORMUL=="1",SM0->M0_CGC,SA1->A1_CGC),; 
									IIF(SF1->F1_FORMUL=="1",SM0->M0_ESTENT,SA1->A1_EST),; 
									IIF(SF1->F1_FORMUL=="1",SM0->M0_INSC,SA1->A1_INSCR)})							
							//para nota de entrada normal o emitente eh o fornecedor ou o sigamat no caso de formulario proprio=sim
							Else
								aadd(aNfVincRur,{SD1->D1_EMISSAO,SD1->D1_SERIE,SD1->D1_DOC,SF1->F1_ESPECIE,;
									IIF(SF1->F1_FORMUL=="1",SM0->M0_CGC,SA1->A1_CGC),; 
									IIF(SF1->F1_FORMUL=="1",SM0->M0_ESTENT,SA1->A1_EST),; 
									IIF(SF1->F1_FORMUL=="1",SM0->M0_INSC,SA1->A1_INSCR)})
							EndIf
						Endif
						
						If SF1->F1_ESPECIE <> "NFP" .And. cChave <> DTOS(SD1->D1_EMISSAO)+SD1->D1_SERIE+SD1->D1_DOC+IIF(SD1->D1_TIPO $ "24",IIF(SF1->F1_FORMUL=="1",cFilCnpj,SA1->A1_CGC),IIF(SF1->F1_FORMUL=="1",cFilCnpj,SA1->A1_CGC))+SF1->F1_EST+SF1->F1_ESPECIE+SF1->F1_CHVNFE
							aadd(aNfVinc,{SD1->D1_EMISSAO,SD1->D1_SERIE,SD1->D1_DOC,IIF(SD1->D1_TIPO $ "24",IIF(SF1->F1_FORMUL=="1",cFilCnpj,SA1->A1_CGC),IIF(SF1->F1_FORMUL=="1",cFilCnpj,SA1->A1_CGC)),SF1->F1_EST,SF1->F1_ESPECIE,SF1->F1_CHVNFE})
								cChave := DTOS(SD1->D1_EMISSAO)+SD1->D1_SERIE+SD1->D1_DOC+IIF(SD1->D1_TIPO $ "24",IIF(SF1->F1_FORMUL=="1",cFilCnpj,SA1->A1_CGC),IIF(SF1->F1_FORMUL=="1",cFilCnpj,SA1->A1_CGC))+SF1->F1_EST+SF1->F1_ESPECIE+SF1->F1_CHVNFE
						EndIf
					    //cItemOr:=(cAliasSD1)->D1_ITEM
						
					EndIf
					RestArea(aOldReg)
					RestArea(aOldReg2)
				Else					
					dbSelectArea("SD2")
					dbSetOrder(2)
					If MsSeek(xFilial("SD2")+(cAliasSD1)->D1_CODPROD+(cAliasSD1)->D1_NFORI+(cAliasSD1)->D1_SERIORI+(cAliasSD1)->D1_PESSOA+(cAliasSD1)->D1_ITEMORI)
						dbSelectArea("SF2")
						dbSetOrder(1)
						MsSeek(xFilial("SF2")+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_PESSOA)//2203 - NÃO POSSUI TIPO
						If !SD2->D2_TIPO $ "24"
							dbSelectArea("SA1")
							dbSetOrder(1)
							MsSeek(xFilial("SA1")+SD2->D2_PESSOA)

						EndIf
						
							If SF1->F1_ESPECIE <> "NFP" .And. cChave <> DTOS(SD2->D2_EMISSAO)+SD2->D2_SERIE+SD2->D2_DOC+cFilCnpj+cFilEst+SF2->F2_ESPECIE+SF2->F2_CHVNFE						
								aadd(aNfVinc,{SD2->D2_EMISSAO,SD2->D2_SERIE,SD2->D2_DOC,cFilCnpj,cFilEst,SF2->F2_ESPECIE,SF2->F2_CHVNFE})//SF2->F2_ESPECIE
								cChave := DTOS(SD2->D2_EMISSAO)+SD2->D2_SERIE+SD2->D2_DOC+cFilCnpj+cFilEst+SF2->F2_ESPECIE+SF2->F2_CHVNFE
							EndIf
						EndIf
					
				
				EndIf
			Else
				ChkDestaca(@nDestaca, cTipo)
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Obtem os dados do produto                                               ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
			dbSelectArea("SB1")
			dbSetOrder(1)
			MsSeek(xFilial("SB1")+(cAliasSD1)->D1_CODPROD)
			
			If SF1->F1_TPFRETE=="1"
				cModFrete := "0"
				ElseIf SF1->F1_TPFRETE=="2"
				cModFrete := "1"
				ElseIf SF1->F1_TPFRETE=="3"
				cModFrete := "2"
				ElseIf SF1->F1_TPFRETE=="4"
				cModFrete := "9"
			Else
				cModFrete := "0" 			 	 	
			EndIf
				 						
			//cModFrete := IIF(SF2->F2_TPFRETE=="1","0","1")
			If !Empty(SF1->F1_MENNOTA)
				cMensAux := PrepMsgAdi(AllTrim(SF1->F1_MENNOTA), nTamMsg, .T.)
				If !AllTrim(cMensAux) $ cMensCli
					cMensCli += cMensAux
				EndIf
				cMensAux := ""
			EndIf

			cInfAdic := ""
			If!Empty((cAliasSD2)->D2_FCICOD)
				If !Empty(SB1->B1_CODPRF)
					cInfAdic += "REF: " + AllTrim(SB1->B1_CODPRF)
				EndIf
			EndIf
			
			If cParPrUn == "S"
				cPrUnitNf := (cAliasSD1)->(D1_TOTAL/Round(D1_QUANT, 4))
			Else
				cPrUnitNf := (cAliasSD1)->(D1_PRCUNI)
			EndIf
						
			aadd(aProd,	{Len(aProd)+1,; //1
							(cAliasSD1)->D1_CODPROD,; //2
							AllTrim(SB1->B1_CODBAR),; //3
							AllTrim(Iif(Empty(SD1->D1_DESCRI),SB1->B1_DESCRI,SD1->D1_DESCRI)),; //4
							SB1->B1_NCM,; //5
							"",; //6
							(cAliasSD1)->D1_CFOP,; //7
							SD1->D1_CODUM,; //8
							IIF(SF1->F1_TIPO=="3",1,(cAliasSD1)->D1_QUANT),; //9
							IIF(!(cAliasSD1)->D1_TIPO$"IP/6/7",(cAliasSD1)->D1_TOTAL,0),; //10
							SD1->D1_CODUM,; //11
							IIF(SF1->F1_TIPO=="3",1,(cAliasSD1)->D1_QUANT),; //12
							SD1->D1_FRETE,; //13
							SD1->D1_SEGURO,; //14
							IIf(!(Empty((cAliasSD1)->D1_CONTSOC)),(cAliasSD1)->D1_VALDESC+(cAliasSD1)->D1_CONTSOC,(cAliasSD1)->D1_VALDESC),; //15
							IIF(!(cAliasSD1)->D1_TIPO$"IP/6/7",cPrUnitNf,0),; //16
							IIF(SB1->(FieldPos("B1_CODSIMP"))>0,SB1->B1_CODSIMP,""),; //17 - Código ANP
							"",; //18 - CODIF
							IIF(ALLTRIM((cAliasSD1)->D1_LOTE) != "",(cAliasSD1)->D1_LOTE,""),;//19 - Informa o Lote do Produto                                
							IIF(!(Empty((cAliasSD1)->D1_DTVALID)),DtoS((cAliasSD1)->D1_DTVALID),"" ),; //20 - Informa a Data de Validade do Lote
							IIF(!(Empty((cAliasSD1)->D1_DTFABRI)),DtoS((cAliasSD1)->D1_DTFABRI),"" ),; //21 - Data de Fabricação do Produto
							0,;//22 - Preço Máximo do Consumidor
							DescAux(cTipoDesc, cInfAdic, "SF2", (cAliasSD1)->D1_NFORI, (cAliasSD1)->D1_SERIORI, SF1->F1_PESSOA, SF1->F1_TIPO),; // 23 - Descrição auxiliar
							SD1->(D1_DESPESA + D1_OUTDESP),;//24 - outras despesas
							SD1->D1_CSOSN,;  //25 - Código para icms simples nacional
							SD1->D1_BASICSN,;//26 - base de calculo do icms simples nacional
							SD1->D1_VALICSN,; //27 - val de calculo do icms simples nacional) // usado para nf de saida
							IIF(SF4->F4_AGREG='N' .Or. (SF4->F4_ISS='1' .And. SF4->F4_ICM='2'),"2","1"),;//28 - Tipo de agregação de valor ao total do documento
							SB1->B1_CEST,; //29
							IIF(EMPTY(SD1->D1_REFNFE) .and. alltrim(SD1->D1_CFOP) $ "7501|3503" .and. LEN(aNota) >= 9,aNota[9],SD1->D1_REFNFE),; //30
							SD1->D1_NRE,; //31
							SD1->D1_QUANEXP,; //32
							IIF(EMPTY(SD1->D1_RECOPI), SF1->F1_RECOPI, SD1->D1_RECOPI)}) //33

			If !Empty(SD1->D1_LOTE) 
				aadd(aMed,{SD1->D1_LOTE,SD1->D1_QUANT,SD1->D1_DTFABRI,SD1->D1_DTVALID,SD1->D1_PRCUNI})
			EndIf
			aadd(aCST,{IIF(!Empty((cAliasSD1)->D1_CLASFIS),SubStr((cAliasSD1)->D1_CLASFIS,2,2),'50'),;
						IIF(!Empty((cAliasSD1)->D1_CLASFIS),SubStr((cAliasSD1)->D1_CLASFIS,1,1),'0')})

			aValIcmSt := FRetIcmST(SD1->D1_CODPROD, SF1->F1_EST, "E", cOptSimpl, SF1->F1_TIPO, SF1->F1_ESTDEST, ;
								SmGetGrpTES(SF1->F1_TIPO, "SD1",SD1->D1_TES, SD1->D1_PESSOA, ;
								SD1->D1_NFORI, SD1->D1_SERIORI, SD1->D1_ITEMORI, SD1->D1_CODPROD))	
			
			cTes := SD1->D1_TES
			cAreaSD1 := GetArea()
			DbSelectArea("SF4")
			DBSetOrder(1)
			DbSeek(xFilial("SF4")+cTes)
			cCodIncSol := F4_INCSOL
			cModBCST   := F4_MODBCST
			RestArea(cAreaSD1)
			
			If !(cCodIncSol $ "3|4") .And. (aValIcmSt[1] > 0 .or. (cAliasSD1)->D1_ICMSRET > 0)
				
					DbSelectArea("CD2")   					
					DbSetOrder(3)	
					If MsSeek(xFilial("CD2")+"E"+SF1->F1_SERIE+SF1->F1_DOC+cClieFor+"  "+StrZero(val(SD1->D1_ITEM),4)+SD1->D1_CODPROD+"SOL")
						nPRedBsSt := 100 - CD2->CD2_PREDBC
					EndIf	
				nAliICMSST := AliqICMSST(cAliasSD1,SF1->F1_TIPO,SF1->F1_PESSOA,(cAliasSD1)->D1_CODPROD,(cAliasSD1)->D1_TOTAL,,(cAliasSD1)->D1_ICMSRET,(cAliasSD1)->D1_VALICM,(cAliasSD1)->D1_BRICMS,(cAliasSD1)->D1_TES ;
											, SD1->D1_NFORI, SD1->D1_SERIORI, SD1->D1_ITEMORI)
				aadd(aICMSST,{SB1->B1_ORIGEM,;//Origem do produto. 0 = Nacional, 1 = Estrageiro(Imp. Direta), 2 = Estrangeiro (Adquirido mercado interno) 
					SubStr((cAliasSD1)->D1_CLASFIS,2,2),;// Classificação fiscal
					cModBCST,;//Modalidade da base de cálculo
					nPRedBsSt,;//aValIcmSt[1],;// Percentual do ICMS ST
					(cAliasSD1)->D1_BRICMS,;// Base ICMS ST
					nAliICMSST,; // (cAliasSD1)->D1_PICM,;//Percentual do ICMS
					(cAliasSD1)->D1_ICMSRET,;//Valor do ICMS ST
					IIF((aValIcmSt[3]-100)==0,aValIcmSt[3],aValIcmSt[3]-100),;//Valor MVA                      18
					(cAliasSD1)->D1_QUANT,;//Quantidade de Produtos
					aValIcmSt[2]})//Valor da Pauta
			Else
				aadd(aICMSST,{})
					
			EndIf

			If (cAliasSD1)->D1_VALICM > 0
				aadd(aICMS,{SB1->B1_ORIGEM,;//Origem do produto. 0 = Nacional, 1 = Estrageiro(Imp. Direta), 2 = Estrangeiro (Adquirido mercado interno) 
					SubStr((cAliasSD1)->D1_CLASFIS,2,2),;// Classificação fiscal
					"3",;// Modalidade da base de cálculo
					IIF(lAjuste,0,(cAliasSD1)->D1_PICM),;//Percentual do ICMS,;//aValIcmSt[1],;// Percentual do ICMS ST
					IIF((cAliasSD1)->D1_TIPO == "6", IIF(lAjuste,0,((cAliasSD1)->D1_VALICM/(cAliasSD1)->D1_PICM) * 100),(cAliasSD1)->D1_BASEICM),;// Base ICMS
					IIF(lAjuste,0,(cAliasSD1)->D1_PICM),;//Percentual do ICMS
					(cAliasSD1)->D1_VALICM,;//Valor do ICMS
					,;
					(cAliasSD1)->D1_QUANT,;//Quantidade de Produtos
					aValIcmSt[2]; //Valor da Pauta
					,SF4->F4_MOTICMS ;
					,SF4->F4_PICMDIF ;
					, 0 ; //13 Base ICMS UF destino
					, 0 ; //14 Aliq. ICMS UF destino
					, 0 ;//15 Percentual de ICMS referente ao FCP (Destino)
					, 0 ;//16 Valor ICMS UF destino
					,SF4->F4_ICMSDIF ; //17 Tipo de diferimento (1 - Diferido, 2 - Não diferido, 3 - Diferimento de Redução, 4 - Diferimento Incentivo)
					,SF4->F4_COMPL ; //18 Indica se calcula ICMS DIFAL
					})
			Else
				aadd(aICMS,{})				
 
			EndIf

				aadd(aIPI,{Alltrim(SB1->B1_SELOEN),;
						Alltrim(SB1->B1_CLASSE),;
						GetQTDSelo(Alltrim(SB1->B1_SELOEN), Alltrim(SB1->B1_CLASSE)),;
						IIF(EMPTY(SB1->B1_GRPCST),SF4->F4_GRPCST,SB1->B1_GRPCST),;
					cCSTIPI,;// Classificação fiscal
					(cAliasSD1)->D1_BASEIPI,;//Base de calculo do IPI
					(cAliasSD1)->D1_QUANT,;//Quantidade de Produtos   
					(cAliasSD1)->D1_VALIPI,;//Valor de pauta
					(cAliasSD1)->D1_IPI,;//Aliquota de IPI
					(cAliasSD1)->D1_VALIPI,;//Valor IPI
					3,;//Modalidade da base de cálculo
					0})//Percentual de reducao
					


			If (cAliasSD1)->D1_VALPIS > 0  
			
				aadd(aPIS,{cCSTPIS,;// Classificação fiscal
					(cAliasSD1)->D1_BASEPIS,;//Base de calculo do PIS
					(cAliasSD1)->D1_ALIQPIS,;//Aliquota de PIS
					(cAliasSD1)->D1_VALPIS,;//Valor PIS
					(cAliasSD1)->D1_QUANT,;//Quantidade de Produtos ,
					0})//Pauta
			Else
				aadd(aPIS,{cCSTPIS, 0, 0, 0, 0, 0})
					
			EndIf                                   
			
			If (cAliasSD1)->D1_VALCOF > 0 
				aadd(aCOFINS,{cCSTCOF,;// Classificação fiscal
							(cAliasSD1)->D1_BASECOF,;//Base de cálculo do Cofins	
							(cAliasSD1)->D1_ALIQCOF,;//Aliquota de Cofins
							(cAliasSD1)->D1_VALCOF,;//Valor de Cofins
							(cAliasSD1)->D1_QUANT,;//Quantidade de Produtos
							0})//Valor de Cofins
			Else
				aadd(aCOFINS,{cCSTCOF, 0, 0, 0, 0, 0})
			EndIf

			If (cAliasSD1)->D1_VALISS > 0     
			
				dbSelectArea("SF3")
				dbSetOrder(4)
				dbSeek(xFilial("SF3")+(cAliasSD1)->D1_PESSOA+(cAliasSD1)->D1_DOC+(cAliasSD1)->D1_SERIE)

				aadd(aISSQN,{(cAliasSD1)->D1_BASEISS,; 
							(cAliasSD1)->D1_ALIQISS,;
							(cAliasSD1)->D1_VALISS,;
							ConvType(aUF[aScan(aUF,{|x| x[1] == aDest[09]})][02]+aDest[07]),;
							SB1->B1_CODISS})//SF3->F3_CODISS
							
				
			Else
				aadd(aISSQN,{})
			
			EndIf

			aadd(aPISST,{})
			aadd(aCOFINSST,{})

						
			aTotal[01] += (cAliasSD1)->(D1_DESPESA + D1_OUTDESP)
			If !(SD1->D1_TIPO $ "6|7") .And. !lImpArq
				aTotal[02] += 	((cAliasSD1)->D1_TOTAL-SD1->D1_CONTSOC)-(cAliasSD1)->D1_VALDESC+(cAliasSD1)->D1_DESPESA+(cAliasSD1)->D1_OUTDESP+(cAliasSD1)->D1_VALIPI+IIF(!(cCodIncSol $ "3|4"),(cAliasSD1)->D1_ICMSRET,0)+(cAliasSD1)->D1_SEGURO;
								+IIF(SF4->F4_AGREG$"I",(cAliasSD1)->D1_VALICM,0);
								+IIF(SF4->F4_INPISCO=="1",(cAliasSD1)->(D1_VALPIS+D1_VALCOF),0)
				If nSomaFt < 1
					aTotal[02]+=SF1->F1_FRETE	
					nSomaFt:=1
				EndIF
			ElseIf lImpArq
				aTotal[02] := SF1->F1_VALBRUT
			EndIf
		
			If lImpNF
				SWN->( DbSetOrder(1) )
				cChaveSWN :=  xFilial("SWN") + SD1->D1_DOC + SD1->D1_SERIE + SD1->D1_PESSOA + "2" + SD1->D1_ITEM
				If SWN->( MsSeek( cChaveSWN ) )
					Do While SWN->( !Eof() .And. cChaveSWN == xFilial("SWN") + WN_DOC + WN_SERIE + WN_PESSOA + "2" + WN_ITEM)

						Aadd( aDI, { SWN->WN_NDI, ;
						SWN->WN_DTEMI, ;
						SWN->WN_DTDESEM, ;
						SWN->WN_UFDESEM, ;
						SWN->WN_LOCEMB, ;
						SWN->WN_PESSOA, ;
						SWN->WN_NADIC, ;
						Len(aDI)+1, ;						
						SD1->D1_NUMPED, ;
						SD1->D1_ITEMPC,;
						SWN->WN_VDESADU,;
						SWN->WN_IOF,;
						SWN->WN_BC,;
						SWN->WN_VII,;
						SF1->F1_VTRANS,;
						SF1->F1_VAFRMM,;
						SF1->F1_INTERM,;
						SF1->F1_CNPJAE,;
						SF1->F1_UFTERC,;
						SD1->D1_ACDRAW } )

						If SF4->F4_IITOT == "1" .And. !lImpArq
							aTotal[2] += SWN->WN_VII
						EndIf
						
						SWN->( DbSkip() )

					EndDo
				EndIf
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
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Geracao do arquivo XML                                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(aNota)
	cString := ""
	cString += NfeIde(@cNFe, aNota, cNatOper, aDupl, aNfVinc, cVerAmb, aNfVincRur, cIndPres, aDest, aProd, aNFCupom)
//	cString += NfeEmit(cVerAmb,lImpNF)
	cString += NfeEmit(aIEST,cVerAmb,lImpNF, nDestaca)
	cString += NfeDest(aDest,cVerAmb,aTransp)
	cString += NfeLocalEntrega(aEntrega)
	For nX := 1 To Len(aProd)
		If Type("aMed[nXi]")=="U"
			aadd(aMed,{"",0,StoD(""),StoD(""),0})
		EndIf
		cString += NfeItem(aProd[nX],aICMS[nX],aICMSST[nX],aIPI[nX],aPIS[nX],aPISST[nX],aCOFINS[nX],aCOFINSST[nX],aISSQN[nX],aCST[nX],aMed[nX],cVerAmb, lSimples, lImpNF, aDI,cTipo,@cMensCli,aDest,nDestaca,aNota)
	Next nX
	cString += NfeTotal(aTotal,aRetido,cVerAmb,aISSQN,aNota)
	cString += NfeTransp(cModFrete,aTransp,aImp,aVeiculo,aReboque,aVol)//aEspVol
	cString += NfeCob(aDupl)
	cString += NfeInfAd(cMensCli,cMensFis,aPedido,aMotCont,aExp)
	cString += "</infNFe>"
EndIf
Return({cNfe,EncodeUTF8(cString)})


Static Function NfeIde(cChave, aNota, cNatOper, aDupl, aNfVinc, cVerAmb, aNfVincRur, cIndPres, aDest, aProd, aNFCupom)

Local cString    := ""
Local cNFVinc    := ""
Local lAvista    := Len(aDupl)==1 .And. aDupl[01][02]<=DataValida(aNota[03]+1)
Local nX         := 0
Local aNfVCtrl   := {}
Local cNfVCtrl   := ""
Local cOper		:= ""
Local cCFOP		:= ""
Local cCNPJ
Local dDataSE
Local cHoraSE

cChave := aUF[aScan(aUF,{|x| x[1] == cFilEst})][02]+FsDateConv(aNota[03],"YYMM")+cFilCnpj+"55"+StrZero(Val(aNota[01]),3)+StrZero(Val(aNota[02]),9)+Inverte(StrZero(Val(aNota[02]),9))

cString += '<infNFe versao="T01.00">'
cString += '<ide>'
cString += '<cUF>'+ConvType(aUF[aScan(aUF,{|x| x[1] == cFilEst})][02],02)+'</cUF>'
If cVeramb >= "2.00"
	cString += '<cNF>'+ConvType(Inverte(StrZero(Val(aNota[02]),Len(aNota[02]))),08)+'</cNF>'
Else
	cString += '<cNF>'+ConvType(Inverte(StrZero(Val(aNota[02]),Len(aNota[02]))),09)+'</cNF>'
Endif
cString += '<natOp>'+ConvType(cNatOper)+'</natOp>'
cString += '<indPag>'+IIF(lAVista,"0",IIf(Len(aDupl)==0,"2","1"))+'</indPag>'
If cVerAmb >= "2.00" .and. Empty(aNota[01])
	cString += '<serie>'+"000"+'</serie>'
Else
	cString += '<serie>'+ConvType(Val(aNota[01]),3)+'</serie>'
EndIf
cString += '<nNF>'+ConvType(Val(aNota[02]),9)+'</nNF>'

//Nota Técnica 2013/005 - Data e Hora no formato UTC
dDataSE := IIF(Empty(aNota[07]), aNota[03], aNota[07])
cHoraSE := IIF(aNota[08] == "00:00:00" .And. dDataSE > aNota[03], aNota[06], aNota[08])
If cVeramb >= "3.10"
	cString += '<dHEmi>'+ConvType(aNota[03])+"T"+ConvType(aNota[06])+'</dHEmi>'
	If Len(aNota) >= 7 .And. (!Empty(aNota[07]) .And. aNota[08] != "00:00:00") //Só imprime se um dos campos for preenchido
		cString += NfeTag('<dhSaiEnt>', ConvType(dDataSE)+"T"+ConvType(cHoraSE))
	EndIf
Else	
	cString += '<dEmi>'+ConvType(aNota[03])+'</dEmi>
	If Len(aNota) >= 7 .And. (!Empty(aNota[07]) .Or. aNota[08] != "00:00:00") //Só imprime se um dos campos for preenchido
		cString += NfeTag('<dSaiEnt>',ConvType(dDataSE))
		cString += NfeTag('<hSaiEnt>',ConvType(cHoraSE))
	EndIf
EndIf 

cString += '<tpNF>'+aNota[04]+'</tpNF>'

If cVeramb >= "3.10"
	cCFOP:= AllTrim(aProd[1][7]) //Considera somente o CFOP da primeira nota

	If SubStr(cCFOP,1,1) == "2" .Or. SubStr(cCFOP,1,1) == "6" 
		 cOper:= "2" //Operação Interestadual
	ElseIf SubStr(cCFOP,1,1) == "3" .Or. SubStr(cCFOP,1,1) == "7" 
		cOper:= "3" //Operação com Exterior
	Else
		cOper:= "1" //Operação Interna CFOP 1 e 5
	EndIf
	
	//Identificador de Local de Destino da Operação
	cString += '<idDest>'+cOper+'</idDest>'	
EndIf

//Trata para só colocar NF vinculada se existir alguma que seja emitida por um CNPJ
If !Empty(aNfVinc) .And. aScan(aNfVinc, {|aLin| Len(AllTrim(JustChars(aLin[04],"0123456789"))) == 14}) > 0 .OR. ( (LEN(aNota) >= 9 .AND. !EMPTY(aNota[9])) .Or. (LEN(aNota) >= 10 .AND. !EMPTY(aNota[10]) ) )
	cString += '<NFRef>'
	If Empty(aNfVinc) .AND. ChkCFOPref(aProd)
		If !EMPTY(aNota[9])
			cString += '<refNFe>'+aNota[9]+'</refNFe>'
		ElseIf LEN(aNota) >= 16 .AND. !EMPTY(aNota[10]
			cString += '<refNFP>'
			cString += '<cUF>'+ConvType(aUF[aScan(aUF,{|x| x[1] == aNota[10]})][02],02)+'</cUF>'
			cString += '<AAMM>'+SubStr(DtoS(aNota[11]),3,2)+SubStr(DtoS(aNota[11]),5,2)+'</AAMM>'
			If Len(Alltrim(aNota[12])) == 11 
				cString += '<CPF>'+AllTrim(aNota[12])+'</CPF>'
			Else
				cString += '<CNPJ>'+aNota[12]+'</CNPJ>'
			EndIf
			cString += '<IE>'+AllTrim(aNota[13])+'</IE>'
			cString += '<mod>'+aNota[14]+'</mod>'
			cString += '<serie>'+AllTrim(aNota[15])+'</serie>'
			cString += '<nNF>'+AllTrim(aNota[16])+'</nNF>'
			cString += '</refNFP>'
		EndIf
	EndIF
	For nX := 1 To Len(aNfVinc)
		cCNPJ := AllTrim(JustChars(aNfVinc[nX][04],"0123456789"))
		If Len(cCNPJ) == 14 //Se for um CNPJ, terá exatamente 14 dígitos 
			If !Empty(aNfVinc[nX][07]) // Contém Chave de acesso
				// Chave NFe
				cNfVCtrl := "chvnfe"+aNfVinc[Nx][7]
				If aScan(aNfVCtrl, cNfVCtrl) == 0
	
					aAdd(aNfVCtrl, cNfVCtrl)
					cString += '<refNFe>'+aNfVinc[Nx][7]+'</refNFe>'
	
				EndIf
			ElseIf !(ConvType(aUF[aScan(aUF,{|x| x[1] == aNfVinc[nX][05]})][02],02)+;
					FsDateConv(aNfVinc[nX][01],"YYMM")+;
					aNfVinc[nX][04]+;
					AModNot(aNfVinc[nX][06])+;
					ConvType(Val(aNfVinc[nX][02]),3)+;
					ConvType(Val(aNfVinc[nX][03]),9) $ cNFVinc )
	
					//CNPJ + Serie + Numero
				cNfVCtrl := "nf"+cCNPJ;
								+ConvType(Val(aNfVinc[nX][02]),3);
								+ConvType(Val(aNfVinc[nX][03]),9)
				If aScan(aNfVCtrl, cNfVCtrl) == 0
	
					aAdd(aNfVCtrl, cNfVCtrl)
					cString += '<RefNF>'
					cString += '<cUF>'+ConvType(aUF[aScan(aUF,{|x| x[1] == aNfVinc[nX][05]})][02],02)+'</cUF>'
					cString += '<AAMM>'+FsDateConv(aNfVinc[nX][01],"YYMM")+'</AAMM>'
					cString += '<CNPJ>'+cCNPJ+'</CNPJ>'
					cString += '<mod>'+AModNot(aNfVinc[nX][06])+'</mod>'
					cString += '<serie>'+ConvType(Val(aNfVinc[nX][02]),3)+'</serie>'
					cString += '<nNF>'+ConvType(Val(aNfVinc[nX][03]),9)+'</nNF>'
					cString += '<cNF>'+Inverte(StrZero(Val(aNfVinc[nX][03]),9))+'</cNF>'
					cString += '</RefNF>'
			
					cNFVinc += ConvType(aUF[aScan(aUF,{|x| x[1] == aNfVinc[nX][05]})][02],02)+;
						FsDateConv(aNfVinc[nX][01],"YYMM")+;
						aNfVinc[nX][04]+;
						AModNot(aNfVinc[nX][06])+;
						ConvType(Val(aNfVinc[nX][02]),3)+;
						ConvType(Val(aNfVinc[nX][03]),9)
	
				EndIf
			EndIf
		EndIf
	Next nX
	cString += '</NFRef>'
EndIf

If !Empty(aNfVincRur)	
	If len(aNfVincRur)>0 .and. cVerAmb >= "2.00"
						//CNPJ + Serie + Numero
		cNfVCtrl := "pnf"+AllTrim(JustChars(aNfVincRur[nX][05],"0123456789"));
								+ConvType(Val(aNfVincRur[nX][02]),3);
								+ConvType(Val(aNfVincRur[nX][03]),9)
		If aScan(aNfVCtrl, cNfVCtrl) == 0

			aAdd(aNfVCtrl, cNfVCtrl)
			cString += '<NFRef>'
			For nX := 1 To Len(aNfVincRur)
				cString +='<refNFP>' 
				cString += '<cUF>'+ConvType(aUF[aScan(aUF,{|x| x[1] == aNfVincRur[nX][06]})][02],02)+'</cUF>'
				cString += '<AAMM>'+FsDateConv(aNfVincRur[nX][01],"YYMM")+'</AAMM>'
				If Len(AllTrim(JustChars(aNfVincRur[nX][05],"0123456789")))==14
					cString += '<CNPJ>'+AllTrim(JustChars(aNfVincRur[nX][05],"0123456789"))+'</CNPJ>'
				ElseIf Len(AllTrim(aNfVincRur[nX][05]))<>0
					cString += '<CPF>' +AllTrim(JustChars(aNfVincRur[nX][05],"0123456789"))+'</CPF>'
				Else
					cString += '<CNPJ></CNPJ>'         
				EndIf	               
				cString += '<IE>'+ConvType(AllTrim(JustChars(aNfVincRur[nX][07],"0123456789")))+'</IE>'
				cString += '<mod>'+AModNot(aNfVincRur[nX][04])+'</mod>'	
				cString += '<serie>'+ConvType(Val(aNfVincRur[nX][02]),3)+'</serie>'
				cString += '<nNf>'+ConvType(Val(aNfVincRur[nX][03]),9)+'</nNf>'
	 			cString +='</refNFP>'
				
	  		Next nX          
	  		cString += '</NFRef>'
	  	EndIf
	Endif
EndIF

If cVerAmb >= "2.00" 
	Do Case
		Case (!Empty(aNfVinc) .And. !(aNota[5]$"124") .And. SF4->F4_AJUSTE <> "S")
	  		cTPNota:= "2" 
	 	Case SF4->F4_AJUSTE == "S" .And. (aNota[5]) $ "1"
	 		cTPNota:= "3"
		Case aNota[5]$"6-2" .And. SF4->F4_AJUSTE == "S" .And. SF4->F4_NFCRED != "1"
	   		cTPNota:= "3"
		Case (cVeramb >= "3.10" .and. !Empty(aNfVinc)) .and. ( (aNota[5] $ "2" .And. SF4->F4_AJUSTE <> "S") .or. (aNota[5] $ "1" .And. SF4->F4_PODER3 == "D") )
	   		cTPNota:= "4" //Devolução de Mercadoria
	   		//A partir da versão 3.10 as CFOPs de retorno deixaram de ser do tipo finnfe = 4 e passaram a ser do tipo 1
	   		//Alterada Finalidade de Emissão de “Devolução de Mercadoria” (tag:finNFe=4), excluindo os CFOP
			//de retorno, operação simbólica e outros (Validação: “B25-70”, “I08-140”, “I08-144”, UA01-10”);
	   		If Alltrim(aProd[01][07]) $ "1414/1415/1451/1452/1554/1664/1902/1904/1906/1907/1909/1913/1914/1949" .Or. ;
	   		   Alltrim(aProd[01][07]) $ "1916/1921/1925/2414/2415/2554/2664/2902/2904/2906/2907/2909/2913/2949" .Or. ;
	   		   Alltrim(aProd[01][07]) $ "2914/2916/2921/2925/5124/5664/5665/5902/5903/5906/5907/5909/5913/5916" .Or. ;
	   		   Alltrim(aProd[01][07]) $ "5949/5925/6124/6664/6665/6902/6903/6906/6907/6909/6913/6916/6925/6949"
	   		   cTPNota := "1"
	   		EndIf
		OtherWise  
	  		cTPNota:= "1"
		EndCase
Else
	cTPNota:= IIF(!Empty(aNfVinc).And. !(aNota[5]$"124"),"2","1")
EndIf 

cString += '<tpNFe>'+cTPNota+'</tpNFe>'

If cVeramb >= "3.10"
	If !Empty(aDest[18]) .and. aDest[18] == "1"
		cString += '<indFinal>1</indFinal>' //1-Operação com consumidor final
	Else
		cString += '<indFinal>0</indFinal>'//0-Não
	EndIf
	If Empty(cIndPres)
		cIndPres := "0" //0-Não se Aplica
	EndIf
	cString += '<indPres>'+cIndPres+'</indPres>' // Presenção do comprador no momento da Operação
EndIf

If SA1->A1_EST == "EX" .and. Empty(aNfVinc) .and. LEN(aNota) >= 9 .and. !EMPTY(aNota[9])
	cString += '<NFref>'
	cString += '<refNFe>' + ConvType(aNota[9]) + '</refNFe>'
	cString += '</NFref>'
EndIf

If !Empty(aNFCupom)
	If aNFCupom[1] == "1"
		cString += '<NFref>'
		cString += '<refECF>'
		cString += '<mod>2B</mod>'
		cString += '<nECF>' + ConvType(aNFCupom[4]) + '</nECF>'
		cString += '<nCOO>' + ConvType(aNFCupom[3]) + '</nCOO>'
		cString += '</refECF>'
		cString += '</NFref>'
	Else
		cString += '<NFref>'
		cString += '<refNFe>' + ConvType(aNFCupom[2]) + '</refNFe>'
		cString += '</NFref>'
	EndIf
EndIf

cString += '</ide>'

Return( cString )

//Static Function NfeEmit(cVerAmb,lImpNF)
Static Function NfeEmit(aIEST,cVerAmb,lImpNF, nDestaca)

Local cString:= ""     
Local cMVCODREG := ""
Local cSimples  := GetMV("MV_SIMPLES", .F., "N")

DEFAULT aIEST	 := {}

If cSimples == "N" .or. nDestaca == 1 //.Or. lImpNF
	cMVCODREG := "3"
ElseIf cSimples == "E"
	cMVCODREG := "2"
Else //Se for simples
	cMVCODREG := "1"
EndIf

//Nota Técnica 2015/002 
If cSimples == "S"
	cMVCODREG := "1"
EndIf

cString := '<emit>'
cString += '<CNPJ>'+cFilCnpj+'</CNPJ>
cString += '<Nome>'+ConvType(cFilNome)+'</Nome>'
cString += NfeTag('<Fant>',ConvType(cFilFant))
cString += '<enderEmit>'
cString += '<Lgr>'+ConvType(cFilEnd)+'</Lgr>'
cString += '<nro>'+ConvType(Iif(cFilNum<>"0",cFilNum,"SN"),7,1)+'</nro>'
cString += NfeTag('<Cpl>',ConvType(cFilCmp))
cString += '<Bairro>'+ConvType(cFilBai)+'</Bairro>'
cString += '<cMun>'+ConvType(cFilCodMun)+'</cMun>'
cString += '<Mun>'+ConvType(cFilCid)+'</Mun>'
cString += '<UF>'+ConvType(cFilEst)+'</UF>'
cString += NfeTag('<CEP>',ConvType(cFilCep))
cString += NfeTag('<cPais>',"1058")
cString += NfeTag('<Pais>',"BRASIL")
If cVerAmb >= "2.00"
	cString += NfeTag('<fone>',ConvType(FisGetTel(cFilDDD+cFilFone)[3],14))	
Else 
	cString += NfeTag('<fone>',ConvType(FisGetTel(cFilDDD+cFilFone)[3],18))		
Endif
cString += '</enderEmit>'
cString += '<IE>'+ConvType(Alltrim(JustChars(VldIE(cFilIE),"0123456789")))+'</IE>'
//cString += NfeTag('<IEST>',"")
If !Empty(aIEST) 
	cString += NfeTag('<IEST>',aIEST[01]) 
EndIf
cString += NfeTag('<IM>',cFilIM)
cString += NfeTag('<CNAE>',ConvType(cFilCnae))
If cVerAmb >= "2.00"
	cString += '<CRT>'+cMVCODREG+'</CRT>' 
Endif
cString += '</emit>'
Return(cString)

Static Function NfeDest(aDest,cVerAmb,aTransp)

Local cString		:= ""
Local cMailTrans 	:= ""
Local cIndicador	:= ""

cString := '<dest>'
If cVerAmb >= "3.10"
	If Len(AllTrim(JustChars(aDest[01],"0123456789")))==14
		cString += '<CNPJ>'+AllTrim(JustChars(aDest[01],"0123456789"))+'</CNPJ>'
	ElseIf Len(AllTrim(JustChars(aDest[01],"0123456789")))<>0
		cString += '<CPF>' +AllTrim(JustChars(aDest[01],"0123456789"))+'</CPF>'
	Else
		If !Empty(aDest[19])
			cString += '<idEstrangeiro>'+aDest[19]+'</idEstrangeiro>'
		Else
			cString += '<idEstrangeiro></idEstrangeiro>'
		EndIf
	EndIf
Else
	If Len(AllTrim(JustChars(aDest[01],"0123456789")))==14
		cString += '<CNPJ>'+AllTrim(JustChars(aDest[01],"0123456789"))+'</CNPJ>'
	ElseIf Len(AllTrim(JustChars(aDest[01],"0123456789")))<>0
		cString += '<CPF>' +AllTrim(JustChars(aDest[01],"0123456789"))+'</CPF>'
	Else
		cString += '<CNPJ></CNPJ>'
	EndIf
EndIf

cString += '<Nome>'+ConvType(aDest[02])+'</Nome>'
cString += '<enderDest>'
cString += '<Lgr>'+ConvType(aDest[03])+'</Lgr>'
If Right(ConvType(aDest[04], 7, 1),1) == "0"
	cString += '<nro>'+ConvType(aDest[04], 7)+'</nro>'
Else
	cString += '<nro>'+ConvType(aDest[04], 7, 1)+'</nro>'
EndIf
cString += NfeTag('<Cpl>',ConvType(aDest[05]))
cString += '<Bairro>'+ConvType(aDest[06])+'</Bairro>'
cString += '<cMun>'+ConvType(aUF[aScan(aUF,{|x| x[1] == aDest[09]})][02]+aDest[07])+'</cMun>'
cString += '<Mun>'+ConvType(aDest[08])+'</Mun>'
cString += '<UF>'+ConvType(aDest[09])+'</UF>'
cString += NfeTag('<CEP>',aDest[10])
cString += NfeTag('<cPais>',aDest[11])
cString += NfeTag('<Pais>',aDest[12])

If cVerAmb >= "2.00"
	cString += NfeTag('<fone>',ConvType( ConvType(FisGetTel(aDest[13])[2],18)+ConvType(FisGetTel(aDest[13])[3],18) ) )
Else
	cString += NfeTag('<fone>',ConvType( ConvType(FisGetTel(aDest[13])[2],14)+ConvType(FisGetTel(aDest[13])[3],14) )  )    
Endif

cString += '</enderDest>'

If cVerAmb >= "3.10"
	If !Empty(aDest[20]) .And. (SA1->A1_CONTRIB != "2")
		If "ISENT" $ Upper(Alltrim(aDest[20]))
			cIndicador := "2"
		Else
			cIndicador := "1"
			cString += '<IE>'+ConvType(Alltrim(JustChars(aDest[20],"0123456789")))+'</IE>'
		EndIf
	Else
		cIndicador := "9" //9-Não Contribuinte: a IE do destinatário pode ser informada ou não, já que algumas UF concedem inscrição estadual para não contribuintes.
		//No caso de operação com o Exterior informar indIEDest=9 e não informar a tag IE do destinatário;
		If !"EX" $ aDest[09]
			cString += '<IE>'+ConvType(Alltrim(JustChars(aDest[20],"0123456789")))+'</IE>'
		EndIf
	EndIf

	cString += '<indIEDest>'+cIndicador+'</indIEDest>'
		
	/*	indIEDest - Indicador da IE do destinatário
		1=Contribuinte ICMS (informar a IE do destinatário);
		2=Contribuinte isento de Inscrição no cadastro de Contribuintes do ICMS;
		9=Não Contribuinte, que pode ou não possuir Inscrição Estadual no Cadastro de Contribuintes do ICMS;	
	*/
	cString += NfeTag('<IESUF>',aDest[15])	
Else
	cString += '<IE>'+ConvType(Alltrim(JustChars(aDest[14],"0123456789")))+'</IE>'
	cString += NfeTag('<ISUF>',aDest[15])
EndIf

If cVerAmb >= "3.10"
	cString += NfeTag('<IM>',aDest[17])
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se houver email preenchido da transpotadora³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aTransp) > 0
	If !Empty(aDest[16]) .And. !Empty(AllTrim(aTransp[07]))
		cMailTrans :=";"+AllTrim(aTransp[07])
	Else
		cMailTrans := AllTrim(aTransp[07])
	EndIf
EndIf
cString += NfeTag('<EMAIL>',AllTrim(aDest[16])+cMailTrans)
cString += '</dest>'

Return(cString)

Static Function NfeLocalEntrega(aEntrega)

Local cString:= ""

If !Empty(aEntrega) .And. Len(AllTrim(aEntrega[01]))==14
	cString := '<entrega>'
	cString += '<CNPJ>'+AllTrim(aEntrega[01])+'</CNPJ>'
	cString += '<Lgr>'+ConvType(aEntrega[02])+'</Lgr>'
	cString += '<nro>'+ConvType(aEntrega[03])+'</nro>'
	cString += NfeTag('<Cpl>',ConvType(aEntrega[04]))
	cString += '<Bairro>'+ConvType(aEntrega[05])+'</Bairro>'
	cString += '<cMun>'+ConvType(aUF[aScan(aUF,{|x| x[1] == aEntrega[08]})][02]+aEntrega[06])+'</cMun>'
	cString += '<Mun>'+ConvType(aEntrega[07])+'</Mun>'
	cString += '<UF>'+ConvType(aEntrega[08])+'</UF>'
	cString += '</entrega>'
EndIf
Return(cString)

Static Function NfeItem(aProd,aICMS,aICMSST,aIPI,aPIS,aPISST,aCOFINS,aCOFINSST,aISSQN,aCST,aMed,cVerAmb,lSimples,lImpNF,aDi,cTipo,cMensCli,aDest,nDestaca,aNota)

Local cString    := ""
Local cCsoSn     := aProd[25]
Local nBasICsn   := aProd[26]
Local nValIcsn   := aProd[27]
Local lAgreg     := aProd[28] == "1"
Local nPIcsn     := 0
Local nCount     := 0
Local nBasIcm    := 0
Local nBasIpi    := 0
Local lIssQn     := .F.
Local nValICM	 	:= 0
Local nBaseIcm   	:= 0
Local cImpLote   := GetMV("MV_LTDANFE")
Local cParPrUn   := GetMV("MV_PRUNTNF")
Local cMensDeson := ""
Local cMVINCEFIS	:= GetMV("MV_INCEFIS")
Local nValFCP    := 0
Local nValICMDes := 0
Local cAuxDes		:= ""
Local cCFOP		:= ""
DEFAULT cMensCli := ""
DEFAULT aICMS    := {}
DEFAULT aICMSST  := {}
DEFAULT aIPI     := {}
DEFAULT aPIS     := {}
DEFAULT aPISST   := {}
DEFAULT aCOFINS  := {}
DEFAULT aCOFINSST:= {}
DEFAULT aISSQN   := {}
DEFAULT aMed     := {}
DEFAULT aNota    := {}
DEFAULT lImpNF   := .F.

cString += '<det nItem="'+ConvType(aProd[01])+'">'
cString += '<prod>'
cString += '<cProd>'+ConvType(aProd[02])+'</cProd>'
cString += '<ean>'+ConvType(aProd[03])+'</ean>'

cAuxDes := IIF(GetMv("MV_DESCDAN"), "Fab.:" + RIGHT(aProd[21],2) + "/" + SUBSTR(aProd[21],5,2) + "/" + SUBSTR(aProd[21],3,2) +;
				 " Val.:" + RIGHT(aProd[20],2) + "/" + SUBSTR(aProd[20],5,2) + "/" + SUBSTR(aProd[20],3,2) +;
				 " Lote:" + aProd[19] , "")
				 
cString += '<Prod>'+ConvType(aProd[04],120)+Iif(!Empty(cAuxDes)," "+ConvType(cAuxDes,80),"")+'</Prod>'
If cVerAmb >= "2.00"
	cString +='<NCM>'+ConvType(aProd[05])+'</NCM>'
Else
	cString += NfeTag('<NCM>',ConvType(aProd[05]))
EndIf
cString += NfeTag('<EXTIPI>',ConvType(aProd[06]))
cString += '<CFOP>'+ConvType(aProd[07])+'</CFOP>'
cCFOP := aProd[07]
cString += '<uCom>'+ConvType(aProd[08])+'</uCom>'
cString += '<qCom>'+ConvType(aProd[09], 15, 5)+'</qCom>'
cString += '<vProd>' +ConvType(aProd[10], 15, 2)+'</vProd>'
If cVerAmb >= "2.00"
	If cParPrUn == "N"
		cString += '<vUnCom>'+ConvType(aProd[16],21,10)+'</vUnCom>'	
	Else
 		cString += '<vUnCom>'+ConvType(aProd[10]/Round(aProd[12], 4),21,10)+'</vUnCom>'	
 	EndIf	
Else
	cString += '<vUnCom>'+ConvType(aProd[16],16,5)+'</vUnCom>'	
Endif
cString += '<eantrib>'+ConvType(aProd[03])+'</eantrib>'
cString += '<uTrib>'+ConvType(aProd[11])+'</uTrib>'
cString += '<qTrib>'+ConvType(aProd[12],15,5)+'</qTrib>'
If cVerAmb >= "2.00"
	If cParPrUn == "N"
		cString += '<vUnTrib>'+ConvType(aProd[16],21,10)+'</vUnTrib>'
	Else
		cString += '<vUnTrib>'+ConvType(aProd[10]/Round(aProd[12], 4),21,10)+'</vUnTrib>'		
	EndIf
Else
	If cParPrUn == "N"
		cString += '<vUnTrib>'+ConvType(aProd[16],16,5)+'</vUnTrib>'	
	Else
		cString += '<vUnTrib>'+ConvType(aProd[10]/Round(aProd[12], 4),16,5)+'</vUnTrib>'	
	EndIf
Endif
cString += NfeTag('<vFrete>',ConvType(aProd[13],15,2))
cString += NfeTag('<vSeg>'  ,ConvType(aProd[14],15,2))
cString += NfeTag('<vDesc>' ,ConvType(aProd[15],15,2))

If cVerAmb >= "2.00" 
	cString += NfeTag('<vOutro>' ,ConvType(aProd[24],15,2))

	If !lAgreg
		cString += '<indTot>'+"0"+'</indTot>'
	Else
		cString += '<indTot>'+"1"+'</indTot>'
	EndIf

	/* Adequação Nota Técnica 2013/003 (Obs. Tratamento apenas para documento de saída pois que refira-se a venda ao consumidor) */
	If cTipo == "1" .And. aProd[37]
		cString += NfeTag('<vTotTrib>' , ConvType(aProd[39], 15,2))
	EndIf
Endif

//se for nota de importacao
If lImpNF
	If Len(aDI) > 0
		nCount := aScan(aDi, {|aArray| aArray[8] == aProd[01]})
		If nCount > 0
			cString += "<DI>"
			cString += NfeTag('<nDi>', ConvType( aDi[nCount,1] ) )
			cString += NfeTag('<dtDi>', ConvType( aDi[nCount,2] ) )
			cString += NfeTag('<LocDesemb>', ConvType( aDi[nCount,5] ) )
			cString += NfeTag('<UfDesemb>', ConvType( aDi[nCount,4] ) )		
			cString += NfeTag('<dtDesemb>', ConvType( aDi[nCount,3] ) )
			
			If cVerAmb >= "3.10"
				cString += '<viaTransp>' + ConvType( aDi[nCount, 15] ) + '</viaTransp>'
				cString += NfeTag('<AFRMM>', ConvType( aDi[nCount, 16] ) )
				cString += '<intermedio>' + ConvType( aDi[nCount, 17] ) + '</intermedio>'
				cString += NfeTag('<CNPJ>', ConvType( aDi[nCount, 18] ) )
				cString += NfeTag('<UfTerceiro>', ConvType( aDi[nCount, 19] ) )		
			EndIf
			
			cString += NfeTag('<exportador>', ConvType( aDi[nCount,6] ) )
			cString += "<adicao>"
			cString += NfeTag('<adicao>', ConvType( aDi[nCount,7] ) )
			cString += NfeTag('<seqadic>', ConvType( aDi[nCount,8] ) )
			cString += NfeTag('<fabricante>', ConvType( aDi[nCount,6] ) )
			If cVerAmb >= "2.00"
				cString += NfeTag('<xPed>', ConvType( aDi[nCount,9] ) )
				cString += NfeTag('<nItemPed>', ConvType( aDi[nCount,10] ) )
			EndIf
			If cVerAmb >= "3.10"
				cString += NfeTag('<draw>', ConvType( aDi[nCount, 20] ) )
			EndIf
			cString += "</adicao>"
		
			cString += "</DI>"
		EndIf
	EndIf
Else
	// Tratamento para os campo D2_PEDCLI e D2_ITPEDCL
	If cVerAmb >= "2.00" .And. Len(aProd) >=30 .AND. VAL(SmJustDig(aProd[7])) >= 5000
		cString += NfeTag('<xPed>', ConvType( aProd[29] ) ) //D2_PEDCLI - Pedido de Compra do cliente
		cString += NfeTag('<nItemPed>', ConvType( aProd[30] ) )//D2_ITPEDCL - Item do pedido de compra do cliente
	EndIf

	//Nota Técnica 2013/006
	If Len(aProd) >= 40 .And. !Empty(aProd[40]) 
		cString += '<nFCI>'+Alltrim(aProd[40])+'</nFCI>'
	EndIf
	
	
	If (Len(aProd) >= 41 .And. !Empty(Alltrim(aProd[41]))) .OR. Alltrim(aProd[7]) $ "7501|3503"
		//aProd[7] = CFOP
		cString += '<detExport>'
		
		If Len(aProd) >= 41 .And. !Empty(Alltrim(aProd[41])) .AND.	VAL(aProd[7]) > 4999 //Não existe D1_DRAW
			cString += '<Draw>'+Alltrim(aProd[41])+'</Draw>'
		EndIf
		
		If Alltrim(aProd[7]) == "7501"
			cString += '<exportInd>'
			cString += '<nRE>' + ConvType( aProd[45] ) + '</nRE>'
			cString += '<chNFe>' + ConvType( aProd[44] ) + '</chNFe>'
			cString += '<qExport>' + ConvType( aProd[46] ) + '</qExport>'
			cString += '</exportInd>'
		ElseIf Alltrim(aProd[7]) == "3503"
			cString += '<exportInd>'
			cString += '<nRE>' + ConvType( aProd[31] ) + '</nRE>'
			cString += '<chNFe>' + ConvType( aProd[30] ) + '</chNFe>'
			cString += '<qExport>' + ConvType( aProd[32] ) + '</qExport>'
			cString += '</exportInd>'
		EndIf
		
		cString += '</detExport>'
	EndIf
	
EndIf

//Ver II - Average  | Validação por CFOP conforme Nota Técnica 2012.003 da NFe
If !Empty(aProd[17]) .And. Alltrim(cCFOP) $ "1651|1652|1653|1658|1659|1660|1661|1662|1663|1664|2651|2652|2653|2658|2659|2660|2661|2662|2663|2664|3651|3652|3653|5651|5652|5653|5654|5655|5656|5657|5658|5659|5660|5661|5662|5663|5664|5665|5666|5667|6651|6652|6653|6654|6655|6656|6657|6658|6659|6660|6661|6662|6663|6664|6665|6666|6667|7651|7654|7667"
cString += '<comb>'	
	cString += '<cprodanp>'+aProd[17]+'</cprodanp>'
	cString += '<ICMSCONS>'
	cString += '<UFCons>'+aDest[09]+'</UFCons>'
    cString += '</ICMSCONS>'	
cString += '</comb>'   
EndIf

//Medicamentos
If !Empty(aProd[19]) .And. cImpLote == "S"
	cString += '<med>'	
	cString += '<Lote>'+ConvType(aProd[19],20)+'</Lote>'
	cString += NfeTag('<qLote>',ConvType(aProd[09],11,3), .T.) //Força preencher o valor
	cString += NfeTag('<dtFab>',ConvType(StoD(aProd[21])))
	cString += NfeTag('<dtVal>',ConvType(StoD(aProd[20])))
	If aProd[16] > 0.01
		cString += NfeTag('<vPMC>' ,ConvType(aProd[16],15,2))
	Else
		cString += NfeTag('<vPMC>' ,ConvType(0.01,15,2))
	EndIf
	cString += '</med>'                            
EndIf

IF aCST[1] $ "10|30|60|70|90" .Or. aProd[25] $ "201|202|203|500|900"
	If VAL(aProd[07]) > 4999
		cString +='<CEST>'+ConvType(aProd[43])+'</CEST>'
	Else
		cString += '<CEST>'+ConvType(aProd[29])+'</CEST>'
	EndIf
EndIf

If VAL(aProd[07]) > 4999 .AND. !EMPTY(aProd[48])
	cString += '<Recopi>'
	cString += '<nRECOPI>'+aProd[48]+'</nRECOPI>'
	cString += '</Recopi>'
ElseIf VAL(aProd[07]) <= 4999 .AND. !EMPTY(aProd[33])
	cString += '<Recopi>'
	cString += '<nRECOPI>'+aProd[33]+'</nRECOPI>'
	cString += '</Recopi>'
EndIf

cString += '</prod>'

If cVerAmb >=" 2.00"
	lIssQn:=(Len(aISSQN)>0 .and. !Empty(aISSQN[01]))
EndIf

If  !lIssQn    

	If lSimples .And. !Empty(cCsosn) .And. Val(cVerAmb) >= 2 // .And. !lImpNF

		If Len(aICMS) > 0
			cString += '<imposto>'
			cString += '<codigo>ICMSSN</codigo>'
			cString += '<cpl>'
			cString += '<orig>'+ConvType(aICMS[01])+'</orig>'
			cString += '</cpl>'
			cString += '<Tributo>'
			cString += '<CSOSN>'+cCsosn+'</CSOSN>'
		Else
			cString += '<imposto>'
			cString += '<codigo>ICMSSN</codigo>'
		 	cString += '<cpl>'
		   	cString += '<orig>'+ConvType(aCST[02])+'</orig>'
	   		cString += '</cpl>' 
		   	cString += '<Tributo>'
			cString += '<CSOSN>'+cCsosn+'</CSOSN>' 	
		EndIf
		If cCsosn$"900"  .And. Len(aICMS) > 0
			cString += '<modBC>'+ConvType(aICMS[03])+'</modBC>'
			cString += '<vBC>'+ConvType(aICMS[05],15,2)+'</vBC>'
			cString += '<pRedBC>'+ConvType(aICMS[04],5,2)+'</pRedBC>'
			cString += '<pICMS>'+ConvType(aICMS[06],5,2)+'</pICMS>'
			cString += '<vICMS>'+ConvType(aICMS[07],15,2)+'</vICMS>'
		ElseIf cCsosn$"900"
			cString += '<modBC>0</modBC>'
			cString += '<vBC>'+ConvType(0,15,2)+'</vBC>'
			cString += '<pRedBC>'+ConvType(0,5,2)+'</pRedBC>'
			cString += '<pICMS>'+ConvType(0,5,2)+'</pICMS>'
			cString += '<vICMS>'+ConvType(0,15,2)+'</vICMS>'
		Endif
	
		If cCsosn$"201,202,203,900" .AND. Len(aICMSST)> 0
			cString += '<modBCST>'+ConvType(IIF(Empty(aICMSST[03]), "3", aICMSST[03]))+'</modBCST>'
			cString += '<pmvast>'+ConvType(aICMSST[08],5,2)+'</pmvast>'
			cString += '<pRedBCST>'+ConvType(aICMSST[04],5,2)+'</pRedBCST>'
			cString += '<vBCST>'+ConvType(aICMSST[05],15,2)+'</vBCST>'
			cString += '<pICMSST>'+ConvType(aICMSST[06],5,2)+'</pICMSST>'
			cString += '<vICMSST>'+ConvType(aICMSST[07],15,2)+'</vICMSST>'
		Elseif cCsosn$"201,202,203,900"
			cString += '<modBCST>0</modBCST>'
			cString += '<vBCST>'+ConvType(0,15,2)+'</vBCST>'
			cString += '<pICMSST>'+ConvType(0,5,2)+'</pICMSST>'
			cString += '<vICMSST>'+ConvType(0,15,2)+'</vICMSST>'
		Endif
	
		If cCsosn$"500"
			If aCST[01] = "60" .AND. cTipo=="1"	.And. aProd[32] == "1"
				SPEDRastro(aProd[02],aProd[31],aProd[19],@nBaseIcm,@nValICM)      
		 		If nBaseIcm > 0 .And. cFilEst == "SP" .And. aDest[09] == "SP"
		   			cString += '<vBCSTRet>'+ConvType( aProd[09] * nBaseIcm,15,2)+'</vBCSTRet>' 
	   			Else
					cString += '<vBCSTRet>'+ConvType(0,15,2)+'</vBCSTRet>'
				Endif
		   		If nValICM > 0 .And. cFilEst == "SP" .And. aDest[09] == "SP"
			   		cString += '<vICMSSTRet>'+ConvType(aProd[09] * nValICM,15,2)+'</vICMSSTRet>
		   		Else
			  		cString += '<vICMSSTRet>'+ConvType(0,15,2)+'</vICMSSTRet>
		   		Endif 
			Else 
				cString += '<vBCSTRet>'+ConvType(0,15,2)+'</vBCSTRet>'
				cString += '<vICMSSTRet>'+ConvType(0,15,2)+'</vICMSSTRet>' 
		    Endif	  	
		Endif	
		If cCsosn$"101,201,900"
			nPIcsn := GetMv("MV_ALICMSN")
			cString += ' <pCredSN>'+ConvType(nPIcsn,5,2)+'</pCredSN>'
			cString += '<vCredICMSSN>'+ConvType(nValIcsn,15,2)+'</vCredICMSSN>'
		Endif
		cString += '</Tributo>'
		cString += '</imposto>'
	Else
		cString += '<imposto>'
		cString += '<codigo>ICMS</codigo>'
		If Len(aIcms)>0	
			cString += '<cpl>'
			cString += '<orig>'+ConvType(aICMS[01])+'</orig>'
			cString += '</cpl>'
			cString += '<Tributo>'
			// No caso de diferimento (CST 51) o cliente que deverá escolher a opção 90
			//   caso esteja utilizando a versão 2.00 da NF-e, enquanto não houver adequação.
			// o sistema não pode forçar o CST 90
			cString += '<CST>'+ConvType(aICMS[02])+'</CST>'
			
	   		If(aCST[1] $ '40,41,50' .And. cVerAmb >= "2.00")
	   			cString += '<vBC>0</vBC>'     
				cString += '<motDesICMS>'+ConvType(aICMS[11])+'</motDesICMS>'
				If aICMS[07] > 0
					cMensDeson := cValtoChar(ConvType(aICMS[07],15,2))
					If !Empty(aProd[23])
						aprod[23] += ". "
					EndIf
					aProd[23] += ConvType("Valor Dispensado R$ "+ cMensDeson ;
								+", Motivo da Desoneracao do ICMS: "+aICMS[11] ;
								+".(Ajuste SINIEF 25/12, efeitos a partir de 20.12.12)")
				EndIf
			Else
				//se for complemento de icms e ver 2.0
				//calculo a base de calculo
				If SF2->F2_TIPO == "6" .And. Val(cVerAmb) >= 2
					nBasIcm := aICMS[07] / ( aICMS[06] / 100 ) 
					cString += '<vBC>'+ConvType(nBasIcm,15,2)+'</vBC>'
				Else
					cString += '<vBC>'+ConvType(aICMS[05],15,2)+'</vBC>'
				EndIf
	   		EndIf	
			
			cString += '<modBC>'+ConvType(aICMS[03])+'</modBC>'
			If cVerAmb >= "3.10"
	    		cString += '<pRedBC>'+ConvType(aICMS[04],8,4)+'</pRedBC>'
			Else
				cString += '<pRedBC>'+ConvType(aICMS[04],5,2)+'</pRedBC>'
			EndIf
			If cVerAmb >= "3.10"
				cString += '<aliquota>'+ConvType(aICMS[06],7,4)+'</aliquota>'
			Else
				cString += '<aliquota>'+ConvType(aICMS[06],5,2)+'</aliquota>'
			EndIf	
			If cVerAmb >= "3.10" .and. aCST[1] $ '51'
				If aICMS[17] == "3"
					cString += '<vICMSOp>'+ConvType(aICMS[07]+(aICMS[05]*aICMS[06]/100*aICMS[12]/100),15,2)+'</vICMSOp>'
					cString += '<pDif>'+ConvType(aICMS[12],8,4)+'</pDif>'
					cString += '<vICMSDif>'+ConvType(aICMS[05]*aICMS[06]/100*aICMS[12]/100,15,2)+'</vICMSDif>'
					cString += '<valor>'+ConvType(aICMS[07],15,2)+'</valor>'
				Else
					cString += '<vICMSOp>'+ConvType(aICMS[07],15,2)+'</vICMSOp>'
					cString += '<pDif>'+ConvType(aICMS[12],8,4)+'</pDif>'
					cString += '<vICMSDif>'+ConvType(aICMS[07]*aICMS[12]/100,15,2)+'</vICMSDif>'
					cString += '<valor>'+ConvType(aICMS[07]-aICMS[12]*aICMS[07]/100,15,2)+'</valor>'
				EndIf
			Else				
				cString += '<valor>'+ConvType(aICMS[07],15,2)+'</valor>'					
			EndIf
			If cVerAmb >= "3.10"
				cString += '<qtrib>'+ConvType(aICMS[09],16,4)+'</qtrib>'
			Else
				cString += '<qtrib>'+ConvType(aICMS[09],16,5)+'</qtrib>'
			EndIf	
			cString += '<vltrib>'+ConvType(aICMS[10],15,4)+'</vltrib>'
			cString += '</Tributo>'
		Else
			cString += '<cpl>'
			cString += '<orig>'+ConvType(aCST[02])+'</orig>'
			cString += '</cpl>'
			cString += '<Tributo>'
			cString += '<CST>'+ConvType(aCST[01])+'</CST>'	
			cString += '<modBC>'+ConvType(3)+'</modBC>'
			cString += '<pRedBC>'+ConvType(0,5,2)+'</pRedBC>'
			cString += '<vBC>'+ConvType(0,15,2)+'</vBC>'
			cString += '<aliquota>'+ConvType(0,5,2)+'</aliquota>'
			cString += '<valor>'+ConvType(0,15,2)+'</valor>'
			cString += '<qtrib>'+ConvType(0,16,5)+'</qtrib>'
			cString += '<vltrib>'+ConvType(0,15,4)+'</vltrib>'
			cString += '</Tributo>'
		EndIf
		cString += '</imposto>'
	EndIf
	If lImpNF
		If Len(aDI)>0
			nCount := aScan(aDi, {|aArray| aArray[8] == aProd[01]})
			If nCount > 0
				cString += '<imposto>'
				cString += '<codigo>II</codigo>'
				cString += '<Tributo>'
				cString += '<vBC>'      +ConvType(aDI[nCount,13],15,2)+'</vBC>'
				cString += '<Valor>'    +ConvType(aDI[nCount,14],15,2)+'</Valor>'
				cString += '</Tributo>'			
				cString += '<cpl>'
				cString += '<vDespAdu>' +ConvType(aDI[nCount,11],15,2)+'</vDespAdu>'
				cString += '<vIOF>'     +ConvType(aDI[nCount,12],15,2)+'</vIOF>'
				cString += '</cpl>'						
				cString += '</imposto>'	
			EndIf
		EndIf
	EndIf
	If Len(aIcmsST)>0	
		cString += '<imposto>'
		cString += '<codigo>ICMSST</codigo>'
		cString += '<cpl>'    
		cString += '<pmvast>'+ConvType(aICMSST[08],5,2)+'</pmvast>'
		cString += '</cpl>'
		cString += '<Tributo>'
		cString += '<CST>'+ConvType(aICMSST[02])+'</CST>'	
		cString += '<modBC>'+ConvType(IIF(Empty(aICMSST[03]), "0", aICMSST[03]))+'</modBC>'
		cString += '<pRedBC>'+ConvType(aICMSST[04],5,2)+'</pRedBC>'
		cString += '<vBC>'+ConvType(aICMSST[05],15,2)+'</vBC>'
		cString += '<aliquota>'+ConvType(aICMSST[06],5,2)+'</aliquota>'
		cString += '<valor>'+ConvType(aICMSST[07],15,2)+'</valor>'
		cString += '<qtrib>'+ConvType(aICMSST[09],16,5)+'</qtrib>'
		cString += '<vltrib>'+ConvType(aICMSST[10],15,4)+'</vltrib>'
		cString += '</Tributo>'
		cString += '</imposto>'
	ELse
		cString += '<imposto>'
		cString += '<codigo>ICMSST</codigo>'
		cString += '<cpl>'
		cString += '<pmvast>0</pmvast>'
		cString += '</cpl>'
		cString += '<Tributo>'
		cString += '<CST>'+ConvType(aCST[01])+'</CST>' 
		If aCST[01] = "60" .AND. cTipo=="1"		
			SPEDRastro(aProd[02],aProd[31],aProd[19],@nBaseIcm,@nValICM)      
			If nBaseIcm > 0 .and. nValICM>0				
		   		If Len(cMensCli) > 0 .And. SubStr(cMensCli, Len(cMensCli), 1) <> " "
					cMensCli += " " +CRLF
				EndIf
				If aProd[32] == "1"  .And. cFilEst == "SP"	.And. aDest[09] == "SP"								
					cMensCli += "Imposto Recolhido por Substituição - Artigo 274 do RICMS (Lei 6.374/89, art.67,Paragrafo 1o., e Ajuste SINIEF-4/93',cláusa terceira, na redação do Ajuste SINIEF-1/94) 'Cod.Produto:   " +ALLTRIM(ConvType(aProd[02]))+" '   Valor da Base de ST: R$ " +ALLTRIM ( Transform( aProd[09] * nBaseIcm, "@ze 9,999,999,999,999.99" ) ) + "  Valor de ICMS ST: R$  "+ALLTRIM ( Transform( aProd[09] * nValICM, "@ze 9,999,999,999,999.99" ) ) + "  "
				EndIf
	        EndIf
	   		cString += '<modBC>0</modBC>'
			cString += '<pRedBC>'+ConvType(0,5,2)+'</pRedBC>'
		Else
			cString += '<modBC>0</modBC>'
			cString += '<pRedBC>'+ConvType(0,5,2)+'</pRedBC>'	
		Endif	
		If nBaseIcm > 0 .And. cFilEst == "SP" .And. aDest[09] == "SP" .And. aCST[01] = "60"	.And. aProd[32] == "1"
			cString += '<vBC>'+ConvType(aProd[09] * nBaseIcm,15,2)+'</vBC>' 
		Else
			cString += '<vBC>'+ConvType(0,15,2)+'</vBC>'
		Endif
		cString += '<aliquota>'+ConvType(0,5,2)+'</aliquota>'
		If nValICM > 0 .And. cFilEst == "SP" .And. aDest[09] == "SP" .And. aCST[01] = "60" .And. aProd[32] == "1"	
			cString += '<valor>'+ConvType(aProd[09] * nValICM,15,2)+'</valor>'
		Else
			cString += '<valor>'+ConvType(0,15,2)+'</valor>'
		Endif   
		cString += '<qtrib>'+ConvType(0,16,5)+'</qtrib>'
		cString += '<vltrib>'+ConvType(0,15,4)+'</vltrib>'
		cString += '</Tributo>'
		cString += '</imposto>'
	EndIf
	If Len(aIPI)>0 
		cString += '<imposto>'
		cString += '<codigo>IPI</codigo>'
		cString += '<cpl>'
		cString += NfeTag('<clEnq>',ConvType(AIPI[01]))
		cString += NfeTag('<cSelo>',ConvType(AIPI[02]))
		cString += NfeTag('<qSelo>',ConvType(AIPI[03]))
		cString += NfeTag('<cEnq>' ,ConvType(AIPI[04]))
		cString += '</cpl>'
		cString += '<Tributo>'
		cString += '<CST>'+ConvType(AIPI[05])+'</CST>'
		cString += '<modBC>'+ConvType(AIPI[11])+'</modBC>'
		cString += '<pRedBC>'+ConvType(AIPI[12],5,2)+'</pRedBC>'
			If SF2->F2_TIPO <> "7" .And. Empty( AIPI[09] ) .And. !Empty( aIpi[10] )
				cSTring += '<qUnid>' + ConvType( aProd[09] , 15, 4 ) + '</qUnid>'
				cString += '<vUnid>' + ConvType( aIpi[10] / aProd[09], 15,4 ) + '</vUnid>'
				cString += '<vBC>'  +ConvType(0,15,2)+'</vBC>'
				cString += '<aliquota>'+ConvType(0,5,2)+'</aliquota>'
			Else
			//se for complemento de ipi e ver 2.0
				If SF2->F2_TIPO == "7" .And. Val(cVerAmb) >= 2
					nBasIpi := AIPI[10] / ( AIPI[09] / 100 ) 
					cString += '<vBC>'  +ConvType(nBasIpi,15,2)+'</vBC>'
				Else
					cString += '<vBC>'  +ConvType(AIPI[06],15,2)+'</vBC>'
				EndIf
				cString += '<aliquota>'+ConvType(AIPI[09],5,2)+'</aliquota>'
				If AIPI[09] == 0
					cString += '<vlTrib>'+ConvType(AIPI[08],15,4)+'</vlTrib>'
				EndIf
			EndIf
		cString += '<qTrib>'+ConvType(AIPI[07],16,5)+'</qTrib>'
		cString += '<valor>'+ConvType(AIPI[10],15,2)+'</valor>'
		cString += '</Tributo>'
		cString += '</imposto>'
	EndIf
	If Len(aPIS)>0 .And. (!Empty(aPIS[01]) .Or. aPIS[06] > 0)
		cString += '<imposto>'
		cString += '<codigo>PIS</codigo>'
		cString += '<Tributo>'
		cString += '<CST>'+aPIS[01]+'</CST>'
		cString += '<modBC></modBC>'
		cString += '<pRedBC></pRedBC>'
		cString += '<vBC>'+ConvType(aPIS[02],15,2)+'</vBC>'
		cString += '<aliquota>'+ConvType(aPIS[03],5,2)+'</aliquota>'
		cString += '<vlTrib>'+ConvType(aPIS[06],15,4)+'</vlTrib>'
		cString += '<qTrib>'+ConvType(aPIS[05],16,5)+'</qTrib>'
		cString += '<valor>'+ConvType(aPIS[04],15,2)+'</valor>'
		cString += '</Tributo>'
		cString += '</imposto>'
	EndIf
	If Len(aPISST)>0
		cString += '<imposto>'
		cString += '<codigo>PISST</codigo>'
		cString += '<Tributo>'
		cString += '<CST>'+aPISST[01]+'</CST>'
		cString += '<modBC></modBC>'
		cString += '<pRedBC></pRedBC>'
		cString += '<vBC>'+ConvType(aPISST[02],15,2)+'</vBC>'
		cString += '<aliquota>'+ConvType(aPISST[03],5,2)+'</aliquota>'
		cString += '<vlTrib>'+ConvType(aPISST[06],15,4)+'</vlTrib>'
		cString += '<qTrib>'+ConvType(aPISST[05],16,5)+'</qTrib>'
		cString += '<valor>'+ConvType(aPISST[04],15,2)+'</valor>'
		cString += '</Tributo>'
		cString += '</imposto>'
	EndIf
	If Len(aCOFINS)>0 .And. (!Empty(aCOFINS[01]) .Or. aCOFINS[06] > 0)
		cString += '<imposto>'
		cString += '<codigo>COFINS</codigo>'
		cString += '<Tributo>'
		cString += '<CST>'+aCOFINS[01]+'</CST>'
		cString += '<modBC></modBC>'
		cString += '<pRedBC></pRedBC>'
		cString += '<vBC>'+ConvType(aCOFINS[02],15,2)+'</vBC>'
		cString += '<aliquota>'+ConvType(aCOFINS[03],5,2)+'</aliquota>'
		cString += '<vlTrib>'+ConvType(aCOFINS[06],15,4)+'</vlTrib>'
		cString += '<qTrib>'+ConvType(aCOFINS[05],16,5)+'</qTrib>'
		cString += '<valor>'+ConvType(aCOFINS[04],15,2)+'</valor>'
		cString += '</Tributo>'
		cString += '</imposto>'
	EndIf
	If Len(aCOFINSST)>0
		cString += '<imposto>'
		cString += '<codigo>COFINSST</codigo>'	
		cString += '<Tributo>'
		cString += '<CST>'+aCOFINSST[01]+'</CST>'
		cString += '<modBC></modBC>'
		cString += '<pRedBC></pRedBC>'
		cString += '<vBC>'+ConvType(aCOFINSST[02],15,2)+'</vBC>'
		cString += '<aliquota>'+ConvType(aCOFINSST[03],5,2)+'</aliquota>'
		cString += '<vlTrib>'+ConvType(aCOFINSST[06],15,4)+'</vlTrib>'
		cString += '<qTrib>'+ConvType(aCOFINSST[05],16,5)+'</qTrib>'
		cString += '<valor>'+ConvType(aCOFINSST[04],15,2)+'</valor>'
		cString += '</Tributo>'
		cString += '</imposto>'
	EndIf
	
	/* Para os casos em que não há calculo de ICMS, o grupo ICMSUFDEST deve ser gerado com valores zerados, para
		não apresentar a rejeição 694: Não informado o grupo de ICMS para a UF de destino [nItem:999].
		Apenas as tags pICMSUInter e pICMSInterPart devem ser geradas com valores para não apresentar erro de schema
	*/
	If cTipo $ "1|6" .And. (Len(aICMS) == 0 .Or. aICMS[18] != "1") .And. aProd[37] .And. Empty(aDest[14]) .And. cFilEst != aDest[09] .And. VldANP(aProd[17]) 
			cString += '<imposto>'
			cString += '<codigo>ICMSUFDest</codigo>'
			cString += '<Tributo>'
			cString += '<VBC>'+ConvType(0,15,2)+'</VBC>' //vBCUFDest
			cString += '<pFCPUF>'+ConvType(0,7,4)+'</pFCPUF>' //pFCPUFDest
			cString += '<Aliquota>'+ConvType(0,7,4)+'</Aliquota>' //pICMSUFDest
			cString += '<AliquotaInter>'+ConvType(aProd[47],6,2)+'</AliquotaInter>' //pICMSInter
			cString += '<pICMSInter>'+ConvType(ICMSInPart(),7,4)+'</pICMSInter>'//pICMSInterPart
			cString += '<ValorFCP>'+ConvType(0,15,2)+'</ValorFCP>' //vFCPUFDest
			cString += '<ValorICMSDes>'+ConvType(0,15,2)+'</ValorICMSDes>' //vICMSUFDest
			cString += '<ValorICMSRem>'+ConvType(0,15,2)+'</ValorICMSRem>' //vICMSUFRemet
			cString += '</Tributo>'
			cString += '</imposto>'
	EndIf
	
	//Nota fiscal de saída, Calcula ICMS, consumidor final, dest. não contribuinte, estado destino diferente do estado de origem e validação do codigo ANP, se preenchido.
	If cTipo $ "1|6" .And. Len(aICMS) > 0 .And. (aProd[37] .Or. aNota[5] == "6") .And. Empty(aDest[14]) .And. cFilEst != aDest[09] .And. VldANP(aProd[17]) .And. aICMS[18] == "1" 
		nValFCP := aICMS[13]*(aICMS[15]/100)
		nValICMDes := ValICMDes(aICMS)
		nValICMRem := ValICMRem(aICMS)
		cString += '<imposto>'
		cString += '<codigo>ICMSUFDest</codigo>'
		cString += '<Tributo>'
		cString += NfeTag('<VBC>',ConvType(aICMS[13],15,2))
		cString += NfeTag('<pFCPUF>',ConvType(aICMS[15],15,2))
		cString += NfeTag('<Aliquota>',ConvType(aICMS[14]))
		cString += NfeTag('<AliquotaInter>',ConvType(aProd[47]))
		cString += NfeTag('<pICMSInter>',ConvType(ICMSInPart()))
		cString += NfeTag('<ValorFCP>',ConvType(nValFCP,15,2))
		cString += NfeTag('<ValorICMSDes>',ConvType(nValICMDes,15,2))
		cString += NfeTag('<ValorICMSRem>',ConvType(nValICMRem,15,2))
		cString += '</Tributo>'
		cString += '</imposto>'
	EndIf
Else
	If cFilCodMun == "5300108" .And. cTipo == "1" .OR. GetMV("MV_ALIQRED")
		If Len(aCOFINS)>0 .And. (!Empty(aCOFINS[01]) .Or. aCOFINS[06] > 0)
			cString += '<imposto>'
			cString += '<codigo>COFINS</codigo>'
			cString += '<Tributo>'
			cString += '<CST>'+aCOFINS[01]+'</CST>'
			cString += '<modBC></modBC>'
			cString += '<pRedBC></pRedBC>'
			cString += '<vBC>'+ConvType(aCOFINS[02],15,2)+'</vBC>'
			cString += '<aliquota>'+ConvType(aCOFINS[03],5,2)+'</aliquota>'
			cString += '<vlTrib>'+ConvType(aCOFINS[06],15,4)+'</vlTrib>'
			cString += '<qTrib>'+ConvType(aCOFINS[05],16,5)+'</qTrib>'
			cString += '<valor>'+ConvType(aCOFINS[04],15,2)+'</valor>'
			cString += '</Tributo>'
			cString += '</imposto>'
		EndIf
		If Len(aPIS)>0 .And. (!Empty(aPIS[01]) .Or. aPIS[06] > 0)
		cString += '<imposto>'
			cString += '<codigo>PIS</codigo>'
		cString += '<Tributo>'
			cString += '<CST>'+aPIS[01]+'</CST>'
		cString += '<modBC></modBC>'
		cString += '<pRedBC></pRedBC>'
			cString += '<vBC>'+ConvType(aPIS[02],15,2)+'</vBC>'
			cString += '<aliquota>'+ConvType(aPIS[03],5,2)+'</aliquota>'
			cString += '<vlTrib>'+ConvType(aPIS[06],15,4)+'</vlTrib>'
			cString += '<qTrib>'+ConvType(aPIS[05],16,5)+'</qTrib>'
			cString += '<valor>'+ConvType(aPIS[04],15,2)+'</valor>'
		cString += '</Tributo>'
			cString += '</imposto>'
		EndIf
	EndIf
	If Len(aISSQN)>0
		cString += '<imposto>'
		cString += '<codigo>ISS</codigo>'
		cString += '<Tributo>'		
		cString += '<vBC>'+ConvType(aISSQN[01],15,2)+'</vBC>'
		cString += '<aliquota>'+ConvType(aISSQN[02],5,2)+'</aliquota>'
		cString += '<Valor>'+ConvType(aISSQN[03],15,4)+'</Valor>'
		If cVerAmb >= "3.10"
			cString += NfeTag('<deducao>',ConvType(0,15,2))//SF3->F3_ISSSUB + SF3->F3_ISSMAT
			cString += NfeTag('<outro>',ConvType(0,15,2))//atualmente nao existe valor de Outras retencoes 
			cString += NfeTag('<descIncond>',ConvType(0,15,2))//atualmente nao existe valor de Desconto Incondicionado
			cString += NfeTag('<descCond>',ConvType(0,15,2))//atualmente nao existe valor de Desconto condicionado
			cString += NfeTag('<Issret>',ConvType(aISSQN[09],15,2))
		EndIf
		cString += '</Tributo>'
		cString += '<cpl>'
		cString += '<cmunfg>'+aISSQN[04]+'</cmunfg>'	
		cString += '<clistserv>'+AllTrim(aISSQN[05])+'</clistserv>' 
		If cVerAmb >= "3.10"
			cString += '<Indiss>' + aISSQN[08] + '</Indiss>'
			cString += NfeTag('<codserv>',ConvType(aProd[42],20))//B1_TRIBMUN
			cString += NfeTag('<cmunInc>',aISSQN[04])
			cString += NfeTag('<codpais>',aDest[11])
			cString += NfeTag('<processo>',ConvType(" ",30))
			cString += '<incentivo>'+ConvType(cMVINCEFIS,1)+'</incentivo>'
		Else
			cString += '<cSitTrib>'+ConvType(aISSQN[06])+'</cSitTrib>'
		EndIf			 	
		cString += '</cpl>'		
		cString += '</imposto>'
	
	EndIf
Endif

If Len(aProd) >=  23
	cString += '<infadprod>'+ConvType(aProd[23],500)+'</infadprod>'    	
EndIf

cString += '</det>'    
Return(cString)

Static Function NfeTotal(aTotal,aRet,cVerAmb,aISSQN,aNota)

Local cString:=""
Local nX     := 0

cString += '<total>'
cString += '<despesa>'+ConvType(aTotal[01],15,2)+'</despesa>'
cString += '<vNF>'+ConvType(aTotal[02],15,2)+'</vNF>'
If cVerAmb >= "3.10" .and. Len(aISSQN)>0
	cString += '<dCompet>'+Strtran(ConvType(aNota[03]),"-","")+'</dCompet>'
EndIf
If Len(aRet)>0
	For nX := 1 To Len(aRet)
		cString += '<TributoRetido>'
		cString += NfeTag('<codigo>' ,ConvType(aRet[nX,01],15,2))
		cString += NfeTag('<BC>'     ,ConvType(aRet[nX,02],15,2))
		cString += NfeTag('<valor>',ConvType(aRet[nX,03],15,2))
		cString += '</TributoRetido>'
	Next nX
EndIf
cString += '</total>'
Return(cString)

Static Function NfeTransp(cModFrete,aTransp,aImp,aVeiculo,aReboque,aVol)
           
//Local nX := 0
Local cString := ""

DEFAULT aTransp := {}
DEFAULT aImp    := {}
DEFAULT aVeiculo:= {}
DEFAULT aReboque:= {}
DEFAULT aVol    := {}

cString += '<transp>'
cString += '<modFrete>'+cModFrete+'</modFrete>'
If Len(aTransp)>0
	cString += '<transporta>'
		If Len(aTransp[01])==14
			cString += NfeTag('<CNPJ>',aTransp[01])
		ElseIf Len(aTransp[01])<>0
			cString += NfeTag('<CPF>',aTransp[01])
		EndIf
		cString += NfeTag('<Nome>' ,ConvType(aTransp[02]))
		cString += NfeTag('<IE>'    ,aTransp[03])
		cString += NfeTag('<Ender>',ConvType(aTransp[04]))
		cString += NfeTag('<Mun>'  ,ConvType(aTransp[05]))
		cString += NfeTag('<UF>'    ,ConvType(aTransp[06]))
	cString += '</transporta>'
	If Len(aImp)>0 //Ver Fisco
		cString += '<retTransp>'
		cString += '<codigo>ICMS<codigo>'
		cString += '<Cpl>'
		cString += '<vServ>'+ConvType(aImp[01],15,2)+'</vServ>'
		cString += '<CFOP>'+ConvType(aImp[02])+'</CFOP>'
		cString += '<cMunFG>'+aImp[03]+'</cMunFG>'		
		cString += '</Cpl>'
		cString += '<CST>'+aImp[04]+'</CST>'
		cString += '<MODBC>'+aImp[05]+'</MODBC>'
		cString += '<PREDBC>'+ConvType(aImp[06],5,2)+'</PREDBC>'
		cString += '<VBC>'+ConvType(aImp[07],15,2)+'</VBC>'
		cString += '<aliquota>'+ConvType(aImp[08],5,2)+'</aliquota>'
		cString += '<vltrib>'+ConvType(aImp[09],15,4)+'</vltrib>'
		cString += '<qtrib>'+ConvType(aImp[10],16,5)+'</qtrib>'
		cString += '<valor>'+ConvType(aImp[11],15,2)+'</valor>'
		cString += '</retTransp>'
	EndIf
	If Len(aVeiculo)>0
		cString += '<veicTransp>'
			cString += '<placa>'+ConvType(aVeiculo[01])+'</placa>'
			cString += '<UF>'   +ConvType(aVeiculo[02])+'</UF>'
			cString += NfeTag('<RNTC>',ConvType(aVeiculo[03]))
		cString += '</veicTransp>'
	EndIf
	If Len(aReboque)>0
		cString += '<reboque>'
			cString += '<placa>'+ConvType(aReboque[01])+'</placa>'
			cString += '<UF>'   +ConvType(aReboque[02])+'</UF>'
			cString += NfeTag('<RNTC>',ConvType(aReboque[03]))
		cString += '</reboque>'
	EndIf	
	/*For nX := 1 To Len(aVol)		
		cString += '<vol>'
			cString += NfeTag('<qVol>',ConvType(aVol[nX][02]))
			cString += NfeTag('<esp>' ,ConvType(aVol[nX][01],15,0))
			cString += '<marca>' +aVol[03]+'</marca>'
			//cString += '<nVol>'  +aVol[04]+'</nVol>'
			cString += NfeTag('<pesoL>' ,ConvType(aVol[nX][04],15,3))
			cString += NfeTag('<pesoB>' ,ConvType(aVol[nX][05],15,3))
			//cString += '<nLacre>'+aVol[07]+'</nLacre>'
		cString += '</vol>
	Next nX*/   
EndIf
If !Empty(aVol[02])
cString += '<vol>'
	cString += NfeTag('<qVol>',ConvType(aVol[02]))
	cString += NfeTag('<esp>' ,ConvType(aVol[01],20,0))
	cString += '<marca>' +aVol[03]+'</marca>'
	cString += '<nVol>' +aVol[06]+'</nVol>'
	cString += NfeTag('<pesoL>' ,ConvType(aVol[04],15,3))
	cString += NfeTag('<pesoB>' ,ConvType(aVol[05],15,3))
	//cString += '<nLacre>'+aVol[07]+'</nLacre>'
cString += '</vol>
EndIf
cString += '</transp>'
Return(cString)

Static Function NfeCob(aDupl)

Local cString := ""

Local nX := 0                  
If Len(aDupl)>0
	cString += '<cobr>'
	For nX := 1 To Len(aDupl)
		cString += '<dup>'
		cString += '<Dup>'+ConvType(aDupl[nX][01])+'</Dup>'
		cString += '<dtVenc>'+ConvType(aDupl[nX][02])+'</dtVenc>'
		cString += '<vDup>'+ConvType(aDupl[nX][03],15,2)+'</vDup>'
		cString += '</dup>'
	Next nX	
	cString += '</cobr>'
EndIf

Return(cString)

Static Function NfeInfAd(cMsgCli,cMsgFis,aPedido,aMotCont,aExp)

Local cString   := ""
DEFAULT aPedido := {}
DEFAULT cMsgFis := ""

If Len(cMsgFis)>0 .Or. Len(cMsgCli)>0
	cString += '<infAdic>'
	If Len(cMsgFis)>0
		cString += '<Fisco>'+ConvType(cMsgFis,Len(cMsgFis))+'</Fisco>'
	EndIf
	If Len(cMsgCli)>0
		cString += '<Cpl>'+ConvType(cMsgCli,Len(cMsgCli))
		
		If Len(aMotCont)>0
            //cString += ConvType("DANFE emitida em contingencia devido a problemas técnicos - será necessária a substituição.",Len("DANFE emitida em contingencia devido a problemas técnicos - será necessária a substituição."))+" "
			cString += "Motivo da contingencia: "+ConvType(aMotivoCont[1],Len(aMotivoCont[1]))+", com "
			cString += ConvType("inicío em",Len("inicío em"))+" "+StrZero(Day(aMotivoCont[2]),2)+"/"+StrZero(Month(aMotivoCont[2]),2)+"/"+StrZero(Year(aMotivoCont[2]),4)+" "
			cString += ConvType("às",2)+" "+ConvType(aMotivoCont[3],Len(aMotivoCont[3]))+"."
		EndIf
		cString +='</Cpl>'
	EndIf
	cString += '</infAdic>'
EndIf
If Len(aExp)>0
	cString += '<exporta>'
	cString += '<UFEmbarq>'+ConvType( aExp[01][1] )+ '</UFEmbarq>'
	cString += '<locembarq>'+ConvType(aExp[02][1] )+ '</locembarq>'
	cString += '</exporta>'	
EndIf

If Len(aPedido)>0
	cString += '<compra>'
	cString += '<nEmp>'+aPedido[01]+'</nEmp>'
	cString += '<Pedido>'+aPedido[02]+'</Pedido>'
	cString += '<Contrato>'+aPedido[03]+'</Contrato>'
	cString += '</compra>'
EndIf	

Return(cString)

Static Function ConvType(xValor,nTam,nDec)

Local cNovo := ""
DEFAULT nDec := 0
Do Case
	Case ValType(xValor)=="N"
		If xValor <> 0
			cNovo := AllTrim(Str(xValor,nTam,nDec))	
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
		cNovo := AllTrim(XmlScape(cNovo))
EndCase
Return(cNovo)

Static Function XmlScape(cTexto)
Local cRet := StrTran(cTexto, "<", "") //TODO: Esperar o TSS corrigir e trocar por "&lt;")
cRet := StrTran(cRet, ">", "") //TODO: Esperar o TSS corrigir e trocar por "&gt;")

Return cRet

Static Function Inverte(uCpo)

Local cCpo	:= uCpo
Local cRet	:= ""
Local cByte	:= ""
Local nAsc	:= 0
Local nI		:= 0
Local aChar	:= {}
Local nDiv	:= 0


Aadd(aChar,	{"0", "9"})
Aadd(aChar,	{"1", "8"})
Aadd(aChar,	{"2", "7"})
Aadd(aChar,	{"3", "6"})
Aadd(aChar,	{"4", "5"})
Aadd(aChar,	{"5", "4"})
Aadd(aChar,	{"6", "3"})
Aadd(aChar,	{"7", "2"})
Aadd(aChar,	{"8", "1"})
Aadd(aChar,	{"9", "0"})

For nI:= 1 to Len(cCpo)
   cByte := Upper(Subs(cCpo,nI,1))
   If (Asc(cByte) >= 48 .And. Asc(cByte) <= 57) .Or. ;	// 0 a 9
   		(Asc(cByte) >= 65 .And. Asc(cByte) <= 90) .Or. ;	// A a Z
   		Empty(cByte)	// " "
	   nAsc	:= Ascan(aChar,{|x| x[1] == cByte})
   	If nAsc > 0
   		cRet := cRet + aChar[nAsc,2]	// Funcao Inverte e chamada pelo rdmake de conversao
	   EndIf
	Else
		// Caracteres <> letras e numeros: mantem o caracter
		cRet := cRet + cByte
	EndIf
Next
Return(cRet)

Static Function NfeTag(cTag,cConteudo, lForce)
Local cRetorno := ""
Default lForce := .F.

If lForce .Or. !Empty(cConteudo) .Or. Val(AllTrim(cConteudo))<>0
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
If lContr .And. Empty(cRet)
	cRet := "ISENTO"
EndIf
If !lContr
	cRet := ""
EndIf
Return(cRet)



static FUNCTION NoAcento(cString)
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

Return cString

Static Function NFSeIde(aNotaServ,cNatOper,cTipoRPS,cModXml)
Local cString  := ""
Local cRegTrib := "6"//Verificar Rafael Almeida
Local cOptSimp := "2"
Local cIncCult := "2"

If "1"$cModXml //BH - ABRASF
	cString += '<InfRps>'
	cString += '<IdentificacaoRps>'
	cString += '<Numero>'+ConvType(Val(aNotaServ[02]),15)+'</Numero>'
	cString += '<Serie>'+ConvType(Val(aNotaServ[01]),3)+'</Serie>'             
	cString += '<Tipo>'+cTipoRPS+'</Tipo>'
	cString += '</IdentificacaoRps>' 
	cString += '<DataEmissao>'+ConvType(aNotaServ[03])+"T"+Time()+'</DataEmissao>
	cString += '<NaturezaOperacao>'+cNatOper+'</NaturezaOperacao>'
	cString += '<RegimeEspecialTributacao>'+cRegTrib+'</RegimeEspecialTributacao>'
	cString += '<OptanteSimplesNacional>'+cOptSimp+'</OptanteSimplesNacional>'
	cString += '<IncentivadorCultural>'+cIncCult+'</IncentivadorCultural>'
	cString += '<Status>'+"1"+'</Status>'
	//cString += '<RpsSubstituido>'
	//cString += '<Numero>'+ConvType(Val(aNotaServ[02]),15)+'</Numero>'
	//cString += '<Serie>'+AllTrim(aNotaServ[01])+'</Serie>'             
	//cString += '<Tipo>'+cTipoRPS+'</Tipo>'
	//cString += '</RpsSubstituido>' 
	
Else//ISSNET
	cString += '<tc:InfRps>'
	cString += '<tc:IdentificacaoRps>'
	cString += '<tc:Numero>'+ConvType(Val(aNotaServ[02]),15)+'</tc:Numero>'
	//cString += '<tc:Serie>'+'8'+'</tc:Serie>'             
	cString += '<tc:Serie>'+AllTrim(aNotaServ[01])+'</tc:Serie>'             
	cString += '<tc:Tipo>'+cTipoRPS+'</tc:Tipo>'
	cString += '</tc:IdentificacaoRps>' 
	cString += '<tc:DataEmissao>'+ConvType(aNotaServ[03])+"T"+Time()+'</tc:DataEmissao>
	cString += '<tc:NaturezaOperacao>'+cNatOper+'</tc:NaturezaOperacao>'
	cString += '<tc:RegimeEspecialTributacao>'+cRegTrib+'</tc:RegimeEspecialTributacao>'
	cString += '<tc:OptanteSimplesNacional>'+cOptSimp+'</tc:OptanteSimplesNacional>'
	cString += '<tc:IncentivadorCultural>'+cIncCult+'</tc:IncentivadorCultural>'
	cString += '<tc:Status>'+"1"+'</tc:Status>'
	//cString += '<tc:RpsSubstituido>'
	//cString += '<tc:Numero>'+ConvType(Val(aNotaServ[02]),15)+'</tc:Numero>'
	//cString += '<tc:Serie>'+AllTrim(aNotaServ[01])+'</tc:Serie>'             
	//cString += '<tc:Tipo>'+cTipoRPS+'</tc:Tipo>'
	//cString += '</tc:RpsSubstituido>' 
EndIf
Return( cString )

Static Function NFSeServ(aISSQN,aRet,nDed,nIssRet,cRetIss,cServ,cMunPres,cModXml)
Local cString    := ""
Local nBase      := 0
Local nValLiq    := 0
Local nOutRet    := 0

//Base de Cálculo 
nBase      := aISSQN[02]-nDed-aISSQN[06]
//Valor Líquido
nValLiq    := aISSQN[02]-aRet[06]-aISSQN[06]
//Outras retenções
nOutRet    := aRet[06]-aRet[05]-aRet[04]-aRet[03]-aRet[02]-aRet[01]

If nOutRet > 0
	nOutRet:= nOutRet-nIssRet
EndIf


If "1"$cModXml //BH - ABRASF
	cString += '<Servico>'
	cString += '<Valores>'
	cString += '<ValorServicos>'+ConvType(aISSQN[02],15,2)+'</ValorServicos>'
	cString += NfeTag('<ValorDeducoes>',ConvType(nDed,15,2))
	cString += NfeTag('<ValorPis>',ConvType(aRet[03],15,2))
	cString += NfeTag('<ValorCofins>',ConvType(aRet[04],15,2))
	cString += NfeTag('<ValorInss>',ConvType(aRet[05],15,2))
	cString += NfeTag('<ValorIr>',ConvType(aRet[01],15,2))
	cString += NfeTag('<ValorCsll>',ConvType(aRet[02],15,2))
	cString += '<IssRetido>'+cRetIss+'</IssRetido>'
	cString += NfeTag('<ValorIss>',ConvType((aISSQN[05]),15,2))
	cString += NfeTag('<ValorIssRetido>',ConvType(nIssRet,15,2))
	cString += NfeTag('<OutrasRetencoes>',ConvType(nOutRet,15,2))
	cString += '<BaseCalculo>'+ConvType(nBase,15,2)+'</BaseCalculo>'
	cString += NfeTag('<Aliquota>',ConvType(aISSQN[04],5,2))
	cString += NfeTag('<ValorLiquidoNfse>',ConvType(nValLiq,15,2))
	cString += NfeTag('<DescontoIncondicionado>',ConvType((aISSQN[06]),15,2))
	//cString += '<DescontoCondicionado>'++'</DescontoCondicionado>'
	cString += '</Valores>'
	//cString += '<ItemListaServico>'+ConvType(StrTran(aISSQN[01],".",""),4)+'</ItemListaServico>'
	cString += '<ItemListaServico>'+ConvType(aISSQN[01],5)+'</ItemListaServico>'
	//cString += '<ItemListaServico>11.01</ItemListaServico>'
	cString += NfeTag('<CodigoCnae>',ConvType(aISSQN[03],7))
	//cString += '<CodigoTributacaoMunicipio>'+'710'+'</CodigoTributacaoMunicipio>'
	cString += '<CodigoTributacaoMunicipio>'+ConvType(aISSQN[07],20)+'</CodigoTributacaoMunicipio>'
	//cString += '<CodigoTributacaoMunicipio>522310000</CodigoTributacaoMunicipio>'
	cString += '<Discriminacao>'+ConvType(cServ,2000)+'</Discriminacao>'
	cString += '<CodigoMunicipio>'+ConvType(cMunPres,7)+'</CodigoMunicipio>'
	cString += '</Servico>'
	
Else //ISSNET
	cString += '<tc:Servico>'
	cString += '<tc:Valores>'
	cString += '<tc:ValorServicos>'+ConvType(aISSQN[02],15,2)+'</tc:ValorServicos>'
	cString += NfeTag('<tc:ValorDeducoes>',ConvType(nDed,15,2))
	cString += NfeTag('<tc:ValorPis>',ConvType(aRet[03],15,2))
	cString += NfeTag('<tc:ValorCofins>',ConvType(aRet[04],15,2))
	cString += NfeTag('<tc:ValorInss>',ConvType(aRet[05],15,2))
	cString += NfeTag('<tc:ValorIr>',ConvType(aRet[01],15,2))
	cString += NfeTag('<tc:ValorCsll>',ConvType(aRet[02],15,2))
	cString += '<tc:IssRetido>'+cRetIss+'</tc:IssRetido>'
	cString += NfeTag('<tc:ValorIss>',ConvType((aISSQN[05]),15,2))
	cString += NfeTag('<tc:ValorIssRetido>',ConvType(nIssRet,15,2))
	cString += NfeTag('<tc:OutrasRetencoes>',ConvType(nOutRet,15,2))
	cString += '<tc:BaseCalculo>'+ConvType(nBase,15,2)+'</tc:BaseCalculo>'
	cString += NfeTag('<tc:Aliquota>',ConvType(aISSQN[04],5,2))
	cString += NfeTag('<tc:ValorLiquidoNfse>',ConvType(nValLiq,15,2))
	cString += NfeTag('<tc:DescontoIncondicionado>',ConvType((aISSQN[06]),15,2))
	//cString += '<tc:DescontoCondicionado>'++'</tc:DescontoCondicionado>'
	cString += '</tc:Valores>'
	//cString += '<tc:ItemListaServico>'+ConvType(StrTran(aISSQN[01],".",""),4)+'</tc:ItemListaServico>'
	cString += '<tc:ItemListaServico>'+ConvType(aISSQN[01],5)+'</tc:ItemListaServico>'
	cString += NfeTag('<tc:CodigoCnae>',ConvType(aISSQN[03],7))
	//cString += '<tc:CodigoTributacaoMunicipio>'+'710'+'</tc:CodigoTributacaoMunicipio>'
	cString += '<tc:CodigoTributacaoMunicipio>'+ConvType(aISSQN[07],20)+'</tc:CodigoTributacaoMunicipio>'
	cString += '<tc:Discriminacao>'+ConvType(cServ,2000)+'</tc:Discriminacao>'
	cString += '<tc:MunicipioPrestacaoServico>'+ConvType(cMunPres,7)+'</tc:MunicipioPrestacaoServico>'
	cString += '</tc:Servico>'
EndIf
Return(cString)

Static Function NFSePrest(cModXml)
Local cString    := ""

If "1"$cModXml //BH - ABRASF
	cString +='<Prestador>'
	cString += '<Cnpj>'+cFilCnpj+'</Cnpj>'
	cString += NfeTag('<InscricaoMunicipal>',ConvType(cFilIM))
	cString +='</Prestador>'
Else //ISSNET
	cString +='<tc:Prestador>'
	cString +='<tc:CpfCnpj>'
	cString += '<tc:Cnpj>'+cFilCnpj+'</tc:Cnpj>'
	cString +='</tc:CpfCnpj>'
	cString += NfeTag('<tc:InscricaoMunicipal>',ConvType(cFilIM))
	cString +='</tc:Prestador>'
EndIf
Return(cString)

Static Function NFSeTom(aDest,cModXml)

Local cInscMun :=""
Local cString  :=""


//Identifica Inscricao
If AllTrim(aDest[07])==AllTrim(cFilCodMun)
	cInscMun:=aDest[11]
EndIf

If "1"$cModXml //BH - ABRASF
	cString +='<Tomador>'
	cString +='<IdentificacaoTomador>'
	//Estrangeiro não manda a tag de CPFCNPJ
	If !"EX"$aDest[08]
		cString +='<CpfCnpj>'
			If "2"$cCPFCNPJ
				cString += NfeTag('<Cnpj>',ConvType(aDest[01]))
			Else
				cString += NfeTag('<Cpf>',ConvType(aDest[01]))
			EndIf
		cString +='</CpfCnpj>'
	EndIf
	cString += NfeTag('<InscricaoMunicipal>',ConvType(cInscMun))
	cString +='</IdentificacaoTomador>'
	cString += NfeTag('<RazaoSocial>',ConvType(aDest[02],115))
	
	cString +='<Endereco>'
	cString += NfeTag('<Endereco>',ConvType(aDest[03],125))
	cString += NfeTag('<Numero>',ConvType(aDest[04],10))
	cString += NfeTag('<Complemento>',ConvType(aDest[05],60))
	cString += NfeTag('<Bairro>',ConvType(aDest[06],60))
	cString += NfeTag('<CodigoMunicipio>',ConvType(aUF[aScan(aUF,{|x| x[1] == aDest[08]})][02]+aDest[07]))
	cString += NfeTag('<Uf>',ConvType(aDest[08]))
	cString += NfeTag('<Cep>',ConvType(aDest[09]))
	cString +='</Endereco>'
	
	cString +='<Contato>'
	//cString += NfeTag('<Telefone>',ConvType(aDest[10],11))
	cString += NfeTag('<Telefone>',AllTrim(ConvType(FisGetTel(aDest[10])[3],11)))
	cString += NfeTag('<Email>',ConvType(aDest[12],80))
	cString +='</Contato>'
	cString +='</Tomador>'
	
	//cString +='<Intermediario>'
	//cString += '<RazaoSocial>'+'</RazaoSocial>'
	//cString +='<CpfCnpj>'
	//cString += '<Cpf>'+'</Cpf>'
	//cString += '<Cnpj>'+'</Cnpj>'
	//cString +='</CpfCnpj>'
	//cString += '<InscricaoMunicipal>'+'</InscricaoMunicipal>'
	//cString +='</Intermediario>'
	
	//cString +='<Construcao>'
	//cString += '<CodigoObra>'+'</CodigoObra>'
	//cString += '<Art>'+'</Art>'  
	//cString +='</Construcao>'
	cString +='</InfRps>'
	
Else //ISSNET
	cString +='<tc:Tomador>'
	cString +='<tc:IdentificacaoTomador>'
	//Estrangeiro não manda a tag de CPFCNPJ
	If !"EX"$aDest[08]
		cString +='<tc:CpfCnpj>'
			If "2"$cCPFCNPJ
				cString += NfeTag('<tc:Cnpj>',ConvType(aDest[01]))
			Else
				cString += NfeTag('<tc:Cpf>',ConvType(aDest[01]))
			EndIf
		cString +='</tc:CpfCnpj>'
	EndIf
	cString += NfeTag('<tc:InscricaoMunicipal>',ConvType(cInscMun))
	cString +='</tc:IdentificacaoTomador>'
	cString += NfeTag('<tc:RazaoSocial>',ConvType(aDest[02],115))
	
	cString +='<tc:Endereco>'
	cString += NfeTag('<tc:Endereco>',ConvType(aDest[03],125))
	cString += NfeTag('<tc:Numero>',ConvType(aDest[04],10))
	cString += NfeTag('<tc:Complemento>',ConvType(aDest[05],60))
	cString += NfeTag('<tc:Bairro>',ConvType(aDest[06],60))
	//cString += NfeTag('<tc:Cidade>','999')
	cString += NfeTag('<tc:Cidade>',ConvType(aUF[aScan(aUF,{|x| x[1] == aDest[08]})][02]+aDest[07]))
	cString += NfeTag('<tc:Estado>',ConvType(aDest[08]))
	cString += NfeTag('<tc:Cep>',ConvType(aDest[09]))
	cString +='</tc:Endereco>'
	
	cString +='<tc:Contato>'
	cString += NfeTag('<tc:Telefone>',ConvType(aDest[10],11))
	cString += NfeTag('<tc:Email>',ConvType(aDest[12],80))
	cString +='</tc:Contato>'
	cString +='</tc:Tomador>'
	
	//cString +='<tc:Intermediario>'
	//cString += '<tc:RazaoSocial>'+'</tc:RazaoSocial>'
	//cString +='<tc:CpfCnpj>'
	//cString += '<tc:Cpf>'+'</tc:Cpf>'
	//cString += '<tc:Cnpj>'+'</tc:Cnpj>'
	//cString +='</tc:CpfCnpj>'
	//cString += '<tc:InscricaoMunicipal>'+'</tc:InscricaoMunicipal>'
	//cString +='</tc:Intermediario>'
	
	//cString +='<tc:Construcao>'
	//cString += '<tc:CodigoObra>'+'</tc:CodigoObra>'
	//cString += '<tc:Art>'+'</tc:Art>'  
	//cString +='</tc:Construcao>'
	cString +='</tc:InfRps>'
EndIf
Return(cString)

//-----------------------------------------------------------------------
/*/{Protheus.doc} SPEDRastro
Função o VALOR e BASE do ICMS retido com base no lote do produto.

@author Raphael Augusto Ferreira
@since 06/10/2012
@version 1.0 
/*/
//-----------------------------------------------------------------------

Static Function SPEDRastro(cProduto,cArmazem,cNumLote,nBaseIcm,nValICM) 

Local lRet := .F.
Local aOldReg := SD1->(GetArea())

Default nBaseIcm 	:= 0
Default nValICM 	:= 0

DbSelectArea("SD1")
DbSetOrder(10) //Produto+Local+Lote+Dt Digitacao

If  !Empty ( cNumLote ) .And. !Empty ( cArmazem ) .And. !Empty ( cProduto )
	lRet	:=	.T.
EndIf

If lRet .And. SD1->( DbSeek ( xFilial ( "SD1" ) +cProduto + cArmazem + cNumLote ) )

	If !Empty ( SD1->D1_ICMSRET ) .And. !Empty ( SD1->D1_BRICMS )

		nBaseIcm := ( SD1->D1_BRICMS / SD1->D1_QUANT )
		nValICM  := ( SD1->D1_ICMSRET / SD1->D1_QUANT )
		
	EndIf

EndIf

RestArea(aOldReg)
Return


//-------------------------------------------------------------------
/*/{Protheus.doc} MsgTotCFOP
Monta uma String com o valor total para cada CFOP do Doc de saida
Considera a nota posicionada no SF2
@author Felipe Leno
@since 10/11/2012
/*/
//-------------------------------------------------------------------
Function MsgTotCFOP()
Local cMsg      := ""
Local aAreaD2   := SD2->(GetArea())
Local aArea     := GetArea()
Local aCFOPs    := {} //[1]=CFOP [2]=Valor total
Local nPos      := 0
Local nI        := 0

//Somente acessível na transmissão da nota.
If(AllTrim(FunName())=="SM4A030")
	DBSelectArea("SD2")
	DBSetOrder(1)
	DBSeek(xFilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_PESSOA)
	
	cMsg := "Totais: "
	//----------------------------------------------------------
	// Prepara um Array com cada CFOP e o valor total
	//----------------------------------------------------------
	While !EOF() .And. D2_DOC==SF2->F2_DOC .And. D2_SERIE==SF2->F2_SERIE .And. D2_PESSOA==SF2->F2_PESSOA
		//Localiza a posição no Array que corresponde à CFOP do produto atual
		nPos := Ascan(aCFOPs,{|x| AllTrim(x[1]) == AllTrim(D2_CFOP) } )
		
		//Se já existe no array o CFOP atual
		If(nPos>0)
			aCFOPs[nPos][2] += D2_TOTAL
		Else
			Aadd(aCFOPs,{D2_CFOP,D2_TOTAL})
		EndIf
		DbSkip()
	EndDo
	
	//----------------------------------------------------------
	// Monta a String com o Valor de cada CFOP
	//----------------------------------------------------------
	For nI:=1 To Len(aCFOPs)
		
		If(nI <> 1)
			cMsg += " , "
		EndIf
		
		//5555 - R$10.000,00
		cMsg += AllTrim(aCFOPs[nI][1]) + " - R$ " + AllTrim(Transform(aCFOPs[nI][2], "@E 999,999,999,999.99"))
	Next
EndIf

RestArea(aAreaD2)
RestArea(aArea)
Return cMsg 

//-------------------------------------------------------------------
/*/{Protheus.doc} PrepMsgAdi
Prepara a mensagem adicional para ter tratamento tangível pelas funções MLCount e MemoLine posteriormente,
na impressão da DANFE

@param cMsg, character, A mensagem a ser tratada
@param nTamMsg, integer, O tamanho devido de cada linha

@return character, a Mensagem tratada
@author Thiago Oliveira Santos
@since 01/04/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function PrepMsgAdi(cMsg, nTamMsg, lMENPAD)
Local aRet
Local nI
Local nLen
Default lMENPAD := .F.

aRet := QuebraTexto(cMsg, nTamMsg, " ", lMENPAD)
nLen := Len(aRet)
For nI := 1 to nLen
	If Empty(aRet[nI])
		aDel(aRet, nI)
		nLen--
		nI--
	Else
		aRet[nI] := Padr(LTrim(aRet[nI]), nTamMsg)
	Endif
	If nI >= nLen
		Exit
	EndIf
Next

Return Join(aRet, "")

//-------------------------------------------------------------------
/*/{Protheus.doc} ChkDestaca
Determina se o ICMS deve ser destacados na nota

@param nDestaca Determina o deta do ICMS no caso de Simples Nacional
				0 - Não destaca
				1 - Destaca e emite a nota no regime normal
				2 - Destaca e emite no regime de Simples Nacional

@author thiago.santos
@since 22/05/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ChkDestaca(nDestaca, cTipo)
Local aAreas     := {}

If Empty(nDestaca)
	If cTipo == "1"
		aAreas := GetAreas({ "SA1" })
		
		//-------------------------------------------------------------------------
		// Verifica se a nota é uma devolução. Neste caso, é necessário verificar se
		// o destinatário não é simples nac. pois, se não for, a nota deve ser emitida
		// com os impostos destacados
		//	Se for devolução de importação também deve destacar
		//-------------------------------------------------------------------------
		If SD2->D2_TIPO == "2" //Devolução
			If Posicione("SA1", 1, SD2->D2_PESSOA, "A1_SIMPLES") = "2" //Fornecedor não é simples
				If !Empty(SD2->D2_CSOSN) .And. SD2->D2_CSOSN $ "900" 
					nDestaca := 2
				Else
					nDestaca := 1
				EndIf
			EndIf
		EndIf
		
	/*Else
		//-------------------------------------------------------------------------
		// Se for nota de importação, sempre vai destacar o ICMS
		//-------------------------------------------------------------------------
		If SD1->D1_TIPO == "1" .And. SF1->F1_EST == "EX"
			nDestaca := 2
		EndIf*/ 
	 
	EndIf
	RestAreas(aAreas)
EndIf

Return

//-----------------------------------------------------------------------
/*/{Protheus.doc} SmAliqImp
Funcao que retorna a aliquota do Imposto para que seja efetuado o cálculo
aproximado dos tributos no XML (tag vTotTrib )conforme NT 2013/003.

@param aprod Array com informações referente ao produto
@param nValTrib Valor do total tributado. Parâmetro de saída

@return nAliqImp Retorna a aliquota do imposto

@author Thiago Oliveira Santos       
@since 28/05/2013
@version 1.0  	

/*/
Function SmAliqImp(cNCM,cExNCM, cOrigem, cTipo, cCodIss, nValBrut, nValTrib, nValEst, nValMun, cAliq, cAliqEst, cAliqMun)
Local aAreas
Local nRet       := 0
Local nAliqEst    := 0
Local nAliqMun    := 0
Local cCodigo    := IIF(cTipo $ "67",cCodIss,cNCM) //Se for serviço, usa o NBS, senão, o NCM
Local cTipo      := IIF(cTipo $ "67","2","1") //Se for serviço, tipo 2, senão, tipo 1
Local cCampo     := IIF(cOrigem $ "12678", "YD_ALIQIMP", "YD_ALIQNAC") //Se for importado, usará a aliqimp, senão, a aliqnac
Local cEXTIPI    := Padl(Alltrim(cExNCM), 3, "0")
Local aCadFil   := FWFilManut( cFilAnt )
Local cCodMun:= aCadFil[3][1][16]
Local cEmptyMun
Default cAliq    := ""
Default cAliqEst := ""
Default cAliqMun := ""

If !Empty(SF2->F2_CHVNFE) //Se a nota já foi transmitida manter alíquota já calculada
	nRet := SD2->D2_ALIQTRB
	nValTrib := SD2->D2_VALTRIB
	nValEst := SD2->D2_VALTEST
	nValMun := SD2->D2_VALTMUN
	cAliq := transform(nRet, "@E 99.99%")
	cAliqEst := transform(SD2->D2_ALIQEST, "@E 99.99%")
	cAliqMun := transform(SD2->D2_ALIQMUN, "@E 99.99%")
Else
	aAreas := GetAreas({ "SYD" })
	If !Empty(SB1->B1_ALIQTRB)
		nRet := SB1->B1_ALIQTRB
	EndIf
	If !Empty(SB1->B1_ALIQEST)
		nAliqEst := SB1->B1_ALIQEST
	EndIf
	If !Empty(SB1->B1_ALIQMUN)
		nAliqMun := SB1->B1_ALIQMUN
	EndIf
	dbSetOrder(1)
	cCodigo := PADR(cCodigo, Len(YD_CODIGO))
	cEmptyMun := PADR("", Len(YD_CODMUN))
	If dbSeek(xFilial("SYD")+cCodigo+cTipo+cEXTIPI+cCodMun)
		If Empty(nRet)
			nRet := &cCampo
		EndIf
		If Empty(nAliqEst)
			nAliqEst := YD_ALIQEST
		EndIf
		If Empty(nAliqMun)
			nAliqMun := YD_ALIQMUN
		EndIf
	ElseIf dbSeek(xFilial("SYD")+cCodigo+cTipo+cEXTIPI+cEmptyMun)
		If Empty(nRet)
			nRet := &cCampo
		EndIf
		If Empty(nAliqEst)
			nAliqEst := YD_ALIQEST
		EndIf
		If Empty(nAliqMun)
			nAliqMun := YD_ALIQMUN
		EndIf
	EndIF

	nValTrib := Round(nValBrut  * nRet/100, 2) //nValTrib é referente a alíquota federal
	nValEst := Round(nValBrut  * nAliqEst/100, 2)
	nValMun := Round(nValBrut  * nAliqMun/100, 2)
	cAliq := transform(nRet, "@E 99.99%")
	cAliqEst := transform(nAliqEst, "@E 99.99%")
	cAliqMun := transform(nAliqMun, "@E 99.99%")
	//Salva os valores na SD2 para futura necessidade
	If !IsInCallStack("VisualizaDANFE") //Não gravar resultado de cálculos na SD2 se for prévisualização de danfe
		dbSelectArea("SD2")
		RecLock("SD2",.F.)
		SD2->D2_ALIQTRB := nRet
		SD2->D2_VALTRIB := nValTrib
		SD2->D2_ALIQEST := nAliqEst
		SD2->D2_VALTEST := nValEst
		SD2->D2_ALIQMUN := nAliqMun
		SD2->D2_VALTMUN := nValMun
		MsUnlock()
	EndIf
	RestAreas(aAreas)
EndIf

Return nRet

/*/{Protheus.doc} AddMail
Função que inclui no array de destinatário o email de envio

@author Thiago Oliveira Santos       
@since 12/11/2013
@version 1.0  	

@param aDest, array, array onde o email deve ser incluído

/*/
Static Function AddMail(aDest)
Local cMail

If SA1->( FieldPos("A1_ENFE") == 0  .Or. Empty(A1_ENFE) )
	If Empty(SF2->F2_ENDALT) ;
		.Or. Empty(cMail := Posicione("SA2",1,SF2->(F2_PESSOA+'2'+F2_ENDALT),"A2_EMAIL"))
		//
		cMail := SA1->A1_EMAIL
	EndIf
Else                         
	cMail := SA1->A1_ENFE 
EndIf

aadd(aDest, cMail)

Return

/*/{Protheus.doc} AliqICMSST
Funcao que retorna o Valor da Aliquota do ICMS ST

@param cAlias, character, Alias SD2 ou SD1
@param cTipoNF, character, Tipo da Nota F2_TIPO / F1_TIPO 
@param cPessoa, character, Codigo da Pessoa F2_PESSOA / F1_PESSOA
@param cProduto, character, Codigo do Produto D2_CODPROD / D1_CODPROD
@param nItTotal, numeric, Valor total do item D2_TOTAL / D1_TOTAL
@param nDescZF, numeric, Valor do desconto na Zona Franca de Manaus D2_DESCZF
@param nVlrICMSST, numeric, Valor do ICMS RET D2_ICMSRET / D1_ICMSRET
@param nValorICMS, numeric, Valor do ICMS D2_VALICM / D1_VALICM
@param nBase, numeric, Valor da base de ICMS D2_BRICMS / D1_BRICMS
@param cTES, character, TES D2_TES / D1_TES
@param cDocOri, character, documento de origem
@param cSerori, character, série de origem
@param cItemori, character, item de origem

@return Valor da Aliquota do ICMS ST

@author Bruno Akyo Kubagawa       
@since 03/01/2014
@version 1.0  	
/*/
Static Function AliqICMSST(cAlias,cTipoNF,cPessoa,cProduto,nItTotal,nDescZF,nVlrICMSST,nValorICMS,nBase,cTES, cDocOri, cSerori, cItemOri)
Local cOperNF    := ""
Local cCliFor    := ""
Local cMV_ESTADO := GetMv("MV_ESTADO")
Local cSimpNac   := ""
Local cUfDest    := ""
Local cUfOrig    := ""
Local cEst       := ""
Local nRet       := 0
Local nValDes    := 0
Local cGrpTES

Default nDescZF     := 0
 
If "D2"$cAlias
	cCliFor := IIF(cTipoNF$'2',"F","C")
Else
	cCliFor := IIF(cTipoNF$'DB',"C","F")
EndIf

DbSelectArea("SA1")
SA1->(DbSetOrder(1))
SA1->(DbSeek(xFilial("SA1")+cPessoa))
cSimpNac := SA1->A1_SIMPLES
cEst := SA1->A1_EST
cTpCliFor := SA1->A1_TIPO
cGrpCliFor:= SA1->A1_GRPTRIB
cGrTrib := PadR(GetSBCampo("GRTRIB"),TamSX3("F7_GRTRIB")[1])
 
If ( cCliFor == "C" )
	cOperNf   := IIf(cTipoNf$"DB","E","S")
	cUfDest   := IIf(cTipoNf$"DB",cMV_ESTADO,cEst)
	cUfOrig   := IIf(cTipoNf$"DB",cEst,cMV_ESTADO)
Else
	cOperNf   := IIf(cTipoNf$"DB","S","E")
	cUfDest   := IIf(cTipoNf$"DB",cEst,cMV_ESTADO)
	cUfOrig   := IIf(cTipoNf$"DB",cMV_ESTADO,cEst)
EndIf

cGrpTES := SmGetGrpTES(cTipoNF, cAlias, cTES, cPessoa, cDocOri, cSerOri, cItemori, cProduto)
If SeekSTInfo(cProduto, cUfOrig, cOperNf, cSimpNac, cTipoNF, cUfDest, cGrpTES)
	nValDes := NoRound(nItTotal * (SFZ->FZ_DESCONT / 100),2)
EndIf

nValor := nVlrICMSST
If POSICIONE("SF4",1,cTES,"F4_ICMSTMT")=="1"  .Or. !((cMV_ESTADO=='MT' .And. cEST <> 'MT') .Or. (cMV_ESTADO<>'MT' .And. cEST == 'MT'))
	nValor += nValorICMS + nDescZF + nValDes
Endif

//If Abs(Round(nValor*100/nBase,0) - Round(nValor*100/nBase,2)) > 0.09 - Removida validação, pois o calculo não é exato. Retornava valor invalido de aliquota.
//	nRet := Round(nValor*100/nBase,2)
//Else
nRet := Round(nValor*100/nBase,0)
//EndIf

Return nRet

/*/{Protheus.doc} GetExcecao
Funcao que retorna as excessoes fiscais

@param cGRTrib, character, Grupo de tributação do produto
@param cGrpCliFor, character, Grupo de tributação do cliente / fornecedor 
@param cTpCliFor, character, Tipo do cliente / fornecedor
@param cUfDest, character, UF de DESTINO
@param cUfOrig, character, UF de ORIGEM
@param cTipoNF, character, Tipo da NF

@return Valor da Aliquota do ICMS ST

@author Bruno Akyo Kubagawa       
@since 03/01/2014
@version 1.0  	
/*/
Static Function GetExcecao(cGRTrib,cGrpCliFor,cTpCliFor,cOperNf,cUfDest,cUfOrig,cTipoNF)

Local aArea	   := GetArea()
Local aAreaSF7 := SF7->(GetArea())
Local aRet     := {}
Local cUfOriDes:=""

// Estrutura do Array aRet
// [01] - Aliq. de ICMS Interna
// [02] - Aliq. de ICMS Externa
// [03] - Margem de Lucro Presumida
// [04] - Grupo de Tributacao
// [05] - "S"
// [06] - Aliq. de ICMS Destino
// [07] - Refere-se ao ISS "S/N"
// [08] - Valor do Solidario de Pauta
// [09] - Valor do IPI de Pauta
// [10] - Valor do PIS
// [11] - Valor Cofins
// [12] - Aliquota do PIS
// [13] - Aliquota do Cofins                           
// [14] - Reducao da base de calculo do ICMS 
// [15] - Reducao da base de calculo do IPI 
// [16] - Icms Pauta
// [17] - Aliquota de IPI
// [18] - Reducao da base de calculo do PIS
// [19] - Reducao da base de calculo da COFINS
// [20] - Pauta Produto "S/N"

If ( !Empty(cGRTrib) )
	dbSelectArea("SF7")
	dbSetOrder(1)
	MsSeek(xFilial("SF7")+cGRTrib+cGrpCliFor)
	While ( !Eof() .AND.SF7->F7_FILIAL == xFilial("SF7") .AND.;
			SF7->F7_GRTRIB == cGRTrib .AND. ;
			SF7->F7_GRPCLI == cGrpCliFor )

       	If SF7->(FieldPos("F7_UFBUSCA")) > 0 .AND. cOperNf == "E"
			cUfOriDes := IIf(SF7->F7_UFBUSCA == "2",cUfDest,cUfOrig)
		Else
			cUfOriDes := cUfOrig
		EndIf
				
		If cTipoNF == "D" .AND.;
			(cUfOriDes == SF7->F7_EST .OR. SF7->F7_EST == "") .AND. ;
			(cTpCliFor == SF7->F7_TIPOCLI .OR. SF7->F7_TIPOCLI == "")		  
			aadd(aRet,SF7->F7_ALIQINT)
			aadd(aRet,SF7->F7_ALIQEXT)
			aadd(aRet,SF7->F7_MARGEM)
			aadd(aRet,SF7->F7_GRTRIB)
			aadd(aRet,"S")
			aadd(aRet,SF7->F7_ALIQDST)
			aadd(aRet,SF7->F7_ISS)
			If cPaisLoc == "BRA"
				aadd(aRet,SF7->F7_VLR_ICM)
				aadd(aRet,SF7->F7_VLR_IPI)
				aadd(aRet,SF7->F7_VLR_PIS)
				aadd(aRet,SF7->F7_VLR_COF)				
				aadd(aRet,SF7->F7_ALIQPIS)
				aadd(aRet,SF7->F7_ALIQCOF)				
				aadd(aRet,SF7->F7_BASEICM)
				aadd(aRet,SF7->F7_BASEIPI)
				aadd(aRet,SF7->F7_VLRICMP)						
				aadd(aRet,SF7->F7_ALIQIPI)
				aadd(aRet,SF7->F7_REDPIS)
				aadd(aRet,SF7->F7_REDCOF)
				aadd(aRet,SF7->F7_ICMPAUT)
			Else
				aadd(aRet,0)
				aadd(aRet,0)
				aadd(aRet,0)
				aadd(aRet,0)
				aadd(aRet,0)
				aadd(aRet,0)
				aadd(aRet,0)
				aadd(aRet,0)
				aadd(aRet,0)
				aadd(aRet,0)
				aadd(aRet,0)
				aadd(aRet,0)
				aadd(aRet,0)					
			EndIf
		Else
			
		   	If SF7->(FieldPos("F7_UFBUSCA")) > 0 .AND. cOperNf == "E"
				cUfOriDes := IIf(SF7->F7_UFBUSCA == "2",cUfOrig,cUfDest)
			Else
				cUfOriDes := cUfDest
			EndIf
	
			If cTipoNF != "D" .And.;
				(cUfOriDes == SF7->F7_EST .OR. SF7->F7_EST == "") .AND. ;
				(cTpCliFor == SF7->F7_TIPOCLI .OR. SF7->F7_TIPOCLI == "")			
				aadd(aRet,SF7->F7_ALIQINT)
				aadd(aRet,SF7->F7_ALIQEXT)
				aadd(aRet,SF7->F7_MARGEM)
				aadd(aRet,SF7->F7_GRTRIB)
				aadd(aRet,"S")
				aadd(aRet,SF7->F7_ALIQDST)
				aadd(aRet,SF7->F7_ISS)
				If cPaisLoc == "BRA"
					aadd(aRet,SF7->F7_VLR_ICM)
					aadd(aRet,SF7->F7_VLR_IPI)
					aadd(aRet,SF7->F7_VLR_PIS)
					aadd(aRet,SF7->F7_VLR_COF)				
					aadd(aRet,SF7->F7_ALIQPIS)
					aadd(aRet,SF7->F7_ALIQCOF)				
					aadd(aRet,SF7->F7_BASEICM)
					aadd(aRet,SF7->F7_BASEIPI)
					aadd(aRet,SF7->F7_VLRICMP)						
					aadd(aRet,SF7->F7_ALIQIPI)
					aadd(aRet,SF7->F7_REDPIS)
					aadd(aRet,SF7->F7_REDCOF)
					aadd(aRet,SF7->F7_ICMPAUT)						
				Else
					aadd(aRet,0)
					aadd(aRet,0)
					aadd(aRet,0)
					aadd(aRet,0)
					aadd(aRet,0)
					aadd(aRet,0)
					aadd(aRet,0)
					aadd(aRet,0)
					aadd(aRet,0)
					aadd(aRet,0)
					aadd(aRet,0)
					aadd(aRet,0)						
					aadd(aRet,0)
				EndIf
				Exit
			EndIf
		EndIf
		dbSelectArea("SF7")
		dbSkip()
	End
EndIf

RestArea(aAreaSF7)
RestArea(aArea)

Return aRet

Static Function GetSBCampo(cNome)
Local xValor := 0

xValor := SB1->(FieldGet(FieldPos(Right("SB1",2)+"_"+cNome)))

Return(xValor)

/*/{Protheus.doc} DescAux
Retorna descrição auxiliar e nota de referencia, de acordo com o que se pede no parâmetro MV_DANTIDE

@param cTipoDesc, character, Conteudo do parâmetro MV_DANTIDE. 1 = Item, 2 = Item + Descrição auxiliar, 3 = Item + Desc. auxiliar + NF Origem
@param cInfAdic, character, Código de referência do item. Caso o campo B1_CODPRF esteja preenchido, essa informação será adicionada a descrição do produto.
@param cAlias, character, Alias da nota fiscal de origem.
@param cNfOri, character, Número da nota fiscal de origem.
@param cSerOri, character, Série da nota fiscal de origem.
@param cPessoa, character, Código do cliente/fornecedor da nota fiscal.
@param cTipo, character, Tipo da nota fiscal. Utilizado para definir de onde será buscada a nota de origem.

@return Valor da Aliquota do ICMS ST

@author Paulo Barbosa
@since 21/10/14
@version 1.0  	
/*/
Static Function DescAux(cTipoDesc, cInfAdic, cAlias, cNfOri, cSerOri, cPessoa, cTipo)
Local cRet      := ""
Local cDatOri
Local aAuxArea

If cTipoDesc $ "23"
	//Caso o documento seja complemento, o alias do documento de origem sera invertido, pois se encontra na mesma tabela
	If cTipo $ "367" .And. cAlias == "SF1"
		cAlias := "SF2"
	ElseIf cTipo $ "367"
		cAlias := "SF1"
	EndIf

	cRet += AllTrim(SB1->B1_DESCAUX)
	If !Empty(cInfAdic)
		cRet += ". "
	EndIf
	If cTipoDesc == "3" .And. !Empty(cNfOri)
		aAuxArea := (cAlias)->(GetArea())
		(cAlias)->(DbSetOrder(1))
		(cAlias)->(DBSeek(xFilial(cAlias) + cNfOri + cSerOri + cPessoa))
		If cAlias == "SF2"
			cDatOri := DtoC(SF2->F2_EMISSAO)
		Else
			cDatOri := DtoC(SF1->F1_EMISSAO)
		EndIf
		RestArea(aAuxArea)
		cRet += "REF.NF: " + cNfOri + " DE " + cDatOri
	EndIf
EndIf
cRet  += cInfAdic
cRet += PrintDiscount(cTipo)
Return cRet

/*/{Protheus.doc} GetQTDSelo
Retorna a quantidade de selos de ipi para o item da nota

@param cEnquadramento, character, Classe de enquadramento do selo
@param cSelo, character, código do selo de controle

@return Zero caso não haja selos, ou a quantidade de selos adequada

@author thiago.santos
@since 15/06/2015
@version 1.0  	
/*/
Static Function GetQTDSelo(cEnquadramento, cSelo)

//TODO: Rever a regra desta função
//A quantidade de selos, para o único cliente que temos com esta necessidade no momento
//é sempre igual à quantidade de unidades no item da nota.
//Mas é possível que existam outras situações que teremos que tratar posteriormente
//Para estas outras situações, tanto o cEnquadramento quanto o cSelo
//Seriam usados. Por isso, recebemos os dois parâmetros mas, no momento, só usamos um deles


Return IIF(Empty(cSelo), 0, SD2->D2_QUANT)

/*/{Protheus.doc} PrintDiscount
Adiciona mensagens de descontos no XML
@param cTipo, Tipo do documento. "1" para saída e "0" para entrada
@author mateus.barbosa
@since 23/10/2015
@version 1.0  
/*/

Static Function PrintDiscount(cTipo)
Local cRet := ""
Local lDANDESC := GetMV("MV_DANDESC") .AND. cTipo == "1"
Local aArea     := GetArea()

If lDANDESC .AND. !EMPTY(SD2->D2_VALDESC)
	cRet := "Valor do Desconto: R$" + Alltrim(Transform(SD2->D2_VALDESC, "@ze 99,999,999.99"))
EndIf

RestArea(aArea)
Return cRet

/*/{Protheus.doc} ICMSInPart

Retorna percentual provisório de partilha do ICMS Interestadual que:
Será de 20% em 2015;
40% em 2016;
60% em 2017;
80% em 2018;
100% a partir de 2019.

@author paulo.barbosa
@since 11/12/2015
@version 1.0
/*/
Function ICMSInPart(dData)
Local nRet       := 0

DEFAULT dData := Date()

If Year(dData) == 2015
	nRet := 20
ElseIf Year(dData) == 2016
	nRet := 40
ElseIf Year(dData) == 2017
	nRet := 60
ElseIf Year(dData) == 2018
	nRet := 80
ElseIf Year(dData) >= 2019
	nRet := 100
EndIf

Return nRet

/*/{Protheus.doc} ValICMDes

Valor do ICMS na partilha para a UF destino

@author paulo.barbosa
@since 11/12/2015
@version 1.0
/*/
Static Function ValICMDes(aICMS)
Local nRet       := 0

If SF2->F2_TIPO == "6"
	nRet := ((aICMS[16]) * ICMSInPart()/100) 
Else
	nRet := ((aICMS[16] - aICMS[07]) * ICMSInPart()/100) 
EndIf

Return nRet

/*/{Protheus.doc} ValICMRem

Valor do ICMS na partilha para a UF remetente

@author paulo.barbosa
@since 11/12/2015
@version 1.0
/*/
Static Function ValICMRem(aICMS)
Local nRet       := 0

If SF2->F2_TIPO == "6"
	nRet := ((aICMS[16]) * (100-ICMSInPart())/100)
Else
	nRet := ((aICMS[16] - aICMS[07]) * (100-ICMSInPart())/100)
EndIf
Return nRet

/*/{Protheus.doc} VldANP

Valor se produto tem codigo ANP, e caso tenha, verifica se deve se encaixar na regra de envio da TAG ICMSUFDest,
de acordo com a NT 2015/003

@author paulo.barbosa
@since 11/12/2015
@version 1.0
/*/
Function VldANP(cANP)
Local lRet       := .F.

If Empty(cANP) .Or. cANP $ "820101001|820101010|810102001|810102004|810102002|810102003|810101002|810101001|810101003|220101003|220101004|220101002|220101001|220101005|220101006|740101006|650101001|740101005|650101002|640301001|740101004"
	lRet := .T.
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} MsgSimples
Mensagem para o simples nacional para ser impressa na nf-e
@author Wilson Jorge Tedokon
@since 26/07/2016
@version 1.0
/*/
//-------------------------------------------------------------------
Function MsgSimples(cMsg, nAliq)
Local aArea      := GetArea()
Local cRet       := ""

Default cMsg       := "PERMITE APROVEITAMENTO DO CREDITO DE ICMS NO VALOR DE R$ "
Default nAliq      := GetMV("MV_ALICMSN")

If Empty(nAliq)
	cRet := "Favor preencher o parâmetro MV_ALICMSN"
Else
	cRet := cMsg + TRANSFORM(IIF(IsInCallStack({"SM4C150"}),SC5->C5_VALBRUT,SF2->F2_VALBRUT)*(nAliq/100),"@E 999,999,999.99")
EndIf

RestArea(aArea)

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} ChkCFOPref
Verifica se a CFOP de algum dos itens está listada no parametro MV_CFOPREF
@author Mateus Boiani
@since 17/03/2017
@version 1.0
/*/
//-------------------------------------------------------------------

Static Function ChkCFOPref(aProds)
Local lRet := .F.
Local cCFOPS := GETMV("MV_CFOPREF")
Local nX := 0
Default aProds := {}

IF !EMPTY(cCFOPS) .AND. LEN(aProds) >= 1 .AND. LEN(aProds[1]) >= 7
	For nX := 1 TO LEN(aProds)
		If Alltrim(aProds[nX][7]) $ cCFOPS
			lRet := .T.
			Exit
		EndIF
	Next
EndIF

Return lRet