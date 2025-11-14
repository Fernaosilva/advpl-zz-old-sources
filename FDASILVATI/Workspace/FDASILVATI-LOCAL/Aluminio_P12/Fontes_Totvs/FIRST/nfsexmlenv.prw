#include "protheus.ch" 
#include "tbiconn.ch"

//-----------------------------------------------------------------------
/*/{Protheus.doc} nfseXMLEnv
Função que monta o XML único de envio para NFS-e ao TSS.

@author Marcos Taranta
@since 19.01.2012

@param	cTipo		Tipo do documento.
@param	dDtEmiss	Data de emissão do documento.
@param	cSerie		Serie do documento.
@param	cNota		Número do documento.
@param	cClieFor	Cliente/Fornecedor do documento.
@param	cLoja		Loja do cliente/fornecedor do documento.
@param	cMotCancela	Motivo do cancelamento do documento.

@return	cString		Tag montada em forma de string.
/*/
//-----------------------------------------------------------------------
user function nfseXMLEnv( cTipo, dDtEmiss, cSerie, cNota, cClieFor, cLoja, cMotCancela,aAIDF, cCodmun )
	
	Local nX        := 0
	Local nW		:= 0
	Local nZ		:= 0
	
	Local oWSNfe   
	
	Local cString    := ""
	Local cAliasSE1  := "SE1"
	Local cAliasSD1  := "SD1"
	Local cAliasSD2  := "SD2"
	local cCFPS      := ""
	Local cNatOper   := ""
	Local cModFrete  := ""
	Local cScan      := ""
	Local cEspecie   := ""
	Local cMensCli   := ""
	Local cMensFis   := ""
	Local cNFe       := ""
	Local cMV_LJTPNFE:= "" 
	lOCAL cMVSUBTRIB := "" 
	Local cLJTPNFE	 := ""
	Local cWhere	 := ""
	Local cMunISS	 := ""
	Local cTipoPcc   := "PIS','COF','CSL','CF-','PI-','CS-"
	Local cCodCli 	 := ""
	Local cLojCli 	 := "" 
	Local cDescMunP	 := ""
	local cMunPSIAFI := ""
	local cMunPrest  := ""
	Local cDescrNFSe := ""
	Local cDiscrNFSe := ""
	Local cField     := "" 
	Local cTpCliente := ""
	Local cMVBENEFRJ := ""   
	Local cF4Agreg	:= ""
	Local cFieldMsg  	:= ""
	Local cTpPessoa	:= ""
	Local cCamSC5		:= ""  
		
	Local dDateCom 	:= Date()	
		
	Local nRetPis	:= 0
	Local nRetCof	:= 0
	Local nRetCsl	:= 0
	Local nPosI		:= 0
	Local nPosF	    := 0
	Local nAliq	    := 0
	Local nCont		:= 0
	Local nDescon	:= 0
	Local nScan		:= 0
	Local nRetDesc	:= 0
	Local nValTotPrd := 0
	
	Local lQuery    := .F.
	Local lCalSol	  := .F.
	Local lEasy	  := .F.  
	Local lEECFAT	  := .F. 
	Local lNatOper  := .T. 
	Local lAglutina := .F.
	Local lNFeDesc  := .F. 
	Local lNfsePcc  := .F. 
	Local lCrgTrib  := GetMv("MV_CRGTRIB",,.F.) 
	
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
	Local aISS      := {}
	Local aCST      := {}
	Local aRetido   := {}
	Local aTransp   := {}
	Local aImp      := {}
	Local aVeiculo  := {}
	Local aReboque  := {}
	Local aEspVol   := {}
	Local aNfVinc   := {}
	Local aPedido   := {}
	Local aTotal    := {0,0,"",0}
	Local aOldReg   := {}
	Local aOldReg2  := {}
	Local aMed		:= {}
	Local aArma		:= {}
	Local aveicProd	:= {}
	Local aIEST		:= {}
	Local aDI		:= {}
	Local aAdi		:= {}
	Local aExp		:= {}
	Local aPisAlqZ	:= {}
	Local aCofAlqZ	:= {} 
	Local aDeducao  := {} 
	Local aRetServ  := {}
	Local aDeduz	:= {}
	Local aConstr	:= {}
	Local aRetISS	:= {}
	Local aRetPIS	:= {}
	Local aRetCOF	:= {}
	Local aRetCSL	:= {}
	Local aRetIRR	:= {}
	Local aRetINS	:= {}
	LOCAL aAreaAnt
	Local nValTrib
	Local nValEst
	Local nValMun
	Local aAliq	:= {"","",""}
		
	Private aUF     := {}         
	Private nTotalCrg	
	Private aCadFil := FWFilManut(cFilAnt)
	PRIVATE MVRECANT,MVPAGANT,MVABATIM,MVTAXA,MVCRNEG, MVCPNEG, MVCRPOS,MVCPPOS,MVCPCOM,MVNFENT,MVNFSAI
	
	DEFAULT cCodMun := PARAMIXB[1]
	DEFAULT cTipo   := PARAMIXB[2]
	DEFAULT cSerie  := PARAMIXB[4]
	DEFAULT cNota   := PARAMIXB[5]
	DEFAULT cClieFor:= PARAMIXB[6]
	DEFAULT cLoja   := PARAMIXB[7]	
	
	//Carrega variaveis com a definicao default dos tipos de titulos financeiro
	CarTpTit()
	 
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
	
	If cTipo == "1" .And. Empty(cMotCancela)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Posiciona NF                                                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		dbSelectArea("SF2")
		dbSetOrder(1)// F2_FILIAL, F2_DOC, F2_SERIE, F2_CLIENTE, F2_LOJA, F2_FORMUL, R_E_C_N_O_, D_E_L_E_T_
		DbGoTop()
		If DbSeek(xFilial("SF2")+cNota+cSerie+cClieFor+cLoja)	
	
			aadd(aNota,SF2->F2_SERIE)
			aadd(aNota,IIF(Len(SF2->F2_DOC)==6,"000","")+SF2->F2_DOC)
			aadd(aNota,SF2->F2_EMISSAO)
			aadd(aNota,cTipo)
			aadd(aNota,SF2->F2_TIPO)
			aadd(aNota,"1")
			If SF2->(FieldPos("F2_NFSUBST"))<>0 
				aadd(aNota,IIF(Len(SF2->F2_DOC)==6,"000","")+SF2->F2_NFSUBST)	
			Else
				aadd(aNota,"")	
			Endif
			If SF2->(FieldPos("F2_SERSUBS"))<>0
				aadd(aNota,SF2->F2_SERSUBS)
			Else
				aadd(aNota,"")
			Endif
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Posiciona cliente ou fornecedor                                         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
			If !SF2->F2_TIPO $ "DB" 
			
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
				aadd(aDest,"2")
				aadd(aDest,"2")
				aadd(aDest,SA1->A1_TIPO)
				aadd(aDest,SF2->F2_DOC)
				aadd(aDest,SF2->F2_SERIE)										
				
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Posiciona transportador                                                 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If !Empty(SF2->F2_TRANSP)
				dbSelectArea("SA4")
				dbSetOrder(1)
				DbSeek(xFilial("SA4")+SF2->F2_TRANSP)
				
				aadd(aTransp,AllTrim(SA4->A4_CGC))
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
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Volumes                                                                 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cScan := "1"
			While ( !Empty(cScan) )
				cEspecie := FieldGet(FieldPos("F2_ESPECIE"+cScan))
				If !Empty(cEspecie)
					nScan := aScan(aEspVol,{|x| x[1] == cEspecie})
					If ( nScan==0 )
						aadd(aEspVol,{ cEspecie, FieldGet(FieldPos("F2_VOLUME"+cScan)) , SF2->F2_PLIQUI , SF2->F2_PBRUTO})
					Else
						aEspVol[nScan][2] += FieldGet(FieldPos("F2_VOLUME"+cScan))
					EndIf
				EndIf
				cScan := Soma1(cScan,1)
				If ( FieldPos("F2_ESPECIE"+cScan) == 0 )
					cScan := ""
				EndIf
			EndDo  
			
			If !Empty(SF2->F2_BASEDUP) .And. cCodMun $ "4203006|4303905" //inclui dados referente ao pagamento
				dbSelectArea("SE1")
				SE1->(dbSetOrder(2))
				SE1->( dbSeek(xFilial("SE1")+SF2->F2_PESSOA+SF2->F2_DOC) )
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Obtem os dados do referente a condicao de pagamento                     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
				While SE1->( !Eof() .And. SF2->F2_PESSOA == SE1->E1_PESSOA .And.;
					SF2->F2_DOC == SE1->E1_NUM .And. ;
					SF2->F2_FILIAL == xFilial("SF2") )
					If SE1->E1_TIPO $ '2|7|' + MVCRNEG .And. SE1->E1_SERIE == SF2->F2_SERIE .And. LEFT(SE1->E1_FILORIG, Len(Alltrim(SF2->F2_FILIAL))) == Alltrim(SF2->F2_FILIAL)
						//Caso seja um título de renegociação, precisamos verificar se foi gerado pelo documento de saída.
						If !(SE1->E1_TIPO == MVCRNEG) .Or. Alltrim(SE1->E1_ORIGEM) == "SM4M030"
							aadd(aDupl,{SE1->E1_SERIE + SE1->E1_NUM + SE1->E1_PARCELA, SE1->E1_VENCORI, SE1->E1_VALOR,SE1->E1_PARCELA, SE1->E1_NUM})
						EndIf
					EndIf
					SE1->( dbSkip() )
				EndDo
			Else
				aDupl := {}
			EndIf
			
			
			dbSelectArea("SF3")
			dbSetOrder(4)
			If DbSeek(xFilial("SF3")+SF2->F2_PESSOA+SF2->F2_DOC+Space(9-Len(SF2->F2_DOC))+SF2->F2_SERIE) 
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica se recolhe ISS Retido ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If SF2->F2_RECISS $"1S"
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Pega retencao de ISS por item ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					SFT->(dbSetOrder(1))
					SFT->(dbSeek(xFilial("SFT")+"S"+SF2->F2_SERIE+SF2->F2_DOC+SF2->F2_PESSOA))
					While !SFT->(EOF()) .And. SFT->FT_FILIAL+SFT->FT_TIPOMOV+SFT->FT_SERIE+SFT->FT_NFISCAL+SFT->FT_CLIEFOR == xFilial("SFT")+"S"+SF3->F3_SERIE+SF3->F3_NFISCAL+SF3->F3_CLIEFOR
						aAdd(aRetISS,SFT->FT_VALICM)
						SFT->(dbSkip())
					EndDo

					dbSelectArea("SD2")
					dbSetOrder(3)
   					dbSeek(xFilial("SD2")+SF3->F3_NFISCAL+SF3->F3_SERIE+SF3->F3_CLIEFOR)
					
					aadd(aRetido,{"ISS",0,SF3->F3_VALICM,SD2->D2_ALIQISS,val(SF2->F2_RECISS),aRetISS})
		   		Endif
					
		  	        
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Pega as deduções ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
				  If SF3->(FieldPos("F3_ISSSUB"))>0  .And. SF3->F3_ISSSUB > 0
				  	If len(aDeducao) > 0
	                	aDeducao [len(aDeducao)] := SF3->F3_ISSSUB  
				 	Else
				  		aadd(aDeducao,{SF3->F3_ISSSUB})
				  	EndIF
				  EndIf
			
				  If SF3->(FieldPos("F3_ISSMAT"))>0 .And. SF3->F3_ISSMAT > 0 
					If len(aDeducao) > 0
				        	for nW := 1 To len(aDeducao)
				        		aDeducao[nW][1] += SF3->F3_ISSMAT
			   					exit
				    		next nW 						    				    					  	
					Else
					   	aadd(aDeducao,{SF3->F3_ISSMAT})
					EndIf
				  EndIf
			 EndIf
			 	  
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Analisa os impostos de retencao                                         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
	
			aadd(aRetido,{"PIS",0,nRetPis,(( SF2->F2_VALPIS / SF2->F2_BASEPIS) * 100),aRetPIS})
			
			aadd(aRetido,{"COFINS",0,nRetCof,((SF2->F2_VALCOF / SF2->F2_BASECOF) * 100),aRetCOF})
			
			aadd(aRetido,{"CSLL",0,nRetCsl,((SF2->F2_VALCSLL / SF2->F2_BASECSL) * 100),aRetCSL})
			
			If SF2->(FieldPos("F2_VALIRRF"))<>0 .and. SF2->F2_VALIRRF>0
				aadd(aRetido,{"IRRF",SF2->F2_BASEIRR,SF2->F2_IRRF,((SF2->F2_IRRF / SF2->F2_BASEIRR) * 100),aRetIRR})
			EndIf	
			If SF2->(FieldPos("F2_BASEINS"))<>0 .and. SF2->F2_BASEINS>0
				aadd(aRetido,{"INSS",SF2->F2_BASEINS,SF2->F2_INSS,((SF2->F2_INSS / SF2->F2_BASEINS) * 100),aRetINS})
			EndIf      
			
			//Verifica tipo do cliente.
			aAreaAnt := GETAREA()
			cTpCliente := Alltrim(POSICIONE("SA1", 1, SF2->F2_PESSOA, "A1_TIPO")) // Consumidor Final no Protheus = F, no First = 1
			RESTAREA(aAreaAnt)
									
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Pesquisa itens de nota                                                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
			//////INCLUSAO DE CAMPOS NA QUERY////////////
			
			cField := "%"
			
			If SD2->(FieldPos("D2_TOTIMP"))<>0
			   cField  +=",D2_TOTIMP"				    
			EndIf			 
			
			cField += "%"
			
			
			dbSelectArea("SD2")
			dbSetOrder(1)	//D2_FILIAL+D2_DOC+D2_SERIE+D2_PESSOA+D2_TIPO+D2_ITEM
			#IFDEF TOP
				lQuery  := .T.
				cAliasSD2 := GetNextAlias()
				BeginSql Alias cAliasSD2
					SELECT D2_FILIAL,D2_SERIE,D2_DOC,D2_PESSOA,D2_CODPROD,D2_TES,D2_NFORI,D2_SERIORI,D2_ITEMORI,D2_TIPO,D2_NUMPED,D2_ITEM,D2_CFOP,
						D2_QUANT,D2_TOTAL,D2_DESCONT,D2_FRETE,D2_ITEMPV,D2_DESPESA,D2_VALBRUT,D2_VALISS,
						D2_CLASFIS,D2_PRCUNI,D2_DESCZF,D2_BASEISS,D2_VALIMP1,D2_VALIMP2,D2_VALIMP3,D2_VALIMP4,D2_VALIMP5 %Exp:cField%,
						D2_VALPIS,D2_VALCOF,D2_VALCSLL,D2_VALIRRF,D2_VALINS
					FROM %Table:SD2% SD2
					WHERE
					SD2.D2_FILIAL = %xFilial:SD2% AND
					SD2.D2_SERIE = %Exp:SF2->F2_SERIE% AND 
					SD2.D2_DOC = %Exp:SF2->F2_DOC% AND 
					SD2.D2_PESSOA = %Exp:SF2->F2_PESSOA% AND 
					SD2.%NotDel%
					ORDER BY %Order:SD2%
				EndSql
					
			#ELSE
				DbSeek(xFilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_PESSOA)
			#ENDIF
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Posiciona na Construção Cilvil                                          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			dbSelectArea("SC5")
			SC5->( dbSetOrder(1) )
			If ( SF2->(FieldPos("F2_CODOBRA")) > 0 .And. !Empty(SF2->F2_CODOBRA) ) .And. SF2->(FieldPos("F2_CODART")) > 0
					aadd(aConstr, SF2->F2_CODOBRA)
					aadd(aConstr, SF2->F2_CODART)
					aadd(aConstr, "")
			ElseIf SC5->( MsSeek( xFilial("SC5") + (cAliasSD2)->D2_NUMPED) )
			 	If ( SC5->(FieldPos("C5_CODOBRA")) > 0 .And. !Empty(SC5->C5_CODOBRA) ) .And. SC5->(FieldPos("C5_CODART")) > 0
					aadd(aConstr, SC5->C5_CODOBRA)
					aadd(aConstr, SC5->C5_CODART)
					aadd(aConstr, "")
				EndIf
			EndIf
			
			If EMPTY(aConstr)
				aConstr := {"","",""}
			EndIf
			
			dbSelectArea("SD2")
			dbSetOrder(1)	

			DbSeek(xFilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_PESSOA)
			
			SF4->(dbSetOrder(1))
			
			While !(cAliasSD2)->(Eof()) .And. xFilial("SD2") == (cAliasSD2)->D2_FILIAL .And.;
				SF2->F2_SERIE == (cAliasSD2)->D2_SERIE .And.;
				SF2->F2_DOC == (cAliasSD2)->D2_DOC
				
				SF4->(dbSeek(xFilial('SF4')+(cAliasSD2)->D2_TES))
				
				nCont++
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Verifica a natureza da operacao                                         ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				dbSelectArea("SC5")
				dbSetOrder(1)
				If DbSeek(xFilial("SC5")+(cAliasSD2)->D2_NUMPED)
					lSC5 := .T.
				Else
					lSC5 := .F.			
				EndIf	
					
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Pega retencoes por item ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				aAdd(aRetPIS,Iif(nRetPis > 0, (cAliasSD2)->D2_VALPIS, 0))
				nScan := aScan(aRetido,{|x| x[1] == "PIS"})
				If nScan > 0
					aRetido[nScan][5] := aRetPIS
				EndIf

				aAdd(aRetCOF,Iif(nRetCof > 0, (cAliasSD2)->D2_VALCOF, 0))
				nScan := aScan(aRetido,{|x| x[1] == "COFINS"})
				If nScan > 0
					aRetido[nScan][5] := aRetCOF
				EndIf

				aAdd(aRetCSL,Iif(nRetCsl > 0, (cAliasSD2)->D2_VALCSLL, 0))
				nScan := aScan(aRetido,{|x| x[1] == "CSLL"})
				If nScan > 0
					aRetido[nScan][5] := aRetCSL
				EndIf

				aAdd(aRetIRR,Iif(SF2->(FieldPos("F2_VALIRRF")) <> 0 .and. SF2->F2_VALIRRF > 0, (cAliasSD2)->D2_VALIRRF, 0))
				nScan := aScan(aRetido,{|x| x[1] == "IRRF"})
				If nScan > 0
					aRetido[nScan][5] := aRetIRR
				EndIf

				aAdd(aRetINS,Iif(SF2->(FieldPos("F2_BASEINS")) <> 0 .and. SF2->F2_BASEINS > 0, (cAliasSD2)->D2_VALINS, 0))
				nScan := aScan(aRetido,{|x| x[1] == "INSS"})
				If nScan > 0
					aRetido[nScan][5] := aRetINS
				EndIf

				//TRATAMENTO - INTEGRACAO COM TMS-GESTAO DE TRANSPORTES	
				If lSC5 .And. SC5->(FieldPos("C5_MUNPRES")) > 0 .And. !Empty(SC5->C5_MUNPRES)
					If len(Alltrim(SC5->C5_MUNPRES)) == 5
						cMunPrest := UfCodIBGE2(aDest[09])+SC5->C5_MUNPRES
						cDescMunP := SC5->C5_DESCMUN
					Else
						cMunPrest := AllTrim(SC5->C5_MUNPRES)
						cDescMunP := AllTrim(SC5->C5_DESCMUN)
					EndIf
					
					
					
				ElseIf Alltrim(cCodMun) == "3507605" .And. SF3->F3_ISSST == '3'			// Bragança Paulista
					cMunPrest := cCodMun
					cDescMunP := AllTrim(SmXmlScape(AllTrim(aCadFil[3][1][7])))
				Else
					If !Empty(SF2->F2_MUNPRES)
						cMunPrest := AllTrim(SF2->F2_MUNPRES)
					Else
						cMunPrest := AllTrim(aDest[07])
					EndIf
					If !Empty(SF2->F2_DESCMUN)
						cDescMunP := AllTrim(SF2->F2_DESCMUN)
					Else
						cDescMunP := AllTrim(aDest[08])
					EndIf
				EndIf
				// Tratamento para notas com data de Competencia
				If ! Empty(cCamSC5)
					If Fieldpos(cCamSC5)>0
						dDateCom := SC5->&(cCamSC5)
					Else
						dDateCom := CToD("")
					Endif
				Endif

				dbSelectArea("SF4")
				dbSetOrder(1)
				DbSeek(xFilial("SF4")+(cAliasSD2)->D2_TES)				
			
				cF4Agreg:= SF4->F4_AGREG
			
				//Pega a descricao da SX5 tabela 60	
				dbSelectArea("SB1")
				dbSetOrder(1)
				DbSeek(xFilial("SB1")+(cAliasSD2)->D2_CODPROD)

				dbSelectArea("SX5")
				dbSetOrder(1)
    		
				If SF4->(FieldPos("F4_TCFPS")) > 0
					cCFPS:=SF4->F4_TCFPS
				EndIf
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
							DbSeek(xFilial("SF1")+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_FORNECE+SD1->D1_TIPO)
							If SD1->D1_TIPO $ "DB"
								dbSelectArea("SA1")
								dbSetOrder(1)
								DbSeek(xFilial("SA1")+SD1->D1_FORNECE)
							Else
								dbSelectArea("SA2")
								dbSetOrder(1)
								DbSeek(xFilial("SA2")+SD1->D1_FORNECE)
							EndIf
							
							aadd(aNfVinc,{SD1->D1_EMISSAO,SD1->D1_SERIE,SD1->D1_DOC,IIF(SD1->D1_TIPO $ "DB",IIF(SD1->D1_FORMUL=="S",cCnpjPrestad,SA1->A1_CGC),IIF(SD1->D1_FORMUL=="S",cCnpjPrestad,SA2->A2_CGC)),AllTrim(aCadFil[3][1][8]),SF1->F1_ESPECIE})
						EndIf
					Else
						aOldReg  := SD2->(GetArea())
						aOldReg2 := SF2->(GetArea())
						dbSelectArea("SD2")
						dbSetOrder(3)
						If DbSeek(xFilial("SD2")+(cAliasSD2)->D2_NFORI+(cAliasSD2)->D2_SERIORI+(cAliasSD2)->D2_PESSOA+(cAliasSD2)->D2_CODPROD+(cAliasSD2)->D2_ITEMORI)
							dbSelectArea("SF2")
							dbSetOrder(1)
							DbSeek(xFilial("SF2")+SD2->D2_CODPROD+SD2->D2_SERIE+SD2->D2_PESSOA)
							If !SD2->D2_TIPO $ "DB"
								dbSelectArea("SA1")
								dbSetOrder(1)
								DbSeek(xFilial("SA1")+SD2->D2_PESSOA)
							Else
								dbSelectArea("SA2")
								dbSetOrder(1)
								DbSeek(xFilial("SA2")+SD2->D2_PESSOA)
							EndIf
							
							aadd(aNfVinc,{SF2->F2_EMISSAO,SD2->D2_SERIE,SD2->D2_DOC,cCnpjPrestad,AllTrim(aCadFil[3][1][8]),SF2->F2_ESPECIE})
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
				If DbSeek(xFilial("SF3")+SF2->F2_PESSOA+SF2->F2_DOC+Space(9-Len(SF2->F2_DOC))+SF2->F2_SERIE)			
					If !SF3->F3_DESCZFR == 0
						cMensFis := "Total do desconto Ref. a Zona Franca de Manaus / ALC. R$ "+str(SF3->F3_VALOBSE-SF2->F2_DESCONT,13,2)
					EndIf 			
				EndIf	
				
				If !Empty(SF2->F2_MENNOTA)
					cDescrNFSe := Alltrim(SF2->F2_MENNOTA)
					lNFeDesc   := .T.
				EndIf			
				
				dbSelectArea("SC6")
				dbSetOrder(1)
				DbSeek(xFilial("SC6")+(cAliasSD2)->D2_NUMPED+(cAliasSD2)->D2_ITEMPV+(cAliasSD2)->D2_CODPROD)
				
				cModFrete := IIF(SC5->C5_TPFRETE=="C","0","1")
				
				If Empty(aPedido)
					aPedido := {"",AllTrim(SC6->C6_PEDCLI),""}
				EndIf
				
				If SF3->( MsSeek(xFilial("SF3")+SF2->F2_PESSOA+SF2->F2_DOC+Space(9-Len(SF2->F2_DOC))+SF2->F2_SERIE) )
					If !Empty(SF3->F3_CODISS)
						aadd(aISSQN,{SF3->F3_BASEICM,SF3->F3_ALIQICM,SF3->F3_VALICM,"",VerPontua(SF3->F3_CODISS, SA1->A1_COD_MUN),SF3->F3_VALOBSE, SF3->F3_DESPESA})
					Else
						aadd(aISSQN,{0,0,0,"","",0})
					EndIf
				EndIf

				If lAglutina
					If Len(aProd) > 0			
						nX := aScan(aProd,{|x| x[24] == (cAliasSD2)->D2_CODISS .And. x[23] == IIF(SB1->(FieldPos("B1_TRIBMUN"))<>0,SB1->B1_TRIBMUN,"")})
						If nX > 0						
							aProd[nx][10]+= IIF(!(cAliasSD2)->D2_TIPO$"IP",(cAliasSD2)->D2_PRCUNI,0)
							aProd[nx][13]+= (cAliasSD2)->D2_FRETE // Valor Frete						
							aProd[nx][14]+= (cAliasSD2)->D2_SEGURO // Valor Seguro
							aProd[nx][15]+= ((cAliasSD2)->D2_DESCONT+(cAliasSD2)->D2_DESCZF) // Valor Desconto
							aProd[nx][21]+= SF3->F3_ISSSUB                       						
							aProd[nx][22]+= ""
							aProd[nx][25]+= (cAliasSD2)->D2_BASEISS               
							aProd[nx][26]+= (cAliasSD2)->D2_FRETE               						
							If cCodMun == "3550308"
								aProd[nx][27]+=	 IIF(!(cAliasSD2)->D2_TIPO$"IP",(cAliasSD2)->D2_TOTAL,0)														// Valor Liquido
								aProd[nx][28]+=	 IIF(!(cAliasSD2)->D2_TIPO$"IP",(cAliasSD2)->D2_TOTAL,0)+((cAliasSD2)->D2_DESCONT+(cAliasSD2)->D2_DESCZF)	//Valor Total						
							Else
								aProd[nx][27]+=	 IIF(!(cAliasSD2)->D2_TIPO$"IP",(cAliasSD2)->D2_PRCUNI,0) * (cAliasSD2)->D2_QUANT // Valor Liquido
								aProd[nx][28]+=	 IIF(!(cAliasSD2)->D2_TIPO$"IP",(cAliasSD2)->D2_PRCUNI,0) * (cAliasSD2)->D2_QUANT+((cAliasSD2)->D2_DESCONT+(cAliasSD2)->D2_DESCZF) //Valor Total
							EndIf
							aProd[nx][35]+= IIF(lCrgTrib .And. cTpCliente == "1",IIF((cAliasSD2)->(FieldPos("D2_TOTIMP"))<>0,(cAliasSD2)->D2_TOTIMP,0),0)
							IF lCrgTrib .And. cTpCliente == "1"
								cOrigem := IIF(!Empty((cAliasSD2)->D2_CLASFIS),SubStr((cAliasSD2)->D2_CLASFIS,1,1),'0')
								SmAliqImp(SB1->B1_NCM, aProd[Len(aProd)][6], cOrigem, SB1->B1_TIPO, VerPontua(SB1->B1_CODISS, SA1->A1_COD_MUN), SD2->D2_VALBRUT, @nValTrib, @nValEst, @nValMun, @aAliq[1], @aAliq[2], @aAliq[3])
								aProd[Len(aProd)][37]+=nValTrib
								aProd[Len(aProd)][38]+=nValEst
								aProd[Len(aProd)][39]+=nValMun
							EndIf
						Else
							lAglutina := .F.
						EndIF			                                                                                                                        					
					EndIf	
				EndIF
				If !lAglutina .Or. Len(aProd) == 0
					nValTotPrd := IIF(!(cAliasSD2)->D2_TIPO$"IP",IIF(cCodMun == "3550308",(cAliasSD2)->D2_PRCUNI * (cAliasSD2)->D2_QUANT,(cAliasSD2)->D2_TOTAL),0)+((cAliasSD2)->D2_DESCONT+(cAliasSD2)->D2_DESCZF)
					aadd(aProd,	{Len(aProd)+1,;
								(cAliasSD2)->D2_CODPROD,;
								IIf(Val(SB1->B1_CODBAR)==0,"",Str(Val(SB1->B1_CODBAR),Len(SB1->B1_CODBAR),0)),;
								DiscriRPS(aTotal, cCodMun),;
								/*SB1->B1_POSIPI*/,;
								SB1->B1_EX_NCM,;
								(cAliasSD2)->D2_CFOP,;
								SB1->B1_CODUM,;
								(cAliasSD2)->D2_QUANT,;
								IIF(!(cAliasSD2)->D2_TIPO$"IP",(cAliasSD2)->D2_PRCUNI,0),;
								SB1->B1_CODUM,;
								(cAliasSD2)->D2_QUANT,;
								(cAliasSD2)->D2_FRETE,;
								/*(cAliasSD2)->D2_SEGURO*/0,;
								((cAliasSD2)->D2_DESCONT+(cAliasSD2)->D2_DESCZF),;
								IIF(!(cAliasSD2)->D2_TIPO$"IP",(cAliasSD2)->D2_PRCUNI+(((cAliasSD2)->D2_DESCONT+(cAliasSD2)->D2_DESCZF)/(cAliasSD2)->D2_QUANT),0),;
								IIF(SB1->(FieldPos("B1_CODSIMP"))<>0,SB1->B1_CODSIMP,""),; //codigo ANP do combustivel
								"",; //CODIF
								SB1->B1_CNAE,;
								/*SF3->F3_RECISS*/"2",;
								SF3->F3_ISSSUB,;
								/*SF3->F3_ISSMAT*/"",;   
								IIF(SB1->(FieldPos("B1_TRIBMUN"))<>0,SB1->B1_TRIBMUN,""),;
								VerPontua(SF3->F3_CODISS, SA1->A1_COD_MUN),;
								(cAliasSD2)->D2_BASEISS,;
								(cAliasSD2)->D2_FRETE,;
								IIF(!(cAliasSD2)->D2_TIPO$"IP",IIF(cCodMun == "3550308",(cAliasSD2)->D2_PRCUNI * (cAliasSD2)->D2_QUANT,(cAliasSD2)->D2_TOTAL),0),; // Valor Liquido
								IIF(!(cAliasSD2)->D2_TIPO$"IP",IIF(cCodMun == "3550308",(cAliasSD2)->D2_PRCUNI * (cAliasSD2)->D2_QUANT,(cAliasSD2)->D2_TOTAL),0)+((cAliasSD2)->D2_DESCONT+(cAliasSD2)->D2_DESCZF),; //Valor Total
								SF3->F3_ISSSUB,; //Valor Total de deducoes.
								(cAliasSD2)->D2_VALIMP4,; //30
								(cAliasSD2)->D2_VALIMP5,; //31
								SB1->B1_TRIBMUN,; //32
								IIF(SF4->(FieldPos("F4_TCFPS")) > 0,SF4->F4_TCFPS,""),;//33 
								"",; // 34 - Código Beneficio Fiscal - NFS-e RJ
								IIF(lCrgTrib .And. cTpCliente == "1",IIF((cAliasSD2)->(FieldPos("D2_TOTIMP"))<>0,(cAliasSD2)->D2_TOTIMP,0),0),; //35 - Lei transparência
								IIF((cAliasSD2)->D2_BASEISS <> nValTotPrd, nValTotPrd - (cAliasSD2)->D2_BASEISS, (cAliasSD2)->D2_BASEISS),;	//Posicao para verifcar se existe reducao de ISS, será criado um campo na SFT para substituir esse calculo
								0,; //37 - Imposto federal
								0,; //38 - imposto est
								0; //39 - imposto municipal
					})
				EndIf
				IF lCrgTrib .And. cTpCliente == "1"
					cOrigem := IIF(!Empty((cAliasSD2)->D2_CLASFIS),SubStr((cAliasSD2)->D2_CLASFIS,1,1),'0')
					SmAliqImp(SB1->B1_NCM, aProd[Len(aProd)][6], cOrigem, SB1->B1_TIPO, VerPontua(SB1->B1_CODISS, SA1->A1_COD_MUN), SD2->D2_VALBRUT, @nValTrib, @nValEst, @nValMun, @aAliq[1], @aAliq[2], @aAliq[3])
					aProd[Len(aProd)][37]:=nValTrib
					aProd[Len(aProd)][38]:=nValEst
					aProd[Len(aProd)][39]:=nValMun
				EndIf
				
				If SC6->(FieldPos("C6_TPDEDUZ")) > 0 .And. !Empty(SC6->C6_TPDEDUZ)
		            aadd(aDeduz,{SC6->C6_TPDEDUZ,;
		            			 SC6->C6_MOTDED ,;
		            			 SC6->C6_FORDED ,;
		            			 SC6->C6_LOJDED ,;
		            			 SC6->C6_SERDED ,;
		            			 SC6->C6_NFDED  ,;
		            			 SC6->C6_VLNFD  ,;
		            			 SC6->C6_PCDED  ,;
		            			 if ( SC6->C6_VLDED > 0  , SC6->C6_VLDED , ( SC6->C6_ABTISS + SC6->C6_ABATMAT ) ),;
           			 })
	            endif
	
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
				If AliasIndic("CD7")
					aadd(aMed,{CD7->CD7_LOTE,CD7->CD7_QTDLOT,CD7->CD7_FABRIC,CD7->CD7_VALID,CD7->CD7_PRECO})
				Else
					aadd(aMed,{})
	   			EndIf
	   			If AliasIndic("CD8")
					aadd(aArma,{CD8->CD8_TPARMA,CD8->CD8_NUMARMA,CD8->CD8_DESCR})                       
				Else
					aadd(aArma,{})
				EndIf			
				If AliasIndic("CD9")
					aadd(aveicProd,{IIF(CD9->CD9_TPOPER$"03",1,IIF(CD9->CD9_TPOPER$"1",2,IIF(CD9->CD9_TPOPER$"2",3,IIF(CD9->CD9_TPOPER$"9",0,"")))),;
									CD9->CD9_CHASSI,CD9->CD9_CODCOR,CD9->CD9_DSCCOR,CD9->CD9_POTENC,CD9->CD9_CM3POT,CD9->CD9_PESOLI,;
					                CD9->CD9_PESOBR,CD9->CD9_SERIAL,CD9->CD9_TPCOMB,CD9->CD9_NMOTOR,CD9->CD9_CMKG,CD9->CD9_DISTEI,CD9->CD9_RENAVA,;
					                CD9->CD9_ANOMOD,CD9->CD9_ANOFAB,CD9->CD9_TPPINT,CD9->CD9_TPVEIC,CD9->CD9_ESPVEI,CD9->CD9_CONVIN,CD9->CD9_CONVEI,;
					                CD9->CD9_CODMOD})
				Else
				    aadd(aveicProd,{})
				EndIf			

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Totaliza todas retencoes por item³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				nRetDesc :=	Iif(nRetPis > 0, (cAliasSD2)->D2_VALPIS, 0) + Iif(nRetCof > 0, (cAliasSD2)->D2_VALCOF, 0) + ;
							Iif(nRetCsl > 0, (cAliasSD2)->D2_VALCSLL, 0) + Iif(SF2->(FieldPos("F2_VALIRRF")) <> 0 .and. SF2->F2_VALIRRF > 0, (cAliasSD2)->D2_VALIRRF, 0) + ;
							Iif(SF2->(FieldPos("F2_BASEINS")) <> 0 .and. SF2->F2_BASEINS > 0, (cAliasSD2)->D2_VALINS, 0) + Iif(Len(aRetISS) >= nCont, aRetISS[nCont], 0)
				
				aTotal[01] += (cAliasSD2)->D2_DESPESA
				aTotal[02] += (cAliasSD2)->D2_TOTAL
				SF3->( dbSetOrder(4) )
				If SF3->( MsSeek(xFilial("SF3")+SF2->F2_PESSOA+SF2->F2_DOC+Space(9-Len(SF2->F2_DOC))+SF2->F2_SERIE) )
					aTotal[03] := SF3->F3_ISSST
				EndIf				
				If lCalSol			
					dbSelectArea("SF3")
					dbSetOrder(4)
					If DbSeek(xFilial("SF3")+SF1->F1_PESSOA+SF1->F1_DOC+SF1->F1_SERIE)
						nPosI	:=	At (SF3->F3_ESTADO, cMVSUBTRIB)+2
						nPosF	:=	At ("/", SubStr (cMVSUBTRIB, nPosI))-1
						nPosF	:=	IIf(nPosF<=0,len(cMVSUBTRIB),nPosF)
						aAdd (aIEST, SubStr (cMVSUBTRIB, nPosI, nPosF))	//01 - IE_ST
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
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Geracao do arquivo XML                                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		if !empty(aNota)
			cString := '<?xml version="1.0" encoding="utf-8"?>'
			cString    += '<rps xmlns:xsd="http://www.w3.org/2001/XMLSchema" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" id="rps:' + allTrim( Str( Val( aNota[02] ) ) ) + '" tssversao="2.00">'
			cString	+= assina(aDeduz, aNota, aProd, aTotal, aDest, cCodmun)
			cString 	+= ident(aNota, aProd, aTotal, aDest, aISSQN, aAIDF, dDateCom,cCodmun)
			cString	+= substit( aNota )
			cString	+= canc()
			cString	+= ativ(aProd, aISSQN)
			cString	+= prest(cCodmun)
			cString	+= prestacao(cMunPrest, cDescMunP, aDest, cMunPSIAFI)
			cString	+= tomador(aDest,cCodmun)
			cString	+= servicos(aProd, aISSQN, aRetido, cNatOper, lNFeDesc, cDiscrNFSe, aCST, aDest[22], cCodMun, cF4Agreg ,nDescon,cCodmun )
			cString	+= valores(aISSQN, aRetido, aTotal, aDest, cCodMun, aProd, cMunPrest )
			cString	+= Smfaturas(aDupl)
			cString	+= pagtos(aDupl)
			cString	+= deducoes(aProd, aDeduz, aDeducao )
			cString	+= infCompl(cMensCli, cMensFis, lNFeDesc, cDescrNFSe)
			cString	+= construcao(aConstr)
			cString += '</rps>' 
			
			cString := encodeUTF8( cString )
			
		endif		
		
	Else 
	
		cString := u_NFseM102( cCodMun, cTipo, dDtEmiss, cSerie, cNota, cClieFor, cLoja, cMotCancela )[1]
	
	EndIf

	//Memowrite("C:\teste1.xml",cString)
	
return { cString, cNfe }

//-----------------------------------------------------------------------
/*/{Protheus.doc} assina
Função para montar a tag de assinatura do XML de envio de NFS-e ao TSS.

@author Marcos Taranta
@since 07.02.2012

@param	aDeduz	Array contendo as informações de deduções.
@param	aNota	Array contendo as informações de identificação sobre a nota.
@param	aProd	Array contendo as informações dos produtos.
@param	aTotal	Array contendo os valores totais do documento.
@param	aDest	Array contendo as informações de destinatário.

@return	cString	Tag montada em forma de string.
/*/
//-----------------------------------------------------------------------
static function assina( aDeduz, aNota, aProd, aTotal, aDest )
	
	local	cAssinatura	:= ""
	Local  lSimples      := GetMV("MV_SIMPLES", .F., "N") == "S"
	local	cImPrestador	:= AllTrim(aCadFil[3][1][15])
	local	nDeduz			:= 0
	local	nX				:= 0
	
	for nX := 1 to len( aDeduz )
		nDeduz += iif( aDeduz[nX][1] == "2", aDeduz[nX][8], 0 )
	next
	
	cAssinatura	+= strZero( val( allTrim( cImPrestador )), 11 ) 
	cAssinatura	+= "NF   "
	cAssinatura	+= strZero( val( aNota[02] ), 12 )       
	cAssinatura	+= dToS( aNota[03] )
	
	do case
		case aTotal[3] $ "2"
			if lSimples 
				cAssinatura += "H "
			else	
				cAssinatura += "E "
			endif	
	    case aTotal[3] $ "3"
			cAssinatura += "C "
		case aTotal[3] $ "4"
			cAssinatura += "F "
	    case aTotal[3] $ "5"
			cAssinatura += "K "
	    case aTotal[3] $ "6"
			cAssinatura += "K "
	    case aTotal[3] $ "7"
			cAssinatura += "N "
	    case aTotal[3] $ "8"
			cAssinatura += "M "		
		otherwise
			cAssinatura += "T "
	endcase
	
	cAssinatura += "N" 
	cAssinatura += iif( ( aProd[1][20] ) == '1', "S", "N" )
	cAssinatura += strZero( ( aTotal[2] - nDeduz ) * 100, 15 )
	cAssinatura += strZero( nDeduz * 100, 15 )
	cAssinatura += allTrim( strZero( val( aProd[1][19] ), 10 ) )
	cAssinatura += allTrim( strZero( val( aDest[1] ), 14 ) )
	
	cAssinatura := allTrim( lower( sha1( allTrim( cAssinatura ), 2 ) ) )
	cAssinatura := '<assinatura>' + cAssinatura + '</assinatura>'
	
return cAssinatura

//-----------------------------------------------------------------------
/*/{Protheus.doc} ident
Função para montar a tag de identificação do XML de envio de NFS-e ao TSS.

@author Marcos Taranta
@since 19.01.2012

@param	aNota	Array com informações sobre a nota.
@param	aProd	Array com informações sobre os serviços da nota.
@param	aTotal	Array com informações sobre os totais da nota.
@param	aDest	Array com informações sobre o tomador da nota.
@param	aAIDF	Array com informações sobre o AIDF.
@return	cString	Tag montada em forma de string.
/*/
//-----------------------------------------------------------------------
static function ident(aNota, aProd, aTotal, aDest, aISSQN, aAIDF, dDateCom, cCodmun )
	
	Local lSimples       := GetMV("MV_SIMPLES", .F., "N") == "S" 
	local	cMVREGIESP 	:= getMV( "MV_REGIESP",, "" )
	local	cString		:= ""
	
	cString	:= "<identificacao>"
	
	cString	+= "<dthremissao>" + subStr( dToS( aNota[3] ), 1, 4 ) + "-" + subStr( dToS( aNota[3] ), 5, 2 ) + "-" + subStr( Dtos( aNota[3] ), 7, 2 ) + 'T' + time() + "</dthremissao>"
	If UsaAidfRps(cCodMun)
		cString	+= "<serierps>" + allTrim( aAIDF[2] ) + "</serierps>"
		cString	+= "<numerorps>" + allTrim( aAIDF[3]) + "</numerorps>"
	Else
		cString	+= "<serierps>" + allTrim( aNota[1] ) + "</serierps>"
		cString	+= "<numerorps>" + allTrim( str( val( aNota[2] ) ) ) + "</numerorps>"
	EndIf
	cString	+= "<tipo>1</tipo>" // Chumbado pois tanto ABRASF como DSFNET, utilizam esta tag como tipo RPS (1)
	cString	+= "<situacaorps>1</situacaorps>" // Chumbado pois tanto ABRASF como DSFNET, utilizam esta tag como Normal (1)
	cString	+= "<tiporecolhe>" + iif( allTrim( aProd[1][20] ) == "1", "2", "1" ) + "</tiporecolhe>"
	
	do case
		case aNota[4] $ "DB"
			cString += '<tipooper>4</tipooper>'
	    case aISSQN[1][2] <= 0
			cString += '<tipooper>3</tipooper>'
		otherWise
			cString += '<tipooper>1</tipooper>'
	endcase
	
	do case
		case aTotal[3] $ "2"
			if lSimples
				cString += "<tipotrib>8</tipotrib>" //TAG NaturezaOperação
			else
				cString += "<tipotrib>2</tipotrib>"
			endif
	    case aTotal[3] $ "3"
			cString += "<tipotrib>1</tipotrib>"
		case aTotal[3] $ "4"
			cString += "<tipotrib>3</tipotrib>"
	    case aTotal[3] $ "5"
			cString += "<tipotrib>4</tipotrib>"
	    case aTotal[3] $ "6"
			cString += "<tipotrib>12</tipotrib>"
	    case aTotal[3] $ "7"
			cString += "<tipotrib>5</tipotrib>"
	    case aTotal[3] $ "8"
			cString += "<tipotrib>11</tipotrib>"
		otherWise
			cString += "<tipotrib>6</tipotrib>"
	endcase
	
	if !empty(cMVREGIESP)
		cString += "<regimeesptrib>" + cMVREGIESP + "</regimeesptrib>"
	endif
	
	cString += "<deveissmunprestador>" +if(aTotal[3] $ "1","1","2")+ "</deveissmunprestador>"
	If (cCodMun $ "3205309")
		IF dDateCom == Date() .Or. Empty(dDateCom)  
			cString += "<competenciarps>"+ subStr( dToS( aNota[3] ), 1, 4 ) + "-" + subStr( dToS( aNota[3] ), 5, 2 ) + "-" + subStr( Dtos( aNota[3] ), 7, 2 ) + "</competenciarps>"
		Else 
			cString += "<competenciarps>"+ subStr( dToS( dDateCom ), 1, 4 ) + "-" + subStr( dToS( dDateCom ), 5, 2 ) + "-" + subStr( Dtos( dDateCom ), 7, 2 ) + "</competenciarps>"
		Endif 		
	Endif
	If UsaAidfRps(cCodMun)
		cString += "<codverificacao>" +aAIDF[1]+ "</codverificacao>"		
	Endif

	cString	+= "</identificacao>"
	
return cString

//-----------------------------------------------------------------------
/*/{Protheus.doc} substit
Função para montar a tag de substituição do XML de envio de NFS-e ao TSS.

@author Marcos Taranta
@since 19.01.2012

@param	aNota	Array com informações sobre a nota.

@return	cString	Tag montada em forma de string.
/*/
//-----------------------------------------------------------------------
static function substit( aNota )
	
	local	cString	:= ""
	
	if !empty( allTrim( aNota[8] ) + allTrim( aNota[7] ) )
		
		cString	+= "<substituicao>"
		
		cString	+= "<serierps>" +  alltrim( aNota[8] ) + "</serierps>"
		cString	+= "<numerorps>" + aNota[7] + "</numerorps>"
		cString	+= "<idnfse>" +  aNota[8] +  aNota[7]  + "</idnfse>"
		cString	+= "<tipo>1</tipo>"
		
		cString	+= "</substituicao>"
		
	endif
	
return cString

//-----------------------------------------------------------------------
/*/{Protheus.doc} canc
Função para montar a tag de cancelamento do XML de envio de NFS-e ao TSS.

@author Marcos Taranta
@since 19.01.2012

@return	cString	Tag montada em forma de string.
/*/
//-----------------------------------------------------------------------
static function canc()
	
	local	cString	:= ""
	
return cString

//-----------------------------------------------------------------------
/*/{Protheus.doc} ativ
Função para montar a tag de atividade do XML de envio de NFS-e ao TSS.

@author Marcos Taranta
@since 19.01.2012

@param	aProd	Array contendo as informações sobre os serviços da nota.

@return	cString	Tag montada em forma de string.
/*/
//-----------------------------------------------------------------------
static function ativ( aProd, aISSQN )
	
	local	cString	:= ""
	Local nAliq		:= 0
	Local nCont		:= 0
	
	FOR nCont := 1 to len(aISSQN)
		IF(aISSQN[nCont][2] <> 0)
			nAliq := aISSQN[nCont][2]
		ENDIF
	Next nCont
	
	if !empty( allTrim( aProd[1][19] ) ) 
		
		cString	+= "<atividade>"
		
		cString	+= "<codigo>" + allTrim( aProd[1][19] ) + "</codigo>"
		cString	+= "<aliquota>" + convType( nAliq, 5) + "</aliquota>"
		cString	+= "</atividade>"
		
	endif
	
return cString

//-----------------------------------------------------------------------
/*/{Protheus.doc} prest
Função para montar a tag de prestador do XML de envio de NFS-e ao TSS.

@author Marcos Taranta
@since 19.01.2012

@return	cString	Tag montada em forma de string.
/*/
//-----------------------------------------------------------------------
static function prest(cCodmun)
	
	local	aTemp			:= {}
	
	local  cCnpjPrestad  := AllTrim(Ret_Pontos(aCadFil[3][1][4]))
	local	cImPrestador	:= AllTrim(aCadFil[3][1][15])
	local  cCepPrest		:= AllTrim(aCadFil[3][1][10])
	local	cMVINCECUL		:=   GetMV("MV_INCECUL",.F.,"2")
	Local  lSimples      :=   GetMV("MV_SIMPLES",.F.,"N") == "S"
	local	cMVNUMPROC		:=   GetMV("MV_NUMPROC",.F.," ")
	Local  cEmail			:= allTrim( getMV( "MV_EMAILPT",, " " ) )
	local	cString			:= ""
	
	aTemp			:= fisGetEnd( aCadFil[3][1][3] )
	
	cImPrestador	:= strTran( cImPrestador, "-", "" )
	cImPrestador	:= strTran( cImPrestador, "/", "" )
	cCepPrest  	:= strTran( cImPrestador, "-", "" )
	
	cString	+= "<prestador>"
	
	cString	+= "<inscmun>" + allTrim( cImPrestador ) + "</inscmun>"
	cString	+= "<cpfcnpj>" + allTrim( cCnpjPrestad )  + "</cpfcnpj>"
	cString	+= "<razao>" + SmXmlScape(AllTrim(aCadFil[3][1][1])) + "</razao>"
	cString	+= "<fantasia>" + SmXmlScape(AllTrim(aCadFil[3][1][14])) + "</fantasia>"
	cString	+= "<codmunibge>" + allTrim( cCodMun ) + "</codmunibge>"
	if !Empty(SmXmlScape(AllTrim(aCadFil[3][1][7])))
		cString	+= "<cidade>" + SmXmlScape(AllTrim(aCadFil[3][1][7])) + "</cidade>"
	endif
	cString	+= "<uf>" + AllTrim(aCadFil[3][1][8]) + "</uf>"
	if !Empty(cEmail)
		cString	+= "<email>" + cEmail + "</email>
	endif
	cString	+= "<ddd>" + AllTrim(Str(FisGetTel(aCadFil[3][1][5])[2],3)) + "</ddd>"
	cString	+= "<telefone>" + AllTrim(Str(FisGetTel(aCadFil[3][1][5])[3],15)) + "</telefone>"
	If lSimples
		cString	+= "<simpnac>1</simpnac>"
	Else
		cString	+= "<simpnac>2</simpnac>"
	EndIf	
	cString	+= "<incentcult>" + cMVINCECUL + "</incentcult>"
	cString	+= "<numproc>" + cMVNUMPROC + "</numproc>"
	cString	+= "<logradouro>" + allTrim( aTemp[1] ) + "</logradouro>"
	cString	+= "<numend>" + subStr( allTrim( aTemp[3] ), 1, 9 ) + "</numend>"
	if !empty( allTrim( aTemp[4] ) )
		cString	+= "<compleend>" + allTrim( aTemp[4] ) + "</compleend>"
	Endif
	cString	+= "<bairro>" + AllTrim(aCadFil[3][1][9]) + "</bairro>"
	cString	+= "<cep>" + AllTrim(cCepPrest) + "</cep>"
	
	cString	+= "</prestador>"
	
return cString

//-----------------------------------------------------------------------
/*/{Protheus.doc} prestacao
Função para montar a tag de prestação do XML de envio de NFS-e ao TSS.

@author Marcos Taranta
@since 19.01.2012

@param	cMunPrest	Código de município IBGE da prestação do serviço.
@param	cDescMunP	Nome do município da prestação do serviço.
@param	aDest		Array contendo as informações sobre o tomador da nota.
@param	cMunPSIAFI	Código de município SIAFI da prestação do serviço.

@return	cString		Tag montada em forma de string.
/*/
//-----------------------------------------------------------------------
static function prestacao( cMunPrest, cDescMunP, aDest, cMunPSIAFI )
	
	local	aTabIBGE	:= {}
	Local aMvEndPres	:= &(GetMV("MV_ENDPRES",,"{}"))
	
	Local cString		:= ""
	Local cMvNFSEINC	:= GetMV("MV_NFSEINC", .F., "") // Parametro que aponta para o campo da SC5 com Código do município de Incidência 
	Local cNFSEINC	:= ""
	
	local	nScan		:= 0
	
	default	cDescMunP	:= ""
	default	cMunPrest	:= ""
	default	cMunPSIAFI	:= ""
	
	aTabIBGE	:= spedTabIBGE()
	
	If Len( cMunPrest ) <= 5
		
		nScan	:= aScan( aTabIBGE, { | x | x[1] == aDest[9] } )
		if nScan <= 0
			
			nScan		:= aScan( aTabIBGE, { | x | x[4] == aDest[9] } )
			
			cMunPrest	:= aTabIBGE[nScan][1] + cMunPrest
			
		else
			
			cMunPrest	:= aTabIBGE[nScan][4] + cMunPrest
			
		endif
		
	EndIf
	
	if empty( cMunPrest )
		cMunPrest	:= allTrim( aDest[7] )
	endif
	if empty( cMunPSIAFI )
		cMunPSIAFI	:= allTrim( aDest[18] )
	endif
	
	cString	+= "<prestacao>"
	
	cString	+= "<serieprest>99</serieprest>"
	If SC5->(FieldPos("C5_ENDPRES")) > 0
		cString	+= "<logradouro>" + IIF ( !Empty(FisGetEnd(SC5->C5_ENDPRES)[1] ), FisGetEnd(SC5->C5_ENDPRES)[1], aDest[3] ) + "</logradouro>"
		cString	+= "<numend>" + ConvType (IIF(FisGetEnd(SC5->C5_ENDPRES)[2]<> 0, FisGetEnd(SC5->C5_ENDPRES)[2], aDest[4] )) + "</numend>"
	Else
		cString	+= "<logradouro>" + IIf(!Empty(aDest[3]),allTrim( aDest[3] ),"") + "</logradouro>"
		cString	+= "<numend>" + allTrim( aDest[4] ) + "</numend>"
	EndIf
	if !empty( allTrim( cMunPrest ) )
		//cMunPrest := UfCodIBGE2(aDest[09])+cMunPrest
		cString	+= "<codmunibge>" + allTrim( cMunPrest ) + "</codmunibge>"
	endif
	if !Empty( allTrim (cMvNFSEINC) )
		If SC5-> ( FieldPos (cMvNFSEINC)  ) > 0 
			cNFSEINC := allTrim(SC5-> & (cMvNFSEINC) )
			cString	+= "<codmunibgeinc>"+ allTrim (cNFSEINC) +"</codmunibgeinc>"
		Endif		
	Else
		if !empty( allTrim (cMunPrest) )
			cString	+= "<codmunibgeinc>"+ allTrim (cMunPrest) +"</codmunibgeinc>"  
		endif		
	Endif	
	if !empty( allTrim( cMunPSIAFI ) )
		cString	+= "<codmunsiafi>" + allTrim( cMunPSIAFI ) + "</codmunsiafi>"
	endif
	if !empty( allTrim( cDescMunP ) )
		cString	+= "<municipio>" + allTrim( cDescMunP ) + "</municipio>"
	Else
		cString	+= "<municipio>" + IIf(!Empty(aDest[8]),allTrim( aDest[8] ),"") + "</municipio>"
	EndIf
	If SC5->(FieldPos("C5_BAIPRES")) > 0	
		cString	+= "<bairro>" + IIF ( !Empty(SC5->C5_BAIPRES), SC5->C5_BAIPRES, aDest[6] ) + "</bairro>"
	Else
		cString	+= "<bairro>" + IIf(!Empty(aDest[6]),allTrim( aDest[6] ),"") + "</bairro>"
	EndIf
	
	If SC5->(FieldPos("C5_ESTPRES")) > 0
		cString	+= "<uf>" + IIF ( !Empty(SC5->C5_ESTPRES), SC5->C5_ESTPRES, aDest[9] ) + "</uf>" 
	Else
		cString	+= "<uf>" + IIf(!Empty(aDest[9]),allTrim( aDest[9] ),"") + "</uf>"
	EndIf
	
	If SC5->(FieldPos("C5_CEPPRES")) > 0
		cString	+= "<cep>" + IIF ( !Empty(SC5->C5_CEPPRES), SC5->C5_CEPPRES, aDest[10]) + "</cep>"
	Else
		cString	+= "<cep>" + IIf(!Empty(aDest[10]),allTrim( aDest[10] ),"" ) + "</cep>"
	EndIf
	
	cString	+= "</prestacao>"
	
return cString

//-----------------------------------------------------------------------
/*/{Protheus.doc} tomador
Função para montar a tag de tomador do XML de envio de NFS-e ao TSS.

@author Marcos Taranta
@since 19.01.2012

@param	aDest	Array com as informações do tomador da nota.

@return	cString	Tag montada em forma de string.
/*/
//-----------------------------------------------------------------------
Static Function tomador( aDest, cCodmun )
	
	Local cString	:= "" 
	Local cCodTom	:= ""
	Local lSemTomador:= .F.
	Local aIntermed		:= {}
	
	If Empty(aDest[1]) .and. Empty(aDest[2])
		lSemTomador:=.T.
	EndIf
	  
	cString	+= "<tomador>"
	If !lSemTomador 		
		
		if aDest[17] <> "ISENTO" .And. !empty( allTrim( aDest[17] ) )
			cString	+= "<inscmun>" + allTrim( aDest[17] ) + "</inscmun>"
		else
			cString	+=  "<inscmun></inscmun>"	
		endif
		
		cString	+= "<cpfcnpj>" + allTrim( aDest[1] ) + "</cpfcnpj>"
		cString	+= "<razao>" + allTrim( aDest[2] ) + "</razao>"
		cString	+= "<tipologr>2</tipologr>"
		cString	+= "<logradouro>" + allTrim( aDest[3] ) + "</logradouro>"
		cString	+= "<numend>" + allTrim( aDest[4] ) + "</numend>"
		if !empty( allTrim( aDest[5] ) )
			cString	+= "<complend>" + allTrim( aDest[5] ) + "</complend>"
		endif
		cString	+= "<tipobairro>1</tipobairro>"
		cString	+= "<bairro>" + allTrim( aDest[6] ) + "</bairro>"
		
		cCodTom := aDest[07] // SA1->A1_COD_MUN
		cCodTom := UfCodIBGE2(aDest[09])+cCodTom
		
		if !empty( allTrim( aDest[7] ) )
			cString	+= "<codmunibge>" + cCodTom + "</codmunibge>"
		endif
		if !empty( allTrim( aDest[18] ) )
			cString	+= "<codmunsiafi>" + allTrim( aDest[18] ) + "</codmunsiafi>"
		endif
		cString	+= "<cidade>" + allTrim( aDest[8] ) + "</cidade>"
		cString	+= "<uf>" + allTrim( aDest[9] ) + "</uf>"
		cString	+= "<cep>" + allTrim( aDest[10] ) + "</cep>"
		If !Empty(Alltrim(aDest[16]))
			cString	+= "<email>" + allTrim( aDest[16] ) + "</email>"
		EndIf	

		cString	+= "<ddd>" + allTrim( str( fisGetTel( aDest[13] )[2], 3 ) ) + "</ddd>"
		cString	+= "<telefone>" + allTrim( str( fisGetTel( aDest[13] )[3], 15 ) ) + "</telefone>"
		cString	+= "<codpais>" + allTrim( aDest[11] ) + "</codpais>"
		cString	+= "<nomepais>" + allTrim( aDest[12] ) + "</nomepais>"
		cString	+= "<estrangeiro>" + iif( allTrim( aDest[9] ) == "EX", "1", "2" ) + "</estrangeiro>"
		If Empty (aDest[16])
			cString += '<notificatomador>2</notificatomador>'
		Else
			cString += '<notificatomador>1</notificatomador>'
		EndIf
		
	EndIf
	cString	+= "<inscest></inscest>"	
	
	If SA1->(FieldPos("A1_TPNFSE")) > 0
		cString += '<situacaoespecial>'+AllTrim(SA1->A1_TPNFSE)+'</situacaoespecial>'
	Else
		cString += '<situacaoespecial>0</situacaoespecial>'
	EndIf

	If cCodMun == "3550308" .And. Len(aDest) > 21
		If !Empty(aDest[22]) .And. !Empty(aDest[23])
			If FindFunction("HS_NFEINTE")
				aIntermed := HS_NFEINTE(aDest[22],aDest[23])
				If Len(aIntermed) > 0 .And. !Empty(aIntermed[1])
					cString += '<CPFCNPJIntermediario>'+AllTrim(aIntermed[1])+'</CPFCNPJIntermediario>'
					cString += '<InscricaoMunicipalIntermediario>'+(aIntermed[2])+'</InscricaoMunicipalIntermediario>'
					cString += '<ISSRetidoIntermediario>true</ISSRetidoIntermediario>'
				EndIf
				
			EndIf
		EndIf
	EndIf
	cString	+= "</tomador>"
	
return cString

//-----------------------------------------------------------------------
/*/{Protheus.doc} servicos
Função para montar a tag de serviços do XML de envio de NFS-e ao TSS.

@author Marcos Taranta
@since 19.01.2012

@param	aProd		Array contendo as informações dos produtos da nota.
@param	aISSQN		Array contendo as informações sobre o imposto.
@param	aRetido		Array contendo as informações sobre impostos retidos.

@return	cString		Tag montada em forma de string.
/*/
//-----------------------------------------------------------------------
static function servicos( aProd, aISSQN, aRetido, cNatOper, lNFeDesc, cDiscrNFSe,aCST, cTpPessoa, cCodMun, cF4Agreg, nDescon   )	
	
	local	aCofinsXML	:= { 0, 0, {} }
	local	aCSLLXML	:= { 0, 0, {} }
	local	aINSSXML	:= { 0, 0, {} }
	local	aIRRFXML	:= { 0, 0, {} }
	local	aISSRet		:= { 0, 0, 0, {} }
	local	aPisXML		:= { 0, 0, {} }
	
	local	cString		:= "" 
	local   cCargaTrb   := ""
	
	local	nOutRet		:= 0
	local	nScan		:= 0
	local	nValLiq		:= 0
	local	nX			:= 0
	Local   lSimples    := GetMV("MV_SIMPLES", .F., "N") == "S"
	
	Default cTpPessoa	:= ""
	Default cCodMun	:= ""
	Default cF4Agreg	:= ""
	
	Default nDescon	:= 0
	
	cString	+= "<servicos>"
	
	for nX := 1 to len( aProd )
		
		nScan := aScan(aRetido,{|x| x[1] == "ISS"})
		If nScan > 0
			aIssRet[1] += aRetido[nScan][3]
			aIssRet[2] += aRetido[nScan][5]
			aIssRet[3] += aRetido[nScan][4]
			aIssRet[4] := aRetido[nScan][6]
		EndIf
		
		nScan := aScan(aRetido,{|x| x[1] == "PIS"})
		If nScan > 0
			aPisXml[1] := aRetido[nScan][3]
			aPisXml[2] += aRetido[nScan][4]
			aPisXml[3] := aRetido[nScan][5]
		EndIf
		
		nScan := aScan(aRetido,{|x| x[1] == "COFINS"})
		If nScan > 0
			aCofinsXml[1] := aRetido[nScan][3]
			aCofinsXml[2] += aRetido[nScan][4]
			aCofinsXml[3] := aRetido[nScan][5]
		EndIf
		                                     
		nScan := aScan(aRetido,{|x| x[1] == "IRRF"})
		If nScan > 0
			aIrrfXml[1] := aRetido[nScan][3]
			aIrrfXml[2] += aRetido[nScan][4]
			aIrrfXml[3] := aRetido[nScan][5]
		EndIf
		                                    
		nScan := aScan(aRetido,{|x| x[1] == "CSLL"})
		If nScan > 0
			aCSLLXml[1] := aRetido[nScan][3]
			aCSLLXml[2] += aRetido[nScan][4]
			aCSLLXml[3] := aRetido[nScan][5]
		EndIf
		     
		nScan := aScan(aRetido,{|x| x[1] == "INSS"})
		If nScan > 0
			aInssXml[1] := aRetido[nScan][3]
			aInssXml[2] += aRetido[nScan][4]
			aInssXml[3] := aRetido[nScan][5]
		EndIf 
		
		//Carga Tributária
		If aProd[Nx][35] > 0 
			cCargaTrb := " - Valor aproximado dos tributos: R$ " + ConvType(aProd[Nx][35],15,2) +"."
		EndIf
		     
		//Outras retenções, sera colocado o valor 0 (zero), pois atualmente nao existe valor de Outras retencoes 
		If Len(aRetido) > 0     
			nOutRet    := 0
		EndIf
		If cCodMun $ "3106200" .And. cTpPessoa == "EP" .And. cF4Agreg == "D"  
			nValLiq    := (aProd[Nx][27]) - aPisXml[1] - aCofinsXml[1]  - aInssXml[1] - aIRRFXml[1] - aCSLLXml[1] - IiF (aISSQN[1][03]> 0, aISSQN[1][03],nDescon)
		Else		
			nValLiq := aProd[Nx][27] - Iif(Len(aPisXml[3]) > 1 .And. len( aProd ) > 1,aPisXml[3][Nx],aPisXml[1]) - Iif(Len(aCofinsXml[3]) > 1 .And. len( aProd ) > 1,aCofinsXml[3][Nx],aCofinsXml[1]) - Iif(Len(aInssXml[3]) > 1 .And. len( aProd ) > 1,aInssXml[3][Nx],aInssXml[1]) - Iif(Len(aIRRFXml[3]) > 1 .And. len( aProd ) > 1,aIRRFXml[3][Nx],aIRRFXml[1]) - Iif(Len(aCSLLXml[3]) > 1 .And. len( aProd ) > 1,aCSLLXml[3][Nx],aCSLLXml[1]) - Iif(Len(aIssRet[4]) > 1 .And. len( aProd ) > 1,aIssRet[4][Nx],aIssRet[1])
		EndIF	
		
		cString	+= "<servico>"
		If cCodMun $ "3507605"
			cString	+= "<codigo>" + substr(allTrim( aProd[nX][24] ),1,3)+ allTrim( aProd[nX][24] ) + "</codigo>"
		Else
			cString	+= "<codigo>" + allTrim( aProd[nX][24] ) + "</codigo>"
		EndIf
		If cCodmun $ "3205002"
			cString	+= "<aliquota>2.0000</aliquota>"
		ElseIf cCodMun $ "4303905" .And. lSimples // Campo Bom - RS
			cString	+= "<aliquota>0.0000</aliquota>"
		Else	
			cString	+= "<aliquota>" + allTrim( iif( !empty( convType( aISSQN[1][2] ) ), convType( aISSQN[1][2], 7, 4 ), aISSRet[3] ) ) + "</aliquota>"
		EndIf
		cString	+= "<idcnae>" + allTrim( aProd[nX][32] ) + "</idcnae>"
		cString	+= "<cnae>" + allTrim( aProd[nX][19] ) + "</cnae>" 
		cString	+= "<codtrib>" + allTrim( aProd[nX][34]) + allTrim( aProd[nX][32] ) + "</codtrib>"
		cString	+= "<discr>" + SmXmlScape(ConvType(aProd[Nx][04],2000)) + "</discr>"
		cString	+= "<quant>" + allTrim( convType( aProd[nX][9], 15, 2 ) ) + "</quant>"
		cString	+= "<valunit>" + allTrim( convType( aProd[nX][10], 15, 2 ) ) + "</valunit>"
		cString	+= "<valtotal>" + allTrim( convType( aProd[nX][28], 15, 2 ) ) + "</valtotal>"
		If cCodMun $ "4303905" .And. lSimples // Campo Bom - RS
			cString	+= "<basecalc>0.0000</basecalc>"
		Else
			cString	+= "<basecalc>" + allTrim( convType( aProd[nX][25], 15, 2 ) ) + "</basecalc>"
		EndIf
		cString	+= "<issretido>" + iif( !empty( aISSRet[2] ), "1", "2" ) + "</issretido>"
		cString	+= "<valdedu>" + allTrim( convType( aProd[nX][29], 15, 2 ) ) + "</valdedu>"

		cString	+= "<valpis>" + allTrim( convType( aPisXml[1], 15, 2 ) ) + "</valpis>"
		cString	+= "<valcof>" + allTrim( convType( aCofinsXml[1], 15, 2 ) ) + "</valcof>"
		cString	+= "<valinss>" + allTrim( convType( aInssXml[1], 15, 2 ) ) + "</valinss>"
		cString	+= "<valir>" + allTrim( convType( aIRRFXml[1], 15, 2 ) ) + "</valir>"
		cString	+= "<valcsll>" + allTrim( convType( aCSLLXml[1], 15, 2 ) ) + "</valcsll>"
		If (cCodMun $ "3106200" .And. cTpPessoa == "EP" .And. cF4Agreg == "D") .Or. ; 
			(cCodMun $ "4303905" .And. lSimples) // Campo Bom - RS
			cString	+= "<valiss>0.00</valiss>"
		ElseIf cCodMun == "3538709"
			cString	+= "<valiss>" + allTrim( ConvType(aISSQN[nX][3],15,2) ) + "</valiss>"
		Else
			cString	+= "<valiss>" + allTrim( convType( aISSQN[1][3], 15, 2) ) + "</valiss>"
		EndIf	
		If (cCodMun $ "3106200" .And. cTpPessoa == "EP" .And. cF4Agreg == "D") .Or. ;
			(cCodMun $ "4303905" .And. lSimples) // Campo Bom - RS
			cString	+= "<valissret>0.00</valissret>"
		Else
			cString	+= "<valissret>" + allTrim( convType( aIssRet[1], 15, 2 ) ) + "</valissret>"
		EndIf	
		cString	+= "<outrasret>" + allTrim( convType( nOutRet, 15, 2 ) ) + "</outrasret>"
		cString	+= "<valliq>" + allTrim( convType( nValLiq, 15, 2 ) ) + "</valliq>"
		If cCodMun $ "3106200" .And. cTpPessoa == "EP" .And. cF4Agreg == "D"
			cString	+= "<desccond>"+IiF (aISSQN[1][03]> 0, convtype(aISSQN[1][03],15,2),convType(nDescon,15,2))+"</desccond>"
		Else
			cString	+= "<desccond>0</desccond>"
		EndIf	
		cString	+= "<descinc>" + allTrim( convType( aISSQN[1][6], 15, 2 ) ) + "</descinc>"
		If cCodMun $ "4303905" // Campo Bom - RS
			cString	+= "<unidmed>" + allTrim( aProd[nX][11] ) + "</unidmed>"
		EndIf
		if !empty( allTrim( aProd[nX][33] ) )
			cString	+= "<cfps>" + allTrim( aProd[nX][33] ) + "</cfps>"
		endif

		if !empty( allTrim( aCST[nX][02] ) )
			cString	+= "<cst>" + allTrim( aCST[nX][02] ) + "</cst>"
		endif	
		If !cCodMun $ "3143302-4303103-4208450-3524006"	//Cachoeirinha-RS
			cString	+= "<valrepasse>0.00</valrepasse>"
		EndIf
		cString	+= "</servico>"
		
	next nX
	
	cString	+= "</servicos>"
	
return cString

//-----------------------------------------------------------------------
/*/{Protheus.doc} valores
Função para montar a tag de valores do XML de envio de NFS-e ao TSS.

@author Marcos Taranta
@since 23.01.2012

@param	aISSQN		Array contendo as informações sobre o imposto.
@param	aRetido		Array contendo as informações sobre impostos retidos.
@param	aTotal		Array contendo os valores totais da nota.

@return	cString		Tag montada em forma de string.
/*/
//-----------------------------------------------------------------------
static function valores( aISSQN, aRetido, aTotal, aDest, cCodMun, aProd, cMunPrest )
	
	local aCOFINSXML	:= { 0, 0 }
	local aCSLLXML		:= { 0, 0 }
	local aINSSXML		:= { 0, 0 }
	local aIRRFXML		:= { 0, 0 }
	local aISSRet		:= { 0, 0, 0 }
	local aPISXML		:= { 0, 0 }
	
	local cString		:= ""
	local cTributa		:= ""
	
	local nOutRet		:= 0
	local nScan			:= 0

	local lRetido		:= .F.
	Local nW
	Local cPercTrib
	Local cFntCtrb
	
	If cCodMun $ "4318705"

		If Len( cMunPrest ) <= 5 .And. (!(cMunPrest$'99999').Or. (cMunPrest$'99999' .And. cCodMun $ '3550308|4205407|3300704|3156700'))
			cMunPrest := UfCodIBGE2(aDest[09])+cMunPrest
		EndIf
	
		lRetido:= aScan(aRetido,{|x| x[1] == "ISS"}) > 0
		
		Do Case
			Case aDest[11] == "EX"
				cTributa :="78"			
			Case cCodMun == cMunPrest
				If aTotal[3] == "1"
					If lRetido
						cTributa :="51"
					Else
						cTributa :="52"	
					EndIF										
			    ElseIf aTotal[03] == "7"
					cTributa :="58"	
			    ElseIf aTotal[03] == "8" .Or. aTotal[03] == "4"
					cTributa :="59"	
			    EndIF
			Case cCodMun <> cMunPrest
				If aTotal[3] == "1" 
					If lRetido
						cTributa :="61"
					Else
						cTributa :="62"		
					EndIF
				ElseIf aTotal[03] == "2"
					If lRetido
						cTributa:="63"	
					Else
						cTributa:="64"	
					EndIF		
				ElseIf aTotal[03] == "7"
					cTributa :="68"
			    ElseIf aTotal[03] == "8" .Or. aTotal[03] == "4"
					cTributa :="69"	
				EndIF
		EndCase
	EndIf

	nScan	:= aScan( aRetido, { | x | x[1] == "ISS" } )
	if nScan > 0
		aISSRet[1]	+= aRetido[nScan][3] 
		aISSRet[2]	+= aRetido[nScan][5] 
		aISSRet[3]	+= aRetido[nScan][4]
	endif
	
	nScan := aScan( aRetido, { | x | x[1] == "PIS" } )
	if nScan > 0
		aPISXML[1] := aRetido[nScan][3]
		aPISXML[2] += aRetido[nScan][4]
	endif
	
	nScan := aScan( aRetido, { | x | x[1] == "COFINS" } )
	if nScan > 0
		aCOFINSXML[1] := aRetido[nScan][3]
		aCOFINSXML[2] += aRetido[nScan][4]
	EndIf
	
	nScan := aScan( aRetido, { | x | x[1] == "INSS" } )
	if nScan > 0
		aINSSXML[1] := aRetido[nScan][3]
		aINSSXML[2] += aRetido[nScan][4]
	EndIf
	
	nScan := aScan( aRetido, { | x | x[1] == "IRRF" } )
	if nScan > 0
		aIRRFXML[1] := aRetido[nScan][3]
		aIRRFXML[2] += aRetido[nScan][4]
	endif
	                                    
	nScan := aScan( aRetido, { | x | x[1] == "CSLL" } )
	if nScan > 0
		aCSLLXML[1] := aRetido[nScan][3]
		aCSLLXML[2] += aRetido[nScan][4]
	endif
	
	if len( aRetido ) > 0
		nOutRet	:= 0
	endif
	
	cString	+= "<valores>"
	
	If cCodMun $ "4318705" .And. cTributa $ "58|63|64|68|59|78|69" 
		cString += '<iss>0.00</iss>'
	Else
		cString	+= "<iss>" + allTrim( convType( aISSQN[1][3], 15, 2 ) ) + "</iss>"
	EndIf
	cString	+= "<issret>" + allTrim( convType( aISSRet[1], 15, 2 ) ) + "</issret>"
	cString	+= "<outrret>" + allTrim( convType( nOutRet, 15, 2 ) ) + "</outrret>"
	cString	+= "<pis>" + allTrim( convType( aPISXML[1], 15, 2 ) ) + "</pis>"
	cString	+= "<cofins>" + allTrim( convType( aCOFINSXml[1], 15, 2 ) ) + "</cofins>"
	cString	+= "<inss>" + allTrim( convType( aINSSXML[1], 15, 2 ) ) + "</inss>"
	cString	+= "<ir>" + allTrim( convType( aIRRFXML[1], 15, 2 ) ) + "</ir>"
	cString	+= "<csll>" + allTrim( convType( aCSLLXML[1], 15, 2 ) ) + "</csll>"
	cString	+= "<aliqiss>" + allTrim( convType( ( Iif( !empty( aISSQN[1][02] ), aISSQN[1][02], aISSRet[3] )), 15, 4 ) ) + "</aliqiss>"
	cString	+= "<aliqpis>" + allTrim( convType( aPISXML[2], 15,4 ) ) + "</aliqpis>"
	cString	+= "<aliqcof>" + allTrim( convType( aCOFINSXML[2], 15, 4 ) ) + "</aliqcof>"
	cString	+= "<aliqinss>" + allTrim( convType( aINSSXML[2], 15, 4 ) ) + "</aliqinss>"
	cString	+= "<aliqir>" + allTrim( convType( aIRRFXML[2], 15, 4 ) ) + "</aliqir>"
	cString	+= "<aliqcsll>" + allTrim( convType( aCSLLXML[2], 15, 4 ) ) + "</aliqcsll>"
	cString	+= "<valtotdoc>" + allTrim( convType( aTotal[2], 15, 4 ) ) + "</valtotdoc>"
	
	nTotalCrg := 0
	For nW := 1 To Len(aProd)
		nTotalCrg += aProd[nW][37]+aProd[nW][38]+aProd[nW][39]
	Next nW
	nTotNota:=SF2->F2_VALBRUT
	cPercTrib := PercTrib()
	cFntCtrb := "IBPT"
	cString += "<valcartri>"+cValToChar(nTotalCrg)+"</valcartri>"
	cString += "<valpercartri>"+cPercTrib+"</valpercartri>"
	cString += "<valfoncartri>"+cFntCtrb+"</valfoncartri>"

	cString	+= "</valores>"
	
return cString

//-----------------------------------------------------------------------
/*/{Protheus.doc} pagtos
Função para montar a tag de valores do XML de envio de NFS-e ao TSS.

@author Marcos Taranta
@since 06.02.2012

@param	aDupl		Array contendo informações sobre os pagamentos.

@return	cString		Tag montada em forma de string.
/*/
//-----------------------------------------------------------------------
static function pagtos( aDupl )
	
	local	cString	 := ""
	local	cTemp	 := ""
	local   cCondpag := ""
	local	nX		 := 0
	
	If len(aDupl) > 0
		
		If Len(aDupl) > 1 .Or. aDupl[1,2] != SF2->F2_EMISSAO
			cCondpag := "3"
		Else
			cCondpag := "1"
		EndIf
		
		cString	+= "<pagamentos>"
		cString += "<condpag>" + cCondpag + "</condpag>"
		
		For nX := 1 to len( aDupl )
		
			cTemp	:= dToS( aDupl[nX][2] )
			
			cString	+= "<pagamento>"
			
			cString	+= "<parcela>" + iif( !empty( allTrim( aDupl[nX][4] ) ), allTrim( aDupl[nX][4] ), "1" ) + "</parcela>"
			cString	+= "<dtvenc>" + subStr( allTrim( cTemp ), 1, 4 ) + "-" + subStr( allTrim( cTemp ), 5, 2 ) + "-" + subStr( allTrim( cTemp ), 7, 2 ) + "</dtvenc>"
			cString	+= "<valor>" + allTrim( convType( aDupl[nX][3], 15, 2 ) ) + "</valor>"
			
			cString	+= "</pagamento>"
		
		next nX
		
		cString	+= "</pagamentos>"
		
	EndIf

return cString

//-----------------------------------------------------------------------
/*/{Protheus.doc} deducoes
Função para montar a tag de deduções do XML de envio de NFS-e ao TSS.

@author Marcos Taranta
@since 23.01.2012

@param	aProd	Array contendo as informações sobre os serviços.
@param	aDeduz	Array contendo as informações sobre as deduções.

@return	cString	Tag montada em forma de string.
/*/
//-----------------------------------------------------------------------
static function deducoes( aProd, aDeduz, aDeducao )
	
	local cCPFCNPJ	:= ""
	local cString	:= ""
	
	local nX		:= 0
	
	if len( aDeduz ) <= 0.and. len( aDeducao ) <= 0 

		return cString

	endif
	
	cString	+= "<deducoes>"
		
	if  len( aDeduz ) > 0   

		for nX := 1 to len( aDeduz )
			
			cCPFCNPJ	:= allTrim( posicione( "SA2", 1, xFilial( "SA2" ) + aDeduz[nX][3] + aDeduz[nX][4], "A2_CGC" ) )
			
			cString		+= "<deducao>"
			
			cString		+= "<tipo>" + iif( empty( allTrim( aDeduz[nX][1] ) ), "1", iif( allTrim( aDeduz[nX][1] ) == "1", "1", "2") ) + "</tipo>"
			cString		+= "<modal>" + iif( empty( allTrim( aDeduz[nX][2] ) ), "1", iif( allTrim( aDeduz[nX][2] ) == "1", "1", "2" ) ) + "</modal>"
			cString		+= "<cpfcnpj>" + iif( empty( cCPFCNPJ ), "00000000000191", cCPFCNPJ ) + "</cpfcnpj>"
			cString		+= "<numeronf>" + iif( empty( allTrim( aDeduz[nX][6] ) ), "1", allTrim( aDeduz[nX][6] ) ) + "</numeronf>"
			cString		+= "<totalnf>" + allTrim( convType( aDeduz[nX][7], 15, 2 ) ) + "</totalnf>"
			cString		+= "<percentual>" + iif( aDeduz[nX][1] == "1", allTrim( convType( aDeduz[nX][8], 15, 2 ) ), "0.00" ) + "</percentual>"
			cString		+= "<valor>" + iif( aDeduz[nX][1] == "2", allTrim( convType( aDeduz[nX][9], 15, 2 ) ), "0.00" ) + "</valor>"
			
			cString		+= "</deducao>"
			
		next nX
	
	else
		for nX := 1 to len( aDeducao )
					
			cString		+= "<deducao>"
			
			cString		+= "<tipo>1</tipo>"
			cString		+= "<modal>1</modal>"
			cString		+= "<cpfcnpj>" + iif( empty( cCPFCNPJ ), "00000000000191", cCPFCNPJ ) + "</cpfcnpj>"
			cString		+= "<numeronf>1</numeronf>"
			cString		+= "<totalnf>0.00</totalnf>"
			cString		+= "<percentual>0.00</percentual>"
			cString		+= "<valor>" + allTrim( convType( aDeducao[nX][1], 15, 2 ) ) + "</valor>"
			
			cString		+= "</deducao>"
			
		next nX
	
	endif
	
	cString	+= "</deducoes>"
	
return cString

//-----------------------------------------------------------------------
/*/{Protheus.doc} construcao
Função para montar a tag de construção civil do XML de envio de NFS-e ao TSS.

@author Simone dos Santos de Oliveira
@since 20.11.2013

@param	aConstr		Array contendo dados da construção civil.

@return	cString		Tag montada em forma de string.
/*/
//-----------------------------------------------------------------------
static function construcao( aConstr )
	
	local cString	:= ""
	
	
	If Len(aConstr) > 0 .And. !Empty( aConstr[1] )
		cString	+= "<construcao>"
		
		cString += '<codigoobra>'+AllTrim(aConstr[01])+'</codigoobra>'
		cString += '<art>'+AllTrim(aConstr[02])+'</art>' 

		If Len(aConstr) > 2 .And. !Empty(aConstr[03])
			cString += '<tipoobra>'+AllTrim(aConstr[03])+'</tipoobra>'
		EndIf
		
		cString	+= "</construcao>"
	EndIf 
	
return cString   

//-----------------------------------------------------------------------
/*/{Protheus.doc} infCompl
Função para montar a tag de informações complementares do XML de envio
de NFS-e ao TSS.

@author Marcos Taranta
@since 23.01.2012

@param	cMensCli	Mensagem complementar ao cliente.
@param	cMensFis	Mensagem complementar ao fisco.

@return	cString		Tag montada em forma de string.
/*/
//-----------------------------------------------------------------------
static function infCompl( cMensCli, cMensFis, lNFeDesc, cDescrNFSe )
	
	local cString	:= ""
	
	cString	+= "<infcompl>"
	
	If !lNFeDesc
		cString	+= "<descricao>" + cMensCli + "</descricao>"
	Else
		cString	+= "<descricao>" + Alltrim(cDescrNFSe) + "</descricao>"
	EndIf
	
	cString += "<observacao>" + cMensCli + space( 1 ) + cMensFis + "</observacao>"
	cString	+= "</infcompl>"
	
return cString

//-----------------------------------------------------------------------
/*/{Protheus.doc} convType
Função para converter qualquer tipo de informação para string.

@author Marcos Taranta
@since 19.01.2012

@param	xValor	Informação a ser convertida.
@param	nTam	Tamanho final da string a ser retornada.
@param	nDec	Número de casa decimais para informações numéricas.

@return	cNovo	Informação em forma de string a ser retornada.
/*/
//-----------------------------------------------------------------------
static function convType( xValor, nTam, nDec )
	
	local	cNovo	:= ""
	
	default	nDec	:= 0
	
	do case
		case valType( xValor ) == "N"
			if xValor <> 0
				cNovo	:= allTrim( str( xValor, nTam, nDec ) )
				cNovo	:= strTran( cNovo, ",", "." )
			else
				cNovo	:= "0"
			endif
		case valType( xValor ) == "D"
			cNovo	:= fsDateConv( xValor, "YYYYMMDD" )
			cNovo	:= subStr( cNovo, 1, 4 ) + "-" + subStr( cNovo, 5, 2 ) + "-" + subStr( cNovo, 7 )
		case valType( xValor ) == "C"
			if nTam == nil
				xValor	:= allTrim( xValor )
			endif
			default	nTam	:= 60
			cNovo := allTrim( encodeUTF8( noAcento( subStr( xValor, 1, nTam ) ) ) )
	endcase
	
return cNovo

//-----------------------------------------------------------------------
/*/{Protheus.doc} myGetEnd
Função para pegar partes do endereço de uma única string.

@author Marcos Taranta
@since 24.01.2012

@param	cEndereco	String do endereço único.
@param	cAlias		Alias da base.

@return	aRet		Partes separadas do endereço em um array.
/*/
//-----------------------------------------------------------------------
static function myGetEnd( cEndereco, cAlias )
	
	local aRet		:= { "", 0, "", "" }
	
	local cCmpEndN	:= subStr( cAlias, 2, 2 ) + "_ENDNOT"
	local cCmpEst	:= subStr( cAlias, 2, 2 ) + "_EST"
	
	// Campo ENDNOT indica que endereco participante mao esta no formato <logradouro>, <numero> <complemento>
	// Se tiver com 'S' somente o campo de logradouro sera atualizado (numero sera SN)
	if ( &( cAlias + "->" + cCmpEst ) == "DF" ) .Or. ( ( cAlias )->( FieldPos( cCmpEndN ) ) > 0 .And. &( cAlias + "->" + cCmpEndN ) == "1" )
		aRet[1] := cEndereco
		aRet[3] := "SN"
	else
		aRet := fisGetEnd( cEndereco )
	endIf
	
return aRet 

//-----------------------------------------------------------------------
/*/{Protheus.doc} vldIE
Valida IE.

@author Marcos Taranta
@since 24.01.2012

@param	cInsc	IE.
@param	lContr	Caso .F., retorna "ISENTO".

@return	aRet	Retorna a IE.
/*/
//-----------------------------------------------------------------------
Static Function vldIE( cInsc, lContr )
	
	local cRet		:= ""
	
	local nI		:= 1
	
	default lContr	:= .T.
	
	for nI := 1 to len( cInsc )
		if isDigit( subs( cInsc, nI, 1 ) ) .Or. isAlpha( subs( cInsc, nI, 1 ) )
			cRet += subs( cInsc, nI, 1)
		endif
	next
	
	cRet := allTrim( cRet )
	if "ISENT" $ upper( cRet )
		cRet := ""
	endif
	
	if !( lContr ) .And. !empty( cRet )
		cRet := "ISENTO"
	endif
	
return cRet 


//-----------------------------------------------------------------------
/*/{Protheus.doc} UfIBGEUni
Funcao que retorna o codigo da UF do participante, de acordo com a tabela 
disponibilizada pelo IBGE.

@author Simone Oliveira
@since 02.08.2012

@param	cUf 	Sigla da UF do cliente/fornecedor

@return	cCod	Codigo da UF
/*/
//-----------------------------------------------------------------------

Static Function UfIBGEUni (cUf,lForceUF)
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

//-----------------------------------------------------------------------
/*/{Protheus.doc} PercTrib
Retorna a porcentagem a ser impresso no DANFE para a Lei Transparencia (Lei 12.741)

@return cPercTrib Porcentagem do Tributo

@author Bruno Santos
@since 18/04/2016
@version 12
/*/
//-----------------------------------------------------------------------

Static Function PercTrib( ) 

Local cPercTrib		:= ""
Local nTotCargaTrib	:= nTotalCrg
cPercTrib	:= ConvType( ( nTotCargaTrib / nTotNota ), 7, 4 )	

Return cPercTrib

//-----------------------------------------------------------------------
/*/{Protheus.doc} Smfaturas
Função para montar a tag de faturas do XML de envio de NFS-e ao TSS.

@author Janaina de Jesus

@param	aDupl - Array contendo informações sobre as faturas.
@return cString - Tag montada em forma de string.
@since 18/07/16
/*/
//-----------------------------------------------------------------------
Static Function Smfaturas(aDupl)
Local cString	:= ""
Local nX		:= 0

If Len( aDupl ) > 0
	cString	+= "<faturas>"
	For nX := 1 To Len( aDupl ) // Coloca a tag faturas, apenas quando gerar duplicata
		cString += "<fatura>"
		cString += "<numero>" + allTrim( aDupl[nX][5] ) + "</numero>"
		cString += "<valor>"  + allTrim( convType( aDupl[nX][3], 15, 2 ) ) + "</valor>"
		cString += "</fatura>"
	Next nX
	cString += "</faturas>"
EndIf

Return cString