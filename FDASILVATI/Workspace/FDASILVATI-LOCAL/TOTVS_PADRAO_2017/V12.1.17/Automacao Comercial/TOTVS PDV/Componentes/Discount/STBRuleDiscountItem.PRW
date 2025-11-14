#INCLUDE "PROTHEUS.CH"
#INCLUDE "PARMTYPE.CH"
#INCLUDE "STPOS.CH"   
#INCLUDE "STBRULESDISCOUNTITEM.CH"

Static lLimpRegra := .F.
 
//-------------------------------------------------------------------
/*/{Protheus.doc} STBItemRlDi
Function Regra de Desconto

@param 	 nItemLine			Número do Item
@param 	 cItemCode			Codigo Produto
@param 	 nValueItem			Valor
@param 	 nAmount			Quantidade
@param 	 cTypeProd			Tipo do Produto Mostruario/Saldao
@param 	 cCliCode			Código do Cliente
@param 	 cCliStore			Codigo da Loja
@author  Varejo
@version P11.8 
@since   29/03/2012
@return  aRet[1]	   		LRULEAPPLY		   			1 // Alguma regra foi aplicada?
@return  aRet[2]	   		NNEWTOTAL			 		2 // Valor total despois da aplicada(s) a(s) regra(s)
@return  aRet[3]	  		NPERDESCTO					3 // Percentual de desconto total aplicado em relacao ao valor total antigo
@return  aRet[4]	  		NOLDTOTAL					4 // Valor total antes da aplicada(s) a(s) regra(s) 
@obs     					
@sample
/*/
//-------------------------------------------------------------------
Function STBItemRlDi( 	nItemLine	, cItemCode 	, nValueItem 	, nAmount , ;
							cTypeProd	, cCliCode		, cCliStore				)
                                                                          
Local aRet					:= {}			// Retorno da Funcao
Local lApplyRule			:= .F.			// Aplicou alguma Regra de Desconto?  
Local nNewValueItem			:= 0			// Novo valor do Item
Local nValueDiscount		:= 0			// Valor do desconto que foi aplicado
Local nDiscPerTotal			:= 0			// Percentual total do desconto pela(s) regras(s). Pode ocorrer mais de uma regra.
Local nTotValueDiscount		:= 0			// Valor total dos descontos aplicados acumulados
Local aRules				:= {}			// Regras de Desconto no Total 
Local aAppRules				:= {}			// Armazena Informacoes das Regras Aplicadas
Local nI					:= 0 			// Contador
Local oModelCesta   		:= STDGPBModel()// Model da cesta
Local nQuantBuy				:= 0            // Contador da quantidade de produtos já comprados e que estao na cesta
Local lDel 					:= .F.          // Variavel de controle de itens cancelados da cesta
Local nTotBrinde            := 0            // Quantidade total de brindes 
Local yI					:= 0 			// Contador
Local xI					:= 0 			// Contador
Local nX					:= 0 			// Contador
Local nTotRegras            := 0            // Total de regras de desconto
Local aProduto 				:= {}           // Array com as informações do produto a ser consultado se existe estoque 
Local aLocal   				:= {}			// Array com as informações sobre a loja do produto que devera ser consultado se existe estoque
Local aSldEst               := {}			// Array de retorno da função "Lj7SldEst" que consta as informações sobre o estoque 
Local aBrindes              := {}           // Array com os brindes disponiveis em estoque
Local aBonificados          := {}           // Array com as bonificacoes da regra
Local nReGRAQTDE            := 0            // Quantidade de produtos necessarios comprar para ganhar o brinde.
Local nCont 				:= 0            // Contador do array que armazena o brindes disponiveis no estoque
Local nPrice 				:= 0            // preco do item bonificado
Local cTPRegra              := ""           // Tipo de regra (Item ou Total)
Local cRefGrid              := ""           // referencia do item(produto ou regra do total) na grid
Local cProduto              := ""           // Produto da grid MB8
Local oTotal                := STFGetTot()  // Objeto ref. ao valor da venda para controle se exibe ou não as opções de brinde/bonificacao
Local nSumRegraQtde         := 0            // Variavel para controle de regra acumulativa por item - MB8
Local lOK                   := .T.          // Controla a aplicacao das regras de Desconto
Local lGrava           	    := .T.          // Controle sobre a gravacao do brinde
Local nPosQuant	   			:= 0			// Posição Quantidade (*)
Local nQuant				:= 0			// Quantidade (*)
Local cGetProd 				:= ""         	// Código do Produto definido na quantidade
local nRegMulti				:= 0			// Utilizado para verificar se regra é multipla
local nItemMult				:= 0			// Verifica se quantidade é multipla da regra
local nItemRest				:= 0			// Verifica com a quantidade do item atual
local nxRest				:= 0			// Contador do For do Resto da divisão
local nTotRes				:= 0			// Resto da divisão de todos os intes do aCols
local nDesTotal				:= ""			// Desconto no total dos itens
local nDescTo				:= .T. 			// Valida se existe o campo
Local aSTItRlDisc			:= {}			//Retorno ponto de entrada

// Abaixo avalia a string digitada. Se na string cGetProd houver '*' sera setada quantidade
// Necessário para aplicar o desconto da regra de desconto varejo
cGetProd    := AllTrim(STIGetProd())
nPosQuant	:= AT("*",cGetProd)

If nPosQuant > 0
	nQuant := STIComma(SubStr(cGetProd,1,nPosQuant-1))
	nQuantBuy := nQuant - 1
Else
	nQuant := nAmount
	nQuantBuy := nQuant - 1
EndIf

Default nItemLine  		:= 0	
Default cItemCode  		:= ""	
Default nValueItem 		:= 0
Default nAmount 		:= 1
Default cTypeProd  		:= ""
Default cCliCode   		:= ""
Default cCliStore  		:= ""

ParamType 0 Var  nItemLine 	As Numeric		Default 0
ParamType 1 Var  cItemCode 	As Character	Default ""
ParamType 2 Var  nValueItem		As Numeric		Default 0
ParamType 3 Var  nAmount		As Numeric		Default 1
ParamType 4 Var  cTypeProd		As Character	Default ""
ParamType 5 Var  cCliCode		As Character	Default ""
ParamType 6 Var  cCliStore		As Character	Default ""
    	
nValueItem 		:= nValueItem * nAmount 
nNewValueItem 	:= nValueItem
	
aRules := STDItemRlDi( 	cItemCode 	, nValueItem , cTypeProd , cCliCode , ;
							cCliStore, "I"	)

If ExistBlock("STItRlDisc")
	aSTItRlDisc := ExecBlock("STItRlDisc",.F.,.F.,{cItemCode,nValueItem,nAmount})
	If Valtype(aSTItRlDisc) == "A" .And. Len(aSTItRlDisc) == 3
		lApplyRule			:= aSTItRlDisc[1] //Se aplica a regra de desconto customizado.
		nNewValueItem		:= aSTItRlDisc[2] //Novo valor total do item (valor unitario*quantidade) - desconto customizado.
		nTotValueDiscount	:= aSTItRlDisc[3] //Novo valor de desconto do item (valor total do desconto do item).
		LjGrvLog("Regra de desconto", "STItRlDisc - Desconto no item " + cItemCode + " no valor de:",nTotValueDiscount) //#"Regra de desconto"
		LjGrvLog("Regra de desconto", "STItRlDisc - Valor do item apos desconto: ",nNewValueItem) //#"Regra de desconto"
		If nNewValueItem + nTotValueDiscount <> nValueItem
			LjGrvLog("Regra de desconto", "STItRlDisc - Valor retornado difere do valor original: ",nValueItem) //#"Regra de desconto"
			lApplyRule := .F.
		Endif
	EndIf
EndIf

If Len(aRules) > 0 

	/*/	
		Ordena o array pelo segundo campo MEJ->MEJ_PRINUM
	/*/ 
	aRules := aSort(aRules,,,{|x,y| x[MEJ_PRINUM] < y[MEJ_PRINUM]}) 
	
	nTotRegras := Len(aRules)
    
	/*/	
		Brinde		
	/*/	
	oModelSL2 := oModelCesta:GetModel("SL2DETAIL")		

	
	
	/*/	
		Checando a quantidade de produtos já comprados 		
	/*/	
   	For yI := 1 To oModelSL2:Length()
	    If !oModelSL2:IsEmpty()
			/* Posiciona */
			oModelSL2:GoLine(yI)
	
			/* Sincroniza deleção */                                                    
			If oModelSL2:IsDeleted(yI)
			    lDel := .T.
			Else
	       	   If yI < len(aRules)
		       	  If Empty(alltrim(aRules[yI][7])) .And. (aRules[yI][12] == .T.)//Produto de Categoria
			          cProduto := alltrim(cItemCode)
		          Else
    		          cProduto := alltrim(aRules[yI][7])
		          Endif
	       	   Else
		       	  cProduto := alltrim(cItemCode)
	       	   Endif
	       	
		       	For xI := 1 To nTotRegras
				    If alltrim(oModelSL2:GetValue("L2_PRODUTO")) == cProduto //Produto
						nQuantBuy:= nQuantBuy + oModelSL2:GetValue("L2_QUANT")
					Endif	
				Next xI 	
				EndIf
		Endif	
	Next yI 
	For nI := 1 To Len(aRules)
		If aRules[nI][8] == "PRO"
			DbSelectArea("MB8")
			MB8->(DbSetOrder(4))//Filial+Regra de desconto+Produto
			If MB8->(DbSeek(xFilial("MB8")+aRules[nI][1]+aRules[nI][7])) 
				If MB8->(FieldPos("MB8_TPREGR"))>0
					Do Case
						Case MB8->MB8_TPREGR = '1'//DESCONTO
							cTPRegra := '1'
						Case MB8->MB8_TPREGR = '2'//BONIFICACAO     					
							cTPRegra := '2'
						Case MB8->MB8_TPREGR = '3'//BRINDE	
							cTPRegra := '3'
					EndCase
				Else
					cTpRegra := ''
				Endif
		          
				cRefGrid := PADL(MB8->MB8_REFGRD, TamSX3("MB8_REFGRD")[1], "0")+"MB8"
				If Empty(cProduto)
					cProduto:= MB8->MB8_CODPRO  
				Endif  

				If Empty(alltrim(cProduto)) .And. (aRules[nI][12] == .T.)//Produto de Categoria
					cProduto := alltrim(cItemCode)
				Endif 
			Else
				//Regra de negocio por Categoria
				MB8->(DbSetOrder(1))//Filial+Regra de desconto+Produto
				If MB8->(DbSeek(xFilial("MB8")+aRules[nI][1])) 
					If MB8->(FieldPos("MB8_TPREGR"))>0
						Do Case
							Case MB8->MB8_TPREGR = '1'//DESCONTO
								cTPRegra := '1'
							Case MB8->MB8_TPREGR = '2'//BONIFICACAO     					
								cTPRegra := '2'
							Case MB8->MB8_TPREGR = '3'//BRINDE	
								cTPRegra := '3'
						EndCase
					Else
						cTpRegra := ''
					Endif
					cRefGrid := PADL(MB8->MB8_REFGRD, TamSX3("MB8_REFGRD")[1], "0")+"MB8"
					cProduto := alltrim(cItemCode)
				Endif
			Endif
		Else
			
			cTPRegra := aRules[nI][9]  //que corresponde ao campo MB2_TPREGR
			cRefGrid := aRules[nI][10]+"MB2" //que corresponde ao campo MB2_REFGRD
			cProduto := ""// quando a regra for por total nao existe produto
		
		EndIf
		// Verifica campo MB8_DESCTO
		nDescTo := MB8->(ColumnPos("MB8_DESCTO")) > 0 
		If nDescTo
			nDesTotal := MB8->MB8_DESCTO
		Endif	
			Do Case
				Case cTPRegra = '1'//DESCONTO     
					/*/	
						Calculo dos valores da regra. (Acumulativo para mais de uma regra)
					/*/ 											
					//Validacao por quantidade
			If !Empty(MB8->MB8_QTDPRO)
				lOK := .F.
				nItemMult := Mod((nQuantBuy +1), MB8->MB8_QTDPRO)
				nItemRest := Mod(nAmount, MB8->MB8_QTDPRO)
				
				/*/ Considera desconto no total de todos os itens. Desconto aplicado somente ao utilizar o campo MB8_DESCTO prenchido com "1".
				EX: Item 001 - Preço 100,00 - Desconto 50,00. Adicionado: 5*001 (Sistema irá conceder um desconto de R$ 250,00 reais) /*/
				If nDesTotal == "1" .and. nPosQuant > 0
					// Multiplo de Quantidade.
					/*/Concede o desconto no total dos itens toda vez que a quantidade de itens for maior ou igual a Qtd. Venda./*/
					If MB8->MB8_QTDMUL $ "1/S" .and. nQuant >= MB8->MB8_QTDPRO  
							lOK := .T.				
					// Não é múltiplo de quantidade 
					Elseif ( MB8->MB8_QTDMUL $ "2/N" .OR. Empty(MB8->MB8_QTDMUL) ) .and. !lLimpRegra 
					nSumRegraQtde := MB8->MB8_QTDPRO 
					   	If ((nQuantBuy+1) == nSumRegraQtde) .or. nQuant >= MB8->MB8_QTDPRO 
							lOK := .T.
					   	Endif
					Endif
				/*/ Considera desconto somente no último item, apos atingir a quantidade definida no campo MB8->MB8_QTDPRO /*/  
				Elseif nDesTotal <> "1"
					//Regra por Compra acumulativa do mesmo produto, verifica se produto é multiplo
					If MB8->MB8_QTDMUL $ "1/S" .and. nPosQuant <= 1 .and. nItemMult == 0
						If (nQuantBuy + 1) >= MB8->MB8_QTDPRO
							lOK := .T.	
						Endif					
					//É multiplo e quantidade foi digitada por (*)				
					ElseIf MB8->MB8_QTDMUL $ "1/S" .and. (nQuant + nItemRest) >= MB8->MB8_QTDPRO  
						// Verifica todos os itens lançados e analisa o resto da divisão
						For nxRest := 1 to oModelSL2:Length()
							nTotRes += oModelSL2:GetValue("L2_QUANT", nxRest)			
						Next nxRest
						If Mod((nTotRes + nQuant), MB8->MB8_QTDPRO) == 0 .or. (Mod(nTotRes, MB8->MB8_QTDPRO) == 0 .and. nQuant  >= MB8->MB8_QTDPRO);
							.or. Mod((nTotRes), MB8->MB8_QTDPRO) + nQuant  >= MB8->MB8_QTDPRO
							lOK := .T.
						EndIf		
					//Não é Multiplo de Quantidade
					ElseIf ( MB8->MB8_QTDMUL $ "2/N" .OR. Empty(MB8->MB8_QTDMUL) ) .and. !lLimpRegra 
				        nSumRegraQtde := MB8->MB8_QTDPRO 
					    If ((nQuantBuy+1) == nSumRegraQtde) .or. nQuant >= MB8->MB8_QTDPRO 
							lOK := .T.
					    Endif
					Else
						lOK := .F.								  
					Endif 
				Endif 
			Endif

					If lOK       
						Do Case
							Case aRules[nI][MB8_DESCPR] > 0 // PERCENTUAL
															
								If !((nNewValueItem - (nNewValueItem * (aRules[nI][MB8_DESCPR] / 100 ))) < 0.01)
									/*/	                                                                  
										Chamada Desconto na Proxima Venda
									/*/ 
									If  STWNxtSalD( 	"I" 	  	, nItemLine    				, cItemCode					, nNewValueItem , ;
														nAmount	, aRules[nI][MEI_CODREG] 	, aRules[nI][MB8_DESCPR]		, NIL			)
									
							   		Else
							   			
							   			lApplyRule := .T. 
							   			/*/	
											Realizar calculos sempre por valor						   			
										/*/ 
										nRegMulti := (nQuant + nItemRest) / MB8->MB8_QTDPRO
						
										// Produto multiplo digitado através do (*)
										If nQuant > 1 .and. MB8->MB8_QTDMUL $ "1/S" .and. nDesTotal <> "1"								
											nValueDiscount 	:= ((nNewValueItem/nAmount) * ( aRules[nI][MB8_DESCPR] / 100 )) * Int(nRegMulti)
										// Não é multiplo e desconto no total dos itens ativo
										Elseif ( MB8->MB8_QTDMUL $ "2/N" .OR. Empty(MB8->MB8_QTDMUL) ) .and. nDesTotal == "1"								
											nValueDiscount 	:=  (((nNewValueItem/nAmount) * MB8->MB8_QTDPRO) * ( aRules[nI][MB8_DESCPR] / 100 ))
										// É multiplo e desconto no total dos itens ativo
										Elseif MB8->MB8_QTDMUL $ "1/S" .and. nDesTotal == "1"								
											nValueDiscount 	:=  nNewValueItem * ( aRules[nI][MB8_DESCPR] / 100 )	
										Else
											nValueDiscount 	:= ((nNewValueItem/nAmount) * ( aRules[nI][MB8_DESCPR] / 100 ))
										EndIf
									   	nTotValueDiscount 	:= nTotValueDiscount + nValueDiscount
									   	nNewValueItem 		:= nNewValueItem - nValueDiscount
										   			
									   	AADD( aAppRules , { aRules[nI] } ) 
									   	
									   	// Alimenta variavel de verificação da regra
									   	If ( MB8->MB8_QTDMUL $ "2/N" .OR. Empty(MB8->MB8_QTDMUL) )
									   		lLimpRegra := .T.
									   	EndIf	
							   			
							   		EndIf
						   			
					   			EndIf
				
							Case aRules[nI][MB8_DESCVL] > 0 // VALOR
							
								If !(( aRules[nI][MB8_DESCVL] * nAmount ) > nNewValueItem ) .AND. !((nNewValueItem - ( aRules[nI][MB8_DESCVL] * nAmount )) < 0.01)					
									/*/	
										Chamada Desconto na Proxima Venda
									/*/ 
									If STWNxtSalD( 	"I" 	  	, nItemLine    				, cItemCode		, nNewValueItem 			, ;
													nAmount		, aRules[nI][MEI_CODREG] 	, NIL			, aRules[nI][MB8_DESCVL]	)
				                                              
									Else
									
										lApplyRule := .T.
							   			/*/	
											Realizar calculos sempre por valor						   			
										/*/														 						   								   		   
										nRegMulti := (nQuant + nItemRest) / MB8->MB8_QTDPRO
									
										// Produto multiplo digitado através do (*)
										If nQuant > 1 .and. MB8->MB8_QTDMUL $ "1/S" .and. nDesTotal <> "1"	
											nValueDiscount 	:= aRules[nI][MB8_DESCVL] * Int(nRegMulti)
										// Produto não multiplo e desconto no total dos itens ativo
										Elseif ( MB8->MB8_QTDMUL $ "2/N" .OR. Empty(MB8->MB8_QTDMUL) ) .and. nDesTotal == "1"								
											nValueDiscount 	:=  (aRules[nI][MB8_DESCVL] * nQuant)
										// Produto multiplo e desconto no total dos itens ativo	 
										Elseif MB8->MB8_QTDMUL $ "1/S" .and. nDesTotal == "1"								
											nValueDiscount 	:=  (aRules[nI][MB8_DESCVL] * nQuant)
										Else										 						   								   		   
											nValueDiscount 	:= aRules[nI][MB8_DESCVL]
										EndIf
										   			nTotValueDiscount	:= nTotValueDiscount + nValueDiscount
										   			nNewValueItem 		:= nNewValueItem - nValueDiscount						   			
										   			
										   			AADD( aAppRules , { aRules[nI] , aRules[nI] } )
									   	// Alimenta variavel de verificação da regra
									   	lLimpRegra := .T.
							   			
							   		EndIf
						   			
								EndIf
								
				    	EndCase                                
			    	Endif
		   
				Case cTPRegra = '2'//BONIFICACAO     
	
		 			/*/
						Verifica a quantidade necessaria de compra do produto para ganhar a Bonificacao
					/*/
					
				    //Deve-se considerar o While porque o usuario pode ter o mesmo produto cadastrado varias vezes dentro da MB8 para 
				    //atender a quantidade diferentes
				     If aRules[nI][8] == "PRO" // Ira executar somente se a regra for por item
					     while MB8->(!BOF() .And. MB8->MB8_FILIAL+MB8->MB8_CODREG = xFilial("MB8")+aRules[nI][1]) //Regra com regra 
					    	If (MB8->MB8_CODPRO =  alltrim(cItemCode)) .And. (MB8->MB8_TPREGR = '2')//Bonificacao    
								nRegraQtde := MB8->MB8_QTDPRO//Quantidade necessaria de Produtos para comprar
								If nRegraQtde == (nQuantBuy +1)//Aqui fica assegurado que o sistema trata a regra do mesmo produto qdo o mesmo atingir a qtde necessaria de compra. 
								    Exit
								Endif 


					        Else
								nRegraQtde := MB8->MB8_QTDPRO//Quantidade necessaria de Produtos para comprar
					        Endif        
								
							MB8->(DbSkip())
						 EndDo	
                     Else
   						nRegraQtde:= 0// LEANDRO TESTAR ESSE TRECHO PQ SE É POR TOTAL NAO TEM QUE EXIBIR BONIFICACAO QDO A REGRA(aRules[nI][8] == "PRO") É IGUAL A TOT
                     Endif
                     
					//Bonificacao 
				    If nRegraQtde == (nQuantBuy +1)
						 
						DbSelectArea("MGB")
						MGB->(DbSetOrder(1))
						If MGB->(DbSeek(xFilial("MGB")+aRules[nI][1]+cRefGrid)) //MGB_FILIAL+MGB_CODREG+MGB_IDPROD     
							While MGB->(!BOF() .And. MGB->MGB_FILIAL+MGB->MGB_CODREG+MGB->MGB_IDPROD = xFilial("MGB")+aRules[nI][1]+cRefGrid)		
								nPrice := STBSearchPrice(MGB->MGB_CODPRO)
								
								If len(aBonificados) > 0 
									For nX := 1 to len(aBonificados) 
										If alltrim(aBonificados[nX][5])  == alltrim(MGB->MGB_CODPRO )  
											lGrava := .F.
										Endif
									Next nX
								Endif
											
								If lGrava				
									aAdd(aBonificados,{AllTrim(MGB->MGB_CODPRO)+" - "+AllTrim(Posicione( "SB1",1,xFilial( "SB1" )+alltrim(MGB->MGB_CODPRO),"SB1->B1_DESC" )),;
														MGB->MGB_DESCPR, ;
														MGB->MGB_DESCVL,;
														nPrice, ;
														MGB->MGB_CODPRO,;
														.F.})
								EndIf
											
								MGB->(DbSkip())
							EndDo	
						Endif	
					
						//Executa a tela para selecionar a bonificação
						If !Empty(aBonificados)
							//STIExchangePanel( { ||  STIBONIFSelection(nValueItem,aRules[nI][1],cRefGrid,cProduto,aBonificados) } ) //selecionar a bonificacao 			    				
							STIBONIFSelection(nValueItem,aRules[nI][1],cRefGrid,cProduto,aBonificados)
						Endif	
				    Endif
				Case cTPRegra = '3'//BRINDE	
			
					/*/
						Verifica a quantidade necessaria de compra do produto para ganhar o Brinde
					/*/
					If aRules[nI][8] == "PRO" // somente ira executar se a regra for por item
					     while MB8->(!BOF() .And. MB8->MB8_FILIAL+MB8->MB8_CODREG = xFilial("MB8")+aRules[nI][1]) //Regra com regra 
					    	If (cProduto =  alltrim(cItemCode)) .And. (MB8->MB8_TPREGR = '3')//Brinde    
								nRegraQtde := MB8->MB8_QTDPRO 
								If nRegraQtde == (nQuantBuy +1)//Aqui fica assegurado que o sistema trata a regra do mesmo produto qdo o mesmo atingir a qtde necessaria de compra. 
								    If MB8->MB8_QTDMUL $ "2/N" .Or. Empty(MB8->MB8_QTDMUL)// se a regra não for acumulativa, deve-se sair do loop 
								        Exit
								    Endif 
								Else
								  If MB8->MB8_QTDMUL $ "1/S"
 								        //Regra para exibir as opções de brinde por Compra acumulativa do mesmo produto
								        nSumRegraQtde := nRegraQtde
								        If nQuantBuy <> 0
									        While !(nSumRegraQtde > (nQuantBuy+1)) 
									           If ((nQuantBuy+1) == nSumRegraQtde)
									           	  Exit
									           Endif
									           nSumRegraQtde := nSumRegraQtde + nRegraQtde 
									        EndDo
	   								        nRegraQtde := nSumRegraQtde
                                        Endif								  
								  Endif
								Endif 
					        Endif        
							MB8->(DbSkip())
						 EndDo	
					Else
						//Quando a regra for Brinde por Total
						If oTotal:GetValue("L1_VALBRUT") < aRules[nI][11] 
						   	DbSelectArea("MB4")
						    MB4->(DbSetOrder(1))
						    If MB4->(DbSeek(xFilial("MB4")+aRules[nI][1]))
							    nRegraQtde:= 0 // Nao podera exibir as opções de brinde
						    Else
						    	nRegraQtde:= 1 // Para poder exibir as opções de brinde porque esta asssociada a  Forma de Pagamento
						    Endif	
					    Else
						    nRegraQtde:= 0 // Nao ira exibir as opções de brinde porque o valor da compra ultrapassou o intervalo que merece o brinde
					    Endif                                             
					    
					Endif
					//Brinde 
				    If nRegraQtde == (nQuantBuy +1)
						 
						DbSelectArea("MGB")
						MGB->(DbSetOrder(1))
						If MGB->(DbSeek(xFilial("MGB")+aRules[nI][1]+cRefGrid)) //MGB_FILIAL+MGB_CODREG+MGB_IDPROD     
							nCont := 1
							While MGB->(!BOF() .And. MGB->MGB_FILIAL+MGB->MGB_CODREG+MGB->MGB_IDPROD = xFilial("MGB")+aRules[nI][1]+cRefGrid)		
			
								aadd( aProduto , { .T.,alltrim(oModelCesta:GetValue("SL1MASTER" , "L1_LOJA")), MGB->MGB_CODPRO ,AllTrim(Posicione( "SB1",1,xFilial( "SB1" )+alltrim(MGB->MGB_CODPRO),"SB1->B1_DESC" )), MGB->MGB_QTDPRO })
								aAdd( aLocal, alltrim(oModelCesta:GetValue("SL1MASTER" , "L1_LOJA")))
								
								//lContinua := STBRemoteExecute("Lj7SldEst" , { aProduto , aLocaL} , NIL, .F. , @aSldEst )
			     	        
						        //If lContinua
						    		//If aSldEst[nCont][5][nCont][2] > 0 //Produtos disponiveis em estoque.
										If len(aBrindes) > 0 
											For nX := 1 to len(aBrindes) 
												If alltrim(substr(aBrindes[nX],1,at('-', aBrindes[nX])-1))  == alltrim(MGB->MGB_CODPRO )  
													lGrava := .F.
												Endif
											Next nX
										Endif
												
										If lGrava									
											aAdd(aBrindes,AllTrim(MGB->MGB_CODPRO)+" - "+AllTrim(Posicione( "SB1",1,xFilial( "SB1" )+alltrim(MGB->MGB_CODPRO),"SB1->B1_DESC" ))) 
										Endif	
									//Endif		
								//Endif	
						
								MGB->(DbSkip())
								
								nCont := nCont +1
								
							EndDo	
						Endif	
					
						//Executa a tela para selecionar as opções de brinde
						If !Empty(aBrindes)
							STIPanBrindeSelection(aRules[nI][1],cRefGrid,cProduto,aBrindes, .T.)
						Endif	
			
				    Endif
			EndCase  
			// Se acumulativo verifica as demais regras, ou seja, casa exista mais de uma regra para o mesmo produto sera executado, 
			//caso não seja acumulativo ira executar somente a primeira regra				
			If lApplyRule .AND. aRules[nI][MEI_ACUMUL] == "N"
				Exit
			EndIf
	Next nI
EndIf


If lApplyRule
			
	nDiscPerTotal := ( nTotValueDiscount * 100 ) / nValueItem // Percentual total depois da(s) regras(s) aplicadas 
	
	If STFGetCfg("lRuleDiscShow") //Se mostra regras aplicadas
		
		//Pegar Simbolo da moeda e valor arredondado!!!
		STFMessage("STItemRlDi","ALERT", STR0001 + cValToChar(nTotValueDiscount) ) //"Regra de Desconto: Aplicado desconto no item de: "
		
		For nI := 1 To Len(aAppRules) 
		
			STFMessage("STItemRlDi","ALERT", STR0002 + aAppRules[nI][1][4] ) // "Regra de Desconto: "
			
		Next nI
		
	EndIf	
	
EndIf

AADD( aRet , lApplyRule 			)
AADD( aRet , nNewValueItem 		)
AADD( aRet , nTotValueDiscount 	)
AADD( aRet , nDiscPerTotal 		)
AADD( aRet , nValueItem 			)	
		
STFShowMessage("STItemRlDi")
																													
Return aRet		

//-------------------------------------------------------------------
/*/{Protheus.doc} STBLimpRegra
Limpa variavel de verificação da regra de desconto no item
Utilizado para validar se venda ja teve desconto no item.
Necessario quando regra de de desconto não é multipla
@param   	
@author  	Vendas & CRM
@version 	P12
@since   	27/11/2015
@return  	lRet
@obs
@sample
/*/
//-------------------------------------------------------------------

Function STBLimpRegra(lRet)
Default lRet := .F.

lLimpRegra := lRet
 
Return
