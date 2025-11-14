#INCLUDE "BIXDEFS.CH" 
    
#DEFINE POSTO_COBERTO 		"01"
#DEFINE POSTO_DESCOBERTO    "02"
#DEFINE POSTO_EXCEDIDO      "03"
#DEFINE DIA_NAO_CONTRATADO  "04"

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCumpriContrato
Função de acesso direto ao método de processamento do extrator.
	
@author  Valdiney V GOMES
@version P12 
@since   02/04/2014
/*/
//-------------------------------------------------------------------
Function BIXCumpriContrato( aParam )
	BIXCumpriContrato():BIXCumpriContrato( aParam )
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCumpriContrato
Representação do extrator.

@author  Valdiney V GOMES
@version P12 
@since   02/04/2014
/*/
//-------------------------------------------------------------------
Class BIXCumpriContrato from BIXProcess
	Method New() CONSTRUCTOR
	Method BIXCumpriContrato() CONSTRUCTOR
	Method BIXAdvPL() 
	Method BIXNoSXTable()        
 	Method BIXNoSX()   
EndClass
         
//-------------------------------------------------------------------
/*/{Protheus.doc} New  
Construtor padrão.  

@author  Valdiney V GOMES
@since   07/03/2014
/*/
//-------------------------------------------------------------------  
Method New() class BIXCumpriContrato
Return Self   
 
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSX
Identifica se é utilizado dicionário de dados.  
           
@Return lNoSX	Identifica se a tabela é criada via código. 

@author  Valdiney V GOMES
@version P12 
@since   02/04/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSX() class BIXCumpriContrato
Return .T.  

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXNoSXTable
Define a estrutura da tabela destino.  
           
@Return aStruct	Estrutura de campos e índices da tabela. 

@author  Valdiney V GOMES
@version P12 
@since   02/04/2014
/*/
//------------------------------------------------------------------- 
Method BIXNoSXTable() class BIXCumpriContrato 
    Local aFields   := {}  
    Local aIndexes 	:= {}  
	 
	aAdd( aFields, {"HOQ_EMPRES"   	, "C", 32, 0, UK} ) //Empresa
	aAdd( aFields, {"HOQ_ESTABL"   	, "C", 32, 0, UK} ) //Estabelecimento
	aAdd( aFields, {"HOQ_SITCON"  	, "C", 32, 0, UK} ) //Situação do Contrato
	aAdd( aFields, {"HOQ_STTPOS"  	, "C", 32, 0, UK} ) //Status do Posto
	aAdd( aFields, {"HOQ_MOEDA"  	, "C", 32, 0, UK} ) //Moeda	
	aAdd( aFields, {"HOQ_TIPREC"  	, "C", 32, 0, UK} ) //Tipo de Recurso da Prestação de Serviço	
	aAdd( aFields, {"HOQ_POSTO"   	, "C", 32, 0, FK, "ABS"} ) //Posto  
	aAdd( aFields, {"HOQ_CONTRA"   	, "C", 32, 0, FK, "CN9"} ) //Contrato
	aAdd( aFields, {"HOQ_TPCONT"    , "C", 32, 0, FK, "CN1"} ) //Tipo de Contrato
	aAdd( aFields, {"HOQ_CLIENT"   	, "C", 32, 0, FK, "SA1"} ) //Cliente
	aAdd( aFields, {"HOQ_ITEM"  	, "C", 32, 0, FK, "SB1"} ) //Item
	aAdd( aFields, {"HOQ_UNITEM"  	, "C", 32, 0, FK, "SAH"} ) //Unidade de Medida do Item
	aAdd( aFields, {"HOQ_CARGO"  	, "C", 32, 0, FK, "SRJ"} ) //Cargo
	aAdd( aFields, {"HOQ_TURNO"  	, "C", 32, 0, FK, "SR6"} ) //Turno

	aAdd( aFields, {"HOQ_DATA"  	, "D", 08, 0} ) 
	aAdd( aFields, {"HOQ_DTEXTR"  	, "D", 08, 0} ) 	
	aAdd( aFields, {"HOQ_SLDCON"  	, "N", 18, 2} )   
	aAdd( aFields, {"HOQ_QTDCON"  	, "N", 10, 0} ) 
	aAdd( aFields, {"HOQ_QTDALO"  	, "N", 10, 0} ) 
	aAdd( aFields, {"HOQ_QITCON"  	, "N", 04, 0} ) 
	
	aAdd( aIndexes, {"HOQ_ISTCIA", "HOQ_LINPRO", "HOQ_FILIAL"} )  
Return { aFields, aIndexes }
   
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXCumpriContrato
Apresenta informações referente ao cumprimento de contrato nos postos 
quanto aos recursos (humanos, materiais e de equipamentos) contratados 
e o alocado dia-a-dia.

@param aParam	Parâmetros para execução do extrator, onde: 
				aParam[1] -> Empresa
				aParam[2] -> Filial
				aParam[3] -> Período Inicial
				aParam[4] -> Período Final 
				
@author  Valdiney V GOMES
@version P12 
@since   02/04/2014  
/*/
//-------------------------------------------------------------------
Method BIXCumpriContrato(aParam) class BIXCumpriContrato
	Self:BIXProcess( aParam, Nil, "HOQ" )
return

//-------------------------------------------------------------------
/*/{Protheus.doc} BIXAdvPL
Método responsável pela extração dos dados. 

@param cAlias	 Alias temporário. 
@param cDataDe	 Data inicial de extração. 
@param cDataAte	 Data final de extração. 
@param aStruct	 Estrutura da tabela origem.    

@author  Valdiney V GOMES
@version P12 
@since   02/04/2014  
/*/
//-------------------------------------------------------------------
Method BIXAdvPL(cAlias, cDataDe, cDataAte, aStruct) class BIXCumpriContrato    
    Local aAlias		:= {} 
    Local aDinamicAlias	:= {}
    Local aTFGAlias		:= {}   
    Local aTFIAlias		:= {}    
    Local aTFFAlias		:= {}  
    Local aResource		:= {} 
    Local aMoeda    	:= BIXGetMxF( ::cTabStage ) 
    Local dFinish		:= Nil  
    Local dDate			:= Nil
    Local nAllocated	:= 0
    Local nDay			:= 0  
    Local nMoeda		:= 0  
    Local cFilter		:= ""   
    Local cMoeda		:= ""
 
   	Private cTemp 		:= GetNextAlias()

	//-------------------------------------------------------------------
	// Cria a área de trabalho temporária. 
	//------------------------------------------------------------------- 	  	  	 
	BIXMainFlow( cTemp, cDataDe, cDataAte )

	//-------------------------------------------------------------------
	// Define a regra de validação de integridade referencial. 
	//-------------------------------------------------------------------               
	aAdd( aAlias	, { "ABS" , 1 , { "TFL->TFL_LOCAL" }	, "HOI", {"ABS_LOCAL"}	, .T. } )  //Posto       
	aAdd( aAlias	, { "CN9" , 1 , { "(cTemp)->CN9_NUMERO"	, "(cTemp)->CN9_REVISA" }, "HOJ", {"CN9_NUMERO", "CN9_REVISA" }, .T. } )  //Contrato     
	aAdd( aAlias	, { "CN1" , 1 , { "(cTemp)->CN9_TPCTO" }, "HON"	, {"CN1_CODIGO"}, .T. } )  //Tipo de Contrato  
  	
  	aAdd( aDinamicAlias	 , { "SA1" , 1 , { "TFJ->TFJ_CODENT","TFJ->TFJ_LOJA "} , "HJ7", {"A1_COD", "A1_LOJA"} , .T. } ) //Cliente     
   	
   	aAdd( aTFGAlias	, { "SB1" , 1 , { "TFG->TFG_PRODUT"}, "HJ8"	, {"B1_COD"} 	, .T. } ) //Item 
	aAdd( aTFGAlias	, { "SAH" , 1 , { "TFG->TFG_UM"} 	, "HHW"	, {"AH_UNIMED"} , .T. } ) //Unidade de Medida do Item 
  	
  	aAdd( aTFIAlias	, { "SB1" , 1 , { "TFI->TFI_PRODUT"}, "HJ8"	, {"B1_COD"} 	, .T. } ) //Item 	   
   	
   	aAdd( aTFFAlias	, { "SB1" , 1 , { "TFF->TFF_PRODUT"}, "HJ8"	, {"B1_COD"} 	, .T. } ) //Item 
   	aAdd( aTFFAlias	, { "SAH" , 1 , { "TFF->TFF_UM"} 	, "HHW"	, {"AH_UNIMED"} , .T. } ) //Unidade de Medida do Item    
   	aAdd( aTFFAlias	, { "SR6" , 1 , { "TFF->TFF_TURNO"} , "HJU"	, {"R6_TURNO"}	, .T. } ) //Turno          		       
  	aAdd( aTFFAlias	, { "SRJ" , 1 , { "TFF->TFF_FUNCAO"}, "HJP"	, {"RJ_FUNCAO"}	, .T. } ) //Cargo    

	//-------------------------------------------------------------------
	// Itera por todos os registros do fluxo principal. 
	//-------------------------------------------------------------------  
  	While ! (cTemp)->( Eof() )    
  		For nMoeda := 1 To Len( aMoeda ) 
  			cMoeda := aMoeda[nMoeda][1]   
  			   	  
	 		For nDay := StoD( cDataAte ) - STod( cDataDe ) To 0 Step - 1   
	 	   		dDate 	:= ( StoD( cDataAte ) - nDay )           
	 	   		
	 	  	 	//-------------------------------------------------------------------
				// Identifica se a data de cobertura está dentro da vigência do contrato. 
				//-------------------------------------------------------------------  
				If ( ( dDate < (cTemp)->CN9_DTINIC ) .Or. ( dDate > (cTemp)->CN9_DTFIM ) ) 
			 		Loop    
			   	EndIf  	
	
	 	  	 	//-------------------------------------------------------------------
				// Itera por todos os postos do contrato. 
				//------------------------------------------------------------------- 
				TFL->( DBSetOrder(2) ) 
	 	 		If ( TFL->( DBSeek( xFilial("TFL") + (cTemp)->TFJ_CODIGO ) ) )      
	 	   			While ( ! TFL->( Eof() ) .And. TFL->TFL_FILIAL == xFilial("TFL") .And. TFL->TFL_CODPAI == (cTemp)->TFJ_CODIGO ) 
		 	   			//-------------------------------------------------------------------
						// Materiais de Implantação (TFG)
						//-------------------------------------------------------------------     
						TFF->( DBSetOrder(3) ) 
		 	   			If ( TFF->( DBSeek( xFilial("TFF") + TFL->TFL_CODIGO ) ) )  
		 	   			
		 	   				TFG->( DBSetOrder(3) ) 
			  	   			If ( TFG->( DBSeek( xFilial("TFG") + TFF->TFF_COD  ) ) )  
			         			While ( ! TFG->( Eof() ) .And. TFG->TFG_FILIAL == xFilial("TFG") .And. TFG->TFG_CODPAI == TFF->TFF_COD ) 
	 								(cAlias)->( dbAppend() )  
	 								
	 								//-------------------------------------------------------------------
									// Valida integridade dos lookups... 
									//-------------------------------------------------------------------  
							 		BIXVldIntegridade( cAlias, @aAlias )
							 		BIXVldIntegridade( cAlias, @aDinamicAlias )
							 		BIXVldIntegridade( cAlias, @aTFGAlias )                                         
						
							 		//-------------------------------------------------------------------
									// Grava os lookups validados... 
									//------------------------------------------------------------------- 
							 		BIXGravaLookUp( cAlias, aAlias ) 
							 		BIXGravaLookUp( cAlias, aDinamicAlias )   
							 		BIXGravaLookUp( cAlias, aTFGAlias )    
	 				  							
	 							 	//-------------------------------------------------------------------
									// ...e os lookups sem validação. 
									//-------------------------------------------------------------------  	 
	 								(cAlias)->HOQ_SITCON	:= (cTemp)->CN9_SITUAC 
	 								(cAlias)->HOQ_TIPREC 	:= "03"  
	 								(cAlias)->HOQ_MOEDA 	:= aMoeda[nMoeda][2]
	 	      
						  			//-------------------------------------------------------------------
									// Grava a Quantidade. 
									//-------------------------------------------------------------------		          
						 			(cAlias)->HOQ_QITCON 	:= 1  
						 			
									//-------------------------------------------------------------------
									// Grava a Quantidade Contratada. 
									//-------------------------------------------------------------------		
						 			(cAlias)->HOQ_QTDCON 	:= TFG->TFG_QTDVEN   
						 			
					 				//-------------------------------------------------------------------
									// Grava o Saldo do Contrato. 
									//-------------------------------------------------------------------			
						 			(cAlias)->HOQ_SLDCON		:= BIXConvValor( (cTemp)->CN9_SALDO, (cTemp)->CN9_MOEDA, cMoeda, dDate)  
		
							 		//-------------------------------------------------------------------
									// Grava a Quantidade Alocada. 
									//-------------------------------------------------------------------
									cFilter 	:= "TFS_CODTFG == '" + TFG->TFG_COD + "'.AND. TFS_FILIAL == '" + xFilial("TFS") + "'"		 			         	        
							  		nAllocated 	:= 0 
							  		
							  		TFS->( DBSetFilter ( {|| &cFilter }, cFilter ) )  
							  		TFS->( dbGoTop() )  
							  		
						 			While ( ! TFS->( Eof() )  )   
						 				//-------------------------------------------------------------------
										// Somatório de todos TFS_QUANT a partir de TFG_COD relacionado com 
										// TFS_CODTFG até a data da agenda analisada. 
										//-------------------------------------------------------------------
						 				nAllocated	+= TFS->TFS_QUANT 
						 		   		TFS->( DBSkip() ) 		
						 			EndDo
					                                                      
					                TFS->( DBClearFilter() )                      
					                                       
	         						(cAlias)->HOQ_QTDALO 	:= nAllocated                    
	
						 			//-------------------------------------------------------------------
									// Grava o Status do Posto. 
									//-------------------------------------------------------------------  
									If ( TFG->TFG_QTDVEN == nAllocated )
										(cAlias)->HOQ_STTPOS	:= POSTO_COBERTO 
									ElseIf( TFG->TFG_QTDVEN > nAllocated )
										(cAlias)->HOQ_STTPOS	:= POSTO_DESCOBERTO 
									ElseIf( TFG->TFG_QTDVEN < nAllocated )   
										(cAlias)->HOQ_STTPOS	:= POSTO_EXCEDIDO  
									EndIf 
									
						 			//-------------------------------------------------------------------
									// Grava a Data de Cobertura. 
									//------------------------------------------------------------------- 				 			
						 			(cAlias)->HOQ_DATA  	:= dDate
						 			
			 	    	    		TFG->( DBSkip() ) 
			               		EndDo
			 	   			EndIf  
		 	   			EndIf 
		 	   			
		 	   	 		//-------------------------------------------------------------------
						// Locação de Equipamentos (TFI)
						//------------------------------------------------------------------- 		
		 	  			TFI->( DBSetOrder(3) ) 
		 	   			If ( TFI->( DBSeek( xFilial("TFI") + TFL->TFL_CODIGO ) ) )   
		         			While ( ! TFI->( Eof() ) .And. TFI->TFI_FILIAL == xFilial("TFI") .And. TFI->TFI_CODPAI == TFL->TFL_CODIGO ) 
			
						   		TEV->( DBSetOrder(2) ) 
		 	   					If ( TEV->( DBSeek( xFilial("TEV") + TFI->TFI_COD ) ) )
									If ( TEV->TEV_MODCOB == '2' )
		                          		(cAlias)->( dbAppend() ) 
		                          		
		                          		//-------------------------------------------------------------------
										// Valida integridade dos lookups... 
										//-------------------------------------------------------------------  
								 		BIXVldIntegridade( cAlias, @aAlias )
								 		BIXVldIntegridade( cAlias, @aDinamicAlias )
								 		BIXVldIntegridade( cAlias, @aTFIAlias )                                        
							
								 		//-------------------------------------------------------------------
										// Grava os lookups validados... 
										//------------------------------------------------------------------- 
								 		BIXGravaLookUp( cAlias, aAlias ) 
								 		BIXGravaLookUp( cAlias, aDinamicAlias ) 
								 		BIXGravaLookUp( cAlias, aTFIAlias )    
								 		
								 		//-------------------------------------------------------------------
										// ...e os lookups sem validação. 
										//-------------------------------------------------------------------  	 
	 									(cAlias)->HOQ_SITCON	:= (cTemp)->CN9_SITUAC  
	 								 	(cAlias)->HOQ_TIPREC 	:= "02"  
	 	 								(cAlias)->HOQ_MOEDA 	:= aMoeda[nMoeda][2]
	 	 								 	
	 						  			//-------------------------------------------------------------------
										// Grava a Quantidade. 
										//-------------------------------------------------------------------		          
							 			(cAlias)->HOQ_QITCON 	:= 1  
							 			
										//-------------------------------------------------------------------
										// Quantidade Contratada. 
										//-------------------------------------------------------------------		
							 			(cAlias)->HOQ_QTDCON 	:= TFI->TFI_QTDVEN 
							 			 
						 				//-------------------------------------------------------------------
										// Grava o Saldo do Contrato. 
										//-------------------------------------------------------------------			
							 			(cAlias)->HOQ_SLDCON		:= BIXConvValor( (cTemp)->CN9_SALDO, (cTemp)->CN9_MOEDA, cMoeda, dDate)  
					 			                     
					 					//-------------------------------------------------------------------
										// Grava a Quantidade Alocada. 
										//------------------------------------------------------------------- 
										nAllocated 	:= 0
										
								   		TEW->( DBSetOrder(7) ) 
				 	   					If ( TEW->( DBSeek( xFilial("TEW") + TFI->TFI_COD ) ) )  
					 	   					While ( ! TEW->( Eof() ) .And. TEW->TEW_FILIAL == xFilial("TEW") .And. TEW->TEW_CODEQU == TFI->TFI_COD ) 
			                                  	//-------------------------------------------------------------------
			                                  	// Contagem de todos os registros retornados de TEW a partir de TFI_COD 
			                                  	// utilizando índice 7, desde que a data da agenda encontre-se entre 
			                                  	// TEW_DTRINI e a Data Final da Alocação do Equipamento. Para determinar 
			                                  	// a Data Final da Alocação do Equipamento deve-se seguir a seguinte regra: 
			                                  	// Caso TEW_DTAMNT esteja preenchida, esta é a Data Final de Alocação do 
			                                  	// Equipamento. Caso TEW_DTAMNT não esteja preenchida mas TEW_DTRFIM esteja 
			                                  	// preenchida, TEW_DTRFIM será a Data Final de Alocação do Equipamento. 
			                                  	// Caso nenhuma destas datas esteja preenchida, deve-se considerar que a Data 
			                                  	// Final de Alocação do Equipamento é a data em que a agenda está sendo verificada.
			            						//-------------------------------------------------------------------  	
			                                  	If ( dDate >= TEW->TEW_DTRINI )
			                                  		If ( ! Empty( TEW->TEW_DTAMNT ) )
			                                        	dFinish := TEW->TEW_DTAMNT 
			                                      	ElseIf ( ! Empty( TEW->TEW_DTRFIM  ) ) 
			                                      	 	dFinish := TEW->TEW_DTRFIM    
			                                      	Else 
			                                      		dFinish := dDate
			                                      	EndIf   
			                                      	
			                                      	If ( dDate <= dFinish )
			                                      		 nAllocated += 1
			                                      	EndIf                                  		                              	
			                                  	EndIf 
		
								 		   		TEW->( DBSkip() ) 		
								 			EndDo	  
				 	   					EndIf   
				 	   					
				 	   					(cAlias)->HOQ_QTDALO 	:= nAllocated     
				 	   					
					 	   				//-------------------------------------------------------------------
										// Grava o Status do Posto. 
										//-------------------------------------------------------------------  
										If ( TFI->TFI_QTDVEN == nAllocated )
											(cAlias)->HOQ_STTPOS	:= POSTO_COBERTO  
										ElseIf( TFI->TFI_QTDVEN > nAllocated )
											(cAlias)->HOQ_STTPOS	:= POSTO_DESCOBERTO     
										ElseIf( TFI->TFI_QTDVEN < nAllocated )   
											(cAlias)->HOQ_STTPOS	:= POSTO_EXCEDIDO        
										EndIf 		
				 	   					
					 					//-------------------------------------------------------------------
										// Grava a Data de Cobertura. 
										//------------------------------------------------------------------- 				 			
							 			(cAlias)->HOQ_DATA  	:= dDate
		 	   					 	EndIf 
		 	   					EndIf   		            	
		
		 	    	    		TFI->( DBSkip() ) 
		               		EndDo 
		 	   			EndIf 			
		
			   	 		//-------------------------------------------------------------------
						// Recursos Humanos (TFF)
						//------------------------------------------------------------------- 		
		 	  			TFF->( DBSetOrder(3) ) 
		 	   			If ( TFF->( DBSeek( xFilial("TFF") + TFL->TFL_CODIGO ) ) )   
		         			While ( ! TFF->( Eof() ) .And. TFF->TFF_FILIAL == xFilial("TFF") .And. TFF->TFF_CODPAI == TFL->TFL_CODIGO ) 
		            			(cAlias)->( dbAppend() )   
		            			
		            			//-------------------------------------------------------------------
								// Valida integridade dos lookups... 
								//-------------------------------------------------------------------  
							 	BIXVldIntegridade( cAlias, @aAlias )
							 	BIXVldIntegridade( cAlias, @aDinamicAlias )                                     
								BIXVldIntegridade( cAlias, @aTFFAlias )     
								 		
						 		//-------------------------------------------------------------------
								// Grava os lookups validados... 
								//------------------------------------------------------------------- 
						 		BIXGravaLookUp( cAlias, aAlias ) 
						 		BIXGravaLookUp( cAlias, aDinamicAlias )
						 		BIXGravaLookUp( cAlias, aTFFAlias ) 
						 		
						 		//-------------------------------------------------------------------
								// ...e os lookups sem validação. 
								//-------------------------------------------------------------------  	 
	 							(cAlias)->HOQ_SITCON	:= (cTemp)->CN9_SITUAC 
	 							(cAlias)->HOQ_TIPREC 	:= "01" 
	 							(cAlias)->HOQ_MOEDA 	:= aMoeda[nMoeda][2]
	 						
	 				 			//-------------------------------------------------------------------
								// Grava a Quantidade. 
								//-------------------------------------------------------------------		          
					 			(cAlias)->HOQ_QITCON 	:= 1    
					 			
					 			//-------------------------------------------------------------------
								// Grava a Quantidade Contratada. 
								//-------------------------------------------------------------------		
					 			(cAlias)->HOQ_QTDCON 	:= TFF->TFF_QTDVEN   
					 			          
					 			//-------------------------------------------------------------------
								// Grava o Saldo do Contrato. 
								//-------------------------------------------------------------------			
					 			(cAlias)->HOQ_SLDCON		:= BIXConvValor( (cTemp)->CN9_SALDO, (cTemp)->CN9_MOEDA, cMoeda, dDate)  
	
						 		//-------------------------------------------------------------------
								// Grava a Quantidade Alocada. 
								//-------------------------------------------------------------------
								nAllocated	:= 0  
								lEngaged	:= .T. 
								aResource	:= {}   
								
								cFilter 	:= "ABQ_FILIAL == '" + xFilial("ABQ") + "'.AND. ABQ_CODTFF  == '" + TFF->TFF_COD + "'"		 			         	        
						  		ABQ->( DBSetFilter ( {|| &cFilter }, cFilter ) )  
						  		ABQ->( dbGoTop() )  	
									               
								If ! ( ABQ->( Eof() ) )   
									//-------------------------------------------------------------------
									// Deve-se realizar a contagem de todos os registros retornados através 
									// do relacionamento entre ABB_IDCFAL e ABQ_CONTRT + ABQ_ITEM + ABQ_ORIGEM, 
									// a partir do relacionamento entre ABQ_CODTFF e TFF_COD...
									//-------------------------------------------------------------------
									cFilter := "ABB_FILIAL == '" + xFilial("ABB") + "'.AND. ABB_IDCFAL  == '" + ABQ->ABQ_CONTRT + ABQ->ABQ_ITEM + ABQ->ABQ_ORIGEM + "'"		 			         	        
							  		ABB->( DBSetFilter ( {|| &cFilter }, cFilter ) )  
							  		ABB->( dbGoTop() )  
							  		
						 			While ( ! ABB->( Eof() )  )   
						 			    //-------------------------------------------------------------------
						 			    // ...desde que a data da agenda encontre-se entre ABB_DTINI e ABB_DTFIM 
						 			    // e a agenda esteja ativa (ABB_ATIVO=1).   
						 			    //-------------------------------------------------------------------
	         							If ( ( dDate >= ABB->ABB_DTINI ) .And. ( dDate <= ABB->ABB_DTFIM ) .And. ( ABB->ABB_ATIVO == "1" ) ) 
	    									lEngaged := TxDiaTrab( dDate, ABQ->ABQ_TURNO )
	    									
	    									If ( lEngaged ) 
		    									If ( aScan( aResource, { |x| x[1] == ABB->ABB_CODTEC .And. x[2] == ABB->ABB_IDCFAL .And. x[3] == ABB->ABB_DTINI } ) == 0 )
		    										aAdd( aResource, { ABB->ABB_CODTEC, ABB->ABB_IDCFAL, ABB->ABB_DTINI } ) 
		    										nAllocated += 1 
		    									EndIf 
	                                 		EndIf 
				 		    		   	EndIf 
						 		   		ABB->( DBSkip() ) 		
						 			EndDo
						 			
						 		 	ABB->( DBClearFilter() )	  
								EndIf 
								
								ABQ->( DBClearFilter() )  
	
								(cAlias)->HOQ_QTDALO 	:= nAllocated     
				 	   					
			 	   				//-------------------------------------------------------------------
								// Grava o Status do Posto. 
								//-------------------------------------------------------------------  
								If ( lEngaged )
									If ( TFF->TFF_QTDVEN == nAllocated )
										(cAlias)->HOQ_STTPOS	:= POSTO_COBERTO  
									ElseIf( TFF->TFF_QTDVEN > nAllocated )
										(cAlias)->HOQ_STTPOS	:= POSTO_DESCOBERTO     
									ElseIf( TFF->TFF_QTDVEN < nAllocated )   
										(cAlias)->HOQ_STTPOS	:= POSTO_EXCEDIDO        
									EndIf  
								Else
								 	(cAlias)->HOQ_STTPOS	:= DIA_NAO_CONTRATADO    
								EndIf
					 			
			 					//-------------------------------------------------------------------
								// Grava a Data de Cobertura. 
								//------------------------------------------------------------------- 				 			
					 			(cAlias)->HOQ_DATA  	:= dDate
		 
		 	    	    		TFF->( DBSkip() ) 
		               		EndDo 
		 	   			EndIf     
	 	    	
	 	    			TFL->( DBSkip() ) 
	 	    	    EndDo 
	 	    	EndIf  		 
	 		Next nDay 
	 	Next nMoeda 	
	 	
 		(cTemp)->( DBSkip() ) 
 	EndDo 
 		    
 	//-------------------------------------------------------------------
	// Fecha a área de trabalho temporária. 
	//-------------------------------------------------------------------  		  
 	If ! ( Select( cTemp ) == 0 )
 		( cTemp )->( DBCloseArea() ) 
 	EndIf 		
return   
 
//-------------------------------------------------------------------
/*/{Protheus.doc} BIXMainFlow
O fluxo principal de dados considera as informações dos contratos de 
prestação de serviços com orçamento de serviço ativo 
(TFJ_STATUS = 1, partir de CN9_CONTRT+CN9_REVISA utilizando índice 5). 
Os contratos podem ter tipos de serviços contratados diferentes, 
correspondendo a três subfluxos: materiais de implantação (TFG), 
locação de equipamentos (TFI) e recursos humanos (TFF), gerando para 
cada dia pertencente ao range de datas indicado pelo usuário para a 
extração, um registro na tabela fato (para cada subfluxo). A Data da 
Agenda será o parâmetro chave para determinar as demais informações 
da tabela fato. 

@param cDataDe	 Data inicial de extração. 
@param cDataAte	 Data final de extração. 

@author  Valdiney V GOMES
@version P12 
@since   02/04/2014  
/*/
//-------------------------------------------------------------------
Static Function BIXMainFlow( cTemp, cDataDe, cDataAte )
	Local cFlow 	:= ""  
       
	cFlow += " SELECT" 
	cFlow += " 		CN9.CN9_NUMERO," 
	cFlow += " 		CN9.CN9_REVISA," 
	cFlow += " 		CN9.CN9_SITUAC," 
	cFlow += " 		CN9.CN9_TPCTO," 
	cFlow += " 		CN9.CN9_SALDO," 
	cFlow += " 		CN9.CN9_MOEDA," 
	cFlow += " 		CN9.CN9_DTINIC," 
	cFlow += " 		CN9.CN9_DTFIM," 
	cFlow += " 		TFJ.TFJ_CODIGO," 
	cFlow += " 		TFJ.TFJ_CODENT," 
	cFlow += " 		TFJ.TFJ_LOJA" 
	cFlow += " FROM " + RetSQLName("CN9") + " CN9"
	cFlow += " INNER JOIN " + RetSQLName("TFJ") + " TFJ"
	cFlow += " ON" 
	cFlow += "		TFJ.TFJ_CONTRT = CN9.CN9_NUMERO"
	cFlow += "		AND"
	cFlow += "		TFJ.TFJ_CONREV = CN9.CN9_REVISA" 
	cFlow += "		AND" 
	cFlow += "		TFJ.TFJ_STATUS = 1"  
	cFlow += "		AND" 
	cFlow += "		CN9.CN9_FILIAL = '" + xFilial("CN9") + "'"  
	cFlow += "		AND" 
	cFlow += "	   	CN9.D_E_L_E_T_ = ''"  
	cFlow += "		AND" 
	cFlow += "		TFJ.TFJ_FILIAL = '" + xFilial("TFJ") + "'"         
	cFlow += "		AND" 
	cFlow += "	   	TFJ.D_E_L_E_T_ = ''"  	 	 

	//-------------------------------------------------------------------
	// Transforma a query em ANSI. 
	//-------------------------------------------------------------------  	
	cFlow := ChangeQuery( cFlow )  

	//-------------------------------------------------------------------
	// Abre a área de trabalho temporária. 
	//-------------------------------------------------------------------  	
	DBUseArea( .T., "TOPCONN", TCGenQry( ,,cFlow ), cTemp, .T., .F. )  
	
	//-------------------------------------------------------------------
	// Converte os campos do tipo data. 
	//-------------------------------------------------------------------  	
	TcSetField( cTemp, "CN9_DTINIC"	, "D", 8, 0 )   
	TcSetField( cTemp, "CN9_DTFIM"	, "D", 8, 0 )     

Return Nil