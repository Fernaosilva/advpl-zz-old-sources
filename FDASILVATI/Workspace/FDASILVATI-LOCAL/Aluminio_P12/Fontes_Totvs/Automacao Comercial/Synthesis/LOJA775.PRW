#INCLUDE "PROTHEUS.CH"
#INCLUDE "LOJA775.CH"

//-------------------------------------------------------------------
/*{Protheus.doc} LOJA775
Grava as informações da Nota de Crédito

@param cWebService	WebService para a importacao                 
@param cMetodo 		Metodo para a importacao                         
@param cXML 		XML que ira gerar o cadastro
@param aMatriz 		Array com os campos para processamento
@param cXML 		String XML de processamento
@param cMensagem	Mensagem de erro no processo.                  

@author Varejo
@since 17/09/2014
@version P11.80
*/
//-------------------------------------------------------------------		
Function LOJA775(cWebService, cMetodo, oXML, aMatriz,cXML, cMensagem)
//Não usar a variável aMatriz pois ela está em branco, mantida somente por compatibilidade com as outras funções
Local cFilDev		:= ''
Local cNumVend 		:= ''
Local cSerVend 		:= ''
Local cNumNCC  		:= ''
Local cSerNCC  		:= ''
Local cClient  		:= ''
Local cLjCli   		:= ''
Local cProd    		:= ''
Local cAux	   		:= ''
Local cCodCX   		:= ''    
Local cTpDev		:= ''
Local cTpPag		:= ''  
Local cTES 			:= ''
Local cBasImpI 		:= ''
Local cValImpI 		:= ''
Local cAlqImpI 		:= ''
Local cBasImpT 		:= ''
Local cValImpT 		:= ''
Local cBasImpF3 	:= ''
Local cValImpF3		:= ''
Local cAlqImpF3		:= ''
Local cAliasTRB		:= "TRB"			// Nome do alias da intermediaria
Local cLJDVACR 		:= AllTrim(SuperGetMV("MV_LJDVACR",,""))
Local cAls	   		:= GetNextAlias()	// Alias da query     
Local cQry			:= ''
Local cMsgErro 		:= ""
Local nQtdDev  		:= 0
Local nVlrUnit 		:= 0
Local nVlrTotal		:= 0
Local nVlrTotNCC	:= 0
Local nImpostos		:= 0      
Local nFor	   		:= 0
Local nValSyn		:= 0				// Valor calculado pelo Bridge
Local nForTx		:= 0
Local nV			:= 0
Local nK			:= 0
Local nD			:= 0   
Local nY			:= 0
Local nJ			:= 0
Local nPosTESF3		:= 0
Local nPosValF3     := 0           
Local nPosBasF3     := 0
Local nFormaDev		:= 2				//Forma de devolucao ao cliente: 1-Dinheiro;2-NCC
Local aRecSD2		:= {}				// Array com o recno da SD2
Local aDocDev		:= {}				// Array com os dados da devolucao realizada
Local aHeaderSD2	:= {}				// Array com o header da SD2
Local aStruTRB  	:= {}				// Array com a estrutura da tabela temporaria
Local aNomeTMP		:= {}				// Nomes das tabelas temporarias gravadas em disco
Local aProdDev		:= {}
Local aImpsOrigI	:= {}
Local aImpsItem 	:= {}
Local aImpsZeraI	:= {}
Local aImpsZeraT	:= {}  
Local aZeraSF3		:= {}
Local aZeraF3Tot	:= {}
Local aImpsSF3		:= {}
Local aImpSF3Tot	:= {}
Local aDadosImps	:= {}
Local aImpsItemSD1  := {}  
Local aImpsZeraSD1  := {}   
Local aImpsTotal	:= {}
Local lTemDoc		:= .F.
Local lContinua		:= .F.
Local lRastro		:= (SuperGetMv( "MV_RASTRO", Nil, "N" ) == "S")
Local lDevMoeda		:= .T.
Local lRet			:= .T.            
Local cItem			:= "0000"
Local cItemPrd		:= ""          
Local cItemI		:= ""
Local cCliD1		:= ""
Local cLjD1			:= ""
Local cDocD1		:= ""
Local cSerD1		:= ""
Local cPrdD1		:= ""
Local cCdCXE1		:= ""
 
cFilDev		:= Iif( ValType( oXML:_RETURNSALE:_ID_BRANCH:TEXT ) <> "U",oXML:_RETURNSALE:_ID_BRANCH:TEXT,"")
cFilDev		:= PadR( cFilDev , TamSX3("F3_FILIAL")[1] )

cNumVend	:= Iif( ValType( oXML:_RETURNSALE:_OFFICIAL_BILL:TEXT ) <> "U",oXML:_RETURNSALE:_OFFICIAL_BILL:TEXT,"")
cNumVend	:= PadR( cNumVend , TamSX3("D2_DOC")[1] )

cSerVend	:= Iif( ValType( oXML:_RETURNSALE:_SERIE_OFFICIAL_BILL:TEXT ) <> "U",oXML:_RETURNSALE:_SERIE_OFFICIAL_BILL:TEXT,"")
cSerVend	:= PadR( cSerVend , TamSX3("D2_SERIE")[1] )

cNumNCC		:= Iif( ValType( oXML:_RETURNSALE:_NUM_NCC:TEXT ) <> "U",oXML:_RETURNSALE:_NUM_NCC:TEXT,"")
cNumNCC		:= PadR( cNumNCC , TamSX3("E1_NUM")[1] )
cDocD1		:= PadR( cNumNCC , TamSX3("D1_DOC")[1] )

cSerNCC		:= Iif( ValType( oXML:_RETURNSALE:_SERIE_NCC:TEXT ) <> "U",oXML:_RETURNSALE:_SERIE_NCC:TEXT,"")
cSerNCC		:= PadR( cSerNCC , TamSX3("E1_PREFIXO")[1] )
cSerD1		:= PadR( cSerNCC , TamSX3("D1_SERIE")[1] )

cClient		:= Iif( ValType( oXML:_RETURNSALE:_ID_CUSTOMER:TEXT ) <> "U",oXML:_RETURNSALE:_ID_CUSTOMER:TEXT,"")
cClient		:= PadR(cClient,TamSX3("A1_COD")[1])
cCliD1		:= PadR(cClient,TamSX3("D1_FORNECE")[1])

cLjCli		:= Iif( ValType( oXML:_RETURNSALE:_RETAIL_STORE_CUSTOMER:TEXT ) <> "U",oXML:_RETURNSALE:_RETAIL_STORE_CUSTOMER:TEXT,"")
cLjD1		:= PadR(cLjCli,TamSX3("D1_LOJA")[1])

cCodCX		:= Iif( ValType( oXML:_RETURNSALE:_ID_OPERATOR:TEXT ) <> "U",oXML:_RETURNSALE:_ID_OPERATOR:TEXT,"")
cCodCX		:= PadR( cCodCX , TamSX3("A6_COD")[1] )                       
cCdCXE1		:= Iif( ValType( oXML:_RETURNSALE:_ID_OPERATOR:TEXT ) <> "U",oXML:_RETURNSALE:_ID_OPERATOR:TEXT,"")
cCdCXE1		:= PadR( cCdCXE1 , TamSX3("E1_PORTADO")[1] )    

cTpDev		:= Iif( ValType( oXML:_RETURNSALE:_TYPE_RETURN:TEXT ) <> "U",oXML:_RETURNSALE:_TYPE_RETURN:TEXT,"")

cTpPag		:= Iif( ValType( oXML:_RETURNSALE:_TYPE_PAYMENT:TEXT ) <> "U",oXML:_RETURNSALE:_TYPE_PAYMENT:TEXT,"")

nValSyn		:= 	Val(oXml:_RETURNSALE:_VALUE_TOTAL:TEXT) 

lTemDoc		:=	!Empty(cNumVend) .AND. !Empty(cSerVend)

lContinua	:=	!lTemDoc

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³	Monta array com os produtos para processamento ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ValType(oXml:_RETURNSALE:_PRODUCT) == "O"

	cItem := Soma1(cItem)
	aADD(aProdDev, {oXml:_RETURNSALE:_PRODUCT:_ID_PRODUCT:TEXT			,;	// Produto
					Val(oXml:_RETURNSALE:_PRODUCT:_QUANTITY:TEXT)		,;	// Qtd
					Val(oXml:_RETURNSALE:_PRODUCT:_VALUE_UNIT:TEXT)		,;	// Valor Item
					cItem} ) //Item	

ElseIf ValType(oXml:_RETURNSALE:_PRODUCT) == "A"

	For nFor := 1 to Len(oXml:_RETURNSALE:_PRODUCT)
	
		cItem := Soma1(cItem)
		aADD(aProdDev, {oXml:_RETURNSALE:_PRODUCT[nFor]:_ID_PRODUCT:TEXT		,;	// Produto
						Val(oXml:_RETURNSALE:_PRODUCT[nFor]:_QUANTITY:TEXT)	,;	// Qtd
						Val(oXml:_RETURNSALE:_PRODUCT[nFor]:_VALUE_UNIT:TEXT)	,; // Valor Item
						cItem } ) //Item	
	
	Next nFor

EndIf

ConOut("[LOJA775] - " + cWebService + " - " + STR0001 ) 	// "Iniciando processamento..." 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Fecha TRB caso esteja aberta ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Select("TRB") > 0
	TRB->( dbCloseArea() )	
EndIf	

//Altero a variavel cusername para que as rotinas automaticas gravem o codigo do caixa correto nas tabelas do ERP
dbSelectArea("SA6")
SA6->(dbSetOrder(1)) //A6_FILIAL+A6_COD+A6_AGENCIA+A6_NUMCON                                                                                                                           
If SA6->(dbSeek(FWXFilial("SA6")+cCodCX))
	cUsername := SA6->A6_NOME
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tratamento para impostos dos produtos para processamento 	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

For nFor := 1 to Len(aProdDev)        
               
	aDadosImps 	:= {}
	aImpsOrigI 	:= {}				      
	aImpsItem  	:= {}
	aImpsSF3   	:= {}				
	aImpsZeraI 	:= {}
	cTES 	   	:= ""
	
	cProd 		:= aProdDev[nFor][1]
	cProd 		:= PadR(cProd, TamSX3("B1_COD")[1])			
	nQtdDev		:= aProdDev[nFor][2]	
	nVlrUnit	:= aProdDev[nFor][3]	
	nVlrTotal	:= nVlrUnit * nQtdDev
	cItemI		:= aProdDev[nFor][4]	

	cTES  := ""

	If ValType(oXml:_RETURNSALE:_PRODUCT[nFor]:_TAX_RETURN) == "O"
	
		aADD(aImpsOrigI, {oXml:_RETURNSALE:_PRODUCT[nFor]:_TAX_RETURN:_TAX_AUTHORITY:TEXT 		,;	// TAX_AUTHORITY
						Val(oXml:_RETURNSALE:_PRODUCT[nFor]:_TAX_RETURN:_TAX_ABLE_AMOUNT:TEXT)	,;	// TAX_ABLE_AMOUNT
						Val(oXml:_RETURNSALE:_PRODUCT[nFor]:_TAX_RETURN:_TAX_AMOUNT:TEXT)		,;	// TAX_AMOUNT
						Val(oXml:_RETURNSALE:_PRODUCT[nFor]:_TAX_RETURN:_TAX_PERCENTAGE:TEXT)	,;	// TAX_PERCENTAGE												
						cProd																	,; // PRODUTO
						oXml:_RETURNSALE:_PRODUCT[nFor]:_TAX_RETURN:_TAX_TYPE:TEXT 	   			} )//TAX_TYPE
		   				//aImpsOrigI - 1-TaxAuthorit;2-TaxAbleAmount;3-TaxAmount;4-TaxPercentage;5-Produto;6-TAX_TYPE
		
	ElseIf ValType(oXml:_RETURNSALE:_PRODUCT[nFor]:_TAX_RETURN) == "A"
		nForTx := 0
		For nForTx := 1 to Len(oXml:_RETURNSALE:_PRODUCT[nFor]:_TAX_RETURN)
			      
			aADD(aImpsOrigI, {oXml:_RETURNSALE:_PRODUCT[nFor]:_TAX_RETURN[nForTx]:_TAX_AUTHORITY:TEXT 		,;	// TAX_AUTHORITY
							Val(oXml:_RETURNSALE:_PRODUCT[nFor]:_TAX_RETURN[nForTx]:_TAX_ABLE_AMOUNT:TEXT)	,;	// TAX_ABLE_AMOUNT
							Val(oXml:_RETURNSALE:_PRODUCT[nFor]:_TAX_RETURN[nForTx]:_TAX_AMOUNT:TEXT)		,;	// TAX_AMOUNT
							Val(oXml:_RETURNSALE:_PRODUCT[nFor]:_TAX_RETURN[nForTx]:_TAX_PERCENTAGE:TEXT)	,;	// TAX_PERCENTAGE												
							cProd 																			,; // PRODUTO
							oXml:_RETURNSALE:_PRODUCT[nFor]:_TAX_RETURN[nForTx]:_TAX_TYPE:TEXT	   			} )	//TAX_TYPE
			   				//aImpsOrigI - 1-TaxAuthorit;2-TaxAbleAmount;3-TaxAmount;4-TaxPercentage;5-Produto;6-TAX_TYPE
			
		Next nForTx
	
	EndIf                 
		                  	
	dbSelectArea("SD2")
	SD2->( dbSetOrder(3) ) //D2_FILIAL+D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA+D2_COD+D2_ITEM
	If SD2->( dbSeek( FWXFilial("SD2") + cNumVend + cSerVend + cClient + cLjCli + cProd ) )
		DbSelectArea("SF4")
		DbSetOrder(1)
		If SF4->(DbSeek(xFilial("SF4")+SD2->D2_TES))
			cTES := SF4->F4_TESDV    
		EndIf
	EndIf

	If Empty(cTES)
		DbSelectArea("SB1")
		DbSetOrder(1)
		If SB1->(DbSeek(xFilial("SB1")+cProd))             
	  		DbSelectArea("SF4")
			DbSetOrder(1)
			If SF4->(DbSeek(xFilial("SF4")+SB1->B1_TS))
				cTES := SF4->F4_TESDV    
			EndIf       	         
		EndIf
    EndIf
	
	If Empty(cTES)
		cTES := SuperGetMV("MV_TESDV",,"599")				         		    
	EndIf 
      
	Aadd(aImpsItem,{"ITEM",cItemI})																	
	Aadd(aImpsItem,{"PRODUCT",cProd})													
	Aadd(aImpsItem,{"D1_TES",cTES,})   //ADICIONA A TES AO ITEM																						
                                                                                                            
    //Tratamento SF3
	Aadd(aImpsSF3,{"ITEM",cItemI})																	
	Aadd(aImpsSF3,{"PRODUCT",cProd})													
	Aadd(aImpsSF3,{"F3_TES",cTES,})   	 
	Aadd(aImpsSF3,{"F3_VALCONT",nVlrTotal,})
	
	Aadd(aImpsZeraI,{"ITEM",cItemI})																	
	Aadd(aImpsZeraI,{"PRODUCT",cProd})													
	Aadd(aImpsZeraI,{"D1_TES",cTES,})   																					

	Aadd(aZeraSF3,{"ITEM",cItemI})																	
	Aadd(aZeraSF3,{"PRODUCT",cProd})													
	Aadd(aZeraSF3,{"F3_TES",cTES,})  																					
        
	nPosTESF3 := Ascan(aImpSF3Tot,{|x| AllTrim(x[3][2]) == cTES})
	If nPosTESF3 > 0	
		nPosValCont := Ascan(aImpSF3Tot[nPosTESF3],{|x| AllTrim(x[1]) == "F3_VALCONT"})            	   		
    	If nPosValCont > 0  
    		aImpSF3Tot[nPosTESF3][nPosValCont][2] += nVlrTotal           	   		
    	EndIf	   	    
    EndIf
	
	//Monta Matriz com todos os CPOLVR para zerar zerar todos impostos.
	For nV := 1 To 9      

		cBasImpI 	:= "D1_BASIMP" + cValToChar(nV)
		cValImpI 	:= "D1_VALIMP" + cValToChar(nV)
		cAlqImpI 	:= "D1_ALQIMP" + cValToChar(nV)

		cBasImpF3 	:= "F3_BASIMP" + cValToChar(nV)
		cValImpF3 	:= "F3_VALIMP" + cValToChar(nV)
		cAlqImpF3 	:= "F3_ALQIMP" + cValToChar(nV)		
		                                       
		cBasImpT 	:= "F1_BASIMP" + cValToChar(nV)
		cValImpT 	:= "F1_VALIMP" + cValToChar(nV)
		
		//Popula array para zerar impostos no final(itens)					
		Aadd(aImpsZeraI,{cBasImpI,0})   //Base de imposto
		Aadd(aImpsZeraI,{cValImpI,0})   //Valor do imposto
		Aadd(aImpsZeraI,{cAlqImpI,0})   //Aliquota de imposto 					

		Aadd(aZeraSF3,{cBasImpF3,0})   //Base de imposto
		Aadd(aZeraSF3,{cValImpF3,0})   //Valor do imposto
		Aadd(aZeraSF3,{cAlqImpF3,0})   //Valor do imposto		
        
		//Popula array para zerar impostos no final(Cabecalho)					
		Aadd(aImpsZeraT,{cBasImpT,0})   //Base de imposto no total
		Aadd(aImpsZeraT,{cValImpT,0})   //Valor do imposto no total					 				
	                                                                                 
	Next nV
     
	aDadosImps := TesImpInf(cTES)			                                   

	nV := 0
	For nV := 1 To Len(aDadosImps)      

		cIndTx := Substr(aDadosImps[nV][2],10,1)		      				      	

		cBasImpI 	:= "D1_BASIMP" + cIndTx
		cValImpI 	:= "D1_VALIMP" + cIndTx
		cAlqImpI 	:= "D1_ALQIMP" + cIndTx

		cBasImpF3 	:= "F3_BASIMP" + cIndTx
		cValImpF3 	:= "F3_VALIMP" + cIndTx		        
		cAlqImpF3 	:= "F3_ALQIMP" + cIndTx		
						                                           
		cBasImpT 	:= "F1_BASIMP" + cIndTx
		cValImpT 	:= "F1_VALIMP" + cIndTx
						
		//Popula array para zerar impostos no final(itens)					
		Aadd(aImpsZeraI,{cBasImpI,0})   //Base de imposto
		Aadd(aImpsZeraI,{cValImpI,0})   //Valor do imposto
		Aadd(aImpsZeraI,{cAlqImpI,0})   //Aliquota de imposto 							

		Aadd(aZeraSF3,{cBasImpF3,0})   //Base de imposto
		Aadd(aZeraSF3,{cValImpF3,0})   //Valor do imposto                       
		Aadd(aZeraSF3,{cAlqImpF3,0})   //Aliquota de imposto 							

		//Popula array para zerar impostos no final(Cabecalho)					
		Aadd(aImpsZeraT,{cBasImpT,0})   //Base de imposto no total
		Aadd(aImpsZeraT,{cValImpT,0})   //Valor do imposto no total					 
        
		nK := 0	
		For nK := 1 To Len(aImpsOrigI)      					
	
			If AllTrim(aDadosImps[nV][1]) == AllTrim(aImpsOrigI[nK][1])
			
				nBasImpPos := aImpsOrigI[nK][2]
		      	nValImpPos := aImpsOrigI[nK][3]
				nAlqImpPos := aImpsOrigI[nK][4]					      				      					

				Aadd(aImpsItem,{cBasImpI,nBasImpPos})   //Base de imposto
				Aadd(aImpsItem,{cValImpI,nValImpPos})   //Valor do imposto
				Aadd(aImpsItem,{cAlqImpI,nAlqImpPos})   //Aliquota de imposto
													
				nPosVal := Ascan(aImpsTotal,{|x| AllTrim(x[1]) == cValImpT})
				nPosBas	:= Ascan(aImpsTotal,{|x| AllTrim(x[1]) == cBasImpT}) 										 
	
				If nPosVal == 0 .AND. nPosBas == 0 
					Aadd(aImpsTotal,{cValImpT,nValImpPos})   //Valor do imposto
					Aadd(aImpsTotal,{cBasImpT,nBasImpPos})   //Base de imposto	
				Else										      									    
				    aImpsTotal[nPosVal][2] += nValImpPos
					aImpsTotal[nPosBas][2] += nBasImpPos  												   									    									
				EndIf	


				//Tratamento SF3
				nPosTESF3 := Ascan(aImpSF3Tot,{|x| AllTrim(x[3][2]) == cTES})
                If nPosTESF3 == 0
                		
					Aadd(aImpsSF3,{cValImpF3,nValImpPos})   //Valor do imposto
					Aadd(aImpsSF3,{cBasImpF3,nBasImpPos})   //Base de imposto	
					Aadd(aImpsSF3,{cAlqImpF3,nAlqImpPos})   //Aliquota de imposto						
	                
				    If AllTrim(aImpsOrigI[nK][6]) == "IIBB"
						nPosValCont := Ascan(aImpsSF3,{|x| AllTrim(x[1]) == "F3_VALCONT"})              	   		
                        If nPosValCont > 0 
					    	aImpsSF3[nPosValCont][2] += nValImpPos              	   		
              	   		EndIf
              	   	
              	   	EndIf
              	   	
              	   	aadd(aImpSF3Tot, AClone(aImpsSF3))			   														        			
              	
              	Else
              
              		aImpsSF3 := {}
					nPosValF3 := Ascan(aImpSF3Tot[nPosTESF3],{|x| AllTrim(x[1]) == cValImpF3})
					nPosBasF3 := Ascan(aImpSF3Tot[nPosTESF3],{|x| AllTrim(x[1]) == cBasImpF3}) 										 
		
					If nPosValF3 == 0 .AND. nPosBasF3 == 0 
						Aadd(aImpSF3Tot[nPosTESF3],{cValImpF3,nValImpPos})   //Valor do imposto
						Aadd(aImpSF3Tot[nPosTESF3],{cBasImpF3,nBasImpPos})   //Base de imposto	            
						Aadd(aImpSF3Tot[nPosTESF3],{cAlqImpF3,nAlqImpPos})   //Aliquota de imposto												
					Else										      									    
					    aImpSF3Tot[nPosTESF3][nPosValF3][2] += nValImpPos
						aImpSF3Tot[nPosTESF3][nPosBasF3][2] += nBasImpPos  												   									    									
					EndIf	
     				
     				If AllTrim(aImpsOrigI[nK][6]) == "IIBB"
						nPosValCont := Ascan(aImpSF3Tot[nPosTESF3],{|x| AllTrim(x[1]) == "F3_VALCONT"})            	   		
                        If nPosValCont > 0  
	                        aImpSF3Tot[nPosTESF3][nPosValCont][2] += nValImpPos           	   		
              	   		EndIf	   	
              	   	EndIf
          	           	
             	EndIf

												
			EndIf
        	            
		Next nK

	Next nV	     
        	
   	aadd(aImpsItemSD1, AClone(aImpsItem))			   														        			
	aadd(aImpsZeraSD1, AClone(aImpsZeraI))  			   														        							    
	aadd(aZeraF3Tot, AClone(aZeraSF3))  			   														        							    	
	aZeraSF3 := {}
Next nFor	  

If Len(aZeraF3Tot) > 0	
	For nD := 1 To Len(aZeraF3Tot)      						
		nPosTESF3 := Ascan(aImpSF3Tot,{|x| AllTrim(x[3][2]) == AllTrim(aZeraF3Tot[nD][3][2])})
	    If nPosTESF3 > 0	
		    For nY := 4 To Len(aZeraF3Tot[nD])                               
				If Ascan(aImpSF3Tot[nPosTESF3],{|x| AllTrim(x[1]) == AllTrim(aZeraF3Tot[nD][nY][1])}) == 0
					AAdd(aImpSF3Tot[nPosTESF3],{aZeraF3Tot[nD][nY][1] ,aZeraF3Tot[nD][nY][2] ,Nil})										
		        EndIf		        
            Next nY
        EndIf	            	
	Next nD
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Rotina para criacao da TRB³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
StaticCall(LOJA720,Lj720GetStru,@aHeaderSD2,@aStruTRB,cAliasTRB,@aNomeTMP)

nFor := 0
For nFor := 1 to Len(aProdDev)        

	cProd		:= aProdDev[nFor][1]
	cProd		:= PadR(cProd, TamSX3("B1_COD")[1])	
	nQtdDev		:= aProdDev[nFor][2]	
	nVlrUnit	:= aProdDev[nFor][3]	
	nVlrTotal	:= nVlrUnit * nQtdDev	
	nVlrTotNCC	+= nVlrTotal		
	cItemPrd	:= aProdDev[nFor][4]
	
	If lTemDoc
		dbSelectArea("SD2")
		SD2->( dbSetOrder(3) ) //D2_FILIAL+D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA+D2_COD+D2_ITEM
		If SD2->( dbSeek( FWXFilial("SD2") + cNumVend + cSerVend + cClient + cLjCli + cProd ) )
	//		Aadd(aRecSD2,{SD2->D2_QUANT, SD2->(Recno()),.F. })
			Aadd(aRecSD2,{nQtdDev, SD2->(Recno()),.F. })		
			lContinua:= .T.
		Else
			cMensagem := STR0002			//"NF não encontrada."
			lContinua:= .F.
		EndIf
	EndIf
		                                 
	
	If lContinua .AND. (!Empty(aRecSD2) .OR. !lTemDoc)
	
		ConOut("[WSSALES] - " + Time() + " " + STR0003)		//"Montando tabela temporaria..."
			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Insere item da devolucao na TRB ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !lTemDoc
			DbSelectArea("SB1")
			SB1->(DbSetOrder(1))
			
			If SB1->(DbSeek(FWxFilial("SB1")+cProd))
	
			   	dbSelectArea(cAliasTRB)
				RecLock(cAliasTRB,.T.)
			
				TRB->TRB_CODPRO	:= cProd
				TRB->TRB_ITEM	:= cItemPrd
				TRB->TRB_DESPRO	:= SB1->B1_DESC
				TRB->TRB_QUANT 	:= Max(nQtdDev, 0)
				TRB->TRB_UM    	:= SB1->B1_UM
				
			    cAux := AllTrim(SB1->B1_TS)
				TRB->TRB_TES   	:= Iif( Empty(cAux), SuperGetMV("MV_TESSAI",,"501") , cAux)
				TRB->TRB_LOCAL 	:= SB1->B1_LOCPAD
				TRB->TRB_PRCVEN	:= nVlrUnit
				TRB->TRB_VLRTOT	:= A410Arred((nQtdDev * nVlrUnit),"D2_TOTAL")
				nVlrTotal		:= TRB->TRB_VLRTOT
		
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Tratamento para rastro de producao ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If lRastro
					If	!Rastro( TRB->TRB_CODPRO )
						TRB_DTVALI := CToD("")
					Else				          
						//Verificar aonde os dados são capturados
						//TRB->TRB_LOTECT	:= "" 
						//TRB->TRB_NUMLOT	:= ""
						TRB->TRB_DTVALI := Date()
					EndIf
				EndIf
								
				(cAliasTRB)->(MsUnlock())
			EndIf
		Else
			DbSelectArea("SD2")
			SD2->(DbGoTo(aRecSD2[1][2]))
			
			dbSelectArea(cAliasTRB)
			RecLock(cAliasTRB,.T.)
			
			TRB->TRB_CODPRO	:= SD2->D2_COD
			TRB->TRB_ITEM	:= SD2->D2_ITEM
			TRB->TRB_DESPRO	:= Posicione("SB1",1,FWXFilial("SB1")+SD2->D2_COD,"B1_DESC")
			TRB->TRB_QUANT 	:= Max(SD2->D2_QUANT - SD2->D2_QTDEDEV, 0)
			TRB->TRB_UM    	:= SD2->D2_UM
			TRB->TRB_TES   	:= SD2->D2_TES
			TRB->TRB_NFORI 	:= SD2->D2_DOC
			TRB->TRB_SERORI	:= SD2->D2_SERIE
			TRB->TRB_LOCAL 	:= SD2->D2_LOCAL
			TRB->TRB_RECNO 	:= aRecSd2[1][2] 
			TRB->TRB_REC_WT	:= SD2->( Recno() )
			TRB->TRB_ALI_WT	:= "SD2"
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica acrescimo do financeiro ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If cLJDVACR == "1"
				TRB->TRB_PRCVEN	:= (SD2->D2_PRCVEN - SD2->D2_VALACRS)
			Else
				TRB->TRB_PRCVEN	:= SD2->D2_PRCVEN
			Endif
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Calcula juros separado do valor total ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If cPaisLoc == "BRA" .AND. SuperGetMv("MV_LJICMJR",,.F.)
				TRB->TRB_VALACR	:= A410Arred(LJ720VlAcresc(SD2->D2_SERIE+SD2->D2_DOC, (TRB->TRB_QUANT * TRB->TRB_PRCVEN)) ,"D2_VALACRS")
				TRB->TRB_VLRTOT	:= A410Arred((TRB->TRB_QUANT * TRB->TRB_PRCVEN)+TRB->TRB_VALACR ,"D2_TOTAL")
			Else
				TRB->TRB_VLRTOT	:= A410Arred(TRB->TRB_QUANT * TRB->TRB_PRCVEN ,"D2_TOTAL")
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Tratamento para rastro de producao ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lRastro
				TRB->TRB_LOTECT	:= SD2->D2_LOTECTL
				TRB->TRB_NUMLOT	:= SD2->D2_NUMLOTE
				TRB->TRB_DTVALI := SD2->D2_DTVALID
			EndIf
			
			(cAliasTRB)->(MsUnlock())
		EndIf
	
	EndIf
	
Next nFor	

ConOut("[WSSALES] - " + Time() + " " + STR0004)		//"Realizando a devolução..."

//Forma de devolucao ao cliente: 1-Dinheiro;2-NCC
If AllTrim(cTpDev) == "1"
	nFormaDev := 1				
Else
	nFormaDev := 2				
EndIf	          

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza a devolucao do produto e gera NCC ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//	cAux := "UNI"
lContinua := StaticCall(LOJA720,Lj720Concluir,	2	,IIf(lTemDoc,1,2)		, cClient   	, cLjCli	,;
						 				aRecSD2		,IIf(lTemDoc,.F.,.T.) 	, cNumNCC   	, cSerNCC	,;
						 				.T.	  		, .F.	  				, @aDocDev   	, nFormaDev	,;
						 				nVlrTotNCC	, .F.					, 1				, 1 /*Taxa Moeda*/,; 
						 				""			, ""	 	 			, @nImpostos  	, ""			,;
						 				IIf(lTemDoc,"",cAux), cFilAnt 		, .F.			, @cMsgErro)

//Valida aDocDev pois se este estiver em branco a devolução não foi efetuada,
//uma vez que o retorno da StaticCall não retorna se houve algum erro na rotina
lContinua := Len(aDocDev) > 0

If !lContinua
	cMsgErro += CHR(10) + STR0005			//"Nao foi possivel realizar a devolução "
Else
 		ConOut("[WSSALES] - " + Time() + " " + STR0006)		//"Devolução realizada com sucesso"
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona na NCC gerada ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lContinua .AND. !Empty(aDocDev)
	If nFormaDev == 1
		SET DELETED OFF
	EndIf
	dbSelectArea("SE1")
	SE1->( dbSetOrder(1) )		//E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
//	If SE1->( dbSeek(FWXFilial("SE1") + aDocDev[1] + aDocDev[2] ) )
	If SE1->( dbSeek(FWXFilial("SE1") + cSerNCC + cNumNCC ) )	
       	Reclock("SE1",.F.)	
		SE1->E1_VALOR  	:= nValSyn
		SE1->E1_SALDO  	:= nValSyn
		SE1->E1_VLCRUZ 	:= nValSyn 
		SE1->E1_PORTADO := cCdCXE1 								
		SE1->(MsUnlock())			        	
	EndIf
	If nFormaDev == 1	
		SET DELETED ON
   	EndIf

	dbSelectArea("SE5")
	SE5->( dbSetOrder(7) )		//E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
	If SE5->( dbSeek(FWXFilial("SE5") + cSerNCC + cNumNCC ) )
       	Reclock("SE5",.F.)
		SE5->E5_VALOR  := nValSyn   
		SE5->E5_BANCO  := cCodCX			
		SE5->(MsUnlock())			        	
	EndIf

   	dbSelectArea("SF1")
	SF1->(dbSetOrder(1))		//F1_FILIAL+F1_DOC+F1_SERIE+F1_FORNECE+F1_LOJA+F1_TIPO                                                                                                            
	If SF1->( dbSeek(FWXFilial("SF1") + PadR(aDocDev[2], TamSX3("F1_DOC")[1]) + aDocDev[1] ) )        
        Reclock("SF1",.F.)
        If F1->F1_VALBRUT <> nValSyn   			
			SF1->F1_VALBRUT  := nValSyn        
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
     
		SF1->(MsUnlock())			                                     
        
    EndIf
    
	//Zera os valores dos impostos calculados pelo Protheus para considerar o valor enviado pela Synthesis
	If Len(aImpsZeraSD1) > 0	
		For nD := 1 To Len(aImpsZeraSD1)      						
			DbSelectArea("SD1")
			DbSetOrder(1) //D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD+D1_ITEM 
			If DbSeek(xFilial("SD1")+cDocD1+cSerD1+cCliD1+cLjD1+PadR(aImpsZeraSD1[nD][2][2], TamSX3("D1_COD")[1])+PadR(aImpsZeraSD1[nD][1][2], TamSX3("D1_ITEM")[1]) )			    
			    For nY := 3 To Len(aImpsZeraSD1[nD])                               
					Reclock("SD1",.F.)
			
					&(aImpsZeraSD1[nD][nY][1]) := aImpsZeraSD1[nD][nY][2]
			
					SD1->(MsUnlock())
	            Next nY
	        EndIf	            
		Next nD
	EndIf

	//Altera os valores dos impostos calculados pelo Protheus para que os valores sejam fieis ao calculo do PDV
	If Len(aImpsItemSD1) > 0	
		For nD := 1 To Len(aImpsItemSD1)      						
			DbSelectArea("SD1")
			DbSetOrder(1) //D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD+D1_ITEM 
			If DbSeek(xFilial("SD1")+cDocD1+cSerD1+cCliD1+cLjD1+PadR(aImpsItemSD1[nD][2][2], TamSX3("D1_COD")[1])+PadR(aImpsItemSD1[nD][1][2], TamSX3("D1_ITEM")[1]) )			    

			    For nY := 4 To Len(aImpsItemSD1[nD])                               
					Reclock("SD1",.F.)
			
					&(aImpsItemSD1[nD][nY][1]) := aImpsItemSD1[nD][nY][2]
			
					SD1->(MsUnlock())
	            Next nY
				Reclock("SD1",.F.)
				SD1->D1_NUMCQ := cCodCX		
				SD1->(MsUnlock())	        	        
	        EndIf	            
		Next nD
	EndIf
    
	//Altera os valores dos impostos calculados pelo Protheus para que os valores sejam fieis ao calculo do PDV
	If Len(aImpSF3Tot) > 0	        
		For nD := 1 To Len(aImpSF3Tot)     
		 	cAls := GetNextAlias()    						
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Query para filtrar dados da SF3 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cQry := " SELECT "
			cQry += " 	R_E_C_N_O_ as RECNOSF3 "
			cQry += " FROM " + RetSQLName("SF3") + " SF3 "
			cQry += " WHERE "
			cQry += " 		SF3.F3_FILIAL = '" + cFilDev +"' "
			cQry += " 	AND SF3.F3_NFISCAL = '" + cNumNCC +"' "
			cQry += " 	AND SF3.F3_SERIE = '" + cSerNCC +"' "
			cQry += " 	AND SF3.F3_CLIEFOR = '" + cClient +"' "
			cQry += " 	AND SF3.F3_LOJA = '" + cLjCli +"' "
			cQry += " 	AND SF3.F3_TES = '" + AllTrim(aImpSF3Tot[nD][3][2]) +"' "
			cQry += " 	AND SF3.F3_TIPO = 'D' "
			cQry += " 	AND SF3.D_E_L_E_T_ <> '*'  "
			
			cQry := ChangeQuery( cQry )
	
			dbUseArea( .T., "TOPCONN", TcGenQry( ,,cQry ), cAls, .F., .T. )
			
			While (cAls)->( !EOF() ) 
			
				DbSelectArea("SF3")
				SF3->( dbGoTo((cAls)->RECNOSF3) )
	
			    For nY := 4 To Len(aImpSF3Tot[nD])                               
					Reclock("SF3",.F.)
			
					&(aImpSF3Tot[nD][nY][1]) := aImpSF3Tot[nD][nY][2]
			
					SF3->(MsUnlock())
	            Next nY	
				
				(cAls)->( dbSkip() ) 
	
			EndDo		

		Next nD
	EndIf   
      
	/*
	Else
		cMsgErro := STR0007 //"Nota de Credito não encontrada. Verifique se houve erro na geração da NCC."		
	EndIf
	*/	
EndIf

If !lContinua

	ConOut("[LOJA755] - " + cMsgErro )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gera log de erro na tabela MEZ ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	LJ741LgEr(.T., AllTrim(cWebService), AllTrim(cMetodo), "", cMsgErro)
	cMensagem := cMsgErro
Else
	ConOut("[LOJA775] - " + STR0008 ) 	// "Nota de Credito Gerada com Sucesso"
EndIf

ConOut("[LOJA775] - " + STR0009 ) 	// "Fim de processamento."

Return