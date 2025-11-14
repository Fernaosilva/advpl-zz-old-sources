#Include 'Protheus.ch'
#Include 'RwMake.ch'
#Include 'TopConn.ch'
#Include "FWAdapterEAI.ch"
#Include "MATI110B.ch"  

/*
{Protheus.doc} MATI110B(cXML,nTypeTrans,cTypeMessage,cVersion)
	Rastreabilidade de solicitação de compra ou armazem                                
		
	@param	cXML      		Conteudo xml para envio/recebimento
	@param nTypeTrans		Tipo de transacao. (Envio/Recebimento)              
	@param	cTypeMessage  Tipo de mensagem. (Business Type, WhoIs, etc)
	@param	cVersion		Versão em uso
	
	@retorno aRet			Array contendo o resultado da execucao e a mensagem Xml de retorno.
				aRet[1]	(boolean) Indica o resultado da execução da função
				aRet[2]	(caracter) Mensagem Xml para envio                             
	
	@author	Rodrigo Machado Pontes
	@version	P11
	@since	21/03/2013
*/

Function MATI110B(cXML, nTypeTrans, cTypeMessage, cVersion)

Local cError		:= ""
Local cWarning	:= ""
Local cNumero		:= ""
Local cXMLRet		:= ""
Local cTipoRast	:= ""
Local cMarca		:= ""
Local cValExt		:= ""
Local cValInt		:= ""
Local cFilRast	:= ""
Local aBaixas		:= {}
Local aSolCom		:= {}
Local aCotacao	:= {}
Local aPedComp	:= {}
Local aNotaEnt	:= {}
Local aItens		:= {}
Local aRatCC		:= {}
Local aRatPrj		:= {}
Local aSolCoAr	:= {}
Local nI			:= 0
Local lRet			:= .T.
Local lRast		:= .F.
Local aArea		:= GetArea()
Local aAreaSCP	:= SCP->(GetArea())
Local aAreaSC1	:= SC1->(GetArea())

Private oXmlM110B	:= Nil

If ( nTypeTrans == TRANS_SEND )

	cXMLRet += '<BusinessRequest>'
	cXMLRet += 	'<Operation>MATI110B</Operation>'						
	cXMLRet += '</BusinessRequest>'
	
	cXMLRet += '<BusinessContent>'
	
	If AllTrim(FunName()) == "MATA105" //Solicitação de Armazem
		cXMLRet += 	'<InternalId>' + cEmpAnt + '|' + RTrim(xFilial("SCP")) + '|' + RTrim(SCP->CP_NUM) + '</InternalId>'
		cXMLRet += 	'<CompanyInternalId>' + cEmpAnt + '|' + RTrim(cFilAnt) + '</CompanyInternalId>'
		cXMLRet += 	'<CompanyId>' + cEmpAnt + '</CompanyId>'
		cXMLRet += 	'<BranchId>' + RTrim(cFilAnt) + '</BranchId>'
		cXMLRet += 	'<Type>000</Type>'
	Elseif AllTrim(FunName()) == "MATA110" //Solicitação de Compras
		cXMLRet += 	'<InternalId>' + cEmpAnt + '|' + RTrim(xFilial("SC1")) + '|' + RTrim(SC1->C1_NUM) + '</InternalId>'
		cXMLRet += 	'<CompanyInternalId>' + cEmpAnt + '|' + RTrim(cFilAnt) + '</CompanyInternalId>'
		cXMLRet += 	'<CompanyId>' + cEmpAnt + '</CompanyId>'
		cXMLRet += 	'<BranchId>' + RTrim(cFilAnt) + '</BranchId>'
		cXMLRet += 	'<Type>001</Type>'
	Endif
	
	cXMLRet += '</BusinessContent>'
	
Elseif ( nTypeTrans == TRANS_RECEIVE )

	If	( cTypeMessage == EAI_MESSAGE_WHOIS )
		
		cXMLRet := '1.000'
	
	//-- Recebimento da Business Message
	ElseIf ( cTypeMessage == EAI_MESSAGE_BUSINESS )
	
		oXmlM110B := XmlParser( cXml, "_", @cError, @cWarning )
		
		//Valida se houve erro no parser
		If ( oXmlM110B <> Nil ) .And. ( Empty(cError) ) .And. ( Empty(cWarning) )
			
			If Type("oXmlM110B:_TotvsMessage:_MessageInformation:_Product:_Name:Text") <> "U" 					
				cMarca := oXmlM110B:_TotvsMessage:_MessageInformation:_Product:_Name:Text
			Endif
			
			If Type("oXmlM110B:_TOTVSMessage:_BusinessMessage:_BusinessContent:_InternalId:Text") <> "U"
				cValExt := oXmlM110B:_TOTVSMessage:_BusinessMessage:_BusinessContent:_InternalId:Text
			Endif
			
			If Type("oXmlM110B:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Type:Text") <> "U"
				cTipoRast	:= AllTrim(oXmlM110B:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Type:Text)
			Endif
			
			If cTipoRast == "000" //Solicitação de armazem
				cValInt:= CFGA070Int(cMarca,"SCP","CP_NUM",cValExt)
				
				If !Empty(cValInt)
					cNumero	:= AllTrim(Separa(cValInt,"|")[3])
					cFilRast	:= AllTrim(Separa(cValInt,"|")[2])
					
					aSolCoAr	:= COMDadosSolic(cNumero,cFilRast,"SA")
					aBaixas	:= COMDadosSolic(cNumero,cFilRast,"SA","BX")
					aSolCom	:= COMDadosSolic(cNumero,cFilRast,"SC","SC")
					aCotacao	:= COMDadosCotac(aSolCom,cFilRast)
					aPedComp	:= COMDadosPedCo(aSolCom,cFilRast)
					aNotaEnt	:= COMDadosNotaE(aPedComp,cFilRast)
					
					If Len(aBaixas) > 0 .Or. Len(aSolCom) > 0 .Or. Len(aCotacao) > 0 .Or. Len(aPedComp) > 0 .Or. Len(aNotaEnt) > 0
						lRast := .T.
					Endif
				Endif
			Elseif cTipoRast == "001" //Solicitação de compras
				cValInt:= CFGA070Int(cMarca,"SC1","C1_NUM",cValExt)
				
				If !Empty(cValInt)
					cNumero	:= AllTrim(Separa(cValInt,"|")[3])
					cFilRast	:= AllTrim(Separa(cValInt,"|")[2])
					
					aSolCoAr	:= COMDadosSolic(cNumero,cFilRast,"SC")
					aCotacao	:= COMDadosCotac(cNumero,cFilRast)
					aPedComp	:= COMDadosPedCo(cNumero,cFilRast)
					aNotaEnt	:= COMDadosNotaE(aPedComp,cFilRast)
					
					If Len(aCotacao) > 0 .Or. Len(aPedComp) > 0 .Or. Len(aNotaEnt) > 0
						lRast := .T.
					Endif
				Endif
			Endif
			
			If Len(aSolCoAr) > 0
				cXMLRet := '<ReturnTraceability>'				
				For nI := 1 To Len(aSolCoAr)
					aItens		:= aSolCoAr[nI,6]
					aRatCC		:= aSolCoAr[nI,7]
					aRatPrj	:= aSolCoAr[nI,8]
					
					cXMLRet += 	'<InternalId>' + AllTrim(cEmpAnt) + '|' + AllTrim(cFilRast) + '|' + AllTrim(aSolCoAr[nI,1]) + '</InternalId>'
	  				cXMLRet += 	'<CompanyInternalId>' + AllTrim(cEmpAnt) + '|' + AllTrim(cFilRast) + '</CompanyInternalId>'
	  				cXMLRet += 	'<CompanyId>' + AllTrim(cEmpAnt) + '</CompanyId>'
	  				cXMLRet += 	'<BranchId>' + AllTrim(cFilRast) + '</BranchId>'
	  				cXMLRet += 	'<Number>' + AllTrim(aSolCoAr[nI,1]) + '</Number>'
	  				cXMLRet += 	'<Status>' + AllTrim(aSolCoAr[nI,5]) + '</Status>'
	  				cXMLRet += 	'<RegisterDate>' + AllTrim(Transform(aSolCoAr[nI,2],"@R 9999-99-99")) + '</RegisterDate>'
	  				cXMLRet += 	'<Requester>' + AllTrim(aSolCoAr[nI,3]) + '</Requester>'
	  				cXMLRet += 	'<Value>' + AllTrim(cValToChar(aSolCoAr[nI,4])) + '</Value>'
	  				cXMLRet += 	'<Type>' + AllTrim(cTipoRast) + '</Type>'
	  				cXMLRet += INTXMLITENS(aItens,aRatCC,aRatPrj,cFilRast)
	  			Next nI
		  		
		  		If lRast		
	  				cXMLRet += 	'<ListOfTraceability>'
	  				If Len(aSolCom) > 0
						For nI := 1 To Len(aSolCom)
		    				aItens		:= aSolCom[nI,6]
		    				aRatCC		:= aSolCom[nI,7]
		    				aRatPrj	:= aSolCom[nI,8]
		    				
		    				cXMLRet += 		'<Request>'
			      			cXMLRet += 			'<InternalId>' + AllTrim(cEmpAnt) + '|' + AllTrim(cFilRast) + '|' + AllTrim(aSolCom[nI,1]) + '</InternalId>'
			      			cXMLRet += 			'<CompanyInternalId>' + AllTrim(cEmpAnt) + '|' + AllTrim(cFilRast) + '</CompanyInternalId>'
			      			cXMLRet += 			'<CompanyId>' + AllTrim(cEmpAnt) + '</CompanyId>'
			      			cXMLRet += 			'<BranchId>' + AllTrim(cFilRast) + '</BranchId>'
			      			cXMLRet += 			'<Number>' + AllTrim(aSolCom[nI,1]) + '</Number>'
			      			cXMLRet += 			'<Status>' + AllTrim(aSolCom[nI,5]) + '</Status>'
			      			cXMLRet += 			'<RegisterDate>' + AllTrim(Transform(aSolCom[nI,2],"@R 9999-99-99")) + '</RegisterDate>'
			      			cXMLRet += 			'<Requester>' + AllTrim(aSolCom[nI,3]) + '</Requester>'
			      			cXMLRet += 			'<Value>' + AllTrim(cValToChar(aSolCom[nI,4])) + '</Value>'
							cXMLRet += INTXMLITENS(aItens,aRatCC,aRatPrj,cFilRast)      			
							cXMLRet += 			'<ListOfParentInternalId>'
			        		cXMLRet += 				'<ParentInternalId>'
			          		cXMLRet += 					'<InternalId>' + AllTrim(cEmpAnt) + '|' + AllTrim(cFilRast) + '|' + AllTrim(aSolCom[nI,9]) + '</InternalId>'
			          		cXMLRet += 					'<TypeCode>000</TypeCode>'
			        		cXMLRet += 				'</ParentInternalId>'
			      			cXMLRet += 			'</ListOfParentInternalId>'
			    			cXMLRet += 		'</Request>'
			    		Next nI
		    		Else
		    			cXMLRet += 		'<Request/>'
	    			Endif
		    		
		    		If Len(aBaixas) > 0
		    			For nI := 1 to Len(aBaixas)
		    				aItens		:= aBaixas[nI,6]
		    				aRatCC		:= aBaixas[nI,7]
		    				aRatPrj	:= aBaixas[nI,8]
							
							cXMLRet += 		'<StockTurnOver>'	    			
			      			cXMLRet += 			'<InternalId>' + AllTrim(cEmpAnt) + '|' + AllTrim(cFilRast) + '|' + AllTrim(aBaixas[nI,1]) + '</InternalId>'
			      			cXMLRet += 			'<CompanyInternalId>' + AllTrim(cEmpAnt) + '|' + AllTrim(cFilRast) + '</CompanyInternalId>'
			      			cXMLRet += 			'<CompanyId>' + AllTrim(cEmpAnt) + '</CompanyId>'
			      			cXMLRet += 			'<BranchId>' + AllTrim(cFilRast) + '</BranchId>'
			      			cXMLRet += 			'<Number>' + AllTrim(aBaixas[nI,1]) + '</Number>'
			      			cXMLRet += 			'<Status>' + AllTrim(aBaixas[nI,5]) + '</Status>'
			      			cXMLRet += 			'<RegisterDate>' + AllTrim(Transform(aBaixas[nI,2],"@R 9999-99-99")) + '</RegisterDate>'
			      			cXMLRet += 			'<Value>' + AllTrim(cValToChar(aBaixas[nI,4])) + '</Value>'
			      			cXMLRet += INTXMLITENS(aItens,aRatCC,aRatPrj,cFilRast)
			      			cXMLRet += 			'<ListOfParentInternalId>'
			        		cXMLRet += 				'<ParentInternalId>'
			          		cXMLRet += 					'<InternalId>' + AllTrim(cEmpAnt) + '|' + AllTrim(cFilRast) + '|' + AllTrim(aBaixas[nI,9]) + '</InternalId>'
			          		cXMLRet += 					'<TypeCode>000</TypeCode>'
			        		cXMLRet += 				'</ParentInternalId>'
			      			cXMLRet += 			'</ListOfParentInternalId>'
			      			cXMLRet += 		'</StockTurnOver>'
			      		Next nI
		    		Else
		    			cXMLRet += 		'<StockTurnOver/>'
		    		Endif
		    		
		    		If Len(aCotacao) > 0
		    			For nI := 1 To Len(aCotacao)
		    				aItens 	:= aCotacao[nI,7]
		    				aRatCC		:= {}
		    				aRatPrj	:= {}
		    				
		    				cXMLRet += 		'<Quotation>'
			      			cXMLRet += 			'<InternalId>' + AllTrim(cEmpAnt) + '|' + AllTrim(cFilRast) + '|' + AllTrim(aCotacao[nI,1]) + '</InternalId>'
			      			cXMLRet += 			'<CompanyInternalId>' + AllTrim(cEmpAnt) + '|' + AllTrim(cFilRast) + '</CompanyInternalId>'
			      			cXMLRet += 			'<CompanyId>' + AllTrim(cEmpAnt) + '</CompanyId>'
			      			cXMLRet += 			'<BranchId>' + AllTrim(cFilRast) + '</BranchId>'
			      			cXMLRet += 			'<Number>' + AllTrim(aCotacao[nI,1]) + '</Number>'
			      			cXMLRet += 			'<Status>' + AllTrim(aCotacao[nI,6]) + '</Status>'
			      			cXMLRet += 			'<RegisterDate>' + AllTrim(Transform(aCotacao[nI,5],"@R 9999-99-99")) + '</RegisterDate>'
			      			cXMLRet += 			'<ProposalsQuantity>' + AllTrim(cValToChar(aCotacao[nI,2])) + '</ProposalsQuantity>'
			      			cXMLRet += 			'<AverageUnitPrice>' + AllTrim(cValToChar(aCotacao[nI,3])) + '</AverageUnitPrice>'
			      			cXMLRet += 			'<AverageTotalPrice>' + AllTrim(cValToChar(aCotacao[nI,4])) + '</AverageTotalPrice>'
			      			cXMLRet += INTXMLITENS(aItens,aRatCC,aRatPrj,cFilRast)
			      			cXMLRet += 			'<ListOfParentInternalId>'
			        		cXMLRet += 				'<ParentInternalId>'
			          		cXMLRet += 					'<InternalId>' + AllTrim(cEmpAnt) + '|' + AllTrim(cFilRast) + '|' + AllTrim(aCotacao[nI,8]) + '</InternalId>'
			          		cXMLRet += 					'<TypeCode>001</TypeCode>'
			        		cXMLRet += 				'</ParentInternalId>'
			      			cXMLRet += 			'</ListOfParentInternalId>'
			      			cXMLRet += 		'</Quotation>'
			      		Next nI
		    		Else
		    			cXMLRet += 		'<Quotation/>'
		    		Endif
		    	
		    		If Len(aPedComp) > 0
		    			For nI := 1 to Len(aPedComp)
		    				aItens		:= aPedComp[nI,7]
		    				aRatCC		:= aPedComp[nI,8]
		    				aRatPrj	:= aPedComp[nI,9]
		    				
		    				cXMLRet += 		'<Order>'
			      			cXMLRet += 			'<InternalId>' + AllTrim(cEmpAnt) + '|' + AllTrim(cFilRast) + '|' + AllTrim(aPedComp[nI,1]) + '</InternalId>'
			      			cXMLRet += 			'<CompanyInternalId>' + AllTrim(cEmpAnt) + '|' + AllTrim(cFilRast) + '</CompanyInternalId>'
							cXMLRet += 			'<CompanyId>' + AllTrim(cEmpAnt) + '</CompanyId>'
			      			cXMLRet += 			'<BranchId>' + AllTrim(cFilRast) + '</BranchId>'
			      			cXMLRet += 			'<Number>' + AllTrim(aPedComp[nI,1]) + '</Number>'
			      			cXMLRet += 			'<Status>' + AllTrim(aPedComp[nI,6]) + '</Status>'
			      			cXMLRet += 			'<RegisterDate>' + AllTrim(Transform(aPedComp[nI,2],"@R 9999-99-99")) + '</RegisterDate>'
			      			cXMLRet += 			'<DeliveryDate>' + AllTrim(Transform(aPedComp[nI,3],"@R 9999-99-99")) + '</DeliveryDate>'
			      			cXMLRet += 			'<VendorInternalId>' + AllTrim(cEmpAnt) + '|' + AllTrim(cFilRast) + '|' + AllTrim(aPedComp[nI,4]) + '</VendorInternalId>'
			      			cXMLRet += 			'<Value>' + AllTrim(cValToChar(aPedComp[nI,5])) + '</Value>'
			      			cXMLRet += INTXMLITENS(aItens,aRatCC,aRatPrj,cFilRast)
			      			cXMLRet += 			'<ListOfParentInternalId>'
			        		cXMLRet += 				'<ParentInternalId>'
			          		cXMLRet += 					'<InternalId>' + AllTrim(cEmpAnt) + '|' + AllTrim(cFilRast) + '|' + AllTrim(aPedComp[nI,10]) + '</InternalId>'
			          		cXMLRet += 					'<TypeCode>001</TypeCode>'
			        		cXMLRet += 				'</ParentInternalId>'
			      			cXMLRet += 			'</ListOfParentInternalId>'
			      			cXMLRet += 		'</Order>'
			      		Next nI
		    		Else
		    			cXMLRet += 		'<Order/>'
		    		Endif
		    		
		    		If Len(aNotaEnt) > 0
		    			For nI := 1 To Len(aNotaEnt)
		    				aItens		:= aNotaEnt[nI,8]
		    				aRatCC		:= aNotaEnt[nI,9]
		    				aRatPrj	:= aNotaEnt[nI,10]
		    				
		    				cXMLRet += 		'<Invoice>'
			      			cXMLRet += 			'<InternalId>' + AllTrim(cEmpAnt) + '|' + AllTrim(cFilRast) + '|' + AllTrim(aNotaEnt[nI,1]) + '|' + AllTrim(aNotaEnt[nI,2]) + '|' + AllTrim(aNotaEnt[nI,4]) + '</InternalId>'
			      			cXMLRet += 			'<CompanyInternalId>' + AllTrim(cEmpAnt) + '|' + AllTrim(cFilRast) + '</CompanyInternalId>'
			      			cXMLRet += 			'<CompanyId>' + AllTrim(cEmpAnt) + '</CompanyId>'
			      			cXMLRet += 			'<BranchId>' + AllTrim(cFilRast) + '</BranchId>'
			      			cXMLRet += 			'<Number>' + AllTrim(aNotaEnt[nI,1]) + '</Number>'
			      			cXMLRet += 			'<Serie>' + AllTrim(aNotaEnt[nI,2]) + '</Serie>'
			      			cXMLRet += 			'<Status>' + AllTrim(aNotaEnt[nI,7]) + '</Status>'
			      			cXMLRet += 			'<IssueDate>' + AllTrim(Transform(aNotaEnt[nI,3],"@R 9999-99-99")) + '</IssueDate>'
			      			cXMLRet += 			'<VendorInternalId>' + AllTrim(cEmpAnt) + '|' + AllTrim(cFilRast) + '|' + AllTrim(aNotaEnt[nI,4]) + '</VendorInternalId>'
			      			cXMLRet += 			'<Value>' + AllTrim(cValToChar(aNotaEnt[nI,6])) + '</Value>'
			      			cXMLRet += 			'<TypeOfDocument>' + AllTrim(aNotaEnt[nI,5]) + '</TypeOfDocument>'
			      			cXMLRet += INTXMLITENS(aItens,aRatCC,aRatPrj,cFilRast)
			      			cXMLRet += 			'<ListOfParentInternalId>'
			        		cXMLRet += 				'<ParentInternalId>'
			          		cXMLRet += 					'<InternalId>' + AllTrim(cEmpAnt) + '|' + AllTrim(cFilRast) + '|' + AllTrim(aNotaEnt[nI,11]) + '</InternalId>'
			          		cXMLRet += 					'<TypeCode>004</TypeCode>'
			        		cXMLRet += 				'</ParentInternalId>'
			      			cXMLRet += 			'</ListOfParentInternalId>'
			      			cXMLRet += 		'</Invoice>'
			      		Next nI
		    		Else
		    			cXMLRet += 		'<Invoice/>'
		    		Endif
		  			cXMLRet += 	'</ListOfTraceability>'
		  		Endif
				cXMLRet += '</ReturnTraceability>'
			Else
				cXMLRet := EncodeUTF8(STR0046) //"Nenhuma informação a ser visualizada!."
			Endif
		Endif
	Endif
Endif

RestArea(aArea)
RestArea(aAreaSCP)
RestArea(aAreaSC1)

Return {lRet,cXMLRet}

/*
{Protheus.doc} COMDadosSolic(cNumero,cFilRast,cOpc,cOpcRast)
	Dados da solicitação de armazem (ou baixa) ou compra                                          
		
	@param	cNumero		Numero da solicitação                  
	@param cFilRast   	Filial para rastrear                                
	@param	cOpc          "SA" - Solicitação de armazem, "SC" - Solicitação de compra
	@param	cOpcRast      "" - Busca informações de solicitação de armazem, "BX" - busca informações da baixa
	
	@retorno aRet			Array contendo o resultado do rastreio.
				aRet[01]	(caracter) Numero SA ou baixa/numero SC
				aRet[02]	(date)     Data de emissão                                     
				aRet[03]	(caracter) Numero do cliente/fornecedor
				aRet[04]	(float)    Valor total da solicitação ou baixa  
				aRet[05]	(caracter) Situação da solicitação ou baixa 
				aRet[06]	(array)    Array contendo os itens da solicitação ou baixa
				aRet[07]	(array)    Array contendo o rateio por centro de custo
				aRet[08]	(array)    Array contendo o rateio por projeto
				aRet[09]	(caracter) Numero da solicitação da qual se originou
				aRet[10]	(caracter) Informação da qual se originou a solicitação ou baixa
	
	@author	Rodrigo Machado Pontes
	@version	P11
	@since	19/03/2013
*/

Static Function COMDadosSolic(cNumero,cFilRast,cOpc,cOpcRast)

Local aRet			:= {}
Local aItens		:= {}
Local aRatCC		:= {}
Local aRatPrj		:= {}
Local aSolComp	:= {}
Local aBusRet		:= {}
//SA
Local aAreaSCP	:= {}
Local aAreaSGS	:= {}
Local aAreaAFH	:= {}
//SC
Local aAreaSC1	:= {}
Local aAreaSCX	:= {}
Local aAreaAFG	:= {}
Local cQry			:= ""
Local cSituacao	:= ""
Local nI			:= 0

Default cOpcRast	:= ""

If cOpc == "SA" //Solicitação de armazem
	aAreaSCP	:= SCP->(GetArea())
	aAreaSGS	:= SGS->(GetArea())
	aAreaAFH	:= AFH->(GetArea())

	//Cabeçalho
	cQry := " SELECT CP_EMISSAO,"
	cQry += "        Round(Sum(CP_VUNIT), 2) AS CP_VUNIT,"
	cQry += "        CP_SOLICIT,"
	cQry += "        CP_PREREQU,"
	cQry += "        CP_STATSA"
	cQry += " FROM " + RetSqlName("SCP") + " CP"
	cQry += " WHERE  CP.D_E_L_E_T_ = ''"
	cQry += "        AND CP.CP_NUM = '" + cNumero + "'"
	If CFGTabExclus("SCP")
		cQry += " AND CP.CP_FILIAL = '" + cFilRast + "'"
	Endif
	If cOpcRast == "BX"
		cQry += " AND CP.CP_PREREQU <> ''"
	Endif
	cQry += " GROUP  BY CP.CP_EMISSAO,"
	cQry += "           CP.CP_SOLICIT,"
	cQry += "           CP.CP_PREREQU,"
	cQry += "           CP.CP_STATSA"
	
	cQry := ChangeQuery(cQry)
		
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"CAB",.T.,.T.)
	
	DbSelectArea("CAB")
	CAB->(DbGotop())
	While CAB->(!EOF())
		If Empty(cOpcRast)
			If !Empty(CAB->CP_PREREQU) .And. CAB->CP_STATSA <> 'B'
				cSituacao := STR0001 //"Pré-requisição gerada"
			Elseif Empty(CAB->CP_PREREQU) .And. CAB->CP_STATSA <> 'B'
				cSituacao := STR0002 //"Gerar pré-requisição"
			Elseif CAB->CP_STATSA == 'B'
				cSituacao := STR0003 //"SA bloqueada"
			Endif
		Else
			cSituacao := MP110BSitRast("BX",cNumero,cFilRast)
		Endif	
				
		//Itens da solicitação
		cQry := " SELECT CP_ITEM,"
		cQry += "        CP_PRODUTO,"
		cQry += "        CP_UM,"
		cQry += "        Round(CP_QUANT, 2) AS CP_QUANT,"
		cQry += "        Round(CP_VUNIT, 2) AS CP_VUNIT,"
		cQry += "        Round (Round(CP_QUANT, 2) * Round(CP_VUNIT, 2), 2) AS TOTAL,"
		cQry += "        CP_LOCAL"
		cQry += " FROM " + RetSqlName("SCP") + " CP"
		cQry += " WHERE  CP.D_E_L_E_T_ = ''"
		cQry += " AND CP.CP_NUM = '" + cNumero + "'"
		If CFGTabExclus("SCP")
			cQry += " AND CP.CP_FILIAL = '" + cFilRast + "'"
		Endif
		
		cQry := ChangeQuery(cQry)
		
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"ITENS",.T.,.T.)
				
		DbSelectArea("ITENS")
		ITENS->(DbGotop())
		While ITENS->(!EOF())
			aAdd(aItens,{ITENS->CP_ITEM,ITENS->CP_PRODUTO,ITENS->CP_UM,ITENS->CP_QUANT,ITENS->CP_VUNIT,ITENS->TOTAL,ITENS->CP_LOCAL})
			ITENS->(DbSkip())
		Enddo
		
		ITENS->(DbCloseArea())
		
		//Rateio por centro de custo
		cQry := " SELECT GS_ITEMSOL,"
		cQry += "        GS_CC,"
		cQry += "        Sum(GS_PERC) AS PERC"
		cQry += " FROM " + RetSqlName("SGS") + " SGS"
		cQry += " WHERE  SGS.D_E_L_E_T_ = ''"
		cQry += "        AND SGS.GS_SOLICIT = '" + cNumero + "'"
		If CFGTabExclus("SGS")
			cQry += "    AND SGS.GS_FILIAL = '" + cFilRast + "'"
		Endif
		cQry += " GROUP  BY SGS.GS_ITEMSOL,"
		cQry += "           SGS.GS_CC"
		
		cQry := ChangeQuery(cQry)
		
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"RATCC",.T.,.T.)
		
		DbSelectArea("RATCC")
		RATCC->(DbGotop())
		While RATCC->(!EOF())
			aAdd(aRatCC,{RATCC->GS_CC,RATCC->PERC,RATCC->GS_ITEMSOL})
			RATCC->(DbSkip())
		Enddo
		
		RATCC->(DbCloseArea())
		
		//Rateio Projeto
		cQry := " SELECT AFH_COD,"
		cQry += "        AFH_PROJET,"
		cQry += "        AFH_TAREFA,"
		cQry += "        AFH_QUANT,"
		cQry += "        AFH_REVISA"
		cQry += " FROM " + RetSqlName("AFH") + " AFH"
		cQry += " WHERE  AFH.D_E_L_E_T_ = ''"
		cQry += "        AND AFH.AFH_NUMSA = '" + cNumero + "'"
		If CFGTabExclus("AFH")
			cQry += "    AND AFH.AFH_FILIAL = '" + cFilRast + "'"
		Endif
		cQry += " GROUP BY AFH_COD,"
		cQry += "          AFH_PROJET,"
		cQry += "          AFH_TAREFA,"
		cQry += "          AFH_QUANT,"
		cQry += "          AFH_REVISA"
		
		cQry := ChangeQuery(cQry)
		
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"RATPRJ",.T.,.T.)
		
		DbSelectArea("RATPRJ")
		RATPRJ->(DbGotop())
		While RATPRJ->(!EOF())
			aAdd(aRatPrj,{RATPRJ->AFH_PROJET,RATPRJ->AFH_TAREFA,RATPRJ->AFH_QUANT,RATPRJ->AFH_COD,RATPRJ->AFH_REVISA})
			RATPRJ->(DbSkip())
		Enddo
		
		RATPRJ->(DbCloseArea())
		
		If Empty(cOpcRast)
			If Len(aItens) > 0
				aAdd(aRet,{cNumero,CAB->CP_EMISSAO,CAB->CP_SOLICIT,CAB->CP_VUNIT,cSituacao,aItens,aRatCC,aRatPrj})
			Endif
		Else
			If Len(aItens) > 0
				aAdd(aRet,{cNumero,CAB->CP_EMISSAO,CAB->CP_SOLICIT,CAB->CP_VUNIT,cSituacao,aItens,aRatCC,aRatPrj,cNumero})
			Endif
		Endif
				
		aItens		:= {}
		aRatCC		:= {}
		aRatPrj	:= {}
	
		CAB->(DbSkip())
	Enddo
		
	CAB->(DbCloseArea())
	
	RestArea(aAreaSCP)
	RestArea(aAreaSGS)
	RestArea(aAreaAFH)	

Elseif cOpc == "SC" //Solicitação de compras
	aAreaSC1	:= SC1->(GetArea())
	aAreaSCX	:= SCX->(GetArea())
	aAreaAFG	:= AFG->(GetArea())
	
	aSolComp := COMSolComp(cNumero,cFilRast,cOpcRast)
	
	For nI := 1 to Len(aSolComp)	
	
		//Cabeçalho
		cQry := " SELECT C1_EMISSAO,"
		cQry += "        C1_FORNECE,"
		cQry += "        Round(Sum(C1_VUNIT), 2) AS C1_VUNIT"
		cQry += " FROM " + RetSqlName("SC1") + " C1"
		cQry += " WHERE  C1.D_E_L_E_T_ = ''"
		cQry += "        AND C1.C1_NUM = '" + aSolComp[nI] + "'"
		If CFGTabExclus("SC1")
			cQry += "    AND C1.C1_FILIAL = '" + cFilRast + "'"
		Endif
		cQry += " GROUP  BY C1_EMISSAO,"
		cQry += "           C1_FORNECE"
		
		cQry := ChangeQuery(cQry)
		
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"CAB",.T.,.T.)
		
		DbSelectArea("CAB")
		CAB->(DbGotop())
		While CAB->(!EOF())
			cSituacao := MP110BSitRast("SC",aSolComp[nI],cFilRast)
			
			//Itens da solicitação
			cQry := " SELECT C1_ITEM,"
			cQry += "        C1_PRODUTO,"
			cQry += "        C1_UM,"
			cQry += "        Round(C1_QUANT, 2) as C1_QUANT,"
			cQry += "        Round(C1_VUNIT, 2) as C1_VUNIT,"
			cQry += "        Round(Round(C1_QUANT, 2) * Round(C1_VUNIT, 2), 2) as TOTAL,"
			cQry += "        C1_LOCAL"
			cQry += " FROM " + RetSqlName("SC1") + " C1"
			cQry += " WHERE  C1.D_E_L_E_T_ = ''"
			cQry += "        AND C1.C1_NUM = '" + aSolComp[nI] + "'"
			If CFGTabExclus("SC1")
				cQry += "    AND C1.C1_FILIAL = '" + cFilRast + "'"
			Endif 
			
			cQry := ChangeQuery(cQry)
		
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"ITENS",.T.,.T.)
			
			DbSelectArea("ITENS")
			ITENS->(DbGotop())
			While ITENS->(!EOF())
				aAdd(aItens,{ITENS->C1_ITEM,ITENS->C1_PRODUTO,ITENS->C1_UM,ITENS->C1_QUANT,ITENS->C1_VUNIT,ITENS->TOTAL,ITENS->C1_LOCAL})
				ITENS->(DbSkip())
			Enddo
			
			ITENS->(DbCloseArea())
	
			//Rateio por centro de custo
			cQry := " SELECT CX_ITEMSOL,"
			cQry += "        CX_CC,"
			cQry += "        Sum(CX_PERC) AS PERC"
			cQry += " FROM " + RetSqlName("SCX") + " SCX"
			cQry += " WHERE  SCX.D_E_L_E_T_ = ''"
			cQry += "        AND SCX.CX_SOLICIT = '" + aSolComp[nI] + "'"
			If CFGTabExclus("SCX")
				cQry += "    AND SCX.CX_FILIAL = '" + cFilRast + "'"
			Endif
			cQry += " GROUP  BY SCX.CX_ITEMSOL,"
			cQry += "           SCX.CX_CC"
			
			cQry := ChangeQuery(cQry)
		
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"RATCC",.T.,.T.)
			
			DbSelectArea("RATCC")
			RATCC->(DbGotop())
			While RATCC->(!EOF())
				aAdd(aRatCC,{RATCC->CX_CC,RATCC->PERC,RATCC->CX_ITEMSOL})
				RATCC->(DbSkip())
			Enddo
			
			RATCC->(DbCloseArea())
			
			//Rateio Projeto
			cQry := " SELECT AFG_COD,"
			cQry += "        AFG_PROJET,"
			cQry += "        AFG_TAREFA,"
			cQry += "        AFG_QUANT,"
			cQry += "        AFG_REVISA"
			cQry += " FROM " + RetSqlName("AFG") + " AFG"
			cQry += " WHERE  AFG.D_E_L_E_T_ = ''"
			cQry += "        AND AFG.AFG_NUMSC = '" + aSolComp[nI] + "'"
			If CFGTabExclus("AFG")
				cQry += "    AND AFG.AFG_FILIAL = '" + cFilRast + "'"
			Endif
			cQry += " GROUP BY AFG_COD,"
			cQry += "          AFG_PROJET,"
			cQry += "          AFG_TAREFA,"
			cQry += "          AFG_QUANT,"
			cQry += "          AFG_REVISA"
			
			cQry := ChangeQuery(cQry)
		
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"RATPRJ",.T.,.T.)
			
			DbSelectArea("RATPRJ")
			RATPRJ->(DbGotop())
			While RATPRJ->(!EOF())
				aAdd(aRatPrj,{RATPRJ->AFG_PROJET,RATPRJ->AFG_TAREFA,RATPRJ->AFG_QUANT,RATPRJ->AFG_COD,RATPRJ->AFG_REVISA})
				RATPRJ->(DbSkip())
			Enddo
			
			RATPRJ->(DbCloseArea())
			
			//Caso não encontre informações do centro de custo e projeto, buscara a informação da S.A
			If Len(aRatCC) == 0 .Or. Len(aRatPrj) == 0
				aBusRet := COMBusInfSA(aSolComp[nI],cFilRast)
				If Len(aBusRet) > 0
					aRatCC		:= aBusRet[1]
					aRatPrj	:= aBusRet[2]
				Endif
			Endif
			
			If Empty(cOpcRast)
				If Len(aItens) > 0
					aAdd(aRet,{aSolComp[nI],CAB->C1_EMISSAO,CAB->C1_FORNECE,CAB->C1_VUNIT,cSituacao,aItens,aRatCC,aRatPrj})
				Endif
			Else
				If Len(aItens) > 0
					aAdd(aRet,{aSolComp[nI],CAB->C1_EMISSAO,CAB->C1_FORNECE,CAB->C1_VUNIT,cSituacao,aItens,aRatCC,aRatPrj,cNumero})
				Endif
			Endif				
					
			aItens		:= {}
			aRatCC		:= {}
			aRatPrj	:= {}
			
			CAB->(DbSkip())
		Enddo
		
		CAB->(DbCloseArea())
	Next nI
	
	RestArea(aAreaSC1)
	RestArea(aAreaSCX)
	RestArea(aAreaAFG)
	
Endif

Return aRet

/*
{Protheus.doc} COMBusInfSA(cSolicit,cFilRast,aRatCC,aRatPrj)
	Busca rateio de projeto e centro de custo
	na solicitação de armazem caso não encontre as 
	informações na solicitação de compra.                                          
		
	@param	cSolicit		Numero da solicitação                  
	@param cFilRast   	Filial para rastrear                                
	@param	aRatCC			Array de rateio de centro de custo
	@param	aRatPrj		Array de projeto
	
	@author	Rodrigo Machado Pontes
	@version	P11
	@since	08/05/2015
*/

Static Function COMBusInfSA(cSolicit,cFilRast)

Local cQry			:= ""
Local aRatCCSA	:= {}
Local aRatPrjSA	:= {}
Local aRet			:= {}
Local nTamC1ITEM	:= TamSx3("C1_ITEM")[1]

cQry	:= " SELECT CP_NUM"
cQry	+= " FROM " + RetSqlName("SCP")
cQry	+= " WHERE CP_NUMSC = '" + cSolicit + "'"
cQry	+= " AND D_E_L_E_T_ = ''"
cQry	+= " AND CP_PREREQU = 'S'"
cQry	+= " GROUP BY CP_NUM"

cQry := ChangeQuery(cQry)
		
dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"INFSA",.T.,.T.)
			
DbSelectArea("INFSA")
INFSA->(DbGotop())
If INFSA->(!EOF())
	
	//Rateio por centro de custo
	cQry := " SELECT GS_ITEMSOL,"
	cQry += "        GS_CC,"
	cQry += "        Sum(GS_PERC) AS PERC"
	cQry += " FROM " + RetSqlName("SGS") + " SGS"
	cQry += " WHERE  SGS.D_E_L_E_T_ = ''"
	cQry += "        AND SGS.GS_SOLICIT = '" + INFSA->CP_NUM + "'"
	If CFGTabExclus("SGS")
		cQry += "    AND SGS.GS_FILIAL = '" + cFilRast + "'"
	Endif
	cQry += " GROUP  BY SGS.GS_ITEMSOL,"
	cQry += "           SGS.GS_CC"
	
	cQry := ChangeQuery(cQry)
	
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"RATCCSA",.T.,.T.)
	
	DbSelectArea("RATCCSA")
	RATCCSA->(DbGotop())
	While RATCCSA->(!EOF())
		aAdd(aRatCCSA,{RATCCSA->GS_CC,RATCCSA->PERC,StrZero(Val(RATCCSA->GS_ITEMSOL),nTamC1ITEM)})
		RATCCSA->(DbSkip())
	Enddo
	
	RATCCSA->(DbCloseArea())
	
	//Rateio Projeto
	cQry := " SELECT AFH_COD,"
	cQry += "        AFH_PROJET,"
	cQry += "        AFH_TAREFA,"
	cQry += "        AFH_QUANT,"
	cQry += "        AFH_REVISA"
	cQry += " FROM " + RetSqlName("AFH") + " AFH"
	cQry += " WHERE  AFH.D_E_L_E_T_ = ''"
	cQry += "        AND AFH.AFH_NUMSA = '" + INFSA->CP_NUM + "'"
	If CFGTabExclus("AFH")
		cQry += "    AND AFH.AFH_FILIAL = '" + cFilRast + "'"
	Endif
	cQry += " GROUP BY AFH_COD,"
	cQry += "          AFH_PROJET,"
	cQry += "          AFH_TAREFA,"
	cQry += "          AFH_QUANT,"
	cQry += "          AFH_REVISA"
	
	cQry := ChangeQuery(cQry)
	
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"RATPRJSA",.T.,.T.)
	
	DbSelectArea("RATPRJSA")
	RATPRJSA->(DbGotop())
	While RATPRJSA->(!EOF())
		aAdd(aRatPrjSA,{RATPRJSA->AFH_PROJET,RATPRJSA->AFH_TAREFA,RATPRJSA->AFH_QUANT,RATPRJSA->AFH_COD,RATPRJSA->AFH_REVISA})
		RATPRJSA->(DbSkip())
	Enddo
	
	RATPRJSA->(DbCloseArea())
Endif

INFSA->(DbCloseArea())
aAdd(aRet,aRatCCSA)
aAdd(aRet,aRatPrjSA)

Return aRet

/*
{Protheus.doc} COMSolComp(cNumero,cFilRast,cOpcRast)
	Dados da solicitação de armazem (ou baixa) ou compra                                          
		
	@param	cNumero		Numero da solicitação                  
	@param cFilRast   	Filial para rastrear                                
	@param	cOpcRast      "SC" - solicitações geradas via SA, "" - SC
	
	@retorno aRet			Array contendo o resultado do rastreio.
				aRet[1]	(caracter) Numero das solicitações
				
	@author	Rodrigo Machado Pontes
	@version	P11
	@since	21/03/2014
*/

Static Function COMSolComp(cNumero,cFilRast,cOpcRast)

Local aRet	:= {}

If !Empty(cOpcRast)
	cQry := " SELECT CP_NUMSC"
	cQry += " FROM " + RetSqlName("SCP") + " CP"
	cQry += " WHERE CP.D_E_L_E_T_ = ''"
	cQry += " AND CP.CP_NUM = '" + cNumero + "'"
	If CFGTabExclus("SCP")
		cQry += "    AND CP.CP_FILIAL = '" + cFilRast + "'"
	Endif
	cQry += " GROUP BY CP_NUMSC"
	
	cQry := ChangeQuery(cQry)
		
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"SC",.T.,.T.) 
	
	DbSelectArea("SC")
	SC->(DbGotop())
	While SC->(!EOF())
		aAdd(aRet,SC->CP_NUMSC)
		SC->(DbSkip())
	Enddo
	
	SC->(DbCloseArea())
Else
	aAdd(aRet,cNumero)
Endif

Return aRet

/*
{Protheus.doc} COMDadosCotac(xNumero,cFilRast)
	Dados da solicitação de armazem (ou baixa) ou compra                                          
		
	@param	xNumero		Numero(s) da(s) solicitação(ões)                  
	@param cFilRast   	Filial para rastrear                                
	
	@retorno aRet			Array contendo o resultado do rastreio.
				aRet[01]	(caracter) Numero da cotação
				aRet[02]	(float)    Quantidade de propostas                             
				aRet[03]	(float)    Preço medio da unidade      
				aRet[04]	(float)    Preço medio do total  
				aRet[05]	(date)     Data de emissão 
				aRet[06]	(caracter) Situação da cotação
				aRet[07]	(array)    Array contendo os itens da cotação
				aRet[08]	(caracter) Numero da SC
				aRet[09]	(caracter) SC
	
	@author	Rodrigo Machado Pontes
	@version	P11
	@since	19/03/2013
*/

Static Function COMDadosCotac(xNumero,cFilRast)

Local cQry			:= ""
Local cSituacao	:= ""
Local cNumCot		:= ""
Local aRet			:= {}
Local aItens		:= {}
Local aSolComp	:= {}
Local dDtEmis		:= CtoD("//")
Local nI			:= 0
Local nPropostas	:= 0
Local nPrcMedio	:= 0
Local nMedTotal	:= 0
Local aAreaSC8	:= {}

If ValType(xNumero) == "C"
	aAdd(aSolComp,xNumero)
Elseif ValType(xNumero) == "A"
	For nI := 1 to Len(xNumero)
		aAdd(aSolComp,xNumero[nI,1])
	Next nI
Endif

aAreaSC8 := SC8->(GetArea())

For nI := 1 To Len(aSolComp)
	
	//Cabeçalho Cotação
	cQry := " SELECT C8.C8_NUM,"
	cQry += "        C8.C8_NUMPED,"
	cQry += "        Count(C8.C8_NUMPRO)                              AS PROPOSTAS,"
	cQry += "        Round(Sum(C8.C8_PRECO) / Count(C8.C8_NUMPRO),2)  AS PRECO_MEDIO,"
	cQry += "        Round(Sum(C8.C8_TOTAL) / Count(C8.C8_NUMPRO),2)  AS MEDIA_TOTAL,"
	cQry += "        C8.C8_EMISSAO"
	cQry += " FROM " + RetSqlName("SC8") + " C8"
	cQry += " WHERE  C8.C8_PRECO > 0"
	cQry += "        AND C8.D_E_L_E_T_ = ''"
	cQry += "        AND C8.C8_NUMSC = '" + aSolComp[nI] + "'"
	cQry += "        AND C8.C8_NUMPED NOT IN ('XXXXXX','')"
	cQry += " GROUP  BY C8.C8_NUM,"
	cQry += "           C8.C8_NUMPED,"
	cQry += "           C8.C8_EMISSAO"
	
	cQry := ChangeQuery(cQry)
		
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"COT",.T.,.T.)
	
	DbSelectArea("COT")
	COT->(DbGotop())
	If COT->(!EOF())
		While COT->(!EOF())
			
			If Empty(COT->C8_NUMPED)
				cSituacao := STR0004 //"Cotação pendente"
			Else
				cSituacao := STR0005 //"Cotação finalizada"
			Endif
			
			cNumCot	:= COT->C8_NUM
			nPropostas	:= COT->PROPOSTAS
			nPrcMedio	:= COT->PRECO_MEDIO
			nMedTotal	:= COT->MEDIA_TOTAL
			dDtEmis	:= COT->C8_EMISSAO
				
			COT->(DbSkip())
		Enddo
		
		COT->(DbCloseArea())
	Else
		COT->(DbCloseArea())
		
		cQry := " SELECT C8_NUM,"
		cQry += "        C8_EMISSAO"
		cQry += " FROM " + RetSqlName("SC8")
		cQry += " WHERE  D_E_L_E_T_ = ''"
		cQry += "        AND C8_NUMSC = '" + aSolComp[nI] + "'"
		cQry += " GROUP  BY C8_NUM,"
		cQry += "           C8_EMISSAO" 
		
		cQry := ChangeQuery(cQry)
		
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"COT",.T.,.T.)
	
		DbSelectArea("COT")
		COT->(DbGotop())
		If COT->(!EOF())
			cSituacao	:= STR0006 //"Cotação em aberto"
			cNumCot	:= COT->C8_NUM
			dDtEmis	:= COT->C8_EMISSAO
		Endif
		
		COT->(DbCloseArea())
	Endif
	
	//Itens Cotação
	cQry := " SELECT C8_ITEM,"
	cQry += "        C8_PRODUTO,"
	cQry += "        C8_UM,"
	cQry += "        C8_QUANT,"
	cQry += "        C8_PRECO,"
	cQry += "        C8_TOTAL,"
	cQry += "        C1_LOCAL"
	cQry += " FROM " + RetSqlName("SC8") + " C8"
	cQry += "        JOIN " + RetSqlName("SC1") + " C1"
	cQry += "          ON C1.C1_NUM = C8.C8_NUMSC"
	cQry += " WHERE  C8.D_E_L_E_T_ = ''"
	cQry += "        AND C8.C8_NUMSC = '" + aSolComp[nI] + "'"
	cQry += "        AND C8.C8_NUMPED NOT IN ( 'XXXXXX', '' )"
	cQry += " GROUP  BY C8_ITEM,"
	cQry += "           C8_PRODUTO,"
	cQry += "           C8_UM,"
	cQry += "           C8_QUANT,"
	cQry += "           C8_PRECO,"
	cQry += "           C8_TOTAL,"
	cQry += "           C1_LOCAL" 
	
	cQry := ChangeQuery(cQry)
		
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"ITENS",.T.,.T.)
	
	DbSelectArea("ITENS")
	ITENS->(DbGotop())
	While ITENS->(!EOF())
		aAdd(aItens,{ITENS->C8_ITEM,ITENS->C8_PRODUTO,ITENS->C8_UM,ITENS->C8_QUANT,ITENS->C8_PRECO,ITENS->C8_TOTAL,ITENS->C1_LOCAL})
		ITENS->(DbSkip())
	Enddo
	
	ITENS->(DbCloseArea())
	
	If Len(aItens) > 0
		aAdd(aRet,{cNumCot,nPropostas,nPrcMedio,nMedTotal,dDtEmis,cSituacao,aItens,aSolComp[nI]})
	Endif
		
	aItens := {}

Next nI

RestArea(aAreaSC8)

Return aRet

/*
{Protheus.doc} COMDadosPedCo(xPedidos,cFilRast)
	Dados da solicitação de armazem (ou baixa) ou compra                                          
		
	@param	xNumero		Numero(s) do(s) pedido(s)                  
	@param cFilRast   	Filial para rastrear                                
	
	@retorno aRet			Array contendo o resultado do rastreio.
				aRet[01]	(caracter) Numero das solicitações 
				aRet[02]	(date)     Data de emissão                             
				aRet[03]	(date)     Data de entrega
				aRet[04]	(caracter) Codigo do cliente/fornecedor
				aRet[05]	(float)    Total do pedido 
				aRet[06]	(caracter) Situação do pedido 
				aRet[07]	(array)    Array contendo os itens do pedido
				aRet[08]	(array)    Array contendo o rateio por centro de custo
				aRet[09]	(array)    Array contendo o rateio por projeto
				aRet[10]	(array)    Numero da solicitação original
				aRet[11]	(array)    SC
	
	@author	Rodrigo Machado Pontes
	@version	P11
	@since	21/03/2013
*/

Static Function COMDadosPedCo(xPedidos,cFilRast)

Local aRet			:= {}
Local aSolComp	:= {}
Local aItens		:= {}
Local aRatCC		:= {}
Local aRatPrj		:= {}
Local aAreaSC7	:= {}
Local aAreaSCH	:= {}
Local aAreaAJ7	:= {}
Local nI			:= 0

If ValType(xPedidos) == "C" 
	aAdd(aSolComp,xPedidos)
Elseif ValType(xPedidos) == "A"
	For nI := 1 to Len(xPedidos)
		aAdd(aSolComp,xPedidos[nI,1])
	Next nI
Endif

aAreaSC7	:= SC7->(GetArea())
aAreaSCH	:= SCH->(GetArea())
aAreaAJ7	:= AJ7->(GetArea())

For nI := 1 To Len(aSolComp)

	cQry := " SELECT C7_NUM,"
	cQry += "        C7_EMISSAO,"
	cQry += "        C7_DATPRF,"
	cQry += "        C7_FORNECE,"
	cQry += "        Round(Sum(C7_TOTAL),2) AS VALOR"
	cQry += " FROM " + RetSqlName("SC7") + " C7"
	cQry += " WHERE  C7.D_E_L_E_T_ = ''"
	cQry += "        AND C7.C7_NUMSC = '" + aSolComp[nI] + "'"
	If CFGTabExclus("SC7")
		cQry += "    AND C7.C7_FILIAL = '" + cFilRast + "'"
	Endif
	cQry += " GROUP  BY C7.C7_NUM,"
	cQry += "           C7.C7_EMISSAO,"
	cQry += "           C7.C7_DATPRF,"
	cQry += "           C7.C7_FORNECE"
	
	cQry := ChangeQuery(cQry)
		
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"CAB",.T.,.T.)
	
	DbSelectArea("CAB")
	CAB->(DbGotop())
	While CAB->(!EOF())
		cSituacao	:= MP110BSitRast("PC",CAB->C7_NUM,cFilRast)
		
		//Itens do Pedido de compra
		cQry := " SELECT C7_ITEM,"
		cQry += "        C7_PRODUTO,"
		cQry += "        C7_UM,"
		cQry += "        C7_QUANT,"
		cQry += "        Round(C7_PRECO,2) as C7_PRECO,"
		cQry += "        Round(C7_TOTAL,2) as C7_TOTAL,"
		cQry += "        C7_LOCAL"
		cQry += " FROM " + RetSqlName("SC7") + " C7"
		cQry += " WHERE  C7.D_E_L_E_T_ = ''"
		cQry += "        AND C7.C7_NUM = '" + CAB->C7_NUM + "'"
		If CFGTabExclus("SC7")
			cQry += "    AND C7.C7_FILIAL = '" + cFilRast + "'"
		Endif
		
		cQry := ChangeQuery(cQry)
		
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"ITENS",.T.,.T.)
	
		DbSelectArea("ITENS")
		ITENS->(DbGotop())
		While ITENS->(!EOF())
			aAdd(aItens,{ITENS->C7_ITEM,ITENS->C7_PRODUTO,ITENS->C7_UM,ITENS->C7_QUANT,ITENS->C7_PRECO,ITENS->C7_TOTAL,ITENS->C7_LOCAL})
			ITENS->(DbSkip())
		Enddo
		
		ITENS->(DbCloseArea())
		
		//Rateio por Centro de custo
		cQry := " SELECT CH_ITEMPD,"
		cQry += "        CH_CC,"
		cQry += "        Sum(CH_PERC) AS PERC"
		cQry += " FROM " + RetSqlName("SCH") + " CH"
		cQry += " WHERE  CH.D_E_L_E_T_ = ''"
		cQry += "        AND CH.CH_PEDIDO = '" + CAB->C7_NUM + "'"
		If CFGTabExclus("SCH")
			cQry += "    AND CH.CH_FILIAL = '" + cFilRast + "'"
		Endif
		cQry += " GROUP  BY CH_ITEMPD,"
		cQry += "           CH_CC"
		
		cQry := ChangeQuery(cQry)
		
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"RATCC",.T.,.T.)
		
		DbSelectArea("RATCC")
		RATCC->(DbGotop())
		While RATCC->(!EOF())
			aAdd(aRatCC,{RATCC->CH_CC,RATCC->PERC,RATCC->CH_ITEMPD})
			RATCC->(DbSkip())
		Enddo
		
		RATCC->(DbCloseArea())
		
		//Rateio Projeto
		cQry := " SELECT AJ7_COD,"
		cQry += "        AJ7_PROJET,"
		cQry += "        AJ7_TAREFA,"
		cQry += "        AJ7_QUANT,"
		cQry += "        AJ7_REVISA"
		cQry += " FROM " + RetSqlName("AJ7") + " AJ7"
		cQry += " WHERE  AJ7.D_E_L_E_T_ = ''"
		cQry += "        AND AJ7.AJ7_NUMPC = '" + CAB->C7_NUM + "'"
		If CFGTabExclus("AJ7")
			cQry += "    AND AJ7.AJ7_FILIAL = '" + cFilRast + "'"
		Endif
		cQry += " GROUP BY AJ7_COD,"
		cQry += "          AJ7_PROJET,"
		cQry += "          AJ7_TAREFA,"
		cQry += "          AJ7_QUANT,"
		cQry += "          AJ7_REVISA"
		
		cQry := ChangeQuery(cQry)
		
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"RATPRJ",.T.,.T.)
		
		DbSelectArea("RATPRJ")
		RATPRJ->(DbGotop())
		While RATPRJ->(!EOF())
			aAdd(aRatPrj,{RATPRJ->AFN_PROJET,RATPRJ->AFN_TAREFA,RATPRJ->AFN_QUANT,RATPRJ->AFN_COD,RATPRJ->AJ7_REVISA})
			RATPRJ->(DbSkip())
		Enddo
		
		RATPRJ->(DbCloseArea())
		
		If Len(aItens) > 0
			aAdd(aRet,{CAB->C7_NUM,CAB->C7_EMISSAO,CAB->C7_DATPRF,CAB->C7_FORNECE,CAB->VALOR,cSituacao,aItens,aRatCC,aRatPrj,aSolComp[nI]})
		Endif
				
		aItens		:= {}
		aRatCC		:= {}
		aRatPrj	:= {}
		
		CAB->(DbSkip())
	Enddo
	CAB->(DbCloseArea())

Next nI

RestArea(aAreaSC7)
RestArea(aAreaSCH)
RestArea(aAreaAJ7)

Return aRet

/*
{Protheus.doc} COMDadosNotaE(aPedidos,cFilRast)
	Dados da solicitação de armazem (ou baixa) ou compra                                          
		
	@param	aPedidos		Numero(s) do(s) pedido(s)                  
	@param cFilRast   	Filial para rastrear                                
	
	@retorno aRet			Array contendo o resultado do rastreio.
				aRet[01]	(caracter) Numero da nota   
				aRet[02]	(caracter) Serie da nota                             
				aRet[03]	(date)     Data de emissão
				aRet[04]	(caracter) Codigo do cliente/fornecedor
				aRet[05]	(caracter) tipo da nota 
				aRet[06]	(float)    Valor total da nota
				aRet[07]	(caracter) Situação da nota
				aRet[08]	(array)    Array contendo os itens da nota
				aRet[09]	(array)    Array contendo o rateio por centro de custo
				aRet[10]	(array)    Array contendo o rateio por projeto
				aRet[11]	(caracter) Numero do pedido de compra original
				aRet[12]	(caracter) PC
	
	@author	Rodrigo Machado Pontes
	@version	P11
	@since	21/03/2013
*/

Static Function COMDadosNotaE(aPedidos,cFilRast)

Local aRet			:= {}
Local aItens		:= {}
Local aRatCC		:= {}
Local aRatPrj		:= {}
Local nI			:= {}
Local aAreaSF1	:= SF1->(GetArea())
Local aAreaSD1	:= SD1->(GetArea())
Local aAreaSDE	:= SDE->(GetArea())
Local aAreaAFN	:= AFN->(GetArea())

For nI := 1 to Len(aPedidos)

	cQry := " SELECT F1_DOC,"
	cQry += "        F1_SERIE,"
	cQry += "        F1_STATUS,"
	cQry += "        F1_EMISSAO,"
	cQry += "        F1_FORNECE,"
	cQry += "        F1_TIPO,"
	cQry += "        Round(F1_VALBRUT, 2) AS F1_VALBRUT"
	cQry += " FROM " + RetSqlName("SF1") + " F1,"
	cQry += RetSqlName("SD1") + " D1"
	cQry += " WHERE  F1.D_E_L_E_T_ = ''"
	cQry += "        AND D1.D_E_L_E_T_ = ''"
	cQry += "        AND F1.F1_DOC = D1.D1_DOC"
	cQry += "        AND F1.F1_SERIE = D1.D1_SERIE"
	cQry += "        AND F1.F1_FORNECE = D1.D1_FORNECE"
	cQry += "        AND D1.D1_PEDIDO = '" + aPedidos[nI,1] + "'"
	If CFGTabExclus("SF1")
		cQry += "    AND D1.D1_FILIAL = '" + cFilRast + "'"
	Endif
	cQry += " GROUP  BY F1.F1_DOC,"
	cQry += "           F1.F1_SERIE,"
	cQry += "           F1.F1_STATUS,"
	cQry += "           F1.F1_EMISSAO,"
	cQry += "           F1.F1_FORNECE,"
	cQry += "           F1.F1_TIPO,"
	cQry += "           F1.F1_VALBRUT"
	
	cQry := ChangeQuery(cQry)
		
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"CAB",.T.,.T.)
		
	DbSelectArea("CAB")
	CAB->(DbGotop())
	While CAB->(!EOF())
		If Empty(CAB->F1_STATUS)
			cSituacao := STR0007 //"NF Não Classificada"
		Elseif AllTrim(CAB->F1_STATUS) == "B"
			cSituacao := STR0008 //"NF Bloqueada"
		Elseif AllTrim(CAB->F1_STATUS) == "C"
			cSituacao := STR0009 //"NF Bloqueada s/classf."
		Elseif AllTrim(CAB->F1_TIPO) == "N"
		 	cSituacao := STR0010 //"NF Normal"
		Elseif AllTrim(CAB->F1_TIPO) == "P"
		 	cSituacao := STR0011 //"NF de Compl. IPI"
		Elseif AllTrim(CAB->F1_TIPO) == "I"
			cSituacao := STR0012 //"NF de Compl. ICMS"
		Elseif AllTrim(CAB->F1_TIPO) == "C"
			cSituacao := STR0013 //"NF de Compl. Preco/Frete"
		Elseif AllTrim(CAB->F1_TIPO) == "B"
			cSituacao := STR0014 //"NF de Beneficiamento"
		Elseif AllTrim(CAB->F1_TIPO) == "D"
			cSituacao := STR0015 //"NF de Devolucao"
		Endif
		
		//Itens da NF Entrada
		cQry := " SELECT D1_ITEM,"
		cQry += "        D1_COD,"
		cQry += "        D1_UM,"
		cQry += "        D1_QUANT,"
		cQry += "        D1_VUNIT,"
		cQry += "        D1_TOTAL,"
		cQry += "        D1_LOCAL"
		cQry += " FROM " + RetSqlName("SD1") + " D1"
		cQry += " WHERE  D1.D_E_L_E_T_ = ''"
		cQry += "        AND D1.D1_DOC = '" + CAB->F1_DOC + "'"
		cQry += "        AND D1.D1_SERIE = '" + CAB->F1_SERIE + "'"
		If CFGTabExclus("SD1")
			cQry += "    AND D1.D1_FILIAL = '" + cFilRast + "'"
		Endif
		
		cQry := ChangeQuery(cQry)
		
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"ITENS",.T.,.T.)
	
		DbSelectArea("ITENS")
		ITENS->(DbGotop())
		While ITENS->(!EOF())
			aAdd(aItens,{ITENS->D1_ITEM,ITENS->D1_COD,ITENS->D1_UM,ITENS->D1_QUANT,ITENS->D1_VUNIT,ITENS->D1_TOTAL,ITENS->D1_LOCAL})
			ITENS->(DbSkip())
		Enddo
		
		ITENS->(DbCloseArea())
		
		//Rateio Centro de Custo
		cQry := " SELECT DE_ITEMNF,"
		cQry += "        DE_CC,"
		cQry += "        Sum(DE_PERC) AS PERC"
		cQry += " FROM " + RetSqlName("SDE") + " DE"
		cQry += " WHERE  DE.D_E_L_E_T_ = ''"
		cQry += "        AND DE.DE_DOC = '" + CAB->F1_DOC + "'"
		cQry += "        AND DE.DE_SERIE = '" + CAB->F1_SERIE + "'"
		If CFGTabExclus("SDE")
			cQry += "    AND DE.DE_FILIAL = '" + cFilRast + "'"
		Endif
		cQry += " GROUP  BY DE.DE_ITEMNF,"
		cQry += "           DE.DE_CC"
		
		cQry := ChangeQuery(cQry)
		
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"RATCC",.T.,.T.)
		
		DbSelectArea("RATCC")
		RATCC->(DbGotop())
		While RATCC->(!EOF())
			aAdd(aRatCC,{RATCC->DE_CC,RATCC->PERC,RATCC->DE_ITEMNF})
			RATCC->(DbSkip())
		Enddo
		
		RATCC->(DbCloseArea())
		
		//Rateio Projeto
		cQry := " SELECT AFN_COD,"
		cQry += "        AFN_PROJET,"
		cQry += "        AFN_TAREFA,"
		cQry += "        AFN_QUANT,"
		cQry += "        AFN_REVISA"
		cQry += " FROM " + RetSqlName("AFN") + " AFN"
		cQry += " WHERE  AFN.D_E_L_E_T_ = ''"
		cQry += "        AND AFN.AFN_DOC = '" + CAB->F1_DOC + "'"
		cQry += "        AND AFN.AFN_SERIE = '" + CAB->F1_SERIE + "'"
		If CFGTabExclus("AFN")
			cQry += "    AND AFN.AFN_FILIAL = '" + cFilRast + "'"
		Endif
		cQry += " GROUP BY AFN_COD,"
		cQry += "          AFN_PROJET,"
		cQry += "          AFN_TAREFA,"
		cQry += "          AFN_QUANT,"
		cQry += "          AFN_REVISA"		
		
		cQry := ChangeQuery(cQry)
		
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"RATPRJ",.T.,.T.)
		
		DbSelectArea("RATPRJ")
		RATPRJ->(DbGotop())
		While RATPRJ->(!EOF())
			aAdd(aRatPrj,{RATPRJ->AFN_PROJET,RATPRJ->AFN_TAREFA,RATPRJ->AFN_QUANT,RATPRJ->AFN_COD,RATPRJ->AFN_REVISA})
			RATPRJ->(DbSkip())
		Enddo
		
		RATPRJ->(DbCloseArea())
		
		If Len(aItens) > 0
			aAdd(aRet,{CAB->F1_DOC,CAB->F1_SERIE,CAB->F1_EMISSAO,CAB->F1_FORNECE,CAB->F1_TIPO,CAB->F1_VALBRUT,cSituacao,aItens,aRatCC,aRatPrj,aPedidos[nI,1]})
		Endif
		
		aItens		:= {}
		aRatCC		:= {}
		aRatPrj	:= {}
		
		CAB->(DbSkip())
	Enddo
	
	CAB->(DbCloseArea())

Next nI

RestArea(aAreaSF1)
RestArea(aAreaSD1)
RestArea(aAreaSDE)
RestArea(aAreaAFN)

Return aRet

/*
{Protheus.doc} MP110BSitRast(cTipo,xVal1,xVal2)
	Dados da solicitação de armazem (ou baixa) ou compra                                          
		
	@param	cTipo			"PC" - Pedido de compra, "BX" - Baixa, "SC" - Solicitação de compra                  
	@param xVal1   		Valor a ser filtrado                                
	@param xVal2   		Valor a ser filtrado
	
	@retorno cRet			Retorna da situação do (Pedido,baixa ou solicitação)
	
	@author	Rodrigo Machado Pontes
	@version	P11
	@since	21/03/2013
*/

Function MP110BSitRast(cTipo,xVal1,xVal2)

Local lCpoC7	:= Iif(SC7->(FieldPos("C7_ACCPROC"))>0,.T.,.F.)
Local lCpoC11	:= Iif(SC1->(FieldPos("C1_ACCPROC"))>0,.T.,.F.)
Local lCpoC12	:= Iif(SC1->(FieldPos("C1_COMPRAC"))>0,.T.,.F.)
Local lCpoC13	:= Iif(SC1->(FieldPos("C1_TPSC"))>0,.T.,.F.)
Local lCpoC14	:= Iif(SC1->(FieldPos("C1_TIPO"))>0,.T.,.F.)
Local lAProvSI:= GetNewPar("MV_APROVSI",.F.)
Local lPrjCni := FindFunction("ValidaCNI") .And. ValidaCNI()
Local cRet		:= ""
Local cQry		:= ""
Local cTpCto  := Iif(lPrjCni,GETMV("MV_TPSCCT"),"")

If cTipo == "PC" //Pedido de Compras
	cQry := " SELECT C7_TIPO,"
	cQry += "        C7_RESIDUO,"
	If lCpoC7
		cQry += "        C7_ACCPROC,"
	Endif
	cQry += "        C7_CONAPRO,"
	cQry += "        Sum(C7_QUJE)  AS C7_QUJE,"
	cQry += "        Sum(C7_QUANT) AS C7_QUANT,"
	cQry += "        C7_CONTRA,"
	cQry += "        C7_QTDACLA"
	cQry += " FROM " + RetSqlName("SC7")
	cQry += " WHERE  D_E_L_E_T_ = ''"
	cQry += "        AND C7_NUM = '" + xVal1 + "'"
	If CFGTabExclus("SC7")
		cQry += "    AND C7_FILIAL = '" + xVal2 + "'"
	Endif
	cQry += " GROUP  BY C7_TIPO,"
	cQry += "           C7_RESIDUO,"
	If lCpoC7
		cQry += "        C7_ACCPROC,"
	Endif
	cQry += "           C7_CONAPRO,
	cQry += "           C7_CONTRA,
	cQry += "           C7_QTDACLA
	
	cQry := ChangeQuery(cQry)
		
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"SIT",.T.,.T.)
		
	DbSelectArea("SIT")
	SIT->(DbGotop())
	If SIT->(!EOF())
		If SIT->C7_TIPO <> 1
			cRet := STR0016 //"Autorizacao de Entrega ou Pedido"
		Elseif !Empty(SIT->C7_RESIDUO)
			cRet := STR0017 //"Eliminado por Residuo"
		Elseif lCpoC7 .And. SIT->C7_ACCPROC <> "1" .And. SIT->C7_CONAPRO == "B" .And. SIT->C7_QUJE < SIT->C7_QUANT
			cRet := STR0018 //"Bloqueado"
		Elseif !lCpoC7 .And. SIT->C7_CONAPRO == "B" .And. SIT->C7_QUJE < SIT->C7_QUANT
			cRet := STR0018 //"Bloqueado"
		Elseif !Empty(SIT->C7_CONTRA) .And. Empty(SIT->C7_RESIDUO)
			cRet := STR0019 //"Integracao com o Modulo de Gestao de Contratos"
		Elseif lCpoC7 .And. SuperGetMv("MV_MKPLACE",.F.,.F.)
			cRet := STR0020 //"Integracao com o portal marketplace"
		Elseif SIT->C7_QUJE == 0 .And. SIT->C7_QTDACLA == 0
			cRet := STR0021 //"Pendente"
		Elseif SIT->C7_QUJE <> 0 .And. SIT->C7_QUJE < SIT->C7_QUANT
			cRet := STR0022 //"Pedido Parcialmente Atendido"
		Elseif SIT->C7_QUJE >= SIT->C7_QUANT
			cRet := STR0023 //"Pedido Atendido"
		Elseif SIT->C7_QTDACLA > 0
			cRet := STR0024 //"Pedido Usado em Pre-Nota"
		Endif
	Endif
	
	SIT->(DbCloseArea())
Elseif cTipo == "SC" //Solicitação de Compra
	cQry := " SELECT C1_PEDIDO,"
	If lCpoC11
		cQry += "        C1_ACCPROC,"
	Endif
	cQry += "        C1_RESIDUO,"
	If lCpoC12
		cQry += "        C1_COMPRAC,"
	Endif
	cQry += "        C1_APROV,"
	If lPrjCni
		cQry += "        C1_XCLASSI,"
		cQry += "        C1_XSTGCT,"
		cQry += "        C1_XTIPOSC,"
	Endif
	cQry += "        C1_FLAGGCT,"
	cQry += "        Sum(C1_QUJE)  AS C1_QUJE,"
	cQry += "        Sum(C1_QUANT) AS C1_QUANT,"
	If lCpoC14
		cQry += "        C1_TIPO,"
	Endif
	cQry += "        C1_COTACAO,"
	If lCpoC13
		cQry += "        C1_TPSC,"
	Endif
	cQry += "        C1_IMPORT,"
	cQry += "        C1_CODED"
	cQry += " FROM " + RetSqlName("SC1")
	cQry += " WHERE  D_E_L_E_T_ = ''"
	cQry += "        AND C1_NUM = '" + xVal1 + "'"
	If CFGTabExclus("SC1")
		cQry += "    AND C1_FILIAL = '" + xVal2 + "'"
	Endif	
	cQry += " GROUP  BY C1_PEDIDO,"
	If lCpoC11
		cQry += "        C1_ACCPROC,"
	Endif
	cQry += "           C1_RESIDUO,"
	If lCpoC12
		cQry += "        C1_COMPRAC,"
	Endif
	cQry += "           C1_APROV,"
	If lPrjCni
		cQry += "        C1_XCLASSI,"
		cQry += "        C1_XSTGCT,"
		cQry += "        C1_XTIPOSC,"
	Endif
	cQry += "           C1_FLAGGCT,"
	If lCpoC14
		cQry += "        C1_TIPO,"
	Endif
	cQry += "           C1_COTACAO,"
	If lCpoC13
		cQry += "        C1_TPSC,"
	Endif
	cQry += "           C1_IMPORT,"
	cQry += "           C1_CODED"
	
	cQry := ChangeQuery(cQry)
		
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"SIT",.T.,.T.)
	
	DbSelectArea("SIT")
	SIT->(DbGotop())
	If SIT->(!EOF())
		If lCpoC11 .And. SIT->C1_ACCPROC =="1" .And. SIT->C1_PEDIDO == Space(Len(SIT->C1_PEDIDO))
			cRet := STR0025 //"Solicitação Pendente (MarketPlace)"
		Elseif lCpoC11 .And. SIT->C1_ACCPROC =="1" .And. SIT->C1_PEDIDO <> Space(Len(SIT->C1_PEDIDO))
			cRet := STR0026 //"Solicitação em Processo de Cotação (MarketPlace)"
		Elseif lCpoC12 .And. SIT->C1_RESIDUO == "S" .And. SIT->C1_COMPRAC == "1"
			cRet := STR0027 //"SC em Compra Centralizada"
		Elseif lPrjCni .And. SIT->C1_XCLASSI .And. SIT->C1_APROV == "B"
			cRet := STR0028 //"Integracao com o modulo de Gestao de Contratos"
		Elseif lPrjCni .And. Empty(SIT->C1_RESIDUO) .And. SIT->C1_XSTGCT == "1" .And. SIT->C1_APROV $ " ,L" .And. SIT->C1_XTIPOSC == "'" + cTpCto + "'"
			cRet := STR0029 //"Solicitação para licitação "
		Elseif lPrjCni .And. Empty(SIT->C1_RESIDUO) .And. SIT->C1_XSTGCT == "2" .And. SIT->C1_APROV $ " ,L" .And. SIT->C1_XTIPOSC == "'" + cTpCto + "'" 
			cRet := STR0030 //"Solicitação em processo de edital "
		Elseif SIT->C1_FLAGGCT == "1" .And. SIT->C1_QUJE < SIT->C1_QUANT
			cRet := STR0031 //"SC Totalmente Atendida pelo SIGAGCT"
		Elseif lCpoC14 .And. SIT->C1_TIPO == 2
			cRet := STR0032 //"Solicitacao de Importação"
		Elseif !Empty(SIT->C1_RESIDUO)
			cRet := STR0033 //"SC Eliminada por Residuo"
		Elseif SIT->C1_QUJE == SIT->C1_QUANT
			cRet := STR0034 //"SC com Pedido Colocado"
		Elseif lCpoC13 .And. SIT->C1_QUJE == 0 .And. SIT->C1_COTACAO == Space(Len(SIT->C1_COTACAO)) .And. SIT->C1_APROV $ " ,L" .And. SIT->C1_TPSC == "2"
			cRet := STR0035 //"Solicitacao para Licitacao"
		Elseif lPrjCni .And. SIT->C1_XTIPOSC <> + "'" + cTpCto + "'" .And. SIT->C1_QUJE == 0 .And. SIT->C1_COTACAO == Space(Len(SIT->C1_COTACAO)) .And. SIT->C1_APROV $ " ,L"
			cRet := STR0036 //"SC em Aberto"
		Elseif SIT->C1_QUJE == 0 .And. SIT->C1_COTACAO == Space(Len(SIT->C1_COTACAO)) .And. SIT->C1_APROV $ " ,L"
			cRet := STR0036 //"SC em Aberto"
		Elseif lAprovSI .And. SIT->C1_QUJE == 0 .And. (SIT->C1_COTACAO == Space(Len(SIT->C1_COTACAO)) .Or. SIT->C1_COTACAO == "IMPORT") .And. SIT->C1_APROV == "R"
			cRet := STR0037 //"SC Rejeitada"
		Elseif lAprovSI .And. SIT->C1_QUJE == 0 .And. (SIT->C1_COTACAO == Space(Len(SIT->C1_COTACAO)) .Or. SIT->C1_COTACAO == "IMPORT") .And. SIT->C1_APROV == "B"
			cRet := STR0038 //"SC Bloqueada"
		Elseif SIT->C1_QUJE == 0 .And. (SIT->C1_COTACAO == Space(Len(SIT->C1_COTACAO)) .Or. SIT->C1_COTACAO == "IMPORT") .And. SIT->C1_APROV == "R"
			cRet := STR0037 //"SC Rejeitada"
		Elseif SIT->C1_QUJE == 0 .And. (SIT->C1_COTACAO == Space(Len(SIT->C1_COTACAO)) .Or. SIT->C1_COTACAO == "IMPORT") .And. SIT->C1_APROV == "B"
			cRet := STR0038 //"SC Bloqueada"
		Elseif SIT->C1_QUJE > 0
			cRet := STR0039 //"SC com Pedido Colocado Parcial"
		Elseif lCpoC13 .And. SIT->C1_TPSC == "2" .And. SIT->C1_QUJE == 0 .And. !Empty(SIT->C1_CODED)
			cRet := STR0040 //"Solicitação em Processo de Edital"
		Elseif lCpoC13 .And. SIT->C1_TPSC != "2" .And. SIT->C1_COTACAO <> Space(Len(SIT->C1_COTACAO)) .And. SIT->C1_IMPORT <> "S"
			cRet := STR0041 //"SC em Processo de Cotacao"
		Elseif lAprovSI .And. SIT->C1_QUJE == 0 .And. SIT->C1_COTACAO <> Space(Len(SIT->C1_COTACAO)) .And. SIT->C1_IMPORT == "S" .And. SIT->C1_APROV $ " ,L"
			cRet := STR0042 //"SC com Produto Importado"
		Elseif SIT->C1_QUJE == 0 .And. SIT->C1_COTACAO <> Space(Len(SIT->C1_COTACAO)) .And. SIT->C1_IMPORT == "S" 
		 	cRet := STR0042 //"SC com Produto Importado"
		Endif	
	Endif
	
	SIT->(DbCloseArea())
Elseif cTipo == "BX" //Baixas
	cQry := " SELECT Sum(CP_QUANT) AS CP_QUANT,"
	cQry += " 		   Sum(CP_QUJE)  AS CP_QUJE"
	cQry += " FROM " + RetSqlName("SCP")
	cQry += " WHERE  D_E_L_E_T_ = ''"
	cQry += "        AND CP_NUM = '" + xVal1 + "'"
	If CFGTabExclus("SCP")
		cQry += "    AND CP_FILIAL = '" + xVal2 + "'"
	Endif
	
	cQry := ChangeQuery(cQry)
		
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"SIT",.T.,.T.)
	
	DbSelectArea("SIT")
	SIT->(DbGotop())
	If SIT->(!EOF())
		If SIT->CP_QUANT == SIT->CP_QUJE
			cRet := STR0043 //"Baixada"
		Elseif SIT->CP_QUJE == 0
			cRet := STR0044 //"Aberto"
		Else
			cRet := STR0045 //"Parcialmente Baixado"
		Endif
	Endif
	SIT->(DbCloseArea())
Endif
	
Return cRet