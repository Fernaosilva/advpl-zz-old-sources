#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH" 
#INCLUDE "STPOS.CH"    
#INCLUDE "STBRULESDISCOUNTTOTAL.CH"

Static ldescreg := .F.

//-------------------------------------------------------------------
/*/{Protheus.doc} STBTotRlDi
Function Regra de Desconto Total

@param 	 nValueTotal		Valor Total da Venda
@param 	 cCliCode			Codigo do Cliente
@param 	 cCliStore			Loja do Cliente
@author  Varejo
@version P11.8
@since   29/03/2012
@return  aRet[1]	   		LRULETOTAP		   			1 // Alguma regra foi aplicada?
@return  aRet[2]	   		NNEWTOTAL			 		2 // Valor total despois da aplicada(s) a(s) regra(s)
@return  aRet[3]	  		NPERDESCTO					3 // Percentual de desconto total aplicado em relacao ao valor total antigo
@return  aRet[4]	  		NOLDTOTAL					4 // Valor total antes da aplicada(s) a(s) regra(s) 
@obs     					
@sample
/*/
//-------------------------------------------------------------------
Function STBTotRlDi( nValueTotal, cCliCode, cCliStore, lPgto,;
									 cForma, oPnlAdconal)
                                                                          
Local aRet					:= {}			// Retorno da Funcao
Local lApplyRule			:= .F.			// Aplicou alguma Regra de Desconto?  
Local cValDesc			:= ""			// Valor de sugestao de desconto para informar usuario
Local nNewValueTotal		:= 0			// Novo Total. Desconto aplicado
Local nValueDiscount		:= 0			// Valor do desconto que foi aplicado
Local nDiscPerTotal		:= 0			// Percentual total do desconto pela(s) regras(s). Pode ocorrer mais de uma regra.
Local nTotValueDiscount	:= 0			// Valor total dos descontos aplicados acumulados
Local nValSuggestion		:= 0			// Valor que falta para alcancao o inicial do range da regra
Local aRules				:= {}			// Regras de Desconto no Total 
Local aRange				:= {}			// Range de valores da regra
Local aAppRules			:= {}			// Armazena Informacoes das Regras Aplicadas
Local aSuggestion		:= {}			// Armazena Sugestoes de regra de desconto
Local nJ					:= 0			// Contador
Local nI					:= 0 			// Contador
Local nX					:= 0 			// Contador
Local cSimbMoeda  		:= SuperGetMV( "MV_SIMB" + Str( STBGetCurrency(),1 ) ) 
Local oModelCesta   	:= STDGPBModel()// Model da cesta
Local cREFGRD           := ""           // Chave ref. a posicao da grid para a tabela MGB - Brindes
Local aProduto 			:= {}           // Array com as informações do produto a ser consultado se existe estoque 
Local aLocal   			:= {}			// Array com as informações sobre a loja do produto que devera ser consultado se existe estoque
Local aBrindes          := {}           // Array com os brindes disponiveis em estoque
Local aSldEst           := {}			// Array de retorno da função "Lj7SldEst" que consta as informações sobre o estoque 
Local nCont 			:= 0            // Contador do array que armazena o brindes disponiveis no estoque
Local aBonificados      := {} 			// Array com os produtos bonificados disponiveis 
Local nValor            := 0            // Valor de checagem para carregar a tela de selecao de produtos bonificados
Local cFormPg		    := STDGPBasket( "SL1" , "L1_FORMPG" )// Forma de pagamento da venda
Local lGrava            := .T.          // Controle sobre a gravacao do brinde

Default nValueTotal 	:= 0					
Default cCliCode 		:= ""					
Default cCliStore 		:= ""	
Default cForma          := ""           // Forma de pagamento obrigatoria     
Default lPgto           := .F.          // Checa Forma de pagamento 
Default oPnlAdconal     := Nil          // Objeto do Resumo de Pagamento

If nValueTotal == 0
	nValueTotal := STFSaleTotal() 
EndIf 

If Empty(cCliCode)
	cCliCode := STDGPBasket( "SL1" , "L1_CLIENTE" )
EndIf

If Empty(cCliStore)
	cCliStore := STDGPBasket( "SL1" , "L1_LOJA" )
EndIf      
   
ParamType 0 Var nValueTotal	AS Numeric		Default 0
ParamType 1 Var cCliCode 	AS Character	Default ""
ParamType 2 Var cCliStore 	AS Character	Default ""
    
/*/	
	Valor total da venda for 0,01 a regra total nao tem como ser aplicada, a venda deve ter no minimo o valor 0,01    		
/*/  

nNewValueTotal := nValueTotal
	 
If nValueTotal >= 0.01
	
	aRules := STDTotRlDi( cCliCode	, cCliStore,, lPgto )
	
	If Len(aRules) > 0 
	
		/*/	
			Ordena o array pelo segundo campo MEJ->MEJ_PRINUM
		/*/ 
		aRules := aSort(aRules,,,{|x,y| x[MEJ_PRINUM] < y[MEJ_PRINUM]}) 
		
		For nI := 1 To Len(aRules)
		
			/*/	
				Busca o Range da Regra
			/*/ 
			aRange := STDRangRul( aRules[nI][MEI_CODREG] )
			
			For nJ:= 1 To Len( aRange )	
				
				If nValueTotal >= aRange[nJ][1] .AND. nValueTotal <= aRange[nJ][2] // Valida Range
							 			
					  Do Case
						Case aRange[nJ][6] = '1'//DESCONTO     
							/*/	
								Calculo dos valores da regra. (Acumulativo para mais de uma regra)
							/*/ 											
							Do Case
								Case aRange[nJ][nMB2_PDESC] > 0 // PERCENTUAL
																
									If !((nNewValueTotal - (nNewValueTotal * (aRange[nJ][nMB2_PDESC] / 100 ))) < 0.01)
										/*/	
											Chamada Desconto na Proxima Venda
										/*/ 
										If STWNxtSalD( 	"T"		, NIL 		   					, NIL						, nNewValueTotal 	, ;
															NIL		, aRules[nI][MEI_CODREG] 	, aRange[nJ][nMB2_PDESC]	, NIL				)
											
										Else                  
										
								   			lApplyRule := .T. 							   			
								   			/*/	
												Realizar calculos sempre por valor						   			
											/*/ 
								   			nValueDiscount 		:= nNewValueTotal * ( aRange[nJ][nMB2_PDESC] / 100 )
								   			nTotValueDiscount 	:= nTotValueDiscount + nValueDiscount
								   			nNewValueTotal 		:= nNewValueTotal - nValueDiscount
								   			
								   			AADD( aAppRules , { aRules[nI] , aRange[nJ] } )
								   			
								   		EndIf
							   			
						   			EndIf
									
								Case aRange[nJ][nMB2_VLRFX] > 0 // VALOR
								
									If !(aRange[nJ][nMB2_VLRFX] > nNewValueTotal) .AND. !((nNewValueTotal - aRange[nJ][nMB2_VLRFX]) < 0.01)
										/*/	
											Chamada Desconto na Proxima Venda
										/*/ 
										If STWNxtSalD( 	"T"   	, NIL 		   					, NIL	, nNewValueTotal 			, ;
															NIL		, aRules[nI][MEI_CODREG] 	, NIL	, aRange[nJ][nMB2_VLRFX]	)
											
										Else 
											  
											lApplyRule := .T.
								   			/*/	
												Realizar calculos sempre por valor						   			
											/*/ 						   			
								   			nValueDiscount 		:= aRange[nJ][nMB2_VLRFX]
								   			nTotValueDiscount	:= nTotValueDiscount + nValueDiscount
								   			nNewValueTotal 		:= nNewValueTotal - nValueDiscount						   			
								   			
								   			AADD( aAppRules , { aRules[nI] , aRange[nJ] } )
								   			
								   		EndIf
							   			
									EndIf
									
			    	    	EndCase
			    	    	
			    	    Case aRange[nJ][6] = '2' .AND. AliasIndic("MGB") //BONIFICACAO     

					    	cREFGRD := aRange[nJ][7]
							 
							DbSelectArea("MGB")
							MGB->(DbSetOrder(1)) //MGB_FILIAL+MGB_CODREG+MGB_IDPROD
							If MGB->(DbSeek(xFilial("MGB")+aRules[nI][1]+cREFGRD))      
								While MGB->(!BOF() .And. MGB->MGB_FILIAL+MGB->MGB_CODREG+MGB->MGB_IDPROD = xFilial("MGB")+aRules[nI][1]+cREFGRD)		
									nPrice := STBSearchPrice(MGB->MGB_CODPRO)
									
									If !Empty(MGB->MGB_DESCPR)//Valor do produto possui desconto em Porcentagem
											 nValor := nPrice - ((nPrice / 100) * MGB->MGB_DESCPR)
										 	
										Else
										 	If !Empty(MGB->MGB_DESCVL)//Valor do produto possui desconto em Valor
												nValor := (nPrice - MGB->MGB_DESCVL)
											Else
										   		//valor cheio do produto
											    nValor := nPrice 		    
										 	Endif									
									Endif									
									
									If nValor > 0								
										
										If len(aBonificados) > 0
											For nX := 1 to len(aBonificados) 
												If alltrim(substr(aBonificados[nX][1],1,at('-', aBonificados[nX][1])-1))  == alltrim(MGB->MGB_CODPRO )  
													lGrava := .F.
												Endif
											Next nX
										Endif
													
										If lGrava
											aAdd(aBonificados,{AllTrim(MGB->MGB_CODPRO)+" - ";
														+AllTrim(Posicione( "SB1",1,xFilial( "SB1" )+alltrim(MGB->MGB_CODPRO),"SB1->B1_DESC" )),;
														MGB->MGB_DESCPR, MGB->MGB_DESCVL,nPrice}) 					
										Endif	
										
										nValor := 0
									 Endif								
																		
									MGB->(DbSkip())
								EndDo	
							Endif	

							//Executa a tela para selecionar a bonificação
							If !Empty(aBonificados) .AND. FindFunction("STIBONIFSelection")
								STIBONIFSelection( ,aRules[nI][1], cREFGRD, MB8->MB8_CODPROD,;
												aBonificados, .T., cForma, oPnlAdconal)//Importante: NAO usar STIExchangePanel porque ocorre erro de PANEL
							Endif	
			    	
			    	    Case aRange[nJ][6] = '3' .AND. AliasIndic("MGB") //BRINDE	
				    	
				    	    cREFGRD := aRange[nJ][7]
				    	
					    	//Consistencia para exibir os brindes por Total
							DbSelectArea("MGB")
							MGB->(DbSetOrder(1))  //MGB_FILIAL+MGB_CODREG+MGB_IDPROD
							If MGB->(DbSeek(xFilial("MGB")+aRules[nI][1]+cREFGRD ))     
								
								nCont := 1
								
								While MGB->(!BOF() .And. MGB->MGB_FILIAL+MGB->MGB_CODREG+MGB->MGB_IDPROD = xFilial("MGB")+aRules[nI][1]+ cREFGRD )		
							        
									aadd( aProduto , { .T.,alltrim(oModelCesta:GetValue("SL1MASTER" , "L1_LOJA")), MGB->MGB_CODPRO ,AllTrim(Posicione( "SB1",1,xFilial( "SB1" )+alltrim(MGB->MGB_CODPRO),"SB1->B1_DESC" )), MGB->MGB_QTDPRO })
									aAdd( aLocal, alltrim(oModelCesta:GetValue("SL1MASTER" , "L1_LOJA")))
									
								   	lContinua := STBRemoteExecute("Lj7SldEst" , { aProduto , aLocaL} , NIL, .F. , @aSldEst )
				     	        
							        If lContinua
							    		If aSldEst[nCont][5][nCont][2] > 0 //Produtos disponiveis em estoque
											If len(aBrindes) > 0 
												For nX := 1 to len(aBrindes) 
													If alltrim(substr(aBrindes[nX],1,at('-', aBrindes[nX])-1))  == alltrim(MGB->MGB_CODPRO )
														lGrava := .F.
													Endif
												Next nX
											Endif
													
											If lGrava
												aAdd(aBrindes,AllTrim(MGB->MGB_CODPRO)+" - "+;
													AllTrim(Posicione( "SB1",1,xFilial( "SB1" )+alltrim(MGB->MGB_CODPRO),"SB1->B1_DESC" ))) 
											Endif	
										Endif		
									Endif
							
									MGB->(DbSkip())
		
									nCont := nCont +1							
								EndDo	
							Endif	
						
			    			//Executa a tela para selecionar as opções de brinde
							If !Empty(aBrindes)
							    STIPanBrindeSelection(aRules[nI][1], cREFGRD, MB8->MB8_CODPROD, aBrindes,;
							    	.F., cForma, oPnlAdconal)//Importante: NAO usar STIExchangePanel porque ocorre erro de PANEL   							    
							Endif	
	
					  EndCase  
			    // SUGESTAO DE REGRA DE DESCONTO	
			  	ElseIf !(lApplyRule) .AND. STFGetCfg("lSugRuleDisc") //Sugestao de Desconto por regra  
			  	 
					// Valor da venda + Valor de margem para apresentar sugestao de regra de desconto para alcancar  valor inicial do range 
			  		If nValueTotal + STFGetCfg("nVlrRngSugRD") >= aRange[nJ][nMB2_VLRINI]
			  			
						/*/	
							Armazena Sugestao
						/*/ 						
						nValSuggestion := aRange[nJ][nMB2_VLRINI] - nValueTotal // Valor que deve ser adicionado para alcancar a regra
				  		
				  		AADD( aSuggestion , cSimbMoeda + " " + cValToChar(nValSuggestion) ) 
					  				  						  			
				   		Do Case 
					  								  		
							Case aRange[nJ][nMB2_PDESC] > 0 // PERCENTUAL							 									
															
								AADD( aSuggestion , cValToChar( aRange[nJ][nMB2_PDESC] ) + "%" )
								
							Case aRange[nJ][nMB2_VLRFX] > 0 // VALOR
									
								If 	!(aRange[nJ][nMB2_VLRFX] > nNewValueTotal) .AND. !((nNewValueTotal - aRange[nJ][nMB2_VLRFX]) < 0.01)								
									AADD( aSuggestion , cSimbMoeda + " " + cValToChar( aRange[nJ][nMB2_VLRFX] ) ) 									
								Else								
									aSuggestion := {}								
								EndIf
								
				    	EndCase       
				    	
				    EndIf
				EndIf
			Next nJ                                                   	
			
			// Se acumulativo nao verifica as demais				
			If lApplyRule .AND. aRules[nI][MEI_ACUMUL] == "N"
				Exit
			EndIf
			
		Next nI
	EndIf
EndIf	

If lApplyRule 				
	lApplyRule := STBPromPgto(cForma) //nova verificação com desconto pela forma de pagamento
	if !lApplyRule
		nValueDiscount 		:= 0
		nTotValueDiscount 	:= 0
		nNewValueTotal 		:= 0
	EndIf
EndIf

If lApplyRule
				
		nDiscPerTotal := ( nTotValueDiscount * 100 ) / nValueTotal // Percentual total depois da(s) regras(s) aplicadas 					
		
		If STFGetCfg("lRuleDiscShow")// Se mostra regras aplicadas 
			
			STFMessage("STBTotRlDi","ALERT", STR0001) //"Regra de Desconto: Aplicado desconto no total segundo a(s)s seguinte(s) regra(s): "
			
			For nI:=1 To Len(aAppRules)			
				STFMessage("STBTotRlDi","ALERT", STR0002 + aAppRules[nI][1][4] ) //Regra de Desconto:				
			Next nI
			
		EndIf
		
		STWTotDisc( nTotValueDiscount , "V" , "RULEDISC")
		
		// Sinaliza que teve desconto no total vindo de alguma regra cadastrada
		ldescreg := .T.
		
Else
	
	If STFGetCfg("lSugRuleDisc") //Sugestao de Desconto por regra  
	    
		If Len(aSuggestion) > 0
			
			STFMessage(	"STBTotRlDi","ALERT", STR0003 + cValToChar(aSuggestion[1]) + ;
						 	STR0004 + STR0005 + aSuggestion[2])  // "Sugestão de Regra de Desconto: Adicionando mais: será concedido desconto de: 													
		EndIf
	
	EndIf
		
EndIf

AADD( aRet , lApplyRule )
AADD( aRet , nNewValueTotal )
AADD( aRet , nTotValueDiscount )
AADD( aRet , nDiscPerTotal )
AADD( aRet , nValueTotal ) 

STFShowMessage("STBTotRlDi")																									
													
Return aRet							

//-------------------------------------------------------------------
/*/{Protheus.doc} STBPromPgto 
Function para verificar se existe promocao por forma de pagamento

@param 	 
@author  Varejo
@version P11.8
@since   24/07/2014
@return  
@obs     					
@sample
/*/
//-------------------------------------------------------------------
Function STBPromPgto(cForma,cTipo) 

Local aRules	:= {}			// Regras de Desconto no Total 
Local aRange			:= {}			// Range de valores da regra
Local nJ				:= 0			// Contador
Local nI				:= 0 			// Contador
Local nX 				:= 0 			// variavel de controle
Local nValueTotal  		:= 0	        // valor total da venda
Local cCliCode 	    	:= ""	        // cliente da venda
Local cCliStore 		:= ""           // loja da venda
Local aForms 			:="" 			// recebe as formas de pagamento cadastrada na regra de desconto
Local lRet              := .F.          // variavel de retorno

Default cForma	:= ""
Default cTipo	:= ""

Begin Transaction

	If nValueTotal == 0
		nValueTotal := STFSaleTotal() 
	EndIf 
	
	If Empty(cCliCode)
		cCliCode := STDGPBasket( "SL1" , "L1_CLIENTE" )
	EndIf
	
	If Empty(cCliStore)
		cCliStore := STDGPBasket( "SL1" , "L1_LOJA" )
	EndIf      
	
	aRules := STDTotRlDi( cCliCode	, cCliStore,,.T. )
	
	If Len(aRules) > 0 
	
		/*/	              	
			Ordena o array pelo segundo campo MEJ->MEJ_PRINUM
		/*/ 
		aRules := aSort(aRules,,,{|x,y| x[MEJ_PRINUM] < y[MEJ_PRINUM]}) 
		
		For nI := 1 To Len(aRules)
		
			/*/	
				Busca o Range da Regra
			/*/ 
			aRange := STDRangRul( aRules[nI][MEI_CODREG],cTipo)//Filtra o tipo de promocao(desconto/bonificacao/brinde)
			
			For nJ:= 1 To Len( aRange )	
				
				If nValueTotal >= aRange[nJ][1] .AND. nValueTotal <= aRange[nJ][2] // Valida Range
							 			
				 	/*/	
						Busca as Formas de Pagamento
					/*/
					aForms := STDPayForms( aRules[nI][MEI_CODREG],cTipo )
										
			    Endif
			
			Next nJ
			    
		Next nI	

    Endif

    If !Empty(aForms)
   		For nI := 1 To Len(aForms)
    		If aForms[nI] == cForma
    			lRet := .T.
    		Endif
    	Next nI	
    ELseIf Len(aRules) > 0  // Se tiver regras cadastradas, retorna verdadeiro para todas as formas 		
    	lRet := .T.
    Endif
End Transaction
	
Return lRet

//-------------------------------------------------------------------
/*{Protheus.doc} STIDescRegVar
Verifica se teve desconto no total referente a alguma regra de desconto
varejo cadastrada.

@param   	lRet			.T. 
@author  	Vendas & CRM
@version 	P11
@since   	11/12/2015
@return  	ldescreg
@obs     
@sample
/*/
//-------------------------------------------------------------------
Function STIDescRegVar(lRet)
DEFAULT lRet := .F.

lRet := ldescreg

Return lRet 