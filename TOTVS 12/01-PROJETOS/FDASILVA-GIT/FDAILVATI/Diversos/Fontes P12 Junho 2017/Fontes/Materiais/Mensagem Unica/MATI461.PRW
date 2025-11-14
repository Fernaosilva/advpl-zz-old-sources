#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWADAPTEREAI.CH"
#INCLUDE "MATI461.CH" 

//-------------------------------------------------------------------
/*{Protheus.doc} MATI461
Programa de interpretacao da mensagem unica

@since 09/11/2012
@version P11.5
@param	cXML - Variavel com conteudo xml para envio/recebimento.
@param	nTypeTrans - Tipo de transacao. (Envio/Recebimento)
@param	cTypeMessage - Tipo de mensagem. (Business Type, WhoIs, etc)
@return	aRet - Array contendo o resultado da execucao e a mensagem Xml de retorno
	aRet[1] - (boolean) Indica o resultado da execução da função
	aRet[2] - (caracter) Mensagem Xml para envio
*/
//-------------------------------------------------------------------
Function MATI461( cXML, nTypeTrans, cTypeMessage )

Local lRet      	:= .T.
Local cXMLRet		:= ""
Local cEvent		:= "upsert"
Local aAreaSF2	:= SF2->(GetArea())
Local aAreaSD2	:= SD2->(GetArea())
Local nCount		:= 0

Local oXmlProc  	:= Nil
Local cXmlErr   	:= " "
Local cXmlWarn  	:= " "                       

Local cError		:= ""
Local cMarca		:= " "
Local cUndVer		:= RTrim(PmsMsgUVer('UNITOFMEASURE'	,'QIEA030')) //Versão da Unidade de Medida
Local cConVer		:= RTrim(PmsMsgUVer('PAYMENTCONDITION'	,'MATA360')) //Versão da Condição de Pagamento
Local cPrdVer		:= RTrim(PmsMsgUVer('ITEM','MATA010')) //Versão do Produto
Local cLocVer	:= RTrim(PmsMsgUVer('WAREHOUSE','AGRA045')) //Versão do Local de Estoque 

If nTypeTrans == TRANS_RECEIVE  

	If cTypeMessage == EAI_MESSAGE_BUSINESS

		lRet    := .F.
		cXmlRet := STR0004 //"Está operação não é suportada por está integração" 
	
	ElseIf cTypeMessage == EAI_MESSAGE_RESPONSE
	
		oXmlProc := XmlParser( cXML, '_', @cXmlErr, @cXmlWarn )
		
		If oXmlProc <> Nil .And. Empty(cError) .And. Empty(cXmlWarn)
			cMarca   := oXmlProc:_TotvsMessage:_MessageInformation:_Product:_Name:Text
			oXmlProc := oXmlProc:_TotvsMessage
			                                                   
			// ------------------------------------------------------------
			//  Identifica se o processamento pelo parceiro ocorreu com
			// sucesso.
			If XmlChildEx( oXmlProc:_ResponseMessage:_ProcessingInformation, '_STATUS' ) <> Nil .And. ;
				Upper(oXmlProc:_ResponseMessage:_ProcessingInformation:_Status:Text)=='OK'

				If XmlChildEx( oXmlProc:_ResponseMessage:_ReturnContent, '_LISTOFINTERNALID' ) <> Nil .And. ;
					XmlChildEx( oXmlProc:_ResponseMessage:_ReturnContent:_ListOfInternalId, '_INVOICEINTERNALID') <> Nil
	
					If XmlChildEx( oXmlProc:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InvoiceInternalId, '_ORIGIN') <> Nil .And. ;
						XmlChildEx( oXmlProc:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InvoiceInternalId, '_DESTINATION') <> Nil .And. ; 
						CFGA070Mnt( cMarca, 'SF2', 'F2_DOC', ;
								oXmlProc:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InvoiceInternalId:_Destination:Text, ;
								oXmlProc:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InvoiceInternalId:_Origin:Text ) 
					Else
						lRet    := .F.
						cXmlRet := STR0001 //"De-Para não pode ser gravado a integração poderá ter falhas" 
					EndIf
				EndIf
			Else
				lRet    := .F.
				cXmlRet := STR0002 //"Processamento pela outra aplicação não teve sucesso"
				
				//------------------------------------------------------------------
				//  Transforma estrutura das mensagens de erro em array
				// para concatenar com a mensagem de retorno
				If XmlChildEx( oXmlProc:_ResponseMessage:_ProcessingInformation, '_LISTOFMESSAGES' ) <> Nil .And. ;
					ValType(oXmlProc:_ResponseMessage:_ProcessingInformation:_ListOfMessages)<>'A'
					
					XmlNode2Arr(oXmlProc:_ResponseMessage:_ProcessingInformation:_ListOfMessages, "_ListOfMessages")
				EndIf
			
				For nCount := 1 To Len( oXmlProc:_ResponseMessage:_ProcessingInformation:_ListOfMessages )
					
					If XmlChildEx( oXmlProc:_ResponseMessage:_ProcessingInformation:_ListOfMessages[nCount], '_MESSAGE' ) <> Nil
						cXmlRet += ' | ' + oXmlProc:_ResponseMessage:_ProcessingInformation:_ListOfMessages[nCount]:_Message:Text
					EndIf

				Next nCount
				If InTransaction()
					DisarmTransaction()
				EndIf
			EndIf
	
		Else 
			lRet    := .F.
			cXmlRet := STR0003 + cXmlErr + ' | ' + cXmlWarn //"Xml mal formatado. "
		EndIf

	ElseIf   cTypeMessage == EAI_MESSAGE_WHOIS
		cXMLRet := '3.001'   
 	Endif
ElseIf nTypeTrans == TRANS_SEND      

	If !Inclui .AND. !Altera
		cEvent	:=	"Delete"
	EndIf
	
	cXMLRet := '<BusinessEvent>'
	cXMLRet +=     '<Entity>INVOICE</Entity>'
	cXMLRet +=     '<Event>' + cEvent + '</Event>'
	cXMLRet +=     '<Identification>'
	cXMLRet +=         '<key name="InternalId">'  + SF2->(F2_FILIAL+F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA)	+ '</key>'
	cXMLRet +=         '<key name="InvoiceNumber">' + SF2->F2_DOC		+ '</key>'
	cXMLRet +=         '<key name="InvoiceSerie">' 	+ SF2->F2_SERIE		+ '</key>'
	cXMLRet +=         '<key name="CustomerCode">'  + SF2->F2_CLIENTE	+ '</key>'
	cXMLRet +=         '<key name="ShopCode">' 		+ SF2->F2_LOJA		+ '</key>'
	cXMLRet +=     '</Identification>'
	cXMLRet += '</BusinessEvent>'

	cXMLRet += ' <BusinessContent> '
    cXMLRet += ' 	 <CompanyId>' + cEmpAnt + '</CompanyId> '
    cXMLRet += ' 	 <BranchId>' + cFilAnt + '</BranchId> '                    
   	cXMLRet +=      '<CompanyInternalId>' + cEmpAnt + '|' + RTrim(xFilial("SF2")) + '</CompanyInternalId>'
	cXMLRet +=      '<InternalId>'+cEmpAnt+'|'+SF2->F2_FILIAL+'|'+SF2->F2_DOC+'|'+SF2->F2_SERIE+'|'+SF2->F2_CLIENTE+'|'+SF2->F2_LOJA+'</InternalId>'  
	cXMLRet += '     <InvoiceNumber>' + SF2->F2_DOC + '</InvoiceNumber> '
	cXMLRet += '     <InvoiceSerie>' + SF2->F2_SERIE + '</InvoiceSerie> '
	cXMLRet += '     <InvoiceSituation>1</InvoiceSituation> '
	cXMLRet += '     <IssueDate>' + DTOS(SF2->F2_EMISSAO) + '</IssueDate> '
	cXMLRet += '     <InvoiceAmount>' + cValtoChar(SF2->F2_VALBRUT) + '</InvoiceAmount> '
	cXMLRet += '     <ValueofGoods>' + cValtoChar(SF2->F2_VALMERC) + '</ValueofGoods> '
	cXMLRet += '     <FreightAmount>' + cValtoChar(SF2->F2_FRETE) + '</FreightAmount> '
	cXMLRet += '     <InsuranceAmount>' + cValtoChar(SF2->F2_SEGURO) + '</InsuranceAmount> '
	cXMLRet += '     <DiscountAmount>' + cValtoChar(SF2->F2_DESCONT) + '</DiscountAmount> '
	cXMLRet += '     <CurrencyRate>' + '</CurrencyRate> '
	cXMLRet += '     <PaymentConditionCode>' + IntConExt(/*Empresa*/,/*Filial*/, SF2->F2_COND, cConVer)[2] + '</PaymentConditionCode> '
	cXMLRet += '     <CustomerCode>' + SF2->F2_CLIENTE + '</CustomerCode> '
	cXMLRet += '     <StoreCode>' + SF2->F2_LOJA + '</StoreCode> '
	cXMLRet += '     <ListOfItens> '
	SD2->(DbSetOrder(3))
	If SD2->(DbSeek(xFilial("SF2")+SF2->(F2_DOC+F2_SERIE+F2_CLIENTE_F2_LOJA))	)
		While (SD2->(D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA) == SF2->(F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA)) .AND. SD2->(!EOF())
			cXMLRet += '         <Item> '    
			cXMLRet += '             <InvoiceSequence>' + SD2->D2_NUMSEQ + '</InvoiceSequence> '
			cXMLRet += '             <OrderNumber>' + xFilial('SC6')+SD2->D2_PEDIDO + '</OrderNumber> '
			cXMLRet += '             <OrdemItem>' + SD2->D2_ITEMPV + '</OrdemItem> '
			cXmlRet += '			    <ItemCode>'+ IntProExt(cEmpAnt,xFilial("SB1"),SD2->D2_COD,cPrdVer)[2] +'</ItemCode>'
			cXMLRet += '             <Quantity>' + cValtoChar(SD2->D2_QUANT) + '</Quantity> '
			cXmlRet += '			    <UnitofMeasureCode>'+ IntUndExt(cEmpAnt,xFilial('SAH'),SD2->D2_UM,cUndVer)[2] +'</UnitofMeasureCode>'
			cXMLRet += '             <UnityPrice>' + cValtoChar(SD2->D2_PRCVEN) + '</UnityPrice> '
			cXMLRet += '             <GrossValue>' + cValtoChar(SD2->D2_TOTAL) + '</GrossValue> '
			cXMLRet += '             <FreightValue>' + cValtoChar(SD2->D2_VALFRE) + '</FreightValue> '
			cXMLRet += '             <InsuranceValue>' + cValtoChar(SD2->D2_SEGURO) + '</InsuranceValue> '
			cXMLRet += '             <DiscountValue>' + cValtoChar(SD2->D2_DESCON) + '</DiscountValue> '
			cXMLRet += '             <NetValue>' + cValToChar(SD2->D2_PESO) + '</NetValue> '
			cXMLRet += '             <WarehouseId>' + IntLocExt(cEmpAnt,xFilial('NNR'),SD2->D2_LOCAL,cLocVer)[2]+ '</WarehouseId> '
			cXMLRet += '             <LotNumber>' + SD2->D2_LOTECTL + '</LotNumber> '
			cXMLRet += '             <SubLotNumber>' + SD2->D2_NUMLOTE + '</SubLotNumber> '
			cXMLRet += '             <ExpirationDate>' + DTOS(SD2->D2_DTVALID) + '</ExpirationDate> '
			cXMLRet += '         </Item> '
			SD2->(dbSkip())
		End
	Endif    
	
	cXMLRet += '     </ListOfItens> '
	cXMLRet += ' </BusinessContent> '
EndIf

SD2->(DbSetOrder(1))
RestArea(aAreaSF2)
RestArea(aAreaSD2)            

Return { lRet, cXMLRet }                                                                           
