#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWADAPTEREAI.CH"
#INCLUDE "NGMUCH.CH"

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

	Local lOldInclui := IIf(Type("Inclui") == "L", Inclui, Nil)
	Local lOldAltera := IIf(Type("Altera") == "L", Altera, Nil)
	Local cOldOrdem  := IIf(Type("cOrdem") == "C", cOrdem, Nil)

	Default lMem    := .F.
	Default cTipIns := 'P'

	Private lMemory    := lMem
	Private cTable     := cTbl
	Private lOKREQ     := .F.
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

    Local nX
	Local cXMLRet     := ""
	Local lRet        := .T.
	Local nEvent      := IIf(Type("Inclui") == "L", If(!Inclui .And. !Altera,5,3), Nil)
	Local cSolInterId := ''
    Local cError      := ''
    Local cWarning    := ''
    Local cSTJOrdem   := ''
	Local cCodBemSTJ  := '' // Codigo do Bem da STJ para Tag <EquipmentCode>
    Local cObserv     := ''
	Local cTitle	  := ''
	Local aXml		  := {}

	Private cProduto	:= ''
	Private cInternalId	:= ''

	If nTypeTrans == TRANS_RECEIVE

		If cTypeMessage == EAI_MESSAGE_BUSINESS
			lRet := .T.
			cXmlRet := ''

		ElseIf cTypeMessage == EAI_MESSAGE_RESPONSE

			cTitle := STR0010+" '"+AllTrim(VIRTINSUMO(STL->TL_TIPOREG,STL->TL_CODIGO))+"' "+STR0011

			oXmlMU := XmlParser(cXML, "_", @cError, @cWarning)

			If oXmlMU <> Nil .And. Empty(cError) .And. Empty(cWarning)

				aXml := NGMUValRes(oXmlMU,cTitle)

				If !aXml[1] //"ERROR"
					//Consistencia de fechamento do estoque
					If NGCHKMESFE(STL->TL_DTINICI,STL->TL_TIPOREG,.F.)
						//Deleta o insumo e integra‡Æo com a microsiga
						If !NGDELINTEG(STL->TL_ORDEM,STL->TL_PLANO,STL->TL_TAREFA,STL->TL_TIPOREG,STL->TL_CODIGO,STL->TL_SEQRELA)
							aXml[2] := aXml[2] + " ["+STR0012+"] " //"houve problema na exclusão do insumo"
							NGIFDBSEEK("SCP",STL->TL_PRODUTO+STL->TL_NUMSA+STL->TL_ITEMSA,2)
							cNumCP := SCP->CP_NUM
						EndIf
					EndIf

					lRet := .T.
					lOKREQ := .F.
					cXMLRet := aXml[2]

					NGIntMULog("NGMUREQUES",cValToChar(nTypeTrans)+"|"+cTypeMessage,cXML)

				Else //"OK"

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


		ElseIf cTypeMessage == EAI_MESSAGE_WHOIS
			cXMLRet := '1.010'
			lRet := .T.
		EndIf

	ElseIf nTypeTrans == TRANS_SEND

		If cTable == "SC1"

			lTemConPg := IIf(lMemory,!Empty(M->C1_CONDPAG),!Empty(SC1->C1_CONDPAG))

            cSTJOrdem  := SubStr(IIf(lMemory,M->C1_OP,SC1->C1_OP),1,TAMSX3("TJ_ORDEM")[1])
            cCodBemSTJ := NGSEEK("STJ", cSTJOrdem, 1, "TJ_CODBEM")

			If lMemory
				cInternalId := cEmpAnt+'|'+M->C1_FILIAL + '|' + M->C1_NUM +'|'+'SC'
                cObserv     := AllTrim(M->C1_OBS)
			Else
				cInternalId := cEmpAnt+'|'+SC1->C1_FILIAL + '|' + SC1->C1_NUM +'|'+'SC'
                cObserv     := AllTrim(SC1->C1_OBS)
			EndIf

			cSolInterId	:= RetUserID(lMemory) // Retorna UserRequesterInternalId

			cOSId := cEmpAnt+'|'+NGTROCAFILI("STJ",If(lMemory,M->C1_FILIAL,SC1->C1_FILIAL)) + "|" + SubStr(If(lMemory,M->C1_OP,SC1->C1_OP),1,TAMSX3("TJ_ORDEM")[1]) +'|'+'OS'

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
			cXMLRet += '	<PaymentConditionInternalId>' + If(lTemConPg,;
										IntConExt(/*cEmpresa*/,/*cFilial*/,If(lMemory,M->C1_CONDPAG,SC1->C1_CONDPAG))[2], '') + '</PaymentConditionInternalId>'
			cXMLRet += '	<ProjectInternalId>' 			+ '' 						+ '</ProjectInternalId>'
			cXMLRet += '	<MainOrderCode>'     			+ SubStr(If(lMemory,M->C1_OP,SC1->C1_OP),1,TAMSX3("TJ_ORDEM")[1]) + '</MainOrderCode>'
			cXMLRet += '	<MainOrderInternalId>' 			+ cOSId                     + '</MainOrderInternalId>'
            cXMLRet += '    <EquipmentCode>'                + AllTrim(cCodBemSTJ)               + '</EquipmentCode>'
			cXMLRet += '	<Observation>'       			+ cObserv + '</Observation>'

			If lMemory
				cInternalId := cEmpAnt+'|'+M->C1_FILIAL + '|' + M->C1_NUM + '|' + M->C1_ITEM + '|' + M->C1_ITEMGRD
			Else
				cInternalId := cEmpAnt+'|'+SC1->C1_FILIAL + '|' + SC1->C1_NUM + '|' + SC1->C1_ITEM + '|' + SC1->C1_ITEMGRD
			EndIf

			cProduto := NGMURetIns(cTipInsumo, If(lMemory,M->C1_PRODUTO,SC1->C1_PRODUTO)) // Retorna Produto
			cProduto := IntProExt(/*cEmpresa*/,/*cFilial*/,cProduto)[2]
			cCCusto  := IIf(lMemory,M->C1_CC,SC1->C1_CC)
            cObserv  := IIf(lMemory,M->C1_OBS,SC1->C1_OBS)
            cObserv  := Alltrim(cObserv)

			cXMLRet += '<ListOfRequestItem>'
			cXMLRet += '	<RequestItem>'
			cXMLRet += '   		<Code>'							+ If(lMemory,M->C1_ITEM,SC1->C1_ITEM) 		+ '</Code>'
			cXMLRet += '   		<InternalId>'					+ cInternalId + '</InternalId>'
			cXMLRet += '   		<ItemInternalId>'				+ cProduto + '</ItemInternalId>'
			cXMLRet += '   		<ItemReferenceCode>'  		    + '' 	+ '</ItemReferenceCode>'
			cXMLRet += '   		<UnitPrice>'					+ cValToChar(If(lMemory,M->C1_PRECO,SC1->C1_PRECO)) + '</UnitPrice>'
			cXMLRet += '   		<TotalPrice>'			   	    + cValToChar(If(lMemory,M->C1_TOTAL,SC1->C1_TOTAL)) + '</TotalPrice>'
			cXMLRet += '   		<Quantity>'						+ cValToChar(If(lMemory,M->C1_QUANT,SC1->C1_QUANT)) + '</Quantity>'
			cXMLRet += '   		<UnitOfMeasureInternalId>'	    + IntUndExt(/*cEmpresa*/,/*cFilial*/,If(lMemory,M->C1_UM,SC1->C1_UM))[2] + '</UnitOfMeasureInternalId>'
			cXMLRet += '   		<WarehouseInternalId>'		    + IntLocExt(/*cEmpresa*/,/*cFilial*/,If(lMemory,M->C1_LOCAL,SC1->C1_LOCAL))[2] + '</WarehouseInternalId>'
			cXMLRet += '   		<DeliveryDateTime>'			    + FWTimeStamp ( 3, If(lMemory,M->C1_DATPRF,SC1->C1_DATPRF), Time() ) + '</DeliveryDateTime>'
			cXMLRet += '   		<CostCenterInternalId>'		    + If(!Empty(cCCusto),IntCusExt(/*cEmpresa*/,/*cFilial*/,cCCusto)[2],'')  + '</CostCenterInternalId>'
			cXMLRet += '   		<AccountantAcountInternalId>'	+ '' 				+ '</AccountantAcountInternalId>'
			cXMLRet += '   		<MainOrderCode>'				+ SubStr(If(lMemory,M->C1_OP,SC1->C1_OP),1,TAMSX3("TJ_ORDEM")[1]) + '</MainOrderCode>'
			cXMLRet += '   		<MainOrderInternalId>' 		    + cOSId + '</MainOrderInternalId>'
			cXMLRet += '   		<ProjectInternalId>'			+ ''				+ '</ProjectInternalId>'
			cXMLRet += '   		<TaskInternalId>'				+ ''				+ '</TaskInternalId>'
            cXMLRet += '   		<Observation>'	   			    + cObserv           + '</Observation>'
			cXMLRet += '   		<ListOfApportionRequestItem>'
			cXMLRet += '   		</ListOfApportionRequestItem>'
			cXMLRet += '	</RequestItem>'
			cXMLRet += '</ListOfRequestItem>'

			cXMLRet += '<ListOfApportionRequest>'
			cXMLRet += '</ListOfApportionRequest>'

			cXMLRet += '</BusinessContent>'

			lRet := .T.

		ElseIf cTable == "SCP"

            cSTJOrdem  := SubStr(IIf(lMemory,M->CP_OP,SCP->CP_OP),1,TAMSX3("TJ_ORDEM")[1])
            cCodBemSTJ := NGSEEK("STJ", cSTJOrdem, 1, "TJ_CODBEM")

			If lMemory
				cInternalId := cEmpAnt+'|'+ M->CP_FILIAL + '|' + M->CP_NUM +'|'+'SA'
			    cObserv     := AllTrim(M->CP_OBS)

            Else
				cInternalId := cEmpAnt+'|'+ SCP->CP_FILIAL + '|' + SCP->CP_NUM +'|'+'SA'
                cObserv     := AllTrim(SCP->CP_OBS)
			EndIf

			cSolInterId	:= RetUserID(lMemory) // Retorna UserRequesterInternalId

			cOSId := cEmpAnt+'|'+NGTROCAFILI("STJ",If(lMemory,M->CP_FILIAL,SCP->CP_FILIAL)) + "|"  + SubStr(If(lMemory,M->CP_OP,SCP->CP_OP),1,TAMSX3("TJ_ORDEM")[1]) +'|'+'OS'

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
			cXMLRet += '	<PaymentConditionInternalId>'   + '' 						+ '</PaymentConditionInternalId>'
			cXMLRet += '	<ProjectInternalId>' 			+ '' 						+ '</ProjectInternalId>'
			cXMLRet += '	<MainOrderCode>'     			+ SubStr(If(lMemory,M->CP_OP,SCP->CP_OP),1,TAMSX3("TJ_ORDEM")[1]) + '</MainOrderCode>'
			cXMLRet += '	<MainOrderInternalId>' 			+ cOSId                     + '</MainOrderInternalId>'
			cXMLRet += '    <EquipmentCode>'                + AllTrim(cCodBemSTJ)       + '</EquipmentCode>'
            cXMLRet += '	<Observation>'	   				+ cObserv                   + '</Observation>'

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

			lRet := .T.

		EndIf

	EndIf

	//ajusta o XML pois com o caracter < o parser espera uma tag XML
	cXmlRet := StrTran(cXmlRet,'< --',':::')

	//Ponto de entrada para alteração do XML
	If ExistBlock("NGMUPE01")
   		cXMLRet := ExecBlock("NGMUPE01",.F.,.F.,{cXmlRet, lRet, "NGMUReques", 1, nTypeTrans, cTypeMessage})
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
	Local aArea       := GetArea()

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