#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWADAPTEREAI.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "TURIDEF.CH"
//==========================================================================================
/*/{Protheus.doc} TURI034

Função de integração do Registro de Venda
Mensagem Única - SaleRegistry

@sample	TURI034(cXml, cTypeTrans, cTypeMessage)

@param		cXml - O XML recebido pelo EAI Protheus
			cType - Tipo de transação
				0 - para mensagem sendo recebida (DEFINE TRANS_RECEIVE)
				1 - para mensagem sendo enviada (DEFINE TRANS_SEND) 
			cTypeMessage - Tipo da mensagem do EAI
				20 - Business Message (DEFINE EAI_MESSAGE_BUSINESS)
				21 - Response Message (DEFINE EAI_MESSAGE_RESPONSE)
				22 - Receipt Message (DEFINE EAI_MESSAGE_RECEIPT)
				23 - WhoIs Message (DEFINE EAI_MESSAGE_WHOIS)

@return		lRet - Variável lógica, indicando se o processamento foi executado com sucesso (.T.) ou não (.F.) 
			cXMLRet - String com o XML de retorno

@author 	Jacomo Lisa
@since		28/09/2015
@version 	P12
/*/
//==========================================================================================
Function TURI034(cXml, nTypeTrans, cTypeMessage)
Local lRet          := .T.
Local cEvent        := "upsert"
Local cAdapter      := "TURA034"
Local cMsgUnica     := "SaleRegistry"
Local cMarca        := "PROTHEUS"
Local cAlias        := "G3P"
Local cCampo        := "G3P_NUMID"
Local oXML          := tXMLManager():New()
Local oModel        := nil
Local oModelCab     := nil
Local oModelG3Q     := nil
Local oModelG3R     := nil
Local oModelG3S     := nil
Local oModelG3T     := nil
Local oModelG3U     := nil
Local oModelG3V     := nil
Local oModelG3W     := nil
Local oModelG3X     := nil
Local oModelG3Y     := nil
Local oModelG3Z     := nil
Local oModelG40     := nil
Local oModelG41     := nil
Local oModelG42     := nil
Local oModelG43     := nil
Local oModelG44     := nil
Local oModelG45     := nil
Local oModelG46     := nil
Local oModelG47     := nil
Local oModelG49     := nil
Local oModelG4A     := nil
Local oModelG4B     := nil
Local oModelG4D     := nil
Local oModelG4E     := nil
Local cBusiCont     := '/TOTVSMessage/BusinessMessage/BusinessContent'
Local cListReserv   := ''
Local nX,nI,nT,nZ,nA,nCont,nCont1,n1
Local lDelete       := .F.
Local aDetalhe      := nil
Local nOpc          := 0
//Variaveis do Xml
Local cXmlRet       := "" //Compõe o Corpo do XML
Local cXMLBus       := "" //Utilizada para o BusinessContent
Local cXmlLSale     := "" //Utilizada para List of Itens
Local cXmlSale      := "" //Utilizada para Itens
Local cXmlAux2      := "" //Utilizada para Itens

//Variaveis de controle
Local cCodeInt      := ""
Local cNumID        := ""
Local cSegment      := ""
Local cDtEmiss      := ""
Local cProcYear     := ""
Local cCliente      := ""
Local cLoja         := ""
Local cPosto        := ""
Local cObs          := ""
Local cDesc         := ""
Local cDtIni        := ""
Local cDtFim        := ""
Local cDestino      := ""
Local cAgente       := ""
Local cCodExt       := ""
Local cBlocked      := ""
Local cExtID        := ""
Local cIntID        := ""
Local aMldSeg       := { "G3T",'G3U','G3V','G3W','G3X','G3Y','G3Z','G40','G41','G42','G43' }
Local aVldChvExt    := {}
Local aMsgUnic      := nil
Local cCodOldUsr    := __cUserId
Local cCodVend      := ""
Local cForn         := ""
Local cForLj        := ""
Local cRForn        := ""
Local cRForLj       := ""
Local aPassenger    := {}
Local aDados        := nil
Local cErro         := ""
Local cMsgErro      := ""
Local aClient       := nil
Local aProd         := nil
Local aIntID        := {}
Local cThreadLog    := "Thr"+cValToChar(Randomize(0,100000))+"_"+ cValToChar( threadid() )
Local cTimeIni      := Time()


If Type("Inclui") == "U"
	Private Inclui := .F.
Endif
If nTypeTrans == TRANS_SEND
	oModel:=FwModelActive()

	If lDelete := oModel:GetOperation() == MODEL_OPERATION_DELETE
		cEvent := 'delete'
	EndIf

	cCliente	:= oModel:GetValue('G3P_FIELDS',"G3P_CLIENT"	)
	cLoja		:= oModel:GetValue('G3P_FIELDS',"G3P_LOJA"	)
	cCodeInt	:= AllTrim(oModel:GetValue('G3P_FIELDS',"G3P_NUMID"	))
	cSegNeg	:= AllTrim(oModel:GetValue('G3P_FIELDS',"G3P_SEGNEG"	))
	cProcYear	:= AllTrim(oModel:GetValue('G3P_FIELDS',"G3P_ANO"	))
	cPosto		:= AllTrim(oModel:GetValue('G3P_FIELDS',"G3P_POSTO"	))
	cObs		:= AllTrim(oModel:GetValue('G3P_FIELDS',"G3P_OBS"	))
	cDesc		:= AllTrim(oModel:GetValue('G3P_FIELDS',"G3P_DESCRI"	))
	cDestino	:= AllTrim(oModel:GetValue('G3P_FIELDS',"G3P_DESTIN"	))
	cAgente	:= AllTrim(oModel:GetValue('G3P_FIELDS',"G3P_AGENT"	))
	cCodExt	:= AllTrim(oModel:GetValue('G3P_FIELDS',"G3P_CODEX"	))
	cDtEmiss	:= TxDtStamp(oModel:GetValue('G3P_FIELDS',"G3P_EMISS"))
	cDtIni		:= TxDtStamp(oModel:GetValue('G3P_FIELDS',"G3P_DTINI"))//TxDtStamp -- Trasforma o Formato de "DD/MM/AAAA" para"AAA-MM-DD"
	cDtFim		:= TxDtStamp(oModel:GetValue('G3P_FIELDS',"G3P_DTFIM"))//TxDtStamp -- Trasforma o Formato de "DD/MM/AAAA" para"AAA-MM-DD"

	cIntID		:= TURXMakeId(cCodeInt,"G3P")
	cCustomer	:= IntCliExt(,,cCliente,cLoja)[2]//TURXMakeId(cCliente+"|"+cLoja+"|C","SA1")
	cPostoID	:= TURXMakeId(cPosto,"G3M",, oModel:GetValue('G3P_FIELDS',"G3P_FILPST"	))
	cAgenteID	:= TURXMakeId(cAgente,"G3H")

//Monta XML de Business Event de envio de mensagem unica
	cXMLRet := FWEAIBusEvent( cMsgUnica,oModel:GetOperation(), { { "InternalId", cIntID } } )


	cXMLBus :=	'<CompanyId>' + cEmpAnt + '</CompanyId>'
	cXMLBus +=	'<BranchId>' + cFilAnt + '</BranchId>'
	cXMLBus +=	'<CompanyInternalId>' + cEmpAnt + '|' + cFilAnt + '</CompanyInternalId>'
	cXMLBus +=	'<Code>'+cCodeInt+'</Code>'
	cXMLBus +=	'<InternalId>'+cIntID+'</InternalId>'
	cXMLBus +=	'<TradingProcess>'+cSegNeg+'</TradingProcess>'
	cXMLBus +=	'<IssueDate>'+cDtEmiss+'</IssueDate>'
	cXMLBus +=	'<ProcessYear>'+cProcYear+'</ProcessYear>'
	cXMLBus +=	'<CustomerCode>'+Alltrim(cCliente)+"|"+Alltrim(cLoja)+"|C"+'</CustomerCode>'
	cXMLBus +=	'<CustomerInternalId>'+cCustomer+'</CustomerInternalId>'
	cXMLBus +=	'<ServiceStationCode>'+cPosto+'</ServiceStationCode>'
	cXMLBus +=	'<ServiceStationInternalId>'+cPostoID+'</ServiceStationInternalId>'
	cXMLBus +=	'<Observation>'+_NoTags(cObs)+'</Observation>'
	cXMLBus +=	'<Description>' + _NoTags(cDesc) + '</Description>'
	cXMLBus +=	'<InitialDate>'+cDtIni+'</InitialDate>'
	cXMLBus +=	'<FinalDate>'+cDtFim+'</FinalDate>'
	cXMLBus +=	'<Destination>'+cDestino+'</Destination>'
	cXMLBus +=	'<TravelAgentCode>'+cAgente+'</TravelAgentCode>'
	cXMLBus +=	'<TravelAgentInternalId>'+cAgenteID+'</TravelAgentInternalId>'
	cXMLBus +=	'<ExternalSalesRegistryId>'+cCodExt+'</ExternalSalesRegistryId>'

	oModelG3Q := oModel:GetModel('G3Q_ITENS')
	If !oModelG3Q:isEmpty()
		cXmlLSale := ""
		For nX := 1 to oModelG3Q:Length()
			oModelG3Q:GoLine(nX)
			cXmlSale := ""
		
			cIdItem	:= AllTrim(oModelG3Q:GetValue('G3Q_IDITEM'))
			cNumSeq	:= AllTrim(oModelG3Q:GetValue('G3Q_NUMSEQ'))
			cSaleId	:= cIdItem + "|" + cNumSeq
			cIntItemID	:= cCodeInt + "|" + cSaleId
			cItemId	:= TurxMakeID( cIntItemID,'G3Q' )
		
			If lDelete .or. oModelG3Q:IsDeleted()
				CFGA070MNT( nil, 'G3Q', 'G3Q_IDITEM',nil,cItemId ,.T.)
			Endif
			
			If (lDelete .or. !oModelG3Q:IsDeleted()) .and. !Empty(oModelG3Q:GetValue('G3Q_OPERAC')) .and. ;
					!(oModelG3Q:GetValue('G3Q_OPERAC') $ '5,6' )
			 
				cClient	:= oModelG3Q:GetValue('G3Q_CLIENT'	)
				cLoja		:= oModelG3Q:GetValue('G3Q_LOJA'	)
				cProd		:= oModelG3Q:GetValue('G3Q_PROD'	)
				cOper		:= AllTrim(oModelG3Q:GetValue('G3Q_OPERAC'))
				cTpDoc		:= AllTrim(oModelG3Q:GetValue('G3Q_TPDOC'	))
				cDocOri	:= AllTrim(oModelG3Q:GetValue('G3Q_DOCORI'))
				cDoc		:= AllTrim(oModelG3Q:GetValue('G3Q_DOC'	))
				cConjug	:= AllTrim(oModelG3Q:GetValue('G3Q_CONJUG'))
				cTpEmiss	:= AllTrim(oModelG3Q:GetValue('G3Q_TPEMIS'))
				cDestino	:= AllTrim(oModelG3Q:GetValue('G3Q_DESTIN'))
				cFormaPgt	:= AllTrim(oModelG3Q:GetValue('G3Q_FORMPG'))
				cMoedaCli	:= AllTrim(oModelG3Q:GetValue('G3Q_MOEDCL'))
				cOrdem		:= AllTrim(oModelG3Q:GetValue('G3Q_ORDER'	))
				cItemOS	:= AllTrim(oModelG3Q:GetValue('G3Q_ITOS'	))
				cSolicit	:= AllTrim(oModelG3Q:GetValue('G3Q_SOLIC'	))
				cTxCamb	:= cValToChar(oModelG3Q:GetValue('G3Q_TXCAMB'	))
				cDtEmiss	:= TxDtStamp(oModelG3Q:GetValue('G3Q_EMISS'	))
				cDtSolicit	:= TxDtStamp(oModelG3Q:GetValue('G3Q_DTSOLI'	))
			//Itens de Venda
				cXmlSale += '<SaleItemCode>'+ cSaleId +'</SaleItemCode>'
				cXmlSale += '<SaleItemInternalId>'+cItemId+'</SaleItemInternalId>'
				cXmlSale += '<OperationType>'+cOper+'</OperationType>'
				cXmlSale += '<DocumentType>'+cTpDoc+'</DocumentType>'
				cXmlSale += '<OriginProcessNumber>'+cDocOri+'</OriginProcessNumber>'
				cXmlSale += '<ProcessNumber>'+cDoc+'</ProcessNumber>'
				cXmlSale += '<ConjugateAmount>'+cConjug+'</ConjugateAmount>'
				cXmlSale += '<IssueDate>'+cDtEmiss+'</IssueDate>'
				cXmlSale += '<BroadcastTypeCode>'+TurxMakeID(cTpEmiss,'G5O')+'</BroadcastTypeCode>'
				cXmlSale += '<BroadcastTypeInternalId>'+TurxMakeID(cTpEmiss,'G5O')+'</BroadcastTypeInternalId>'
				cXmlSale += '<CustomerCode>'+Alltrim(cClient)+'|'+Alltrim(cLoja)+'|C'+'</CustomerCode>'
				cXmlSale += '<CustomerInternalId>'+IntCliExt(,,cClient,cLoja)[2]+'</CustomerInternalId>'
				cXmlSale += '<ItemCode>'+Alltrim(cProd)+'</ItemCode>'
				cXmlSale += '<ItemInternalId>'+IntProExt(,,cProd)[2]+'</ItemInternalId>'
				cXmlSale += '<Destination>'+cDestino+'</Destination>'
				cXmlSale += '<PaymentFormCode>'+TurxMakeID(cFormaPgt,'G3N')+'</PaymentFormCode>'
				cXmlSale += '<PaymentFormInternalId>'+TurxMakeID(cFormaPgt,'G3N')+'</PaymentFormInternalId>'
				cXmlSale += '<TravelCurrencyCode>'+cMoedaCli+'</TravelCurrencyCode>'
				cXmlSale += '<TravelCurrencyInternalId>'+TurxMakeID(cMoedaCli,'G5T')+'</TravelCurrencyInternalId>'
				cXmlSale += '<Exchange>'+cTxCamb+'</Exchange>'
				cXmlSale += '<RequestInternalId>'+TurxMakeID(cSolicit,"SU5")+'</RequestInternalId>'
				cXmlSale += '<RequestDate>'+cDtSolicit+'</RequestDate>'
				cXmlSale += '<ServiceOrder>'+cOrdem+'</ServiceOrder>'
				cXmlSale += '<ServiceOrderItem>'+cItemOS+'</ServiceOrderItem>'
			
			//----------------------------------------------------------------------------------------------------------------------
				cCard := ""
				oModelG4D	:= oModel:GetModel('G4D_ITENS')
				If !oModelG4D:isEmpty()
					For nI := 1 to oModelG4D:Length()
						oModelG4D:GoLine(nI)
						cSeq	:= Alltrim(oModelG4D:GetValue('G4D_SEQ'	))
						cSeqID	:= TurXMakeID(cIntItemID+ "|" + cSeq ,'G4D')
								
						If (lDelete .or. !oModelG4D:IsDeleted()) .AND. !EMPTY(oModelG4D:GetValue('G4D_PROPRI'))
						
							cOwner		:= Alltrim(oModelG4D:GetValue('G4D_PROPRI'	))
							cCodCard	:= Alltrim(oModelG4D:GetValue('G4D_CODCAR'	))
							cNumCard	:= Alltrim(oModelG4D:GetValue('G4D_NUMCAR'	))
							cCodBan		:= Alltrim(oModelG4D:GetValue('G4D_CODBAN'	))
							cTitular	:= Alltrim(oModelG4D:GetValue('G4D_TITULA'	))
							cMesVal		:= Alltrim(oModelG4D:GetValue('G4D_MESVAL'	))
							cAnoVal		:= Alltrim(oModelG4D:GetValue('G4D_ANOVAL'	))
							cQtdParc	:= cValToChar(oModelG4D:GetValue('G4D_QTDPAR'	))
							cNSU		:= Alltrim(oModelG4D:GetValue('G4D_NSU'	))
							cDtOpera	:= TxDtStamp(oModelG4D:GetValue('G4D_DTOPER'	))

							cCard += '<PaymentCreditCard>'
							cCard +=	'<SequenceCode>'+cSeq+ '</SequenceCode>'
							cCard +=	'<SequenceInternalId>'+cSeqID+ '</SequenceInternalId>'
							cCard +=	'<Owner>'+cOwner+'</Owner>'
							cCard +=	'<CardCode>'+cCodCard+ '</CardCode>'
							cCard +=	'<CardInternalId>'+TurXMakeID(cCodCard,If(cOwner == "1",'G3J','G3D'))+ '</CardInternalId>'
							cCard +=	'<CardNumber>'+cNumCard+ '</CardNumber>'
							cCard +=	'<CardCompany>' + cCodBan + '</CardCompany>'
							cCard +=	'<CardOwnerName>'+cTitular+ '</CardOwnerName>'
							cCard +=	'<CardExpiringMonth>'+cMesVal+ '</CardExpiringMonth>'
							cCard +=	'<CardExpiringYear>'+cAnoVal+ '</CardExpiringYear>'
							cCard +=	'<InstallmentsAmount>'+cQtdParc+ '</InstallmentsAmount>'
							cCard +=	'<ApprovalCode>'+cNSU+ '</ApprovalCode>'
							cCard +=	'<TransactionDate>'+cDtOpera+ '</TransactionDate>'
							cCard += '</PaymentCreditCard>'

						Endif
						If lDelete  .or. oModelG4D:IsDeleted()
							CFGA070MNT( nil, 'G4D', 'G4D_SEQ',nil, cSeqID ,.T.)
						Endif
					
					Next
					If !Empty(cCard)
						cXmlSale += '<ListOfPaymentCreditCard>'+cCard+'</ListOfPaymentCreditCard>'
					Endif
				Endif
			//----------------------------------------------------------------------------------------------------------------------
				cApport		:= ""
				oModelG4A	:= oModel:GetModel('G4A_ITENS')
				If !oModelG4A:isEmpty()
					For nI := 1 to oModelG4A:Length()
						oModelG4A:GoLine(nI)
						If (lDelete .or. !oModelG4A:IsDeleted()) .and. !Empty(oModelG4A:GetValue('G4A_PERRAT'))
							cEntities	:= Alltrim(oModelG4A:GetValue('G4A_TPENT'))
							cLjEntit	:= oModelG4A:GetValue('G4A_LOJA')
							cItemCod	:= Alltrim(oModelG4A:GetValue('G4A_ITEM'))
							cPerc		:= cValToChar(oModelG4A:GetValue('G4A_PERRAT'))
							cEntitItem	:= If(!Empty(cItemCod),TurXMakeID(cCliente + "|" + cLoja + "|" + cEntities + "|" + cItemCod, "G3G"),"")
						
							cApport +=	'<Apportionment>'
							cApport +=		'<AdditionalEntityTypeCode>'+cEntities+'</AdditionalEntityTypeCode>'
							cApport +=		'<AdditionalEntityTypeInternalId>'+TurXMakeID(cEntities,'G3E')+'</AdditionalEntityTypeInternalId>'
							cApport += 	'<ReferenceStoreCode>'+FwFldGet('G3P_CLIENT')+"|"+cLjEntit+"|C"+'</ReferenceStoreCode>'
							cApport += 	'<ReferenceStoreInternalId>'+IntCLiExt(,,FwFldGet('G3P_CLIENT'),cLjEntit)[2]+'</ReferenceStoreInternalId>'
							cApport += 	'<AdditionalEntityItemCode>'+Alltrim(cItemCod)+'</AdditionalEntityItemCode>'
							cApport += 	'<AdditionalEntityItemInternalId>'+cEntitItem+'</AdditionalEntityItemInternalId>'
							cApport += 	'<Percentage>'+cPerc+'</Percentage>'
							cApport +=	'</Apportionment>'
						Endif
					
					Next
					If !Empty(cApport)
						cXmlSale += '<ListOfApportionment>'+cApport+'</ListOfApportionment>'
					Endif
				Endif
			//----------------------------------------------------------------------------------------------------------------------
				cDocReserv	:= ""
				oModelG3R	:= oModel:GetModel('G3R_ITENS')
				If !oModelG3R:isEmpty()
					For nI := 1 to oModelG3R:Length()
						oModelG3R:GoLine(nI)
						If (lDelete .or. !oModelG3R:IsDeleted()) .and. !Empty(oModelG3R:GetValue('G3R_FORNEC'))
							cForn		:= oModelG3R:GetValue('G3R_FORNEC'	)
							cForLj		:= oModelG3R:GetValue('G3R_LOJA'	)
							cDestino	:= Alltrim(oModelG3R:GetValue('G3R_DESTIN'	))
							cPosto		:= Alltrim(oModelG3R:GetValue('G3R_POSTOR'	))
							cPCC		:= Alltrim(oModelG3R:GetValue('G3R_PCC'		))
							cFornRep	:= oModelG3R:GetValue('G3R_FORREP'	)
							cForLjRep	:= oModelG3R:GetValue('G3R_LOJREP'	)
							cMoeda		:= Alltrim(oModelG3R:GetValue('G3R_MOEDA'	))
							cAgEmis	:= Alltrim(oModelG3R:GetValue('G3R_AGEMIS'	))
							cAgRese	:= Alltrim(oModelG3R:GetValue('G3R_AGRESE'	))
							cTourCD	:= Alltrim(oModelG3R:GetValue('G3R_TOURCD'	))
							cObs		:= Alltrim(oModelG3R:GetValue('G3R_OBS'		))
							cSisOri	:= Alltrim(oModelG3R:GetValue('G3R_SISORI'	))
							cLocGDS	:= Alltrim(oModelG3R:GetValue('G3R_LOCGDS'	))
							cDtConf	:= TxDtStamp(oModelG3R:GetValue('G3R_DTCONF'	))
							cFormCF	:= Alltrim(oModelG3R:GetValue('G3R_FORMCF'	))
							cIdConf	:= Alltrim(oModelG3R:GetValue('G3R_IDCONF'	))
						
							cDocReserv +=	'<BookingDocument>'
							cDocReserv +=		'<DocumentCode>'+cSaleId+'</DocumentCode>'
							cDocReserv += 	'<DocumentInternalId>'+cItemId+'</DocumentInternalId>'
							cDocReserv += 	'<ProductVendorCode>'+cForn+"|"+cForLj+"|F"+'</ProductVendorCode>'
							cDocReserv += 	'<ProductVendorInternalId>'+IntForExt(,,cForn,cForLj)[2]+'</ProductVendorInternalId>'
							cDocReserv += 	'<Destination>'+cDestino+'</Destination>'
							cDocReserv +=		'<ServiceStationCode>'+cPosto+'</ServiceStationCode>'
							cDocReserv +=		'<ServiceStationInternalId>'+TURXMakeId(cPosto,"G3M")+'</ServiceStationInternalId>'
							cDocReserv += 	'<ServiceStationPCC>'+cPCC+'</ServiceStationPCC>'
							cDocReserv += 	'<ReportVendorCode>'+If(!Empty(cFornRep+cForLjRep),cFornRep+"|"+cForLjRep+"|F","")+'</ReportVendorCode>'
							cDocReserv += 	'<ReportVendorInternalId>'+If(!Empty(cFornRep+cForLjRep),IntForExt(,,cFornRep,cForLjRep)[2],"")+'</ReportVendorInternalId>'
							cDocReserv += 	'<TravelCurrencyCode>'+cMoeda+'</TravelCurrencyCode>'
							cDocReserv += 	'<TravelCurrencyInternalId>'+TurXMakeID(cMoeda,'G5T')+'</TravelCurrencyInternalId>'
							cDocReserv +=		'<EmissionAgentCode>'+cAgEmis+'</EmissionAgentCode>'
							cDocReserv +=		'<EmissionAgentInternalId>'+TurXMakeID(cAgEmis,'G3H')+'</EmissionAgentInternalId>'
							cDocReserv += 	'<BookingAgentCode>'+cAgRese+'</BookingAgentCode>'
							cDocReserv += 	'<BookingAgentInternalId>'+TurXMakeID(cAgRese,'G3H')+'</BookingAgentInternalId>'
							cDocReserv += 	'<TourCode>'+cTourCD+'</TourCode>'
							cDocReserv += 	'<BookingObservations>'+_NoTags(cObs)+'</BookingObservations>'
							cDocReserv +=		'<FrontSystemCode>'+cSisOri+'</FrontSystemCode>'
							cDocReserv +=		'<FrontSystemInternalId>'+TurXMakeID(cSisOri,'G4K')+'</FrontSystemInternalId>'
							cDocReserv += 	'<GDSLocator>'+cLocGDS+'</GDSLocator>'
							cDocReserv += 	'<BookingConfirmationDate>'+cDtConf+'</BookingConfirmationDate>'
							cDocReserv += 	'<BookingConfirmationType>'+cFormCF+'</BookingConfirmationType>'
							cDocReserv +=		'<BookingConfirmationCode>'+cIdConf+'</BookingConfirmationCode>'
						//-----------------------------------------------------------------------------------------
							cFares := ""
							oModelG44	:= oModel:GetModel('G44_ITENS')
							If !oModelG44:isEmpty()
								If (lDelete .or. !oModelG44:IsDeleted()) .and. !Empty(oModelG44:GetValue('G44_TPTAR'))
									cForMoe	:= Alltrim(oModelG44:GetValue('G44_MOEDFO'	))
									cTarifa	:= Alltrim(oModelG44:GetValue('G44_BASTAR'	))
									cTpTar	:= Alltrim(oModelG44:GetValue('G44_TPTAR'	))
									cBase	:= cValToChar(oModelG44:GetValue('G44_TARBAS'	))
									cTxCamb	:= cValToChar(oModelG44:GetValue('G44_TXCAMB'	))
									cMenor	:= cValToChar(oModelG44:GetValue('G44_MENOR'	))
									cMaior	:= cValToChar(oModelG44:GetValue('G44_MAIOR'	))
									cCheia	:= cValToChar(oModelG44:GetValue('G44_CHEIA'	))
									cPublic	:= cValToChar(oModelG44:GetValue('G44_PUBLIC'	))
									cOport	:= cValToChar(oModelG44:GetValue('G44_OPORTU'	))
									cEarly	:= cValToChar(oModelG44:GetValue('G44_EARLY'	))
									cLate	:= cValToChar(oModelG44:GetValue('G44_LATE'	))
									cPlalim	:= cValToChar(oModelG44:GetValue('G44_PLALIM'	))
								
								
									cFares += '<Fares>'
									cFares += 	'<TravelCurrencyCode>'+cForMoe+'</TravelCurrencyCode>'
									cFares += 	'<TravelCurrencyInternalId>'+TurXMakeID(cForMoe,'G5T')+'</TravelCurrencyInternalId>'
									cFares += 	'<BaseFare>'+cTarifa+'</BaseFare>'
									cFares += 	'<FareType>'+cTpTar+'</FareType>'
									cFares +=	'<BaseFareValue>'+cBase+'</BaseFareValue>'
									cFares += 	'<Exchange>'+cTxCamb+'</Exchange>'
									cFares += 	'<MinorFareValue>'+cMenor+'</MinorFareValue>'
									cFares += 	'<MaxFareValue>'+cMaior+'</MaxFareValue>'
									cFares +=	'<FullFareValue>'+cCheia+'</FullFareValue>'
									cFares += 	'<NoDealFareValue>'+cPublic+'</NoDealFareValue>'
									cFares += 	'<OpportunityFareValue>'+cOport+'</OpportunityFareValue>'
									cFares += 	'<EarlyCheckinFareValue>'+cEarly+'</EarlyCheckinFareValue>'
									cFares += 	'<LateCheckoutFareValue>'+cLate+'</LateCheckoutFareValue>'
									cFares += 	'<FoodServiceFareValue>'+cPlalim+'</FoodServiceFareValue>'
									cFares += '</Fares>'
								Endif
							Endif
							If !Empty(cFares)
								cDocReserv += cFares
							Endif
						//-----------------------------------------------------------------------------------------
							cQuoted	:= ""
							oModelG45	:= oModel:GetModel('G45_ITENS')
							If !oModelG45:isEmpty()
								For nT := 1 to oModelG45:Length()
									oModelG45:GoLine(nT)
									cSeq	:= Alltrim(oModelG45:GetValue('G45_SEQ'	))
									cSeqID	:= TurXMakeID(cIntItemID+ "|" + cSeq ,'G3C')
									
									If (lDelete .or. !oModelG45:IsDeleted()) .and. !Empty(oModelG45:GetValue('G45_CODCIA'))
										cCodCia	:= Alltrim(oModelG45:GetValue('G45_CODCIA'	))
										cAeroOri:= Alltrim(oModelG45:GetValue('G45_AERORI'	))
										cAeroDes:= Alltrim(oModelG45:GetValue('G45_AERDES'	))
										cHrFim	:= Alltrim(oModelG45:GetValue('G45_HRFIM'	))
										cQtdCon	:= cValToChar(oModelG45:GetValue('G45_QTDCON'	))
										cQtdEsc	:= cValToChar(oModelG45:GetValue('G45_QTDESC'	))
										cMoeda	:= Alltrim(oModelG45:GetValue('G45_MOEDTC'	))
										cTarifa	:= cValToChar(oModelG45:GetValue('G45_TARIFA'	))
										cTaxa	:= cValToChar(oModelG45:GetValue('G45_TAXA'	))
									
										cQuoted +=	'<QuotedFares>'
										cQuoted +=		'<QuotedFareCode>' + cSeq + '</QuotedFareCode>'
										cQuoted +=		'<QuotedFareInternalId>'+cSeqID+'</QuotedFareInternalId>'
										cQuoted +=		'<AirlineShortName>'+cCodCia+'</AirlineShortName>'
										cQuoted +=		'<AirportOriginCode>'+cAeroOri+'</AirportOriginCode>'
										cQuoted +=		'<AirportOriginInternalId>'+TurXMakeID(cAeroOri,'G3B')+'</AirportOriginInternalId>'
										cQuoted +=		'<AirportDestinyCode>'+cAeroDes+'</AirportDestinyCode>'
										cQuoted +=		'<AirportDestinyInternalId>'+TurXMakeID(cAeroDes,'G3B')+'</AirportDestinyInternalId>'
										cQuoted +=		'<DepartureTime>'+cHrFim+'</DepartureTime>'
										cQuoted +=		'<ConnectionsAmount>'+cQtdCon+'</ConnectionsAmount>'
										cQuoted +=		'<ScalesAmount>'+cQtdEsc+'</ScalesAmount>'
										cQuoted +=		'<TravelCurrencyCode>'+cMoeda+'</TravelCurrencyCode>'
										cQuoted +=		'<TravelCurrencyInternalId>'+TurXMakeID(cMoeda,'G5T')+'</TravelCurrencyInternalId>'
										cQuoted +=		'<FareValue>'+cTarifa+'</FareValue>'
										cQuoted +=		'<TaxValue>'+cTaxa+'</TaxValue>'
										cQuoted +=	'</QuotedFares>'
									Endif
									If lDelete  .or. oModelG45:IsDeleted()
										CFGA070MNT( nil, 'G45', 'G45_SEQ',nil, cSeqID ,.T.)
									Endif
		
								Next
							Endif
							If !Empty(cQuoted)
								cDocReserv += '<ListOfQuotedFares>'+cQuoted+'</ListOfQuotedFares>'
							Endif
						
						//-----------------------------------------------------------------------------------------
							cRates		:= ""
							oModelG46	:= oModel:GetModel('G46_ITENS')
							If !oModelG46:isEmpty()
								For nT := 1 to oModelG46:Length()
									oModelG46:GoLine(nT)
									cSeq	:= Alltrim(oModelG46:GetValue('G46_SEQTAX'))
									cSeqID := TurXMakeID(cIntItemID+"|"+cSeq,"G46")
						
									If (lDelete .or. !oModelG46:IsDeleted()) .and. !Empty(oModelG46:GetValue('G46_EMISS'))
										cCodTx	:= Alltrim(oModelG46:GetValue('G46_CODTX'))
										cValor	:= cValToChar(oModelG46:GetValue('G46_VLBASE'))
										cMoeda	:= Alltrim(oModelG46:GetValue('G46_MOEDFO'))
										cTxCamb	:= cValToChar(oModelG46:GetValue('G46_TXCAMB'))
										cObs	:= Alltrim(oModelG46:GetValue('G46_OBS'))
										cDtEmiss:= TxDtStamp(oModelG46:GetValue('G46_EMISS'))
										cRates += '<Rates>'
										cRates += 	'<RatesCode>'+cSeq+'</RatesCode>'
										cRates += 	'<RatesInternalId>'+cSeqID+'</RatesInternalId>'
										cRates += 	'<IssueDate>'+cDtEmiss+'</IssueDate>'
										cRates += 	'<TravelRatesCode>'+cCodTx+'</TravelRatesCode>'
										cRates += 	'<TravelRatesInternalId>'+TurXMakeID(cCodTx,"G3A")+'</TravelRatesInternalId>'
										cRates += 	'<Value>'+cValor+'</Value>'
										cRates += 	'<TravelCurrencyCode>'+cMoeda+'</TravelCurrencyCode>'
										cRates += 	'<TravelCurrencyInternalId>'+TurXMakeID(cMoeda,'G5T')+'</TravelCurrencyInternalId>'
										cRates += 	'<Exchange>'+cTxCamb+'</Exchange>'
										cRates += 	'<Observations>'+_NoTags(cObs)+'</Observations>'
										cRates += '</Rates>'
									Endif
									If lDelete  .or. oModelG46:IsDeleted()
										CFGA070MNT( nil, 'G46', 'G46_SEQTAX', nil , cSeqID ,.T.)
									Endif
							
								Next
							Endif
							If !Empty(cRates)
								cDocReserv += '<ListOfRates>'+cRates+'</ListOfRates>'
							Endif
						
						//-----------------------------------------------------------------------------------------
							cExtraTp	:= ""
							oModelG47	:= oModel:GetModel('G47_ITENS')
							If !oModelG47:isEmpty()
								For nT := 1 to oModelG47:Length()
									oModelG47:GoLine(nT)
									cSeq	:= Alltrim(oModelG47:GetValue('G47_SEQ'	))
									cSeqID := TurXMakeID(cIntItemID+"|"+cSeq,"G47")
									If (lDelete .or. !oModelG47:IsDeleted()) .and. !Empty(oModelG47:GetValue('G47_EMISS'))
										cDtEmiss:= TxDtStamp(oModelG47:GetValue('G47_EMISS'))
										cExtra	:= Alltrim(oModelG47:GetValue('G47_EXTRA'	))
										cMoeda	:= Alltrim(oModelG47:GetValue('G47_MOEDFO'	))
										cTxCamb	:= cValToChar(oModelG47:GetValue('G47_TXCAMB'	))
										cVlUnit	:= cValToChar(oModelG47:GetValue('G47_VLUNIT'	))
										cQtd	:= cValToChar(oModelG47:GetValue('G47_QUANT'	))
										cTotFor	:= cValToChar(oModelG47:GetValue('G47_TOTFOR'	))
										cObs	:= Alltrim(oModelG47:GetValue('G47_OBS'	))
										cExtraTp += '<Extras>'
										cExtraTp += 	'<ExtrasCode>'+cSeq+'</ExtrasCode>'
										cExtraTp += 	'<ExtrasInternalId>'+cSeqID+'</ExtrasInternalId>'
										cExtraTp += 	'<IssueDate>'+cDtEmiss+'</IssueDate>'
										cExtraTp += 	'<Description>'+cExtra+'</Description>'
										cExtraTp += 	'<TravelCurrencyCode>'+cMoeda+'</TravelCurrencyCode>'
										cExtraTp += 	'<TravelCurrencyInternalId>'+TurXMakeID(cMoeda,'G5T')+'</TravelCurrencyInternalId>'
										cExtraTp += 	'<Exchange>'+cTxCamb+'</Exchange>'
										cExtraTp += 	'<UnitaryValue>'+cVlUnit+'</UnitaryValue>'
										cExtraTp += 	'<Quantity>'+cQtd+'</Quantity>'
										cExtraTp += 	'<AmountValue>'+cTotFor+'</AmountValue>'
										cExtraTp += 	'<Observations>'+_NoTags(cObs)+'</Observations>'
										cExtraTp += '</Extras>'
									Endif
									If lDelete  .or. oModelG47:IsDeleted()
										CFGA070MNT( nil, 'G47', 'G47_SEQ',nil , cSeqID ,.T.)
									Endif
								Next
							Endif
							If !Empty(cExtraTp)
								cDocReserv += '<ListOfExtras>'+cExtraTp+'</ListOfExtras>'
							Endif
						
						//-----------------------------------------------------------------------------------------
							cImposto := ""
						
							oModelG49	:= oModel:GetModel('G49_ITENS')
							If !oModelG47:isEmpty()
								For nT := 1 to oModelG49:Length()
									oModelG49:GoLine(nT)
									cSeq	:= AllTrim(oModelG49:GetValue('G49_SEQ'))
									cSeqID := TurXMakeID(cIntItemID+"|"+cSeq,"G49")
							
									If (lDelete .or. !oModelG49:IsDeleted()) .and. !Empty(oModelG49:GetValue('G49_CODIMP'))
								
										cCodImp	:= AllTrim(oModelG49:GetValue('G49_CODIMP'))
										cDesc	:= AllTrim(oModelG49:GetValue('G49_DESIMP'))
										cMoeda	:= AllTrim(oModelG49:GetValue('G49_MOEDA'))
										cBaseVl	:= cValToChar(oModelG49:GetValue('G49_BASE'))
										cAliq	:= cValToChar(oModelG49:GetValue('G49_ALIQ'))
										cValor	:= cValToChar(oModelG49:GetValue('G49_VALOR'))
								
										cImposto += '<Taxes>'
										cImposto +=		'<TravelTaxCode>' + cSeq + '</TravelTaxCode>'
										cImposto +=		'<TravelTaxInternalId>' + cSeqID + '</TravelTaxInternalId>'
										cImposto +=		'<TaxCode>' +cCodImp+ '</TaxCode>'
										cImposto +=		'<TaxInternalId>' + TurXMakeID(cCodImp,'G5R') + '</TaxInternalId>'
										cImposto +=		'<Description>' +cDesc+ '</Description>'
										cImposto +=		'<TravelCurrencyCode>' +cMoeda+ '</TravelCurrencyCode>'
										cImposto +=		'<TravelCurrencyInternalId>' +TurXMakeID(cMoeda,'G5T')+ '</TravelCurrencyInternalId>'
										cImposto +=		'<TaxCalculationBase>' +cBaseVl+ '</TaxCalculationBase>'
										cImposto +=		'<TaxRate>' +cAliq+ '</TaxRate>'
										cImposto +=		'<AppliedTaxValue>' +cValor+ '</AppliedTaxValue>'
										cImposto += '</Taxes>'
									
									
									Endif
									If lDelete  .or. oModelG49:IsDeleted()
										CFGA070MNT( nil, 'G49', 'G49_SEQ',nil , cSeqID ,.T.)
									Endif
								Next
							Endif
							If !Empty(cImposto)
								cDocReserv += '<ListOfTaxes>'+cImposto +'</ListOfTaxes>'
							Endif
						
						//-----------------------------------------------------------------------------------------
							cPassanger	:= ""
							oModelG3S	:= oModel:GetModel('G3S_ITENS')
							If !oModelG3S:isEmpty()
								For nT := 1 to oModelG3S:Length()
									oModelG3S:GoLine(nT)
									cCodPas	:= Alltrim(oModelG3S:GetValue('G3S_CODPAX'))
									cPaxId := TurXMakeID(cIntItemID+"|"+cCodPas,"G3S")
									If lDelete .or. oModelG3S:IsDeleted()
										CFGA070MNT( nil, 'G3S', 'G3S_CODPAX',nil , cPaxId  ,.T.)
									Endif
									
									If (lDelete .or. !oModelG3S:IsDeleted()) .and. !Empty(oModelG3S:GetValue('G3S_TPPAX'))
										cContato:= Alltrim(oModelG3S:GetValue('G3S_CONTAT'))
										cTpPas	:= Alltrim(oModelG3S:GetValue('G3S_TPPAX'))
										cTrata	:= Alltrim(oModelG3S:GetValue('G3S_TRATAM'))
										cPriNome:= Alltrim(oModelG3S:GetValue('G3S_PRINOM'))
										cUltNome:= Alltrim(oModelG3S:GetValue('G3S_ULTNOM'))
										cNome	:= Alltrim(oModelG3S:GetValue('G3S_NOME'))
										cMatric	:= Alltrim(oModelG3S:GetValue('G3S_MATRIC'))
										cSexo	:= Alltrim(oModelG3S:GetValue('G3S_SEXO'))
										cNacio	:= Alltrim(oModelG3S:GetValue('G3S_NACION'))
										cDtNasc	:= TxDtStamp(oModelG3S:GetValue('G3S_DTNASC'))
										cEmail	:= Alltrim(oModelG3S:GetValue('G3S_EMAIL'))
										cVip	:= Alltrim(oModelG3S:GetValue('G3S_VIP'))
										cTerceir:= Alltrim(oModelG3S:GetValue('G3S_TERCEI'))
									
										cPassanger += '<Passenger>'
										cPassanger += 	'<PassengerCode>'+cCodPas+'</PassengerCode>'
										cPassanger += 	'<PassengerInternalId>'+cPaxId+'</PassengerInternalId>'
										cPassanger += 	'<ContactCode>'+cContato+'</ContactCode>'
										cPassanger += 	'<ContactInternalId>'+TurXMakeID(cContato,"SU5")+'</ContactInternalId>'
										cPassanger += 	'<PAXType>'+cTpPas+'</PAXType>'
										cPassanger += 	'<Treatment>'+cTrata+'</Treatment>'
										cPassanger += 	'<FirstName>'+cPriNome+'</FirstName>'
										cPassanger += 	'<LastName>'+cUltNome+'</LastName>'
										cPassanger += 	'<FullName>'+cNome+'</FullName>'
										cPassanger += 	'<Registration>'+cMatric+'</Registration>'
										cPassanger += 	'<Gender>'+cSexo+'</Gender>'
										cPassanger += 	'<Nationality>'+cNacio+'</Nationality>'
										cPassanger +=		'<BirthDate>'+cDtNasc+'</BirthDate>'
										cPassanger += 	'<PAXEmail>'+cEmail+'</PAXEmail>'
										cPassanger += 	'<VIP>'+cVip+'</VIP>'
										cPassanger += 	'<Outsourced>'+cTerceir+'</Outsourced>'
									//-----------------------------------------------------------------------------------------
										cAddEntit	:= ""
										oModelG4B	:= oModel:GetModel('G4B_ITENS')
										If !oModelG4B:isEmpty()
											For nA := 1 to oModelG4B:Length()
												oModelG4B:GoLine(nA)
												cEntitItem	:=""
												If (lDelete .or. !oModelG4B:IsDeleted()) .and. !Empty(oModelG4B:GetValue('G4B_LOJA'))
													cTpEnt	:= (oModelG4B:GetValue('G4B_TPENT'))
													cLjG4B	:= (oModelG4B:GetValue('G4B_LOJA' ))
													cItem	:= (oModelG4B:GetValue('G4B_ITEM' ))
													If G3G->(DbSeek(xFilial('G3G')+oModel:GetValue('G3P_FIELDS',"G3P_CLIENT")+oModelG4B:GetValue('G4B_LOJA' )+oModelG4B:GetValue('G4B_TPENT' )+ALLTRIM(cItem)))
														cEntitItem	:= If(!Empty(cItem),TurXMakeID(cCliente + "|" + cLjG4B + "|" + cTpEnt + "|" + cItem, "G3G"),"")
													Endif
											
													cAddEntit += '<AdditionalEntities>'
													cAddEntit +=	'<AdditionalEntityTypeCode>'+cTpEnt+'</AdditionalEntityTypeCode>'
													cAddEntit +=	'<AdditionalEntityTypeInternalId>'+TurXMakeID(cTpEnt,'G3E')+'</AdditionalEntityTypeInternalId>'
													cAddEntit +=	'<ReferenceStoreCode>'+FwFldGet('G3P_CLIENT')+"|"+cLjG4B+'</ReferenceStoreCode>'
													cAddEntit +=	'<ReferenceStoreInternalId>'+TurXMakeID(FwFldGet('G3P_CLIENT')+"|"+cLjG4B+"|C" ,'SA1')+'</ReferenceStoreInternalId>'
													cAddEntit +=	'<AdditionalEntityItemCode>'+Alltrim(cItem)+'</AdditionalEntityItemCode>'
													If !Empty(cEntitItem)
														cAddEntit +=	'<AdditionalEntityItemInternalId>'+cEntitItem+'</AdditionalEntityItemInternalId>'
													Endif
												
													cAddEntit += '</AdditionalEntities>'
												Endif
											Next
										Endif
										If !Empty(cAddEntit)
											cPassanger += '<ListOfAdditionalEntities>'+cAddEntit+'</ListOfAdditionalEntities>'
										Endif
										cPassanger += '</Passenger>'
									Endif
								Next
							Endif
							If !Empty(cPassanger)
								cDocReserv += '<ListOfPassenger>'+cPassanger+'</ListOfPassenger>'
							Endif
						//-----------------------------------------------------------------------------------------
							cReemb := ""
							oModelG4E	:= oModel:GetModel('G4E_ITENS')
							If !oModelG4E:isEmpty()
								If (lDelete .or. !oModelG4E:IsDeleted()) .and. !Empty(oModelG4E:GetValue('G4E_MOTREE'))
								
									cDocSoli	:= Alltrim(oModelG4E:GetValue('G4E_DTSOLI'))
									cMotReemb	:= Alltrim(oModelG4E:GetValue('G4E_MOTREE'))
									cTpReemb	:= Alltrim(oModelG4E:GetValue('G4E_TPREE'))
									cDestino	:= Alltrim(oModelG4E:GetValue('G4E_DESTFN'))
									cDtPrev		:= TxDtStamp(oModelG4E:GetValue('G4E_DTPREV'))
									cDtCred		:= TxDtStamp(oModelG4E:GetValue('G4E_DTCRED'))
									cObsInt		:= Alltrim(oModelG4E:GetValue('G4E_OBSINT'))
									cBastar		:= Alltrim(oModelG4E:GetValue('G4E_BASTAR'))
									cTpTarif	:= Alltrim(oModelG4E:GetValue('G4E_TPTAR'))
									cMoedaFor	:= Alltrim(oModelG4E:GetValue('G4E_MOEDFO'))
									cTxCamb		:= cValToChar(oModelG4E:GetValue('G4E_TXCAMB'))
									cTarPag		:= cValToChar(oModelG4E:GetValue('G4E_TARPAG'))
									cMoeda		:= Alltrim(oModelG4E:GetValue('G4E_MOEDA'))
									cTpInt		:= cValToChar(oModelG4E:GetValue('G4E_TPGINT'))
									cTarUtil	:= cValToChar(oModelG4E:GetValue('G4E_TARUTI'))
									cTrReemb	:= cValToChar(oModelG4E:GetValue('G4E_TREEMB'))
									cTxPaga		:= cValToChar(oModelG4E:GetValue('G4E_TXPG'))
									cTxReemb	:= cValToChar(oModelG4E:GetValue('G4E_TXREEM'))
									cExPagos	:= cValToChar(oModelG4E:GetValue('G4E_EXTPG'))
									cExReemb	:= cValToChar(oModelG4E:GetValue('G4E_EXREEM'))
									cObsCalc	:= Alltrim(oModelG4E:GetValue('G4E_OBSCAL'))
								
									cReemb += 	'<DocumentRequest>'+cDocSoli+'</DocumentRequest>'
									cReemb += 	'<RefundType>'+cTpReemb+'</RefundType>'
									cReemb += 	'<RefundReasonCode>'+cMotReemb+'</RefundReasonCode>'
									cReemb += 	'<RefundReasonInternalId>'+TurXMakeId(cMotReemb,'G8P')+'</RefundReasonInternalId>'
									cReemb += 	'<FinancialDestiny>'+cDestino+'</FinancialDestiny>'
									cReemb += 	'<PredictionOfReceipt>'+cDtPrev+'</PredictionOfReceipt>'
									cReemb += 	'<DateOfCreditAgency>'+cDtCred+'</DateOfCreditAgency>'
									cReemb += 	'<InternalNote>'+_NoTags(cObsInt)+'</InternalNote>'
									cReemb += 	'<BaseFare>'+cBastar+'</BaseFare>'
									cReemb += 	'<FareType>'+cTpTarif+'</FareType>'
									cReemb += 	'<TravelCurrencyCode>'+cMoedaFor+'</TravelCurrencyCode>'
									cReemb += 	'<TravelCurrencyInternalId>'+TurxMakeId(cMoedaFor,'G5T')+'</TravelCurrencyInternalId>'
									cReemb += 	'<Exchange>'+cTxCamb+'</Exchange>'
									cReemb += 	'<FarePaid>'+cTarPag+'</FarePaid>'
									cReemb += 	'<CurrencyCode>'+TurxMakeId(cMoeda,'G5T')+'</CurrencyCode>'
									cReemb += 	'<CurrencyInternalId>'+TurxMakeId(cMoeda,'G5T')+'</CurrencyInternalId>'
									cReemb += 	'<NationalFarePaid>'+cTpInt+'</NationalFarePaid>'
									cReemb += 	'<FaresUsed>'+cTarUtil+'</FaresUsed>'
									cReemb += 	'<FaresRefunded>'+cTrReemb+'</FaresRefunded>'
									cReemb += 	'<RatesPaid>'+cTxPaga+'</RatesPaid>'
									cReemb += 	'<RatesRefunded>'+cTxReemb+'</RatesRefunded>'
									cReemb += 	'<ExtrasPaid>'+cExPagos+'</ExtrasPaid>'
									cReemb += 	'<ExtrasRefunded>'+cExReemb+'</ExtrasRefunded>'
									cReemb += 	'<CalculationNote>'+_NoTags(cObsCalc)+'</CalculationNote>'
								
								Endif
							Endif
							If !Empty(cReemb)
								cDocReserv += '<Refund>'+cReemb+'</Refund>'
							Endif
							cSegment := ""
						//-----------------------------------------------------------------------------------------
							oModelG3T	:= oModel:GetModel('G3T_ITENS')
							If !oModelG3T:isEmpty()
								For nZ := 1 to oModelG3T:Length()
									oModelG3T:GoLine(nZ)
									cId			:= AllTrim(oModelG3T:GetValue('G3T_ID'		))
								
									If (lDelete .or. !oModelG3T:IsDeleted()) .and. !Empty(oModelG3T:GetValue('G3T_CODFOR'))
										cLoc		:= AllTrim(oModelG3T:GetValue('G3T_LOC'		))
										cIdSegInt	:= AllTrim(oModelG3T:GetValue('G3T_IDINTE'	))
										cFornG3T	:= oModelG3T:GetValue('G3T_CODFOR'	)
										cLjForG3T	:= oModelG3T:GetValue('G3T_LOJAF'	)
										cGDS		:= AllTrim(oModelG3T:GetValue('G3T_GDS'		))
										cAeronave	:= AllTrim(oModelG3T:GetValue('G3T_AERONA'	))
										cTermDest	:= Posicione('G3B',2,xFilial("G3B")+AllTrim(oModelG3T:GetValue('G3T_TERDST'	)),'G3B_CODIGO')
										cTermOrig	:= Posicione('G3B',2,xFilial("G3B")+AllTrim(oModelG3T:GetValue('G3T_TERORI'	)),'G3B_CODIGO')
										cClasse		:= AllTrim(oModelG3T:GetValue('G3T_CLASRV'	))
										cNrVoo		:= AllTrim(oModelG3T:GetValue('G3T_NRVOO'	))
										cDtSaida	:= TxDtStamp(oModelG3T:GetValue('G3T_DTSAID'	))
										cHoraIni	:= AllTrim(oModelG3T:GetValue('G3T_HRINI'	))
										cDtChegada	:= TxDtStamp(oModelG3T:GetValue('G3T_DTCHEG'	))
										cHrFim		:= AllTrim(oModelG3T:GetValue('G3T_HRFIM'	))
										cTpPara		:= AllTrim(oModelG3T:GetValue('G3T_TPPARA'	))
										cTempo		:= AllTrim(oModelG3T:GetValue('G3T_TMPVOO'	))
										cQtdEsc		:= cValToChar(oModelG3T:GetValue('G3T_QTDESC'	))
										cObs		:= AllTrim(oModelG3T:GetValue('G3T_OBS'		))
										cPassag		:= AllTrim(oModelG3T:GetValue('G3T_CODPAX'	))
								
										cSegment += '<SegmentAir>'
										cSegment += 	'<SegmentCode>'+cId+'</SegmentCode>'
										cSegment += 	'<SegmentInternalId>'+TurXMakeID(cIntItemID+"|"+cId,"G3T")+'</SegmentInternalId>'
										cSegment += 	'<IntegrationID>'+cIdSegInt+'</IntegrationID>'
										cSegment += 	'<PassengerCode>'+cPassag+'</PassengerCode>'
										cSegment += 	'<PassengerInternalId>'+TurXMakeID(cIntItemID+"|"+cCodPas,"G3S")+'</PassengerInternalId>'
										cSegment += 	'<Locator>'+cLoc+'</Locator>'
										cSegment += 	'<ProductVendorCode>'+cFornG3T+'|'+cLjForG3T+'|F'+'</ProductVendorCode>'
										cSegment += 	'<ProductVendorInternalId>'+IntForExt(,,cFornG3T,cLjForG3T)[2]+'</ProductVendorInternalId>'
										cSegment += 	'<GDS>'+cGDS+'</GDS>'
										cSegment += 	'<Aircraft>'+cAeronave+'</Aircraft>'
										cSegment += 	'<AirportOriginCode>'+cTermOrig+'</AirportOriginCode>'
										cSegment += 	'<AirportOriginInternalId>'+TurXMakeID(cTermOrig,'G3B')+'</AirportOriginInternalId>'
										cSegment += 	'<AirportDestinyCode>'+cTermDest+'</AirportDestinyCode>'
										cSegment += 	'<AirportDestinyInternalId>'+TurXMakeID(cTermDest,'G3B')+'</AirportDestinyInternalId>'
										cSegment += 	'<ServiceClassCode>'+cClasse+'</ServiceClassCode>'
										cSegment += 	'<ServiceClassInternalId>'+TurXMakeID(cFornG3T+'|'+cLjForG3T+"|"+cClasse,'G3C')+'</ServiceClassInternalId>'
										cSegment += 	'<FlightNumber>'+cNrVoo+'</FlightNumber>'
										cSegment += 	'<DepartureDate>'+cDtSaida+'</DepartureDate>'
										cSegment += 	'<DepartureTime>'+cHoraIni+'</DepartureTime>'
										cSegment += 	'<ArrivalDate>'+cDtChegada+'</ArrivalDate>'
										cSegment += 	'<ArrivalTime>'+cHrFim+'</ArrivalTime>'
										cSegment += 	'<StopType>'+cTpPara+'</StopType>'
										cSegment += 	'<FlightTime>'+cTempo+'</FlightTime>'
										cSegment += 	'<StopQuantity>'+cQtdEsc+'</StopQuantity>'
										cSegment += 	'<Observation>'+_NoTags(cObs)+'</Observation>'
										cSegment += '</SegmentAir>'
									
									Endif
									If lDelete  .or. oModelG3T:IsDeleted()
										CFGA070MNT( nil, 'G3T', 'G3T_ID', , TurXMakeID(cIntItemID+"|"+cId,"G3T") ,.T.)
									Endif
								Next
							Endif
							If !Empty(cSegment)
								cDocReserv += '<ListOfSegmentAir>'+cSegment+'</ListOfSegmentAir>'
							Endif
						//-----------------------------------------------------------------------------------------
						
							cSegment := ""
							oModelG3U	:= oModel:GetModel('G3U_ITENS')
							If !oModelG3U:isEmpty()
								For nZ := 1 to oModelG3U:Length()
									oModelG3U:GoLine(nZ)
									cId			:= AllTrim(oModelG3U:GetValue('G3U_ID'))
									If (lDelete .or. !oModelG3U:IsDeleted()) .and. !Empty(oModelG3U:GetValue('G3U_DTINI'))
										cPassag		:= AllTrim(oModelG3U:GetValue('G3U_CODPAX'))
										cIdSegInt	:= AllTrim(oModelG3U:GetValue('G3U_IDINTE'))
										cCidHot		:= AllTrim(oModelG3U:GetValue('G3U_CIDHOT'	))
										cDtIni		:= TxDtStamp(oModelG3U:GetValue('G3U_DTINI'	))
										cDtFim		:= TxDtStamp(oModelG3U:GetValue('G3U_DTFIM'	))
										cHrIni		:= AllTrim(oModelG3U:GetValue('G3U_HRINI'	))
										cHrFim		:= AllTrim(oModelG3U:GetValue('G3U_HRFIM'	))
										cTpProd		:= AllTrim(oModelG3U:GetValue('G3U_TPPROD'	))
										cQtdPrd		:= cValToChar(oModelG3U:GetValue('G3U_QTDPRD'	))
										cCatApt		:= AllTrim(oModelG3U:GetValue('G3U_CODAPO'	))
										cCodApt		:= AllTrim(oModelG3U:GetValue('G3U_CATPRO'	)) //G4J
										cPrzCan		:= TxDtStamp(oModelG3U:GetValue('G3U_PRZCAN'))
										cNrShow		:= AllTrim(oModelG3U:GetValue('G3U_NOSHOW'	))
										cPlAlim		:= AllTrim(oModelG3U:GetValue('G3U_PLALIM'	))
										cBroker		:= AllTrim(oModelG3U:GetValue('G3U_BROKER'	))//G8O
										cObs		:= AllTrim(oModelG3U:GetValue('G3U_OBS'		))
									
										cSegment += '<SegmentHotel>'
										cSegment += 	'<SegmentCode>'+cIntItemID+"|"+cId+'</SegmentCode>'
										cSegment += 	'<SegmentInternalId>'+TurXMakeID(cIntItemID+"|"+cId,"G3U")+'</SegmentInternalId>'
										cSegment += 	'<IntegrationID>'+cIdSegInt+'</IntegrationID>'
										cSegment += 	'<PassengerCode>'+cPassag+'</PassengerCode>'
										cSegment += 	'<PassengerInternalId>'+TurXMakeID(cIntItemID+"|"+cPassag,"G3S")+'</PassengerInternalId>'
										cSegment += 	'<TravelCity>'+cCidHot+'</TravelCity>'
										cSegment += 	'<CheckinDate>'+cDtIni+'</CheckinDate>'
										cSegment += 	'<CheckoutDate>'+cDtFim+'</CheckoutDate>'
										cSegment += 	'<CheckinTime>'+cHrIni+'</CheckinTime>'
										cSegment += 	'<CheckoutTime>'+cHrFim+'</CheckoutTime>'
										cSegment += 	'<HotelProductType>'+cTpProd+'</HotelProductType>'
										cSegment += 	'<NumberOfProducts>'+cQtdPrd+'</NumberOfProducts>'
										cSegment += 	'<RoomCode>'+cCodApt+'</RoomCode>'
										cSegment += 	'<ApartamentTypeCode>'+cCatApt+'</ApartamentTypeCode>'
										cSegment += 	'<ApartamentTypeInternalId>'+TurXMakeID(cCatApt,'G4J')+'</ApartamentTypeInternalId>'
										cSegment += 	'<CancellationDeadline>'+cPrzCan+'</CancellationDeadline>'
										cSegment += 	'<NoShowWarranty>'+cNrShow+'</NoShowWarranty>'
										cSegment += 	'<FoodServiceCode>'+cPlAlim+'</FoodServiceCode>'
										cSegment += 	'<BrokerSystemCode>'+cBroker+'</BrokerSystemCode>'
										cSegment += 	'<BrokerSystemInternalId>'+TurXMakeID(cBroker,'G8O')+'</BrokerSystemInternalId>'
										cSegment += 	'<Observation>'+_NoTags(cObs)+'</Observation>'
										cSegment += '</SegmentHotel>'
									Endif
								
									If lDelete  .or. oModelG3U:IsDeleted()
										CFGA070MNT( nil, 'G3U', 'G3U_ID', , TurXMakeID(cIntItemID+"|"+cId,"G3U") ,.T.)
									Endif
								Next
							Endif
							If !Empty(cSegment)
								cDocReserv += '<ListOfSegmentHotel>'+cSegment+'</ListOfSegmentHotel>'
							Endif
						//-----------------------------------------------------------------------------------------
							cSegment := ""
						//-----------------------------------------------------------------------------------------
							oModelG3V	:= oModel:GetModel('G3V_ITENS')
							If !oModelG3V:isEmpty()
								For nZ := 1 to oModelG3V:Length()
									oModelG3V:GoLine(nZ)
									cId			:= AllTrim(oModelG3V:GetValue('G3V_ID'		))
									If (lDelete .or. !oModelG3V:IsDeleted()) .and. !Empty(oModelG3V:GetValue('G3V_CIDRET'))
										cPassag		:= AllTrim(oModelG3V:GetValue('G3V_CODPAX'		))
										cIdSegInt	:= AllTrim(oModelG3V:GetValue('G3V_IDINTE'		))
										cCityOri	:= AllTrim(oModelG3V:GetValue('G3V_CIDRET'		))
										cLocalOri	:= AllTrim(oModelG3V:GetValue('G3V_LOCRET'		))
										cCityDest	:= AllTrim(oModelG3V:GetValue('G3V_CIDDEV'		))
										cLocalDest	:= AllTrim(oModelG3V:GetValue('G3V_LOCDEV'		))
										cQtdPrd	:= cValToChar(oModelG3V:GetValue('G3V_QTDPRD'	))
										cCatAuto	:= AllTrim(oModelG3V:GetValue('G3V_CATAUT'		))
										cTpAuto	:= AllTrim(oModelG3V:GetValue('G3V_TPAUT'		))
										cDirec		:= AllTrim(oModelG3V:GetValue('G3V_TRADIR'		))
										cCombust	:= AllTrim(oModelG3V:GetValue('G3V_COMBAR'		))
										cDtIni		:= TxDtStamp(oModelG3V:GetValue('G3V_DTINI'		))
										cHrIni		:= AllTrim(oModelG3V:GetValue('G3V_HRINI'		))
										cDtFim		:= TxDtStamp(oModelG3V:GetValue('G3V_DTFIM'		))
										cHrFim		:= AllTrim(oModelG3V:GetValue('G3V_HRFIM'		))
										cBroker	:= AllTrim(oModelG3V:GetValue('G3V_BROKER'		))
										cQtdDia	:= cValToChar(oModelG3V:GetValue('G3V_QTDDIA'	))
										cDtCanc	:= TxDtStamp(oModelG3V:GetValue('G3V_DTCANC'	))
										cNoShow	:= AllTrim(oModelG3V:GetValue('G3V_NOSHOW'		))
										cObs		:= AllTrim(oModelG3V:GetValue('G3V_OBS'			))
									
										cSegment += '<SegmentVehicle>'
										cSegment += 	'<SegmentCode>'+cIntItemID+"|"+cId+'</SegmentCode>'
										cSegment += 	'<SegmentInternalId>'+TurXMakeID(cIntItemID+"|"+cId,"G3V")+'</SegmentInternalId>'
										cSegment += 	'<IntegrationID>'+cIdSegInt+'</IntegrationID>'
										cSegment += 	'<PassengerCode>'+cPassag+'</PassengerCode>'
										cSegment += 	'<PassengerInternalId>'+TurXMakeID(cIntItemID+"|"+cPassag,"G3S")+'</PassengerInternalId>'
										cSegment += 	'<PickUpCityCode>'+cCityOri+'</PickUpCityCode>' //g5s
										cSegment += 	'<PickUpCityInternalId>'+TurXMakeID(cCityOri,'G5S')+'</PickUpCityInternalId>' //g5s
										cSegment += 	'<PickUpLocation>'+cLocalOri+'</PickUpLocation>'
										cSegment += 	'<ReturnCityCode>'+cCityDest+'</ReturnCityCode>'
										cSegment += 	'<ReturnCityInternalId>'+TurXMakeID(cCityDest,'G5S')+'</ReturnCityInternalId>'
										cSegment += 	'<ReturnLocation>'+cLocalDest+'</ReturnLocation>'
										cSegment += 	'<NumberOfVehicle>'+cQtdPrd+'</NumberOfVehicle>'
										cSegment += 	'<VehicleCategoryCode>'+cCatAuto+'</VehicleCategoryCode>'//G4Y
										cSegment += 	'<VehicleCategoryInternalId>'+TurXMakeID(cCatAuto,'G4Y')+'</VehicleCategoryInternalId>'//G4Y
										cSegment += 	'<VehicleTypeCode>'+cTpAuto+'</VehicleTypeCode>'//G4Z
										cSegment += 	'<VehicleTypeInternalId>'+TurXMakeID(cTpAuto,'G4Z')+'</VehicleTypeInternalId>'//G4Z
										cSegment += 	'<DirectionTypeCode>'+cDirec+'</DirectionTypeCode>'//G50
										cSegment += 	'<DirectionTypeInternalId>'+TurXMakeID(cDirec,'G50')+'</DirectionTypeInternalId>'//G50
										cSegment += 	'<FuelTypeCode>'+TurXMakeID(cCombust,'G51')+'</FuelTypeCode>'//G51
										cSegment += 	'<FuelTypeInternalId>'+TurXMakeID(cCombust,'G51')+'</FuelTypeInternalId>'//G51
										cSegment += 	'<PickUpDate>'+cDtIni+'</PickUpDate>'
										cSegment += 	'<PickUpTime>'+cHrIni+'</PickUpTime>'
										cSegment += 	'<ReturnDate>'+cDtFim+'</ReturnDate>'
										cSegment += 	'<ReturnTime>'+cHrFim+'</ReturnTime>'
										cSegment += 	'<BrokerSystemCode>'+cBroker+'</BrokerSystemCode>'
										cSegment += 	'<BrokerSystemInternalId>'+TurXMakeID(cBroker,'G8O')+'</BrokerSystemInternalId>'
										cSegment += 	'<Daily>'+cQtdDia+'</Daily>'
										cSegment += 	'<CancellationDeadline>'+cDtCanc+'</CancellationDeadline>'
										cSegment += 	'<NoShowWarranty>'+cNoShow+'</NoShowWarranty>'
										cSegment += 	'<Observation>'+_NoTags(cObs)+'</Observation>'
										cSegment += '</SegmentVehicle>'
									Endif
									If lDelete  .or. oModelG3V:IsDeleted()
										CFGA070MNT( nil, 'G3V', 'G3V_ID', , TurXMakeID(cIntItemID+"|"+cId,"G3V") ,.T.)
									Endif
								Next
							Endif
							If !Empty(cSegment)
								cDocReserv += '<ListOfSegmentVehicle>'+cSegment+'</ListOfSegmentVehicle>'
							Endif
						//-----------------------------------------------------------------------------------------
						
							cSegment := ""
						//-----------------------------------------------------------------------------------------
							oModelG3W	:= oModel:GetModel('G3W_ITENS')
							If !oModelG3W:isEmpty()
								For nZ := 1 to oModelG3W:Length()
									oModelG3W:GoLine(nZ)
									cId			:= AllTrim(oModelG3W:GetValue('G3W_ID'		))
									If (lDelete .or. !oModelG3W:IsDeleted()) .and. !Empty(oModelG3W:GetValue('G3W_CIDEMB'))
									
										cPassag		:= AllTrim(oModelG3W:GetValue('G3W_CODPAX'	))
										cIdSegInt	:= AllTrim(oModelG3W:GetValue('G3W_IDINTE'	))
										cVeiculo	:= AllTrim(oModelG3W:GetValue('G3W_VEICUL'	))
										cLinha		:= AllTrim(oModelG3W:GetValue('G3W_LINHA'	))
										cTrecho		:= AllTrim(oModelG3W:GetValue('G3W_TRECHO'	))
										cCatBus		:= AllTrim(oModelG3W:GetValue('G3W_CATBUS'	))
										cCidEmb		:= AllTrim(oModelG3W:GetValue('G3W_CIDEMB'	))
										cCidDest	:= AllTrim(oModelG3W:GetValue('G3W_CIDDES'	))
										cLocalDest	:= AllTrim(oModelG3W:GetValue('G3W_LOCDES'	))
										cDtIni		:= TxDtStamp(oModelG3W:GetValue('G3W_DTINI'	))
										cHrIni		:= AllTrim(oModelG3W:GetValue('G3W_HRINI'	))
										cDtFim		:= TxDtStamp(oModelG3W:GetValue('G3W_DTFIM'	))
										cHrFim		:= AllTrim(oModelG3W:GetValue('G3W_HRFIM'	))
										cObs		:= AllTrim(oModelG3W:GetValue('G3W_OBS'		))
												
										cSegment += '<SegmentRoad>'
										cSegment += 	'<SegmentCode>'+cIntItemID+"|"+cId+'</SegmentCode>'
										cSegment += 	'<SegmentInternalId>'+TurXMakeID(cIntItemID+"|"+cId,"G3W")+'</SegmentInternalId>'
										cSegment += 	'<IntegrationID>'+cIdSegInt+'</IntegrationID>'
										cSegment += 	'<PassengerCode>'+cPassag+'</PassengerCode>'
										cSegment += 	'<PassengerInternalId>'+TurXMakeID(cIntItemID+"|"+cPassag,"G3S")+'</PassengerInternalId>'
										cSegment += 	'<VehicleDescription>'+cVeiculo+'</VehicleDescription>'
										cSegment += 	'<RoadLineCode>'+cLinha+'</RoadLineCode>'
										cSegment += 	'<RoadLineInternalId>'+TurXMakeID(cLinha,'G8M')+'</RoadLineInternalId>'
										cSegment += 	'<StretchCode>'+cLinha+"|"+cTrecho+'</StretchCode>'
										cSegment += 	'<StretchInternalId>'+TurXMakeID(cLinha+"|"+cTrecho,'G8N')+'</StretchInternalId>'
										cSegment += 	'<BusCategory>'+cCatBus+'</BusCategory>'
										cSegment += 	'<DepartureCityCode>'+cCidEmb+'</DepartureCityCode>'
										cSegment += 	'<DepartureCityInternalId>'+TurXMakeID(cCidEmb,'G5S')+'</DepartureCityInternalId>'
										cSegment += 	'<ArrivalCityCode>'+cCidDest+'</ArrivalCityCode>'
										cSegment += 	'<ArrivalCityInternalId>'+TurXMakeID(cCidDest,'G5S')+'</ArrivalCityInternalId>'
										cSegment += 	'<ArrivalLocation>'+cLocalDest+'</ArrivalLocation>'
										cSegment += 	'<DepartureDate>'+cDtIni+'</DepartureDate>'
										cSegment += 	'<DepartureTime>'+cHrIni+'</DepartureTime>'
										cSegment += 	'<ArrivalDate>'+cDtFim+'</ArrivalDate>'
										cSegment += 	'<ArrivalTime>'+cHrFim+'</ArrivalTime>'
										cSegment += 	'<Observation>'+_NoTags(cObs)+'</Observation>'
										cSegment += '</SegmentRoad>'
									Endif
									If lDelete  .or. oModelG3W:IsDeleted()
										CFGA070MNT( nil, 'G3W', 'G3W_ID', , TurXMakeID(cIntItemID+"|"+cId,"G3W") ,.T.)
									Endif
								Next
							Endif
							If !Empty(cSegment)
								cDocReserv += '<ListOfSegmentRoad>'+cSegment+'</ListOfSegmentRoad>'
							Endif
						
						//-----------------------------------------------------------------------------------------
							cSegment := ""
						//-----------------------------------------------------------------------------------------
							oModelG3X	:= oModel:GetModel('G3X_ITENS')
							If !oModelG3X:isEmpty()
								For nZ := 1 to oModelG3X:Length()
									oModelG3X:GoLine(nZ)
									cId			:= AllTrim(oModelG3X:GetValue('G3X_ID'		))
									If (lDelete .or. !oModelG3X:IsDeleted()) .and. !Empty(oModelG3X:GetValue('G3X_CTTREM'))
								
										cPassag		:= AllTrim(oModelG3X:GetValue('G3X_CODPAX'	))
										cIdSegInt	:= AllTrim(oModelG3X:GetValue('G3X_IDINTE'	))
										cDescFer	:= AllTrim(oModelG3X:GetValue('G3X_DESFER'	))
										cCatFer		:= AllTrim(oModelG3X:GetValue('G3X_CTTREM'	))
										cNrTrem		:= AllTrim(oModelG3X:GetValue('G3X_NRTREM'	))
										cQtdParada	:= cValToChar(oModelG3X:GetValue('G3X_QTDPAR'	))
										cCidOri		:= AllTrim(oModelG3X:GetValue('G3X_CIDEMB'	))
										cCidDes		:= AllTrim(oModelG3X:GetValue('G3X_CIDDES'	))
										cDtIni		:= TxDtStamp(oModelG3X:GetValue('G3X_DTINI'	))
										cHrIni		:= AllTrim(oModelG3X:GetValue('G3X_HRINI'	))
										cDtFim		:= TxDtStamp(oModelG3X:GetValue('G3X_DTFIM'	))
										cHrFim		:= AllTrim(oModelG3X:GetValue('G3X_HRFIM'	))
										cObs		:= AllTrim(oModelG3X:GetValue('G3X_OBS'		))
									
										cSegment += '<SegmentTrain>'
										cSegment += 	'<SegmentCode>'+cIntItemID+"|"+cId+'</SegmentCode>'
										cSegment += 	'<SegmentInternalId>'+TurXMakeID(cIntItemID+"|"+cId,"G3X")+'</SegmentInternalId>'
										cSegment += 	'<IntegrationID>'+cIdSegInt+'</IntegrationID>'
										cSegment += 	'<PassengerCode>'+cPassag+'</PassengerCode>'
										cSegment += 	'<PassengerInternalId>'+TurXMakeID(cIntItemID+"|"+cPassag,"G3S")+'</PassengerInternalId>'
										cSegment += 	'<Description>'+cDescFer+'</Description>'
										cSegment += 	'<Category>'+cCatFer+'</Category>'
										cSegment += 	'<Number>'+cNrTrem+'</Number>'
										cSegment += 	'<StopQuantity>'+cQtdParada+'</StopQuantity>'
										cSegment += 	'<DepartureCityCode>'+cCidOri	+'</DepartureCityCode>'
										cSegment += 	'<DepartureCityInternalId>'+TurXMakeID(cCidOri,'G5S')	+'</DepartureCityInternalId>'
										cSegment += 	'<ArrivalCityCode>'+cCidDes	+'</ArrivalCityCode>'
										cSegment += 	'<ArrivalCityInternalId>'+TurXMakeID(cCidDes,'G5S')	+'</ArrivalCityInternalId>'
										cSegment += 	'<DepartureDate>'+cDtIni+'</DepartureDate>'
										cSegment += 	'<DepartureTime>'+cHrIni+'</DepartureTime>'
										cSegment += 	'<ArrivalDate>'+cDtFim+'</ArrivalDate>'
										cSegment += 	'<ArrivalTime>'+cHrFim+'</ArrivalTime>'
										cSegment += 	'<Observation>'+_NoTags(cObs)+'</Observation>'
										cSegment += '</SegmentTrain>'
					
									Endif
									If lDelete  .or. oModelG3X:IsDeleted()
										CFGA070MNT( nil, 'G3X', 'G3X_ID', , TurXMakeID(cIntItemID+"|"+cId,"G3X") ,.T.)
									Endif
								Next
							Endif
							If !Empty(cSegment)
								cDocReserv += '<ListOfSegmentTrain>'+cSegment+'</ListOfSegmentTrain>'
							Endif
						//-----------------------------------------------------------------------------------------
						
							cSegment := ""
						//-----------------------------------------------------------------------------------------
							oModelG3Y	:= oModel:GetModel('G3Y_ITENS')
							If !oModelG3Y:isEmpty()
								For nZ := 1 to oModelG3Y:Length()
									oModelG3Y:GoLine(nZ)
									cId			:= AllTrim(oModelG3Y:GetValue('G3Y_ID'		))
									If (lDelete .or. !oModelG3Y:IsDeleted()) .and. !Empty(oModelG3Y:GetValue('G3Y_CODNAV'))
									
										cIdSegInt	:= AllTrim(oModelG3Y:GetValue('G3Y_IDINTE'	))
										cPassag		:= AllTrim(oModelG3Y:GetValue('G3Y_CODPAX'	))
										cCodNav		:= AllTrim(oModelG3Y:GetValue('G3Y_CODNAV'	))
										cDescNav	:= AllTrim(oModelG3Y:GetValue('G3Y_DESNAV'	))
										cCidPri		:= AllTrim(oModelG3Y:GetValue('G3Y_CIDPRI'	))
										cCidEmb		:= AllTrim(oModelG3Y:GetValue('G3Y_CIDEMB'	))
										cDtIni		:= TxDtStamp(oModelG3Y:GetValue('G3Y_DTINI'	))
										cDtFim		:= TxDtStamp(oModelG3Y:GetValue('G3Y_DTFIM'	))
										cHrIni		:= AllTrim(oModelG3Y:GetValue('G3Y_HRINI'	))
										cHrFim		:= AllTrim(oModelG3Y:GetValue('G3Y_HRFIM'	))
										cTpCabin	:= AllTrim(oModelG3Y:GetValue('G3Y_TPCABI'	))
										cNrCabin	:= AllTrim(oModelG3Y:GetValue('G3Y_NRCABI'	))
										cDtCanc		:= TxDtStamp(oModelG3Y:GetValue('G3Y_DTCANC'))
										cObs		:= AllTrim(oModelG3Y:GetValue('G3Y_OBS'		))
									
										cSegment += '<SegmentMaritime>'
										cSegment += 	'<SegmentCode>'+cIntItemID+"|"+cId+'</SegmentCode>'
										cSegment += 	'<SegmentInternalId>'+TurXMakeID(cIntItemID+"|"+cId,"G3Y")+'</SegmentInternalId>'
										cSegment += 	'<IntegrationID>'+cIdSegInt+'</IntegrationID>'
										cSegment += 	'<PassengerCode>'+cPassag+'</PassengerCode>'
										cSegment += 	'<PassengerInternalId>'+TurXMakeID(cIntItemID+"|"+cPassag,"G3S")+'</PassengerInternalId>'
										cSegment += 	'<ShipCode>'+TurXMakeID(cCodNav,'G4H')+'</ShipCode>'
										cSegment += 	'<ShipInternalId>'+TurXMakeID(cCodNav,'G4H')+'</ShipInternalId>'
										cSegment += 	'<CruiseDescription>'+_NoTags(cDescNav)	+'</CruiseDescription>'
										cSegment += 	'<MainCityCode>'+cCidPri	+'</MainCityCode>'
										cSegment += 	'<MainCityInternalId>'+TurXMakeID(cCidPri,'G5S')	+'</MainCityInternalId>'
										cSegment += 	'<DepartureCityCode>'+cCidEmb	+'</DepartureCityCode>'
										cSegment += 	'<DepartureCityInternalId>'+TurXMakeID(cCidEmb,'G5S')	+'</DepartureCityInternalId>'
										cSegment += 	'<InitialDate>'+cDtIni	+'</InitialDate>'
										cSegment += 	'<FinalDate >'+cDtFim	+'</FinalDate >'
										cSegment += 	'<InitialTime>'+cHrIni	+'</InitialTime>'
										cSegment += 	'<FinalTime>'+cHrFim	+'</FinalTime>'
										cSegment += 	'<CabinTypeCode>'+cTpCabin+'</CabinTypeCode>'
										cSegment += 	'<CabinTypeInternalId>'+TurXMakeID(cTpCabin,'G4I')+'</CabinTypeInternalId>'
										cSegment += 	'<CabinNumber>'+cNrCabin+'</CabinNumber>'
										cSegment += 	'<CancellationDeadline>'+cDtCanc	+'</CancellationDeadline>'
										cSegment += 	'<Observation>'+_NoTags(cObs)	+'</Observation>'
										cSegment += '</SegmentMaritime>'
									Endif
									If lDelete  .or. oModelG3Y:IsDeleted()
										CFGA070MNT( nil, 'G3Y', 'G3Y_ID', , TurXMakeID(cIntItemID+"|"+cId,"G3Y") ,.T.)
									Endif
								Next
							Endif
							If !Empty(cSegment)
								cDocReserv += '<ListOfSegmentMaritime>'+cSegment+'</ListOfSegmentMaritime>'
							Endif
						//-----------------------------------------------------------------------------------------
							cSegment := ""
							oModelG3Z	:= oModel:GetModel('G3Z_ITENS')
							If !oModelG3Z:isEmpty()
								For nZ := 1 to oModelG3Z:Length()
									oModelG3Z:GoLine(nZ)
									cId			:= AllTrim(oModelG3Z:GetValue('G3Z_ID'	))
									If (lDelete .or. !oModelG3Z:IsDeleted()) .and. !Empty(oModelG3Z:GetValue('G3Z_CIDPRI'))
										cIdSegInt	:= AllTrim(oModelG3Z:GetValue('G3Z_IDINTE'	))
										cPassag		:= AllTrim(oModelG3Z:GetValue('G3Z_CODPAX'	))
										cCidPri		:= AllTrim(oModelG3Z:GetValue('G3Z_CIDPRI'	))
										cDescPac	:= AllTrim(oModelG3Z:GetValue('G3Z_DESPAC'	))
										cCidDes		:= AllTrim(oModelG3Z:GetValue('G3Z_CIDEMB'	))
										cDtIni		:= TxDtStamp(oModelG3Z:GetValue('G3Z_DTINI'	))
										cDtFim		:= TxDtStamp(oModelG3Z:GetValue('G3Z_DTFIM'	))
										cHrIni		:= AllTrim(oModelG3Z:GetValue('G3Z_HRINI'	))
										cHrFim		:= AllTrim(oModelG3Z:GetValue('G3Z_HRFIM'	))
										cQtdPkg		:= cValToChar(oModelG3Z:GetValue('G3Z_QTDPAC'	))
										cDtCanc		:= TxDtStamp(oModelG3Z:GetValue('G3Z_DTCANC'	))
										cObs		:= AllTrim(oModelG3Z:GetValue('G3Z_OBS'	))
									
										cSegment += '<SegmentPackage>'
										cSegment += 	'<SegmentCode>'+cIntItemID+"|"+cId+'</SegmentCode>'
										cSegment += 	'<SegmentInternalId>'+TurXMakeID(cIntItemID+"|"+cId,"G3Z")+'</SegmentInternalId>'
										cSegment += 	'<IntegrationID>'+cIdSegInt+'</IntegrationID>'
										cSegment += 	'<PassengerCode>'+cPassag+'</PassengerCode>'
										cSegment += 	'<PassengerInternalId>'+TurXMakeID(cIntItemID+"|"+cPassag,"G3S")+'</PassengerInternalId>'
										cSegment += 	'<PackageDescription>'+_NoTags(cDescPac)+'</PackageDescription>'
										cSegment += 	'<MainCityCode>'+cCidPri+'</MainCityCode>'
										cSegment += 	'<MainCityInternalId>'+TurXMakeID(cCidPri,'G5S')+'</MainCityInternalId>'
										cSegment += 	'<DepartureCityCode>'+cCidDes+'</DepartureCityCode>'
										cSegment += 	'<DepartureCityInternalId>'+TurXMakeID(cCidDes,'G5S')+'</DepartureCityInternalId>'
										cSegment += 	'<InitialDate>'+cDtIni+'</InitialDate>'
										cSegment += 	'<InitialTime>'+cDtFim+'</InitialTime>'
										cSegment += 	'<FinalDate>'+cHrIni+'</FinalDate>'
										cSegment += 	'<FinalTime>'+cHrFim+'</FinalTime>'
										cSegment += 	'<NumberOfPackage>'+cQtdPkg+'</NumberOfPackage>'
										cSegment += 	'<CancellationDeadline>'+cDtCanc+'</CancellationDeadline>'
										cSegment += 	'<Observation>'+_NoTags(cObs)+'</Observation>'
										cSegment += '</SegmentPackage>'
					
									Endif
									If lDelete  .or. oModelG3Z:IsDeleted()
										CFGA070MNT( nil, 'G3Z', 'G3Z_ID', , TurXMakeID(cIntItemID+"|"+cId,"G3Z") ,.T.)
									Endif
								Next
							Endif
							If !Empty(cSegment)
								cDocReserv += '<ListOfSegmentPackage>'+cSegment+'</ListOfSegmentPackage>'
							Endif
						//-----------------------------------------------------------------------------------------
							cSegment := ""
							oModelG40	:= oModel:GetModel('G40_ITENS')
							If !oModelG40:isEmpty()
								For nZ := 1 to oModelG40:Length()
									oModelG40:GoLine(nZ)
									cId			:= AllTrim(oModelG40:GetValue('G40_ID'	))
									If (lDelete .or. !oModelG40:IsDeleted()) .and. !Empty(oModelG40:GetValue('G40_CIDPRI'))
									
										cIdSegInt	:= AllTrim(oModelG40:GetValue('G40_IDINTE'	))
										cPassag	:= AllTrim(oModelG40:GetValue('G40_CODPAX'	))
										cNomeTour	:= AllTrim(oModelG40:GetValue('G40_NMTOUR'	))
										cDescTour	:= AllTrim(oModelG40:GetValue('G40_DSTOUR'	))
										cCidPri	:= AllTrim(oModelG40:GetValue('G40_CIDPRI'	))
										cCidEmb	:= AllTrim(oModelG40:GetValue('G40_CIDEMB'	))
										cLocalEmb	:= AllTrim(oModelG40:GetValue('G40_LOCEMB'	))
										cLocalDest	:= AllTrim(oModelG40:GetValue('G40_LOCDES'	))
										cDtIni		:= TxDtStamp(oModelG40:GetValue('G40_DTINI'	))
										cDtFim		:= TxDtStamp(oModelG40:GetValue('G40_DTFIM'	))
										cHrIni		:= AllTrim(oModelG40:GetValue('G40_HRINI'	))
										cHrFim		:= AllTrim(oModelG40:GetValue('G40_HRFIM'	))
										cDtCanc	:= TxDtStamp(oModelG40:GetValue('G40_DTCANC'))
										cObs		:= AllTrim(oModelG40:GetValue('G40_OBS'	))
									
										cSegment += '<SegmentTour>'
										cSegment += 	'<SegmentCode>'+cIntItemID+"|"+cId+'</SegmentCode>'
										cSegment += 	'<SegmentInternalId>'+TurXMakeID(cIntItemID+"|"+cId,"G40")+'</SegmentInternalId>'
										cSegment += 	'<IntegrationID>'+cIdSegInt+'</IntegrationID>'
										cSegment += 	'<PassengerCode>'+cPassag+'</PassengerCode>'
										cSegment += 	'<PassengerInternalId>'+TurXMakeID(cIntItemID+"|"+cPassag,"G3S")+'</PassengerInternalId>'
										cSegment += 	'<TourName>'+cNomeTour+'</TourName>'
										cSegment += 	'<TourDescription>'+_NoTags(cDescTour)+'</TourDescription>'
										cSegment += 	'<MainCityCode>'+cCidPri+'</MainCityCode>'
										cSegment += 	'<MainCityInternalId>'+TurXMakeID(cCidPri,'G5S')+'</MainCityInternalId>'
										cSegment += 	'<DepartureCityCode>'+cCidEmb+'</DepartureCityCode>'
										cSegment += 	'<DepartureCityInternalId>'+TurXMakeID(cCidEmb,'G5S')+'</DepartureCityInternalId>'
										cSegment += 	'<DepartureLocation>'+cLocalEmb+'</DepartureLocation>'
										cSegment += 	'<ArrivalLocation>'+cLocalDest+'</ArrivalLocation>'
										cSegment += 	'<InitialDate>'+cDtIni+'</InitialDate>'
										cSegment += 	'<FinalDate>'+cDtFim+'</FinalDate>'
										cSegment += 	'<InitialTime>'+cHrIni+'</InitialTime>'
										cSegment += 	'<FinalTime>'+cHrFim+'</FinalTime>'
										cSegment += 	'<CancellationDeadline>'+cDtCanc+'</CancellationDeadline>'
										cSegment += 	'<Observation>'+_NoTags(cObs)+'</Observation>'
										cSegment += '</SegmentTour>'
									Endif
								
									If lDelete  .or. oModelG40:IsDeleted()
										CFGA070MNT( nil, 'G40', 'G40_ID', , TurXMakeID(cIntItemID+"|"+cId,"G40") ,.T.)
									Endif
								Next
							Endif
							If !Empty(cSegment)
								cDocReserv += '<ListOfSegmentTour>'+cSegment+'</ListOfSegmentTour>'
							Endif
						
						//-----------------------------------------------------------------------------------------
							cSegment := ""
							oModelG41	:= oModel:GetModel('G41_ITENS')
							If !oModelG41:isEmpty()
								For nZ := 1 to oModelG41:Length()
									oModelG41:GoLine(nZ)
									cId			:= AllTrim(oModelG41:GetValue('G41_ID'	))
									If (lDelete .or. !oModelG41:IsDeleted()) .and. !Empty(oModelG41:GetValue('G41_DTINI'))
									
										cIdSegInt	:= AllTrim(oModelG41:GetValue('G41_IDINTE'	))
										cPassag	:= AllTrim(oModelG41:GetValue('G41_CODPAX'	))
										cPlSeg		:= AllTrim(oModelG41:GetValue('G41_PLSEGU'	))
										cApolic	:= AllTrim(oModelG41:GetValue('G41_APOLIC'	))
										cEndBen	:= AllTrim(oModelG41:GetValue('G41_ENDBEN'	))
										cTel		:= AllTrim(oModelG41:GetValue('G41_TELBEN'	))
										cNumApo	:= AllTrim(oModelG41:GetValue('G41_NUMAPO'	))
										cDtini		:= TxDtStamp(oModelG41:GetValue('G41_DTINI'	))
										cDtFim		:= TxDtStamp(oModelG41:GetValue('G41_DTFIM'	))
										cObs		:= AllTrim(oModelG41:GetValue('G41_OBS'	))
									
										cSegment += '<SegmentInsurance>'
										cSegment += 	'<SegmentCode>'+cIntItemID+"|"+cId+'</SegmentCode>'
										cSegment += 	'<SegmentInternalId>'+TurXMakeID(cIntItemID+"|"+cId,"G41")+'</SegmentInternalId>'
										cSegment += 	'<IntegrationID>'+cIdSegInt+'</IntegrationID>'
										cSegment += 	'<PassengerCode>'+cPassag+'</PassengerCode>'
										cSegment += 	'<PassengerInternalId>'+TurXMakeID(cIntItemID+"|"+cPassag,"G3S")+'</PassengerInternalId>'
										cSegment += 	'<InsurancePlanCode>'+cPlSeg+'</InsurancePlanCode>'
										cSegment += 	'<InsurancePlanInternalId>'+TurXMakeID(cPlSeg,'G4G')+'</InsurancePlanInternalId>'
										cSegment += 	'<BeneficiaryName>'+cApolic+'</BeneficiaryName>'
										cSegment += 	'<BeneficiaryAddress>'+cEndBen+'</BeneficiaryAddress>'
										cSegment += 	'<BeneficiaryPhone>'+cTel+'</BeneficiaryPhone>'
										cSegment += 	'<PolicyNumber>'+cNumApo+'</PolicyNumber>'
										cSegment += 	'<InitialDate>'+cDtini+'</InitialDate>'
										cSegment += 	'<FinalDate>'+cDtFim+'</FinalDate>'
										cSegment += 	'<Observation>'+_NoTags(cObs)+'</Observation>'
										cSegment += '</SegmentInsurance>'
									Endif
								
									If lDelete  .or. oModelG41:IsDeleted()
										CFGA070MNT( nil, 'G41', 'G41_ID', , TurXMakeID(cIntItemID+"|"+cId,"G41") ,.T.)
									Endif
								Next
							Endif
							If !Empty(cSegment)
								cDocReserv += '<ListOfSegmentInsurance>'+cSegment+'</ListOfSegmentInsurance>'
							Endif
						//-----------------------------------------------------------------------------------------
							cSegment := ""
							oModelG42	:= oModel:GetModel('G42_ITENS')
							If !oModelG42:isEmpty()
								For nZ := 1 to oModelG42:Length()
									oModelG42:GoLine(nZ)
									cId			:= AllTrim(oModelG42:GetValue('G42_ID'	))
									If (lDelete .or. !oModelG42:IsDeleted()) .and. !Empty(oModelG42:GetValue('G42_PAIS'))
									
										cIdSegInt	:= AllTrim(oModelG42:GetValue('G42_IDINTE'	))
										cPassag		:= AllTrim(oModelG42:GetValue('G42_CODPAX'	))
										cPais		:= AllTrim(oModelG42:GetValue('G42_PAIS'	))
										cTpVisto	:= AllTrim(oModelG42:GetValue('G42_TPVIST'	))
										cObs		:= AllTrim(oModelG42:GetValue('G42_OBS'	))
												
										cSegment += '<SegmentVisa>'
										cSegment += 	'<SegmentCode>'+cIntItemID+"|"+cId+'</SegmentCode>'
										cSegment += 	'<SegmentInternalId>'+TurXMakeID(cIntItemID+"|"+cId,"G42")+'</SegmentInternalId>'
										cSegment += 	'<IntegrationID>'+cIdSegInt+'</IntegrationID>'
										cSegment += 	'<PassengerCode>'+cPassag+'</PassengerCode>'
										cSegment += 	'<PassengerInternalId>'+TurXMakeID(cIntItemID+"|"+cPassag,"G3S")+'</PassengerInternalId>'
										cSegment += 	'<CountryCode>'+cPais+'</CountryCode>'
										cSegment += 	'<VisaTypeCode>'+cTpVisto+'</VisaTypeCode>'
										cSegment += 	'<VisaTypeInternalId>'+TurXMakeID(cTpVisto,'G4F')+'</VisaTypeInternalId>'
										cSegment += 	'<Observation>'+_NoTags(cObs)+'</Observation>'
										cSegment += '</SegmentVisa>'
									Endif
								
									If lDelete  .or. oModelG42:IsDeleted()
										CFGA070MNT( nil, 'G42', 'G42_ID', , TurXMakeID(cIntItemID+"|"+cId,"G42") ,.T.)
									Endif
								Next
							Endif
							If !Empty(cSegment)
								cDocReserv += '<ListOfSegmentVisa>'+cSegment+'</ListOfSegmentVisa>'
							Endif
						//-----------------------------------------------------------------------------------------
							cSegment := ""
							oModelG43	:= oModel:GetModel('G43_ITENS')
							If !oModelG43:isEmpty()
								For nZ := 1 to oModelG43:Length()
									oModelG43:GoLine(nZ)
									cId			:= AllTrim(oModelG43:GetValue('G43_ID'	))
									If (lDelete .or. !oModelG43:IsDeleted()) .and. !Empty(oModelG43:GetValue('G43_DTINI'))
									
										cIdSegInt	:= AllTrim(oModelG43:GetValue('G43_IDINTE'	))
										cPassag		:= AllTrim(oModelG43:GetValue('G43_CODPAX'	))
										cDesc		:= AllTrim(oModelG43:GetValue('G43_DSSERV'	))
										cCidEmb		:= AllTrim(oModelG43:GetValue('G43_CIDEMB'	))
										cCidDes		:= AllTrim(oModelG43:GetValue('G43_CIDDES'	))
										cDtIni		:= TxDtStamp(oModelG43:GetValue('G43_DTINI'	))
										cDtFim		:= TxDtStamp(oModelG43:GetValue('G43_DTFIM'	))
										cObs		:= AllTrim(oModelG43:GetValue('G43_OBS'	))
												
										cSegment += '<OtherSegment>'
										cSegment += 	'<SegmentCode>'+cIntItemID+"|"+cId+'</SegmentCode>'
										cSegment += 	'<SegmentInternalId>'+TurXMakeID(cIntItemID+"|"+cId,"G43")+'</SegmentInternalId>'
										cSegment += 	'<IntegrationID>'+cIdSegInt+'</IntegrationID>'
										cSegment += 	'<PassengerCode>'+cPassag+'</PassengerCode>'
										cSegment += 	'<PassengerInternalId>'+TurXMakeID(cIntItemID+"|"+cPassag,"G3S")+'</PassengerInternalId>'
										cSegment += 	'<ServiceDescription>'+_NoTags(cDesc) +'</ServiceDescription>'
										cSegment += 	'<DepartureCityCode>'+cCidEmb+'</DepartureCityCode>'
										cSegment += 	'<DepartureCityInternalId>'+TurXMakeID(cCidEmb,'G5S')+'</DepartureCityInternalId>'
										cSegment += 	'<ArrivalCityCode>'+cCidDes+'</ArrivalCityCode>'
										cSegment += 	'<ArrivalCityInternalId>'+TurXMakeID(cCidDes,'G5S')+'</ArrivalCityInternalId>'
										cSegment += 	'<InitialDate>'+cDtIni+'</InitialDate>'
										cSegment += 	'<FinalDate>'+cDtFim+'</FinalDate>'
										cSegment += 	'<Observation>'+_NoTags(cObs)+'</Observation>'
										cSegment += '</OtherSegment>'
									Endif
								
									If lDelete  .or. oModelG43:IsDeleted()
										CFGA070MNT( nil, 'G43', 'G43_ID', , TurXMakeID(cIntItemID+"|"+cId,"G43") ,.T.)
									Endif
								Next
							Endif
							If !Empty(cSegment)
								cDocReserv += '<ListOfOtherSegment>'+cSegment+'</ListOfOtherSegment>'
							Endif
						
						//-----------------------------------------------------------------------------------------
						
							cDocReserv +=	'</BookingDocument>'
						Endif
					
					Next
					If !Empty(cDocReserv)
						cXmlSale += cDocReserv
					Endif
				Endif
			//----------------------------------------------------------------------------------------------------------------------
			
				If !Empty(cXmlSale)
					cXmlLSale += '<SaleItem>' +cXmlSale +'</SaleItem>'
				Endif
			Endif
		 
		Next
	Endif

	If !Empty(cXmlLSale)
		cXMLBus += '<ListOfSaleItem>'+cXmlLSale+'</ListOfSaleItem>'
	Endif
	If !Empty(cXMLBus)
		cXMLRet +=	'<BusinessContent>' +cXMLBus+ '</BusinessContent>'
	Endif

	//Exclui o De/Para 
	If lDelete
		CFGA070MNT( nil, cAlias, cCampo, nil, cIntID, lDelete )
	Endif

ElseIf nTypeTrans == TRANS_RECEIVE .And. oXML:Parse(cXml)
	If (cTypeMessage == EAI_MESSAGE_WHOIS )//whois
		cXmlRet := '1.000'
	ElseIf (cTypeMessage == EAI_MESSAGE_RESPONSE ) //resposta da mensagem Única TOTVS
		If Empty(oXml:Error())
			aMsgUnic := {}
			Ti34aMsgUn(aMsgUnic)
			cMarca	:=oXml:xPathGetAtt('/TOTVSMessage/MessageInformation/Product','name')
			For nX:=1 to oXml:xPathChildCount("/TOTVSMessage/ResponseMessage/ReturnContent/ListOfInternalId")
				cName	:= Upper(oXml:xPathGetNodeValue("/TOTVSMessage/ResponseMessage/ReturnContent/ListOfInternalId/InternalId["+cValToChar(nX)+"]/Name"))
				cIntID 	:= oXml:xPathGetNodeValue("/TOTVSMessage/ResponseMessage/ReturnContent/ListOfInternalId/InternalId["+cValToChar(nX)+"]/Origin")
				cExtID	:= oXml:xPathGetNodeValue("/TOTVSMessage/ResponseMessage/ReturnContent/ListOfInternalId/InternalId["+cValToChar(nX)+"]/Destination")
				If !Empty(cIntID) .and. !Empty(cExtID)
					If (nPos := aScan(aMsgUnic,{|x| Upper(Alltrim(x[1])) == AllTrim(cName) } ) ) > 0
						CFGA070MNT( cMarca, aMsgUnic[nPos][2], aMsgUnic[nPos][3], cExtID, cIntID)
					Endif
				Endif
			Next
			TxDestroy(aMsgUnic)
		Endif
		oXml:=Nil
	ElseIf ( cTypeMessage == EAI_MESSAGE_BUSINESS )//chegada de mensagem de negócios
		aIntID    := {}
		aDetalhe  := {}
		cEvent    := Alltrim(oXml:XPathGetNodeValue('/TOTVSMessage/BusinessMessage/BusinessEvent/Event'))
		cMarca    := Alltrim(oXml:XPathGetAtt('/TOTVSMessage/MessageInformation/Product', 'name'))
		cExtID    := Alltrim(oXml:XPathGetNodeValue(cBusiCont+'/InternalId'))
		cSegNeg   := Alltrim(oXml:XPathGetNodeValue(cBusiCont+'/TradingProcess'))
		cCustomer := Alltrim(oXml:XPathGetNodeValue(cBusiCont+'/CustomerInternalId'))
		cAgente   := Alltrim(oXml:XPathGetNodeValue(cBusiCont+'/TravelAgentInternalId'))
		cNumID    := padr(Alltrim(TURXRetId(cMarca,cAlias	,cCampo     ,cExtID		,@cIntID,3)),TamSx3("G3P_NUMID")[1] )
		cTimeMid := Time()
		If Upper(cEvent) == 'UPSERT'
			If !Empty(cIntID)
				IF G3P->(DbSeek(xFilial("G3P")+cNumID))
					nOpc := MODEL_OPERATION_UPDATE
				Else
					lRet     := .F.
					cMsgErro := STR0001
				Endif
			Else
				nOpc := MODEL_OPERATION_INSERT
				Inclui := .T.
			Endif
		ElseIf Upper(cEvent) == 'DELETE'
			If !Empty(cIntID) .and. G3P->(DbSeek(xFilial("G3P")+cNumID))
				nOpc := MODEL_OPERATION_DELETE
			Else
				lRet     := .F.
				cMsgErro := STR0001
			Endif
		EndIf
		
		If lRet .and. oXml:XPathHasNode( cBusiCont+'/CustomerInternalId' )
			If (aClient := IntCliInt(cCustomer,cMarca) )[1]
				cCliente	:= padr(aClient[2][3],TamSx3("G3P_CLIENT")[1])
				cLoja		:= padr(aClient[2][4],TamSx3("G3P_LOJA")[1]	)
			Else
				lRet     := .F.
				cMsgErro := aClient[2]
			Endif
			TxDestroy(aClient)
		Endif
		If lRet
			If oXml:XPathHasNode( cBusiCont+'/TravelAgentInternalId' )
				cAgente	:= padr(Alltrim(TURXRetId(cMarca,"G3H","G3H_CODAGE"	,cAgente	,nil	,3,@cErro)),TamSx3("G3P_AGENT")[1] )
				If !Empty(cErro)
					lRet     := .F.
					cMsgErro := cErro
				Endif
				
				If Empty(cAgente)
					lRet     := .F.
					cMsgErro := STR0013 //"Agente de Viagem não informado"
				ElseIf !G3H->(DbSeek(xFilial("G3H")+cAgente))
					lRet     := .F.
					cMsgErro := STR0014//"Agente não encontrado ou registro bloqueado"
				Elseif Empty(cCodVend := G3H->G3H_CODVEN) .or. Empty(__cUserId	:= Posicione("SA3",1,xFilial("SA3")+cCodVend,"A3_CODUSR"))
					lRet     := .F.
					cMsgErro := STR0015 //"Agente não vinculado a nenhum usuário do protheus"
				Endif
			Endif
			If lRet .and. Empty(cSegNeg) .and. nOpc == MODEL_OPERATION_UPDATE
				cSegNeg := Posicione('G3P',1,xFilial('G3P')+cNumID,'G3P_SEGNEG')
			Endif
			If lRet
				T034SetStc({ {"lHierarquia",.F.} , {"nSegmento",Val( cSegNeg )} })
				oModel	:=FwLoadModel(cAdapter)
				oModel:SetOperation(nOpc)
				lDelete := oModel:GetOperation() == MODEL_OPERATION_DELETE
			Endif
			If lRet	.and. oModel:Activate()
				oModelCab := oModel:GetModel('G3P_FIELDS')
				oModelG3Q := oModel:GetModel('G3Q_ITENS')
				oModelG3R := oModel:GetModel('G3R_ITENS')
				oModelG3S := oModel:GetModel('G3S_ITENS')
				oModelG3T := oModel:GetModel('G3T_ITENS')
				oModelG3U := oModel:GetModel('G3U_ITENS')
				oModelG3V := oModel:GetModel('G3V_ITENS')
				oModelG3W := oModel:GetModel('G3W_ITENS')
				oModelG3X := oModel:GetModel('G3X_ITENS')
				oModelG3Y := oModel:GetModel('G3Y_ITENS')
				oModelG3Z := oModel:GetModel('G3Z_ITENS')
				oModelG40 := oModel:GetModel('G40_ITENS')
				oModelG41 := oModel:GetModel('G41_ITENS')
				oModelG42 := oModel:GetModel('G42_ITENS')
				oModelG43 := oModel:GetModel('G43_ITENS')
				oModelG44 := oModel:GetModel('G44_ITENS')
				oModelG45 := oModel:GetModel('G45_ITENS')
				oModelG46 := oModel:GetModel('G46_ITENS')
				oModelG47 := oModel:GetModel('G47_ITENS')
				oModelG49 := oModel:GetModel('G49_ITENS')
				oModelG4A := oModel:GetModel('G4A_ITENS')
				oModelG4B := oModel:GetModel('G4B_ITENS')
				oModelG4D := oModel:GetModel('G4D_ITENS')
				oModelG4E := oModel:GetModel('G4E_ITENS')
			
				cNumID	:= oModelCab:GetValue("G3P_NUMID")
				cIntID	:= TurXMakeID(cNumID,'G3P')
				If !lDelete
					If nOpc== MODEL_OPERATION_INSERT
						SA1->(DBSETORDER(1))
						SA1->(DBSEEK(xFilial('SA1')+cCliente+cLoja))
						oModelCab:SetValue("G3P_CLIENT"	,cCliente	)
						oModelCab:SetValue("G3P_LOJA"	,cLoja		)
					Endif
					
					TxGetNdXml(oXml,cBusiCont+'/IssueDate'					,oModelCab	,"G3P_EMISS" )
					TxGetNdXml(oXml,cBusiCont+'/Destination'				,oModelCab	,"G3P_DESTIN" )
					TxGetNdXml(oXml,cBusiCont+'/Observation'				,oModelCab	,"G3P_OBS" )
					TxGetNdXml(oXml,cBusiCont+'/InitialDate'				,oModelCab	,"G3P_DTINI" )
					TxGetNdXml(oXml,cBusiCont+'/FinalDate'					,oModelCab	,"G3P_DTFIM" )
					TxGetNdXml(oXml,cBusiCont+'/Description'				,oModelCab	,"G3P_DESCRI" )
					TxGetNdXml(oXml,cBusiCont+'/ExternalSalesRegistryId'	,oModelCab	,"G3P_CODEX" )
					
				Endif

				If ExistBlock("TURI034EXT")
					cExtID := ExecBlock("TURI034EXT",.F.,.F.,{cIntID,cExtID,'G3P'})
				EndIf
				
				aAdd(aIntID,{cMsgUnica,cExtID,cIntID,cAlias,cCampo})
					
				If (nCont := oXml:xPathChildCount(cBusiCont+'/ListOfSaleItem') ) > 0
					
					For nX := 1 To nCont
						cListItens	:= cBusiCont+"/ListOfSaleItem/SaleItem["+ cValToChar(nX) +"]"
						aDados := {}
						
						cExtId		:= Alltrim(oXml:XPathGetNodeValue(cListItens+"/SaleItemInternalId"))
						cTpEmiss	:= Alltrim(oXml:XPathGetNodeValue(cListItens+"/BroadcastTypeInternalId"))
						cExtCli     := Alltrim(oXml:XPathGetNodeValue(cListItens+"/CustomerInternalId"))
						cProd		:= Alltrim(oXml:XPathGetNodeValue(cListItens+"/ItemInternalId"))
						cExtFop     := Alltrim(oXml:XPathGetNodeValue(cListItens+"/PaymentFormInternalId"))
						cMoedaCli	:= Alltrim(oXml:XPathGetNodeValue(cListItens+"/TravelCurrencyInternalId"))
						cSolicit	:= Alltrim(oXml:XPathGetNodeValue(cListItens+"/RequestInternalId"))
						cDoc		:= Upper(Alltrim(oXml:XPathGetNodeValue(cListItens+"/ProcessNumber")))
						
						// validação de duplicidade chave externa - Item de Venda
						If nOpc == MODEL_OPERATION_INSERT .And. (aVldChvExt := TXVldChvExt(RetSqlName('G3Q'), 'G3Q', cExtId))[1]
							lRet     := .F.
							cErro    := I18N(STR0016, {'G3Q', aVldChvExt[2]})	// "A chave externa enviada para a endidade #1 já foi utilizada para integração do RV #2"
							oModel:SetErrorMessage("G3Q_ITENS", "G3Q_IDITEM", "G3Q_ITENS", "G3Q_IDITEM", "TI034ChvDpl", cErro, STR0017, cExtId)	// "Reenvie o XML enviando um InternalId que ainda não foi utilizado para a entidade informada."
						Else							
						
							cIntID		:= ""
							cIdItem	:= padr(Alltrim(TURXRetId(cMarca,"G3Q","G3Q_IDITEM"	,cExtId 	,@cIntID,4)),TamSx3("G3Q_IDITEM")[1] )
							cNumSeq	:= padr(Alltrim(TURXRetId(cMarca,"G3Q","G3Q_IDITEM"	,cExtId		,nil	,5)),TamSx3("G3Q_NUMSEQ")[1] )
							If (aClient	:= IntCliInt(cExtCli,cMarca))[1]
								cCliente	:= padr(aClient[2][3],TamSx3("G3Q_CLIENT")[1] )
								cLoja		:= padr(aClient[2][4],TamSx3("G3Q_LOJA")[1] )
							Else
								lRet     := .F.
								cMsgErro := aClient[2]
							Endif
							TxDestroy(aClient)
							
							If lRet
								If (aProd	:= IntProInt(cProd,cMarca) )[1]
									cProd	:= padr(Alltrim(TURXRetId(cMarca,"SB1","B1_COD"		,cProd	 	,nil	,3)),TamSx3("G3Q_PROD")[1] )
								Else
									lRet     := .F.
									cMsgErro := aProd[2]
								Endif
								TxDestroy(aProd)
							Endif
							
							If lRet
								cTpEmiss	:= padr(Alltrim(TURXRetId(cMarca,"G5O","G5O_CODIGO"	,cTpEmiss 	,nil	,3)),TamSx3("G3Q_TPEMIS")[1] )
								cFormaPgt	:= padr(Alltrim(TURXRetId(cMarca,"G3N","G3N_CODIGO"	,cExtFop	,nil	,3,@cErro)),TamSx3("G3Q_FORMPG")[1] )
								If oXml:XPathHasNode( cListItens+"/PaymentFormInternalId" )	.and. !Empty(cExtFop) .and. !Empty(cErro)
									lRet := .F.
									cMsgErro := cErro
								Endif
								cMoedaCli	:= padr(Alltrim(TURXRetId(cMarca,"G5T","G5T_CODIGO"	,cMoedaCli	,nil	,3)),TamSx3("G3Q_MOEDCL")[1] )
								cSolicit	:= padr(Alltrim(TURXRetId(cMarca,"SU5","U5_CODCONT"	,cSolicit	,nil	,3)),TamSx3("G3Q_SOLIC")[1] )
								
								If Empty(cIntID)
									cIdItem	:= StrZero(Val(oModelG3Q:GetValue("G3Q_IDITEM",oModelG3Q:Length()))+1,TamSx3("G3Q_IDITEM")[1])
								Endif
							Endif
							
							If lRet 
								If !lDelete .and. !oModelG3Q:SeekLine({{"G3Q_IDITEM",cIdItem},{"G3Q_NUMSEQ",cNumSeq}})
									If !Empty(oModelG3Q:GetValue('G3Q_IDITEM'))
										nLine := oModelG3Q:AddLine()
										oModelG3Q:GoLine(nLine)
									Endif
									aAdd(aDados,{"G3Q_IDITEM"	,cIdItem	,cListItens+"/SaleItemInternalId"})
									cNumSeq	:= oModelG3Q:GetValue("G3Q_NUMSEQ")
								EndIf
								cIntID	:= TURXMakeId(Alltrim(cNumID)+"|" + Alltrim(cIdItem) + "|" + Alltrim(cNumSeq) ,"G3Q")
							Endif
							
							If lRet .and. !lDelete
								aAdd(aDados,{"G3Q_OPERAC",          ,cListItens+"/OperationType"			})
								aAdd(aDados,{"G3Q_TPDOC" ,          ,cListItens+"/DocumentType"				})
								aAdd(aDados,{"G3Q_DOCORI",          ,cListItens+"/OriginProcessNumber"		})
								aAdd(aDados,{"G3Q_DOC"   ,cDoc      ,cListItens+"/ProcessNumber"			})
								aAdd(aDados,{"G3Q_CONJUG",          ,cListItens+"/ConjugateAmount"			})
								aAdd(aDados,{"G3Q_EMISS" ,          ,cListItens+"/IssueDate"				})
								aAdd(aDados,{"G3Q_TPEMIS",cTpEmiss  ,cListItens+"/BroadcastTypeInternalId"	})
								aAdd(aDados,{"G3Q_CLIENT",cCliente  ,cListItens+"/CustomerInternalId"		})
								aAdd(aDados,{"G3Q_LOJA"  ,cLoja     ,cListItens+"/CustomerInternalId"		})
								aAdd(aDados,{"G3Q_PROD"  ,cProd     ,cListItens+"/ItemInternalId"			})
								aAdd(aDados,{"G3Q_DESTIN",          ,cListItens+"/Destination"				})
								aAdd(aDados,{"G3Q_FORMPG",cFormaPgt ,cListItens+"/PaymentFormInternalId"	})
								aAdd(aDados,{"G3Q_MOEDCL",cMoedaCli ,cListItens+"/TravelCurrencyInternalId"	})
								aAdd(aDados,{"G3Q_TXCAMB",          ,cListItens+"/Exchange"					})
								aAdd(aDados,{"G3Q_SOLIC" ,cSolicit  ,cListItens+"/RequestInternalId"		})
								aAdd(aDados,{"G3Q_DTSOLI",          ,cListItens+"/RequestDate"				})
								aAdd(aDados,{"G3Q_ORDER" ,          ,cListItens+"/ServiceOrder"				})
								aAdd(aDados,{"G3Q_ITOS"  ,          ,cListItens+"/ServiceOrderItem"			})
							Endif
							If ExistBlock("TURI034EXT")
								cExtID := ExecBlock("TURI034EXT",.F.,.F.,{cIntID,cExtID,'G3Q'})
							EndIf
							For n1 := 1 to Len(aDados)
								If !TxGetNdXml(oXml,aDados[n1][3],oModelG3Q,aDados[n1][1],aDados[n1][2] )
									lRet := .F.
									Exit
								Endif
							Next
							TxDestroy(aDados)
							aAdd(aIntID,{'SaleItem',cExtID,cIntID,'G3Q','G3Q_IDITEM'})
							aAdd(aDetalhe,{'G3Q', cIdItem+cNumSeq})
							If !lRet
								Exit
							Endif
							If lRet .and. (nCont1 := oXml:xPathChildCount(cListItens+'/ListOfPaymentCreditCard') ) > 0
								For nT := 1 To nCont1
									cListOfCard := cListItens+'/ListOfPaymentCreditCard/PaymentCreditCard['+ cValToChar(nT) +"]"
									aDados      := {}
									cExtId      := Alltrim(oXml:XPathGetNodeValue(cListOfCard + '/SequenceInternalId'))
									cOwner      := Alltrim(oXml:XPathGetNodeValue(cListOfCard + '/Owner'))
									cCardExt    := Alltrim(oXml:XPathGetNodeValue(cListOfCard + '/CardInternalId'))
									cCodBan     := Alltrim(oXml:XPathGetNodeValue(cListOfCard + '/CardCompany'))
								
									// validação de duplicidade chave externa - Dados do Cartão
									If nOpc == MODEL_OPERATION_INSERT .And. (aVldChvExt := TXVldChvExt(RetSqlName('G4D'), 'G4D', cExtId))[1]
										lRet     := .F.
										cErro    := I18N(STR0016, {'G4D', aVldChvExt[2]})	// "A chave externa enviada para a endidade #1 já foi utilizada para integração do RV #2"
										oModel:SetErrorMessage("G4D_ITENS", "G4D_SEQ", "G4D_ITENS", "G4D_SEQ", "TI034ChvDpl", cErro, STR0017, cExtId)	// "Reenvie o XML enviando um InternalId que ainda não foi utilizado para a entidade informada."
									Else
										cIntID      := ""
										cCodSeq     := padr(Alltrim(TURXRetId(cMarca,"G4D","G4D_SEQ"	,cExtID		,@cIntID,6)),TamSx3("G4D_SEQ")[1])
									
										cCodBan     := If(!Empty(cCodBan),StrZero(Val(cCodBan),TamSx3("G4D_CODBAN")[1]),"")
										dbSelectArea("G3D")
										G3D->(dbSetOrder(1))
										If cOwner == '1'
											cCodCard := padr(Alltrim(TURXRetId(cMarca,"G3J","G3J_CODIGO"	,cCardExt	,NIL	,3,@cErro)),TamSx3("G4D_CODCAR")[1])
										Else
											cCodCard := padr(Alltrim(TURXRetId(cMarca,"G3D","G3D_CODIGO"	,cCardExt	,NIL	,3,@cErro)),TamSx3("G4D_CODCAR")[1])
										Endif
										If !Empty(cCardExt) .and. !Empty(cErro)
											lRet     := .F.
											cMsgErro := cErro
										Endif
		
										If lRet .and. Empty(cIntID)
											cCodSeq	:= StrZero(Val(oModelG4D:GetValue("G4D_SEQ",oModelG4D:Length()))+1,TamSx3("G4D_SEQ")[1])
											cIntID	:= TURXMakeId(Alltrim(cNumID)+ "|" + Alltrim(cIdItem) + "|" + Alltrim(cNumSeq) + "|" + Alltrim(cCodSeq),"G4D")
										Endif
										
										If lRet .and. !lDelete .and. !oModelG4D:SeekLine({{"G4D_SEQ",cCodSeq}})
											If !Empty(oModelG4D:GetValue('G4D_PROPRI'))
												nLine := oModelG4D:AddLine()
												oModelG4D:GoLine(nLine)
											Endif
											aAdd(aDados,{"G4D_SEQ"	,cCodSeq		,cListOfCard + '/SequenceInternalId'})
										Endif
										
										If lRet .and. !lDelete
											aAdd(aDados,{"G4D_PROPRI"	,			,cListOfCard + '/Owner'})
											aAdd(aDados,{"G4D_CODCAR"	,cCodCard	,cListOfCard + '/CardInternalId'})
											aAdd(aDados,{"G4D_NUMCAR"	,			,cListOfCard + '/CardNumber'})
											aAdd(aDados,{"G4D_CODBAN"	,cCodBan	,cListOfCard + '/CardCompany'})
											aAdd(aDados,{"G4D_TITULA"	,			,cListOfCard + '/CardOwnerName'})
											aAdd(aDados,{"G4D_MESVAL"	,			,cListOfCard + '/CardExpiringMonth'})
											aAdd(aDados,{"G4D_ANOVAL"	,			,cListOfCard + '/CardExpiringYear'})
											aAdd(aDados,{"G4D_QTDPAR"	,			,cListOfCard + '/InstallmentsAmount'})
											aAdd(aDados,{"G4D_NSU"		,			,cListOfCard + '/ApprovalCode'})
											aAdd(aDados,{"G4D_DTOPER"	,			,cListOfCard + '/TransactionDate'})
											
										Endif
										If ExistBlock("TURI034EXT")
											cExtID := ExecBlock("TURI034EXT",.F.,.F.,{cIntID,cExtID,'G4D'})
										EndIf
										For n1 := 1 to Len(aDados)
											If !TxGetNdXml(oXml,aDados[n1][3],oModelG4D,aDados[n1][1],aDados[n1][2] )
												lRet := .F.
												Exit
											Endif
										Next
										TxDestroy(aDados)
										aAdd(aIntID,{'PaymentCreditCard',cExtID,cIntID,'G4D','G4D_SEQ'})
										aAdd(aDetalhe,{'G4D',cIdItem+cNumSeq+cCodSeq})
										If (lRet  .and. !oModelG4D:VldLineData()) .or. !lRet
											lRet := .F.
											Exit
										Endif
									EndIf
								Next
								If !lRet
									Exit
								Endif
							Endif
							
							If lRet .and. (nCont1 := oXml:xPathChildCount(cListItens+'/ListOfApportionment') ) > 0
								For nT := 1 To nCont1
									cListOfApp := cListItens+'/ListOfApportionment/Apportionment['+ cValToChar(nT) +"]"
									aDados	:= {}
									cLjEntit	:= Alltrim(oXml:XPathGetNodeValue(cListOfApp + '/ReferenceStoreInternalId'))
									cExtID		:= Alltrim(oXml:XPathGetNodeValue(cListOfApp + '/AdditionalEntityTypeInternalId'))
									cAddExtID	:= Alltrim(oXml:XPathGetNodeValue(cListOfApp + '/AdditionalEntityItemInternalId'))
									cPercetn	:= Alltrim(oXml:XPathGetNodeValue(cListOfApp + '/Percentage'))
									
									cIntID	:= ""
									cTpEnt	:= padr(Alltrim(TURXRetId(cMarca,"G3E","G3E_CODIGO"	,cExtID		,@cIntID,3)),TamSx3("G4A_TPENT")[1])
									If !Empty(cAddExtID)
										cItemEnt:= padr(Alltrim(TURXRetId(cMarca,"G3G","G3G_ITEM"	,cAddExtID		,nil	,6)),TamSx3("G4A_ITEM")[1])
									Else
										cItemEnt:= Alltrim(oXml:XPathGetNodeValue(cListOfApp + '/AdditionalEntityItemCode'))
									Endif
									
									If (aClient := IntCliInt(cLjEntit,cMarca))[1]
										cLjEntit:= padr(aClient[2][4],TamSx3("G4A_LOJA")[1])
									Else
										lRet     := .F.
										cMsgErro := aClient[2]
									Endif
									TxDestroy(aClient)
									If lRet .and. !lDelete .and. !oModelG4A:SeekLine({{"G4A_TPENT",cTpEnt}, {'G4A_LOJA',cLjEntit }, {'G4A_ITEM',cItemEnt }})
										If !Empty(oModelG4A:GetValue('G4A_ITEM'))
											nLine := oModelG4A:AddLine()
											oModelG4A:GoLine(nLine)
										Endif
										aAdd(aDados,{"G4A_TPENT"	,cTpEnt})
										aAdd(aDados,{"G4A_LOJA"	,cLjEntit})
										aAdd(aDados,{"G4A_ITEM"	,cItemEnt})
										
									Endif
									If lRet .and. !lDelete
										aAdd(aDados,{"G4A_PERRAT"	,Val(cPercetn) })
									Endif
									For n1 := 1 to Len(aDados)
										If !TxSetVal(oModelG4A,aDados[n1][1],aDados[n1][2])
											lRet := .F.
											Exit
										Endif
									Next
									TxDestroy(aDados)
									If (lRet .and. !oModelG4A:VldLineData()).or. !lRet
										lRet := .F.
										Exit
									Endif
									aAdd(aDetalhe,{'G4A', cIdItem+cNumSeq+cLjEntit+cTpEnt+cItemEnt})
								Next
								If !lRet
									Exit
								Endif
							Endif
						
							cListReserv := cListItens+'/BookingDocument'
							If lRet .and. oXml:XPathHasNode( cListReserv )
								aDados	    := {}
								cVendor	    := Alltrim(oXml:XPathGetNodeValue(cListReserv+"/ProductVendorInternalId"))
								cPosto		:= Alltrim(oXml:XPathGetNodeValue(cListReserv+"/ServiceStationInternalId"))
								cRepVendor	:= Alltrim(oXml:XPathGetNodeValue(cListReserv+"/ReportVendorInternalId"))
								cMoeda		:= Alltrim(oXml:XPathGetNodeValue(cListReserv+"/TravelCurrencyInternalId"))
								cEmission	:= Alltrim(oXml:XPathGetNodeValue(cListReserv+"/EmissionAgentInternalId"))
								cBookAgt	:= Alltrim(oXml:XPathGetNodeValue(cListReserv+"/BookingAgentInternalId"))
								cFrontSys	:= Alltrim(oXml:XPathGetNodeValue(cListReserv+"/FrontSystemInternalId"))
								
								If (aForn := IntForInt(cVendor,cMarca))[1]
									cForn		:= padr(aForn[2][3],TamSx3("G3R_FORNEC")[1] )
									cForLj		:= padr(aForn[2][4],TamSx3("G3R_LOJA")[1] )
								Else
									lRet     := .F. 
									cMsgErro := aForn[2]
								Endif
								TxDestroy(aForn)
								cPosto		:= padr(Alltrim(TURXRetId(cMarca,"G3M","G3M_CODIGO"	,cPosto 	,nil	,3,@cErro)),TamSx3("G3R_POSTOR")[1] )
								If !Empty(cErro)
									lRet := .F.
									cMsgErro := cErro
								Endif
								If !Empty(cRepVendor)
									If (aForn := IntForInt(cRepVendor,cMarca))[1]
										cRForn		:= padr(aForn[2][3],TamSx3("G3R_FORREP")[1] )
										cRForLj	:= padr(aForn[2][4],TamSx3("G3R_LOJREP")[1] )
									Else
										lRet     := .F. 
										cMsgErro := aForn[2]
									Endif
									TxDestroy(aForn)
								Endif
								cMoeda		:= padr(Alltrim(TURXRetId(cMarca,"G5T","G5T_CODIGO"	,cMoeda		,nil	,3)),TamSx3("G3R_MOEDA")[1] )
								cEmission	:= padr(Alltrim(TURXRetId(cMarca,"G3H","G3H_CODAGE"	,cEmission	,nil	,3)),TamSx3("G3R_AGEMIS")[1] )
								cBookAgt	:= padr(Alltrim(TURXRetId(cMarca,"G3H","G3H_CODAGE"	,cBookAgt	,nil	,3)),TamSx3("G3R_AGRESE")[1] )
								cFrontSys	:= padr(Alltrim(TURXRetId(cMarca,"G4K","G4K_CODIGO"	,cFrontSys	,nil	,3)),TamSx3("G3R_SISORI")[1] )
								
								If lRet .and. !lDelete
									aAdd(aDados,{'G3R_FORNEC',cForn		,cListReserv+"/ProductVendorInternalId"	})
									aAdd(aDados,{'G3R_LOJA'  ,cForLj	,cListReserv+"/ProductVendorInternalId"	})
									aAdd(aDados,{'G3R_DESTIN',			,cListReserv+"/Destination"					})
									aAdd(aDados,{'G3R_POSTOR',cPosto	,cListReserv+"/ServiceStationInternalId"	})
									aAdd(aDados,{'G3R_FORREP',cRForn	,cListReserv+"/ReportVendorInternalId"		})
									aAdd(aDados,{'G3R_LOJREP',cRForLj	,cListReserv+"/ReportVendorInternalId"		})
									aAdd(aDados,{'G3R_MOEDA' ,cMoeda	,cListReserv+"/TravelCurrencyInternalId"	})
									aAdd(aDados,{'G3R_AGEMIS',cEmission	,cListReserv+"/EmissionAgentInternalId"	})
									aAdd(aDados,{'G3R_AGRESE',cBookAgt	,cListReserv+"/BookingAgentInternalId"		})
									aAdd(aDados,{'G3R_TOURCD',			,cListReserv+"/TourCode"						})
									aAdd(aDados,{'G3R_OBS'   ,			,cListReserv+"/BookingObservations"		})
									aAdd(aDados,{'G3R_SISORI',cFrontSys	,cListReserv+"/FrontSystemInternalId"		})
									aAdd(aDados,{'G3R_LOCGDS',			,cListReserv+"/GDSLocator"					})
									aAdd(aDados,{'G3R_DTCONF',			,cListReserv+"/BookingConfirmationDate"	})
									aAdd(aDados,{'G3R_FORMCF',			,cListReserv+"/BookingConfirmationType"	})
									aAdd(aDados,{'G3R_IDCONF',			,cListReserv+"/BookingConfirmationCode"	})
								Endif
								For n1 := 1 to Len(aDados)
									If !TxGetNdXml(oXml,aDados[n1][3],oModelG3R,aDados[n1][1],aDados[n1][2] )
										lRet := .F.
										Exit
									Endif
								Next
								TxDestroy(aDados)
								If !lRet
									Exit
								Endif
								If lRet .and. (nCont1 := oXml:xPathChildCount(cListReserv+'/ListOfQuotedFares') ) > 0
									For nT := 1 To nCont1
										cListOfQuo := cListReserv+'/ListOfQuotedFares/QuotedFares['+ cValToChar(nT) +"]"
										aDados	:= {}
										cExtID		:= Alltrim(oXml:XPathGetNodeValue(cListOfQuo + '/QuotedFareInternalId'))
										cAeroOri	:= Alltrim(oXml:XPathGetNodeValue(cListOfQuo + '/AirportOriginInternalId'))
										cAeroDes	:= Alltrim(oXml:XPathGetNodeValue(cListOfQuo + '/AirportDestinyInternalId'))
										cMoeda		:= Alltrim(oXml:XPathGetNodeValue(cListOfQuo + '/TravelCurrencyInternalId'))

										// validação de duplicidade chave externa - Tarifas cotadas
										If nOpc == MODEL_OPERATION_INSERT .And. (aVldChvExt := TXVldChvExt(RetSqlName('G45'), 'G45', cExtID))[1]
											lRet     := .F.
											cErro    := I18N(STR0016, {'G45', aVldChvExt[2]})	// "A chave externa enviada para a endidade #1 já foi utilizada para integração do RV #2"
											oModel:SetErrorMessage("G45_ITENS", "G45_SEQ", "G45_ITENS", "G45_SEQ", "TI034ChvDpl", cErro, STR0017, cExtID)	// "Reenvie o XML enviando um InternalId que ainda não foi utilizado para a entidade informada."
											Exit
										EndIf 
										
										cIntID		:= ""
										cCodSeq	:= padr(Alltrim(TURXRetId(cMarca,"G45","G45_SEQ"		,cExtID		,@cIntID,6)),TamSx3("G45_SEQ")[1] )
										cMoeda		:= padr(Alltrim(TURXRetId(cMarca,"G5T","G5T_CODIGO"	,cMoeda		,nil	,3)),TamSx3("G45_MOEDTC")[1] )
										cAeroOri	:= padr(Alltrim(TURXRetId(cMarca,"G3B","G3B_CODIGO"	,cAeroOri	,nil	,3)),TamSx3("G45_AERORI")[1] )
										cAeroDes	:= padr(Alltrim(TURXRetId(cMarca,"G3B","G3B_CODIGO"	,cAeroDes	,nil	,3)),TamSx3("G45_AERDES")[1] )
										
										If Empty(cIntID)
											cCodSeq	:= StrZero(Val(oModelG45:GetValue("G45_SEQ",oModelG45:Length()))+1,TamSx3("G45_SEQ")[1])
											cIntID	:= TURXMakeId(Alltrim(cNumID)+ "|" + Alltrim(cIdItem) + "|" + Alltrim(cNumSeq) + "|" + Alltrim(cCodSeq),"G45")
										Endif
										
										If !lDelete .and. !oModelG45:SeekLine({{"G45_SEQ",cCodSeq}})
											If !Empty(oModelG45:GetValue('G45_CODCIA'))
												nLine := oModelG45:AddLine()
												oModelG45:GoLine(nLine)
											Endif
											aAdd(aDados,{"G45_SEQ"	,cCodSeq	,cListOfQuo + '/QuotedFareInternalId'	})
										EndIf
										
										If !lDelete
											dbSelectArea("G3B")
											G3B->(dbSetOrder(1))
											
											aAdd(aDados,{'G45_CODCIA',			,cListOfQuo + '/AirlineShortName'})
											aAdd(aDados,{'G45_AERORI',cAeroOri	,cListOfQuo + '/AirportOriginInternalId' })
											aAdd(aDados,{'G45_AERDES',cAeroDes 	,cListOfQuo + '/AirportDestinyInternalId'	})
											aAdd(aDados,{'G45_HRFIM'	,			,cListOfQuo + '/DepartureTime'	})
											aAdd(aDados,{'G45_QTDCON',			,cListOfQuo + '/ConnectionsAmount'})
											aAdd(aDados,{'G45_QTDESC',			,cListOfQuo + '/ScalesAmount'	})
											aAdd(aDados,{'G45_MOEDTC',cMoeda 	,cListOfQuo + '/TravelCurrencyInternalId'	})
											aAdd(aDados,{'G45_TARIFA',			,cListOfQuo + '/FareValue'	})
											aAdd(aDados,{'G45_TAXA'	,			,cListOfQuo + '/TaxValue'	})
										Endif
										If ExistBlock("TURI034EXT")
											cExtID := ExecBlock("TURI034EXT",.F.,.F.,{cIntID,cExtID,'G45'})
										EndIf
										For n1 := 1 to Len(aDados)
											If !TxGetNdXml(oXml,aDados[n1][3],oModelG45,aDados[n1][1],aDados[n1][2] )
												lRet := .F.
												Exit
											Endif
										Next
										TxDestroy(aDados)
										If (lRet .and. !oModelG45:VldLineData()) .or. !lRet
											lRet := .F.
											Exit
										Endif
										aAdd(aIntID,{'QuotedFares',cExtID,cIntID,'G45','G45_SEQ'})
										aAdd(aDetalhe,{'G45',cIdItem+cNumSeq+cCodSeq})
									Next
									If !lRet 
										Exit
									Endif
								Endif
								If lRet .and. (nCont1 := oXml:xPathChildCount(cListReserv+'/ListOfRates') ) > 0
									For nT := 1 To nCont1
										cListOfRat  := cListReserv+'/ListOfRates/Rates['+ cValToChar(nT) +"]"
										aDados      := {}
										cExtID		:= Alltrim(oXml:XPathGetNodeValue(cListOfRat+'/RatesInternalId'))
										cCodTx		:= Alltrim(oXml:XPathGetNodeValue(cListOfRat+'/TravelRatesInternalId'))
										cMoeda		:= Alltrim(oXml:XPathGetNodeValue(cListOfRat+'/TravelCurrencyInternalId'))

										// validação de duplicidade chave externa - Taxas
										If nOpc == MODEL_OPERATION_INSERT .And. (aVldChvExt := TXVldChvExt(RetSqlName('G46'), 'G46', cExtID))[1]
											lRet     := .F.
											cErro    := I18N(STR0016, {'G46', aVldChvExt[2]})	// "A chave externa enviada para a endidade #1 já foi utilizada para integração do RV #2"
											oModel:SetErrorMessage("G46_ITENS", "G46_SEQTAX", "G46_ITENS", "G46_SEQTAX", "TI034ChvDpl", cErro, STR0017, cExtID)		// "Reenvie o XML enviando um InternalId que ainda não foi utilizado para a entidade informada."
											Exit
										EndIf 

										cIntID		:= ''
										cCodSeq     := padr(Alltrim(TURXRetId(cMarca,"G46","G46_SEQTAX"	,cExtID	,@cIntID	,6)),TamSx3("G46_SEQTAX")[1] )
										cMoeda		:= padr(Alltrim(TURXRetId(cMarca,"G5T","G5T_CODIGO"	,cMoeda	,nil		,3)),TamSx3("G46_MOEDFO")[1] )
										cCodTx		:= padr(Alltrim(TURXRetId(cMarca,"G3A","G3A_CODIGO"	,cCodTx	,nil		,3)),TamSx3("G46_CODTX")[1] )
										
										If Empty(cIntID)
											cCodSeq	:= StrZero(Val(oModelG46:GetValue("G46_SEQTAX",oModelG46:Length()))+1,TamSx3("G46_SEQTAX")[1])
											cIntID	:= TURXMakeId(Alltrim(cNumID)+ "|" + Alltrim(cIdItem) + "|" + Alltrim(cNumSeq) + "|" + Alltrim(cCodSeq),"G46")
										Endif
										
										If !lDelete .and. !oModelG46:SeekLine({{"G46_SEQTAX",cCodSeq}})
											nLine := oModelG46:AddLine()
											oModelG46:GoLine(nLine)
											aAdd(aDados,{'G46_SEQTAX',cCodSeq,cListOfRat+'/RatesInternalId'})
										EndIf
										If !lDelete
											aAdd(aDados,{'G46_EMISS'	,			,cListOfRat+'/IssueDate'})
											aAdd(aDados,{'G46_CODTX'	,cCodTx	,cListOfRat+'/TravelRatesInternalId'})
											aAdd(aDados,{'G46_VLBASE',			,cListOfRat+'/Value'})
											aAdd(aDados,{'G46_MOEDFO',cMoeda	,cListOfRat+'/TravelCurrencyInternalId'})
											aAdd(aDados,{'G46_TXCAMB',			,cListOfRat+'/Exchange'})
											aAdd(aDados,{'G46_OBS'	,			,cListOfRat+'/Observations'})
										Endif
										If ExistBlock("TURI034EXT")
											cExtID := ExecBlock("TURI034EXT",.F.,.F.,{cIntID,cExtID,'G46'})
										EndIf
										For n1 := 1 to Len(aDados)
											If !TxGetNdXml(oXml,aDados[n1][3],oModelG46,aDados[n1][1],aDados[n1][2] )
												lRet := .F.
												Exit
											Endif
										Next
										TxDestroy(aDados)
										aAdd(aIntID,{'Rates',cExtID,cIntID,'G46','G46_SEQTAX'})
										aAdd(aDetalhe,{'G46',cIdItem+cNumSeq+cCodSeq})
										If (lRet .and. !oModelG46:VldLineData()) .or. !lRet
											lRet := .F.
											Exit
										Endif
									Next
									If !lRet
										Exit
									Endif
								Endif
								If lRet .and. (nCont1 := oXml:xPathChildCount(cListReserv+'/ListOfExtras') ) > 0
									For nT := 1 To nCont1
										cListOfExt := cListReserv+'/ListOfExtras/Extras['+ cValToChar(nT) +"]"
										aDados	:= {}
										cExtID		:= Alltrim(oXml:XPathGetNodeValue(cListOfExt+'/ExtrasInternalId'))
										cMoeda		:= Alltrim(oXml:XPathGetNodeValue(cListOfExt+'/TravelCurrencyInternalId'))
										
										// validação de duplicidade chave externa - Extras
										If nOpc == MODEL_OPERATION_INSERT .And. (aVldChvExt := TXVldChvExt(RetSqlName('G47'), 'G47', cExtID))[1]
											lRet     := .F.
											cErro    := I18N(STR0016, {'G47', aVldChvExt[2]})	// "A chave externa enviada para a endidade #1 já foi utilizada para integração do RV #2"
											oModel:SetErrorMessage("G47_ITENS", "G47_SEQ", "G47_ITENS", "G47_SEQ", "TI034ChvDpl", cErro, STR0017, cExtID)	// "Reenvie o XML enviando um InternalId que ainda não foi utilizado para a entidade informada." 
											Exit
										EndIf 

										cIntID		:= ''
										cCodSeq	:= padr(Alltrim(TURXRetId(cMarca,"G47","G47_SEQ"	,cExtID	,@cIntID	,6)),TamSx3("G47_SEQ")[1] )
										cMoeda		:= padr(Alltrim(TURXRetId(cMarca,"G5T","G5T_CODIGO"	,cMoeda		,nil	,3)),TamSx3("G47_MOEDFO")[1] )
										
										If Empty(cIntID)
											cCodSeq	:= StrZero(Val(oModelG47:GetValue("G47_SEQ",oModelG47:Length()))+1,TamSx3("G47_SEQ")[1])
											cIntID	:= TURXMakeId(Alltrim(cNumID)+ "|" + Alltrim(cIdItem) + "|" + Alltrim(cNumSeq) + "|" + Alltrim(cCodSeq),"G47")
										Endif
										
										If !lDelete .and. !oModelG47:SeekLine({{"G47_SEQ",cCodSeq}})
											If !Empty(oModelG47:GetValue('G47_EMISS'))
												nLine := oModelG47:AddLine()
												oModelG47:GoLine(nLine)
											Endif
											aAdd(aDados,{'G47_SEQ'	,cCodSeq	,cListOfExt+'/ExtrasInternalId'	})
										EndIf
										If !lDelete
											aAdd(aDados,{'G47_EMISS'	,		,cListOfExt+'/IssueDate'	})
											aAdd(aDados,{'G47_EXTRA'	,		,cListOfExt+'/Description'	})
											aAdd(aDados,{'G47_MOEDFO',cMoeda,cListOfExt+'/TravelCurrencyInternalId'	})
											aAdd(aDados,{'G47_TXCAMB',		,cListOfExt+'/Exchange'	})
											aAdd(aDados,{'G47_VLUNIT',		,cListOfExt+'/UnitaryValue'	})
											aAdd(aDados,{'G47_QUANT'	,		,cListOfExt+'/Quantity'	})
											aAdd(aDados,{'G47_TOTFOR',		,cListOfExt+'/AmountValue'	})
											aAdd(aDados,{'G47_OBS'	,		,cListOfExt+'/Observations'	})
										Endif
										If ExistBlock("TURI034EXT")
											cExtID := ExecBlock("TURI034EXT",.F.,.F.,{cIntID,cExtID,'G47'})
										EndIf
										For n1 := 1 to Len(aDados)
											If !TxGetNdXml(oXml,aDados[n1][3],oModelG47,aDados[n1][1],aDados[n1][2] )
												lRet :=  .F.
												Exit
											Endif
										Next
										TxDestroy(aDados)
										If (lRet .and. !oModelG47:VldLineData()) .or. !lRet
											lRet := .F.
											Exit
										Endif
										aAdd(aIntID,{'Extras',cExtID,cIntID,'G47','G47_SEQ'})
										aAdd(aDetalhe,{'G47',cIdItem+cNumSeq+cCodSeq})
									Next
									If !lRet
										Exit
									Endif
								Endif
								
								If (nCont1 := oXml:xPathChildCount(cListReserv+'/ListOfTaxes') ) > 0
									For nT := 1 To nCont1
										cListOfTax := cListReserv+'/ListOfTaxes/Taxes['+ cValToChar(nT) +"]"
										aDados	:= {}
								
										cExtID		:= Alltrim(oXml:XPathGetNodeValue(cListOfTax+'/TravelTaxInternalId'))
										cTax		:= Alltrim(oXml:XPathGetNodeValue(cListOfTax+'/TaxInternalId'))
										cMoeda		:= Alltrim(oXml:XPathGetNodeValue(cListOfTax+'/TravelCurrencyInternalId'))
										
										// validação de duplicidade chave externa - Impostos
										If nOpc == MODEL_OPERATION_INSERT .And. (aVldChvExt := TXVldChvExt(RetSqlName('G49'), 'G49', cExtID))[1]
											lRet     := .F.
											cErro    := I18N(STR0016, {'G49', aVldChvExt[2]})	// "A chave externa enviada para a endidade #1 já foi utilizada para integração do RV #2"
											oModel:SetErrorMessage("G49_ITENS", "G49_SEQ", "G49_ITENS", "G49_SEQ", "TI034ChvDpl", cErro, STR0017, cExtID)	// "Reenvie o XML enviando um InternalId que ainda não foi utilizado para a entidade informada."
											Exit
										EndIf 

										cIntID		:= ''
										cCodSeq	:= padr(Alltrim(TURXRetId(cMarca,"G49","G49_SEQ"		,cExtID	,@cIntID	,6)),TamSx3("G49_SEQ")[1] )
										cMoeda		:= padr(Alltrim(TURXRetId(cMarca,"G5T","G5T_CODIGO"	,cMoeda	,nil	,3)),TamSx3("G49_MOEDA")[1] )
										cTax		:= padr(Alltrim(TURXRetId(cMarca,"G5R","G5R_CODIGO"	,cTax		,nil	,3)),TamSx3("G49_CODIMP")[1] )
										
										If Empty(cIntID)
											cCodSeq	:= StrZero(Val(oModelG49:GetValue("G49_SEQ",oModelG49:Length()))+1,TamSx3("G49_SEQ")[1])
											cIntID	:= TURXMakeId(Alltrim(cNumID)+ "|" + Alltrim(cIdItem) + "|" + Alltrim(cNumSeq) + "|" + Alltrim(cCodSeq),"G49")
										Endif
										
										If !lDelete .and. !oModelG49:SeekLine({{"G49_SEQ",cCodSeq}})
											If !Empty(oModelG49:GetValue('G49_CODIMP'))
												nLine := oModelG49:AddLine()
												oModelG49:GoLine(nLine)
											Endif
											aAdd(aDados,{'G49_SEQ'	,cCodSeq	,cListOfTax+'/TravelTaxInternalId'})
										EndIf
										If !lDelete
											aAdd(aDados,{'G49_CODIMP',cTax	,cListOfTax+'/TaxInternalId'			})
											aAdd(aDados,{'G49_DESIMP',		,cListOfTax+'/Description'				})
											aAdd(aDados,{'G49_MOEDA'	,cMoeda	,cListOfTax+'/TravelCurrencyInternalId'})
											aAdd(aDados,{'G49_BASE'	,		,cListOfTax+'/TaxCalculationBase'		})
											aAdd(aDados,{'G49_ALIQ'	,		,cListOfTax+'/TaxRate'					})
											aAdd(aDados,{'G49_VALOR'	,		,cListOfTax+'/AppliedTaxValue'			})
										Endif
										If ExistBlock("TURI034EXT")
											cExtID := ExecBlock("TURI034EXT",.F.,.F.,{cIntID,cExtID,'G49'})
										EndIf
										For n1 := 1 to Len(aDados)
											If !TxGetNdXml(oXml,aDados[n1][3],oModelG49,aDados[n1][1],aDados[n1][2] )
												lRet := .F.
												Exit
											Endif
										Next
										TxDestroy(aDados)
										If (lRet .and. !oModelG49:VldLineData()) .or. !lRet
											lRet := .F.
											Exit
										Endif
										aAdd(aIntID,{'Taxes',cExtID,cIntID,'G49','G49_SEQ'})
										aAdd(aDetalhe,{'G49',cIdItem+cNumSeq+cCodSeq})
									Next
									If !lRet
										Exit
									Endif
								Endif
										
										
								If lRet .and. (nCont1 := oXml:xPathChildCount(cListReserv+'/ListOfPassenger') ) > 0
									For nT := 1 To nCont1
										aDados      := {}
										cListPassag := cListReserv+'/ListOfPassenger/Passenger['+ cValToChar(nT) +']'
										cExtPax     := Alltrim(oXml:XPathGetNodeValue(cListPassag+"/PassengerCode"))
										cExtID      := Alltrim(oXml:XPathGetNodeValue(cListPassag+"/PassengerInternalId"))
										cContato    := Alltrim(oXml:XPathGetNodeValue(cListPassag+"/ContactInternalId"))
										
										// validação de duplicidade chave externa - Passageiros
										If nOpc == MODEL_OPERATION_INSERT .And. (aVldChvExt := TXVldChvExt(RetSqlName('G3S'), 'G3S', cExtID))[1]
											lRet     := .F.
											cErro    := I18N(STR0016, {'G3S', aVldChvExt[2]})	// "A chave externa enviada para a endidade #1 já foi utilizada para integração do RV #2"
											oModel:SetErrorMessage("G3S_ITENS", "G3S_CODPAX", "G3S_ITENS", "G3S_CODPAX", "TI034ChvDpl", cErro, STR0017, cExtID)		// "Reenvie o XML enviando um InternalId que ainda não foi utilizado para a entidade informada."
											Exit
										EndIf 

										cIntID      := ''
										cCodPas     := padr(Alltrim(TURXRetId(cMarca,"G3S","G3S_CODPAX"	,cExtID	,@cIntID	,6)),TamSx3("G3S_CODPAX")[1] )
										cContato    := padr(Alltrim(TURXRetId(cMarca,"SU5","U5_CODCONT"	,cContato	,nil	,3)),TamSx3("G3S_CONTAT")[1] )
										
										If Empty(cIntID)
											cCodPas	:= StrZero(Val(oModelG3S:GetValue("G3S_CODPAX",oModelG3S:Length()))+1,TamSx3("G3S_CODPAX")[1])
											cIntID	:= TURXMakeId(Alltrim(cNumID)+ "|" + Alltrim(cIdItem) + "|" + Alltrim(cNumSeq) + "|" + Alltrim(cCodPas),"G3S")
										Endif
										
										If !lDelete .and. !oModelG3S:SeekLine({{"G3S_CODPAX",cCodPas}})
											If !Empty(oModelG3S:GetValue('G3S_TPPAX')) .or. oModelG3S:IsDeleted()
												nLine := oModelG3S:AddLine()
												oModelG3S:GoLine(nLine)
											Endif
											aAdd(aDados,{"G3S_CODPAX",cCodPas		,cListPassag+"/PassengerInternalId"})
										EndIf
										If !lDelete .AND. FwFldGet('G3R_DETPAX') == "1"
											aAdd(aDados,{'G3S_CONTAT'	,cContato	,cListPassag+"/ContactInternalId"	})
											aAdd(aDados,{"G3S_TPPAX"		,			,cListPassag+'/PAXType'			})
											aAdd(aDados,{"G3S_TRATAM"	,			,cListPassag+'/Treatment'		})
											aAdd(aDados,{"G3S_PRINOM"	,			,cListPassag+'/FirstName'		})
											aAdd(aDados,{"G3S_ULTNOM" 	,			,cListPassag+'/LastName'			})
											aAdd(aDados,{"G3S_NOME" 		,			,cListPassag+'/FullName'			})
											aAdd(aDados,{"G3S_MATRIC"	,			,cListPassag+'/Registration'	})
											aAdd(aDados,{"G3S_SEXO"		,			,cListPassag+'/Gender'			})
											aAdd(aDados,{"G3S_NACION"	,			,cListPassag+'/Nationality'		})
											aAdd(aDados,{"G3S_DTNASC"	,			,cListPassag+'/BirthDate'		})
											aAdd(aDados,{"G3S_EMAIL"		,			,cListPassag+'/PAXEmail'			})
											aAdd(aDados,{"G3S_VIP"		,			,cListPassag+'/VIP'				})
											aAdd(aDados,{"G3S_TERCEI"	,			,cListPassag+'/Outsourced'		})
										Endif
										If ExistBlock("TURI034EXT")
											cExtID := ExecBlock("TURI034EXT",.F.,.F.,{cIntID,cExtID,'G3S'})
										EndIf
										For n1 := 1 to Len(aDados)
											If !TxGetNdXml(oXml,aDados[n1][3],oModelG3S,aDados[n1][1],aDados[n1][2] )
												lRet := .F.
												Exit
											Endif
										Next
										TxDestroy(aDados)
										If !lRet
											Exit
										Endif
										If oModel:GetOperation() == MODEL_OPERATION_UPDATE
											Tur034InfA()
										Endif
										aAdd(aPassenger,{cExtPax,cCodPas})
										aAdd(aIntID,{'Passenger',cExtID,cIntID,'G3S','G3S_CODPAX'})
										aAdd(aDetalhe,{'G3S',cIdItem+cNumSeq+cCodPas})
								
										If lRet .and. (nCont2 := oXml:xPathChildCount(cListPassag+ '/ListOfAdditionalEntities') ) > 0
											For nA := 1 To nCont2
												cListAddEnt	:= cListPassag+ '/ListOfAdditionalEntities/AdditionalEntities['+ cValToChar(nA) +']'
										
												If !Empty( cExtID := Alltrim(oXml:XPathGetNodeValue(cListAddEnt+"/AdditionalEntityTypeInternalId")) )
													cIntID		:= ""
													cLjExtEnt	:= Alltrim(oXml:XPathGetNodeValue(cListAddEnt+"/ReferenceStoreInternalId"))
													cTpEnt		:= padr(Alltrim(TURXRetId(cMarca,"G3E","G3E_CODIGO"	,cExtID	,@cIntID,3,@cErro)),TamSx3("G4B_TPENT")[1] )
													If !Empty(cExtID) .and. !Empty(cErro)
														lRet     := .F.
														cMsgErro := cErro
													Endif
													If !Empty(cItemExtId:=  Alltrim(oXml:XPathGetNodeValue(cListAddEnt+"/AdditionalEntityItemInternalId")) )
														cItemEnt	:= padr(Alltrim(TURXRetId(cMarca,"G3G","G3G_ITEM"	,cItemExtId	,nil	,6,@cErro)),TamSx3("G4B_ITEM")[1] )
														If Empty(cItemEnt) .and. !Empty(cErro)
															lRet     := .F.
															cMsgErro := cErro
														Endif
													Else
														cItemEnt	:= padr(Alltrim(oXml:XPathGetNodeValue(cListAddEnt+"/AdditionalEntityItemCode")),TamSx3("G4B_ITEM")[1])
													Endif
													If !Empty(cLjExtEnt)
														If (aClient := IntCliInt(cLjExtEnt,cMarca))[1]
															cCliEntit:= padr(aClient[2][3],TamSx3("A1_COD")[1])
															cLjEntit:= padr(aClient[2][4],TamSx3("G4B_LOJA")[1])
														Else
															lRet     := .F.
															cMsgErro :=  aClient[2]
														Endif
														TxDestroy(aClient)
													Endif
													G3F->(DbSetOrder(1))
													G3G->(DbSetOrder(1))
													cSolucao	:= STR0011 + RTrim(cCodPas)//"Verifique as Entidades do Passageiro: "
													If !G3F->(DbSeek(xFilial('G3F')+cCliEntit+cLjEntit+cTpEnt))
														lRet := .F.
														cErro		:= STR0010//"Tipo de Entidade não vinculada ao Cliente"
														cReferen	:= RTrim(cTpEnt)+" - "+ RTrim(Posicione("G3E",1,xFilial("G3E")+cTpEnt,"G3E->G3E_DESCR"))
														oModel:SetErrorMessage("G4B_ITENS",'G4B_TPENT',"G4B_ITENS",'G4B_TPENT',"Turi034EntAdd1",cErro,cSolucao,cReferen)
													ElseIf !Empty(cItemExtId) .and. !G3G->(DbSeek(xFilial('G3G')+cCliEntit+cLjEntit+cTpEnt+cItemEnt))
														lRet := .F.
														cErro		:= STR0012//"Item da Entidade não vinculada ao Cliente"
														cReferen	:= RTrim(cItemEnt)+" "+ RTrim(Posicione("G3G",1,xFilial("G3G")+cCliEntit+cLjEntit+cTpEnt+cItemEnt,"G3G->G3G_DESCR"))
														oModel:SetErrorMessage("G4B_ITENS",'G4B_ITEM',"G4B_ITENS",'G4B_ITEM',"Turi034EntAdd2",cErro,cSolucao,cReferen)
													Endif
													If !lRet
														Exit
													Endif
													If !lDelete
														If oModelG4B:SeekLine({ {'G4B_TPENT',cTpEnt} })
															If !oModelG4B:SetValue('G4B_ITEM' ,cItemEnt	)
																lRet := .F.
															Endif
															If lRet .and. !oModelG4B:SetValue('G4B_LOJA' ,cLjEntit	)
																lRet := .F.
															Endif
														Else
															lRet := .F.
															oModel:SetErrorMessage("G4B_ITENS",'G4B_TPENT',"G4B_ITENS",'G4B_TPENT',"Turi034EntAdd",STR0010,STR0011 + RTrim(cCodPas),RTrim(cTpEnt)+" - "+ RTrim(Posicione("G3E",1,xFilial("G3E")+cTpEnt,"G3E->G3E_DESCR")))
														Endif
													Endif
													If (lRet .And. !oModelG4B:VldLineData()) .or. !lRet
														lRet := .F.
														Exit
													Endif
												Endif
											Next
										Endif
										
										If (lRet .and. !oModelG3S:VldLineData()) .or. !lRet
											lRet	:= .F.
											Exit
										Endif
									Next
								Endif
						
								cReemb	:= cListReserv+'/Refund'
								If lRet .and. oXml:XPathHasNode(cReemb)
									aDados	:= {}
									cMotReemb	:= Alltrim(oXml:XPathGetNodeValue(cReemb+"/RefundReasonInternalId"))
									cMoedaFor	:= Alltrim(oXml:XPathGetNodeValue(cReemb+"/TravelCurrencyInternalId"))
									cMoeda		:= Alltrim(oXml:XPathGetNodeValue(cReemb+"/CurrencyInternalId"))
									
									cMotReemb	:= padr(Alltrim(TURXRetId(cMarca,"G8P","G8P_CODIGO"	,cMotReemb	,nil	,3)),TamSx3("G4E_MOTREE")[1] )
									cMoedaFor	:= padr(Alltrim(TURXRetId(cMarca,"G5T","G5T_CODIGO"	,cMoedaFor	,nil	,3)),TamSx3("G4E_MOEDA")[1] )
									cMoeda		:= padr(Alltrim(TURXRetId(cMarca,"G5T","G5T_CODIGO"	,cMoeda		,nil	,3)),TamSx3("G4E_MOEDA")[1] )
									
									If !lDelete
										aAdd(aDados,{'G4E_DTSOLI'	,			,cReemb+"/DocumentRequest"})
										aAdd(aDados,{'G4E_MOTREE'	,cMotReemb	,cReemb+"/RefundReasonInternalId"})
										aAdd(aDados,{'G4E_TPREE'		,			,cReemb+"/RefundType"})
										aAdd(aDados,{'G4E_DESTFN'	,			,cReemb+"/FinancialDestiny"})
										aAdd(aDados,{'G4E_DTPREV'	,			,cReemb+"/PredictionOfReceipt"})
										aAdd(aDados,{'G4E_DTCRED'	,			,cReemb+"/DateOfCreditAgency"})
										aAdd(aDados,{'G4E_OBSINT'	,			,cReemb+"/InternalNote"})
										aAdd(aDados,{'G4E_TPTAR'		,			,cReemb+"/FareType"})
										aAdd(aDados,{'G4E_MOEDFO'	,cMoedaFor	,cReemb+"/TravelCurrencyInternalId"})
										aAdd(aDados,{'G4E_TXCAMB'	,			,cReemb+"/Exchange"})
										aAdd(aDados,{'G4E_TARPAG'	,			,cReemb+"/FarePaid"})
										aAdd(aDados,{'G4E_MOEDA'		,cMoeda	,cReemb+"/CurrencyInternalId"})
										aAdd(aDados,{'G4E_TPGINT'	,			,cReemb+"/NationalFarePaid"})
										aAdd(aDados,{'G4E_TARUTI'	,			,cReemb+"/FaresUsed"})
										aAdd(aDados,{'G4E_TREEMB'	,			,cReemb+"/FaresRefunded"})
										aAdd(aDados,{'G4E_TXPG'		,			,cReemb+"/RatesPaid"})
										aAdd(aDados,{'G4E_TXREEM'	,			,cReemb+"/RatesRefunded"})
										aAdd(aDados,{'G4E_EXTPG'		,			,cReemb+"/ExtrasPaid"})
										aAdd(aDados,{'G4E_EXREEM'	,			,cReemb+"/ExtrasRefunded"})
										aAdd(aDados,{'G4E_OBSCAL'	,			,cReemb+"/CalculationNote"})
									Endif
									For n1 := 1 to Len(aDados)
										If !TxGetNdXml(oXml,aDados[n1][3],oModelG4E,aDados[n1][1],aDados[n1][2] )
											lRet :=  .F.
											Exit
										Endif
									Next
									TxDestroy(aDados)
									If (lRet .and. oModelG4E:VldLineData()) .or. !lRet
										lRet :=  .F.
										Exit
									Endif
								Endif
						
								If lRet .and. (nCont2 := oXml:xPathChildCount(cListReserv+'/ListOfSegmentAir') ) > 0
									For nA := 1 To nCont2
										cSegment  := cListReserv+'/ListOfSegmentAir/SegmentAir['+ cValToChar(nA) +']'
										aDados    := {}
										cExtID    := Alltrim(oXml:XPathGetNodeValue(cSegment+"/SegmentInternalId"))
										cExtCdPax := Alltrim(oXml:XPathGetNodeValue(cSegment+"/PassengerCode"))
										cPassagId := Alltrim(oXml:XPathGetNodeValue(cSegment+"/PassengerInternalId"))
										cFornExt  := Alltrim(oXml:XPathGetNodeValue(cSegment+"/ProductVendorInternalId"))
										cAeroOri  := Alltrim(oXml:XPathGetNodeValue(cSegment+"/AirportOriginInternalId"))
										cAeroDes  := Alltrim(oXml:XPathGetNodeValue(cSegment+"/AirportDestinyInternalId"))
										cClasse   := Alltrim(oXml:XPathGetNodeValue(cSegment+"/ServiceClassInternalId"))
										
										// validação de duplicidade chave externa - Seg AEREO
										If nOpc == MODEL_OPERATION_INSERT .And. (aVldChvExt := TXVldChvExt(RetSqlName('G3T'), 'G3T', cExtID))[1]
											lRet     := .F.
											cErro    := I18N(STR0016, {'G3T', aVldChvExt[2]})	// "A chave externa enviada para a endidade #1 já foi utilizada para integração do RV #2"
											oModel:SetErrorMessage("G3T_ITENS", "G3T_ID", "G3T_ITENS", "G3T_ID", "TI034ChvDpl", cErro, STR0017, cExtID)		// "Reenvie o XML enviando um InternalId que ainda não foi utilizado para a entidade informada."
											Exit
										EndIf 

										cIntID		:= ""
										cSegID		:= padr(Alltrim(TURXRetId(cMarca,"G3T","G3T_ID"		,cExtID		,@cIntID,6)),TamSx3("G3T_ID")[1] )
										If (aForn := IntForInt(cFornExt,cMarca))[1]
											cFornec	:= padr(aForn[2][3],TamSx3("A2_COD")[1] )
											cLoja		:= padr(aForn[2][4],TamSx3("A2_LOJA")[1] )
										Else
											lRet     := .F.
											cMsgErro := aForn[2]
										Endif
										TxDestroy(aForn)	
										
										cAeroOri := padr(Alltrim(TURXRetId(cMarca,"G3B","G3B_CODIGO"	,cAeroOri	,nil	,3)),TamSx3("G3T_TERORI")[1] )
										cAeroDes := padr(Alltrim(TURXRetId(cMarca,"G3B","G3B_CODIGO"	,cAeroDes	,nil	,3)),TamSx3("G3T_TERDST")[1] )
										cClasse  := padr(Alltrim(TURXRetId(cMarca,"G3C","G3C_CODIGO"	,cClasse	,nil	,5)),TamSx3("G3T_CLASRV")[1] )
										cPassag  := padr(Alltrim(TURXRetId(cMarca,"G3S","G3S_CODPAX"	,cPassagId	,nil	,6)),TamSx3("G3S_CODPAX")[1] )
										cAeroOri := Posicione('G3B',1,xFilial("G3B")+cAeroOri,'G3B_SIGLA')
										cAeroDes := Posicione('G3B',1,xFilial("G3B")+cAeroDes,'G3B_SIGLA')
										If Empty(cPassag) .and. 	(nPos := aScan(aPassenger,{|X| AllTrim(X[1])== cExtCdPax})) <> 0
											cPassag := aPassenger[nPos][2]
										Endif
										If Empty(cIntID)
											cSegID	:= StrZero(Val(oModelG3T:GetValue("G3T_ID",oModelG3T:Length()))+1,TamSx3("G3T_ID")[1])
											cIntID	:= TURXMakeId(Alltrim(cNumID)+ "|" + Alltrim(cIdItem) + "|" + Alltrim(cNumSeq) + "|" + Alltrim(cSegID) ,"G3T")
										Endif
										
										
										If lRet .and. !lDelete .and. !oModelG3T:SeekLine({ {'G3T_ID',cSegID} })
											If !Empty(oModelG3T:GetValue('G3T_ID'))
												nLine := oModelG3T:AddLine()
												oModelG3T:GoLine(nLine)
											Endif
											aAdd(aDados,{'G3T_ID'			,cSegID	,cSegment+"/SegmentInternalId"			})
										Endif
										If lRet .and. !lDelete
											T034SetStc({{"__cPassag",cPassag}})
											aAdd(aDados,{'G3T_CODPAX'	,cPassag	,cSegment+"/PassengerCode"				})
											aAdd(aDados,{'G3T_IDINTE'	,			,cSegment+"/IntegrationID"				})
											aAdd(aDados,{'G3T_LOC'		,			,cSegment+"/Locator"						})
											aAdd(aDados,{'G3T_CODFOR'	,cFornec	,cSegment+"/ProductVendorInternalId"	})
											aAdd(aDados,{'G3T_LOJAF'		,cLoja		,cSegment+"/ProductVendorInternalId"	})
											aAdd(aDados,{'G3T_GDS'		,			,cSegment+"/GDS"							})
											aAdd(aDados,{'G3T_AERONA'	,			,cSegment+"/Aircraft"					})
											aAdd(aDados,{'G3T_TERDST'	,cAeroDes	,cSegment+"/AirportDestinyInternalId"	})
											aAdd(aDados,{'G3T_TERORI'	,cAeroOri	,cSegment+"/AirportOriginInternalId"	})
											aAdd(aDados,{'G3T_CLASRV'	,cClasse	,cSegment+"/ServiceClassInternalId"	})
											aAdd(aDados,{'G3T_NRVOO'		,			,cSegment+"/FlightNumber"				})
											aAdd(aDados,{'G3T_DTSAID'	,			,cSegment+"/DepartureDate"				})
											aAdd(aDados,{'G3T_HRINI'		,			,cSegment+"/DepartureTime"				})
											aAdd(aDados,{'G3T_DTCHEG'	,			,cSegment+"/ArrivalDate"					})
											aAdd(aDados,{'G3T_HRFIM'		,			,cSegment+"/ArrivalTime"					})
											aAdd(aDados,{'G3T_TPPARA'	,			,cSegment+"/StopType"					})
											aAdd(aDados,{'G3T_TMPVOO'	,			,cSegment+"/FlightTime"					})
											aAdd(aDados,{'G3T_QTDESC'	,			,cSegment+"/StopQuantity"				})
											aAdd(aDados,{'G3T_OBS'		,			,cSegment+"/Observation"					})
										Endif
										If ExistBlock("TURI034EXT")
											cExtID := ExecBlock("TURI034EXT",.F.,.F.,{cIntID,cExtID,'G3T'})
										EndIf
										For n1 := 1 to Len(aDados)
											If !TxGetNdXml(oXml,aDados[n1][3],oModelG3T,aDados[n1][1],aDados[n1][2] )
												lRet := .F.
												Exit
											Endif
										Next
										
										If (lRet .and. !oModelG3T:VldLineData() ) .or. !lRet
											lRet := .F.
											Exit
										Endif
										aAdd(aIntID,{'SegmentAir',cExtID,cIntID,'G3T','G3T_ID'})
										aAdd(aDetalhe,{'G3T',cIdItem+cNumSeq+cSegID})
						
									Next
									If !lRet
										Exit
									Endif
								Endif
								///----------------------------------------
								If lRet .and. (nCont2 := oXml:xPathChildCount(cListReserv+'/ListOfSegmentHotel') ) > 0
									For nA := 1 To nCont2
										cSegment	:= cListReserv+'/ListOfSegmentHotel/SegmentHotel['+ cValToChar(nA) +']'
										aDados	:= {}
										cExtId		:= Alltrim(oXml:XPathGetNodeValue(cSegment+'/SegmentInternalId'))
										cCatApt	:= Alltrim(oXml:XPathGetNodeValue(cSegment+'/ApartamentTypeInternalId'))
										cBroker	:= Alltrim(oXml:XPathGetNodeValue(cSegment+'/BrokerSystemInternalId'))
										cPassagId	:= Alltrim(oXml:XPathGetNodeValue(cSegment+'/PassengerInternalId'))
										cExtCdPax	:= Alltrim(oXml:XPathGetNodeValue(cSegment+'/PassengerCode'))
										
										// validação de duplicidade chave externa - Seg HOTEL
										If nOpc == MODEL_OPERATION_INSERT .And. (aVldChvExt := TXVldChvExt(RetSqlName('G3U'), 'G3U', cExtID))[1]
											lRet     := .F.
											cErro    := I18N(STR0016, {'G3U', aVldChvExt[2]})	// "A chave externa enviada para a endidade #1 já foi utilizada para integração do RV #2"
											oModel:SetErrorMessage("G3U_ITENS", "G3U_ID", "G3U_ITENS", "G3U_ID", "TI034ChvDpl", cErro, STR0017, cExtID)		// "Reenvie o XML enviando um InternalId que ainda não foi utilizado para a entidade informada."
											Exit
										EndIf 

										cIntID		:= ""
										cSegID		:= padr(Alltrim(TURXRetId(cMarca,"G3U","G3U_ID"		,cExtID	,@cIntID,6)),TamSx3("G3U_ID")[1] )
										cCatApt	:= padr(Alltrim(TURXRetId(cMarca,"G4J","G4J_CODIGO"	,cCatApt	,NIL	,3)),TamSx3("G3U_CODAPO")[1] )
										cBroker	:= padr(Alltrim(TURXRetId(cMarca,"G8O","G8O_CODIGO"	,cBroker	,NIL	,3)),TamSx3("G3U_BROKER")[1] )
										cPassag	:= padr(Alltrim(TURXRetId(cMarca,"G3S","G3S_CODPAX"	,cPassagId	,nil	,6)),TamSx3("G3S_CODPAX")[1] )
										If Empty(cPassag) .and. 	(nPos := aScan(aPassenger,{|X| AllTrim(X[1])== cExtCdPax})) <> 0
											cPassag := aPassenger[nPos][2]
										Endif
										
										If Empty(cIntID)
											cSegID	:= StrZero(Val(oModelG3U:GetValue("G3U_ID",oModelG3U:Length()))+1,TamSx3("G3U_ID")[1])
											cIntID	:= TURXMakeId(Alltrim(cNumID)+ "|" + Alltrim(cIdItem) + "|" + Alltrim(cNumSeq) + "|" + Alltrim(cSegID) ,"G3U")
										Endif
										
										
										If !lDelete .and. !oModelG3U:SeekLine({ {'G3U_ID',cSegID} })
											If !Empty(oModelG3U:GetValue('G3U_ID'))
												nLine := oModelG3U:AddLine()
												oModelG3U:GoLine(nLine)
											Endif
											aAdd(aDados,{'G3U_ID'			,cSegID	,cSegment+'/SegmentInternalId'	})
										Endif
										
										If !lDelete
											T034SetStc({{"__cPassag",cPassag}})
											aAdd(aDados,{'G3U_CODPAX'	,cPassag	,cSegment+'/PassengerCode'				})
											aAdd(aDados,{'G3U_IDINTE'	,			,cSegment+'/IntegrationID'				})
											aAdd(aDados,{'G3U_DTINI'		,			,cSegment+'/CheckinDate'					})
											aAdd(aDados,{'G3U_DTFIM'		,			,cSegment+'/CheckoutDate'				})
											aAdd(aDados,{'G3U_HRINI'		,			,cSegment+'/CheckinTime'					})
											aAdd(aDados,{'G3U_HRFIM'		,			,cSegment+'/CheckoutTime'				})
											aAdd(aDados,{'G3U_TPPROD'	,			,cSegment+'/HotelProductType'			})
											aAdd(aDados,{'G3U_QTDPRD'	,			,cSegment+'/NumberOfProducts'			})
											aAdd(aDados,{'G3U_CODAPO'	,cCatApt	,cSegment+'/ApartamentTypeInternalId'	}) //G4J
											aAdd(aDados,{'G3U_CATPRO'	,			,cSegment+'/RoomCode'					})
											aAdd(aDados,{'G3U_PRZCAN'	,			,cSegment+'/CancellationDeadline'		})
											aAdd(aDados,{'G3U_NOSHOW'	,			,cSegment+'/NoShowWarranty'				})
											aAdd(aDados,{'G3U_PLALIM'	,			,cSegment+'/FoodServiceCode'			})
											aAdd(aDados,{'G3U_BROKER'	,cBroker	,cSegment+'/BrokerSystemInternalId'	})//G8O
											aAdd(aDados,{'G3U_OBS'		,			,cSegment+'/Observation'					})
										Endif
										If ExistBlock("TURI034EXT")
											cExtID := ExecBlock("TURI034EXT",.F.,.F.,{cIntID,cExtID,'G3U'})
										EndIf
										For n1 := 1 to Len(aDados)
											If !TxGetNdXml(oXml,aDados[n1][3],oModelG3U,aDados[n1][1],aDados[n1][2] )
												lRet := .F.
												Exit
											Endif
										Next
										TxDestroy(aDados)
										If (lRet .and. !oModelG3U:VldLineData()) .or. !lRet
											lRet := .F.
											Exit
										Endif
										aAdd(aIntID,{'SegmentHotel',cExtID,cIntID,'G3U','G3U_ID'})
										aAdd(aDetalhe,{'G3U',cIdItem+cNumSeq+cSegID})
									Next
									If !lRet
										Exit
									EndIf
								Endif
								
								///----------------------------------------
								If lRet .and. (nCont2 := oXml:xPathChildCount(cListReserv+'/ListOfSegmentVehicle') ) > 0
									For nA := 1 To nCont2
										cSegment	:= cListReserv+'/ListOfSegmentVehicle/SegmentVehicle['+ cValToChar(nA) +']'
										aDados	:= {}
										cExtID		:= Alltrim(oXml:XPathGetNodeValue(cSegment+'/SegmentInternalId'))
										cPassagId	:= Alltrim(oXml:XPathGetNodeValue(cSegment+'/PassengerInternalId'))
										cExtCdPax	:= Alltrim(oXml:XPathGetNodeValue(cSegment+'/PassengerCode'))
										cCidRet	:= Alltrim(oXml:XPathGetNodeValue(cSegment+'/PickUpCityInternalId'))
										cCidDev	:= Alltrim(oXml:XPathGetNodeValue(cSegment+'/ReturnCityInternalId'))
										cCatVeic	:= Alltrim(oXml:XPathGetNodeValue(cSegment+'/VehicleCategoryInternalId'))
										cTpVeic	:= Alltrim(oXml:XPathGetNodeValue(cSegment+'/VehicleTypeInternalId'))
										cDirec		:= Alltrim(oXml:XPathGetNodeValue(cSegment+'/DirectionTypeInternalId'))
										cFuel		:= Alltrim(oXml:XPathGetNodeValue(cSegment+'/FuelTypeInternalId'))
										cBroker	:= Alltrim(oXml:XPathGetNodeValue(cSegment+'/BrokerSystemInternalId'))
										
										// validação de duplicidade chave externa - Seg CARRO
										If nOpc == MODEL_OPERATION_INSERT .And. (aVldChvExt := TXVldChvExt(RetSqlName('G3V'), 'G3V', cExtID))[1]
											lRet     := .F.
											cErro    := I18N(STR0016, {'G3V', aVldChvExt[2]})	// "A chave externa enviada para a endidade #1 já foi utilizada para integração do RV #2"
											oModel:SetErrorMessage("G3V_ITENS", "G3V_ID", "G3V_ITENS", "G3V_ID", "TI034ChvDpl", cErro, STR0017, cExtID)		// "Reenvie o XML enviando um InternalId que ainda não foi utilizado para a entidade informada."
											Exit
										EndIf 
													
										cIntID		:= ""
										cSegID		:= padr(Alltrim(TURXRetId(cMarca,"G3V","G3V_ID"		,cExtID	,@cIntID,6)),TamSx3("G3V_ID")[1] )
										cCidRet	:= padr(Alltrim(TURXRetId(cMarca,"G5S","G5S_CODIGO"	,cCidRet	,nil	,3)),TamSx3("G3V_CIDRET")[1] )
										cCidDev	:= PadR(AllTrim(TURXRetId(cMarca,"G5S","G5S_CODIGO"	,cCidDev	,nil	,3)),TamSx3('G3V_CIDDEV')[1])
										cCatVeic	:= PadR(AllTrim(TURXRetId(cMarca,"G4Y","G4Y_CODIGO"	,cCatVeic	,nil	,3)),TamSx3('G3V_CATAUT')[1])
										cTpVeic	:= PadR(AllTrim(TURXRetId(cMarca,"G4Z","G4Z_CODIGO"	,cTpVeic	,nil	,3)),TamSx3('G3V_TPAUT')[1])
										cDirec		:= PadR(AllTrim(TURXRetId(cMarca,"G50","G50_CODIGO"	,cDirec	,nil	,3)),TamSx3('G3V_TRADIR')[1])
										cFuel		:= PadR(AllTrim(TURXRetId(cMarca,"G51","G51_CODIGO"	,cFuel		,nil	,3)),TamSx3('G3V_COMBAR')[1])
										cBroker	:= padr(Alltrim(TURXRetId(cMarca,"G8O","G8O_CODIGO"	,cBroker	,NIL	,3)),TamSx3("G3U_BROKER")[1] )
										cPassag	:= padr(Alltrim(TURXRetId(cMarca,"G3S","G3S_CODPAX"	,cPassagId	,nil	,6)),TamSx3("G3S_CODPAX")[1] )
										If Empty(cPassag) .and. 	(nPos := aScan(aPassenger,{|X| AllTrim(X[1])== cExtCdPax})) <> 0
											cPassag := aPassenger[nPos][2]
										Endif
										
											
										If Empty(cIntID)
											cSegID	:= StrZero(Val(oModelG3V:GetValue("G3V_ID",oModelG3V:Length()))+1,TamSx3("G3V_ID")[1])
											cIntID	:= TURXMakeId(Alltrim(cNumID)+ "|" + Alltrim(cIdItem) + "|" + Alltrim(cNumSeq) + "|" + Alltrim(cSegID) ,"G3V")
										Endif
										
										
										If !lDelete .and. !oModelG3V:SeekLine({ {'G3V_ID',cSegID} })
											If !Empty(oModelG3V:GetValue('G3V_CIDRET'))
												nLine := oModelG3V:AddLine()
												oModelG3V:GoLine(nLine)
											Endif
											aAdd(aDados,{'G3V_ID'			,cSegID	,cSegment+'/SegmentInternalId'			})
										Endif
										If !lDelete
											T034SetStc({{"__cPassag",cPassag}})
											aAdd(aDados,{'G3V_CODPAX'	,cPassag	,cSegment+'/PassengerCode'				})
											aAdd(aDados,{'G3V_IDINTE'	,			,cSegment+'/IntegrationID'				})
											aAdd(aDados,{'G3V_CIDRET'	,cCidRet	,cSegment+'/PickUpCityInternalId'		})
											aAdd(aDados,{'G3V_LOCRET'	,			,cSegment+'/PickUpLocation'				})
											aAdd(aDados,{'G3V_CIDDEV'	,cCidDev	,cSegment+'/ReturnCityInternalId'		})
											aAdd(aDados,{'G3V_LOCDEV'	,			,cSegment+'/ReturnLocation'				})
											aAdd(aDados,{'G3V_QTDPRD'	,			,cSegment+'/NumberOfVehicle'			})
											aAdd(aDados,{'G3V_CATAUT'	,cCatVeic	,cSegment+'/VehicleCategoryInternalId'	})
											aAdd(aDados,{'G3V_TPAUT'		,cTpVeic	,cSegment+'/VehicleTypeInternalId'		})
											aAdd(aDados,{'G3V_TRADIR'	,cDirec	,cSegment+'/DirectionTypeInternalId'	})
											aAdd(aDados,{'G3V_COMBAR'	,cFuel		,cSegment+'/FuelTypeInternalId'			})
											aAdd(aDados,{'G3V_DTINI'		,			,cSegment+'/PickUpDate'					})
											aAdd(aDados,{'G3V_HRINI'		,			,cSegment+'/PickUpTime'					})
											aAdd(aDados,{'G3V_DTFIM'		,			,cSegment+'/ReturnDate'					})
											aAdd(aDados,{'G3V_HRFIM'		,			,cSegment+'/ReturnTime'					})
											aAdd(aDados,{'G3V_BROKER'	,cBroker	,cSegment+'/BrokerSystemInternalId'	})
											aAdd(aDados,{'G3V_QTDDIA'	,			,cSegment+'/Daily'						})
											aAdd(aDados,{'G3V_DTCANC'	,			,cSegment+'/CancellationDeadline'		})
											aAdd(aDados,{'G3V_NOSHOW'	,			,cSegment+'/NoShowWarranty'				})
											aAdd(aDados,{'G3V_OBS'		,			,cSegment+'/Observation'					})
										Endif
										If ExistBlock("TURI034EXT")
											cExtID := ExecBlock("TURI034EXT",.F.,.F.,{cIntID,cExtID,'G3V'})
										EndIf
										For n1 := 1 to Len(aDados)
											If !TxGetNdXml(oXml,aDados[n1][3],oModelG3V,aDados[n1][1],aDados[n1][2] )
												lRet := .F.
												Exit
											Endif
										Next
										TxDestroy(aDados)
										If (lRet .and. !oModelG3V:VldLineData()) .or. !lRet
											lRet := .F.
											Exit
										Endif
										aAdd(aIntID,{'SegmentVehicle',cExtID,cIntID,'G3V','G3V_ID'})
										aAdd(aDetalhe,{'G3V',cIdItem+cNumSeq+cSegID})
									Next
									If !lRet
										Exit
									Endif
								Endif
								//---
								///----------------------------------------
								If (nCont2 := oXml:xPathChildCount(cListReserv+'/ListOfSegmentRoad') ) > 0
									For nA := 1 To nCont2
										cSegment	:= cListReserv+'/ListOfSegmentRoad/SegmentRoad['+ cValToChar(nA) +']'
										aDados	:= {}
										cExtId		:= Alltrim(oXml:XPathGetNodeValue(cSegment+'/SegmentInternalId'))
										cPassagId	:= Alltrim(oXml:XPathGetNodeValue(cSegment+'/PassengerInternalId'))
										cExtCdPax	:= Alltrim(oXml:XPathGetNodeValue(cSegment+'/PassengerCode'))
										cLinha		:= Alltrim(oXml:XPathGetNodeValue(cSegment+'/RoadLineInternalId'))
										cTrecho	:= Alltrim(oXml:XPathGetNodeValue(cSegment+'/StretchInternalId'))
										cCidEmb	:= Alltrim(oXml:XPathGetNodeValue(cSegment+'/DepartureCityInternalId'))
										cCidDest	:= Alltrim(oXml:XPathGetNodeValue(cSegment+'/ArrivalCityInternalId'))
										
										// validação de duplicidade chave externa - Seg RODOVIARIO
										If nOpc == MODEL_OPERATION_INSERT .And. (aVldChvExt := TXVldChvExt(RetSqlName('G3W'), 'G3W', cExtID))[1]
											lRet     := .F.
											cErro    := I18N(STR0016, {'G3W', aVldChvExt[2]})	// "A chave externa enviada para a endidade #1 já foi utilizada para integração do RV #2"
											oModel:SetErrorMessage("G3W_ITENS", "G3W_ID", "G3W_ITENS", "G3W_ID", "TI034ChvDpl", cErro, STR0017, cExtID)		// "Reenvie o XML enviando um InternalId que ainda não foi utilizado para a entidade informada."
											Exit
										EndIf 
										
										cIntID		:= ""
										cSegID		:= padr(Alltrim(TURXRetId(cMarca,"G3W","G3W_ID"		,cExtID	,@cIntID,6)),TamSx3("G3W_ID")[1] )
										cCidEmb	:= padr(Alltrim(TURXRetId(cMarca,"G5S","G5S_CODIGO"	,cCidEmb	,nil	,3)),TamSx3("G3W_CIDEMB")[1] )
										cCidDest	:= padr(Alltrim(TURXRetId(cMarca,"G5S","G5S_CODIGO"	,cCidDest	,nil	,3)),TamSx3("G3W_CIDDES")[1] )
										cLinha		:= padr(Alltrim(TURXRetId(cMarca,"G8M","G8M_CODIGO"	,cLinha	,nil	,3)),TamSx3("G3W_LINHA")[1] )
										cTrecho	:= padr(Alltrim(TURXRetId(cMarca,"G8N","G8N_CODIGO"	,cTrecho	,nil	,4)),TamSx3("G3W_TRECHO")[1] )
										cPassag	:= padr(Alltrim(TURXRetId(cMarca,"G3S","G3S_CODPAX"	,cPassagId	,nil	,6)),TamSx3("G3S_CODPAX")[1] )
										If Empty(cPassag) .and. 	(nPos := aScan(aPassenger,{|X| AllTrim(X[1])== cExtCdPax})) <> 0
											cPassag := aPassenger[nPos][2]
										Endif
										
										If Empty(cIntID)
											cSegID	:= StrZero(Val(oModelG3W:GetValue("G3W_ID",oModelG3W:Length()))+1,TamSx3("G3W_ID")[1])
											cIntID	:= TURXMakeId(Alltrim(cNumID)+ "|" + Alltrim(cIdItem) + "|" + Alltrim(cNumSeq) + "|" + Alltrim(cSegID) ,"G3W")
										Endif
										
										
										If !lDelete .and. !oModelG3W:SeekLine({ {'G3W_ID',cSegID} })
											If !Empty(oModelG3W:GetValue('G3W_CIDEMB'))
												nLine := oModelG3W:AddLine()
												oModelG3W:GoLine(nLine)
											Endif
											aAdd(aDados,{'G3W_ID'	,cSegID	,cSegment+'/SegmentInternalId'	})
										Endif
										If !lDelete
											T034SetStc({{"__cPassag",cPassag}})
											aAdd(aDados,{'G3W_CODPAX'	,cPassag		,cSegment+'/PassengerCode'				})
											aAdd(aDados,{'G3W_IDINTE'	,				,cSegment+'/IntegrationID'				})
											aAdd(aDados,{'G3W_VEICUL'	,				,cSegment+'/VehicleDescription'			})
											aAdd(aDados,{'G3W_LINHA'	,cLinha		,cSegment+'/RoadLineInternalId'			})
											aAdd(aDados,{'G3W_TRECHO'	,cTrecho		,cSegment+'/StretchInternalId'			})
											aAdd(aDados,{'G3W_CATBUS'	,				,cSegment+'/BusCategory'					})
											aAdd(aDados,{'G3W_CIDEMB'	,cCidEmb		,cSegment+'/DepartureCityInternalId'	})
											aAdd(aDados,{'G3W_CIDDES'	,cCidDest		,cSegment+'/ArrivalCityInternalId'		})
											aAdd(aDados,{'G3W_LOCDES'	,				,cSegment+'/ArrivalLocation'			})
											aAdd(aDados,{'G3W_DTINI'		,				,cSegment+'/DepartureDate'				})
											aAdd(aDados,{'G3W_HRINI'		,				,cSegment+'/DepartureTime'				})
											aAdd(aDados,{'G3W_DTFIM'		,				,cSegment+'/ArrivalDate'					})
											aAdd(aDados,{'G3W_HRFIM'		,				,cSegment+'/ArrivalTime'					})
											aAdd(aDados,{'G3W_OBS'		,				,cSegment+'/Observation'					})
										Endif
										If ExistBlock("TURI034EXT")
											cExtID := ExecBlock("TURI034EXT",.F.,.F.,{cIntID,cExtID,'G3W'})
										EndIf
										For n1 := 1 to Len(aDados)
											If !TxGetNdXml(oXml,aDados[n1][3],oModelG3W,aDados[n1][1],aDados[n1][2] )
												lRet := .F.
												Exit
											Endif
										Next
										TxDestroy(aDados)
										If (lRet .and. !oModelG3W:VldLineData()) .or. !lRet
											lRet := .F.
											Exit
										Endif
										aAdd(aIntID,{'SegmentRoad',cExtID,cIntID,'G3W','G3W_ID'})
										aAdd(aDetalhe,{'G3W',cIdItem+cNumSeq+cSegID})
									Next
									If !lRet
										Exit
									Endif
								Endif
								
								
								///----------------------------------------
								If (nCont2 := oXml:xPathChildCount(cListReserv+'/ListOfSegmentTrain') ) > 0
									For nA := 1 To nCont2
										cSegment	:= cListReserv+'/ListOfSegmentTrain/SegmentTrain['+ cValToChar(nA) +']'
										aDados	:= {}
										cExtID		:= Alltrim(oXml:XPathGetNodeValue(cSegment+'/SegmentInternalId'))
										cExtCdPax	:= Alltrim(oXml:XPathGetNodeValue(cSegment+'/PassengerCode'))
										cPassagId	:= Alltrim(oXml:XPathGetNodeValue(cSegment+'/PassengerInternalId'))
										cCidOri	:= Alltrim(oXml:XPathGetNodeValue(cSegment+'/DepartureCityInternalId'))
										cCidDes	:= Alltrim(oXml:XPathGetNodeValue(cSegment+'/ArrivalCityInternalId'))
										
										// validação de duplicidade chave externa - Seg TREM
										If nOpc == MODEL_OPERATION_INSERT .And. (aVldChvExt := TXVldChvExt(RetSqlName('G3X'), 'G3X', cExtID))[1]
											lRet     := .F.
											cErro    := I18N(STR0016, {'G3X', aVldChvExt[2]})	// "A chave externa enviada para a endidade #1 já foi utilizada para integração do RV #2"
											oModel:SetErrorMessage("G3X_ITENS", "G3X_ID", "G3X_ITENS", "G3X_ID", "TI034ChvDpl", cErro, STR0017, cExtID)		// "Reenvie o XML enviando um InternalId que ainda não foi utilizado para a entidade informada."
											Exit
										EndIf 
										
										cIntID		:= ""
										cSegID		:= padr(Alltrim(TURXRetId(cMarca,"G3X","G3X_ID"		,cExtID		,@cIntID,6)),TamSx3("G3X_ID")[1] )
										cCidOri	:= padr(Alltrim(TURXRetId(cMarca,"G5S","G5S_CODIGO"	,cCidOri	,nil	,3)),TamSx3("G3X_CIDEMB")[1] )
										cCidDes	:= padr(Alltrim(TURXRetId(cMarca,"G5S","G5S_CODIGO"	,cCidDes	,nil	,3)),TamSx3("G3X_CIDEMB")[1] )
										cPassag	:= padr(Alltrim(TURXRetId(cMarca,"G3S","G3S_CODPAX"	,cPassagId	,nil	,6)),TamSx3("G3S_CODPAX")[1] )
										If Empty(cPassag) .and. 	(nPos := aScan(aPassenger,{|X| AllTrim(X[1])== cExtCdPax})) <> 0
											cPassag := aPassenger[nPos][2]
										Endif
										
										If Empty(cIntID)
											cSegID	:= StrZero(Val(oModelG3X:GetValue("G3X_ID",oModelG3X:Length()))+1,TamSx3("G3X_ID")[1])
											cIntID	:= TURXMakeId(Alltrim(cNumID)+ "|" + Alltrim(cIdItem) + "|" + Alltrim(cNumSeq) + "|" + Alltrim(cSegID) ,"G3X")
										Endif
										
										
										If !lDelete .and. !oModelG3X:SeekLine({ {'G3X_ID',cSegID} })
											If !Empty(oModelG3X:GetValue('G3X_CIDEMB'))
												nLine := oModelG3X:AddLine()
												oModelG3X:GoLine(nLine)
											Endif
											aAdd(aDados,{'G3X_ID'			,cSegID	,cSegment+'/SegmentInternalId'	})
										Endif
										If !lDelete
											T034SetStc({{"__cPassag",cPassag}})
											aAdd(aDados,{'G3X_CODPAX'	,cPassag	,cSegment+'/PassengerCode'	})
											aAdd(aDados,{'G3X_IDINTE'	,			,cSegment+'/IntegrationID'	})
											aAdd(aDados,{'G3X_DESFER'	,			,cSegment+'/Description'	})
											aAdd(aDados,{'G3X_CTTREM'	,			,cSegment+'/Category'	})
											aAdd(aDados,{'G3X_NRTREM'	,			,cSegment+'/Number'	})
											aAdd(aDados,{'G3X_QTDPAR'	,			,cSegment+'/StopQuantity'	})
											aAdd(aDados,{'G3X_CIDEMB'	,cCidOri	,cSegment+'/DepartureCityInternalId'	})
											aAdd(aDados,{'G3X_CIDDES'	,cCidDes	,cSegment+'/DepartureCityInternalId'	})
											aAdd(aDados,{'G3X_DTINI'		,			,cSegment+'/DepartureDate'	})
											aAdd(aDados,{'G3X_HRINI'		,			,cSegment+'/DepartureTime'	})
											aAdd(aDados,{'G3X_DTFIM'		,			,cSegment+'/ArrivalDate'	})
											aAdd(aDados,{'G3X_HRFIM'		,			,cSegment+'/ArrivalTime'	})
											aAdd(aDados,{'G3X_OBS'		,			,cSegment+'/Observation'	})
										Endif
										If ExistBlock("TURI034EXT")
											cExtID := ExecBlock("TURI034EXT",.F.,.F.,{cIntID,cExtID,'G3X'})
										EndIf
										For n1 := 1 to Len(aDados)
											If !TxGetNdXml(oXml,aDados[n1][3],oModelG3X,aDados[n1][1],aDados[n1][2] )
												lRet := .F.
												Exit
											Endif
										Next
										TxDestroy(aDados)
										If (lRet .and. !oModelG3X:VldLineData()).or. !lRet
											lRet := .F.
											Exit
										Endif
										aAdd(aIntID,{'SegmentTrain',cExtID,cIntID,'G3X','G3X_ID'})
										aAdd(aDetalhe,{'G3X',cIdItem+cNumSeq+cSegID})
									Next
									If !lRet
										Exit
									Endif
								Endif
								///----------------------------------------
								If lRet .and. (nCont2 := oXml:xPathChildCount(cListReserv+'/ListOfSegmentMaritime') ) > 0
									For nA := 1 To nCont2
										cSegment	:= cListReserv+'/ListOfSegmentMaritime/SegmentMaritime['+ cValToChar(nA) +']'
										aDados	:= {}
										cExtID		:= Alltrim(oXml:XPathGetNodeValue(cSegment+'/SegmentInternalId'))
										cExtCdPax	:= Alltrim(oXml:XPathGetNodeValue(cSegment+'/PassengerCode'))
										cPassagId	:= Alltrim(oXml:XPathGetNodeValue(cSegment+'/PassengerInternalId'))
										cCodNav	:= Alltrim(oXml:XPathGetNodeValue(cSegment+'/ShipInternalId'))
										cCidPri	:= Alltrim(oXml:XPathGetNodeValue(cSegment+'/MainCityInternalId'))
										cCidEmb	:= Alltrim(oXml:XPathGetNodeValue(cSegment+'/DepartureCityInternalId'))
										cTpCabin	:= Alltrim(oXml:XPathGetNodeValue(cSegment+'/CabinTypeInternalId'))
										
										// validação de duplicidade chave externa - Seg CRUZEIRO
										If nOpc == MODEL_OPERATION_INSERT .And. (aVldChvExt := TXVldChvExt(RetSqlName('G3Y'), 'G3Y', cExtID))[1]
											lRet     := .F.
											cErro    := I18N(STR0016, {'G3Y', aVldChvExt[2]})	// "A chave externa enviada para a endidade #1 já foi utilizada para integração do RV #2"
											oModel:SetErrorMessage("G3Y_ITENS", "G3Y_ID", "G3Y_ITENS", "G3Y_ID", "TI034ChvDpl", cErro, STR0017, cExtID)		// "Reenvie o XML enviando um InternalId que ainda não foi utilizado para a entidade informada."
											Exit
										EndIf 
										
										cIntID		:= ""
										cSegID		:= padr(Alltrim(TURXRetId(cMarca,"G3Y","G3Y_ID"		,cExtID	,@cIntID,6)),TamSx3("G3Y_ID")[1] )
										cCidPri	:= padr(Alltrim(TURXRetId(cMarca,"G5S","G5S_CODIGO"	,cCidPri	,nil	,3)),TamSx3("G3Y_CIDPRI")[1] )
										cCidEmb	:= padr(Alltrim(TURXRetId(cMarca,"G5S","G5S_CODIGO"	,cCidEmb	,nil	,3)),TamSx3("G3Y_CIDEMB")[1] )
										cCodNav	:= padr(Alltrim(TURXRetId(cMarca,"G4H","G4H_CODIGO"	,cCodNav	,nil	,3)),TamSx3("G3Y_CODNAV")[1] )
										cTpCabin	:= padr(Alltrim(TURXRetId(cMarca,"G4I","G4I_CODIGO"	,cTpCabin	,nil	,3)),TamSx3("G3Y_TPCABI")[1] )
										cPassag	:= padr(Alltrim(TURXRetId(cMarca,"G3S","G3S_CODPAX"	,cPassagId	,nil	,6)),TamSx3("G3S_CODPAX")[1] )
										If Empty(cPassag) .and. 	(nPos := aScan(aPassenger,{|X| AllTrim(X[1])== cExtCdPax})) <> 0
											cPassag := aPassenger[nPos][2]
										Endif
										
										If Empty(cIntID)
											cSegID	:= StrZero(Val(oModelG3Y:GetValue("G3Y_ID",oModelG3Y:Length()))+1,TamSx3("G3Y_ID")[1])
											cIntID	:= TURXMakeId(Alltrim(cNumID)+ "|" + Alltrim(cIdItem) + "|" + Alltrim(cNumSeq) + "|" + Alltrim(cSegID) ,"G3Y")
										Endif
										If !lDelete .and. !oModelG3Y:SeekLine({ {'G3Y_ID',cSegID} })
											If !Empty(oModelG3Y:GetValue('G3Y_CODNAV'))
												nLine := oModelG3Y:AddLine()
												oModelG3Y:GoLine(nLine)
											Endif
											aAdd(aDados,{'G3Y_ID'	,cSegID	,cSegment+'/SegmentInternalId'	})
										Endif
										If !lDelete
											T034SetStc({{"__cPassag",cPassag}})
											aAdd(aDados,{'G3Y_IDINTE',			,cSegment+'/IntegrationID'				})
											aAdd(aDados,{'G3Y_CODPAX',cPassag	,cSegment+'/PassengerCode'				})
											aAdd(aDados,{'G3Y_CODNAV',cCodNav	,cSegment+'/ShipInternalId'				})
											aAdd(aDados,{'G3Y_DESNAV',			,cSegment+'/CruiseDescription'			})
											aAdd(aDados,{'G3Y_CIDPRI',cCidPri	,cSegment+'/MainCityInternalId'			})
											aAdd(aDados,{'G3Y_CIDEMB',cCidEmb	,cSegment+'/DepartureCityInternalId'	})
											aAdd(aDados,{'G3Y_DTINI'	,			,cSegment+'/InitialDate'					})
											aAdd(aDados,{'G3Y_DTFIM'	,			,cSegment+'/FinalDate'					})
											aAdd(aDados,{'G3Y_HRINI'	,			,cSegment+'/InitialTime'					})
											aAdd(aDados,{'G3Y_HRFIM'	,			,cSegment+'/FinalTime'					})
											aAdd(aDados,{'G3Y_TPCABI',cTpCabin	,cSegment+'/CabinTypeInternalId'		})
											aAdd(aDados,{'G3Y_NRCABI',			,cSegment+'/CabinNumber'					})
											aAdd(aDados,{'G3Y_DTCANC',			,cSegment+'/CancellationDeadline'		})
											aAdd(aDados,{'G3Y_OBS'	,			,cSegment+'/Observation'					})
										Endif
										If ExistBlock("TURI034EXT")
											cExtID := ExecBlock("TURI034EXT",.F.,.F.,{cIntID,cExtID,'G3Y'})
										EndIf
										For n1 := 1 to Len(aDados)
											If !TxGetNdXml(oXml,aDados[n1][3],oModelG3Y,aDados[n1][1],aDados[n1][2] )
												lRet := .F.
												Exit
											Endif
										Next
										TxDestroy(aDados)
										If (lRet .and. !oModelG3Y:VldLineData()) .or. !lRet
											lRet := .F.
											Exit
										Endif
										aAdd(aIntID,{'SegmentMaritime',cExtID,cIntID,'G3Y','G3Y_ID'})
										aAdd(aDetalhe,{'G3Y',cIdItem+cNumSeq+cSegID})
									Next
									If !lRet
										Exit
									Endif
								Endif
								///----------------------------------------
								If (nCont2 := oXml:xPathChildCount(cListReserv+'/ListOfSegmentPackage') ) > 0
									For nA := 1 To nCont2
										cSegment	:= cListReserv+'/ListOfSegmentPackage/SegmentPackage['+ cValToChar(nA) +']'
										aDados	:= {}
										cExtID		:= Alltrim(oXml:XPathGetNodeValue(cSegment+'/SegmentInternalId'))
										cPassagId	:= Alltrim(oXml:XPathGetNodeValue(cSegment+'/PassengerInternalId'))
										cExtCdPax	:= Alltrim(oXml:XPathGetNodeValue(cSegment+'/PassengerCode'))
										cCidPri	:= Alltrim(oXml:XPathGetNodeValue(cSegment+'/MainCityInternalId'))
										cCidDes	:= Alltrim(oXml:XPathGetNodeValue(cSegment+'/DepartureCityInternalId'))
										
										// validação de duplicidade chave externa - Seg CARRO
										If nOpc == MODEL_OPERATION_INSERT .And. (aVldChvExt := TXVldChvExt(RetSqlName('G3Z'), 'G3Z', cExtID))[1]
											lRet     := .F.
											cErro    := I18N(STR0016, {'G3Z', aVldChvExt[2]})	// "A chave externa enviada para a endidade #1 já foi utilizada para integração do RV #2"
											oModel:SetErrorMessage("G3Z_ITENS", "G3Z_ID", "G3Z_ITENS", "G3Z_ID", "TI034ChvDpl", cErro, STR0017, cExtID)		// "Reenvie o XML enviando um InternalId que ainda não foi utilizado para a entidade informada."
											Exit
										EndIf 
										
										cIntID		:= ""
										cSegID		:= padr(Alltrim(TURXRetId(cMarca,"G3Z","G3Z_ID"		,cExtID	,@cIntID,6)),TamSx3("G3Z_ID")[1] )
										cCidPri	:= padr(Alltrim(TURXRetId(cMarca,"G5S","G5S_CODIGO"	,cCidPri	,nil	,3)),TamSx3("G3Z_CIDPRI")[1] )
										cCidDes	:= padr(Alltrim(TURXRetId(cMarca,"G5S","G5S_CODIGO"	,cCidDes	,nil	,3)),TamSx3("G3Z_CIDEMB")[1] )
										cPassag	:= padr(Alltrim(TURXRetId(cMarca,"G3S","G3S_CODPAX"	,cPassagId	,nil	,6)),TamSx3("G3S_CODPAX")[1] )
										If Empty(cPassag) .and. 	(nPos := aScan(aPassenger,{|X| AllTrim(X[1])== cExtCdPax})) <> 0
											cPassag := aPassenger[nPos][2]
										Endif
										
										If Empty(cIntID)
											cSegID	:= StrZero(Val(oModelG3Z:GetValue("G3Z_ID",oModelG3Z:Length()))+1,TamSx3("G3Z_ID")[1])
											cIntID	:= TURXMakeId(Alltrim(cNumID)+ "|" + Alltrim(cIdItem) + "|" + Alltrim(cNumSeq) + "|" + Alltrim(cSegID) ,"G3Z")
										Endif
										If !lDelete .and. !oModelG3Z:SeekLine({ {'G3Z_ID',cSegID} })
											If !Empty(oModelG3Z:GetValue('G3Z_CIDPRI'))
												nLine := oModelG3Z:AddLine()
												oModelG3Z:GoLine(nLine)
											Endif
											aAdd(aDados,{'G3Z_ID'		,cSegID	,cSegment+'/SegmentInternalId'	})
										Endif
										If !lDelete
											T034SetStc({{"__cPassag",cPassag}})
											aAdd(aDados,{'G3Z_IDINTE',			,cSegment+'/IntegrationID'				})
											aAdd(aDados,{'G3Z_CODPAX',cPassag	,cSegment+'/PassengerCode'				})
											aAdd(aDados,{'G3Z_CIDPRI',cCidPri	,cSegment+'/MainCityInternalId'			})
											aAdd(aDados,{'G3Z_DESPAC',			,cSegment+'/PackageDescription'			})
											aAdd(aDados,{'G3Z_CIDEMB',cCidDes	,cSegment+'/DepartureCityInternalId'	})
											aAdd(aDados,{'G3Z_DTINI'	,			,cSegment+'/InitialDate'					})
											aAdd(aDados,{'G3Z_DTFIM'	,			,cSegment+'/FinalDate'					})
											aAdd(aDados,{'G3Z_HRINI'	,			,cSegment+'/InitialTime'					})
											aAdd(aDados,{'G3Z_HRFIM'	,			,cSegment+'/FinalTime'					})
											aAdd(aDados,{'G3Z_QTDPAC',			,cSegment+'/NumberOfPackage'			})
											aAdd(aDados,{'G3Z_DTCANC',			,cSegment+'/CancellationDeadline'		})
											aAdd(aDados,{'G3Z_OBS'	,			,cSegment+'/Observation'					})
										Endif
										If ExistBlock("TURI034EXT")
											cExtID := ExecBlock("TURI034EXT",.F.,.F.,{cIntID,cExtID,'G3Z'})
										EndIf
										For n1 := 1 to Len(aDados)
											If !TxGetNdXml(oXml,aDados[n1][3],oModelG3Z,aDados[n1][1],aDados[n1][2] )
												lRet := .f.
												Exit
											Endif
										Next
										TxDestroy(aDados)
										
										If (lRet .and. !oModelG3Z:VldLineData()) .or. !lRet
											lRet := .F.
											Exit
										Endif
										aAdd(aIntID,{'SegmentPackage',cExtID,cIntID,'G3Z','G3Z_ID'})
										aAdd(aDetalhe,{'G3Z',cIdItem+cNumSeq+cSegID})
									Next
									If !lRet
										Exit
									Endif
								Endif
								///----------------------------------------
								If lRet .and. (nCont2 := oXml:xPathChildCount(cListReserv+'/ListOfSegmentTour') ) > 0
									For nA := 1 To nCont2
										cSegment	:= cListReserv+'/ListOfSegmentTour/SegmentTour['+ cValToChar(nA) +']'
										aDados	:= {}
										cExtID		:= Alltrim(oXml:XPathGetNodeValue(cSegment+'/SegmentInternalId'))
										cPassagId	:= Alltrim(oXml:XPathGetNodeValue(cSegment+'/PassengerInternalId'))
										cExtCdPax	:= Alltrim(oXml:XPathGetNodeValue(cSegment+'/PassengerCode'))
										cCidPri	:= Alltrim(oXml:XPathGetNodeValue(cSegment+'/MainCityInternalId'))
										cCidEmb	:= Alltrim(oXml:XPathGetNodeValue(cSegment+'/DepartureCityInternalId'))
										
										// validação de duplicidade chave externa - Seg TOUR
										If nOpc == MODEL_OPERATION_INSERT .And. (aVldChvExt := TXVldChvExt(RetSqlName('G40'), 'G40', cExtID))[1]
											lRet     := .F.
											cErro    := I18N(STR0016, {'G40', aVldChvExt[2]})	// "A chave externa enviada para a endidade #1 já foi utilizada para integração do RV #2"
											oModel:SetErrorMessage("G40_ITENS", "G40_ID", "G40_ITENS", "G40_ID", "TI034ChvDpl", cErro, STR0017, cExtID)		// "Reenvie o XML enviando um InternalId que ainda não foi utilizado para a entidade informada."
											Exit
										EndIf 
										
										cIntID		:= ""
										cSegID		:= padr(Alltrim(TURXRetId(cMarca,"G40","G40_ID"		,cExtID		,@cIntID,6)),TamSx3("G40_ID")[1] )
										cCidPri	:= padr(Alltrim(TURXRetId(cMarca,"G5S","G5S_CODIGO"	,cCidPri	,nil	,3)),TamSx3("G40_CIDPRI")[1] )
										cCidEmb	:= padr(Alltrim(TURXRetId(cMarca,"G5S","G5S_CODIGO"	,cCidEmb	,nil	,3)),TamSx3("G40_CIDEMB")[1] )
										cPassag	:= padr(Alltrim(TURXRetId(cMarca,"G3S","G3S_CODPAX"	,cPassagId	,nil	,6)),TamSx3("G3S_CODPAX")[1] )
										If Empty(cPassag) .and. 	(nPos := aScan(aPassenger,{|X| AllTrim(X[1])== cExtCdPax})) <> 0
											cPassag := aPassenger[nPos][2]
										Endif
										If Empty(cIntID)
											cSegID	:= StrZero(Val(oModelG40:GetValue("G40_ID",oModelG40:Length()))+1,TamSx3("G40_ID")[1])
											cIntID	:= TURXMakeId(Alltrim(cNumID)+ "|" + Alltrim(cIdItem) + "|" + Alltrim(cNumSeq) + "|" + Alltrim(cSegID) ,"G40")
										Endif
										If !lDelete .and. !oModelG40:SeekLine({ {'G40_ID',cSegID} })
											If !Empty(oModelG40:GetValue('G40_CIDPRI'))
												nLine := oModelG40:AddLine()
												oModelG40:GoLine(nLine)
											Endif
											aAdd(aDados,{'G40_ID'		,cSegID	,cSegment+'/SegmentInternalId'	})
										Endif
										If !lDelete
											T034SetStc({{"__cPassag",cPassag}})
											aAdd(aDados,{'G40_IDINTE',			,cSegment+'/IntegrationID'	})
											aAdd(aDados,{'G40_CODPAX',cPassag	,cSegment+'/PassengerCode'	})
											aAdd(aDados,{'G40_NMTOUR',			,cSegment+'/TourName'	})
											aAdd(aDados,{'G40_DSTOUR',			,cSegment+'/TourDescription'	})
											aAdd(aDados,{'G40_CIDPRI',cCidPri	,cSegment+'/MainCityInternalId'	})
											aAdd(aDados,{'G40_CIDEMB',cCidEmb	,cSegment+'/DepartureCityInternalId'	})
											aAdd(aDados,{'G40_LOCEMB',			,cSegment+'/DepartureLocation'	})
											aAdd(aDados,{'G40_LOCDES',			,cSegment+'/ArrivalLocation'	})
											aAdd(aDados,{'G40_DTINI'	,			,cSegment+'/InitialDate'	})
											aAdd(aDados,{'G40_DTFIM'	,			,cSegment+'/FinalDate'	})
											aAdd(aDados,{'G40_HRINI'	,			,cSegment+'/InitialTime'	})
											aAdd(aDados,{'G40_HRFIM'	,			,cSegment+'/FinalTime'	})
											aAdd(aDados,{'G40_DTCANC',			,cSegment+'/CancellationDeadline'	})
											aAdd(aDados,{'G40_OBS'	,			,cSegment+'/Observation'	})
										Endif
										If ExistBlock("TURI034EXT")
											cExtID := ExecBlock("TURI034EXT",.F.,.F.,{cIntID,cExtID,'G40'})
										EndIf
										For n1 := 1 to Len(aDados)
											If !TxGetNdXml(oXml,aDados[n1][3],oModelG40,aDados[n1][1],aDados[n1][2] )
												lRet := .F.
												Exit
											Endif
										Next
										TxDestroy(aDados)
										If (lRet .and. !oModelG40:VldLineData()) .or. !lRet
											lRet := .F.
											Exit
										Endif
										aAdd(aIntID,{'SegmentTour',cExtID,cIntID,'G40','G40_ID'})
										aAdd(aDetalhe,{'G40',cIdItem+cNumSeq+cSegID})
									Next
									If !lRet
										Exit
									Endif
								Endif
								///----------------------------------------
								If lRet .and. (nCont2 := oXml:xPathChildCount(cListReserv+'/ListOfSegmentInsurance') ) > 0
									For nA := 1 To nCont2
										cSegment	:= cListReserv+'/ListOfSegmentInsurance/SegmentInsurance['+ cValToChar(nA) +']'
										aDados	:= {}
										cExtID		:= Alltrim(oXml:XPathGetNodeValue(cSegment+'/SegmentInternalId'))
										cPassagId	:= Alltrim(oXml:XPathGetNodeValue(cSegment+'/PassengerInternalId'))
										cExtCdPax	:= Alltrim(oXml:XPathGetNodeValue(cSegment+'/PassengerCode'))
										cPlSeg		:= Alltrim(oXml:XPathGetNodeValue(cSegment+'/InsurancePlanInternalId'))
										
										// validação de duplicidade chave externa - Seg SEGURO
										If nOpc == MODEL_OPERATION_INSERT .And. (aVldChvExt := TXVldChvExt(RetSqlName('G41'), 'G41', cExtID))[1]
											lRet     := .F.
											cErro    := I18N(STR0016, {'G41', aVldChvExt[2]})	// "A chave externa enviada para a endidade #1 já foi utilizada para integração do RV #2"
											oModel:SetErrorMessage("G41_ITENS", "G41_ID", "G41_ITENS", "G41_ID", "TI034ChvDpl", cErro, STR0017, cExtID)		// "Reenvie o XML enviando um InternalId que ainda não foi utilizado para a entidade informada."
											Exit
										EndIf 
										
										cIntID		:= ""
										cSegID		:= padr(Alltrim(TURXRetId(cMarca,"G41","G41_ID"		,cExtID	,@cIntID,6)),TamSx3("G41_ID")[1] )
										cPlSeg		:= padr(Alltrim(TURXRetId(cMarca,"G4G","G4G_CODIGO"	,cPlSeg	,nil	,3)),TamSx3("G41_PLSEGU")[1] )
										cPassag	:= padr(Alltrim(TURXRetId(cMarca,"G3S","G3S_CODPAX"	,cPassagId	,nil	,6)),TamSx3("G3S_CODPAX")[1] )
										If Empty(cPassag) .and. 	(nPos := aScan(aPassenger,{|X| AllTrim(X[1])== cExtCdPax})) <> 0
											cPassag := aPassenger[nPos][2]
										Endif
										
										If Empty(cIntID)
											cSegID	:= StrZero(Val(oModelG41:GetValue("G41_ID",oModelG41:Length()))+1,TamSx3("G41_ID")[1])
											cIntID	:= TURXMakeId(Alltrim(cNumID)+ "|" + Alltrim(cIdItem) + "|" + Alltrim(cNumSeq) + "|" + Alltrim(cSegID) ,"G41")
										Endif
										If !lDelete .and. !oModelG41:SeekLine({ {'G41_ID',cSegID} })
											If !Empty(oModelG41:GetValue('G41_DTINI'))
												nLine := oModelG41:AddLine()
												oModelG41:GoLine(nLine)
											Endif
											aAdd(aDados,{'G41_ID'		,cSegID	,cSegment+'/SegmentInternalId'	})
										Endif
										If !lDelete
											T034SetStc({{"__cPassag",cPassag}})
											aAdd(aDados,{'G41_IDINTE',			,cSegment+'/IntegrationID'	})
											aAdd(aDados,{'G41_CODPAX',cPassag	,cSegment+'/PassengerCode'	})
											aAdd(aDados,{'G41_PLSEGU',cPlSeg	,cSegment+'/InsurancePlanInternalId'	})
											aAdd(aDados,{'G41_APOLIC',			,cSegment+'/BeneficiaryName'	})
											aAdd(aDados,{'G41_ENDBEN',			,cSegment+'/BeneficiaryAddress'	})
											aAdd(aDados,{'G41_TELBEN',			,cSegment+'/BeneficiaryPhone'	})
											aAdd(aDados,{'G41_NUMAPO',			,cSegment+'/PolicyNumber'	})
											aAdd(aDados,{'G41_DTINI'	,			,cSegment+'/InitialDate'	})
											aAdd(aDados,{'G41_DTFIM'	,			,cSegment+'/FinalDate'	})
											aAdd(aDados,{'G41_OBS'	,			,cSegment+'/Observation'	})
										Endif
										If ExistBlock("TURI034EXT")
											cExtID := ExecBlock("TURI034EXT",.F.,.F.,{cIntID,cExtID,'G41'})
										EndIf
										For n1 := 1 to Len(aDados)
											If !TxGetNdXml(oXml,aDados[n1][3],oModelG41,aDados[n1][1],aDados[n1][2] )
												lRet :=  .F.
												Exit
											Endif
										Next
										TxDestroy(aDados)
										If (lRet .and. !oModelG41:VldLineData()) .or. !lRet
											lRet := .F.
											Exit
										Endif
										aAdd(aIntID,{'SegmentInsurance',cExtID,cIntID,'G41','G41_ID'})
										aAdd(aDetalhe,{'G41',cIdItem+cNumSeq+cSegID})
									Next
									If !lRet
										Exit
									Endif
								Endif
									
								///----------------------------------------
								If lRet .and. (nCont2 := oXml:xPathChildCount(cListReserv+'/ListOfSegmentVisa') ) > 0
									For nA := 1 To nCont2
										cSegment	:= cListReserv+'/ListOfSegmentVisa/SegmentVisa['+ cValToChar(nA) +']'
										aDados	:= {}
										cExtID		:= Alltrim(oXml:XPathGetNodeValue(cSegment+'/SegmentInternalId'))
										cIdSegInt	:= Alltrim(oXml:XPathGetNodeValue(cSegment+'/IntegrationID'))
										cPassagId	:= Alltrim(oXml:XPathGetNodeValue(cSegment+'/PassengerInternalId'))
										cExtCdPax	:= Alltrim(oXml:XPathGetNodeValue(cSegment+'/PassengerCode'))
										cTpVisto	:= Alltrim(oXml:XPathGetNodeValue(cSegment+'/VisaTypeInternalId'))
										
										// validação de duplicidade chave externa - Seg VISTO
										If nOpc == MODEL_OPERATION_INSERT .And. (aVldChvExt := TXVldChvExt(RetSqlName('G42'), 'G42', cExtID))[1]
											lRet     := .F.
											cErro    := I18N(STR0016, {'G42', aVldChvExt[2]})	// "A chave externa enviada para a endidade #1 já foi utilizada para integração do RV #2"
											oModel:SetErrorMessage("G42_ITENS", "G42_ID", "G42_ITENS", "G42_ID", "TI034ChvDpl", cErro, STR0017, cExtID)		// "Reenvie o XML enviando um InternalId que ainda não foi utilizado para a entidade informada."
											Exit
										EndIf 
										
										cIntID		:= ""
										cSegID		:= padr(Alltrim(TURXRetId(cMarca,"G42","G42_ID"		,cExtID		,@cIntID,6)),TamSx3("G42_ID")[1] )
										cTpVisto	:= padr(Alltrim(TURXRetId(cMarca,"G4F","G4F_CODIGO"	,cTpVisto	,nil	,3)),TamSx3("G42_TPVIST")[1] )
										cPassag	:= padr(Alltrim(TURXRetId(cMarca,"G3S","G3S_CODPAX"	,cPassagId	,nil	,6)),TamSx3("G3S_CODPAX")[1] )
										If Empty(cPassag) .and. 	(nPos := aScan(aPassenger,{|X| AllTrim(X[1])== cExtCdPax})) <> 0
											cPassag := aPassenger[nPos][2]
										Endif
										
										If Empty(cIntID)
											cSegID	:= StrZero(Val(oModelG42:GetValue("G42_ID",oModelG42:Length()))+1,TamSx3("G42_ID")[1])
											cIntID	:= TURXMakeId(Alltrim(cNumID)+ "|" + Alltrim(cIdItem) + "|" + Alltrim(cNumSeq) + "|" + Alltrim(cSegID) ,"G42")
										Endif
										If !lDelete .and. !oModelG42:SeekLine({ {'G42_ID',cSegID} })
											If !Empty(oModelG42:GetValue('G42_PAIS'))
												nLine := oModelG42:AddLine()
												oModelG42:GoLine(nLine)
											Endif
											aAdd(aDados,{'G42_ID'		,cSegID	,cSegment+'/SegmentInternalId'	})
										Endif
										If !lDelete
											T034SetStc({{"__cPassag",cPassag}})
											aAdd(aDados,{'G42_IDINTE',cIdSegInt	,cSegment+'/IntegrationID'	})
											aAdd(aDados,{'G42_CODPAX',cPassag	,cSegment+'/PassengerCode'	})
											aAdd(aDados,{'G42_PAIS'	,			,cSegment+'/CountryCode'	})
											aAdd(aDados,{'G42_TPVIST',cTpVisto	,cSegment+'/VisaTypeInternalId'	})
											aAdd(aDados,{'G42_OBS'	,			,cSegment+'/Observation'	})
										Endif
										If ExistBlock("TURI034EXT")
											cExtID := ExecBlock("TURI034EXT",.F.,.F.,{cIntID,cExtID,'G42'})
										EndIf
										For n1 := 1 to Len(aDados)
											If !TxGetNdXml(oXml,aDados[n1][3],oModelG42,aDados[n1][1],aDados[n1][2] )
												lRet := .F.
												Exit
											Endif
										Next
										TxDestroy(aDados)
										
										If (lRet .and. !oModelG42:VldLineData()) .or. !lRet
											lRet := .F.
											Exit
										Endif
										aAdd(aIntID,{'SegmentVisa',cExtID,cIntID,'G42','G42_ID'})
										aAdd(aDetalhe,{'G42',cIdItem+cNumSeq+cSegID})
									Next
									If !lRet
										Exit
									Endif
								Endif
									
								///----------------------------------------
								If (nCont2 := oXml:xPathChildCount(cListReserv+'/ListOfOtherSegment') ) > 0
									For nA := 1 To nCont2
										cSegment	:= cListReserv+'/ListOfOtherSegment/OtherSegment['+ cValToChar(nA) +']'
										aDados	:= {}
										cExtID		:= Alltrim(oXml:XPathGetNodeValue(cSegment+'/SegmentInternalId'))
										cPassagId	:= Alltrim(oXml:XPathGetNodeValue(cSegment+'/PassengerInternalId'))
										cExtCdPax	:= Alltrim(oXml:XPathGetNodeValue(cSegment+'/PassengerCode'))
										cCidEmb	:= Alltrim(oXml:XPathGetNodeValue(cSegment+'/DepartureCityInternalId'))
										cCidDes	:= Alltrim(oXml:XPathGetNodeValue(cSegment+'/ArrivalCityInternalId'))
										
										// validação de duplicidade chave externa - Seg OUTROS
										If nOpc == MODEL_OPERATION_INSERT .And. (aVldChvExt := TXVldChvExt(RetSqlName('G43'), 'G43', cExtID))[1]
											lRet     := .F.
											cErro    := I18N(STR0016, {'G43', aVldChvExt[2]})	// "A chave externa enviada para a endidade #1 já foi utilizada para integração do RV #2"
											oModel:SetErrorMessage("G43_ITENS", "G43_ID", "G43_ITENS", "G43_ID", "TI034ChvDpl", cErro, STR0017, cExtID)		// "Reenvie o XML enviando um InternalId que ainda não foi utilizado para a entidade informada."
											Exit
										EndIf 
										
										cIntID		:= ""
										cSegID		:= padr(Alltrim(TURXRetId(cMarca,"G43","G43_ID"		,cExtID		,@cIntID,6)),TamSx3("G43_ID")[1] )
										cCidEmb	:= padr(Alltrim(TURXRetId(cMarca,"G5S","G5S_CODIGO"	,cCidEmb	,nil	,3)),TamSx3("G43_CIDEMB")[1] )
										cCidDes	:= padr(Alltrim(TURXRetId(cMarca,"G5S","G5S_CODIGO"	,cCidDes	,nil	,3)),TamSx3("G43_CIDDES")[1] )
										cPassag	:= padr(Alltrim(TURXRetId(cMarca,"G3S","G3S_CODPAX"	,cPassagId	,nil	,6)),TamSx3("G3S_CODPAX")[1] )
										If Empty(cPassag) .and. 	(nPos := aScan(aPassenger,{|X| AllTrim(X[1])== cExtCdPax})) <> 0
											cPassag := aPassenger[nPos][2]
										Endif
										
										If Empty(cIntID)
											cSegID	:= StrZero(Val(oModelG43:GetValue("G43_ID",oModelG43:Length()))+1,TamSx3("G43_ID")[1])
											cIntID	:= TURXMakeId(Alltrim(cNumID)+ "|" + Alltrim(cIdItem) + "|" + Alltrim(cNumSeq) + "|" + Alltrim(cSegID) ,"G43")
										Endif
										If !lDelete .and. !oModelG43:SeekLine({ {'G43_ID',cSegID} })
											If !Empty(oModelG43:GetValue('G43_DTINI'))
												nLine := oModelG43:AddLine()
												oModelG43:GoLine(nLine)
											Endif
											aAdd(aDados,{'G43_ID'	,cSegID	,cSegment+'/SegmentInternalId'	})
										Endif
										If !lDelete
											T034SetStc({{"__cPassag",cPassag}})
											aAdd(aDados,{'G43_IDINTE',			,cSegment+'/IntegrationID'	})
											aAdd(aDados,{'G43_CODPAX',cPassag	,cSegment+'/PassengerCode'	})
											aAdd(aDados,{'G43_DSSERV',			,cSegment+'/ServiceDescription'	})
											aAdd(aDados,{'G43_CIDEMB',cCidEmb	,cSegment+'/DepartureCityInternalId'	})
											aAdd(aDados,{'G43_CIDDES',cCidDes	,cSegment+'/ArrivalCityInternalId'	})
											aAdd(aDados,{'G43_DTINI'	,			,cSegment+'/InitialDate'	})
											aAdd(aDados,{'G43_DTFIM'	,			,cSegment+'/FinalDate'	})
											aAdd(aDados,{'G43_OBS'	,			,cSegment+'/Observation'	})
										Endif
										If ExistBlock("TURI034EXT")
											cExtID := ExecBlock("TURI034EXT",.F.,.F.,{cIntID,cExtID,'G43'})
										EndIf
										For n1 := 1 to Len(aDados)
											If !TxGetNdXml(oXml,aDados[n1][3],oModelG43,aDados[n1][1],aDados[n1][2] )
												lRet := .F.
												Exit
											Endif
										Next
										
										If (lRet .and. !oModelG43:VldLineData()) .or. !lRet
											lRet := .F.
											Exit
										Endif
										aAdd(aIntID,{'OtherSegment',cExtID,cIntID,'G43','G43_ID'})
										aAdd(aDetalhe,{'G43',cIdItem+cNumSeq+cSegID})
									Next
									If !lRet 
										Exit
									Endif
								Endif
								If lRet .and. oXml:XPathHasNode( cListReserv+"/Fares" )
									aDados	:= {}
									cMoeda	:= Alltrim(oXml:XPathGetNodeValue(cListReserv+'/Fares/TravelCurrencyInternalId'))
									cMoeda	:= padr(Alltrim(TURXRetId(cMarca,"G5T","G5T_CODIGO"	,cMoeda		,nil	,3)),TamSx3("G44_MOEDFO")[1] )
									If !lDelete
										aAdd(aDados,{'G44_MOEDFO',cMoeda,cListReserv+'/Fares/TravelCurrencyInternalId'	})
										aAdd(aDados,{'G44_BASTAR',      ,cListReserv+'/Fares/BaseFare'					})
										aAdd(aDados,{'G44_TPTAR' ,      ,cListReserv+'/Fares/FareType'					})
										aAdd(aDados,{'G44_TARBAS',      ,cListReserv+'/Fares/BaseFareValue'				})
										aAdd(aDados,{'G44_TXCAMB',      ,cListReserv+'/Fares/Exchange'					})
										aAdd(aDados,{'G44_MENOR' ,      ,cListReserv+'/Fares/MinorFareValue'			})
										aAdd(aDados,{'G44_MAIOR' ,      ,cListReserv+'/Fares/MaxFareValue'				})
										aAdd(aDados,{'G44_CHEIA' ,      ,cListReserv+'/Fares/FullFareValue'				})
										aAdd(aDados,{'G44_PUBLIC',      ,cListReserv+'/Fares/NoDealFareValue'			})
										aAdd(aDados,{'G44_OPORTU',      ,cListReserv+'/Fares/OpportunityFareValue'		})
										aAdd(aDados,{'G44_EARLY' ,      ,cListReserv+'/Fares/EarlyCheckinFareValue'		})
										aAdd(aDados,{'G44_LATE'  ,      ,cListReserv+'/Fares/LateCheckoutFareValue'		})
										aAdd(aDados,{'G44_PLALIM',      ,cListReserv+'/Fares/FoodServiceFareValue'		})
									Endif
									For n1 := 1 to Len(aDados)
										If !TxGetNdXml(oXml,aDados[n1][3],oModelG44,aDados[n1][1],aDados[n1][2] )
											lRet := .F.
											Exit
										Endif
									Next
									If !lRet
										Exit
									Endif
								Endif
								
								///----------------------------------------      
								If (lRet .and. !oModelG3R:VldLineData()) .or. !lRet
									lRet := .F.
									Exit
								Endif
							EndIf
							If (lRet .and. !oModelG3Q:VldLineData()) .or. !lRet
								lRet := .F.
								Exit
							Endif
						EndIf
					Next
				Endif
				
				If lRet
					//Se não Encontra Deleta
					cNumID	:= AllTrim(FwFldGet("G3P_NUMID"))
					If lDelete
						T034DelXXF(lDelete)
					Else
						Ti034SetDel(oModel)
						For nX := 1	 To oModelG3Q:Length()
							oModelG3Q:GoLine(nX)
							cIdItem := AllTrim(FwFldGet('G3Q_IDITEM'))
							cNumSeq	:= AllTrim(FwFldGet('G3Q_NUMSEQ'))
							
							If oModelG3Q:IsEmpty() .and. oModelG3Q:Length() > 0 .and. !lDelete
								oModelG3Q:DeleteLine()
							ElseIf !lDelete .AND. aScan(aDetalhe,{|X| AllTrim(X[1])== 'G3Q' .AND. X[2] == FwFldGet('G3Q_IDITEM')+FwFldGet('G3Q_NUMSEQ')}) == 0
								Loop
							Endif
							For nT := 1 to oModelG4D:Length()
								oModelG4D:GoLine(nT)
								cCodSeq := oModelG4D:GetValue('G4D_SEQ')
								If !lDelete .AND. aScan(aDetalhe,{|X| AllTrim(X[1])== 'G4D' .AND. X[2] == cIdItem+cNumSeq+cCodSeq }) == 0
									oModelG4D:DeleteLine()
									cIntID 		:= TURXMakeId(cNumID+ "|"+cIdItem+"|"+cNumSeq+"|"+cCodSeq,"G4D")
									CFGA070MNT( nil, "G4D", "G4D_SEQ", , cIntID, .T.)
								Endif
							Next
														
							For nI := 1 To oModelG4A:Length()
								oModelG4A:GoLine(nI)
								cLjEntit	:= oModelG4A:GetValue('G4A_LOJA')
								cTpEnt		:= oModelG4A:GetValue('G4A_TPENT')
								cItemEnt	:= oModelG4A:GetValue('G4A_ITEM')
								If !lDelete .AND. aScan(aDetalhe,{|X| AllTrim(X[1])== 'G4A' .AND. X[2] == cIdItem+cNumSeq+cLjEntit+cTpEnt+cItemEnt}) == 0
									oModelG4A:DeleteLine()
								Endif
							Next
							
							For nI := 1 To oModelG3R:Length()
								oModelG3R:GoLine(nI)
								For nT := 1 to oModelG45:Length()
									oModelG45:GoLine(nT)
									oModelG45:SetNoDeleteLine(.F.)
									cCodSeq := FwFldGet('G45_SEQ')
									If !lDelete .AND. aScan(aDetalhe,{|X| AllTrim(X[1])== 'G45' .AND. X[2] == cIdItem+cNumSeq+cCodSeq }) == 0
										oModelG45:DeleteLine()
										cIntID 		:= TURXMakeId(cNumID+ "|"+cIdItem+"|"+cNumSeq+"|"+cCodSeq,"G45")
										CFGA070MNT( nil, "G45", "G45_SEQ", , cIntID, .T.)
									Endif
								Next
								For nT := 1 to oModelG46:Length()
									oModelG46:GoLine(nT)
									cCodSeq := FwFldGet('G46_SEQTAX')
									If !lDelete .AND. aScan(aDetalhe,{|X| AllTrim(X[1])== 'G46' .AND. X[2] == cIdItem+cNumSeq+cCodSeq }) == 0
										oModelG46:DeleteLine()
										cIntID 		:= TURXMakeId(cNumID+ "|"+cIdItem+"|"+cNumSeq+"|"+cCodSeq,"G46")
										CFGA070MNT( nil, "G46", "G46_SEQTAX", , cIntID, .T.)
									Endif
									
								Next
								For nT := 1 to oModelG47:Length()
									oModelG47:GoLine(nT)
									cCodSeq := FwFldGet('G47_SEQ')
									If !lDelete .AND.  aScan(aDetalhe,{|X| AllTrim(X[1])== 'G47' .AND. X[2] == cIdItem+cNumSeq+cCodSeq }) == 0
										oModelG47:DeleteLine()
										cIntID 		:= TURXMakeId(cNumID+ "|"+cIdItem+"|"+cNumSeq+"|"+cCodSeq,'G47')
										CFGA070MNT( nil, 'G47', "G47_SEQ", , cIntID, .T.)
									Endif
								Next
								For nT := 1 to oModelG49:Length()
									oModelG49:GoLine(nT)
									cCodSeq := FwFldGet('G49_SEQ')
									If !lDelete
										If aScan(aDetalhe,{|X| AllTrim(X[1])== 'G49' .AND. X[2] == cIdItem+cNumSeq+cCodSeq }) == 0
											oModelG49:DeleteLine()
											cIntID 		:= TURXMakeId(cNumID+ "|"+cIdItem+"|"+cNumSeq+"|"+cCodSeq,'G49')
											CFGA070MNT( nil, 'G49', "G49_SEQ", , cIntID, .T.)
										Endif
									Endif
								Next
								For nT := 1 to oModelG3S:Length()
									oModelG3S:GoLine(nT)
									cCodPas := FwFldGet('G3S_CODPAX')
									
									If !lDelete .AND. aScan(aDetalhe,{|X| AllTrim(X[1])== 'G3S' .AND. X[2] == cIdItem+cNumSeq+cCodPas }) == 0
										oModelG3S:DeleteLine()
										cIntID 		:= TURXMakeId(cNumID+ "|"+cIdItem+"|"+cNumSeq+"|"+cCodPas,"G3S")
										CFGA070MNT( nil, "G3S", "G3S_CODPAX", , cIntID, .T.)
									Endif
								Next
								//Lista de Segmentos
								For nCont := 1 to Len(aMldSeg)
									cModel := aMldSeg[nCont]+"_ITENS"
									For nT := 1 to oModel:GetModel(cModel):Length()
										oModel:GetModel(cModel):GoLine(nT)
										cSegID := oModel:GetModel(cModel):GetValue(aMldSeg[nCont]+"_ID")
										If !lDelete .AND. aScan(aDetalhe,{|X| AllTrim(X[1])== aMldSeg[nCont] .AND. X[2] ==cIdItem+cNumSeq+cSegID }) == 0
											oModel:GetModel(cModel):DeleteLine()
											cIntID 		:= TURXMakeId(cNumID+ "|"+cIdItem+"|"+cNumSeq+"|"+ cSegID ,aMldSeg[nCont])
											CFGA070MNT( nil,  aMldSeg[nCont], aMldSeg[nCont]+'_ID', , cIntID, .T.)
										Endif
									Next
								Next
							Next
							
						Next
					Endif
				Endif
				TxTraceLog(,cThreadLog,cTimeIni,cTimeMid,"Antes Acordo")
				cTimeMid := Time()
				If lRet
					TURA34Next()
					If oModel:HasErrorMessage()
						lRet := .F.
					Endif
				Endif
				TxTraceLog(,cThreadLog,cTimeIni,cTimeMid,"Pós Acordo")
				cTimeMid := Time()
				If lRet .and. oModel:VldData() .and. oModel:CommitData()
					cXmlRet := ""
					If !lDelete
						For nX := 1 To Len(aIntID)
							cXmlRet+=	'<InternalId>'
							cXmlRet+=		'<Name>'+aIntID[nX][1]+'</Name>'
							cXmlRet+=		'<Origin>'+aIntID[nX][2]+'</Origin>'
							cXmlRet+=		'<Destination>'+aIntID[nX][3]+'</Destination>'
							cXmlRet+=	'</InternalId>'
//							CFGA070MNT( cMarca, cAlias, cCampo, cExtID, cIntID,lDelete)
							CFGA070MNT( cMarca, aIntID[nX][4], aIntID[nX][5], aIntID[nX][2], aIntID[nX][3],lDelete)
					
						Next
						If !Empty(cXmlRet)
							cXmlRet:="<ListOfInternalId>" +cXmlRet+ "</ListOfInternalId>"
							cXmlRet+="<ThreadId>" +cThreadLog+ "</ThreadId>"
						Endif
					Endif
				
				Else
					lRet := .F.
					cXmlRet := Ti034Erro(oModel,cMsgErro)
				Endif
				TxTraceLog(,cThreadLog,cTimeIni,cTimeMid,"Pós Commit")
							

			Else
				lRet:=.F.
			Endif
			oModel:Deactivate()
			oModel:Destroy()
			TxDestroy(oXML)
			TxDestroy(aDetalhe)
			TxDestroy(aIntID)
		EndIf
	Endif
Endif
__cUserId := cCodOldUsr
TxTraceLog(,cThreadLog,cTimeIni)
Return {lRet, cXMLRet,cMsgUnica }

Static Function Ti034SetDel(oModel)
	oModel:GetModel('G3Q_ITENS'):SetNoDeleteLine(.F.)
	oModel:GetModel('G3R_ITENS'):SetNoDeleteLine(.F.)
	oModel:GetModel('G3S_ITENS'):SetNoDeleteLine(.F.)
	oModel:GetModel('G3T_ITENS'):SetNoDeleteLine(.F.)
	oModel:GetModel('G3U_ITENS'):SetNoDeleteLine(.F.)
	oModel:GetModel('G3V_ITENS'):SetNoDeleteLine(.F.)
	oModel:GetModel('G3W_ITENS'):SetNoDeleteLine(.F.)
	oModel:GetModel('G3X_ITENS'):SetNoDeleteLine(.F.)
	oModel:GetModel('G3Y_ITENS'):SetNoDeleteLine(.F.)
	oModel:GetModel('G3Z_ITENS'):SetNoDeleteLine(.F.)
	oModel:GetModel('G40_ITENS'):SetNoDeleteLine(.F.)
	oModel:GetModel('G41_ITENS'):SetNoDeleteLine(.F.)
	oModel:GetModel('G42_ITENS'):SetNoDeleteLine(.F.)
	oModel:GetModel('G43_ITENS'):SetNoDeleteLine(.F.)
	oModel:GetModel('G44_ITENS'):SetNoDeleteLine(.F.)
	oModel:GetModel('G45_ITENS'):SetNoDeleteLine(.F.)
	oModel:GetModel('G46_ITENS'):SetNoDeleteLine(.F.)
	oModel:GetModel('G47_ITENS'):SetNoDeleteLine(.F.)
	oModel:GetModel('G48A_ITENS'):SetNoDeleteLine(.F.)
	oModel:GetModel('G48B_ITENS'):SetNoDeleteLine(.F.)
	oModel:GetModel('G49_ITENS'):SetNoDeleteLine(.F.)
	oModel:GetModel('G4A_ITENS'):SetNoDeleteLine(.F.)
	oModel:GetModel('G4CA_ITENS'):SetNoDeleteLine(.F.)
	oModel:GetModel('G4CB_ITENS'):SetNoDeleteLine(.F.)
	oModel:GetModel('G4D_ITENS'):SetNoDeleteLine(.F.)
	oModel:GetModel('G4E_ITENS'):SetNoDeleteLine(.F.)
Return .T.


Static Function Ti034Erro(oModel,cMsgErro)
Local cErro := ""
Local aErro := {}
Local aArea := GetArea()
Default oModel := nil
If !Empty(cMsgErro)
	cErro := chr(13)+chr(10)+STR0002+chr(13)+chr(10)// "A integração não foi bem sucedida."
	cErro += STR0003// "Foi retornado o seguinte erro: "
	cErro += cMsgErro+chr(13)+chr(10)
Elseif !Empty(aErro := oModel:GetErrorMessage())
	cErro := chr(13)+chr(10)+STR0002+chr(13)+chr(10)// "A integração não foi bem sucedida."
	cErro += STR0003// "Foi retornado o seguinte erro: "
	If !Empty(_NoTags(Alltrim(aErro[4])))
		SX3->(DBSETORDER(2))
		If SX3->(DBSEEK(Padr(aErro[4],10)))
			cErro += AllTrim(X3TITULO()) +'('+_NoTags(Alltrim(aErro[4]))+')' +chr(13)+chr(10)
		Endif
	Endif

	cErro += _NoTags(Alltrim(aErro[5])+'-'+AllTrim(aErro[6])) +chr(13)+chr(10)

	If !Empty(_NoTags(Alltrim(aErro[8])))
		cErro += STR0009+_NoTags(Alltrim(aErro[8]))+ chr(13)+chr(10) //' Referencia:'
	Endif
	If !Empty(Alltrim(strtran(oModel:GetErrorMessage()[7], chr(13)+chr(10), '')))
		cErro += STR0005+_NoTags(AllTrim(aErro[7]))//'Solução - '
	Endif
Else
	cErro := STR0002// "A integração não foi bem sucedida."
	cErro += STR0004//'Verifique os dados enviados'
Endif
aSize(aErro,0)
aErro:=nil
RestArea(aArea)
Return cErro

Function T034DelXXF(lDelete)
Local oModel		:= FwModelActive()
Local aMldSeg		:=	{ "G3T",'G3U','G3V','G3W','G3X','G3Y','G3Z','G40','G41','G42','G43' }
Local oModelG3Q	:= oModel:GetModel('G3Q_ITENS')
Local oModelG3R	:= oModel:GetModel('G3R_ITENS')
Local oModelG45	:= oModel:GetModel('G45_ITENS')
Local oModelG46	:= oModel:GetModel('G46_ITENS')
Local oModelG47	:= oModel:GetModel('G47_ITENS')
Local oModelG49	:= oModel:GetModel('G49_ITENS')
Local oModelG3S	:= oModel:GetModel('G3S_ITENS')
Local oModelG4D	:= oModel:GetModel('G4D_ITENS')
Local nT, nX, nI, nCont
Local cNumID		:= AllTrim(FwFldGet('G3P_NUMID'))
Ti034SetDel(oModel)
For nX := 1	 To oModelG3Q:Length()
	oModelG3Q:GoLine(nX)
	cIdItem	:= AllTrim(FwFldGet('G3Q_IDITEM'))
	cNumSeq	:= AllTrim(FwFldGet('G3Q_NUMSEQ'))
	
	For nT := 1 to oModelG4D:Length()
		oModelG4D:GoLine(nT)
		If lDelete .or. oModelG4D:IsDeleted(nT)
			cIntID 		:= TURXMakeId(cNumID+ "|"+cIdItem+"|"+cNumSeq+"|"+oModelG4D:GetValue('G4D_SEQ'),"G4D")
			CFGA070MNT( nil, "G4D", "G4D_SEQ", , cIntID, .T.)
		Endif
	Next
	
	For nI := 1 To oModelG3R:Length()
		oModelG3R:GoLine(nI)
		For nT := 1 to oModelG45:Length()
			oModelG45:GoLine(nI)
			If lDelete .or. oModelG45:IsDeleted()
				cIntID	:= TURXMakeId(cNumID+ "|"+cIdItem+"|"+cNumSeq+"|"+oModelG45:GetValue('G45_SEQ'),"G45")
				CFGA070MNT( nil, "G45", "G45_SEQ", , cIntID, .T.)
			Endif
		Next
		For nT := 1 to oModelG46:Length()
			oModelG46:GoLine(nT)
			If lDelete .or. oModelG46:IsDeleted()
				cIntID 		:= TURXMakeId(cNumID+ "|"+cIdItem+"|"+cNumSeq+"|"+oModelG46:GetValue('G46_SEQTAX'),"G46")
				CFGA070MNT( nil, "G46", "G46_SEQTAX", , cIntID, .T.)
			Endif
			
		Next
		For nT := 1 to oModelG47:Length()
			oModelG47:GoLine(nT)
			If lDelete .or. oModelG47:IsDeleted()
				cIntID 		:= TURXMakeId(cNumID+ "|"+cIdItem+"|"+cNumSeq+"|"+oModelG47:GetValue('G47_SEQ'),'G47')
				CFGA070MNT( nil, 'G47', "G47_SEQ", , cIntID, .T.)
			Endif
		Next
		For nT := 1 to oModelG49:Length()
			oModelG49:GoLine(nT)
			If lDelete .or. oModelG49:IsDeleted()
				cIntID 		:= TURXMakeId(cNumID+ "|"+cIdItem+"|"+cNumSeq+"|"+oModelG49:GetValue('G49_SEQ'),'G49')
				CFGA070MNT( nil, 'G49', "G49_SEQ", , cIntID, .T.)
			Endif
		Next
		For nT := 1 to oModelG3S:Length()
			oModelG3S:GoLine(nT)
			If lDelete .Or. oModelG3S:IsDeleted()
				cIntID 		:= TURXMakeId(cNumID+ "|"+cIdItem+"|"+cNumSeq+"|"+oModelG3S:GetValue('G3S_CODPAX'),"G3S")
				CFGA070MNT( nil, "G3S", "G3S_CODPAX", , cIntID, .T.)
			Endif
		Next
		//Lista de Segmentos
		For nCont := 1 to Len(aMldSeg)
			cModel := aMldSeg[nCont]+"_ITENS"
			For nT := 1 to oModel:GetModel(cModel):Length()
				oModel:GetModel(cModel):GoLine(nT)
				cSegID := oModel:GetModel(cModel):GetValue(aMldSeg[nCont]+"_ID")
				If lDelete .Or. oModel:GetModel(cModel):IsDeleted()
					cIntID 		:= TURXMakeId(cNumID+ "|"+cIdItem+"|"+cNumSeq+"|"+ cSegID ,aMldSeg[nCont])
					CFGA070MNT( nil,  aMldSeg[nCont], aMldSeg[nCont]+'_ID', , cIntID, .T.)
				Endif
			Next
		Next
	Next
	If lDelete
		cIntID 		:= TURXMakeId(cNumID+ "|"+cIdItem+"|"+cNumSeq,"G3Q")
		CFGA070MNT( nil, 'G3Q','G3Q_IDITEM', , cIntID, .T.)
	Endif
Next

If lDelete
	CFGA070MNT( nil, 'G3P','G3P_NUMID', , TURXMakeId(cNumID,"G3P"), .T.)
Endif
Return nil
//+----------------------------------------------------------------------------------------
/*{Protheus.doc} TxSetNode()
Função utilizada para validar e carregar os valores no campo.

@type 		Function
@author 	Jacomo Lisa
@since 	16/05/2016
@version 	12.1.7
*/
//+----------------------------------------------------------------------------------------
Function TI034Ajust(oModel,cCampo)
Local lRet := .T.
Default cCampo := ""
Do Case
	//G3Q ----------------------
	Case cCampo == "G3Q_CLIENT"
		If !Empty(oModel:GetValue('G3Q_LOJA'))
			lRet := oModel:LoadValue('G3Q_LOJA',"")
		Endif
	//G3R ----------------------	
	Case cCampo == "G3R_FORNEC"
		If !Empty(oModel:GetValue('G3R_LOJA'))
			lRet := oModel:LoadValue('G3R_LOJA',"")
		Endif
	Case cCampo == "G3R_FORREP"
		If !Empty(oModel:GetValue('G3R_LOJREP'))
			lRet := oModel:LoadValue('G3R_LOJREP',"")
		Endif
	//G3T ----------------------	
	Case cCampo == "G3T_CODFOR"
		If !Empty(oModel:GetValue('G3T_LOJAF'))
			lRet := oModel:LoadValue('G3T_LOJAF',"")
		Endif
	Case cCampo == "G3T_DTSAID"
		If !Empty(oModel:GetValue('G3T_DTCHEG'))
			lRet := oModel:LoadValue('G3T_DTCHEG',CtoD(""))
		Endif
		If !Empty(oModel:GetValue('G3T_HRINI'))
			lRet := oModel:LoadValue('G3T_HRINI',"")
		Endif
		If !Empty(oModel:GetValue('G3T_HRFIM'))
			lRet := oModel:LoadValue('G3T_HRFIM',"")
		Endif
	Case cCampo == "G3T_HRINI"
		If !Empty(oModel:GetValue('G3T_HRFIM'))
			lRet := oModel:LoadValue('G3T_HRFIM',"")
		Endif
	//G3U ----------------------	
	Case cCampo == "G3U_DTINI"
		If !Empty(oModel:GetValue('G3U_DTFIM'))
			lRet := oModel:LoadValue('G3U_DTFIM',CtoD(""))
		Endif
		If !Empty(oModel:GetValue('G3U_HRINI'))
			lRet := oModel:LoadValue('G3U_HRINI',"")
		Endif
		If !Empty(oModel:GetValue('G3U_HRFIM'))
			lRet := oModel:LoadValue('G3U_HRFIM',"")
		Endif
	Case cCampo == "G3U_HRINI"
		If !Empty(oModel:GetValue('G3U_HRFIM'))
			lRet := oModel:LoadValue('G3U_HRFIM',"")
		Endif
	//G3V ----------------------	
	Case cCampo == "G3V_DTINI"
		If !Empty(oModel:GetValue('G3V_DTFIM'))
			lRet := oModel:LoadValue('G3V_DTFIM',CtoD(""))
		Endif
		If !Empty(oModel:GetValue('G3V_HRINI'))
			lRet := oModel:LoadValue('G3V_HRINI',"")
		Endif
		If !Empty(oModel:GetValue('G3V_HRFIM'))
			lRet := oModel:LoadValue('G3V_HRFIM',"")
		Endif
	Case cCampo == "G3V_HRINI"
		If !Empty(oModel:GetValue('G3V_HRFIM'))
			lRet := oModel:LoadValue('G3V_HRFIM',"")
		Endif
	//G3W ----------------------	
	Case cCampo == "G3W_LINHA"
		If !Empty(oModel:GetValue('G3W_TRECHO'))
			lRet := oModel:LoadValue('G3W_TRECHO',"")
		Endif
	Case cCampo == "G3W_DTINI"
		If !Empty(oModel:GetValue('G3W_DTFIM'))
			lRet := oModel:LoadValue('G3W_DTFIM',CtoD(""))
		Endif
		If !Empty(oModel:GetValue('G3W_HRINI'))
			lRet := oModel:LoadValue('G3W_HRINI',"")
		Endif
		If !Empty(oModel:GetValue('G3W_HRFIM'))
			lRet := oModel:LoadValue('G3W_HRFIM',"")
		Endif
	Case cCampo == "G3W_HRINI"
		If !Empty(oModel:GetValue('G3W_HRFIM'))
			lRet := oModel:LoadValue('G3W_HRFIM',"")
		Endif
	//G3X ----------------------	
	Case cCampo == "G3X_DTINI"
		If !Empty(oModel:GetValue('G3X_DTFIM'))
			lRet := oModel:LoadValue('G3X_DTFIM',CtoD(""))
		Endif
	//G3Y ----------------------	
	Case cCampo == "G3Y_DTINI"
		If !Empty(oModel:GetValue('G3Y_DTFIM'))
			lRet := oModel:LoadValue('G3Y_DTFIM',CtoD(""))
		Endif
		If !Empty(oModel:GetValue('G3Y_HRINI'))
			lRet := oModel:LoadValue('G3Y_HRINI',"")
		Endif
		If !Empty(oModel:GetValue('G3Y_HRFIM'))
			lRet := oModel:LoadValue('G3Y_HRFIM',"")
		Endif
	Case cCampo == "G3Y_HRINI"
		If !Empty(oModel:GetValue('G3Y_HRFIM'))
			lRet := oModel:LoadValue('G3Y_HRFIM',"")
		Endif
	//G3Z ----------------------	
	Case cCampo == "G3Z_DTINI"
		If !Empty(oModel:GetValue('G3Z_DTFIM'))
			lRet := oModel:LoadValue('G3Z_DTFIM',CtoD(""))
		Endif
		If !Empty(oModel:GetValue('G3Z_HRINI'))
			lRet := oModel:LoadValue('G3Z_HRINI',"")
		Endif
		If !Empty(oModel:GetValue('G3Z_HRFIM'))
			lRet := oModel:LoadValue('G3Z_HRFIM',"")
		Endif
	Case cCampo == "G3Z_HRINI"
		If !Empty(oModel:GetValue('G3Z_HRFIM'))
			lRet := oModel:LoadValue('G3Z_HRFIM',"")
		Endif
	//G40 ----------------------	
	Case cCampo == "G40_DTINI"
		If !Empty(oModel:GetValue('G40_DTFIM'))
			lRet := oModel:LoadValue('G40_DTFIM',CtoD(""))
		Endif
		If !Empty(oModel:GetValue('G40_HRINI'))
			lRet := oModel:LoadValue('G40_HRINI',"")
		Endif
		If !Empty(oModel:GetValue('G40_HRFIM'))
			lRet := oModel:LoadValue('G40_HRFIM',"")
		Endif
	Case cCampo == "G40_HRINI"
		If !Empty(oModel:GetValue('G40_HRFIM'))
			lRet := oModel:LoadValue('G40_HRFIM',"")
		Endif
	//G41 ----------------------	
	Case cCampo == "G41_DTINI"
		If !Empty(oModel:GetValue('G41_DTFIM'))
			lRet := oModel:LoadValue('G41_DTFIM',CtoD(""))
		Endif
	//G43 ----------------------	
	Case cCampo == "G43_DTINI"
		If !Empty(oModel:GetValue('G43_DTFIM'))
			lRet := oModel:LoadValue('G43_DTFIM',CtoD(""))
		Endif
EndCase

Return

//+----------------------------------------------------------------------------------------
/*{Protheus.doc} Ti34aMsgUn(aMsgUnic)
Função utilizada para preencher o Array que contem os dados do  de/para

@type 		Function
@author 	Jacomo Lisa
@since 	28/10/2016
@version 	12.1.7
*/
//+----------------------------------------------------------------------------------------
Function Ti34aMsgUn(aMsgUnic)
	aAdd(aMsgUnic,{"SaleRegistry"		, "G3P"	, "G3P_NUMID"})
	aAdd(aMsgUnic,{'SaleItem'			, 'G3Q'	, 'G3Q_IDITEM'})
	aAdd(aMsgUnic,{'QuotedFares'		, 'G45'	, 'G45_SEQ'})
	aAdd(aMsgUnic,{'Rates'				, 'G46'	, 'G46_SEQTAX'})
	aAdd(aMsgUnic,{'Extras'				, 'G47'	, 'G47_SEQ'})
	aAdd(aMsgUnic,{'Taxes'				, 'G49'	, 'G49_SEQ'})
	aAdd(aMsgUnic,{'Passenger'			, 'G3S'	, 'G3S_CODPAX'})
	aAdd(aMsgUnic,{'SegmentAir'			, 'G3T'	, 'G3T_ID'})
	aAdd(aMsgUnic,{'SegmentHotel'		, 'G3U'	, 'G3U_ID'})
	aAdd(aMsgUnic,{'SegmentVehicle'		, 'G3V'	, 'G3V_ID'})
	aAdd(aMsgUnic,{'SegmentRoad'		, 'G3W'	, 'G3W_ID'})
	aAdd(aMsgUnic,{'SegmentTrain'		, 'G3X'	, 'G3X_ID'})
	aAdd(aMsgUnic,{'SegmentMaritime'	, 'G3Y'	, 'G3Y_ID'})
	aAdd(aMsgUnic,{'SegmentPackage'		, 'G3Z'	, 'G3Z_ID'})
	aAdd(aMsgUnic,{'SegmentTour'		, 'G40'	, 'G40_ID'})
	aAdd(aMsgUnic,{'SegmentInsurance'	, 	'G41'	, 'G41_ID'})
	aAdd(aMsgUnic,{'SegmentVisa'		, 'G42'	, 'G42_ID'})
	aAdd(aMsgUnic,{'OtherSegment'		, 'G43'	, 'G43_ID'})
	aAdd(aMsgUnic,{'PaymentCreditCard'	, 'G4D'	, 'G4D_SEQ'})
Return