#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "FINXIMP.CH"


/* realocacao da finxfun */
STATIC aRaRtImp 	:= {}
STATIC lA1_ENTID
STATIC lA1_IRBAX
STATIC lA1_PESSOA
STATIC lE1_SABTIRF
STATIC lE1_VRETIRF
STATIC lE1_BASEIRF
STATIC lE5_PRETIRF
STATIC lE5_VRETIRF
STATIC lE5_BASEIRF
Static dLastPcc  := CTOD("22/06/2015")
Static lIsIssBx := FindFunction("IsIssBx")
Static _oFINXIMP1

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |FCalcImp    ºAutor  ³Rodrigo Gimenes  	º Data ³10/11/2011º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Calculo das Retenções de Impostos                      	  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FCalcImp(cCarteira,cFatGer, cNatur, nValor, cPrefixo, nNum, cCodEmiss,cCodLoja,cTitPai,lGrava,nValBx,cSeqBx, aRetorno)  

Local aAreaSE1		:= {}  
Local aAreaSE2   	:= {}
Local aAreaFRN   	:= FRN->(GetArea())  
Local aAreaFRM   	:= FRM->(GetArea())  
Local nValBase	 	:= 0
Local nValCalc   	:= 0             
Local nValRet		:= 0
Local nAliq      	:= 0
Local nReduc		:= 0  
Local nFator		:= 0
Local nValFator		:= 0        
Local nOperacao		:= 0        
Local cOrigem  		:= FunName()
Local cTipo 		:= Substr(AllTrim(cCarteira),1,1)  //1 - Pagar, 2 - Receber, 3 - Ambos
Local dVencto 		:= dDataBase
Local aTemp 		:= {} 
Local nTotRetTx 	:= 0 
Local nRetTx 		:= 0
Local nDifRetTx 	:= 0  
Local aRetTx 		:= {} 
Local cSiglaImp		:= ""
Local nPosConcept   := 0
Default nValBx 		:= 0   
Default cSeqBx		:= "" 

Default aRetorno := {}

If cTipo == '3' 
	cTipo := IIf(cOrigem $ "FINA050|FINA080","1","2")
EndIf 

If cTipo == '1'       
	aAreaSE2	:= SE2->(GetArea())  
Elseif cTipo == '2'
	aAreaSE1   	:= SE1->(GetArea())  
EndIf           

DbSelectArea("FRN")
FRN->( DbSetOrder(2) )     
If 	FRN->( DbSeek( xFilial("FRN") + cNatur ) )  
	While 	!FRN->( Eof() ) .And. FRN->(xFilial("FRN") + FRN_CODNAT) 	== 	xFilial("FRN") 	+ cNatur	
		If 	FRN->FRN_MSBLQL	<>	'1'      
		
			DbSelectArea("FRM")                     
			FRM->( DbSetOrder(2) )
			FRM->( dbSeek(xFilial("FRM") + FRN->FRN_IMPOST + FRN->FRN_SEQ ) ) 
			While 	!FRM->( Eof() ) .And. FRM->(xFilial("FRM") + FRM->FRM_COD + FRM->FRM_SEQ) 	== 	xFilial("FRM") 	+ FRN->FRN_IMPOST + FRN->FRN_SEQ				
			    If 	!FRM->FRM_APLICA $ "1|2" 
			   		FRM->( DbSkip() )			    
					Loop			    
			    EndIf

			    //Zera todas as variáveis
   		        nValRet		:= 0
		        nValCalc    := 0
		        nValBase	:= 0
		        nAliq		:= 0 
		        nReduc		:= 0
		        nFator 		:= 0
		        nValFator	:= 0  
		        nOperacao	:= 0  
			    If 	FRM->FRM_CARTEI	   	$ 	cCarteira .And. cFatGer == FRM->FRM_FATGER 	.And. FRM->FRM_INIVIG  	<= 	dDataBase 	.And. 	FRM->FRM_FIMVIG  	>= 	dDataBase    .And. ;
					FRM->FRM_MSBLQL		<>	'1' .And. FRM->FRM_BLOQ 	<> 	'1'   .And. (FRM->FRM_TPESSO    ==  "9"			.Or.	FRM->FRM_TPESSO  	==  FTipPessoa(cTipo,cCodEmiss+cCodLoja)) 
					//Desconta o valor dos impostos da nota, se houver
					If cTipo == "1" 
						nValBase := FCalcBase(FRM->FRM_BSCALC,nValor,SE2->E2_FILIAL,SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,SE2->E2_TIPO,SE2->E2_FORNECEDOR,SE2->E2_LOJA) //Calcula a base do imposto descontando os impostos da nota, conforme parâmetrização  
					Else
						nValBase := FCalcBase(FRM->FRM_BSCALC,nValor,SE1->E1_FILIAL,SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_TIPO,SE1->E1_CLIENTE,SE1->E1_LOJA) //Calcula a base do imposto descontando os impostos da nota, conforme parâmetrização  						
					EndIf
					aTemp := FRetAliq(FRN->FRN_IMPOST, FRN->FRN_SEQ, cNatur, FRM->FRM_CARTEIRA, nValBase) // Retorna a aliquota,a redução e o fator, se houver					
					If Len(aTemp) >= 5
						nAliq 			:= 	aTemp[1] //Aliquota
						nReduc 			:= 	aTemp[2] //Redução
						nFator 			:= 	aTemp[3] //Fator
				        nValFator		:= 	aTemp[4] //Valor do piso do conceito	    
				        nOperacao		:= 	aTemp[5] //Verifica se adiciona ou subtrai o valor do fator
					EndIf
					nValRet			:= 	FCalcRet(FRN->FRN_IMPOST, FRN->FRN_SEQ, FRM->FRM_CARTEIRA, cNatur, nValBase,nAliq,nReduc,nFator,nValFator,nOperacao) // Calcula o valor que deveria reter
				   	nValCalc 	 	:= 	nValRet // Calcula o valor da retenção efetiva
				   	If !Empty(nValBx) .And. nValor > nValBx
				   		If FRM->FRM_RGPARC == "1"  //Proporcionaliza
							nValCalc := FCalcRet(FRN->FRN_IMPOST, FRN->FRN_SEQ, FRM->FRM_CARTEIRA, cNatur, nValBx,nAliq,nReduc,nFator,nValFator,nOperacao) // Calcula o valor que deveria reter				   				
				   		Else   
				   			nTotRetTx := 0
					   		aRetTx :=	{}
						
							If cTipo == "1" 							
						 		aRetTx := FaRecImp(SE2->E2_FILIAL,cTipo,SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_FORNECE, SE2->E2_LOJA,Iif (FRM->FRM_APLICA == "1", "I","R"),SE2->E2_NATUREZ,FRM->FRM_FATGER)	
						  	Else                                                                                                                                
						  		aRetTx := FaRecImp(SE1->E1_FILIAL,cTipo,SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_CLIENTE, SE1->E1_LOJA,Iif (FRM->FRM_APLICA == "1", "I","R"),SE1->E1_NATUREZ,FRM->FRM_FATGER)	
						  	EndIf 
					  	
					  		For nRetTx := 1 To Len(aRetTx)
						   		nTotRetTx +=  aRetTx[nRetTx][9]
						  	Next    
						  	nDifRetTx := 0
							nDifRetTx := nValRet - nTotRetTx //Calcula o quanto preciso reter ainda		
							nValCalc := nDifRetTx					  	
						  	If nTotRetTx < nValRet
				   				If  nValRet > nValBx // Se o valor que deve ser retido for maior que o valor baixado, retém o quanto puder. 
									If nDifRetTx >= nValBx													   					                                                                                         
										nValCalc := nValBx - 0.01					   					
							   		EndIf
					   			EndIf
					   		Else
					   			nValCalc := 0 //Se já reteve o valor integral do imposto, não deve ser gerado mais nenhum título
							EndIf
					   	EndIf
					EndIf   
        
					// Cálculo do Valor do Imposto qdo regra de aplicação definida como Retenção ou Imposto			
					If 	nValCalc > 0  .And. (!Empty(FRM->FRM_TPABT) .Or. !Empty(FRM->FRM_TPTIT)) 
						If 	cFatGer <> "9" .And. lGrava
						   	dVencto :=	FCalcVenc(IIf(cTipo == "1", SE2->E2_EMISSAO,SE1->E1_EMISSAO),FRM->FRM_VCDIA,FRM->FRM_VCTIPO,FRM->FRM_VCDUTI,FRM->FRM_VCCONT,FRM->FRM_VCFAT,FRM->FRM_VDTVLD)
							cSiglaImp := FaIncNat(Iif(cTipo =="1","2","1"), FRM->FRM_SIGLA)
							If cTipo == "1"  
								nRecno := SE2->(Recno())
								/* Gerar Título de Abatimento de Retenção - SE2 */
								FaGrvImp(cTipo,SE2->E2_PREFIXO, SE2->E2_NUM, SE2->E2_PARCELA, SE2->E2_TIPO, SE2->E2_FORNECE, SE2->E2_LOJA, nValCalc, Iif (FRM->FRM_APLICA == "1", "I","R"), Iif (FRM->FRM_APLICA == "1", FRM->FRM_TPTIT,FRM->FRM_TPABT), cTitPai,dVencto,cOrigem,nRecno,cSiglaImp,cSeqBx,cFatGer)
							ElseIf cTipo == "2"          
								nRecno := SE1->(Recno())                                         
								FaGrvImp(cTipo,SE1->E1_PREFIXO, SE1->E1_NUM, SE1->E1_PARCELA, SE1->E1_TIPO, SE1->E1_CLIENTE, SE1->E1_LOJA, nValCalc, Iif (FRM->FRM_APLICA == "1", "I","R"), Iif (FRM->FRM_APLICA == "1", FRM->FRM_TPTIT,FRM->FRM_TPABT),cTitPai,dVencto,cOrigem,nRecno,cSiglaImp,cSeqBx,cFatGer)  
							EndIf						
						EndIf 
						// Array antigo
						/*  
						aImpostos := {} //Limpa o array de detalhes
						AAdd(aImpostos,FRM->FRM_SIGLA)	//Sigla
						AAdd(aImpostos,nValBase) 	 	//Valor Base
						AAdd(aImpostos,nAliq) 	 		//Alíquota
						AAdd(aImpostos,nValCalc) 	 	//Imposto Calculado
						AAdd(aImpostos,nValRet) 	 	//Imposto a ser retido
						AAdd(aImpostos,FRM->FRM_APLICA) //Tipo        
						AAdd(aRetorno,aImpostos) 		//Enche o Array com os dados de cada imposto para a natureza 
						*/
						// 
						// Usar a logica do Concep
						If Len(aRetorno) > 0
						   	nPosConcept := Ascan(aRetorno,{|x,y| x[7] == FRN->FRN_IMPOST})
						endif   	
				    	If nPosConcept == 0
							AADD(aRetorno,{FRN->FRN_CONCEP,"",nValBase,nAliq,nValCalc,"",FRN->FRN_IMPOST})
						Else
							aRetorno[1][3] += nValBase
							aRetorno[1][5] += nValCalc
				    	EndIf
					EndIf
				EndIf
				FRM->( DbSkip() )
			EndDo
		EndIf
		
		FRN->( DbSkip() )
	EndDo			
EndIf   

If cTipo == "1"
	RestArea(aAreaSE2)
ElseIf cTipo == "2"                  
	RestArea(aAreaSE1)
EndIf
RestArea(aAreaFRM)
RestArea(aAreaFRN)

Return(aRetorno)

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FTipPessoa³ Autor ³ Rodrigo Gimenes       ³ Data ³ 11/11/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Verifica o tipo de pessoa do cliente/fornecedor             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³FTipPessoa(cTipo,cCodigo)                        			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Generico  - Localizações                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FTipPessoa(cTipo,cCodigo)

Local aArea		:= GetArea() //Salva a área atual 
Local cRetorno  := ""


If cTipo == "2"
	DbSelectarea("SA1")
	SA1->( dbSetOrder(1) )
	If SA1->( dbSeek(xFilial("SA1") + cCodigo ))
		cRetorno := SA1->A1_TIPO
	EndIf
Elseif cTipo == "1"
	DbSelectarea("SA2")
	SA2->( dbSetOrder(1) )
	If SA2->( dbSeek(xFilial("SA2") + cCodigo ) )
		cRetorno := SA2->A2_TIPO	
	EndIf
EndIf

RestArea(aArea)

Return(cRetorno)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |FCalcRet  ºAutor  ³	Rodrigo Gimenes  º Data ³  11/11/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Calcula o valor do Imposto                             	  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/    
Function FCalcRet(cImposto, cSequencia, cCarteira, cNatur, nValor,nAliq,nReduc,nFator,nValFator, nOperacao)   


Local nValImp 	:= 0
		                                 
If nAliq > 0
	If nValFator > 0  
		If nOperacao == 1                                        
			nValImp := nFator + (( nValor - nValFator ) * (nAliq / 100) ) 
		Else                                                               
			nValImp := 	nFator - ((nValor - nValFator ) * (nAliq / 100) ) 
		EndIf
	Else
		nValImp := 	(nAliq 	* nValor )   / 100  
	EndIf
EndIf
If nReduc > 0
	nValImp := nValImp - (nReduc * nValImp ) / 100  			
EndIf 
 
Return nValImp  


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |FCalcBase ºAutor  ³	Rodrigo Gimenes  º Data ³  11/11/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Calcula a base do Imposto                             	  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/    
Function FCalcBase(cBaseCalc,nValor,cFili,cPrefixo,cNumero,cParcela, cTipo, cCliFor, cLoja)   

Local aAreaSD1 	:= SD1->(GetArea())
Local aAreaSF1 	:= SF1->(GetArea())
Local aAreaSD2 	:= SD2->(GetArea())
Local aAreaSF2 	:= SF2->(GetArea())
Local aImpInf	:= {} 
Local nX	 	:= 0
Local nDesconto := 0          

If cBaseCalc == "1" //Desconta os valores dos impostos já calculados na Nota

	//Valida se o título é proveniente de nota de entrada
	
	dbSelectArea("SF1")
	dbSetOrder(1)
	If SF1->(dbSeek(xFilial("SF1")+	cNumero+cPrefixo+cCliFor+cLoja))
	
		dbSelectArea("SD1")
	 	SD1->(DbSetOrder(1))
	 	
	 	If SD1->(DbSeek(xFilial("SD1")+SF1->F1_DOC+SF1->F1_SERIE+SF1->F1_FORNECE+SF1->F1_LOJA))
	
			While !SD1->(Eof()) .And. xFilial("SD1") == SD1->D1_FILIAL .And.;
				  SF1->F1_DOC == SD1->D1_DOC .And. SF1->F1_SERIE == SD1->D1_SERIE .And.;
				  SF1->F1_FORNECE == SD1->D1_FORNECE .And. SF1->F1_LOJA == SD1->D1_LOJA            
	   			
	   			aImpInf := TesImpInf(SD1->D1_TES)
	   		   
				For nX := 1 to Len (aImpInf)
					nDesconto += SD1->(FieldGet(FieldPos(aImpInf[nX][02])))
				Next nX
	                    
	 			SD1->(dbSkip())
	 
	   		EndDo 
	   		
		EndIf
	EndIf

	//Valida se o título é proveniente de nota de saída

	dbSelectArea("SF2")
	dbSetOrder(1)
	If SF2->(dbSeek(xFilial("SF2")+	cNumero+cPrefixo+cCliFor+cLoja))
	
		dbSelectArea("SD2")
	 	SD2->(DbSetOrder(1))
	 	
	 	If SD2->(DbSeek(xFilial("SD1")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA))
	
			While !SD2->(Eof()) .And. xFilial("SD2") == SD2->D2_FILIAL .And.;
				  SF2->F2_DOC == SD2->D2_DOC .And. SF2->F2_SERIE == SD2->D2_SERIE .And.;
				  SF2->F2_CLIENTE == SD2->D2_CLIENTE .And. SF2->F2_LOJA == SD2->D2_LOJA            
	   			
	   			aImpInf := TesImpInf(SD2->D2_TES)
	   		   
				For nX := 1 to Len (aImpInf)
					nDesconto += SD1->(FieldGet(FieldPos(aImpInf[nX][02])))
				Next nX
	                    
	 			SD1->(dbSkip())
	 
	   		EndDo 
	   		
		EndIf
	EndIf

EndIf

nValor -= nDesconto                                                     

RestArea(aAreaSD1)
RestArea(aAreaSF1)
RestArea(aAreaSD2)
RestArea(aAreaSF2)

Return nValor     

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |FRetAliq  ºAutor  ³	Rodrigo Gimenes  º Data ³  11/11/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna a alíquota e a redução, se houver,do Imposto        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/    
Function FRetAliq(cImposto,cSequencia,cNatur,cCarteira,nValor)   

Local aArea 	:= GetArea()
Local aAreaFRN  := FRN->(GetArea())
Local aAreaFRM  := FRM->(GetArea())
Local nValAliq 	:= 0 
Local nValRedu	:= 0  
Local nFator	:= 0
Local nValFator	:= 0
Local nValPiso	:= 0
Local nOperacao	:= 0
Local aRet		:= {}

DbSelectArea("FRN")
FRN->( DbSetOrder(2) )  
If 	FRN->( DbSeek(xFilial("FRN") + cNatur + cImposto + cSequencia ) ) 	
	DbSelectArea("FRM")
	FRM->( DbSetOrder(2) )
	If FRM->( dbSeek(xFilial("FRM") + FRN->FRN_IMPOST + FRN->FRN_SEQ + cCarteira ) ) 
		If	!Empty(FRN->FRN_CONCEP)  
			DbSelectArea("CCR")
			CCR->( dbSetOrder(1) ) 
			If CCR->( dbSeek(xFilial("CCR")+AvKey(FRN->FRN_CONCEP,"CCR_CONCEP")) ) 
				While !CCR->(EOF()) .AND. CCR->CCR_CONCEP == FRN->FRN_CONCEP
					If CCR->CCR_VALOR > nValor
						If	CCR->CCR_ALIQ 	<> 	0 
							nValAliq 	:=	CCR->CCR_ALIQ
							If cPaisLoc $ "AUS|COS"
								nFator 	 	:= CCR->CCR_FATOR 
								nValFator	:= nValPiso
								nOperacao	:= CCR->CCR_OPERAC
							EndIf
						ElseIf FRM->FRM_ALIQ <> 0
							nValAliq := 	FRM->FRM_ALIQ
						EndIf
						If	CCR->CCR_REDUC 	<> 	0
							nValRedu := CCR->CCR_REDUC
						ElseIf FRN->FRN_REDUC <> 0
							nValRedu := FRN->FRN_REDUC
						EndIf
						Exit				
					EndIf 
					nValPiso := CCR->CCR_VALOR
					CCR->( DbSkip() )	
				EndDo
					
			EndIf
		ElseIf  Empty(FRN->FRN_CONCEP)	
			If 	FRM->FRM_ALIQ 		<> 	0				
				nValAliq := 	FRM->FRM_ALIQ
			endif	
			If FRN->FRN_REDUC <> 0
				nValRedu := FRN->FRN_REDUC
			EndIf
	  	EndIf
	EndIf
EndIf

//Popula o vetor com os valores
aAdd(aRet,nValAliq)
aAdd(aRet,nValRedu)
aAdd(aRet,nFator)
aAdd(aRet,nValFator)  
aAdd(aRet,nOperacao)  


RestArea(aAreaFRN)
RestArea(aAreaFRM)             
RestArea(aArea)

Return aRet     




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |FCalcVenc ºAutor  ³	Rodrigo Gimenes  º Data ³  11/11/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Calcula a data de vencimento do título de imposto        	  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/    
Function FCalcVenc(dVencto,nVcDia,cVcTipo,cVcDuti,cVcCont,nVcFat,cVdtvld)   

Local aArea 	:= GetArea()
Local nDia 		:= 0  //Dia
Local nMes		:= 0 //Mes
Local nAno		:= 0 //Ano
Local nDiaSem	:= 0 //Dia da semana
Local dTemp 	:= dVencto                    
Local nTemp 	:= 0    
Local nDiaCorr 	:= 0


//Desmembro a data atual para poder calcular a data de vencimento
nDia := Day(dVencto)
nMes := Month(dVencto)
nAno := Year(dVencto)
nDiaSem := Dow(dVencto)


If cVcCont == "1" //Contador = Semana
	If nVcFat > 0  
		nTemp :=  0
		nTemp :=  (9 - nDiaSem) + ((nVcFat-1) * 7) //Calcula quantos dias faltam para iníciar a próxima, e depois adiciona o numero de dias referentes às semanas do contador
	EndIf
	dTemp := dVencto + nTemp
Else //Contador == Mês
	nMes  :=  Month(dVencto) + nVcFat
	nTemp := 0
	//Se o mês for maior que doze, tenho de somar os anos.
	If nMes > 12
		nTemp :=  Int(nMes / 12) //Verifica se deve adicionar anos ao ano atual
		nMes  :=  nMes - (12 * nTemp)
	EndIf
	nAno  :=  Year(dVencto)  + nTemp
	dTemp := Ctod("01/" + CValToChar(nMes) + "/" + CValToChar(nAno))
EndIf      

If cVcTipo == "1" //Vencimento com dia fixo 
	nMes  :=  Month(dTemp)
	nAno  :=  Year(dTemp) //+Iif(Month(dTemp) == 12,1,0)
	dTemp := Ctod(cValToChar(nVcDia) + "/" + CValToChar(nMes) + "/" + CValToChar(nAno))
	
Else //Vencimento com contagem de dias
	If cVcCont == "2" 
		nVcDia --
	EndIf 
	If cVcDuti == "1" //Verifica se utiliza dia útil	 
		For nDiaCorr := 1 To nVcDia
			dTemp := DataValida((dTemp + 1),.T.)
		Next
	Else                       
		dTemp := dTemp + nVcDia //Matém
		//Data válida
		If cVdtvld == "1" //Posterga
			dTemp := DataValida(dTemp,.T.)
		ElseIf cVdtvld == "2" //Adianta                      
			dTemp := DataValida(dTemp,.F.)
		EndIf
	EndIf
EndIf

//Se a data calculada for menor que a emissão\vencimento original, prevalece a última
If dTemp < dVencto
	dTemp := dVencto
EndIf

dRet := dTemp

RestArea(aArea)

Return dRet
              

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |FaDelImp  ºAutor  ³	Rodrigo Gimenes  º Data ³  17/11/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Deleta o registro de imposto                          	  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/    
Function FaDelImp(cFili,cPrefixo,cNumero,cParcela,cCliFor,cLoja,lAtuSldNat,cCarteira,cNat,cSeq,cFatGer)   

Local aArea		:= GetArea()
Local aAreaSE1 	:= {}
Local aAreaSE2 	:= {}
Local cTipoTit	:= ""
Local aImps		:= ""
Local nImps		:= 0
Default cSeq 	:= "" 

aImps := FaImpSeq(cCarteira,cNat,cFatGer)

For nImps := 1 To Len(aImps)
                     
	If cCarteira == "1"   
		If FaAplica(cNat,aImps[nImps][1],aImps[nImps][2],cCarteira)  == "I" // Se for uma retenção(Aplicação Imposto), deve procurar títulos com o fornecedor padrão para abatimentos
			cCliFor := FaIncForn()
			cLoja 	:= "00"
		EndIf
	
		aAreaSE2 := SE2->(GetArea("SE2"))
		DbSelectArea("SE2")
		SE2->(DbSetOrder(1)) //E2_FILIAL+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA                                                                                                
		SE2->(dbSeek(cFili+cPrefixo+cNumero))
		While !SE2->(Eof( )) .And. SE2->(E2_FILIAL+E2_PREFIXO+E2_NUM) == cFili+cPrefixo+cNumero
	
			If Empty(cTipoTit) //Só faço a verificação de tipos de titulos gerados como imposto na primeira vez
				cTipoTit := FaTipoImp(cNat,cCarteira,cFatGer)  
			EndIf
			
			If SE2->(E2_FORNECE+E2_LOJA) == (cCliFor+cLoja) .And. SE2->E2_TIPO $ cTipoTit  .And. SE2->E2_SALDO != 0 .And. Alltrim(SE2->E2_ORDPAGO) == AllTrim(cSeq)
	
				If lAtuSldNat
					AtuSldNat(cNat, SE2->E2_VENCREA, SE2->E2_MOEDA, "2", "P", SE2->E2_VALOR, SE2->E2_VLCRUZ, "-")
				Endif		
				RecLock( "SE2" ,.F.,.T.)
				SE2->(dbDelete( ))
			EndIf
			SE2->(dbSkip())
		Enddo
		RestArea(aAreaSE2)
	ElseIf cCarteira == "2"
	    aAreaSE1 := SE1->(GetArea("SE1"))
		DbSelectArea("SE1")
		SE1->(DbSetOrder(1)) //E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO                                                                                                                  
		SE1->(dbSeek(cFili+cPrefixo+cNumero))
		While !SE1->(Eof( )) .And. SE1->(E1_FILIAL+E1_PREFIXO+E1_NUM) == cFili+cPrefixo+cNumero
	
			If Empty(cTipoTit) //Só faço a verificação de tipos de titulos gerados como imposto na primeira vez
				cTipoTit := FaTipoImp(cNat,cCarteira,cFatGer)  
			EndIf  
		
			If SE1->(E1_CLIENTE+E1_LOJA) == (cCliFor+cLoja) .And. SE1->E1_TIPO $ cTipoTit  .And. SE1->E1_SALDO != 0
				If lAtuSldNat 
					AtuSldNat(cNat, SE1->E1_VENCREA, SE1->E1_MOEDA, "2", "R", SE1->E1_VALOR, SE1->E1_VLCRUZ, If(SE1->E1_TIPO$MVABATIM,"+","-"),,FunName(),"SE1",SE1->(Recno()))
				Endif		
				RecLock( "SE1" ,.F.,.T.)
				SE1->(dbDelete( ))
			EndIf
			SE1->(dbSkip())
		Enddo 
		RestArea(aAreaSE1)                      	
	EndIf
Next

RestArea(aArea)

Return      
               

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |FaTipoImp ºAutor  ³	Rodrigo Gimenes  º Data ³  17/11/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna os tipos de documento utilizados para o imposto     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/    
Function FaTipoImp(cCodNat,cCarteira,cFatGer)  

Local aArea		:= GetArea()
Local cRet		:= ""



DbSelectArea("FRN")
FRN->( DbSetOrder(2)) // FRN_FILIAL+FRN_CODNAT+FRN_IMPOST+FRN_SEQ                                                                                                                        
If FRN->( DbSeek(xFilial("FRN") + cCodNat ) ) 
	While !FRN->(Eof()) .And. (FRN->FRN_FILIAL + FRN->FRN_CODNAT) == xFilial("FRN") + cCodNat
		DbSelectArea("FRM")
		FRM->( DbSetOrder(2) ) //FRM_FILIAL+FRM_COD+FRM_SEQ+FRM_CARTEI                                                                                                                           
		If FRM->(dbSeek(xFilial("FRM") + FRN->FRN_IMPOST + FRN->FRN_SEQ)) 
			If FRM->FRM_CARTEI	$ (cCarteira+"|3") .And. FRM->FRM_FATGER == cFatGer
				cRet += Iif(Empty(FRM->FRM_TPABT),"",FRM->FRM_TPABT + "|") + Iif(Empty(FRM->FRM_TPTIT),"",FRM->FRM_TPTIT + "|")
			EndIf
		EndIf
		FRN->(DbSkip())
	EndDo
Else
	DbSelectArea("FRM")
	FRM->( DbSetOrder(3) ) //FRM_FILIAL+FRM_SIGLA+FRM_CARTEI+FRM_MSBLQL  
	FRN->( DbSeek(xFilial("FRM") + cCodNat + cCarteira ) )                                                                                                                     
	While !FRM->(Eof()) .And. FRM->(FRM_FILIAL + FRM_SIGLA) == (xFilial("FRN") + cCodNat)
		If FRM->FRM_CARTEI	$ (cCarteira+"|3") .And. FRM->FRM_FATGER == cFatGer
			cRet += Iif(Empty(FRM->FRM_TPABT),"",FRM->FRM_TPABT + "|") + Iif(Empty(FRM->FRM_TPTIT),"",FRM->FRM_TPTIT + "|")
		EndIf
		FRM->(DbSkip())
	EndDo	
EndIf

If Len(cRet) > 0  
	cRet := Substr(cRet,1,Len(cRet)-1)
EndIf

RestArea(aArea)
		
Return cRet     

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |FaIncForn ºAutor  ³	Rodrigo Gimenes  º Data ³  17/11/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna os tipos de documento utilizados para o imposto     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/    
Function FaIncForn()  

Local aArea		:= GetArea()
Local aAreaSA2	:= SA2->(GetArea())                    
Local nTamCod	:= TamSx3("A2_COD")[1]
Local cCodigo	:= Substr(SuperGetMv("MV_UNIAO",.F.) + Space(nTamCod),1,nTamCod)
Local cEst		:= SuperGetMv("MV_ESTADO",.F.)
//Para Austrália 
Local cNomeRed	:= "APO" 
Local cNome   	:= "AUTRALIAN TAX OFFICE"



DbSelectarea("SA2")
SA2->( dbSetOrder(1) ) //A2_FILIAL+A2_COD+A2_LOJA                                                                                                                                                                                                                                                                               
If !SA2->( dbSeek(xFilial("SA2") + cCodigo + "00") ) //Se não existir o fornecedor, cria 
	Reclock("SA2",.T.)
	SA2->A2_FILIAL 	:= xFilial("SA2")
	SA2->A2_COD 	:= cCodigo
	SA2->A2_LOJA	:= "00"
	SA2->A2_NOME	:= cNome  
	SA2->A2_NREDUZ 	:=  cNomeRed
	SA2->A2_BAIRRO 	:= "."
	SA2->A2_MUN 	:= "."
	SA2->A2_EST 	:= cEst
	SA2->A2_END 	:= "."
	SA2->A2_TIPO	:= "J"
	MsUnlock()
Else
	cCodigo := SA2->A2_COD
EndIf

RestArea(aAreaSA2)		
RestArea(aArea)

Return(cCodigo)  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |FaFatGer  ºAutor  ³Paulo Leme          º Data ³  25/05/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³  Identifica Fato Gerador da Retenção 1-Emissao ou 2-Baixa  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FINXIMP                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FaFatGer(cTipo,cNatur)

Local aArea 	:= GetArea()  
Local cFatGer 	:= " "  
 


DbSelectArea("FRN")
FRN->( DbSetOrder(2) )  
If 	FRN->( DbSeek( xFilial("FRN") + cNatur ) )  
	While 	!FRN->( Eof() ) .And. FRN->(xFilial("FRN") + FRN_CODNAT) 	== 	xFilial('FRN') 	+ cNatur	
		If 	FRN->FRN_MSBLQL	<>	'1'      
			DbSelectArea("FRM")
			FRM->( DbSetOrder(2) )
			FRM->( dbSeek(xFilial("FRM") + FRN->FRN_IMPOST + FRN->FRN_SEQ ) ) 
			While 	!FRM->( Eof() ) .And. FRM->(xFilial("FRM") + FRM->FRM_COD + FRM->FRM_SEQ) 	== 	xFilial('FRM') 	+ FRN->FRN_IMPOST + FRN->FRN_SEQ				
			    If 	FRM->FRM_CARTEI	$ (cTipo+"|3")
					cFatGer	:= FRM->FRM_FATGER
					Exit
				EndIf
				FRM->( DbSkip() )
			EndDo	 
		EndIf 
		If 	cFatGer	<> " "
			Exit
		EndIf								
		FRN->( DbSkip() ) 
	EndDo
EndIf

RestArea(aArea)

Return cFatGer

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |FaGrvImp  ºAutor  ³Rodrigo Gimenes     º Data ³  25/11/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³  Gera o título de retenção/Imposto                         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FINXIMP                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FaGrvImp(cCarteira,cPrefixo, cNum, cParcela, cTipo, cCliFor, cLoja, nValCalc, cAplica, cTipoDoc, cTitPai,dVencto,cOrigem,nRecno,cNatur,cSeqBx,cFatGer)  

Local aArea 	:= GetArea() 
Local aAreaSE1	:= {}  
Local aAreaSE2  := {} 

If cCarteira ==  "1"
	If cAplica == "I"  .And. cFatGer == "1"
		aAreaSE2	:= SE2->(GetArea())  
		dbSelectArea("SE2")
		SE2->(DbGoto(nRecno))
 		RecLock("SE2",.F.)
		E2_VALOR    := SE2->E2_VALOR  - nValCalc
		E2_SALDO    := SE2->E2_SALDO  - nValCalc
		E2_VLCRUZ   := SE2->E2_VLCRUZ - nValCalc						
		MsUnLock() 
		RestArea(aAreaSE2)
	EndIf
	FGerTxCP(cPrefixo, cNum, cParcela, cTipo, cCliFor, cLoja, nValCalc, cAplica, cTipoDoc,cTitPai,dVencto,cOrigem,cNatur,cSeqBx)  
Else                                                                                 
	If cAplica == "I" .And. cFatGer == "1"
		aAreaSE1	:= SE1->(GetArea())  
		dbSelectArea("SE1")
		SE2->(DbGoto(nRecno))
		RecLock("SE1",.F.)
		E1_VALOR    := SE1->E1_VALOR  - nValCalc
		E1_SALDO    := SE1->E1_SALDO  - nValCalc
		E1_VLCRUZ   := SE1->E1_VLCRUZ - nValCalc						
		MsUnLock()    
		RestArea(aAreaSE1)
	EndIf
	FGerTaxaCR(cPrefixo, cNum, cParcela, cTipo, cCliFor, cLoja, nValCalc, cAplica, cTipoDoc,dVencto,cOrigem,cNatur,cSeqBx)  
EndIf


RestArea(aArea)

Return ()

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FGerTaxaCP³ Autor ³ Rodrigo Gimenes       ³ Data ³ 28/11/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Gera  titulo de abatimento no Contas a Pagar - Austrália    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³fGerAbatCP (cPrefixo, cTitulo, cParcela, cTipoDoc, nFornec, ³±±
±±³			 ³	nLoja,nValAbat, cTipoRet, cTpAbt, cTitPai,dVencto,cOrig)  ³±±
±±³ 		 ³                     		  								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Generico  - Austrália                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FGerTxCP(cPrefixo, cTitulo, cParcela, cTipoDoc, cFornec, cLoja, nValAbat, cTipoRet, cTpAbt, cTitPai,dVencto,cOrig,cNatur,cSeqBx)  
LOCAL aArea			:= GetArea() 
LOCAL aAreaSE2 		:= {}
LOCAL aAbatimento	:= {}
LOCAL aDadosTit 	:= {}
LOCAL lOk 			:= .T. 
LOCAL cSE2Filter 	:= " "   
Local cFornTx		:= Iif(cTipoRet == "I",FaIncForn(),cFornec) 
Local cLojaTx		:= Iif(cTipoRet == "I","00",cLoja) 
Local cParcTx		:= cParcela	
Local nTemp 		:= 0 	
Default dVencto 	:= CTOD("//")
Default cOrig 		:= "FINA050" 
Default cSeqBx		:= ""
 


//Posicionar no Titulo original (SE2)
SE2->(dbSetOrder(1))
If !SE2->(dbSeek(xFilial("SE2")+cPrefixo+cTitulo+cParcela+cTipoDoc+cFornec+cLoja))
	Help(" ",1, STR0001     ,, STR0002      , 4,0)  //"Titulo " "Titulo não encontrado  " 
	Return .F.
EndIf

//Evitar duplicates  
aAreaSE2   := SE2->(GetArea())
If !Empty(SE2->(DbFilter()))
	cSE2Filter := SE2->(DbFilter())  
	DbselectArea("SE2")
	Set Filter To  
EndIf

//Verifica se já existe o título, e vai trocando a parcela
SE2->(dbSetOrder(1))
If SE2->(dbSeek(xFilial("SE2")+cPrefixo+cTitulo+cParcTx+cTpAbt+cFornTx+cLojaTx))
	While !SE2->(EOF()) .And. (cPrefixo+cTitulo+cParcTx+cTpAbt+cFornTx+cLojaTx	) == SE2->(E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA)
		nTemp++		
		cParcTx := cValToChar(nTemp)
		SE2->(DbSkip())	
	EndDo
EndIf
If !Empty(cSE2Filter)		 
	DbselectArea("SE2")	
	Set Filter To &cSE2Filter
EndIf
RestArea(aAreaSE2)

//Verificar se valor do abatimento é maior ou igual que o titulo original
If nValAbat > SE2->E2_VALOR   
	Help(" ",1, STR0003     ,, STR0004      , 4,0)  // "Valor a Abater " "Valor a Abater maior que o valor do titulo  " 
	Return .F.
EndIf

//Verificar se existe saldo no titulo original
If (nValAbat > SE2->E2_SALDO .and. !Empty(SE2->E2_BAIXA)) .or.   SE2->E2_SALDO == 0
	Help(" ",1, STR0001     ,, STR0005       , 4,0)  //"Titulo ""Titulo Sem Saldo a Abater "
	Return .F.
EndIf	

	          
//Guarda dados do titulo principal
aDadosTit := {SE2->E2_PREFIXO, SE2->E2_NUM, SE2->E2_PARCELA, SE2->E2_TIPO, SE2->E2_NATUREZ, SE2->E2_FORNECE,;
SE2->E2_LOJA, SE2->E2_VALOR, SE2->E2_VENCTO, SE2->E2_HIST, SE2->E2_EMISSAO,  SE2->E2_MOEDA }
	 
	 
If ( Alltrim(cTipoDoc) = "NF" .OR. "ND"$ Alltrim(cTipoDoc)).and. nValAbat > 0
                     
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gerar Título de Abatimento de Retenção (por exemplo: TIPO="IV-","IR-",etc...)     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ					
	aAbatimento := {}
	AADD(aAbatimento , {"E2_PREFIXO", 	aDadosTit[1]            							, NIL})	
	AADD(aAbatimento , {"E2_NUM"    , 	aDadosTit[2]			    						, NIL})              
	AADD(aAbatimento , {"E2_PARCELA",	cParcTx		            							, NIL})              
    AADD(aAbatimento , {"E2_TIPO"   , 	cTpAbt   		   	 		  						, NIL})
	AADD(aAbatimento , {"E2_FORNECE", 	Iif(cTipoRet == "I",FaIncForn(), aDadosTit[6])		, NIL})
	AADD(aAbatimento , {"E2_LOJA"   , 	Iif(cTipoRet == "I","00",aDadosTit[7])				, NIL})
	AADD(aAbatimento , {"E2_VALOR"  , 	nValAbat             								, NIL})
	AADD(aAbatimento , {"E2_VLCRUZ" , 	nValAbat             								, NIL})
	AADD(aAbatimento , {"E2_NATUREZ", 	cNatur				 								, NIL})
	AADD(aAbatimento , {"E2_EMISSAO", 	aDadosTit[11]           							, NIL})
	AADD(aAbatimento , {"E2_VENCTO" , 	dVencto												, NIL})
	AADD(aAbatimento , {"E2_VENCREA", 	dVencto												, NIL})
	AADD(aAbatimento , {"E2_VENCORI", 	dVencto												, NIL})
	AADD(aAbatimento , {"E2_EMIS1"  , 	dDataBase               							, NIL})
	AADD(aAbatimento , {"E2_MOEDA"  , 	aDadosTit[12]       								, NIL})
 	AADD(aAbatimento , {"E2_HIST"   , 	Iif(cTipoRet == "R",STR0006,STR0007)				, NIL}) //"Abatimento de Retenção " "Retenção de Taxas"                                                          	
	AADD(aAbatimento , {"E2_ORIGEM" , 	cOrig 	            								, NIL})   
	If !Empty(cSeqBx)
		AADD(aAbatimento , {"E2_ORDPAGO", 	cSeqBx 	            								, NIL})  //Para Baixas parciais, é importante a sequencia, para o caso de estorno.
	EndIf
	

	lMsErroAuto := .F.
	lMsHelpAuto := .T.

	MSExecAuto({|x, y| FINA050(x, y)}, aAbatimento, 3)
	If lMsErroAuto
		lOk := .F.
		MostraErro()
	EndIf
EndIf

//Recuperar as areas
RestArea(aArea)

Return lOk
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FGerTaxaCR³ Autor ³ Rodrigo Gimenes       ³ Data ³ 28/11/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Gera  titulo de abatimento no Contas a Receber - Austrália  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³FGerTaxaCR(cPrefixo, cTitulo, cParcela, cTipoDoc, cClient,  ³±±
±±³          ³cLoja, nValAbat, cTipoRet, cTpAbt,dVencto,cOrig) 			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Generico  - Austrália                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FGerTaxaCR(cPrefixo, cTitulo, cParcela, cTipoDoc, cClient, cLoja, nValAbat, cTipoRet, cTpAbt,dVencto,cOrig,cNatur)  

LOCAL aArea			:= GetArea()
LOCAL aAreaSE1		:= SE1->(GetArea())
LOCAL aAbatimento	:= {}
LOCAL aDadosTit 	:= {}
LOCAL lOk 			:= .T.
Local cSE1Filter 	:= ""  
Local cParcTx		:= cParcela	 
Local nTemp 		:= 0    
Default dVencto 	:= CTOD("//")
Default cOrig 		:= "FINA040"


//Posicionar no Titulo original (SE1)
DbSelectArea("SE1")
SE1->(dbSetOrder(1))
If !SE1->(dbSeek(xFilial("SE1")+cPrefixo+cTitulo+cParcela+cTipoDoc+cClient+cLoja))
	Help(" ",1, STR0001     ,, STR0002      , 4,0)  //"Titulo " "Titulo não encontrado  " 
	Return .F.
EndIf         


//Verificar se valor do abatimento é maior ou igual que o titulo original
If nValAbat > SE1->E1_VALOR   
	Help(" ",1, STR0003     ,, STR0004      , 4,0)  // "Valor a Abater " "Valor a Abater maior que o valor do titulo  " 
	Return .F.
EndIf

//Verificar se existe saldo no titulo original
If (nValAbat > SE1->E1_SALDO .and. !Empty(SE1->E1_BAIXA)) .or.   SE1->E1_SALDO == 0
	Help(" ",1, STR0001     ,, STR0005       , 4,0)  //"Titulo ""Titulo Sem Saldo a Abater "
	Return .F.
EndIf	

//Evitar duplicates  
aAreaSE1   := SE1->(GetArea())
If !Empty(SE1->(DbFilter()))
	cSE1Filter := SE1->(DbFilter())  
	DbselectArea("SE1")
	Set Filter To  
EndIf

//Verifica se já existe o título, e vai trocando a parcela
SE1->(dbSetOrder(1))
If SE1->(dbSeek(xFilial("SE1")+cPrefixo+cTitulo+cParcTx+cTpAbt+cClient+cLoja))
	While !SE1->(EOF()) .And. (cPrefixo+cTitulo+cParcTx+cTpAbt+cClient+cClient	) == SE1->(E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO+E1_CLIENTE+E1_LOJA)
		nTemp++		
		cParcTx := cValToChar(nTemp)
		SE1->(DbSkip())	
	EndDo
EndIf
If !Empty(cSE1Filter)		 
	DbselectArea("SE1")	
	Set Filter To &cSE1Filter
EndIf
RestArea(aAreaSE1)

	          
//Guarda dados do titulo principal
aDadosTit := {SE1->E1_PREFIXO, SE1->E1_NUM, SE1->E1_PARCELA, SE1->E1_TIPO, SE1->E1_NATUREZ, SE1->E1_CLIENTE,;
SE1->E1_LOJA, SE1->E1_VALOR, SE1->E1_VENCTO, SE1->E1_HIST, SE1->E1_EMISSAO,  SE1->E1_MOEDA }
	 
	 
If (Alltrim(cTipoDoc) = "NF" .OR. "ND"$ Alltrim(cTipoDoc)).and. nValAbat > 0
                     
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gerar Título de Abatimento de Retenção (TIPO="IV-" ou "IR-")                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ					
				
	aAbatimento := {}
	AADD(aAbatimento , {"E1_PREFIXO", 		aDadosTit[1]            									, NIL})	
	AADD(aAbatimento , {"E1_NUM"    , 	   	aDadosTit[2]			    								, NIL})              
	AADD(aAbatimento , {"E1_PARCELA",		cParcTx		            									, NIL})              
  	AADD(aAbatimento , {"E1_TIPO"   , 		cTpAbt	         											, NIL})	
	AADD(aAbatimento , {"E1_CLIENTE", 		aDadosTit[6]            									, NIL})
	AADD(aAbatimento , {"E1_LOJA"   , 		aDadosTit[7]            									, NIL})
	AADD(aAbatimento , {"E1_VALOR"  , 		nValAbat             										, NIL})
	AADD(aAbatimento , {"E1_VLCRUZ" , 		nValAbat             										, NIL})
	AADD(aAbatimento , {"E1_NATUREZ", 		cNatur					 									, NIL})
	AADD(aAbatimento , {"E1_EMISSAO", 		aDadosTit[11]           									, NIL})
	AADD(aAbatimento , {"E1_VENCTO" , 		dVencto														, NIL})
	AADD(aAbatimento , {"E1_VENCREA", 		dVencto														, NIL})
	AADD(aAbatimento , {"E1_VENCORI", 		dVencto														, NIL})
	AADD(aAbatimento , {"E1_EMIS1"  , 		dDataBase               									, NIL})
	AADD(aAbatimento , {"E1_MOEDA"  , 		aDadosTit[12]       										, NIL})
	AADD(aAbatimento , {"E1_HIST"   , 		Iif(cTipoRet == "I",STR0006,STR0007	)						, NIL}) //"Abatimento de Retenção " "Retenção de Taxas"                                                          	
	AADD(aAbatimento , {"E1_ORIGEM" , 		cOrig	             										, NIL})

	lMsErroAuto := .F.
	lMsHelpAuto := .T.

	MSExecAuto({|x, y| FINA040(x, y)}, aAbatimento, 3)
	If lMsErroAuto
		lOk := .F.
		MostraErro()
    EndIf	
EndIf


//Recuperar as areas
RestArea(aAreaSE1)
RestArea(aArea)

Return lOk   

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ FaRecImp ³ Autor ³ Rodrigo Gimenes       ³ Data ³ 28/11/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica os impostos retidos de um título				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ FaRecImp()      							                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpN1 = Valor Irrf          								  ³±±
±±³			 ³ ExpN2 = Base Irrf                                          ³±±
±±³			 ³ ExpA1 = Dados dos titulos retidos nesta baixa              ³±±
±±³			 ³ ExpC1 = Sequencia da baixa                          		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³                                                            ³±±
±±³			 ³                                                   		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                   
Function FaRecImp(cFili,cCarteira,cPrefixo, cNumero,cCliFor, cLoja,cTipoRet,cNat,cFatGer)

Local aArea		:= GetArea() 
Local aAreaSE1 	:= {}
Local aAreaSE2 	:= {}
Local aRet		:= {}                         
Local aImpRet	:= {}
Local cFornTx	:= ""
Local cLojaTx	:= "" 
Local aImps		:= ""
Local nImps		:= 0
Default cTipoRet := ""

aImps := FaImpSeq(cCarteira,cNat,cFatGer)
    
nVlImp := 0
For nImps := 1 To Len(aImps)
	If cCarteira == "1"                           
		
		aAreaSE2 := SE2->(GetArea()) 
		If Empty(cTipoRet)
			cTipoRet := FaAplica(cNat,aImps[nImps][1],aImps[nImps][2],cCarteira)
		EndIf
		cFornTx	:= Iif(cTipoRet == "I",FaIncForn(),cCliFor) 
		cLojaTx	:= Iif(cTipoRet == "I","00",cLoja)                                                                                                 
		DbSelectArea("SE2")
		SE2->(DbSetOrder(1)) //E2_FILIAL+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA                                                                                                
		SE2->(dbSeek(cFili+cPrefixo+cNumero))
		While !SE2->(Eof( )) .And. SE2->(E2_FILIAL+E2_PREFIXO+E2_NUM)  == (cFili + cPrefixo + cNumero)
			If SE2->(E2_FORNECE+E2_LOJA) ==  (cFornTx + cLojaTx)
				aImpRet := {} 								//Limpa o array de detalhes
				AAdd(aImpRet,SE2->E2_FILIAL)				//Filial
				AAdd(aImpRet,SE2->E2_PREFIXO)				//Prefixo
				AAdd(aImpRet,SE2->E2_NUM)					//Número
				AAdd(aImpRet,SE2->E2_PARCELA)				//Parcela  
				AAdd(aImpRet,SE2->E2_TIPO)					//Tipo
				AAdd(aImpRet,SE2->E2_FORNECE)				//Fornecedor
				AAdd(aImpRet,SE2->E2_LOJA) 					//Loja
				If SE2->E2_SALDO == 0
					AAdd(aImpRet,'1') // Baixado Totalmente	//Status 
				ElseIf SE2->E2_SALDO < SE2->E2_VALOR		//Status 
					AAdd(aImpRet,'3') 	//Baixado Parcialmente
				Else										//Status 
					AAdd(aImpRet,'2') // Em aberto						
				EndIf				
				AAdd(aImpRet,SE2->E2_VALOR)				 		//Valor 
				AAdd(aRet,aImpRet) 							//Enche o Array com os dados de cada imposto 
			EndIf
			SE2->(dbSkip())
		Enddo
		RestArea(aAreaSE2)
	ElseIf cCarteira == "2"
		aAreaSE1 := SE1->(GetArea())    
		DbSelectArea("SE1")
		SE1->(DbSetOrder(1)) //E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO+E1_FORNECE+E1_LOJA                                                                                                
		SE1->(dbSeek(cFilial+cPrefixo+cNumero))
		While !SE1->(Eof( )) .And. SE1->(E1_FILIAL+E1_PREFIXO+E1_NUM+E1_CLIENTE+E1_LOJA) == cFili + cPrefixo + cNumero + cCliFor + cLoja
			aImpRet := {} 								//Limpa o array de detalhes
			AAdd(aImpRet,SE1->E1_FILIAL)				//Filial
			AAdd(aImpRet,SE1->E1_PREFIXO)				//Prefixo
			AAdd(aImpRet,SE1->E1_NUM)					//Número
			AAdd(aImpRet,SE1->E1_PARCELA)				//Parcela  
			AAdd(aImpRet,SE1->E1_TIPO)					//Tipo
			AAdd(aImpRet,SE1->E1_CLIENTE)				//Cliente
			AAdd(aImpRet,SE1->E1_LOJA) 					//Loja
			AAdd(aImpRet,IIF(SE1->E1_SALDO ==0,1,2)) 	//Status
			AAdd(aImpRet,SE1->E1_VALOR)				 	//Valor
			AAdd(aRet,aImpRet) 							//Enche o Array com os dados de cada imposto  
			SE1->(dbSkip())
		Enddo
		RestArea(aAreaSE1)
	EndIf
Next

RestArea(aArea)
Return aRet
         

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |FaAplica  ºAutor  ³Rodrigo Gimenes	 º Data ³  29/11/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³  Identifica se é imposto ou retenção                       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ FINXIMP                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FaAplica(cNatureza,cImposto,cSeq,cCarteira)

Local aArea 	:= GetArea()  
Local cAplica 	:= " "  
 


DbSelectArea("FRN")
FRN->( DbSetOrder(2) )  
If 	FRN->( DbSeek( xFilial("FRN") + cNatureza) )//FRN_FILIAL+FRN_CODNAT+FRN_SEQ+FRN_IMPOST+FRN_ITEM                                                                                                                 
	While 	!FRN->( Eof() ) .And. FRN->(xFilial("FRN") + FRN_CODNAT) 	== 	xFilial('FRN') 	+ cNatureza	
		If 	FRN->FRN_MSBLQL	<>	'1' .And. (FRN_IMPOST+FRN_SEQ) ==  (cImposto + cSeq)
			DbSelectArea("FRM")
			FRM->( DbSetOrder(2) )
			FRM->( dbSeek(xFilial("FRM") + FRN->FRN_IMPOST + FRN->FRN_SEQ ) ) 
			While 	!FRM->( Eof() ) .And. FRM->(xFilial("FRM") + FRM->FRM_COD + FRM->FRM_SEQ) 	== 	xFilial('FRM') 	+ FRN->FRN_IMPOST + FRN->FRN_SEQ				
			    If 	FRM->FRM_CARTEI	$ (cCarteira+"|3")
					cAplica	:= IIF(ALLTRIM(FRM->FRM_APLICA) == "1","I","R")
					Exit
				EndIf
				FRM->( DbSkip() )
			EndDo	 
		EndIf 
		If 	cAplica	<> " "
			Exit
		EndIf								
		FRN->( DbSkip() ) 
	EndDo
EndIf

RestArea(aArea)

Return cAplica


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |FaIncNat  ºAutor  ³	Rodrigo Gimenes  º Data ³  05/12/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Inclui ou retorna o código da natureza para o imposto       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/    
Function FaIncNat(cCarteira,cImposto)  

Local aArea		:= GetArea()
Local aAreaSED	:= SED->(GetArea())                    
Local cCodigo	:= cImposto


DbSelectarea("SED")
SED->( dbSetOrder(1) ) //ED_FILIAL+ED_CODIGO                                                                                                                                                                                                                                                                                                                                                                                                                         
If !SED->( dbSeek(xFilial("SED") + cCodigo) ) //Se não existir a natureza, cria 
	Reclock("SED",.T.)
	SED->ED_FILIAL 	:= xFilial("SED")
	SED->ED_CODIGO 	:= cCodigo
	SED->ED_DESCRIC	:= cCodigo
	SED->ED_USO		:= cCarteira
	SED->ED_TIPO	:= "2"	
	MsUnlock()
Else
	cCodigo := SED->ED_CODIGO
EndIf

RestArea(aAreaSED)		
RestArea(aArea)

Return(cCodigo) 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |FaImpSeq  ºAutor  ³	Rodrigo Gimenes  º Data ³  11/11/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna a alíquota e a redução, se houver,do Imposto        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/    
Function FaImpSeq(cCarteira,cNatur,cFatGer)

Local aArea 	:= GetArea()
Local aAreaFRN  := FRN->(GetArea())
Local aAreaFRM  := FRM->(GetArea())
Local aRet		:= {}

DbSelectArea("FRN")
FRN->( DbSetOrder(2) )  
FRN->( DbSeek(xFilial("FRN") + cNatur ) ) 	
While !FRN->(EOF()) .And. FRN->FRN_CODNAT == cNatur
	DbSelectArea("FRM")
	FRM->( DbSetOrder(2) )
	If FRM->( dbSeek(xFilial("FRM") + FRN->FRN_IMPOST + FRN->FRN_SEQ  ) )   
		If cCarteira == FRM->FRM_CARTEI .And. cFatGer == FRM->FRM_FATGER 
			AADD(aRet,{FRM->FRM_COD,FRN->FRN_SEQ})
		EndIf
	EndIf
	FRN->(DbSkip())	
EndDo

RestArea(aAreaFRN)
RestArea(aAreaFRM)             
RestArea(aArea)

Return aRet



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±                                                                         ±±
±±            Funcoes retiradas do arquivo FINXATU.PRX                     ±±
±±                                                                         ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

//-----------------------------------------------------------------------------------------------------
/*/{Protheus.doc} FINPROCITF

Funcao que avalia a gravacao do imposto ITF ( Peru ) .
Arquivo anterior: FINXATU.PRX

@Author	Wellingtonm A. Santos
@since	12/11/2009
/*/
//-----------------------------------------------------------------------------------------------------
Function FinProcITF( nRecnoSE5,nOpc,nBaseITF, lHeadPrv,aHdlPrv, aFlagCTB, cBuscaMod , aRecnoITF)
Local aAliasATU  := GetArea()
Local aAreaSED   := SED->( GetArea() )
Local aAreaSE5   := SE5->( GetArea() )
Local aAreaFRM	  := If(cPaisLoc$"DOM|COS",FRM->( GetArea()),NIL)
Local cProcTra	  := ''
Local cCCC       := ''
Local cCCD       := ''
Local nMoed      := ''
Local nTaxM      := ''
Local cBanco     := ''
Local cAgencia   := ''
Local cConta     := ''
Local lRet       := .F.
Local nLinLoc    := 2
Local nTotalLanc := 0
Local nHdlPrv    := 0
Local lFinITF    := ExistBlock("FinProcITF")
Local cArquivo   := ''
Local lLancPad   := .F.
Local lRetorno
Local cPadrao    := ""  //REVISAR O CODIGO ANTES DE FINALIZAR
Local cProcesso  := ''
Local nAliqITF   := 0
Local nValor     := 0
Local cPrograma := ''
Local cLote     := ''
Local nRecOpc5 := 0
Local nValITF		:= 0
Local nMinITF		:= 0
Local lDomITF		:= .F.
Local lDomDtVld	:= .F. 
Local lCalcBanc	:= .T.
Local cNatITF		:= ""

/*
 * Reestrutura das tabelas do processo de movimento bancário
 */
Local oModelMov		:= NIL //FWLoadModel("FINM030") //Model de Mov. Bco.
Local oModelDel		:= NIL //FWLoadModel("FINM030")
Local oSubFKA		:= Nil	//RELACIONAMENTO
Local oSubFK5		:= Nil	//MOVTO BANCARIO
Local cFilSE5		:= FWxFilial("SE5")
Local cCamposE5		:= ""
Local cIdFK5		:= ""
Local cLog			:= ""

Default nRecnoSE5 := 0
Default nOpc      := 0
Default nBaseITF  := 0
Default lHeadPrv  := .F.
Default aFlagCTB  := {}
Default aHdlPrv   := {} 
Default aRecnoITF := {} 

if cPaisLoc<>"COL"
	// PERU O BOLIVIA
	cCalcITF   := SuperGetMv("MV_CALCITF",.F.,"2")
	nPAliqITF  := SuperGetMv("MV_ALIQITF",.F.,0)
	cNatITF    := SuperGetMv("MV_NATITF",.F.,"")
Else
	//SI ES COLOMBIA
	lCalcITF   := SuperGetMv("MV_IMP4MIL",.F.,.F.)
	nPAliqITF  := SuperGetMv("MV_AL4XMIL",.F.,0)
	lCalcBanc := IIF(POSICIONE("SA6",1,xfilial("SA6")+SE5->E5_BANCO+SE5->E5_AGENCIA+SE5->E5_CONTA,"A6_IMP4MIL")=='S',.T.,.F.)			
EndIf

If Len(aHdlPrv) > 0
	cPrograma := aHdlPrv[4]
	cLote     := aHdlPrv[5]
EndIf
/* variavel nOpc
   nOpc == 1  " Valida se e o Peru, e se o parametro MV_CALCITF esta ativo. Caso positivo, verifica se os outros paramentros estao preenchidos, se nao estiverem retorna .F."
   nOpc == 2  " Valida se toda parametricao para utilizar a ITF na contabilizacao e se a natureza do movimento bancario e a da ITF
	nOpc == 3  " Realizo tentiva de incluir lancamento de imposto ITF no movimento bancario. "
	nOpc == 5  " Realizo lancamento oposto do lancamento de imposto ITF no movimento bancario "
	nOpc == 6  " Realizo estorno do lancamento de imposto ITF no movimento bancario "
	nOpc == 7  " Realizo exclusao do lancamento de imposto ITF no movimento bancario "	
	nOpc == 8  " Realizo preparação para lançamento contabil utilizado na rotina FINA089"
*/
/* formato para o array aHdlPrv
   [1] = nHdlPrv
   [2] = codigo do lancamento padrao
   [3] = Programa inicializador do lancamento
   [4] = Programa
   [5] = Lote
*/

If SE5->( Recno() ) <> nRecnoSE5
	SE5->( DbGoTo( nRecnoSE5) )
EndIf	

Default cBuscaMod :=SE5->E5_NATUREZ

If cPaisLoc $ "DOM|COS"
	If nOpc >=1 .and. nOpc <=3
		SED->(DbSetOrder(1))
		If SED->(DbSeek(xFilial("SED")+cBuscaMod))
		   FRM->(DbSetOrder(3))
		   	If (SED->ED_USO $ "24" .and.FRM->( DbSeek( xFilial("FRM")+"ITF"+Space(TamSX3("FRM_SIGLA")[1]-3)+"1"+"2"))) .OR. ;
				(SED->ED_USO $ "24" .and. FRM->(DbSeek(xFilial("FRM")+"ITF"+Space(TamSX3("FRM_SIGLA")[1]-3)+"3"+"2"))) .OR. ;
				(SED->ED_USO $ "13" .and. FRM->( DbSeek( xFilial("FRM")+"ITF"+Space(TamSX3("FRM_SIGLA")[1]-3)+"2"+"2"))) .OR. ;
				(SED->ED_USO $ "13" .and. FRM->(DbSeek(xFilial("FRM")+"ITF"+Space(TamSX3("FRM_SIGLA")[1]-3)+"3"+"2")))
		   	
	   		While !FRM->(EOF()) .and. FRM->FRM_FILIAL==xFilial("FRM") .and. FRM->FRM_SIGLA==("ITF"+Space(TamSX3("FRM_SIGLA")[1]-3))
		   		If FRM->FRM_MSBLQL <> "1" .and. FRM->FRM_BLOQ <> "1" .and. FRM->FRM_SEQ <> "000" .and. (SED->ED_USO $ "24" .and. FRM->FRM_CARTEI $ "13" .or. SED->ED_USO $ "13" .and. FRM->FRM_CARTEI $ "23") .and. FRM->FRM_INIVIG <= dDataBase .and. FRM->FRM_FIMVIG >= dDataBase
			   		lDomDtVld:=.T.
			  			Exit
			  		Else
			   		FRM->(DbSkip())
		  		   Endif
		   	Enddo
			   If lDomDtVld
			      FRN->(DbSetOrder(2))
			      If FRN->(DbSeek(xFilial("FRN")+SED->ED_CODIGO+FRM->FRM_COD+FRM->FRM_SEQ))
			      	While !FRN->(EOF()) .and. FRN->FRN_FILIAL==xFilial("FRN") .AND. FRN->FRN_CODNAT==SED->ED_CODIGO .AND. FRN->FRN_IMPOST==FRM->FRM_COD .AND. FRN->FRN_SEQ==FRM->FRM_SEQ 
			      		If FRN->FRN_MSBLQL == "2"
			      			If !Empty(FRN->FRN_CONCEP)
			      				If CCR->(DbSeek(xFilial("CCR")+FRN->FRN_CONCEP))
			      					If CCR->CCR_REDUC > 0
				      					nAliqITF := CCR->CCR_ALIQ - (CCR->CCR_ALIQ * (CCR->CCR_REDUC / 100))
			      					Else
							      		nAliqITF := CCR->CCR_ALIQ / 100
							      	Endif
						      	Else
					      			nAliqITF := FRM->FRM_ALIQ / 100
					      		Endif
					      	Else
					      		nAliqITF := FRM->FRM_ALIQ / 100
					      	Endif
					      	lDomITF:=.T.
					      	Exit
					      Endif	
					      FRN->(DbSkip())
					 	Enddo	
					Endif
				Endif
			Endif
   	Endif
   Endif
Else
	nAliqITF := nPAliqITF / 100
Endif

cCCC     := SE5->E5_CCC
cCCD     := SE5->E5_CCD
nMoed    := SE5->E5_MOEDA
nTaxM    := SE5->E5_TXMOEDA
cBanco   := SE5->E5_BANCO
cAgencia := SE5->E5_AGENCIA
cConta   := SE5->E5_CONTA
cCredito := SE5->E5_CREDITO
cDebito  := SE5->E5_DEBITO
nValor   := SE5->E5_VALOR
Begin Transaction
If nOpc == 3
	cPadrao := '56A'
	If Len(aHdlPrv) > 0
		lLancPad := VerPadrao(cPadrao)
	EndIf

	SED->( DbSetOrder(1) )

         
	If nBaseITF == 0 .And. FinProcITF( nRecnoSE5,1 ,,,,,cBuscaMod)
  		nBaseITF := SE5->E5_VALOR
  	EndIf
  	if cPaisLoc $ "BOL".And. cCalcITF == "1" .and. SA6->A6_MOEDA <> 1 .and. SA6->A6_EST <> "EX" .and. !(GetMv("MV_CXFIN") $ SA6->A6_COD)
		nBaseITF:=IIf(cPaisLoc == "BOL"  .and. cCalcITF == "1" .and. SA6->A6_MOEDA <> 1 .and. SA6->A6_EST <> "EX".and.SE5->E5_VALOR == 0,SE5->E5_VLMOED2,SE5->E5_VALOR)	   
	EndIf
	
	If Funname() $ "FINA087A"
		nBaseITF:=IIf(cPaisLoc == "BOL"  .and. cCalcITF == "1" .and. SA6->A6_MOEDA <> 1 .and. SA6->A6_EST <> "EX".and.SE5->E5_VALOR == 0,SE5->E5_VLMOED2,SE5->E5_VALOR) 
	EndIf	
	
	nValITF := Round(nBaseITF * nAliQITF,MsDecimais(Val(nMoed)))
	If nValITF > nMinITF
		cProcTra	:= GetSx8Num("SE5","E5_PROCTRA","E5_PROCTRA"+cEmpAnt)
		//Realizo a gravacao de vinculo entre os lancamentos no se5 para o caso de ser necessario excluir o movimento original e o lancamento ITF
		Reclock("SE5",.F.)
		SE5->E5_PROCTRA      := cProcTra
		SE5->( MsUnlock() )

		//Carrego model de movimento bancario
		oModelMov:= FWLoadModel("FINM030")
		oModelMov:SetOperation( MODEL_OPERATION_INSERT ) //Inclusao
		oModelMov:Activate()
		oModelMov:SetValue( "MASTER", "E5_GRV", .T. ) //habilita gravação de SE5
		oModelMov:SetValue( "MASTER", "IDPROC", FINFKSID('FKA','FKA_IDPROC') )
		//Informo os campos que devem ser gravados somente na SE5
		oSubFK5	:= oModelMov:GetModel("FK5DETAIL")
		oSubFKA	:= oModelMov:GetModel("FKADETAIL")

		//Define os campos que não existem nas FKs e que serão gravados apenas na E5, para que a gravação da E5 continue igual
		cCamposE5 += " { "
		cCamposE5 += " {'E5_FILIAL'		,'" + cFilSE5	+ "'}"
		cCamposE5 += ",{'E5_CCC'		,'" + cCCC		+ "'}"
		cCamposE5 += ",{'E5_CCD'		,'" + cCCD		+ "'}"
		cCamposE5 += ",{'E5_CREDITO'	,'" + cCredito	+ "'}"
		cCamposE5 += ",{'E5_DEBITO'		,'" + cDebito	+ "'}"
		cCamposE5 += ",{'E5_PROCTRA'	,'" + cProcTra	+ "'}"
		cCamposE5 += ",{'E5_TIPO'		,'TF'}"
		cCamposE5 += ",{'E5_DTDIGIT'	, STOD('" + DTOS(dDataBase) + "')}"
		
		cCamposE5 += " } "
		
		If !oSubFKA:IsEmpty()
			oSubFKA:AddLine()
		EndIf
		cIdFK5 := FWUUIDV4()
		oSubFKA:SetValue( "FKA_IDORIG"  , cIdFK5 )
		oSubFKA:SetValue( "FKA_TABORI" , 'FK5' ) //Todo o recibo precisa do mesmo número de processo
			
		If !oSubFK5:IsEmpty()
			oSubFK5:AddLine()
		EndIf
		
		oSubFK5:SetValue( "FK5_RECPAG"	, "P")
		oSubFK5:SetValue( "FK5_HISTOR"	, IIF(cPaisLoc<>"COL","ITF","GMF")) //"Valor recebido por Recibo "
		oSubFK5:SetValue( "FK5_DATA"	, dDataBase) 
		oSubFK5:SetValue( "FK5_DTDISP"	, dDataBase)	// 1-Imediato  2-Vencimento
		oSubFK5:SetValue( "FK5_TPDOC"	, "IT")
		oSubFK5:SetValue( "FK5_MOEDA"	, nMoed)
		oSubFK5:SetValue( "FK5_VALOR"	, nValITF)
		oSubFK5:SetValue( "FK5_BANCO"	, cBanco)
		oSubFK5:SetValue( "FK5_AGENCI"	, cAgencia)
		oSubFK5:SetValue( "FK5_CONTA"	, cConta)
		oSubFK5:SetValue( "FK5_NATURE"	, cNatITF)	
		oSubFK5:SetValue( "FK5_TXMOED"	, nTaxM)
		oSubFK5:SetValue( "FK5_ORIGEM"	, FunName())
		
		oModelMov:SetValue( "MASTER", "E5_CAMPOS", cCamposE5 )

		If oModelMov:VldData()
			oModelMov:CommitData()
		
		Else
			lRet := .F.
			cLog := cValToChar(oModelMov:GetErrorMessage()[MODEL_MSGERR_IDFIELDERR]) + ' - '
			cLog += cValToChar(oModelMov:GetErrorMessage()[MODEL_MSGERR_ID]) + ' - '
			cLog += cValToChar(oModelMov:GetErrorMessage()[MODEL_MSGERR_MESSAGE])         	
			Help( ,,"M030VALID",,cLog, 1, 0 )   
		Endif
		
		oModelMov:DeActivate()
		oModelMov:Destroy()
		oModelMov:= Nil
		//atualizo o saldo bancario reduzindo o valor da ITF
		AtuSalBco( cBanco, cAgencia, cConta, dDatabase, nValITF , "-" )
		lRet := .T.
	EndIf


ElseIf nOpc == 1 //verificacao se e o sistema esta parametrizado corretamente para lancamento de ITF
	SED->( DbSetOrder(1) )
	If cPaisLoc $ "PER|DOM|COS" .And. AllTrim(cCalcITF) == "1" .And. ValType(nAliqITF) == "N"	 .And. nAliqITF > 0 .And. !Empty(cNatITF) ;
		.And. SED->( MsSeek( xFilial("SED") + cNatITF ) ) .And. SED->( MsSeek( xFilial("SED") + cBuscaMod ) ) .And. ;
		If(cPaisLoc=="PER" .And. SED->ED_CALCITF == '1',.T., iF(lDomITF,.T.,.F.) )
		lRet := .T.
	Else
		If cPaisLoc $ "COL"	.and. lCalcITF .And. ValType(nAliqITF) == "N"	 .And. nAliqITF > 0 .and. lcalcBanc
			//MSGaLERT("entro!")
			lRet:= .T.
		Elseif cPaisLoc $ "BOL".And. cCalcITF == "1" .and. SA6->A6_MOEDA <> 1 .and. SA6->A6_EST <> "EX" .and. !(GetMv("MV_CXFIN") $ SA6->A6_COD)
			lRet:= .T.
		EndIf
	EndIf
ElseIf nOpc == 2//verificacao para identificar se o movimento e de ITF
	If cPaisLoc $ "PER|DOM|COS|BOL" .And. AllTrim(cCalcITF) == "1" .And. ValType(nAliqITF) == "N"	 .And. nAliqITF > 0 .And. !Empty(cNatITF)
		If !Empty(AllTrim(SE5->E5_NATUREZ))
			lRet := AllTrim(SE5->E5_NATUREZ) == AllTrim(cNatITF)
		Else
			lRet := .T.
		EndIf
	EndIf
ElseIf nOpc == 6

	cPadrao := '56B'
	If Len(aHdlPrv) > 0
		lLancPad := VerPadrao(cPadrao)
	EndIf
	If FinProcITF( nRecnoSE5,1 )
		If cPaisLoc $ "COL|BOL"
			nValor := NoRound(nValor * nAliQITF,MsDecimais(Val(nMoed)))

			SE5->(DbSetOrder(15))
			cProcesso := SE5->E5_PROCTRA
			If SE5->( MsSeek(xFilial("SE5") + cProcesso ))
				Do While SE5->( SE5->E5_FILIAL + SE5->E5_PROCTRA == xFilial("SE5") + cProcesso )
					If Alltrim(SE5->E5_TIPODOC) == Alltrim(SE5->E5_TIPODOC) .And. AllTrim(SE5->E5_NATUREZ) == AllTrim(cNatITF)
						RecLock("SE5",.F.)
						nRecOpc5 := SE5->(Recno())
						SE5->E5_SITUACA      := 'X'
						SE5->(MsUnlock())
					EndIf
					SE5->( DbSkip() )
				EndDo
			EndIf


		EndIf
		//Carrego model de movimento bancario
		oModelMov:= FWLoadModel("FINM030")
		oModelMov:SetOperation( MODEL_OPERATION_INSERT ) //Inclusao
		oModelMov:Activate()
		oModelMov:SetValue( "MASTER", "E5_GRV", .T. ) //habilita gravação de SE5
		oModelMov:SetValue( "MASTER", "IDPROC", FINFKSID('FKA','FKA_IDPROC') )
		//Informo os campos que devem ser gravados somente na SE5
		oSubFK5	:= oModelMov:GetModel("FK5DETAIL")
		oSubFKA	:= oModelMov:GetModel("FKADETAIL")
		
		//Define os campos que não existem nas FKs e que serão gravados apenas na E5, para que a gravação da E5 continue igual
		cCamposE5 += " { "
		cCamposE5 += " {'E5_FILIAL'		,'" + cFilSE5	+ "'}"
		cCamposE5 += ",{'E5_CCC'		,'" + cCCC		+ "'}"
		cCamposE5 += ",{'E5_CCD'		,'" + cCCD		+ "'}"
		cCamposE5 += ",{'E5_CREDITO'	,'" + cDebito	+ "'}"
		cCamposE5 += ",{'E5_DEBITO'		,'" + cCredito	+ "'}"
		cCamposE5 += ",{'E5_PROCTRA'	,'" + cProcTra	+ "'}"
		cCamposE5 += ",{'E5_TIPO'		,'TF'}"
		cCamposE5 += ",{'E5_SITUACA'	,'E'}"
		cCamposE5 += ",{'E5_DTDIGIT'	, STOD('" + DTOS(dDataBase) + "')}"
		
		cCamposE5 += " } "
		
		If !oSubFKA:IsEmpty()
			oSubFKA:AddLine()
		EndIf
		cIdFK5 := FWUUIDV4()
		oSubFKA:SetValue( "FKA_IDORIG"  , cIdFK5 )
		oSubFKA:SetValue( "FKA_TABORI" , 'FK5' ) //Todo o recibo precisa do mesmo número de processo
			
		If !oSubFK5:IsEmpty()
			oSubFK5:AddLine()
		EndIf
		
		//Realizo a gravacao do lancamento da ITF na movimentacao bancaria de estorno
		oSubFK5:SetValue( "FK5_RECPAG"	, "R")
		oSubFK5:SetValue( "FK5_HISTOR"	, IIF(cPaisLoc<>"COL","ITF","GMF")) //"Valor recebido por Recibo "
		oSubFK5:SetValue( "FK5_DATA"	, dDataBase) 
		oSubFK5:SetValue( "FK5_DTDISP"	, dDataBase)	// 1-Imediato  2-Vencimento
		oSubFK5:SetValue( "FK5_TPDOC"	, "IT")
		oSubFK5:SetValue( "FK5_MOEDA"	, nMoed)
		oSubFK5:SetValue( "FK5_VALOR"	, nValor)
		oSubFK5:SetValue( "FK5_BANCO"	, cBanco)
		oSubFK5:SetValue( "FK5_AGENCI"	, cAgencia)
		oSubFK5:SetValue( "FK5_CONTA"	, cConta)
		oSubFK5:SetValue( "FK5_NATURE"	, cNatITF)	
		oSubFK5:SetValue( "FK5_TXMOED"	, nTaxM)
		oSubFK5:SetValue( "FK5_ORIGEM"	, FunName())
		
		oModelMov:SetValue( "MASTER", "E5_CAMPOS", cCamposE5 )

		If oModelMov:VldData()
			oModelMov:CommitData()

		Else
			lRet := .F.
			cLog := cValToChar(oModelMov:GetErrorMessage()[MODEL_MSGERR_IDFIELDERR]) + ' - '
			cLog += cValToChar(oModelMov:GetErrorMessage()[MODEL_MSGERR_ID]) + ' - '
			cLog += cValToChar(oModelMov:GetErrorMessage()[MODEL_MSGERR_MESSAGE])         	
			Help( ,,"M030VALID",,cLog, 1, 0 )   
		Endif
			oModelMov:DeActivate()
			oModelMov:Destroy()
			oModelMov:= Nil	
		//atualizo o saldo bancario reduzindo o valor da ITF
		AtuSalBco( cBanco, cAgencia, cConta, dDatabase, nValor , "+" )
		lRet := .T.
	EndIf
ElseIf nOpc == 5
	cPadrao := '56B'
	If Len(aHdlPrv) > 0
		lLancPad := VerPadrao(cPadrao)
	EndIf
	SE5->(DbSetOrder(15))
	cProcesso := SE5->E5_PROCTRA
	If SE5->( MsSeek(xFilial("SE5") + cProcesso ))
		Do While SE5->( SE5->E5_FILIAL + SE5->E5_PROCTRA == xFilial("SE5") + cProcesso )
			If cPaisLoc $ "BOL" .AND. SE5->E5_TIPODOC == Alltrim(SE5->E5_TIPODOC) .And. AllTrim(SE5->E5_NATUREZ) == AllTrim(cNatITF) .OR.;
				cPaisLoc <> "BOL" .AND. SE5->E5_TIPODOC == Space(Len(SE5->E5_TIPODOC)) .And. AllTrim(SE5->E5_NATUREZ) == AllTrim(cNatITF)
				nRecOpc5 := SE5->(Recno())
				
				//Define os campos que não existem nas FKs e que serão gravados apenas na E5, para que a gravação da E5 continue igual
				cCamposE5 += " { "
				cCamposE5 += " {'E5_FILIAL'		,'" + cFilSE5	+ "'}"
				cCamposE5 += ",{'E5_CCC'		,'" + cCCC		+ "'}"
				cCamposE5 += ",{'E5_CCD'		,'" + cCCD		+ "'}"
				cCamposE5 += ",{'E5_CREDITO'	,'" + cDebito	+ "'}"
				cCamposE5 += ",{'E5_DEBITO'		,'" + cCredito	+ "'}"
				cCamposE5 += ",{'E5_PROCTRA'	,'" + cProcTra	+ "'}"
				cCamposE5 += ",{'E5_SITUACA'	,'C'}"

				oModelDel:= FWLoadModel("FINM030")
				oModelDel:SetOperation( MODEL_OPERATION_UPDATE ) //Alteração
				oModelDel:Activate()
				oModelDel:SetValue( "MASTER", "E5_GRV", .T. ) //Habilita gravação SE5
				//E5_OPERACAO 1 = Altera E5_SITUACA da SE5 para 'C' e gera estorno na FK5
				//E5_OPERACAO 2 = Grava E5 com E5_TIPODOC = 'ES' e gera estorno na FK5
				//E5_OPERACAO 3 = Deleta da SE5 e gera estorno na FK5
				oModelDel:SetValue( "MASTER", "E5_OPERACAO", 1 ) //E5_OPERACAO 3 = Deleta da SE5 e gera estorno na FK5
				oModelDel:SetValue( "MASTER", "E5_CAMPOS", cCamposE5 )
				
				//Posiciona a FKA com base no IDORIG da SE5 posicionada
				oSubFKA := oModelDel:GetModel( "FKADETAIL" )
				If oSubFKA:SeekLine( { {"FKA_IDORIG", SE5->E5_IDORIG } } )
						
					If oModelDel:VldData()
					   	oModelDel:CommitData()
					Else
						lRet := .F.
					    cLog := cValToChar(oModelDel:GetErrorMessage()[MODEL_MSGERR_IDFIELDERR]) + ' - '
						cLog += cValToChar(oModelDel:GetErrorMessage()[MODEL_MSGERR_ID]) + ' - '
						cLog += cValToChar(oModelDel:GetErrorMessage()[MODEL_MSGERR_MESSAGE])         	
					    
					    Help( ,,"M030VALID",,cLog, 1, 0 )
					Endif	
				Endif
	   			oModelDel:DeActivate()
				oModelDel:Destroy()
				oModelDel:= Nil
				AtuSalBco( cBanco, cAgencia, cConta, dDatabase, nValor , "+" )
				lRet := .T.
			EndIf
			SE5->( DbSkip() )
		EndDo
		If nRecOpc5>0
		   SE5->(DbGoTo(nRecOpc5))
		Endif
	EndIf
ElseIf nOpc == 7
	cPadrao := '56B'
	If Len(aHdlPrv) > 0
		lLancPad := VerPadrao(cPadrao)
	EndIf
	SE5->(DbSetOrder(15))
	cProcesso := SE5->E5_PROCTRA
	If SE5->( MsSeek(xFilial("SE5") + cProcesso ))
		Do While SE5->( SE5->E5_FILIAL + SE5->E5_PROCTRA == xFilial("SE5")+cProcesso )
			If SE5->E5_TIPODOC == Space(Len(SE5->E5_TIPODOC)) .And. SE5->E5_NATUREZ == cNatITF
				oModelDel:= FWLoadModel("FINM030")
				oModelDel:SetOperation( MODEL_OPERATION_UPDATE ) //Alteração
				oModelDel:Activate()
				oModelDel:SetValue( "MASTER", "E5_GRV", .T. ) //Habilita gravação SE5
				//E5_OPERACAO 1 = Altera E5_SITUACA da SE5 para 'C' e gera estorno na FK5
				//E5_OPERACAO 2 = Grava E5 com E5_TIPODOC = 'ES' e gera estorno na FK5
				//E5_OPERACAO 3 = Deleta da SE5 e gera estorno na FK5
				oModelDel:SetValue( "MASTER", "E5_OPERACAO", 3 ) //E5_OPERACAO 3 = Deleta da SE5 e gera estorno na FK5
				
				//Posiciona a FKA com base no IDORIG da SE5 posicionada
				oSubFKA := oModelDel:GetModel( "FKADETAIL" )
				If oSubFKA:SeekLine( { {"FKA_IDORIG", SE5->E5_IDORIG } } )
						
					If oModelDel:VldData()
					   	oModelDel:CommitData()
					Else
						lRet := .F.
					    cLog := cValToChar(oModelDel:GetErrorMessage()[MODEL_MSGERR_IDFIELDERR]) + ' - '
						cLog += cValToChar(oModelDel:GetErrorMessage()[MODEL_MSGERR_ID]) + ' - '
						cLog += cValToChar(oModelDel:GetErrorMessage()[MODEL_MSGERR_MESSAGE])         	
					    
					    Help( ,,"M030VALID",,cLog, 1, 0 )
					Endif	
				Endif
				oModelDel:DeActivate()
				oModelDel:Destroy()
				oModelDel:= Nil
				
				AtuSalBco( cBanco, cAgencia, cConta, dDatabase, nValor , "+" )
				lRet := .T.
			EndIf
			SE5->( DbSkip() )
		EndDo
	EndIf
ElseIf nOpc==8
	lRet := .T.
EndIf
If lRet .And. (nOpc == 3 .Or. nOpc == 5 .Or. nOpc == 6 .Or. nOpc==8)
    If nOpc==8
	   cPadrao := '56A'
	   If Len(aHdlPrv) > 0
		   lLancPad := VerPadrao(cPadrao)
	   EndIf
    Endif
	// utilizo a variavel aFlagCTB para o caso em que a chamada da gravacao da ITF ja esteja dentro de uma contabilizacao
	If lLancPad
		If lHeadPrv
			nHdlPrv := HeadProva( aHdlPrv[5],;
			                       aHdlPrv[3],;
			                      substr( cUsuario, 7, 6 ),;
			                      @cArquivo )

			If nHdlPrv <= 0
				Help(" ",1,"A100NOPROV")
				lRet := .F.
			EndIf
		Else
			nHdlPrv := aHdlPrv[1]
		EndIf
		If Len(aHdlPrv) > 0 .And. lRet .And. Valtype(nHdlPrv) == "N" .And. nHdlPrv > 0
			nTotalLanc := nTotalLanc + DetProva( 	nHdlPrv,;
								                    cPadrao/*cPadrao*/,;
								                    cPrograma/*cPrograma*/,;
								                    cLote/*Lote*/,;
								                    @nLinLoc,;
								                    /*lExecuta*/,;
								                    /*cCriterio*/,;
								                    /*lRateio*/,;
								                    /*cChaveBusca*/,;
								                    /*aCT5*/,;
								                    /*lPosiciona*/,;
								                    @aFlagCTB,;
								                    /*aTabRecOri*/,;
								                    /*aDadosProva*/ )

			//+-----------------------------------------------------+
			//¦ Envia para Lancamento Contabil, se gerado arquivo   ¦
			//+-----------------------------------------------------+
		EndIf
		If lHeadPrv
			RodaProva(  nHdlPrv,	nTotalLanc )
		EndIf
	EndIf
EndIf
End Transaction
		
//Realizo a gravacao do lancamento da ITF na movimentacao bancaria
AADD(aRecnoITF,SE5->(Recno()))
        
If lFinITF
	lRetorno:= ExecBlock("FINPROCITF",.F.,.F.,{nRecnoSE5,nOpc})
	If Valtype(lRetorno)== "L"
		lRet := lRetorno
	EndIf
EndIf
If cPaisLoc$"DOM|COS"
	RestArea(aAreaFRM)
Endif
RestArea( aAreaSED )
RestArea( aAreaSE5 )
RestArea( aAliasATU)
Return(lRet)





/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±                                                                         ±±
±±            Funcoes retiradas do arquivo FINXFUN.PRX                     ±±
±±                                                                         ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

//-----------------------------------------------------------------------------------------------------
/*/{Protheus.doc} FCAIRBXCR

Calcular o IR na baixa para cliente PJ e empresas publicas ou mistas.
Arquivo anterior: FINXFUN.PRX

@Author	Pâmela Bernardo
@since	03/02/2012
/*/
//-----------------------------------------------------------------------------------------------------
Function FCaIrBxCR(nBaseTit, nRecno, lRecalc, nTxMoeda, lAltValor, dRef)

Local aAreaSED		:= SED->( GetArea() )
Local aAreaSA1		:= SA1->( GetArea() )
Local aAreaSE1		:= SE1->( GetArea() )
Local nValor		:= 0
// Controla IRPF na Baixa
Local lIrPjBxCr		:= FIrPjBxCr()
Local nBaseSED		:= 1
Local nImpIRF		:= 0
Local nAcmIRF		:= 0
Local aDadosPar		:= Array(2)
Local lLojaAtu		:= ( GetNewPar( "MV_LJ10925", "1" ) == "1" )
Local cQuery		:= ""
Local nTotImp		:= 0
Local lJurMulDes	:= (SuperGetMv("MV_IMPBAIX",.t.,"2") == "1")
Local lBxMnl		:= FUNNAME()=="FINA070"
Local lFina330		:= IsInCallStack("FINA330")
Local lRndIrrf		:= GetMV("MV_RNDIRRF")
Local n070Abat		:= 0
Local lAplMinIR		:= SA1->A1_MINIRF == "2"
Local lIrfRetAnt	:= .F.
Local aRecSE5		:= {}
Local nValBase		:= 0
Local lACMIRCR		:= SuperGetMv("MV_ACMIRCR",.t.,"1") == "1"

#IFDEF TOP
	Local cAliasQry := ""
	Local cSepNeg   := If("|"$MV_CRNEG,"|",",")
	Local cSepProv  := If("|"$MVPROVIS,"|",",")
#ELSE
	Local cIndexSE5
	Local nIndexSe5
#ENDIF
Local lRaRtImp  := FRaRtImp()        //Define se ha retencao de impostos PCC/IRPJ no R.A

DEFAULT nBaseTit	:= 0
DEFAULT nRecno		:= SE1->( Recno() )
DEFAULT lRecalc     := .F.
DEFAULT nTxMoeda    := If(SE1->E1_MOEDA > 1, If(SE1->E1_TXMOEDA > 0, SE1->E1_TXMOEDA,RecMoeda(dBaixa,SE1->E1_MOEDA)),0)
DEFAULT lAltValor	:= .F.
DEFAULT dRef		:= dDataBase

If FunName() == "FINA070"
	n070Abat := nTotAbLiq
Endif
If Type("lF070Auto")=="U"
	lF070Auto := .F.
Endif

If Type("dBaixa")=="U"
	dBaixa := dDataBase
Endif

nParciais := IF(Type("nParciais") != "N", 0, nParciais)
nValBase := IIF(SE1->E1_BASEIRF <= nBaseTit, SE1->E1_BASEIRF, nBaseTit)

SE1->(dbGoto(nRecno))

dbSelectArea("SED")
dbSetOrder(1)
DbSeek(xFilial("SED")+SE1->E1_NATUREZ)
If lIrPjBxCr .AND. SED->ED_CALCIRF == "S"

	If SED->ED_BASEIRF > 0
		nBaseSED := SED->ED_BASEIRF / 100
	Endif

	nTotImp := nBaseTit

	If lFina330
		nIRFBase :=  0
	Endif	

	// Base do IMPOSTO
	If SE1->E1_BASEIRF > 0 .and. SE1->E1_VALOR <> SE1->E1_BASEIRF
		If SE1->E1_SALDO == SE1->E1_VALOR // NAO TEVE BAIXA
			nBaseTit	:= nValBase
		ElseIf SE1->E1_SALDO <> SE1->E1_VALOR // JA TEVE BAIXA
			If nParciais < SE1->E1_BASEIRF // se o valor baixado ainda nao atingiu o valor que deve ser calculado
				nBaseTit	:= SE1->E1_BASEIRF - nParciais
				If nValBase < nBaseTit
					nBaseTit	:= nValBase
				EndIf
			Else // se ja alcançou, nao deve mais calcular o pcc
				nBaseTit	:= 0
			EndIf
		EndIf
	EndIf

	If lBxMnl
		If lAltValor .and. !lJurMulDes
			nBaseTit := nBaseTit+nDescont-nJuros-nMulta-nAcresc+nDecresc   
		Elseif lJurMulDes
			nBaseTit:= nBaseTit-nDescont+nJuros+nMulta+nAcresc-nDecresc	 
		Endif
    Endif

	nBaseTit := nBaseTit  * nBaseSED

	If lFina330
		nIRFBase +=  nBaseTit
	EndiF

	If AllTrim(SE1->E1_ORIGEM) == "MATA460" .and. SA1->A1_ALIQIR > 0 .and. lIrPjBxCr
		nTotImp 	:= Round((nBaseTit * (SA1->A1_ALIQIR / 100)),2)
	Else
		nTotImp 	:= Round((nBaseTit * IIF(SED->ED_PERCIRF > 0, SED->ED_PERCIRF, GetMV("MV_ALIQIRF")) / 100),2)
	EndIf

	// Ver cumulatividade de IRPJ
	If lACMIRCR
		aDadosPar := SumDayIRPJ("R",SE1->E1_FILIAL,SE1->E1_CLIENTE,SE1->E1_LOJA,SE1->E1_TIPO,dRef,SE1->E1_FILORIG)
		nAcmIRF += aDadosPar[1] // IRRF
	EndIf

	//Aplica valores já retidos e cumulatividade.
	nValor := nTotImp - nImpIRF + nAcmIRF

EndIf
 	
If lRndIrrf //Trunco o valor de IRRF conforme o parâmetro MV_RNDIRRF (.F.) ou arredondo (.T.)
	nValor := Round(nValor,TamSX3("E1_IRRF")[2])
Else
	nValor := NoRound(nValor,TamSX3("E1_IRRF")[2])
EndIf

//Controle de retencao anterior no mesmo periodo
lIrfRetAnt := IIF(nValor > GetMv("MV_VLRETIR"), .T., .F.)

If lAplMinIr .and. !lIrfRetAnt .and. lIrPjBxCr
	nValor := 0
Endif

RestArea(aAreaSED)
RestArea(aAreaSA1)
RestArea(aAreaSE1)

Return (nValor)


//-----------------------------------------------------------------------------------------------------
/*/{Protheus.doc} FCALCIRBX

Cálculo do IRRF na baixa.
Arquivo anterior: FINXFUN.PRX

Parametros
ExpN1 = Base Irrf
ExpA1 = Títulos já processados no borderô (Processamento)
ExpC1 = Número de identificação do Borderô (FINA241)
ExpD1 = Data de Baixa do titulo (E5_DATA)
ExpD2 = Data de Debito da baixa (E5_DTDISPO)

@Author	Mauricio Pequim Jr.
@since	29/08/2011
/*/
//-----------------------------------------------------------------------------------------------------
Function FCalcIrBx(nBaseTit,cTipo,dBaixa,dDebito,lAltValor,nTxmoeda)

Local aArea			:= GetArea()
Local aAreaSA2		:= SA2->( GetArea() )
Local aAreaSED  	:= {}
Local aAreaSE5		:= {}
Local nTotTit		:= 0
Local nTotInss		:= 0
Local nTotIrrf		:= 0
Local nValor		:= 0
Local lSest			:= .T.  //Verifica campo de SEST

// Carrega variavel de verificacao de consideracao de valor minimo de retencao de IR.
Local lAplMinIR 	:= .F.
Local cVenctoPF 	:= SuperGetMv("MV_ACMIRPF",.T.,"3")  //1 = Emissao    2= Vencimento Real	3=Data Contabilizacao
Local cVenctoPJ 	:= SuperGetMv("MV_ACMIRPJ",.T.,"3")  //1 = Emissao    2= Vencimento Real	3=Data Contabilizacao
Local lVencto	 	:= .F.
Local lCalcIr	 	:= .F.
Local lContrRet 	:= .T.

//Controla o Pis Cofins e Csll na baixa
Local lPCCBaixa 	:= SuperGetMv("MV_BX10925",.T.,"2") == "1"

// Controla IRPF na Baixa
Local lIRPFBaixa := SA2->A2_CALCIRF == "2"

Local lCalcIssBx := IIF(lIsIssBx, IsIssBx("P"), SuperGetMv("MV_MRETISS",.F.,"1") == "2" )

Local lVretIrf		:= .T.
Local nTotRtIr		:= 0
Local nRecAtual		:= SE2->(RECNO())
Local nRecAtu		:= 0
Local lNumDep		:= .T.
Local nBaseDep		:= GetMV("MV_TMSVDEP",,0)
Local cAglImPJ		:= SuperGetMv("MV_AGLIMPJ",.T.,"1")
Local aFilial		:= {}
Local aCliFor		:= {}
Local cQuery		:= ""
Local nLoop			:= 0
Local nBaseSED		:= 1
Local cFornece		:= ""
Local cLoja			:= ""
Local cArqTmp		:= ""
Local bSA2Compart	:= { || Empty(xFilial("SA2")) }
Local bSE2Compart 	:= { ||  Empty(FWFilial("SE2")) }
Local bSE5Compart	:= { || Empty(xFilial("SE5")) }
Local lGestao		:= TamSx3("E5_FILIAL")[1] > 2
Local aRecnoSE5		:= {}
Local aRecnoSE2		:= {}
Local nBaseIrrf		:= 0
Local nProp			:= 0
Local lBpParc		:= .F.
Local lPropComp			:= .F.

#IFNDEF TOP
	Local nLastDay	:= CTOD("//")
	Local nTamData	:= 5
	Local nStart	:= 1
	Local dDataImp	:= CTOD("//")
#ELSE
	Local lDelTrbIR	:= .T.
	Local aStru		:= SE2->(dbStruct())
	Local cSepNeg	:= If("|"$MV_CPNEG,"|",",")
	Local cSepProv	:= If("|"$MVPROVIS,"|",",")
	Local cSepRec	:= If("|"$MVPAGANT,"|",",")
	Local nX 		:= 0
	Local cDbMs		:= UPPER(TcGetDb())
#ENDIF

Local dDataInic  	:= FirstDay(dDatabase)
Local dDataFina  	:= LastDay(dDatabase)
Local cKeySE5		:= ""
Local cKeySE5Old	:= ""
Local cKeySE2		:= ""
Local lBxMnl		:= IsInCallStack("FINA080")
Local lDedINS		:=(SuperGetMv("MV_INSIRF",.F.,"2") == "1" .And. cTipo != "J")
Local lOri241 		:= FUNNAME()=="FINA241".and. cTipo == "F".and.lPCCBaixa .AND. (SE2->E2_SALDO+SE2->E2_VRETPIS+SE2->E2_VRETCOF+SE2->E2_VRETCSL)==SE2->E2_VALOR
Local nTotInCar		:= 0
Local lBaseDif		:= .T.
Local lBaseCar		:= .T.
Local lFINXCALCIR 	:= Existblock("FINXCALCIR")
Local lJurMulDes 	:= (SuperGetMv("MV_IMPBAIX",.t.,"2") == "1")
Local nTotCalcIr	:= 0
Local lRndIRF 		:= GetNewPar("MV_RNDIRF",.F.)
Local nIRRet		:= 0
Local cAcmIrrf 	:= SuperGetMv("MV_ACMIRRF",.T.,"1")  //1 = Acumula    2= Não acumula  CONTAS A PAGAR
Local nK	:= 0
Local lEmpPub		    := IsEmpPub() .And.  lIRPFBaixa
Local dDataAtu	 	:= dDataBase
Local dBaixaIni	   	:= dDataBase
Local dBaixaFim	   	:= dDataBase
Local dDebtIni		:= dDataBase
Local dDebtFim		:= dDataBase
Local dDebtAtu 		:= dDataBase
Local cVencPub		:= SuperGetMV("MV_VENPUB", .F., "M")
Local nBaseCmp := 0
Local nPosic := 0

DEFAULT nBaseTit	:= 0
DEFAULT cTipo		:= "F" // Pessoa Fisica
DEFAULT dBaixa		:= dDatabase
DEFAULT dDebito		:= dDatabase
DEFAULT lAltValor	:= .F.
DEFAULT nTxmoeda		:= If(SE2->E2_MOEDA > 1, If(SE2->E2_TXMOEDA > 0, SE2->E2_TXMOEDA,RecMoeda(dBaixa,SE2->E2_MOEDA)),0)

If Type ("nJuros") == "U"
	nJuros := 0
Endif
If Type ("nMulta") == "U"
	nMulta := 0
Endif

aDadosIr := Array(3)
aFill(aDadosIr,0)

If FwIsInCallStack("FA050Inclu") .Or. FwIsInCallStack("FA050Alter")
	cFornece := M->E2_FORNECE
	cLoja := M->E2_LOJA
Else
	cFornece := SE2->E2_FORNECE
	cLoja := SE2->E2_LOJA
EndIf

If cAcmIrrf <> "1" .And. lEmpPub .And. lIRPFBaixa
	cAcmIrrf := "1"
EndIf

If lEmpPub
	If SuperGetMV("MV_IN4815", .F., "S") == "S"
		dDataAtu := dBaixa 
		For nK:=1 To 7
			If Dow(dDataAtu ) == 7
				Exit
			EndIf 
			dDataAtu++
		Next nK
		dBaixaIni := dDataAtu-7
		dBaixaFim := dDataAtu
		
		dDebtAtu := dDebito 
		For nK:=1 To 7
			If Dow(dDebtAtu ) == 7
				Exit
			EndIf 
			dDebtAtu++
		 Next nK
		 dDebtIni := dDataAtu-7
		 dDebtFim := dDebtAtu
	EndIf
	If lIRPFBaixa .And. lPCCBaixa
		If cVencPub == "D"
			dBaixaIni := dBaixaFim := dDebtIni := dDebtFim :=  dBaixa 
		ElseIf cVencPub == "M"
			dBaixaIni := dDebtIni := FirstDay(dBaixa)  
			dBaixaFim := dDebtFim := LastDay(dBaixa)   
		EndIF
	EndIF
EndIF

//IRRF Progressivo para pessoas jurídicas, o cálculo deve ser executado igual ao cálculo de pessoa física 
If cTipo == "J" .And. lIRPFBaixa ;
	.And. Posicione( "SA2" , 1 , xFilial("SA2") + cFornece + cLoja , "A2_IRPROG" ) == "1"

	cTipo   := "F"
	lDedINS := (SuperGetMv("MV_INSIRF",.F.,"2") == "1" .And. cTipo != "J")
	lOri241 := FUNNAME()=="FINA241".and. cTipo == "F".and.lPCCBaixa .AND. (SE2->E2_SALDO+SE2->E2_VRETPIS+SE2->E2_VRETCOF+SE2->E2_VRETCSL)==SE2->E2_VALOR
EndIf
RestArea(aAreaSA2)
//Se for Gestao utilizo outra funcao para verificar filial compartilhada
If lGestao
	bSA2Compart := { ||  Empty(FWFilial("SA2")) }
	bSE2Compart := { ||  Empty(FWFilial("SE2")) }
	bSE5Compart := { ||  Empty(FWFilial("SE5")) }
Endif
//Baixas Parciais - O valor do título é informado como parametro para a função - Calculo de Base Reduzida PF
If nBaseTit > 0
	lBpParc := .T.
EndIf

//Ponto de entrada para verificar se Acumula ou não os valores de IR no calculo
//Alteracao efetuada para atender a Pinheiro Neto Advogados
If ExistBlock("F050CALIR")
	lCalcIr := ExecBlock("F050CALIR",.F.,.F.)
EndIf

// Verifica se o fornecedor trata o valor minimo de retencao.
// 1 - Não considera  2 - Considera o parâmetro MV_VLRETIR
If SA2->A2_MINIRF == "2"
	lAplMinIR := .T.
Endif

nLastDay := Day(LastDay(dDataBase))
nTamData := IIf(Len(DtoC(dDataBase)) == 10, 7, 5)
dDataImp := dDataBase

If !lCalcIr .Or. cAcmIrrf ==	"2"

	//Verifico a combinacao de filiais (SM0) e lojas de fornecedores a serem considerados
	//na montagem da base do IRRF
	If cAglImPJ != "1"
		aRet := FLOJASIRRF("2")
		aFilial := aClone(aRet[1])
		aCliFor := aClone(aRet[2])
		cArqTMP := aRet[3]
	Endif

	#IFDEF TOP
		cAliasQry := GetNextAlias()
		SE5->(dbCommit())
		SE2->(dbCommit())
		cQuery := "SELECT DISTINCT SE5.E5_FILIAL,SE5.E5_PREFIXO,SE5.E5_NUMERO,SE5.E5_PARCELA,SE5.E5_TIPO,SE5.E5_CLIFOR,SE5.E5_LOJA, "
		cQuery += "SE5.E5_DATA,SE5.E5_DTDISPO,SE5.E5_DTDIGIT,SE5.E5_NATUREZ, SE5.E5_SEQ, SE5.E5_MOTBX,E5_VLDESCO, E5_VLJUROS, E5_VLMULTA, "
		cQuery += "SE5.E5_VRETIRF, SE5.E5_PRETIRF, SE5.E5_BASEIRF, SE5.R_E_C_N_O_ RECNOSE5, "
		cQuery += "SE2.E2_INSS, SE2.E2_BASEIRF "

		cQuery += "FROM " + RetSQLname("SE5") + " SE5, "
		cQuery +=           RetSQLname("SED") + " SED, "
		cQuery +=           RetSQLname("SE2") + " SE2  "
		cQuery += " WHERE "

		If lVretIrf
			//Se verifica base apenas na filial corrente e fornecedor corrente
			If cAglImPJ == "1" .or. (Eval(bSE5Compart)) //SE5 Compartilhado
				If Funname()<> "FINA091"  .OR. EMPTY(SE2->E2_FILIAL)
			  		cQuery += "SE5.E5_FILIAL = '"+ xFilial("SE5") + "' AND "
			 	Else
			 		cQuery += "SE5.E5_FILIAL = '"+ SE2->E2_FILIAL + "' AND "
			 	Endif

				If cAglImPJ == "1" 				//Verificar apenas fornecedor corrente
					cQuery += "SE5.E5_CLIFOR = '"+ SA2->A2_COD +"' AND "
					cQuery += "SE5.E5_LOJA = '"+ SA2->A2_LOJA +"' AND "
				Else									//Verificar determinados fornecedores (raiz do CNPJ)
					
					If "MSSQL" $ cDbMs 
						If !Empty(FWFilial("SA2")) //Se cadastro de Fornecedor EXCLUSIVO
							cQuery += " ('"+FWxFilial("SA2")+"'+E5_CLIFOR+E5_LOJA IN (SELECT FILIALX+CODIGO+LOJA FROM "+cArqTMP+")) AND "
						Else //Se cadastro de Fornecedor Compartilhado
							cQuery += " (E5_CLIFOR+E5_LOJA IN (SELECT CODIGO+LOJA FROM " + cArqTMP + ")) AND "
						EndIf
					Else
						If !Empty(FWFilial("SA2")) //Se cadastro de Fornecedor EXCLUSIVO
							cQuery += " ('"+FWxFilial("SA2")+"'||E5_CLIFOR||E5_LOJA IN (SELECT FILIALX||CODIGO||LOJA FROM "+cArqTMP+")) AND "
						Else	//Se cadastro de Fornecedor Compartilhado
							cQuery += " (E5_CLIFOR||E5_LOJA IN (SELECT CODIGO||LOJA FROM " + cArqTMP + ")) AND "					
						EndIF
					Endif
						
				Endif
				

			ElseIf Len(aFilial) > 0  //Mais de uma filial SM0

				If (Eval(bSA2Compart))  //Se cadastro de Clientes compartilhado
					cQuery += "SE5.E5_FILIAL IN ( "
					For nLoop := 1 to Len(aFilial)
						cQuery += "'"  + aFilial[nLoop] + "',"
					Next
					//Retiro a ultima virgula
					cQuery := Left( cQuery, Len( cQuery ) - 1 )
					cQuery += ") AND "			
						
					If "MSSQL" $ cDbMs 
						If !Empty(FWFilial("SE5")) //Se cadastro de Fornecedor EXCLUSIVO
							cQuery += " (E5_FILIAL+E5_CLIFOR+E5_LOJA IN (SELECT '"+FWxFilial("SE5")+"'+CODIGO+LOJA FROM "+cArqTMP+")) AND "
						Else //Se cadastro de Fornecedor Compartilhado
							cQuery += " (E5_CLIFOR+E5_LOJA IN (SELECT CODIGO+LOJA FROM " + cArqTMP + ")) AND "
							
						EndIf
					Else
						If !Empty(FWFilial("SE5")) //Se cadastro de Fornecedor EXCLUSIVO
							cQuery += " (E5_FILIAL||E5_CLIFOR||E5_LOJA IN (SELECT '"+FWxFilial("SE5")+"'||CODIGO||LOJA FROM "+cArqTMP+")) AND "
						Else	//Se cadastro de Fornecedor Compartilhado
							cQuery += " (E5_CLIFOR||E5_LOJA IN (SELECT CODIGO||LOJA FROM " + cArqTMP + ")) AND "					
						EndIF
					Endif
				Else							//Se cadastro de Clientes EXCLUSIVO
					If "MSSQL" $ cDbMs
						If !Empty(FWFilial("SE5")) //Se cadastro de Fornecedor EXCLUSIVO
							cQuery += " (E5_FILIAL+E5_CLIFOR+E5_LOJA IN (SELECT FILIALX+CODIGO+LOJA FROM "+cArqTMP+")) AND "
						Else //Se cadastro de Fornecedor Compartilhado
							cQuery += " ('"+FWxFilial("SA2")+"'+E5_CLIFOR+E5_LOJA IN (SELECT FILIALX+CODIGO+LOJA FROM "+cArqTMP+")) AND "
						EndIf
					Else
						If !Empty(FWFilial("SE5"))
							cQuery += " (E5_FILIAL||E5_CLIFOR||E5_LOJA IN (SELECT FILIALX||CODIGO||LOJA FROM "+cArqTMP+")) AND "
						Else
							cQuery += " ('"+FWxFilial("SA2")+"'||E5_CLIFOR||E5_LOJA IN (SELECT FILIALX||CODIGO||LOJA FROM "+cArqTMP+")) AND "
						EndIf
					Endif
				Endif
			Endif
		Else
			cQuery += "SE5.E5_FILIAL = '"+ xFilial("SE5") + "' AND "
			cQuery += "SE5.E5_CLIFOR = '"+ SA2->A2_COD +"' AND "
			cQuery += "SE5.E5_LOJA =   '"+ SA2->A2_LOJA +"' AND "
		Endif

		// Para Pessoa fisica totaliza os titulos emitidos no mes
		If cTipo == "F"

			If cVenctoPF == "1"
				cQuery += "SE5.E5_DATA  BETWEEN '" + Dtos(FirstDay(dBaixa)) + "' AND '" + Dtos(LastDay(dBaixa))+ "' AND "
			ElseIf cVenctoPF == "2"
				cQuery += "SE5.E5_DTDISPO  BETWEEN '" + Dtos(FirstDay(dDebito)) + "' AND '" + Dtos(LastDay(dDebito))+ "' AND "
				lVencto := .T.
			Else // cVenctoPF == "3"
				cQuery += "SE5.E5_DTDIGIT  BETWEEN '" + Dtos(FirstDay(dDataBase)) + "' AND '" + Dtos(LastDay(dDataBase))+ "' AND "
			Endif
		Else
			// Para Pessoa juridica totaliza os titulos emitidos no dia
			If lEmpPub 
				If cVenctoPJ == "1" 
					cQuery += "SE5.E5_DATA  BETWEEN '" + Dtos(dBaixaIni) + "' AND  '" + Dtos(dBaixaFim) + "' AND "
				ElseIf cVenctoPJ == "2"
					cQuery += "SE5.E5_DTDISPO BETWEEN '" + Dtos(dDebtIni) + "' AND  '" + Dtos(dDebtFim) + "' AND " 
					lVencto := .T.
				Else // cVenctoPF == "3"
					cQuery += "SE5.E5_DTDIGIT  = '" + Dtos(dDataBase) + "' AND "
				Endif		
			Else
				If cVenctoPJ == "1" 
					cQuery += "SE5.E5_DATA  = '" + Dtos(dBaixa) + "' AND "
				ElseIf cVenctoPJ == "2"
					cQuery += "SE5.E5_DTDISPO  = '" + Dtos(dDebito) + "' AND "
					lVencto := .T.
				Else // cVenctoPF == "3"
					cQuery += "SE5.E5_DTDIGIT  = '" + Dtos(dDataBase) + "' AND "
				Endif
			EndIf
			If cVenctoPJ == "1"
				cQuery += "SE5.E5_DATA  = '" + Dtos(dBaixa) + "' AND "
			ElseIf cVenctoPJ == "2"
				cQuery += "SE5.E5_DTDISPO  = '" + Dtos(dDebito) + "' AND "
				lVencto := .T.
			Else // cVenctoPF == "3"
				cQuery += "SE5.E5_DTDIGIT  = '" + Dtos(dDataBase) + "' AND "
			Endif
		Endif

		//Desconsidero baixas que nao tiveram calculo de IR.
		cQuery += "SE5.E5_BASEIRF > 0 AND "
		//Desconsidero baixas onde foi baixado somente o valor da Multa e Juros. 
		cQuery += "SE5.E5_VALOR <> SE5.E5_VLMULTA AND "
		cQuery += "SE5.E5_VALOR <> SE5.E5_VLJUROS AND "

		//Desconsidero os cancelados
		cQuery += "SE5.E5_SITUACA NOT IN ( 'C' , 'E' , 'X' ) AND "
		cQuery += "SE5.E5_RECPAG = 'P' AND "
		cQuery += "SE5.E5_TIPODOC <> 'ES' AND "

		If FwIsInCallStack("fA340Comp") 
			cQuery += "SE5.E5_TIPODOC NOT IN " + FormatIn(MVPAGANT,cSepRec)	+ " AND "	
		EndIf
		
		//Titulos baixados por geracao de fatura/liquidacao e devolucao nao calculam IR
		cQuery += " SE5.E5_MOTBX NOT IN ('FAT','LIQ','DEV') AND "
		
		If FwIsInCallStack("FA080TIT")
			cQuery += "SE5.E5_TIPO <> '" + MVPAGANT +"' AND "
		EndIf
		
		cQuery += "SE5.D_E_L_E_T_ = ' ' "

		//Desconsidera baixas estornadas
		cQuery += "AND NOT EXISTS ("
		cQuery += "SELECT A.E5_NUMERO "
		cQuery += "FROM "+RetSqlName("SE5")+" A "
		If Funname()<> "FINA091"  .OR. EMPTY(SE2->E2_FILIAL)
			cQuery += "WHERE A.E5_FILIAL='"+xFilial("SE5")+"' AND "
		Else
			cQuery += "WHERE A.E5_FILIAL='"+SE2->E2_FILIAL+"' AND "
		Endif
		cQuery +=		"A.E5_NATUREZ=SE5.E5_NATUREZ AND "
		cQuery +=		"A.E5_PREFIXO=SE5.E5_PREFIXO AND "
		cQuery +=		"A.E5_NUMERO=SE5.E5_NUMERO AND "
		cQuery +=		"A.E5_PARCELA=SE5.E5_PARCELA AND "
		cQuery +=		"A.E5_TIPO=SE5.E5_TIPO AND "
		cQuery +=		"A.E5_CLIFOR=SE5.E5_CLIFOR AND "
		cQuery +=		"A.E5_LOJA=SE5.E5_LOJA AND "
		cQuery +=		"A.E5_SEQ=SE5.E5_SEQ AND "
		cQuery +=		"A.E5_TIPODOC = 'ES' AND "
		cQuery +=		"A.E5_RECPAG <> 'P' AND "
		//Descondidera estornos se houver
		cQuery +=		"NOT EXISTS (SELECT B.E5_NUMERO "
		cQuery +=		"FROM "+RetSqlName("SE5")+" B "
		If Funname()<> "FINA091" .OR. EMPTY(SE2->E2_FILIAL)
			cQuery += 			"WHERE B.E5_FILIAL='"+xFilial("SE5")+"' AND "
		Else
			cQuery += 			"WHERE B.E5_FILIAL='"+SE2->E2_FILIAL+"' AND "
		Endif
		cQuery += 			"B.E5_NATUREZ = A.E5_NATUREZ AND "
		cQuery += 			"B.E5_PREFIXO = A.E5_PREFIXO AND "
		cQuery += 			"B.E5_NUMERO = A.E5_NUMERO AND "
		cQuery += 			"B.E5_PARCELA = A.E5_PARCELA AND "
		cQuery += 	   		"B.E5_TIPO = A.E5_TIPO AND "
		cQuery += 	   		"B.E5_CLIFOR = A.E5_CLIFOR AND "
		cQuery += 	   		"B.E5_LOJA = A.E5_LOJA AND "
		cQuery += 	   		"B.E5_SEQ = A.E5_SEQ AND "
		cQuery += 	   		"B.E5_MOTBX IN ('IRF') AND "
		cQuery += 			"B.E5_RECPAG = 'R' AND "
		cQuery += 			"B.E5_TIPODOC = 'ES' AND "
		cQuery += 	   		"B.E5_SITUACA != 'C' AND "
		cQuery += 	   		"B.E5_SITUACA != 'E' AND "
		cQuery += 	   		"B.E5_SITUACA != 'X' AND "
		cQuery += 	   		"B.D_E_L_E_T_ = ' ') AND "
		cQuery +=		"A.D_E_L_E_T_ = ' ') AND "

		//Verifico a filial do SED
		If cAglImPJ == "1" .Or. Empty(xFilial("SED")) .Or. Len(aFilial) == 0
			cQuery += "SED.ED_FILIAL = '"+ xFilial("SED") + "' AND "
		Else
			cQuery += "SED.ED_FILIAL IN ( "
			For nLoop := 1 to Len(aFilial)
				cQuery += "'"  + aFilial[nLoop] + "',"
			Next
			//Retiro a ultima virgula
			cQuery := Left( cQuery, Len( cQuery ) - 1 )
			cQuery += ") AND "

		Endif

		cQuery += "SE5.E5_NATUREZ = SED.ED_CODIGO AND "
		cQuery += "SED.ED_CALCIRF = 'S' AND "
		cQuery += "SED.D_E_L_E_T_ = ' ' AND "

		//Obtenho o INSS no SE2
		cQuery +=	"SE5.E5_PREFIXO=SE2.E2_PREFIXO AND "
		cQuery +=	"SE5.E5_NUMERO=SE2.E2_NUM AND "
		cQuery +=	"SE5.E5_PARCELA=SE2.E2_PARCELA AND "
		cQuery +=	"SE5.E5_TIPO=SE2.E2_TIPO AND "
		cQuery +=	"SE5.E5_TIPO<>'INA' AND "
		cQuery +=	"SE5.E5_CLIFOR=SE2.E2_FORNECE AND "
		cQuery +=	"SE5.E5_LOJA=SE2.E2_LOJA AND "
		cQuery += 	"SE2.D_E_L_E_T_ = ' ' "

		If lFINXCALCIR
			cQuery += ExecBlock("FINXCALCIR", .F. , .F. , cQuery)
		Endif

		cQuery += "ORDER BY E5_FILIAL,E5_PREFIXO,E5_NUMERO,E5_PARCELA,E5_TIPO,E5_CLIFOR,E5_LOJA,E5_SEQ "

		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "TRBIRF", .F., .T.)
		For nX := 1 to Len(aStru)
			If aStru[nX,2] != 'C' .And. FieldPos(aStru[nX,1]) > 0 // Se existir o campo na Query
				TCSetField('TRBIRF', aStru[nX,1], aStru[nX,2],aStru[nX,3],aStru[nX,4])
			Endif
		Next
		cKeySE5		:= ""
		cKeySE5Old	:= ""
		nTotBaseBx	:= 0
		nBaseOutTit	:= 0
		nTotInss	:= 0
		nTotRtIr	:= 0
		nBaseBxDia	:= 0
		nBaseBxAnt	:= 0
		nBaseCpAnt	:= 0
		dbSelectArea("TRBIRF")
		aAreaSED		:= SED->( GetArea() )
		While !(TRBIRF->(Eof()))

			cKeySE5 := TRBIRF->(E5_FILIAL+E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA)

			//Obtenho a base do titulo atual
			If !( cKeySE5 == TRBIRF->E5_FILIAL + SE2->(E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA) )
				//Base de imposto com retencao (base utilizada do titulo em baixa)
				nBaseOutTit += TRBIRF->E5_BASEIRF
				dbSelectArea("SED")
				dbSeek(XFILIAL("SED")+TRBIRF->E5_NATUREZ)
				//Somo o INSS para reducao da base de IR (se Pessoa Fisica)
				If cTipo == "F"
					//Verifico se a base de INSS jah foi somada anteriormente
					If !(cKeySE5Old == TRBIRF->(E5_FILIAL+E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA))
						cKeySE5Old := TRBIRF->(E5_FILIAL+E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA)
					   	If !lDedInS .and. SED-> ED_IRRFCAR== "S"
							nTotInCar += TRBIRF->E2_INSS
						Else
							nTotInss += TRBIRF->E2_INSS
						Endif
					Endif
				Else
					nTotCalcIr+= NoRound((TRBIRF->E5_BASEIRF  * 	IIF(SED->ED_PERCIRF > 0, SED->ED_PERCIRF, GetMV("MV_ALIQIRF")) / 100),2)
				Endif

			Else
   				nBaseBxDia += TRBIRF->E5_BASEIRF
   				dbSelectArea("SED")
				dbSeek(XFILIAL("SED")+TRBIRF->E5_NATUREZ)
				If cTipo == "F"
					If !lDedInS .and. SED-> ED_IRRFCAR== "S"
						nTotInCar += TRBIRF->E2_INSS
					Else
						nTotInss += TRBIRF->E2_INSS
					Endif
				Else
					nTotCalcIr+= NoRound((TRBIRF->E5_BASEIRF  * 	IIF(SED->ED_PERCIRF > 0, SED->ED_PERCIRF, GetMV("MV_ALIQIRF")) / 100),2)
				Endif

				//Se for baixa da geração de IR no borderô, zero a base do título para não ocorrer recalculo do imposto - IR já gerado
   				If AllTrim(TRBIRF->E5_MOTBX) == "IRF"
   					nBaseTit := 0
   				EndIf
			Endif

			//Componho o valor dos impostos ja retidos anteriormente
			If lVRetIrf
				If TRBIRF->E5_PRETIRF $ "3|4|7" .OR. EMPTY(TRBIRF->E5_PRETIRF)
					//Total de IR retido
					nTotRtIr	+= TRBIRF->E5_VRETIRF
					aDadosIr[1] += TRBIRF->E5_VRETIRF 	
				ElseIf TRBIRF->E5_PRETIRF == "1"
					aadd(aRecnoSE5, TRBIRF->RECNOSE5)
				Endif
			Endif

			TRBIRF->(dbSkip())
	  	Enddo
		SED->(RestArea(aAreaSED))
		TRBIRF->(dbCloseArea())
		//fim tratamento das baixas
		//------------------------------------------------------------------------------------------

		//------------------------------------------------------------------------------------------
		//Tratamento para titulos em bordero
		cAliasQry := GetNextAlias()

		SE2->( dbCommit() )
		cQuery := "SELECT SE2.E2_FILIAL,SE2.E2_PREFIXO,SE2.E2_NUM,SE2.E2_PARCELA,SE2.E2_TIPO,SE2.E2_FORNECE,SE2.E2_LOJA, "
		cQuery += "SE2.E2_VENCTO,SE2.E2_VENCREA,SE2.E2_EMIS1,SE2.E2_NATUREZ, "
		cQuery += "SE2.E2_VRETIRF, SE2.E2_PRETIRF, SE2.E2_BASEIRF, SE2.R_E_C_N_O_ RECNOSE2, "
		cQuery += "SE2.E2_BASEIRF, SE2.E2_INSS "

		cQuery += "FROM " + RetSQLname("SE2") + " SE2, "
		cQuery +=           RetSQLname("SED") + " SED  "
		cQuery += " WHERE "

		If lVretIrf
			//Se verifica base apenas na filial corrente e fornecedor corrente
			If cAglImPJ == "1" .or. (Eval(bSE2Compart)) //SE2 Compartilhado
				cQuery += "SE2.E2_FILIAL = '"+ xFilial("SE2") + "' AND "

				If cAglImPJ == "1" 				//Verificar apenas fornecedor corrente
					cQuery += "SE2.E2_FORNECE = '"+ SA2->A2_COD +"' AND "
					cQuery += "SE2.E2_LOJA = '"+ SA2->A2_LOJA +"' AND "
				Else									//Verificar determinados fornecedores (raiz do CNPJ)
					If "MSSQL" $ cDbMs 
						If !Empty(FWFilial("SA2")) //Se cadastro de Fornecedor EXCLUSIVO
							cQuery += " ('"+FWxFilial("SA2")+"'+E2_FORNECE+E2_LOJA IN (SELECT FILIALX+CODIGO+LOJA FROM "+cArqTMP+")) AND "
						Else //Se cadastro de Fornecedor Compartilhado
							cQuery += " (E2_FORNECE+E2_LOJA IN (SELECT CODIGO+LOJA FROM "+cArqTMP+")) AND "
						EndIf
					Else
						If !Empty(FWFilial("SA2")) //Se cadastro de Fornecedor EXCLUSIVO
							cQuery += " ('"+FWxFilial("SA2")+"'||E2_FORNECE||E2_LOJA IN (SELECT FILIALX||CODIGO||LOJA FROM "+cArqTMP+")) AND "
						Else	//Se cadastro de Fornecedor Compartilhado
							cQuery += " (E2_FORNECE||E2_LOJA IN (SELECT CODIGO||LOJA FROM "+cArqTMP+")) AND "
						EndIF
					Endif
				Endif

			ElseIf Len(aFilial) > 0  //Mais de uma filial SM0

				If (Eval(bSE2Compart))  //Se cadastro de Clientes compartilhado
					cQuery += "SE2.E2_FILIAL IN ( "
					For nLoop := 1 to Len(aFilial)
						cQuery += "'"  + aFilial[nLoop] + "',"
					Next
					//Retiro a ultima virgula
					cQuery := Left( cQuery, Len( cQuery ) - 1 )
					cQuery += ") AND "

					If "MSSQL" $ cDbMs 
						If !Empty(FWFilial("SA2")) //Se cadastro de Fornecedor EXCLUSIVO
							cQuery += " ('"+FWxFilial("SA2")+"'+E2_FORNECE+E2_LOJA IN (SELECT FILIALX+CODIGO+LOJA FROM "+cArqTMP+")) AND "
						Else //Se cadastro de Fornecedor Compartilhado
							cQuery += " (E2_FORNECE+E2_LOJA IN (SELECT CODIGO+LOJA FROM "+cArqTMP+")) AND "
						EndIf
					Else
						If !Empty(FWFilial("SA2")) //Se cadastro de Fornecedor EXCLUSIVO
							cQuery += " ('"+FWxFilial("SA2")+"'||E2_FORNECE||E2_LOJA IN (SELECT FILIALX||CODIGO||LOJA FROM "+cArqTMP+")) AND "
						Else	//Se cadastro de Fornecedor Compartilhado
							cQuery += " (E2_FORNECE||E2_LOJA IN (SELECT CODIGO||LOJA FROM "+cArqTMP+")) AND "
						EndIF
					Endif
				Else		// Se contas a pagar Exclusivo					
					If "MSSQL" $ cDbMs
						If !Empty(FWFilial("SA2")) //Se cadastro de Fornecedor EXCLUSIVO
							cQuery += " (E2_FILIAL+E2_FORNECE+E2_LOJA IN (SELECT FILIALX+CODIGO+LOJA FROM "+cArqTMP+")) AND "
						Else //Se cadastro de Fornecedor Compartilhado
							cQuery += " (E2_FILIAL+E2_FORNECE+E2_LOJA IN (SELECT '"+FWxFilial("SE2")+"'+CODIGO+LOJA FROM "+cArqTMP+")) AND "
						EndIf
					Else
						If !Empty(FWFilial("SA2"))
							cQuery += " (E2_FILIAL||E2_FORNECE||E2_LOJA IN (SELECT FILIALX||CODIGO||LOJA FROM "+cArqTMP+")) AND "
						Else
							cQuery += " (E2_FILIAL||E2_FORNECE||E2_LOJA IN (SELECT '"+FWxFilial("SE2")+"'||CODIGO||LOJA FROM "+cArqTMP+")) AND "
						EndIf						
					Endif
				EndIF
			Endif
		Else
			cQuery += "SE2.E2_FILIAL = '"+ xFilial("SE2") + "' AND "
			cQuery += "SE2.E2_FORNECE= '"+ SA2->A2_COD +"' AND "
			cQuery += "SE2.E2_LOJA =   '"+ SA2->A2_LOJA +"' AND "
		Endif

		// Para Pessoa fisica totaliza os titulos emitidos no mes
		If cTipo == "F"
			If cVenctoPF == "1"
				dDataInic := FirstDay(dBaixa)
				dDataFina := LastDay(dBaixa)
			ElseIf cVenctoPF == "2"
				dDataInic := FirstDay(dDebito)
				dDataFina := LastDay(dDebito)
			Else // cVenctoPF == "3"
				dDataInic := FirstDay(dDatabase)
				dDataFina := LastDay(dDatabase)
			Endif
		Elseif lEmpPub
			dDataInic := FirstDay(dDatabase)
			dDataFina := LastDay(dDatabase)
		Else
			// Para Pessoa juridica totaliza os titulos emitidos no dia
			If cVenctoPJ == "1"
				dDataInic := dBaixa
				dDataFina := dBaixa
			ElseIf cVenctoPJ == "2"
				dDataInic := dDebito
				dDataFina := dDebito
			Else // cVenctoPF == "3"
				dDataInic := dDatabase
				dDataFina := dDatabase
			Endif
		Endif

		cQuery += " SE2.E2_NUMBOR <> '" + Space(TamSX3("E2_NUMBOR")[1]) + "' AND "
		If Type("cNumBor") <> "U" .And. FunName() $ "FINA080"
			cQuery += " SE2.E2_NUMBOR <> '"+cNumBor+"' AND "
		EndIf
		cQuery += " ( (SE2.E2_DTBORDE >= '" + DTOS( dDataInic ) + "' AND SE2.E2_DTBORDE <= '"	+ DTOS( dDataFina ) + "') "
		cQuery += " OR (SE2.E2_BAIXA >= '" + DTOS( dDataInic ) + "' AND SE2.E2_BAIXA <= '"	+ DTOS( dDataFina ) + "') ) AND "
		cQuery += " SE2.E2_BASEIRF > 0 AND "
		cQuery += " SE2.E2_PRETIRF <> '6' AND "
		cQuery += " SE2.E2_DESDOBR <> 'S' AND "
		cQuery += " SE2.E2_TIPO NOT IN " + FormatIn(MVABATIM,"|") 		+ " AND "
		cQuery += " SE2.E2_TIPO NOT IN " + FormatIn(MV_CPNEG,cSepNeg)	+ " AND "
		cQuery += " SE2.E2_TIPO NOT IN " + FormatIn(MVPROVIS,cSepProv)	+ " AND "
		cQuery += " SE2.E2_TIPO NOT IN " + FormatIn(MVPAGANT,cSepRec)	+ " AND "
		cQuery += " SE2.D_E_L_E_T_ = ' ' "

		//Desconsidera baixas estornadas
		cQuery += "AND NOT EXISTS ("
		cQuery += "SELECT A.E5_NUMERO "
		cQuery += "FROM "+RetSqlName("SE5")+" A "
		cQuery += "WHERE A.E5_FILIAL='"+xFilial("SE5")+"' AND "
		cQuery +=		"A.E5_NATUREZ=SE2.E2_NATUREZ AND "
		cQuery +=		"A.E5_PREFIXO=SE2.E2_PREFIXO AND "
		cQuery +=		"A.E5_NUMERO=SE2.E2_NUM AND "
		cQuery +=		"A.E5_PARCELA=SE2.E2_PARCELA AND "
		cQuery +=		"A.E5_TIPO=SE2.E2_TIPO AND "
		cQuery +=		"A.E5_CLIFOR=SE2.E2_FORNECE AND "
		cQuery +=		"A.E5_LOJA=SE2.E2_LOJA AND "
		cQuery +=		"A.E5_MOTBX IN ('IRF'"+Iif(FunName() $ "FINA090|FINA091","",",'NOR','DEB'")+") AND "
		cQuery +=		"A.E5_RECPAG = 'P' AND "
		cQuery +=		"A.E5_SITUACA != 'C' AND "
		cQuery +=		"A.E5_SITUACA != 'E' AND "
		cQuery +=		"A.E5_SITUACA != 'X' AND "
		//Descondidera estornos se houver
		cQuery +=		"NOT EXISTS (SELECT B.E5_NUMERO
		cQuery +=		"FROM "+RetSqlName("SE5")+" B "
		cQuery += 			"WHERE B.E5_FILIAL='"+xFilial("SE5")+"' AND "
		cQuery += 			"B.E5_NATUREZ = A.E5_NATUREZ AND "
		cQuery += 			"B.E5_PREFIXO = A.E5_PREFIXO AND "
		cQuery += 			"B.E5_NUMERO = A.E5_NUMERO AND "
		cQuery += 			"B.E5_PARCELA = A.E5_PARCELA AND "
		cQuery += 	   		"B.E5_TIPO = A.E5_TIPO AND "
		cQuery += 	   		"B.E5_CLIFOR = A.E5_CLIFOR AND "
		cQuery += 	   		"B.E5_LOJA = A.E5_LOJA AND "
		cQuery += 	   		"B.E5_SEQ = A.E5_SEQ AND "
		cQuery += 	   		"B.E5_MOTBX IN ('IRF'"+Iif(FunName() $ "FINA090|FINA091","",",'NOR','DEB'")+") AND "
		cQuery += 			"B.E5_RECPAG = 'R' AND "
		cQuery += 			"B.E5_TIPODOC = 'ES' AND "
		cQuery += 	   		"B.E5_SITUACA != 'C' AND "
		cQuery += 	   		"B.E5_SITUACA != 'E' AND "
		cQuery += 	   		"B.E5_SITUACA != 'X' AND "
		cQuery += 	   		"B.D_E_L_E_T_ = ' ') AND "
		cQuery +=		"A.D_E_L_E_T_ = ' ') AND "

		//Verifico a filial do SED
		If cAglImPJ == "1" .Or. Empty(xFilial("SED")) .Or. Len(aFilial) == 0
			cQuery += "SED.ED_FILIAL = '"+ xFilial("SED") + "' AND "
		Else
			cQuery += "SED.ED_FILIAL IN ( "
			For nLoop := 1 to Len(aFilial)
				cQuery += "'"  + aFilial[nLoop] + "',"
			Next
			//Retiro a ultima virgula
			cQuery := Left( cQuery, Len( cQuery ) - 1 )
			cQuery += ") AND "

		Endif

		cQuery += "SE2.E2_NATUREZ = SED.ED_CODIGO AND "
		cQuery += "SED.ED_CALCIRF = 'S' AND "
		cQuery += "SED.D_E_L_E_T_ = ' ' "

		cQuery += "ORDER BY E2_FILIAL,E2_PREFIXO,E2_NUM,E2_PARCELA,E2_TIPO,E2_FORNECE,E2_LOJA "

		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "TRBIRF2", .F., .T.)
		For nX := 1 to Len(aStru)
			If aStru[nX,2] != 'C' .And. FieldPos(aStru[nX,1]) > 0 // Se existir o campo na Query
				TCSetField('TRBIRF2', aStru[nX,1], aStru[nX,2],aStru[nX,3],aStru[nX,4])
			Endif
		Next

		dbSelectArea("TRBIRF2")
		cKeySE5		:= ""

		While !(TRBIRF2->(Eof()))

			cKeySE5 := TRBIRF2->(E2_FILIAL+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA)

			//Obtenho a base do titulo atual
			If !( cKeySE5 == TRBIRF2->E2_FILIAL + SE2->(E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA) )
				//Base de imposto com retencao (base utilizada do titulo em baixa)
				nBaseOutTit += TRBIRF2->E2_BASEIRF
				dbSelectArea("SED")
				dbSeek(XFILIAL("SED")+TRBIRF2->E2_NATUREZ)

				//Somo o INSS para reducao da base de IR (se Pessoa Fisica)
				If cTipo == "F"
					If !lDedInS .and. SED-> ED_IRRFCAR== "S"
						nTotInCar += TRBIRF2->E2_INSS
					Else
						nTotInss += TRBIRF2->E2_INSS
					Endif
				Else
					nTotCalcIr+= NoRound((TRBIRF2->E2_BASEIRF * 	IIF(SED->ED_PERCIRF > 0, SED->ED_PERCIRF, GetMV("MV_ALIQIRF")) / 100),2)
				Endif

			Endif

			//Componho o valor dos impostos ja retidos anteriormente
			If lVRetIrf
				If TRBIRF2->E2_PRETIRF $ " /4"
					//Total de IR retido
					nTotRtIr	+= TRBIRF2->E2_VRETIRF
					aDadosIr[1] += TRBIRF2->E2_VRETIRF

				ElseIf TRBIRF2->E2_PRETIRF == "1" .and. ;
						!( cKeySE5 == TRBIRF2->E2_FILIAL + SE2->(E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA) )
					aadd(aRecnoSE2, TRBIRF2->RECNOSE2)
				Endif
			Endif
          If nTotRtIr > 0
          		nIRRet := SE2->E2_IRRF
          Endif
			TRBIRF2->(dbSkip())
	  	Enddo
		SED->(RestArea(aAreaSED))
		TRBIRF2->(dbCloseArea())

		// fim verificacao titulos em bordero
		//------------------------------------------------------------------------------------------

		//------------------------------------------------------------------------------------------
		//Tratamento para pagamentos antecipados
		cAliasQry := GetNextAlias()

		SE2->( dbCommit() )
		cQuery := "SELECT SE2.E2_FILIAL,SE2.E2_PREFIXO,SE2.E2_NUM,SE2.E2_PARCELA,SE2.E2_TIPO,SE2.E2_FORNECE,SE2.E2_LOJA, "
		cQuery += "SE2.E2_VENCTO,SE2.E2_VENCREA,SE2.E2_EMIS1,SE2.E2_NATUREZ, "
		cQuery += "SE2.E2_VRETIRF, SE2.E2_PRETIRF, SE2.E2_BASEIRF, SE2.E2_SALDO, SE2.R_E_C_N_O_ RECNOSE2, "
		cQuery += "SE2.E2_BASEIRF, SE2.E2_INSS, SE2.E2_IRRF "

		cQuery += "FROM " + RetSQLname("SE2") + " SE2 "
		cQuery += " WHERE "

		If lVretIrf
			//Se verifica base apenas na filial corrente e fornecedor corrente
			If cAglImPJ == "1" .or. (Eval(bSE2Compart)) //SE2 Compartilhado
				cQuery += "SE2.E2_FILIAL = '"+ xFilial("SE2") + "' AND "

				If cAglImPJ == "1" 				//Verificar apenas fornecedor corrente
					cQuery += "SE2.E2_FORNECE = '"+ SA2->A2_COD +"' AND "
					cQuery += "SE2.E2_LOJA = '"+ SA2->A2_LOJA +"' AND "
				Else									//Verificar determinados fornecedores (raiz do CNPJ)
					If "MSSQL" $ cDbMs
						If !Empty(FWFilial("SA2"))
							cQuery += " ('"+FWxFilial("SA2")+"'+E2_FORNECE+E2_LOJA IN (SELECT FILIALX+CODIGO+LOJA FROM " + cArqTMP + ")) AND "
						Else
							cQuery += " (E2_FORNECE+E2_LOJA IN (SELECT CODIGO+LOJA FROM " + cArqTMP + ")) AND "
						EndIF
					Else
						If !Empty(FWFilial("SA2"))
							cQuery += " ('"+FWxFilial("SA2")+"'||E2_FORNECE||E2_LOJA IN (SELECT FILIALX||CODIGO||LOJA FROM " + cArqTMP + ")) AND "
						Else
							cQuery += " (E2_FORNECE||E2_LOJA IN (SELECT CODIGO||LOJA FROM " + cArqTMP + ")) AND "
						EndIf
					Endif
				Endif

			ElseIf Len(aFilial) > 0  //Mais de uma filial SM0

				If (Eval(bSE2Compart))  //Se contas a pagar compartilhado
					cQuery += "SE2.E2_FILIAL IN ( "
					For nLoop := 1 to Len(aFilial)
						cQuery += "'"  + aFilial[nLoop] + "',"
					Next
					//Retiro a ultima virgula
					cQuery := Left( cQuery, Len( cQuery ) - 1 )
					cQuery += ") AND "

					//Verificar determinados fornecedores (raiz do CNPJ)
					If "MSSQL" $ cDbMs 
						If !Empty(FWFilial("SA2")) //Se cadastro de Fornecedor EXCLUSIVO
							cQuery += " ('"+FWxFilial("SA2")+"'+E2_FORNECE+E2_LOJA IN (SELECT FILIALX+CODIGO+LOJA FROM "+cArqTMP+")) AND "
						Else //Se cadastro de Fornecedor Compartilhado
							cQuery += " (E2_FORNECE+E2_LOJA IN (SELECT CODIGO+LOJA FROM "+cArqTMP+")) AND "
						EndIf
					Else
						If !Empty(FWFilial("SA2")) //Se cadastro de Fornecedor EXCLUSIVO
							cQuery += " ('"+FWxFilial("SA2")+"'||E2_FORNECE||E2_LOJA IN (SELECT FILIALX||CODIGO||LOJA FROM "+cArqTMP+")) AND "
						Else	//Se cadastro de Fornecedor Compartilhado
							cQuery += " (E2_FORNECE||E2_LOJA IN (SELECT CODIGO||LOJA FROM "+cArqTMP+")) AND "
						EndIF
					Endif
				Else		// Se contas a pagar Exclusivo					
					If "MSSQL" $ cDbMs
						If !Empty(FWFilial("SA2")) //Se cadastro de Fornecedor EXCLUSIVO
							cQuery += " (E2_FILIAL+E2_FORNECE+E2_LOJA IN (SELECT FILIALX+CODIGO+LOJA FROM "+cArqTMP+")) AND "
						Else //Se cadastro de Fornecedor Compartilhado
							cQuery += " (E2_FILIAL+E2_FORNECE+E2_LOJA IN (SELECT '"+FWxFilial("SE2")+"'+CODIGO+LOJA FROM "+cArqTMP+")) AND "
						EndIf
					Else
						If !Empty(FWFilial("SA2"))
							cQuery += " (E2_FILIAL||E2_FORNECE||E2_LOJA IN (SELECT FILIALX||CODIGO||LOJA FROM "+cArqTMP+")) AND "
						Else
							cQuery += " (E2_FILIAL||E2_FORNECE||E2_LOJA IN (SELECT '"+FWxFilial("SE2")+"'||CODIGO||LOJA FROM "+cArqTMP+")) AND "
						EndIf						
					Endif
				Endif
			Endif
		Else
			cQuery += "SE2.E2_FILIAL = '"+ xFilial("SE2") + "' AND "
			cQuery += "SE2.E2_FORNECE= '"+ SA2->A2_COD +"' AND "
			cQuery += "SE2.E2_LOJA =   '"+ SA2->A2_LOJA +"' AND "
		Endif

		// Para Pessoa fisica totaliza os titulos emitidos no mes
		If cTipo == "F"
			If cVenctoPF == "1"
				dDataInic := FirstDay(dBaixa)
				dDataFina := LastDay(dBaixa)
			ElseIf cVenctoPF == "2"
				dDataInic := FirstDay(dDebito)
				dDataFina := LastDay(dDebito)
			Else // cVenctoPF == "3"
				dDataInic := FirstDay(dDatabase)
				dDataFina := LastDay(dDatabase)
			Endif
		Endif

		cQuery += " E2_TIPO IN " 			+ FormatIn(MVPAGANT,"|")
		cQuery += " AND E2_TIPO NOT IN " 	+ FormatIn(MVABATIM,"|")
		cQuery += " AND E2_TIPO NOT IN " 	+ FormatIn(MV_CPNEG,cSepNeg)
		cQuery += " AND E2_TIPO NOT IN " 	+ FormatIn(MVPROVIS,cSepProv)
		cQuery += " AND E2_TIPO NOT IN " 	+ FormatIn(MVTAXA,,3)
		cQuery += " AND E2_TIPO NOT IN " 	+ FormatIn(MVTXA,,3)

		If cTipo == "F"
			If cVenctoPF == "1"
				cQuery += " AND SE2.E2_EMISSAO  BETWEEN '" + Dtos(FirstDay(dBaixa)) + "' AND '" + Dtos(LastDay(dBaixa))+ "' "
			ElseIf cVenctoPF == "2"
				cQuery += " AND SE2.E2_VENCREA  BETWEEN '" + Dtos(FirstDay(dDebito)) + "' AND '" + Dtos(LastDay(dDebito))+ "' "
				lVencto := .T.
			Else // cVenctoPF == "3"
				cQuery += " AND SE2.E2_EMIS1  BETWEEN '" + Dtos(FirstDay(dDataBase)) + "' AND '" + Dtos(LastDay(dDataBase))+ "' "
			Endif
		Else
			cQuery += "AND EXISTS ( "
			cQuery += "SELECT * FROM "+RetSqlName("SE5")+" SE5 WHERE "
			cQuery += "SE5.E5_FILIAL='"+xFilial("SE5")+"' AND "
			cQuery += "SE5.E5_NATUREZ = SE2.E2_NATUREZ AND "
			cQuery += "SE5.E5_PREFIXO = SE2.E2_PREFIXO AND "
			cQuery += "SE5.E5_NUMERO = SE2.E2_NUM AND "
			cQuery += "SE5.E5_PARCELA = SE2.E2_PARCELA AND "
			cQuery += "SE5.E5_TIPO = SE2.E2_TIPO AND "
			cQuery += "SE5.E5_CLIFOR = SE2.E2_FORNECE AND "
			cQuery += "SE5.E5_LOJA = SE2.E2_LOJA AND "
			cQuery += "SE5.E5_DOCUMEN = '"+SE2->(E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA)+"' AND "
			cQuery += "SE5.E5_MOTBX = 'CMP' AND "
			cQuery += "SE5.E5_PRETIRF <> '7' AND "
			cQuery += "SE5.E5_RECPAG = 'P' AND "
			cQuery += "SE5.E5_SITUACA NOT IN ( 'C' , 'E' , 'X' ) AND "

			cQuery += "SE5.D_E_L_E_T_ = ' ') "
		EndIf

		cQuery += " AND SE2.D_E_L_E_T_ = '' "

		cQuery += "ORDER BY E2_FILIAL,E2_PREFIXO,E2_NUM,E2_PARCELA,E2_TIPO,E2_FORNECE,E2_LOJA "

		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "TRBIRF3", .F., .T.)
		For nX := 1 to Len(aStru)
			If aStru[nX,2] != 'C' .And. FieldPos(aStru[nX,1]) > 0 // Se existir o campo na Query
				TCSetField('TRBIRF3', aStru[nX,1], aStru[nX,2],aStru[nX,3],aStru[nX,4])
			Endif
		Next

		dbSelectArea("TRBIRF3")

		//Evitar duplicidade de titulo do tipo PA para cálculo do IRF considerando uma PA + NF na baixa, quando fornecedor é pessoa física.
		While !(TRBIRF3->(Eof())) //.And. !FwIsInCallStack("FINA080")

			cKeySE5 := TRBIRF3->(E2_FILIAL+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA)

			If cTipo == "F"
				nProp := 1
			Else
				dbSelectArea("SE5")
				SE5->(dbSetOrder(7))

				If SE5->(dbSeek(cKeySE5))
                	While !SE5->(Eof()) .And.  SE5->(E5_FILIAL+E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA) == cKeySE5
                		If SE5->E5_DOCUMEN == PadR(TRBIRF3->(E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA),TamSx3("E5_DOCUMEN")[1])
                			nProp += SE5->E5_VALOR
                		EndIf
                		SE5->(dbSkip())
                	EndDo
                EndIf

				If nProp > 0
					nProp := nProp/TRBIRF3->E2_BASEIRF
				Else
					nProp := 1
				EndIf

				//Controle para retenção parcial com compensação.
				If nBaseTit > 0 .And. !lBxMnl
					lPropComp := .T.
				EndIf

			EndIf

			//Componho o valor dos impostos ja retidos
			nTotRtIr	+= TRBIRF3->E2_VRETIRF * nProp
			aDadosIr[1] += TRBIRF3->E2_VRETIRF * nProp

			TRBIRF3->(dbSkip())
	  	Enddo

		TRBIRF3->(dbCloseArea())

		// fim verificacao titulos de adiantamento
		//------------------------------------------------------------------------------------------

		//Encontro a base do titulo atual caso nao seja passada
		If nBaseTit == 0 .and. STR(SE2->E2_SALDO,17,2) == STR(SE2->E2_VALOR,17,2)
			If SE2->E2_BASEIRF > 0
				If lBaseDif .and. cTipo <> "F" .and. SED->ED_BASEIRF > 0
		  	  		nBaseTit := SE2->E2_BASEIRF * SED->ED_BASEIRF/100
		  		Else
		  			nBaseTit := SE2->E2_BASEIRF
	  			Endif
			Else
				If 'NOTFAT' $ SE2->E2_FATURA
					nValOutImp := f080OutImp(SE2->E2_VALOR)
				Else
					nValOutImp := SE2->E2_INSS

					If !lCalcIssBx
						nValOutImp += SE2->E2_ISS
					EndIf
				Endif

				nBaseTit := SE2->E2_VALOR + nValOutImp

			Endif
		Else
			//Apuro base restante do titulo atualmente em baixa
			//Titulo ja possui baixas parciais mas podem nao estarem no periodo de apuracao
			nBaseBxAnt := 0
			nBaseCpAnt := 0
			aAreaAtu := GetArea()
			DBSELECTAREA("SE5")
			SE5->(DBSETORDER(7))
			
			If FunName() <> "FINA091" .OR. Empty(SE2->E2_FILIAL)
				IF SE5->(MSSeek(xFilial("SE5")+SE2->(E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA)))
					cKeySE5 := SE5->(E5_FILIAL+E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_FORNECE+E5_LOJA)
					nPosic := LEN(SE2->(E2_PREFIXO+E2_NUM+E2_PARCELA)) + 1
					
					While !(SE5->(EOF())) .AND. cKeySE5 == SE5->(E5_FILIAL+E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_FORNECE+E5_LOJA)
						//validar se a data dessa base nao e do mesmo dia da baixa atual pois as do mesmo dia foram selecionadas na query acima.
						If !FVeDatIr(cTipo,cVenctoPJ,cVenctoPF,dBaixa,dDebito)
							If SE5->E5_MOTBX == "CMP" // Compensação
								nRecAtu := SE5->(Recno())
								
								If SE5->(DbSeek(xFilial("SE5")+E5_DOCUMEN)) //Busco pela Inclusão do PA que fez parte da compensação
									nBaseCpAnt += xMoeda(SE5->E5_BASEIRF,1,SE2->E2_MOEDA,SE2->E2_EMISSAO,3,,SE5->E5_TXMOEDA)
								EndIf
								
								SE5->(DbGoTo(nRecAtu))
							Else
	           				nBaseBxAnt += xMoeda(SE5->E5_BASEIRF,1,SE2->E2_MOEDA,SE2->E2_EMISSAO,3,,SE5->E5_TXMOEDA)
	           			EndIf
						ElseIf AllTrim(SE5->E5_MOTBX) == "CMP" .And. AllTrim(SUBSTR(SE5->E5_DOCUMENT, nPosic, 3)) == AllTrim(MV_CPNEG) .And. SE5->E5_BASEIRF == 0
							If SE5->E5_TIPODOC == "ES"
								nBaseCmp -= SE5->E5_VALOR
							Else
								nBaseCmp += SE5->E5_VALOR
							EndIf						
						Endif
						
						SE5->(dbSkip())
	   				Enddo
				Endif
			Else
				IF SE5->(MSSeek(SE2->(E2_FILIAL+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA)))
					cKeySE5 := SE5->(E5_FILIAL+E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_FORNECE+E5_LOJA)
					nPosic := LEN(SE2->(E2_PREFIXO+E2_NUM+E2_PARCELA)) + 1
					
					While !(SE5->(EOF())) .AND. cKeySE5 == SE5->(E5_FILIAL+E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_FORNECE+E5_LOJA)
						//validar se a data dessa base nao e do mesmo dia da baixa atual pois as do mesmo dia foram selecionadas na query acima.
						If !FVeDatIr(cTipo,cVenctoPJ,cVenctoPF,dBaixa,dDebito)
							nBaseBxAnt += SE5->E5_BASEIRF
						ElseIf AllTrim(SE5->E5_MOTBX) == "CMP" .And. AllTrim(SUBSTR(SE5->E5_DOCUMENT, nPosic, 3)) == AllTrim(MV_CPNEG) .And. SE5->E5_BASEIRF == 0
							If SE5->E5_TIPODOC == "ES"
								nBaseCmp -= SE5->E5_VALOR
							Else
								nBaseCmp += SE5->E5_VALOR
							EndIf						
						Endif
						
						SE5->(dbSkip())
	   				Enddo
				Endif
			Endif
			
			RestArea(aAreaAtu)
			
			//Base do titulo em baixa (base total - base ja utilizada)
			If nBaseTit == 0
				nBaseTit := SE2->E2_BASEIRF - (nBaseBxAnt + nBaseBxDia)
				
				If (nBaseBxAnt + nBaseBxDia) > 0
					nBaseTit -= nBaseCmp
				ElseIf nBaseCmp > 0 .And. Empty(SE2->E2_NUMBOR) .And. lIRPFBaixa
					nBaseTit := (SE2->E2_BASEIRF - nBaseCmp)
				EndIf
			Endif
			
			//Verifico se utiliza base reduzida
			If lBaseDif .and. cTipo <> "F" .and. SED->ED_BASEIRF > 0
				nBaseTit := nBaseTit * SED->ED_BASEIRF/100
			Endif
		Endif

		//Base de calculo do periodo
		//Base de baixas do titulo + Base da baixa Atual + Base de baixa de outros titulos
        If  cTipo == "J"
			nTotTit := nBaseTit
		Else
			nTotTit := nBaseBxDia + nBaseTit + nBaseOutTit
		Endif
		
		If lBxMnl  .and. cTipo == "J"
			If lAltValor .and. lJurMulDes
				nTotTit := nTotTit+nDescont+nTotAbat-nJuros-nMulta-nAcresc+nDecresc
			Elseif lJurMulDes
				nTotTit:= nTotTit-nDescont-nTotAbat+nJuros+nMulta+nAcresc-nDecresc
			Endif
       Endif
       
       If cTipo == "J"
			nIrfCalc :=  NoRound((nTotTit  * 	IIF(SED->ED_PERCIRF > 0, SED->ED_PERCIRF, GetMV("MV_ALIQIRF")) / 100),2)
	       nVCalIRF:= NoRound((nTotTit  * 	IIF(SED->ED_PERCIRF > 0, SED->ED_PERCIRF, GetMV("MV_ALIQIRF")) / 100),2) 
	       nBCalIRF:= nTotTit
	       
	       If FwIsInCallStack("FA050Inclu") .or. FwIsInCallStack("FA050Alter") 
				nTotCalcIr+= NoRound((nTotTit * IIF(SED->ED_PERCIRF > 0, SED->ED_PERCIRF, GetMV("MV_ALIQIRF")) / 100),2)
			ElseIf SE2->E2_IRRF > 0 .and. SE2->E2_BASEIRF > 0
				nTotCalcIr+= NoRound((nTotTit * (SE2->E2_IRRF / SE2->E2_BASEIRF)),2)
			ElseIf SED->ED_PERCIRF > 0
				nTotCalcIr+= NoRound(((nTotTit * SED->ED_PERCIRF) / 100),2)
			Else
				nTotCalcIr+= NoRound(((nTotTit * GetMV("MV_ALIQIRF")) / 100),2)
			EndIf
       Endif
		
		aDadosIr[2] := aClone(aRecnoSE5)
		aDadosIr[3] := aClone(aRecnoSE2)

		//Somo o INSS do titulo corrente para reducao da base de IR (se Pessoa Fisica)
		If (cTipo == "F" .and. SE2->E2_SALDO==SE2->E2_VALOR) .OR. lOri241 // indica baixa total
			If !lDedINS .and. SED-> ED_IRRFCAR== "S"
				nTotInCar  	+= SE2->E2_INSS
			Else
		  		nTotInss	+= SE2->E2_INSS
		     Endif
		Endif

		//Com o controle de retenção de IRRF, nao necessito somar titulo a titulo
		//Apenas calcular o IRRF do titulo presente
		//nBaseIrrf > 0 -> Base pre definida pelo SIGAPLS
		nTotTit := nTotTit  - nTotInCar
		If lBaseDif .and. SED->ED_BASEIRF > 0 .And. lBpParc
			nBaseSED := SED->ED_BASEIRF/100
			nTotTit := nBaseBxDia + (nBaseTit * nBaseSED) + nBaseOutTit
			nBaseIrrf:= IIF(lDedINS, nTotTit - nTotInss , nTotTit)
		Elseif lBaseCar .and. SED->ED_BASEIRC > 0 .And. lBpParc
			nBaseSED := SED->ED_BASEIRC/100
			nTotTit := nBaseBxDia + (nBaseTit * nBaseSED) + nBaseOutTit
			nBaseIrrf:= IIF(lDedINS, nTotTit - nTotInss , nTotTit)
		Else
			nBaseIrrf := IIF(lDedINS, (nTotTit * nBaseSED) - nTotInss , (nTotTit * nBaseSED) )
		Endif

		nBaseIrrf := xMoeda(nBaseIrrf,SE2->E2_MOEDA,1,dBaixa,3,nTxmoeda)

		//Reestruturacao SE5
		nIrfBaseC := IIF(lDedINS, (nBaseTit * nBaseSED) - nTotInss , (nBaseTit * nBaseSED) )

		//Fecha arquivo temporario
		If cAglImPJ != "1" .and. lDelTrbIR .and. (UPPER(Alltrim(TCGetDb()))!="POSTGRES")
			If InTransact()
				StartJob( "DELTRBIR" , GetEnvServer() , .T. , SM0->M0_CODIGO, FWGETCODFILIAL ,.T.,ThreadID(),cArqTmp,TCGetDb())
			Else
				DELTRBIR(SM0->M0_CODIGO, FWGETCODFILIAL,.F.,0,cArqTmp,TCGetDb())
			Endif
		Endif
		dbSelectArea("SE5")

	#ELSE

//---------------------------------------------------------------------------------------------------------
        //CODEBASE - TO DO                       //aqui kco
//---------------------------------------------------------------------------------------------------------
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ A fun‡„o SomaAbat reabre o SE2 com outro nome pela ChkFile, pois ³
		//³ o filtro do SE2, desconsidera os abatimentos					 |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		SomaAbat("","","","P")

		dbSelectArea("SE5")
		//montagem da indregua
		//Se verifica base apenas na filial corrente e fornecedor corrente
		If cAglImPJ == "1" .or. (Eval(bSE5Compart)) //SE5 Compartilhado
			cQuery := "E5_FILIAL = '"+ xFilial("SE5") + "' .AND. "

			If cAglImPJ == "1" 				//Verificar apenas fornecedor corrente
				cQuery += "E5_CLIFOR = '"+ SA2->A2_COD +"' .AND. "
				cQuery += "E5_LOJA = '"+ SA2->A2_LOJA +"' .AND. "
			Else									//Verificar determinados fornecedores (raiz do CNPJ)
				cQuery += "( "
				For nLoop := 1 to Len(aCliFor)
					cQuery += "(E5_CLIFOR ='"  + aCliFor[nLoop,1]  + "' .AND. "
					cQuery += "E5_LOJA='"       + aCliFor[nLoop,2]  + "') .OR."
				Next
				//Retiro o ultimo OR
				cQuery := Left( cQuery, Len( cQuery ) - 4 )
				cQuery += ") .AND. "
			Endif

		ElseIf Len(aFilial) > 0  //Mais de uma filial SM0

			If Empty(xFilial("SA2"))
				cQuery := "("
				For nLoop := 1 to Len(aFilial)
					cQuery += "E5_FILIAL == '"+aFilial[nLoop]+"'.OR."
				Next
				//Retiro o ultimo .OR.
				cQuery := Left( cQuery, Len( cQuery ) - 4 )
				cQuery += ") .AND. "

				//Verificar determinados fornecedores (raiz do CNPJ)
				cQuery += "( "
				For nLoop := 1 to Len(aCliFor)
					cQuery += "(E5_CLIFOR ='"  + aCliFor[nLoop,2]  + "' .AND. "
					cQuery += "E5_LOJA='"       + aCliFor[nLoop,3]  + "') .OR."
				Next
				//Retiro o ultimo OR
				cQuery := Left( cQuery, Len( cQuery ) - 4 )
				cQuery += ") .AND. "
			Else
				cQuery := "("
				For nLoop := 1 to Len(aCliFor)
					cQuery += "(E5_FILIAL ='"  + aCliFor[nLoop,1]  + "'.AND."
					cQuery += " E5_CLIFOR ='" + aCliFor[nLoop,2]  + "'.AND."
					cQuery += " E5_LOJA='"     + aCliFor[nLoop,3]  + "').OR."
				Next
				//Retiro o ultimo OR
				cQuery := Left( cQuery, Len( cQuery ) - 4 )
				cQuery += ").AND."
			Endif
		Endif

		// Para Pessoa fisica totaliza os titulos emitidos no mes
		If cTipo == "F"

			If cVenctoPF == "1"
				cQuery += "DTOS(E5_DATA) >= '" + Dtos(FirstDay(dBaixa)) + "' .AND."
				cQuery += "DTOS(E5_DATA) <= '" + Dtos(LastDay (dBaixa)) + "' .AND."
			ElseIf cVenctoPF == "2"
				cQuery += "DTOS(E5_DTDISPO) >= '" + Dtos(FirstDay(dDebito)) + "' .AND."
				cQuery += "DTOS(E5_DTDISPO) <= '" + Dtos(LastDay (dDebito)) + "' .AND."
				lVencto := .T.
			Else // cVenctoPF == "3"
				cQuery += "DTOS(E5_DTDIGIT) >= '" + Dtos(FirstDay(dDataBase)) + "' .AND."
				cQuery += "DTOS(E5_DTDIGIT) <= '" + Dtos(LastDay (dDataBase)) + "' .AND."
			Endif
		Else
			// Para Pessoa juridica totaliza os titulos emitidos no dia
			If cVenctoPJ == "1"
				cQuery += "DTOS(E5_DATA) == '" + Dtos(dBaixa) + "' .AND."
			ElseIf cVenctoPJ == "2"
				cQuery += "DTOS(E5_DTDISPO) == '" + Dtos(dDebito) + "' .AND."
				lVencto := .T.
			Else //cVenctoPJ == "3"
				cQuery += "DTOS(E5_DTDIGIT) == '" + Dtos(dDataBase) + "' .AND."
			Endif
		Endif

		cQuery += "E5_SITUACA <> 'C' .AND. "
		cQuery += "E5_SITUACA <> 'E' .AND. "
		cQuery += "E5_SITUACA <> 'X' .AND. "
		cQuery += "!(E5_TIPO $ '" + MVABATIM +"#"+MV_CPNEG+"#"+MVPROVIS+"#"+MVPAGANT+ "')"


		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ A fun‡„o SomaAbat reabre o SE2 com outro nome pela ChkFile, pois ³
		//³ o filtro do SE2, desconsidera os abatimentos							|
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Select("__SE5") == 0
			ChkFile("SE5",.F.,"__SE5")
		EndIf

		dbSelectArea("__SE5")
		dbSetOrder(7)  //E5_FILIAL+E5_PREFIXO+E5_NUM+E5_PARCELA+E5_TIPO+E5_CFIFOR+E5_LOJA+E5_SEQ
		cIndexSE5 := __SE5->(IndexKey())
		cArqTrab	 := CriaTrab(,.f.)
		IndRegua("__SE5",cArqTrab,cIndexSE5,, cQuery ,STR0008)	//"Selecionando Registros..."
		nIndexSE5 :=RetIndex("SE5","__SE5")
		dbSetIndex(cArqTrab+OrdBagExt())
		dbSetorder(nIndexSe5+1)
		dbGoTop()

		cKeySE5		:= ""
		cKeySE2		:= ""
		cKeySE2Old	:= ""
		nTotBaseBx	:= 0
		nBaseOutTit	:= 0
		nTotInss	:= 0
		nTotRtIr	:= 0
		nBaseBxDia	:= 0
		nBaseBxAnt	:= 0


		While !(__SE5->(Eof()))

			cKeySE5 := __SE5->(E5_FILIAL+E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA)
			cKeySE2 := __SE5->(E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA)

			//Desconsidero baixas estornadas
			If TemBxCanc(E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA+E5_SEQ)
				dbskip()
				Loop
			EndIf

			//Obtenho a base do titulo atual
			If !( cKeySE5 == __SE5->E5_FILIAL + SE2->(E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA) )
				//Base de imposto com retencao (base utilizada do titulo em baixa)
				nBaseOutTit += __SE5->E5_BASEIRF
			Else
   				nBaseBxDia += __SE5->E5_BASEIRF
   				//Se for baixa da geração de IR no borderô, zero a base do título para não ocorrer recalculo do imposto - IR já gerado
   				If AllTrim(__SE5->E5_MOTBX) == "IRF"
   					nBaseTit := 0
   				EndIf
			Endif

			//Somo o INSS para reducao da base de IR (se Pessoa Fisica)
			If cTipo == "F"
				__SE2->(DBSetOrder(1))
				//Posiciono no SE2 para buscar o INSS
				If __SE2->( MsSeek(xFilial("SE2")+cKeySe2) )
					//Se o titulo eh diferente do anteriormente processado
					//Somo o INSS. Faz-se isso para nao somar o INSS mais de uma vez
					//em caso de baixas parciais
					If cKeySE2Old != cKeySE2
						nTotInss	+= __SE2->E2_INSS
						cKeySE2Old  := cKeySe2
					Endif
				Endif
			Endif

			//Componho o valor dos impostos ja retidos anteriormente
			If lVRetIrf
				If __SE5->E5_PRETIRF $ " /4"
					//Total de IR retido
					nTotRtIr	+= __SE5->E5_VRETIRF
					aDadosIr[1] += __SE5->E5_VRETIRF

				ElseIf __SE5->E5_PRETIRF == "1"
					aadd(aRecnoSE5, __SE5->(RECNO()))
				Endif
			Endif

			__SE5->(dbSkip())
	  	Enddo

		DbSelectArea("__SE5")
		RetIndex("SE5","__SE5")
		DBClearFilter()
		fErase(cIndexSE5+OrdBagExt())
		cIndexSE5 := ""
		nIndexSE5 := ""
		__SE5->(DbSetOrder(1))
		__SE5->(DbGoTop())

		//fim tratamento das baixas
		//------------------------------------------------------------------------------------------

		//------------------------------------------------------------------------------------------
		//Tratamento para titulos em bordero

		// Para Pessoa fisica totaliza os titulos emitidos no mes
		If cTipo == "F"
			If cVenctoPF == "1"
				dDataInic := FirstDay(dBaixa)
				dDataFina := LastDay(dBaixa)
			ElseIf cVenctoPF == "2"
				dDataInic := FirstDay(dDebito)
				dDataFina := LastDay(dDebito)
				dbSetOrder(3)  //Filial+Dt.Vencimento Real+NomeForn
				lVencto := .T.
			Else // cVenctoPF == "3"
				dDataInic := FirstDay(dDatabase)
				dDataFina := LastDay(dDatabase)
			Endif
		Else
			// Para Pessoa juridica totaliza os titulos emitidos no dia
			If cVenctoPJ == "1"
				dDataInic := dBaixa
				dDataFina := dBaixa
			ElseIf cVenctoPJ == "2"
				dDataInic := dDebito
				dDataFina := dDebito
			Else // cVenctoPF == "3"
				dDataInic := dDatabase
				dDataFina := dDatabase
			Endif
		Endif

		//montagem da indregua
		//Se verifica base apenas na filial corrente e fornecedor corrente
		If cAglImPJ == "1" .or. Eval(bSE2Compart)
			cQuery := "E2_FILIAL = '"+ xFilial("SE2") + "' .AND. "

			If cAglImPJ == "1" 				//Verificar apenas fornecedor corrente
				cQuery += "E2_FORNECE = '"+ SA2->A2_COD +"' .AND. "
				cQuery += "E2_LOJA = '"+ SA2->A2_LOJA +"' .AND. "
			Else									//Verificar determinados fornecedores (raiz do CNPJ)
				cQuery += "( "
				For nLoop := 1 to Len(aCliFor)
					cQuery += "(E2_FORNECE ='"  + aCliFor[nLoop,1]  + "' .AND. "
					cQuery += "E2_LOJA='"       + aCliFor[nLoop,2]  + "') .OR."
				Next
				//Retiro o ultimo OR
				cQuery := Left( cQuery, Len( cQuery ) - 4 )
				cQuery += ") .AND. "
			Endif

		ElseIf Len(aFilial) > 0  //Mais de uma filial SM0

			If Eval(bSE2Compart)
				cQuery := "("
				For nLoop := 1 to Len(aFilial)
					cQuery += "E2_FILIAL == '"+aFilial[nLoop]+"'.OR."
				Next
				//Retiro o ultimo .OR.
				cQuery := Left( cQuery, Len( cQuery ) - 4 )
				cQuery += ") .AND. "

				//Verificar determinados fornecedores (raiz do CNPJ)
				cQuery += "( "
				For nLoop := 1 to Len(aCliFor)
					cQuery += "(E2_FORNECE ='"  + aCliFor[nLoop,2]  + "' .AND. "
					cQuery += "E2_LOJA='"       + aCliFor[nLoop,3]  + "') .OR."
				Next
				//Retiro o ultimo OR
				cQuery := Left( cQuery, Len( cQuery ) - 4 )
				cQuery += ") .AND. "
			Else
				cQuery := "("
				For nLoop := 1 to Len(aCliFor)
					cQuery += "(E2_FILIAL ='"  + aCliFor[nLoop,1]  + "'.AND."
					cQuery += " E2_FORNECE ='" + aCliFor[nLoop,2]  + "'.AND."
					cQuery += " E2_LOJA='"     + aCliFor[nLoop,3]  + "').OR."
				Next
				//Retiro o ultimo OR
				cQuery := Left( cQuery, Len( cQuery ) - 4 )
				cQuery += ").AND."
			Endif
		Endif

		If cTipo == "F"

			If cVenctoPF == "1"
				cQuery += "DTOS(E2_EMISSAO) >= '" + Dtos(FirstDay(dBaixa)) + "' .AND."
				cQuery += "DTOS(E2_EMISSAO) <= '" + Dtos(LastDay (dBaixa)) + "' .AND."
			ElseIf cVenctoPF == "2"
				cQuery += "DTOS(E2_VENCREA) >= '" + Dtos(FirstDay(dDebito)) + "' .AND."
				cQuery += "DTOS(E2_VENCREA) <= '" + Dtos(LastDay (dDebito)) + "' .AND."
				lVencto := .T.
			Else // cVenctoPF == "3"
				cQuery += "DTOS(E2_EMIS1) >= '" + Dtos(FirstDay(dDataBase)) + "' .AND."
				cQuery += "DTOS(E2_EMIS1) <= '" + Dtos(LastDay (dDataBase)) + "' .AND."
			Endif
		Else
			// Para Pessoa juridica totaliza os titulos emitidos no dia
			If cVenctoPJ == "1"
				cQuery += "DTOS(E2_EMISSAO) == '" + Dtos(dBaixa) + "' .AND."
			ElseIf cVenctoPJ == "2"
				cQuery += "DTOS(E2_VENCREA) == '" + Dtos(dDebito) + "' .AND."
				lVencto := .T.
			Else //cVenctoPJ == "3"
				cQuery += "DTOS(E2_EMIS1) == '" + Dtos(dDataBase) + "' .AND."
			Endif
		Endif

		cQuery += " E2_NUMBOR <> '" + Space(TamSX3("E2_NUMBOR")[1]) + "' .AND. "
		If Type("cNumBor") <> "U" .And. FunName() == "FINA080"
			cQuery += " E2_NUMBOR <> '"+cNumBor+"' .AND. "
		EndIf
		cQuery += " ( (DTOS(E2_DTBORDE) >= '" + DTOS( dDataInic ) + "' .AND. DTOS(E2_DTBORDE) <= '"	+ DTOS( dDataFina ) + "') "
		cQuery += " .OR. (DTOS(E2_BAIXA) >= '" + DTOS( dDataInic ) + "' .AND. DTOS(E2_BAIXA) <= '"	+ DTOS( dDataFina ) + "') ) .AND. "
		cQuery += " E2_BASEIRF > 0 .AND. "
		cQuery += " E2_PRETIRF <> '6' .AND. "
		cQuery += " E2_DESDOBR <> 'S' .AND. "

		cQuery += "!(E2_TIPO $ '" + MVABATIM +"#"+MV_CPNEG+"#"+MVPROVIS+"#"+MVPAGANT+ "')"

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ A fun‡„o SomaAbat reabre o SE2 com outro nome pela ChkFile, pois ³
		//³ o filtro do SE2, desconsidera os abatimentos					 |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		SomaAbat("","","","P")

		dbSelectArea("__SE2")
		dbSetOrder(1)  //E2_FILIAL+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA
		cIndexSE2 := __SE2->(IndexKey())
		cArqTrab	 := CriaTrab(,.f.)
		IndRegua("__SE2",cArqTrab,cIndexSE2,, cQuery ,STR0008)		//"Selecionando Registros..." 
		nIndexSE2 :=RetIndex("SE2","__SE2")
		dbSetIndex(cArqTrab+OrdBagExt())
		dbSetorder(nIndexSe2+1)
		dbGoTop()

		cKeySE5		:= ""

		While !(__SE2->(Eof()))

			cKeySE5 := __SE2->(E2_FILIAL+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA)
			SED->(MsSeek(xFilial("SED")+__SE2->E2_NATUREZ))

			If !(__SE2->E2_TIPO $ MVABATIM+"/"+MV_CPNEG+"/"+MVPAGANT+"/"+MVPROVIS) .And. SED->ED_CALCIRF=="S"
				//Obtenho a base do titulo atual
				If !( cKeySE5 == SE2->(E2_FILIAL+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA) )
					//Base de imposto com retencao (base utilizada do titulo em baixa)
					nBaseOutTit += __SE2->E2_BASEIRF
				Endif

				//Somo o INSS para reducao da base de IR (se Pessoa Fisica)
				If cTipo == "F"
					nTotInss	+= __SE2->E2_INSS
				Endif

				//Componho o valor dos impostos ja retidos anteriormente
				If lVRetIrf
					If __SE2->E2_PRETIRF $ " /4"
						//Total de IR retido
						nTotRtIr	+= __SE2->E2_VRETIRF
						aDadosIr[1] += __SE2->E2_VRETIRF

					ElseIf __SE2->E2_PRETIRF == "1" .and. ;
							!( cKeySE5 == SE2->(E2_FILIAL+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA) )
						aadd(aRecnoSE2, __SE2->(RECNO()))
					Endif
				Endif
            Endif
			__SE2->(dbSkip())
	  	Enddo

		DbSelectArea("__SE2")
		RetIndex("SE2","__SE2")
		DBClearFilter()
		fErase(cIndexSE2+OrdBagExt())
		cIndexSE2 := ""
		nIndexSE2 := ""
		__SE2->(DbSetOrder(1))
		__SE2->(DbGoTop())

		dbSelectArea("SE2")
		dbSetOrder(1)

		//------------------------------------------------------------------------------------------
		//Tratamento para titulos de adiantamento

		// Para Pessoa fisica totaliza os titulos emitidos no mes
		If cTipo == "F"
			If cVenctoPF == "1"
				dDataInic := FirstDay(dBaixa)
				dDataFina := LastDay(dBaixa)
			ElseIf cVenctoPF == "2"
				dDataInic := FirstDay(dDebito)
				dDataFina := LastDay(dDebito)
				dbSetOrder(3)  //Filial+Dt.Vencimento Real+NomeForn
				lVencto := .T.
			Else // cVenctoPF == "3"
				dDataInic := FirstDay(dDatabase)
				dDataFina := LastDay(dDatabase)
			Endif
		Endif

		//montagem da indregua
		//Se verifica base apenas na filial corrente e fornecedor corrente
		If cAglImPJ == "1" .or. Eval(bSE2Compart)
			cQuery := "E2_FILIAL = '"+ xFilial("SE2") + "' .AND. "

			If cAglImPJ == "1" 				//Verificar apenas fornecedor corrente
				cQuery += "E2_FORNECE = '"+ SA2->A2_COD +"' .AND. "
				cQuery += "E2_LOJA = '"+ SA2->A2_LOJA +"' .AND. "
			Else									//Verificar determinados fornecedores (raiz do CNPJ)
				cQuery += "( "
				For nLoop := 1 to Len(aCliFor)
					cQuery += "(E2_FORNECE ='"  + aCliFor[nLoop,1]  + "' .AND. "
					cQuery += "E2_LOJA='"       + aCliFor[nLoop,2]  + "') .OR."
				Next
				//Retiro o ultimo OR
				cQuery := Left( cQuery, Len( cQuery ) - 4 )
				cQuery += ") .AND. "
			Endif

		ElseIf Len(aFilial) > 0  //Mais de uma filial SM0

			If Eval(bSE2Compart)
				cQuery := "("
				For nLoop := 1 to Len(aFilial)
					cQuery += "E2_FILIAL == '"+aFilial[nLoop]+"'.OR."
				Next
				//Retiro o ultimo .OR.
				cQuery := Left( cQuery, Len( cQuery ) - 4 )
				cQuery += ") .AND. "

				//Verificar determinados fornecedores (raiz do CNPJ)
				cQuery += "( "
				For nLoop := 1 to Len(aCliFor)
					cQuery += "(E2_FORNECE ='"  + aCliFor[nLoop,2]  + "' .AND. "
					cQuery += "E2_LOJA='"       + aCliFor[nLoop,3]  + "') .OR."
				Next
				//Retiro o ultimo OR
				cQuery := Left( cQuery, Len( cQuery ) - 4 )
				cQuery += ") .AND. "
			Else
				cQuery := "("
				For nLoop := 1 to Len(aCliFor)
					cQuery += "(E2_FILIAL ='"  + aCliFor[nLoop,1]  + "'.AND."
					cQuery += " E2_FORNECE ='" + aCliFor[nLoop,2]  + "'.AND."
					cQuery += " E2_LOJA='"     + aCliFor[nLoop,3]  + "').OR."
				Next
				//Retiro o ultimo OR
				cQuery := Left( cQuery, Len( cQuery ) - 4 )
				cQuery += ").AND."
			Endif
		Endif

		If cTipo == "F"
			If cVenctoPF == "1"
				cQuery += "DTOS(E2_EMISSAO) >= '" + Dtos(FirstDay(dBaixa)) + "' .AND."
				cQuery += "DTOS(E2_EMISSAO) <= '" + Dtos(LastDay (dBaixa)) + "' .AND."
			ElseIf cVenctoPF == "2"
				cQuery += "DTOS(E2_VENCREA) >= '" + Dtos(FirstDay(dDebito)) + "' .AND."
				cQuery += "DTOS(E2_VENCREA) <= '" + Dtos(LastDay (dDebito)) + "' .AND."
				lVencto := .T.
			Else // cVenctoPF == "3"
				cQuery += "DTOS(E2_EMIS1) >= '" + Dtos(FirstDay(dDataBase)) + "' .AND."
				cQuery += "DTOS(E2_EMIS1) <= '" + Dtos(LastDay (dDataBase)) + "' .AND."
			Endif
		Endif

		cQuery += " E2_TIPO $ '" + MVPAGANT + "' .AND. "
		cQuery += "!(E2_TIPO $ '" + MVABATIM +"#"+MV_CPNEG+"#"+MVPROVIS+"#"+MVTAXA+"#"+MVTXA+ "')"

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ A fun‡„o SomaAbat reabre o SE2 com outro nome pela ChkFile, pois ³
		//³ o filtro do SE2, desconsidera os abatimentos					 |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		SomaAbat("","","","P")

		dbSelectArea("__SE2")
		dbSetOrder(1)  //E2_FILIAL+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA
		cIndexSE2 := __SE2->(IndexKey())
		cArqTrab	 := CriaTrab(,.f.)
		IndRegua("__SE2",cArqTrab,cIndexSE2,, cQuery ,STR0008)		//"Selecionando Registros..."
		nIndexSE2 :=RetIndex("SE2","__SE2")
		dbSetIndex(cArqTrab+OrdBagExt())
		dbSetorder(nIndexSe2+1)
		dbGoTop()

		cKeySE5		:= ""

	    aAreaSE5 := SE5->(GetArea())

		While !(__SE2->(Eof()))

			If cTipo = "F"
				If lVRetIrf
					nTotRtIr	+= __SE2->E2_VRETIRF
					aDadosIr[1] += __SE2->E2_VRETIRF
				EndIf
			Else
				cKeySE5 := __SE2->(E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA)

				dbSelectArea("SE5")
				SE5->(dbSetOrder(7))

				If SE5->(dbSeek(cKeySE5))

	            	While !SE5->(Eof()) .And. SE5->(E5_FILIAL+E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA) == cKeySE5
		            	If SE5->E5_MOTBX == "CMP" .And. SE5->E5_RECPAG == "P" .And. SE5->E5_SITUACA <> "C" .And.;
		            	   SE5->E5_DOCUMEN == PadR(SE2->(E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA),TamSx3("E5_DOCUMEN")[1])

							If lVRetIrf
								nProp := SE5->E5_VALOR/SE2->E2_BASEIRF

								nTotRtIr	+= __SE2->E2_VRETIRF * nProp
								aDadosIr[1] += __SE2->E2_VRETIRF * nProp
							EndIf
							Exit
						EndIf
						SE5->(dbSkip())
					EndDo
				EndIf

				//Controle para retenção parcial com compensação.
				If nBaseTit > 0 .And. !lBxMnl
					lPropComp := .T.
				EndIf

			EndIf

			__SE2->(dbSkip())
	  	Enddo

	  	RestArea(aAreaSE5)

		DbSelectArea("__SE2")
		RetIndex("SE2","__SE2")
		DBClearFilter()
		fErase(cIndexSE2+OrdBagExt())
		cIndexSE2 := ""
		nIndexSE2 := ""
		__SE2->(DbSetOrder(1))
		__SE2->(DbGoTop())

		dbSelectArea("SE2")
		dbSetOrder(1)

		//Encontro a base do titulo atual caso nao seja passada
		If nBaseTit == 0 .and. STR(SE2->E2_SALDO,17,2) == STR(SE2->E2_VALOR,17,2)
			If SE2->E2_BASEIRF > 0
				nBaseTit := SE2->E2_BASEIRF
			Else
				If 'NOTFAT' $ SE2->E2_FATURA
					nValOutImp := f080OutImp(SE2->E2_VALOR)
				Else
					nValOutImp := SE2->E2_INSS

					If !lCalcIssBx
						nValOutImp += SE2->E2_ISS
					EndIf
				Endif

				nBaseTit := SE2->E2_VALOR + nValOutImp
			Endif
		Else
			//Apuro base restante do titulo atualmente em baixa
			//Titulo ja possui baixas parciais mas podem nao estarem no periodo de apuracao
			nBaseBxAnt := 0
			nBaseCpAnt := 0
			aAreaAtu := GetArea()
			DBSELECTAREA("SE5")
			SE5->(DBSETORDER(7))
			IF SE5->(MSSeek(xFilial("SE5")+SE2->(E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA)))
				cKeySE5 := SE5->(E5_FILIAL+E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_FORNECE+E5_LOJA)
				While !(SE5->(EOF())) .AND. cKeySE5 == SE5->(E5_FILIAL+E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_FORNECE+E5_LOJA)
					//validar se a data dessa base nao e do mesmo dia da baixa atual
					//pois as do mesmo dia foram selecionadas na query acima.
					If !FVeDatIr(cTipo,cVenctoPJ,cVenctoPF,dBaixa,dDebito)
						If SE5->E5_MOTBX == "CMP" // Compensação
							nRecAtu := SE5->(Recno())
							If SE5->(DbSeek(xFilial("SE5")+E5_DOCUMEN)) //Busco pela Inclusão do PA que fez parte da compensação
								nBaseCpAnt += xMoeda(SE5->E5_BASEIRF,1,SE2->E2_MOEDA,SE2->E2_EMISSAO,3,,SE5->E5_TXMOEDA)
							EndIf
							SE5->(DbGoTo(nRecAtu))
						Else
           					nBaseBxAnt += xMoeda(SE5->E5_BASEIRF,1,SE2->E2_MOEDA,SE2->E2_EMISSAO,3,,SE5->E5_TXMOEDA)
           				EndIf
					Endif
					SE5->(dbSkip())
   				Enddo
			Endif
			RestArea(aAreaAtu)
			//Base do titulo em baixa (base total - base ja utilizada)
			If nBaseTit == 0
				nBaseTit := SE2->E2_BASEIRF - (nBaseBxAnt + nBaseBxDia)
			Endif
		Endif

		//Base de calculo do periodo
		//Base de baixas do titulo + Base da baixa Atual + Base de baixa de outros titulos
		nTotTit := nBaseBxDia + nBaseTit + nBaseOutTit
		aDadosIr[2] := aClone(aRecnoSE5)
		aDadosIr[3] := aClone(aRecnoSE2)

		//Com o controle de retenção de IRRF, nao necessito somar titulo a titulo
		//Apenas calcular o IRRF do titulo presente
		//nBaseIrrf > 0 -> Base pre definida pelo SIGAPLS
		If lBaseDif .and. SED->ED_BASEIRF > 0 .And. lBpParc
			nBaseSED := SED->ED_BASEIRF/100
		Endif
		If lBaseCar .and. SED->ED_BASEIRC > 0 .And. lBpParc
			nBaseSED := SED->ED_BASEIRC/100
		Endif

		nBaseIrrf := IIF(lDedINS, (nTotTit * nBaseSED) - nTotInss , (nTotTit * nBaseSED) )

		//Fecha arquivo temporario
		If Type("cArqImp")<> 'U' .and. ValType(cArqTmp) == "C" .and. !Empty(cArqTmp) .And. Select(cArqTmp) > 0
			(cArqTmp)->(dbCloseArea())
		Endif

	#ENDIF

Else

	nTotTit := nBaseIrrf
	nTotInss  := SE2->E2_INSS

	If lBaseDif .and. SED->ED_BASEIRF > 0 .And. lBpParc
		nBaseSED := SED->ED_BASEIRF / 100
	Elseif lBaseCar .and. SED->ED_BASEIRC > 0 .And. lBpParc
		nBaseSED := SED->ED_BASEIRC/100
	Endif
	nBaseIrrf := IIF(lDedINS, (nTotTit * nBaseSED) - nTotInss , (nTotTit * nBaseSED) )

	//Reestruturacao SE5
	nIrfBaseC := nBaseIrrf

EndIf

//Abato os dependentes dos Fornecedores Pessoa Fisica
If lNumDep .and. cTipo == "F"
	If AllTrim(SE2->E2_ORIGEM) != "FINA050" .And. nTotTit < SE2->E2_VALOR   
		nBaseIrrf := nBaseIrrf
	Else   
		nBaseIrrf -= (nBaseDep * SA2->A2_NUMDEP)
	EndIf
Endif

//Ponto de entrada para manipulacao da base de calculo.
//Deve ser utilizado para tratamento de reducao da base por numero de dependentes
//Retornar Base de Calculo
IF ExistBlock("F50CIRFF")
	nBaseIrrf := ExecBlock("F50CIRFF",.f.,.f.,nBaseIrrf)
Endif

//Calculo o IRRF devido no periodo (dia ou mes)
If cTipo == "F"
	nValor	:= Round(NoRound(fa050TabIR(nBaseIrrf),3),2)
	nVCalIRF :=  nValor 
	nBCalIRF := nBaseIrrf
Else
	If ! GetNewPar("MV_RNDIRF",.F.)
		nValor 	:= NoRound(nTotCalcIr,2)
	Else
		nValor 	:= Round(nTotCalcIr,2)
	Endif
Endif

//Diminuo do valor calculado, o IRRF já retido
If cAcmIrrf <> "2" //Não acumular os valores do IRRF
	nValor -= Iif(lPropComp,0,nTotRtIr)
Endif

//Controle de retencao anterior no mesmo periodo
lIrfRetAnt := IIF(nTotRtIr > GetMv("MV_VLRETIR"), .T., .F.)

//Variaveis para controle de retencao antes da verificacao de valor minimo de retencao (PRIVATE)
nVlRetIrf := nValor
nBaseIrpf := xMoeda((((nBaseTit-nBaseCpAnt) *100) /(nBaseSED)) /100,SE2->E2_MOEDA,1,dBaixa,3,nTxmoeda)    // regra de 3

If lBxMnl  .and. cTipo == "J"
	If lAltValor .and. !lJurMulDes
		nBaseIrpf := nBaseIrpf+nDescont+nTotAbat-nJuros-nMulta-nAcresc+nDecresc
	Elseif lJurMulDes
		nBaseIrpf := nBaseIrpf-nDescont-nTotAbat+nJuros+nMulta+nAcresc-nDecresc
	Endif
Endif

//Reestruturacao SE5
nIrfBaseR := nBaseIrpf

// Verifica se o fornecedor trata o valor minimo de retencao.- FINANCEIRO
If (lAplMinIR .And. (nValor <= GetMv("MV_VLRETIR") .and. !lIrfRetAnt)) .OR. nValor < 0
	nValor := 0
Endif

aRetIrf := aClone(aDadosIr)

If aRetIrf[1] == 0
	aRetIrf[1] := nValor
EndIf

Restarea(aAreaSA2)
RestArea(aArea)

Return (nValor)


//-----------------------------------------------------------------------------------------------------
/*/{Protheus.doc} FAFIL10925

Considera filiais para calculo do PCC (FINA080/FINA241).
Arquivo anterior: FINXFUN.PRX

@Author	Jose Gavetti
@since	11/04/2013
/*/
//-----------------------------------------------------------------------------------------------------
Function FAFIL10925()

Local aFilial := {}
Local aRegSM0 := SM0->(GetArea())
Local cEmpAtu := SM0->M0_CODIGO

dbselectArea ("SM0")
DbSetOrder(1)


While !Eof() .and. SM0->M0_CODIGO == cEmpAtu
    AADD(aFilial,SM0->M0_CODFIL)
	dbSkip()
Enddo

SM0->(RestArea(aRegSM0))

Return (aFilial)


//-----------------------------------------------------------------------------------------------------
/*/{Protheus.doc} CRIATRBIR

Criação do TRB para cálculo do IRRF (ligada a FLOJASIRRF).
Arquivo anterior: FINXFUN.PRX

Parametros
ExpC1 := Empresa SM0
ExpC2 := Filial SM0
ExpL1 := Define entrada em modo Job
ExpN1 := ID da Thread Atual
ExpA1 := Array dos campos do TRB
ExpA2 := Array Com Codigos para alimentar TRB
ExpC3 := Nome do Arquivo Temporario a ser criado

@Author	Mauricio Pequim Jr.
@since	21/10/2008
/*/
//-----------------------------------------------------------------------------------------------------
Function CRIATRBIR(cEmp,cFil,lRpc,nTread,aCampos,aCliFor,cArqTmp)
LOCAL nX := 0

If lRPC
	RpcSetType(3)
	RpcSetEnv(cEmp,cFil,,"FIN",,, {"SED"}, /*lShowFinal*/, /*lAbend*/, .F. /*lOpenSX*/, /*lConnect*/)
	TCSetDummy(.t.)         // Seta TopCOnnect em Modo Dummy (Abrir + Rapido)
Endif
MsCreate(cArqTMP,aCampos,"TOPCONN")
Sleep(1000)
dbUseArea(.T.,"TOPCONN",cArqTMP,cArqTMP,.F.,.F.)
DbSelectArea(cArqTMP)
IndRegua(cArqTMP,cARQTMP,"CODIGO+LOJA")
For nX:= 1 To Len(aCliFor)
	TcSqlExec('INSERT INTO '+cArqTmp+" (FILIALX,CODIGO,LOJA,R_E_C_N_O_) VALUES ('"+aCliFor[nX,1]+"','"+aCliFor[nX,2]+"','"+aCliFor[nX,3]+"',"+Alltrim(Str(nX))+")")
Next
DBCOMMIT()

Return


//-----------------------------------------------------------------------------------------------------
/*/{Protheus.doc} FIRPJBXCR

Define se a retenção do IR do contas a receber será na baixa quando o cliente for PJ empresas mistas ou 
publicas.
Arquivo anterior: FINXFUN.PRX

@Author	Pâmela Bernardo
@since	28/02/2012
/*/
//-----------------------------------------------------------------------------------------------------
Function FIrPjBxCr()

//Controla o IRPJ na baixa
Local lIrPjBxCr :=	.F.
Local lFina440 := Funname() = "FINA440"

DEFAULT lA1_ENTID	:= cPaisLoc == "BRA"
DEFAULT lA1_IRBAX	:= cPaisLoc == "BRA"
DEFAULT lA1_PESSOA	:= .T.
DEFAULT lE1_SABTIRF	:= .T.
DEFAULT lE1_VRETIRF := .T.
DEFAULT lE1_BASEIRF := .T.
DEFAULT lE5_PRETIRF := .T.
DEFAULT lE5_VRETIRF := .T.
DEFAULT lE5_BASEIRF := .T.

If (FwIsInCallStack("FINA070") .OR. FwIsInCallStack("FINA330") .Or. lFina440) 
	dbSelectArea("SA1")
	SA1->(MsSeek(xFilial("SA1")+SE1->E1_CLIENTE+SE1->E1_LOJA))
EndIf

lIrPjBxCr := IIF( lA1_ENTID  , !(SA1->A1_ENTID $ "00|02|10"),.F.) .And. ;
			 IIF( lA1_IRBAX  , SA1->A1_IRBAX== "1",.F. )	.And. ;
			 IIF( lA1_PESSOA , SA1->A1_PESSOA== "J",.F.) .And. ;
			 lE1_SABTIRF .And. ;
			 lE1_VRETIRF .And. ;
			 lE1_BASEIRF .And. ;
			 lE5_PRETIRF .And. ;
			 lE5_VRETIRF .And. ;
			 lE5_BASEIRF

Return lIrPjBxCr


//-----------------------------------------------------------------------------------------------------
/*/{Protheus.doc} FRARTIMP

Define se ha retenção dos Impostos PCC/IRPJ no RA .
Arquivo anterior: FINXFUN.PRX

@Author	Andre Lago
@since	02/08/2012
/*/
//-----------------------------------------------------------------------------------------------------
Function FRaRtImp()

Local	lRet := .F.
Local 	nPos := 0


If ValType(aRaRtImp) == "A"
	nPos:= Ascan(aRaRtImp,{|x| x[2] == cEmpAnt+cfilant})
Endif

If nPos > 0
	lRet:= aRaRtImp[nPos][1]
Else
	lRet:= 	(SuperGetMv("MV_RARTIMP",.T.,"2") == "1")	.And. ;
			(SuperGetMv("MV_BQ10925",.T.,"1") == "2")   .And. ; 
			(SuperGetMv("MV_BR10925",.T.,"2") == "1")
	Aadd(aRaRtImp,{ lRet, cEmpAnt+cfilant})
Endif


Return lRet


//-----------------------------------------------------------------------------------------------------
/*/{Protheus.doc} FINRTPRET

Efetua retorno dos valores E2_PRET.
Arquivo anterior: FINXFUN.PRX

@Author	Pâmela Bernardo
@since	18/06/2014
/*/
//-----------------------------------------------------------------------------------------------------
Function FinRtPret(cSeq)
Local cPret:=""
LOCAL cAlias := GetNextAlias()

#IFDEF TOP
	Local nSE5  		:= 0
	Local cQuery	  	:= ""
	Local aStruSE5	  	:= {}

#ENDIF

Default cSeq:= SE5->E5_SEQ

#IFDEF	TOP

If TcSrvType() != "AS/400"

			cQuery := "SELECT SE5.E5_FILIAL, SE5.E5_PREFIXO, SE5.E5_NUMERO, SE5.E5_PARCELA, "
			cQuery += "SE5.E5_TIPO, SE5.E5_CLIFOR, SE5.E5_LOJA, SE5.E5_SEQ,SE5.E5_MOTBX, "
			cQuery += "SE5.E5_VALOR, E5_VRETPIS, E5_VRETCOF, E5_VRETCSL, E5_VRETIRF, E5_PRETIRF, E5_PRETPIS, E5_PRETCOF, E5_PRETCSL"
			cQuery += "FROM "+RetSqlName("SE5") + " SE5"
			cQuery += "WHERE "
			cQuery += "SE5.E5_FILIAL = '"+xFilial("SE2")+"' AND "
			cQuery += "SE5.E5_PREFIXO ='" + SE2->E2_PREFIXO +"' AND "
			cQuery += "SE5.E5_NUMERO = '" + SE2->E2_NUM +"' AND "
			cQuery += "SE5.E5_PARCELA ='" + SE2->E2_PARCELA +"' AND "
			cQuery += "SE5.E5_TIPO = '" + SE2->E2_TIPO +"' AND "
			cQuery += "SE5.E5_CLIFOR = '" + SE2->E2_FORNECE +"' AND "
			cQuery += "SE5.E5_LOJA = '" + SE2->E2_LOJA +"' AND "
     		cQuery += "SE5.E5_MOTBX NOT IN ('FAT','IRF','PCC','LIQ','STP') AND "
			cQuery += "SE5.E5_RECPAG = 'P' AND "
			cQuery += "SE5.E5_TIPODOC <>'ES' AND "
			cQuery += "SE5.D_E_L_E_T_ = ' ' "
			cQuery += "ORDER BY "
			cQuery += "SE5.E5_FILIAL, SE5.E5_TIPODOC, SE5.E5_PREFIXO, SE5.E5_NUMERO, SE5.E5_PARCELA, "
			cQuery += "SE5.E5_TIPO, SE5.E5_DATA, SE5.E5_SEQ"

			cQuery := ChangeQuery(cQuery)

			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),(cAlias),.T.,.T.)

			aStruSE5:= SE5->(dbStruct())

			For nSE5 := 1 To Len(aStruSE5)
				If aStruSE5[nSE5][2] <> "C" .and.  FieldPos(aStruSE5[nSE5][1]) > 0
					TcSetField((cAlias),aStruSE5[nSE5][1],aStruSE5[nSE5][2],aStruSE5[nSE5][3],aStruSE5[nSE5][4])
				EndIf
			Next nSE5

			While (cAlias)->(!EOF())

	 			//Verifica se tem baixa cancelada
				If TemBxCanc((cAlias)->(E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA+E5_SEQ),.F.)
					(cAlias)->( dbskip())
					loop
				EndIf

				If (cAlias)->E5_SEQ <> CSeq
					If (cAlias)->E5_MOTBX =="CMP"
						cPret:="7"
					Else
						cPret:="3"
					Endif
	 				Exit
				Endif
				(cAlias)->(DbSkip())
			EndDo

		EndIf

#ENDIF

Return cPret


//-----------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PABRTCOMP

Funcao que a partir do titulo principal verifica as compensacoes e retorna o valor referente a baixa de
imposto de um PA Bruto (FINA080/FINA241/FINA290/FINA374)
Arquivo anterior: FINXFUN.PRX

@Author	Marcel Borges
@since	16/11/2007
/*/
//-----------------------------------------------------------------------------------------------------
Function PABrtComp(lGrava,lCancela)
LOCAL aArea      := GetArea()
LOCAL cTipodoc   := "CP"
LOCAL nValor     := 0
LOCAL aBaixas    := {}
LOCAL cPrefixo   := SE2->E2_PREFIXO
LOCAL cNum       := SE2->E2_NUM
LOCAL cParcela   := SE2->E2_PARCELA
LOCAL	cTipoTit   := SE2->E2_TIPO
LOCAL nX
LOCAL lPaBruto	  := GetNewPar("MV_PABRUTO","2") == "1"  //Indica se o PA tera o valor dos impostos descontados do seu valor

#IFDEF TOP
	LOCAL aStruSE5
	LOCAL cFornece   := SE2->E2_FORNECE
	LOCAL cLoja      := SE2->E2_LOJA
	LOCAL nSE5
#ENDIF

Default lGrava   := .F.
Default lCancela := .F.

If lPaBruto
	#IFDEF	TOP

		If TcSrvType() != "AS/400"

			cQuery := "SELECT SE5.E5_FILIAL, SE5.E5_TIPODOC, SE5.E5_PREFIXO, SE5.E5_NUMERO, SE5.E5_PARCELA, "
			cQuery += "SE5.E5_TIPO, SE5.E5_DATA, SE5.E5_CLIFOR, SE5.E5_LOJA, SE5.E5_SEQ, "
			cQuery += "SE5.E5_DOCUMEN, SE5.E5_SEQ, SE5.E5_VALOR, SE5.E5_PRETPIS, SE5.R_E_C_N_O_ E5_RECNO, "
			cQuery += "SE2.E2_VALOR "
			cQuery += ", SE5.E5_FORNADT, SE5.E5_LOJAADT, SE2.E2_FORNECE, SE2.E2_LOJA "
			cQuery += "FROM "+RetSqlName("SE5") + " SE5, "
			cQuery += RetSqlName("SE2") + " SE2 "
			cQuery += "WHERE "
			cQuery += "SE5.E5_FILIAL = '"+xFilial("SE5")+"' AND "
			cQuery += "SE2.E2_FILIAL = '"+xFilial("SE2")+"' AND "
			cQuery += "SE5.E5_PREFIXO = SE2.E2_PREFIXO AND "
			cQuery += "SE5.E5_NUMERO = SE2.E2_NUM AND "
			cQuery += "SE5.E5_PARCELA = SE2.E2_PARCELA AND "
			cQuery += "SE5.E5_TIPO = SE2.E2_TIPO AND "
			cQuery += "SE5.E5_CLIFOR = SE2.E2_FORNECE AND "
			cQuery += "SE5.E5_LOJA = SE2.E2_LOJA AND "
			cQuery += "SE5.E5_TIPODOC = '"+cTipoDoc+"' AND "
			cQuery += "SE5.E5_MOTBX = 'CMP' AND "
			cQuery += "SE5.E5_RECPAG = 'P' AND "
			cQuery += "SE5.E5_PREFIXO ='"+cPrefixo+"' AND "
			cQuery += "SE5.E5_NUMERO ='"+cNum+"' AND "
			cQuery += "SE5.E5_PARCELA ='"+cParcela+"' AND "
			cQuery += "SE5.E5_TIPO = '"+cTipoTit+"' AND "
			cQuery += "SE5.E5_CLIFOR = '"+cFornece+"' AND "
			cQuery += "SE5.E5_LOJA = '"+cLoja+"' AND "
			cQuery += "SE5.D_E_L_E_T_ = ' ' AND "
			cQuery += "SE2.D_E_L_E_T_ = ' ' "
			cQuery += "ORDER BY "
			cQuery += "SE5.E5_FILIAL, SE5.E5_TIPODOC, SE5.E5_PREFIXO, SE5.E5_NUMERO, SE5.E5_PARCELA, "
			cQuery += "SE5.E5_TIPO, SE5.E5_DATA, SE5.E5_SEQ"

			cQuery := ChangeQuery(cQuery)

			// Já existe uma work TRB qdo a rotina trabalha de forma integrada com o SIGAEIC
			// dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRB",.T.,.T.)

			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),"TRBTMP",.T.,.T.)

			aStruSE5:= SE5->(dbStruct())

			For nSE5 := 1 To Len(aStruSE5)
				If aStruSE5[nSE5][2] <> "C" .and.  FieldPos(aStruSE5[nSE5][1]) > 0
					TcSetField("TRBTMP",aStruSE5[nSE5][1],aStruSE5[nSE5][2],aStruSE5[nSE5][3],aStruSE5[nSE5][4])
				EndIf
			Next nSE5

			While TRBTMP->(!EOF())
				// Verifica o fornecedor do Adto. apenas se estiver posicionado do
				// titulo de PA ao fazer a exclusao.
				If cTipoTit $ MVPAGANT .And.;
					TRBTMP->(E5_FORNADT+E5_LOJAADT)	!= SE2->(E2_FORNECE+E2_LOJA) .And.;
					TRBTMP->(E5_CLIFOR+E5_LOJA) 		!= SE2->(E2_FORNECE+E2_LOJA)
					DbSkip()
					Loop
				Endif

				//Verifica se a data base do sistema eh menor que a data de compensacao dos titulos
				If DTOS(dDataBase) < DTOS(TRBTMP->E5_DATA)
					dbSkip()
  					Loop
	 			EndIf

				//Verifica se tem baixa cancelada
				If TemBxCanc(TRBTMP->(E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA+E5_SEQ),.T.)
					TRBTMP->( dbskip())
					loop
				EndIf

				//Verifica se e uma baixa de impostos de PA Bruto
				If TRBTMP->E5_PRETPIS == "5" .and. Empty(SE2->E2_TITADT) .and. !lCancela
					nValor += TRBTMP->E5_VALOR
					AADD(aBaixas, TRBTMP->E5_RECNO)
				Elseif TRBTMP->E5_PRETPIS == "6" .and. TRIM(SE2->E2_TITADT) == "1" .and. lCancela
					nValor := 0
					AADD(aBaixas, TRBTMP->E5_RECNO)
				EndIf

				TRBTMP->(DbSkip())
			EndDo
      Else
	#ENDIF
			dbSelectArea("SE5")
			dbSetOrder(2)
			dbSeek( xFilial("SE5")+cTipoDoc )
			While !Eof() .and. cFilial == SE5->E5_FILIAL .and. SE5->E5_TIPODOC == cTipoDoc

				If SE5->E5_MOTBX != "CMP" .or. E5_RECPAG != "P"
					dbSkip( )
					Loop
				Endif

				//Verifica se tem baixa cancelada
				If TemBxCanc(SE5->(E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA+E5_SEQ))
					SE5->( dbskip())
					loop
				EndIf

				//Verifica se a data base do sistema eh menor que a data de compensacao dos titulos
				If DTOS(dDataBase) < DTOS(SE5->E5_DATA)
					dbSkip()
  					Loop
	 			EndIf

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica Fornecedor se considerar Fornecedor Original   ³
				//³ na selecao de titulos 									³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If (mv_par02 == 1 .Or. !cTipoTit $ MVPAGANT) .and.  SE5->E5_CLIFOR != SE2->E2_FORNECE
					dbSkip( )
					Loop
				EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica loja caso considere loja na selecao de titulos	  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If ((mv_par01 == 1 .and. mv_par02 == 1) .Or. !cTipoTit $ MVPAGANT) .and.  SE5->E5_LOJA != SE2->E2_LOJA
					dbSkip( )
					Loop
				EndIf
				// Verifica o fornecedor do Adto. apenas se estiver posicionado do
				// titulo de PA ao fazer a exclusao.
				If cTipoTit $ MVPAGANT .And.;
					SE5->(E5_FORNADT+E5_LOJAADT)	!= SE2->(E2_FORNECE+E2_LOJA) .And.;
					SE5->(E5_CLIFOR+E5_LOJA) 		!= SE2->(E2_FORNECE+E2_LOJA)
					dbSkip( )
					Loop
				Endif

				If SE5->E5_PREFIXO # cPrefixo .Or. SE5->E5_NUMERO # cNum .Or. ;
					SE5->E5_PARCELA # cParcela .Or. SE5->E5_TIPO # cTipoTit
					dbSkip()
					Loop
				Endif

				//Verifica se e uma baixa de impostos de PA Bruto
				If SE5->E5_PRETPIS == '5' .and. SE5->E5_TIPODOC = 'CP'
					nValor += SE5->E5_VALOR
					AADD(aBaixas, SE5->(recno()))
				Elseif SE5->E5_PRETPIS == "6" .and. TRIM(SE2->E2_TITADT) == "1" .and. lCancela
					nValor := 0
					AADD(aBaixas, SE5->(recno()))
				EndIf

				dbSelectArea( "SE5" )
				dbSkip()
			Enddo
	#IFDEF TOP
		Endif
		If TcSrvType() != "AS/400"
			dbSelectArea( "TRBTMP")
			dbCloseArea()
		Endif
	#ENDIF

	If lGrava
		RecLock("SE2", .F. )
		SE2->E2_TITADT := "1"
		MsUnlock()
		For nX := 1 to Len(aBaixas) step 1
			SE5->(MsGoTo(aBaixas[nX]))
			RecLock("SE5", .F. )
			SE5->E5_PRETPIS := "6"
			SE5->E5_PRETCOF := "6"
			SE5->E5_PRETCSL := "6"
			MsUnlock()
		Next
	ElseIf lCancela
		RecLock("SE2", .F. )
		SE2->E2_TITADT := ""
		MsUnlock()
		For nX := 1 to Len(aBaixas) step 1
			SE5->(MsGoTo(aBaixas[nX]))
			RecLock("SE5", .F. )
			SE5->E5_PRETPIS := "5"
			SE5->E5_PRETCOF := "5"
			SE5->E5_PRETCSL := "5"
			MsUnlock()
		Next
	EndIf

EndIf

RestArea(aArea)

Return nValor


//-----------------------------------------------------------------------------------------------------
/*/{Protheus.doc} FGRVSFQIR

Grava relacionamento de retenção de impostos (tabela SFQ) para IRRF.
Arquivo anterior: FINXFUN.PRX

@Author	Mauricio Pequim Jr.
@since	29/08/2011
/*/
//-----------------------------------------------------------------------------------------------------
Function FGrvSFQIR(nIrrf,nBaseIrrf,aDadosIr,cSequencia,cCamposIR,cIdFk4)
Local nVlMinIR	:= GetMv("MV_VLRETIR",,0)
Local nSavRec	:= 0
Local cPrefOri  := SE2->E2_PREFIXO
Local cNumOri   := SE2->E2_NUM
Local cParcOri  := SE2->E2_PARCELA
Local cTipoOri  := SE2->E2_TIPO
Local cCfOri    := SE2->E2_FORNECE
Local cLojaOri  := SE2->E2_LOJA
Local aRecnos	:= {}
Local nLoop		:= 0
Local lAplVlMin := .F.
Local lTitInBord := ( IsInCallStack("FINA241") .OR. IsInCallStack("FINA590") )
Local aAreaSE2 	:= SE2->(GetArea())
Local aAreaSA2	:= SA2->(GetArea())
Local cTipo		:= "J"
Local cAlias	:= If(SE2->E2_TIPO $ MVPAGANT, "FK5","FK2")  
Local cModel	:= If(SE2->E2_TIPO $ MVPAGANT, "FINM030","FINM020")  
Local cCampos	:= ""   
Local oModelIR  := NIL	//FWLoadModel(cModel) //Model de baixas a pagar
Local oSubFKAA 
Local oSubFK3A
Local lTitInBx   := IsIncallStack("FINA080")
Local lEmpPub	:= .F. 
Local nVlMPub	:= SuperGetMv("MV_VLMPUB" ,.T.,10)
Local lEmpGImp := .F.
Local lAplMinP := .F.

DEFAULT nIrrf := 0
DEFAULT nBaseIrrf := 0
DEFAULT aDadosIr := {0,{},{}}
DEFAULT cSequencia := "00"
DEFAULT cCamposIR := ""   
DEFAULT cIdFk4	:= ""		

If type("nPis") <> "N"
  nPis := SE2->E2_PIS
EndIf

If type("nCoFins") <> "N"
  nCoFins := SE2->E2_COFINS
EndIf

If type("nCsll") <> "N"
  nCsll := SE2->E2_CSLL
EndIf

If type("aDadosRet") <> "A"
  aDadosRet := Array(7)
  AFill( aDadosRet, 0 )
Else
	Aeval(aDadosRet, {|x,y| Iif(x==NIL,aDadosRet[y]:=0,)})
EndIf

If type("nVlRetIrf") <> "N"
  nVlRetIrf := 0
EndIf

If  type("aImpPub") <> "A" 
	aImpPub	:= Array(3)
	AFill( aImpPub, 0)
EndIf

If type("nMulta") <> "N"
  nMulta := 0
EndIf

If type("nJuros") <> "N"
  nJuros := 0 
Else
	If nJuros == SE2->E2_ACRESC
		nJuros := 0
	Endif
EndIf

//Garanto o posicionamento do SA2 para verificacoes
SA2->(dbSetOrder(1))
SA2->(MsSeek(xFilial("SA2")+cCfOri+cLojaOri))

// Verifica se o fornecedor trata o valor minimo de retencao.
// 1 - Não considera  2 - Considera o parâmetro MV_VLRETIR
If SA2->A2_MINIRF == "2"
	lAplVlMin := .T.
Endif

lEmpPub	:= IsEmpPub()	.And. IIf(cPaisLoc == "BRA", SA2->A2_CALCIRF == "2", .F.)
If SA2->A2_MINPUB == "2"
	lAplMinP := .T.
EndIF

lEmpGImp := !(lEmpPub  .And. (nPis+nCoFins+nCsll+nIrrf+aDadosRet[2]+aDadosRet[3]+aDadosRet[4]+aDadosRet[5]< nVlMPub .And.;
		 !(aDadosRet[2]+aDadosRet[3]+aDadosRet[4]+aDadosRet[5] == 0 .And. aDadosRet[1] > 0)) )

//Se vier do FINA241 terá o array aImpPub preenchido, caso venha zerado, já houve retenção, então não precisa ver o mínimo, pois ja atingiu.
If lEmpPub .And. FwIsInCallStack("Fa241Borde") .AND. ((AllTrim(SE2->E2_PRETIRF) == "" .and. SE5->E5_PRETIRF == "4") .or. aDadosIR[1] + nIrrf	> nVlMPub)//nPis+nCoFins+nCsll+nIrrf+aImpPub[1]+aImpPub[2]+aImpPub[3]> nVlMPub)
	lEmpGImp	:= .T.
EndIf
If lEmpPub .And. !lAplMinP 
	lEmpGImp	:= .T.
EndIf

cTipo := If( Empty(SA2->A2_TIPO),"J",SA2->A2_TIPO )

//Verifico se atingiu o minimo para retencao ou se este nao se aplica
If (aDadosIR[1] + nIrrf	> nVlMinIr .OR. !lAplVlMin) .And. lEmpGImp

	lRetParc := .T.

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Exclui a Marca de "pendente recolhimento" dos demais registros   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ValType(aDadosIR[2]) == "A"
		If Len(aDadosIR[2]) > 0
			aRecnos := aClone( aDadosIR[ 2 ] )

			For nLoop := 1 to Len( aRecnos )

				SE5->( dbGoto( aRecnos[ nLoop ] ) )

				If !Empty(SE5->E5_IDORIG)

					//Atualiza a informação de retencao de impostos em outro titulo									
					//Carrego o Model
					oModelIR := FWLoadModel(cModel) //Model de baixas a pagar   
					oModelIR:SetOperation( 4 ) //Atualizacao
					oModelIR:Activate()
					oModelIR:SetValue( "MASTER", "E5_GRV", .T. ) //habilita gravação de SE5
                                    
					//Atualizar o status de retencao de impostos          
					oSubFKAA := oModelIR:GetModel( "FKADETAIL" )
					If oSubFKAA:SeekLine( { {"FKA_IDORIG", SE5->E5_IDORIG } } )

						oSubFK3A:= oModelIR:GetModel( "FK3DETAIL" )
						
						If oSubFK3A:SeekLine({{"FK3_IMPOS",'IRF'}})			//Nome do imposto 
							oSubFK3A:SetValue( "FK3_IDRET", cIdFk4 )		//cIdFk4
						Endif
	
						If SE5->E5_PRETIRF == "1"
							cCampos += "{{'E5_PRETIRF' , '2'}}"
						Endif
	
						oModelIR:SetValue( "MASTER", "E5_CAMPOS", cCampos )
						//Grava os dados
						If oModelIR:VldData()
						    oModelIR:CommitData()
						Else
							lRet := .F.
						    cLog := cValToChar(oModelIR:GetErrorMessage()[4]) + ' - '
						    cLog += cValToChar(oModelIR:GetErrorMessage()[5]) + ' - '
						    cLog += cValToChar(oModelIR:GetErrorMessage()[6])        	
							Help( ,,"M020VLDX1",,cLog, 1, 0 )
							Exit	             
						Endif	
					Endif
						oModelIR:DeActivate()
						oModelIR:Destroy()
						oModelIR:= Nil	
				Endif			

				dbSelectArea("SFQ")
				RecLock("SFQ",.T.)
				SFQ->FQ_FILIAL  := xFilial("SFQ")
				SFQ->FQ_ENTORI  := "SE5"
				SFQ->FQ_PREFORI := cPrefOri
				SFQ->FQ_NUMORI  := cNumOri
				SFQ->FQ_PARCORI := cParcOri
				SFQ->FQ_TIPOORI := cTipoOri
				SFQ->FQ_CFORI   := cCfOri
				SFQ->FQ_LOJAORI := cLojaOri
				SFQ->FQ_SEQORI  := cSequencia
				SFQ->FQ_TPIMP	:= "IRF"

				SFQ->FQ_ENTDES  := "SE5"
				SFQ->FQ_PREFDES := SE5->E5_PREFIXO
				SFQ->FQ_NUMDES  := SE5->E5_NUMERO
				SFQ->FQ_PARCDES := SE5->E5_PARCELA
				SFQ->FQ_TIPODES := SE5->E5_TIPO
				SFQ->FQ_CFDES   := SE5->E5_CLIFOR
				SFQ->FQ_LOJADES := SE5->E5_LOJA
				SFQ->FQ_SEQDES  := SE5->E5_SEQ
				SFQ->FQ_FILDES	:= SE5->E5_FILIAL

				MsUnlock()

				//Grava status de recolhimento do IRRF
				SE2->(dbSetOrder(2))
				If SE2->(MsSeek(xFilial("SE2")+SE5->(E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA)))
					RecLock( "SE2", .F. )
					If SE2->E2_PRETIRF == "1"
						SE2->E2_PRETIRF := "2"
					Endif
					SE2->( MsUnlock() )
				Endif

			Next nLoop
	    Endif
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Exclui a Marca de "pendente recolhimento" dos demais registros   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ValType(aDadosIR[3]) == "A"

		nSavRec := SE2->( Recno() ) 

		If Len(aDadosIR[3]) > 0
			aRecnos := aClone( aDadosIR[ 3 ] )

			For nLoop := 1 to Len( aRecnos )

				SE2->( dbGoto( aRecnos[ nLoop ] ) )

				RecLock( "SE2", .F. )

				If SE2->E2_PRETIRF == "1"
					SE2->E2_PRETIRF := "2"
				Endif

				SE2->( MsUnlock() )

				If nSavRec <> aRecnos[ nLoop ]
					dbSelectArea("SFQ")
					RecLock("SFQ",.T.)
					SFQ->FQ_FILIAL  := xFilial("SFQ")
					SFQ->FQ_ENTORI  := "SE2"
					SFQ->FQ_PREFORI := cPrefOri
					SFQ->FQ_NUMORI  := cNumOri
					SFQ->FQ_PARCORI := cParcOri
					SFQ->FQ_TIPOORI := cTipoOri
					SFQ->FQ_CFORI   := cCfOri
					SFQ->FQ_LOJAORI := cLojaOri
					SFQ->FQ_SEQORI  := cSequencia
					SFQ->FQ_TPIMP	:= "IRF"

					SFQ->FQ_ENTDES  := "SE2"
					SFQ->FQ_PREFDES := SE2->E2_PREFIXO
					SFQ->FQ_NUMDES  := SE2->E2_NUM
					SFQ->FQ_PARCDES := SE2->E2_PARCELA
					SFQ->FQ_TIPODES := SE2->E2_TIPO
					SFQ->FQ_CFDES   := SE2->E2_FORNECE
					SFQ->FQ_LOJADES := SE2->E2_LOJA
					SFQ->FQ_SEQDES  := cSequencia
					SFQ->FQ_FILDES	:= SE2->E2_FILIAL

					MsUnlock()
				Endif
			Next nLoop
		EndIf
	EndIf

	//---------- ATENCAO -------------------------------------------------------------------------------------
	//O campo E5_BASEIRF grava o valor de Base de IRRF utilizada ref. a base do titulo
	//e nao a base utilizada para calculo. Faz-se isso para que, em caso de cancelamento da
	//baixa que reteve o imposto de outra, possamos calcular corretamente o imposto
	//Exemplo:
	//Titulo de R$ 10.000
	//Baixa 1 no valor de R$ 500 - nao reteve o imposto
	//Base gravada = R$ 500 (base baixada)
	//Baixa 2 no valor de R$ 500 - reteve o imposto da baixa 1 e 2
	//Base gravada = R$ 500 (base baixada)
	//Baixa 3 no valor restante - reteve o imposto da baixa 3
	//Base gravada = R$ 9.000 (base baixada)
	//Caso se cancele a baixa 2, o saldo do titulo fica igual ao valor efetivamente baixado mais o IR retido.
	//Teremos o saldo do titulo igual R$ 515 (R$ 500 do titulo + R$ 15 do IR que havia sido retido).
	//Na rotina de calculo do IR, busco as bases utilizadas do titulo (9.500) e tiro da base efetiva
	//gravada no E2_BASEIRF. Com isso teremos
	//Baixa 4 no valor de R$ 500 - reteve o imposto da baixa 1 e 4
	//Base gravada = R$ 500
	cPRetIRF  := If(lTitInBord,"4"," ") 																								
	cCamposIR := ",{'E5_VRETIRF' , "+CVALTOCHAR(nIrrf)+" }"
	cCamposIR += ",{'E5_PRETIRF' , '"+cPRetIRF+"'}"
	cCamposIR += ",{'E5_BASEIRF' , "+CVALTOCHAR(nBaseIrrf)+" }"

Else
	//IRRF PENDENTE DE RETENCAO
	If cTipo == "F"
		lOk := (nBaseIrrf > 0 .and. !lTitInBord)
	Else
		lOk := (nVlRetIrf > 0 .and. nIrrf == 0 .and. !lTitInBord)
	Endif

	If lOk .Or. !lEmpGImp

		//---------- ATENCAO -------------------------------------------------------------------------------------
		//O campo E5_BASEIRF grava o valor de Base de IRRF utilizada ref. a base do titulo
		//e nao a base utilizada para calculo. Faz-se isso para que, em caso de cancelamento da
		//baixa que reteve o imposto de outra, possamos calcular corretamente o imposto
		//Exemplo:
		//Titulo de R$ 10.000
		//Baixa 1 no valor de R$ 500 - nao reteve o imposto
		//Base gravada = R$ 500 (base baixada)
		//Baixa 2 no valor de R$ 500 - reteve o imposto da baixa 1 e 2
		//Base gravada = R$ 500 (base baixada)
		//Baixa 3 no valor restante - reteve o imposto da baixa 3
		//Base gravada = R$ 9.000 (base baixada)
		//Caso se cancele a baixa 2, o saldo do titulo fica igual ao valor efetivamente baixado mais o IR retido.
		//Teremos o saldo do titulo igual R$ 515 (R$ 500 do titulo + R$ 15 do IR que havia sido retido).
		//Na rotina de calculo do IR, busco as bases utilizadas do titulo (9.500) e tiro da base efetiva
		//gravada no E2_BASEIRF. Com isso teremos
		//Baixa 4 no valor de R$ 500 - reteve o imposto da baixa 1 e 4
		//Base gravada = R$ 500
		cCamposIR := ",{'E5_VRETIRF' , "+CVALTOCHAR(nVlRetIrf)+" }"
		cCamposIR += ",{'E5_PRETIRF' , '1'}"
		cCamposIR += ",{'E5_BASEIRF' , "+CVALTOCHAR(nBaseIrrf)+" }"

	EndIf
	lRetParc := .F.
EndIf

//Realiza a Gravação da tabela SE5 quando Forcedor não trata o valor minimo de retencao.
// 1 Não considera  2 Considera o parâmetro MV_VLRETIR. Para Cancelamento da baixa.
If (SA2->A2_MINIRF == "1" .and. nIrrf > 0 .and. nIrrf < nVlMinIr) .and. lTitInBx
	cCamposIR := ",{'E5_VRETIRF' , "+CVALTOCHAR(nIrrf)+" }"
	cCamposIR += ",{'E5_PRETIRF' , ' '}"
	cCamposIR += ",{'E5_BASEIRF' , "+CVALTOCHAR(nBaseIrrf)+" }" 
Endif

SA2->(RestArea(aAreaSA2))
SE2->(RestArea(aAreaSE2))


Return


//-----------------------------------------------------------------------------------------------------
/*/{Protheus.doc} FGSFQIRCR

Gravar a SFQ para IR do contas a receber.
Arquivo anterior: FINXFUN.PRX

@Author	Pâmela Bernardo
@since	05/03/2012
/*/
//-----------------------------------------------------------------------------------------------------
Function FGSFQIRCR(nIrrf,nBaseIrrf,cSequencia,nDescont,nJuros,nMulta,cCamposIR)
Local nSavRec	:= 0
Local cCfOri    := SE5->E5_CLIFOR
Local cLojaOri  := SE5->E5_LOJA
Local aAreaSA1	:= SA1->(GetArea())
Local aAreaSE1 	:= SE1->(GetArea())
//Controla IRPJ na baixa
Local lIrPjBxCr		:= FIrPjBxCr()
Local lAlt := .F.
//Controla o Pis Cofins e Csll na baixa  (1-Retem PCC na Baixa ou 2-Retem PCC na Emissão(default) )
Local lPccBxCr := FPccBxCr()
Local lJurMulDes:= (SuperGetMv("MV_IMPBAIX",.t.,"2") == "1")
Local aImpostos := {}
Local nX := 0
Local cIdFK4 := ""
Local cIdFK4IR := ""
Local oSubFK1 
Local oSubFK3
Local oSubFK4
Local oSubFK5
Local cIdFK1 := "" 
Local cLog := ""
Local lTiraIRRF := .T.
Local nValorAlt := 0
Local nTotIRRF := 0
Local cQuery := ""
Local cAliasQry := ""

DEFAULT nIrrf := 0
DEFAULT nBaseIrrf := 0
DEFAULT cSequencia := "00"
DEFAULT nDescont:= 0
DEFAULT nJuros:= 0
DEFAULT nMulta:= 0
Default cCamposIR := ''

If FwIsInCallStack( "FINA070" )
	If Type("nOldIrrf") == "U"
		nOldIrrf := 0
	Endif
	lAlt := ( nIrrf <> nOldIrrf )
EndIf

If !FwIsInCallStack( "FINA330" )
	If !lAlt
		//Se não houve alteração e se o saldo do título for diferente do valor, então é a última baixa parcial 
		If SE1->E1_VALOR <> SE1->E1_SALDO   			
			//Query para pegar o total de IRRF, referente as baixas parciais, para somar na variável nBaseIrrf e gravar a base correta 
			cQuery := "SELECT SUM(E1_VALOR) TOTIRRF FROM " + RetSQLName("SE1") 
			cQuery += " WHERE  E1_FILIAL = '" + FWxFilial("SE1") + "'"
			cQuery += " AND E1_CLIENTE = '" + SE1->E1_CLIENTE + "'" 
			cQuery += " AND E1_LOJA = '" + SE1->E1_LOJA + "'"
			cQuery += " AND E1_PREFIXO = '" + SE1->E1_PREFIXO + "'" 		
			cQuery += " AND E1_NUM = '" + SE1->E1_NUM + "'"
			cQuery += " AND (E1_TIPO = 'IRF'"
			If lPccBxCr
				cQuery += " OR E1_TIPO = 'PIS'"
				cQuery += " OR E1_TIPO = 'COF'"
				cQuery += " OR E1_TIPO = 'CSL'"	
			Endif
			cQuery += ") AND D_E_L_E_T_ <> '*' "		
			cQuery := ChangeQuery( cQuery )
			
			cAliasQry := GetNextAlias()
			dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), cAliasQry, .F., .T. )
			If ( cAliasQry )->( !EOF() )
				nTotIRRF := ( cAliasQry )->TOTIRRF
			Endif
			( cAliasQry )->( DbCloseArea() )
	
			nBaseIrrf += (nTotIRRF + nDescont + nTotAbat - nJuros - nMulta )
		Else
			nBaseIrrf += ( nDescont + nTotAbat - nJuros - nMulta )
		Endif
		
		If lPccBxCr .AND. FwIsInCallStack( "FINA110" )
			nBaseIrrf += ( nPis + nCofins + nCsll )
		Endif
	
	Else
		If lPccBxCr
			nBaseIrrf -=  (If(lIrPjBxCr, 0, nIrrf) + (nPis + nCofins + nCsll))
		Else
			nBaseIrrf -= nIrrf
		Endif
	EndIf
Endif

dbSelectArea("SED")
dbSetOrder(1)
DbSeek(xFilial("SED")+SE1->E1_NATUREZ)

//Garanto o posicionamento do SA1 para verificacoes
SA1->(dbSetOrder(1))
SA1->(MsSeek(xFilial("SA1")+cCfOri+cLojaOri))

If FwIsInCallStack("FINA110") .OR. FwIsInCallStack("FINA330") .OR. FwIsInCallStack("FINA200")
	lTiraIRRF := .F.
Endif

If nIrrf > 0 .and. lIrPjBxCr .And. SE5->E5_TIPO <> MVRECANT .AND. SE5->E5_TIPO <> MV_CRNEG

	lRetParc := .T.

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Retorna do ponteiro do SE1 para a parcela         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	dbSelectArea( "FK1" )
	FK1->( DbSetOrder( 1 ) )
	If FK1->( MsSeek( FWxFilial("FK1") + SE5->E5_IDORIG ) )
		cCamposIR := "{"
		cCamposIR += " {'E5_VRETIRF' ,  " + cValToChar(nIrrf) + " } "
		cCamposIR += ",{'E5_PRETIRF',' ' }"
		If lTiraIRRF
			nValorAlt := FK1->FK1_VALOR - nIrrf
			cCamposIR += ",{'E5_VALOR', " + cValToChar( nValorAlt ) + " } "
		Endif
		If lAlt .AND. !lJurMulDes
			cCamposIR += ",{'E5_BASEIRF', " + cValToChar(nBaseIrrf+nDescont-nJuros-nMulta) + " } "
			aadd(aImpostos,{"IRF",nIrrf,&(SuperGetMV("MV_IRF")),"" , nIrrf   , nBaseIrrf+nDescont-nJuros-nMulta, nBaseIrrf+nDescont-nJuros-nMulta})
		Else
			cCamposIR += ",{'E5_BASEIRF',"   +cValToChar(nBaseIrrf) + "}"
			aadd(aImpostos,{"IRF",nIrrf,&(SuperGetMV("MV_IRF")),"" , nIrrf   , nBaseIrrf, nBaseIrrf})
		Endif
		cCamposIR+= "}"
	
		oModelMov := FWLoadModel("FINM010")
		oModelMov:SetOperation( 4 ) //Alteração
		oModelMov:Activate()
		oModelMov:SetValue( "MASTER", "E5_GRV", .T. ) //Habilita gravação de SE5
		oModelMov:SetValue( "MASTER", "E5_CAMPOS", cCamposIR ) //Informa os campos da SE5 que serão gravados indepentes de FK1
		
		oSubFK1 := oModelMov:GetModel("FK1DETAIL")
	   	oSubFK3 := oModelMov:GetModel("FK3DETAIL")
	 	oSubFK4 := oModelMov:GetModel("FK4DETAIL")
	 	oSubFK5 := oModelMov:GetModel("FK5DETAIL")
   		oSubFKA := oModelMov:GetModel("FKADETAIL")
   		
 		If oSubFKA:SeekLine( { {"FKA_IDORIG", SE5->E5_IDORIG } } )   			      
		   	cIDFK1 := oSubFK1:GetValue("FK1_IDFK1")
			
			//Se já tem IR, não salva de novo
			If !FXBuscaIRF( oModelMov )
			   	//Grava FK3 E/OU FK4
				For nX := 1 to Len(aImpostos)
					//Gravar FK4 se os valores de PCC forem maiores que zero
					If aImpostos[nX][2] > 0
			                       
						cIdFK4 := ""
						If aImpostos[nX][5] > 0   //Houve retencao
							cIdFK4:= FINFKSID('FK4', 'FK4_IDFK4')
							aImpostos[nX,4] := cIdFK4
			
							//Guardo o IDFK4 do IRF para usar posteriormente
							If aImpostos[nX,1] == "IRF"
								cIdFk4IR := cIdFK4
							Endif
			
						Endif
			                        
						If !oSubFK3:IsEmpty()
							//Inclui a quantidade de linhas necessárias
							oSubFK3:AddLine()		
							
							//Vai para linha criada
							oSubFK3:GoLine( oSubFK3:Length() )	
						Endif	
		
						//---------------------------------------------
						// Grava Imposto calculado
						//---------------------------------------------
						oSubFK3:SetValue( "FK3_IDFK3" , FINFKSID('FK3', 'FK3_IDFK3'))
						oSubFK3:SetValue( "FK3_DATA"  , dDataBase )
						oSubFK3:SetValue( "FK3_ORIGEM", FunName() )
						oSubFK3:SetValue( "FK3_IMPOS" , aImpostos[nX][1] )
						oSubFK3:SetValue( "FK3_RECPAG", "R" )
						oSubFK3:SetValue( "FK3_MOEDA" , "01" )
						oSubFK3:SetValue( "FK3_VALOR" , aImpostos[nX][2] )
						oSubFK3:SetValue( "FK3_NATURE", aImpostos[nX][3] )
						oSubFK3:SetValue( "FK3_FILORI", SE1->E1_FILORIG  )
						oSubFK3:SetValue( "FK3_BASIMP", aImpostos[nX][6] )
						oSubFK3:SetValue( "FK3_IDORIG", cIdFK1 )
						oSubFK3:SetValue( "FK3_TABORI", "FK1") 
			        	oSubFK3:SetValue( "FK3_IDRET" , aImpostos[nx,4] )       
		
						//---------------------------------------------
						// Grava Imposto Retido
						//---------------------------------------------
						If aImpostos[nX][5] > 0   //Houve retencao
							If !oSubFK4:IsEmpty()
								//Inclui a quantidade de linhas necessárias
								oSubFK4:AddLine()		
							
								//Vai para linha criada
								oSubFK4:GoLine( oSubFK4:Length() )	
							Endif	
			
							oSubFK4:SetValue( "FK4_IDFK4" , aImpostos[nx,4])
							oSubFK4:SetValue( "FK4_DATA"  , dDataBase )
							oSubFK4:SetValue( "FK4_ORIGEM", FunName() )
							oSubFK4:SetValue( "FK4_IMPOS" , aImpostos[nx,1] )
							oSubFK4:SetValue( "FK4_RECPAG", "R" )
							oSubFK4:SetValue( "FK4_MOEDA" , "01" )
							oSubFK4:SetValue( "FK4_VALOR" , aImpostos[nX,5] )
							oSubFK4:SetValue( "FK4_NATURE", aImpostos[nX,3])
							oSubFK4:SetValue( "FK4_FILORI", SE1->E1_FILORIG )
							oSubFK4:SetValue( "FK4_BASIMP", aImpostos[nX][7] )
						Endif					
					Endif
				Next nX
			Else //Se já tem IR, corrige a base do IR
				If !lAlt					
					If oSubFK3:SeekLine( { {"FK3_IMPOS", "IRF" } } )
						oSubFK3:SetValue( "FK3_BASIMP", nBaseIrrf )
					Endif
					
					If oSubFK4:SeekLine( { {"FK4_IMPOS", "IRF" } } )  
						oSubFK4:SetValue( "FK4_BASIMP", nBaseIrrf )
					Endif
				Endif
				
			Endif
			
			//Atualiza os valores da FK1 e FK5, removendo o valor do IR para a correta gravação
			If lTiraIRRF 
		   		For nX := 1 To oSubFKA:Length()
		   			oSubFKA:GoLine(nX)
			   		If !oSubFK1:IsEmpty()
			   			oSubFK1:SetValue( "FK1_VALOR", nValorAlt )
			   		Endif
			   		If !oSubFK5:IsEmpty()
			   			oSubFK5:SetValue( "FK5_VALOR", nValorAlt )
			   		Endif
			   	Next nX
		   	Endif
	
			If oModelMov:VldData()
		       oModelMov:CommitData()
		   	   	SE5->(dbGoto(oModelMov:GetValue( "MASTER", "E5_RECNO" )))
		       
			Else
		   	 	cLog := cValToChar(oModelMov:GetErrorMessage()[4]) + ' - '
		   	 	cLog += cValToChar(oModelMov:GetErrorMessage()[5]) + ' - '
		   	 	cLog += cValToChar(oModelMov:GetErrorMessage()[6])
		       Help( ,,"FXFIRCR01",,cLog, 1, 0 )
	 		Endif
 	oModelMov:DeActivate()
	oModelMov:Destroy()
	oModelMov:= Nil	
 		
 		Endif
 	EndIF
EndIf

SA1->(RestArea(aAreaSA1))
SE1->(RestArea(aAreaSE1))

Return


//-----------------------------------------------------------------------------------------------------
/*/{Protheus.doc} FGRVIRREC

Gravar os titulos de IRF gerados na baixa do contas a receber .
Arquivo anterior: FINXFUN.PRX

@Author	Pâmela Bernardo
@since	29/02/2012
/*/
//-----------------------------------------------------------------------------------------------------
Function FGrvIrRec(nIrrf,nRegSe1,lInclusao,cSeq,cOrigem,nMoeda)

//Controla IRPJ na baixa
Local lIrPjBxCr		:= FIrPjBxCr()
Local cPrefixo	:= ""
Local cNum		:= ""
Local cParcela,dEmissao,dVencto,dVencRea,dEmis1
Local lTitPai := .T.
Local cTitPai := ""
Local aArea		:= GetArea()
Local cFil  := cFilial
Local aAreaSE1 := SE1->(GetArea())

DEFAULT cOrigem 	:= Space(8)
DEFAULT nMoeda := 1
DEFAULT lInclusao := .T.

SE1->(dbGoto(nRegSe1))

SA1->(dbSetOrder(1))
SA1->(MsSeek(xFilial("SA1")+SE1->(E1_CLIENTE+E1_LOJA)))
cTitPai := SE1->(E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO+E1_CLIENTE+E1_LOJA)

If cPaisLoc=="BRA".And. !( SE1->E1_TIPO $ MVABATIM+"/IRF")

	cFil			:= SE1->E1_FILIAL
	cPrefixo		:= SE1->E1_PREFIXO
	cNum			:= SE1->E1_NUM
	cTipoE1	   		:= SE1->E1_TIPO
	cParcSe1		:= SE1->E1_PARCELA
	dEmissao		:= SE1->E1_EMISSAO
	dEmis1	   		:= SE1->E1_EMIS1
	dVencto	   		:= SE1->E1_VENCTO
	dVencRea		:= SE1->E1_VENCREA
	cLa		   		:= SE1->E1_LA
	cCLiente		:= SE1->E1_CLIENTE
	cLoja			:= SE1->E1_LOJA
	cNomCli	   		:= SE1->E1_NOMCLI

	//Se for tratado o imposto pela baixa
	If lIrPjBxCr .and. !lInclusao
		dEmissao	:= dBaixa
		dEmis1	:= dDataBase
		dVctoReal := dBaixa
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gera titulo de IRF                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nIrrf > 0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria a natureza PIS caso nao exista        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("SED")
		cNatureza := Alltrim(&(GetMv("MV_IRF")))
		If ( ! DbSeek( cFilial + cNatureza ) )
			RecLock("SED",.T.)
			SED->ED_FILIAL  := cFilial
			SED->ED_CODIGO  := cNatureza
			SED->ED_CALCIRF := "N"
			SED->ED_CALCISS := "N"
			SED->ED_CALCINS := "N"
			SED->ED_CALCCSL := "N"
			SED->ED_CALCCOF := "N"
			SED->ED_CALCPIS := "N"
			SED->ED_DESCRIC := "IRRF"
			SED->ED_TIPO	:= "2"

			MsUnlock()
			FKCOMMIT()
		EndIf

		cParcela := ParcImpRec(cPrefixo,cNum,"IRF")
		RecLock("SE1",.T.)
		SE1->E1_FILIAL  := cFil
		SE1->E1_PREFIXO := cPrefixo
		SE1->E1_NUM     := cNum
		SE1->E1_PARCELA := cParcela
		SE1->E1_TIPO    := "IRF"
		SE1->E1_EMISSAO := dEmissao
		SE1->E1_EMIS1   := dDataBase
		SE1->E1_VALOR   := nIrrf
		SE1->E1_VENCTO  := dVencRea
		SE1->E1_VENCREA := dVencRea
		SE1->E1_VENCORI := dVencRea
		SE1->E1_CLIENTE := cCliente
		SE1->E1_LOJA    := cLoja
		SE1->E1_NOMCLI  := cNomCli
		SE1->E1_MOEDA   := 1
		SE1->E1_VLCRUZ  := Round(NoRound(xMoeda(SE1->E1_VALOR,nMoeda,1,SE1->E1_EMISSAO,MsDecimais(1)+1),MsDecimais(1)+1),MsDecimais(1))
		SE1->E1_ORIGEM  := Upper(cOrigem)
		SE1->E1_NATUREZ := cNatureza
		SE1->E1_LA      := cLa
		SE1->E1_SALDO   := 0 // nIrrf
		SE1->E1_STATUS  := "B"
		SE1->E1_BAIXA   := dBaixa

		If lIrPjBxCr
			SE1->E1_SEQBX  := cSeq
			SE1->E1_HIST	:= "Desconto - IRRF"
		Endif

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava a filial de origem quando existir o campo no SE1            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		SE1->E1_FILORIG := cFil

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Grava os dados do titulo de origem do imposto se existir o campo no SE1 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lTitPai
			SE1->E1_TITPAI := cTitPai
		EndIf
		MsUnlock()
		FKCOMMIT()
	EndIf
EndIf

RestArea(aArea)
RestArea(aAreaSE1)

Return


//-----------------------------------------------------------------------------------------------------
/*/{Protheus.doc} FVEDATIR

Tratamento de acumulatividade na baixa e no borderô (periodo de cumulatividade) (FINA080/FINA241/FINA590).
Arquivo anterior: FINXFUN.PRX

Parametros
ExpN1 = Tipo de Pessoa ("F" - Fisica ou "J" - Juridica)
ExpN2 = Opcao vencto PJ
ExpA1 = Opcao vencto PJ
ExpD1 = Data da baixa
ExpC1 = Data do debito

@Author	Mauricio Pequim Jr.
@since	29/08/2011
/*/
//-----------------------------------------------------------------------------------------------------
Function FVeDatIr(cTipo,cVenctoPJ,cVenctoPF,dBaixa,dDebito)
Local cIf := ".F."
Local lRet	:= .F.
Local bBlock

// Para Pessoa fisica totaliza os titulos emitidos no mes
If cTipo == "F"
	If cVenctoPF == "1"
		cIf := "DTOS(SE5->E5_DATA) >= '" + DTOS(FirstDay(dBaixa)) + "' .AND. "
		cIf += "DTOS(SE5->E5_DATA) <= '" + DTOS(LastDay(dBaixa))  + "' "
	ElseIf cVenctoPF == "2"
		cIf := "DTOS(SE5->E5_DTDISPO) >= '" + DTOS(FirstDay(dDebito)) + "' .AND. "
		cIf += "DTOS(SE5->E5_DTDISPO) <= '" + DTOS(LastDay(dDebito))  + "' "

		lVencto := .T.
	Else // cVenctoPF == "3"
		cIf := "DTOS(SE5->E5_DTDIGIT) >= '" + DTOS(FirstDay(dDatabase)) + "' .AND. "
		cIf += "DTOS(SE5->E5_DTDIGIT) <= '" + DTOS(LastDay(dDatabase))  + "' "
	Endif
Else
	// Para Pessoa juridica totaliza os titulos emitidos no dia
	If cVenctoPJ == "1"
		cIf := "DTOS(SE5->E5_DATA) == '" + DTOS(dBaixa) + "' "
	ElseIf cVenctoPJ == "2"
		cIf := "DTOS(SE5->E5_DTDISPO) == '" + DTOS(dDebito) + "' "
	Else // cVenctoPF == "3"
		cIf := "DTOS(SE5->E5_DTDIGIT) == '" + DTOS(dDataBase) + "' "
	Endif
Endif

bBlock := ( "{ || " + cIf +" }" )
lRet := Eval( &bBlock)

//Caso a data nao seja do mesmo da baixa atual, verifico se a mesma nao foi cancelada ou estornada
If !lRet .and. (SE5->E5_SITUACA == 'C' .OR. ;
	TemBxCanc(SE5->(E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA+E5_SEQ)))
	lRet := .T.
Endif

Return lRet


//-----------------------------------------------------------------------------------------------------
/*/{Protheus.doc} FLOJASIRRF

Verificao das filiais de cliente/fornecedor a serem consideradas no calculo de IRRF (FINA040/FINA050).
Arquivo anterior: FINXFUN.PRX

Parametros
ExpC1 := Carteira (1=Receber,2=Pagar)

@Author	Mauricio Pequim Jr.
@since	05/11/2007
/*/
//-----------------------------------------------------------------------------------------------------

FUNCTION FLOJASIRRF(cCarteira)
LOCAL aFilial		:= {}
LOCAL aArea			:= GetArea()
LOCAL aAreaSA1		:= SA1->(GetArea())
LOCAL aAreaSA2		:= SA2->(GetArea())
LOCAL cCnpj			:= ""
LOCAL cCnpjIni		:= ""
LOCAL cCnpjFin		:= ""
LOCAL cAglImPJ		:= SuperGetMv("MV_AGLIMPJ",.T.,"1")
LOCAL cFilAtu		:= cFilAnt
LOCAL cEmpAtu		:= SM0->M0_CODIGO
LOCAL aCliFor		:= {}
LOCAL cArqTMP		:= Nil
LOCAL nInc			:= 0
LOCAL aSM0			:= AdmAbreSM0()
Local bSA1Compart	:= { || Empty(xFilial("SA1")) }
Local bSA2Compart	:= { || Empty(xFilial("SA2")) }
Local lGestao		:= TamSx3("E5_FILIAL")[1] > 2
LOCAL lFWLoadSM0	:= .T.
Local nEmp 			:= 1 //Posicao do Codigo do Grupo de Empresas(M0_CODIGO) na aSM0
Local ltipoF		:= .F. // tipo fisico pelo IR pessoa fisica e com CPF preenchido
Local cCPFIR		:= ""
Local CliExter		:= .F. // Identifica se cliente eh do tipo exportacao
Local ForExter		:= .F. // Identifica se fornecedor eh do tipo exportacao

#IFDEF TOP
	LOCAL cQuery	:= ""
	LOCAL nLoop		:= 0
#ELSE
	LOCAL nX		:= 0
#ENDIF

If Type("lF050Auto")=="U"
	lF050Auto:=.F.
EndIf

//Se for Gestao utilizo outra funcao para verificar filial compartilhada
If lGestao
	bSA1Compart := { ||  Empty(FWFilial("SA1")) }
	bSA2Compart := { ||  Empty(FWFilial("SA2")) }
Endif

//Funcao para C.Receber
If cCarteira == "1"
	//Empresas do Microsiga
	aFilial := {}

	If cAglImpJ == "3" //Raiz do CNPJ
		cCnpj := Substr(SM0->M0_CGC,1,8)
	Else   //CNPJ Completo
		cCnpj	:= SM0->M0_CGC
	Endif

	aArea := GetArea()

	For nInc := 1 To Len( aSM0 )
		If aSM0[nInc][nEmp] == cEmpAtu .or. !lGestao
			If cAglImpJ == "3" .and. Substr(SM0->M0_CGC,1,8) == cCnpj
				aAdd( Afilial, aSM0[nInc][2] )
			ElseIf cAglImpJ == "2" .and. SM0->M0_CGC == cCnPj
				aAdd( Afilial, aSM0[nInc][2] )
			Endif
		EndIf
	Next

	//Empresas do Cliente
	dbselectArea ("SA1")
	dbSetOrder(1)
	dbSeek(xFilial("SA1")+M->E1_CLIENTE+M->E1_LOJA)

	If cAglImpJ == "3" //Raiz do CNPJ
		cCnpj		:= SA1->A1_CGC
		cCnpjIni := Substr(SA1->A1_CGC,1,8)
		cCnpjFin	:= Substr(SA1->A1_CGC,1,8)+ Replicate("z",Len(SA1->A1_CGC)-8)
	Else   //CNPJ Completo
		cCnpj		:= SA1->A1_CGC
		cCnpjIni	:= SA1->A1_CGC
		cCnpjFin	:= SA1->A1_CGC
	Endif
	
	// Verifica se eh cliente do tipo exportação
	If SA1->A1_TIPO = "X"
		CliExter := .T.
	EndIf

	#IFDEF TOP
		cQuery := "SELECT A1_FILIAL, A1_COD, A1_LOJA FROM " + RetSQLname("SA1")
		cQuery += " WHERE "

		If Len(aFilial) > 1 .And. !(Eval(bSA1Compart)) //SA1 Compartilhado !Empty(xFilial("SA1"))  //Mais de uma filial SM0
			cQuery += "A1_FILIAL IN ( "
			For nLoop := 1 to Len(aFilial)
				cQuery += "'"   + aFilial[nLoop] + "',"
			Next
			//Retiro a ultima virgula
			cQuery := Left( cQuery, Len( cQuery ) - 1 )
			cQuery += ") AND "
		Else  //Apenas a Filial Atual ou SA1 compartilhado
			cQuery += "A1_FILIAL = '"+ xFilial("SA1") + "' AND "
		Endif
		
		// Se for cliente tipo exportação faz o filtro pelo codigo e loja
		If CliExter
			cQuery += "A1_COD = '"+ SA1->A1_COD +"' AND A1_LOJA = '"+ SA1->A1_LOJA +"' AND "
		Else
			cQuery += "A1_CGC BETWEEN '"+ cCnpjIni +"' AND '"+ cCnpjFin +"' AND "
		EndIf
		
		cQuery += "D_E_L_E_T_ <> '*' "
		cQuery := ChangeQuery(cQuery)
    	// Já existe uma work TRB qdo a rotina trabalha de forma integrada com o SIGAEIC
		dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "TRBTMP", .F., .T.)
		While TRBTMP->(!EOF())
			AADD(aCliFor, {TRBTMP->A1_FILIAL,TRBTMP->A1_COD,TRBTMP->A1_LOJA})
			TRBTMP->(dbSkip())
		Enddo
		TRBTMP->(dbCloseArea())
	#ELSE
		For nX := 1 to Len(aFilial)
			cFilAnt := aFilial[nX]
			SA1->(DBSETORDER(3))
			If SA1->(dbSeek(xFilial("SA1")+SUBSTR(cCnpj,1,8)))
				While !(SA1->(EOF())) .and. SA1->A1_FILIAL == xFilial("SA1")
					If cAglImpJ == "3" .and.  Substr(SA1->A1_CGC,1,8) == cCnpjIni
						AADD(aCliFor, {SA1->A1_FILIAL,SA1->A1_COD,SA1->A1_LOJA})
					ElseIf cAglImpJ == "2" .and. SA1->A1_CGC == cCnpjIni
						AADD(aCliFor, {SA1->A1_FILIAL,SA1->A1_COD,SA1->A1_LOJA})
					Endif
					SA1->(DBSKIP())
				Enddo
			Endif
			If Empty(xFilial("SA1"))
				Exit
			Endif
		Next
	#ENDIF
Else
	//Funcao para C.Pagar
	//Empresas do Microsiga
	aFilial := {}
	If cAglImpJ == "3" //Raiz do CNPJ
		cCnpj := Substr(SM0->M0_CGC,1,8)
	Else   //CNPJ Completo
		cCnpj	:= SM0->M0_CGC
	Endif

	aArea := GetArea()

	For nInc := 1 To Len( aSM0 )
		If aSM0[nInc][nEmp] == cEmpAtu .or. !lGestao
			If cAglImpJ == "3" .and. Substr(aSM0[nInc][18],1,8) == cCnpj
				aAdd( Afilial, aSM0[nInc][2] )
			ElseIf cAglImpJ == "2" .and. aSM0[nInc][18] == cCnPj
				aAdd( Afilial, aSM0[nInc][2] )
			Endif
		EndIf
	Next

	//Empresas do Fornecedor
	//OBS.: A rotina de atualizacao de comissão já traz o fornecedor posicionado e nao usa alias de memoria para o SE2
	If FunName() != "MATA530"
		dbselectArea ("SA2")
		dbSetOrder(1)
		If FunName() == "FINA050" .Or. (FunName() == "FINA750" .And. IsInCallStack("FINA050")) .Or. nModulo == 43 .Or. lF050Auto
			dbSeek(xFilial("SA2")+M->(E2_FORNECE+E2_LOJA))
		Else
			dbSeek(xFilial("SA2")+SE2->(E2_FORNECE+E2_LOJA))
		EndIf
	Endif

	If cAglImpJ == "3" .and. SA2->A2_TIPO <> "F" //Raiz do CNPJ
		cCnpj		:= SA2->A2_CGC
		cCnpjIni := Substr(SA2->A2_CGC,1,8)
		cCnpjFin	:= Substr(SA2->A2_CGC,1,8)+ Replicate("z",Len(SA2->A2_CGC)-8)
		ltipoF		:= SA2->A2_TIPO =="J" .AND. SA2->A2_IRPROG == '1' .AND. SA2->( FieldPos( "A2_CPFIRP" ) ) > 0 
		If lTipoF 	
			cCPFIR		:= SA2->A2_CPFIRP
		Endif
	Else   //CNPJ Completo
		cCnpj		:= SA2->A2_CGC
		cCnpjIni	:= SA2->A2_CGC
		cCnpjFin	:= SA2->A2_CGC
		ltipoF		:= SA2->A2_TIPO =="J" .AND. SA2->A2_IRPROG == '1' .AND. SA2->( FieldPos( "A2_CPFIRP" ) ) > 0 
		If lTipoF 	
			cCPFIR		:= SA2->A2_CPFIRP
		Endif
	Endif
	
	// Verifica se eh fornecedor do tipo exportação
	If SA2->A2_TIPO = "X"
		ForExter := .T.
	EndIf

	#IFDEF TOP
		cQuery := "SELECT A2_FILIAL, A2_COD, A2_LOJA FROM " + RetSQLname("SA2")
		cQuery += " WHERE "

		If Len(aFilial) > 1 .And. !(Eval(bSA2Compart)) //SA2 Compartilhado !Empty(xFilial("SA2"))  //Mais de uma filial SA2
			cQuery += "A2_FILIAL IN ( "
			For nLoop := 1 to Len(aFilial)
				cQuery += "'"   + aFilial[nLoop] + "',"
			Next
			//Retiro a ultima virgula
			cQuery := Left( cQuery, Len( cQuery ) - 1 )
			cQuery += ") AND "
		Else  //Apenas a Filial Atual ou SA1 compartilhado
			cQuery += "A2_FILIAL = '"+ xFilial("SA2") + "' AND "
		Endif
		If lTipoF 	
			cQuery +=	"A2_CPFIRP = '"+cCPFIR+"' AND "
		Endif
		
		// Se for fornecedor tipo exportação faz o filtro pelo codigo e loja
		If ForExter
			cQuery += "A2_COD = '"+ SA2->A2_COD +"' AND A2_LOJA = '"+ SA2->A2_LOJA +"' AND "
		Else
			cQuery += "A2_CGC BETWEEN '"+ cCnpjIni +"' AND '"+ cCnpjFin +"' AND "
		EndIf
		
		cQuery += "D_E_L_E_T_ <> '*' "
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "TRBTMP", .F., .T.)
		While TRBTMP->(!EOF())
			AADD(aCliFor, {TRBTMP->A2_FILIAL,TRBTMP->A2_COD,TRBTMP->A2_LOJA})
			TRBTMP->(dbSkip())
		Enddo
		TRBTMP->(dbCloseArea())
	#ELSE
		For nX := 1 to Len(aFilial)
			cFilAnt := aFilial[nX]
			SA2->(DBSETORDER(3))
			If SA2->(dbSeek(xFilial("SA2")+SUBSTR(cCnpj,1,8)))
				While !(SA2->(EOF())) .and. SA2->A2_FILIAL == xFilial("SA2")
					If cAglImpJ == "3" .and.  Substr(SA2->A2_CGC,1,8) == cCnpjIni
						AADD(aCliFor, {SA2->A2_FILIAL,SA2->A2_COD,SA2->A2_LOJA})
					ElseIf cAglImpJ == "2" .and. SA2->A2_CGC == cCnpjIni
						AADD(aCliFor, {SA2->A2_FILIAL,SA2->A2_COD,SA2->A2_LOJA})
					Endif
					SA2->(DBSKIP())
				Enddo
			Endif
			If Empty(xFilial("SA2"))
				Exit
			Endif
		Next
	#ENDIF
Endif
cFilAnt := cFilAtu

#IFDEF TOP

	aCampos	:=	{}

	AADD(aCampos,{"FILIALX"	,"C",TamSX3("A1_FILIAL")[1]	,0})
	AADD(aCampos,{"CODIGO"	,"C",TamSX3("A1_COD")[1]		,0})
	AADD(aCampos,{"LOJA"		,"C",TamSX3("A1_LOJA")[1]		,0})
	cARQTmp :=	"TMP_"+Alltrim(STR(Int(Seconds())))+Alltrim(str(ThreadId()))

	If InTransact()
		StartJob( "CRIATRBIR" , GetEnvServer() , .T. , SM0->M0_CODIGO, FWGETCODFILIAL,.T.,ThreadID(),aCampos,aCliFor,cArqTmp)
	Else
		CRIATRBIR(SM0->M0_CODIGO, FWGETCODFILIAL,.F.,0,aCampos,aCliFor,cArqTmp)
	Endif
#ENDIF

RestArea(aArea)
RestArea(aAreaSA1)
RestArea(aAreaSA2)

Return ({aFilial,aCliFor,cArqTMP})


//-----------------------------------------------------------------------------------------------------
/*/{Protheus.doc} FGERABATCP

Gera  titulo de abatimento no Contas a Pagar - Localizações
Arquivo anterior: FINXFUN.PRX


@Author	Paulo Leme
@since	15/07/2010
/*/
//-----------------------------------------------------------------------------------------------------
Function fGerAbatCP(cPrefixo, cTitulo, cParcela, cTipoDoc, nFornec, nLoja, nValAbat, cTipoRet, cTpAbt, cTitPai, cImposto, cNumOP, dDataVenc)
LOCAL aArea	:= {}
LOCAL aAreaSE2 := {}
LOCAL aAbatimento:= {}
LOCAL aDadosTit := {}
LOCAL lOk := .T.
Local cFornImp  := ""
Local cLojImp 	:= ""
Local cNatImp	:= ""
LOCAL cSE2Filter := " "

DEFAULT cImposto := ""
DEFAULT cNumOP	 := ""
DEFAULT dDataVenc := dDataBase

//Função de uso exclusivo nas LOCALizações
If (cPaisLoc == "BRA")
	Help(" ",1, STR0009     ,, STR0009     , 4,0)  //"Disponivel apenas para outros paises" 	
	Return .F.
EndIf

//Salvar Areas
aArea:=GetArea()

//Posicionar no Titulo original (SE2)
SE2->(dbSetOrder(1))
If !SE2->(dbSeek(xFilial("SE2")+AvKey(cPrefixo,"E2_PREFIXO")+AvKey(cTitulo,"E2_NUM")+AvKey(cParcela,"E2_PARCELA")+AvKey(cTipoDoc,"E2_TIPO")+AvKey(nFornec,"E2_FORNECE")+AvKey(nLoja,"E2_LOJA")))
	Help(" ",1, STR0001,, STR0002, 4,0)  //"Titulo "###"Titulo não encontrado" 
	Return .F.
EndIf
//Evitar duplicates
If cPaisLoc$"DOM|COS"
	aAreaSE2   := SE2->(GetArea())
	If !Empty(SE2->(DbFilter()))
		cSE2Filter := SE2->(DbFilter())
		DbselectArea("SE2")
		Set Filter To
	EndIf
	SE2->(dbSetOrder(1))
	If  SE2->(dbSeek(xFilial("SE2")+AvKey(cPrefixo,"E2_PREFIXO")+AvKey(cTitulo,"E2_NUM")+AvKey(cParcela,"E2_PARCELA")+AvKey(cTpAbt,"E2_TIPO")+AvKey(nFornec,"E2_FORNECE")+AvKey(nLoja,"E2_LOJA")))
		If !Empty(cSE2Filter)
			DbselectArea("SE2")
			Set Filter To &cSE2Filter
		EndIf
		RestArea(aAreaSE2)
		Return .F.
	EndIf
	If !Empty(cSE2Filter)
		DbselectArea("SE2")
		Set Filter To &cSE2Filter
	EndIf
	RestArea(aAreaSE2)
Endif
//Verificar se valor do abatimento é maior ou igual que o titulo original
If nValAbat > SE2->E2_VALOR
	Help(" ",1, STR0003 ,, STR0004 , 4,0)				//"Valor a Abater "###"Valor a Abater maior que o valor do titulo"  
	Return .F.
EndIf

//Verificar se existe saldo no titulo original
If (nValAbat > SE2->E2_SALDO .and. !Empty(SE2->E2_BAIXA)) .or.   SE2->E2_SALDO == 0
	Help(" ",1, STR0003     ,, STR0005       , 4,0)  //"Valor a Abater "###"Titulo ""Titulo Sem Saldo a Abater "
	Return .F.
EndIf

//Guarda dados do titulo principal
aDadosTit := {SE2->E2_PREFIXO, SE2->E2_NUM, SE2->E2_PARCELA, SE2->E2_TIPO, SE2->E2_NATUREZ, SE2->E2_FORNECE,;
SE2->E2_LOJA, SE2->E2_VALOR, SE2->E2_VENCTO, SE2->E2_HIST, SE2->E2_EMISSAO,  SE2->E2_MOEDA }

//Gera imposto a pagar - cadastro do Fornecedor e Natureza Padrao
If cTipoRet == "I"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria o fornecedor, caso nao exista		   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SA2")
	If !(dbSeek(xFilial("SA2")+GetMV("MV_UNIAO")))
		Reclock("SA2",.T.)
		Replace A2_FILIAL 	With xFilial("SA2")
		Replace A2_COD		With PadR(GetMV("MV_UNIAO"),TamSx3("A2_COD")[1])
		Replace A2_NOME		With GetMV("MV_UNIAO")
		Replace A2_NREDUZ 	With GetMV("MV_UNIAO")
		Replace A2_LOJA		With PadR("00",TamSx3("A2_LOJA")[1])
		Replace A2_MUN 		With "."
		Replace A2_EST 		With SuperGetMv("MV_ESTADO")
		Replace A2_BAIRRO 	With "."
		Replace A2_END 		With "."
		SA2->(MsUnlock())
	EndIF

	cFornImp := PadR(GetMV("MV_UNIAO"),TamSx3("A2_COD")[1])
	cLojImp  := PadR("00",TamSx3("A2_LOJA")[1])

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria a natureza caso nao exista 	       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty(cImposto)
		dbSelectArea("SED")
		cNatImp := Alltrim(cImposto)
		cNatImp := cNatImp + Space(10-Len(cNatImp))
		If !(dbSeek(xFilial("SED")+cNatImp))
			RecLock("SED",.T.)
			Replace ED_FILIAL  	With xFilial("SED")
			Replace ED_CODIGO  	With cNatImp
			Replace ED_USO 		With "2"
			Replace ED_DESCRIC 	With cImposto
			Replace ED_TIPO		 With "2"
			SED->(MsUnlock())
		EndIf
	EndIf

	//Ajusta a data de vencimento, caso a mesma seja menor que a data base
	If dDataVenc < dDataBase
		dDataVenc := DataValida(dDataBase,.T.)
	EndIf

EndIf

If ( Alltrim(cTipoDoc) = "NF" .OR. "ND"$ Alltrim(cTipoDoc) .Or. (cPaisLoc $ "DOM|COS" .And. "PA"$ Alltrim(cTipoDoc)) ).and. nValAbat > 0

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gerar Título de Abatimento de Retenção (por exemplo: TIPO="IV-","IR-",etc...)     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	aAbatimento := {}
	AADD(aAbatimento , {"E2_PREFIXO", 	aDadosTit[1]            	   				   					, NIL})
	AADD(aAbatimento , {"E2_NUM"    , 	aDadosTit[2]			       				   					, NIL})
	AADD(aAbatimento , {"E2_PARCELA",	aDadosTit[3]            					   					, NIL})
    If 	cPaisLoc $ "DOM|COS"
		AADD(aAbatimento , {"E2_TIPO"   	, 	cTpAbt      	 					   					, NIL})
    EndIf
    If !(cPaisLoc	$ "DOM|COS")
		Do Case
		Case cTipoRet			==	 	"I"
			AADD(aAbatimento , {"E2_TIPO"   , 	MVIVABT	     	  										, NIL})
		Case cTipoRet  			==	   	"R"
			AADD(aAbatimento , {"E2_TIPO"   , 	MVIRABT	      	 										, NIL})
		EndCase
	EndIf

   	If cPaisLoc == "EQU" .And. cTipoRet == "I"
		AADD(aAbatimento , {"E2_FORNECE", 	aDadosTit[6]												, NIL})
		AADD(aAbatimento , {"E2_LOJA"   , 	aDadosTit[7]												, NIL})
	Else
		AADD(aAbatimento , {"E2_FORNECE", 	Iif(cTipoRet == "I",cFornImp,aDadosTit[6])					, NIL})
		AADD(aAbatimento , {"E2_LOJA"   , 	Iif(cTipoRet == "I",cLojImp,aDadosTit[7])					, NIL})
	EndIf

	AADD(aAbatimento , {"E2_MOEDA"  , 	aDadosTit[12]       		   									, NIL})
	AADD(aAbatimento , {"E2_VALOR"  , 	nValAbat             											, NIL})
	AADD(aAbatimento , {"E2_VLCRUZ" , 	nValAbat             											, NIL})
	AADD(aAbatimento , {"E2_NATUREZ", 	Iif(cTipoRet == "I" .and. !Empty(cImposto) ,cNatImp,aDadosTit[5])						, NIL})
	AADD(aAbatimento , {"E2_EMISSAO", 	Iif(cTipoRet == "I",dDataBase,aDadosTit[11])	           	 	, NIL})
	AADD(aAbatimento , {"E2_VENCTO" , 	Iif(cTipoRet == "I",dDataVenc,aDadosTit[09])           	  	, NIL})
	AADD(aAbatimento , {"E2_VENCREA", 	Iif(cTipoRet == "I",dDataVenc,DataValida(aDadosTit[09],.T.)) 	, NIL})
	AADD(aAbatimento , {"E2_VENCORI", 	Iif(cTipoRet == "I",dDataVenc,DataValida(aDadosTit[09],.T.)) 	, NIL})
	AADD(aAbatimento , {"E2_EMIS1"  , 	dDataBase								               	   		, NIL})
	AADD(aAbatimento , {"E2_HIST"	, 	STR0010					    									, NIL})		//"Taxa Retenção"
	AADD(aAbatimento , {"E2_ORIGEM" , 	FunName()					  									, NIL})
	If (cPaisLoc $ "DOM|COS")
		AADD(aAbatimento , {"E2_TITPAI",  cTitPai  					  				   					, NIL})
		AADD(aAbatimento , {"E2_ORDPAGO", cNumOP  					  				   					, NIL})
	EndIf
	lMsErroAuto := .F.
	lMsHelpAuto := .T.

	MSExecAuto({|x, y| FINA050(x, y)}, aAbatimento, 3)
	If lMsErroAuto
		lOk := .F.
		MostraErro()
	EndIf
EndIf

//Recuperar as areas
RestArea(aArea)

Return lOk


//-----------------------------------------------------------------------------------------------------
/*/{Protheus.doc} FGERABATCR

Gera  titulo de abatimento no Contas a Pagar - Localizações
Arquivo anterior: FINXFUN.PRX


@Author	Paulo Leme
@since	15/07/2010
/*/
//-----------------------------------------------------------------------------------------------------
Function fGerAbatCR(cPrefixo, cTitulo, cParcela, cTipoDoc, nClient, nLoja, nValAbat, cTipoRet, cTpAbt)
LOCAL aArea	:= {}
LOCAL aAbatimento:= {}
LOCAL aDadosTit := {}
LOCAL lOk := .T.

//Função de uso exclusivo nas LOCALizações
If (cPaisLoc == "BRA")
	Help(" ",1, STR0009     ,, STR0009, 4,0)  //"Disponivel apenas para outros paises"      	
	Return .F.
EndIf

//Salvar Areas
aArea:=GetArea()

//Posicionar no Titulo original (SE1)
SE1->(dbSetOrder(1))
If !SE1->(dbSeek(xFilial("SE1")+AvKey(cPrefixo,"E1_PREFIXO")+AvKey(cTitulo,"E1_NUM")+AvKey(cParcela,"E1_PARCELA")+AvKey(cTipoDoc,"E1_TIPO")+AvKey(nClient,"E1_CLIENTE")+AvKey(nLoja,"E1_LOJA")))
	Help(" ",1, STR0001,, STR0002      , 4,0)  //"Titulo " "Titulo não encontrado  "
	Return .F.
EndIf

//Verificar se valor do abatimento é maior ou igual que o titulo original
If nValAbat > SE1->E1_VALOR
	Help(" ",1, STR0003     ,, STR0004      , 4,0)  // "Valor a Abater " "Valor a Abater maior que o valor do titulo  "
	Return .F.
EndIf

//Verificar se existe saldo no titulo original
If (nValAbat > SE1->E1_SALDO .and. !Empty(SE1->E1_BAIXA)) .or.   SE1->E1_SALDO == 0
	Help(" ",1, STR0003     ,, STR0005       , 4,0)  //"Titulo ""Titulo Sem Saldo a Abater "
	Return .F.
EndIf


//Guarda dados do titulo principal
aDadosTit := {SE1->E1_PREFIXO, SE1->E1_NUM, SE1->E1_PARCELA, SE1->E1_TIPO, SE1->E1_NATUREZ, SE1->E1_CLIENTE,;
SE1->E1_LOJA, SE1->E1_VALOR, SE1->E1_VENCTO, SE1->E1_HIST, SE1->E1_EMISSAO,  SE1->E1_MOEDA }


If (cPaisLoc == "COS" .Or. (Alltrim(cTipoDoc) = "NF" .OR. "ND"$ Alltrim(cTipoDoc)) ) .and. nValAbat > 0


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gerar Título de Abatimento de Retenção (TIPO="IV-" ou "IR-")                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	aAbatimento := {}
	AADD(aAbatimento , {"E1_PREFIXO", 		aDadosTit[1]            							, NIL})
	AADD(aAbatimento , {"E1_NUM"    , 	   	aDadosTit[2]			    						, NIL})
	AADD(aAbatimento , {"E1_PARCELA",		aDadosTit[3]            							, NIL})
	If cPaisLoc != "COS"
		Do Case
		Case cTipoRet	=		"I"
		   AADD(aAbatimento , {"E1_TIPO"   , 	MVIVABT	         									, NIL})

		Case cTipoRet	=	   "R"

			AADD(aAbatimento , {"E1_TIPO"   , 	MVIRABT	         									, NIL})
		EndCase
	Else
		AADD(aAbatimento , {"E1_TIPO"   , 	cTpAbt	         									, NIL})
	EndIf
	AADD(aAbatimento , {"E1_CLIENTE", 		aDadosTit[6]            							, NIL})
	AADD(aAbatimento , {"E1_LOJA"   , 		aDadosTit[7]            							, NIL})
	If cPaisLoc == "EQU"  //PARA PAIS EQUADOR O IV- sempre gravara na moeda 1
		AADD(aAbatimento , {"E1_MOEDA"  , 		1       											, NIL})
	Else
		AADD(aAbatimento , {"E1_MOEDA"  , 		aDadosTit[12]       								, NIL})
	EndIf
	AADD(aAbatimento , {"E1_VALOR"  , 		nValAbat             								, NIL})
	AADD(aAbatimento , {"E1_VLCRUZ" , 		nValAbat             								, NIL})
	AADD(aAbatimento , {"E1_NATUREZ", 		aDadosTit[5]            							, NIL})
	AADD(aAbatimento , {"E1_EMISSAO", 		aDadosTit[11]           							, NIL})
	AADD(aAbatimento , {"E1_VENCTO" , 		aDadosTit[09]           							, NIL})
	AADD(aAbatimento , {"E1_VENCREA", 		DataValida(aDadosTit[09],.T.) 						, NIL})
	AADD(aAbatimento , {"E1_VENCORI", 		DataValida(aDadosTit[09],.T.) 						, NIL})
	AADD(aAbatimento , {"E1_EMIS1"  , 		dDataBase               							, NIL})
	AADD(aAbatimento , {"E1_HIST"   , 		"ABATIMIENTO DE RETENCION"  						, NIL})
	AADD(aAbatimento , {"E1_ORIGEM" , 		"FINA087A"             								, NIL})

	lMsErroAuto := .F.
	lMsHelpAuto := .T.

	MSExecAuto({|x, y| FINA040(x, y)}, aAbatimento, 3)
	If lMsErroAuto
		lOk := .F.
		MostraErro()
	ElseIf 	cPaisLoc $ "DOM|COS"
		RecLock("SE1", .F. )
		SE1->E1_TIPO := cTpAbt
		MsUnlock()
    EndIf
EndIf

//Recuperar as areas
RestArea(aArea)

Return lOk


//-----------------------------------------------------------------------------------------------------
/*/{Protheus.doc} FGERTAXACP

Gera  titulo de taxa no Contas a Pagar - Localizações.
Arquivo anterior: FINXFUN.PRX


@Author	Paulo Leme
@since	15/08/2011
/*/
//-----------------------------------------------------------------------------------------------------
Function fGerTaxaCP(cPrefOri, cNumTitOri, cParcOri, cTipoOri, cFornecOri, cLojaOri, nValTaxa, cOrdenPago, dVencto, cImposto, nMoedaRet, cFornImp, cLojaImp,cCodApro)
Local aArea		:= {}
Local aAreaSA2 	:= {}
Local aAreaSE2 	:= {}
Local aAreaSX5	:= {}
Local cFilSX5		:= xFilial("SX5")
Local cFiltroSE2	:= ""
Local nRegSE2		:= 0
Local aImposto	:= {}
Local aDadosTit 	:= {}
Local lOk 			:= .T.
Local cSE2Filter 	:= " "
Local cTitPai		:= ""
Local nTamCod		:= TamSx3("A2_COD")[1]
Local aTipos		:= {}

Local cPrefImp	:= ""
Local cNumImp		:= ""
Local cNatImp		:= ""
Local cTipoImp	:= ""
Local cParcImp	:= ""

Local cTipForn	:= ""

DEFAULT nMoedaRet := 1
DEFAULT cFornImp  := GETMV("MV_UNIAO",.T.,"FISCO")
DEFAULT cLojaImp  := PadR( "00", TamSX3( "A2_LOJA" )[1], "0" )
DEFAULT cCodApro  := ""

cFornImp	:= Substr(cFornImp + Space(nTamCod),1,nTamCod)

//Salvar Areas
aArea:=GetArea()
aAreaSE2:=SE2->(GetArea())
aAreaSX5:=SX5->(GetArea())

If cPaisLoc $ "ARG|COS"
	cPrefImp	:= cImposto
	cNumImp	:= cOrdenPago
Else
	cPrefImp	:= cPrefOri
	cNumImp	:= cNumTitOri
	cTitPai	:= cPrefOri+cNumTitOri+cParcOri+cTipoOri+cFornecOri+cLojaOri
EndIf

If cPaisLoc == "ARG"
	DbSelectArea("SX5")
	aAreaSX5 := SX5->(GetArea())
	If SX5->(DbSeek( cFilSX5 + "05" + cImposto) )
		cTipoImp := AllTrim(SX5->X5_CHAVE)
	EndIf
EndIf

If !Empty(cTipoImp)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria o fornecedor, caso nao exista		   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	//Valida o tipo de fornecedor padrao para cada fornecedor
	Do Case
		Case cPaisLoc == "ARG"
			cTipForn := "X" //Isento
		Case cPaisLoc == "COS"
			cTipForn := "3" //Cont. Comum
		Otherwise
			cTipForn := "J" //Juridico
	End Case

	dbSelectArea("SA2")
	aAreaSA2 := SA2->(GetArea())
	SA2->(DbSetOrder(1))  //A2_FILIAL+A2_COD+A2_LOJA
	If !SA2->(dbSeek(xFilial("SA2")+cFornImp+cLojaImp))
		SA2->(Reclock("SA2",.T.))
		Replace A2_FILIAL	With xFilial("SA2")
		Replace A2_COD    	With cFornImp
		Replace A2_NOME		With cFornImp
		Replace A2_NREDUZ 	With cFornImp
		Replace A2_LOJA		With cLojaImp
		Replace A2_MUN		With "."
		Replace A2_EST		With SuperGetMv("MV_ESTADO")
		Replace A2_BAIRRO		With "."
		Replace A2_END 		With "."
		Replace A2_TIPO		With cTipForn
		SA2->(MsUnLock())
	EndIf
	RestArea(aAreaSA2)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Cria a natureza caso nao exista 	       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !Empty(cImposto)
		dbSelectArea("SED")
		cNatImp := Alltrim(cImposto)
		cNatImp := cNatImp + Space(10-Len(cNatImp))
		If !(dbSeek(xFilial("SED")+cNatImp))
			RecLock("SED",.T.)
			Replace ED_FILIAL  	With xFilial("SED")
			Replace ED_CODIGO  	With cNatImp
			Replace ED_USO 		With "2"
			Replace ED_DESCRIC 	With cImposto
			Replace ED_TIPO		With "2"
			SED->(MsUnlock())
		EndIf
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Valida o numero da próxima parcela 	       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nRegSE2 := SE2->(Recno())
	cFiltroSE2 := SE2->(DbFilter())
	SE2->(dbClearFilter())

	dbSelectArea("SE2")
	SE2->(dbSetOrder(6))
	SE2->(dbGoTop())
	If SE2->(dbSeek(xFilial("SE2")+PadR(cFornImp,TamSx3("E2_FORNECE")[1])+cLojaImp+cPrefImp+cNumImp))
		While !SE2->(Eof()) .And. SE2->(E2_FORNECE+E2_LOJA+E2_PREFIXO+E2_NUM) == PadR(cFornImp,TamSx3("E2_FORNECE")[1])+cLojaImp+cPrefImp+cNumImp
			If SE2->E2_TIPO == cTipoImp
				cParcImp := SE2->E2_PARCELA
			EndIf
			SE2->(dbSkip())
		EndDo
	EndIf

	If Empty(cParcImp)
		cParcImp := PadR("1",TamSx3("E2_PARCELA")[1],"0")
	Else
		cParcImp := Soma1(cParcImp)
	EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gerar Título Taxa de Retenção (por exemplo: Prefixo="IV-","IR-",etc...)     	  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aImposto := {}
	AADD(aImposto , {"E2_PREFIXO", 	cPrefImp           				, NIL})
	AADD(aImposto , {"E2_NUM"    , 	cNumImp			    			, NIL})
	AADD(aImposto , {"E2_PARCELA",	cParcImp			      			, NIL})
	AADD(aImposto , {"E2_TIPO"   , 	cTipoImp		     	  		  	, NIL})
	AADD(aImposto , {"E2_FORNECE", 	cFornImp	            			, NIL})
	AADD(aImposto , {"E2_LOJA"   , 	cLojaImp	            			, NIL})
	AADD(aImposto , {"E2_VALOR"  , 	nValTaxa             			, NIL})
	AADD(aImposto , {"E2_VLCRUZ" , 	nValTaxa             			, NIL})
	AADD(aImposto , {"E2_NATUREZ", 	cNatImp		            		, NIL})
	AADD(aImposto , {"E2_EMISSAO", 	dDataBase               			, NIL})
	AADD(aImposto , {"E2_VENCTO" , 	dVencto           				, NIL})
	AADD(aImposto , {"E2_VENCREA", 	DataValida(dVencto,.T.) 			, NIL})
	AADD(aImposto , {"E2_VENCORI", 	DataValida(dVencto,.T.) 		   	, NIL})
	AADD(aImposto , {"E2_EMIS1"  , 	dDataBase               			, NIL})
	AADD(aImposto , {"E2_MOEDA"  , 	nMoedaRet      					, NIL})
	If !Empty(cTitPai)
		AADD(aImposto , {"E2_TITPAI"  , cTitPai      					, NIL})
	EndIf
	If !Empty(cOrdenPago)
		AADD(aImposto , {"E2_ORDPAGO", 	cOrdenPago		       		, NIL})
	EndIf
	AADD(aImposto , {"E2_HIST"   	, 	STR0010				, NIL})		//" Taxa Retenção"
	AADD(aImposto , {"E2_ORIGEM" 	, 	"FINA850"						, NIL})
	If !Empty(cCodApro)
		AADD(aImposto , {"E2_CODAPRO" , cCodApro		       		, NIL})
	EndIf

	lMsErroAuto := .F.
	lMsHelpAuto := .T.

	MSExecAuto({|x, y| FINA050(x, y)}, aImposto, 3)
	If lMsErroAuto
		lOk := .F.
		MostraErro()
	EndIf

	//Recupero Filtro do SE2
	dbSelectArea("SE2")
	Set Filter To &cFiltroSE2

	SE2->(dbGoTo(nRegSE2))

	//Recuperar as areas
	RestArea(aAreaSE2)
	RestArea(aArea)
EndIf

RestArea(aAreaSX5)

Return lOk





/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±                                                                         ±±
±±            Funcoes retiradas do arquivo MATXATU.PRX                     ±±
±±                                                                         ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

//-----------------------------------------------------------------------------------------------------
/*/{Protheus.doc} PARCIMPOSTO

Calcula a parcela de titulos de impostos, IR, PIS, COFINS e CSLL.
Arquivo anterior: MATXATU.PRX


@Author	Claudio D. de Souza
@since	11/12/2003
/*/
//-----------------------------------------------------------------------------------------------------
Function ParcImposto(cPrefixo,cNum,cTipoE2,lIRPFBaixa,cForLojISS,lIR)
Local aArea	:= GetArea()
Local aAreaSE2 := SE2->(GetArea())
Local cParcela
Local cAlias 
Local cChave := ""
Local aTamParc := TamSx3("E2_PARCELA")
Local lPCCBaixa := SuperGetMv("MV_BX10925",.T.,"2") == "1"  
Local cSavFilter // Declarar variavel para evitar problemas quando existir filtro
Local cUniao	   := If(! EMPTY(GetMV("MV_UNIAO")),GetMV("MV_UNIAO"),'UNIAO') 
 
Default lIRPFBaixa := .F.
Default cForLojISS := Pad(GetMv("MV_MUNIC"),Len(SA2->A2_COD))+PadR( "00", Len( SE2->E2_LOJA ), "0" ) 
Default lIR := .F.

If Select("__SE2") == 0
	dbSelectArea("SE2")
	cSavFilter := dbFilter()
	dbClearFilter()
	cAlias := "SE2"
Else
	cAlias := "__SE2"
EndIf
cParcela := STRZERO(1,aTamParc[1])
While ( .T. )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ VerIfica se ja' ha' titulo de IMPOSTO com esta numera‡„o ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DbSelectArea(cAlias)
	DbSetOrder(1)
	If cTipoE2 == "ISS"
		cChave := xFilial("SE2")+cPrefixo+cNum+cParcela+"ISS"+cForLojISS	
	ElseIf lIR
		cChave := xFilial("SE2")+cPrefixo+cNum+cParcela+Iif(cTipoE2 $ MVPAGANT+"#"+MV_CPNEG .And. (!lIRPFBaixa),MVTXA,MVTAXA)+PadR(cUniao,6)	
	Else
		cChave := xFilial("SE2")+cPrefixo+cNum+cParcela+Iif(cTipoE2 $ MVPAGANT+"#"+MV_CPNEG .And. (! lPCCBaixa .And. !lIRPFBaixa),MVTXA,MVTAXA)+PadR(cUniao,6)
	Endif

	If DbSeek(cChave)
		cParcela := Soma1( cParcela,,.T.)
		Loop
	EndIf
	Exit
Enddo

If cAlias=="SE2" .And. !Empty( cSavFilter ) 
	dbSelectArea("SE2")
	DbSetFilter({||&(cSavFilter)},cSavFilter)
EndIf

RestArea(aArea)
RestArea(aAreaSE2)
Return cParcela


//-----------------------------------------------------------------------------------------------------
/*/{Protheus.doc} FGRVPCCREC

Efetua a gravacao dos titulos de impostos PIS, COFINS e CSLL (CR na Baixa). FINA040/FINA110/FINA330/FINXATU.
Arquivo anterior: MATXATU.PRX


@Author	MAuricio Pequim Jr.
@since	18/10/2014
/*/
//-----------------------------------------------------------------------------------------------------
Function FGrvPccRec(nPis,nCofins,nCsll,nRegSe1,lInclusao,lRtPICFCS,cSeq,cOrigem,nMoeda)

//Controla o Pis Cofins e Csll na baixa (1-Retem PCC na Baixa ou 2-Retem PCC na Emissão(default))
Local lPccBxCr			:= FPccBxCr()
Local cPrefixo	:= ""
Local cNum		:= ""
Local cParcela,dEmissao,dVencto,dVencRea,dEmis1
Local cTitPai := SE1->(E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO+E1_CLIENTE+E1_LOJA)
Local aArea	:= GetArea()    
Local cFil	:= cFilial

DEFAULT cOrigem 	:= Space(8)
DEFAULT lRtPICFCS:= .T. 
DEFAULT nMoeda := 1
DEFAULT lInclusao := .T.

dBaixa := If(Type("dBaixa") != "D",dDataBase,dBaixa)
 
SE1->(dbGoto(nRegSe1))

SA1->(dbSetOrder(1))
SA1->(MsSeek(xFilial("SA1")+SE1->(E1_CLIENTE+E1_LOJA)))


If cPaisLoc=="BRA".And. !( SE1->E1_TIPO $ MVABATIM+"/PIS#COF#CSL")
  	cFil            := SE1->E1_FILIAL
	cPrefixo		:= SE1->E1_PREFIXO
	cNum			:= SE1->E1_NUM
	cTipoE1			:= SE1->E1_TIPO
	cParcSe1		:= SE1->E1_PARCELA
	dEmissao		:= SE1->E1_EMISSAO
	dEmis1			:= SE1->E1_EMIS1
	dVencto			:= SE1->E1_EMISSAO
	dVencRea		:= SE1->E1_EMISSAO
	cLa				:= SE1->E1_LA
	cCLiente		:= SE1->E1_CLIENTE
	cLoja			:= SE1->E1_LOJA
	cNomCli			:= SE1->E1_NOMCLI
	cFilOrig		:= SE1->E1_FILORIG
	//Se for tratado o imposto pela baixa
	If lPccBxCr .and. !lInclusao
		dEmissao  := dBaixa
		dEmis1	  := dDataBase
		dVctoReal := dBaixa  
		dVencto	  := dBaixa
	    dVencRea  := dBaixa
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gera titulo de PIS                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nPis > 0 .And. lRtPICFCS 
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria a natureza PIS caso nao exista        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("SED")
		cNatureza := Pad(SuperGetMV("MV_PISNAT"),10)
		If ( ! DbSeek( cFilial + cNatureza ) )
			RecLock("SED",.T.)
			SED->ED_FILIAL  := cFilial
			SED->ED_CODIGO  := cNatureza
			SED->ED_CALCIRF := "N"
			SED->ED_CALCISS := "N"
			SED->ED_CALCINS := "N"
			SED->ED_CALCCSL := "N"
			SED->ED_CALCCOF := "N"
			SED->ED_CALCPIS := "N"
			SED->ED_DESCRIC := "PIS"
			SED->ED_TIPO	:= "2"
			MsUnlock()
			FKCOMMIT()
		EndIf
		
		If lPccBxCr .and. dDataBase >= dLastPcc
			dVencRea := F050VImp("PIS",SE2->E2_EMISSAO,SE2->E2_EMIS1,dBaixa) // Calcula o vencimento do imposto
		EndIf

		cParcela := ParcImpRec(cPrefixo,cNum,"PIS")
		RecLock("SE1",.T.)
		SE1->E1_FILIAL  := cFil
		SE1->E1_PREFIXO := cPrefixo
		SE1->E1_NUM     := cNum
		SE1->E1_PARCELA := cParcela
		SE1->E1_TIPO    := "PIS"
		SE1->E1_EMISSAO := dEmissao
		SE1->E1_EMIS1   := dDataBase
		SE1->E1_VALOR   := nPis
		SE1->E1_VENCTO  := dVencRea
		SE1->E1_VENCREA := dVencRea
		SE1->E1_VENCORI := dVencRea
		SE1->E1_CLIENTE := cCliente
		SE1->E1_LOJA    := cLoja
		SE1->E1_NOMCLI  := cNomCli
		SE1->E1_MOEDA   := nMoeda
		SE1->E1_VLCRUZ  := Round(NoRound(xMoeda(SE1->E1_VALOR,nMoeda,1,SE1->E1_EMISSAO,MsDecimais(1)+1),MsDecimais(1)+1),MsDecimais(1))
		SE1->E1_ORIGEM  := Upper(cOrigem)
		SE1->E1_NATUREZ := cNatureza
		SE1->E1_LA      := cLa
		SE1->E1_SALDO   := 0 // nPis
		SE1->E1_STATUS  := "B"
		SE1->E1_BAIXA   := dBaixa

		If lPccBxCr
			SE1->E1_SEQBX  := cSeq				
			SE1->E1_HIST	:= "Desconto - Pis"
		Endif

		SE1->E1_FILORIG := CriaVar("E1_FILORIG",.T.)	
		SE1->E1_TITPAI := cTitPai
		SE1->E1_FILORIG := cFilOrig
		
		MsUnlock()
		FKCOMMIT()

		If ExistBlock("F040PIS")
			Execblock("F040PIS",.F.,.F.,nRegSe1)
		EndIf

	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gera titulo de COFINS                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nCofins > 0 .And. lRtPICFCS 
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria a natureza COFINS caso nao exista     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("SED")
		cNatureza := Pad(SuperGetMV("MV_COFINS"),10)
		If ( ! DbSeek( cFilial + cNatureza ) )
			RecLock("SED",.T.)
			SED->ED_FILIAL  := xFilial()
			SED->ED_CODIGO  := cNatureza
			SED->ED_CALCIRF := "N"
			SED->ED_CALCISS := "N"
			SED->ED_CALCINS := "N"
			SED->ED_CALCCSL := "N"
			SED->ED_CALCCOF := "N"
			SED->ED_CALCPIS := "N"
			SED->ED_DESCRIC := "COFINS"
			SED->ED_TIPO	:= "2"
			MsUnlock()
			FKCOMMIT()
		EndIf

		cParcela := ParcImpRec(cPrefixo,cNum,"COF")
		RecLock("SE1",.T.)
		SE1->E1_FILIAL  := cFil
		SE1->E1_PREFIXO := cPrefixo
		SE1->E1_NUM     := cNum
		SE1->E1_PARCELA := cParcela
		SE1->E1_TIPO    := "COF" 
		SE1->E1_EMISSAO := dEmissao
		SE1->E1_EMIS1   := dDataBase
		SE1->E1_VALOR   := nCofins
		SE1->E1_VENCTO  := dVencRea
		SE1->E1_VENCREA := dVencRea
		SE1->E1_VENCORI := dVencRea
		SE1->E1_CLIENTE := cCliente
		SE1->E1_LOJA    := cLoja
		SE1->E1_NOMCLI  := cNomCli
		SE1->E1_MOEDA   := nMoeda
		SE1->E1_VLCRUZ  := Round(NoRound(xMoeda(SE1->E1_VALOR,nMoeda,1,SE1->E1_EMISSAO,MsDecimais(1)+1),MsDecimais(1)+1),MsDecimais(1))
		SE1->E1_ORIGEM  := Upper(cOrigem)
		SE1->E1_NATUREZ := cNatureza
		SE1->E1_LA      := cLa     
		SE1->E1_SALDO   := 0 // nCofins
		SE1->E1_STATUS  := "B"
		SE1->E1_BAIXA   := dBaixa

		If lPccBxCr
			SE1->E1_SEQBX  := cSeq				
			SE1->E1_HIST	:= "Desconto - Cofins"
		Endif

		SE1->E1_FILORIG := CriaVar("E1_FILORIG",.T.)	
		SE1->E1_TITPAI := cTitPai
		SE1->E1_FILORIG := cFilOrig

		MsUnlock()
		FKCOMMIT()

		If ExistBlock("F040COF")
			Execblock("F040COF",.F.,.F.,nRegSe1)
		EndIf

	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gera titulo de CSLL                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nCsll > 0 .And. lRtPICFCS 
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria a natureza CSLL caso nao exista       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DbSelectArea("SED")
		cNatureza  := Pad(SuperGetMV("MV_CSLL"),10)
		If ( ! DbSeek( cFilial + cNatureza ) )
			RecLock("SED",.T.)
			SED->ED_FILIAL  := cFilial
			SED->ED_CODIGO  := cNatureza
			SED->ED_CALCIRF := "N"
			SED->ED_CALCISS := "N"
			SED->ED_CALCINS := "N"
			SED->ED_CALCCSL := "N"
			SED->ED_CALCCOF := "N"
			SED->ED_CALCPIS := "N"
			SED->ED_DESCRIC := "CONTRIB.S/LUCRO LIQUIDO"
			SED->ED_TIPO	:= "2"
			MsUnlock()
			FKCOMMIT()
		EndIf

		cParcela := ParcImpRec(cPrefixo,cNum,"CSL")
		RecLock("SE1",.T.) 
		SE1->E1_FILIAL  := cFil
		SE1->E1_PREFIXO := cPrefixo
		SE1->E1_NUM     := cNum
		SE1->E1_PARCELA := cParcela
		SE1->E1_TIPO    := "CSL" 
		SE1->E1_EMISSAO := dEmissao
		SE1->E1_EMIS1   := dDataBase
		SE1->E1_VALOR   := nCsll
		SE1->E1_VENCTO  := dVencRea
		SE1->E1_VENCREA := dVencRea
		SE1->E1_VENCORI := dVencRea
		SE1->E1_CLIENTE := cCliente
		SE1->E1_LOJA    := cLoja
		SE1->E1_NOMCLI  := cNomCli
		SE1->E1_MOEDA   := nMoeda
		SE1->E1_VLCRUZ  := Round(NoRound(xMoeda(SE1->E1_VALOR,nMoeda,1,SE1->E1_EMISSAO,MsDecimais(1)+1),MsDecimais(1)+1),MsDecimais(1))
		SE1->E1_ORIGEM  := Upper(cOrigem)
		SE1->E1_NATUREZ := cNatureza
		SE1->E1_LA      := cLa     
		SE1->E1_SALDO   := 0 // nCsll
		SE1->E1_STATUS  := "B"
		SE1->E1_BAIXA   := dBaixa

		If lPccBxCr
			SE1->E1_SEQBX  := cSeq
			SE1->E1_HIST	:= "Desconto - Csll"
		Endif
 
		SE1->E1_FILORIG := CriaVar("E1_FILORIG",.T.)	
		SE1->E1_TITPAI := cTitPai
		SE1->E1_FILORIG := cFilOrig

		MsUnlock()
		FKCOMMIT()

		If ExistBlock("F040CSL")
			Execblock("F040CSL",.F.,.F.,nRegSe1)
		EndIf
	EndIf
EndIf              

RestArea(aArea)

Return


//-----------------------------------------------------------------------------------------------------
/*/{Protheus.doc} FGRVINSS

Efetua gravação do titulo de INSS (FINA050).
Arquivo anterior: MATXATU.PRX

Parametros
ExpC1 - Prefixo do título de INSS que será gravado  
ExpC2 - Numero do título de INSS que será gravado  
ExpC3 - Parcela do título de INSS que será gravado  
ExpC4 - Loja do fornecedor de INSS que será gravado (MV_FORINSS)  
ExpC5 - Rotina que originou a gravacao do título de INSS  
ExpN6 - Moeda utilizada na gravação do título de INSS   
ExpN7 - Recno da Natureza(SED) do tít original-gerador do imposto  
ExpN8 - Recno do Titulo Original (SE2) - gerador do imposto  
ExpD9 - Data de Emissao do título original - gerador do imposto  
ExpDA - Emis1 do título original - gerador do imposto   
ExpDB - Vencimento real do título original - gerador do imposto   
ExpNC - Valor do INSS já calculado - na inclusao do tit original   
ExpLE - Informa se há rateio   
ExpAF - Array do Rateio por Natureza   
ExpAG - Array do Rateio por Centro de Custo
ExpCH - E2_LA do título principal

@Author	Adrianne Furtado Andrade
@since	12/01/2009
/*/
//-----------------------------------------------------------------------------------------------------
Function FGrvINSS(cPrefixo,cNum,cParcela,cLojaImpos,cOrigem,nMoeda,nRegSED,nRegSE2,dEmissao,dEmis1,dVctoReal,nInss,;
					lRatImp,aRatSev,aRatSez,cGeraDirf,cCodRetIr,lSpbInUse,cModSpb,aRecImpos)
Local aRecINSS 		:= {}  
Local aTamParc 		:= TamSx3("E2_PARCELA")
Local cNatureza 	:= ""                  
Local dVencRea  
Local cLa
Local cTitPai		:= SE2->(E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA)
Local cCodAprov		:= SE2->E2_CODAPRO
Local cFilOrig      := SE2->E2_FILORIG
Local cTipo 		:= IIf(!Empty(SA2->A2_TIPO),SA2->A2_TIPO,"J")
Local cTpTit		:= SE2->E2_TIPO
Local aArea		:= GetArea()
Local aAreaSE2	:= SE2->( GetArea() )
Local aAreaSA2	:= SA2->( GetArea() )
Local lCallMT103 := IsInCallStack("MATA103")
Local cRETINS	:= ""
Local cTipoFor	:= ""
Local cCNPJRET	:= ""
Local cSeqBx	:= ""
Local nX			:=	1
Local lAcmPJ 	:= SuperGetMv("MV_INSACPJ",.T.,"2") == "1"  //1 = Acumula    2= Não acumula                                                
Local lInssBx 	:=	SuperGetMv("MV_INSBXCP",.F.,"2") == "1"                                       
Local cFilterSE2 := SE2->(DbFilter())
Local cCodINSS	:= SUBSTR(GetMv("MV_FORINSS"),1, TAMSX3("A2_COD")[1])
Local nLimInss   := GetMv("MV_LIMINSS",.F.,0)
Local nMinINS1 := SuperGetMv("MV_MININSS",.F.,0) 
Local nMinINS2 := SuperGetMv("MV_VLRETIN",.F.,0)
Local lInsPub :=	SuperGetMv("MV_INSPUB",,.F.) .And. nMinINS1 == 0 .And.;
					nLimInss == 0 .And. nMinINS2 == 0 //Inss Baixa com empresa publica. Neste caso os valores do inss não tem valor minimo ou maximo de retencao. 
Local cLojForn := ""
Local cNmReduz := ""

Default lSpbInUse := .F.
Default cModSpb   := ""    
Default aRecImpos := {}    

If (IsInCallStack("FINA050")) .And. lInssBx .And. !(SE2->E2_TIPO $ MVPAGANT)
	Return
Endif

If !(IsInCallStack("FINA050")) .And. lInssBx .And. cPaisLoc	==	"BRA" //Caso inss baixa está posicionado no registro da baixa que estah sendo realizada.
	cSeqBx	:=	SE5->E5_SEQ
Endif 

SE2->(DbClearFilter())

//Posiciona no SED, no SE2 e no SA2
DbGoTo(nRegSe2)
SED->(DBSeek(xFilial("SED")+SE2->E2_NATUREZ))		
SA2->(DbSeek(xFilial("SA2")+SE2->E2_FORNECE+SE2->E2_LOJA))
If SA2->A2_TIPO == "J"
	cGeraDirf  := "2"
	cCodRetIr  := ""
EndIf
	
If !lInssBx
	VerInssCalc(SA2->A2_COD,SA2->A2_LOJA,SA2->A2_NREDUZ,dEmissao,dVctoReal,@aRecINSS)
EndIf    

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria o Fornecedor, caso nao exista 		  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SA2")
If !(MsSeek(xFilial()+cCodINSS+Space(Len(A2_COD)-Len(cCodINSS))+cLojaImpos))
	Reclock("SA2",.T.)
	SA2->A2_FILIAL	:= xFilial("SA2")
	SA2->A2_COD		:= cCodINSS
	SA2->A2_LOJA	:= If(Alltrim(cLojaImpos)<>"",cLojaImpos,PadR("00",TamSX3("A2_LOJA")[1],"0"))
	SA2->A2_NOME	:= "Instituto Nacional de Previdencia Social"
	SA2->A2_NREDUZ	:= "INPS"
	SA2->A2_BAIRRO	:= "."
	SA2->A2_MUN		:= "."
	SA2->A2_EST		:= SuperGetMv("MV_ESTADO")
	SA2->A2_END		:= "."
	SA2->A2_TIPO	:= "J"
	MsUnlock()
	FKCOMMIT()
EndIf

cLojForn := SA2->A2_LOJA
cNmReduz := SA2->A2_NREDUZ  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria a natureza INSS caso nao exista		  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cNatureza	:= &(GetMv("MV_INSS"))
cNatureza	:= cNatureza+Space(10-Len(cNatureza))
DbSelectArea("SED")
If !DbSeek(cFilial+cNatureza)
	RecLock("SED",.T.)
	SED->ED_FILIAL  := cFilial
	SED->ED_CODIGO  := cNatureza
	SED->ED_CALCIRF := "N"
	SED->ED_CALCISS := "N"
	SED->ED_CALCINS := "N"
	SED->ED_CALCCSL := "N"
	SED->ED_CALCCOF := "N"
	SED->ED_CALCPIS := "N"
	SED->ED_DESCRIC := "RETENCAO P/ SEGURIDADE SOCIAL"
	SED->ED_TIPO	:= "2"
	MsUnlock()
	FKCOMMIT()
EndIf
DbGoTo(nRegSED)

cParcela := STRZERO(1,aTamParc[1])
DbSelectArea("SE2")
DbSetOrder(1)
While .T.
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ VerIfica se ja' ha' titulo de INSS com esta numera‡„o ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If (DbSeek(cFilial+cPrefixo+cNum+cParcela+If(SE2->E2_TIPO$MVPAGANT,"INA",MVINSS)+PadR(GetMv("MV_FORINSS"),6)))
		cParcela := Soma1( cParcela,,.t. )
		Loop
	EndIf
	Exit
End

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava a parcela do INSS no titulo pai fazendo ³
//³ a amarracao titulo x titulo INSS			  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbGoTo( nRegSe2 )
Reclock( "SE2" , .F. )
SE2->E2_PARCINS := cParcela
SE2->E2_PRETINS := " " // PRET = " " - Retido nele mesmo.
SE2->(MsUnlock())            
cLa := SE2->E2_LA					

// Calcula o vencto do imposto
dVencRea := F050VIMP("INSS",dEmissao,dEmis1,dVctoReal,,cTipo)
	
	//Retenção INSS
	SE2->(dbSetOrder(1))
	If SE2->(dbSeek(xFilial("SE2")+cTitPai))

		cRETINS := SE2->E2_RETINS
	
		cTipoFor 	:= ALLTRIM(Posicione( "SA2", 1, xFilial("SA2") +SE2->E2_FORNECE+SE2->E2_LOJA, "A2_TIPO"))
	
		If cTipoFor == "J"
			cCNPJRET := GetAdvFval("SA2","A2_CGC",xFilial("SA2")+SE2->E2_FORNECE+SE2->E2_LOJA,1,"")
		Else
			cCNPJRET := If(cTipoFor == "J", GetAdvFval("SA2","A2_CGC",xFilial("SA2")+cForPai+cLojPAi,1,""), SM0->M0_CGC)
		EndIf
		
	EndIF
	DbGoTo( nRegSe2 )
RecLock("SE2",.T.)
SE2->E2_FILIAL  := xFilial()
SE2->E2_PREFIXO := cPrefixo
SE2->E2_NUM 	 := cNum
SE2->E2_PARCELA := cParcela
SE2->E2_TIPO	 := IF(cTpTit$MVPAGANT .AND. SED->ED_RINSSPA == "1" .And. !lInssBx ,"INA",MVINSS)
SE2->E2_EMISSAO := dEmissao
SE2->E2_VALOR	 := nInss
SE2->E2_VENCREA := dVencrea
SE2->E2_SALDO	 := nInss
SE2->E2_VENCTO  := dVencRea
SE2->E2_VENCORI := dVencRea
SE2->E2_MOEDA	 := If(cPaisLoc=="BRA",1,nMoeda)
SE2->E2_EMIS1	 := dDataBase
SE2->E2_FORNECE := GetMv("MV_FORINSS")
SE2->E2_VLCRUZ  := Round( SE2->E2_VALOR, MsDecimais(1) )
SE2->E2_LOJA	 := cLojForn
SE2->E2_NOMFOR  := cNmReduz
SE2->E2_ORIGEM  := cOrigem
SE2->E2_NATUREZ := cNatureza
SE2->E2_LA      := cLA			// Herda do principal
If cPaisLoc == "BRA"			
	SE2->E2_DIRF    := cGeraDirf
	SE2->E2_CODRET  := cCodRetIr
Endif	

	SE2->E2_RETINS := cRETINS
	SE2->E2_CNPJRET := cCNPJRET
If lSpbInUse
	Replace	SE2->E2_MODSPB with cModSpb
Endif

SE2->E2_FILORIG := cFilorig //filial origem do titulo pai

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava os dados do titulo de origem do imposto se existir o campo no SE2 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SE2->E2_TITPAI := cTitPai
SE2->E2_CODAPRO := cCodAprov

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza o campo E2_MULTNAT = '1' para que seja possivel a        ³
//³ visualizacao do roteio atraves da rotina FINA050 (FA050Rateio)    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRatImp .And. lCallMT103 .And. SuperGetMV("MV_MULNATP",.F.,.F.) 
	SE2->E2_MULTNAT := "1"
EndIf	

If !Empty(cSeqBx)  
	SE2->E2_SEQBX	:=	cSeqBx
Endif
SE2->(MsUnlock())
FKCOMMIT()		

AADD(aRecImpos,{"SE2",Recno()})

If ExistBlock("F050INS")
	Execblock("F050INS",.F.,.F.,nRegSE2)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava lançamento do imposto INSS no SIGAPCO se a rotina foi chamada do contas a pagar ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ("FINA050" $ cOrigem .And. !lInssBx) .Or. ( ("FINA080" $ cOrigem) .And. lInssBx)    
		PCODetLan("000002","07","FINA050")
	EndIf	
	// Se rateia os impostos, grava o rateio multipla natureza/centro de custo
	If lRatImp
		// Grava SEV e SEZ dos impostos, baseado nos percentuais do rateio do titulo principal
		GrvSevSezImp(aRatSev,aRatSez,SE2->E2_PARCELA, SE2->E2_TIPO, SE2->E2_FORNECE, SE2->E2_LOJA, SE2->E2_VALOR) 
	Else
		AtuSldNat(SE2->E2_NATUREZ, SE2->E2_VENCREA, SE2->E2_MOEDA, "2", "P", SE2->E2_VALOR, SE2->E2_VLCRUZ, If(SE2->E2_TIPO $ MVABATIM,"-","+"))
	Endif	

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Gravacao do SFQ 						   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lInsPub //Para inss na baixa em empresa publica nao tem valores de acumulacao. 
	If lInssBx .And. (FunName()<> "FINA050") .Or. (FunName() == "FINA050" .And. cTpTit$MVPAGANT)//Inss Baixa				
		If Len(aRecnoINSS) > 0
			aRecINSS	:=	FGrvInsSe5(aRecnoINSS,nRegSE2,nInss,cTipo)						
		Endif
			                                                               
		SE2->(Dbgoto(nRegSe2))
		SA2->(DbSeek(xFilial("SA2")+SE2->E2_FORNECE+SE2->E2_LOJA))
			          
		//Pessoa juridica com cumulatividade ou pessoa fisica.
		If (SA2->A2_TIPO == "J" .And. lAcmPJ) .Or. SA2->A2_TIPO	== "F"				
			For nX:= 1 To Len(aBordINSS)//Titulos que possuem bordero e estao pendentes de retencao.
			    Aadd(aRecINSS,aBordINSS[nX])
			Next						                                                        
		Endif

		If Len(aRecINSS) > 0 
			FGrvSFQ("SE5",nRegSE2,aRecINSS, "INS") 						
		Endif			
	Else 
		If lInssBx				
			FGrvSFQ("SE5",nRegSE2,aRecINSS, "INS") 									
		Else
			FGrvSFQ("SE2",nRegSE2,aRecINSS, "INS") 		
		Endif	
	Endif
Endif			
DbSelectArea( "SE2" )

Set Filter to &cFilterSE2

DbGoTo( nRegSE2 )
Reclock( "SE2" , .F. )
If cPaisLoc=="BRA"	
	SE2->E2_DIRF    := "2"	 // Desmarca titulo principal, pois apenas o titulo de  imposto vai para DIRF
	//Titulo de Pessoa Juridica com natureza para retem somente Inss.
	If  !Empty(SE2->E2_CODRET) .And. SA2->A2_TIPO="J" .And.;
			SED->ED_CALCIRF $ "N " .And. SED->ED_CALCISS $ "N " .And. ;
			SED->ED_CALCCSL $ "N " .And. SED->ED_CALCCOF $ "N " .And. SED->ED_CALCPIS $ "N " 
		 SE2->E2_DIRF	:=	"1"	
	Endif 
Endif											 
MsUnlock()     		

RestArea( aAreaSA2 )
RestArea( aAreaSE2 )
RestArea( aArea )	
	
Return


//-----------------------------------------------------------------------------------------------------
/*/{Protheus.doc} FA050TABIR

Efetua gravação do titulo de INSS (FINA050).
Arquivo anterior: MATXATU.PRX

@Author	Wagner Xavier
@since	05/03/1993
/*/
//-----------------------------------------------------------------------------------------------------
Function Fa050TabIr( nValTitulo )
Local nValor:=0,nHdlIrf,nBytes:=0,nTamArq,aTabela:={},lTabela:=.f.,i
Local nLimInss := GetMv("MV_LIMINSS",.F.,0)
Local lDedIns	 := (SuperGetMv("MV_INSIRF",.F.,"2") == "1")
Local lComisVend:= FunName()=="MATA530" 
Local lRound := GetNewPar( "MV_RNDIRF", .T. ) //Arredonda valor do imposto.
Local lFINA050	:= FunName() $ "FINA050" .or. (FwIsInCallStacK("Fin750050"))
Local cCampoNAT	:= IIF( lFINA050, "M->E2_NATUREZ", "SE2->E2_NATUREZ" )
Local cCampoFOR	:= IIF( lFINA050, "M->E2_FORNECE", "SE2->E2_FORNECE" )
Local lAluguel	:= 	.T. /*Posicione("SED",1,xFilial("SED") + &(cCampoNAT),"ED_ALUGUEL") == "1" .and. ;
					Posicione("SA2",1,xFilial("SA2") + &(cCampoFOR),"A2_TIPO") == "F" .and. ; 
					Posicione("SA2",1,xFilial("SA2") + &(cCampoFOR),"A2_CALCIRF") == "2"*/
Local lRet		:= .T.

If lFINA050
	If Alltrim(M->E2_TIPO) $ MVPAGANT
		lRet := .F.
	Endif
Endif
If lRet	
	If Type( "nJuros" ) == "U"
		nJuros := 0
	EndIf
	If Type( "nMulta" ) == "U"
		nMulta := 0
	EndIf
	If Type( "nMoedaBco" ) == "U"
		nMoedaBco := 0
	EndIf
	If !FwIsInCallStack("FA241Borde")
		nJuros := IIF(nJuros==0,fa080Juros(nMoedaBco),nJuros)
	EndIf
	If lAluguel
		nValTitulo += nJuros + nMulta + SE2->(E2_ACRESC - E2_DECRESC)
	Endif
Endif              

If SED->ED_JURCAP == "1" .And. SA2->A2_TIPO =="F"    
	nValor:=(nValTitulo*(SED->ED_PERCIRF/100))
eLSE
nHdlIrf:=FOPEN("SIGAADV.IRF",64)
If nHdlIrf<0
	Help(" ",1,"TABIRRF")
	Return 0
EndIf

nTamArq:=FSEEK(nHdlIrf,0,2)
FSEEK(nHdlIrf,0,0)			 // Volta para inicio do arquivo

While nBytes<nTamArq
	xBuffer:=Space(40)
	FREAD(nHdlIrf,@xBuffer,40)
	AADD(aTabela,{Val(SubStr(xBuffer,1,15)),Val(SubStr(xBuffer,17,6)),Val(SubStr(xBuffer,24,15))})
	nBytes+=40
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Este If Len(atabela) == 5 foi colocado pois o txt gravado pelo  ³
	//³ windows dava uma dIferen‡a no registro do End of file, gerando  ³
	//³ uma linha a mais no arquivo TXT.										  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Len( aTabela ) == 5
		Exit
	EndIf
End

nValor := 0

For i = 1 to Len(aTabela)
	If !lTabela
		If nValTitulo<=aTabela[i][1] .or. i = Len(aTabela)
		  If lDedIns .And. lComisVend
			    nValor:= nValTitulo-nLimInss
			    nValor:= nValor*aTabela[i][2]/100
			    nValor:= nValor-aTabela[i][3]
			    nValor := NoRound(nValor, MsDecimais(2))		
		  Else	
			   If lRound
			   		nValor:= Round(nValTitulo*Iif(aTabela[i][2]>0,aTabela[i][2],0)/100,2)-aTabela[i][3]
			   	Else
			   		nValor:= NoRound(nValTitulo*Iif(aTabela[i][2]>0,aTabela[i][2],0)/100)-aTabela[i][3]
			   	Endif	
         Endif  	
			lTabela:=.T.
		EndIf
	EndIf
Next

FCLOSE(nHdlIrf)        

eNDIF
nValor := IIF(nValor<0,0,nValor)
Return(nValor)

/*/{Protheus.doc} ResetRaRtImp
Limpa variavel static.
@Author William Matos
@since	20/03/2015
/*/
Function ResetRaRtImp() 
aRaRtImp    := {}
Return


//-------------------------------------------------------------------
/*/{Protheus.doc}newMinPcc
Cálculo do PCC(Pis, Cofins, Csll) de acordo com a Lei 13.137

@param dRef - Data de Referencia 
@param nValor - Valor de Referencia
@param cNatur - Codigo da Natureza
@param cCart - Carteira P = Pagar, R = Receber
@param cCliFor - Codigo do Cliente/Fornecedor + Loja
 
@return aDadosRef[1] -  Retorna se foi recalculado.
 		 aDadosRef[2] -  PIS calculado
 		 aDadosRef[3] -  COFINS calculado
 		 aDadosRef[4] -  CSLL calculado

@author Caique Ferreira
@since  01/07/2015
/*/
//-------------------------------------------------------------------

Function newMinPcc(dRef, nValor,cNatur,cCart,cCliFor, nIss, nIns, nIrf, lMin, lIgnrOrg )

Local aAmb			:= getArea()
Local aAmbCF		:= IIF(cCart == "P", SA2->(getArea("SA2")), SA1->(getArea("SA1")))
Local aAmbSed 	:= SED->(getArea("SED"))
Local aDadosRef 	:= Array(4)
Local nCsl			:= 0
Local nPis			:= 0
Local nCof			:= 0
Local nVlrMin		:= SuperGetMv("MV_VL13137", .T., 10 ) // Parametro do minimo
Local lVerMin		:= .F.
Local lRecPis		:= .F.
Local lRecCof		:= .F.
Local lRecCsl		:= .F.
Local lEmpPublic	:= SuperGetMv("MV_ISPPUBL" ,.T.,"2") == "1"
Local lPCCBaixa		:= IIF(cCart == "P", SuperGetMv("MV_BX10925",.T.,"2") == "1", SuperGetMv("MV_BR10925",.T.,"2") == "1")
Local lCalcIssBx	:= IIF(cCart == "P",IIF(lIsIssBx, IsIssBx("P"),SuperGetMV("MV_MRETISS",.T.,"1") == "2"),.F.)
Local lIRPFBaixa	:= .F.
Local lInssBx		:= IIF(cCart == "P",SuperGetMv("MV_INSBXCP",.F.,"2") == "1",.F.)
Local lBaixa		:= lPCCBaixa .And. (FwIsInCallStack("fA080Tit") .Or. FwIsInCallStack("FA080Lot") .Or. FwIsInCallStack("fA090Aut") .Or.;
		FwIsInCallStack("fA091Aut") .Or. FwIsInCallStack("fA241Borde") .Or. FwIsInCallStack("fA070Tit") .Or. FwIsInCallStack("fA070Lot") .Or.;
		FwIsInCallStack("FA110Aut") .Or. FwIsInCallStack("fa061borde") .Or. FwIsInCallStack("fA330Comp") .Or. FwIsInCallStack("FinA590") .Or.;
		FwIsInCallStack("fA200Ger"))
Local lEmissao	:= (( FwIsInCallStack("FA050Nat2") .And. (M->E2_TIPO $ MVPAGANT .Or. !lPCCBaixa)) .Or.;
		(FwIsInCallStack("FA040Natur") .And. (M->E1_TIPO $ MVRECANT .Or. !lPCCBaixa) )    )
Local lFatCom		:= FwIsInCallStack("MAPVLNFS") .OR. FwIsInCallStack("MATA103")// COLOCAR FAT POR PEDIDO MATA410....
Local lVerCalc	:= lPCCBaixa .And. (( FwIsInCallStack("FA050Nat2") .And. M->E2_TIPO <> MVPAGANT ) .Or.;
		(FwIsInCallStack("FA040Natur") .And. M->E1_TIPO <> MVRECANT  )   .Or. lFatCom ) 
Local aDadosPar	:= Array(3)
Local nTotBx		:= 0
Local cRetCli		:= ""
Local cTipoPes	:= "J"
Local nSLDRet	:= 0
Local cCliforn	:= ""
Local cLoja		:= ""
Local ctipo		:= ""
Local aPercPCC	:= Array(3)
Local nPercPIS	:= 0
Local nPercCOF	:= 0
Local nPercCSL	:= 0
Local aOutImp		:= {}
Local lRoundPis	:= SuperGetMV("MV_RNDPIS",,.F.)
Local lRoundCof	:= SuperGetMV("MV_RNDCOF",,.F.)
Local lRoundCsl	:= SuperGetMV("MV_RNDCSL",,.F.)
Local lFina330	:= FwIsInCallStack("fA330Comp")
Local lFatuComp	:= .F.
Local nParciais	:= 0 
Local nValPis	:= 0
Local nValCof	:= 0
Local nValCsl	:= 0
Local aDadosBx	:= Array(8) 
Local lContinua		:= .T.

Default nIss		:= 0
Default nIns		:= 0
Default nIrf		:= 0
Default dRef    	:= dDatabase
Default nValor  	:= 0 
Default lMin		:= .T.
Default lIgnrOrg	:= .F.

aFill(aDadosRef, 0)
aDadosRef[1] := .F.

DbSelectArea("SED")
SED->(DbSetOrder(1))
If SED->(DbSeek(xFilial("SED")+cNatur))
	If SED->ED_PERCPIS == 0 .and.  SED->ED_PERCCOF == 0 .and. SED->ED_PERCCSL  == 0
		lContinua := .F. 
		aDadosRef[1] := .T.
	EndIf
EndIf


If cPaisLoc == "BRA" .And. dRef >= cToD("22/06/2015") .And. (!lEmpPublic .Or. cCart == "R") .and. lContinua
	If cCart == "P"
		DbSelectArea("SA2")
		SA2->(DbSetOrder(1))
		SA2->(DbSeek(xFilial("SA2")+cCliFor))
		lRecPis := SA2->A2_RECPIS == "2" //Não
		lRecCof := SA2->A2_RECCOFI == "2" //Não
		lRecCsl := SA2->A2_RECCSLL == "2" //Não
		cTipoPes := SA2->A2_TIPO		
		If FwIsInCallStack("FA050Inclu")
			lVerMin := M->E2_APLVLMN <> "2" //Diferente de Não
		Else
			lVerMin := SE2->E2_APLVLMN <> "2" //Diferente de Não	
		EndIF
		If Type("aDadosImp") <> "U"
			AFill( aDadosImp, 0 )
		EndIf
		If Type("aDadosRet") <> "U"
			AFill( aDadosRet, 0 )
		EndIf
		If Type("aDadosRef") <> "U"
			AFill( aDadosRef, 0 )
			aDadosRef[1] := .F.
		EndIf

	Else 
		DbSelectArea("SA1")
		SA1->(DbSetOrder(1))
		SA1->(DbSeek(xFilial("SA1")+cCliFor))
		lRecPis := SA1->A1_RECPIS $ "S|P" 	//Sim | Empresa Pública
		lRecCof := SA1->A1_RECCOFI $ "S|P"	//Sim | Empresa Pública
		lRecCsl := SA1->A1_RECCSLL $ "S|P"	//Sim | Empresa Pública
		cTipoPes := SA1->A1_PESSOA
		cRetCli := IIf(Empty(SA1->A1_ABATIMP),"1",SA1->A1_ABATIMP)
		If FwIsInCallStack("FA040Inclu")
			lVerMin := M->E1_APLVLMN <> "2" //Diferente de Não
		Else
			lVerMin := SE1->E1_APLVLMN <> "2" //Diferente de Não
		EndIF
		If lVerMin
			If cRetCli == "2" 
				lVerMin := .F.
			ElseIf cRetCli == "3"
				lRecCsl := lRecCof := lRecPis := .F.
			EndIf
		EndIf	
	EndIf
		
	If AllTrim(cTipoPes) <> "F"
		If FwIsInCallStack("FA280Baixa") .Or. FwIsInCallStack("A460Grava") .or. FwIsInCallStack("A565Grava") .or. FwIsInCallStack("fA290Aut")
			lVerMin	:= .F.
		EndIf
		
		DbSelectArea("SED")
		SED->(DbSetOrder(1))
		SED->(DbSeek(xFilial("SED")+cNatur))
		If cCart == "P"	
			aPercPcc := GetPerPCC(cNatur,IIF(lEmissao,M->E2_ORIGEM, SE2->E2_ORIGEM),cCart,SE2->(RECNO())) 
		Else		
			aPercPcc := GetPerPCC(cNatur,IIF(lEmissao,M->E1_ORIGEM, SE1->E1_ORIGEM),cCart,SE1->(RECNO())) 
		Endif
		
		If lRecPis .And. SED->ED_CALCPIS == "S" 
			nPercPIS := aPercPCC[1]	
		EndIf
		If lRecCof .And. SED->ED_CALCCOF == "S" 
			nPercCOF := aPercPCC[2]				
		EndIf
		If lRecCsl .And. SED->ED_CALCCSL == "S" 
			nPercCSL := aPercPCC[3]				
		EndIf		
			
		If cCart == "P"	
			lFatuComp	:= (IIF(lEmissao,Alltrim(M->E2_ORIGEM), alltrim(SE2->E2_ORIGEM)) $ "MATA461|MATA460|MATA103|MATA100|FINA631") .Or. FwIsInCallStack("MAPVLNFS") .Or. FwIsInCallStack("MATA103")

			If lIgnrOrg .And. lFatuComp
				lFatuComp := .F.
			EndIf

			If lFatuComp .and. !lEmissao
				If SE2->E2_BASEPIS > 0 .or. SE2->E2_BASECOF > 0 .or. SE2->E2_BASECSL > 0
					
					If nValor == SE2->E2_BASEPIS
						nValPis := SE2->E2_BASEPIS
						nValCof := SE2->E2_BASECOF
						nValCsl := SE2->E2_BASECSL
					Else
						aDadosBx := retBxTit(cCart,SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,SE2->E2_TIPO,SE2->E2_FORNECE,SE2->E2_LOJA,"01","")
						nParciais := aDadosBx[1]
						
						nValPis := nValCof := nValCsl := nValor
						
						If nValPis + nParciais > SE2->E2_BASEPIS // se o valor baixado já atingiu o valor base
							nValPis := SE2->E2_BASEPIS - nParciais
							If nValPis <= 0
								nValPis  := 0
								nPercPIS := 0							
							EndIf						
						EndIf
						
						If nValCof + nParciais > SE2->E2_BASECOF // se o valor baixado já atingiu o valor base
							nValCof := SE2->E2_BASECOF - nParciais
							If nValCof <= 0
								nValCof  := 0
								nPercCOF := 0
							EndIf
						EndIf
						
						If nValCsl + nParciais > SE2->E2_BASECSL // se o valor baixado já atingiu o valor base
							nValCsl := SE2->E2_BASECSL - nParciais
							If nValCsl <= 0
								nValCsl  := 0
								nPercCSL := 0
							EndIf
						EndIf
					Endif 

				EndIf
			EndIf			
		EndIf	
		
		If lRoundPis  .or. lFina330 //Trunco ou arredondo o valor de PIS conforme o parâmetro MV_RNDPIS	
			nPis := Round((Iif(nValPis > 0 .and. nValor<>nValPis .and. cCart == "P",nValPis, nValor) * (nPercPIS / 100)),2)
		Else
			nPis := NoRound((Iif(nValPis > 0 .and. nValor<>nValPis .and. cCart == "P",nValPis, nValor) * (nPercPIS / 100)),2)
		Endif
		If lRoundCof  .or. lFina330 //Trunco ou arredondo o valor de COFINS conforme o parâmetro MV_RNDCOF
			nCof := Round((Iif(nValCof > 0 .and. nValor<>nValCof .and. cCart == "P",nValCof, nValor) * (nPercCOF / 100)),2)
		Else
			nCof := NoRound((Iif(nValCof > 0 .and. nValor<>nValCof .and. cCart == "P",nValCof, nValor) * (nPercCOF / 100)),2)
		Endif
		If lRoundCsl .or. lFina330 //Trunco ou arredondo o valor de CSLL conforme o parâmetro MV_RNDCSL
			nCsl := Round((Iif(nValCsl > 0 .and. nValor<>nValCsl .and. cCart == "P",nValCsl, nValor) * (nPercCSL / 100)),2)
		Else
			nCsl := NoRound((Iif(nValCsl > 0 .and. nValor<>nValCsl .and. cCart == "P",nValCsl, nValor) * (nPercCSL / 100)),2)
		Endif
			
		//Variaveis utilizadas na reestruturação da SE5
		nPisCalc	:= nPis
		nCofCalc	:= nCof	
		nCslCalc	:= nCsl
		nPisBaseC	:= nPisBaseR := IIf(nValPis > 0, nValPis, nValor)
		nCofBaseC	:= nCofBaseR := IIf(nValCof > 0, nValCof, nValor)
		nCslBaseC 	:= nCslBaseR := IIf(nValCsl > 0, nValCsl, nValor) 
	
		// Ver recalculo de PCC com baixas parciais e mudança de aliquota.
		If !lVerCalc .And. lVerMin .And.  (lBaixa .Or. lEmissao .Or. lFatCom)
			If cCart == "P"
				If lEmissao .And. !lFatCom
					aDadosPar := SumDay(cCart,xFilial("SE2"),M->E2_FORNECE,M->E2_LOJA, M->E2_TIPO ,dRef,cFilAnt)
				Else	
					aDadosPar := SumDay(cCart,SE2->E2_FILIAL,SE2->E2_FORNECE,SE2->E2_LOJA, SE2->E2_TIPO ,dRef,SE2->E2_FILORIG)
				EndIf
			Else
				If lEmissao .And. !lFatCom
					aDadosPar := SumDay(cCart,xFilial("SE1"),M->E1_CLIENTE,M->E1_LOJA,M->E1_TIPO ,dRef,cFilAnt)
				Else	
					aDadosPar := SumDay(cCart,SE1->E1_FILIAL,SE1->E1_CLIENTE,SE1->E1_LOJA,SE1->E1_TIPO,dRef,SE1->E1_FILORIG)
				EndIf
			EndIf
			nPis 		+= aDadosPar[1] 
			nCof 		+= aDadosPar[2]
			nCsl 		+= aDadosPar[3]
			lVerMin 	:= aDadosPar[4]
			
		EndIf
	
		// Ajusta se há sld para reter 
		/*If cCart == "P" 
			If lEmissao
				cCliforn	:= M->E2_FORNECE
				cLoja		:= M->E2_LOJA
				ctipo		:= M->E2_TIPO
			
			Else
				cCliforn	:= SE2->E2_FORNECE
				cLoja		:= SE2->E2_LOJA
				ctipo		:= SE2->E2_TIPO
			Endif
			aSLDRet	:= RECSLD(dRef, nValor,cNatur,cCart,cCliforn,cLoja,ctipo,lRecPis,lRecCof,lRecCsl)
			nPis 		-= If(!FwIsInCallStack("f241IMPOST"),If(nPis >= aSLDRet[1] , aSLDRet[1],nPis),If(nPis <> aSLDRet[1],If(nPis >= aSLDRet[1] , aSLDRet[1],nPis),0))
			nCof 		-= If(!FwIsInCallStack("f241IMPOST"),If(nCof >= aSLDRet[2] , aSLDRet[2],nCof),If(nCOF <> aSLDRet[2],If(nCof >= aSLDRet[2] , aSLDRet[2],nCof),0))
			nCsl 		-= If(!FwIsInCallStack("f241IMPOST"),If(nCsl >= aSLDRet[3] , aSLDRet[3],nCsl),If(nCSL <> aSLDRet[3],If(nCsl >= aSLDRet[3] , aSLDRet[3],nCsl),0))
		Else
		
			If lEmissao		
				cCliforn	:= M->E1_CLIENTE
				cLoja		:= M->E1_LOJA
				ctipo		:= M->E1_TIPO
			Else
				cCliforn	:= SE1->E1_CLIENTE
				cLoja		:= SE1->E1_LOJA
				ctipo		:= SE1->E1_TIPO
			Endif
			If !cTipo $ "PI-|CF-|CS-"
				aSLDRet	:= RECSLD(dRef, nValor,cNatur,cCart,cCliforn,cLoja,ctipo,lRecPis,lRecCof,lRecCsl)
				nPis 		-= If(nPis >= aSLDRet[1] , aSLDRet[1],nPis)
				nCof 		-= If(nCof >= aSLDRet[2] , aSLDRet[2],nCof)
				nCsl 		-= If(nCsl >= aSLDRet[3] , aSLDRet[3],nCsl)	
			Endif
			
		Endif*/
	
		If !lVerCalc .And. lVerMin .And. (nCsl+nCof+nPis) <= nVlrMin  .and. lMin  
			nCsl	:= 0
			nCof	:= 0
			nPis	:= 0
			nPisBaseR	:= nCofBaseR := nCslBaseR := 0
		EndIf
		aDadosRef[1] := .T.
	
		//Garanto que não vai tentar reter um valor maior que o saldo do título.
		If !lVerCalc .And. lVerMin .And.  (lBaixa .Or. lEmissao .Or. lFatCom)  .And. (nCsl+nCof+nPis) > nVlrMin
		
			aAdd(aOutImp, {"PIS", nPis })
			aAdd(aOutImp, {"COF", nCof })
			aAdd(aOutImp, {"CSL", nCsl })
			aAdd(aOutImp, {"IRF", nIrf })
			aAdd(aOutImp, {"INS", nIns })
			aAdd(aOutImp, {"ISS", nIss })
						
			aDadosPar := verVrAR(nValor, aOutImp )
			nPis	:= aDadosPar[1]
			nCof	:= aDadosPar[2]
			nCsl	:= aDadosPar[3] 
		EndIf
	EndIf
EndIf
aDadosRef[2] := nPis
aDadosRef[3] := nCof 
aDadosRef[4] := nCsl 

RestArea(aAmbSED)
RestArea(aAmbCF)
RestArea(aAmb)

Return aDadosRef


/*/{Protheus.doc}salRefPag
Verificar saldo do título pendente a ser baixado, considerando 
impostos na emissão e baixa e sistema configurado como líquido e bruto.

@param cFornece - Carteira P = Pagar, R = Receber
 
@return nSalTit - Retorna o saldo do título pendente a calcular 
os impostos proporcional a baixa.

@author Caique Ferreira
@since  01/07/2015
/*/

Function salRefPag(cFornece)

Local lMVBP10925	:= SuperGetMv("MV_BP10925",.F., "1") == "2" // Default (Bruto)
Local lCalcIssBx 	:= IIF(lIsIssBx, IsIssBx("P"), SuperGetMv("MV_MRETISS",.F.,"1") == "2" )
Local lIRPFBaixa	:= .F.
Local lInssBx		:= SuperGetMv("MV_INSBXCP",.F.,"2") == "1"
Local lPCCBaixa		:= SuperGetMv("MV_BX10925",.T.,"2") == "1"
Local lJurMulDes	:= SuperGetMv("MV_IMPBAIX",.t.,"2") == "1"
	
Local aDadosBx		:= Array(8)
Local nSalTit 		:= 0
Local nPercMax		:= 0
Local nPercAtu		:= 0 
Local nIrf			:= 0
Local nCsl			:= 0
Local nPis			:= 0
Local nCof			:= 0
Local nIns			:= 0
Local nIss			:= 0 
Local lLiqFat		:= (!Empty(SE2->E2_FATURA) .Or. !Empty(SE2->E2_NUMLIQ))
Local lFina340		:= FwIsinCallStack("Fa340comp")
Local lFina241		:= FwIsInCallStack("F241Impost") 
Local nPerPis		:= 0
Local nPerCof		:= 0
Local nPerCsl		:= 0
Local aPercPcc		:= Array(3)
Local nDif			:= 0
Local lRecCof		:= .F.
Local lRecCsl		:= .F.
Local lRecPis		:= .F.
If cPaisLoc == "BRA"
	Afill(aDadosBx, 0)
	
	DbSelectArea("SA2")
	SA2->(DbSetOrder(1))
	SA2->(DbSeek(xFilial("SA2")+cFornece))
	
	lIRPFBaixa :=  SA2->A2_CALCIRF == "2" .And. Posicione("SED",1,xfilial("SED") + SE2->(E2_NATUREZ),"ED_CALCIRF") = "S" .And. !SE2->E2_TIPO $ MVPAGANT
	
	If SE2->E2_SALDO == SE2->E2_VALOR
		nSalTit := GetBsPccPg()
	Else
		//Sistema como bruto pessoa fisica e Irrf na Baixa, base é diferenciada 
		If !lMVBP10925 .And. lIRPFBaixa .And. SA2->A2_TIPO == 'F' .And. !lLiqFat
			aDadosBx := retBxTit("P",SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,SE2->E2_TIPO,SE2->E2_FORNECE,SE2->E2_LOJA,"01","IRF")
			nSalTit := SE2->E2_BASEIRF - aDadosBx[2]
		Else	
			If lLiqFat // Tratamento p/ Liquidação-Fatura
				nSalTit := GetBsPccPg() - SE2->(E2_VALOR - E2_SALDO)
			Else	
				nSalTit := SE2->(E2_SALDO)
			EndIf
		
			//Sistema configurado como bruto
			If !lMVBP10925 .Or. (lFina241 .And. (lIRPFBaixa .Or. lCalcIssBx .Or. lInssBx ) ) 
				If lIRPFBaixa
					aDadosBx := retBxTit("P",SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,SE2->E2_TIPO,SE2->E2_FORNECE,SE2->E2_LOJA,"01","IRF")
					nIrf 	  := aDadosBx[3]
					nPercAtu := nIrf/SE2->E2_IRRF
					nPercMax := nPercAtu
				EndIF
				If lPCCBaixa
					aDadosBx := retBxTit("P",SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,SE2->E2_TIPO,SE2->E2_FORNECE,SE2->E2_LOJA,"01","PIS")
					nPis := aDadosBx[4]
					nPercAtu := nPis/SE2->E2_PIS
					If nPercAtu > nPercMax 
					 	nPercMax := nPercAtu
					EndIf 
					
					aDadosBx := retBxTit("P",SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,SE2->E2_TIPO,SE2->E2_FORNECE,SE2->E2_LOJA,"01","COF")
					nCof := aDadosBx[5]
					nPercAtu := nCof/SE2->E2_COFINS
					If nPercAtu > nPercMax 
					 	nPercMax := nPercAtu
					EndIf 
					
					aDadosBx := retBxTit("P",SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,SE2->E2_TIPO,SE2->E2_FORNECE,SE2->E2_LOJA,"01","CSL")
					nCsl := aDadosBx[6]
					nPercAtu := nCsl/SE2->E2_CSLL
					If nPercAtu > nPercMax 
					 	nPercMax := nPercAtu
					EndIf
				EndIF
				If lInssBx
					aDadosBx := retBxTit("P",SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,SE2->E2_TIPO,SE2->E2_FORNECE,SE2->E2_LOJA,"01","INS")
					nIns := aDadosBx[7]
					nPercAtu := nIns/SE2->E2_INSS
					If nPercAtu > nPercMax 
					 	nPercMax := nPercAtu
					EndIf 
				EndIF
				If lCalcIssBx
					aDadosBx := retBxTit("P",SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,SE2->E2_TIPO,SE2->E2_FORNECE,SE2->E2_LOJA,"01","ISS")
					nIss := aDadosBx[8]
					nPercAtu := nIss/SE2->E2_ISS
					If nPercAtu > nPercMax 
					 	nPercMax := nPercAtu
					EndIf 
				EndIF
				If lIRPFBaixa .And. IIF(SA2->A2_MINIRF == "2", nIrf >= SuperGetMv("MV_VLRETIR",.t.,10) , .F.) 
					If  nPercMax <> (nIrf/SE2->E2_IRRF) 
						nSalTit += nPercMax * SE2->E2_IRRF
					Else 
						nSalTit += nIrf
					EndIf
				EndIf
				If lPCCBaixa .And.  (nPis+nCof+nCsl) > SuperGetMv("MV_VL13137", .T., 10 ) 
					If nPercMax <> ((nPis+nCof+nCsl)/SE2->(E2_PIS+E2_COFINS+E2_CSLL))  
						nSalTit += nPercMax * (SE2->(E2_PIS+E2_COFINS+E2_CSLL))
					Else
						nSalTit += (nPis+nCof+nCsl)
					EndIf
				EndIf
				If lInssBx .And. IIF(SA2->A2_TIPO == "F", nIns > SuperGetMv("MV_LIMINSS",.t.,0) , nIns > SuperGetMv("MV_VLRETIN",.t.,11))
					If nPercMax <> (nIns/SE2->E2_INSS)
						nSalTit += nPercMax * SE2->E2_INSS
					Else
						nSalTit += nIns
					EndIf
				EndIf	
				If lCalcIssBx 
					If nPercMax <> (nIss/SE2->E2_ISS)
						nSalTit += nPercMax * SE2->E2_ISS
					Else
						nSalTit += nIss
					EndIf
				EndIF
			EndIf
		
			
			If !lLiqFat
				//Títulos com impostos na emissão
				nSalTit += Iif(!lCalcIssBx, SE2->E2_ISS, 0)
				nSalTit += Iif(!lIRPFBaixa, SE2->E2_IRRF, 0)					
				nSalTit += Iif(!lInssBx,  SE2->E2_INSS, 0)
				nSalTit += Iif(!lPCCBaixa, SE2->(E2_PIS+E2_COFINS+E2_CSLL), 0)
				If lFina340 .and. SE2->E2_TIPO == MVPAGANT
					nSalTit += Iif(!lInssBx .and. SE2->E2_PRINSS > 0,  SE2->E2_PRINSS, 0)
				EndIf
			EndIf
		EndIf		
		
		If lJurMulDes
			nSalTit += SE2->(E2_SDACRES+E2_SDDECRE)
		Else
			nSalTit -= SE2->(E2_ACRESC)
			nSalTit += SE2->(E2_DECRESC)  
		EndIF 
	EndIf
EndIf

Return nSalTit

/*/{Protheus.doc}retBxTit
Verificar saldo do título pendente a ser baixado, considerando 
impostos na emissão e baixa e sistema configurado como líquido e bruto.

@param cCart - Carteira P = Pagar, R = Receber
@param cPref - Prefixo do Título
@param cNum - Número do Título
@param cParc - Parcela do Título
@param cTipo - Tipo do Título
@param cCliFor - Cliente/Fornecedor do Título
@param cLoja - Loja do Cliente/Fornecedor
@param cMoeda - Moeda
@param cImp - Ex. IRF, PIS, COF, CSL, ISS, INSS, Caso não informa nada ele
@param dRef - Data de Referencia  
 
@return aDadosBx - Com os dados Retidos
aDadosBx[1] - Valor Total Liquido 
aDadosBx[2] - Valor Total (E5_BASEIRF)
aDadosBx[3] - Valor Total Retido (IRF)
aDadosBx[4] - Valor Total Retido (PIS)
aDadosBx[5] - Valor Total Retido (COF)
aDadosBx[6] - Valor Total Retido (CSL)
aDadosBx[7] - Valor Total Retido (INS)
aDadosBx[8] - Valor Total Retido (ISS)

@author Caique Ferreira
@since  01/07/2015
/*/

Function retBxTit(cCart,cPref,cNum,cParc,cTipo,cCliFor,cLoja,cMoeda,cImp,dRef)
Local aArea := GetArea()
Local cAliasQry := GetNextAlias()
Local cQuery    := ""
Local aDadosBx  := Array(8)

Local nVlrTot		:= 0
Local nBaseIrf	:= 0
Local nIrf			:= 0
Local nCsl			:= 0
Local nPis			:= 0
Local nCof			:= 0
Local nIns			:= 0
Local nIss			:= 0
Local lInssBx		:= IIF(cCart == "P",SuperGetMv("MV_INSBXCP",.F.,"2") == "1",.F.)
Local lFina340		:= FwIsinCallStack("Fa340comp")
Local lPCCBaixa		:= IIF(cCart == "P", SuperGetMv("MV_BX10925",.T.,"2") == "1", SuperGetMv("MV_BR10925",.T.,"2") == "1")
Local lCalcIssBx	:= IIF(cCart == "P",	IIF(lIsIssBx, IsIssBx("P"),SuperGetMV("MV_MRETISS",.T.,"1") == "2"),.F.)
Local lLiquido		:= IIF(cCart == "P", SuperGetMv("MV_BP10925",.F., "1") == "2", SuperGetMv("MV_BP10925",.F., "1") == "2" ) // Default (Bruto)
Local lBorde		:= FwIsInCallStack("Fa061Borde") .Or. FwIsInCallStack("F241Impost")

DEFAULT cCart	  	:= ""
DEFAULT cPref   	:= ""
DEFAULT cNum    	:= ""
DEFAULT cParc   	:= ""
DEFAULT cTipo   	:= ""
DEFAULT cCliFor 	:= ""
DEFAULT cLoja   	:= ""
DEFAULT cMoeda  	:= "01"
DEFAULT cImp	  	:= "IRF"
DEFAULT dRef	  	:= CtoD("//")

Afill(aDadosBx, 0)
lRef := !Empty(dRef)

cQuery += " SELECT SE5.E5_FILIAL,SE5.E5_PREFIXO,SE5.E5_NUMERO,SE5.E5_PARCELA, "
cQuery += "   SE5.E5_TIPO,SE5.E5_CLIFOR,SE5.E5_LOJA, SUM(SE5.E5_VALOR) VLRTOT,"
cQuery += " 	SUM(SE5.E5_BASEIRF) BASEIRF "

If cImp == "IRF" .Or. lRef
	cQuery += "   ,SUM(SE5.E5_VRETIRF) VRETIRF "
EndIf
If cImp == "PIS" .Or. lRef
	cQuery += " 	,SUM(SE5.E5_VRETPIS) VRETPIS "
EndIf
If cImp == "COF" .Or. lRef
	cQuery += " 	,SUM(SE5.E5_VRETCOF) VRETCOF "
EndIf
If cImp == "CSL" .Or. lRef
	cQuery += " 	,SUM(SE5.E5_VRETCSL) VRETCSL "
EndIf
If (cImp == "INS" .Or. lRef) .And. lInssBx
	cQuery += " 	,SUM(SE5.E5_VRETINS) VRETINS "
EndIf
If cImp == "ISS" .Or. lRef
	cQuery += "   ,SUM(SE5.E5_VRETISS) VRETISS "
EndIf

cQuery += " FROM "+RetSQLName("SE5")+" SE5 "
//Não considera deletados, estornados ou cancelados
cQuery += " WHERE D_E_L_E_T_ <> '*' " 
cQuery += " 	AND SE5.E5_SITUACA NOT IN ( 'C' , 'E' , 'X' ) "
cQuery += " 	AND SE5.E5_TIPODOC <> 'ES' "
If lFina340 .and. SE2->E2_TIPO == MVPAGANT
	cQuery += " 	AND SE5.E5_TIPODOC <> 'PA'
EndIf
cQuery += " 	AND SE5.E5_RECPAG = '"+cCart+"' " 

//Não considera faturas, liquidações e devoluções
cQuery += " 	AND SE5.E5_MOTBX NOT IN ('FAT','LIQ','DEV') " 

If lLiquido .And. lBorde .And. (lCalcIssBx .Or. lInssBx ) //Apenas Impostos Retidos no Bordero 
	cQuery += " 	AND SE5.E5_MOTBX IN ('IRF','ISS','INS') "
	cQuery += " 	AND SE5.E5_DOCUMEN <> '"+SPACE(TamSx3("E5_DOCUMEN")[1])+"' "
EndIf

cQuery += " 	AND SE5.E5_FILIAL = '"+xFilial("SE5")+"' "
cQuery += " 	AND SE5.E5_PREFIXO = '"+cPref+"' "
cQuery += " 	AND SE5.E5_NUMERO = '"+cNum+"' "
cQuery += " 	AND SE5.E5_PARCELA = '"+cParc+"' "
cQuery += " 	AND SE5.E5_TIPO = '"+cTipo+"'  "
cQuery += " 	AND SE5.E5_CLIFOR = '"+cCliFor+"' "
cQuery += " 	AND SE5.E5_LOJA = '"+cLoja+"' "

If lRef
	cQuery += " 	AND SE5.E5_DATA = '"+DtoS(dRef)+"'"
EndIf

cQuery += " 	AND (SE5.E5_MOEDA = '"+cMoeda+"' Or SE5.E5_MOEDA = ' ' ) "

If cImp == "IRF"
	cQuery += "   AND SE5.E5_PRETIRF <> '1' "
EndIf
If cImp == "PIS"
	cQuery += "   AND SE5.E5_PRETPIS <> '1' "
EndIf
If cImp == "COF"
	cQuery += "   AND SE5.E5_PRETCOF <> '1' "
EndIf
If cImp == "CSL"
	cQuery += "   AND SE5.E5_PRETCSL <> '1' "
EndIf
If cImp == "INS" .And. lInssBx
	cQuery += "   AND SE5.E5_PRETINS <> '1' "
EndIf

cQuery += "AND NOT EXISTS ( " 
cQuery += "SELECT A.E5_NUMERO " 
cQuery += "FROM "+RetSqlName("SE5")+" A " 
cQuery += "WHERE A.E5_FILIAL IN ('"+xFilial("SE5")+"' " 
cQuery += ") AND " 
cQuery += "A.E5_PREFIXO=SE5.E5_PREFIXO AND " 
cQuery += "A.E5_NUMERO=SE5.E5_NUMERO AND " 
cQuery += "A.E5_PARCELA=SE5.E5_PARCELA AND " 
cQuery += "A.E5_TIPO=SE5.E5_TIPO AND " 
cQuery += "A.E5_CLIFOR=SE5.E5_CLIFOR AND " 
cQuery += "A.E5_LOJA=SE5.E5_LOJA AND " 
cQuery += "A.E5_SEQ=SE5.E5_SEQ AND " 
cQuery += "A.E5_TIPODOC='ES' AND " 
If cCart == "P" 
	cQuery += "A.E5_RECPAG<>'P' AND " 
Else 
	cQuery += "A.E5_RECPAG<>'R' AND " 
EndIF 
cQuery += "A.D_E_L_E_T_<>'*')"

cQuery += " GROUP BY SE5.E5_FILIAL,SE5.E5_PREFIXO,SE5.E5_NUMERO,SE5.E5_PARCELA,SE5.E5_TIPO,SE5.E5_CLIFOR,SE5.E5_LOJA "

cQuery := ChangeQuery( cQuery ) 

If Select(cAliasQry) > 0
	( cAliasQRY )->( dbCloseArea() )
Endif			

dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), cAliasQry, .F., .T. )
			
DbSelectArea(cAliasQry)
DbGoTop()

While !Eof()
	TCSetField(cAliasQry, "VLRTOT" ,"N",16,2)		
	TCSetField(cAliasQry, "BASEIRF" ,"N",16,2)	
	
	If cImp == "IRF"  .Or. lRef
		TCSetField(cAliasQry, "VRETIRF" ,"N",16,2)
	EndIf
	If cImp == "PIS" .Or. lRef
		TCSetField(cAliasQry, "VRETPIS" ,"N",16,2)
	EndIf
	If cImp == "COF"	 .Or. lRef
		TCSetField(cAliasQry, "VRETCOF" ,"N",16,2)
	EndIf
	If cImp == "CSL"	 .Or. lRef
		TCSetField(cAliasQry, "VRETCSL" ,"N",16,2)
	EndIf
	If (cImp == "INS"	 .Or. lRef) .And. lInssBx
		TCSetField(cAliasQry, "VRETINS" ,"N",16,2)
	EndIf
	If cImp == "ISS"	 .Or. lRef
		TCSetField(cAliasQry, "VRETISS" ,"N",16,2)
	EndIf
	
	nVlrTot		:= (cAliasQry)->(VLRTOT)
	nBaseIrf		:= (cAliasQry)->(BASEIRF)
	
	If cImp == "IRF" .Or. lRef
		nIrf			:= (cAliasQry)->(VRETIRF)
	EndIf
	If cImp == "PIS" .Or. lRef
		nPis			:= (cAliasQry)->(VRETPIS)
	EndIf
	If cImp == "COF"	.Or. lRef
		nCof			:= (cAliasQry)->(VRETCOF)
	EndIf
	If cImp == "CSL"	.Or. lRef
		nCsl			:= (cAliasQry)->(VRETCSL)
	EndIf
	If (cImp == "INS"	.Or. lRef)  .And. lInssBx
		nIns			:= (cAliasQry)->(VRETINS)
	EndIf
	If cImp == "ISS"	.Or. lRef
		nIss			:= (cAliasQry)->(VRETISS)
	EndIF
	DbSkip()
EndDo

If Select(cAliasQry) > 0
	( cAliasQRY )->( dbCloseArea() )
Endif		

aDadosBx[1] := nVlrTot
aDadosBx[2] := nBaseIrf
aDadosBx[3] := nIrf
aDadosBx[4] := nPis
aDadosBx[5] := nCof
aDadosBx[6] := nCsl
aDadosBx[7] := nIns
aDadosBx[8] := nIss
RestArea(aArea)
Return(aDadosBx)

//-------------------------------------------------------------------
/*/{Protheus.doc}SumDay
Verificar total baixado diário do PCC(Pis, Cofins, Csll) de acordo com a Lei 13.137

@param cCart - Carteira P = Pagar, R = Receber
@param cFil - Filial
@param cCodigo - Código do Cliente/Forn.
@param cLoja - Loja do Cliente/Forn.
@param cTipo - Tipo do Cliente/Forn.
@param dRef - Data de Referência
 
@return aDados - Retorna o total pendente dos impostos baixados no dia.
aDados[1] ->Pis
aDados[2] ->Cof
aDados[3] ->Csl

@author Caique Ferreira
@since  20/07/2015
/*/
//-------------------------------------------------------------------

Function SumDay(cCart,cFil,cCodigo,cLoja,cTipo,dRef,cFilOrig)

Local aArSE2		:= SE2->(getArea())
Local aArSE1		:= SE1->(getArea())
Local aArSE5		:= SE5->(getArea())
Local aArSA1		:= SA1->(getArea())
Local aAreaAt		:= getArea()
Local aArea			:= GetArea()
Local aCliFor 		:= {}
Local aDados		:= Array(4)
Local aFil 			:= {}
Local cAliasQry 	:= GetNextAlias()
Local cChave		:= ""
Local aCodRet		:= {}
Local cDbMs			:= UPPER(TcGetDb())
Local cFiliais		:= ""
Local cOrigem		:= ""
Local cSepNeg   	:= If("|"$MV_CPNEG,"|",",")
Local cSerNeg		:= If("|"$MV_CRNEG,"|",",")
Local cSepPag   	:= If("|"$MVPAGANT,"|",",")
Local cSepRec		:= If("|"$MVRECANT,"|",",")
Local cSepProv  	:= If("|"$MVPROVIS,"|",",") 
Local cQuery 		:= ""
Local lConsFil		:= SuperGetMv("MV_CONSFIL",.F.,.F.)
Local lLojaAtu		:= ( SuperGetMv( "MV_LJ10925",.F., "1" ) == "1" )
Local lPCCBaixa		:= IIF(cCart == "P", SuperGetMv("MV_BX10925",.T.,"2") == "1", SuperGetMv("MV_BR10925",.T.,"2") == "1")
Local lCalcIssBx	:= IIF(cCart == "P",	IIF(lIsIssBx, IsIssBx("P"),SuperGetMV("MV_MRETISS",.T.,"1") == "2"),.F.)
Local lIRPFBaixa	:= IIF(cCart == "P", SA2->A2_CALCIRF == "2", FIrPjBxCr() )
Local lInssBx		:= IIF(cCart == "P", SuperGetMv("MV_INSBXCP",.F.,"2") == "1",.F.)
Local lLiquido		:= IIF(cCart == "P", SuperGetMv("MV_BP10925",.F., "1") == "2", SuperGetMv("MV_BP10925",.F., "1") == "2" ) // Default (Bruto)
Local lRecIssCR		:= .F.
Local lRet			:= .F.
Local nKco 			:= 0  
Local nVret			:= 0
Local nPis			:= 0
Local nCof			:= 0
Local nCsl			:= 0
Local nValTit		:= 0
Local nBSEPis		:= 0
Local nBSECof		:= 0
Local nBSECsl		:= 0
Local nBasePis		:= 0
Local nBaseCof		:= 0
Local nBaseCsl		:= 0
Local nSaldo		:= 0
Local nImpRetEmi	:= 0
Local nTCalcPis		:= 0
Local nTCalcCof		:= 0
Local nTCalcCsl		:= 0
Local nTotRtPis		:= 0
Local nTotRtCof		:= 0
Local nTotRtCsl		:= 0
Local nVencto 		:= IIF(cCart=="P",SuperGetMv("MV_VCPCCP",.T.,1) ,SuperGetMv("MV_VCPCCR",.T.,1))
Local lF241QRY3		:= ExistBlock("F241QRY3")
Local lFINCMP1 		:= ExistBlock("FINCMP1")
Local lF241QRY2		:= ExistBlock("F241QRY2")
Local lF241CMP2 	:= ExistBlock("f241cmp2")
Local lFINEXEC		:= ExistBlock("FINEXEC")
Local lFinxOrd 		:= ExistBlock("FINXORD")
Local lRaRtImp 	 	:= FRaRtImp()
Local lBQ10925		:= SuperGetMV("MV_BQ10925",,"2") == "1" .And. !lRaRtImp
Local lFina241		:= FwIsInCallStack("F241Impost")
Local lFina080		:= FwIsInCallStack("Fa080tit")	
Local lFina061		:= FwIsInCallStack("Fa061Borde")
Local lFina330		:= FwIsInCallStack("fA330Comp")
Local lFatCom		:= FwIsInCallStack("MAPVLNFS") .OR. FwIsInCallStack("MATA103")// COLOCAR FAT POR PEDIDO MATA410....
Local lAltEmi    	:= FwIsInCallStack("FA040Alter") .or. FwIsInCallStack("FA050Alter")
Local lPenTxR    	:= .F.
Local nPercPIS		:= 0
Local nPercCOF		:= 0
Local nPercCSL		:= 0
Local aPercPcc  	:= Array(3)
Local lJurMulDes := (SuperGetMv("MV_IMPBAIX",.t.,"2") == "1")
// Considera baixas que geram ou nao movimento bancario.
// 1 = Somente os motivos que geram movimento bancario
// 2 = Considera todos os motivos de baixa.
Local lMotBxMBco 	:= (SuperGetMv("MV_MB10925",.t.,"2") == "1")
Local nAbat			:= 0
Local lResta1   	:= ExistBlock("RESTAUM")
Local lRestaUM		:= .T.
Local nTamPrfTit := LenCmpTitP( cCart , lPCCBaixa )
Local lRoundPis	:= SuperGetMV("MV_RNDPIS",,.F.)
Local lRoundCof	:= SuperGetMV("MV_RNDCOF",,.F.)
Local lRoundCsl	:= SuperGetMV("MV_RNDCSL",,.F.)
Local cRndPis	:= Iif(lRoundPis,"Round","NoRound")
Local cRndCof	:= Iif(lRoundCof,"Round","NoRound")
Local cRndCsl	:= Iif(lRoundCsl,"Round","NoRound")
Local lCodRetPCC	:= !lPCCBaixa

Default cFilOrig 	:= cFilAnt

aCliFor := getCliFor(cCart, IIF(cCart=="P",SA2->A2_FILIAL,SA1->A1_FILIAL), cCodigo, cLoja, @aFil )

cChave := IIF(!lPCCBaixa,cTipo,"")+cCodigo+IIF(lLojaAtu,cLoja, "")

//Verifico se já foi gerado o título de impostos para o cliente/fornecedor da filial corrente.
If cCart == "P"
	aCodRet := getCodRet()
	nPis := getValorTx(cFil,cChave,MVTAXA,"PIS",aCodRet[1],dRef,cCart,nTamPrfTit,aFil)
	nCof := getValorTx(cFil,cChave,MVTAXA,"COF",aCodRet[2],dRef,cCart,nTamPrfTit,aFil)
	nCsl := getValorTx(cFil,cChave,MVTAXA,"CSL",aCodRet[3],dRef,cCart,nTamPrfTit,aFil)
	
	nPis += getValorTx(cFil,cChave,MVTXA ,"PIS",aCodRet[1],dRef,cCart,nTamPrfTit,aFil)
	nCof += getValorTx(cFil,cChave,MVTXA ,"COF",aCodRet[2],dRef,cCart,nTamPrfTit,aFil)
	nCsl += getValorTx(cFil,cChave,MVTXA ,"CSL",aCodRet[3],dRef,cCart,nTamPrfTit,aFil)
Else
	nPis := getValorTx(cFil,cChave,"PIS"	,"PIS","",dRef,cCart,nTamPrfTit)
	nCof := getValorTx(cFil,cChave,"COF"	,"COF","",dRef,cCart,nTamPrfTit)
	nCsl := getValorTx(cFil,cChave,"CSL"	,"CSL","",dRef,cCart,nTamPrfTit)
	
	nPis += getValorTx(cFil,cChave,MVPIABT ,"PIS","",dRef,cCart,nTamPrfTit)
	nCof += getValorTx(cFil,cChave,MVCFABT ,"COF","",dRef,cCart,nTamPrfTit)
	nCsl += getValorTx(cFil,cChave,MVCSABT ,"CSL","",dRef,cCart,nTamPrfTit)
EndIF

aDados[4] := .T.

If lResta1 
   lRestaUM := ExecBlock("RestaUM",.F.,.F.)
Endif

If lRestaUM
	lPenTxR := isPenTxR(cCart,dRef,cFilOrig)
EndIF

If !lPCCBaixa  .Or. lAltEmi .Or. !lPenTxR
	nPis := nCof := nCsl := 0
Endif   

//Se sim, não aplico o cumulatividade, vejo apenas o saldo restante do título.
If nPis + nCof + nCsl > 0 
	aDados[1] := 0  
	aDados[2] := 0
	aDados[3] := 0
	aDados[4] := .F.
	Return(aDados)
EndIf

//aFil - Contém as filiais que serão utilizadas com base para realizar o cálculo de mínimo.
For nKco := 1 to Len(aFil)	
	cFiliais += "'"+xFilial("SE5", aFil[nKco])+"'"
	If nKco < Len(aFil)
		cFiliais += ","
	EndIf
Next nKco

//Tratamento para PCC na Baixa - Contas a Pagar e Contas a Receber
If lPCCBaixa 
	cQuery := "	SELECT E5_PREFIXO,E5_NUMERO,E5_PARCELA,E5_TIPO,E5_CLIFOR,E5_LOJA,"
	cQuery += "		E5_SEQ,E5_VALOR,E5_VRETPIS,E5_VRETCOF,E5_VRETCSL,E5_DATA,E5_VLJUROS,"
	cQuery += "		E5_VLMULTA,E5_VLDESCO,E5_PRETPIS,E5_PRETCOF,E5_PRETCSL,E5_MOTBX,"
	cQuery += "		E5_DOCUMEN,E5_FORNADT,E5_LOJAADT,E5_RECPAG,E5_FILORIG,E5_VLMULTA,  "
	If cCart == "P"
		cQuery += "		SE2.E2_FILIAL, SE2.E2_SALDO, SE2.E2_VALOR, SE2.E2_BASEPIS, SE2.E2_BASECOF, SE2.E2_BASECSL, SE2.E2_INSS, SE2.E2_IRRF, "
		
		cQuery += "		SE2.E2_ISS, SE2.E2_FATURA, SE2.E2_NUMLIQ,SE2.E2_ORIGEM,SE2.E2_NATUREZ, SE2.R_E_C_N_O_ RECNOSE2, "
	Else
		cQuery += "		SE1.E1_FILIAL, SE1.E1_SALDO, SE1.E1_VALOR, SE1.E1_BASEPIS, SE1.E1_BASECOF, SE1.E1_BASECSL, SE1.E1_INSS, SE1.E1_IRRF, "
		cQuery += "		SE1.E1_ISS, SE1.E1_FATURA, SE1.E1_NUMLIQ,SE1.E1_ORIGEM,SE1.E1_NATUREZ, SE1.R_E_C_N_O_ RECNOSE1,  "
	EndIf

	cQuery += "		SED.ED_CALCPIS , SED.ED_PERCPIS, SED.ED_CALCCOF , SED.ED_PERCCOF, SED.ED_CALCCSL , SED.ED_PERCCSL, "
	If lInssBx
		cQuery += "		E5_PRETINS, E5_VRETINS, "
	EndIf
	cQuery += "		E5_VRETISS, E5_PRETIRF, E5_VRETIRF, E5_BASEIRF, "
	If cCart == "P" .And. lFina241 .And. lFINCMP1	
		cQuery	+=  ExecBlock("FINCMP1",.F.,.F.,{cQuery}) + " ,"
	Endif
	cQuery += "		( SELECT COUNT(*) ATG "
	cQuery += "			FROM " + RetSqlName( "SE5" ) + " ANTERIOR "
	cQuery += "			WHERE ANTERIOR.D_E_L_E_T_ <> '*' "
	cQuery += "				AND ANTERIOR.E5_SITUACA NOT IN ( 'C' , 'E' , 'X' ) "
	cQuery += "				AND ANTERIOR.E5_TIPODOC <> 'ES' "
	cQuery += "				AND ANTERIOR.E5_DATA < SE5.E5_DATA " 
	
	If cCart == "P"
		cQuery += "				AND ANTERIOR.E5_DATA >= SE2.E2_EMISSAO "
	Else
		cQuery += "				AND ANTERIOR.E5_DATA >= SE1.E1_EMISSAO "
	EndIf			
	
	cQuery += "				AND ANTERIOR.E5_FILIAL = SE5.E5_FILIAL "
	cQuery += "				AND ANTERIOR.E5_PREFIXO = SE5.E5_PREFIXO "
	cQuery += "				AND ANTERIOR.E5_NUMERO = SE5.E5_NUMERO "
	cQuery += "				AND ANTERIOR.E5_PARCELA = SE5.E5_PARCELA "
	cQuery += "				AND ANTERIOR.E5_TIPO = SE5.E5_TIPO "
	cQuery += "				AND ANTERIOR.E5_CLIFOR = SE5.E5_CLIFOR "
	cQuery += "				AND ANTERIOR.E5_LOJA = SE5.E5_LOJA "
	cQuery += "				AND ANTERIOR.E5_RECPAG = SE5.E5_RECPAG "  
	cQuery += "				AND ANTERIOR.E5_SEQ < SE5.E5_SEQ "
	cQuery += "				AND	ANTERIOR.E5_TIPO NOT IN " + FormatIn(MVABATIM,"|")  
	cQuery += "				AND	ANTERIOR.E5_TIPO NOT IN " + FormatIn(MVPROVIS,cSepProv)
	If cCart == "P"
		cQuery += "	AND ANTERIOR.E5_TIPO NOT IN " + FormatIn(MV_CPNEG,cSepNeg)  
		cQuery += "	AND ANTERIOR.E5_RECPAG = 'P' "
	Else
		cQuery += "	AND ANTERIOR.E5_TIPO NOT IN " + FormatIn(MV_CRNEG,cSerNeg) 
		cQuery += "	AND ANTERIOR.E5_RECPAG = 'R' "
	EndIf
	
	cQuery += "		 	AND (ANTERIOR.E5_MOTBX NOT IN ('FAT','IRF','PCC','LIQ','STP','DSD','ISS','INS') "
	If cCart == "P"
		cQuery += "			OR (ANTERIOR.E5_MOTBX='PCC' AND  ANTERIOR.E5_TIPO IN " + FormatIn(MVPAGANT,cSepPag) + " ) ) AND "
	Else		
		cQuery += "			OR (ANTERIOR.E5_MOTBX='PCC' AND  ANTERIOR.E5_TIPO IN " + FormatIn(MVRECANT,cSepRec) + " ) ) AND "
	EndIf
	cQuery += "		NOT EXISTS ( "
	cQuery += "					SELECT A.E5_NUMERO "
	cQuery += "					FROM "+RetSqlName("SE5")+" A "
	cQuery += "					WHERE A.E5_FILIAL = ANTERIOR.E5_FILIAL  AND"
	cQuery +=	"						A.E5_PREFIXO	=	ANTERIOR.E5_PREFIXO AND "
	cQuery +=	"						A.E5_NUMERO	=	ANTERIOR.E5_NUMERO AND "
	cQuery +=	"						A.E5_PARCELA	=	ANTERIOR.E5_PARCELA AND "
	cQuery +=	"						A.E5_TIPO		=	ANTERIOR.E5_TIPO AND "
	cQuery +=	"						A.E5_CLIFOR	=	ANTERIOR.E5_CLIFOR AND "
	cQuery +=	"						A.E5_LOJA		=	ANTERIOR.E5_LOJA AND "
	cQuery +=	"						A.E5_SEQ		=	ANTERIOR.E5_SEQ AND "
	cQuery +=	"						A.E5_TIPODOC='ES' AND "
	If cCart == "P"
		cQuery += "						A.E5_RECPAG<>'P' AND "
	Else
		cQuery +=	"						A.E5_RECPAG<>'R' AND "
	EndIF
	cQuery +=		"				A.D_E_L_E_T_<>'*')"
				
	cQuery += "			) ATG, "
	
	cQuery += "		( SELECT COUNT(*) LIQFAT "
	cQuery += "			FROM " + RetSqlName( "SE5" ) + " LIQFAT "
	cQuery += "			WHERE LIQFAT.D_E_L_E_T_ <> '*' "
	cQuery += "				AND LIQFAT.E5_SITUACA NOT IN ( 'C' , 'E' , 'X' ) "
	cQuery += "				AND LIQFAT.E5_TIPODOC <> 'ES' "
		
	If cCart == "P"
		cQuery += "				AND LIQFAT.E5_DATA >= SE2.E2_EMISSAO "
	Else
		cQuery += "				AND LIQFAT.E5_DATA >= SE1.E1_EMISSAO "
	EndIf			
	
	cQuery += "				AND LIQFAT.E5_FILIAL = SE5.E5_FILIAL "
	cQuery += "				AND LIQFAT.E5_PREFIXO = SE5.E5_PREFIXO "
	cQuery += "				AND LIQFAT.E5_NUMERO = SE5.E5_NUMERO "
	cQuery += "				AND LIQFAT.E5_PARCELA = SE5.E5_PARCELA "
	cQuery += "				AND LIQFAT.E5_TIPO = SE5.E5_TIPO "
	cQuery += "				AND LIQFAT.E5_CLIFOR = SE5.E5_CLIFOR "
	cQuery += "				AND LIQFAT.E5_LOJA = SE5.E5_LOJA "
	cQuery += "				AND LIQFAT.E5_RECPAG = SE5.E5_RECPAG "  
	
	cQuery += "				AND	LIQFAT.E5_TIPO NOT IN " + FormatIn(MVABATIM,"|")  
	cQuery += "				AND	LIQFAT.E5_TIPO NOT IN " + FormatIn(MVPROVIS,cSepProv)
	If cCart == "P"
	 	cQuery += "	AND LIQFAT.E5_RECPAG = 'P' "
	Else
		cQuery += "	AND LIQFAT.E5_RECPAG = 'R' "
	EndIf
	cQuery += "			AND LIQFAT.E5_MOTBX IN ('FAT','LIQ')  AND "

	cQuery += "		NOT EXISTS ( "
	cQuery += "					SELECT A.E5_NUMERO "
	cQuery += "					FROM "+RetSqlName("SE5")+" A "
	cQuery += "					WHERE A.E5_FILIAL = LIQFAT.E5_FILIAL  AND"
	cQuery +=	"						A.E5_PREFIXO	=	LIQFAT.E5_PREFIXO AND "
	cQuery +=	"						A.E5_NUMERO	=	LIQFAT.E5_NUMERO AND "
	cQuery +=	"						A.E5_PARCELA	=	LIQFAT.E5_PARCELA AND "
	cQuery +=	"						A.E5_TIPO		=	LIQFAT.E5_TIPO AND "
	cQuery +=	"						A.E5_CLIFOR	=	LIQFAT.E5_CLIFOR AND "
	cQuery +=	"						A.E5_LOJA		=	LIQFAT.E5_LOJA AND "
	cQuery +=	"						A.E5_SEQ		=	LIQFAT.E5_SEQ AND "
	cQuery +=	"						A.E5_TIPODOC='ES' AND "
	If cCart == "P"
		cQuery += "						A.E5_RECPAG<>'P' AND "
	Else
		cQuery +=	"						A.E5_RECPAG<>'R' AND "
	EndIF
	cQuery +=		"				A.D_E_L_E_T_<>'*')"
				
	cQuery += "			) LIQFAT, "
	
	
	cQuery += "	SE5.R_E_C_N_O_ RECNOSE5 
	cQuery += " FROM " + RetSqlName( "SE5" ) + " SE5 " 
	
	If cCart == "P"
		cQuery += " INNER JOIN " + RetSqlName( "SE2" ) + " SE2 "
		cQuery += " 	ON SE2.E2_FILIAL = SE5.E5_FILIAL AND SE2.E2_PREFIXO = SE5.E5_PREFIXO AND SE2.E2_NUM = SE5.E5_NUMERO "
		cQuery += "      AND SE2.E2_PARCELA = SE5.E5_PARCELA "
		cQuery += " 		AND SE2.E2_TIPO = SE5.E5_TIPO AND SE2.E2_FORNECE = SE5.E5_CLIFOR AND SE2.E2_LOJA = SE5.E5_LOJA AND "
		cQuery += " 		 SE2.D_E_L_E_T_ <> '*' "
		If !Empty(SE2->E2_NUMBOR) .and. lFina241 .and. Type("cNumBor") == "C" .and. cNumBor <> SE2->E2_NUMBOR 
			cQuery += " AND  E2_NUMBOR = '"+Space(TamSX3("E2_NUMBOR")[1])+"' "
		EndIf
	Else
		cQuery += " INNER JOIN " + RetSqlName( "SE1" ) + " SE1 "
		cQuery += " 	ON SE1.E1_FILIAL = SE5.E5_FILIAL AND SE1.E1_PREFIXO = SE5.E5_PREFIXO AND SE1.E1_NUM = SE5.E5_NUMERO "
		cQuery += "      AND SE1.E1_PARCELA = SE5.E5_PARCELA "
		cQuery += " 		AND SE1.E1_TIPO = SE5.E5_TIPO AND SE1.E1_CLIENTE = SE5.E5_CLIFOR AND SE1.E1_LOJA = SE5.E5_LOJA "
		cQuery += " 	 AND SE1.D_E_L_E_T_ <> '*' "
		If !IsInCallStack("fA070Tit") .and. !IsInCallStack("fA200Ger")
			cQuery += "    AND E1_NUMBOR = '"+Space(TamSX3("E1_NUMBOR")[1])+"' "
		EndIf
	EndIf
	
	cQuery += " INNER JOIN " + RetSqlName( "SED" ) + " SED ON "
	If !Empty(FWFilial("SE2")) .And. !Empty(FWFilial("SED"))
		If cCart == "P"
			cQuery += " SE2.E2_FILIAL = SED.ED_FILIAL AND "
		Else
			cQuery += " SE1.E1_FILIAL = SED.ED_FILIAL AND "
		EndIF
	Else
		cQuery += " SED.ED_FILIAL = '" + xFilial( "SED" , cFilOrig ) + "' AND "
	EndIf
	
	If cCart == "P"
		cQuery += "  SE2.E2_NATUREZ = SED.ED_CODIGO AND "
	Else
		cQuery += "  SE1.E1_NATUREZ = SED.ED_CODIGO AND "
	EndIF
	cQuery += "  (SED.ED_CALCPIS = 'S' OR SED.ED_CALCCOF = 'S' OR SED.ED_CALCCSL = 'S') AND SED.D_E_L_E_T_ <> '*' "
	If cCart == "R"
		cQuery += "		LEFT JOIN "+ RetSqlName( "SEA" ) + " SEA ON " 
		
		If !Empty(FWFilial("SE1")) .And. !Empty(FWFilial("SEA"))
			cQuery += " SE1.E1_FILIAL = SEA.EA_FILIAL AND "
		EndIf 
		cQuery += "			SE1.E1_NUMBOR = SEA.EA_NUMBOR AND SE1.E1_PREFIXO = SEA.EA_PREFIXO "
		cQuery += "			AND SE1.E1_NUM = SEA.EA_NUM "
		cQuery += "			AND SE1.E1_CLIENTE = SEA.EA_FORNECE "
		cQuery += "			AND SE1.E1_LOJA = SEA.EA_LOJA "
		cQuery += "			AND SE1.E1_PARCELA = SEA.EA_PARCELA "
		cQuery += "			AND SE1.E1_TIPO = SEA.EA_TIPO "
		cQuery += "			AND SEA.EA_CART = 'R' AND SEA.D_E_L_E_T_ <> '*' "				
	EndIf
	cQuery += " WHERE E5_FILIAL IN (" + cFiliais 
	cQuery += ") AND "		
	
	If Len(aCliFor) > 0  
		//Verificar determinados fornecedores (raiz do CNPJ)
		cQuery += "( " 	
		For nKco := 1 to Len(aCliFor) 
			cQuery += "(E5_CLIFOR ='"   + aCliFor[nKco,1]  + "' AND " 	
			cQuery += "E5_LOJA='"       + aCliFor[nKco,2]  + "') OR "
		Next nKco		
		//Retiro o ultimo OR
		cQuery := Left( cQuery, Len( cQuery ) - 4 ) 
		cQuery += ") AND " 	
	Else  //Apenas o Fornecedor Atual
		cQuery += "E5_CLIFOR='"+ cCodigo+ "' AND " 	
		If lLojaAtu  //Considero apenas a loja atual
			cQuery += "E5_LOJA='"+cLoja+ "' AND "
		EndIf
	Endif
	
	cQuery += "	E5_DATA = '"		+ DToS( dRef )      + "' AND "
	cQuery += "	E5_TIPO NOT IN " + FormatIn(MVABATIM,"|") + " AND "
	cQuery += "	E5_TIPO NOT IN " + FormatIn(MVPROVIS,cSepProv) + " AND "
	
	If lBQ10925 .or. lFina330
		cQuery += "	E5_TIPO NOT IN " + FormatIn(MVRECANT,cSepRec) + " AND "
	EndIf
	
	If lFina080
		cQuery += "	((E5_TIPO NOT IN " + FormatIn(MVPAGANT,cSepPag)  + ") OR "
		cQuery += "	(E5_TIPO IN " + FormatIn(MVPAGANT,cSepPag)  + " AND E5_VRETPIS + E5_VRETCOF + E5_VRETCSL = 0 ) ) AND "
	EndIf
	
	If !lJurMulDes //Desconsidero baixas onde foi baixado somente o valor da Multa e Juros. 
		cQuery += "	E5_TIPODOC NOT IN ('MT') AND "
		cQuery += "	E5_TIPODOC NOT IN ('JR') AND "
		cQuery += "	E5_VALOR <> SE5.E5_VLMULTA AND " 
		cQuery += "	E5_VALOR <> SE5.E5_VLJUROS AND "
	EndIf
	
	If cCart == "P"
		cQuery += "	E5_TIPO NOT IN " + FormatIn(MV_CPNEG,cSepNeg)  + " AND "
		cQuery += "	E5_RECPAG = 'P' AND "
	Else
		cQuery += "	E5_TIPO NOT IN " + FormatIn(MV_CRNEG,cSerNeg)  + " AND "
		cQuery += "	E5_RECPAG = 'R' AND "
	EndIf
	
	cQuery += "		(E5_MOTBX NOT IN ('FAT','IRF','PCC','LIQ','STP','DSD','ISS','INS') "
	
	If cCart == "P"
		cQuery += "			OR (E5_MOTBX='PCC' AND  E5_TIPO IN " + FormatIn(MVPAGANT,cSepPag) + " ) ) AND "
	Else		
		cQuery += "			OR (E5_MOTBX='PCC' AND  E5_TIPO IN " + FormatIn(MVRECANT,cSepRec) + " ) ) AND "
	EndIf
	
	cQuery += "	E5_SITUACA NOT IN ( 'C' , 'E' , 'X' ) AND "
	cQuery += "SE5.D_E_L_E_T_ <> '*' "                                             
	cQuery += "AND NOT EXISTS ( "
	cQuery += "SELECT A.E5_NUMERO "
	cQuery += "FROM "+RetSqlName("SE5")+" A "
	cQuery += "WHERE A.E5_FILIAL IN ("+ cFiliais
	cQuery += ") AND "	
	cQuery +=		"A.E5_PREFIXO=SE5.E5_PREFIXO AND "
	cQuery +=		"A.E5_NUMERO=SE5.E5_NUMERO AND "
	cQuery +=		"A.E5_PARCELA=SE5.E5_PARCELA AND "
	cQuery +=		"A.E5_TIPO=SE5.E5_TIPO AND "
	cQuery +=		"A.E5_CLIFOR=SE5.E5_CLIFOR AND "
	cQuery +=		"A.E5_LOJA=SE5.E5_LOJA AND "
	If cCart == "P"
		cQuery +=	"	((A.E5_SEQ=SE5.E5_SEQ AND A.E5_TIPODOC='ES') OR "
		//Para desconsiderar a baixa de um PA, pois nao grava como estorno e sim como VL
		cQuery +=	"	 (A.E5_TIPO IN " + FormatIn(MVPAGANT,cSepPag) + " AND A.E5_TIPODOC='VL' )) AND "
		cQuery +=		"A.E5_RECPAG<>'P' AND "
	Else
		cQuery +=		"A.E5_SEQ=SE5.E5_SEQ AND "
		cQuery +=		"A.E5_TIPODOC='ES' AND "
		cQuery +=		"A.E5_RECPAG<>'R' AND "
	EndIF
	cQuery +=		"A.D_E_L_E_T_<>'*')"
	
	If cCart == "P"
		cQuery +=	" AND ( CASE WHEN E5_MOTBX = 'CMP' AND E5_TIPO = '"+MVPAGANT+"' AND E5_VRETPIS+E5_VRETCOF+E5_VRETCSL >0 THEN  "
		cQuery +=	" 				(SELECT COUNT(*) AS REG "
		cQuery +=	" 					FROM "+RetSqlName("SE2")+" MES "
		cQuery +=	" 					WHERE MES.E2_FILIAL = SE5.E5_FILIAL AND MES.E2_PREFIXO = E5_PREFIXO "
		cQuery +=	" 						AND MES.E2_NUM=SE5.E5_NUMERO AND MES.E2_PARCELA=SE5.E5_PARCELA "
		cQuery +=	" 						AND MES.E2_TIPO=SE5.E5_TIPO AND MES.E2_FORNECE=SE5.E5_CLIFOR "
		cQuery +=	" 						AND MES.E2_LOJA=SE5.E5_LOJA AND MES.D_E_L_E_T_ <>'*' "
		cQuery +=	" 						AND MES.E2_TIPO = '"+MVPAGANT+"' "
		
		cQuery +=	" 						AND SUBSTRING(E5_DATA, 7, 2) = SUBSTRING(MES.E2_EMISSAO, 7, 2) "
		cQuery +=	" 						AND SUBSTRING(E5_DATA, 5, 2) = SUBSTRING(MES.E2_EMISSAO, 5, 2) "
		cQuery +=	" 						AND SUBSTRING(E5_DATA, 1, 4) = SUBSTRING(MES.E2_EMISSAO, 1, 4) "
		
		cQuery +=	"							) "
		cQuery +=	" 				WHEN E5_MOTBX = 'CMP' AND E5_TIPO <> '"+MVPAGANT+"' AND E5_VRETPIS+E5_VRETCOF+E5_VRETCSL >0 THEN "
		cQuery +=	" 				 (SELECT COUNT(*) AS REG "
		cQuery +=	" 					FROM "+RetSqlName("SE2")+" MES "
		cQuery +=	" 					WHERE MES.E2_FILIAL = SE5.E5_FILIAL "
		cQuery +=	" 						AND MES.D_E_L_E_T_ <> '*' AND "
		cQuery +=	" 						(MES.E2_PREFIXO||MES.E2_NUM||MES.E2_PARCELA||MES.E2_TIPO||MES.E2_FORNECE||MES.E2_LOJA) = E5_DOCUMEN "
		cQuery +=	" 						AND MES.E2_TIPO = '"+MVPAGANT+"' "
		
		cQuery +=	" 						AND SUBSTRING(E5_DATA, 7, 2) = SUBSTRING(MES.E2_EMISSAO, 7, 2) "
		cQuery +=	" 						AND SUBSTRING(E5_DATA, 5, 2) = SUBSTRING(MES.E2_EMISSAO, 5, 2) "
		cQuery +=	" 						AND SUBSTRING(E5_DATA, 1, 4) = SUBSTRING(MES.E2_EMISSAO, 1, 4) "
				
		cQuery +=	"							) "
		cQuery +=	"			WHEN E5_MOTBX <> 'CMP' THEN 1 
		cQuery +=	" 	END )  > 0 "			
	EndIF
	If cCart == "P" .And. lF241QRY3 .and. (lFina241 .or. lFina080)	  
		cQuery	:= ExecBlock("F241QRY3",.F.,.F.,{cQuery})
	Endif
	cQuery += " ORDER BY RECNOSE5"
Else //Tratamento para PCC na Emissão
	If cCart=="P" //Contas a Pagar
		cQuery := "SELECT E2_VALOR,E2_PIS,E2_COFINS,E2_EMISSAO,E2_CSLL,E2_ISS,E2_INSS,E2_IRRF,E2_VRETPIS,E2_VRETCOF, "
		cQuery += "E2_BASEPIS, E2_BASECOF, E2_BASECSL, E2_ORIGEM, E2_MOEDA, E2_TXMOEDA, "
		cQuery += "SED.ED_CALCPIS , SED.ED_PERCPIS, SED.ED_CALCCOF , SED.ED_PERCCOF, SED.ED_CALCCSL , SED.ED_PERCCSL, "
		cQuery += "E2_APLVLMN,E2_VRETCSL,E2_PRETPIS,E2_PRETCOF,E2_PRETCSL,E2_VRETIRF,"
		cQuery += "E2_PREFIXO,E2_NUM,E2_PARCELA,E2_TIPO,E2_NATUREZ,SE2.R_E_C_N_O_ RECNOSE2 FROM "
		cQuery += RetSqlName( "SE2" ) + " SE2 "
		cQuery += " INNER JOIN " + RetSqlName( "SED" ) + " SED ON "
		
		If !Empty(FWFilial("SE2")) .And. !Empty(FWFilial("SED"))
			cQuery += " SE2.E2_FILIAL = SED.ED_FILIAL AND "
		Else
			cQuery += " SED.ED_FILIAL = '" + xFilial( "SED" , cFilOrig ) + "' AND "
		EndIf
		
		cQuery += "  SE2.E2_NATUREZ = SED.ED_CODIGO AND "
		cQuery += "  (SED.ED_CALCPIS = 'S' OR SED.ED_CALCCOF = 'S' OR SED.ED_CALCCSL = 'S') AND SED.D_E_L_E_T_ <> '*' "
		cQuery += "WHERE E2_FILIAL IN ("+ cFiliais		
		cQuery += ") AND "		
	
		If Len(aCliFor) > 0  
			//Verificar determinados fornecedores (raiz do CNPJ)
			cQuery += "( " 	
			For nKco := 1 to Len(aCliFor) 
				cQuery += "(E2_FORNECE ='"   + aCliFor[nKco,1]  + "' AND " 	
				cQuery += "E2_LOJA='"       + aCliFor[nKco,2]  + "') OR "
			Next nKco		
			
			cQuery := Left( cQuery, Len( cQuery ) - 4 ) 
			cQuery += ") AND " 	
		Else  //Apenas o Fornecedor Atual
			cQuery += "E2_FORNECE='"+ cCodigo+ "' AND " 	
			If lLojaAtu  //Considero apenas a loja atual
				cQuery += "E2_LOJA ='"+cLoja+ "' AND "
			EndIf
		Endif
		
		If nVencto == 2
			cQuery += "E2_VENCREA  = '" + DToS( dRef )      + "' AND "
		ElseIf nVencto == 1 .OR. EMPTY(nVencto)                                        
			cQuery += "E2_EMISSAO = '" + DToS( dRef )      + "' AND "
		ElseIf nVencto == 3 
			cQuery += "E2_EMIS1  = '" + DToS( dRef )      + "' AND "			
		Endif
		
		If lFatCom //Não considera o título posicionado que está sendo gravado pelo compras/faturamento. 
			cQuery += " NOT (E2_FILIAL = '"+SE2->E2_FILIAL+"' AND "
			cQuery += " E2_PREFIXO = '"+SE2->E2_PREFIXO+"' AND "
			cQuery += " E2_NUM = '"+SE2->E2_NUM+"' AND "
			cQuery += " E2_PARCELA = '"+SE2->E2_PARCELA+"' AND "
			cQuery += " E2_TIPO = '"+SE2->E2_TIPO+"' AND "
			cQuery += " E2_FORNECE = '"+SE2->E2_FORNECE+"' AND "
			cQuery += " E2_LOJA = '"+SE2->E2_LOJA+"') AND "
		EndIf
		  		
		cQuery += "E2_TIPO NOT IN " + FormatIn(MVABATIM,"|") + " AND "
		cQuery += "E2_TIPO NOT IN " + FormatIn(MV_CPNEG,cSepNeg)  + " AND "
		cQuery += "E2_TIPO NOT IN " + FormatIn(MVPROVIS,cSepProv) + " AND "
		
		If FwIsInCallStack("FA050Nat2") .And. M->E2_TIPO $ MVPAGANT
			cQuery += " E2_TIPO = '"+MVPAGANT+"'   AND  "
		ElseIf SE2->E2_TIPO $ MVPAGANT
			cQuery += " E2_TIPO = '"+MVPAGANT+"'   AND  "
		Else
			cQuery += " E2_TIPO <> '"+MVPAGANT+"'   AND  "
		EndIF
		
		cQuery += "(E2_FATURA = '"+Space(TamSX3("E2_FATURA")[1])+"' OR "
		cQuery += "E2_FATURA = 'NOTFAT') AND " 	
		cQuery += "	E2_APLVLMN <> '2' AND "
		
		// não considera titulo pai de desdobramento para imposto
		cQuery += "(E2_DESDOBR <> 'S' OR ( E2_DESDOBR = 'S' AND E2_STATUS <> 'D')) AND "    
		cQuery += "SE2.D_E_L_E_T_<> '*' "
	Else //Contas a Receber
		cQuery := "SELECT E1_VALOR,E1_PIS,E1_COFINS,E1_CSLL,E1_IRRF,E1_ISS, E1_INSS,E1_SABTPIS,E1_SABTCOF,E1_SABTCSL,E1_DESDOBR, "
		cQuery += "E1_PREFIXO,E1_NUM,E1_PARCELA,E1_TIPO,E1_CLIENTE,E1_LOJA,E1_NATUREZ,E1_FATURA,E1_VENCREA,E1_BAIXA,E1_MOEDA,E1_TXMOEDA,"	
		cQuery += "SED.ED_CALCPIS , SED.ED_PERCPIS, SED.ED_CALCCOF , SED.ED_PERCCOF, SED.ED_CALCCSL , SED.ED_PERCCSL, E1_EMISSAO, "	
		cQuery += 	"E1_SABTIRF ,  "
		cQuery += 	"E1_BASEPIS , E1_BASECOF, E1_BASECSL,E1_ORIGEM, "
		cQuery += "	SE1.R_E_C_N_O_ RECNOSE1 FROM "
		cQuery += RetSqlName( "SE1" ) + " SE1 " 
		cQuery += " INNER JOIN " + RetSqlName( "SED" ) + " SED ON "
		
		If !Empty(FWFilial("SE1")) .And. !Empty(FWFilial("SED"))
			cQuery += " SE1.E1_FILIAL = SED.ED_FILIAL AND "
		ElseIf !Empty(cFilOrig)
			cQuery += " SED.ED_FILIAL = '" + xFilial( "SED" , cFilOrig ) + "' AND "
		Else
			cQuery += " SED.ED_FILIAL = '" + FWxFilial("SED") + "' AND "
		EndIf
		
		cQuery += "  SE1.E1_NATUREZ = SED.ED_CODIGO AND "
		cQuery += "  (SED.ED_CALCPIS = 'S' OR SED.ED_CALCCOF = 'S' OR SED.ED_CALCCSL = 'S') AND SED.D_E_L_E_T_ <> '*' "
		
		cQuery += "WHERE E1_FILIAL IN ("+ cFiliais
		
		cQuery += ") AND "		
	
		If Len(aCliFor) > 0  	
			cQuery += "( " 	
			For nKco := 1 to Len(aCliFor) 
				cQuery += "(E1_CLIENTE ='"   + aCliFor[nKco,1]  + "' AND " 	
				cQuery += "E1_LOJA='"       + aCliFor[nKco,2]  + "') OR "
			Next nKco		
			
			cQuery := Left( cQuery, Len( cQuery ) - 4 ) 
			cQuery += ") AND " 	
		Else  //Apenas o Cliente Atual
			cQuery += "E1_CLIENTE='"+ cCodigo+ "' AND " 	
			If lLojaAtu  //Considero apenas a loja atual
				cQuery += "E1_LOJA ='"+cLoja+ "' AND "
			EndIf
		Endif
		
		If nVencto == 2
			cQuery += "E1_VENCREA  = '" + DToS( dRef )      + "' AND "
		ElseIf nVencto == 1 .OR. EMPTY(nVencto)                                        
			cQuery += "E1_EMISSAO = '" + DToS( dRef )      + "' AND "
		ElseIf nVencto == 3 
			cQuery += "E1_EMIS1  = '" + DToS( dRef )      + "' AND "			
		Endif
		
		If lFatCom //Não considera o título posicionado que está sendo gravado pelo compras/faturamento.
			cQuery += " NOT (E1_FILIAL = '"+SE1->E1_FILIAL+"' AND "
			cQuery += " E1_PREFIXO = '"+SE1->E1_PREFIXO+"' AND "
			cQuery += " E1_NUM = '"+SE1->E1_NUM+"' AND "
			cQuery += " E1_PARCELA = '"+SE1->E1_PARCELA+"' AND "
			cQuery += " E1_TIPO = '"+SE1->E1_TIPO+"' AND "
			cQuery += " E1_CLIENTE = '"+SE1->E1_CLIENTE+"' AND "
			cQuery += " E1_LOJA = '"+SE1->E1_LOJA+"') AND "
		EndIf
  			
		cQuery += "E1_TIPO NOT IN " + FormatIn(MVABATIM,"|") + " AND "	                    
		cQuery += "E1_TIPO NOT IN " + FormatIn(MV_CRNEG,cSepNeg)  + " AND "
		cQuery += "E1_TIPO NOT IN " + FormatIn(MVPROVIS,cSepProv) + " AND "
		cQuery += "E1_TIPO <> '"+MVRECANT+"'   AND  "	
		cQuery += "(E1_FATURA = '"+Space(TamSX3("E1_FATURA")[1])+"' OR "
		cQuery += "E1_FATURA = 'NOTFAT') AND " 
		cQuery += "E1_APLVLMN <> '2' AND "
		
		If FwIsInCallStack("FA040Natur") .And. M->E1_TIPO $ MVRECANT
			cQuery += " E1_TIPO = '"+MVRECANT+"'   AND  "
		ElseIf SE1->E1_TIPO $ MVPAGANT
			cQuery += " E1_TIPO = '"+MVRECANT+"'   AND  "
		Else
			cQuery += " E1_TIPO <> '"+MVRECANT+"'   AND  "
		EndIF
		
		// não considera titulo pai de desdobramento para imposto
		cQuery += "(E1_DESDOBR <> '1' OR ( E1_DESDOBR = '1' AND E1_STATUS <> 'B')) AND "
		If !lCodRetPCC 
			cQuery += " SE1.D_E_L_E_T_=' '"
		Else
			If FwIsInCallStack("FA040Inclu")
				If !Empty(M->E1_CODRET)    
					cQuery += " E1_CODRET <> ' ' AND SE1.D_E_L_E_T_=' '"
				Else
					cQuery += " E1_CODRET = ' ' AND SE1.D_E_L_E_T_=' '"
				EndIf
			ElseIf lFatCom
				If SED->ED_PCCINDV == '1'
					cQuery += " E1_CODRET <> ' ' AND SE1.D_E_L_E_T_=' '"
				Else
					cQuery += " E1_CODRET = ' ' AND SE1.D_E_L_E_T_=' '"
				EndIf
			Else
				cQuery += " SE1.D_E_L_E_T_=' '"
			EndIf
		EndIf                                              	
	EndIf	
EndIf

cQuery := ChangeQuery( cQuery ) 

If Select(cAliasQry) > 0
	( cAliasQRY )->( dbCloseArea() )
Endif			

dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), cAliasQry, .F., .T. )

While !( cAliasQRY )->( Eof())			
			
	If lPCCBaixa .And. lMotBxMBco              
		If !Fa080MovBc((cAliasQRY)->E5_MOTBX)
			(cAliasQRY)->(DbSkip())
			Loop
		Endif
	Endif
	
	If lFINEXEC
		lRet := ExecBlock("FINEXEC",.F.,.F.,{cAliasQry})
		If lRet
			(cAliasQRY)->(DbSkip())
			Loop
		Endif
	EndIf
	
	If lAltEmi .and. cCart=="R" .and. ((cAliasQRY)->RECNOSE1 == SE1->(Recno())) 
		(cAliasQRY)->(DbSkip())
		Loop
	ElseIf lAltEmi .and. cCart=="P" .and. ((cAliasQRY)->RECNOSE2 == SE2->(Recno()))
		(cAliasQRY)->(DbSkip())
		Loop
	EndIf
		
	
	lRecIssCR	:= .F.
	If cCart == "R"
		aArSA1 := SA1->(GetArea())
		SA1->(dbSetOrder(1))
		SA1->(dbSeek(xFilial("SA1")+IIF(lPCCBaixa,(cAliasQRY)->(E5_CLIFOR+E5_LOJA),(cAliasQRY)->(E1_CLIENTE+E1_LOJA))))
		// Posiciona no cliente para verificar modo de retencao de ISS
		lRecIssCR := (SA1->A1_RECISS == "1" .And. GetNewPar("MV_DESCISS",.F.))
		RestArea(aArSA1)
	EndIf
	
	nBSEPis	:= IIF(cCart=="P", (cAliasQRY)->E2_BASEPIS, IIF(!Empty((cAliasQRY)->E1_BASEPIS),(cAliasQRY)->E1_BASEPIS, (cAliasQRY)->E1_VALOR))
	nBSECof	:= IIF(cCart=="P", (cAliasQRY)->E2_BASECOF, IIF(!Empty((cAliasQRY)->E1_BASECOF),(cAliasQRY)->E1_BASECOF, (cAliasQRY)->E1_VALOR))
	nBSECsl	:= IIF(cCart=="P", (cAliasQRY)->E2_BASECSL, IIF(!Empty((cAliasQRY)->E1_BASECSL),(cAliasQRY)->E1_BASECSL, (cAliasQRY)->E1_VALOR))
	
	IF lPCCBaixa
	
		// Tratamento do parâmetro MV_MRETISS de acordo com a filial do registro posicionado pela query de cumulatividade.
		If lConsFil .And. cCart == "P"
			lCalcIssBx	:= SuperGetMV("MV_MRETISS",.T.,"1", (cAliasQRY)->E2_FILIAL ) == "2"
		EndIf
		
		nImpRetEmi    := 0
		nSaldo 		:= IIF(cCart == "P",(cAliasQRY)->E2_SALDO, (cAliasQRY)->E1_SALDO )
		lLiqFat		:= IIF(cCart == "P",(!Empty((cAliasQRY)->E2_FATURA) .Or. !Empty((cAliasQRY)->E2_NUMLIQ)), (!Empty((cAliasQRY)->E1_FATURA) .Or. !Empty((cAliasQRY)->E1_NUMLIQ)) )
		
		nValTit 		:= IIF(cCart=="P", (cAliasQRY)->E2_VALOR, (cAliasQRY)->E1_VALOR)
		If !lCalcIssBx
			nImpRetEmi := IIF(cCart=="P", (cAliasQRY)->E2_ISS, IIF(lRecIssCR, (cAliasQRY)->E1_ISS, 0))
		EndIf 
		If !lIrpfBaixa
			nImpRetEmi += IIF(cCart=="P", (cAliasQRY)->E2_IRRF, (cAliasQRY)->E1_IRRF)
		EndIf
		If !lInssBx
			nImpRetEmi += IIF(cCart=="P", (cAliasQRY)->E2_INSS, (cAliasQRY)->E1_INSS)
		EndIf
		
		IF cCart=="R"
			nValTit -= nImpRetEmi
		EndIf
		
		nVret := IIF(lPccBaixa .And. (cAliasQRY)->E5_PRETPIS <> "1", (cAliasQRY)->(E5_VRETPIS+E5_VRETCOF+E5_VRETCSL), 0)
		nVret += IIF(lCalcIssBx .And. (cCart == "P" .Or. lRecIssCR), (cAliasQRY)->E5_VRETISS, 0)
		nVret += IIF(lIrpfBaixa .And. (cAliasQRY)->E5_PRETIRF <> "1", (cAliasQRY)->E5_VRETIRF, 0)
		nVret += IIF(lInssBx .And. (cAliasQRY)->E5_PRETINS <> "1", (cAliasQRY)->E5_VRETINS, 0)
		
		IF cCart=="R"
			aArea	:= SE1->(GetArea())
			If SE1->(dbSeek(xFilial("SE1")+( cAliasQRY )->E5_PREFIXO + ( cAliasQRY )->E5_NUMERO + ( cAliasQRY )->E5_PARCELA+"AB-"+( cAliasQRY )->E5_CLIFOR + ( cAliasQRY )->E5_LOJA))
				nAbat	:= SE1->E1_VALOR
			EndIf
			SE1->(RestArea(aArea))
		EndIf		
		//Baixas que não atingiu o mínimo, mesmo dia ou Baixa de Faturas com Impostos na Baixa que já foram retidos
		If nSaldo == 0 .And. (cAliasQRY)->ATG == 0  .And. ( (!lLiqFat .And. (nBSEPis == (( cAliasQRY )->E5_VALOR+nImpRetEmi+nVret)) .Or. ;
		(cAliasQRY)->E5_PRETPIS == "1" ) .Or. 	(lLiqFat .And. nValTit == (( cAliasQRY )->E5_VALOR+nVret))  )
			nBasePis := nBSEPis
			nBaseCof := nBSECof
			nBaseCsl := nBSECsl
		//Baixas Parciais de títulos que geram Liquidações/Faturas
		ElseIf nSaldo == 0 .And. !lLiqFat  .And. ( cAliasQRY )->LIQFAT > 0 
			nBasePis := nBSEPis - ( cAliasQRY )->E5_VALOR  
			nBaseCof := nBSECof - ( cAliasQRY )->E5_VALOR 
			nBaseCsl := nBSECsl - ( cAliasQRY )->E5_VALOR
		//Recomposição de saldo de rotinas que utilizaram as rotinas de baixas.
		ElseIf nSaldo == 0 .And. !lLiqFat .AND. IIF(cCart=="R",(( cAliasQRY )->E1_VALOR == ( cAliasQRY )->E1_BASEPIS), .T.)
		 	If cCart=="R" .and. nImpRetEmi > 0 .and. ( cAliasQRY )->E1_VALOR == ( cAliasQRY )->E5_VALOR + nAbat + nImpRetEmi // baixa total
		 		nBasePis := nBSEPis - (( cAliasQRY )->E5_VALOR + nAbat + nImpRetEmi )
				nBaseCof := nBSECof - (( cAliasQRY )->E5_VALOR + nAbat + nImpRetEmi ) 
				nBaseCsl := nBSECsl - (( cAliasQRY )->E5_VALOR + nAbat + nImpRetEmi )
			ElseIf cCart=="R" .and. nImpRetEmi > 0 .and. ( cAliasQRY )->E1_VALOR <> ( cAliasQRY )->E5_VALOR + nAbat + nImpRetEmi // baixa parcial
				aBaixa := Sel070Baixa( "VL /V2 /BA /RA /CP /LJ /"+MV_CRNEG,( cAliasQRY )->E5_PREFIXO, ( cAliasQRY )->E5_NUMERO, ( cAliasQRY )->E5_PARCELA, ( cAliasQRY )->E5_TIPO,,,( cAliasQRY )->E5_CLIFOR,( cAliasQRY )->E5_LOJA,,,,)//procuro as baixas deste titulo
				//Exibe na tela de Cancelamento as baixas na ordem que foram feitas
				aSort(aBaixa,,,{|x,y| SubStr(x,Len(x)-1,Len(x)) < SubStr(y,Len(y)-1,Len(y))})
				If Len(aBaixa) > 1 //somente soma os impostos na emissao caso for a ultima baixa
					If (( cAliasQRY )->E5_PREFIXO+" "+( cAliasQRY )->E5_NUMERO+Iif(Len(( cAliasQRY )->E5_NUMERO)==TamSX3("E5_NUMERO")[1],Space(TamSX3("E5_NUMERO")[1]),"")+" "+( cAliasQRY )->E5_PARCELA+" "+( cAliasQRY )->E5_TIPO+" "+( cAliasQRY )->E5_CLIFOR+" "+( cAliasQRY )->E5_LOJA+" "+DTOC(STOD(( cAliasQRY )->E5_DATA))+" "+Transf(( cAliasQRY )->E5_VALOR,"@E 9999,999,999.99")+"   "+( cAliasQRY )->E5_SEQ)  == aBaixa[Len(aBaixa)]
						nBasePis := nBSEPis - (( cAliasQRY )->E5_VALOR + nAbat + nImpRetEmi )
						nBaseCof := nBSECof - (( cAliasQRY )->E5_VALOR + nAbat + nImpRetEmi ) 
						nBaseCsl := nBSECsl - (( cAliasQRY )->E5_VALOR + nAbat + nImpRetEmi )
					Else
						nBasePis := nBSEPis - ( cAliasQRY )->E5_VALOR 
						nBaseCof := nBSECof - ( cAliasQRY )->E5_VALOR 
						nBaseCsl := nBSECsl - ( cAliasQRY )->E5_VALOR
					EndIf
				EndIf
			Else
				nBasePis := nBSEPis - (( cAliasQRY )->E5_VALOR + nAbat + nImpRetEmi )
				nBaseCof := nBSECof - (( cAliasQRY )->E5_VALOR + nAbat + nImpRetEmi ) 
				nBaseCsl := nBSECsl - (( cAliasQRY )->E5_VALOR + nAbat + nImpRetEmi )
			EndIf
		ElseIf nSaldo == 0 .And. cCart=="R" .and. ( cAliasQRY )->E1_VALOR <> ( cAliasQRY )->E1_BASEPIS
			nBasePis := nBSEPis
			nBaseCof := nBSECof
			nBaseCsl := nBSECsl
		Else
			nValor := ( cAliasQRY )->E5_VALOR
			If nSaldo > 0 
				nValor += IIF(lLiquido, nVret, 0)			
			EndIf
							
			nBasePis := nBaseCof := nBaseCsl := nValor 
		EndIf
	Else
		nBasePis := nBSEPis
		nBaseCof := nBSECof
		nBaseCsl := nBSECsl
	EndIf
	
	//Conversão monetaria das bases para moeda forte(MOEDA1)
	If !lPccBaixa
		If cCart == "P"	// Contas a Pagar
			 If (cAliasQRY)->E2_MOEDA != 1
				nBasePis := &(cRndPis)(xMoeda(nBSEPis,(cAliasQRY)->E2_MOEDA,1,(cAliasQRY)->E2_EMISSAO,3,(cAliasQRY)->E2_TXMOEDA),MsDecimais(1))
				nBaseCof := &(cRndCof)(xMoeda(nBSECof,(cAliasQRY)->E2_MOEDA,1,(cAliasQRY)->E2_EMISSAO,3,(cAliasQRY)->E2_TXMOEDA),MsDecimais(1))
				nBaseCsl := &(cRndCsl)(xMoeda(nBSECsl,(cAliasQRY)->E2_MOEDA,1,(cAliasQRY)->E2_EMISSAO,3,(cAliasQRY)->E2_TXMOEDA),MsDecimais(1))
			 EndIf
		ElseIf cCart == "R" // Contas a Receber
			 If (cAliasQRY)->E1_MOEDA != 1
				nBasePis := &(cRndPis)(xMoeda(nBSEPis,(cAliasQRY)->E1_MOEDA,1,(cAliasQRY)->E1_EMISSAO,3,(cAliasQRY)->E1_TXMOEDA),MsDecimais(1))
				nBaseCof := &(cRndCof)(xMoeda(nBSECof,(cAliasQRY)->E1_MOEDA,1,(cAliasQRY)->E1_EMISSAO,3,(cAliasQRY)->E1_TXMOEDA),MsDecimais(1))
				nBaseCsl := &(cRndCsl)(xMoeda(nBSECsl,(cAliasQRY)->E1_MOEDA,1,(cAliasQRY)->E1_EMISSAO,3,(cAliasQRY)->E1_TXMOEDA),MsDecimais(1))
			 EndIf
		EndIf
	EndIf
	
	If cCart == "P"	
		aPercPcc := GetPerPCC((cAliasQRY)->E2_NATUREZ,(cAliasQRY)->E2_ORIGEM,cCart,(cAliasQRY)->RECNOSE2)
	Else		
		aPercPcc := GetPerPCC((cAliasQRY)->E1_NATUREZ,(cAliasQRY)->E1_ORIGEM,cCart,(cAliasQRY)->RECNOSE1) 
	Endif	
		
	If (cAliasQRY)->ED_CALCPIS == "S" .and. Iif(cCart == "P", SA2->A2_RECPIS == '2', SA1->A1_RECPIS $ 'S|P')
		nTCalcPis += &(cRndPis)((nBasePis * aPercPcc[1] / 100), 2)
	EndIf
	
	If (cAliasQRY)->ED_CALCCOF == "S" .and. Iif(cCart == "P", SA2->A2_RECCOFI == '2', SA1->A1_RECCOFI $ 'S|P')
		nTCalcCof += &(cRndCof)((nBaseCof * aPercPcc[2] / 100), 2)	
	EndIf
	
	If (cAliasQRY)->ED_CALCCSL == "S" .and. Iif(cCart == "P", SA2->A2_RECCSLL == '2', SA1->A1_RECCSLL $ 'S|P')
		nTCalcCsl += &(cRndCsl)((nBaseCsl * aPercPcc[3] / 100), 2)
	EndIf
	
	//Total Retido
	IF lPccBaixa
		If (cAliasQRY)->E5_PRETPIS $ "3|4|5|7" .Or. (EMPTY((cAliasQRY)->E5_PRETPIS) .And.  (cAliasQRY)->E5_VRETPIS > 0)
			nTotRtPis		+= (cAliasQRY)->E5_VRETPIS
		EndIf
		
		If (cAliasQRY)->E5_PRETCOF $ "3|4|5|7" .OR. (EMPTY((cAliasQRY)->E5_PRETCOF) .And.  (cAliasQRY)->E5_VRETCOF > 0)
			nTotRtCof		+= (cAliasQRY)->E5_VRETCOF
		EndIf
		
		If (cAliasQRY)->E5_PRETCSL $ "3|4|5|7" .OR. (EMPTY((cAliasQRY)->E5_PRETCSL) .And.  (cAliasQRY)->E5_VRETCSL > 0)
			nTotRtCsl		+= (cAliasQRY)->E5_VRETCSL
		Endif
	Else
		If cCart == "P"
			cOrigem := AllTrim((cAliasQRY)->E2_ORIGEM)
			If (cAliasQRY)->E2_PRETPIS $ "3|4|7" .Or. (EMPTY((cAliasQRY)->E2_PRETPIS) .And.  (cAliasQRY)->E2_VRETPIS > 0) .Or. AllTrim((cAliasQRY)->E2_ORIGEM) == "MATA100"
				nTotRtPis		+= IIF(cOrigem == "MATA100",(cAliasQRY)->E2_PIS,(cAliasQRY)->E2_VRETPIS)
			EndIf
			If (cAliasQRY)->E2_PRETCOF $ "3|4|7" .OR. (EMPTY((cAliasQRY)->E2_PRETCOF) .And.  (cAliasQRY)->E2_VRETCOF > 0) .Or. AllTrim((cAliasQRY)->E2_ORIGEM) == "MATA100"
				nTotRtCof		+= IIF(cOrigem == "MATA100",(cAliasQRY)->E2_COFINS,(cAliasQRY)->E2_VRETCOF)
			EndIf
			If (cAliasQRY)->E2_PRETCSL $ "3|4|7" .OR. (EMPTY((cAliasQRY)->E2_PRETCSL) .And.  (cAliasQRY)->E2_VRETCSL > 0) .Or. AllTrim((cAliasQRY)->E2_ORIGEM) == "MATA100"
				nTotRtCsl		+= IIF(cOrigem == "MATA100",(cAliasQRY)->E2_CSLL,(cAliasQRY)->E2_VRETCSL)
			EndIf
		Else
			If (cAliasQRY)->E1_PIS > 0
				nTotRtPis		+= (cAliasQRY)->E1_PIS
			EndIf
			If (cAliasQRY)->E1_COFINS > 0
				nTotRtCof		+= (cAliasQRY)->E1_COFINS
			EndIf
			If (cAliasQRY)->E1_CSLL > 0
				nTotRtCsl		+= (cAliasQRY)->E1_CSLL
			EndIf
		EndIF			
	EndIf
	
	(cAliasQRY)->(DbSkip())
EndDo

If lPCCBaixa  
	If 	cCart == "P"
		cQuery := "	SELECT E2_VALOR,E2_PIS,E2_COFINS,E2_EMISSAO,E2_CSLL,E2_ISS,E2_INSS,E2_IRRF,E2_VRETPIS,E2_VRETCOF,E2_VRETCSL, "
		cQuery += "		E2_PRETPIS,E2_PRETCOF,E2_PRETCSL,E2_NUMBOR,E2_PREFIXO,E2_NUM,E2_PARCELA,E2_TIPO,E2_FORNECE,E2_LOJA,E2_MOEDA, "
		cQuery += "			E2_ACRESC,E2_DECRESC,E2_FATURA,E2_SALDO,E2_VENCREA,E2_BASEPIS,E2_BASECOF, E2_BASECSL,E2_SEST,E2_DTBORDE,E2_APLVLMN,E2_ORIGEM,E2_NUMTIT,E2_FORNPAI, "
		cQuery += "		SED.ED_CALCPIS , SED.ED_PERCPIS, SED.ED_CALCCOF , SED.ED_PERCCOF, SED.ED_CALCCSL , SED.ED_PERCCSL, SE2.E2_NUMLIQ,SE2.E2_NATUREZ, "
		If lF241CMP2 .And. (lFina241 .or. lFina080)	
			cQuery	+= ExecBlock("F241CMP2",.F.,.F., {cQuery}) + ","
		EndIf
		cQuery += "		SE2.R_E_C_N_O_ RECNO "
		
		cQuery += "		FROM "+ RetSqlName( "SE2" ) + " SE2 "
		cQuery += "		INNER JOIN "+ RetSqlName( "SED" ) + " SED ON " 
		
		If !Empty(FWFilial("SE2")) .And. !Empty(FWFilial("SED"))
			cQuery += " SE2.E2_FILIAL = SED.ED_FILIAL AND "
		Else
			cQuery += " SED.ED_FILIAL = '" + xFilial( "SED" , cFilOrig ) + "' AND "
		EndIf 
		
		cQuery += "			SE2.E2_NATUREZ = SED.ED_CODIGO AND (SED.ED_CALCPIS = 'S' OR SED.ED_CALCCOF = 'S' OR SED.ED_CALCCSL = 'S') AND SED.D_E_L_E_T_ <> '*' " 
		
  		cQuery += "		WHERE E2_FILIAL IN ("+ cFiliais		
		cQuery += "		) AND "		
	
		If Len(aCliFor) > 0  
			//Verificar determinados fornecedores (raiz do CNPJ)
			cQuery += "( " 	
			For nKco := 1 to Len(aCliFor) 
				cQuery += "(E2_FORNECE ='"   + aCliFor[nKco,1]  + "' AND " 	
				cQuery += "E2_LOJA='"       + aCliFor[nKco,2]  + "') OR "
			Next nKco		
			
			cQuery := Left( cQuery, Len( cQuery ) - 4 ) 
			cQuery += ") AND " 	
		Else  //Apenas o Fornecedor Atual
			cQuery += "E2_FORNECE='"+ cCodigo+ "' AND " 	
			If lLojaAtu  //Considero apenas a loja atual
				cQuery += "E2_LOJA ='"+cLoja+ "' AND "
			EndIf
		Endif
		
		If !lFina241 .And. !Empty(SE2->E2_NUMBOR) //Não considera o título posicionado que está sendo baixado pelo FINA080/090.
			cQuery += " NOT (E2_FILIAL = '"+SE2->E2_FILIAL+"' AND "
			cQuery += " E2_PREFIXO = '"+SE2->E2_PREFIXO+"' AND "
			cQuery += " E2_NUM = '"+SE2->E2_NUM+"' AND "
			cQuery += " E2_PARCELA = '"+SE2->E2_PARCELA+"' AND "
			cQuery += " E2_TIPO = '"+SE2->E2_TIPO+"' AND "
			cQuery += " E2_FORNECE = '"+SE2->E2_FORNECE+"' AND "
			cQuery += " E2_LOJA = '"+SE2->E2_LOJA+"') AND "
		EndIf
		
  		cQuery += " E2_DTBORDE = '" + DToS( dRef )      + "' AND "
		cQuery += " E2_TIPO NOT IN " + FormatIn(MVABATIM,"|") + " AND "
		cQuery += " E2_TIPO NOT IN " + FormatIn(MV_CPNEG,cSepNeg)  + " AND "
		cQuery += " E2_TIPO NOT IN " + FormatIn(MVPROVIS,cSepProv) + " AND "
		cQuery += " E2_TIPO NOT IN " + FormatIn(MVPAGANT,cSepPag)  + " AND "
		
		cQuery += "(E2_SALDO>0 OR E2_NUMBOR <> '"+Space(TamSX3("E2_NUMBOR")[1])+"') AND "
		cQuery += "E2_NUMBOR <> '"+Space(TamSX3("E2_NUMBOR")[1])+"' AND "
		
		If lFina241
			If !lFinxOrd
				cQuery += " (SE2.R_E_C_N_O_ < "+alltrim(STR(SE2->(RECNO())))+ " 
			Else
				cQuery	+= " (" + ExecBlock("FinxOrd",.F.,.F., {cQuery})
			Endif			
			cQuery += " OR SE2.E2_NUMBOR <> '"+SE2->E2_NUMBOR+"' ) AND "
		Endif
		cQuery += " E2_APLVLMN <> '2' AND "
		cQuery += " SE2.D_E_L_E_T_ <> '*' "
  	Else
  		
  		cQuery	:=	"SELECT E1_VALOR,	E1_PIS,E1_COFINS,E1_CSLL,E1_IRRF,E1_SABTPIS,E1_SABTCOF,E1_SABTCSL,E1_SALDO,E1_TIPOLIQ,"
		cQuery	+=	"	E1_PREFIXO,E1_NUM,	E1_PARCELA,E1_TIPO,E1_CLIENTE,E1_LOJA,E1_NATUREZ,E1_MOEDA,E1_TXMOEDA,E1_VENCREA, "
		cQuery += "SED.ED_CALCPIS , SED.ED_PERCPIS, SED.ED_CALCCOF , SED.ED_PERCCOF, SED.ED_CALCCSL , SED.ED_PERCCSL, SE1.E1_NUMLIQ,SE1.E1_FATURA,"				
		cQuery += " SE1.E1_BASEPIS, E1_BASECOF, E1_BASECSL,E1_ORIGEM, "
		cQuery += "	SE1.R_E_C_N_O_ RECNO FROM "
		cQuery += RetSqlName( "SE1" ) + " SE1 " 
		cQuery += " INNER JOIN " + RetSqlName( "SED" ) + " SED ON "
		
		If !Empty(FWFilial("SE1")) .And. !Empty(FWFilial("SED"))
			cQuery += " SE1.E1_FILIAL = SED.ED_FILIAL AND "
		Else
			cQuery += " SED.ED_FILIAL = '" + xFilial( "SED" , cFilOrig ) + "' AND "
		EndIf
		
		cQuery += "  SE1.E1_NATUREZ = SED.ED_CODIGO AND "
		cQuery += "  (SED.ED_CALCPIS = 'S' OR SED.ED_CALCCOF = 'S' OR SED.ED_CALCCSL = 'S') AND SED.D_E_L_E_T_ <> '*' "
		cQuery += "  INNER JOIN "+ RetSqlName( "SEA" ) + " SEA ON " 
  
  		If !Empty(FWFilial("SE1")) .And. !Empty(FWFilial("SEA"))
   			cQuery += " SE1.E1_FILIAL = SEA.EA_FILIAL AND "
 	 	EndIf 
				
  		cQuery += "   SE1.E1_NUMBOR = SEA.EA_NUMBOR AND SEA.EA_CART = 'R' AND SEA.D_E_L_E_T_ <> '*' "				
		cQuery += " AND SE1.E1_PREFIXO = SEA.EA_PREFIXO "
		cQuery += " AND SE1.E1_NUM = SEA.EA_NUM "
		cQuery += " AND SE1.E1_PARCELA = SEA.EA_PARCELA "
		cQuery += " AND SE1.E1_TIPO = SEA.EA_TIPO "
		cQuery += "		WHERE E1_FILIAL IN ("+ cFiliais		
		cQuery += "		) AND "		
	
		If Len(aCliFor) > 0  
			//Verificar determinados fornecedores (raiz do CNPJ)
			cQuery += "( " 	
			For nKco := 1 to Len(aCliFor) 
				cQuery += "(E1_CLIENTE ='"   + aCliFor[nKco,1]  + "' AND " 	
				cQuery += "E1_LOJA='"       + aCliFor[nKco,2]  + "') OR "
			Next nKco		
			
			cQuery := Left( cQuery, Len( cQuery ) - 4 ) 
			cQuery += ") AND " 	
		Else  //Apenas o Fornecedor Atual
			cQuery += "E1_CLIENTE='"+ cCodigo+ "' AND " 	
			If lLojaAtu  //Considero apenas a loja atual
				cQuery += "E1_LOJA ='"+cLoja+ "' AND "
			EndIf
		Endif
		
		If !lFina061 .And. !Empty(SE1->E1_NUMBOR)  //Não considera o título posicionado que está sendo baixado pelo FINA070/110.
			cQuery += " NOT (E1_FILIAL = '"+SE1->E1_FILIAL+"' AND "
			cQuery += " E1_PREFIXO = '"+SE1->E1_PREFIXO+"' AND "
			cQuery += " E1_NUM = '"+SE1->E1_NUM+"' AND "
			cQuery += " E1_PARCELA = '"+SE1->E1_PARCELA+"' AND "
			cQuery += " E1_TIPO = '"+SE1->E1_TIPO+"' AND "
			cQuery += " E1_CLIENTE = '"+SE1->E1_CLIENTE+"' AND "
			cQuery += " E1_LOJA = '"+SE1->E1_LOJA+"') AND "
		EndIf
		
		if SEA->( FieldPos("EA_ORIGEM") ) > 0
			cQuery += " EA_ORIGEM = '" + PADR("FINA061",TamSX3("EA_ORIGEM")[1])  + "' AND "
		Endif
		cQuery += " 	E1_DATABOR = '" + DToS( dRef )      + "' "
		cQuery += "   AND E1_TIPO NOT IN " + FormatIn(MVPROVIS+"/"+MVRECANT+"/"+MV_CRNEG+"/"+MVENVBCOR,"/")
		cQuery += "	AND (E1_SALDO>0 OR E1_NUMBOR <> '"+Space(TamSX3("E1_NUMBOR")[1])+"')  "
		cQuery += " AND E1_PORTADO <> ' ' "  		
		
		If lFina061
			cQuery += "AND (SE1.R_E_C_N_O_ < "+alltrim(STR(SE1->(RECNO())))+" OR 	"
			cQuery += " SE1.E1_NUMBOR <> '"+SE1->E1_NUMBOR+"' )  "
		Endif
		
		cQuery += " AND E1_APLVLMN <> '2' AND "
		cQuery += " SE1.D_E_L_E_T_ <> '*' "
		
	EndIf
	
	If cCart == "P" .And. lF241QRY2 .And. (lFina241 .or. lFina080)	
		cQuery	+= ExecBlock("F241QRY2",.F.,.F., {cQuery})
	Endif			
	
	cQuery := ChangeQuery( cQuery ) 

	If Select(cAliasQry) > 0
		( cAliasQRY )->( dbCloseArea() )
	Endif			
	
	dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), cAliasQry, .F., .T. )

	While !( cAliasQRY )->( Eof())	
		
		nSaldo 		:= IIF(cCart == "P",(cAliasQRY)->E2_SALDO, (cAliasQRY)->E1_SALDO )
		lLiqFat		:= IIF(cCart == "P",(!Empty((cAliasQRY)->E2_FATURA) .Or. !Empty((cAliasQRY)->E2_NUMLIQ)), (!Empty((cAliasQRY)->E1_FATURA) .Or. !Empty((cAliasQRY)->E1_NUMLIQ)) )
		
		nBasePis := IIF(cCart=="P", (cAliasQRY)->E2_BASEPIS, IIF(!Empty((cAliasQRY)->E1_BASEPIS),(cAliasQRY)->E1_BASEPIS, (cAliasQRY)->E1_VALOR))
		nBaseCof := IIF(cCart=="P", (cAliasQRY)->E2_BASECOF, IIF(!Empty((cAliasQRY)->E1_BASECOF),(cAliasQRY)->E1_BASECOF, (cAliasQRY)->E1_VALOR))
		nBaseCsl := IIF(cCart=="P", (cAliasQRY)->E2_BASECSL, IIF(!Empty((cAliasQRY)->E1_BASECSL),(cAliasQRY)->E1_BASECSL, (cAliasQRY)->E1_VALOR))
		
		//Variaveis utilizadas na reestruturação da SE5
		nPisBaseR += nBasePis
		nCofBaseR += nBaseCof
		nCslBaseR += nBaseCsl
		
		If cCart == "P"	
			aPercPcc := GetPerPCC((cAliasQRY)->E2_NATUREZ,(cAliasQRY)->E2_ORIGEM,cCart,(cAliasQRY)->RECNO)
		Else		
			aPercPcc := GetPerPCC((cAliasQRY)->E1_NATUREZ,(cAliasQRY)->E1_ORIGEM,cCart,(cAliasQRY)->RECNO) 
		Endif	
			
		If (cAliasQRY)->ED_CALCPIS == "S" .and. Iif(cCart == "P",SA2->A2_RECPIS == '2',SA1->A1_RECPIS $ 'S|P')
			nTCalcPis += (nBasePis * aPercPcc[1] / 100)
		EndIf
		
		If (cAliasQRY)->ED_CALCCOF == "S" .and. Iif(cCart == "P",SA2->A2_RECCOFI == '2',SA1->A1_RECCOFI $ 'S|P')
			nTCalcCof += (nBaseCof * aPercPcc[2] / 100)	
		EndIf
		
		If (cAliasQRY)->ED_CALCCSL == "S" .and. Iif(cCart == "P",SA2->A2_RECCSLL == '2',SA1->A1_RECCSLL $ 'S|P')
			nTCalcCsl += (nBaseCsl * aPercPcc[3] / 100)
		EndIf
			
		//Total Retido
		If cCart == "P"
			If (cAliasQRY)->E2_PRETPIS $ "3|4|7" .Or. (EMPTY((cAliasQRY)->E2_PRETPIS) .And.  (cAliasQRY)->E2_VRETPIS > 0)
				nTotRtPis		+= (cAliasQRY)->E2_VRETPIS
			EndIf
			
			If (cAliasQRY)->E2_PRETCOF $ "3|4|7" .OR. (EMPTY((cAliasQRY)->E2_PRETCOF) .And.  (cAliasQRY)->E2_VRETCOF > 0)
				nTotRtCof		+= (cAliasQRY)->E2_VRETCOF
			EndIf
			
			If (cAliasQRY)->E2_PRETCSL $ "3|4|7" .OR. (EMPTY((cAliasQRY)->E2_PRETCSL) .And.  (cAliasQRY)->E2_VRETCSL > 0)
				nTotRtCsl		+= (cAliasQRY)->E2_VRETCSL
			Endif
		Else
			// Verifica se houve retenção de PCC no titulo gerado pelo bordero para subtrair no valor a reter
			cChave := (cAliasQRY)->(E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO+E1_CLIENTE+E1_LOJA)
			If (cAliasQRY)->E1_PIS > 0
				nTotRtPis		+= getValorTx(cFil,cChave,"PIS"	,"PIS","",dRef,cCart,nTamPrfTit) //(cAliasQRY)->E1_PIS
			EndIf
			If (cAliasQRY)->E1_COFINS > 0
				nTotRtCof		+= getValorTx(cFil,cChave,"COF"	,"COF","",dRef,cCart,nTamPrfTit) //(cAliasQRY)->E1_COFINS
			EndIf
			If (cAliasQRY)->E1_CSLL > 0
				nTotRtCsl		+= getValorTx(cFil,cChave,"CSL"	,"CSL","",dRef,cCart,nTamPrfTit) // (cAliasQRY)->E1_CSLL
			EndIf
		EndIF	
		
		(cAliasQRY)->(DbSkip())
	EndDo
EndIF

If Select(cAliasQry) > 0
	( cAliasQRY )->( dbCloseArea() )
Endif	

/***************************************************/
//Este trecho deve ser implementado na versão 12.1.8 quando houver
// a criação do campo EA_ORIGEM
/*
// Query para verificar se há titulos no bordero fina060 baixado
If lPCCBaixa .AND. cCart == "R"
	cQuery := "	SELECT E5_PREFIXO,E5_NUMERO,E5_PARCELA,E5_TIPO,E5_CLIFOR,E5_LOJA,"
	cQuery += "		E5_SEQ,E5_VALOR,E5_VRETPIS,E5_VRETCOF,E5_VRETCSL,E5_DATA,E5_VLJUROS,"
	cQuery += "		E5_VLMULTA,E5_VLDESCO,E5_PRETPIS,E5_PRETCOF,E5_PRETCSL,E5_MOTBX,"
	cQuery += "		E5_DOCUMEN,E5_FORNADT,E5_LOJAADT,E5_RECPAG,E5_FILORIG,  "
	If cCart == "P"
		cQuery += "		SE2.E2_FILIAL, SE2.E2_SALDO, SE2.E2_VALOR, SE2.E2_BASEPIS, SE2.E2_BASECOF, SE2.E2_BASECSL, SE2.E2_INSS, SE2.E2_IRRF, "
		cQuery += "		SE2.E2_ISS, SE2.E2_FATURA, SE2.E2_NUMLIQ,SE2.E2_ORIGEM,SE2.E2_NATUREZ, SE2.R_E_C_N_O_ RECNOSE2, "
	Else
		cQuery += "		SE1.E1_FILIAL, SE1.E1_SALDO, SE1.E1_VALOR, SE1.E1_BASEPIS, SE1.E1_BASECOF, SE1.E1_BASECSL, SE1.E1_INSS, SE1.E1_IRRF, "
		cQuery += "		SE1.E1_ISS, SE1.E1_FATURA, SE1.E1_NUMLIQ,SE1.E1_ORIGEM,SE1.E1_NATUREZ, SE1.R_E_C_N_O_ RECNOSE1,  "
	EndIf

	cQuery += "		SED.ED_CALCPIS , SED.ED_PERCPIS, SED.ED_CALCCOF , SED.ED_PERCCOF, SED.ED_CALCCSL , SED.ED_PERCCSL, "
	If lInssBx
		cQuery += "		E5_PRETINS, E5_VRETINS, "
	EndIf
	cQuery += "		E5_VRETISS, E5_PRETIRF, E5_VRETIRF, E5_BASEIRF, "
	If cCart == "P" .And. lFina241 .And. lFINCMP1	
		cQuery	+=  ExecBlock("FINCMP1",.F.,.F.,{cQuery}) + " ,"
	Endif
	cQuery += "		( SELECT COUNT(*) ATG "
	cQuery += "			FROM " + RetSqlName( "SE5" ) + " ANTERIOR "
	cQuery += "			WHERE ANTERIOR.D_E_L_E_T_ <> '*' "
	cQuery += "				AND ANTERIOR.E5_SITUACA <> 'C' "
	cQuery += "				AND ANTERIOR.E5_TIPODOC <> 'ES' "
	cQuery += "				AND ANTERIOR.E5_DATA < SE5.E5_DATA " 	
	If cCart == "P"
		cQuery += "				AND ANTERIOR.E5_DATA >= SE2.E2_EMISSAO "
	Else
		cQuery += "				AND ANTERIOR.E5_DATA >= SE1.E1_EMISSAO "
	EndIf	
	cQuery += "				AND ANTERIOR.E5_FILIAL = SE5.E5_FILIAL "
	cQuery += "				AND ANTERIOR.E5_PREFIXO = SE5.E5_PREFIXO "
	cQuery += "				AND ANTERIOR.E5_NUMERO = SE5.E5_NUMERO "
	cQuery += "				AND ANTERIOR.E5_PARCELA = SE5.E5_PARCELA "
	cQuery += "				AND ANTERIOR.E5_TIPO = SE5.E5_TIPO "
	cQuery += "				AND ANTERIOR.E5_CLIFOR = SE5.E5_CLIFOR "
	cQuery += "				AND ANTERIOR.E5_LOJA = SE5.E5_LOJA "
	cQuery += "				AND ANTERIOR.E5_RECPAG = SE5.E5_RECPAG "  
	cQuery += "				AND ANTERIOR.E5_SEQ < SE5.E5_SEQ "
	cQuery += "				AND	ANTERIOR.E5_TIPO NOT IN " + FormatIn(MVABATIM,"|")  
	cQuery += "				AND	ANTERIOR.E5_TIPO NOT IN " + FormatIn(MVPROVIS,cSepProv)
	If cCart == "P"
		cQuery += "	AND ANTERIOR.E5_TIPO NOT IN " + FormatIn(MV_CPNEG,cSepNeg)  
		cQuery += "	AND ANTERIOR.E5_RECPAG = 'P' "
	Else
		cQuery += "	AND ANTERIOR.E5_TIPO NOT IN " + FormatIn(MV_CRNEG,cSerNeg) 
		cQuery += "	AND ANTERIOR.E5_RECPAG = 'R' "
	EndIf	
	cQuery += "		 	AND (ANTERIOR.E5_MOTBX NOT IN ('FAT','IRF','PCC','LIQ','STP','DSD','ISS','INS') "
	If cCart == "P"
		cQuery += "			OR (ANTERIOR.E5_MOTBX='PCC' AND  ANTERIOR.E5_TIPO IN " + FormatIn(MVPAGANT,cSepPag) + " ) ) AND "
	Else		
		cQuery += "			OR (ANTERIOR.E5_MOTBX='PCC' AND  ANTERIOR.E5_TIPO IN " + FormatIn(MVRECANT,cSepRec) + " ) ) AND "
	EndIf
	cQuery += "		NOT EXISTS ( "
	cQuery += "					SELECT A.E5_NUMERO "
	cQuery += "					FROM "+RetSqlName("SE5")+" A "
	cQuery += "					WHERE A.E5_FILIAL = ANTERIOR.E5_FILIAL  AND"
	cQuery +=	"						A.E5_PREFIXO	=	ANTERIOR.E5_PREFIXO AND "
	cQuery +=	"						A.E5_NUMERO	=	ANTERIOR.E5_NUMERO AND "
	cQuery +=	"						A.E5_PARCELA	=	ANTERIOR.E5_PARCELA AND "
	cQuery +=	"						A.E5_TIPO		=	ANTERIOR.E5_TIPO AND "
	cQuery +=	"						A.E5_CLIFOR	=	ANTERIOR.E5_CLIFOR AND "
	cQuery +=	"						A.E5_LOJA		=	ANTERIOR.E5_LOJA AND "
	cQuery +=	"						A.E5_SEQ		=	ANTERIOR.E5_SEQ AND "
	cQuery +=	"						A.E5_TIPODOC='ES' AND "
	If cCart == "P"
		cQuery += "						A.E5_RECPAG<>'P' AND "
	Else
		cQuery +=	"						A.E5_RECPAG<>'R' AND "
	EndIF
	cQuery +=		"				A.D_E_L_E_T_<>'*')"				
	cQuery += "			) ATG, "	
	cQuery += "		( SELECT COUNT(*) LIQFAT "
	cQuery += "			FROM " + RetSqlName( "SE5" ) + " LIQFAT "
	cQuery += "			WHERE LIQFAT.D_E_L_E_T_ <> '*' "
	cQuery += "				AND LIQFAT.E5_SITUACA <> 'C' "
	cQuery += "				AND LIQFAT.E5_TIPODOC <> 'ES' "		
	If cCart == "P"
		cQuery += "				AND LIQFAT.E5_DATA >= SE2.E2_EMISSAO "
	Else
		cQuery += "				AND LIQFAT.E5_DATA >= SE1.E1_EMISSAO "
	EndIf		
	cQuery += "				AND LIQFAT.E5_FILIAL = SE5.E5_FILIAL "
	cQuery += "				AND LIQFAT.E5_PREFIXO = SE5.E5_PREFIXO "
	cQuery += "				AND LIQFAT.E5_NUMERO = SE5.E5_NUMERO "
	cQuery += "				AND LIQFAT.E5_PARCELA = SE5.E5_PARCELA "
	cQuery += "				AND LIQFAT.E5_TIPO = SE5.E5_TIPO "
	cQuery += "				AND LIQFAT.E5_CLIFOR = SE5.E5_CLIFOR "
	cQuery += "				AND LIQFAT.E5_LOJA = SE5.E5_LOJA "
	cQuery += "				AND LIQFAT.E5_RECPAG = SE5.E5_RECPAG "  
	cQuery += "				AND	LIQFAT.E5_TIPO NOT IN " + FormatIn(MVABATIM,"|")  
	cQuery += "				AND	LIQFAT.E5_TIPO NOT IN " + FormatIn(MVPROVIS,cSepProv)
	If cCart == "P"
	 	cQuery += "	AND LIQFAT.E5_RECPAG = 'P' "
	Else
		cQuery += "	AND LIQFAT.E5_RECPAG = 'R' "
	EndIf
	cQuery += "			AND LIQFAT.E5_MOTBX IN ('FAT','LIQ')  AND "
	cQuery += "		NOT EXISTS ( "
	cQuery += "					SELECT A.E5_NUMERO "
	cQuery += "					FROM "+RetSqlName("SE5")+" A "
	cQuery += "					WHERE A.E5_FILIAL = LIQFAT.E5_FILIAL  AND"
	cQuery +=	"						A.E5_PREFIXO	=	LIQFAT.E5_PREFIXO AND "
	cQuery +=	"						A.E5_NUMERO	=	LIQFAT.E5_NUMERO AND "
	cQuery +=	"						A.E5_PARCELA	=	LIQFAT.E5_PARCELA AND "
	cQuery +=	"						A.E5_TIPO		=	LIQFAT.E5_TIPO AND "
	cQuery +=	"						A.E5_CLIFOR	=	LIQFAT.E5_CLIFOR AND "
	cQuery +=	"						A.E5_LOJA		=	LIQFAT.E5_LOJA AND "
	cQuery +=	"						A.E5_SEQ		=	LIQFAT.E5_SEQ AND "
	cQuery +=	"						A.E5_TIPODOC='ES' AND "
	If cCart == "P"
		cQuery += "						A.E5_RECPAG<>'P' AND "
	Else
		cQuery +=	"						A.E5_RECPAG<>'R' AND "
	EndIF
	cQuery +=		"				A.D_E_L_E_T_<>'*')"	
	cQuery += "			) LIQFAT, "		
	cQuery += "	SE5.R_E_C_N_O_ RECNOSE5 
	cQuery += " FROM " + RetSqlName( "SE5" ) + " SE5 " 
	If cCart == "P"
		cQuery += " INNER JOIN " + RetSqlName( "SE2" ) + " SE2 "
		cQuery += " 	ON SE2.E2_FILIAL = SE5.E5_FILIAL AND SE2.E2_PREFIXO = SE5.E5_PREFIXO AND SE2.E2_NUM = SE5.E5_NUMERO "
		cQuery += " 		AND SE2.E2_TIPO = SE5.E5_TIPO AND SE2.E2_FORNECE = SE5.E5_CLIFOR AND SE2.E2_LOJA = SE5.E5_LOJA AND "
		cQuery += " 		 SE2.D_E_L_E_T_ <> '*'  AND  E2_NUMBOR = '"+Space(TamSX3("E2_NUMBOR")[1])+"' "		
	Else
		cQuery += " INNER JOIN " + RetSqlName( "SE1" ) + " SE1 "
		cQuery += " 	ON SE1.E1_FILIAL = SE5.E5_FILIAL AND SE1.E1_PREFIXO = SE5.E5_PREFIXO AND SE1.E1_NUM = SE5.E5_NUMERO "
		cQuery += " 		AND SE1.E1_TIPO = SE5.E5_TIPO AND SE1.E1_CLIENTE = SE5.E5_CLIFOR AND SE1.E1_LOJA = SE5.E5_LOJA AND "
		cQuery += " 	 SE1.D_E_L_E_T_ <> '*' " 
		cQuery += " INNER JOIN " + RetSqlName( "SEA" ) + " SEA "
		cQuery += " 	ON SEA.EA_FILIAL = SE5.E5_FILIAL AND SEA.EA_PREFIXO = SE5.E5_PREFIXO AND SEA.EA_NUM = SE5.E5_NUMERO "
		cQuery += " 		AND SEA.EA_TIPO = SE5.E5_TIPO AND SEA.EA_PARCELA = SE5.E5_PARCELA  AND "
		cQuery += " 	 SEA.D_E_L_E_T_ <> '*' AND SEA.EA_NUMBOR = SE1.E1_NUMBOR "
		if SEA->( FieldPos("EA_ORIGEM") ) > 0
			cQuery += " AND  SEA.EA_ORIGEM = 'FINA060' "
		Endif
	EndIf
	cQuery += " INNER JOIN " + RetSqlName( "SED" ) + " SED ON "
	If !Empty(FWFilial("SE2")) .And. !Empty(FWFilial("SED"))
		If cCart == "P"
			cQuery += " SE2.E2_FILIAL = SED.ED_FILIAL AND "
		Else
			cQuery += " SE1.E1_FILIAL = SED.ED_FILIAL AND "
		EndIF
	Else
		cQuery += " SED.ED_FILIAL = '" + xFilial( "SED" , cFilOrig ) + "' AND "
	EndIf
	If cCart == "P"
		cQuery += "  SE2.E2_NATUREZ = SED.ED_CODIGO AND "
	Else
		cQuery += "  SE1.E1_NATUREZ = SED.ED_CODIGO AND "
	EndIF
	cQuery += "  (SED.ED_CALCPIS = 'S' OR SED.ED_CALCCOF = 'S' OR SED.ED_CALCCSL = 'S') AND SED.D_E_L_E_T_ <> '*' "
	cQuery += " WHERE E5_FILIAL IN (" + cFiliais 
	cQuery += ") AND "		
	If Len(aCliFor) > 0  
		//Verificar determinados fornecedores (raiz do CNPJ)
		cQuery += "( " 	
		For nKco := 1 to Len(aCliFor) 
			cQuery += "(E5_CLIFOR ='"   + aCliFor[nKco,1]  + "' AND " 	
			cQuery += "E5_LOJA='"       + aCliFor[nKco,2]  + "') OR "
		Next nKco		
		//Retiro o ultimo OR
		cQuery := Left( cQuery, Len( cQuery ) - 4 ) 
		cQuery += ") AND " 	
	Else  //Apenas o Fornecedor Atual
		cQuery += "E5_CLIFOR='"+ cCodigo+ "' AND " 	
		If lLojaAtu  //Considero apenas a loja atual
			cQuery += "E5_LOJA='"+cLoja+ "' AND "
		EndIf
	Endif
	cQuery += "	E5_DATA = '"		+ DToS( dRef )      + "' AND "
	cQuery += "	E5_TIPO NOT IN " + FormatIn(MVABATIM,"|") + " AND "
	cQuery += "	E5_TIPO NOT IN " + FormatIn(MVPROVIS,cSepProv) + " AND "
	If lBQ10925 
		cQuery += "	E5_TIPO NOT IN " + FormatIn(MVRECANT,cSepRec) + " AND "
	EndIf
	If cCart == "P"
		cQuery += "	E5_TIPO NOT IN " + FormatIn(MV_CPNEG,cSepNeg)  + " AND "
		cQuery += "	E5_RECPAG = 'P' AND "
	Else
		cQuery += "	E5_TIPO NOT IN " + FormatIn(MV_CRNEG,cSerNeg)  + " AND "
		cQuery += "	E5_RECPAG = 'R' AND "
	EndIf
	cQuery += "		(E5_MOTBX NOT IN ('FAT','IRF','PCC','LIQ','STP','DSD','ISS','INS') "
	If cCart == "P"
		cQuery += "			OR (E5_MOTBX='PCC' AND  E5_TIPO IN " + FormatIn(MVPAGANT,cSepPag) + " ) ) AND "
	Else		
		cQuery += "			OR (E5_MOTBX='PCC' AND  E5_TIPO IN " + FormatIn(MVRECANT,cSepRec) + " ) ) AND "
	EndIf
	cQuery += "	E5_SITUACA <> 'C' AND "
	cQuery += "SE5.D_E_L_E_T_ <> '*' "                                             
	cQuery += "AND NOT EXISTS ( "
	cQuery += "SELECT A.E5_NUMERO "
	cQuery += "FROM "+RetSqlName("SE5")+" A "
	cQuery += "WHERE A.E5_FILIAL IN ("+ cFiliais
	cQuery += ") AND "	
	cQuery +=		"A.E5_PREFIXO=SE5.E5_PREFIXO AND "
	cQuery +=		"A.E5_NUMERO=SE5.E5_NUMERO AND "
	cQuery +=		"A.E5_PARCELA=SE5.E5_PARCELA AND "
	cQuery +=		"A.E5_TIPO=SE5.E5_TIPO AND "
	cQuery +=		"A.E5_CLIFOR=SE5.E5_CLIFOR AND "
	cQuery +=		"A.E5_LOJA=SE5.E5_LOJA AND "
	cQuery +=		"A.E5_SEQ=SE5.E5_SEQ AND "
	cQuery +=		"A.E5_TIPODOC='ES' AND "
	If cCart == "P"
		cQuery +=		"A.E5_RECPAG<>'P' AND "
	Else
		cQuery +=		"A.E5_RECPAG<>'R' AND "
	EndIF
	cQuery +=		"A.D_E_L_E_T_<>'*')"
	If cCart == "P"
		cQuery +=	" AND ( CASE WHEN E5_MOTBX = 'CMP' AND E5_TIPO = '"+MVPAGANT+"' THEN  "
		cQuery +=	" 				(SELECT COUNT(*) AS REG "
		cQuery +=	" 					FROM "+RetSqlName("SE2")+" MES "
		cQuery +=	" 					WHERE MES.E2_FILIAL = SE5.E5_FILIAL AND MES.E2_PREFIXO = E5_PREFIXO "
		cQuery +=	" 						AND MES.E2_NUM=SE5.E5_NUMERO AND MES.E2_PARCELA=SE5.E5_PARCELA "
		cQuery +=	" 						AND MES.E2_TIPO=SE5.E5_TIPO AND MES.E2_FORNECE=SE5.E5_CLIFOR "
		cQuery +=	" 						AND MES.E2_LOJA=SE5.E5_LOJA AND MES.D_E_L_E_T_ <>'*' "
		cQuery +=	" 						AND MES.E2_TIPO = '"+MVPAGANT+"' "
		cQuery +=	" 						AND SUBSTRING(E5_DATA, 7, 2) = SUBSTRING(MES.E2_EMISSAO, 7, 2) "
		cQuery +=	" 						AND SUBSTRING(E5_DATA, 5, 2) = SUBSTRING(MES.E2_EMISSAO, 5, 2) "
		cQuery +=	" 						AND SUBSTRING(E5_DATA, 1, 4) = SUBSTRING(MES.E2_EMISSAO, 1, 4) "
		
		cQuery +=	"							) "
		cQuery +=	" 				WHEN E5_MOTBX = 'CMP' AND E5_TIPO <> '"+MVPAGANT+"' THEN "
		cQuery +=	" 				 (SELECT COUNT(*) AS REG "
		cQuery +=	" 					FROM "+RetSqlName("SE2")+" MES "
		cQuery +=	" 					WHERE MES.E2_FILIAL = SE5.E5_FILIAL "
		cQuery +=	" 						AND MES.D_E_L_E_T_ <> '*' AND "
		cQuery +=	" 						(MES.E2_PREFIXO||MES.E2_NUM||MES.E2_PARCELA||MES.E2_TIPO||MES.E2_FORNECE||MES.E2_LOJA) = E5_DOCUMEN "
		cQuery +=	" 						AND MES.E2_TIPO = '"+MVPAGANT+"' "
		
		cQuery +=	" 						AND SUBSTRING(E5_DATA, 7, 2) = SUBSTRING(MES.E2_EMISSAO, 7, 2) "
		cQuery +=	" 						AND SUBSTRING(E5_DATA, 5, 2) = SUBSTRING(MES.E2_EMISSAO, 5, 2) "
		cQuery +=	" 						AND SUBSTRING(E5_DATA, 1, 4) = SUBSTRING(MES.E2_EMISSAO, 1, 4) "
				
		cQuery +=	"							) "
		cQuery +=	"			WHEN E5_MOTBX <> 'CMP' THEN 1 
		cQuery +=	" 	END )  > 0 "			
	EndIF
	If cCart == "P" .And. lF241QRY3 .and. (lFina241 .or. lFina080)	  
		cQuery	:= ExecBlock("F241QRY3",.F.,.F.,{cQuery})
	Endif
	cQuery += " ORDER BY RECNOSE5"

	cQuery := ChangeQuery( cQuery ) 

	If Select(cAliasQry) > 0
		( cAliasQRY )->( dbCloseArea() )
	Endif			

	dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), cAliasQry, .F., .T. )

	While !( cAliasQRY )->( Eof())			
				
		If lPCCBaixa .And. lMotBxMBco              
			If !Fa080MovBc((cAliasQRY)->E5_MOTBX)
				(cAliasQRY)->(DbSkip())
				Loop
			Endif
		Endif
		
		If lFINEXEC
			lRet := ExecBlock("FINEXEC",.F.,.F.,{cAliasQry})
			If lRet
				(cAliasQRY)->(DbSkip())
				Loop
			Endif
		EndIf
		
		lRecIssCR	:= .F.
		If cCart == "R"
			aArSA1 := SA1->(GetArea())
			SA1->(dbSetOrder(1))
			SA1->(dbSeek(xFilial("SA1")+IIF(lPCCBaixa,(cAliasQRY)->(E5_CLIFOR+E5_LOJA),(cAliasQRY)->(E1_CLIENTE+E1_LOJA))))
			// Posiciona no cliente para verificar modo de retencao de ISS
			lRecIssCR := (SA1->A1_RECISS == "1" .And. GetNewPar("MV_DESCISS",.F.))
			RestArea(aArSA1)
		EndIf

		nBSEPis	:= IIF(cCart=="P", (cAliasQRY)->E2_BASEPIS, IIF(!Empty((cAliasQRY)->E1_BASEPIS),(cAliasQRY)->E1_BASEPIS, (cAliasQRY)->E1_VALOR))
		nBSECof	:= IIF(cCart=="P", (cAliasQRY)->E2_BASECOF, IIF(!Empty((cAliasQRY)->E1_BASECOF),(cAliasQRY)->E1_BASECOF, (cAliasQRY)->E1_VALOR))
		nBSECsl	:= IIF(cCart=="P", (cAliasQRY)->E2_BASECSL, IIF(!Empty((cAliasQRY)->E1_BASECSL),(cAliasQRY)->E1_BASECSL, (cAliasQRY)->E1_VALOR))

		IF lPCCBaixa
		
			// Tratamento do parâmetro MV_MRETISS de acordo com a filial do registro posicionado pela query de cumulatividade.
			If lConsFil .And. cCart == "P"
				lCalcIssBx	:= SuperGetMV("MV_MRETISS",.T.,"1", (cAliasQRY)->E2_FILIAL ) == "2" 
			EndIf
			
			nSaldo 		:= IIF(cCart == "P",(cAliasQRY)->E2_SALDO, (cAliasQRY)->E1_SALDO )
			lLiqFat		:= IIF(cCart == "P",(!Empty((cAliasQRY)->E2_FATURA) .Or. !Empty((cAliasQRY)->E2_NUMLIQ)), (!Empty((cAliasQRY)->E1_FATURA) .Or. !Empty((cAliasQRY)->E1_NUMLIQ)) )
			
			nValTit 		:= IIF(cCart=="P", (cAliasQRY)->E2_VALOR, (cAliasQRY)->E1_VALOR)
			If !lCalcIssBx
				nImpRetEmi := IIF(cCart=="P", (cAliasQRY)->E2_ISS, IIF(lRecIssCR, (cAliasQRY)->E1_ISS, 0))
			EndIf 
			If !lIrpfBaixa
				nImpRetEmi += IIF(cCart=="P", (cAliasQRY)->E2_IRRF, (cAliasQRY)->E1_IRRF)
			EndIf
			If !lInssBx
				nImpRetEmi += IIF(cCart=="P", (cAliasQRY)->E2_INSS, (cAliasQRY)->E1_INSS)
			EndIf
			
			IF cCart=="R"
				nValTit -= nImpRetEmi
			EndIf
			
			nVret := IIF(lPccBaixa .And. (cAliasQRY)->E5_PRETPIS <> "1", (cAliasQRY)->(E5_VRETPIS+E5_VRETCOF+E5_VRETCSL), 0)
			nVret += IIF(lCalcIssBx .And. (cCart == "P" .Or. lRecIssCR), (cAliasQRY)->E5_VRETISS, 0)
			nVret += IIF(lIrpfBaixa .And. (cAliasQRY)->E5_PRETIRF <> "1", (cAliasQRY)->E5_VRETIRF, 0)
			nVret += IIF(lInssBx .And. (cAliasQRY)->E5_PRETINS <> "1", (cAliasQRY)->E5_VRETINS, 0)
			
			//Baixas que não atingiu o mínimo, mesmo dia ou Baixa de Faturas com Impostos na Baixa que já foram retidos
			If nSaldo == 0 .And. (cAliasQRY)->ATG == 0  .And. ( (!lLiqFat .And. (nBSEPis == (( cAliasQRY )->E5_VALOR+nImpRetEmi+nVret)) .Or. ;
			(cAliasQRY)->E5_PRETPIS == "1" ) .Or. 	(lLiqFat .And. nValTit == (( cAliasQRY )->E5_VALOR+nVret))  )
				nBasePis := nBSEPis
				nBaseCof := nBSECof
				nBaseCsl := nBSECsl
			//Baixas Parciais de títulos que geram Liquidações/Faturas
			ElseIf nSaldo == 0 .And. !lLiqFat  .And. ( cAliasQRY )->LIQFAT > 0 
				nBasePis := nBSEPis - ( cAliasQRY )->E5_VALOR  
				nBaseCof := nBSECof - ( cAliasQRY )->E5_VALOR 
				nBaseCsl := nBSECsl - ( cAliasQRY )->E5_VALOR
			//Recomposição de saldo de rotinas que utilizaram as rotinas de baixas.
			ElseIf nSaldo == 0 .And. !lLiqFat
			 	nBasePis := nBSEPis - (( cAliasQRY )->E5_VALOR + nImpRetEmi )
				nBaseCof := nBSECof - (( cAliasQRY )->E5_VALOR + nImpRetEmi ) 
				nBaseCsl := nBSECsl - (( cAliasQRY )->E5_VALOR + nImpRetEmi )
			Else
				nValor := ( cAliasQRY )->E5_VALOR
				If nSaldo > 0 
					nValor += IIF(lLiquido, nVret, 0)			
				EndIf
								
				nBasePis := nBaseCof := nBaseCsl := nValor 
			EndIf
		Else
			nBasePis := nBSECsl
			nBaseCof := nBSECof
			nBaseCsl := nBSECsl
		EndIf
		
		If cCart == "P"	
			aPercPcc := GetPerPCC((cAliasQRY)->E2_NATUREZ,(cAliasQRY)->E2_ORIGEM,cCart,(cAliasQRY)->RECNOSE2)
		Else		
			aPercPcc := GetPerPCC((cAliasQRY)->E1_NATUREZ,(cAliasQRY)->E1_ORIGEM,cCart,(cAliasQRY)->RECNOSE1) 
		Endif	
			
		If (cAliasQRY)->ED_CALCPIS == "S" .and. Iif(cCart == "P",SA2->A2_RECPIS == '2',SA1->A1_RECPIS $ 'S|P')
			nTCalcPis += (nBasePis * aPercPcc[1] / 100)
		EndIf

		If (cAliasQRY)->ED_CALCCOF == "S" .and. Iif(cCart == "P",SA2->A2_RECCOFI == '2',SA1->A1_RECCOFI $ 'S|P')
			nTCalcCof += (nBaseCof * aPercPcc[2] / 100)	
		EndIf
		
		If (cAliasQRY)->ED_CALCCSL == "S" .and. Iif(cCart == "P",SA2->A2_RECCSLL == '2',SA1->A1_RECCSLL $ 'S|P')
			nTCalcCsl += (nBaseCsl * aPercPcc[3] / 100)
		EndIf
		
		//Total Retido
		IF lPccBaixa
			If (cAliasQRY)->E5_PRETPIS $ "3|4|7" .Or. (EMPTY((cAliasQRY)->E5_PRETPIS) .And.  (cAliasQRY)->E5_VRETPIS > 0)
				nTotRtPis		+= (cAliasQRY)->E5_VRETPIS

			EndIf
			
			If (cAliasQRY)->E5_PRETCOF $ "3|4|7" .OR. (EMPTY((cAliasQRY)->E5_PRETCOF) .And.  (cAliasQRY)->E5_VRETCOF > 0)
				nTotRtCof		+= (cAliasQRY)->E5_VRETCOF
			EndIf
			
			If (cAliasQRY)->E5_PRETCSL $ "3|4|7" .OR. (EMPTY((cAliasQRY)->E5_PRETCSL) .And.  (cAliasQRY)->E5_VRETCSL > 0)
				nTotRtCsl		+= (cAliasQRY)->E5_VRETCSL
			Endif
		Else
			If cCart == "P"
				cOrigem := AllTrim((cAliasQRY)->E2_ORIGEM)
				If (cAliasQRY)->E2_PRETPIS $ "3|4|7" .Or. (EMPTY((cAliasQRY)->E2_PRETPIS) .And.  (cAliasQRY)->E2_VRETPIS > 0) .Or. AllTrim((cAliasQRY)->E2_ORIGEM) == "MATA100"
					nTotRtPis		+= IIF(cOrigem == "MATA100",(cAliasQRY)->E2_PIS,(cAliasQRY)->E2_VRETPIS)
				EndIf
				If (cAliasQRY)->E2_PRETCOF $ "3|4|7" .OR. (EMPTY((cAliasQRY)->E2_PRETCOF) .And.  (cAliasQRY)->E2_VRETCOF > 0) .Or. AllTrim((cAliasQRY)->E2_ORIGEM) == "MATA100"
					nTotRtCof		+= IIF(cOrigem == "MATA100",(cAliasQRY)->E2_COFINS,(cAliasQRY)->E2_VRETCOF)
				EndIf
				If (cAliasQRY)->E2_PRETCSL $ "3|4|7" .OR. (EMPTY((cAliasQRY)->E2_PRETCSL) .And.  (cAliasQRY)->E2_VRETCSL > 0) .Or. AllTrim((cAliasQRY)->E2_ORIGEM) == "MATA100"
					nTotRtCsl		+= IIF(cOrigem == "MATA100",(cAliasQRY)->E2_CSLL,(cAliasQRY)->E2_VRETCSL)
				EndIf
			Else
				If (cAliasQRY)->E1_PIS > 0
					nTotRtPis		+= (cAliasQRY)->E1_PIS
				EndIf
				If (cAliasQRY)->E1_COFINS > 0
					nTotRtCof		+= (cAliasQRY)->E1_COFINS
				EndIf
				If (cAliasQRY)->E1_CSLL > 0
					nTotRtCsl		+= (cAliasQRY)->E1_CSLL
				EndIf
			EndIF			
		EndIf
		
		(cAliasQRY)->(DbSkip())
	EndDo

Endif

If Select(cAliasQry) > 0
	( cAliasQRY )->( dbCloseArea() )
Endif			
*/	

//Tratamento cumulatividade de Pagamento Antecipado MVPAGANT sem movimentação bancaria.
If cCart == "P" .And. lPCCBaixa
	cQuery := "SELECT E2_VALOR,E2_PIS,E2_COFINS,E2_EMISSAO,E2_CSLL,E2_ISS,E2_INSS,E2_IRRF,E2_VRETPIS,E2_VRETCOF, "
	cQuery += "E2_BASEPIS, E2_BASECOF, E2_BASECSL, E2_ORIGEM, "
	cQuery += "SED.ED_CALCPIS , SED.ED_PERCPIS, SED.ED_CALCCOF , SED.ED_PERCCOF, SED.ED_CALCCSL , SED.ED_PERCCSL, "
	cQuery += "E2_APLVLMN,E2_VRETCSL,E2_PRETPIS,E2_PRETCOF,E2_PRETCSL,E2_VRETIRF,"
	cQuery += "E2_PREFIXO,E2_NUM,E2_PARCELA,E2_TIPO,E2_NATUREZ,SE2.R_E_C_N_O_ RECNOSE2 FROM "
	cQuery += RetSqlName( "SE2" ) + " SE2 "
	cQuery += " INNER JOIN " + RetSqlName( "SED" ) + " SED ON "
	
	If !Empty(FWFilial("SE2")) .And. !Empty(FWFilial("SED"))
		cQuery += " SE2.E2_FILIAL = SED.ED_FILIAL AND "
	Else
		cQuery += " SED.ED_FILIAL = '" + xFilial( "SED" , cFilOrig ) + "' AND "
	EndIf
	
	cQuery += "  SE2.E2_NATUREZ = SED.ED_CODIGO AND "
	cQuery += "  (SED.ED_CALCPIS = 'S' OR SED.ED_CALCCOF = 'S' OR SED.ED_CALCCSL = 'S') AND SED.D_E_L_E_T_ <> '*' "
	cQuery += "WHERE E2_FILIAL IN ("+ cFiliais		
	cQuery += ") AND "		

	cQuery += " E2_TIPO IN " + FormatIn(MVPAGANT,cSepPag) + " AND "
	cQuery += "	E2_APLVLMN <> '2' AND "
	
	If Len(aCliFor) > 0  
		//Verificar determinados fornecedores (raiz do CNPJ)
		cQuery += "( " 	
		For nKco := 1 to Len(aCliFor) 
			cQuery += "(E2_FORNECE ='"   + aCliFor[nKco,1]  + "' AND " 	
			cQuery += "E2_LOJA='"       + aCliFor[nKco,2]  + "') OR "
		Next nKco		
		
		cQuery := Left( cQuery, Len( cQuery ) - 4 ) 
		cQuery += ") AND " 	
	Else  //Apenas o Fornecedor Atual
		cQuery += "E2_FORNECE='"+ cCodigo+ "' AND " 	
		If lLojaAtu  //Considero apenas a loja atual
			cQuery += "E2_LOJA ='"+cLoja+ "' AND "
		EndIf
	Endif
	
	If nVencto == 2
		cQuery += "E2_VENCREA  = '" + DToS( dRef )      + "' AND "
	ElseIf nVencto == 1 .OR. EMPTY(nVencto)                                        
		cQuery += "E2_EMISSAO = '" + DToS( dRef )      + "' AND "
	ElseIf nVencto == 3 
		cQuery += "E2_EMIS1  = '" + DToS( dRef )      + "' AND "			
	Endif
	
	If lFatCom //Não considera o título posicionado que está sendo gravado pelo compras/faturamento. 
		cQuery += " NOT (E2_FILIAL = '"+SE2->E2_FILIAL+"' AND "
		cQuery += " E2_PREFIXO = '"+SE2->E2_PREFIXO+"' AND "
		cQuery += " E2_NUM = '"+SE2->E2_NUM+"' AND "
		cQuery += " E2_PARCELA = '"+SE2->E2_PARCELA+"' AND "
		cQuery += " E2_TIPO = '"+SE2->E2_TIPO+"' AND "
		cQuery += " E2_FORNECE = '"+SE2->E2_FORNECE+"' AND "
		cQuery += " E2_LOJA = '"+SE2->E2_LOJA+"') AND "
	EndIf

	cQuery += " E2_DESDOBR <> 'S' AND "
	cQuery += " SE2.D_E_L_E_T_<> '*' "
	
	// Filtra PA com Movimentação bancaria. 
	cQuery += "AND NOT EXISTS ( "
	cQuery += "SELECT SE5.E5_NUMERO "
	cQuery += "FROM "+RetSqlName("SE5")+" SE5 "
	cQuery += "WHERE SE5.E5_FILIAL IN ("+ cFiliais
	cQuery += ") AND "	
	cQuery +=		"SE5.E5_PREFIXO=SE2.E2_PREFIXO AND "
	cQuery +=		"SE5.E5_NUMERO=SE2.E2_NUM AND "
	cQuery +=		"SE5.E5_PARCELA=SE2.E2_PARCELA AND "
	cQuery +=		"SE5.E5_TIPO=SE2.E2_TIPO AND "
	cQuery +=		"SE5.E5_CLIFOR=SE2.E2_FORNECE AND "
	cQuery +=		"SE5.E5_LOJA=SE2.E2_LOJA AND "
	cQuery +=		"SE5.E5_TIPODOC<>'ES' AND "
	cQuery +=		"SE5.E5_RECPAG='P' AND "
	cQuery +=		"SE5.D_E_L_E_T_<>'*')"
	
	cQuery := ChangeQuery( cQuery ) 

	If Select(cAliasQry) > 0
		( cAliasQRY )->( dbCloseArea() )
	Endif			
	
	dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), cAliasQry, .F., .T. )
	
	While !( cAliasQRY )->( Eof())
		
		If lFINEXEC
			lRet := ExecBlock("FINEXEC",.F.,.F.,{cAliasQry})
			If lRet
				(cAliasQRY)->(DbSkip())
				Loop
			Endif
		EndIf

		nBasePis	:= (cAliasQRY)->E2_BASEPIS
		nBaseCof	:= (cAliasQRY)->E2_BASECOF
		nBaseCsl	:= (cAliasQRY)->E2_BASECSL
		
		// Percentual
		aPercPcc := GetPerPCC((cAliasQRY)->E2_NATUREZ,(cAliasQRY)->E2_ORIGEM,cCart,(cAliasQRY)->RECNOSE2)
			
		//Total Calculado	
		If (cAliasQRY)->ED_CALCPIS == "S" .and. SA2->A2_RECPIS == '2'
			nTCalcPis += Round((nBasePis * aPercPcc[1] / 100),2)
		EndIf
		
		If (cAliasQRY)->ED_CALCCOF == "S" .and. SA2->A2_RECCOFI == '2'
			nTCalcCof += (nBaseCof * aPercPcc[2] / 100)	
		EndIf
		
		If (cAliasQRY)->ED_CALCCSL == "S" .and. SA2->A2_RECCSLL == '2'
			nTCalcCsl += (nBaseCsl * aPercPcc[3] / 100)
		EndIf
		
		//Total Retido
		If (cAliasQRY)->E2_PRETPIS $ "3|4|7" .Or. (EMPTY((cAliasQRY)->E2_PRETPIS) .And.  (cAliasQRY)->E2_VRETPIS > 0)
			nTotRtPis		+= (cAliasQRY)->E2_VRETPIS
		EndIf
		If (cAliasQRY)->E2_PRETCOF $ "3|4|7" .OR. (EMPTY((cAliasQRY)->E2_PRETCOF) .And.  (cAliasQRY)->E2_VRETCOF > 0)
			nTotRtCof		+= (cAliasQRY)->E2_VRETCOF
		EndIf
		If (cAliasQRY)->E2_PRETCSL $ "3|4|7" .OR. (EMPTY((cAliasQRY)->E2_PRETCSL) .And.  (cAliasQRY)->E2_VRETCSL > 0)
			nTotRtCsl		+= (cAliasQRY)->E2_VRETCSL
		EndIf
		
		(cAliasQRY)->(DbSkip())
	EndDo

EndIf

If Select(cAliasQry) > 0
	( cAliasQRY )->( dbCloseArea() )
Endif

nPis := Round(nTCalcPis - nTotRtPis,2)
nCof := Round(nTCalcCof - nTotRtCof,2)
nCsl := Round(nTCalcCsl - nTotRtCsl,2)

aDados[1] := nPis  
aDados[2] := nCof
aDados[3] := nCsl

//Não vejo o mínimo caso já tenha sido retido na emissão e baixa não conseguiu reter tudo na baixa anterior.
If ((!lPCCBaixa .And. !lAltEmi) .Or. !lPenTxR) .And. (nTotRtPis > 0 .or. nTotRtCof > 0 .or. nTotRtCsl > 0)
	aDados[4] := .F.
EndIf

SE2->(RestArea(aArSE2))
SE1->(RestArea(aArSE1))
SE5->(RestArea(aArSE5))
RestArea(aAreaAt)

Return aDados
//-------------------------------------------------------------------
/*/{Protheus.doc}getCliFor
Verificar os clientes/fornecedores que serão considerados na cumulatividade

@param cCart - Carteira P = Pagar, R = Receber
@param cFil - Filial
@param cCodCF - Código do Cliente/Forn.
@param cLojaCF - Loja do Cliente/Forn.
@param aFil - Filial que será considerado na cumulatividades
 
@return aCliFor - Retorna os clientes/fornecedores que serão considerados na cumulatividade

@author Caique Ferreira
@since  20/07/2015
/*/
//-------------------------------------------------------------------

Function getCliFor(cCart,cFil, cCodCF, cLojaCF ,aFil)
Local aAreaAt		:= getArea()
Local aAreCF		:= IIF(cCart=="P", SA2->(getArea()), SA1->(getArea())) 
Local aCliFor		:= {}
Local aFil13137	:= {}

Local cAglutFil	:= SuperGetMV("MV_PCCAGFL",,"1")
Local cAglutPCC	:= SuperGetMV("MV_PCCAGFR",,"1")
Local cForTipo 	:= ""
Local cCliPessoa	:= ""
Local cCgc			:= ""
Local cCGCSM0		:= ""
Local cEmpAtu 	:= ""
Local cFilBusca	:= ""

Local lConsFil	:=   SuperGetMv("MV_CONSFIL",.F.,.F.)
Local lMt103frt 	:= ExistBlock("MT103FRT")
Local nKco			:= 0
Local cFilBkcp := cFilAnt

Default cCart		:= "P"

Default cFil		:= {}
Default cCodCF	:= ""
Default cLojaCF	:= ""

If cCart == "P"
	aFil13137 := {}
	aAreaSA2  := SA2->(GetArea())
	
	DbSelectArea("SA2")
	SA2->(DbSetOrder(1))
	SA2->(MsSeek(cFil+ cCodCF+ cLojaCF))
	
	aAreaSM0 := SM0->(GetArea())
	If !Empty(cCgc := SA2->A2_CGC)
		cForTipo := SA2->A2_TIPO
		SA2->(DbSetOrder(3))
		cEmpAtu  := SM0->M0_CODIGO
		cCGCSM0  := SM0->M0_CGC
		SM0->(DbSetOrder(1))
		SM0->(MsSeek(cEmpAnt))
	Else
		aFil13137 := { cFilant }
	EndIf
	
	//Se parametro "MV_PCCAGFR" existe com conteudo diferente de 1
	If cAglutFil == "2" .Or. cAglutFil == "3"
		Do While !SM0->(Eof()) .And. SM0->M0_CODIGO == cEmpAtu
			//Verifica se a filial tem o mesmo CGC/Raiz de CGC
			If (cAglutFil == "2" .And. cCGCSM0 == SM0->M0_CGC) .Or. (cAglutFil == "3" .And. Left(cCGCSM0,8) == Left(SM0->M0_CGC,8))
				//Verifica se na filial existe cliente de mesmo CGC/Raiz de CGC
				cFilBusca := FWGETCODFILIAL
				If (cAglutPCC != "2" .And. cAglutPCC != "3") .Or. (SA2->(MsSeek(xFilial("SA2",cFilBusca)+Left(cCgc,Iif(cForTipo != "F" .And. cAglutPCC == "3",8,14)))) .And. cForTipo == SA2->A2_TIPO)
					AAdd(aFil13137,cFilBusca)
				EndIf
			EndIf
			SM0->(DbSkip())
		EndDo
		
	//Verifico todas as filiais apenas quando SA2 compartilhado
	ElseIf lMt103frt
		aFil13137 := ExecBlock( "MT103FRT", .F., .F. ) 
	Else
		 If !Empty (FwFilial("SE2")) .And. lConsFil
	        aFil13137 := FAFIL10925()
	     Else
	        aFil13137 := { cFilAnt }
	     Endif
	Endif 
	
	If Len(aFil13137) == 0
		aFil13137 := { cFilBkcp }
	EndIf
	
	aFil := aClone(aFil13137)
	
	For nKco := 1 to Len(aFil13137)
		
		If !Empty(cCgc) .And. ( cAglutPCC == "2" .Or. cAglutPCC == "3" )
			aAreaSA2 := SA2->(GetArea())
			SA2->(DbSetOrder(3))
			SA2->(MsSeek(xFilial("SA2")+Left(cCgc,8)))
			aCliFor := {}
			Do While !SA2->(Eof()) .And. xFilial("SA2")+Left(cCgc,8) == SA2->A2_FILIAL+Left(SA2->A2_CGC,8)
				//Mesmo tipo de Fornecedor e Novo no vetor
				If cForTipo == SA2->A2_TIPO .And. AScan(aCliFor,{|x| x[1]+x[2] == SA2->(A2_COD+A2_LOJA) }) == 0
					//Nao pode ser pessoa fisica e aglutina por Raiz de CNPJ
					If cForTipo != "F" .And. cAglutPCC == "3" .And. Left(SA2->A2_CGC,8) == Left(cCgc,8)
						SA2->(AAdd(aCliFor,{A2_COD,A2_LOJA}))
					//Pessoa Fisica ou aglutina por CPF/CNPJ identico
					ElseIf ( cForTipo == "F" .Or. cAglutPCC == "2" ) .And. SA2->A2_CGC == cCgc
						SA2->(AAdd(aCliFor,{A2_COD,A2_LOJA}))
					EndIf
				EndIf
				SA2->(DbSkip())
			EndDo
			SA2->(RestArea(aAreaSA2))
		EndIf
	Next nKco
Else 
	aFil13137 := {}
	aAreaSA1  := SA1->(GetArea())
	
	DbSelectArea("SA1")
	SA1->(DbSetOrder(1))
	SA1->(MsSeek(cFil+ cCodCF+ cLojaCF))
	
	aAreaSM0 := SM0->(GetArea())
	If !Empty(cCgc := SA1->A1_CGC)
		cCliPessoa := SA1->A1_PESSOA
		SA1->(DbSetOrder(3))
		cEmpAtu  := SM0->M0_CODIGO
		cCGCSM0  := SM0->M0_CGC
		SM0->(DbSetOrder(1))
		SM0->(MsSeek(cEmpAnt))
	Else
		aFil13137 := { cFilant }
	EndIf
	
	If cAglutFil == "2" .Or. cAglutFil == "3"
		
		Do While !SM0->(Eof()) .And. SM0->M0_CODIGO == cEmpAtu
			//Verifica se a filial tem o mesmo CGC/Raiz de CGC
			If (cAglutFil == "2" .And. cCGCSM0 == SM0->M0_CGC) .Or. (cAglutFil == "3" .And. Left(cCGCSM0,8) == Left(SM0->M0_CGC,8))
				//Verifica se na filial existe fornecedor de mesmo CGC/Raiz de CGC
				cFilBusca := FWGETCODFILIAL
				If (cAglutPCC != "2" .And. cAglutPCC != "3") .Or. (SA1->(MsSeek(xFilial("SA1",cFilBusca)+Left(cCgc,Iif(cAglutPCC == "3" .And. cCliPessoa == "J",8,14)))) .And. cCliPessoa == SA1->A1_PESSOA)
					AAdd(aFil13137,cFilBusca)
				EndIf
			EndIf
			SM0->(DbSkip())
		EndDo
		
	//Verifico todas as filiais apenas quando SA1 compartilhado
	ElseIf lMt103frt
		aFil13137 := ExecBlock( "MT103FRT", .F., .F. ) 
	Else
		aFil13137 := { cFilant }
	Endif
	
	If Len(aFil13137) == 0
		aFil13137 := { cFilBkcp }
	EndIf
	
	aFil := aClone(aFil13137)
	
	For nKco := 1 to Len(aFil13137)
	
		dbSelectArea("SE5")
		cFilAnt := aFil13137[nKco]
		
		If !Empty(cCgc) .And. ( cAglutPCC == "2" .Or. cAglutPCC == "3" )
			aAreaSA1 := SA1->(GetArea())
			SA1->(DbSetOrder(3))
			SA1->(MsSeek(xFilial("SA1")+Left(cCgc,8)))
			aCliFor := {}
			Do While !SA1->(Eof()) .And. xFilial("SA1")+Left(cCgc,8) == SA1->A1_FILIAL+Left(SA1->A1_CGC,8)
				//Garante o mesmo tipo de cliente e Novo no vetor
				If cCliPessoa == SA1->A1_PESSOA .And. AScan(aCliFor,{|x| x[1]+x[2] == SA1->(A1_COD+A1_LOJA) }) == 0
					//Raiz de CNPJ apenas para pessoa Juridica
					If cCliPessoa == "J" .And. cAglutPCC == "3" .And. Left(SA1->A1_CGC,8) == Left(cCgc,8)
						SA1->(AAdd(aCliFor,{A1_COD,A1_LOJA}))
					//Para pessoa fisica ou CPF/CNPJ identico
					ElseIf (cCliPessoa == "F" .Or. cAglutPCC == "2") .And. SA1->A1_CGC == cCgc
						SA1->(AAdd(aCliFor,{A1_COD,A1_LOJA}))
					EndIf
				EndIf
				SA1->(DbSkip())
			EndDo
			SA1->(RestArea(aAreaSA1))
		EndIf
		
	Next nKco	
	
EndIF

cFilAnt := cFilBkcp
RestArea(aAreaSM0)
RestArea(aAreCF)
RestArea(aAreaAt)

Return aCliFor
//-------------------------------------------------------------------
/*/{Protheus.doc}getValorTx
Verificar os valores dos títulos de impostos que já foram gerados

@param cFil - Filial
@param cCodLoja - Código do Cliente/Forn e Loja do Cliente/Forn.
@param cTipo - Tipo do título
@param cImp - Imposto gerado. Ex.: Pis, Cof, Csl
@param cCodRet - Código de Retenção.
@param dRef - Data de Referencia
@param cCart - Carteira P = Pagar, R = Receber
@param nTamPrfTit - Tamanho do prefixo do campo TITPAI
@param aFil - Array contendo as filiais do Grupo de Empresas.
 
@return aCliFor - Retorna os clientes/fornecedores que serão considerados na cumulatividade

@author Caique Ferreira
@since  20/07/2015
/*/
//-------------------------------------------------------------------

Function getValorTx(cFil,cCodLoja,cTipo,cImp,cCodRet,dRef,cCart,nTamPrfTit,aFil)
Local aAreaAt		:= getArea()
Local cAliasQry	:= GetNextAlias()
Local cQuery		:= ""
Local lF241QRY2	:= ExistBlock("F241QRY2")
Local lFina241	:= FwIsInCallStack("F241Impost")
Local lFina080	:= FwIsInCallStack("Fa080tit")
Local nValor		:= 0
Local cNatIRF	:= SuperGetMV("MV_IRF")
Local lConsFil	:=   SuperGetMv("MV_CONSFIL",.F.,.F.)
Local cFiliais	:= ""
Local nKco			:= 0
Local lCodRetPCC	:= !(SuperGetMv("MV_BR10925",.T.,"2") == "1")
Local lFatCom		:= FwIsInCallStack("MAPVLNFS") .OR. FwIsInCallStack("MATA103")// COLOCAR FAT POR PEDIDO MATA410....

Default cTipo		:= MVTAXA
Default cImp		:= "PIS"
Default cCodRet	:= ""
Default cFil		:= xFilial("SE2")
Default cCodLoja	:= ""
Default aFil		:= {}

// Tratamento para evitar encontrar TITPAI semalhantes, o número do título pode acabar ficando idêntico a concatenação de Forn/Cli mais loja 
Default nTamPrfTit := LenCmpTitP( cCart , Iif( cImp == "IRF" , IIf( cCart == "P" , SA2->A2_CALCIRF == "2" , FIrPjBxCr() ) , Iif( cCart == "P", SuperGetMv( "MV_BX10925" , .T. , "2" ) == "1" , SuperGetMv( "MV_BR10925" , .T. , "2" ) == "1" ) ) )

cNatIRF := IIF('"' $ cNatIRF, &cNatIRF, cNatIRF)

// Tratamento do parâmetro MV_CONSFIL para cumulatividade.
If lConsFil .And. IsInCallStack("SumDay")
	If ValType(aFil) == "A" .And. !Empty(aFil)
		//aFil - Contém as filiais que serão utilizadas com base para realizar o cálculo de mínimo.
		For nKco := 1 to Len(aFil)
			cFiliais += "'"+xFilial("SE5", aFil[nKco])+"'"
			If nKco < Len(aFil)
				cFiliais += ","
			EndIf
		Next nKco
	Else
		cFiliais := "'" + cFil + "'"
	EndIf
EndIf

If cCart == "P"
	cQuery := " SELECT SUM(E2_VALOR) VALOR "
	cQuery += " FROM "+RetSQLName("SE2")+" SE2 "
	cQuery += " WHERE E2_TIPO = '"+cTipo+"'  "

	If cImp == "PIS"
		cQuery += " AND E2_NATUREZ = '"+SuperGetMV("MV_PISNAT")+"' " 
	ElseIF cImp == "COF"
		cQuery += " AND E2_NATUREZ = '"+SuperGetMV("MV_COFINS")+"' "
	ElseIf cImp == "CSL"
		cQuery += " AND E2_NATUREZ = '"+SuperGetMV("MV_CSLL")+"' "
	ElseIf cImp == "IRF"
		cQuery += " AND E2_NATUREZ = '"+	cNatIRF		+"' "
	EndIf 
	
	
	If !Empty(cCodRet)
		cQuery += " AND E2_CODRET = '"+cCodRet+"'"
	Else
		cQuery += " AND (E2_CODRET = '"+cCodRet+"' OR E2_CODRET ='5952') "  	
	EndIf	
	 
	If lConsFil .And. IsInCallStack("SumDay") 
		cQuery += " AND E2_FILIAL IN (" + cFiliais + ")"
	Else
		cQuery += " AND E2_FILIAL = '"+cFil+"'  "
	EndIf

	If nTamPrfTit == 0	
		cQuery += " AND E2_TITPAI LIKE '%"+cCodLoja+"%' "
	Else
		cQuery += " AND SUBSTRING( E2_TITPAI , " + cValToChar( nTamPrfTit ) + " , " + cValToChar( Len( cCodLoja ) ) + " ) = '" + cCodLoja + "'  "
	EndIf

	cQuery += " AND E2_EMISSAO = '" + DToS( dRef )   + "' "
	
	cQuery += " AND SE2.D_E_L_E_T_ <> '*' "
	If lF241QRY2 .And. (lFina241 .or. lFina080)	
		cQuery	+= ExecBlock("F241QRY2",.F.,.F., {cQuery})
	Endif
Else
	cQuery := " SELECT SUM(E1_VALOR) VALOR "
	cQuery += " FROM "+RetSQLName("SE1")+" SE1 "
	cQuery += " WHERE E1_TIPO = '"+cTipo+"'  "

	If cImp == "PIS"
		cQuery += " AND E1_NATUREZ = '"+SuperGetMV("MV_PISNAT")+"' " 
	ElseIF cImp == "COF"
		cQuery += " AND E1_NATUREZ = '"+SuperGetMV("MV_COFINS")+"' "
	ElseIf cImp == "CSL"
		cQuery += " AND E1_NATUREZ = '"+SuperGetMV("MV_CSLL")+"' "
	ElseIf cImp == "IRF"
		cQuery += " AND E1_NATUREZ = '"+	cNatIRF		+"' "
	EndIf 
	 
	If lConsFil .And. IsInCallStack("SumDay") 
		cQuery += " AND E1_FILIAL IN (" + cFiliais + ")"
	Else 
		cQuery += " AND E1_FILIAL = '"+cFil+"' "
	EndIf

	If nTamPrfTit == 0	
		cQuery += " AND E1_TITPAI LIKE '%"+cCodLoja+"%' "
	Else
		cQuery += " AND SUBSTRING( E1_TITPAI , " + cValToChar( nTamPrfTit ) + " , " + cValToChar( Len( cCodLoja ) ) + " ) = '" + cCodLoja + "'  "
	EndIf

	cQuery += " AND E1_EMISSAO = '" + DToS( dRef )      + "' "
	
	If !lCodRetPCC 
		cQuery += " AND SE1.D_E_L_E_T_ <> '*' "
	Else
		If FwIsInCallStack("FA040Inclu")
			If !Empty(M->E1_CODRET)    
				cQuery += " AND ( E1_CODRET <> ' ' AND E1_CODRET <> '5952' ) AND SE1.D_E_L_E_T_=' '"
			Else
				cQuery += " AND E1_CODRET = ' ' AND SE1.D_E_L_E_T_=' '"
			EndIf
		ElseIf lFatCom
			If SED->ED_PCCINDV == '1'
				cQuery += " AND ( E1_CODRET <> ' ' AND E1_CODRET <> '5952' ) AND SE1.D_E_L_E_T_=' '"
			Else
				cQuery += " AND E1_CODRET = ' ' AND SE1.D_E_L_E_T_=' '"
			EndIf
		Else
			cQuery += " AND SE1.D_E_L_E_T_ <> '*' "
		EndIf
	EndIf   
EndIf

cQuery := ChangeQuery( cQuery ) 

If Select(cAliasQry) > 0
	( cAliasQRY )->( dbCloseArea() )
Endif			

dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), cAliasQry, .F., .T. )
			
DbSelectArea(cAliasQry)
DbGoTop()

While !Eof()
	TCSetField(cAliasQry, "VALOR" ,"N",16,2)		
	nValor := (cAliasQry)->(VALOR)
	DbSkip()
EndDo

If Select(cAliasQry) > 0
	(cAliasQRY)->(dbCloseArea())
Endif		

RestArea(aAreaAt)
Return nValor

//-------------------------------------------------------------------
/*/{Protheus.doc}getCodRet
Código de Retenção do PCC

@return aCliFor - Retorna o código de retenção de cada imposto.

@author Caique Ferreira
@since  20/07/2015
/*/
//-------------------------------------------------------------------

Function getCodRet()

Local aCodRet		:= Array(3)
Local cCodRetPis 	:= ""
Local cCodRetCof 	:= ""
Local cCodRetCsl 	:= ""
Local lCodRtPCC 	:= !Empty( SE2->( FieldPos( "E2_CODRPIS" ) ) ) .And. !Empty( SE2->( FieldPos( "E2_CODRCOF" ) ) ) .And. ;
				!Empty( SE2->( FieldPos( "E2_CODRCSL" ) ) ) 
Local lEmpPublic	:= SuperGetMv("MV_ISPPUBL" ,.T.,"2") == "1"

If	(SE2->E2_PIS < 0 .Or. SE2->E2_COFINS < 0 .Or. SE2->E2_CSLL < 0 )
	cCodRetPis := If (lCodRtPCC .and. !Empty(SE2->E2_CODRPIS),SE2->E2_CODRPIS,"5979")
	cCodRetCof := If (lCodRtPCC .and. !Empty(SE2->E2_CODRCOF),SE2->E2_CODRCOF,"5960")
	cCodRetCsl := If (lCodRtPCC .and. !Empty(SE2->E2_CODRCSL),SE2->E2_CODRCSL,"5987")	
Else
	// Se os 3 impostos juntos for maior que a media de retencao, o codigo sera o mesmo
	// para os tres.
	If SE2->(E2_PIS+E2_COFINS+E2_CSLL) >= ((SuperGetMV("MV_VRETPIS")+SuperGetMV("MV_VRETCOF")+SuperGetMV("MV_VRETCSL")) / 3)
		cCodRetPis := If (lCodRtPCC .and. lEmpPublic .And. !Empty(SE2->E2_CODRPIS),SE2->E2_CODRPIS,"5952")
		cCodRetCof := If (lCodRtPCC .and. lEmpPublic .And. !Empty(SE2->E2_CODRCOF),SE2->E2_CODRCOF,"5952")
		cCodRetCsl := If (lCodRtPCC .and. lEmpPublic .And. !Empty(SE2->E2_CODRCSL),SE2->E2_CODRCSL,"5952")	
	Endif
Endif

If lEmpPublic .And. ExistBlock("FINCDRET") 
	cCodRetPis := cCodRetCof := cCodRetCsl := SE2->E2_CODRET
EndIf

aCodRet[1]:= cCodRetPis  
aCodRet[2]:= cCodRetCof
aCodRet[3]:= cCodRetCsl

Return aCodRet


// função de calculo sld de retenção
Function RECSLD(dRef, nValor,cNatur,cCart,cCodigo,cLoja,cTipo,lRecPis,lRecCof,lRecCsl)

Local nCslC			:= 0
Local nPisC			:= 0
Local nCofC			:= 0
Local nCslR			:= 0
Local nPisR			:= 0
Local nCofR			:= 0
Local nBsRet		:= 0
Local cFil			:= xFilial("SE2")
Local cChave		:= ""
Local aCodRet		:= {}
Local lLojaAtu		:= ( GetNewPar( "MV_LJ10925", "1" ) == "1" )
Local lPCCBaixa		:= IIF(cCart == "P", SuperGetMv("MV_BX10925",.T.,"2") == "1", SuperGetMv("MV_BR10925",.T.,"2") == "1")
Local aDadSld		:= Array(3)
Local nRetTot		:= 0
Local nCalcTot		:= 0
Local nTamPrfTit	:= 0

If !FwIsInCallStack("f241IMPOST") .Or. !FwIsInCallStack("fa061borde") 
	
	aCodRet    := getCodRet()
	nTamPrfTit := LenCmpTitP( cCart , lPCCBaixa )
	If cCart == "P"
		cChave := IIF(!lPCCBaixa,cTipo,"")+cCodigo+IIF(lLojaAtu,cLoja, "")
		nPisR := getValorTx(cFil,cChave,MVTAXA,"PIS",aCodRet[1],dRef,cCart,nTamPrfTit)
		nCofR := getValorTx(cFil,cChave,MVTAXA,"COF",aCodRet[2],dRef,cCart,nTamPrfTit)
		nCslR := getValorTx(cFil,cChave,MVTAXA,"CSL",aCodRet[3],dRef,cCart,nTamPrfTit)
			
		nPisR += getValorTx(cFil,cChave,MVTXA ,"PIS",aCodRet[1],dRef,cCart,nTamPrfTit)
		nCofR += getValorTx(cFil,cChave,MVTXA ,"COF",aCodRet[2],dRef,cCart,nTamPrfTit)
		nCslR += getValorTx(cFil,cChave,MVTXA ,"CSL",aCodRet[3],dRef,cCart,nTamPrfTit)
	Else
		cChave := IIF(!lPCCBaixa,cTipo,"")+cCodigo+IIF(lLojaAtu,cLoja, "")
		nPisR := getValorTx(cFil,cChave,"PIS"	,"PIS","",dRef,cCart,nTamPrfTit)
		nCofR := getValorTx(cFil,cChave,"COF"	,"COF","",dRef,cCart,nTamPrfTit)
		nCslR := getValorTx(cFil,cChave,"CSL"	,"CSL","",dRef,cCart,nTamPrfTit)
		
		nPisR += getValorTx(cFil,cChave,MVPIABT ,"PIS","",dRef,cCart,nTamPrfTit)
		nCofR += getValorTx(cFil,cChave,MVCFABT ,"COF","",dRef,cCart,nTamPrfTit)
		nCslR += getValorTx(cFil,cChave,MVCSABT ,"CSL","",dRef,cCart,nTamPrfTit)
	Endif	
	nRetTot := (nPisR + nCofR + nCslR)
	nBsRet	:= getVLRet(cFil,cNatur,cCodigo,cLoja,dRef,cCart,SE2->E2_NUMBOR)
	 
	If lRecCsl .And. SED->ED_CALCCSL == "S" .And. SED->ED_PERCCSL > 0 
		nCslC := Round((nBsRet * (SED->ED_PERCCSL / 100)),2)	
	EndIf
	If lRecCof .And. SED->ED_CALCCOF == "S" .And. SED->ED_PERCCOF > 0 
		nCofC := Round((nBsRet * (SED->ED_PERCCOF / 100)),2)	
	EndIf	
	If lRecPis .And. SED->ED_CALCPIS == "S" .And. SED->ED_PERCPIS > 0 
		nPisC := Round((nBsRet * (SED->ED_PERCPIS / 100)),2)	
	EndIf
	
	aDadSld[1]	:= nPisR - nPisC
	aDadSld[2]	:= nCofR - nCofC
	aDadSld[3]	:= nCslR - nCslC
	If aDadSld[1] < 0
		aDadSld[1]	:=	0
	Endif
	If aDadSld[2] < 0
		aDadSld[2]	:=	0
	Endif
	If aDadSld[3] < 0
		aDadSld[3]	:=	0
	Endif
Else
	aDadSld[1]	:= 0
	aDadSld[2]	:= 0
	aDadSld[3]	:= 0

Endif

Return aDadSld


// Rotina que tras o titulos com valores a reter no dia

Function getVLRet(cFil,cNaturez,cClifor,cLoja,dRef,cCart,cNUMBOR)

Local cQuery		:= ""
Local nValor		:= 0
Local cAliasQry		:= GetNextAlias()
Local aArea   		:= GetArea() 
Local aAreaSE2   	:= SE2->(GetArea())
Local aAreaSE1   	:= SE1->(GetArea())
Local lLiquido		:= IIF(cCart== "P", SuperGetMv("MV_BP10925",.F., "1") == "2", SuperGetMv("MV_BP10925",.F., "1") == "2" ) // Default (Bruto)
Local lPCCBaixa		:= IIF(cCart == "P", SuperGetMv("MV_BX10925",.T.,"2") == "1", SuperGetMv("MV_BR10925",.T.,"2") == "1")
Local lCalcIssBx	:= IIF(cCart == "P",	IIF(lIsIssBx, IsIssBx("P"),SuperGetMV("MV_MRETISS",.T.,"1") == "2"),.F.)
Local lIRPFBaixa	:= IIF(cCart == "P", SA2->A2_CALCIRF == "2", FIrPjBxCr() )
Local lInssBx		:= IIF(cCart == "P",SuperGetMv("MV_INSBXCP",.F.,"2") == "1",.F.)
Local lFina340		:= FwIsInCallStack("Fa340Comp")

Default cFil		:= xFilial("SE2")
Default cNUMBOR		:= ' '
If cCart == "P"
	cQuery := " SELECT R_E_C_N_O_ RECNO "
	cQuery += " FROM "+RetSQLName("SE2")+" SE2 "
	cQuery += " WHERE E2_FILIAL = '"+cFil+"'  " 
	cQuery += " AND E2_FORNECE = '"+cClifor+"' "
	cQuery += " AND E2_LOJA = '"+cLOJA+"' "
	cQuery += " AND E2_BAIXA = '"+dToS(dRef)+"' "
	cQuery += " AND (E2_NUMBOR = ' ' "
	If ! Empty(cNUMBOR)
		cQuery += " OR E2_NUMBOR = '"+cNUMBOR+"') "
	Else
		cQuery += " ) "
	Endif
	cQuery += " AND SE2.D_E_L_E_T_ <> '*' "
	cQuery += " UNION "
	cQuery += " SELECT R_E_C_N_O_ RECNO "
	cQuery += " FROM "+RetSQLName("SE2")+" SE2 "
	cQuery += " WHERE E2_FILIAL = '"+cFil+"'  " 
	cQuery += " AND E2_FORNECE = '"+cClifor+"' "
	cQuery += " AND E2_LOJA = '"+cLOJA+"' "
	cQuery += " AND E2_DTBORDE = '"+dToS(dRef)+"' "
	cQuery += " AND E2_NUMBOR <> ' ' "
	If ! Empty(cNUMBOR)
		cQuery += " AND E2_NUMBOR <> '"+cNUMBOR+"' "
	Endif
	cQuery += " AND SE2.D_E_L_E_T_ <> '*' "
Else
	cQuery := " SELECT R_E_C_N_O_ RECNO "
	cQuery += " FROM "+RetSQLName("SE1")+" SE1 "
	cQuery += " WHERE E1_FILIAL = '"+cFil+"'  " 
	cQuery += " AND E1_CLIENTE = '"+cClifor+"' "
	cQuery += " AND E1_LOJA = '"+cLOJA+"' "
	cQuery += " AND E1_BAIXA = '"+dToS(dRef)+"' "
	cQuery += " AND SE1.D_E_L_E_T_ <> '*' "	

Endif

cQuery := ChangeQuery( cQuery ) 

If Select(cAliasQry) > 0
	( cAliasQRY )->( dbCloseArea() )
Endif			

dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), cAliasQry, .F., .T. )
			
DbSelectArea(cAliasQry)
DbGoTop()

While ( cAliasQRY )->(!Eof())
	If cCart == "P"
		SE2->(DbGoto(( cAliasQRY )->RECNO))	
		aDadosBx := retBxTit(cCart,SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,SE2->E2_TIPO,SE2->E2_FORNECE,SE2->E2_LOJA,"01","",dRef)
		If Empty(aDadosBx[1]).and. !lFina340
			nValor += If(SE2->E2_BASEPIS > 0,SE2->E2_BASEPIS,If(SE2->E2_BASECOF > 0,SE2->E2_BASECOF,SE2->E2_BASECSL))
		Else
			If ! Empty(SE2->E2_NUMBOR)
				nValor += aDadosBx[1] +SE2->E2_SALDO
			Else
				If lFina340 .and. SE2->E2_TIPO <> MVPAGANT .and. !Empty(aDadosBx[1])
					nValor += aDadosBx[1] 
				ElseIf !lFina340
					nValor += aDadosBx[1]
				EndIf
			Endif
		Endif
	Else
		SE1->(DbGoto(( cAliasQRY )->RECNO))
		aDadosBx := retBxTit(cCart,SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_TIPO,SE1->E1_CLIENTE,SE1->E1_LOJA,"01","",dRef)
		nValor += aDadosBx[1]
	Endif
	nValor += IIF(lLiquido,aDadosBx[3]+aDadosBx[4]+aDadosBx[5]+aDadosBx[6]+aDadosBx[7]+aDadosBx[7], 0)
		
	( cAliasQRY )->(DbSkip())
EndDo

If Select(cAliasQry) > 0
	(cAliasQRY)->(dbCloseArea())
Endif		
RestArea(aArea)
If cCart == "P"
	RestArea(aAreaSE2)
Else
	RestArea(aAreaSE1)
Endif
Return nValor


//-------------------------------------------------------------------
/*/{Protheus.doc}SLDRMSG
 Valida o cancelamento do titulo se ele compoe o saldo da retenção de PCC

@param dRef - Data de Referencia
@param nValor  - Valor do cancelamento do título
@param cNatur - Natureza do título
@param cCart - Carteira P = Pagar, R = Receber
@param cCodigo - Código do Cliente/Forn  
@param cLoja - Código da Loja do Cliente/Forn.
@param cTipo - Tipo do título

@return lRet - Retorna se o titulo compoe o saldo da retenção para mostrar mensagem para o usuario 

@author Fernando Amorim (Cafu)
@since  24/07/2015
/*/
//-------------------------------------------------------------------
Function SLDRMSG(dRef, nValor,cNatur,cCart,cCodigo,cLoja,cTipo)

Local nCslPer		:= 0
Local nPisPer		:= 0
Local nCofPer		:= 0
Local nCslR			:= 0
Local nPisR			:= 0
Local nCofR			:= 0
Local nPerTot		:= 0
Local nRetTot		:= 0
Local nRegra3		:= 0
Local cFil			:= xFilial("SE2")
Local cChave		:= ""
Local aCodRet		:= {}
Local lLojaAtu		:= ( GetNewPar( "MV_LJ10925", "1" ) == "1" )
Local lPCCBaixa		:= IIF(cCart == "P", SuperGetMv("MV_BX10925",.T.,"2") == "1", SuperGetMv("MV_BR10925",.T.,"2") == "1")
Local aDadSld		:= Array(3)
Local nVlrMin		:= SuperGetMv("MV_VL13137", .T., 10 ) // Parametro do minimo
Local lRecPis		:= .F.
Local lRecCof		:= .F.
Local lRecCsl		:= .F.
Local lRet			:= .F.
Local lTemRet		:= .F.
Local lVerMin		:= .F.
Local nTamPrfTit	:= 0

DbSelectarea("SED")
SED->( dbSetOrder(1) ) //ED_FILIAL+ED_CODIGO                                                                                                                                                                                                                                                                                                                                                                                                                         
SED->( dbSeek(xFilial("SED") + cNatur) )
If  cCart == "P"
	DbSelectArea("SA2")
	SA2->(DbSetOrder(1))
	SA2->(DbSeek(xFilial("SA2")+cCodigo+cLoja))
	lRecPis := SA2->A2_RECPIS == "2" //Não
	lRecCof := SA2->A2_RECCOFI == "2" //Não
	lRecCsl := SA2->A2_RECCSLL == "2" //Não	
	lVerMin := SE2->E2_APLVLMN <> "2" //Diferente de Não
Else
	DbSelectArea("SA1")
	SA1->(DbSetOrder(1))
	SA1->(DbSeek(xFilial("SA1")+cCodigo+cLoja))
	lRecPis := SA1->A1_RECPIS $ "S|P" 	//Sim | Empresa Pública
	lRecCof := SA1->A1_RECCOFI $ "S|P" 	//Sim | Empresa Pública
	lRecCsl := SA1->A1_RECCSLL $ "S|P" 	//Sim | Empresa Pública
	lVerMin := SE1->E1_APLVLMN <> "2" //Diferente de Não
Endif
If 	lVerMin
	#IFDEF TOP 
		aCodRet    := getCodRet()
		nTamPrfTit := LenCmpTitP( cCart , lPCCBaixa )
		If cCart == "P"
			cChave := IIF(!lPCCBaixa,cTipo,"")+cCodigo+IIF(lLojaAtu,cLoja, "")
			nPisR := getValorTx(cFil,cChave,MVTAXA,"PIS",aCodRet[1],dRef,cCart,nTamPrfTit)
			nCofR := getValorTx(cFil,cChave,MVTAXA,"COF",aCodRet[2],dRef,cCart,nTamPrfTit)
			nCslR := getValorTx(cFil,cChave,MVTAXA,"CSL",aCodRet[3],dRef,cCart,nTamPrfTit)
				
			nPisR += getValorTx(cFil,cChave,MVTXA ,"PIS",aCodRet[1],dRef,cCart,nTamPrfTit)
			nCofR += getValorTx(cFil,cChave,MVTXA ,"COF",aCodRet[2],dRef,cCart,nTamPrfTit)
			nCslR += getValorTx(cFil,cChave,MVTXA ,"CSL",aCodRet[3],dRef,cCart,nTamPrfTit)
		Else
			cChave := IIF(!lPCCBaixa,cTipo,"")+cCodigo+IIF(lLojaAtu,cLoja, "")
			nPisR := getValorTx(cFil,cChave,"PIS"	,"PIS","",dRef,cCart,nTamPrfTit)
			nCofR := getValorTx(cFil,cChave,"COF"	,"COF","",dRef,cCart,nTamPrfTit)
			nCslR := getValorTx(cFil,cChave,"CSL"	,"CSL","",dRef,cCart,nTamPrfTit)
			
			nPisR += getValorTx(cFil,cChave,MVPIABT ,"PIS","",dRef,cCart,nTamPrfTit)
			nCofR += getValorTx(cFil,cChave,MVCFABT ,"COF","",dRef,cCart,nTamPrfTit)
			nCslR += getValorTx(cFil,cChave,MVCSABT ,"CSL","",dRef,cCart,nTamPrfTit)
		Endif
	#ELSE
		lRet := .F.		
		Return lRet	
	#ENDIF
	nRetTot := (nPisR + nCofR + nCslR)
		 
	If lRecCsl .And. SED->ED_CALCCSL == "S" .And. SED->ED_PERCCSL > 0 
		nCslPer := SED->ED_PERCCSL	
	EndIf
	If lRecCof .And. SED->ED_CALCCOF == "S" .And. SED->ED_PERCCOF > 0 
		nCofPer := SED->ED_PERCCOF	
	EndIf	
	If lRecPis .And. SED->ED_CALCPIS == "S" .And. SED->ED_PERCPIS > 0 
		nPisPer := SED->ED_PERCPIS	
	EndIf
	nPerTot	:=(nCslPer+nCofPer+nPisPer)
	If nRetTot > 0 .and. nPerTot > 0
		
		nRegra3		:= (nRetTot * 100) / nPerTot
		nBsRetT		:= nRegra3
		nRegra3 	:= (nRegra3 - nValor)
		
		nRegra3 	:= (nRegra3 * nPerTot) / 100
		
		If cCart == "P"
		// Verifica se tem retenção no titulo posicionado 
			If lPCCBaixa                                                       
				lTemRet:= ExretE5("P",SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,SE2->E2_TIPO,SE2->E2_FORNECE,SE2->E2_LOJA,SE2->E2_MOEDA,dRef) 
			Else
				lTemRet:= (SE2->E2_VRETPIS+SE2->E2_VRETCOF+SE2->E2_VRETCSL) > 0	
			Endif
		Else
			// Verifica se tem retenção no titulo posicionado  
			If lPCCBaixa                                                      
				lTemRet:= ExretE5("R",SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_TIPO,SE1->E1_CLIENTE,SE1->E1_LOJA,SE1->E1_MOEDA,dRef)
			Else
				lTemRet:= (SE1->E1_PIS+SE1->E1_COFINS+SE1->E1_CSLL) > 0	
			Endif
		Endif
		If lTemRet
			lRet:= .F.
		Else
			lRet:= .T.		
		Endif
		
	else	
		 lRet := .F.		
	Endif
Endif

Return lRet


//-------------------------------------------------------------------
/*/{Protheus.doc}ExretE5
Verificar se existe retenção de PCC no movimento vigente da SE5

@param cCart - Carteira P = Pagar, R = Receber
@param cPref - Prefixo do título
@param cNum  - numero do título
@param cParc - Parcela do título
@param cTipo - Tipo do título
@param cCliFor - Código do Cliente/Forn  
@param cLoja - Código da Loja do Cliente/Forn.
@param cMoeda - Moeda do título
@param dRef - Data de Referencia

@return lRet - Retorna se existe retenção no titulo 

@author Fernando Amorim (Cafu)
@since  24/07/2015
/*/
//-------------------------------------------------------------------

Function ExretE5(cCart,cPref,cNum,cParc,cTipo,cCliFor,cLoja,cMoeda,dRef)

Local cAliasQry 	:= GetNextAlias()
Local cQuery    	:= ""
Local lRet			:= .F.

DEFAULT cCart	  	:= ""
DEFAULT cPref   	:= ""
DEFAULT cNum    	:= ""
DEFAULT cParc   	:= ""
DEFAULT cTipo   	:= ""
DEFAULT cCliFor 	:= ""
DEFAULT cLoja   	:= ""
DEFAULT cMoeda  	:= "01"
DEFAULT dRef	  	:= CtoD("//")

If valtype(cMoeda) == 'N'
	cMoeda	:= StrZero(cMoeda,2)
EndIf
cQuery := " SELECT SE5.E5_VRETPIS,SE5.E5_VRETCOF,SE5.E5_VRETCSL"
cQuery += " FROM "+RetSQLName("SE5")+" SE5 "
//Não considera deletados, estornados ou cancelados
cQuery += " WHERE D_E_L_E_T_ <> '*' "
cQuery += " 	AND SE5.E5_SITUACA NOT IN ( 'C' , 'E' , 'X' ) " 
cQuery += " 	AND SE5.E5_TIPODOC <> 'ES' "
cQuery += " 	AND SE5.E5_RECPAG = '"+cCart+"' " 
//Não considera faturas, liquidações e devoluções
cQuery += " 	AND SE5.E5_MOTBX NOT IN ('FAT','LIQ','DEV') " 
cQuery += " 	AND SE5.E5_FILIAL = '"+xFilial("SE5")+"' "
cQuery += " 	AND SE5.E5_PREFIXO = '"+cPref+"' "
cQuery += " 	AND SE5.E5_NUMERO = '"+cNum+"' "
cQuery += " 	AND SE5.E5_PARCELA = '"+cParc+"' "
cQuery += " 	AND SE5.E5_TIPO = '"+cTipo+"'  "
cQuery += " 	AND SE5.E5_CLIFOR = '"+cCliFor+"' "
cQuery += " 	AND SE5.E5_LOJA = '"+cLoja+"' "
cQuery += " 	AND SE5.E5_DATA = '"+DtoS(dRef)+"'"
cQuery += " 	AND (SE5.E5_MOEDA = '"+cMoeda+"' Or SE5.E5_MOEDA = ' ' ) "
cQuery += " 	AND (SE5.E5_VRETPIS+SE5.E5_VRETCOF+SE5.E5_VRETCSL) > 0 "
cQuery += " 	AND NOT EXISTS ( "
cQuery += "SELECT A.E5_NUMERO "
cQuery += "FROM "+RetSqlName("SE5")+" A "
cQuery += "WHERE A.E5_FILIAL = '"+xFilial("SE5")+"' AND "
cQuery +=  "A.E5_PREFIXO=SE5.E5_PREFIXO AND "
cQuery +=  "A.E5_NUMERO=SE5.E5_NUMERO AND "
cQuery +=  "A.E5_PARCELA=SE5.E5_PARCELA AND "
cQuery +=  "A.E5_TIPO=SE5.E5_TIPO AND "
cQuery +=  "A.E5_CLIFOR=SE5.E5_CLIFOR AND "
cQuery +=  "A.E5_LOJA=SE5.E5_LOJA AND "
cQuery +=  "A.E5_SEQ=SE5.E5_SEQ AND "
cQuery +=  "A.E5_TIPODOC='ES' AND "
If cCart == "P"
 	cQuery +=  "A.E5_RECPAG<>'P' AND "
Else
	cQuery +=  "A.E5_RECPAG<>'R' AND "
EndIF
cQuery +=  "A.D_E_L_E_T_<>'*')"

cQuery := ChangeQuery( cQuery ) 

If Select(cAliasQry) > 0
	( cAliasQRY )->( dbCloseArea() )
Endif			

dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), cAliasQry, .F., .T. )
			
DbSelectArea(cAliasQry)
DbGoTop()

If ( cAliasQRY )->(!Eof())
	lRet	:= .T.
Endif

If Select(cAliasQry) > 0
	( cAliasQRY )->( dbCloseArea() )
Endif	

Return lRet



//-------------------------------------------------------------------
/*/{Protheus.doc}GetPerPCC
Verificar o percentual de cada imposto do PCC

@param cImp - "1" = PIS; "2" = COFINS; "3" = CSLL


@return nRet - Retorna o Percentual do Imposto

@author Fernando Amorim (Cafu)
@since  29/07/2015
/*/
//-------------------------------------------------------------------

Function GetPerPCC(cNatur,cOriTit,cCart,nRecno) 

Local nCalcPis	:= 0
Local nCalcCof	:= 0
Local nCalcCsl	:= 0
Local aDadCalc	:= array(6)
Local aRet		:= Array(3)
Local nBasePis	:= 0
Local nBaseCof	:= 0
Local nBaseCsl	:= 0
Local aArea   	:= GetArea() 
Local aAreaSE2  := SE2->(GetArea())
Local aAreaSE1  := SE1->(GetArea()) 
Local aAreaSED  := SED->(GetArea())
Local lPCCBaixa		:= IIF(cCart == "P", SuperGetMv("MV_BX10925",.T.,"2") == "1", SuperGetMv("MV_BR10925",.T.,"2") == "1")
Local lFatCom			:= AllTrim( cOriTit ) $ "MATA461|MATA460|MATA103|MATA100|FINA631" .Or. FwIsInCallStack("MAPVLNFS") .Or. FwIsInCallStack("MATA103")
Local lProp			:= IIF(cCart == "P", FwIsInCallStack("SALREFPAG")  , .F.)
Local nTamSx3		:= TamSX3("ED_PERCPIS")[2]

Default cOriTit	:= " "
DeFault cCart	:= " "

DbSelectArea("SED")
SED->(DbSetOrder(1))
SED->(DbSeek(xFilial("SED")+cNatur))

If ( lFatCom .And. Alltrim(cOriTit) != "FINA040" ) .Or. lProp 	// Origem do Titulo do Faturamento ou Compras
	If cCart == "P"
		SE2->(DbGoto(nRecno))
		If (SE2->E2_PIS+SE2->E2_COFINS+SE2->E2_CSLL) > 0 .And. lPccBaixa
			nCalcPis	:= SE2->E2_PIS
			nCalcCof	:= SE2->E2_COFINS
			nCalcCsl	:= SE2->E2_CSLL	
			nBasePis	:= SE2->E2_BASEPIS
			nBaseCof	:= SE2->E2_BASECOF
			nBaseCsl	:= SE2->E2_BASECSL
		ElseIf !lPccBaixa
			aDadCalc 	:= GetCalcNt(cCart,SE2->E2_FILORIG,SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_FORNECE,SE2->E2_LOJA)
			nCalcPis	:= aDadCalc[1]  
			nCalcCof	:= aDadCalc[2]
			nCalcCsl	:= aDadCalc[3]
			nBasePis	:= aDadCalc[4]
			nBaseCof	:= aDadCalc[5]
			nBaseCsl	:= aDadCalc[6]
		Endif
	Elseif cCart == "R"
		SE1->(DbGoto(nRecno))
		If (SE1->E1_PIS+SE1->E1_COFINS+SE1->E1_CSLL) > 0 .And. lPccBaixa
			nCalcPis	:= SE1->E1_PIS
			nCalcCof	:= SE1->E1_COFINS
			nCalcCsl	:= SE1->E1_CSLL
			nBasePis	:= SE1->E1_BASEPIS
			nBaseCof	:= SE1->E1_BASECOF
			nBaseCsl	:= SE1->E1_BASECSL	
		Else
			aDadCalc 	:= GetCalcNt(cCart,SE1->E1_FILORIG,SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_CLIENTE,SE1->E1_LOJA,SE1->E1_PEDIDO)
			nCalcPis	:= aDadCalc[1]
			nCalcCof	:= aDadCalc[2]
			nCalcCsl	:= aDadCalc[3]
			nBasePis	:= aDadCalc[4]
			nBaseCof	:= aDadCalc[5]
			nBaseCsl	:= aDadCalc[6]
		Endif
	
	Endif
Endif

AFill( aRet, 0 )

If ( lFatCom .And. Alltrim(cOriTit) != "FINA040" ) .Or. lProp 	// Origem do Titulo do Faturamento ou Compras
  If ValType(nCalcPis) == "N"
		aRet[1]	:= ((nCalcPis / nBasePis)*100)
		If Len(StrTran(Alltrim(Str(aRet[1])),'.')) - 1 > nTamSx3
			aRet[1] := Round(aRet[1],nTamSx3)
		EndIf
  Endif
  If ValType(nCalcCof) == "N"
		aRet[2] := ((nCalcCof / nBaseCof)*100)
		If Len(StrTran(Alltrim(Str(aRet[2])),'.')) - 1 > nTamSx3
			aRet[2] := Round(aRet[2],nTamSx3)
		EndIf
  Endif
  If ValType(nCalcCsl) == "N"
		aRet[3]	:= ((nCalcCsl / nBaseCsl)*100)
		If Len(StrTran(Alltrim(Str(aRet[3])),'.')) - 1 > nTamSx3
			aRet[3] := Round(aRet[3],nTamSx3)
		EndIf
  Endif	
Else
	If SED->ED_PERCPIS > 0
		aRet[1]	:= SED->ED_PERCPIS
	Endif
	If SED->ED_PERCCOF > 0
		aRet[2]	:= SED->ED_PERCCOF
	Endif
	If SED->ED_PERCCSL > 0
		aRet[3]	:= SED->ED_PERCCSL
	Endif
Endif	

RestArea(aArea)
RestArea(aAreaSED)
If cCart == "P"
	RestArea(aAreaSE2)
Else
	RestArea(aAreaSE1)
Endif
	
Return aRet	

//-------------------------------------------------------------------
/*/{Protheus.doc}GetCalcNt
Pega o valor calculado dos itens de PCC

@param cCart - "P" = Pagar; "R" = Receber


@return aRet - Retorna o array com valor calculado de cada imposto do PCC

@author Fernando Amorim (Cafu)
@since  31/07/2015
/*/
//-------------------------------------------------------------------

Function GetCalcNt(cCart,cFiltit,cPrefixo,cNumTit,cCliFor,cLoja,cPedido)

Local cAliasQry 	:= GetNextAlias()
Local aRet			:= Array(6)
Local cQuery		:= " "
Local aAreaSF1   	:= SF1->(GetArea())
Local aAreaSF2   	:= SF2->(GetArea()) 
Local aAreaSD1   	:= SD1->(GetArea())
Local aAreaSD2   	:= SD2->(GetArea())
Local cSerie		:= ""
Local cDoc			:= ""

Default cPedido := ""

If Empty( cFiltit )
	cFiltit := cFilAnt
EndIf

If cCart =='P'
	cQuery := " SELECT SUM(D1_VALPIS) TOTPIS,"
	cQuery += " SUM(D1_VALCOF) TOTCOF, "
	cQuery += " SUM(D1_VALCSL) TOTCSL, "
	cQuery += " F1_SERIE "
	cQuery += " FROM " + RetSQLName("SD1") + " SD1 "
	cQuery += " INNER JOIN " + RetSQLName("SF1") + " SF1 "
	cQuery += " ON SF1.F1_FILIAL = SD1.D1_FILIAL "
	cQuery += " AND SF1.F1_DOC = SD1.D1_DOC "
	cQuery += " AND SF1.F1_SERIE = SD1.D1_SERIE "
	cQuery += " AND SF1.F1_FORNECE = SD1.D1_FORNECE "
	cQuery += " AND SF1.F1_LOJA = SD1.D1_LOJA "
	cQuery += " AND SF1.F1_FORMUL = SD1.D1_FORMUL "   
	cQuery += " AND SD1.D_E_L_E_T_ <> '*' "  
	cQuery += " WHERE SF1.D_E_L_E_T_ <> '*' "
	cQuery += " AND SF1.F1_FILIAL = '" + xFilial("SF1",cFiltit) + "' "
	cQuery += " AND SF1.F1_PREFIXO = '" + cPrefixo + "' "
	cQuery += " AND SF1.F1_DUPL = '" + cNumTit + "' "
	cQuery += " AND SF1.F1_FORNECE = '" + cCliFor + "' "
	cQuery += " AND SF1.F1_LOJA = '" + cLoja + "' "
	cQuery += " GROUP BY F1_SERIE "
Else
	cSerie := cPrefixo
	cDoc 	:= cNumTit
	// busca corretamente o numero e serie da nota pelo pedido pois pode haver NF 
	// com mais de um pedido e as informacoes do doc e serie da nota pode ser alterado na gravacao da SE1 
	If !Empty(cPedido)
		SD2->(DbSetOrder(8)) //D2_FILIAL, D2_PEDIDO, D2_ITEMPV, R_E_C_N_O_, D_E_L_E_T_
		If SD2->(DBSeek(xFilial("SD2",cFiltit) + cPedido) )
			cSerie := SD2->D2_SERIE
			cDoc := SD2->D2_DOC
		EndIf
	EndIf	
	
	cQuery := " SELECT SUM(D2_VALPIS) TOTPIS, "
  	cQuery += " SUM(D2_VALCOF) TOTCOF, "
  	cQuery += " SUM(D2_VALCSL) TOTCSL, "
  	cQuery += " F2_SERIE "
  	cQuery += " FROM " + RetSQLName("SD2") + " SD2 "
	cQuery += " INNER JOIN " + RetSQLName("SF2") + " SF2 "
	cQuery += " ON SF2.F2_FILIAL = SD2.D2_FILIAL "
	cQuery += " AND SF2.F2_DOC = SD2.D2_DOC "
	cQuery += " AND SF2.F2_SERIE = SD2.D2_SERIE "
	cQuery += " AND SF2.F2_CLIENTE = SD2.D2_CLIENTE "
	cQuery += " AND SF2.F2_LOJA = SD2.D2_LOJA "
	cQuery += " AND SF2.F2_FORMUL = SD2.D2_FORMUL "   
	cQuery += " AND SD2.D_E_L_E_T_ <> '*' "   
	cQuery += " WHERE SF2.D_E_L_E_T_ <> '*' "
	cQuery += " AND SF2.F2_FILIAL = '" + xFilial("SF2",cFiltit) + "'"
	cQuery += " AND SF2.F2_SERIE = '" + cSerie + "'"
	cQuery += " AND SF2.F2_DOC = '" + cDoc + "'"
	cQuery += " AND SF2.F2_CLIENTE = '" + cCliFor + "'"
	cQuery += " AND SF2.F2_LOJA = '" + cLoja + "'"
	cQuery += " GROUP BY F2_SERIE "
Endif
cQuery := ChangeQuery( cQuery ) 

If Select(cAliasQry) > 0
	( cAliasQRY )->( dbCloseArea() )
Endif			

dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), cAliasQry, .F., .T. )
			
DbSelectArea(cAliasQry)
DbGoTop()

If ( cAliasQRY )->(!Eof())
	aRet[1]	:= ( cAliasQRY )->TOTPIS
	aRet[2]	:= ( cAliasQRY )->TOTCOF
	aRet[3]	:= ( cAliasQRY )->TOTCSL
	If cCart =='P'
		SF1->(DbSetOrder(1))
		SF1->(DbSeek(xFilial("SF1",cFiltit)+cNumTit+( cAliasQRY )->F1_SERIE+cCliFor+cLoja))
		aRet[4]	:= SF1->F1_BASPIS
		aRet[5]	:= SF1->F1_BASCOFI
		aRet[6]	:= SF1->F1_BASCSLL
	Else
		SF2->(DbSetOrder(1))
		SF2->(DbSeek(xFilial("SF2",cFiltit)+cNumTit+( cAliasQRY )->F2_SERIE+cCliFor+cLoja))
		aRet[4]	:= SF2->F2_BASPIS
		aRet[5]	:= SF2->F2_BASCOFI
		aRet[6]	:= SF2->F2_BASCSLL
	Endif
Endif

If Select(cAliasQry) > 0
	( cAliasQRY )->( dbCloseArea() )
Endif

If cCart == "P"
	RestArea(aAreaSF1)
	RestArea(aAreaSD1)
Else
	RestArea(aAreaSF2)
	RestArea(aAreaSD2)
EndIf

Return aRet

//-------------------------------------------------------------------
/*/{Protheus.doc}verVrAR
Proporcionaliza para verificar senão irá reter mais que o saldo do título

@param nValor - Valor do título
@param aOutImp - Impostos

@return aPCC - Retorna o array com valor calculado de cada imposto do PCC

@author Caique Ferreira
@since  08/08/2015
/*/
//-------------------------------------------------------------------

Function verVrAR(nValor, aOutImp )

Local aPCC 	:= Array(3)
Local nX		:= 0
Local nValImp	:= 0
Local nPis		:= 0
Local nCof		:= 0
Local nCsl		:= 0
Local nIrf		:= 0
Local nIss		:= 0
Local nIns		:= 0
Local nAux		:= 0
Local nProp	:= 0
Local lResta1   := ExistBlock("RESTAUM")
Local lRestaUM	:= .T.

Default aOutImp := {}
Default nValor := 0

Afill(aPCC, 0 )

If lResta1 
   lRestaUM := ExecBlock("RestaUM",.F.,.F.)
Endif

If Len(aOutImp) > 0
	For nX:= 1 to Len(aOutImp)
		nValImp += aOutImp[nX,2]
		If aOutImp[nX,1] == "PIS"
			nPis		:= aOutImp[nX,2]
		ElseIF aOutImp[nX,1] == "COF"
			nCof		:= aOutImp[nX,2]
		ElseIF aOutImp[nX,1] == "CSL"
			nCsl		:= aOutImp[nX,2]
		ElseIF aOutImp[nX,1] == "IRF"
			nIrf		:= aOutImp[nX,2]
		ElseIF aOutImp[nX,1] == "ISS"
			nIss		:= aOutImp[nX,2]
		ElseIF aOutImp[nX,1] == "INS"
			nIns		:= aOutImp[nX,2]
		EndIf
	Next nX
	nAux := nValor  - (nIrf+nIss+nIns) - IIF(lRestaUM,0.01,0) 
	If nAux == nValImp .And. lRestaUM
		nPis -= 0.01
	ElseIf nAux < nValImp
		//Vejo quanto esta pendente
		
		nProp 	:= nAux / (nPis+nCsl+nCof)  
		nPis	:= Round((nProp * nPis),2) 
		nCof	:= Round((nProp * nCof),2)
		nCsl	:= Round((nProp * nCsl),2)
		nValImp := (nIrf+nIss+nIns+nPis+nCof+nCsl)+ IIF(lRestaUM,0.01,0)
		If nValor > nValImp
			nPis += (nValor - nValImp)
		EndIf
	EndIf 
EndIf

aPCC[1] := nPis 
aPCC[2] := nCof 
aPCC[3] := nCsl 

Return(aPCC)

//-------------------------------------------------------------------
/*/{Protheus.doc}isPenTxR(cCart,dRef)
Proporcionaliza para verificar senão irá reter mais que o saldo do título

@param cCart - Carteira
@param dRef - Data de referencia

@return lRet - .F. quando há valor pendente de retenção

@author Caique Ferreira
@since  09/08/2015
/*/
//-------------------------------------------------------------------

Function isPenTxR(cCart,dRef,cFilOrig)

Local cAliasQry 	:= GetNextAlias()
Local cQuery    	:= ""
Local lRet			:= .T.
Local lPCCBaixa	:= IIF(cCart == "P", SuperGetMv("MV_BX10925",.T.,"2") == "1", SuperGetMv("MV_BR10925",.T.,"2") == "1")
Local nRecno		:= 0
Local nMaxRec		:= 0
Local lEmissao	:= FwIsInCallStack("FA040Alter") .or. FwIsInCallStack("FA050Alter")
Local cSepNeg   	:= If("|"$MV_CPNEG,"|",",")
Local cSerNeg		:= If("|"$MV_CRNEG,"|",",")
Local cSepPag   	:= If("|"$MVPAGANT,"|",",")
Local cSepRec		:= If("|"$MVRECANT,"|",",")
Local cSepProv  	:= If("|"$MVPROVIS,"|",",")
Local lLojaAtu	:= ( SuperGetMv( "MV_LJ10925",.F., "1" ) == "1" )
Local cCliFor 	:= ""
Local cLoja   	:= ""
Local cMoeda  	:= "01"
Local lFina241	:= FwIsInCallStack("F241Impost")
Local lFina061	:= FwIsInCallStack("Fa061Borde")

DEFAULT cCart	  	:= "P"
DEFAULT dRef	  	:= CtoD("//")
DEFAULT cFilOrig	:= cFilAnt

If cCart == "P"
	If lEmissao
		cCliFor 	:= M->E2_FORNECE
		cLoja   	:= M->E2_LOJA
	Else
		cCliFor 	:= SE2->E2_FORNECE
		cLoja   	:= SE2->E2_LOJA
	EndIf
Else
	If lEmissao
		cCliFor 	:= M->E1_CLIENTE
		cLoja   	:= M->E1_LOJA
	Else
		cCliFor 	:= SE1->E1_CLIENTE
		cLoja   	:= SE1->E1_LOJA
	EndIf
EndIf

If lPccBaixa
	cQuery := " SELECT SE5.R_E_C_N_O_ NRECNO "
	
	cQuery += " FROM "+RetSQLName("SE5")+" SE5 "
	//Não considera deletados, estornados ou cancelados
	cQuery += " WHERE SE5.D_E_L_E_T_ <> '*' "
	cQuery += " 	AND SE5.E5_SITUACA NOT IN ( 'C' , 'E' , 'X' ) " 
	cQuery += " 	AND SE5.E5_TIPODOC <> 'ES' "
	 
	//Não considera faturas, liquidações e devoluções
	cQuery += "	AND SE5.E5_VALOR = 0.01 "
	
	cQuery += "	AND	SE5.E5_TIPO NOT IN " + FormatIn(MVABATIM,"|")  
	cQuery += "	AND	SE5.E5_TIPO NOT IN " + FormatIn(MVPROVIS,cSepProv)
	If cCart == "P"
		cQuery += "	AND SE5.E5_TIPO NOT IN " + FormatIn(MV_CPNEG,cSepNeg)  
		cQuery += "	AND SE5.E5_RECPAG = 'P' "
	Else
		cQuery += "	AND SE5.E5_TIPO NOT IN " + FormatIn(MV_CRNEG,cSerNeg) 
		cQuery += "	AND SE5.E5_RECPAG = 'R' "
	EndIf
	cQuery += "	AND (SE5.E5_MOTBX NOT IN ('FAT','IRF','PCC','LIQ','STP','DSD','ISS','INS') "
	If cCart == "P"
		cQuery += "	OR (SE5.E5_MOTBX='PCC' AND  SE5.E5_TIPO IN " + FormatIn(MVPAGANT,cSepPag) + " ) ) AND "
	Else		
		cQuery += "	OR (SE5.E5_MOTBX='PCC' AND  SE5.E5_TIPO IN " + FormatIn(MVRECANT,cSepRec) + " ) ) AND "
	EndIf	

	cQuery += " 	SE5.E5_FILIAL = '"+xFilial("SE5")+"' "
	cQuery += " 	AND SE5.E5_CLIFOR = '"+cCliFor+"' "
	If lLojaAtu
		cQuery += " 	AND SE5.E5_LOJA = '"+cLoja+"' "
	EndIf
	cQuery += " 	AND SE5.E5_DATA = '"+DtoS(dRef)+"'"
	cQuery += " 	AND (SE5.E5_MOEDA = '"+cMoeda+"' Or SE5.E5_MOEDA = ' ' ) "
	cQuery += " 	AND (SE5.E5_VRETPIS+SE5.E5_VRETCOF+SE5.E5_VRETCSL) > 0 "
	cQuery += " 	AND NOT EXISTS ( "
	cQuery += "			SELECT A.E5_NUMERO "
	cQuery += "			FROM "+RetSqlName("SE5")+" A "
	cQuery += "			WHERE A.E5_FILIAL = '"+xFilial("SE5")+"' AND "
	cQuery += "				A.E5_PREFIXO=SE5.E5_PREFIXO AND "
	cQuery += "					A.E5_NUMERO=SE5.E5_NUMERO AND "
	cQuery += "					A.E5_PARCELA=SE5.E5_PARCELA AND "
	cQuery += "					A.E5_TIPO=SE5.E5_TIPO AND "
	cQuery += "					A.E5_CLIFOR=SE5.E5_CLIFOR AND "
	cQuery += "					A.E5_LOJA=SE5.E5_LOJA AND "
	cQuery += "					A.E5_SEQ=SE5.E5_SEQ AND "
	cQuery += "					A.E5_TIPODOC='ES' AND "
	
	If cCart == "P"
	 	cQuery +=  "A.E5_RECPAG<>'P' AND "
	Else
		cQuery +=  "A.E5_RECPAG<>'R' AND "
	EndIF
	cQuery +=  "A.D_E_L_E_T_<>'*')"
	
	cQuery := ChangeQuery( cQuery ) 

	If Select(cAliasQry) > 0
		( cAliasQRY )->( dbCloseArea() )
	Endif			

	dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), cAliasQry, .F., .T. )
				
	DbSelectArea(cAliasQry)
	DbGoTop()
	
	While ( cAliasQRY )->(!Eof())
		nRecno		:= ( cAliasQRY )->NRECNO
		
		( cAliasQRY )->(DbSkip())
	EndDo
	
	If nRecno > 0
		lRet := .F.
	EndIf
	
	If Select(cAliasQry) > 0
		( cAliasQRY )->( dbCloseArea() )
	Endif
EndIf

If lRet .And. lPccBaixa
	If cCart == "P"
		cQuery := " SELECT SE2.R_E_C_N_O_ NRECNO "
		cQuery += "		FROM "+ RetSqlName( "SE2" ) + " SE2 "
		cQuery += "		INNER JOIN "+ RetSqlName( "SED" ) + " SED ON " 
			
		If !Empty(FWFilial("SE2")) .And. !Empty(FWFilial("SED"))
			cQuery += " SE2.E2_FILIAL = SED.ED_FILIAL AND "
		Else
			cQuery += " SED.ED_FILIAL = '" + xFilial( "SED" , cFilOrig ) + "' AND "
		EndIf 
		
		cQuery += "			SE2.E2_NATUREZ = SED.ED_CODIGO AND (SED.ED_CALCPIS = 'S' OR SED.ED_CALCCOF = 'S' OR SED.ED_CALCCSL = 'S') AND SED.D_E_L_E_T_ <> '*' " 	
		cQuery += " 	AND E2_FILIAL = '"+xFilial("SE2")+"' "	
	
		cQuery += " AND E2_FORNECE='"+ cCliFor+ "' AND " 	
		If lLojaAtu  //Considero apenas a loja atual
			cQuery += "E2_LOJA ='"+cLoja+ "' AND "
		EndIf
		
		cQuery += " E2_SALDO = 0.01 AND "
		cQuery += " E2_DTBORDE = '" + DToS( dRef )      + "' AND "
		cQuery += " E2_TIPO NOT IN " + FormatIn(MVABATIM,"|") + " AND "
		cQuery += " E2_TIPO NOT IN " + FormatIn(MV_CPNEG,cSepNeg)  + " AND "
		cQuery += " E2_TIPO NOT IN " + FormatIn(MVPROVIS,cSepProv) + " AND "
		cQuery += " E2_TIPO NOT IN " + FormatIn(MVPAGANT,cSepPag)  + " AND "
		
		cQuery += "(E2_SALDO>0 OR E2_NUMBOR <> '"+Space(TamSX3("E2_NUMBOR")[1])+"') AND "
		cQuery += "E2_NUMBOR <> '"+Space(TamSX3("E2_NUMBOR")[1])+"' AND "
		
		If lFina241
			cQuery += " (SE2.R_E_C_N_O_ < "+alltrim(STR(SE2->(RECNO())))+" OR 	"
			cQuery += " SE2.E2_NUMBOR <> '"+SE2->E2_NUMBOR+"' ) AND "
		Endif
		cQuery += " E2_APLVLMN <> '2' AND "
		cQuery += " SE2.D_E_L_E_T_ <> '*' "	
	Else
		cQuery := " SELECT SE1.R_E_C_N_O_ NRECNO "
		cQuery += "		FROM "+ RetSqlName( "SE1" ) + " SE1 "
		cQuery += "		INNER JOIN "+ RetSqlName( "SED" ) + " SED ON " 
			
		If !Empty(FWFilial("SE1")) .And. !Empty(FWFilial("SED"))
			cQuery += " SE1.E1_FILIAL = SED.ED_FILIAL AND "
		Else
			cQuery += " SED.ED_FILIAL = '" + xFilial( "SED" , cFilOrig ) + "' AND "
		EndIf 
		
		cQuery += "			SE1.E1_NATUREZ = SED.ED_CODIGO AND (SED.ED_CALCPIS = 'S' OR SED.ED_CALCCOF = 'S' OR SED.ED_CALCCSL = 'S') AND SED.D_E_L_E_T_ <> '*' " 	
		cQuery += " 	AND E1_FILIAL = '"+xFilial("SE1")+"' "	
	
		cQuery += " AND E1_CLIENTE ='"+ cCliFor+ "' AND " 	
		If lLojaAtu  //Considero apenas a loja atual
			cQuery += "E1_LOJA ='"+cLoja+ "' AND "
		EndIf
		
		cQuery += " E1_SALDO = 0.01 AND "
		
		cQuery += " E1_DATABOR = '" + DToS( dRef )      + "' AND "
		cQuery += " E1_TIPO NOT IN " + FormatIn(MVPROVIS+"/"+MVRECANT+"/"+MV_CRNEG+"/"+MVENVBCOR,"/")
		cQuery += " AND (E1_SALDO>0 OR E1_NUMBOR <> '"+Space(TamSX3("E1_NUMBOR")[1])+"')  "
		cQuery += " AND E1_PORTADO <> ' ' " 
		
		If lFina061
			cQuery += "AND (SE1.R_E_C_N_O_ < "+alltrim(STR(SE1->(RECNO())))+" OR 	"
			cQuery += " SE1.E1_NUMBOR <> '"+SE1->E1_NUMBOR+"' )  "
		Endif
		
		cQuery += " AND E1_APLVLMN <> '2' AND "
		cQuery += " SE1.D_E_L_E_T_ <> '*' "		
	EndIf
	cQuery := ChangeQuery( cQuery ) 

	If Select(cAliasQry) > 0
		( cAliasQRY )->( dbCloseArea() )
	Endif			
	
	dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), cAliasQry, .F., .T. )
				
	DbSelectArea(cAliasQry)
	DbGoTop()
	
	While ( cAliasQRY )->(!Eof())
		nRecno		:= ( cAliasQRY )->NRECNO
		( cAliasQRY )->(DbSkip())
	EndDo
	
	If nRecno > 0
		lRet := .F.
	EndIf
	
	If Select(cAliasQry) > 0
		( cAliasQRY )->( dbCloseArea() )
	Endif
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc}FGERPCCBOR(nRecSE2)
Identifica a geração de TX's de PCC via borderô de impostos(FINA241).

@param cCart - Carteira P = Pagar, R = Receber
@param nRecno - Recno do título

@return lRet - .T. quando houve geração de TX's de PCC via FINA241.

@author Leonardo Castro
@since  17/08/2015
/*/
//-------------------------------------------------------------------
FUNCTION FGERPCCBOR( cCart, nRecno )

LOCAL lRet		:= .F.
LOCAL aAmb		:= getArea()
LOCAL aAmbSED 	:= {}
LOCAL aAmbCF	:= {}
LOCAL aAmbPR	:= {}
LOCAL lRecPis	:= .F.
LOCAL lRecCof	:= .F.
LOCAL lRecCsl	:= .F.
LOCAL cChave	:= ""
LOCAL cCliFor	:= ""
LOCAL cNatur	:= ""
LOCAL cParcela	:= ""
//Controla o Pis Cofins e Csll na baixa
LOCAL lPCCBaixa		:= IIF(cCart == "P", SuperGetMv("MV_BX10925",.T.,"2") == "1", SuperGetMv("MV_BR10925",.T.,"2") == "1")

DEFAULT nRecno := IIF(cCart == "P", SE2->(Recno()), SE1->(Recno()) )

If cCart == "P"
	SE2->(DbGoTo(nRecno))
Else
	SE1->(DbGoTo(nRecno))
EndIf

cCliFor	:= IIF(cCart == "P", SE2->E2_FORNECE, SE1->E1_CLIENTE)
cLoja	 := IIF(cCart == "P", SE2->E2_LOJA, SE1->E1_LOJA)
cNatur	:= IIF(cCart == "P", SE2->E2_NATUREZ, SE1->E1_NATUREZ)

If lPCCBaixa .And. IIF(cCart == "P",!Empty(SE2->E2_NUMBOR),!Empty(SE1->E1_NUMBOR))

	DbSelectArea("SED")
	aAmbSED := getArea()
	SED->(DbSetOrder(1))
	SED->(DbSeek(xFilial("SED")+cNatur))

	If cCart == "P"
		DbSelectArea("SA2")
		aAmbCF	:= getArea()
		SA2->(DbSetOrder(1))
		SA2->(DbSeek(xFilial("SA2")+cCliFor+cLoja))
		lRecPis := SA2->A2_RECPIS == "2" //Não
		lRecCof := SA2->A2_RECCOFI == "2" //Não
		lRecCsl := SA2->A2_RECCSLL == "2" //Não
		
		If lRecPis .And. SED->ED_CALCPIS == "S"
			cChave := SE2->(E2_PREFIXO+E2_NUM+E2_PARCPIS)+MVTAXA
		ElseIf lRecCof .And. SED->ED_CALCCOF == "S" 
			cChave := SE2->(E2_PREFIXO+E2_NUM+E2_PARCCOF)+MVTAXA
		ElseIf lRecCsl .And. SED->ED_CALCCSL == "S" 
			cChave := SE2->(E2_PREFIXO+E2_NUM+E2_PARCSLL)+MVTAXA
		EndIf
		
		If SA2->(dbSeek(xFilial("SA2")+GetMV("MV_UNIAO")))
   			cChave += SA2->(A2_COD+A2_LOJA)
		Endif
		
		DbSelectArea("SE2")
		aAmbPR := getArea()
		SE2->(DbSetOrder(1))
		If SE2->(dbSeek(xFilial("SE2")+cChave)) 
			lRet := .T.
		Endif
	Else
		DbSelectArea("SA1")
		aAmbCF	:= getArea()
		SA1->(DbSetOrder(1))
		SA1->(DbSeek(xFilial("SA1")+cCliFor+cLoja))
		lRecPis := SA1->A1_RECPIS $ "S|P" 	//Sim | Empresa Pública
		lRecCof := SA1->A1_RECCOFI $ "S|P" 	//Sim | Empresa Pública
		lRecCsl := SA1->A1_RECCSLL $ "S|P" 	//Sim | Empresa Pública
		
		cParcela := Soma1(SE1->E1_PARCELA,Len(SE1->E1_PARCELA))
		
		If lRecPis .And. SED->ED_CALCPIS == "S"
			cChave := SE1->(E1_PREFIXO+E1_NUM+cParcela)+"PIS"
		ElseIf lRecCof .And. SED->ED_CALCCOF == "S"
			cChave := SE1->(E1_PREFIXO+E1_NUM+cParcela)+"COF"
		ElseIf lRecCsl .And. SED->ED_CALCCSL == "S"
			cChave := SE1->(E1_PREFIXO+E1_NUM+cParcela)+"CSL"
		EndIf
		
		If SA1->(dbSeek(xFilial("SA1")+cCliFor+cLoja))
   			cChave += SA1->(A1_COD+A1_LOJA)
		Endif
		
		DbSelectArea("SE1")
		aAmbPR := getArea()
		SE1->(DbSetOrder(1))
		If SE1->(dbSeek(xFilial("SE1")+cChave))
			lRet := .T.
		Endif
	Endif
	
RestArea(aAmbPR)
RestArea(aAmbCF)
RestArea(aAmbSED)

EndIf

RestArea(aAmb)

RETURN lRet

//-------------------------------------------------------------------
/*/{Protheus.doc}GetBsPccPg()
Verifica a base do título, sendo compras
verifica base a base antes de utilizar a base do IRF

@return nValor - Valor da base de cálculo do título

@author Daniel Mendes
@since  20/08/2015
/*/
//-------------------------------------------------------------------
Function GetBsPccPg()
Local nValor := 0

If cPaisLoc == "BRA"
	If AllTrim( SE2->E2_ORIGEM ) $ "|MATA103|MATA100|"
		Do Case
			Case !Empty( SE2->E2_BASEPIS )
				nValor := SE2->E2_BASEPIS
			Case !Empty( SE2->E2_BASECOF )
				nValor := SE2->E2_BASECOF
			Case !Empty( SE2->E2_BASECSL )
				nValor := SE2->E2_BASECSL
			OtherWise
				nValor := SE2->E2_BASEIRF
		EndCase
	Else
		nValor := IIF( !Empty( SE2->E2_BASEPIS ) , SE2->E2_BASEPIS , SE2->E2_BASEIRF )
	EndIf
EndIf

Return nValor
/*/{Protheus.doc} ISSFiscal
Consulta ISS - Constroi uma querie que gera uma tabela temporaria e Retorna o Alias desta tabela.
 
@author norbertom
@since 31/07/2015
@version 1.0
@param dInicial, date, Data Inicial
@param dFinal, date, Data Final
@return cAliasTMP, O alias para a tabela/consulta criada
@example
	ISSFiscal(dInicial,dFinal)
/*/
Function ISSFiscal(dInicial,dFinal,cForCli,cLoja,cCodMun)
Local cAliasTMP	:= GetNextAlias()
Local cAliasAux	:= ""
Local cTpAbtm		:= StrTran(MVABATIM,"|","','")
Local aArea		:= GetArea()
Local nI			:= 0
Local lValid		:= .F.
Local cCliLojISS	:= ""
Local cForLojISS	:= ""
Local lChkForCli	:= .F.
Local lChkMunic		:= .F.

Default dInicial	:= dDataBase
Default dFinal		:= dDataBase
Default cForCli		:= ""
Default cLoja		:= ""
Default cCodMun		:= ""

cCliLojISS := PADR(cForCli,TamSX3("E1_CLIENTE")[1]) + PADR(cLoja,TamSX3("E1_LOJA")[1])
cForLojISS := PADR(cForCli,TamSX3("E2_FORNECE")[1]) + PADR(cLoja,TamSX3("E2_LOJA")[1])

lChkForCli	:= !Empty(cForCli + cLoja)
lChkMunic	:= !Empty(cCodMun)

// Consulta ao Banco
BeginSQL alias cAliasTMP

	column DATAPARC as Date		

	SELECT 
		SE2.E2_FILIAL AS FILIAL, 
		SE2.E2_PREFIXO AS PREFIXO, 
		SE2.E2_NUM AS NUMERO, 
		SE2.E2_FORNECE AS CLIFOR,
		SE2.E2_LOJA AS LOJA,
		SE2.E2_ORIGEM AS ORIGEM, 
		SE2.E2_TIPO AS TIPO, 
		SE2.E2_CODISS AS CODISS,
		COUNT(SE2.E2_PARCELA) AS PARCELA,
		'P' AS TIPOPR, 
		MIN(SA2.R_E_C_N_O_) AS IDCLIFOR, 
		SUM(SE2.E2_VALOR) AS VALOR, 
		(	SELECT MIN(SE5.E5_DATA) AS DATAMOV
				FROM %table:SE5% SE5
				WHERE 
				    SE5.E5_FILIAL  = SE2.E2_FILIAL
				AND SE5.E5_CLIFOR  = SE2.E2_FORNECE
				AND SE5.E5_LOJA    = SE2.E2_LOJA
				AND SE5.E5_PREFIXO = SE2.E2_PREFIXO
				AND SE5.E5_NUMERO  = SE2.E2_NUM
				AND SE5.E5_TIPODOC NOT IN ('E2','EI')
				AND SE5.E5_MOTBX   <> 'DSD'
				AND SE5.E5_RECPAG  = 'P'
				AND SE5.%notDel%
				GROUP BY SE5.E5_FILIAL, SE5.E5_CLIFOR, SE5.E5_LOJA, SE5.E5_PREFIXO, SE5.E5_NUMERO
				HAVING MIN(E5_DATA) BETWEEN %exp:dInicial% AND %exp:dFinal%
			) AS DATAPARC, 
		SUM(SE2.E2_BASEISS) AS BASEISS, 
		SUM(SE2.E2_ISS) AS VALORISS,
		0 AS ALIQUOTA
	FROM 
		%table:SE2% SE2
	INNER JOIN %table:SA2% SA2 ON 
			SA2.A2_COD = SE2.E2_FORNECE 
		AND SA2.A2_LOJA = SE2.E2_LOJA
		AND SA2.%notDel%
	INNER JOIN %table:SE5% SE5 ON
		    SE5.E5_FILIAL  = SE2.E2_FILIAL
		AND SE5.E5_PREFIXO = SE2.E2_PREFIXO
		AND SE5.E5_NUMERO  = SE2.E2_NUM
		AND SE5.E5_CLIFOR  = SE2.E2_FORNECE
		AND SE5.E5_LOJA    = SE2.E2_LOJA
		AND E5_DATA BETWEEN %exp:dInicial% AND %exp:dFinal%
		AND SE5.E5_TIPODOC NOT IN ('E2','EI')
		AND SE5.E5_MOTBX   <> 'DSD'
		AND SE5.E5_RECPAG  = 'P'
		AND SE5.%notDel%
	WHERE 
		    SE2.E2_FILIAL = %xfilial:SE2%
		AND SE2.E2_TIPO NOT IN (%exp:cTpAbtm%)
		AND SE2.%notDel%
	GROUP BY
		SE2.E2_FILIAL, 
		SE2.E2_PREFIXO, 
		SE2.E2_NUM,
		SE2.E2_FORNECE,
		SE2.E2_LOJA,
		SE2.E2_ORIGEM,
		SE2.E2_TIPO,
		SE2.E2_CODISS
	HAVING 
		SUM(SE2.E2_ISS) > 0

UNION

	SELECT 
		SE1.E1_FILIAL AS FILIAL, 
		SE1.E1_PREFIXO AS PREFIXO, 
		SE1.E1_NUM AS NUMERO, 
		SE1.E1_CLIENTE AS CLIFOR,
		SE1.E1_LOJA AS LOJA,
		SE1.E1_ORIGEM AS ORIGEM, 
		SE1.E1_TIPO AS TIPO, 
		SE1.E1_CODISS AS CODISS,
		COUNT(SE1.E1_PARCELA) AS PARCELA,
		'R' AS TIPOPR, 
		MIN(SA1.R_E_C_N_O_) AS IDCLIFOR, 
		SUM(SE1.E1_VALOR) AS VALOR,
		(	SELECT MIN(SE5.E5_DATA) AS DATAMOV
				FROM %table:SE5% SE5
				WHERE 
				    SE5.E5_FILIAL  = SE1.E1_FILIAL
				AND SE5.E5_CLIFOR  = SE1.E1_CLIENTE
				AND SE5.E5_PREFIXO = SE1.E1_PREFIXO
				AND SE5.E5_NUMERO  = SE1.E1_NUM
				AND SE5.E5_TIPODOC NOT IN ('E2','EI')
				AND SE5.E5_MOTBX   <> 'DSD'
				AND SE5.E5_RECPAG  = 'R'
				AND SE5.%notDel%
				GROUP BY SE5.E5_FILIAL, SE5.E5_CLIFOR, SE5.E5_LOJA, SE5.E5_PREFIXO, SE5.E5_NUMERO
				HAVING MIN(E5_DATA) BETWEEN %exp:dInicial% AND %exp:dFinal%
			) AS DATAPARC,
		SUM(SE1.E1_BASEISS) AS BASEISS, 
		SUM(SE1.E1_ISS) AS VALORISS, 
		0 AS ALIQUOTA
	FROM 
		%table:SE1% SE1
	INNER JOIN %table:SA1% SA1 ON 
		    SA1.A1_COD = SE1.E1_CLIENTE 
		AND SA1.A1_LOJA = SE1.E1_LOJA
		AND SA1.%notDel%
	INNER JOIN %table:SE5% SE5 ON
		    SE5.E5_FILIAL  = SE1.E1_FILIAL
		AND SE5.E5_CLIFOR  = SE1.E1_CLIENTE
		AND SE5.E5_LOJA    = SE1.E1_LOJA
		AND SE5.E5_PREFIXO = SE1.E1_PREFIXO
		AND SE5.E5_NUMERO  = SE1.E1_NUM
		AND E5_DATA BETWEEN %exp:dInicial% AND %exp:dFinal%
		AND SE5.E5_TIPODOC NOT IN ('E2','EI')
		AND SE5.E5_MOTBX   <> 'DSD'
		AND SE5.E5_RECPAG  = 'R'
		AND SE5.%notDel%
	WHERE 
		    SE1.E1_FILIAL = %xfilial:SE1%
		AND SE1.E1_TIPO NOT IN (%exp:cTpAbtm%)
		AND SE1.E1_SITUACA <> ' '
		AND SE1.%notDel%
	GROUP BY
		SE1.E1_FILIAL, 
		SE1.E1_PREFIXO, 
		SE1.E1_NUM,
		SE1.E1_CLIENTE,
		SE1.E1_LOJA,
		SE1.E1_ORIGEM,
		SE1.E1_TIPO,
		SE1.E1_CODISS
	HAVING 
		SUM(SE1.E1_ISS) > 0 
EndSQL

dbSelectArea('SE1')	// Tabela de Contas a Receber
SE1->(dbSetOrder(1))	// E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
dbSelectArea('SE2')	// Tabela de Contas a Pagar
SE2->(dbSetOrder(1))	// E2_FILIAL+E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA

// Cria um arquivo temporario
cAliasAux := NewTRB()

While !(cAliasTMP)->(Eof())
	// Verifica a existencia dos respectivos registros dos tipos 'TX ;ISS;IS-' nas tabelas [...]
	cChave := (cAliasTMP)->FILIAL+(cAliasTMP)->PREFIXO + (cAliasTMP)->NUMERO 

	// [...] Contas a Receber
	If SE1->(msSeek(cChave))
		While !SE1->(Eof()) .and. (SE1->E1_FILIAL + SE1->E1_PREFIXO + SE1->E1_NUM == cChave) 
			If (lValid := (SE1->E1_TIPO $ 'IS-') .and. If(lChkForCli,SE1->E1_CLIENTE + SE1->E1_LOJA == cCliLojISS,.T.))
				Exit 
			EndIf			
			SE1->(dbSkip())
		EndDo
	EndIf
	
	// [...] Contas a Pagar
	If !lValid .and. SE2->(msSeek(cChave))
		While !SE2->(Eof()) .and. (SE2->E2_FILIAL + SE2->E2_PREFIXO + SE2->E2_NUM == cChave) 
			If (lValid := (SE2->E2_TIPO $ 'TX ;ISS') .and. If(lChkForCli,SE2->E2_FORNECE + SE2->E2_LOJA == cForLojISS,.T.))
				Exit 
			EndIf			
			SE2->(dbSkip())
		EndDo
	EndIf

	// [...] Aliquotas ISS - verif. municipio
	If lValid .And. lChkMunic .And. !Empty((cAliasTMP)->CODISS)
		If FIM->(dbSeek(xFilial('FIM')+(cAliasTMP)->CODISS))
			lValid := cCodMun == FIM->FIM_CODMUN
		EndIf
	EndIf
	
	If lValid
		// Adiciona um novo registro
		RecLock(cAliasAux,.T.)
		
		For nI := 1 to (cAliasTMP)->(FCount())
			(cAliasAux)->(FieldPut((cAliasAux)->(FieldPos((cAliasTMP)->(FieldName(nI)))),(cAliasTMP)->(FieldGet(nI))))
		Next

		If (cAliasAux)->BASEISS > 0
			(cAliasAux)->ALIQUOTA := ((cAliasAux)->VALORISS / (cAliasAux)->BASEISS)
		EndIf 
		
		MsUnLock()
		lValid := .F.
	EndIf
	
	(cAliasTMP)->(dbSkip())
EndDo
	
// Restaura Ambiente 
(cAliasTMP)->(dbCloseArea())
RestArea(aArea)

Return cAliasAux

//----------------------------------------------------------------------------
/*/{Protheus.doc} NewTRB
	Cria uma tabela temporária vazia no banco de dados
@author norbertom
@since 04/08/2015
@version 1.0
@return cRet, Alias da tabela criada
@example
(examples)
@see (links_or_references)
/*/
//----------------------------------------------------------------------------
Static Function NewTRB()
Local cRet			:= GetNextAlias()
Local aStruAux	:= {}
Local cNomArq		:= ''

DbSelectArea("SE2")

// Cria Estrutura para tabela temporaria 
// Devera Conter a mesma estrutura da tabela cAliasTMP  
AAdd(aStruAux,{'FILIAL'  ,'C',TAMSX3('E2_FILIAL' )[1],TAMSX3('E2_FILIAL' )[2]})
AAdd(aStruAux,{'PREFIXO' ,'C',TAMSX3('E2_PREFIXO')[1],TAMSX3('E2_PREFIXO')[2]})
AAdd(aStruAux,{'NUMERO'  ,'C',TAMSX3('E2_NUM'    )[1],TAMSX3('E2_NUM'    )[2]})
AAdd(aStruAux,{'CLIFOR'  ,'C',TAMSX3('E2_FORNECE')[1],TAMSX3('E2_FORNECE')[2]})
AAdd(aStruAux,{'LOJA'    ,'C',TAMSX3('E2_LOJA'   )[1],TAMSX3('E2_LOJA'   )[2]})
AAdd(aStruAux,{'ORIGEM'  ,'C',TAMSX3('E2_ORIGEM' )[1],TAMSX3('E2_ORIGEM' )[2]})
AAdd(aStruAux,{'PARCELA' ,'N',3                      ,0                      })
AAdd(aStruAux,{'TIPO'    ,'C',TAMSX3('E2_TIPO'   )[1],TAMSX3('E2_TIPO'   )[2]})
AAdd(aStruAux,{'TIPOPR'  ,'C',1                      ,0                      })
AAdd(aStruAux,{'IDCLIFOR','N',9                      ,0                      })
AAdd(aStruAux,{'VALOR'   ,'N',TAMSX3('E2_VALOR'  )[1],TAMSX3('E2_VALOR'  )[2]})
AAdd(aStruAux,{'DATAPARC','D',TAMSX3('E5_DATA'   )[1],TAMSX3('E5_DATA'  )[2]})
AAdd(aStruAux,{'BASEISS' ,'N',TAMSX3('E2_BASEISS')[1],TAMSX3('E2_BASEISS')[2]})
AAdd(aStruAux,{'VALORISS','N',TAMSX3('E2_ISS'    )[1],TAMSX3('E2_ISS'    )[2]})
AAdd(aStruAux,{'ALIQUOTA','N',TAMSX3('E2_ISS'    )[1],TAMSX3('E2_ISS'    )[2]})

//Deleta a tabela temporária no banco, caso já exista
If(_oFINXIMP1 <> NIL)
	_oFINXIMP1:Delete()
	_oFINXIMP1 := NIL
EndIf

//Cria tabela temporária no banco de dados 
_oFINXIMP1 := FwTemporaryTable():New(cRet)
_oFINXIMP1:SetFields(aStruAux)
_oFINXIMP1:AddIndex("1", {aStruAux[1][1],aStruAux[2][1],aStruAux[3][1]})
_oFINXIMP1:Create()

dbSetOrder(0) //ordem natural de inserção

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc}VLDBOR(cNumBor,cCart)

Valida se já foram gerados todos impostos pelo FINA241

@param cNumBor - Numero do Bordero
@param cCart - Carteira P = Pagar, R = Receber


@return lRet 

@author Fernando Amorim(Cafu)
@since  01/09/2015
/*/

Function VLDBOR(cNumBor,cCart)

Local 	lRet	:= .F.

Default cNumBor	:= ''
Default cCart	:= ''

If cCart == "P"
	If EMPTY(SE2->E2_NUMBOR) 
		lRet := .T.
	Else
		SEA->(DbSetOrder(2))
		If SEA->(DbSeek(xFilial("SEA")+cNumBor+alltrim(cCart)))
			if SEA->( FieldPos("EA_ORIGEM") ) > 0
				If SEA->EA_ORIGEM <> "FINA241"
					lRet := .T.
				Endif
			Else 
				lRet := .F.
			Endif			
		Endif
	Endif
Else
	If EMPTY(SE1->E1_NUMBOR) 
		lRet := .T.
	Else
		SEA->(DbSetOrder(2))
		If SEA->(DbSeek(xFilial("SEA")+cNumBor+alltrim(cCart)))
			if SEA->( FieldPos("EA_ORIGEM") ) > 0
				If SEA->EA_ORIGEM <> "FINA061"
					lRet := .T.
				Endif		
			Else 
				lRet := .F.
			Endif	
		Endif
	Endif

Endif
 
Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc}GetOutImp((cCart,nIss,nInss,nIrrf)

@param cCart - Carteira P = Pagar, R = Receber
@return aValImp 
@author Jose.Gavetti
@since  18/09/2015
/*/
Function GetOutImp(cCart,nIss,nInss,nIrrf)
Local aValImp 	:= Array(3)
Local lCalcIssBx	:= IIF(cCart == "P",	IIF(lIsIssBx, IsIssBx("P"),SuperGetMV("MV_MRETISS",.T.,"1") == "2"),.F.)
Local lIRPFBaixa	:= IIF(cCart == "P", SA2->A2_CALCIRF == "2", FIrPjBxCr() )
Local lInssBx		:= IIF(cCart == "P", SuperGetMv("MV_INSBXCP",.F.,"2") == "1",.F.)

If cCart == "P"
	aValImp[1] := IIF(lCalcIssBx,nIss,SE2->E2_ISS)
	aValImp[2] := IIF(lInssBx,nInss,SE2->E2_INSS)
	aValImp[3] := IIF(lIRPFBaixa,nIrrf,SE2->E2_IRRF)
Else
	aValImp[1] := IIF(lCalcIssBx,nIss,SE1->E1_ISS)
	aValImp[2] := IIF(lInssBx,nInss,SE1->E1_INSS)
	aValImp[3] := IIF(lIRPFBaixa,nIrrf,SE1->E1_IRRF)
Endif

Return aValImp
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³FCaInssBxCP³ Autor ³ Andrea V. Santiago   ³ Data ³ 25/03/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Calculo do INSS na Baixa                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ FCaInssBxCP  											      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
/*/
Function FCaInssBxCP(nBaseTit,lIRPFBaixa,lCalcIssBx,lPCCBaixa)	
Local lTCpsINSS 	:=  .T.


								
Local lPJAcum 	:=	SuperGetMv("MV_INSACPJ",.F.,"2") == "1"   // PJ acumula INSS 	
Local nLimInss 	:= 	SuperGetMv("MV_LIMINSS",.F.,0)	 
Local nVlRetin	:=	SuperGetMv("MV_VLRETIN",.F.,0)		
Local lZeraInss	:= .T.	
Local nCalcInss	:=	0
Local nINSSTot		:=	0		  		         
Local nParciais	:= 0
Local nVrImp		:=	0                 
Local nImpRet		:=	0
Local nValor		:=	0
Local	cTipo			:=""
Local nMinINS1 := SuperGetMv("MV_MININSS",.F.,0) 
Local nMinINS2 := SuperGetMv("MV_VLRETIN",.F.,0)		
Local lInsPub :=	SuperGetMv("MV_INSPUB",,.F.) .And. nMinINS1 == 0 .And.;
					nLimInss == 0 .And. nMinINS2 == 0 //Inss Baixa com empresa publica. Neste caso os valores do inss não tem valor minimo ou maximo de retencao. 
Private nTotRIns := 0 
nInsBaseR := 0
	
If !lTCpsINSS // verifica se os campos da cumulatividade de INSS existem na base	
	Return nInss
Endif	

If IsInCallStack("FINA050")
	cTipo		:=	M->E2_TIPO
	nValor	:=	M->E2_VALOR	
Else
	cTipo		:=	SE2->E2_TIPO
	If Subst(SE2->E2_ORIGEM,1,4) == "MATA" .And. lInsPub  //Origem do documento de entrada.
		nValor	:=	SE2->E2_BASEINS
	Else
		nValor	:=	SE2->E2_VALOR	
	Endif			
Endif	
	
If IsInCallStack("FINA340") .Or. IsInCallStack("FINA241") .Or. IsInCallStack("FINA090")
	If Subst(SE2->E2_ORIGEM,1,4) == "MATA" .And. lInsPub //Origem do documento de entrada.
		nBaseTit	:= SE2->E2_BASEINS	
	ElseIf Alltrim(SE2->E2_FATURA) == "NOTFAT"	 .And. !lPCCBaixa//Fatura	e emissao.	
	   nBaseTit	:=	SE2->E2_BASEINS
	Else// NF				
		If nBaseTit < SE2->E2_BASEINS //Somar somente se a base não vier o valor total do titulo.
			If !lPCCBaixa
				nBaseTit	:=	nBaseTit	+ SE2->E2_VRETPIS + SE2->E2_VRETCSL + SE2->E2_VRETCOF
			Endif	
						
			If !lIRPFBaixa
				nBaseTit	:=	nBaseTit	+ SE2->E2_IRRF
			Endif
				
			If !lCalcIssBx
				nBaseTit	:=	nBaseTit	+ SE2->E2_VRETISS	
			Endif
		Endif																
	Endif	
ElseIf !IsInCallStack("FINA241") .And. !IsInCallStack("FINA050") 
	
	nParciais	:= SE2->E2_VALOR-SE2->E2_SALDO	
	
	IF nParciais == 0  //Titulo sem baixa
	
		If Subst(SE2->E2_ORIGEM,1,4) == "MATA"  .And. lInsPub //Origem do documento de entrada.
			
			If nBaseTit == SE2->E2_VALOR //Somente quando baixo total o titulo.
				nBaseTit	:= SE2->E2_BASEINS
			Endif		
			
		ElseIf nBaseTit == SE2->E2_VALOR  //Baixa Total devo somar os impostos.			
			If Alltrim(SE2->E2_FATURA) == "NOTFAT"	 .And. !lPCCBaixa//Fatura	e emissao.	
			   nBaseTit	:=	SE2->E2_BASEINS
			Else// NF
				If !lPCCBaixa
					nBaseTit	:=	nBaseTit	+ SE2->E2_VRETPIS + SE2->E2_VRETCSL + SE2->E2_VRETCOF
				Endif	
					
				If !lIRPFBaixa
					nBaseTit	:=	nBaseTit	+ SE2->E2_IRRF
				Endif
					
				If !lCalcIssBx
					nBaseTit	:=	nBaseTit	+ SE2->E2_VRETISS	
				Endif							  
			Endif									
		Endif		
		
		nVrImp	:=	0
		If lPCCBaixa  
			nVrImp	:=	nVrImp	+ nPis + nCsll + nCofins
		Endif	
						
		If lIRPFBaixa		
			nVrImp	:=	nVrImp	+ nIrrf
		Endif
						
		If lCalcIssBx 
			nVrImp	:=	nVrImp	+ nIss	
		Endif											
			
		If lPCCBaixa 
			If nParciais + nBaseTit + nVrImp == SE2->E2_VALOR //Baixa Total somar os titulos.			
			  nBaseTit	:=	nBaseTit +	nVrImp			  			  
			Endif					
		Else
			If nBaseTit + nVrImp == SE2->E2_VALOR //Baixa Total somar os titulos.
			  nBaseTit	:=	nBaseTit +	nVrImp			  			  
			Endif							
		Endif				
		
	Else//Caso titulo tenha baixa    	                                                               .

		nImpRet	:=	0 //somar os valores dos impostos retidos na baixa gerados em baixas anteriores.
		nVrImp	:=	0 //somar os valores dos impostos gerados na baixa.			
		If lPCCBaixa
			nVrImp	:=	nVrImp	+ nPis + nCsll + nCofins  
			nImpRet	:=	nImpRet	+ SE2->E2_VRETPIS + SE2->E2_VRETCOF + SE2->E2_VRETCSL
		Endif	
					
		If lIRPFBaixa
			nVrImp	:=	nVrImp	+ nIrrf  
			nImpRet	:=	nImpRet	+ SE2->E2_VRETIRF
		Endif
					
		If lCalcIssBx
			nVrImp	:=	nVrImp	+ nIss	
			nImpRet	:= nImpRet	+ SE2->E2_VRETISS
		Endif	     			
		   
		If nBaseTit + nParciais + nVrImp == SE2->E2_VALOR  //Ultima baixa do titulos
			nBaseTit	:= nBaseTit + nVrImp
		Endif
													
		If ((nBaseTit + nParciais) == SE2->E2_VALOR .Or. (nBaseTit == SE2->E2_VALOR)) //Caso seja a ultima baixa somar os valores dos impostos.					
			nVrImp	:=	0 //somar os valores dos impostos gerados na emissao.
						
			If !lPCCBaixa
				nVrImp	:=	 SE2->E2_VRETPIS + SE2->E2_VRETCSL + SE2->E2_VRETCOF				
			Endif	                                                                                                                                       
				
			If !lIRPFBaixa
				nVrImp	:=	nVrImp	+ SE2->E2_IRRF
			Endif
				
			If !lCalcIssBx
				nVrImp	:=	nVrImp	+ SE2->E2_VRETISS	
			Endif				
			
			If nVrImp > 0
			  nBaseTit := nBaseTit + nVrImp 
			Endif						
			
			//Fatura	e emissao Origem do documento de entrada. 
			If (Alltrim(SE2->E2_FATURA) == "NOTFAT" .And. !lPCCBaixa) .Or. Subst(SE2->E2_ORIGEM,1,4) == "MATA" .And. lInsPub 	
	         	nBaseTit	:=	SE2->E2_BASEINS - nParciais
			ElseIf (nBaseTit + nParciais) <= SE2->E2_VALOR 
				If nImpRet > 0 //impostos de baixas anteriores
					nBaseTit	:= nBaseTit	+ nImpRet //+ SE2->E2_VRETINS						
				Endif				
				
				If (nParciais - nImpret) + nBaseTit < SE2->E2_VALOR 
					nBaseTit 	:= nBaseTit + SE2->E2_VRETINS
				Endif							
			Endif				
		Endif	  						
	Endif	
Endif
		
//³ Verifica se Natureza pede calculo do INSS (RECOLHE INSS P/ FORNEC) e se n†o ‚ titulo Provisorio ou Adiantamento ou Abatimento 		  ³
If cTipo $ MVPAGANT+"/"+MVPROVIS+"/"+MVTAXA+"/"+MVINSS+"/"+MVTAXA+"/"+MV_CPNEG+"/"+MVABATIM+"/"+"SES"+"/"+"INA" .or. ;
		(cTipo $ MVPAGANT .and. GetMv("MV_IMPADT") == "S") 
		
		If cTipo == MVPAGANT  //Tipo PA     
			If SED->ED_CALCINS == "S" .And. SA2->A2_RECINSS == "S" 
				If !Empty(SED->ED_BASEINS)
					If nBaseTit == 0
						nBaseIns := NoRound((nValor * (SED->ED_BASEINS/100)),2)
					Else
						nBaseIns := NoRound((nBaseTit * (SED->ED_BASEINS/100)),2)
					Endif															 
				ElseIf nBaseIns == 0
					If nBaseTit == 0
						nBaseIns := nValor
					Else
						nBaseIns := nBaseTit
					Endif
				EndIf	
				
				If SA2->A2_TIPO  == "F" 
					nInss := FCaInsPFBx(nBaseIns,@lZeraInss,@nCalcInss,@nINSSTot) //Inss baixa
				Else					
					nInss := FCaInsPJBx(nBaseIns,@nCalcInss,@nINSSTot) //Inss baixa				
				Endif

				nInsBaseC := nBaseIns
				nInsCalc := nCalcInss
				If nInsBaseC > 0 .And. nInsBaseR == 0
					nInsBaseR := nInsBaseC
				ElseIf nInsBaseR > 0 .And. nInsBaseC > 0 
					nInsBaseR += nInsBaseC
				EndIF
			 	
			   nInss	:= Max(nINSSTot,nInss)
				   	
				If lTCpsINSS // se os campos da cumulatividade de INSS tiverem sido criados
					nVretInss	:= nCalcInss
				EndIf					
				
				If nValor < nInss //-- Valor do titulo nao pode ser menor que o valor do INSS
					nInss  := nValor - 0.01
				EndIf																	 							
			 EndIf
		EndIf   
Else
		If !Empty(SED->ED_BASEINS)
			nBaseIns := NoRound((nBaseTit * (SED->ED_BASEINS/100)),2)
		Else
			nBaseIns := nBaseTit
		EndIf

		If SA2->A2_TIPO == "F"
			nInss := FCaInsPFBx(nBaseIns,@lZeraInss,@nCalcInss,@nINSSTot) //Inss baixa				
		Else					
 			nInss := FCaInsPJBx(nBaseIns,@nCalcInss,@nINSSTot) //Inss baixa								
		Endif
		
		nInsBaseC := nBaseIns
		nInsCalc := nCalcInss
		If nInsBaseC > 0 .And. nInsBaseR == 0
			nInsBaseR := nInsBaseC
		ElseIf nInsBaseR > 0 .And. nInsBaseC > 0 
			nInsBaseR += nInsBaseC
		EndIF
			
	  	nInss		:= Max(nINSSTot,nInss)
		
		If lTCpsINSS // se os campos da cumulatividade de INSS tiverem sido criados
			nVretInss	:= nCalcInss
		EndIf			
			
		If SE2->E2_VALOR < nInss //-- Valor do titulo nao pode ser menor que o valor do INSS
			nInss  := SE2->E2_VALOR - 0.01
		EndIf	 
		
		SE2->(MsUnlock())		
Endif	
			
If SA2->A2_TIPO == "F" .And. nLimInss > 0 .And. nInss > nLimInss //³Verifica se o valor do INSS ultrapassou o valor limite.³	
	nInss := Max(0,(nLimInss - nVretInss))
Endif	
	
If ( nInss+nTotRIns < nVlRetin ) .And. lZeraInss .And. !(FunName() $ "FINA340")
	nInss		:= 0
	nOldInss  	:= 0		
	nVretInss	:= Iif(!lPJAcum .And. SA2->A2_TIPO == "J",0,nVretInss)
EndIf
	
If SA2->A2_TIPO == "J" 
	If !lPJAcum // Não acumula 
		cPretIns	:=	" "
		If nInss > nVlRetin //Inss maior que valor minimo gera titulo do imposto INSS.
			nVretInss	:= nInss				
		Endif	
	Else// Acumula
		If nInss+nTotRIns > nVlRetin 
			cPretIns	:= " "		
		Else
			cPretIns	:= "1"
		Endif
	Endif				
Endif
	
If SA2->A2_TIPO == "F"
	If nVlRetin > 0  //Caso o parâmetro MV_VLRETIN esteja preenchido.
		If nInss > nVlRetin //Valor Inss maior que valor minimo de retencao.
			cPretIns	:= " "
		ElseIf nInss < nVlRetin //Valor Inss menor que valor minimo de retencao.
			cPretIns	:= "1"
			If (nInss == 0 .And. nVretInss == 0) .Or. !lZeraInss  
				cPretIns	:= " "
			Endif					
		Endif
	Else
		cPretIns	:= " "	
	Endif		
Endif	
	
Return nInss
	
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³FCaInsPJBx³ Autor ³ Andrea Verissimo Santiago³ Data ³ 04/04/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Calcula o INSS de Pessoa Juridica para INSS retido na    ³±±
±±³          ³ baixa.                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ FInsPJBx() 											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
/*/
Function FCaInsPJBx(nBaseIns,nCalcInss,nINSSTot)
Local nInssAcum 	:= 0
Local lRoundIns	:= GetNewPar("MV_RNDINS",.F.)
Local nVlMinINSS 	:= SuperGetMv("MV_VLRETIN",.F.,0) 
Local lAcmPJ 	 	:= SuperGetMv("MV_INSACPJ",.T.,"2") == "1"  //1 = Acumula    2= Não acumula
Local nValInss		:= 0	//valor inss calculado com base do parametro.

// verifica se os campos da cumulatividade de INSS existem na base
Local lTCpsINSS 	:= .T.
Local nInsRest 	:= 0
Local lFinVldIns  := Existblock("FinVldIns")
Local nVretTit	:=	0
Local dDtIni 		:= FirstDay(dDatabase)         
Local dDtFim		:= LastDay(dDatabase)
Local nX			:=	0
Local aBaixa	:=	{}
Local lValida		:=	nVlMinINSS = 0 .And. SuperGetMv("MV_INSPUB",,.F.) // Empresas publicas que não controlam os valores de INSS retidos.
Private aBaixaSE5	:=	 {}	

If lRoundIns
	nValInss := Round((nBaseIns * (SED->ED_PERCINS/100)),2)
Else
	nValInss := NoRound((nBaseIns * (SED->ED_PERCINS/100)),2)
EndIf       
/*
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Orientação do artigo 120 da IN 971/2009                                              ³
//³                                                                                     ³
//³Fica dispensada a retenção quando o valor correspondente a 11% do valor dos serviços ³
//³prestados for inferior ao limite mínimo estabelecido para recolhimento.              ³
//³                                                                                     ³
//³Este tratamento deve considerar individualmente cada documento.                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/

If !(IsInCallStack("FINA340")) .And. !lValida
	nCalcInss := nValInss //valor do INSS para ESSE título.
	nVretTit	:=	0
	nTotRIns  := 0
	
	If nVlMinINSS > 0 .And. lTCpsINSS //.And. lOk	
		If lAcmPJ //PJ com cumulatividade
			If IsInCallStack("FINA050")
				nINSSAcum := InssCaPJBx(SA2->A2_COD,SA2->A2_LOJA,SA2->A2_NREDUZ,M->E2_EMISSAO,M->E2_VENCREA,@nInsRest)
			Else	
				nINSSAcum := InssCaPJBx(SA2->A2_COD,SA2->A2_LOJA,SA2->A2_NREDUZ,SE2->E2_EMISSAO,SE2->E2_VENCREA,@nInsRest)
			Endif	
		Else// PJ sem cumulatividade
			aBaixaSE5:= {} //Procura pelas baixas deste titulo.
			
			If IsInCallStack("FINA050")
				aBaixa	:= Sel080Baixa("VL /BA /CP /",M->E2_PREFIXO,M->E2_NUM,M->E2_PARCELA,M->E2_TIPO,0,0,M->E2_FORNECE,M->E2_LOJA,.F.,.F.,.F.,0,.F.,.T.)			
			Else
				aBaixa	:= Sel080Baixa("VL /BA /CP /",SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,SE2->E2_TIPO,0,0,SE2->E2_FORNECE,SE2->E2_LOJA,.F.,.F.,.F.,0,.F.,.T.)		
			Endif		
			
			If Len(aBaixaSE5) >= 1 .And.  Len(aBaixaSE5[1]) > 23 		
				For nX:=1 To Len(aBaixaSE5)			             
					If Dtos(aBaixaSE5[nX][7]) >= Dtos(dDtIni) .And. Dtos(aBaixaSE5[nX][7]) <= Dtos(dDtFim) //E5_DATA
						If Empty(aBaixaSE5[nX][28]) .And. aBaixaSE5[nX][27] <= nVlMinINSS //Pretins						
							If lRoundIns
								nVretTit := Round((aBaixaSE5[nX][8] * (SED->ED_PERCINS/100)),2)
							Else
								nVretTit := NoRound((aBaixaSE5[nX][8] * (SED->ED_PERCINS/100)),2)
							EndIf      						
						Endif										
					Endif	
				Next
			Endif		
			nValInss	:=	nValInss	+ nVretTit
		EndIf
		
		nINSSTot := nINSSAcum+nValInss+Iif(nInsRest > 0 .And. nInsRest <= nVlMinINSS,nInsRest,0)
		If nINSSTot+IIF(lAcmPJ,nTotRIns,0) < nVlMinINSS .AND. (IIF(lFinVldIns, Execblock("FinVldIns",.F.,.F., {} ), .T. ))
			nValInss := 0
			nINSSTot := 0
			If !lAcmPJ
				nCalcInss := 0	
			EndIf 
		EndIf			
	EndIf
Endif	                                              
Return nValInss


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³FCaInsPFBx³ Autor ³Andrea Verissimo Santiago³ Data ³ 22/04/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Calcula o INSS de Pessoa Fisica respeitando os limites de  ³±±
±±³          ³ retencao quando a retenção está na baixa.                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ FCaInsPFBx() 									                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function FCaInsPFBx(nBaseIns,lZeraInss,nCalcInss,nINSSTot)
					
Local nLimInss 	:= GetMv("MV_LIMINSS",.F.,0)
Local nInssAcum 	:= 0
Local nInssCalc 	:= 0
Local nValMaxIns 	:= 0
Local lRoundIns	:= GetNewPar("MV_RNDINS",.F.)

// Esse parametro deve estar preenchido com o valor mínimo para recolhimento de INSS
// o conteúdo padrão "0" (zero) foi utilizado para manter o legado.
Local nVlMinINSS := SuperGetMv("MV_MININSS",.F.,0) 
// Verifica se os campos da cumulatividade de INSS existem na base
Local lTCpsINSS := .T.
Local nValInss	:=	0
Local nInsRest 	:= 0
Local lOk			:= .F.
Local nMinINSS2 := SuperGetMv("MV_VLRETIN",.F.,0)
// Empresas publicas que não controlam os valores de INSS retidos.
Local lValida		:=	( nLimInss = 0 .And. nVlMinINSS = 0 .And. nMinINSS2 = 0 ) .And. SuperGetMv("MV_INSPUB",,.F.)  	

If lRoundIns
	nValInss := Round((nBaseIns * (SED->ED_PERCINS/100)),2)
Else
	nValInss := NoRound((nBaseIns * (SED->ED_PERCINS/100)),2)
EndIf       
nCalcInss := nValInss //valor do INSS para ESSE título.

If !lValida //Controle de valores de INSS com parametros MV_LIMINSS e MV_MININSS preenchidos.
	If IsInCallStack("FINA340")
		If nValInss > nLimInss
			nValInss	:=	nLimInss
		Endif	
	Else
		//Retornar o saldo de INSS acumulado do fornecedor, do mes de emissao ou vencimento do titulo originador
		If IsInCallStack("FINA050")
			nInssAcum := InssAcmBx(SA2->A2_COD,SA2->A2_LOJA,SA2->A2_NREDUZ,M->E2_EMISSAO,M->E2_VENCREA)
		Else
			nInssAcum := InssAcmBx(SA2->A2_COD,SA2->A2_LOJA,SA2->A2_NREDUZ,SE2->E2_EMISSAO,SE2->E2_VENCREA)
		Endif
			
		nValMaxIns := (nLimInss - nInssAcum)	//Saldo do que pode ser retido no mes			
			
		If IsInCallStack("FINA050") //Retornar todo o saldo retido de INSS do fornecedor
			nINSSCalc := InssCaPFBx(SA2->A2_COD,SA2->A2_LOJA,SA2->A2_NREDUZ,M->E2_EMISSAO,M->E2_VENCREA,,@nInsRest)
		Else
			nINSSCalc := InssCaPFBx(SA2->A2_COD,SA2->A2_LOJA,SA2->A2_NREDUZ,SE2->E2_EMISSAO,SE2->E2_VENCREA,,@nInsRest)
		Endif
		
		nINSSTot := (nInssCalc + nValINSS) + Iif(nInsRest > 0,nInsRest,0)
		lOk :=	!(SE2->E2_TIPO == MVPAGANT)
			
		//Se o valor devido de INSS do título for menor que o valor mínimo. Ele será zerado.
		If nVlMinINSS > 0 .And. lTCpsINSS .And. lOk                                                                   
			If nINSSTot+nInssAcum < nVlMinINSS
				nValINSS := 0
				nINSSTot := 0
				If GetMv("MV_LIMINSS",.F.,0)<>0 .and. nValMaxIns == 0    
					nCalcInss := 0 
				EndIf
			EndIf
		EndIf
			                                              
		If nLimInss > 0 .and. nValINSS <> 0 .and. nINSSTot <> 0
			//Retornar o saldo de INSS acumulado do fornecedor, do mes de emissao ou vencimento do titulo originador
			If nValMaxIns <= 0
				nValInss := 0
				nINSSTot := 0 
				nCalcInss := 0
			ElseIf nValMaxIns < nVlMinINSS
				//Se o valor retido (retencao por nao atingir o minimo de retencao e/ou por haver ultrapassado o maximo) for um saldo, 
				//verificar se o seu valor nao eh igual ou maior ao do saldo calculado, para evitar duplicidade de retencao de INSS
				If nINSSCalc < nVlMinINSS  
					If nINSSCalc >= nValMaxIns
						nCalcInss := 0
					Else
						nCalcInss := nValMaxIns - nINSSCalc
					Endif
				Else
					nCalcInss := nValMaxIns
				Endif
				nValInss := 0
				nINSSTot := 0		
			Else                                                                                
				//Atribuir ao INSS calculado do titulo, as retencoes pendentes
				nValInss += nINSSCalc
				If nValMaxIns < nValInss
					nValInss  := nCalcInss :=  nValMaxIns
				EndIf
				If nValMaxIns < nINSSTot
					nINSSTot :=  IIf(nValMaxIns > nValInss, nValInss, nValMaxIns)
				EndIf
			Endif
		Endif          
		
		If nValMaxIns <= nLimInss .And. nInssAcum > nVlMinINSS //Apos gerar o INSS pela primeira mesmo com valor minimo calculado deve ser gerado.  
			lZeraInss	:=	.F.
		Endif
	Endif		
Endif
	
Return nValInss

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³InssCaPFBx³ Autor ³ Andrea Verissimo Santiago³ Data ³ 23/04/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica o valor CALCULADO de inss de um fornecedor num    ³±±
±±³          ³ determinado periodo.                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ InssCaPFBx  											      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function InssCaPFBx(cFornece,cLoja,cNomeFor,dEmissao,dVencRea,nInsRest)
Local nValor 		:= 0
Local aArea 		:= GetArea() 
Local aAreaSA2	:= {}
Local lVencto 	:= SuperGetMv("MV_ACMINSS",.T.,"1") == "2"  //1 = Emissao    2= Vencimento Real
Local lTodasFil	:= ExistBlock("F50TFINS")
Local aFilINSS 	:= {}
Local nX			:=	0
Local nVrBord		:=	0
Local cQuery		:=	""	
Local dDataIni := CTOD("//")
Local dDataFim := CTOD("//")
Local cTpAcm  := SuperGetMv("MV_INSTPAC", .F., "1" ) //Default 1
Default aRecnoINSS 	:= {}
Default aBordINSS 	:= {}
Default nInsRest 		:= 0

//Verifico todas as filiais apenas quando SA2 compartilhado
If lTodasFil
	aFilINSS := ExecBlock( "F50TFINS", .F., .F. ) 
Else
	aFilINSS := { xFilial("SE5") }
Endif
        
If Empty(cFornece) .or. Empty(cLoja) .or. Empty(dEmissao) .or. Empty(cNomeFor)
	Return 0
Endif

//Valida se o fornecedor calcula acumulado - PF
dbSelectArea("SA2")
aAreaSA2 := SA2->(GetArea())
SA2->(dbSetOrder(1))
If SA2->(dbSeek(xFilial("SA2")+cFornece+cLoja)) 
	cTpForn := SA2->A2_TIPO
Endif 
SA2->(RestArea(aAreaSA2))
	
#IFDEF TOP		
		cQuery := "SELECT SUM(E5_VRETINS) NVALINSS, SUM(E5_VALOR) NBASINSS FROM " + RetSQLname("SE5") + " SE5 "
		cQuery += " WHERE "                     	
		cQuery += "( " 
		
		For nX:= 1 to Len(aFilINSS)
			cQuery += "SE5.E5_FILIAL = '"+ aFilINSS[nX] + "' OR "
		Next nX                 
		
		cQuery := Left( cQuery, Len( cQuery ) - 4 ) 	
		cQuery += ") AND " 		
			
		cQuery += "SE5.E5_CLIFOR = '"+ cFornece +"' AND "
		cQuery += "SE5.E5_LOJA = '"+ cLoja +"' AND "
		cQuery += "SE5.E5_VRETINS > 0 AND "
		cQuery += "SE5.E5_PRETINS = '1' AND "	//E5_PRETINS = '1' -> Pendente de retenção.
		cQuery += "SE5.E5_SITUACA <> 'C' AND "			
			
		If cTpAcm == "2"
			dDataIni :=  CTOD("01/01/"+STR(YEAR(dEmissao)))
			dDataFim :=  CTOD("31/12/"+STR(YEAR(dEmissao)))
			cQuery += "SE5.E5_DATA  BETWEEN '" + Dtos(FirstDay(dDataIni-1825)) + "' AND '" + Dtos(dDataFim)+ "' AND "
		Else
			If lVencto
				cQuery += "SE5.E5_VENCTO  BETWEEN '" + Dtos(FirstDay(dVencRea)) + "' AND '" + Dtos(LastDay(dVencRea))+ "' AND "
			Else
				cQuery += "SE5.E5_DATA  BETWEEN '" + Dtos(FirstDay(dEmissao)) + "' AND '" + Dtos(LastDay(dEmissao))+ "' AND "
			Endif 
		EndIf
		
		cQuery += "D_E_L_E_T_ <> '*' "
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "TRBCALC", .F., .T.)
		TcSetField("TRBCALC","NVALINSS"  ,"N", 17,2)
		TcSetField("TRBCALC","NBASINSS"  ,"N", 17,2)
		nValor := nValInss
		nInsBaseR := TRBCALC->NBASINSS
		dbCloseArea()	
		    
		If nValor > 0 
			
			cQuery := "SELECT R_E_C_N_O_ RECNO FROM " + RetSQLname("SE5") + " SE5 "							
			cQuery += " WHERE "
			cQuery += "( " 
			
			For nX:= 1 to Len(aFilINSS)
				cQuery += "SE5.E5_FILIAL = '"+ aFilINSS[nX] + "' OR "
			Next nX                 
			
			cQuery := Left( cQuery, Len( cQuery ) - 4 ) 	
			cQuery += ") AND " 		
			cQuery += "SE5.E5_CLIFOR = '"+ cFornece +"' AND "
			cQuery += "SE5.E5_LOJA = '"+ cLoja +"' AND "
			cQuery += "SE5.E5_VRETINS > 0 AND "			
			cQuery += "SE5.E5_PRETINS = '1' AND "	//E5_PRETINS = '1' -> Pendente de retenção.
			cQuery 	+= "SE5.E5_SITUACA <> 'C' AND "			
			If cTpAcm == "2"
				dDataIni :=  CTOD("01/01/"+STR(YEAR(dEmissao)))
				dDataFim :=  CTOD("31/12/"+STR(YEAR(dEmissao)))
				cQuery += "SE5.E5_DATA  BETWEEN '" + Dtos(FirstDay(dDataIni-1825)) + "' AND '" + Dtos(dDataFim)+ "' AND "
			Else
				If lVencto
					cQuery += "SE5.E5_VENCTO  BETWEEN '" + Dtos(FirstDay(dVencRea)) + "' AND '" + Dtos(LastDay(dVencRea))+ "' AND "
				Else
					cQuery += "SE5.E5_DATA  BETWEEN '" + Dtos(FirstDay(dEmissao)) + "' AND '" + Dtos(LastDay(dEmissao))+ "' AND "
				Endif 
			EndIf
			
			cQuery += "D_E_L_E_T_ <> '*' "
			cQuery := ChangeQuery(cQuery)
			dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "TRBCALC", .F., .T.)
			While !TRBCALC->(EOF())
				Aadd(aRecnoINSS,TRBCALC->RECNO)				
				TRBCALC->(DbSkip())
			EndDo
			dbCloseArea()		
		EndIf
			
		//Verifico os valores retidos e que não foram calculados
		cQuery := "SELECT SUM(E2_INSS) NVLINSCAL, SUM(E5_VRETINS) NVLINSRET " 
		
		cQuery	+= "FROM "
		cQuery += RetSqlName("SE5") + " SE5 , "
		cQuery += RetSqlName("SE2") + " SE2 "										
				
		cQuery += " WHERE "                    			
		cQuery += "SE5.E5_FILIAL = '"	+ xFilial("SE5") +	"' AND "
		cQuery += "SE5.E5_CLIFOR = '"	+	cFornece		+	"' AND "								
		cQuery += "SE5.E5_LOJA='"		+	cLoja			+	"' AND "		
		
		cQuery	+= "SE5.E5_SITUACA <> 'C' AND "				
		cQuery += "SE5.E5_PREFIXO = SE2.E2_PREFIXO AND " 
		cQuery += "SE5.E5_NUMERO = SE2.E2_NUM AND " 
		cQuery += "SE5.E5_PARCELA = SE2.E2_PARCELA AND " 
		cQuery += "SE5.E5_TIPO = SE2.E2_TIPO AND " 					
		cQuery	+= "SE5.E5_CLIFOR = SE2.E2_FORNECE AND "
		cQuery	+= "SE5.E5_LOJA = SE2.E2_LOJA AND "			
		
		cQuery += "SE5.E5_VRETINS > 0 AND "
		cQuery += "(SE5.E5_PRETINS = '2' OR SE5.E5_PRETINS ='' OR SE5.E5_PRETINS ='4') AND "				
			
		cTipoTit	:=	""
		cTipoTit	:=	MVABATIM + "|" + MV_CRNEG + "|" + MVPROVIS 
		cQuery 	+= "SE5.E5_TIPO NOT IN " + FormatIn(cTipoTit,If("|"$cTipoTit,"|",","))  + " AND "			
		cQuery 	+= "SE5.E5_RECPAG = 'P' AND "		
		cQuery 	+= "SE5.E5_MOTBX NOT IN ('FAT','LIQ','EEC','STP') AND "		
		cQuery 	+= "SE5.E5_SITUACA <> 'C' AND "			
		
		If cTpAcm == "2"
			dDataIni :=  CTOD("01/01/"+STR(YEAR(dEmissao)))
			dDataFim :=  CTOD("31/12/"+STR(YEAR(dEmissao)))
			cQuery += "SE5.E5_DATA  BETWEEN '" + Dtos(FirstDay(dDataIni-1825)) + "' AND '" + Dtos(dDataFim)+ "' AND "
		Else
			If lVencto
				cQuery += "SE5.E5_VENCTO  BETWEEN '" + Dtos(FirstDay(dVencRea)) + "' AND '" + Dtos(LastDay(dVencRea))+ "' AND "
			Else
				cQuery += "SE5.E5_DATA  BETWEEN '" + Dtos(FirstDay(dEmissao)) + "' AND '" + Dtos(LastDay(dEmissao))+ "' AND "
			Endif 
		EndIf
		
		cQuery += "SE5.D_E_L_E_T_ <> '*' "
		
		cQuery += "AND NOT EXISTS ( "
		cQuery += "SELECT A.E5_NUMERO "
		cQuery += "FROM "+RetSqlName("SE5")+" A "
		cQuery += "WHERE A.E5_FILIAL='"+xFilial("SE5")+"' AND "
		cQuery +=		"A.E5_PREFIXO= SE5.E5_PREFIXO AND "
		cQuery +=		"A.E5_NUMERO= SE5.E5_NUMERO AND "
		cQuery +=		"A.E5_PARCELA= SE5.E5_PARCELA AND "
		cQuery +=		"A.E5_TIPO= SE5.E5_TIPO AND "
		cQuery +=		"A.E5_CLIFOR= SE5.E5_CLIFOR AND "
		cQuery +=		"A.E5_LOJA= SE5.E5_LOJA AND "
		cQuery +=		"A.E5_SEQ= SE5.E5_SEQ AND "
		cQuery +=		"A.E5_TIPODOC='ES' AND "
		cQuery +=		"A.E5_RECPAG<>'P' AND "
		cQuery +=		"A.D_E_L_E_T_<>'*')"
	
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "TRBCALC2", .F., .T.)
		nInsRest  := TRBCALC2->NVLINSCAL - TRBCALC2->NVLINSRET
		dbCloseArea()								
      
		//Titulos que possuem borderos.
		cQuery := "SELECT SUM(E2_VRETINS) NINSBORD FROM " + RetSQLname("SE2") + " A "
		cQuery += " WHERE "                     	
		cQuery += "( " 
			
		For nX:= 1 to Len(aFilINSS)
			cQuery += "A.E2_FILIAL = '"+ aFilINSS[nX] + "' OR "
		Next nX                 
			
		cQuery := Left( cQuery, Len( cQuery ) - 4 ) 	
		cQuery += ") AND " 		
		
		cQuery += "A.E2_FORNECE = '"	+	cFornece	+	"' AND "								
		cQuery += "A.E2_LOJA='"		+	cLoja		+ 	"' AND "
			
		cTipoTit	:=	""
		cTipoTit	:=	MVABATIM + "|" + MV_CRNEG + "|" + MVPROVIS 
		cQuery 	+= "A.E2_TIPO NOT IN " + FormatIn(cTipoTit,If("|"$cTipoTit,"|",","))  + " AND "			
		
		cQuery += "A.E2_NUMBOR <> ' ' AND " 	//Titulos que possuam bordero.
		
		cQuery += "A.E2_FATURA = ' ' AND " 	//Titulos que nao possuam fatura.
		
		cQuery += "A.E2_PRETINS = '1' AND "		//Titulo pendente de retencao.
		cQuery += "A.E2_VRETINS > 0 AND " 	
			
		If cTpAcm == "2"
			dDataIni :=  CTOD("01/01/"+STR(YEAR(dEmissao)))
			dDataFim :=  CTOD("31/12/"+STR(YEAR(dEmissao)))
			cQuery += "A.E2_EMISSAO  BETWEEN '" + Dtos(FirstDay(dDataIni-1825)) + "' AND '" + Dtos(dDataFim)+ "' AND "
		Else
			If lVencto
				cQuery += "A.E2_VENCTO  BETWEEN '" + Dtos(FirstDay(dVencRea)) + "' AND '" + Dtos(LastDay(dVencRea))+ "' AND "
			Else
				cQuery += "A.E2_EMISSAO BETWEEN '" + Dtos(FirstDay(dEmissao)) + "' AND '" + Dtos(LastDay(dEmissao))+ "' AND "
			Endif 
		EndIf			
			
		cQuery += "D_E_L_E_T_=' '"                                               		
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "TRBCALCB", .F., .T.)
		TcSetField("TRBCALCB","NINSBORD"  ,"N", 17,2)
		nVrBord	:=	NINSBORD		
		nValor		:= nValor + NINSBORD		
		dbCloseArea()								
		
		If nVrBord > 0 			
			cQuery := "SELECT R_E_C_N_O_ RECNO FROM " + RetSQLname("SE2")  + " SE2 "
			cQuery += " WHERE "
			cQuery += "( " 
				
			For nX:= 1 to Len(aFilINSS)
				cQuery += "SE2.E2_FILIAL = '"+ aFilINSS[nX] + "' OR "
			Next nX                 
				
			cQuery := Left( cQuery, Len( cQuery ) - 4 ) 	
			cQuery += ") AND "				
				
			cQuery += "SE2.E2_FORNECE = '"+ cFornece +"' AND "
			cQuery += "SE2.E2_LOJA = '"+ cLoja +"' AND "
				
			cQuery += "SE2.E2_PRETINS = '1' AND "	// Pendentes de retencao com bordero.
			cQuery += "SE2.E2_NUMBOR <> ' ' AND " 	//Titulos que possuam bordero.
			cQuery += "SE2.E2_VRETINS > 0 AND " 	
			cQuery += "SE2.E2_FATURA = ' ' AND " 	//Titulos que nao possuam fatura.		           
			
			If cTpAcm == "2"
				dDataIni :=  CTOD("01/01/"+STR(YEAR(dEmissao)))
				dDataFim :=  CTOD("31/12/"+STR(YEAR(dEmissao)))
				cQuery += "SE2.E2_EMISSAO  BETWEEN '" + Dtos(FirstDay(dDataIni-1825)) + "' AND '" + Dtos(dDataFim)+ "' AND "
			Else
				If lVencto
					cQuery += "SE2.E2_VENCTO  BETWEEN '" + Dtos(FirstDay(dVencRea)) + "' AND '" + Dtos(LastDay(dVencRea))+ "' AND "
				Else
					cQuery += "SE2.E2_EMISSAO BETWEEN '" + Dtos(FirstDay(dEmissao)) + "' AND '" + Dtos(LastDay(dEmissao))+ "' AND "
				Endif 
			EndIf			
					
			cQuery += "D_E_L_E_T_=' '"                                               		
			
			cQuery := ChangeQuery(cQuery)
			dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "TRBBORD", .F., .T.)		
				
			While !TRBBORD->(EOF())
				aaDD(aBordINSS,TRBBORD->RECNO)
				TRBBORD->(DbSkip())
			EndDo							
		
			dbCloseArea()		
		EndIf							
	            
		//Query para selecionar titulos da tabela SE2 que estao retidos em outros titulos.
		//Nesse caso somente para a conta Valor do Inss e Valor retido bater.*/
		cQuery := "SELECT SUM(E2_VRETINS) NBORDRET FROM " + RetSQLname("SE2") + " A "
		cQuery += " WHERE "                     	
		cQuery += "( " 
			
		For nX:= 1 to Len(aFilINSS)
			cQuery += "A.E2_FILIAL = '"+ aFilINSS[nX] + "' OR "
		Next nX                 
			
		cQuery := Left( cQuery, Len( cQuery ) - 4 ) 	
		cQuery += ") AND " 		
		
		cQuery += "A.E2_FORNECE = '"	+	cFornece	+	"' AND "								
		cQuery += "A.E2_LOJA='"		+	cLoja		+ 	"' AND "
			
		cTipoTit	:=	""
		cTipoTit	:=	MVABATIM + "|" + MV_CRNEG + "|" + MVPROVIS 
		cQuery 	+= "A.E2_TIPO NOT IN " + FormatIn(cTipoTit,If("|"$cTipoTit,"|",","))  + " AND "			
		
		cQuery += "A.E2_NUMBOR <> ' ' AND " 	//Titulos que possuam bordero.
		cQuery += "A.E2_PRETINS = '2' AND "		//Titulo pendente de retencao.
		cQuery += "A.E2_FATURA = ' ' AND " 	//Titulos que nao possuam fatura.
			
		If cTpAcm == "2"
			dDataIni :=  CTOD("01/01/"+STR(YEAR(dEmissao)))
			dDataFim :=  CTOD("31/12/"+STR(YEAR(dEmissao)))
			cQuery += "A.E2_EMISSAO  BETWEEN '" + Dtos(FirstDay(dDataIni-1825)) + "' AND '" + Dtos(dDataFim)+ "' AND "
		Else
			If lVencto
				cQuery += "A.E2_VENCTO  BETWEEN '" + Dtos(FirstDay(dVencRea)) + "' AND '" + Dtos(LastDay(dVencRea))+ "' AND "
			Else
				cQuery += "A.E2_EMISSAO BETWEEN '" + Dtos(FirstDay(dEmissao)) + "' AND '" + Dtos(LastDay(dEmissao))+ "' AND "
			Endif 
		EndIf			
			
		cQuery += "D_E_L_E_T_=' '"                                               		
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "TRBCALCD", .F., .T.)
		TcSetField("TRBCALCD","NBORDRET"  ,"N", 17,2) //Borderos retidos em outro.
		nInsRest	:=	nInsRest - NBORDRET		
		dbCloseArea()							                                          
	
#ENDIF
RestArea(aArea)
Return (nValor)


/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³InssCaPJBx ³ Autor ³ Andrea V. Santiago   ³ Data ³ 24/03/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica o valor CALCULADO de inss de um fornecedor num    ³±±
±±³          ³ determinado periodo que retenha o imposto na baixa.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ InssCaPJBx  											      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ FINA050													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function InssCaPJBx(cFornece,cLoja,cNomeFor,dEmissao,dVencRea,nInsRest)
Local nValor 		:= 0
Local aArea 		:= GetArea() 
Local aAreaSA2		:= {}
Local lVencto 		:= SuperGetMv("MV_ACMINSS",.T.,"1") == "2"  //1 = Emissao    2= Vencimento Real
Local lTodasFil	:= ExistBlock("F50TFINS")
Local aFilINSS 	:= {}
Local nX				:=	0
Local nVrBord		:=	0
Local cTipoTit		:= ""
Local cTpAcm  := SuperGetMv("MV_INSTPAC", .F., "1" )  //Default 1
Local dDataIni := CTOD("//")
Local dDataFim := CTOD("//")
                                                                 
#IFNDEF TOP
	Local nLastDay := 0
	Local dDtSeek := CTOD("//")
	Local nX := 0
	Local dDataAcm   := dEmissao
	Local cChaveTit  := Iif(IsInCallStack("A103ATUSE2"), SE2->(E2_PREFIXO+E2_NUM), M->(E2_PREFIXO+E2_NUM)) //A função A103GRAVA é a ÚNICA função no MATA103 que chama a VerInssCalc 
	Local nValRetIns := 0
	Local nValInss   := 0 
	Local cDataValid := ""
#ENDIF
                
Default aRecnoINSS := {}
Default aBordINSS := {}
Default nInsRest := 0

//Verifico todas as filiais apenas quando SA2 compartilhado
If lTodasFil
	aFilINSS := ExecBlock( "F50TFINS", .F., .F. ) 
Else
	aFilINSS := { xFilial("SE5") }
Endif
        
If Empty(cFornece) .or. Empty(cLoja) .or. Empty(dEmissao) .or. Empty(cNomeFor)
	Return 0
Endif

//Valida se o fornecedor calcula acumulado - PF
dbSelectArea("SA2")
aAreaSA2 := SA2->(GetArea())
SA2->(dbSetOrder(1))
If SA2->(dbSeek(xFilial("SA2")+cFornece+cLoja)) 
	cTpForn := SA2->A2_TIPO
Endif 
SA2->(RestArea(aAreaSA2))

#IFDEF TOP		//Retidos e não atingiu o mínimo
	cQuery := "SELECT SUM(E5_VRETINS) NVALINSS, SUM(E5_VALOR) NBASINSS FROM " + RetSQLname("SE5") + " B "
	cQuery += " WHERE "                     	
	cQuery += "( " 
		
	// Filiais
	For nX:= 1 to Len(aFilINSS)
		cQuery += "E5_FILIAL = '"+ aFilINSS[nX] + "' OR "
	Next nX                 
		
	cQuery := Left( cQuery, Len( cQuery ) - 4 ) 	
	cQuery += ") AND " 		
	
	//Fornecedor
	cQuery += "E5_CLIFOR = '"	+	cFornece	+"' AND "								
	cQuery += "E5_LOJA='"		+	cLoja		+ "' AND "
		
	cTipoTit	:=	""
	cTipoTit	:=	MVABATIM + "|" + MV_CRNEG + "|" + MVPROVIS 
	cQuery 	+= "E5_TIPO NOT IN " + FormatIn(cTipoTit,If("|"$cTipoTit,"|",","))  + " AND "			
	cQuery 	+= "E5_RECPAG = 'P' AND "		
	cQuery 	+= "E5_MOTBX NOT IN ('FAT','LIQ','EEC','STP') AND "		
	cQuery 	+= "E5_SITUACA <> 'C' AND "		
		
	cQuery += "E5_VRETINS > 0 AND "
	cQuery += "E5_PRETINS = '1' AND "	//Pendente de retenção.			
		
	If cTpAcm == "2"
		dDataIni :=  CTOD("01/01/"+STR(YEAR(dEmissao)))
		dDataFim :=  CTOD("31/12/"+STR(YEAR(dEmissao)))
		cQuery += "E5_DATA BETWEEN '" + Dtos(FirstDay(dDataIni-1825)) + "' AND '" + Dtos(dDataFim)+ "' AND "
	Else 
		If lVencto
			cQuery += "E5_VENCTO  BETWEEN '" + Dtos(FirstDay(dVencRea)) + "' AND '" + Dtos(LastDay(dVencRea))+ "' AND "
		Else
			cQuery += "E5_DATA BETWEEN '" + Dtos(FirstDay(dEmissao)) + "' AND '" + Dtos(LastDay(dEmissao))+ "' AND "
		Endif
	EndIf
		
	cQuery += "D_E_L_E_T_=' '"                                             
	cQuery += "AND NOT EXISTS ( "
	cQuery += "SELECT A.E5_NUMERO "
	cQuery += "FROM "+RetSqlName("SE5")+" A "
	cQuery += "WHERE A.E5_FILIAL='"+xFilial("SE5")+ "' AND "
	cQuery +=		"A.E5_PREFIXO=B.E5_PREFIXO AND "
	cQuery +=		"A.E5_NUMERO=B.E5_NUMERO AND "
	cQuery +=		"A.E5_PARCELA=B.E5_PARCELA AND "
	cQuery +=		"A.E5_TIPO=B.E5_TIPO AND "
	cQuery +=		"A.E5_CLIFOR=B.E5_CLIFOR AND "
	cQuery +=		"A.E5_LOJA=B.E5_LOJA AND "
	cQuery +=		"A.E5_SEQ=B.E5_SEQ AND "
	cQuery +=		"A.E5_TIPODOC='ES' AND "
	cQuery +=		"A.E5_RECPAG<>'P' AND "
	cQuery +=		"A.D_E_L_E_T_<>'*')"
		
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "TRBCALC", .F., .T.)
	TcSetField("TRBCALC","NVALINSS"  ,"N", 17,2)
	TcSetField("TRBCALC","NBASINSS"  ,"N", 17,2)
	nValor := nValInss		
	nInsBaseR := TRBCALC->NBASINSS
	dbCloseArea()								

	If nValor > 0 		
		cQuery := "SELECT R_E_C_N_O_ RECNO FROM " + RetSQLname("SE5")  + " SE5 "
		cQuery += " WHERE "
		cQuery += "( " 
			
		For nX:= 1 to Len(aFilINSS)
			cQuery += "E5_FILIAL = '"+ aFilINSS[nX] + "' OR "
		Next nX                 
			
		cQuery := Left( cQuery, Len( cQuery ) - 4 ) 	
		cQuery += ") AND "				
			
		cQuery += "E5_CLIFOR = '"+ cFornece +"' AND "
		cQuery += "E5_LOJA = '"+ cLoja +"' AND "
			
		cQuery += "E5_VRETINS > 0 AND "					
		cQuery += "E5_PRETINS = '1' AND "	//Pendente de retenção.				   
			
		If cTpAcm == "2"
			dDataIni :=  CTOD("01/01/"+STR(YEAR(dEmissao)))
			dDataFim :=  CTOD("31/12/"+STR(YEAR(dEmissao)))
			cQuery += "E5_DATA BETWEEN '" + Dtos(FirstDay(dDataIni-1825)) + "' AND '" + Dtos(dDataFim)+ "' AND "
		Else 
			If lVencto
				cQuery += "E5_VENCTO  BETWEEN '" + Dtos(FirstDay(dVencRea)) + "' AND '" + Dtos(LastDay(dVencRea))+ "' AND "
			Else
				cQuery += "E5_DATA BETWEEN '" + Dtos(FirstDay(dEmissao)) + "' AND '" + Dtos(LastDay(dEmissao))+ "' AND "
			Endif
		EndIf
		
		cQuery	+= "SE5.E5_SITUACA <> 'C' AND "						
		cQuery += "D_E_L_E_T_ <> '*' "			
		cQuery += "AND NOT EXISTS ( "
		cQuery += "SELECT A.E5_NUMERO "
		cQuery += "FROM "+RetSqlName("SE5")+" A "
		cQuery += "WHERE A.E5_FILIAL='"+xFilial("SE5")+"' AND "
		cQuery +=		"A.E5_PREFIXO= SE5.E5_PREFIXO AND "
		cQuery +=		"A.E5_NUMERO= SE5.E5_NUMERO AND "
		cQuery +=		"A.E5_PARCELA= SE5.E5_PARCELA AND "
		cQuery +=		"A.E5_TIPO= SE5.E5_TIPO AND "
		cQuery +=		"A.E5_CLIFOR= SE5.E5_CLIFOR AND "
		cQuery +=		"A.E5_LOJA= SE5.E5_LOJA AND "
		cQuery +=		"A.E5_SEQ= SE5.E5_SEQ AND "
		cQuery +=		"A.E5_TIPODOC='ES' AND "
		cQuery +=		"A.E5_RECPAG<>'P' AND "
		cQuery +=		"A.D_E_L_E_T_<>'*')"		
			
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "TRBCALC1", .F., .T.)		
			
		While !TRBCALC1->(EOF())
			aaDD(aRecnoINSS,TRBCALC1->RECNO)
			TRBCALC1->(DbSkip())
		EndDo							
	
		dbCloseArea()		
	EndIf					
	//Calculado - Retido	
	cQuery := "SELECT SUM(E2_INSS) NVLINSCAL, SUM(E5_VRETINS) NVLINSRET  " 
		
	cQuery	+= "FROM "
	cQuery += RetSqlName("SE5") + " SE5 , "
	cQuery += RetSqlName("SE2") + " SE2 "										
				
	cQuery += " WHERE "                    			
	cQuery += "SE5.E5_FILIAL = '"	+ xFilial("SE5") +	"' AND "
	cQuery += "SE5.E5_CLIFOR = '"	+	cFornece		+	"' AND "								
	cQuery += "SE5.E5_LOJA='"		+	cLoja			+	"' AND "		
		
	cQuery += "SE5.E5_PREFIXO = SE2.E2_PREFIXO AND " 
	cQuery += "SE5.E5_NUMERO = SE2.E2_NUM AND " 
	cQuery += "SE5.E5_PARCELA = SE2.E2_PARCELA AND " 
	cQuery += "SE5.E5_TIPO = SE2.E2_TIPO AND " 					
	cQuery += "SE5.E5_CLIFOR = SE2.E2_FORNECE AND "
	cQuery += "SE5.E5_LOJA = SE2.E2_LOJA AND "
			
	cQuery += "SE5.E5_VRETINS > 0 AND "
	cQuery += "(SE5.E5_PRETINS = '2' OR SE5.E5_PRETINS ='' OR SE5.E5_PRETINS ='4') AND "				
			
	cTipoTit	:=	""
	cTipoTit	:=	MVABATIM + "|" + MV_CRNEG + "|" + MVPROVIS 
	cQuery 	+= "SE5.E5_TIPO NOT IN " + FormatIn(cTipoTit,If("|"$cTipoTit,"|",","))  + " AND "			
	cQuery 	+= "SE5.E5_RECPAG = 'P' AND "		
	cQuery 	+= "SE5.E5_MOTBX NOT IN ('FAT','LIQ','EEC','STP') AND "		
	cQuery 	+= "SE5.E5_SITUACA <> 'C' AND "			
		
	If cTpAcm == "2"
		dDataIni :=  CTOD("01/01/"+STR(YEAR(dEmissao)))
		dDataFim :=  CTOD("31/12/"+STR(YEAR(dEmissao)))
		cQuery += "SE5.E5_DATA BETWEEN '" + Dtos(FirstDay(dDataIni-1825)) + "' AND '" + Dtos(dDataFim)+ "' AND "
	Else 
		If lVencto
			cQuery += "SE5.E5_VENCTO  BETWEEN '" + Dtos(FirstDay(dVencRea)) + "' AND '" + Dtos(LastDay(dVencRea))+ "' AND "
		Else
			cQuery += "SE5.E5_DATA BETWEEN '" + Dtos(FirstDay(dEmissao)) + "' AND '" + Dtos(LastDay(dEmissao))+ "' AND "
		Endif
	EndIf
		
	cQuery += "SE5.D_E_L_E_T_ <> '*' "		
	cQuery += "AND NOT EXISTS ( "
	cQuery += "SELECT A.E5_NUMERO "
	cQuery += "FROM "+RetSqlName("SE5")+" A "
	cQuery += "WHERE A.E5_FILIAL='"+xFilial("SE5")+"' AND "
	cQuery +=		"A.E5_PREFIXO= SE5.E5_PREFIXO AND "
	cQuery +=		"A.E5_NUMERO= SE5.E5_NUMERO AND "
	cQuery +=		"A.E5_PARCELA= SE5.E5_PARCELA AND "
	cQuery +=		"A.E5_TIPO= SE5.E5_TIPO AND "
	cQuery +=		"A.E5_CLIFOR= SE5.E5_CLIFOR AND "
	cQuery +=		"A.E5_LOJA= SE5.E5_LOJA AND "
	cQuery +=		"A.E5_SEQ= SE5.E5_SEQ AND "
	cQuery +=		"A.E5_TIPODOC='ES' AND "
	cQuery +=		"A.E5_RECPAG<>'P' AND "
	cQuery +=		"A.D_E_L_E_T_<>'*')"
	
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "TRBCALC2", .F., .T.)
	nInsRest := TRBCALC2->NVLINSCAL - TRBCALC2->NVLINSRET
	nTotRIns := TRBCALC2->NVLINSRET
	dbCloseArea()								
 	
 	//Titulos que possuem borderos.
	cQuery := "SELECT SUM(E2_VRETINS) NINSBORD FROM " + RetSQLname("SE2") + " A "
	cQuery += " WHERE "                     	
	cQuery += "( " 
		
	For nX:= 1 to Len(aFilINSS)
		cQuery += "A.E2_FILIAL = '"+ aFilINSS[nX] + "' OR "
	Next nX                 
		
	cQuery := Left( cQuery, Len( cQuery ) - 4 ) 	
	cQuery += ") AND " 		
	
	cQuery += "A.E2_FORNECE = '"	+	cFornece	+	"' AND "								
	cQuery += "A.E2_LOJA='"		+	cLoja		+ 	"' AND "
		
	cTipoTit	:=	""
	cTipoTit	:=	MVABATIM + "|" + MV_CRNEG + "|" + MVPROVIS 
	cQuery 	+= "A.E2_TIPO NOT IN " + FormatIn(cTipoTit,If("|"$cTipoTit,"|",","))  + " AND "			
	
	cQuery += "A.E2_NUMBOR <> ' ' AND " 	//Titulos que possuam bordero.
	cQuery += "A.E2_PRETINS = '1' AND "		//Titulo pendente de retencao.
	cQuery += "A.E2_VRETINS > 0 AND " 	
		
	cQuery += "A.E2_FATURA = ' ' AND " 	//Titulos que nao possuam fatura.

	If cTpAcm == "2"
		dDataIni :=  CTOD("01/01/"+STR(YEAR(dEmissao)))
		dDataFim :=  CTOD("31/12/"+STR(YEAR(dEmissao)))
		cQuery += "A.E2_EMISSAO BETWEEN '" + Dtos(FirstDay(dDataIni-1825)) + "' AND '" + Dtos(dDataFim)+ "' AND "
	Else 
		If lVencto
			cQuery += "A.E2_VENCTO  BETWEEN '" + Dtos(FirstDay(dVencRea)) + "' AND '" + Dtos(LastDay(dVencRea))+ "' AND "
		Else
			cQuery += "A.E2_EMISSAO BETWEEN '" + Dtos(FirstDay(dEmissao)) + "' AND '" + Dtos(LastDay(dEmissao))+ "' AND "
		Endif
	EndIf
		
	cQuery += "D_E_L_E_T_=' '"                                               		
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "TRBCALCB", .F., .T.)
	TcSetField("TRBCALCB","NINSBORD"  ,"N", 17,2)
	nVrBord	:=	TRBCALCB->NINSBORD		
	nValor	:= nValor + TRBCALCB->NINSBORD		
	dbCloseArea()								
	
	If nVrBord > 0 			
		cQuery := "SELECT R_E_C_N_O_ RECNO FROM " + RetSQLname("SE2")  + " SE2 "
		cQuery += " WHERE "
		cQuery += "( " 
			
		For nX:= 1 to Len(aFilINSS)
			cQuery += "SE2.E2_FILIAL = '"+ aFilINSS[nX] + "' OR "
		Next nX                 
			
		cQuery := Left( cQuery, Len( cQuery ) - 4 ) 	
		cQuery += ") AND "				
			
		cQuery += "SE2.E2_FORNECE = '"+ cFornece +"' AND "
		cQuery += "SE2.E2_LOJA = '"+ cLoja +"' AND "
			
		cQuery += "SE2.E2_PRETINS = '1' AND "	// Pendentes de retencao com bordero.
		cQuery += "SE2.E2_NUMBOR <> ' ' AND " 	//Titulos que possuam bordero.
		cQuery += "SE2.E2_VRETINS > 0 AND " 	
			           
		cQuery += "SE2.E2_FATURA = ' ' AND " 	//Titulos que nao possuam fatura.

		If cTpAcm == "2"
			dDataIni :=  CTOD("01/01/"+STR(YEAR(dEmissao)))
			dDataFim :=  CTOD("31/12/"+STR(YEAR(dEmissao)))
			cQuery += "SE2.E2_EMISSAO BETWEEN '" + Dtos(FirstDay(dDataIni-1825)) + "' AND '" + Dtos(dDataFim)+ "' AND "
		Else 
			If lVencto
				cQuery += "SE2.E2_VENCTO  BETWEEN '" + Dtos(FirstDay(dVencRea)) + "' AND '" + Dtos(LastDay(dVencRea))+ "' AND "
			Else
				cQuery += "SE2.E2_EMISSAO BETWEEN '" + Dtos(FirstDay(dEmissao)) + "' AND '" + Dtos(LastDay(dEmissao))+ "' AND "
			Endif
		EndIf
				
		cQuery += "D_E_L_E_T_=' '"                                               		
		
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "TRBBORD", .F., .T.)		
			
		While !TRBBORD->(EOF())
			aaDD(aBordINSS,TRBBORD->RECNO)
			TRBBORD->(DbSkip())
		EndDo							
	
		dbCloseArea()		
	EndIf					
	
	//Query para selecionar titulos da tabela SE2 que estao retidos em outros titulos.
	//Nesse caso somente para a conta Valor do Inss e Valor retido bater.*/
	cQuery := "SELECT SUM(E2_VRETINS) NBORDRET FROM " + RetSQLname("SE2") + " A "
	cQuery += " WHERE "                     	
	cQuery += "( " 
		
	For nX:= 1 to Len(aFilINSS)
		cQuery += "A.E2_FILIAL = '"+ aFilINSS[nX] + "' OR "
	Next nX                 
		
	cQuery := Left( cQuery, Len( cQuery ) - 4 ) 	
	cQuery += ") AND " 		
	
	cQuery += "A.E2_FORNECE = '"	+	cFornece	+	"' AND "								
	cQuery += "A.E2_LOJA='"		+	cLoja		+ 	"' AND "
		
	cTipoTit	:=	""
	cTipoTit	:=	MVABATIM + "|" + MV_CRNEG + "|" + MVPROVIS 
	cQuery 	+= "A.E2_TIPO NOT IN " + FormatIn(cTipoTit,If("|"$cTipoTit,"|",","))  + " AND "			
	
	cQuery += "A.E2_NUMBOR <> ' ' AND " 	//Titulos que possuam bordero.
	cQuery += "A.E2_PRETINS = '2' AND "		//Titulo pendente de retencao.
		
	cQuery += "A.E2_FATURA = ' ' AND " 	//Titulos que nao possuam fatura.

	If cTpAcm == "2"
		dDataIni :=  CTOD("01/01/"+STR(YEAR(dEmissao)))
		dDataFim :=  CTOD("31/12/"+STR(YEAR(dEmissao)))
		cQuery += "A.E2_EMISSAO BETWEEN '" + Dtos(FirstDay(dDataIni-1825)) + "' AND '" + Dtos(dDataFim)+ "' AND "
	Else 
		If lVencto
			cQuery += "A.E2_VENCTO  BETWEEN '" + Dtos(FirstDay(dVencRea)) + "' AND '" + Dtos(LastDay(dVencRea))+ "' AND "
		Else
			cQuery += "A.E2_EMISSAO BETWEEN '" + Dtos(FirstDay(dEmissao)) + "' AND '" + Dtos(LastDay(dEmissao))+ "' AND "
		Endif
	EndIf
		
	cQuery += "D_E_L_E_T_=' '"                                               		
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "TRBCALCD", .F., .T.)
	TcSetField("TRBCALCD","NBORDRET"  ,"N", 17,2) //Borderos retidos em outro.
	nInsRest	:=	nInsRest - TRBCALCD->NBORDRET		
	dbCloseArea()							
		
#ENDIF

RestArea(aArea)

Return (nValor)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³FGrvInsSe5³Autor  ³Andrea Verissimo Santiago³ Data ³12/01/2009   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Grava o relacionamento dos impostos da tabela SE5 na SFQ         ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function FGrvInsSe5(aListTit,nRegOri,nInss,cTipo)
Local aTitSe2		:=	{} 
Local nOrdSe2		:= SE2->(IndexOrd())
Local nRegSe2		:=	SE2->(Recno())
Local nOrdSe5		:= SE5->(IndexOrd())
Local nRegSe5		:=	SE5->(Recno())
Local nX			:= 0                                     
Local nLimInss 	:= 	SuperGetMv("MV_LIMINSS",.F.,0)	 
Local cFiltro		:=	SE2->(DbFilter())
SE2->(DbClearFilter())	
	
SE2->(DbGoTo( nRegOri ))
cPrefOri  := SE2->E2_PREFIXO
cNumOri   := SE2->E2_NUM
cParcOri  := SE2->E2_PARCELA
cTipoOri  := SE2->E2_TIPO
cCfOri    := SE2->E2_FORNECE
cLojaOri  := SE2->E2_LOJA
                                
SE5->(Dbsetorder(1))
For nX := 1 to Len(aListTit)
	
	SE5->(DbGoTo( aListTit[nX] ))	
	
	//Caso seja acumulado no mesmo titulo nao devo alterar o PRETINS e nem criar registro na SFQ.
	If Alltrim(SE5->E5_PREFIXO+SE5->E5_NUMERO+SE5->E5_PARCELA+SE5->E5_TIPO+SE5->E5_CLIFOR+SE5->E5_LOJA) <>;
		Alltrim(cPrefOri+cNumOri+cParcOri+cTipoOri+cCfOri+cLojaOri) 
		Reclock( "SE5" , .F. )
		SE5->E5_PRETINS := "2" // PRET = "2" - Retido na emissão em outro título.
		SE5->(MsUnlock())  
			         
		//Procurar o titulo referente da SE2 para guardar no array.
		dbSelectArea("SE2")
		SE2->(DbSetOrder(1))				
		If SE2->(DbSeek(xFilial("SE2")+SE5->E5_PREFIXO+SE5->E5_NUMERO+SE5->E5_PARCELA+SE5->E5_TIPO+SE5->E5_CLIFOR+SE5->E5_LOJA))					
			Aadd( aTitSe2, SE2->(Recno()) )				
		Endif
	Else
		Reclock( "SE5" , .F. )
		SE5->E5_PRETINS := " " // PRET = " " - Retido nele mesmo.
		
		//Caso seja PF e o valor da baixa que está sendo realizada seja igual ao valor máximo para retenção os valores retidos do imposto nas 
		//baixas anteriores devem ser zerados.
		If Upper(cTipo) == "F" .And. nInss == nLimInss  
			SE5->E5_VRETINS	:=	0
		Endif
		SE5->(MsUnlock())  
	Endif
				
Next nX
	
DbSelectArea("SE2")
Set Filter to &cFiltro
                
SE2->(Dbsetorder(nOrdSe2))
SE2->(Dbgoto(nRegSe2))
SE5->(Dbsetorder(nOrdSe5))
SE5->(Dbgoto(nRegSe5))
	
Return aTitSe2
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³InssAcmBx³ Autor ³ Andrea V. Santiago   ³ Data ³ 24/03/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica o valor RETIDO de inss de um fornecedor num deter ³±±
±±³          ³ minato periodo quando imposto retido na baixa.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ InssAcmBx  											      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ FINA050													  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function InssAcmBx(cFornece,cLoja,cNomeFor,dEmissao,dVencRea)
Local nValor 		:= 0
Local aArea 		:= GetArea()
Local lVencto 	:= SuperGetMv("MV_ACMINSS",.T.,"1") == "2"  //1 = Emissao    2= Vencimento Real
Local lTodasFil 	:= ExistBlock("F50TFINS")
Local aFilINSS 	:= {}
Local nX			:=	0
Local cTipoTit	:=	 ""                          
Local cQuery		:= ""		
Local cTpAcm  := SuperGetMv("MV_INSTPAC", .F., "1" )  //Default 1
Local dDataIni := CTOD("//")
Local dDataFim := CTOD("//")

#IFNDEF TOP
	Local nLastDay := 0
	Local dDtSeek := CTOD("//")
	Local nX := 0
	Local dDataAcm := dEmissao
#ENDIF

//Verifico todas as filiais apenas quando SA2 compartilhado
If lTodasFil
	aFilINSS := ExecBlock( "F50TFINS", .F., .F. ) 
Else
	aFilINSS := { xFilial("SE5") }
Endif

If Empty(cFornece) .or. Empty(cLoja) .or. Empty(dEmissao) .or. Empty(cNomeFor) .or. If(lVencto, Empty(dVencRea),Empty(dEmissao)) 
	Return 0
Endif

#IFDEF TOP
	
	cQuery := "SELECT SUM(E5_VRETINS) NVALINSS " 
	cQuery	+= "FROM "
	cQuery += RetSqlName("SE5") + " SE5 "
	
	cQuery += " WHERE "                     	
	cQuery += "( " 
		
	// Filiais
	For nX:= 1 to Len(aFilINSS)
		cQuery += "SE5.E5_FILIAL = '"+ aFilINSS[nX] + "' OR "
	Next nX                 
		
	cQuery := Left( cQuery, Len( cQuery ) - 4 ) 	
	cQuery += ") AND "			
	
	cQuery += "SE5.E5_CLIFOR = '"	+	cFornece	+"' AND "								
	cQuery += "SE5.E5_LOJA='"		+	cLoja		+ "' AND "		
              	
	cTipoTit	:=	""
	cTipoTit	:=	MVABATIM + "|" + MV_CRNEG + "|" + MVPROVIS 
	cQuery 	+= "SE5.E5_TIPO NOT IN " + FormatIn(cTipoTit,If("|"$cTipoTit,"|",","))  + " AND "			
	cQuery 	+= "SE5.E5_RECPAG = 'P' AND "		
	cQuery 	+= "SE5.E5_MOTBX NOT IN ('FAT','LIQ','EEC','STP') AND "		
	cQuery 	+= "SE5.E5_SITUACA <> 'C' AND "		
		
	cQuery += "SE5.E5_VRETINS > 0 AND "	
	cQuery += "SE5.E5_PRETINS IN (' ','2','4') AND "	//Retidos nele mesmo, retido em outro titulo e retido em bordero.			
		
	If cTpAcm == "2"
		dDataIni :=  CTOD("01/01/"+STR(YEAR(dEmissao)))
		dDataFim :=  CTOD("31/12/"+STR(YEAR(dEmissao)))
		cQuery += "SE5.E5_DATA BETWEEN '" + Dtos(FirstDay(dDataIni-1825)) + "' AND '" + Dtos(dDataFim)+ "' AND "
	Else 
		If lVencto
			cQuery += "SE5.E5_VENCTO  BETWEEN '" + Dtos(FirstDay(dVencRea)) + "' AND '" + Dtos(LastDay(dVencRea))+ "' AND "
		Else
			cQuery += "SE5.E5_DATA BETWEEN '" + Dtos(FirstDay(dEmissao)) + "' AND '" + Dtos(LastDay(dEmissao))+ "' AND "
		Endif 
	EndIf
		
	cQuery += "SE5.D_E_L_E_T_=' '"                                             
	cQuery += "AND NOT EXISTS ( "
	cQuery += "SELECT A.E5_NUMERO "
	cQuery += "FROM "+RetSqlName("SE5")+" A "
	cQuery += "WHERE A.E5_FILIAL='"+xFilial("SE5")+"' AND "
	cQuery +=		"A.E5_PREFIXO=SE5.E5_PREFIXO AND "
	cQuery +=		"A.E5_NUMERO=SE5.E5_NUMERO AND "
	cQuery +=		"A.E5_PARCELA=SE5.E5_PARCELA AND "
	cQuery +=		"A.E5_TIPO=SE5.E5_TIPO AND "
	cQuery +=		"A.E5_CLIFOR=SE5.E5_CLIFOR AND "
	cQuery +=		"A.E5_LOJA=SE5.E5_LOJA AND "
	cQuery +=		"A.E5_SEQ=SE5.E5_SEQ AND "
	cQuery +=		"A.E5_TIPODOC='ES' AND "
	cQuery +=		"A.E5_RECPAG<>'P' AND "
	cQuery +=		"A.D_E_L_E_T_<>'*')"		
		
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "TRB", .F., .T.)
	TcSetField("TRB","NVALINSS"  ,"N", 17,2)
	nValor := nValInss
	dbCloseArea()
			
   cQuery := "SELECT SUM(E2_VRETINS) NVRINSS FROM " + RetSQLname("SE2") + " SE2 "
	cQuery += " WHERE "                     	
	cQuery += "( " 
			
	For nX:= 1 to Len(aFilINSS)
		cQuery += "SE2.E2_FILIAL = '"+ aFilINSS[nX] + "' OR "
	Next nX                 
			
	cQuery := Left( cQuery, Len( cQuery ) - 4 ) 	
	cQuery += ") AND "			
		
	cQuery += "SE2.E2_FORNECE = '"	+	cFornece	+	"' AND "								
	cQuery += "SE2.E2_LOJA='"			+	cLoja		+ 	"' AND "		
		
	cQuery += "SE2.E2_NUMBOR <> ' ' AND "		
	
	cQuery += "SE2.E2_FATURA = ' ' AND " 	//Titulos que nao possuam fatura.
	
	cTipoTit	:=	""
	cTipoTit	:=	MVABATIM + "|" + MV_CRNEG + "|" + MVPROVIS 
	cQuery 	+= "SE2.E2_TIPO NOT IN " + FormatIn(cTipoTit,If("|"$cTipoTit,"|",","))  + " AND "				
			
	cQuery += "SE2.E2_VRETINS > 0 AND "	
	cQuery += "SE2.E2_PRETINS = '2' AND "	//Retidos retidos em outro titulo que contenham bordero.			
			
	If cTpAcm == "2"
		dDataIni :=  CTOD("01/01/"+STR(YEAR(dEmissao)))
		dDataFim :=  CTOD("31/12/"+STR(YEAR(dEmissao)))
		cQuery += "SE2.E2_EMISSAO BETWEEN '" + Dtos(FirstDay(dDataIni-1825)) + "' AND '" + Dtos(dDataFim)+ "' AND "
	Else 
		If lVencto
			cQuery += "SE2.E2_VENCTO  BETWEEN '" + Dtos(FirstDay(dVencRea)) + "' AND '" + Dtos(LastDay(dVencRea))+ "' AND "
		Else
			cQuery += "SE2.E2_EMISSAO BETWEEN '" + Dtos(FirstDay(dEmissao)) + "' AND '" + Dtos(LastDay(dEmissao))+ "' AND "
		Endif 
	EndIf
			
	cQuery += "D_E_L_E_T_=' '"                                             
		
	cQuery := ChangeQuery(cQuery)
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), "TRBBORD", .F., .T.)
	TcSetField("TRBBORD","NVRINSS"  ,"N", 17,2)
	nValor := nValor + nVrInss
	dbCloseArea()
	
#ENDIF
RestArea(aArea)
Return (nValor)

//-------------------------------------------------------------------
/*/{Protheus.doc} FpropCR
Proporcionaliza os valores dos impostos conforme passado nos parâmetros.

@author TOTVS S/A
@since  07/04/15
/*/
//-------------------------------------------------------------------
Function FpropCR(nE1Val, nVlPis, nVlCof, nVlCsl, nVlIr, nVlIns, nVlIs, nVlRec) //MYT
Local aArea		:= GetArea()
Local lPropBx  := SuperGetMv("MV_PROPBX",.F.,"2") == "1"
Local lPccBxCr		:= If (FindFunction("FPccBxCr"),FPccBxCr(),.F.) //Controla o Pis Cofins e Csll na baixa (1-Retem PCC na Baixa ou 2-Retem PCC na Emissão(default))
Local lIrPjBxCr	:= If (FindFunction("FIrPjBxCr"),FIrPjBxCr(),.F.) //Controla IRPJ na baixa
Local nImpPis	:= 0
Local nImpCof	:= 0
Local nImpCsl	:= 0
Local nImpIrf	:= 0
Local nImpIns	:= 0
Local nImpIss	:= 0
Local aImp		:= {}

Default nE1Val	:= SE1->E1_VALOR
Default nVlPis	:= 0
Default nVlCof	:= 0
Default nVlCsl	:= 0
Default nVlIr	:= 0
Default nVlIns	:= 0
Default nVlIs	:= 0
Default nVlRec	:= 0

If lPropBx
	If !lPccBxCr .and. nVlPis > 0 
		nImpPis	:= (nVlPis * nVlRec / nE1Val)
	ElseIf lPccBxCr
		nImpPis	:= 0
	EndIf
	If !lPccBxCr .and. nVlCof > 0  
		nImpCof	:= (nVlCof * nVlRec / nE1Val)
	ElseIf lPccBxCr
		nImpCof	:= 0
	EndIf
	If !lPccBxCr .and. nVlCsl > 0 
		nImpCsl	:= (nVlCsl * nVlRec / nE1Val)
	ElseIf lPccBxCr
		nImpCsl	:= 0
	EndIf
	If !lIrPjBxCr .and. nVlIr > 0
		nImpIrf	:= (nVlIr * nVlRec / nE1Val)
	ElseIf lIrPjBxCr
		nImpIrf	:= 0
	EndIf
	If nVlIns > 0 
		nImpIns	:= (nVlIns * nVlRec / nE1Val)
	Else
		nImpIns	:= 0
	EndIf
	If nVlIs > 0 
		nImpIss	:= (nVlIs * nVlRec / nE1Val)
	Else
		nImpIss	:= 0
	EndIf	
EndIf

Aadd(aImp,{ nImpPis, nImpCof, nImpCsl, nImpIrf, nImpIns, nImpIss})

RestArea(aArea)

Return(aImp)

//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
//± Funcao	   	  	: VerTpDoc
//± Autor         : Totvs
//± Data          : 18/03/2015
//± Uso           : Rotina para verificação e classificação 
//±						do tipo de documento
//±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±

Function VerTpDoc(cTpDoc)

Local cDescDoc := ""
Local aTpDoc		:= {}
Local nPos			:= 0

aTpDoc := {{'AP', STR0011},; 		// 'Aplicação'
		{'BA', STR0012},; 			// 'Baixa de titulo'  
		{'BD', STR0013},; 			// 'Transferência por borderô descontado'  
		{'BL', STR0014},; 			// 'Baixa por Lote' 
		{'C2', STR0015},; 			// 'Correção Monetária de titulo em carteira descontada'  
		{'CA', STR0016},; 			// 'Cancelamento de Cheque Avulso'  
		{'CB', STR0017},; 			// 'Cancelamento de Transferência por borderô descontado'  
		{'CD', STR0018},; 			// 'Cheque pré datado via Movimento Bancário Manual'
		{'CH', STR0019},; 			// 'Cheque'  
		{'CM', STR0020},; 			// 'Correção Monetária'  
		{'CP', STR0021},; 			// 'Compensação CR ou CP' 
		{'CX', STR0020},; 			// 'Correção Monetária'  
		{'D2', STR0022},; 			// 'Desconto em título em carteira descontada'  
		{'DB', STR0023},; 			// 'Despesas bancárias'  
		{'DC', STR0024},; 			// 'Desconto'  
		{'E2', STR0025},; 			// 'Estorno de movimento de desconto (Cobrança Descontada)' 
		{'EC', STR0026},; 			// 'Estorno de cheque'  
		{'EP', STR0027},; 			// 'Empréstimo'  
		{'ES', STR0028},; 			// 'Estorno de Baixa'
		{'IS', STR0029},; 			// 'Imposto Substitutivo (Localizações)'  
		{'I2', STR0030},; 			// 'IOF cobrado em transferência de títulos para cobrança descontada'
		{'J2', STR0031},; 			// 'Juros de titulo em carteira descontada'
		{'JR', STR0032},; 			// 'Juros'
		{'LJ', STR0033},; 			// 'Movimento do SigaLoja'  
		{'M2', STR0034},; 			// 'Multa de titulo em carteira descontada'  
		{'MT', STR0035},; 			// 'Multa'  
		{'OC', STR0036},; 			// 'Outros Créditos'  
		{'OD', STR0037},; 			// 'Outras Despesas' 
		{'OG', STR0038},; 			// 'Outras Ganancias (Localizações)'  
		{'PA', STR0039},; 			// 'Inclusão PA' 
		{'PE', STR0040},; 			// 'Pagamento Empréstimo'
		{'R$', STR0041},; 			// 'Dinheiro'  
		{'RA', STR0042},; 			// 'Inclusão RA' 
		{'RF', STR0043},; 			// 'Resgate de Aplicações'  
		{'SG', STR0044},; 			// 'Entrada de Dinheiro no Caixa (Loja)'  
		{'TC', STR0045},; 			// 'Troco' 
		{'TE', STR0046},; 			// 'Estorno de transferência (Movimento Bancário Manual)'  
		{'TL', STR0047},; 			// 'Tolerância de Recebimento'  
		{'TR', STR0048},; 			// 'Transferência para carteira descontada'  
		{'V2', STR0049},; 			// 'Baixa de titulo em carteira descontada'  
		{'VL', STR0050},; 			// 'Baixa de titulo' 
		{'VM', STR0051}} 				// 'Variação Monetária' 

For nPos := 1 to len(aTpDoc)
	If aScan(aTpDoc[nPos],cTpDoc) > 0
		cDescDoc 	:= aTpDoc[nPos,2]
		Exit
	EndIf
Next

Return cDescDoc

//-------------------------------------------------------------------
/*/{Protheus.doc}SumDayIRPJ
Verificar total baixado diário do IRPJ(Imposto de renda pessao jurídica).

@param cCart - Carteira P = Pagar, R = Receber
@param cFil - Filial
@param cCodigo - Código do Cliente/Forn.
@param cLoja - Loja do Cliente/Forn.
@param cTipo - Tipo do Cliente/Forn.
@param dRef - Data de Referência
 
@return aDados - Retorna o total pendente de IRRF baixado no dia.
aDados[1] ->Irrf
aDados[2] ->lVermin - Verifica valor minimo de retenção.

@author Leonardo Castro
@since  23/02/2016
/*/
//-------------------------------------------------------------------
Function SumDayIRPJ(cCart,cFil,cCodigo,cLoja,cTipo,dRef,cFilOrig)

Local aArSE2		:= SE2->(getArea())
Local aArSE1		:= SE1->(getArea())
Local aArSE5		:= SE5->(getArea())
Local aAreaAt		:= getArea()
Local aArea			:= GetArea()
Local aCliFor 		:= {}
Local aDados		:= Array(4)
Local aFil			:= {cFilAnt}
Local cAliasQry 	:= GetNextAlias()
Local cChave		:= ""
Local aCodRet		:= {}
Local cFiliais		:= ""
Local cOrigem		:= ""
Local cSepNeg   	:= If("|"$MV_CPNEG,"|",",")
Local cSerNeg		:= If("|"$MV_CRNEG,"|",",")
Local cSepPag   	:= If("|"$MVPAGANT,"|",",")
Local cSepRec		:= If("|"$MVRECANT,"|",",")
Local cSepProv  	:= If("|"$MVPROVIS,"|",",") 
Local cQuery 		:= ""
Local nVencto 		:= SuperGetMv("MV_ACMIRPJ",.T.,1)
Local lACMIRCR		:= SuperGetMv("MV_ACMIRCR",.t.,"1") == "1"
Local lLojaAtu	:= ( SuperGetMv( "MV_LJ10925",.F., "1" ) == "1" )
Local lPCCBaixa	:= IIF(cCart == "P", SuperGetMv("MV_BX10925",.T.,"2") == "1", SuperGetMv("MV_BR10925",.T.,"2") == "1")
Local lCalcIssBx	:= IIF(cCart == "P",IsIssBx("P"),.F.)
Local lIRPJBaixa	:= IIF(cCart == "P", SA2->A2_CALCIRF == "2", FIrPjBxCr() )
Local lInssBx		:= IIF(cCart == "P", SuperGetMv("MV_INSBXCP",.F.,"2") == "1",.F.)
Local lLiquido	:= IIF(cCart == "P", SuperGetMv("MV_BP10925",.F., "1") == "2", SuperGetMv("MV_BP10925",.F., "1") == "2" ) // Default (Bruto)

Local lRet			:= .F.
Local nKco 		:= 0  
Local nVret		:= 0
Local nIrrf		:= 0
Local nValTit		:= 0
Local nBSEIrf		:= 0

Local nBaseIrf	:= 0
Local nSaldo		:= 0
Local nImpRetEmi	:= 0
Local nTCalcIrf	:= 0
Local nTotRtIrf	:= 0

Local lFina241	:= FwIsInCallStack("F241Impost")
Local lFina080	:= FwIsInCallStack("Fa080tit")	
Local lFina061	:= FwIsInCallStack("Fa061Borde")
Local lFina330	:= FwIsInCallStack("fA330Comp")
Local lFatCom	:= FwIsInCallStack("MAPVLNFS") .OR. FwIsInCallStack("MATA103")// COLOCAR FAT POR PEDIDO MATA410....
Local lAltEmi	:= FwIsInCallStack("FA040Alter") .or. FwIsInCallStack("FA050Alter")
Local nPercIrf	:= 0

Local lJurMulDes := (SuperGetMv("MV_IMPBAIX",.t.,"2") == "1")
// Considera baixas que geram ou nao movimento bancario.
// 1 = Somente os motivos que geram movimento bancario
// 2 = Considera todos os motivos de baixa.
Local lMotBxMBco := (SuperGetMv("MV_MB10925",.t.,"2") == "1")
Local nAbat	:= 0
Local lRaRtImp  := FRaRtImp()
Local lBQ10925	:= SuperGetMV("MV_BQ10925",,"2") == "1" .And. !lRaRtImp
Local nTamPrfTit := LenCmpTitP( cCart , lIRPJBaixa )

Default cFilOrig := cFilAnt

//aCliFor := getCliFor(cCart, IIF(cCart=="P",SA2->A2_FILIAL,SA1->A1_FILIAL), cCodigo, cLoja,aFil )

cChave := Iif(!lIRPJBaixa,cTipo,"") + cCodigo + Iif(lLojaAtu,cLoja,"")

//Verifico se já foi gerado o título de imposto para o cliente/fornecedor da filial corrente.
If cCart == "P"
	aCodRet := getCodRet()
	nIrrf := getValorTx(cFil,cChave,MVTAXA,"IRF",aCodRet[1],dRef,cCart,nTamPrfTit)
	
	nIrrf += getValorTx(cFil,cChave,MVTXA ,"IRF",aCodRet[1],dRef,cCart,nTamPrfTit)
Else
	nIrrf := getValorTx(cFil,cChave,"IRF"	,"IRF","",dRef,cCart,nTamPrfTit)

	nIrrf += getValorTx(cFil,cChave,MVIRABT ,"IRF","",dRef,cCart,nTamPrfTit)
EndIf

aDados[2] := .T.

If !lIRPJBaixa
	nIrrf := 0
Endif   

//Se sim, não aplico o cumulatividade, vejo apenas o saldo restante do título.
If nIrrf > 0 
	aDados[1] := 0
	aDados[2] := .F.
	Return(aDados)
EndIf

//aFil - Contém as filiais que serão utilizadas com base para realizar o cálculo de mínimo.
For nKco := 1 to Len(aFil)	
	cFiliais += "'"+xFilial("SE5", aFil[nKco])+"'"
	If nKco < Len(aFil)
		cFiliais += ","
	EndIf
Next nKco

//Tratamento para IRRF na Baixa - Contas a Receber
If lIRPJBaixa
	cQuery := "	SELECT E5_PREFIXO,E5_NUMERO,E5_PARCELA,E5_TIPO,E5_CLIFOR,E5_LOJA,"
	cQuery += "		E5_SEQ,E5_VALOR,E5_VRETIRF,E5_DATA,E5_VLJUROS,"
	cQuery += "		E5_VLMULTA,E5_VLDESCO,E5_PRETIRF,E5_MOTBX,"
	cQuery += "		E5_DOCUMEN,E5_FORNADT,E5_LOJAADT,E5_RECPAG,E5_FILORIG,E5_VLMULTA,  "

	cQuery += "		SE1.E1_SALDO, SE1.E1_VALOR, SE1.E1_BASEIRF, SE1.E1_INSS, SE1.E1_PIS, SE1.E1_COFINS, SE1.E1_CSLL, "
	cQuery += "		SE1.E1_ISS, SE1.E1_FATURA, SE1.E1_NUMLIQ,SE1.E1_ORIGEM,SE1.E1_NATUREZ, SE1.R_E_C_N_O_ RECNOSE1,  "

	cQuery += "		SED.ED_CALCIRF , SED.ED_PERCIRF, "
	If lInssBx
		cQuery += "		E5_PRETINS, E5_VRETINS, "
	EndIf
	cQuery += "		E5_VRETISS, E5_PRETPIS, E5_PRETCOF, E5_PRETCSL, E5_VRETPIS, E5_VRETCOF, E5_VRETCSL, "

	cQuery += "		( SELECT COUNT(*) ATG "
	cQuery += "			FROM " + RetSqlName( "SE5" ) + " ANTERIOR "
	cQuery += "			WHERE ANTERIOR.D_E_L_E_T_ <> '*' "
	cQuery += "				AND ANTERIOR.E5_SITUACA NOT IN ( 'C' , 'E' , 'X' ) "
	cQuery += "				AND ANTERIOR.E5_TIPODOC <> 'ES' "
	cQuery += "				AND ANTERIOR.E5_DATA < SE5.E5_DATA " 
	
	cQuery += "				AND ANTERIOR.E5_DATA >= SE1.E1_EMISSAO "		
	
	cQuery += "				AND ANTERIOR.E5_FILIAL = SE5.E5_FILIAL "
	cQuery += "				AND ANTERIOR.E5_PREFIXO = SE5.E5_PREFIXO "
	cQuery += "				AND ANTERIOR.E5_NUMERO = SE5.E5_NUMERO "
	cQuery += "				AND ANTERIOR.E5_PARCELA = SE5.E5_PARCELA "
	cQuery += "				AND ANTERIOR.E5_TIPO = SE5.E5_TIPO "
	cQuery += "				AND ANTERIOR.E5_CLIFOR = SE5.E5_CLIFOR "
	cQuery += "				AND ANTERIOR.E5_LOJA = SE5.E5_LOJA "
	cQuery += "				AND ANTERIOR.E5_RECPAG = SE5.E5_RECPAG "  
	cQuery += "				AND ANTERIOR.E5_SEQ < SE5.E5_SEQ "
	cQuery += "				AND	ANTERIOR.E5_TIPO NOT IN " + FormatIn(MVABATIM,"|")  
	cQuery += "				AND	ANTERIOR.E5_TIPO NOT IN " + FormatIn(MVPROVIS,cSepProv)
	cQuery += "				AND ANTERIOR.E5_TIPO NOT IN " + FormatIn(MV_CRNEG,cSerNeg) 
	cQuery += "				AND ANTERIOR.E5_RECPAG = 'R' "
	
	cQuery += "		 	AND (ANTERIOR.E5_MOTBX NOT IN ('FAT','IRF','PCC','LIQ','STP','DSD','ISS','INS') "
	cQuery += "			OR (ANTERIOR.E5_MOTBX='IRF' AND  ANTERIOR.E5_TIPO IN " + FormatIn(MVRECANT,cSepRec) + " ) ) AND "
	cQuery += "		NOT EXISTS ( "
	cQuery += "					SELECT A.E5_NUMERO "
	cQuery += "					FROM "+RetSqlName("SE5")+" A "
	cQuery += "					WHERE A.E5_FILIAL = ANTERIOR.E5_FILIAL  AND"
	cQuery +=	"						A.E5_PREFIXO	=	ANTERIOR.E5_PREFIXO AND "
	cQuery +=	"						A.E5_NUMERO	=	ANTERIOR.E5_NUMERO AND "
	cQuery +=	"						A.E5_PARCELA	=	ANTERIOR.E5_PARCELA AND "
	cQuery +=	"						A.E5_TIPO		=	ANTERIOR.E5_TIPO AND "
	cQuery +=	"						A.E5_CLIFOR	=	ANTERIOR.E5_CLIFOR AND "
	cQuery +=	"						A.E5_LOJA		=	ANTERIOR.E5_LOJA AND "
	cQuery +=	"						A.E5_SEQ		=	ANTERIOR.E5_SEQ AND "
	cQuery +=	"						A.E5_TIPODOC='ES' AND "
	cQuery +=	"						A.E5_RECPAG<>'R' AND "
	cQuery +=		"				A.D_E_L_E_T_<>'*')"
				
	cQuery += "			) ATG, "
	
	cQuery += "		( SELECT COUNT(*) LIQFAT "
	cQuery += "			FROM " + RetSqlName( "SE5" ) + " LIQFAT "
	cQuery += "			WHERE LIQFAT.D_E_L_E_T_ <> '*' "
	cQuery += "				AND LIQFAT.E5_SITUACA NOT IN ( 'C' , 'E' , 'X' ) "
	cQuery += "				AND LIQFAT.E5_TIPODOC <> 'ES' "
		
	cQuery += "				AND LIQFAT.E5_DATA >= SE1.E1_EMISSAO "			
	
	cQuery += "				AND LIQFAT.E5_FILIAL = SE5.E5_FILIAL "
	cQuery += "				AND LIQFAT.E5_PREFIXO = SE5.E5_PREFIXO "
	cQuery += "				AND LIQFAT.E5_NUMERO = SE5.E5_NUMERO "
	cQuery += "				AND LIQFAT.E5_PARCELA = SE5.E5_PARCELA "
	cQuery += "				AND LIQFAT.E5_TIPO = SE5.E5_TIPO "
	cQuery += "				AND LIQFAT.E5_CLIFOR = SE5.E5_CLIFOR "
	cQuery += "				AND LIQFAT.E5_LOJA = SE5.E5_LOJA "
	cQuery += "				AND LIQFAT.E5_RECPAG = SE5.E5_RECPAG "  
	
	cQuery += "				AND	LIQFAT.E5_TIPO NOT IN " + FormatIn(MVABATIM,"|")  
	cQuery += "				AND	LIQFAT.E5_TIPO NOT IN " + FormatIn(MVPROVIS,cSepProv)
	cQuery += "			AND LIQFAT.E5_RECPAG = 'R' "
	cQuery += "			AND LIQFAT.E5_MOTBX IN ('FAT','LIQ')  AND "

	cQuery += "		NOT EXISTS ( "
	cQuery += "					SELECT A.E5_NUMERO "
	cQuery += "					FROM "+RetSqlName("SE5")+" A "
	cQuery += "					WHERE A.E5_FILIAL = LIQFAT.E5_FILIAL  AND"
	cQuery +=	"						A.E5_PREFIXO	=	LIQFAT.E5_PREFIXO AND "
	cQuery +=	"						A.E5_NUMERO	=	LIQFAT.E5_NUMERO AND "
	cQuery +=	"						A.E5_PARCELA	=	LIQFAT.E5_PARCELA AND "
	cQuery +=	"						A.E5_TIPO		=	LIQFAT.E5_TIPO AND "
	cQuery +=	"						A.E5_CLIFOR	=	LIQFAT.E5_CLIFOR AND "
	cQuery +=	"						A.E5_LOJA		=	LIQFAT.E5_LOJA AND "
	cQuery +=	"						A.E5_SEQ		=	LIQFAT.E5_SEQ AND "
	cQuery +=	"						A.E5_TIPODOC='ES' AND "
	cQuery +=	"						A.E5_RECPAG<>'R' AND "
	cQuery +=	"				A.D_E_L_E_T_<>'*')"
				
	cQuery += "			) LIQFAT, "
	
	cQuery += "	SE5.R_E_C_N_O_ RECNOSE5 
	cQuery += " FROM " + RetSqlName( "SE5" ) + " SE5 " 
	
	cQuery += " INNER JOIN " + RetSqlName( "SE1" ) + " SE1 "
	cQuery += " 	ON SE1.E1_FILIAL = SE5.E5_FILIAL AND SE1.E1_PREFIXO = SE5.E5_PREFIXO AND SE1.E1_NUM = SE5.E5_NUMERO "
	cQuery += "      AND SE1.E1_PARCELA = SE5.E5_PARCELA "
	cQuery += " 		AND SE1.E1_TIPO = SE5.E5_TIPO AND SE1.E1_CLIENTE = SE5.E5_CLIFOR AND SE1.E1_LOJA = SE5.E5_LOJA "
	cQuery += " 	 AND SE1.D_E_L_E_T_ <> '*' "
	If !IsInCallStack("fA070Tit") .and. !IsInCallStack("fA200Ger")
		cQuery += "    AND E1_NUMBOR = '"+Space(TamSX3("E1_NUMBOR")[1])+"' "
	EndIf
	
	cQuery += " INNER JOIN " + RetSqlName( "SED" ) + " SED ON "
	If !Empty(FWFilial("SE1")) .And. !Empty(FWFilial("SED"))
		cQuery += " SE1.E1_FILIAL = SED.ED_FILIAL AND "
	Else
		cQuery += " SED.ED_FILIAL = '" + xFilial( "SED" , cFilOrig ) + "' AND "
	EndIf
	
	cQuery += "  SE1.E1_NATUREZ = SED.ED_CODIGO AND "

	cQuery += "  SED.ED_CALCIRF = 'S' AND SED.D_E_L_E_T_ <> '*' "

	cQuery += "		LEFT JOIN "+ RetSqlName( "SEA" ) + " SEA ON " 
	
	If !Empty(FWFilial("SE1")) .And. !Empty(FWFilial("SEA"))
		cQuery += " SE1.E1_FILIAL = SEA.EA_FILIAL AND "
	EndIf 
	cQuery += "			SE1.E1_NUMBOR = SEA.EA_NUMBOR AND SE1.E1_PREFIXO = SEA.EA_PREFIXO "
	cQuery += "			AND SE1.E1_NUM = SEA.EA_NUM "
	cQuery += "			AND SE1.E1_CLIENTE = SEA.EA_FORNECE "
	cQuery += "			AND SE1.E1_LOJA = SEA.EA_LOJA "
	cQuery += "			AND SE1.E1_PARCELA = SEA.EA_PARCELA "
	cQuery += "			AND SE1.E1_TIPO = SEA.EA_TIPO "
	cQuery += "			AND SEA.EA_CART = 'R' AND SEA.D_E_L_E_T_ <> '*' "		

	cQuery += " WHERE E5_FILIAL IN (" + cFiliais 
	cQuery += ") AND "		
	
	If Len(aCliFor) > 0  
		//Verificar determinados clientes (raiz do CNPJ)
		cQuery += "( " 	
		For nKco := 1 to Len(aCliFor) 
			cQuery += "(E5_CLIFOR ='"   + aCliFor[nKco,1]  + "' AND " 	
			cQuery += "E5_LOJA='"       + aCliFor[nKco,2]  + "') OR "
		Next nKco		
		//Retiro o ultimo OR
		cQuery := Left( cQuery, Len( cQuery ) - 4 ) 
		cQuery += ") AND " 	
	Else  //Apenas o cliente Atual
		cQuery += "E5_CLIFOR='"+ cCodigo+ "' AND " 	
		If lLojaAtu  //Considero apenas a loja atual
			cQuery += "E5_LOJA='"+cLoja+ "' AND "
		EndIf
	Endif
	
	cQuery += "	E5_DATA = '"		+ DToS( dRef )      + "' AND "
	cQuery += "	E5_TIPO NOT IN " + FormatIn(MVABATIM,"|") + " AND "
	cQuery += "	E5_TIPO NOT IN " + FormatIn(MVPROVIS,cSepProv) + " AND "
	
	If lBQ10925 .or. lFina330
		cQuery += "	E5_TIPO NOT IN " + FormatIn(MVRECANT,cSepRec) + " AND "
	EndIf
	
	If !lJurMulDes //Desconsidero baixas onde foi baixado somente o valor da Multa e Juros. 
		cQuery += "	E5_TIPODOC NOT IN ('MT') AND "
		cQuery += "	E5_TIPODOC NOT IN ('JR') AND "
		cQuery += "	(E5_VALOR <> SE5.E5_VLMULTA OR SE5.E5_VLMULTA = 0) AND "
		cQuery += "	(E5_VALOR <> SE5.E5_VLJUROS OR SE5.E5_VLJUROS = 0) AND "
	EndIf
	
	cQuery += "	E5_TIPO NOT IN " + FormatIn(MV_CRNEG,cSerNeg)  + " AND "
	cQuery += "	E5_RECPAG = 'R' AND "
	
	cQuery += "		(E5_MOTBX NOT IN ('FAT','IRF','PCC','LIQ','STP','DSD','ISS','INS') "
		
	cQuery += "			OR (E5_MOTBX='IRF' AND  E5_TIPO IN " + FormatIn(MVRECANT,cSepRec) + " ) ) AND "
	
	cQuery += "	E5_SITUACA NOT IN ( 'C' , 'E' , 'X' ) AND "
	cQuery += "SE5.D_E_L_E_T_ <> '*' "                                             
	cQuery += "AND NOT EXISTS ( "
	cQuery += "SELECT A.E5_NUMERO "
	cQuery += "FROM "+RetSqlName("SE5")+" A "
	cQuery += "WHERE A.E5_FILIAL IN ("+ cFiliais
	cQuery += ") AND "	
	cQuery +=		"A.E5_PREFIXO=SE5.E5_PREFIXO AND "
	cQuery +=		"A.E5_NUMERO=SE5.E5_NUMERO AND "
	cQuery +=		"A.E5_PARCELA=SE5.E5_PARCELA AND "
	cQuery +=		"A.E5_TIPO=SE5.E5_TIPO AND "
	cQuery +=		"A.E5_CLIFOR=SE5.E5_CLIFOR AND "
	cQuery +=		"A.E5_LOJA=SE5.E5_LOJA AND "
	cQuery +=		"A.E5_SEQ=SE5.E5_SEQ AND "
	cQuery +=		"A.E5_TIPODOC='ES' AND "
	cQuery +=		"A.E5_RECPAG<>'R' AND "
	cQuery +=		"A.D_E_L_E_T_<>'*')"
	
	cQuery += " ORDER BY RECNOSE5"

EndIf

cQuery := ChangeQuery( cQuery ) 

If Select(cAliasQry) > 0
	( cAliasQRY )->( dbCloseArea() )
Endif			

dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), cAliasQry, .F., .T. )

While !( cAliasQRY )->( Eof())			
			
	If lIRPJBaixa .And. lMotBxMBco              
		If !Fa080MovBc((cAliasQRY)->E5_MOTBX)
			(cAliasQRY)->(DbSkip())
			Loop
		Endif
	Endif

	nBSEIrf	:= IIF(!Empty((cAliasQRY)->E1_BASEIRF),(cAliasQRY)->E1_BASEIRF, (cAliasQRY)->E1_VALOR)
	
	IF lIRPJBaixa
		nImpRetEmi    := 0
		nSaldo 		:= (cAliasQRY)->E1_SALDO
		lLiqFat		:= (!Empty((cAliasQRY)->E1_FATURA) .Or. !Empty((cAliasQRY)->E1_NUMLIQ))
		
		nValTit 		:= (cAliasQRY)->E1_VALOR
		If !lCalcIssBx
			nImpRetEmi := (cAliasQRY)->E1_ISS
		EndIf 
		If !lPCCBaixa
			nImpRetEmi += (cAliasQRY)->(E1_PIS+E1_COFINS+E1_CSLL)
		EndIf
		If !lInssBx
			nImpRetEmi += (cAliasQRY)->E1_INSS
		EndIf
		
		IF cCart=="R"
			nValTit -= nImpRetEmi
		EndIf
		
		nVret := IIF(lPccBaixa .And. (cAliasQRY)->E5_PRETPIS <> "1", (cAliasQRY)->(E5_VRETPIS+E5_VRETCOF+E5_VRETCSL), 0)
		nVret += IIF(lCalcIssBx , (cAliasQRY)->E5_VRETISS, 0)
		nVret += IIF(lIRPJBaixa .And. (cAliasQRY)->E5_PRETIRF <> "1", (cAliasQRY)->E5_VRETIRF, 0)
		nVret += IIF(lInssBx .And. (cAliasQRY)->E5_PRETINS <> "1", (cAliasQRY)->E5_VRETINS, 0)
		
		aArea	:= GetArea()
		If SE1->(dbSeek(xFilial("SE1")+( cAliasQRY )->E5_PREFIXO + ( cAliasQRY )->E5_NUMERO + ( cAliasQRY )->E5_PARCELA+"AB-"+( cAliasQRY )->E5_CLIFOR + ( cAliasQRY )->E5_LOJA))
			nAbat	:= SE1->E1_VALOR
		EndIf
		RestArea(aArea)
			
		//Baixas que não atingiu o mínimo, mesmo dia ou Baixa de Faturas com Impostos na Baixa que já foram retidos
		If nSaldo == 0 .And. (cAliasQRY)->ATG == 0  .And. ( (!lLiqFat .And. (nBSEIrf == (( cAliasQRY )->E5_VALOR+nImpRetEmi+nVret) ) .Or. ;
		(cAliasQRY)->E5_PRETIRF == "1" ) .Or. 	(lLiqFat .And. nValTit == (( cAliasQRY )->E5_VALOR+nVret))  ) 
			nBaseIrf := nBSEIrf
		//Baixas Parciais de títulos que geram Liquidações/Faturas
		ElseIf nSaldo == 0 .And. !lLiqFat  .And. ( cAliasQRY )->LIQFAT > 0 
			nBaseIrf := nBSEIrf - ( cAliasQRY )->E5_VALOR  
		//Recomposição de saldo de rotinas que utilizaram as rotinas de baixas.
		ElseIf nSaldo == 0 .And. !lLiqFat .AND. IIF(cCart=="R",(( cAliasQRY )->E1_VALOR == ( cAliasQRY )->E1_BASEIRF), .T.)
		 	If cCart=="R" .and. nImpRetEmi > 0 .and. ( cAliasQRY )->E1_VALOR == ( cAliasQRY )->E5_VALOR + nAbat + nImpRetEmi // baixa total
				nBaseIrf := nBSEIrf - (( cAliasQRY )->E5_VALOR + nAbat + nImpRetEmi )
			ElseIf cCart=="R" .and. nImpRetEmi > 0 .and. ( cAliasQRY )->E1_VALOR <> ( cAliasQRY )->E5_VALOR + nAbat + nImpRetEmi // baixa parcial
				aBaixa := Sel070Baixa( "VL /V2 /BA /RA /CP /LJ /"+MV_CRNEG,( cAliasQRY )->E5_PREFIXO, ( cAliasQRY )->E5_NUMERO, ( cAliasQRY )->E5_PARCELA, ( cAliasQRY )->E5_TIPO,,,( cAliasQRY )->E5_CLIFOR,( cAliasQRY )->E5_LOJA,,,,)//procuro as baixas deste titulo
				//Exibe na tela de Cancelamento as baixas na ordem que foram feitas
				aSort(aBaixa,,,{|x,y| SubStr(x,Len(x)-1,Len(x)) < SubStr(y,Len(y)-1,Len(y))})
				If Len(aBaixa) > 1 //somente soma os impostos na emissao caso for a ultima baixa
					If (( cAliasQRY )->E5_PREFIXO+" "+( cAliasQRY )->E5_NUMERO+Iif(Len(( cAliasQRY )->E5_NUMERO)==TamSX3("E5_NUMERO")[1],Space(TamSX3("E5_NUMERO")[1]),"")+" "+( cAliasQRY )->E5_PARCELA+" "+( cAliasQRY )->E5_TIPO+" "+( cAliasQRY )->E5_CLIFOR+" "+( cAliasQRY )->E5_LOJA+" "+DTOC(STOD(( cAliasQRY )->E5_DATA))+" "+Transf(( cAliasQRY )->E5_VALOR,"@E 9999,999,999.99")+"   "+( cAliasQRY )->E5_SEQ)  == aBaixa[Len(aBaixa)]
						nBaseIrf := nBSEIrf - (( cAliasQRY )->E5_VALOR + nAbat + nImpRetEmi )
					Else
						If nBSEIrf <> (cAliasQRY)->E5_VALOR .And. Empty( (cAliasQRY)->E5_PRETIRF ) .And. Empty( (cAliasQRY)->E5_VRETIRF ) .And. (cAliasQRY)->E5_VALOR < nBSEIrf
							nBaseIrf := ( cAliasQRY )->E5_VALOR
						Else
							nBaseIrf := nBSEIrf - ( cAliasQRY )->E5_VALOR
						EndIf 
					EndIf
				EndIf
			Else
				nBaseIrf := nBSEIrf - (( cAliasQRY )->E5_VALOR + nAbat + nImpRetEmi )
			EndIf
		ElseIf nSaldo == 0 .And. cCart=="R" .and. ( cAliasQRY )->E1_VALOR <> ( cAliasQRY )->E1_BASEIRF
			nBaseIrf := nBSEIrf
		Else
			nValor := ( cAliasQRY )->E5_VALOR
			If nSaldo > 0 
				nValor += IIF(lLiquido, nVret, 0)			
			EndIf
							
			nBaseIrf := nValor 
		EndIf
	Else
		nBaseIrf := nBSEIrf
	EndIf
	
	// Percentual IRRF
	nPercIRF := GetPerIRF((cAliasQRY)->E1_NATUREZ,(cAliasQRY)->E1_ORIGEM,cCart,(cAliasQRY)->RECNOSE1) 	
		
	//Total Calculado	
	If !((FwIsInCallStack("A460Grava") .and. FwIsInCallStack("FA040Natur") ) .and. ;
				SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO+SE1->E1_CLIENTE+SE1->E1_LOJA == (cAliasQRY)->E1_PREFIXO+(cAliasQRY)->E1_NUM+(cAliasQRY)->E1_PARCELA+(cAliasQRY)->E1_TIPO+(cAliasQRY)->E1_CLIENTE+(cAliasQRY)->E1_LOJA )
		If (cAliasQRY)->ED_CALCIRF == "S" .and. SA1->A1_RECIRRF == '1'
			nTCalcIrf += Round((nBaseIrf * nPercIRF / 100),2)
		EndIf
	EndIf
	
	//Total Retido
	IF lIRPJBaixa
		If (cAliasQRY)->E5_PRETIRF $ "3|4|5|7" .Or. (EMPTY((cAliasQRY)->E5_PRETIRF) .And.  (cAliasQRY)->E5_VRETIRF > 0)
			nTotRtIrf		+= (cAliasQRY)->E5_VRETIRF
		EndIf	
	EndIf
	
	(cAliasQRY)->(DbSkip())
EndDo

// Tratamento de retenção de IRRF via borderô de impostos.
If lIRPJBaixa
  		
	cQuery	:=	"SELECT E1_VALOR,	E1_PIS,E1_COFINS,E1_CSLL,E1_IRRF,E1_SABTPIS,E1_SABTCOF,E1_SABTCSL,E1_SALDO,E1_TIPOLIQ,"
	cQuery	+=	"	E1_PREFIXO,E1_NUM,	E1_PARCELA,E1_TIPO,E1_CLIENTE,E1_LOJA,E1_NATUREZ,E1_MOEDA,E1_TXMOEDA,E1_VENCREA, "
	cQuery += "SED.ED_CALCIRF , SED.ED_PERCIRF, SE1.E1_NUMLIQ,SE1.E1_FATURA,"				
	cQuery += " SE1.E1_BASEIRF, E1_ORIGEM, "
	cQuery += "	SE1.R_E_C_N_O_ RECNO FROM "
	cQuery += RetSqlName( "SE1" ) + " SE1 " 
	cQuery += " INNER JOIN " + RetSqlName( "SED" ) + " SED ON "
	
	If !Empty(FWFilial("SE1")) .And. !Empty(FWFilial("SED"))
		cQuery += " SE1.E1_FILIAL = SED.ED_FILIAL AND "
	Else
		cQuery += " SED.ED_FILIAL = '" + xFilial( "SED" , cFilOrig ) + "' AND "
	EndIf
	
	cQuery += "  SE1.E1_NATUREZ = SED.ED_CODIGO AND "
	cQuery += "  SED.ED_CALCIRF = 'S' AND SED.D_E_L_E_T_ <> '*' "
	cQuery += "  INNER JOIN "+ RetSqlName( "SEA" ) + " SEA ON " 
  
  		If !Empty(FWFilial("SE1")) .And. !Empty(FWFilial("SEA"))
		cQuery += " SE1.E1_FILIAL = SEA.EA_FILIAL AND "
 	 	EndIf 
  
  		cQuery += "   SE1.E1_NUMBOR = SEA.EA_NUMBOR AND SEA.EA_CART = 'R' AND SEA.D_E_L_E_T_ <> '*' "		
	cQuery += "		WHERE E1_FILIAL IN ("+ cFiliais		
	cQuery += "		) AND "		

	If Len(aCliFor) > 0  
		//Verificar determinados fornecedores (raiz do CNPJ)
		cQuery += "( " 	
		For nKco := 1 to Len(aCliFor) 
			cQuery += "(E1_CLIENTE ='"   + aCliFor[nKco,1]  + "' AND " 	
			cQuery += "E1_LOJA='"       + aCliFor[nKco,2]  + "') OR "
		Next nKco		
		
		cQuery := Left( cQuery, Len( cQuery ) - 4 ) 
		cQuery += ") AND " 	
	Else  //Apenas o Fornecedor Atual
		cQuery += "E1_CLIENTE='"+ cCodigo+ "' AND " 	
		If lLojaAtu  //Considero apenas a loja atual
			cQuery += "E1_LOJA ='"+cLoja+ "' AND "
		EndIf
	Endif
	If !lFina061 .And. !Empty(SE1->E1_NUMBOR)   //Não considera o título posicionado que está sendo baixado pelo FINA070/110.
		cQuery += " NOT (E1_FILIAL = '"+SE1->E1_FILIAL+"' AND "
		cQuery += " E1_PREFIXO = '"+SE1->E1_PREFIXO+"' AND "
		cQuery += " E1_NUM = '"+SE1->E1_NUM+"' AND "
		cQuery += " E1_PARCELA = '"+SE1->E1_PARCELA+"' AND "
		cQuery += " E1_TIPO = '"+SE1->E1_TIPO+"' AND "
		cQuery += " E1_CLIENTE = '"+SE1->E1_CLIENTE+"' AND "
		cQuery += " E1_LOJA = '"+SE1->E1_LOJA+"') AND "
	EndIf

	If SEA->( FieldPos("EA_ORIGEM") ) > 0
		cQuery += " EA_ORIGEM = '" + PADR("FINA061",TamSX3("EA_ORIGEM")[1])  + "' AND "
	Endif
	cQuery += " 	E1_DATABOR = '" + DToS( dRef )      + "' "
	cQuery += "   AND E1_TIPO NOT IN " + FormatIn(MVPROVIS+"/"+MVRECANT+"/"+MV_CRNEG+"/"+MVENVBCOR,"/")
	cQuery += "	AND (E1_SALDO>0 OR E1_NUMBOR <> '"+Space(TamSX3("E1_NUMBOR")[1])+"')  "
	cQuery += " AND E1_PORTADO <> ' ' "  		
	
	If lFina061
		cQuery += "AND (SE1.R_E_C_N_O_ < "+alltrim(STR(SE1->(RECNO())))+" OR 	"
		cQuery += " SE1.E1_NUMBOR <> '"+SE1->E1_NUMBOR+"' )  "
	Endif
	
	cQuery += /*" AND E1_APLVLMN <> '2'*/" AND "
	cQuery += " SE1.D_E_L_E_T_ <> '*' "
	
	cQuery := ChangeQuery( cQuery ) 

	If Select(cAliasQry) > 0
		( cAliasQRY )->( dbCloseArea() )
	Endif			
	
	dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), cAliasQry, .F., .T. )

	While !( cAliasQRY )->( Eof())	
		
		nSaldo 		:= (cAliasQRY)->E1_SALDO 
		//lLiqFat	:= (!Empty((cAliasQRY)->E1_FATURA) .Or. !Empty((cAliasQRY)->E1_NUMLIQ))
		
		nBaseIrf := IIF(!Empty((cAliasQRY)->E1_BASEIRF),(cAliasQRY)->E1_BASEIRF, (cAliasQRY)->E1_VALOR)
		
		
		nPercIRF := GetPerIRF((cAliasQRY)->E1_NATUREZ,(cAliasQRY)->E1_ORIGEM,cCart,(cAliasQRY)->RECNO) 
			
		If (cAliasQRY)->ED_CALCIRF == "S" .And. SA1->A1_RECIRRF == '1'
			nTCalcIrf += Round((nBaseIrf * nPercIRF / 100),2)
		EndIf
			
		//Total Retido
		If (cAliasQRY)->E1_IRRF > 0
			nTotRtIrf		+= (cAliasQRY)->E1_IRRF
		EndIf
		
		(cAliasQRY)->(DbSkip())
	EndDo
EndIF

If Select(cAliasQry) > 0
	( cAliasQRY )->( dbCloseArea() )
Endif

nIrrf := Round(nTCalcIrf - nTotRtIrf,2)

aDados[1] := nIrrf

SE2->(RestArea(aArSE2))
SE1->(RestArea(aArSE1))
SE5->(RestArea(aArSE5))
RestArea(aAreaAt)

Return aDados

//-------------------------------------------------------------------
/*/{Protheus.doc}GetPerIRF
Verifica o percentual de cálculo do IRRF

@param cNatur - Codigo da Natureza
@param cOriTit - Origem do título
@param cCart - Carteira P = Pagar, R = Receber
@param nRecno - Recno do registro posicionado
@param lReadSED - Valida percentual da NATUREZA(SED)

@return nRet - Retorna o Percentual do Imposto

@author Leonardo Castro
@since  23/02/2016
/*/
//-------------------------------------------------------------------

Function GetPerIRF(cNatur,cOriTit,cCart,nRecno,lReadSED) 

Local nCalcIrf	:= 0
Local nRet		:= 0
Local nBaseIrf	:= 0
Local aArea   	:= GetArea()
Local aAreaSA1  := SA1->(GetArea())
Local aAreaSA2  := SA2->(GetArea()) 
Local aAreaSE2  := SE2->(GetArea())
Local aAreaSE1  := SE1->(GetArea()) 
Local aAreaSED  := SED->(GetArea())
Local lIRPJBaixa	:= IIF(cCart == "P", SA2->A2_CALCIRF == "2", FIrPjBxCr() )
Local lFatCom		:= AllTrim( cOriTit ) $ "MATA461|MATA460|MATA103|MATA100|FINA631" .Or. FwIsInCallStack("MAPVLNFS") .Or. FwIsInCallStack("MATA103")

Default cOriTit	:= " "
DeFault cCart	:= " "
Default lReadSED := .F.

// Tratamento especifico para a geração do Registro de Fatura (FINA290)
// Devera pegar os indices da natureza
If lReadSED
	lFatCom := .F.
EndIf

DbSelectArea("SED")
SED->(DbSetOrder(1))
SED->(DbSeek(xFilial("SED")+cNatur))

If lFatCom	// Origem do Titulo do Faturamento ou Compras
	If cCart == "P"
		SE2->(DbGoto(nRecno))
		If SE2->E2_IRRF > 0 .And. lIRPJBaixa
			nCalcIrf	:= SE2->E2_IRRF
			nBaseIrf	:= SE2->E2_BASEIRF
		Endif
	Elseif cCart == "R"
		SE1->(DbGoto(nRecno))
		If SE2->E2_IRRF > 0 .And. lIRPJBaixa
			nCalcIrf	:= SE1->E1_IRRF
			nBaseIrf	:= SE1->E1_BASEIRF
		Endif
	Endif
Endif

If lFatCom	// Origem do Titulo do Faturamento ou Compras
  If ValType(nCalcIrf) == "N"
	nRet	:= ((nCalcIrf / nBaseIrf)*100)
  Endif
Else
	If SED->ED_PERCIRF > 0
		nRet	:= SED->ED_PERCIRF
	Endif
Endif	

RestArea(aArea)
RestArea(aAreaSED)
If cCart == "P"
	RestArea(aAreaSE2)
	RestArea(aAreaSA2)
Else
	RestArea(aAreaSE1)
	RestArea(aAreaSA1)
Endif
	
Return nRet	

//-------------------------------------------------------------------
/*/{Protheus.doc}LenCmpTitP
Retorna o tamanho do inicío do campo TITPAI,
sem contar com fornecedor/cliente e loja

@param cCart - Carteira da movimentação, pagar ou receber
@param lCnsdrTipo - Considera o tipo no tamanho

@return nTamanho - Tamanho do início do campo

@author Daniel Mendes
@since  12/04/2016
/*/
//-------------------------------------------------------------------
Static Function LenCmpTitP( cCart , lCnsdrTipo )
Local nTamanho   := 0
Local cPrfxAlias := ""

cPrfxAlias := Iif( cCart == "P" , "E2_" , "E1_" )
nTamanho   := TamSX3( cPrfxAlias + "PREFIXO" )[ 1 ] + TamSX3( cPrfxAlias + "NUM" )[ 1 ] + TamSX3( cPrfxAlias + "PARCELA" )[ 1 ] + Iif( lCnsdrTipo , TamSX3( cPrfxAlias + "TIPO" )[ 1 ] , 0 )
nTamanho   += 1//Soma um para pegar o próximo caractere

Return nTamanho
