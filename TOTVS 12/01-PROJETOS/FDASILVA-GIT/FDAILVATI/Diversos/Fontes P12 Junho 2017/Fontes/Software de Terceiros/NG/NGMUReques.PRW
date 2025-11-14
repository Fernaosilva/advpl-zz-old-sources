#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWADAPTEREAI.CH"
#INCLUDE "NGMUCH.CH"

#DEFINE _nVERSAO 05 //Versao do fonte

//---------------------------------------------------------------------
/*/{Protheus.doc} NGMUReques
Integracao com mensagem unica (cancelamento de requisicao)

@author Felipe Nathan Welter
@since 16/07/12
@version MP11
@return Nil
/*/
//---------------------------------------------------------------------
Function NGMUReques(nRecNo,cTbl,lMem,nOpc,cTipIns)
	
	Local lOldInclui := If( Type("Inclui") == "L", Inclui, Nil )
	Local lOldAltera := If( Type("Altera") == "L", Altera, Nil )
	Local cOldOrdem  := If( Type("cOrdem") == "C", cOrdem, Nil )
	
	Default lMem := .F.
	Default cTipIns := 'P'
	
	Private lMemory := lMem
	Private cTable := cTbl
	Private lOKREQ := .F.
	Private cTipInsumo := cTipIns
	
	If !lMemory
		dbSelectArea(cTbl)
		dbGoTo(nRecNo)
	EndIf
	
	setInclui(.F.)
	setAltera(.F.)
	
	If nOpc == 3
		setInclui()
	ElseIf nOpc == 4
		setAltera()
	EndIf
	
	MsgRun('Aguarde integração com backoffice...','Request',;
			{|| FWIntegDef("NGMUREQUES", EAI_MESSAGE_BUSINESS, TRANS_SEND, Nil, "NGMUREQUES") })
	
	Inclui := lOldInclui
	Altera := lOldAltera
	cOrdem := cOldOrdem

Return lOKREQ

//---------------------------------------------------------------------
/*/{Protheus.doc} IntegDef
Integracao com mensagem unica (cancelamento de requisicao)

@author Felipe Nathan Welter
@since 16/07/12
@version MP11
@return Nil
/*/
//---------------------------------------------------------------------
Static Function IntegDef( cXML, nTypeTrans, cTypeMessage )
	
	Local cXMLRet := ""
	Local lRet := .T.
	Local nEvent := If(Type("Inclui") == "L", If(!Inclui .And. !Altera,5,3), Nil)
	Local cSolInterId := ''
	Local nX, cError := '', cWarning := ''
	
	Private cProduto	:= ''
	Private cInternalId	:= ''

	If nTypeTrans == TRANS_RECEIVE
		
		If cTypeMessage == EAI_MESSAGE_BUSINESS
			lRet := .T.
			cXmlRet := ''
			
		ElseIf cTypeMessage == EAI_MESSAGE_RESPONSE
			
			oXmlMU := XmlParser(cXML, "_", @cError, @cWarning)
			If oXmlMU <> Nil .And. Empty(cError) .And. Empty(cWarning)
				If Upper(oXmlMU:_TOTVSMESSAGE:_RESPONSEMESSAGE:_PROCESSINGINFORMATION:_STATUS:Text) == "ERROR"
					cObs := STR0010+" '"+AllTrim(VIRTINSUMO(STL->TL_TIPOREG,STL->TL_CODIGO))+"' "+STR0011+CRLF  //"Não foi possível incluir insumo"##"devido inconsistência no backoffice."
					cObs += STR0005  //STR0005'Motivo: '
					xObj := oXmlMU:_TOTVSMessage:_ResponseMessage:_ProcessingInformation:_ListOfMessages:_Message
					cObs += NGMUError( xObj )
					
					//--nao tem indice, considera que esta posicionado
					//STL->TL_NUMSA + STL->TL_ITEMSA				
					//dbSelectArea("STL")
					//dbSetOrder(07)
					//If dbSeek(xFilial("STL")+cNumSeq)
						
						//Consistencia de fechamento do estoque
						If NGCHKMESFE(STL->TL_DTINICI,STL->TL_TIPOREG,.F.)
							//Deleta o insumo e integra‡Æo com a microsiga
							If !NGDELINTEG(STL->TL_ORDEM,STL->TL_PLANO,STL->TL_TAREFA,STL->TL_TIPOREG,STL->TL_CODIGO,STL->TL_SEQRELA)
								cObs += " ["+STR0012+"] " //"houve problema na exclusão do insumo"
								
								NGIFDBSEEK("SCP",STL->TL_PRODUTO+STL->TL_NUMSA+STL->TL_ITEMSA,2)
								cNumCP := SCP->CP_NUM
							EndIf
						EndIf
						
					//EndIf
					
					MsgAlert(cObs+CRLF+STR0007,STR0008)  //"Para mais detalhes consulte o log do EAI."##"Integração BackOffice"
					lRet := .T.
					lOKREQ := .F.
					cXMLRet := cObs
					
					NGIntMULog("NGMUREQUES",cValToChar(nTypeTrans)+"|"+cTypeMessage,cXML)
					
				ElseIf Upper(oXmlMU:_TOTVSMESSAGE:_RESPONSEMESSAGE:_PROCESSINGINFORMATION:_STATUS:Text) == "OK"
					// Tabela De/Para
					
					If Inclui .Or. Altera
						xObj := oXmlMU:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId
						cRefer  := oXmlMU:_TOTVSMessage:_MessageInformation:_Product:_Name:Text
						If cTable == "SCP"
							cAlias  := "SCP"
							cField  := "CP_NUM"
						ElseIf cTable == "SC1"
							cAlias  := "SC1"
							cField  := "C1_NUM"
						EndIf
						If Type("xObj") == "A"
							For nX := 1 To Len(xObj)
								cValExt := xObj[nX]:_Destination:Text 
								cValInt := xObj[nX]:_Origin:Text
								lDelete := .F.
								nOrdem  := 1
								CFGA070Mnt( cRefer, cAlias, cField, cValExt, cValInt, lDelete, nOrdem )
							Next nX
						Else
							cValExt := xObj:_Destination:Text 
							cValInt := xObj:_Origin:Text
							lDelete := .F.
							nOrdem  := 1
							CFGA070Mnt( cRefer, cAlias, cField, cValExt, cValInt, lDelete, nOrdem )
						EndIf
					EndIf
					
					lRet := .T.
					lOKREQ := .T.
					cXMLRet := ''
				EndIf
			EndIf
			
//			cXMLRet := '<TAGX>TESTE DE RECEPCAO RESPONSE MESSAGE</TAGX>'
//			lRet := .T.

		ElseIf cTypeMessage == EAI_MESSAGE_WHOIS
			cXMLRet := '1.000'
			lRet := .T.
		EndIf
		
	ElseIf nTypeTrans == TRANS_SEND
		
		
		If cTable == "SC1"
			
			lTemConPg := If(lMemory,!Empty(M->C1_CONDPAG),!Empty(SC1->C1_CONDPAG))
			
			If lMemory
				cInternalId := cEmpAnt+'|'+M->C1_FILIAL + '|' + M->C1_NUM +'|'+'SC'
			Else
				cInternalId := cEmpAnt+'|'+SC1->C1_FILIAL + '|' + SC1->C1_NUM +'|'+'SC'
			EndIf
			
			cSolInterId	:= RetUserID(lMemory) // Retorna UserRequesterInternalId
			
			cOSId := cEmpAnt+'|'+NGTROCAFILI("STJ",If(lMemory,M->C1_FILIAL,SC1->C1_FILIAL)) + "|" + SubStr(If(lMemory,M->C1_OP,SC1->C1_OP),1,TAMSX3("TJ_ORDEM")[1]) +'|'+'OS'
			
//			cXMLRet := '<BusinessMessage>'
			
			cXMLRet += FWEAIBusEvent( "REQUEST", nEvent, { { "InternalId", cInternalId } } )
			
			cXMLRet += '<BusinessContent>'
			
			cXMLRet += '	<Code>'              			+ If(lMemory,M->C1_NUM,SC1->C1_NUM) + '</Code>'
			cXMLRet += '	<InternalId>'        			+ cInternalId 				+ '</InternalId>'
			cXMLRet += '	<Number>'            			+ If(lMemory,M->C1_NUM,SC1->C1_NUM) + '</Number>'
			cXMLRet += '	<Type>'              			+ '000' 					+ '</Type>'
			cXMLRet += '	<CompanyId>'         			+ cEmpAnt 					+ '</CompanyId>'
			cXMLRet += '	<BranchId>'          			+ cFilAnt 					+ '</BranchId>'
			cXMLRet += '	<CompanyInternalId>' 			+ cEmpAnt + '|' + cFilAnt 	+ '</CompanyInternalId>'
			cXMLRet += '	<UserRequesterCode>'  			+ If(lMemory,M->C1_SOLICIT,SC1->C1_SOLICIT) + '</UserRequesterCode>'
			cXMLRet += '	<UserRequesterInternalId>'  	+  cSolInterId				+  '</UserRequesterInternalId>'
			cXMLRet += '	<Series>'              			+ '' 						+ '</Series>'
			cXMLRet += '	<RegisterDateTime>'  			+ FWTimeStamp ( 3, If(lMemory,M->C1_EMISSAO,SC1->C1_EMISSAO), '00:00:00' ) + '</RegisterDateTime>'
			cXMLRet += '	<DeliveryDateTime>'  			+ '' 						+ '</DeliveryDateTime>'
			cXMLRet += '	<AbatementDateTime>' 			+ '' 						+ '</AbatementDateTime>'
			//cXMLRet += '	<PaymentConditionInternalId>' + xFilial("SE4")+'|'+If(lMemory,M->C1_CONDPAG,SC1->C1_CONDPAG) + '</PaymentConditionInternalId>'
			cXMLRet += '	<PaymentConditionInternalId>' + If(lTemConPg,;
										IntConExt(/*cEmpresa*/,/*cFilial*/,If(lMemory,M->C1_CONDPAG,SC1->C1_CONDPAG))[2], '') + '</PaymentConditionInternalId>'
			cXMLRet += '	<ProjectInternalId>' 			+ '' 						+ '</ProjectInternalId>'
			cXMLRet += '	<MainOrderCode>'     			+ SubStr(If(lMemory,M->C1_OP,SC1->C1_OP),1,TAMSX3("TJ_ORDEM")[1]) + '</MainOrderCode>'
			cXMLRet += '	<MainOrderInternalId>' 			+ cOSId + '</MainOrderInternalId>'
			cXMLRet += '	<Observation>'       			+ If(lMemory,M->C1_OBS,SC1->C1_OBS) + '</Observation>'
			
			If lMemory
				cInternalId := cEmpAnt+'|'+M->C1_FILIAL + '|' + M->C1_NUM + '|' + M->C1_ITEM + '|' + M->C1_ITEMGRD
			Else
				cInternalId := cEmpAnt+'|'+SC1->C1_FILIAL + '|' + SC1->C1_NUM + '|' + SC1->C1_ITEM + '|' + SC1->C1_ITEMGRD
			EndIf
			
			cProduto := NGMURetIns(cTipInsumo, If(lMemory,M->C1_PRODUTO,SC1->C1_PRODUTO)) // Retorna Produto
			cProduto := IntProExt(/*cEmpresa*/,/*cFilial*/,cProduto)[2]
			cCCusto  := If(lMemory,M->C1_CC,SC1->C1_CC)
			
			cXMLRet += '<ListOfRequestItem>'
			cXMLRet += '	<RequestItem>'
			cXMLRet += '   		<Code>'							+ If(lMemory,M->C1_ITEM,SC1->C1_ITEM) 		+ '</Code>'
			cXMLRet += '   		<InternalId>'					+ cInternalId + '</InternalId>'
			//cXMLRet += '   		<ItemInternalId>'				+ NGTROCAFILI("SB1",If(lMemory,M->C1_FILIAL,SC1->C1_FILIAL)) + '|' + If(lMemory,M->C1_PRODUTO,SC1->C1_PRODUTO) + '</ItemInternalId>'
			cXMLRet += '   		<ItemInternalId>'				+ cProduto + '</ItemInternalId>'
			cXMLRet += '   		<ItemReferenceCode>'  		+ '' 	+ '</ItemReferenceCode>'
			cXMLRet += '   		<UnitPrice>'					+ cValToChar(If(lMemory,M->C1_PRECO,SC1->C1_PRECO)) + '</UnitPrice>'
			cXMLRet += '   		<TotalPrice>'			   	+ cValToChar(If(lMemory,M->C1_TOTAL,SC1->C1_TOTAL)) + '</TotalPrice>'
			cXMLRet += '   		<Quantity>'						+ cValToChar(If(lMemory,M->C1_QUANT,SC1->C1_QUANT)) + '</Quantity>'
			//cXMLRet += '   		<UnitOfMeasureInternalId>'	+ NGTROCAFILI("SAH",If(lMemory,M->C1_FILIAL,SC1->C1_FILIAL))+"|"+ If(lMemory,M->C1_UM,SC1->C1_UM) + '</UnitOfMeasureInternalId>'
			cXMLRet += '   		<UnitOfMeasureInternalId>'	+ IntUndExt(/*cEmpresa*/,/*cFilial*/,If(lMemory,M->C1_UM,SC1->C1_UM))[2] + '</UnitOfMeasureInternalId>'
			//cXMLRet += '   		<WarehouseInternalId>'		+ xFilial("NNR")+"|"+If(lMemory,M->C1_LOCAL,SC1->C1_LOCAL) + '</WarehouseInternalId>'
			cXMLRet += '   		<WarehouseInternalId>'		+ IntLocExt(/*cEmpresa*/,/*cFilial*/,If(lMemory,M->C1_LOCAL,SC1->C1_LOCAL))[2] + '</WarehouseInternalId>'
			cXMLRet += '   		<DeliveryDateTime>'			+ FWTimeStamp ( 3, If(lMemory,M->C1_DATPRF,SC1->C1_DATPRF), Time() ) + '</DeliveryDateTime>'
			//cXMLRet += '   		<CostCenterInternalId>'		+ NGTROCAFILI('CTT',If(lMemory,M->C1_FILIAL,SC1->C1_FILIAL)) + '|'+ If(lMemory,M->C1_CC,SC1->C1_CC) + '</CostCenterInternalId>'
			cXMLRet += '   		<CostCenterInternalId>'		+ If(!Empty(cCCusto),IntCusExt(/*cEmpresa*/,/*cFilial*/,cCCusto)[2],'')  + '</CostCenterInternalId>'
			cXMLRet += '   		<AccountantAcountInternalId>'	+ '' 				+ '</AccountantAcountInternalId>'
			cXMLRet += '   		<MainOrderCode>'				+ SubStr(If(lMemory,M->C1_OP,SC1->C1_OP),1,TAMSX3("TJ_ORDEM")[1]) + '</MainOrderCode>'
			cXMLRet += '   		<MainOrderInternalId>' 		+ cOSId + '</MainOrderInternalId>'
			cXMLRet += '   		<ProjectInternalId>'			+ ''				+ '</ProjectInternalId>'
			cXMLRet += '   		<TaskInternalId>'				+ ''				+ '</TaskInternalId>'
			cXMLRet += '   		<Observation>'	   			+ If(lMemory,M->C1_OBS,SC1->C1_OBS) + '</Observation>'
			cXMLRet += '   		<ListOfApportionRequestItem>'
			cXMLRet += '   		</ListOfApportionRequestItem>'
			cXMLRet += '	</RequestItem>'
			cXMLRet += '</ListOfRequestItem>'
			
			cXMLRet += '<ListOfApportionRequest>'
			cXMLRet += '</ListOfApportionRequest>'
			
			cXMLRet += '</BusinessContent>'
//			cXMLRet += '</BusinessMessage>'
			
			lRet := .T.
			
		ElseIf cTable == "SCP"
			
			If lMemory
				cInternalId := cEmpAnt+'|'+M->CP_FILIAL + '|' + M->CP_NUM +'|'+'SA'
			Else
				cInternalId := cEmpAnt+'|'+SCP->CP_FILIAL + '|' + SCP->CP_NUM +'|'+'SA'
			EndIf
			
			cSolInterId	:= RetUserID(lMemory) // Retorna UserRequesterInternalId
			
			cOSId := cEmpAnt+'|'+NGTROCAFILI("STJ",If(lMemory,M->CP_FILIAL,SCP->CP_FILIAL)) + "|"  + SubStr(If(lMemory,M->CP_OP,SCP->CP_OP),1,TAMSX3("TJ_ORDEM")[1]) +'|'+'OS'
			
//			cXMLRet := '<BusinessMessage>'
			
			cXMLRet += FWEAIBusEvent( "REQUEST", nEvent, { { "InternalId", cInternalId } } )
			
			cXMLRet += '<BusinessContent>'
			
			cXMLRet += '	<Code>'              			+ If(lMemory,M->CP_NUM,SCP->CP_NUM) + '</Code>'
			cXMLRet += '	<InternalId>'        			+ cInternalId 				+ '</InternalId>'
			cXMLRet += '	<Number>'            			+ If(lMemory,M->CP_NUM,SCP->CP_NUM) + '</Number>'
			cXMLRet += '	<Type>'              			+ '001' 					+ '</Type>'
			cXMLRet += '	<CompanyId>'         			+ cEmpAnt 					+ '</CompanyId>'
			cXMLRet += '	<BranchId>'          			+ cFilAnt 					+ '</BranchId>'
			cXMLRet += '	<CompanyInternalId>' 			+ cEmpAnt + '|' + cFilAnt 	+ '</CompanyInternalId>'
			cXMLRet += '	<UserRequesterCode>'  			+ If(lMemory,M->CP_SOLICIT,SCP->CP_SOLICIT) + '</UserRequesterCode>'
			cXMLRet += '	<UserRequesterInternalId>'  	+ cSolInterId	 			+  '</UserRequesterInternalId>'
			cXMLRet += '	<Series>'              			+ '' 						+ '</Series>'
			cXMLRet += '	<RegisterDateTime>'  			+ FWTimeStamp ( 3, If(lMemory,M->CP_EMISSAO,SCP->CP_EMISSAO), '00:00:00' ) + '</RegisterDateTime>'
			cXMLRet += '	<DeliveryDateTime>'  			+ '' 						+ '</DeliveryDateTime>'
			cXMLRet += '	<AbatementDateTime>' 			+ '' 						+ '</AbatementDateTime>'
			cXMLRet += '	<PaymentConditionInternalId>' + '' 						+ '</PaymentConditionInternalId>'
			cXMLRet += '	<ProjectInternalId>' 			+ '' 						+ '</ProjectInternalId>'
			cXMLRet += '	<MainOrderCode>'     			+ SubStr(If(lMemory,M->CP_OP,SCP->CP_OP),1,TAMSX3("TJ_ORDEM")[1]) + '</MainOrderCode>'
			cXMLRet += '	<MainOrderInternalId>' 			+ cOSId + '</MainOrderInternalId>'
			cXMLRet += '	<Observation>'	   				+ If(lMemory,M->CP_OBS,SCP->CP_OBS) + '</Observation>'
			
			cXMLRet += '<ListOfRequestItem>'

			// Agrega tag de request item para o corpo da mensagem
			If SuperGetMV( "MV_NGMNTAS",.F.,"2" ) == "1" // caso aglutinação de SA
				If !lMemory
					cNumSA := SCP->CP_NUM
					NGIFDBSEEK( "SCP",SCP->CP_NUM,01,.F. ) // Garante que ele irá 
					While !EoF() .And. SCP->( CP_FILIAL+CP_NUM ) == xFilial( "SCP" ) + cNumSA
	
						cProduto := NGMURetIns(cTipInsumo, SCP->CP_PRODUTO) // Retorna Produto
						cProduto := IntProExt(/*cEmpresa*/,/*cFilial*/,cProduto)[2]
						
						cInternalId := cEmpAnt+'|'+xFilial("SCP") + '|' + SCP->CP_NUM + '|' + SCP->CP_ITEM + '|' + SCP->CP_LOCAL
						
						fReqItem( @cXMLRet )
						NGDBSELSKIP( "SCP" )
	
					End While
				Else
					cNumSA := M->CP_NUM
	
					cProduto := NGMURetIns(cTipInsumo, M->CP_PRODUTO) // Retorna Produto
					cProduto := IntProExt(/*cEmpresa*/,/*cFilial*/,cProduto)[2]
					
					cInternalId := cEmpAnt+'|'+xFilial("SCP") + '|' + M->CP_NUM + '|' + M->CP_ITEM + '|' + M->CP_LOCAL
					
					fReqItem( @cXMLRet )
					
				EndIf
			Else // Caso sem aglutinação
	
				cProduto := NGMURetIns(cTipInsumo, If(lMemory,M->CP_PRODUTO,SCP->CP_PRODUTO)) // Retorna Produto
		
				cProduto := IntProExt(/*cEmpresa*/,/*cFilial*/,cProduto)[2]
			
				fReqItem( @cXMLRet )
			EndIf

			cXMLRet += '</ListOfRequestItem>'
			
			cXMLRet += '<ListOfApportionRequest>'
			cXMLRet += '</ListOfApportionRequest>'
			cXMLRet += '</BusinessContent>'
//			cXMLRet += '</BusinessMessage>'
			
			lRet := .T.
			
		EndIf
		
	EndIf
	
	//ajusta o XML pois com o caracter < o parser espera uma tag XML
	cXmlRet := StrTran(cXmlRet,'< --',':::')
	
	//Ponto de entrada para alteração do XML
	If ExistBlock("NGMUPE01")
   		cXMLRet := ExecBlock("NGMUPE01",.F.,.F.,{cXmlRet, lRet, "NGMUReques" ,1})
	Endif	
	
Return { lRet , cXmlRet }

//---------------------------------------------------------------------
/*/{Protheus.doc} RetUserID
Retorna ID do Solicitante em questao.
Utilizado para a tag UserRequesterInternalId.

@author Hugo Rizzo Pereira
@since 18/07/12
@version MP11
@return cInternalID ID formado a apatir dos dados do usuario do solicitante.
/*/
//---------------------------------------------------------------------
Static Function RetUserID(lMem)
	Local cInternalID := ""
	Local aArea := GetArea()
	
	PswOrder(2)
	If cTable == "SC1"
		PswSeek(If(lMem,M->C1_SOLICIT,SC1->C1_SOLICIT), .T.)
	ElseIf cTable == "SCP"
		PswSeek(If(lMem,M->CP_SOLICIT,SCP->CP_SOLICIT), .T.)
	EndIf
	aPswRet := PswRet(1)
	
	cInternalID := cEmpAnt+'|'+aPswRet[1,1] + '|' + aPswRet[1,2]
	
	RestArea(aArea)
Return cInternalID

//---------------------------------------------------------------------
/*/{Protheus.doc} fReqItem
Gera tag do requestitem

@author Pedro Soares
@since 22/10/2013
@version MP11
@return Nil: ever Nil
/*/
//---------------------------------------------------------------------

Static Function fReqItem( cXMLRet )

	cXMLRet += '	<RequestItem>'
		cXMLRet += '   		<Code>'						+ If(lMemory,M->CP_ITEM,SCP->CP_ITEM) 		+ '</Code>'
		cXMLRet += '   		<InternalId>'					+ cInternalId		+ '</InternalId>'
		//cXMLRet += '   		<ItemInternalId>'				+ NGTROCAFILI("SB1",If(lMemory,M->CP_FILIAL,SCP->CP_FILIAL)) + '|' + If(lMemory,M->CP_PRODUTO,SCP->CP_PRODUTO) + '</ItemInternalId>'
		cXMLRet += '   		<ItemInternalId>'				+ cProduto + '</ItemInternalId>'
		cXMLRet += '   		<ItemReferenceCode>'  		+ '' 	+ '</ItemReferenceCode>'
		//cXMLRet += '   		<UnitPrice>'					+ '0'				+ '</UnitPrice>' 
		cXMLRet += '   		<TotalPrice>'			   		+ '0'				+ '</TotalPrice>'
		cXMLRet += '   		<Quantity>'					+ cValToChar(If(lMemory,M->CP_QUANT,SCP->CP_QUANT)) + '</Quantity>'
		//cXMLRet += '   		<UnitOfMeasureInternalId>'	+ NGTROCAFILI("SAH",If(lMemory,M->CP_FILIAL,SCP->CP_FILIAL))+"|"+If(lMemory,M->CP_UM,SCP->CP_UM) + '</UnitOfMeasureInternalId>'
		cXMLRet += '   		<UnitOfMeasureInternalId>'	+ IntUndExt(/*cEmpresa*/,/*cFilial*/,+If(lMemory,M->CP_UM,SCP->CP_UM))[2] + '</UnitOfMeasureInternalId>'
		//cXMLRet += '   		<WarehouseInternalId>'		+ xFilial("NNR")+"|"+If(lMemory,M->CP_LOCAL,SCP->CP_LOCAL) + '</WarehouseInternalId>'
		cXMLRet += '   		<WarehouseInternalId>'		+ IntLocExt(/*cEmpresa*/,/*cFilial*/,If(lMemory,M->CP_LOCAL,SCP->CP_LOCAL))[2] + '</WarehouseInternalId>'
		cXMLRet += '   		<DeliveryDateTime>'			+ FWTimeStamp ( 3, If(lMemory,M->CP_DATPRF,SCP->CP_DATPRF), Time() ) + '</DeliveryDateTime>'
		//cXMLRet += '   		<CostCenterInternalId>'		+ NGTROCAFILI("CTT",If(lMemory,M->CP_FILIAL,SCP->CP_FILIAL))+"|"+If(lMemory,M->CP_CC,SCP->CP_CC) + '</CostCenterInternalId>'
		cXMLRet += '   		<CostCenterInternalId>'		+ IntCusExt(/*cEmpresa*/,/*cFilial*/,If(lMemory,M->CP_CC,SCP->CP_CC))[2] + '</CostCenterInternalId>'
		cXMLRet += '   		<AccountantAcountInternalId>'	+ '' 				+ '</AccountantAcountInternalId>'
		cXMLRet += '   		<MainOrderCode>'				+ SubStr(If(lMemory,M->CP_OP,SCP->CP_OP),1,TAMSX3("TJ_ORDEM")[1]) 		+ '</MainOrderCode>'
		cXMLRet += '   		<MainOrderInternalId>' 		+ cOSId + '</MainOrderInternalId>'
		cXMLRet += '   		<ProjectInternalId>'			+ ''				+ '</ProjectInternalId>'
		cXMLRet += '   		<TaskInternalId>'				+ ''				+ '</TaskInternalId>'
		cXMLRet += '   		<Observation>'	   			+ If(lMemory,M->CP_OBS,SCP->CP_OBS) + '</Observation>'
		cXMLRet += '   		<ListOfApportionRequestItem>'
		cXMLRet += '   		</ListOfApportionRequestItem>'
	cXMLRet += '	</RequestItem>'

Return Nil