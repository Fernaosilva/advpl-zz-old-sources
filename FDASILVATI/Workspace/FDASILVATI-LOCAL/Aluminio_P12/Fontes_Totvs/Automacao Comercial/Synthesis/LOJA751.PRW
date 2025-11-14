#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOTVS.CH"
#Include "TOPCONN.CH"
#Include "AP5MAIL.CH"
#Include "TBICONN.CH"
#Include "PROTHEUS.CH"                                                                                                        
#INCLUDE "LOJA751.CH" 

Static aXPrincipal  := {}   //Dados da tabela principal ou de cabecalho
Static aXItem       := {}   //Dados dos itens
Static aXIndice     := {}   //Dados do indice para localizar os registros para alteracao dos dados
Static aXMatriz     := {}   //Dados de todas as tabelas envolvidas que serao utilizados em funcoes especificas para cadastros complexos.

Static lPOSLJAUTO   := .F.      //Execauto para integracao com POS

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ LOJA751  บ Autor ณ Carlos E. Gorgulho บ Data ณ  07/03/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Leitura da Tabela Intermediaria dos dados a serem          บฑฑ
ฑฑบ          ณ importados via webservices.                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ			 ณ cWebService  - WebService para a importacao                บฑฑ
ฑฑบ          ณ cOrdem  - Codigo da Ordem de execucao dos metodos          บฑฑ
ฑฑบ          ณ cChave  - Chave do alias principal do processo.            บฑฑ
ฑฑบ          ณ cMetodo - Metodo para a importacao                         บฑฑ
ฑฑบ          ณ cPOSJob - Nome do job que esta executando a rotina         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ TOTVS S/A                                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Function LOJA751(cWebService, cMetodo, oXML, aMatriz,;
                           cXML, cMensagem, cPOSJob,;
                           lDeleta)
                           
Local nA, nB
Local aPOSCab  		:= {}       //Array do Cabe็alho do Or็amento/Venda
Local aPOSItens  	:= {}       //Array dos Itens do Or็amento/Venda
Local aPOSParcelas 	:= {}       //Array das Parcelas do Or็amento/Venda  
Local aDadosImps	:= {}
Local aDadosCanc	:= {}		//Array com itens cancelados para gravar na SLX
Local aCancAuxI		:= {}		//Array com itens cancelados para gravar na SLX AUX
Local aImpsOrigI	:= {}
Local aImpsItem		:= {}
Local aImpsItemSL2  := {}
Local aImpsCancSL2	:= {}
Local aImpsTotal	:= {}   
Local aPOSItensAux	:= {}
Local aPOSImpCab	:= {}
Local aImpsCabec	:= {}   
Local aImpsZeraI	:= {}
Local aImpsZeraSL2  := {}
Local aImpsZeraT    := {}

Local lValida		:= .F.		//Valida o or็amento   
Local lStValida		:= .F.		//Valida o Status? 
Local cChave		:= ""                              
Local nValImpPos 	:= 0	  
Local nBasImpPos	:= 0    
Local nAlqImpPos	:= 0
Local nValImpCab 	:= 0	  
Local nBasImpCab	:= 0    
Local nAlqImpCab	:= 0
Local nZ			:= 0
Local nY			:= 0                                
Local nV			:= 0          
Local nK			:= 0
Local nP			:= 0  
Local nX			:= 0
Local nL			:= 0
Local nM            := 0
Local nO            := 0
Local nPosVal		:= 0
Local nPosBas		:= 0
Local nPosTpSale	:= 0
Local nPosItCanc    := 0
Local nTamItensAux  := 0
Local nPosCodImp	:= 0
Local nPosBasImp 	:= 0
Local nPosValImp	:= 0
Local nPosAlqImp	:= 0
Local cIndTx		:= ""
Local cIndTxCab		:= ""
Local cValImpCam	:= ""
Local cBasImpCam	:= ""
Local cAlqImpCam	:= ""    
Local cValImpI		:= ""
Local cBasImpI		:= ""
Local cAlqImpI		:= ""    
Local cValImpT		:= ""
Local cBasImpT		:= ""
Local cAlqImpT		:= ""    
Local cBasImpCab	:= ""
Local cValImpCab	:= ""
Local cAlqImpCab	:= ""
Local cPromoItem	:= ""
Local cTES			:= ""
Local cImpDepTES	:= ""
Local lRet			:= .T.

Default cWebService := ""
Default cMetodo     := ""
Default oXML        := nil
Default aMatriz     := {}
Default cXML        := ""
Default cMensagem   := ""  
Default cPOSJob		:= ""  
Default lDeleta		:= .F.


Begin Sequence

	If  Empty(oXML)
		cMensagem := "LOJA751: LJ751Orcam: " + STR0032  //"Status nใo processado! Status: "
		Break
	EndIf

 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 //ณ Define a estrutura da Matriz aMatriz para facilitar a programacao.        ณ
 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	#Define drCmpALIAS  aMatriz[nA][1]
	#Define drCmpLINHA  aMatriz[nA][2]
	#Define drCmpCAMPO  aMatriz[nA][3][nB][1]
	#Define drCmpVALOR  aMatriz[nA][3][nB][2]
	#Define drCmpOBRIG  aMatriz[nA][3][nB][4]

 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 //ณ Separa cada informacao em suas matrizes.                                  ณ
 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	For nA := 1 to Len(aMatriz)                 	
	    aDados := {}	
	    cTES   := ""	                       
		For nB := 1 to Len(aMatriz[nA][3])  //Campos                           		
			LJ751AADD(@aDados, drCmpCAMPO, drCmpVALOR, (drCmpOBRIG=="1"), drCmpALIAS )
		Next nB		
		If  (drCmpALIAS == "SL1") .AND. Len(aDados) > 0
			aPOSCab := AClone(aDados)
		ElseIf  (drCmpALIAS == "SL2") .AND. Len(aDados) > 0
			
			nPosTpSale := aScan(aDados,{ |x| x[1] == "TYPESALE" } )
			
			//TRATAMENTO PARA IMPOSTOS LOCALIZADOS A NIVEL DE ITEM ( INTERNOS OU VAT)
			If Len(aMatriz[nA][7]) > 0 .AND. Len(aDados) > 0 .AND. nPosTpSale > 0 //.AND. aDados[nPosTpSale][2] == "1" //1- venta, 2- void - Tratamento para gravar os itens cancelados na SLX		
	            
	            cImpDepTes := ""
	            aDadosImps := {}
	            aImpsOrigI := {}				
				aImpsItem  := {}				
				aImpsZeraI := {}
				cTES 	   := ""

				For nZ := 1 to Len(aMatriz[nA][7])  										
						
					If  !( AllTrim(aMatriz[nA][7][nZ][4][2]) $ cImpDepTES)
						If Empty(cImpDepTES)
							cImpDepTES += AllTrim(aMatriz[nA][7][nZ][4][2])
						Else
							cImpDepTES += "/" + AllTrim(aMatriz[nA][7][nZ][4][2])
						EndIf  						
					EndIf       
			
					Aadd(aImpsOrigI,{AllTrim(aMatriz[nA][7][nZ][4][2]),;
									aMatriz[nA][7][nZ][5][2],;
									aMatriz[nA][7][nZ][6][2],;
									aMatriz[nA][7][nZ][7][2],;
									aDados[2][2]})																				
								//aImpsOrigI - 1-TaxAuthorit;2-TaxAbleAmount;3-TaxAmount;4-TaxPercentage;5Produto								
				Next nZ		   
				cTES := ""
				DbSelectArea("SB1")
				DbSetOrder(1)
				If SB1->(DbSeek(xFilial("SB1") + aDados[2][2]))
					cTES := SB1->B1_TS
					If AllTrim(SB1->B1_TIPO) == "CG" //.OR. AllTrim(SB1->B1_TIPO) == "SV"//Quando o produto for do tipo recargo ou servico busca a TES do produto e desconsidera depara 	
						If Empty(cTES)
						     cMensagem := "Los Productos del tipo Recargo o Servicio debe tener la TES(Sin Stock) en producto"
   						     Conout("LOJA751 - EXECAUTO LOJA701 - Los Productos del tipo Recargo o Servicio debe tener la TES en producto")
						     lRet	   := .F.
						Else							
							DbSelectArea("SF4")
							DbSetOrder(1)
							SF4->(DbSeek(xFilial("SF4")+cTES))
							If SF4->F4_ESTOQUE == "S"
							     cMensagem := "La TES de Productos del tipo Recargo o Servicio debe ser Sin Stock en producto - F4_ESTOQUE = N"
	   						     Conout("LOJA751 - EXECAUTO LOJA701 - La TES de Productos del tipo Recargo o Servicio debe ser Sin Stock en producto - F4_ESTOQUE = N")
							     lRet	   := .F.														
							EndIf
						EndIf					
					Else
						If !Empty(cTES)	
							DbSelectArea("SF4")
							DbSetOrder(1)
							SF4->(DbSeek(xFilial("SF4")+cTES))
							If SF4->F4_ESTOQUE == "N"
								cTES := LJ742DePr("TESNOEST",,cImpDepTES) //Busca TES na tabela depara MGA																		
							Else
								cTES := LJ742DePr("TES",,cImpDepTES) //Busca TES na tabela depara MGA				
							EndIf														
						EndIf
					EndIf
				EndIf
				
				If Empty(cTES)
					cTES := LJ742DePr("TES",,cImpDepTES) //Busca TES na tabela depara MGA				
				EndIf
							
				If Empty(cTES)
					DbSelectArea("SB1")
					DbSetOrder(1)
					If SB1->( DbSeek( xFilial("SB1") + aDados[2][2]) )
				    	cTES := SB1->B1_TS 				    
				    EndIf
				EndIf	
							
			    If Empty(cTES)						
					cTES := SuperGetMV("MV_TESSAI",,"501")				         		    
			    EndIf 
					
				Aadd(aDados,{"LR_TES",cTES,})   //ADICIONA A TES AO ITEM																		

				DbSelectArea("SF4")
				DbSetOrder(1)
				If SF4->(DbSeek(xFilial("SF4")+cTES))
					Aadd(aDados,{"LR_CF",SF4->F4_CF,})   //ADICIONA O CF AO ITEM																		
				EndIf

				Aadd(aImpsItem,{"ITEM",aDados[1][2]})																	
				Aadd(aImpsItem,{"PRODUCT",aDados[2][2]})													
				Aadd(aImpsItem,{"L2_TES",cTES,})   //ADICIONA A TES AO ITEM																						
                                                                                                            
				Aadd(aImpsZeraI,{"ITEM",aDados[1][2]})																	
				Aadd(aImpsZeraI,{"PRODUCT",aDados[2][2]})													
				Aadd(aImpsZeraI,{"L2_TES",cTES,})   //ADICIONA A TES AO ITEM																						
                                                                                                            								
				//Monta Matriz com todos os CPOLVR para zerar zerar todos impostos.
				For nV := 1 To 9      

					cBasImpI 	:= "L2_BASIMP" + cValToChar(nV)
					cValImpI 	:= "L2_VALIMP" + cValToChar(nV)
					cAlqImpI 	:= "L2_ALQIMP" + cValToChar(nV)
					                                       
					cBasImpT 	:= "L1_BASIMP" + cValToChar(nV)
					cValImpT 	:= "L1_VALIMP" + cValToChar(nV)
					
					//Popula array para zerar impostos no final(itens)					
					Aadd(aImpsZeraI,{cBasImpI,0})   //Base de imposto
					Aadd(aImpsZeraI,{cValImpI,0})   //Valor do imposto
					Aadd(aImpsZeraI,{cAlqImpI,0})   //Aliquota de imposto 					

					//Popula array para zerar impostos no final(Cabecalho)					
					Aadd(aImpsZeraT,{cBasImpT,0})   //Base de imposto no total
					Aadd(aImpsZeraT,{cValImpT,0})   //Valor do imposto no total					 				
				                                                                                 
				Next nV
				
				aDadosImps := TesImpInf(cTES)			                          
				                                 				
				For nV := 1 To Len(aDadosImps)      

					cIndTx := Substr(aDadosImps[nV][2],10,1)		      				      	

					cBasImpCam  := "LR_BASIMP" + cIndTx
					cValImpCam  := "LR_VALIMP" + cIndTx
					cAlqImpCam  := "LR_ALQIMP" + cIndTx        					

					cBasImpI 	:= "L2_BASIMP" + cIndTx
					cValImpI 	:= "L2_VALIMP" + cIndTx
					cAlqImpI 	:= "L2_ALQIMP" + cIndTx        
									                                           
					cBasImpT 	:= "L1_BASIMP" + cIndTx
					cValImpT 	:= "L1_VALIMP" + cIndTx
									
					//Popula array para zerar impostos no final(itens)					
					Aadd(aImpsZeraI,{cBasImpI,0})   //Base de imposto
					Aadd(aImpsZeraI,{cValImpI,0})   //Valor do imposto
					Aadd(aImpsZeraI,{cAlqImpI,0})   //Aliquota de imposto 					

					//Popula array para zerar impostos no final(Cabecalho)					
					Aadd(aImpsZeraT,{cBasImpT,0})   //Base de imposto no total
					Aadd(aImpsZeraT,{cValImpT,0})   //Valor do imposto no total					 
			
					For nK := 1 To Len(aImpsOrigI)      					
				
						If AllTrim(aDadosImps[nV][1]) == AllTrim(aImpsOrigI[nK][1])
						
							nBasImpPos := aImpsOrigI[nK][2]
					      	nValImpPos := aImpsOrigI[nK][3]
							nAlqImpPos := aImpsOrigI[nK][4]					      				      					

							If SLR->( FieldPos( cValImpCam ) ) > 0 .AND. SLR->( FieldPos( cBasImpCam ) ) > 0 //.AND. SLR->( FieldPos( cAlqImpCam ) ) > 0
								Aadd(aDados,{cBasImpCam,nBasImpPos,})   //Base de imposto
								Aadd(aDados,{cValImpCam,nValImpPos,})   //Valor do imposto
								Aadd(aDados,{cAlqImpCam,nAlqImpPos,})   //Aliquota de imposto - Criar campos L2/LR_ALQIMP ate 6					

								Aadd(aImpsItem,{cBasImpI,nBasImpPos})   //Base de imposto
								Aadd(aImpsItem,{cValImpI,nValImpPos})   //Valor do imposto
								Aadd(aImpsItem,{cAlqImpI,nAlqImpPos})   //Aliquota de imposto - Criar campos L2/LR_ALQIMP ate 6					
							
								nPosTpSale := aScan(aDados,{ |x| x[1] == "TYPESALE" } )
			
								If nPosTpSale > 0 //.AND. aDados[nPosTpSale][2] == "1" //1- venta, 2- void - Tratamento para gravar os itens cancelados na SLX
														
									If SL1->( FieldPos( cValImpT ) ) > 0 .AND. SL1->( FieldPos( cBasImpT ) ) > 0
										nPosVal := Ascan(aImpsTotal,{|x| AllTrim(x[1]) == cValImpT})
										nPosBas	:= Ascan(aImpsTotal,{|x| AllTrim(x[1]) == cBasImpT}) 										 
										If nPosVal == 0 .AND. nPosBas == 0 
										    If aDados[nPosTpSale][2] == "1" //1- venta, 2- cancelados
												Aadd(aImpsTotal,{cValImpT,nValImpPos})   //Valor do imposto
												Aadd(aImpsTotal,{cBasImpT,nBasImpPos})   //Base de imposto	
											Else	
												Aadd(aImpsTotal,{cValImpT,0})   //Valor do imposto
												Aadd(aImpsTotal,{cBasImpT,0})   //Base de imposto													 
											EndIf									
										Else										      									    
										    If aDados[nPosTpSale][2] == "1" //1- venta, 2- cancelados
											    aImpsTotal[nPosVal][2] += nValImpPos
												aImpsTotal[nPosBas][2] += nBasImpPos  
											Else	
											    aImpsTotal[nPosVal][2] -= nValImpPos
												aImpsTotal[nPosBas][2] -= nBasImpPos  
											EndIf																					   									    									
										EndIf	
									Else								
							            Conout("LOJA 751 -> Verificar se os campos LQ/L1_VALIMP" + cIndTx + " ou LQ/L1_BASIMP" + cIndTx + " ou LQ/L1_ALQIMP" + cIndTx + " estao criados") 									
										cMensagem := "LOJA 751 -> Verificar se os campos LQ/L1_VALIMP" + cIndTx + " ou LQ/L1_BASIMP" + cIndTx + " ou LQ/L1_ALQIMP" + cIndTx + " estao criados"
										lRet := .F.
									EndIf
								EndIf									
							Else        
					            Conout("LOJA 751 -> Verificar se os campos LR/L2_VALIMP" + cIndTx + " ou LR/L2_BASIMP" + cIndTx + " ou LR/L2_ALQIMP" + cIndTx + " estao criados") 
								cMensagem := "LOJA 751 -> Verificar se os campos LR/L2_VALIMP" + cIndTx + " ou LR/L2_BASIMP" + cIndTx + " ou LR/L2_ALQIMP" + cIndTx + " estao criados"
								lRet := .F.					            
							EndIf					
		
        	            EndIf
        	            
					Next nK

				Next nV	     
			EndIf	
			
			//Grava os dados do codigo promo - cod.promo/cod.promo
			If Len(aMatriz[nA][8]) > 0		
				cPromoItem := ""			
				For nP := 1 to Len(aMatriz[nA][8])  											
					If Empty(cPromoItem)
						cPromoItem += AllTrim(aMatriz[nA][8][nP][1][2])
					Else
						cPromoItem += "/" + AllTrim(aMatriz[nA][8][nP][1][2])
					EndIf  										
				Next nP		   								
				Aadd(aDados,{"LR_IDPROMO",cPromoItem,})                                  
				Aadd(aImpsItem,{"L2_IDPROMO",cPromoItem})   //Forca gravacao do promo quando execauto nao considera o campo				
			EndIf				
			
			nPosTpSale := aScan(aDados,{ |x| x[1] == "TYPESALE" } )
			
			If nPosTpSale > 0 .AND. aDados[nPosTpSale][2] == "2" //1- venta, 2- void - Tratamento para gravar os itens cancelados na SLX
				aadd(aDadosCanc, AClone(aDados))		
				aadd(aCancAuxI, AClone(aDados))										                                                    
				aadd(aImpsCancSL2, AClone(aImpsItem))			   														        							
			Else			
				aadd(aPOSItens, AClone(aDados))
				aadd(aImpsItemSL2, AClone(aImpsItem))			   														        			
				aadd(aImpsZeraSL2, AClone(aImpsZeraI))  			   														        							
			EndIf

        ElseIf  (drCmpALIAS == "SL4") .AND. Len(aDados) > 0
			aadd(aPOSParcelas, AClone(aDados))
        ElseIf  (drCmpALIAS == "IMP") .AND. Len(aDados) > 0
			aadd(aPOSImpCab, AClone(aDados))
		EndIf
		
	Next nA   	
		
	//Tratamento para itens cancelados x itens vendidos
	If Len(aDadosCanc) > 0	
		
		For nX := 1 To Len(aDadosCanc)      	 

			nSaldoQtd := 0	
			nSaldoVlr := 0 
			nQtdVend  := 0
      		nQtdCanc  := 0       
			nValVend  := 0
       		nValCanc  := 0       						

			If Len(aPOSItens) > 0	
		
				aPOSItensAux := AClone(aPOSItens)
                nTamItensAux := Len(aPOSItensAux)
				For nY := 1 To  nTamItensAux     						
        		    
        			If nY <= nTamItensAux 
        			
        			    nPosPrdV := aScan(aPOSItensAux[nY],{ |x| x[1] == "LR_PRODUTO"})
        			    nPosPrdC := aScan(aDadosCanc[nX],{ |x| x[1] == "LR_PRODUTO"}) 
        			    nPosQtdV := aScan(aPOSItensAux[nY],{ |x| x[1] == "LR_QUANT"}) 
        			    nPosQtdC := aScan(aDadosCanc[nX],{ |x| x[1] == "LR_QUANT"})  
        			    nPosValV := aScan(aPOSItensAux[nY],{ |x| x[1] == "LR_VLRITEM"}) 
        			    nPosValC := aScan(aDadosCanc[nX],{ |x| x[1] == "LR_VLRITEM"})
        		
		        		If Alltrim(aPOSItensAux[nY][nPosPrdV][2]) == Alltrim(aDadosCanc[nX][nPosPrdC][2]) .AND. aDadosCanc[nX][nPosQtdC][2]  > 0
																		
							nQtdVend := aPOSItensAux[nY][nPosQtdV][2]
			         		nQtdCanc := aDadosCanc[nX][nPosQtdC][2]       
							nValVend := aPOSItensAux[nY][nPosValV][2]
			         		nValCanc := aDadosCanc[nX][nPosValC][2]       
	
		                    If nQtdVend == nQtdCanc .AND. nSaldoQtd == 0
		                    
		                    	aDel(aPOSItensAux, nY)                        
		 						aSize(aPOSItensAux, Len(aPOSItensAux)-1) 
		 						nY := (nY - 1)   
		 						nTamItensAux := Len(aPOSItensAux)                     
		 					
		 						aDadosCanc[nX][nPosQtdC][2] := (aDadosCanc[nX][nPosQtdC][2] - nQtdCanc)                  
		                    
		                    Else
		                        
			                    nSaldoQtd := (nQtdVend - nQtdCanc)
			                    nSaldoVlr := (nValVend - nValCanc)		  
			                    
			                    If nSaldoQtd < aPOSItensAux[nY][nPosQtdV][2]
			                    
			                    	aPOSItensAux[nY][nPosQtdV][2] := nSaldoQtd//(aPOSItensAux[nY][nPosQtdV][2] - nSaldoQtd) 
									aPOSItensAux[nY][nPosValV][2] := nSaldoVlr//(aPOSItensAux[nY][nPosValV][2] - nSaldoVlr)
			                   
									nQtdVend := aPOSItensAux[nY][nPosQtdV][2]
					         		nQtdCanc := aDadosCanc[nX][nPosQtdC][2]       
									nValVend := aPOSItensAux[nY][nPosValV][2]
					         		nValCanc := aDadosCanc[nX][nPosValC][2]      

				                    If nQtdVend == nQtdCanc .AND. nSaldoQtd == 0
				                    
				                    	aDel(aPOSItensAux, nY)                        
				 						aSize(aPOSItensAux, Len(aPOSItensAux)-1) 
				 						nY := (nY - 1)                        
				 						nTamItensAux := Len(aPOSItensAux)                     					                  
		
			                        EndIf
			                    	 
			                    	aDadosCanc[nX][nPosQtdC][2] := (aDadosCanc[nX][nPosQtdC][2] - nQtdCanc)                  		                    
			                    
			                    EndIf							                    
		                    
		                    EndIf
		                	
						EndIf

					EndIf
				
				Next nY
		
			EndIf		
           
			aPOSItens := {}
			aPOSItens := AClone(aPOSItensAux)
                                                     
		Next nX
	EndIf		

	//TRATAMENTO PARA IMPOSTOS LOCALIZADOS A NIVEL DE CABECALHO (PERCEPCIONES)
	If Len(aPOSImpCab) > 0
			
		nValImpCab 	:= 0	  
		nBasImpCab	:= 0    
		nAlqImpCab	:= 0
           
		cBasImpCab 	:= ""
		cValImpCab 	:= ""
		cAlqImpCab 	:= ""
        cImpDepTes  := ""                                               
        cTES		:= ""
        cIndTxCab	:= ""
         
        aDadosImps 	:= {}
        aImpsCabec 	:= {}
                             			
		For nL := 1 to Len(aPOSImpCab)  	
   			    
   			    nPosCodImp := aScan(aPOSImpCab[nL],{ |x| x[1] == "TAXAUTHORI"})						
		
				If Empty(cImpDepTES)
					cImpDepTES += AllTrim(aPOSImpCab[nL][nPosCodImp][2])
				Else
					cImpDepTES += "/" + AllTrim(aPOSImpCab[nL][nPosCodImp][2])
				EndIf  						
		
		Next nL		   
		
		cTES := LJ742DePr("TES",,cImpDepTES) //Busca TES na tabela depara MGA				
		
		If Empty(cTES)
			cTES := SuperGetMV("MV_TESSAI",,"501")				         		    
		EndIf	
	
		aDadosImps := TesImpInf(cTES)			                          
		
		If Len(aDadosImps) > 0                               				
		
			For nM := 1 To Len(aDadosImps)      
	
				cIndTxCab := Substr(aDadosImps[nM][2],10,1)		      				      	
			                                           
				cBasImpCab 	:= "L1_BASIMP" + cIndTxCab
				cValImpCab 	:= "L1_VALIMP" + cIndTxCab
				cAlqImpCab 	:= "L1_ALQIMP" + cIndTxCab        					
				
				For nO := 1 To Len(aPOSImpCab)      					
	
	   			    nPosCodImp := aScan(aPOSImpCab[nO],{ |x| x[1] == "TAXAUTHORI"})
	   			    nPosBasImp := aScan(aPOSImpCab[nO],{ |x| x[1] == "TAXABLEAMO"})
   	   			    nPosValImp := aScan(aPOSImpCab[nO],{ |x| x[1] == "TAXAMOUNT"})
	   			    nPosAlqImp := aScan(aPOSImpCab[nO],{ |x| x[1] == "TAXPERCENT"})
	
					If AllTrim(aDadosImps[nM][1]) == AllTrim(aPOSImpCab[nO][nPosCodImp][2])
					
						nBasImpCab := aPOSImpCab[nO][nPosBasImp][2]
				      	nValImpCab := aPOSImpCab[nO][nPosValImp][2]
						nAlqImpCab := aPOSImpCab[nO][nPosAlqImp][2]				      				      					
	
						If SL1->( FieldPos( cValImpCab ) ) > 0 .AND. SL1->( FieldPos( cBasImpCab ) ) > 0

							Aadd(aImpsCabec,{cBasImpCab,nBasImpCab,})   //Base de imposto
							Aadd(aImpsCabec,{cValImpCab,nValImpCab,})   //Valor do imposto
							Aadd(aImpsCabec,{cAlqImpCab,nAlqImpCab,})   //Aliquota de imposto 

						Else        
				            Conout("LOJA 751 -> Verificar se os campos LQ/L1_VALIMP" + cIndTxCab + " ou LQ/L1_BASIMP" + cIndTxCab + " ou LQ/L1_ALQIMP" + cIndTxCab + " estao criados") 
							cMensagem := "LOJA 751 -> Verificar se os campos LQ/L1_VALIMP" + cIndTxCab + " ou LQ/L1_BASIMP" + cIndTxCab + " ou LQ/L1_ALQIMP" + cIndTxCab + " estao criados"
							lRet := .F.					            				            
						EndIf						

	        	    EndIf
	        	            
				Next nO
	
			Next nM	     

		EndIf

	EndIf	

 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 //ณ Inclusao e alteracao de Orcamento. Confirmacao de Pagamento.              ณ
 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If lRet
		LJ751GOrcam(oXML, aMatriz, aPOSCab, aPOSItens, ;
					aPOSParcelas, cXML, @cMensagem, aImpsItemSL2, aImpsTotal, aDadosCanc, aImpsCabec, aImpsZeraSL2, aImpsZeraT, aCancAuxI, ;
					aImpsCancSL2)
	EndIf	

End Sequence

Return Empty(cMensagem)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLJ751GOrcamบ Autor ณ Carlos E. Gorgulho บ Data ณ  07/03/14   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Importacao e geracao do Orcamento X Pedido de Venda.        บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ oXML  - Objeto que contem os dados do XML da importacao     บฑฑ
ฑฑบ          ณ aMatriz - matriz com os dados do XML para funcao especifica บฑฑ
ฑฑบ          ณ aPOSCab - matriz com os dados do cabecalho do orcamento     บฑฑ
ฑฑบ          ณ aPOSItens - matriz com os dados dos itens do orcamento      บฑฑ
ฑฑบ          ณ aPOSParcelas - matriz com os dados das parcelas do orcamentoบฑฑ
ฑฑบ          ณ cXML - XML Integracao com POS que ira gerar o cadastro 	   บฑฑ
ฑฑบ			 ณ	no Protheus. 											   บฑฑ
ฑฑบ          ณ cMensagem - Mensagem de erro no processo.                   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ TOTVS                                                       บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Static Function LJ751GOrcam(oXML, aMatriz, aPOSCab, aPOSItens,;
                            aPOSParcelas, cXML, cMensagem, aImpsItemSL2, aImpsTotal, aDadosCanc, aImpsCabec, aImpsZeraSL2, aImpsZeraT, aCancAuxI, ;
                            aImpsCancSL2)

Local nA             := 0                        //Contador do comando For
Local nB             := 0                        //Contador do comando For
Local nLenaPOSCab    := Len(aPOSCab)              //Tamanho de aPOSCab
Local cLogPath       := SuperGetMV("MV_LOGPATH",,"LOGS")   //Pasta para gravacao do log de erro pela funcao Mostraerro().
Local nReg           := 0                        //Grava o ultimo recno existente para verificar depois se o registro foi incluido
Local nValor         := 0	                     //Valor do produto presente
Local nQtde          := 0	                     //Qtade do produto presente
Local cTES           := ""   //TES para geracao do pedido de venda
Local nItem          := 0                        //Numero de itens do orcamento
Local cCliente       := ""                       //Codigo do cliente
Local cLoja          := ""                       //Loja do cliente
Local cRastro		 := SuperGetMV("MV_RASTRO")			// Verifica se a rastreabilidade esta' habilitada.
Local cOrcamento     := ""                       //Codigo do Orcamento criado pelo execauto()
Local aCampos        := {}                      //campos extras para gravacao especifica.
Local aSL4Aux        := {}                      //Matriz auxiliar para obter os dados da parcela (SL4)
Local aSL4           := {}                      //Matriz com todas as parcelas do Orcamento (SL4) 
Local lNovo       	 := .T. 
Local cKey			 := ""
Local aAreaMEY		 := {}
Local nRegMey		 := 0   
Local cMeyEcSeq		 := ""
Local cIndice		 := ""
Local dDtEmissao	 := CtoD("") //Data de Emissใo do Pedido 
Local nQtdParc   	 := 1
Local lPayPreSale	 := .F.		           
Local lPreSale		 := .F.
Local cOrcPos 		 := ""
Local cFilOrc 		 := "" 
Local cFilPre		 := ""
Local cNumOrc		 := ""
Local cCodEComm		 := "" 
Local cAlias		 := GetNextAlias()		// Alias da query
Local nRndMoed1 	 := MsDecimais(1) 		//BUSCA NCC
Local cDocCred		 := ""					//BUSCA NCC
Local nRecnoSE1		 := 0					//BUSCA NCC
Local cFilSE1 		 :=	""	                //BUSCA NCC
Local cNumTit 		 :=	""                  //BUSCA NCC
Local cSerTit 		 :=	""                  //BUSCA NCC
Local ni			 := 0
Local nD			 := 0                     
Local nY			 := 0
Local nJ			 := 0
Local nS			 := 0 
Local nC			 := 0
Local lSAE           := .F.
Local nValOrc		 := 0
Local nVlrEntrada	 := 0
Local lRetNCC		 := .T.
Local cL4AdmFin		 := ""      
Local nValorGer		 := 0

Private lMsHelpAuto  := .T.      // Variavel de controle interno do ExecAuto
Private lMsErroAuto  := .F.      // Variavel que informa a ocorrencia de erros no ExecAuto
Private INCLUI 		 := .T.      // Variavel necessaria para o ExecAuto identificar que se trata de uma inclusao
Private ALTERA 		 := .F.      // Variavel necessaria para o ExecAuto identificar que se trata de uma inclusao
Private aNCCItens	 := {}       
Private nNCCUsada	 := 0		 
Private nNCCGerada	 := 0		 

Default oXML         := nil
Default aMatriz      := {}
Default aPOSCab      := {}
Default aPOSItens    := {}
Default aPOSParcelas := {}    
Default aImpsItemSL2 := {}  
Default aImpsCancSL2 := {}                                                         
Default aDadosCanc	 := {}
Default aCancAuxI	 := {}
Default aImpsCabec	 := {} 
Default aImpsZeraSL2 := {}
Default aImpsZeraT	 := {}
Default cXML         := ""
Default cMensagem    := ""

lPOSLJAUTO      := .T.      //Execauto para eCommerce

cMensagem      := ""

Begin Sequence

	LjPreparaWs(cEmpAnt, cFilAnt)

	SetFunName("LOJA701") 

	cOrcPos := oXML:_SALE:_HEADER:_ID_SALE_POS:TEXT 

	If !Empty(oXML:_SALE:_HEADER:_ID_BRANCH:TEXT)
		cFilOrc := oXML:_SALE:_HEADER:_ID_BRANCH:TEXT 
	Else
		cFilOrc := FWXFilial("SL1")
	EndIf
	
	cFilOrc := Pad(cFilOrc,TamSX3( "L1_FILIAL")[1])    
	
	//Define se eh um pagamento de pre-venda e neste caso tem que excluir o orcamento original e incluir como venda paga o novo xml recebido
	If AllTrim(MDY->MDY_ECMETO) == "PAYPRESALE"
		lPayPreSale	:= .T.                     		
	EndIf                               
	
    //Define se eh uma pre-venda 
	If oXML:_SALE:_HEADER:_TYPE_SALE:TEXT = "2"
		lPreSale := .T.  
	EndIf
      
	If !Empty(oXML:_SALE:_HEADER:_ID_RETAIL_STORE:TEXT)  .AND. !lPreSale
		lPayPreSale	:= .T.
		cFilPre 	:= AllTrim(oXML:_SALE:_HEADER:_ID_RETAIL_STORE:TEXT)  
		cFilPre 	:= Pad(cFilPre,TamSX3( "L1_FILIAL")[1])
	EndIf
	      
                    
	// DELETAR O ORCAMENTO ORIGINAL E INCLUI-LO NOVAMENTE COM AS NOVAS CARACTERISTICAS E PAGAMENTO L1_SITUA = RX
	If lPayPreSale 
	
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณMonta query para buscar o orcamentoณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		cQuery := "SELECT "
		cQuery += "		SL1.R_E_C_N_O_ AS RECSL1 "
		cQuery += "	FROM " + RetSQLName("SL1") + " SL1 "
		cQuery += "	WHERE "
		cQuery += "			SL1.L1_FILIAL = '" + cFilPre + "' "
//		cQuery += "		AND SL1.L1_DTLIM >= '" + DtoS(dDataBase) + "' " //Retirada validacao ate Synthesis definir se havera tratamento para data limite
		cQuery += "  	AND SL1.D_E_L_E_T_ = ' ' "
		cQuery += "		AND SL1.L1_ORCPOS  = '" + cOrcPos + "' "
		cQuery += "		AND SL1.L1_SITUA  = 'AG' "	

		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAlias,.F.,.F.)
		
		lAchou := (cAlias)->( !EOF() ) 
		
		While (cAlias)->( !EOF() )	
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณPosiciona na SL1 para buscar os dados da vendaณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			dbSelectArea("SL1")
			SL1->( dbGoTo( (cAlias)->RECSL1 ) )
			
			cNumOrc := SL1->L1_NUM        

			(cAlias)->( dbSkip() )
		End

		DbSelectArea("SL1")
		DbSetOrder(1)
		If DbSeek(cFilPre+cNumOrc)
			Reclock("SL1",.F.)
			dbDelete()			   				
			SL1->(MsUnlock())
		EndIf                 

		DbSelectArea( "SL2" )
		SL2->(DbSetOrder(1)) //L2_FILIAL+L2_NUM+L2_ITEM+L2_PRODUTO
		If SL2->(DbSeek( cFilPre+SL1->L1_NUM ))
			While !SL2->(Eof()) .AND. cFilPre==SL2->L2_FILIAL .AND. SL2->L2_NUM == SL1->L1_NUM
				Reclock("SL2",.F.)
				dbDelete()			   				
				SL2->(MsUnlock())
				SL2->(dbSkip())
			End
		EndIf                 

		DbSelectArea( "SL4" )
		If DbSeek( cFilPre+SL1->L1_NUM )
			While !Eof() .AND. cFilPre==L4_FILIAL .AND. L4_NUM == SL1->L1_NUM
				Reclock("SL4",.F.)
				dbDelete()
				SL4->(MsUnlock())
				SL4->(dbSkip())
			End
		EndIf

        If cFilOrc == cFilPre
	        Aadd(aPOSCab, {"LQ_NUM", 	cNumOrc, NIL} )
		EndIf
		
	Endif
    
 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 //ณ Define a estrutura da Matriz aMatriz para facilitar a programacao.        ณ
 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	#Define drCmpALIAS  aMatriz[nA][1]
	#Define drCmpLINHA  aMatriz[nA][2]
	#Define drCmpCAMPO  aMatriz[nA][3][nB][1]
	#Define drCmpVALOR  aMatriz[nA][3][nB][2]
	#Define drCmpEXTRA  aMatriz[nA][4][nB][1]
	#Define drCmpVLREX  aMatriz[nA][4][nB][2]
  
	If  !( Empty(cMensagem) )  
		Break
	EndIf

 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 //ณ Verifica o codigo do cliente                                              ณ
 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
    For nA := 1 to nLenaPOSCab
    	If  (Alltrim(aPOSCab[nA][1]) == "LQ_CLIENTE")
    		cCliente := aPOSCab[nA][2]
    	ElseIf (Alltrim(aPOSCab[nA][1]) == "LQ_LOJA") 
    		cLoja := aPOSCab[nA][2]
    	ElseIf (Alltrim(aPOSCab[nA][1]) == "LQ_VLRTOT") 
    		nValOrc := aPOSCab[nA][2]    		
    	ElseIf(Alltrim(aPOSCab[nA][1]) == "LQ_EMISSAO") 
    		dDtEmissao := aPOSCab[nA][2] // Verifica็ใo da data de emissใo para montagem das parcelas
    	EndIf
    	If  !( Empty(cCliente) ) .And. !( Empty(cLoja) ) .AND. !Empty(dDtEmissao)
    	 	Exit
    	EndIf 	
    Next nA

    If  Empty(cCliente) .Or. Empty(cLoja)
		cMensagem := "LOJA751: LJ751GOrcmto: " + STR0061 //"C๓digo ou Loja do Cliente nใo localizado na Matriz do Cabe็alho do ExecAuto!"
		Break
	EndIf

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณMONTAGEM DOS PAGAMENTOS	   ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	                               
	For nA := 1 to Len(aPOSParcelas)
	                                          
	    cL4Forma  := LJ751Vlr(aPOSParcelas[nA], "L4_FORMA", "")
	    dL4Data	  := dDtEmissao
	    nL4Valor  := LJ751Vlr(aPOSParcelas[nA], "L4_VALOR", 0)
	    cL4AdmFin := LJ751Vlr(aPOSParcelas[nA], "L4_ADMINIS", "")
	    nQtdParc  := Val(LJ751Vlr(aPOSParcelas[nA], "L4_PARCTEF", ""))
	   
		
		If Empty(cL4Forma)
			cL4Forma  := SuperGetMV("MV_FORMPAD",,"$")		   
		EndIf                     
		                          
		If Empty(dL4Data)
		    dL4Data	  := dDataBase
		EndIf                     		
		
		If nL4Valor == 0 .OR. nL4Valor < 0
		    nL4Valor  := nValOrc 
		EndIf
		
	    nQtdParc  := If(nQtdParc<=0, 1, nQtdParc)

		DbSelectArea("SAE")
		DbSetOrder(1)
		If SAE->( DbSeek( xFilial("SAE") + AllTrim(cL4Forma)) )
			lSAE 	 := .T. 
			cL4Forma := SAE->AE_TIPO
		EndIf

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณA funcao LJ751Parcel, retorna os dados de cada parcela   ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If AllTrim(cL4Forma) $ "CC|CD|CO|FI" .OR. lSAE
			aParcelas := LJ751Parcel( cL4Forma, nL4Valor, dL4Data, nQtdParc, cCodEComm, @cL4AdmFin, @cMensagem, lSAE )
		Else
			aParcelas := LJ751Parcel( cL4Forma, nL4Valor, dL4Data, nQtdParc,,, @cMensagem, lSAE  )
		EndIf
		
		If  !( Empty(cMensagem) )
			Break
		EndIf	
	
		For nB := 1 to Len(aParcelas)
			         
	    	If aParcelas[nB][3] <= dDataBase
				nVlrEntrada += aParcelas[nB][1]        
			EndIf
		
			aSL4Aux := {}
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณAlimenta aSL4Auxณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			Aadd( aSL4Aux, {"L4_FORMA", cL4Forma, NIL}																  							)	// L4_FORMA
			Aadd( aSL4Aux, {"L4_VALOR", aParcelas[nB][1], NIL}																					)	// L4_VALOR
			Aadd( aSL4Aux, {"L4_CGC", LJ751Vlr(aPOSParcelas[nA], "L4_CGC", ""), NIL}   															)	// L4_CGC
			Aadd( aSL4Aux, {"L4_SITUA", Space(0), NIL}		   											 		 								)	// L4_SITUA
			Aadd( aSL4Aux, {"L4_DATA", aParcelas[nB][3], NIL}														 							)	// L4_DATA
			Aadd( aSL4Aux, {"L4_ADMINIS", cL4AdmFin, NIL}	   														  							)	// L4_ADMINIS
			Aadd( aSL4Aux, {"L4_NUMCART", PADR(LJ751Vlr(aPOSParcelas[nA], "L4_NUMCART", ""), TamSx3("L4_NUMCART")[1]), NIL}	  					)	// L4_NUMCART
			Aadd( aSL4Aux, {"L4_TELEFON", PADR(LJ751Vlr(aPOSParcelas[nA], "L4_TELEFON", ""), TamSx3("L4_TELEFON")[1]), NIL}						)	// L4_TELEFON
			Aadd( aSL4Aux, {"L4_VENDTEF", IIF(AllTrim(cL4Forma) $ "CC|CD", "S", ""), NIL}										   				)	// L4_VENDTEF
			Aadd( aSL4Aux, {"L4_PARCTEF", CValToChar(nQtdParc), NIL}												  							)	// L4_PARCTEF
			Aadd( aSL4Aux, {"L4_ACRSFIN", 0, NIL}                                                                         						)	// L4_ACRSFIN
			Aadd( aSL4Aux, {"L4_FORMAID", "", NIL}                                                                         						)	// L4_FORMAID
			Aadd( aSL4Aux, {"L4_CHEQID", "", NIL}                                                                         						)	// L4_FORMAID
			Aadd( aSL4Aux, {"L4_VLMOED1", 0, NIL}                                                                         						)	// L4_FORMAID						
			Aadd( aSL4, aSL4Aux )
		Next nB                     
	    
    Next nA
    
    If  !( Empty(cL4AdmFin) )
        Aadd(aPOSCab, {"LQ_ADMFIN", cL4AdmFin, NIL} ) //Adiciona a Administradora Financeira
    EndIf

 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 //ณ Verifica se utiliza Lote, caso positivo, irแ retornar mensagem de erro!   ณ
 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If  !( Empty(cMensagem) ) .Or. (cRastro == "S") 
		Break
	EndIf
           
	If Val(oXML:_SALE:_HEADER:_CREDIT_VALUE:TEXT) > 0
		LjIncNcc(oXML)
    EndIf
     
 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 //ณ Processa o ExecAuto                                                       ณ
 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	DbSelectArea("SL1")
	DbSetorder(0)
	DbGoBottom()
	nReg := Recno()                      
	
	DbSetorder(1)
	ConOut("Start ExecAuto LOJA701") 
	MSExecAuto({|a,b,c,d,e,f,g,h| Loja701(a,b,c,d,e,f,g,h)},.F.,3,"","",{},aPOSCab,aPOSItens,aSL4)
	CoNout("Finish ExecAuto LOJA701") 
	                                  
	MEY->( SoftLock('MEY') )  //Volta a trava logica da tabela intermediaria que o execauto() retira apos execucao.
	
	If  lMsErroAuto .Or. !( Empty(cMensagem) )
		If  !( Empty(cMensagem) )  //Pode retornar erro de execucao nao reportado pelo ExecAuto()
			cMensagem := "LOJA751: LJ751GOrcmto: " + STR0046 + CRLF + cMensagem       //"Erro no ExecAuto"
		Else	
	    	cMensagem := "LOJA751: LJ751GOrcmto: " + STR0046 + CRLF + MostraErro(cLogPath)    //"Erro no ExecAuto"
	    EndIf	
	
	    ConOut("...")
		ConOut(cMensagem)
    	ConOut("...")
    	
		DisarmTransaction() // Libera sequencial
		RollBackSx8()         
		Break
	EndIf    
	
	DbSelectArea("SL1")
	
 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 //ณ Libera o Orcamento para gravabatch ou como orcamento(pre-venda).				ณ
 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
    RecLock("SL1",.F.)
	If lPreSale .AND. !lPayPreSale
    	SL1->L1_SITUA  	:= "AG"             //Grava como or็amento aguardando pagamento	
	Else
    	SL1->L1_SITUA	:= "RX"             //Libera para o LJGRVBatch    	
    	SL1->L1_TIPO	:= "V"				
    EndIf
	
	//Zera os impostos antes de substituir
	If Len(aImpsZeraT) > 0	
	    For nJ := 1 To Len(aImpsZeraT)       
	
			&(aImpsZeraT[nJ][1]) := aImpsZeraT[nJ][2]	
	
	    Next nJ	                                                       
	EndIf

	//Atualiza totais de impostos recebido pelo POS a nivel dos itens(Internos ou VAT)
	If Len(aImpsTotal) > 0	
	    For nJ := 1 To Len(aImpsTotal)       
	
			&(aImpsTotal[nJ][1]) := aImpsTotal[nJ][2]	
	
	    Next nJ	                                                       
	EndIf
	    
	//Atualiza totais de impostos recebido pelo POS a nivel do cabecalho(Percepciones)
	If Len(aImpsCabec) > 0	
	    For nC := 1 To Len(aImpsCabec)       
	
			&(aImpsCabec[nC][1]) := aImpsCabec[nC][2]	
	
	    Next nC	                                                       
	EndIf
        	
	If !Empty(oXml:_SALE:_HEADER:_OFFICIAL_BILL:TEXT)
		SL1->L1_DOC 	:= oXml:_SALE:_HEADER:_OFFICIAL_BILL:TEXT
		SL1->L1_SERIE 	:= oXml:_SALE:_HEADER:_SERIE_OFFICIAL_BILL:TEXT	 
		SL1->L1_NUMCFIS	:= oXml:_SALE:_HEADER:_OFFICIAL_BILL:TEXT
        SL1->L1_EMISNF 	:= IIf(Empty(oXML:_SALE:_HEADER:_DT_EMIS_NF:TEXT), Date(), CtoD(oXml:_SALE:_HEADER:_DT_EMIS_NF:TEXT))                                                                                                          
    EndIf     
           
    SL1->L1_PDV 	 := oXml:_SALE:_HEADER:_PDV_NUMBER:TEXT
    SL1->L1_OPERADO	 := oXml:_SALE:_HEADER:_ID_OPERATOR:TEXT  
    SL1->L1_ESTACAO  := oXml:_SALE:_HEADER:_ID_WORKSTATION:TEXT 
    SL1->L1_VLRTOT	 := Val(oXml:_SALE:_HEADER:_TOTAL_VALUE:TEXT)
    SL1->L1_VLRLIQ	 := Val(oXml:_SALE:_HEADER:_NET_VALUE:TEXT)
    SL1->L1_VALBRUT	 := Val(oXml:_SALE:_HEADER:_VL_GROSS:TEXT)
    SL1->L1_VALMERC	 := Val(oXml:_SALE:_HEADER:_VL_MERC:TEXT)
    SL1->L1_ORCPOS	 := oXml:_SALE:_HEADER:_ID_SALE_POS:TEXT  
    SL1->L1_NUMMOV	 := IIf(Empty(oXML:_SALE:_HEADER:_ID_SHIFT:TEXT), "01", oXML:_SALE:_HEADER:_ID_SHIFT:TEXT)        

   	If nVlrEntrada > 0
		SL1->L1_ENTRADA := nVlrEntrada         
	EndIf
       
	If SL1->L1_PARCELA == 0
		SL1->L1_PARCELA := 1
	EndIf       
          
    MsUnLock()   

//Zera os valores dos impostos calculados pelo Protheus para considerar o valor enviado pela Synthesis
	If Len(aImpsZeraSL2) > 0	
		For nD := 1 To Len(aImpsZeraSL2)      						
			DbSelectArea("SL2")
			DbSetOrder(1) //L2_FILIAL+L2_NUM+L2_ITEM+L2_PRODUTO 
			If DbSeek(xFilial("SL2")+SL1->L1_NUM+aImpsZeraSL2[nD][1][2]+aImpsZeraSL2[nD][2][2])	
			    Reclock("SL2",.F.)
				If !Empty(oXml:_SALE:_HEADER:_OFFICIAL_BILL:TEXT)
					SL2->L2_DOC 	:= oXml:_SALE:_HEADER:_OFFICIAL_BILL:TEXT
					SL2->L2_SERIE 	:= oXml:_SALE:_HEADER:_SERIE_OFFICIAL_BILL:TEXT	 
					SL2->L2_VENDIDO	:= "S"
			    EndIf     				
				SL2->(MsUnlock())
		    
			    For nY := 3 To Len(aImpsZeraSL2[nD])                               
					Reclock("SL2",.F.)
			
					&(aImpsZeraSL2[nD][nY][1]) := aImpsZeraSL2[nD][nY][2]
			
					SL2->(MsUnlock())
	            Next nY
	        EndIf	            
		Next nD
	EndIf

//Altera os valores dos impostos calculados pelo Protheus para que os valores sejam fieis ao calculo do PDV
	If Len(aImpsItemSL2) > 0	
		For nD := 1 To Len(aImpsItemSL2)      						
			DbSelectArea("SL2")
			DbSetOrder(1) //L2_FILIAL+L2_NUM+L2_ITEM+L2_PRODUTO
			If DbSeek(xFilial("SL2")+SL1->L1_NUM+aImpsItemSL2[nD][1][2]+aImpsItemSL2[nD][2][2])	
			    Reclock("SL2",.F.)
				If !Empty(oXml:_SALE:_HEADER:_OFFICIAL_BILL:TEXT)
					SL2->L2_DOC 	:= oXml:_SALE:_HEADER:_OFFICIAL_BILL:TEXT
					SL2->L2_SERIE 	:= oXml:_SALE:_HEADER:_SERIE_OFFICIAL_BILL:TEXT	 
					SL2->L2_VENDIDO	:= "S"
			    EndIf     				
				SL2->(MsUnlock())
		    
			    For nY := 3 To Len(aImpsItemSL2[nD])                               
					Reclock("SL2",.F.)
			
					&(aImpsItemSL2[nD][nY][1]) := aImpsItemSL2[nD][nY][2]
			
					SL2->(MsUnlock())
	            Next nY
	        EndIf	            
		Next nD
	EndIf

//AJUSTA VALORES DE IMPOSTOS DE ACORDO COM OS ITENS QUE FORAM CANCELADOS
	If Len(aImpsCancSL2) > 0	
		nD := 0
		For nD := 1 To Len(aImpsCancSL2)      						
			DbSelectArea("SL2")
			DbSetOrder(3) //L2_FILIAL+L2_SERIE+L2_DOC+L2_PRODUTO
			If DbSeek(xFilial("SL2")+SL1->L1_SERIE+SL1->L1_DOC+aImpsCancSL2[nD][2][2])	
			    nY := 3
			    For nY := 3 To Len(aImpsCancSL2[nD])                               
			        If (SubStr(aImpsCancSL2[nD][nY][1],1,9) == "L2_BASIMP" .OR. SubStr(aImpsCancSL2[nD][nY][1],1,9) == "L2_VALIMP")
						
						If &(aImpsCancSL2[nD][nY][1]) > aImpsCancSL2[nD][nY][2]
						
							Reclock("SL2",.F.)
					
							&(aImpsCancSL2[nD][nY][1]) -= aImpsCancSL2[nD][nY][2]
					
							SL2->(MsUnlock())
						
						EndIf                  
						
					EndIf	
	            Next nY
	        EndIf	            
		Next nD
	EndIf

//Grava os itens cancelados no POS na tabela SLX
	If Len(aCancAuxI) > 0	
		For nS := 1 To Len(aCancAuxI)      						

			DbSelectArea("SLX")   
			DbSetOrder(1) 	//LX_FILIAL+LX_PDV+LX_CUPOM+LX_SERIE+LX_ITEM
			
			RecLock("SLX", .T.)
			SLX->LX_FILIAL  := xFilial("SLX")
			SLX->LX_PDV     := aCancAuxI[nS][aScan(aCancAuxI[nS],{ |x| x[1]== "LR_PDV"})][2]
			SLX->LX_OPERADO := SL1->L1_OPERADO
			SLX->LX_DTMOVTO := dDatabase
			SLX->LX_HORA    := Time()
			SLX->LX_CUPOM   := SL1->L1_ORCPOS
			SLX->LX_SERIE   := SL1->L1_SERIE	
			SLX->LX_ITEM	:= aCancAuxI[nS][aScan(aCancAuxI[nS],{ |x| x[1]== "LR_ITEM"})][2]
			SLX->LX_TPCANC  := "A"
			SLX->LX_VALOR   := aCancAuxI[nS][aScan(aCancAuxI[nS],{ |x| x[1]== "LR_VLRITEM"})][2]
			SLX->LX_PRODUTO := aCancAuxI[nS][aScan(aCancAuxI[nS],{ |x| x[1]== "LR_PRODUTO"})][2]
			SLX->LX_QTDE    := aCancAuxI[nS][aScan(aCancAuxI[nS],{ |x| x[1]== "LR_QUANT"})][2]
			SLX->LX_SUPERVI := "PDV PARCEIRO"
			SLX->LX_SITUACA := "00"		
			MsUnlock()
		Next nS
	EndIf		

//	Realiza a baixa quando venda(pgto confirmado) utilizando NCC como forma de pagamento    
   	If Val(oXML:_SALE:_HEADER:_CREDIT_VALUE:TEXT) > 0 .AND. SL1->L1_SITUA  == "RX" 
		For ni := 1 to Len(aNCCItens)	
			cFilSE1 := LJ755Fil(oXml:_Sale:_NCC:_ID_BRANCH:TEXT,"SE1")
			cNumTit := aNCCItens[ni][3]
			cSerTit := aNCCItens[ni][9]	
					
			dbSelectArea("SE1")
			SE1->( dbSetOrder(1) )		//E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
			lAchou 	  := SE1->( dbSeek( cFilSE1 + cSerTit + cNumTit ) )    
			cDocCred  := SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO+SE1->E1_LOJA
			nRecnoSE1 := SE1->(Recno())
			
			If lAchou
					
				nNccUsada := Val(oXML:_SALE:_HEADER:_CREDIT_VALUE:TEXT)
				//Gera nova NCC para o cliente, caso seja necessario  
				If nNccGerada > 0 // Pelo conceito Synthesis a NCC eh gerada no PDV - Caso se modifique o conceito alimentar nNccGerada e devolver o numero da NCC gerada ao Bridge - No momento foi alinhado que sera tratado pelo saldo da NCC
					lRetNCC := StaticCall( WSFRTNCC	, FrtIncluiNCC		,;
									aNCCItens		, 	nNccUsada		, nNccGerada		, SL1->L1_DOC		,;
									SL1->L1_SERIE	,	SL1->L1_OPERADO	, SL1->L1_EMISSAO	, SL1->L1_CLIENTE	,;
									SL1->L1_LOJA	,	@nValorGer	) 
				EndIf
				
						
			EndIf
		Next ni	


		If lRetNCC
			//Inclui tipo CR para as NCCs usadas na venda
			lRetNCC := StaticCall( WSFRTNCC		, FrtIncluiCR		,;
								SL1->L1_SERIE	, @cDocCred			, @nRecnoSE1	, SL1->L1_DOC		,;
								SL1->L1_SERIE	, SL1->L1_CLIENTE	, SL1->L1_LOJA	, SL1->L1_CREDITO	,;
								SL1->L1_OPERADO	, nNccUsada			, nNccGerada   	, aNccItens			)
	
				//Efetua a compensacao
				If lRetNCC
					StaticCall(	LOJXFUNC , LjInMovNCC	,;
								aNccItens, MsDecimais(1), cDocCred	,;
								nRecnoSE1, nNccUsada	, nNccGerada)        										
				EndIf
		EndIf			


	EndIf    	

    ConOut("...")
	cOrcamento := SL1->L1_NUM
	Conout("LOJA751: LJ751GOrcmto : " + STR0047)     //"Sucesso na execu็ใo do ExecAuto"
	ConOut(STR0048 + cOrcamento)   //"Or็amento: "
    ConOut("...")
    
	If  !( Empty(cMensagem) )
	    Break
	EndIf    

 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 //ณ Gravacao dos dados extras na SL4.                                              ณ
 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
    If Len(aSL4) > 0

	   	DbSelectArea("SL4")
	   	DbSetOrder(1) //L4_FILIAL+L4_NUM+L4_ORIGEM
		   
		If !(DbSeek(xFilial("SL4")+SL1->L1_NUM))

			For nA := 1 to Len(aSL4)
				DbSelectArea("SL4")

			    Reclock("SL4",.T.)   
				SL4->L4_FILIAL 	:= xFilial("SL4") 
				SL4->L4_NUM		:= SL1->L1_NUM			    

			    For nY := 1 To Len(aSL4[nA])                               

					&(aSL4[nA][nY][1])  := aSL4[nA][nY][2]
				
		   		Next nY	                     

				SL4->(MsUnlock())		   

			Next nA
	
		EndIf
	
	   	LJ751GrvSL4(SL1->L1_NUM, aSL4)
    
    EndIf

End Sequence

lPOSLJAUTO   := .F.      //Execauto para integracao Pos

Return Empty(cMensagem)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLJ751Parcelบ Autor ณ Carlos E. Gorgulho บ Data ณ  07/03/14   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Verifica as parcelas do Integracao com POS para gerar a SL4.บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ cFormaPgto - Forma de pagamento                             บฑฑ
ฑฑบ          ณ nTotal - Valor total do orcamento                           บฑฑ
ฑฑบ          ณ dData - Data com a adicao de dias da virada do recebimento  บฑฑ
ฑฑบ          ณ nQtdParc - Quantidade de parcelas                           บฑฑ
ฑฑบ          ณ cCodEComm - Codigo da administradora no Integracao com POS  บฑฑ
ฑฑบ          ณ cL4AdmFin - Retorna o codigo da administradora no Protheus  บฑฑ
ฑฑบ          ณ cMensagem - Mensagem de erro no processo.                   บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ TOTVS                                                       บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Static Function LJ751Parcel(cFormaPgto, nTotal, dData, nQtdParc,;
                            cCodEComm, cL4AdmFin, cMensagem, lSAE)

Local nTamE1Dup := TamSX3("E1_PARCELA")[1]	// Tamanho do campo no SX3
Local aParcelas	:= {}						// Array de parcelas do pagamento
Local aArea		:= GetArea()				// Armazena a area ativa
Local nVlrSobra	:= 0						// Resto do total apos ter dividido as parcelas
Local nVlrParc	:= 0						// Valor de cada parcela
Local nVlrReal	:= 0						// Valor Real sem as taxas cobradas pela administradora financeira
Local nTaxa	 	:= 0						// Taxa cobrada pela Adm.Fin.
Local nDias	 	:= 0						// Data com a adicao de dias da virada do recebimento
Local cCodCli	:= SA1->A1_COD				// Codigo do cliente
Local cLojCli	:= SA1->A1_LOJA				// Loja do cliente
Local cNomeCli	:= SA1->A1_NOME				// Nome do cliente
Local nI		:= 0						// Contador do For

Default cFormaPgto := "$"
Default nTotal	   := 0
Default dData 	   := dDataBase
Default nQtdParc   := 1
Default cCodEComm  := " "
Default cL4AdmFin  := " "
Default cMensagem  := " "
Default lSAE       := .F.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//|		-ESTRUTURA aParcelas-		|
//|aParcelas[1] VALOR PARCELA		|		
//|aParcelas[2] VALOR REAL			|		
//|aParcelas[3] DATA DE VENCIMENTO	|
//|aParcelas[4] PARCELA				|
//|aParcelas[5] COD. CLIENTE		|
//|aParcelas[6] LOJA CLIENTE		|
//|aParcelas[7] NOME CLIENTE		|
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู    

If nQtdParc == 0
	nQtdParc := 1
EndIf

Begin Sequence

	If AllTrim(cFormaPgto) $ "CC|CD|FI|CO" .OR. lSAE

		DbSelectArea("SAE")
		DbSetOrder(1) //AE_FILIAL + AE_COD
		
		If  SAE->( DbSeek( xFilial("SAE") + AllTrim(cL4AdmFin)) )
			If  (SAE->AE_FINPRO == "N")
				nDias		:= SAE->AE_DIAS
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณSe a administradora financeira nao estiver cadastrado|
				//| como cliente a funcao L070IncSAI a inclui           |
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				L070IncSA1()
				cCodCLi		:= SAE->AE_COD
				cLojCli		:= "01"
				cNomeCli	:= SAE->AE_DESC
			EndIf
			nTaxa     := SAE->AE_TAXA
			cL4AdmFin := SAE->AE_COD
		Else
			cMensagem := "LOJA751: LJ751Parcel: " + STR0059 + cCodEComm  //"Administradora nใo localizada referente ao c๓digo Integracao com POS: "
			ConOut(cMensagem)
			Break
		EndIf
	EndIf
	
	nVlrReal	:= nTotal								// Valor Real sem as taxas cobradas pela administradora financeira
	nVlrParc 	:= Round( (nTotal / nQtdParc), 2 ) 	// Valor de cada parcela
	nVlrSobra 	:= nTotal - (nVlrParc * nQtdParc) 		// Resto do total apos ter dividido as parcelas
	dData 		+= nDias								// Data com a adicao de dias da virada do recebimento
	
	For nI := 1 To nQtdParc
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณA partir da segunda parcela, adicionamos 30d a data de cada parcelaณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If nI > 1
			dData += 30
		EndIf
	
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณAdicionamos a sobra ao valor da ultima parcelaณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If nI == nQtdParc
			nVlrParc += nVlrSobra
		EndIf
	
		Aadd( aParcelas,	{	nVlrParc   			,;
								nVlrReal			,;
								dData				,;
								PadL(nI, nTamE1Dup)	,;
								cCodCli				,;
								cLojCli				,;
								cNomeCli			})
	
	Next nI
	
End Sequence        

RestArea(aArea)

Return aParcelas

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ LJINCNCC	  บ Autor ณ Carlos E. Gorgulho บ Data ณ  07/03/14   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Realiza a inclusao das NCCs vinculadas a venda nas tabelas   บฑฑ
ฑฑบ          ณ MDJ                                                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ TOTVS                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
                         
Static Function LjIncNcc(oXML)

Local aArea		:= GetArea()  				// Armazena ultima area utilizada
Local aAreaSE1	:= SE1->( GetArea() )		// Armazena area da tabela SE1
Local aNCCProc	:= {}						// Array com as NCCs para processamento
Local cFilSE1	:= ""						// Filial da tabela SE1
Local cNumTit	:= ""						// Numero do titulo
Local cSerTit	:= ""						// Serie do titulo
Local lLjNCCOr	:= .F.						// Informa se a NCC sera mantida no orcamento (F4)
Local lAchou	:= .F.						// Informa que encontrou o titulo da SE1
Local nMoedaCor	:= 1       	   		     	// Moeda da venda
Local nTxMoeda	:= 1        		       	// Taxa da moeda				
Local nFor		:= 0   						// Contador do For

lLjNCCOr := SuperGetMv("MV_LJNCCOR", Nil, .F.)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณDefine a moeda padrao a ser utilizada para a vendaณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If cPaisLoc <> "BRA"
	nMoedaCor	:= SuperGetMV("MV_LJMDORC",,1)
	nTxMoeda	:= RecMoeda(dDataBase,nMoedaCor)
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ	Monta array com as NCCs para processamento ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If ValType(oXml:_Sale:_NCC) == "O"

	aADD(aNCCProc, {oXml:_Sale:_NCC:_ID_BRANCH:TEXT					,;		// Filial
					oXml:_Sale:_NCC:_NCC_NUMBER:TEXT				,;		// Numero da NCC
					oXml:_Sale:_NCC:_NCC_SERIE:TEXT					,;		// Serie da NCC
					Val(oXml:_Sale:_NCC:_VALUE_TOTAL:TEXT)			,;		// Valor total
					oXml:_Sale:_NCC:_ID_CUSTOMER:TEXT				,;		// Cliente
					oXml:_Sale:_NCC:_RETAIL_STORE_CUSTOMER:TEXT		,;		// Loja do Cliente
					oXml:_Sale:_NCC:_DT_VALID_NCC:TEXT				} )		// Data de Validade

ElseIf ValType(oXml:_Sale:_NCC) == "A"

	For nFor := 1 to Len(oXml:_Sale:_NCC)
	
		aADD(aNCCProc, {oXml:_Sale:_NCC[nFor]:_ID_BRANCH:TEXT				,;		// Filial
						oXml:_Sale:_NCC[nFor]:_NCC_NUMBER:TEXT				,;		// Numero da NCC
						oXml:_Sale:_NCC[nFor]:_NCC_SERIE:TEXT				,;		// Serie da NCC
						Val(oXml:_Sale:_NCC[nFor]:_VALUE_TOTAL:TEXT)		,;		// Valor total
						oXml:_Sale:_NCC[nFor]:_ID_CUSTOMER:TEXT				,;		// Cliente
						oXml:_Sale:_NCC[nFor]:_RETAIL_STORE_CUSTOMER:TEXT	,;		// Loja do Cliente
						oXml:_Sale:_NCC[nFor]:_DT_VALID_NCC:TEXT			} )		// Data de Validade
	
	Next nFor

EndIf

For nFor := 1 to Len(aNCCProc)

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ	Tratamento da filial ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู 
	If aNCCProc[nFor][1] <> FWXFilial("SE1")
		cFilSE1 := aNCCProc[nFor][1]
	Else
		cFilSE1 := FWXFilial("SE1")
	EndIf
	
 	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ	Informacoes da NCC   ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู 
	cNumTit		:= aNCCProc[nFor][2]
	cSerTit		:= aNCCProc[nFor][3]
	nNCCUsada	+= aNCCProc[nFor][4]	
	
	cFilSE1 := Pad(cFilSE1,TamSX3( "E1_FILIAL")[1])
	cSerTit := Pad(cSerTit,TamSX3( "E1_PREFIXO")[1])
	cNumTit := Pad(cNumTit,TamSX3( "E1_NUM")[1])

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ	Posiciona no Titulo ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู 
	dbSelectArea("SE1")
	SE1->( dbSetOrder(1) )		//E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
	lAchou :=  SE1->( dbSeek( cFilSE1 + cSerTit + cNumTit ) )
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ	Grava as NCCs para baixa posterior ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู 
	If lAchou	
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ	Adiciona item no aNCCItens ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู 
			LjNCCItens(@aNCCItens, nTxMoeda)
			
			//Informa que utilizou a NCC no array de itens
			aNCCItens[Len(aNCCItens)][1] := .T.
				
	EndIf
		
Next nFor

RestArea(aAreaSE1)
RestArea(aArea)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLJ751AADD บ Autor ณ Carlos E. Gorgulho บ Data ณ  07/03/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Se nao estiver em branco adiciona o campo para gravacao.   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ aDados - Matriz a ter os dados adicionados                 บฑฑ
ฑฑบ          ณ cCampo - Campo a ser adicionado na matriz de gravacao      บฑฑ
ฑฑบ          ณ xValor - Valor a ser adicionado na matriz de gravacao      บฑฑ
ฑฑบ          ณ lObrigatorio - se for verdadeiro sera adicionado mesmo em  บฑฑ
ฑฑบ          ณ                branco                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ TOTVS                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Static Function LJ751AADD(aDados, cCampo, xValor, lObrigatorio)

Default aDados       := {}
Default cCampo       := ""
Default xValor       := "" 
Default lObrigatorio := .F.

If  lObrigatorio .Or. !( Empty(xValor) )
	aadd(aDados,{cCampo,xValor,})
EndIf

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLJ751Vlr    บ Autor ณ Carlos E. Gorgulho บ Data ณ  07/03/14   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Verifica se retorna o valor na Matriz ou, caso nao tenha, o  บฑฑ
ฑฑบ          ณ valor Padrao.                                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ aMatriz - matriz que ira receber o valor passado no parametroบฑฑ
ฑฑบ          ณ cCampo - Campo sendo verificado se existe na matriz          บฑฑ
ฑฑบ          ณ xDefault - valor padrao caso nao encontre na matriz          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ TOTVS                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Static Function LJ751Vlr(aMatriz, cCampo, xDefault)

Local nPos   := Ascan(aMatriz, {|x| Alltrim(x[1]) == Alltrim(cCampo)})  //Posicao do campo na matriz
Local xValor := nil          //Valor obtido da matriz ou valor padrao

Default aMatriz  := {}
Default cCampo   := ""
Default xDefault := ""

If  (nPos <= 0)
    xValor := xDefault
Else 
	xValor := aMatriz[nPos][2]
EndIf     

Return xValor

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLJ751GrvSL4บ Autor ณ Carlos E. Gorgulho บ Data ณ  07/03/14   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Gravacao dos dados extras da SL4.                           บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ cL1Num  - Numero do Orcamento                               บฑฑ
ฑฑบ          ณ aSL4 - parcelas com os dados a serem gravados na SL4        บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ TOTVS                                                       บฑฑ
ฑฑศออออออออออฯอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Static Function LJ751GrvSL4(cL1Num, aSL4)

Local nA            //Contador do comando For
Local nB            //Contador do comando For

Default cL1Num := ""
Default aSL4   := {}
    
For nA := 1 to Len(aSL4)
 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 //ณ Monta as variaveis de memoria para analise.                               ณ
 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	For nB := 1 to Len(aSL4[nA])
	    If  (ValType(aSL4[nA][nB][2]) == "D")
			&("M->" + aSL4[nA][nB][1] + " := CtoD('" + DtoC(aSL4[nA][nB][2]) + "')")
		ElseIf (ValType(aSL4[nA][nB][2]) $ "CNL")
			&("M->" + aSL4[nA][nB][1] + " := " + ValToSQL(aSL4[nA][nB][2]))
		EndIf	 
	Next nB
 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 //ณ Posiciona a SL4.                                                          ณ
 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
   	DbSelectArea("SL4")
   	DbSetOrder(1) //L4_FILIAL+L4_NUM+L4_ORIGEM
   
	If  !( DbSeek(xFilial("SL4")+cL1Num) )
 		cMensagem := "LOJA751: LJ751POrcmto: " + STR0040 + cL1Num     //"Nใo encontrou os Pagamentos do Or็amento (SL4)! Or็amento: "
    	Break   	    
    EndIf
                     
    While !( Eof() ) .And. (L4_FILIAL+L4_NUM == xFilial("SL4")+cL1Num)

	 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	 //ณ Localiza a SL4 correspondente.                                            ณ
	 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
    	If  (SL4->L4_FORMA != M->L4_FORMA)
    		DbSkip()
    		Loop
    	EndIf
    	
	 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	 //ณ Altera os dados de pagto na SL4 exceto os campos relacionados na condicao.ณ
	 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
    	RecLock("SL4",.F.)
    	
    	For nB := 1 to Len(aSL4[nA])            
    	    If  !(Alltrim(aSL4[nA][nB][1]) $ "L4_FILIAL|L4_NUM|L4_DATA|L4_VALOR|L4_FORMA|L4_ADMINIS") .And. (FieldPos(aSL4[nA][nB][1]) > 0)
				FieldPut(FieldPos(aSL4[nA][nB][1]), aSL4[nA][nB][2]) 
			EndIf	
		Next nB
    	
    	MSUnLock()
    	
    	DbSkip()
    End	
   
Next nA

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLJ751ECAuto บ Autor ณ Carlos E. Gorgulho บ Data ณ  07/03/14   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Retorna o valor da variavel _LJECAUTO.                       บฑฑ
ฑฑบ          ณ                                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ TOTVS                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
                         
Function LJ751ECAuto()
 
// A FUNCAO EH SOH ISSO MESMO                                                               
// TEM QUE FAZER O MESMO TRATAMENTO PARA ESTA IGUAL LJ862ECAuto FAZ NOS DEMAIS FONTES DO LOJA    

Return lPOSLJAUTO