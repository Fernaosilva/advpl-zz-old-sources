#INCLUDE "PROTHEUS.CH"
#INCLUDE "FINXIMP.CH"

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
							If FieldPos("CCR_FATOR") > 0 .And. FieldPos("CCR_OPERAC") > 0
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

Function newMinPcc(dRef, nValor,cNatur,cCart,cCliFor, nIss, nIns, nIrf, lMin, lReadSED,aBases, nTxMoeda, lIgnrOrg )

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
Local lEmpPublic	:= SuperGetMv("MV_ISPPUBL" ,.T.,"2") == "1" .and. cCart == "P" 
Local lPCCBaixa		:= IIF(cCart == "P", SuperGetMv("MV_BX10925",.T.,"2") == "1", SuperGetMv("MV_BR10925",.T.,"2") == "1")
Local lCalcIssBx	:= IIF(cCart == "P",IsIssBx("P"),SuperGetMV("MV_MRETISS",.T.,"1") == "2")
Local lIRPFBaixa	:= .F.
Local lInssBx		:= SuperGetMv("MV_INSBXCP",.F.,"2") == "1"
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
Local cRetCli		:= ""
Local lPls		:= FwIsInCallStack("plstose1")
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
Local lFatuComp	:= .F.
Local nParciais	:= 0 
Local nValPis	:= 0
Local nValCof	:= 0
Local nValCsl	:= 0
Local aDadosBx	:= Array(8) 
Local nBaseCofins 	:= 0
Local nBaseCsll   	:= 0
Local nBasePis    	:= 0
Local lContinua		:= .T.
Local lDocEnt		:= FwIsInCallStack("MATA103")
Local lSum			:= .T.
Default nIss		:= 0
Default nIns		:= 0
Default nIrf		:= 0
Default dRef    	:= dDatabase
Default nValor  	:= 0 
Default lMin		:= .T.
Default lReadSED	:= .F.
Default aBases	:= {}
Default nTxMoeda	:= IF(cCart == "P", If(SE2->E2_MOEDA > 1, If(SE2->E2_TXMOEDA > 0, SE2->E2_TXMOEDA,RecMoeda(dRef,SE2->E2_MOEDA)),0),0)
Default lIgnrOrg	:= .F.
          
If lPls
     If Len(aBases) >= 5
        //aBases[1]							// Base IRRF
        nBaseCofins := aBases[2]            // Base Cofins
        //aBases[3]            				// Base Iss
		nBaseCsll   := aBases[4]			// Base Csll
		nBasePis    := aBases[5]            // Base Pis
		//aBases[6]            				// Base Inss
     Endif
Endif

aFill(aDadosRef, 0)
aDadosRef[1] := .F.

DbSelectArea("SED")
SED->(DbSetOrder(1))
If SED->(DbSeek(xFilial("SED")+cNatur))
	If SED->ED_CALCPIS <> "S" .and.  SED->ED_CALCCOF <> "S" .and. SED->ED_CALCCSL <> "S"
		lContinua := .F. 
		aDadosRef[1] := .T.
	EndIf
EndIf

If cPaisLoc == "BRA" .And. dRef >= cToD("22/06/2015") .And. !lEmpPublic .and. lContinua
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
		If cRetCli == "2"
			lVerMin := .F.
		ElseIf cRetCli == "3"
			lRecCsl := lRecCof := lRecPis := .F.
		EndIf
	EndIf
	
	If AllTrim(cTipoPes) <> "F"
		
		If FwIsInCallStack("FA280Baixa") .Or. (FwIsInCallStack("A460Grava") .and. !(FwIsInCallStack("FA040Natur") .And. (M->E1_TIPO $ MVRECANT .Or. !lPCCBaixa) )) .or. FwIsInCallStack("A565Grava") .or. FwIsInCallStack("fA290Aut")
			lVerMin	:= .F.
		EndIf
		
		If cCart == "P"	
			aPercPcc := GetPerPCC(cNatur,IIF(lEmissao,M->E2_ORIGEM, SE2->E2_ORIGEM),cCart,SE2->(RECNO()),lReadSED, dRef) 
		Else		
			aPercPcc := GetPerPCC(cNatur,IIF(lEmissao,M->E1_ORIGEM, SE1->E1_ORIGEM),cCart,SE1->(RECNO()),lReadSED) 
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
				
					
					If nValor == xMoeda(SE2->E2_BASEPIS,SE2->E2_MOEDA,1,dRef,3,nTXMOEDA)
						nValPis := xMoeda(SE2->E2_BASEPIS,SE2->E2_MOEDA,1,dRef,3,nTXMOEDA)
						nValCof := xMoeda(SE2->E2_BASECOF,SE2->E2_MOEDA,1,dRef,3,nTXMOEDA)
						nValCsl := xMoeda(SE2->E2_BASECSL,SE2->E2_MOEDA,1,dRef,3,nTXMOEDA)
					Else
						aDadosBx := retBxTit(cCart,SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,SE2->E2_TIPO,SE2->E2_FORNECE,SE2->E2_LOJA,"01","")
						nParciais := aDadosBx[1]
						
						nValPis := nValCof := nValCsl := nValor
						
						If nValPis + nParciais > SE2->E2_BASEPIS // se o valor baixado já atingiu o valor base
							nValPis := xMoeda(SE2->E2_BASEPIS - nParciais,SE2->E2_MOEDA,1,dRef,3,nTXMOEDA)
							nValPis := IIF(nValPis > 0, nValPis, 0)
						EndIf
						
						If nValCof + nParciais > SE2->E2_BASECOF // se o valor baixado já atingiu o valor base
							nValCof := xMoeda(SE2->E2_BASECOF - nParciais,SE2->E2_MOEDA,1,dRef,3,nTXMOEDA)
							nValCof := IIF(nValCof > 0, nValCof, 0)
						EndIf
						
						If nValCsl + nParciais > SE2->E2_BASECSL // se o valor baixado já atingiu o valor base
							nValCsl := xMoeda(SE2->E2_BASECSL - nParciais,SE2->E2_MOEDA,1,dRef,3,nTXMOEDA)
							nValCsl := IIF(nValCsl > 0, nValCsl, 0)
						EndIf
					Endif 

				EndIf
			EndIf			
		EndIf	
		
		If lRoundPis //Trunco ou arredondo o valor de PIS conforme o parâmetro MV_RNDPIS	
			If nBasePis > 0
				nPis := Round( nBasePis * (nPercPIS / 100),2)
			Else
				nPis := Round((Iif(nValPis > 0 .and. nValor<>nValPis .and. cCart == "P",nValPis, nValor) * (nPercPIS / 100)),2)
			Endif
		Else
			If nBasePis > 0
				nPis := Round( nBasePis * (nPercPIS / 100),2)
			Else
				nPis := NoRound((Iif(nValPis > 0 .and. nValor<>nValPis .and. cCart == "P",nValPis, nValor) * (nPercPIS / 100)),2)
			Endif
		Endif
		If lRoundCof //Trunco ou arredondo o valor de COFINS conforme o parâmetro MV_RNDCOF
			If nBaseCofins > 0
				nCof := Round( nBaseCofins * (nPercCOF / 100),2)
			Else
				nCof := Round((Iif(nValCof > 0 .and. nValor<>nValCof .and. cCart == "P",nValCof, nValor) * (nPercCOF / 100)),2)
			Endif
		Else
			If nBaseCofins > 0
				nCof := Round( nBaseCofins * (nPercCOF / 100),2)
			Else
				nCof := NoRound((Iif(nValCof > 0 .and. nValor<>nValCof .and. cCart == "P",nValCof, nValor) * (nPercCOF / 100)),2)
			Endif
		Endif
		If lRoundCsl //Trunco ou arredondo o valor de CSLL conforme o parâmetro MV_RNDCSL
			If nBaseCSLL > 0
				nCsl := Round( nBaseCSLL * (nPercCSL / 100),2)
			Else
				nCsl := Round((Iif(nValCsl > 0 .and. nValor<>nValCsl .and. cCart == "P",nValCsl, nValor) * (nPercCSL / 100)),2)
			Endif
		Else          
			If nBaseCSLL > 0
				nCsl := Round( nBaseCSLL * (nPercCSL / 100),2)
			Else
				nCsl := NoRound((Iif(nValCsl > 0 .and. nValor<>nValCsl .and. cCart == "P",nValCsl, nValor) * (nPercCSL / 100)),2)
			Endif
		Endif
		
		// Ver recalculo de PCC com baixas parciais e mudança de aliquota.
		If !lVerCalc .And. lVerMin .And.  (lBaixa .Or. lEmissao .Or. lFatCom) .and. !lPls
			If cCart == "P"
				If lEmissao .And. !lFatCom
					aDadosPar := SumDay(cCart,xFilial("SE2"),M->E2_FORNECE,M->E2_LOJA,M->E2_TIPO,dRef,cFilAnt)
				Else	
					aDadosPar := SumDay(cCart,SE2->E2_FILIAL,SE2->E2_FORNECE,SE2->E2_LOJA,SE2->E2_TIPO,dRef,SE2->E2_FILORIG)
				EndIf
			Else
				If lEmissao .And. !lFatCom
					aDadosPar := SumDay(cCart,xFilial("SE1"),M->E1_CLIENTE,M->E1_LOJA,M->E1_TIPO,dRef,cFilAnt)
				Else	
					aDadosPar := SumDay(cCart,SE1->E1_FILIAL,SE1->E1_CLIENTE,SE1->E1_LOJA,SE1->E1_TIPO,dRef,SE1->E1_FILORIG)
				EndIf
			EndIf
			If lDocEnt
				If (!Empty(aDadosPar[1]) .And. (aDadosPar[1] < 0 .Or.  aDadosPar[2] < 0 .Or.  aDadosPar[3] < 0 )) 
					lSum := .F.
				EndIf
			EndIF
			If lSum
				nPis 		+= aDadosPar[1] 
				nCof 		+= aDadosPar[2]
				nCsl 		+= aDadosPar[3]
				lVerMin 	:= aDadosPar[4]
			EndIF
			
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
		EndIf
		aDadosRef[1] := .T.
		
		//Garanto que não vai tentar reter um valor maior que o saldo do título.
		If !lVerCalc .And. (lBaixa .Or. lEmissao .Or. lFatCom)  .And. (nCsl+nCof+nPis) > 0
		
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
Local lCalcIssBx	:=	IsIssBx("P")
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
Local lFina241	:= FwIsInCallStack("F241Impost") 
Local nPerPis		:= 0
Local nPerCof		:= 0
Local nPerCsl		:= 0
Local aPercPcc	:= Array(3)
Local nDif			:= 0
Local lRecCof		:= .F.
Local lRecCsl		:= .F.
Local lRecPis		:= .F.
Local lPrimBx		:= SE2->E2_SALDO == SE2->E2_VALOR //indica que é a primeira baixa do título

Afill(aDadosBx, 0)

DbSelectArea("SA2")
SA2->(DbSetOrder(1))
SA2->(DbSeek(xFilial("SA2")+cFornece))

lIRPFBaixa := IIf( ! Empty( SA2->( FieldPos( "A2_CALCIRF" ) ) ), SA2->A2_CALCIRF == "2", .F.) .And. ;
              IIf( ! Empty( SED->( FieldPos( "ED_CALCIRF" ) ) ), Posicione("SED",1,xfilial("SED") + SE2->(E2_NATUREZ),"ED_CALCIRF") = "S", .F.) .And. ;
				 !Empty( SE2->( FieldPos( "E2_VRETIRF" ) ) ) .And. !Empty( SE2->( FieldPos( "E2_PRETIRF" ) ) ) .And. ;
				 !Empty( SE5->( FieldPos( "E5_VRETIRF" ) ) ) .And. !Empty( SE5->( FieldPos( "E5_PRETIRF" ) ) )         


If SE2->E2_MOEDA == 1 .OR. lPrimBx

	//Tratamento para ajustar a base, quando o valor estiver retido apenas na primeira parcela
	If lPCCBaixa .And. (!SuperGetMv("MV_RATPIS", .F., .T.) .Or. !SuperGetMv("MV_RATCOF", .F., .T.) .Or. !SuperGetMv("MV_RATCSLL", .F., .T.))
		lRecPis := SA2->A2_RECPIS == "2" //Não
		lRecCof := SA2->A2_RECCOFI == "2" //Não
		lRecCsl := SA2->A2_RECCSLL == "2" //Não
		
		DbSelectArea("SED")
		SED->(DbSetOrder(1))
		SED->(DbSeek(xFilial("SED")+SE2->E2_NATUREZ))
		
		nPerPis		:= SED->ED_PERCPIS
		nPerCof		:= SED->ED_PERCCOF
		nPerCsl		:= SED->ED_PERCCSL
		
		aPercPcc := GetPerPCC(SE2->E2_NATUREZ,SE2->E2_ORIGEM,"P",SE2->(RECNO()))
		
		If (aPercPcc[1]+aPercPcc[2]+aPercPcc[3]) > 0 .And. (nPerCsl+nPerCof+nPerCsl) > 0
			If (nPerPis < aPercPcc[1] .Or. nPerCof < aPercPcc[2] .Or. nPerCsl < aPercPcc[3])
				If lRecCsl .And. aPercPcc[3] > 0
					nDif := aPercPcc[3] / nPerCsl
				ElseIf lRecCof .And. aPercPcc[2] > 0
					nDif := aPercPcc[2] / nPerCof
				ElseIf lRecPis .And. aPercPcc[1] > 0
					nDif := aPercPcc[1] / nPerPis
				EndIf
			EndIf
		EndIf 
	EndIf 	
	
	If lPrimBx
		nSalTit := GetBsPccPg()
		If nDif > 0 .And. lLiqFat  
			nSalTit := nSalTit * nDif
		EndIf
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
				If lIRPFBaixa .And. IIF(SA2->A2_MINIRF == "2", nIrf > SuperGetMv("MV_VLRETIR",.t.,10) , .F.) 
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
		If nDif > 0 .And. lLiqFat
			nSalTit += (GetBsPccPg() * (nDif-1))
		EndIf
	EndIf
Else
	nSalTit:= BasePagMx(lIRPFBaixa)
Endif

Return nSalTit

//-------------------------------------------------------------------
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

Function retBxTit(cCart,cPref,cNum,cParc,cTipo,cCliFor,cLoja,cMoeda,cImp,dRef,lTodos)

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
Local lPCCBaixa	:= IIF(cCart == "P", SuperGetMv("MV_BX10925",.T.,"2") == "1", SuperGetMv("MV_BR10925",.T.,"2") == "1")
Local lCalcIssBx	:= IIF(cCart == "P",IsIssBx("P"),SuperGetMV("MV_MRETISS",.T.,"1") == "2")
Local lLiquido	:= IIF(cCart == "P", SuperGetMv("MV_BP10925",.F., "1") == "2", SuperGetMv("MV_BP10925",.F., "1") == "2" ) // Default (Bruto)
Local lBorde		:= FwIsInCallStack("Fa061Borde") .Or. FwIsInCallStack("F241Impost")

DEFAULT cCart	  := ""
DEFAULT cPref   := ""
DEFAULT cNum    := ""
DEFAULT cParc   := ""
DEFAULT cTipo   := ""
DEFAULT cCliFor := ""
DEFAULT cLoja   := ""
DEFAULT cMoeda  := "01"
DEFAULT cImp	  := "IRF"
DEFAULT dRef	  := CtoD("//")
DEFAULT lTodos  := .F.

Afill(aDadosBx, 0)
lRef := !Empty(dRef)

cQuery += " SELECT SE5.E5_FILIAL,SE5.E5_PREFIXO,SE5.E5_NUMERO,SE5.E5_PARCELA, "
cQuery += "   SE5.E5_TIPO,SE5.E5_CLIFOR,SE5.E5_LOJA, SUM(SE5.E5_VALOR) VLRTOT,"
cQuery += " 	SUM(SE5.E5_BASEIRF) BASEIRF "

If cImp == "IRF" .Or. lRef .Or. lTodos
	cQuery += "   ,SUM(SE5.E5_VRETIRF) VRETIRF "
EndIf
If cImp == "PIS" .Or. lRef .Or. lTodos
	cQuery += " 	,SUM(SE5.E5_VRETPIS) VRETPIS "
EndIf
If cImp == "COF" .Or. lRef .Or. lTodos
	cQuery += " 	,SUM(SE5.E5_VRETCOF) VRETCOF "
EndIf
If cImp == "CSL" .Or. lRef .Or. lTodos
	cQuery += " 	,SUM(SE5.E5_VRETCSL) VRETCSL "
EndIf
If (cImp == "INS" .Or. lRef .Or. lTodos ) .And. lInssBx
	cQuery += " 	,SUM(SE5.E5_VRETINS) VRETINS "
EndIf
If cImp == "ISS" .Or. lRef .Or. lTodos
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
	
	If cImp == "IRF"  .Or. lRef .Or. lTodos
		TCSetField(cAliasQry, "VRETIRF" ,"N",16,2)
	EndIf
	If cImp == "PIS" .Or. lRef .Or. lTodos
		TCSetField(cAliasQry, "VRETPIS" ,"N",16,2)
	EndIf
	If cImp == "COF"	 .Or. lRef .Or. lTodos
		TCSetField(cAliasQry, "VRETCOF" ,"N",16,2)
	EndIf
	If cImp == "CSL"	 .Or. lRef .Or. lTodos
		TCSetField(cAliasQry, "VRETCSL" ,"N",16,2)
	EndIf
	If ( cImp == "INS" .Or. lRef .Or. lTodos) .And. lInssBx
		TCSetField(cAliasQry, "VRETINS" ,"N",16,2)
	EndIf
	If cImp == "ISS" .Or. lRef .Or. lTodos
		TCSetField(cAliasQry, "VRETISS" ,"N",16,2)
	EndIf
	
	nVlrTot		:= (cAliasQry)->(VLRTOT)
	nBaseIrf		:= (cAliasQry)->(BASEIRF)
	
	If cImp == "IRF" .Or. lRef .Or. lTodos
		nIrf			:= (cAliasQry)->(VRETIRF)
	EndIf
	If cImp == "PIS" .Or. lRef .Or. lTodos
		nPis			:= (cAliasQry)->(VRETPIS)
	EndIf
	If cImp == "COF"	.Or. lRef .Or. lTodos
		nCof			:= (cAliasQry)->(VRETCOF)
	EndIf
	If cImp == "CSL"	.Or. lRef .Or. lTodos
		nCsl			:= (cAliasQry)->(VRETCSL)
	EndIf
	If (cImp == "INS"	.Or. lRef .Or. lTodos ) .And. lInssBx
		nIns			:= (cAliasQry)->(VRETINS)
	EndIf
	If cImp == "ISS"	.Or. lRef .Or. lTodos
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
Local aFil := {}
Local cAliasQry 	:= GetNextAlias()
Local cChave		:= ""
Local aCodRet		:= {}
Local cDbMs		:= UPPER(TcGetDb())
Local cFiliais	:= ""
Local cOrigem		:= ""
Local cSepNeg   	:= If("|"$MV_CPNEG,"|",",")
Local cSerNeg		:= If("|"$MV_CRNEG,"|",",")
Local cSepPag   	:= If("|"$MVPAGANT,"|",",")
Local cSepRec		:= If("|"$MVRECANT,"|",",")
Local cSepProv  	:= If("|"$MVPROVIS,"|",",") 
Local cQuery 		:= ""
Local lConsFil		:=   SuperGetMv("MV_CONSFIL",.F.,.F.)
Local lLojaAtu	:= ( SuperGetMv( "MV_LJ10925",.F., "1" ) == "1" )
Local lPCCBaixa	:= IIF(cCart == "P", SuperGetMv("MV_BX10925",.T.,"2") == "1", SuperGetMv("MV_BR10925",.T.,"2") == "1")
Local lCalcIssBx	:= IIF(cCart == "P",IsIssBx("P"),SuperGetMV("MV_MRETISS",.T.,"1") == "2")
Local lIRPFBaixa	:= IIF(cCart == "P", SA2->A2_CALCIRF == "2", FIrPjBxCr() )
Local lInssBx		:= IIF(cCart == "P", SuperGetMv("MV_INSBXCP",.F.,"2") == "1",.F.)
Local lLiquido	:= IIF(cCart == "P", SuperGetMv("MV_BP10925",.F., "1") == "2", SuperGetMv("MV_BP10925",.F., "1") == "2" ) // Default (Bruto)
Local lRecIssCR		:= .F.
Local lRet			:= .F.
Local nKco 		:= 0  
Local nVret		:= 0
Local nPis			:= 0
Local nCof			:= 0
Local nCsl			:= 0
Local nValTit		:= 0
Local nBSEPis		:= 0
Local nBSECof		:= 0
Local nBSECsl		:= 0
Local nBasePis	:= 0
Local nBaseCof	:= 0
Local nBaseCsl	:= 0
Local nSaldo		:= 0
Local nImpRetEmi	:= 0
Local nTCalcPis	:= 0
Local nTCalcCof	:= 0
Local nTCalcCsl	:= 0
Local nTotRtPis	:= 0
Local nTotRtCof	:= 0
Local nTotRtCsl	:= 0
Local nVencto 	:= IIF(cCart=="P",SuperGetMv("MV_VCPCCP",.T.,1) ,SuperGetMv("MV_VCPCCR",.T.,1))
Local lF241QRY3	:= ExistBlock("F241QRY3")
Local lFINCMP1 	:= ExistBlock("FINCMP1")
Local lF241QRY2	:= ExistBlock("F241QRY2")
Local lF241CMP2 := ExistBlock("f241cmp2")
Local lFINEXEC	:= ExistBlock("FINEXEC")
Local lFinxOrd  := ExistBlock("FINXORD")
Local lRaRtImp  := FRaRtImp()
Local lBQ10925	:= SuperGetMV("MV_BQ10925",,"2") == "1" .And. !lRaRtImp
Local nVencto 	:= IIF(cCart=="P",SuperGetMv("MV_VCPCCP",.T.,1) ,SuperGetMv("MV_VCPCCR",.T.,1))
Local lFina241	:= FwIsInCallStack("F241Impost")
Local lFina080	:= FwIsInCallStack("Fa080tit")	
Local lFina061	:= FwIsInCallStack("Fa061Borde")
Local lFina330	:= FwIsInCallStack("fA330Comp")
Local lFatCom		:= FwIsInCallStack("MAPVLNFS") .OR. FwIsInCallStack("MATA103")// COLOCAR FAT POR PEDIDO MATA410....
Local lAltEmi    	:= FwIsInCallStack("FA040Alter") .or. FwIsInCallStack("FA050Alter")
Local lPenTxR    	:= .F.
Local nPercPIS	:= 0
Local nPercCOF	:= 0
Local nPercCSL	:= 0
Local aPercPcc  := Array(3)
Local lJurMulDes := (SuperGetMv("MV_IMPBAIX",.t.,"2") == "1")
// Considera baixas que geram ou nao movimento bancario.
// 1 = Somente os motivos que geram movimento bancario
// 2 = Considera todos os motivos de baixa.
Local lMotBxMBco := (SuperGetMv("MV_MB10925",.t.,"2") == "1")
Local nAbat	:= 0
Local lResta1   := ExistBlock("RESTAUM")
Local lRestaUM	:= .T.
Local nTamPrfTit := LenCmpTitP( cCart , lPCCBaixa )
Local lCodRetPCC	:= !lPCCBaixa .And. SE1->(FieldPos("E1_CODRET")) > 0 .And. SED->(FieldPos("ED_PCCINDV")) > 0 
Local lRoundPis	:= SuperGetMV("MV_RNDPIS",,.F.)
Local lRoundCof	:= SuperGetMV("MV_RNDCOF",,.F.)
Local lRoundCsl	:= SuperGetMV("MV_RNDCSL",,.F.)
Local nNumDec		:= MsDecimais(1)
Local lNRastDSD		:= SuperGetMV("MV_NRASDSD",.T.,.F.)

Default cFilOrig := cFilAnt

aCliFor := getCliFor(cCart, IIF(cCart=="P",SA2->A2_FILIAL,SA1->A1_FILIAL), cCodigo, cLoja, @aFil )

cChave := IIF(!lPCCBaixa,cTipo,"")+cCodigo+IIF(lLojaAtu,cLoja, "")

//Verifico se já foi gerado o título de impostos para o cliente/fornecedor da filial corrente.
If cCart == "P"
	aCodRet := getCodRet()
	nPis := getValorTx(cFil,cChave,MVTAXA,"PIS",aCodRet[1],dRef,cCart,aFil,nTamPrfTit)
	nCof := getValorTx(cFil,cChave,MVTAXA,"COF",aCodRet[2],dRef,cCart,aFil,nTamPrfTit)
	nCsl := getValorTx(cFil,cChave,MVTAXA,"CSL",aCodRet[3],dRef,cCart,aFil,nTamPrfTit)
	
	nPis += getValorTx(cFil,cChave,MVTXA ,"PIS",aCodRet[1],dRef,cCart,aFil,nTamPrfTit)
	nCof += getValorTx(cFil,cChave,MVTXA ,"COF",aCodRet[2],dRef,cCart,aFil,nTamPrfTit)
	nCsl += getValorTx(cFil,cChave,MVTXA ,"CSL",aCodRet[3],dRef,cCart,aFil,nTamPrfTit)
Else
	nPis := getValorTx(cFil,cChave,"PIS"	,"PIS","",dRef,cCart,,nTamPrfTit)
	nCof := getValorTx(cFil,cChave,"COF"	,"COF","",dRef,cCart,,nTamPrfTit)
	nCsl := getValorTx(cFil,cChave,"CSL"	,"CSL","",dRef,cCart,,nTamPrfTit)
	
	nPis += getValorTx(cFil,cChave,MVPIABT ,"PIS","",dRef,cCart,,nTamPrfTit)
	nCof += getValorTx(cFil,cChave,MVCFABT ,"COF","",dRef,cCart,,nTamPrfTit)
	nCsl += getValorTx(cFil,cChave,MVCSABT ,"CSL","",dRef,cCart,,nTamPrfTit)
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
		If !Empty(SE2->E2_NUMBOR) .and. lFina241 .and. ValType(cNumBor) == "C" .and. cNumBor <> SE2->E2_NUMBOR 
			cQuery += " AND  E2_NUMBOR = '"+Space(TamSX3("E2_NUMBOR")[1])+"' "
		EndIf
	Else
		cQuery += " INNER JOIN " + RetSqlName( "SE1" ) + " SE1 "
		cQuery += " 	ON SE1.E1_FILIAL = SE5.E5_FILIAL AND SE1.E1_PREFIXO = SE5.E5_PREFIXO AND SE1.E1_NUM = SE5.E5_NUMERO "
		cQuery += "      AND SE1.E1_PARCELA = SE5.E5_PARCELA "
		cQuery += " 		AND SE1.E1_TIPO = SE5.E5_TIPO AND SE1.E1_CLIENTE = SE5.E5_CLIFOR AND SE1.E1_LOJA = SE5.E5_LOJA "
		cQuery += " 	 AND SE1.D_E_L_E_T_ <> '*' AND SE1.E1_NUMBOR = '"+Space(TamSX3("E1_NUMBOR")[1])+"' "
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
	
	If lBQ10925 .or. lFina330
		cQuery += "	E5_TIPO NOT IN " + FormatIn(MVRECANT,cSepRec) + " AND "
	EndIf
	
	If lFina080
		cQuery += "	E5_TIPO NOT IN " + FormatIn(MVPAGANT,cSepPag)  + " AND "
	EndIf
	
	If !lJurMulDes //Desconsidero baixas onde foi baixado somente o valor da Multa e Juros. 
		cQuery += "	E5_TIPODOC NOT IN ('MT') AND "
		cQuery += "	E5_TIPODOC NOT IN ('JR') AND "
		cQuery += "	(E5_VALOR <> SE5.E5_VLMULTA OR SE5.E5_VLMULTA = 0) AND "
		cQuery += "	(E5_VALOR <> SE5.E5_VLJUROS OR SE5.E5_VLJUROS = 0) AND "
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
Else //Tratamento para PCC na Emissão
	If cCart=="P" //Contas a Pagar
		cQuery := "SELECT E2_VALOR,E2_PIS,E2_COFINS,E2_EMISSAO,E2_CSLL,E2_ISS,E2_INSS,E2_IRRF,E2_VRETPIS,E2_VRETCOF, "
		cQuery += "E2_BASEPIS, E2_BASECOF, E2_BASECSL, E2_ORIGEM, "
		cQuery += "SED.ED_CALCPIS , SED.ED_PERCPIS, SED.ED_CALCCOF , SED.ED_PERCCOF, SED.ED_CALCCSL , SED.ED_PERCCSL, "
		cQuery += "E2_APLVLMN,E2_VRETCSL,E2_PRETPIS,E2_PRETCOF,E2_PRETCSL,E2_VRETIRF,"
		cQuery += "E2_PREFIXO,E2_NUM,E2_PARCELA,E2_TIPO,E2_FORNECE, E2_LOJA,E2_NATUREZ,SE2.R_E_C_N_O_ RECNOSE2 FROM "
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
		cQuery	:= "SELECT E1_VALOR,E1_PIS,E1_COFINS,E1_CSLL,E1_IRRF,E1_ISS, E1_INSS,E1_SABTPIS,E1_SABTCOF,E1_SABTCSL, E1_DESDOBR, "
		cQuery	+=	"E1_PREFIXO,E1_NUM,E1_PARCELA,E1_TIPO,E1_CLIENTE,E1_LOJA,E1_NATUREZ,E1_MOEDA,E1_FATURA,E1_VENCREA, E1_BAIXA ,"	
		cQuery += "SED.ED_CALCPIS , SED.ED_PERCPIS, SED.ED_CALCCOF , SED.ED_PERCCOF, SED.ED_CALCCSL , SED.ED_PERCCSL, E1_EMISSAO, "	
		cQuery += 	"E1_SABTIRF ,  "
		cQuery += 	"E1_BASEPIS , E1_BASECOF, E1_BASECSL,E1_ORIGEM, "
		cQuery += "	SE1.R_E_C_N_O_ RECNOSE1 FROM "
		cQuery += RetSqlName( "SE1" ) + " SE1 " 
		cQuery += " INNER JOIN " + RetSqlName( "SED" ) + " SED ON "
		
		If !Empty(FWFilial("SE1")) .And. !Empty(FWFilial("SED"))
			cQuery += " SE1.E1_FILIAL = SED.ED_FILIAL AND "
		Else
			cQuery += " SED.ED_FILIAL = '" + xFilial( "SED" , cFilOrig ) + "' AND "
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

	//Desconsiderar titulo originador de desdobramento
	If !lPCCBaixa .and. !lNRastDSD
		If cCart=="R"  .and. AliasIndic("FI7")
			dbSelectArea("FI7")
			FI7->(DbSetOrder(1))
			If dbSeek(xFilial("FI7")+(cAliasQRY)->(E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO+E1_CLIENTE+E1_LOJA))
				(cAliasQRY)->(DbSkip())
				Loop
			Endif
		Elseif AliasIndic("FI8")
			dbSelectArea("FI8")
			FI8->(DbSetOrder(1))
			If dbSeek(xFilial("FI8")+(cAliasQRY)->(E2_PREFIXO+E2_NUM+E2_PARCELA+E2_TIPO+E2_FORNECE+E2_LOJA))
				(cAliasQRY)->(DbSkip())
				Loop
			Endif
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
		
		aArea	:= GetArea()
		If SE1->(dbSeek(xFilial("SE1")+( cAliasQRY )->E5_PREFIXO + ( cAliasQRY )->E5_NUMERO + ( cAliasQRY )->E5_PARCELA+"AB-"+( cAliasQRY )->E5_CLIFOR + ( cAliasQRY )->E5_LOJA))
			nAbat	:= SE1->E1_VALOR
		EndIf
		RestArea(aArea)
			
		//Baixas que não atingiu o mínimo, mesmo dia ou Baixa de Faturas com Impostos na Baixa que já foram retidos
		If nSaldo == 0 .And. (cAliasQRY)->ATG == 0  .And. ( (!lLiqFat .And. (nBSEPis == (( cAliasQRY )->E5_VALOR+nImpRetEmi+nVret) ) .Or. ;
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
						If nBSEPis <> (cAliasQRY)->E5_VALOR .And. Empty( (cAliasQRY)->E5_PRETPIS ) .And. Empty( (cAliasQRY)->E5_VRETPIS ) .And. (cAliasQRY)->E5_VALOR < nBSEPis
							nBasePis := ( cAliasQRY )->E5_VALOR
						Else
							nBasePis := nBSEPis - ( cAliasQRY )->E5_VALOR
						EndIf
						If nBSECof <> (cAliasQRY)->E5_VALOR .And. Empty( (cAliasQRY)->E5_PRETCOF ) .And. Empty( (cAliasQRY)->E5_VRETCOF ) .And. (cAliasQRY)->E5_VALOR < nBSECof
							nBaseCof := ( cAliasQRY )->E5_VALOR
						Else
							nBaseCof := nBSECof - ( cAliasQRY )->E5_VALOR
						EndIf
						If nBSECsl <> (cAliasQRY)->E5_VALOR .And. Empty( (cAliasQRY)->E5_PRETCSL ) .And. Empty( (cAliasQRY)->E5_VRETCSL ) .And. (cAliasQRY)->E5_VALOR < nBSECsl
							nBaseCsl := ( cAliasQRY )->E5_VALOR
						Else
							nBaseCsl := nBSECsl - ( cAliasQRY )->E5_VALOR
						EndIf 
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
	
	If cCart == "P"	
		aPercPcc := GetPerPCC((cAliasQRY)->E2_NATUREZ,(cAliasQRY)->E2_ORIGEM,cCart,(cAliasQRY)->RECNOSE2)
	Else		
		aPercPcc := GetPerPCC((cAliasQRY)->E1_NATUREZ,(cAliasQRY)->E1_ORIGEM,cCart,(cAliasQRY)->RECNOSE1) 
	Endif	
		
	//Total Calculado	
	If !((FwIsInCallStack("A460Grava") .and. FwIsInCallStack("FA040Natur") ) .and. ;
				SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO+SE1->E1_CLIENTE+SE1->E1_LOJA == (cAliasQRY)->E1_PREFIXO+(cAliasQRY)->E1_NUM+(cAliasQRY)->E1_PARCELA+(cAliasQRY)->E1_TIPO+(cAliasQRY)->E1_CLIENTE+(cAliasQRY)->E1_LOJA )
		If (cAliasQRY)->ED_CALCPIS == "S" .and. Iif(cCart == "P",SA2->A2_RECPIS == '2',SA1->A1_RECPIS $ 'S|P')
			nTCalcPis += Multiplica(nBasePis,(aPercPcc[1]/100),lRoundPis,nNumDec)
		EndIf
		
		If (cAliasQRY)->ED_CALCCOF == "S" .and. Iif(cCart == "P",SA2->A2_RECCOFI == '2',SA1->A1_RECCOFI $ 'S|P')
			nTCalcCof += Multiplica(nBaseCof,(aPercPcc[2]/100),lRoundCof,nNumDec)
		EndIf
		
		If (cAliasQRY)->ED_CALCCSL == "S" .and. Iif(cCart == "P",SA2->A2_RECCSLL == '2',SA1->A1_RECCSLL $ 'S|P')
			nTCalcCsl += Multiplica(nBaseCsl,(aPercPcc[3]/100),lRoundCsl,nNumDec)
		EndIf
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
			If !((FwIsInCallStack("A460Grava") .and. FwIsInCallStack("FA040Natur") ) .and. ;
				SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO+SE1->E1_CLIENTE+SE1->E1_LOJA == (cAliasQRY)->E1_PREFIXO+(cAliasQRY)->E1_NUM+(cAliasQRY)->E1_PARCELA+(cAliasQRY)->E1_TIPO+(cAliasQRY)->E1_CLIENTE+(cAliasQRY)->E1_LOJA )
				If (cAliasQRY)->E1_PIS > 0
					nTotRtPis		+= (cAliasQRY)->E1_PIS
				EndIf
				If (cAliasQRY)->E1_COFINS > 0
					nTotRtCof		+= (cAliasQRY)->E1_COFINS
				EndIf
				If (cAliasQRY)->E1_CSLL > 0
					nTotRtCsl		+= (cAliasQRY)->E1_CSLL
				EndIf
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
		If  !lRestaUM .AND. !lFina061 .And. !Empty(SE1->E1_NUMBOR)   //Não considera o título posicionado que está sendo baixado pelo FINA070/110.
			cQuery += " NOT (E1_FILIAL = '"+SE1->E1_FILIAL+"' AND "
			cQuery += " E1_PREFIXO = '"+SE1->E1_PREFIXO+"' AND "
			cQuery += " E1_NUM = '"+SE1->E1_NUM+"' AND "
			cQuery += " E1_PARCELA = '"+SE1->E1_PARCELA+"' AND "
			cQuery += " E1_TIPO = '"+SE1->E1_TIPO+"' AND "
			cQuery += " E1_CLIENTE = '"+SE1->E1_CLIENTE+"' AND "
			cQuery += " E1_LOJA = '"+SE1->E1_LOJA+"') AND "
			
		EndIf
		
		If !lFina061 .And. !Empty(SE1->E1_NUMBOR)  //Não considera o título posicionado que está sendo baixado pelo FINA070/110.
			cQuery += " NOT (E1_FILIAL = '"+SE1->E1_FILIAL+"' AND "
			cQuery += " E1_PREFIXO = '"+SE1->E1_PREFIXO+"' AND "
			cQuery += " E1_NUM = '"+SE1->E1_NUM+"' AND "
			cQuery += " E1_PARCELA = '"+SE1->E1_PARCELA+"' AND "
			cQuery += " E1_TIPO = '"+SE1->E1_TIPO+"' AND "
			cQuery += " E1_CLIENTE = '"+SE1->E1_CLIENTE+"' AND "
			cQuery += " E1_LOJA = '"+SE1->E1_LOJA+"') AND "
		EndIf
		
		cQuery += " EA_ORIGEM = '" + PADR("FINA061",TamSX3("EA_ORIGEM")[1])  + "' AND "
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
		
		If cCart == "P"	
			aPercPcc := GetPerPCC((cAliasQRY)->E2_NATUREZ,(cAliasQRY)->E2_ORIGEM,cCart,(cAliasQRY)->RECNO)
		Else		
			aPercPcc := GetPerPCC((cAliasQRY)->E1_NATUREZ,(cAliasQRY)->E1_ORIGEM,cCart,(cAliasQRY)->RECNO) 
		Endif	
			
		If (cAliasQRY)->ED_CALCPIS == "S" .and. Iif(cCart == "P",SA2->A2_RECPIS == '2',SA1->A1_RECPIS $ 'S|P')
			nTCalcPis += Round((nBasePis * aPercPcc[1] / 100),2)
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
		
		(cAliasQRY)->(DbSkip())
	EndDo
EndIF

If Select(cAliasQry) > 0
	( cAliasQRY )->( dbCloseArea() )
Endif	

/***************************************************/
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
		cQuery += " 	 SEA.D_E_L_E_T_ <> '*' AND SEA.EA_NUMBOR = SE1.E1_NUMBOR AND  SEA.EA_ORIGEM = 'FINA060'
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
							If nBSEPis <> (cAliasQRY)->E5_VALOR .And. Empty( (cAliasQRY)->E5_PRETPIS ) .And. Empty( (cAliasQRY)->E5_VRETPIS ) .And. (cAliasQRY)->E5_VALOR < nBSEPis
								nBasePis := ( cAliasQRY )->E5_VALOR
							Else
								nBasePis := nBSEPis - ( cAliasQRY )->E5_VALOR
							EndIf
							If nBSECof <> (cAliasQRY)->E5_VALOR .And. Empty( (cAliasQRY)->E5_PRETCOF ) .And. Empty( (cAliasQRY)->E5_VRETCOF ) .And. (cAliasQRY)->E5_VALOR < nBSECof
								nBaseCof := ( cAliasQRY )->E5_VALOR
							Else
								nBaseCof := nBSECof - ( cAliasQRY )->E5_VALOR
							EndIf
							If nBSECsl <> (cAliasQRY)->E5_VALOR .And. Empty( (cAliasQRY)->E5_PRETCSL ) .And. Empty( (cAliasQRY)->E5_VRETCSL ) .And. (cAliasQRY)->E5_VALOR < nBSECsl
								nBaseCsl := ( cAliasQRY )->E5_VALOR
							Else
								nBaseCsl := nBSECsl - ( cAliasQRY )->E5_VALOR
							EndIf 
						EndIf
					EndIf
				Else
					nBasePis := nBSEPis - (( cAliasQRY )->E5_VALOR + nAbat + nImpRetEmi )
					nBaseCof := nBSECof - (( cAliasQRY )->E5_VALOR + nAbat + nImpRetEmi ) 
					nBaseCsl := nBSECsl - (( cAliasQRY )->E5_VALOR + nAbat + nImpRetEmi )
				EndIf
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
		
		If lAltEmi .and. cCart=="P" .and. ((cAliasQRY)->RECNOSE2 == SE2->(Recno()))
			(cAliasQRY)->(DbSkip())
			Loop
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
Local cAglutCli	:= SuperGetMV("MV_PCCAGCL",,"1")
Local cForTipo 	:= ""
Local cCliPessoa	:= ""
Local cCgc			:= ""
Local cCGCSM0		:= ""
Local cEmpAtu 	:= ""
Local cFilBusca	:= ""

Local lConsFil	:=   SuperGetMv("MV_CONSFIL",.F.,.F.)
Local lMt103frt 	:= ExistBlock("MT103FRT")
Local nKco			:= 0
Local lFWCodFil := FindFunction("FWCodFil")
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
				cFilBusca := IF(lFwCodFil, FWGETCODFILIAL,SM0->M0_CODFIL)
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
		 If !Empty (FwFilial("SE2")) .And. lConsfil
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
				cFilBusca := IF(lFwCodFil, FWGETCODFILIAL,SM0->M0_CODFIL)
				If (cAglutCli != "2" .And. cAglutCli != "3") .Or. (SA1->(MsSeek(xFilial("SA1",cFilBusca)+Left(cCgc,Iif(cAglutCli == "3" .And. cCliPessoa == "J",8,14)))) .And. cCliPessoa == SA1->A1_PESSOA)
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
		
		If !Empty(cCgc) .And. ( cAglutCli == "2" .Or. cAglutCli == "3" )
			aAreaSA1 := SA1->(GetArea())
			SA1->(DbSetOrder(3))
			SA1->(MsSeek(xFilial("SA1")+Left(cCgc,8)))
			aCliFor := {}
			Do While !SA1->(Eof()) .And. xFilial("SA1")+Left(cCgc,8) == SA1->A1_FILIAL+Left(SA1->A1_CGC,8)
				//Garante o mesmo tipo de cliente e Novo no vetor
				If cCliPessoa == SA1->A1_PESSOA .And. AScan(aCliFor,{|x| x[1]+x[2] == SA1->(A1_COD+A1_LOJA) }) == 0
					//Raiz de CNPJ apenas para pessoa Juridica
					If cCliPessoa == "J" .And. cAglutCli == "3" .And. Left(SA1->A1_CGC,8) == Left(cCgc,8)
						SA1->(AAdd(aCliFor,{A1_COD,A1_LOJA}))
					//Para pessoa fisica ou CPF/CNPJ identico
					ElseIf (cCliPessoa == "F" .Or. cAglutCli == "2") .And. SA1->A1_CGC == cCgc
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
@param aFil - Array contendo as filiais do Grupo de Empresas.
@param nTamPrfTit - Tamanho do prefixo do campo TITPAI

@return aCliFor - Retorna os clientes/fornecedores que serão considerados na cumulatividade

@author Caique Ferreira
@since  20/07/2015
/*/
//-------------------------------------------------------------------

Function getValorTx(cFil,cCodLoja,cTipo,cImp,cCodRet,dRef,cCart,aFil,nTamPrfTit)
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
Local nKco		:= 0
Local lCodRetPCC	:= !(SuperGetMv("MV_BR10925",.T.,"2") == "1") .And. SE1->(FieldPos("E1_CODRET")) > 0 .And. SED->(FieldPos("ED_PCCINDV")) > 0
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
	
	cQuery += " AND E2_CODRET = '"+cCodRet+"'
	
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
Local nCalcTot	:= 0
Local nTamPrfTit	:= 0

If !FwIsInCallStack("f241IMPOST") .Or. !FwIsInCallStack("fa061borde") 
	
	aCodRet    := getCodRet()
	nTamPrfTit := LenCmpTitP( cCart , lPCCBaixa )
	If cCart == "P"
		cChave := IIF(!lPCCBaixa,cTipo,"")+cCodigo+IIF(lLojaAtu,cLoja, "")
		nPisR := getValorTx(cFil,cChave,MVTAXA,"PIS",aCodRet[1],dRef,cCart,,nTamPrfTit)
		nCofR := getValorTx(cFil,cChave,MVTAXA,"COF",aCodRet[2],dRef,cCart,,nTamPrfTit)
		nCslR := getValorTx(cFil,cChave,MVTAXA,"CSL",aCodRet[3],dRef,cCart,,nTamPrfTit)
			
		nPisR += getValorTx(cFil,cChave,MVTXA ,"PIS",aCodRet[1],dRef,cCart,,nTamPrfTit)
		nCofR += getValorTx(cFil,cChave,MVTXA ,"COF",aCodRet[2],dRef,cCart,,nTamPrfTit)
		nCslR += getValorTx(cFil,cChave,MVTXA ,"CSL",aCodRet[3],dRef,cCart,,nTamPrfTit)
	Else
		cChave := IIF(!lPCCBaixa,cTipo,"")+cCodigo+IIF(lLojaAtu,cLoja, "")
		nPisR := getValorTx(cFil,cChave,"PIS"	,"PIS","",dRef,cCart,,nTamPrfTit)
		nCofR := getValorTx(cFil,cChave,"COF"	,"COF","",dRef,cCart,,nTamPrfTit)
		nCslR := getValorTx(cFil,cChave,"CSL"	,"CSL","",dRef,cCart,,nTamPrfTit)
		
		nPisR += getValorTx(cFil,cChave,MVPIABT ,"PIS","",dRef,cCart,,nTamPrfTit)
		nCofR += getValorTx(cFil,cChave,MVCFABT ,"COF","",dRef,cCart,,nTamPrfTit)
		nCslR += getValorTx(cFil,cChave,MVCSABT ,"CSL","",dRef,cCart,,nTamPrfTit)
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
Local nValor		:= 0 
Local lLiquido	:= IIF(cCart== "P", SuperGetMv("MV_BP10925",.F., "1") == "2", SuperGetMv("MV_BP10925",.F., "1") == "2" ) // Default (Bruto)

Local lPCCBaixa	:= IIF(cCart == "P", SuperGetMv("MV_BX10925",.T.,"2") == "1", SuperGetMv("MV_BR10925",.T.,"2") == "1")
Local lCalcIssBx	:= IIF(cCart == "P",IsIssBx("P"),SuperGetMV("MV_MRETISS",.T.,"1") == "2")
Local lIRPFBaixa	:= IIF(cCart == "P", SA2->A2_CALCIRF == "2", SA1->A1_IRBAX == "1" )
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

If cPaisLoc == "BRA"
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
				nPisR := getValorTx(cFil,cChave,MVTAXA,"PIS",aCodRet[1],dRef,cCart,,nTamPrfTit)
				nCofR := getValorTx(cFil,cChave,MVTAXA,"COF",aCodRet[2],dRef,cCart,,nTamPrfTit)
				nCslR := getValorTx(cFil,cChave,MVTAXA,"CSL",aCodRet[3],dRef,cCart,,nTamPrfTit)
					
				nPisR += getValorTx(cFil,cChave,MVTXA ,"PIS",aCodRet[1],dRef,cCart,,nTamPrfTit)
				nCofR += getValorTx(cFil,cChave,MVTXA ,"COF",aCodRet[2],dRef,cCart,,nTamPrfTit)
				nCslR += getValorTx(cFil,cChave,MVTXA ,"CSL",aCodRet[3],dRef,cCart,,nTamPrfTit)
			Else
				cChave := IIF(!lPCCBaixa,cTipo,"")+cCodigo+IIF(lLojaAtu,cLoja, "")
				nPisR := getValorTx(cFil,cChave,"PIS"	,"PIS","",dRef,cCart,,nTamPrfTit)
				nCofR := getValorTx(cFil,cChave,"COF"	,"COF","",dRef,cCart,,nTamPrfTit)
				nCslR := getValorTx(cFil,cChave,"CSL"	,"CSL","",dRef,cCart,,nTamPrfTit)
				
				nPisR += getValorTx(cFil,cChave,MVPIABT ,"PIS","",dRef,cCart,,nTamPrfTit)
				nCofR += getValorTx(cFil,cChave,MVCFABT ,"COF","",dRef,cCart,,nTamPrfTit)
				nCslR += getValorTx(cFil,cChave,MVCSABT ,"CSL","",dRef,cCart,,nTamPrfTit)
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
EndIf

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

Function GetPerPCC(cNatur,cOriTit,cCart,nRecno,lReadSED, dRef ) 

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
Local lProp			:= IIF(cCart == "P", FwIsInCallStack("SALREFPAG") .And. ( !FwIsInCallStack("fA090Aut") .Or. ( FwIsInCallStack("fA090Aut") .And. AllTrim(cOriTit) != "FINA050" ) ) , .F.)
Local nDecPis		:= TamSX3("ED_PERCPIS")[2]
Local nDecCof		:= TamSX3("ED_PERCCOF")[2]
Local nDecCsl		:= TamSX3("ED_PERCCSL")[2]
Local nTxMoeda := IF(cCart == "P", If(SE2->E2_MOEDA > 1, If(SE2->E2_TXMOEDA > 0, SE2->E2_TXMOEDA,RecMoeda(dRef,SE2->E2_MOEDA)),0),0)
Local lRoundPis	:= SuperGetMV("MV_RNDPIS",,.F.)
Local lRoundCof	:= SuperGetMV("MV_RNDCOF",,.F.)
Local lRoundCsl	:= SuperGetMV("MV_RNDCSL",,.F.)

Default cOriTit	:= " "
DeFault cCart	:= " "
Default lReadSED := .F.
Default dRef    	:= dDatabase

// Tratamento especifico para a geração do Registro de Fatura (FINA290)
// Devera pegar os indices da natureza
If lReadSED
	lFatCom := .F.
	lProp := .F.
EndIf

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
			nBasePis	:= xMoeda(SE2->E2_BASEPIS,SE2->E2_MOEDA,1,dRef,3,nTxMoeda)
			nBaseCof	:= xMoeda(SE2->E2_BASECOF,SE2->E2_MOEDA,1,dRef,3,nTxMoeda)
			nBaseCsl	:= xMoeda(SE2->E2_BASECSL,SE2->E2_MOEDA,1,dRef,3,nTxMoeda)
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
		ElseIf !lPccBaixa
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

If ( lFatCom .And. Alltrim(cOriTit) != "FINA040" ) .Or. lProp	// Origem do Titulo do Faturamento ou Compras
  If ValType(nCalcPis) == "N"
	aRet[1]	:= ((nCalcPis / nBasePis)*100)
	
	If !lRoundPis .And. NoRound((Round((nCalcPis / nBasePis) * 100, 2) * nBasePis) / 100, nDecPis) == nCalcPis 
		aRet[1] := Round((nCalcPis / nBasePis) * 100, 2)
	EndIf
  Endif
  
  If ValType(nCalcCof) == "N"
	aRet[2] := ((nCalcCof / nBaseCof)*100)
	
	If !lRoundCof .And. NoRound((Round((nCalcCof / nBaseCof) * 100, 2) * nBaseCof) / 100, nDecCof) == nCalcCof
		aRet[2] := Round((nCalcCof / nBaseCof) * 100, 2)
	EndIf
  Endif
  
  If ValType(nCalcCsl) == "N"
	aRet[3]	:= ((nCalcCsl / nBaseCsl)*100)
	
	If !lRoundCsl .And. NoRound((Round((nCalcCsl / nBaseCsl) * 100, 2) * nBaseCsl) / 100, nDecCsl) == nCalcCsl
		aRet[3] := Round((nCalcCsl / nBaseCsl) * 100, 2)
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
Local cItmPV		:= Posicione("SD2",3,xFilial("SD2") + cNumTit + cPrefixo + cCliFor + cLoja , "D2_ITEMPV") // D2_FILIAL, D2_DOC, D2_SERIE, D2_CLIENTE, D2_LOJA, D2_COD, D2_ITEM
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
		If Empty (Alltrim(cItmPV))
			cItmPV := Posicione("SD2",8,xFilial("SD2") + cPedido , "D2_ITEMPV")
		Endif
		If SD2->(DBSeek(xFilial("SD2",cFiltit) + cPedido + cItmPV) )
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
	cQuery += " AND SF2.F2_FILIAL = '" + xFilial("SF2",cFiltit) + "'
	cQuery += " AND SF2.F2_SERIE = '" + cSerie + "'"
	cQuery += " AND SF2.F2_DOC = '" + cDoc + "'"
	cQuery += " AND SF2.F2_CLIENTE = '" + cCliFor + "'
	cQuery += " AND SF2.F2_LOJA = '" + cLoja + "'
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
EndIf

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
Local nPisNew := 0
Local nCofNew := 0
Local nCslNew := 0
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
		nProp   := nAux / (nPis+nCsl+nCof)
		nPisNew := Round((nProp * nPis),2)
		nCofNew := Round((nProp * nCof),2)
		nCslNew := Round((nProp * nCsl),2)
		If nPisNew < nPis .And. nPisNew >= 0
			nPis := nPisNew
		EndIf
		If nCofNew < nCof .And. nCofNew >= 0
			nCof := nCofNew
		EndIf
		If nCslNew < nCsl .And. nCslNew >= 0
			nCsl := nCslNew
		EndIf
		nValImp := (nIrf+nIss+nIns+nPis+nCof+nCsl)+ IIF(lRestaUM,0.01,0)
		If nValor > nValImp .And. nPisNew == nPis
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
cNatur	:= IIF(cCart == "P", SE2->E2_NATUREZ, SE1->E1_NATUREZ)

If lPCCBaixa .And. !Empty(SE2->E2_NUMBOR)

	DbSelectArea("SED")
	aAmbSED := getArea()
	SED->(DbSetOrder(1))
	SED->(DbSeek(xFilial("SED")+cNatur))

	If cCart == "P"
		DbSelectArea("SA2")
		aAmbCF	:= getArea()
		SA2->(DbSetOrder(1))
		SA2->(DbSeek(xFilial("SA2")+cCliFor))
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
		SA1->(DbSeek(xFilial("SA1")+cCliFor))
		lRecPis := SA1->A1_RECPIS $ "S|P" 	//Sim | Empresa Pública
		lRecCof := SA1->A1_RECCOFI $ "S|P" 	//Sim | Empresa Pública
		lRecCsl := SA1->A1_RECCSLL $ "S|P" 	//Sim | Empresa Pública
		
		cParcela := Soma1(SE1->E1_PARCELA,Len(SE1->E1_PARCELA))
		
		If lRecPis .And. SED->ED_CALCPIS == "S"
			cChave := SE1->(E1_PREFIXO+E1_NUM+cParcela)+MVPIABT
		ElseIf lRecCof .And. SED->ED_CALCCOF == "S"
			cChave := SE1->(E1_PREFIXO+E1_NUM+cParcela)+MVCFABT
		ElseIf lRecCsl .And. SED->ED_CALCCSL == "S"
			cChave := SE1->(E1_PREFIXO+E1_NUM+cParcela)+MVCSABT
		EndIf
		
		If SA1->(dbSeek(xFilial("SA1")+cCliFor))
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
				AND SE5.E5_SITUACA NOT IN('X','C')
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
		AND SE5.E5_SITUACA NOT IN('X','C')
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
				AND SE5.E5_SITUACA NOT IN('X','C')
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
		AND SE5.E5_SITUACA NOT IN('X','C')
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
	Cria uma tabela física vazia no diretório especificado em StarPath de acordo 
	com o RooTPath configurado no .ini do servidor. 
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

cNomArq := CriaTrab(aStruAux,.T.)

dbUseArea( .T. , "DBFCDX" , cNomArq , cRet, .T. , .F. )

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
Local lCalcIssBx	:= IIF(cCart == "P",IsIssBx("P"),SuperGetMV("MV_MRETISS",.T.,"1") == "2")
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
Local lCalcIssBx	:= IIF(cCart == "P",IsIssBx("P"),SuperGetMV("MV_MRETISS",.T.,"1") == "2")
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
	nIrrf := getValorTx(cFil,cChave,MVTAXA,"IRF",aCodRet[1],dRef,cCart,,nTamPrfTit)
	
	nIrrf += getValorTx(cFil,cChave,MVTXA ,"IRF",aCodRet[1],dRef,cCart,,nTamPrfTit)
Else
	nIrrf := getValorTx(cFil,cChave,"IRF"	,"IRF","",dRef,cCart,,nTamPrfTit)

	nIrrf += getValorTx(cFil,cChave,MVIRABT ,"IRF","",dRef,cCart,,nTamPrfTit)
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
		cQuery += "	E5_VALOR <> SE5.E5_VLMULTA AND " 
		cQuery += "	E5_VALOR <> SE5.E5_VLJUROS AND "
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

	cQuery += " EA_ORIGEM = '" + PADR("FINA061",TamSX3("EA_ORIGEM")[1])  + "' AND "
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
/*/{Protheus.doc}F061Pcc
Verifica se Pcc já gerado anteriormente

@param lIrrfBxPj 	- Define se Irrf na baixa
@param lPccBxCr 	- Define se Pcc na baixa
@param aPcc 		- Valores do PCC

@author Rodrigo Oliveira
@since  08/03/2016
/*/
//-------------------------------------------------------------------

Function F061Pcc(lIrrfBxPj,lPccBxCr,aPcc)

Local nPisFina061	:=  	0
Local nCofFina061	:=	0
Local nCslFina061	:=	0
Local nIrrfFina061:=	0	
Local aAreaSE5		:=	SE5->(GetArea())	
 
aAreaSE5		:=	SE5->(GetArea())
SE5->(DbSetOrder(7))		
If SE5->(DbSeek(xFilial("SE5")+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO+SE1->E1_CLIENTE+SE1->E1_LOJA)) 
	While !SE5->(Eof()) .And. SE5->E5_PREFIXO+SE5->E5_NUMERO+SE5->E5_PARCELA+SE5->E5_TIPO+SE5->E5_CLIFOR+SE5->E5_LOJA == ;
					  SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO+SE1->E1_CLIENTE+SE1->E1_LOJA .And.;
					  xFilial("SE5") == SE5->E5_FILIAL				                                                                                                                  
     		If	"FINA061" $ Upper(SE5->E5_HISTOR)
					If Alltrim(SE5->E5_MOTBX)	= "IRF"  .And. lIrrfBxPj
						nIrrfFina061		:=	SE5->E5_VALOR			
					ElseIf Alltrim(SE5->E5_MOTBX)	= "PCC" .And. lPccBxCr
						nPisFina061	:=	SE5->E5_VRETPIS
						nCofFina061	:=	SE5->E5_VRETCOF	
						nCslFina061	:=	SE5->E5_VRETCSL
					Endif      						     			     		
     		Endif
     		SE5->(Dbskip())   
    Enddo		
Endif
SE5->(RestArea(aAreaSE5))	
                                                      
If (nIrrfFina061 + nPisFina061 + nCofFina061 + nCslFina061 ) > 0
	If 	lIrrfBxPj .And.  nIrrfFina061 > 0
		nIrrf	:=	0
	Endif
	
	If	lPccBxCr .And. (nPisFina061 + nCofFina061 + nCslFina061) > 0
		aPcc[2] 	:=	0
		aPcc[3] 	:=	0
		aPcc[4] 	:=	0			
	Endif	             
	
	Return .T.
Endif

Return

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


/*/{Protheus.doc}BasePagMx
Retorna o saldo do título recomposta a base de retenção de títulos em moeda diferente de 1

@param lIRPFBaixa - Define se a retenção do IR é na baixa
 
@return nSaldo - Retorna o saldo do título pendente a calcular 
os impostos proporcional a baixa.

@author Pâmela Bernardo 
@since  15/04/2016
/*/

Static Function BasePagMx(lIRPFBaixa)

	Local nSaldo 		:= 0
	Local nSalAux		:= 0
	Local lMVBP10925	:= SuperGetMv("MV_BP10925",.F., "1") == "2" // Default (Bruto)
	Local lCalcIssBx	:=	IsIssBx("P")
	Local lInssBx		:= SuperGetMv("MV_INSBXCP",.F.,"2") == "1"
	Local lPCCBaixa	:= SuperGetMv("MV_BX10925",.T.,"2") == "1"
	Local lJurMulDes	:= SuperGetMv("MV_IMPBAIX",.t.,"2") == "1"
	Local cQuery		:= ""
	Local cAliasSE5	:= GetNextAlias()  
	Local nSE5  		:= 0
	Local aStruSE5	:= {}
	Local aAreaSE2	:= SE2->(GetArea())
	Local aAreaSE5	:= SE5->(GetArea())
	Local nProp		:= 0 //Fator de proporcionalização para eventual base reduzida
	Local nJurMulDes	:= 0
	
	Default lIRPFBaixa	:= .F.
	
	cQuery := "Select SE5.E5_PREFIXO, SE5.E5_NUMERO, SE5.E5_PARCELA, SE5.E5_TIPO, SE5.E5_CLIFOR, SE5.E5_LOJA, "
	cQuery += "SE5.E5_SEQ, SE5.E5_MOEDA, SE5.E5_TXMOEDA, SE5.E5_VALOR, SE5.E5_VLCORRE, SE5.E5_VLJUROS, "
	cQuery += "SE5.E5_VLMULTA, SE5.E5_VLDESCO, SE5.E5_DATA,  "
	cQuery += "SE5.E5_VRETPIS, SE5.E5_VRETCOF, SE5.E5_VRETCSL, SE5.E5_VRETIRF, SE5.E5_VRETISS, SE5.E5_VRETINS, "
	cQuery += "SE5.E5_PRETPIS, SE5.E5_PRETCOF, SE5.E5_PRETCSL, SE5.E5_PRETIRF, SE5.E5_PRETINS "
		
		cQuery += "FROM "+RetSqlName("SE5") + " SE5 "
				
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
				cQuery += "SE5.E5_TIPODOC IN ('VL', 'BA') AND "		
				cQuery += "SE5.D_E_L_E_T_ = ' ' "
				cQuery += "ORDER BY "
				cQuery += "SE5.E5_FILIAL, SE5.E5_PREFIXO, SE5.E5_NUMERO, SE5.E5_PARCELA, "
				cQuery += "SE5.E5_TIPO, SE5.E5_CLIFOR, SE5.E5_LOJA, SE5.E5_SEQ"        
				
				
		cQuery := ChangeQuery(cQuery)
						
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),(cAliasSE5),.T.,.T.)		
				
		aStruSE5:= SE5->(dbStruct())
	
		For nSE5 := 1 To Len(aStruSE5)
			If aStruSE5[nSE5][2] <> "C" .and.  FieldPos(aStruSE5[nSE5][1]) > 0
				TcSetField((cAliasSE5),aStruSE5[nSE5][1],aStruSE5[nSE5][2],aStruSE5[nSE5][3],aStruSE5[nSE5][4])
			EndIf
		Next nSE5		
	
		While (cAliasSE5)->(!EOF())
				
			//Verifica se tem baixa cancelada
			If TemBxCanc((cAliasSE5)->(E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA+E5_SEQ),.F.)
				(cAliasSE5)->( dbskip())
				loop
			EndIf
			
			If !lJurMulDes
				nSalAux += (cAliasSE5)->E5_VALOR
			Else
				nJurMulDes += xMoeda((cAliasSE5)->E5_VLJUROS + (cAliasSE5)->E5_VLMULTA - (cAliasSE5)->E5_VLDESCO,1,SE2->E2_MOEDA,(cAliasSE5)->E5_DATA,3,,(cAliasSE5)->E5_TXMOEDA) 
				nSalAux += (cAliasSE5)->E5_VALOR + (cAliasSE5)->E5_VLDESCO - (cAliasSE5)->E5_VLJUROS - (cAliasSE5)->E5_VLMULTA
			Endif	
			
			If lMVBP10925
				If lCalcIssBx
					nSalAux += (cAliasSE5)->E5_VRETISS
				endif
				If lInssBx .and. (cAliasSE5)->E5_PRETINS $ " #3"//RETIDO
					nSalAux += (cAliasSE5)->E5_VRETINS
				endif
				If lIRPFBaixa .and. (cAliasSE5)->E5_PRETIRF $ " #3"//RETIDO
					nSalAux += (cAliasSE5)->E5_VRETIRF
				Endif
				If lPCCBaixa
					If (cAliasSE5)->E5_PRETPIS $ " #3"//RETIDO
						nSalAux += (cAliasSE5)->E5_VRETPIS
					Endif
					If (cAliasSE5)->E5_PRETCOF $ " #3"//RETIDO
						nSalAux += (cAliasSE5)->E5_VRETCOF
					Endif
					If (cAliasSE5)->E5_PRETCSL $ " #3"//RETIDO
						nSalAux += (cAliasSE5)->E5_VRETCSL
					Endif					
				Endif
			Endif
			nSaldo+= xMoeda(nSalAux,1,SE2->E2_MOEDA,(cAliasSE5)->E5_DATA,3,,(cAliasSE5)->E5_TXMOEDA)
			(cAliasSE5)->(DbSkip())
		EndDo 
		
		
		nProp		:= VerBasePCC(lIRPFBaixa, nJurMulDes)
			
		nSaldo := SE2->E2_BASEPIS - (nSaldo * nProp)
		(cAliasSE5)->(dbCloseArea())
		
		SE2->(RestArea(aAreaSE2))
		SE5->(RestArea(aAreaSE5))
		
Return nSaldo

/*/{Protheus.doc}VerBasePCC
Verifica se o título é base reduzida e retorna o fator de proporcionalização

@param lIRPFBaixa - Define se a retenção do IR é na baixa
@param nADBase - adicional a base de calculo, por exemplo Juros/Multa/Desconto quando o MV_IMPBAIX = 1

@return nProp - Fator de proporcionalização quando a base de calculo do PCC é deferenciada 

@author Pâmela Bernardo 
@since  15/04/2016
/*/

Function VerBasePCC(lIRPFBaixa, nADBase)

	Local nProp		:= 1
	Local lCalcIssBx	:=	IsIssBx("P")
	Local lInssBx		:= SuperGetMv("MV_INSBXCP",.F.,"2") == "1"
	Local lPCCBaixa	:= SuperGetMv("MV_BX10925",.T.,"2") == "1"
	Local nVlrBruto	:= 0 
	Local nValImp		:= 0
	Local aAreaSE2	:= SE2->(GetArea())


	nValImp:= SE2->E2_SEST + SE2->E2_FABOV + SE2->E2_FETHAB + SE2->E2_FACS
	If !lIRPFBaixa
		nValImp += SE2->E2_IRRF
	Endif
	
	If !lCalcIssBx
		nValImp += SE2->E2_ISS
	Endif
	
	If !lInssBx
		nValImp += SE2->E2_INSS
	Endif
	
	If !lPCCBaixa
		nValImp += SE2->E2_PIS + SE2->E2_COFINS + SE2->E2_CSLL
	Endif
	
	nVlrBruto	:= SE2->E2_VALOR + nADBase + xMoeda(nValImp,1,SE2->E2_MOEDA,SE2->E2_EMISSAO,3,,SE2->E2_TXMOEDA) 
	
	nProp	:= nVlrBruto/SE2->E2_BASEPIS
	
	SE2->(RestArea(aAreaSE2))

Return nProp


//-------------------------------------------------------------------
/*/{Protheus.doc}MinPubRec
Retorna se ha reteção anterior levando em conta
o minimo para empresa pública.

@param cCli- Codigo do Cliente
@param cLoja - Loja do Cliente
@param cPrefixo - Prefixo do título
@param cNum - Numero do titulo	
@param cTipo - Tipo do titulo
@param cNaturez - Natureza do título
@param dVencrea - Data de vencimento real
@param dEmissao - Data de emissao
@param dEmis1


@return lRet - Retorna se ja houve retenção anterior

@since  09/05/16
/*/
//-------------------------------------------------------------------
Function MinPubRec(cCli, cLoja, cPrefixo, cNum, cTipo, cNaturez, dVencrea, dEmissao, dEmis1)

Local nVencto 	:= SuperGetMv("MV_VCPCCR",.T.,1)
Local dIniMes   := FirstDay( dVencrea ) 
Local dFimMes   := LastDay( dVencrea ) 
Local lRet		:= .F.
Local aStruct	:= {}
Local aCampos 	:= {}
Local cAliasQry	:= ""
Local cQuery	:= ""
Local nLoop		:= 0

Default cCli	:= ""
Default cLoja	:= ""
Default cPrefixo:= ""
Default cNum	:= ""
Default cTipo	:= ""
Default cNaturez:= ""

If nVencto == 2
	dIniMes   := FirstDay( dVencrea ) 
	dFimMes   := LastDay( dVencrea )
ElseIf nVencto == 1 .OR. EMPTY(nVencto)                                        
	dIniMes   := FirstDay( dEmissao ) 
	dFimMes   := LastDay( dEmissao )
ElseIf nVencto == 3 
	dIniMes   := FirstDay( dEmis1 ) 
	dFimMes   := LastDay( dEmis1 )			
Endif



#IFDEF TOP 
	        
		aCampos := { "E1_VALOR","E1_PIS","E1_COFINS","E1_CSLL","E1_IRF","E1_SABTPIS","E1_SABTCOF","E1_SABTCSL","E1_SABTIRF","E1_MOEDA","E1_VENCREA"} 
		aStruct := SE1->( dbStruct() ) 	
	
		SE1->( dbCommit() ) 
	   
	  	cAliasQry := GetNextAlias()
	
		//cQuery	:= "SELECT E1_VALOR,E1_PIS,E1_COFINS,E1_CSLL,E1_IRRF,E1_SABTPIS,E1_SABTCOF,E1_SABTCSL, E1_DESDOBR, "
		//cQuery	+=	"E1_PREFIXO,E1_NUM,E1_PARCELA,E1_TIPO,E1_CLIENTE,E1_LOJA,E1_NATUREZ,E1_MOEDA,E1_FATURA,E1_VENCREA, E1_BAIXA ,"		
		cQuery	:= "SELECT E1_PREFIXO,E1_NUM,E1_PARCELA,E1_TIPO,E1_CLIENTE,E1_LOJA,E1_NATUREZ,E1_VENCREA, E1_BAIXA , "
		cQuery += "	R_E_C_N_O_ RECNO FROM "
		cQuery += RetSqlName( "SE1" ) + " SE1 " 
		cQuery += "WHERE " 
		cQuery += "E1_FILIAL='"    + xFilial("SE1")       + "' AND " 
	
		//Considero apenas o cliente atual
		cQuery += "E1_CLIENTE='"   + cCli             + "' AND " 	
		//Considero apenas a loja atual
		cQuery += "E1_LOJA='"      + cLoja             + "' AND "
				
		If nVencto == 2
			cQuery += "E1_VENCREA>= '" + DToS( dIniMes )      + "' AND "		
			cQuery += "E1_VENCREA<= '" + DToS( dFimMes )      + "' AND "
		ElseIf nVencto == 1 .OR. EMPTY(nVencto)                                        
			cQuery += "E1_EMISSAO >= '" + DToS( dIniMes )       + "' AND "
			cQuery += "E1_EMISSAO <= '" + DToS( dFimMes )       + "' AND "
		ElseIf nVencto == 3 
			cQuery += "E1_EMIS1  >= '" + DToS( dIniMes )      + "' AND "
			cQuery += "E1_EMIS1  <= '" + DToS( dFimMes )      + "' AND "			
		Endif
		
		cQuery += "E1_TIPO IN " + FormatIn(MVABATIM,"|") + " AND "	                    
						
		cQuery += "D_E_L_E_T_=' '"                                             
		
		cQuery := ChangeQuery( cQuery ) 
		
		dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), cAliasQry, .F., .T. )
		
		//For nLoop := 1 To Len( aStruct ) 
			//If !Empty( AScan( aCampos, AllTrim( aStruct[nLoop,1] ) ) ) 
				//TcSetField( cAliasQry, aStruct[nLoop,1], aStruct[nLoop,2],aStruct[nLoop,3],aStruct[nLoop,4])
			//EndIf 			
		//Next nLoop 

		If !(cAliasQry)->(EOF())
			lRet	:= .T.
		EndIf
#ENDIF

Return lRet

/*/{Protheus.doc}Multiplica
Função que efetua uma multiplicação 
@return nRet - Produto da Multiplicação 
@author Norberto M Melo 
@since  04/10/2016
/*/
Static Function Multiplica(nCoef,nOper,lRound,nDec)
Local nRet := 0

Default nCoef := 0
Default nOper := 0
Default lRound := .T.
Default nDec := 2

If !Empty(nCoef)
	If lRound
		nRet := Round(nCoef*nOper,nDec)
	Else
		nRet := NoRound(nCoef*nOper,nDec)
	EndIf
EndIf

Return nRet

/*/{Protheus.doc}FINXIMP_V
Funcao utilizada para verificar a ultima versao do fonte FINXIMP aplicado no rpo do cliente, assim verificando 		 ³±±
a necessidade de uma atualizacao neste fonte.
    
@return cVersaoIMP - Numero formado pela data em que o FINXIMP foi atualizado, SEMPRE no formato AAAAMMDD 

@author Karen Honda 
@since  20/07/2016
@obs Utilizado pelo fonte FINA040|FINA050|FINA070|FINA080   
/*/

Function FINXIMP_V()
Local cVersaoIMP := "20160720" // Indica que a ultima atualizacao foi feita em 20/07/2016
Return cVersaoIMP //-- Retorna a ultima atualizacao do fonte

