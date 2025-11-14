#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWADAPTEREAI.CH"
#INCLUDE "MATI461.CH" 
#INCLUDE "TBICONN.CH"  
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
Local aAreaSF2		:= SF2->(GetArea())	
Local aAreaSD2		:= SD2->(GetArea())
Local nCount		:= 0

Local oXmlProc  	:= Nil
Local cXmlErr   	:= " "
Local cXmlWarn  	:= " "                       

Local cError		:= ""
Local cMarca		:= " "
Local cUndVer		:= RTrim(PmsMsgUVer('UNITOFMEASURE'	,'QIEA030')) //Versão da Unidade de Medida
Local cConVer		:= RTrim(PmsMsgUVer('PAYMENTCONDITION'	,'MATA360')) //Versão da Condição de Pagamento
Local cPrdVer		:= RTrim(PmsMsgUVer('ITEM','MATA010')) //Versão do Produto
Local cLocVer		:= RTrim(PmsMsgUVer('WAREHOUSE','AGRA045')) //Versão do Local de Estoque
Local cChave		:= "" //Chave para pesquisa da CD2 
Local vProd			:= 0 //Valor Total do Produto
Local nDesconto		:= 0 //Desconto aplicado 
Local cNatOper		:= ""//Natureza de Operacao
Local cDescProd		:= ""//Descricao do Produto
Local cPdVVer       := RTrim(PmsMsgUVer('ORDER','MATA410')) //Versão do Pedido de Venda 
Local aRetSale		:= {}
Local cRetSaleId	:= ""
Local cPurpose		:= "1" //Proposito da Nota Fiscal -  Código da finalidade da nota fiscal de entrada 
							// 1 - normal,
 							// 2 - Complemento
 							// 3 - Ajuste
 							// 4 - Devolução 
 							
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
		cXMLRet := '3.009'   
 	Endif
ElseIf nTypeTrans == TRANS_SEND      

	If  !IsInCallStack("MATI461EAI") .And. !IsInCallStack("MATA310") //protege, Transferência de Filiais não inicializa Inclui/Altera (é sempre inclusão)
		If !Inclui .AND. !Altera
			cEvent	:=	"Delete"
		EndIf
	Endif
	
	If SF2->F2_TIPO == "D" //DEVOLUCAO
		cPurpose := "4"
	ElseIf SF2->F2_TIPO $ ("C|P|I|B") //COMPLEMENTO
		cPurpose := "2"
	// 3 - Ajuste
	Endif
	
	cXMLRet := '<BusinessEvent>'
	cXMLRet +=     '<Entity>INVOICE</Entity>'
	cXMLRet +=     '<Event>' + cEvent + '</Event>'
	cXMLRet +=     '<Identification>'
	cXMLRet +=         '<key name="InternalId">'  	+ SF2->(F2_FILIAL+F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA)	+ '</key>'
	cXMLRet +=         '<key name="InvoiceNumber">'	+ SF2->F2_DOC		+ '</key>'
	cXMLRet +=         '<key name="InvoiceSerie">' 	+ SF2->F2_SERIE		+ '</key>'
	cXMLRet +=         '<key name="CustomerCode">'  	+ SF2->F2_CLIENTE	+ '</key>'
	cXMLRet +=         '<key name="ShopCode">' 		+ SF2->F2_LOJA		+ '</key>'
	cXMLRet +=     '</Identification>'
	cXMLRet += '</BusinessEvent>'

	cXMLRet += ' <BusinessContent> '
    cXMLRet += ' 	 <CompanyId>' 				+ cEmpAnt + '</CompanyId> '
    cXMLRet += ' 	 <BranchId>' 					+ cFilAnt + '</BranchId> '                    
   	cXMLRet +=      '<CompanyInternalId>' 		+ cEmpAnt + '|' + RTrim(xFilial("SF2")) + '</CompanyInternalId>'
	cXMLRet +=      '<InternalId>'				+ cEmpAnt +'|'+SF2->F2_FILIAL+'|'+SF2->F2_DOC+'|'+SF2->F2_SERIE+'|'+SF2->F2_CLIENTE+'|'+SF2->F2_LOJA+'</InternalId>'  
	cXMLRet += '     <InvoiceNumber>' 			+ SF2->F2_DOC + '</InvoiceNumber> '
	cXMLRet += '     <InvoiceSerie>' 			+ SF2->F2_SERIE + '</InvoiceSerie> '
	cXMLRet += '     <InvoiceSituation>1</InvoiceSituation> '
	cXMLRet += '     <IssueDate>' 				+ DTOS(SF2->F2_EMISSAO) + '</IssueDate> '
	cXMLRet += '     <InvoiceAmount>' 			+ cValtoChar(SF2->F2_VALBRUT) + '</InvoiceAmount> '
	cXMLRet += '     <ValueofGoods>' 			+ cValtoChar(SF2->F2_VALMERC) + '</ValueofGoods> '
	cXMLRet += '     <FreightAmount>' 			+ cValtoChar(SF2->F2_FRETE) + '</FreightAmount> '
	cXMLRet += '     <InsuranceAmount>' 		+ cValtoChar(SF2->F2_SEGURO) + '</InsuranceAmount> '
	cXMLRet += '     <DiscountAmount>' 		+ cValtoChar(SF2->F2_DESCONT) + '</DiscountAmount> '
	cXMLRet += '     <CurrencyRate>' 			+ '</CurrencyRate> '
	cXMLRet += '     <PaymentConditionCode>' 	+ IntConExt(/*Empresa*/,/*Filial*/, SF2->F2_COND, cConVer)[2] + '</PaymentConditionCode> '
	cXMLRet += '     <CustomerCode>' 			+ SF2->F2_CLIENTE + '</CustomerCode> '
	cXMLRet += '     <StoreCode>' 				+ SF2->F2_LOJA + '</StoreCode> '
	cXmlRet += '     <CustomerInternalId>'      + IntCliExt(,, SF2->F2_CLIENTE, SF2->F2_LOJA)[2] + '</CustomerInternalId>'
	cXMLRet += '     <ElectronicAccessKey>'	+ SF2->F2_CHVNFE +'</ElectronicAccessKey>
	cXMLRet += '     <Purpose>'					+ cPurpose +'</Purpose>
	cXMLRet += '     <FinalConsumerIndicator>'+ IIF(SF2->F2_TIPOCLI == "F","1","0") +'</FinalConsumerIndicator >
	cXMLRet += '     <IcmsPayTaxIndicator>'	+ POSICIONE("SA1",1,xFilial("SA1")+SF2->F2_CLIENTE+SF2->F2_LOJA,"A1_CONTRIB") +'</IcmsPayTaxIndicator>
	
	//Lista de Impostos da venda
	cXmlRet += '		<ListOfTaxes>'
	cXmlRet += '			<Tax>'
	cXmlRet += '   			<Taxe>COFINS</Taxe>'
	cXmlRet += '  			<Value>' + CValToChar(SF2->F2_VALIMP5) + '</Value>'
	cXmlRet += '			</Tax>'
	cXmlRet += '			<Tax>'
	cXmlRet += '  			<Taxe>CSLL</Taxe>'
	cXmlRet += '  			<Value>' + CValToChar(SF2->F2_VALCSLL) + '</Value>'
	cXmlRet += '			</Tax>'
	cXmlRet += '			<Tax>'
	cXmlRet += '  			<Taxe>ISS</Taxe>'
	cXmlRet += '  			<Value>' + CValToChar(SF2->F2_VALISS) + '</Value>'
	cXmlRet += '			</Tax>'
	cXmlRet += '			<Tax>'
	cXmlRet += '  			<Taxe>PIS</Taxe>'
	cXmlRet += '  			<Value>' + CValToChar(SF2->F2_VALIMP6) + '</Value>'
	cXmlRet += '			</Tax>'
	cXmlRet += '			<Tax>'
	cXmlRet += '  			<Taxe>IPI</Taxe>'
	cXmlRet += '  			<Value>' + CValToChar(SF2->F2_VALIPI) + '</Value>'
	cXmlRet += '			</Tax>'
	cXmlRet += '			<Tax>'
	cXmlRet += ' 			<Taxe>ICM</Taxe>'
	cXmlRet += '  			<Value>' + CValToChar(SF2->F2_VALICM) + '</Value>'
	cXmlRet += '			</Tax>'
	cXmlRet += '			<Tax>'
	cXmlRet += ' 			<Taxe>ICMS_ST</Taxe>'
	cXmlRet += '  			<Value>' + CValToChar(SF2->F2_ICMSRET) + '</Value>'
	cXmlRet += '			</Tax>'	
	cXmlRet += ' 		</ListOfTaxes>'
	cXMLRet += '     <ListOfItens> '
	SD2->(DbSetOrder(3))
	If SD2->(DbSeek(xFilial("SF2")+SF2->(F2_DOC+F2_SERIE+F2_CLIENTE_F2_LOJA))	)
		While (SD2->(D2_DOC+D2_SERIE+D2_CLIENTE+D2_LOJA) == SF2->(F2_DOC+F2_SERIE+F2_CLIENTE+F2_LOJA)) .AND. SD2->(!EOF())
			
			cChave := CFILANT+"S"+SD2->D2_SERIE+SD2->D2_DOC+SD2->D2_CLIENTE+SD2->D2_LOJA+PADR(SD2->D2_ITEM,TamSX3('CD2_ITEM')[1] )+SD2->D2_COD
		
			
			//Tratamentos retirados no programa de geração de xml para SEFAZ (NFESEFAZ.PRW)
			//INICIO
			If /*lNfCup .Or. */SD2->D2_ORIGLAN == "VD"
				nDesconto := Round(SD2->D2_QUANT* SD2->D2_PRUNIT,2)+ SD2->D2_VALACRS - SD2->D2_TOTAL
			Else 
				nDesconto := SD2->D2_DESCON            	
			 EndIf
			
			cDescProd	:= Posicione("SB1",1,xFilial("SB1")+SD2->D2_COD,"B1_DESC") 
			cNatOper	:= SF3->F3_ISSST
			vProd	 	:= IIF(!SD2->D2_TIPO$"IP",SD2->D2_TOTAL+nDesconto+SD2->D2_DESCZFR,IIF((SD2->D2_TIPO=="I" .And. SF4->F4_AJUSTE == "S" .And. SubStr(SM0->M0_CODMUN,1,2) == "31") .Or.;
								(SD2->D2_TIPO=="I" .And. SF4->F4_AJUSTE == "S" .And. "RESSARCIMENTO" $ Upper(cNatOper) .And. "RESSARCIMENTO" $ Upper(cDescProd)),SD2->D2_TOTAL,0))
			vUnCom		:= vProd/SD2->D2_QUANT
			//FIM
		
		
			cXMLRet += '         <Item> '    
			cXMLRet += '             <InvoiceSequence>' 	+ SD2->D2_NUMSEQ 													+ '</InvoiceSequence> '
			cXMLRet += '             <OrderNumber>' 		+ xFilial('SC6')+SD2->D2_PEDIDO 								+ '</OrderNumber> '
			cXMLRet += '			<OrderInternalId>'      + IntPdVExt(cEmpAnt, xFilial("SC5"), SD2->D2_PEDIDO,/*cItem*/, cPdVVer)[2] + '</OrderInternalId>'
			cXMLRet += '             <OrdemItem>' 			+ SD2->D2_ITEMPV 					 								+ '</OrdemItem> '
			cXmlRet += '			    <ItemCode>'			+ IntProExt(cEmpAnt,xFilial("SB1"),SD2->D2_COD,cPrdVer)[2]	+'</ItemCode>'
			cXMLRet += '             <Quantity>' 			+ cValtoChar(SD2->D2_QUANT) 									+ '</Quantity> '
			cXmlRet += '			    <UnitofMeasureCode>'	+ IntUndExt(cEmpAnt,xFilial('SAH'),SD2->D2_UM,cUndVer)[2] 	+'</UnitofMeasureCode>'
			cXMLRet += '             <UnityPrice>' 		+ cValtoChar(vUnCom,21,8) 										+ '</UnityPrice> '
			cXMLRet += '             <GrossValue>' 		+ cValtoChar(vProd) 												+ '</GrossValue> '
			cXMLRet += '             <FreightValue>' 		+ cValtoChar(SD2->D2_VALFRE) 									+ '</FreightValue> '
			cXMLRet += '             <InsuranceValue>' 	+ cValtoChar(SD2->D2_SEGURO) 									+ '</InsuranceValue> '
			cXMLRet += '             <DiscountValue>' 	+ cValtoChar(SD2->D2_DESCON) 									+ '</DiscountValue> '
			cXMLRet += '             <NetValue>' 			+ cValToChar(SD2->D2_PESO) 										+ '</NetValue> '
			cXMLRet += '             <WarehouseId>' 		+ IntLocExt(cEmpAnt,xFilial('NNR'),SD2->D2_LOCAL,cLocVer)[2]+ '</WarehouseId> '
			cXMLRet += '             <LotNumber>' 			+ SD2->D2_LOTECTL 												+ '</LotNumber> '
			cXMLRet += '             <SubLotNumber>' 		+ SD2->D2_NUMLOTE 												+ '</SubLotNumber> '
			cXMLRet += '             <ExpirationDate>' 	+ DTOS(SD2->D2_DTVALID) 											+ '</ExpirationDate> '
			
			//Venda Varejo que originou Pedido de Venda
			cRetSaleId := ""
			
			SC5->(dbSetOrder(1)) //C5_FILIAL+C5_NUM
			If ExistFunc("A410BRETAIL") .And. SC5->(dbSeek(xFilial("SC5")+SD2->D2_PEDIDO ) ) 
				If !Empty(SC5->C5_ORCRES)
					aRetSale := A410BRETAIL(SC5->C5_ORCRES)
					
					If Len(aRetSale) > 0
						cRetSaleId := IntVendExt(,aRetSale[1],aRetSale[2],aRetSale[3],aRetSale[4])[2]
					EndIf
				EndIf
			EndIf
			
			cXmlRet += '			<RetailSalesInternalId>' + cRetSaleId + '</RetailSalesInternalId>'
			
										//Lista de Impostos do item
			cXmlRet += '				<ListOfTaxes>'
			cXmlRet += '					<Tax>'
			cXmlRet += '  					<Taxe>COFINS</Taxe>'
			cXmlRet += '  					<Value>' 				+ CValToChar(POSICIONE("CD2",1,cChave+PADR("CF2",6),"CD2_VLTRIB"))	+ '</Value>'
			cXmlRet += '  					<CalculationBasis>' 	+ CValToChar(POSICIONE("CD2",1,cChave+PADR("CF2",6),"CD2_BC"))		+ '</CalculationBasis>'
			cXmlRet += '						<Percentage>'			+ CValToChar(POSICIONE("CD2",1,cChave+PADR("CF2",6),"CD2_ALIQ")) 	+ '</Percentage>'
			cXmlRet += '						<CodeTaxSituation>'	+ CValToChar(POSICIONE("CD2",1,cChave+PADR("CF2",6),"CD2_CST"))	+ '</CodeTaxSituation>'
			cXmlRet += '					</Tax>'
			cXmlRet += '					<Tax>'
			cXmlRet += '  					<Taxe>CSLL</Taxe>'
			cXmlRet += '  					<Value>' 				+ CValToChar(POSICIONE("CD2",1,cChave+PADR("CSL",6),"CD2_VLTRIB"))	+ '</Value>'
			cXmlRet += '  					<CalculationBasis>' 	+ CValToChar(POSICIONE("CD2",1,cChave+PADR("CSL",6),"CD2_BC")) 	+ '</CalculationBasis>'
			cXmlRet += '						<Percentage>'			+ CValToChar(POSICIONE("CD2",1,cChave+PADR("CSL",6),"CD2_ALIQ"))	+ '</Percentage>'
			cXmlRet += '						<CodeTaxSituation>'	+ CValToChar(POSICIONE("CD2",1,cChave+PADR("CSL",6),"CD2_CST"))	+ '</CodeTaxSituation>'			
			cXmlRet += '					</Tax>'
			cXmlRet += '					<Tax>'
			cXmlRet += '  					<Taxe>ISS</Taxe>'
			cXmlRet += '  					<Value>' 				+ CValToChar(POSICIONE("CD2",1,cChave+PADR("ISS",6),"CD2_VLTRIB"))	+ '</Value>'
			cXmlRet += '  					<CalculationBasis>' 	+ CValToChar(POSICIONE("CD2",1,cChave+PADR("ISS",6),"CD2_BC")) 	+ '</CalculationBasis>'
			cXmlRet += '						<Percentage>'			+ CValToChar(POSICIONE("CD2",1,cChave+PADR("ISS",6),"CD2_ALIQ"))	+ '</Percentage>'
			cXmlRet += '						<CodeTaxSituation>'	+ CValToChar(POSICIONE("CD2",1,cChave+PADR("ISS",6),"CD2_CST"))	+ '</CodeTaxSituation>'
			cXmlRet += '					</Tax>'
			cXmlRet += '					<Tax>'
			cXmlRet += '  					<Taxe>PIS</Taxe>'
			cXmlRet += '  					<Value>' 				+ CValToChar(POSICIONE("CD2",1,cChave+PADR("PS2",6),"CD2_VLTRIB"))	+ '</Value>'
			cXmlRet += '  					<CalculationBasis>' 	+ CValToChar(POSICIONE("CD2",1,cChave+PADR("PS2",6),"CD2_BC"))		+ '</CalculationBasis>'
			cXmlRet += '						<Percentage>'			+ CValToChar(POSICIONE("CD2",1,cChave+PADR("PS2",6),"CD2_ALIQ"))	+ '</Percentage>'
			cXmlRet += '						<CodeTaxSituation>'	+ CValToChar(POSICIONE("CD2",1,cChave+PADR("PS2",6),"CD2_CST"))	+ '</CodeTaxSituation>'
			cXmlRet += '					</Tax>'
			cXmlRet += '					<Tax>'
			cXmlRet += '  					<Taxe>IPI</Taxe>'
			cXmlRet += '  					<Value>' 				+ CValToChar(POSICIONE("CD2",1,cChave+PADR("IPI",6),"CD2_VLTRIB"))	+ '</Value>'
			cXmlRet += '  					<CalculationBasis>' 	+ CValToChar(POSICIONE("CD2",1,cChave+PADR("IPI",6),"CD2_BC")) 	+ '</CalculationBasis>'
			cXmlRet += '						<Percentage>'			+ CValToChar(POSICIONE("CD2",1,cChave+PADR("IPI",6),"CD2_ALIQ")) 	+ '</Percentage>'
			cXmlRet += '						<CodeTaxSituation>'	+ CValToChar(POSICIONE("CD2",1,cChave+PADR("IPI",6),"CD2_CST"))	+ '</CodeTaxSituation>'
			cXmlRet += '					</Tax>'			
			cXmlRet += '					<Tax>'
			cXmlRet += '  					<Taxe>ICM</Taxe>'
			cXmlRet += '  					<Value>' 				+ CValToChar(POSICIONE("CD2",1,cChave+PADR("ICM",6),"CD2_VLTRIB"))	+ '</Value>'
			cXmlRet += '  					<CalculationBasis>' 	+ CValToChar(POSICIONE("CD2",1,cChave+PADR("ICM",6),"CD2_BC")) 	+ '</CalculationBasis>'
			cXmlRet += '						<Percentage>'			+ CValToChar(POSICIONE("CD2",1,cChave+PADR("ICM",6),"CD2_ALIQ")) 	+ '</Percentage>'
			cXmlRet += '						<CodeTaxSituation>'	+ CValToChar(POSICIONE("CD2",1,cChave+PADR("ICM",6),"CD2_ORIGEM")+POSICIONE("CD2",1,cChave+PADR("ICM",6),"CD2_CST"))+ '</CodeTaxSituation>'
			cXmlRet += '					</Tax>'
			cXmlRet += '					<Tax>'
			cXmlRet += '  					<Taxe>ICMS_ST</Taxe>'
			cXmlRet += '  					<Value>' 				+ CValToChar(POSICIONE("CD2",1,cChave+PADR("SOL",6),"CD2_VLTRIB"))	+ '</Value>'
			cXmlRet += '  					<CalculationBasis>' 	+ CValToChar(POSICIONE("CD2",1,cChave+PADR("SOL",6),"CD2_BC")) 	+ '</CalculationBasis>'
			cXmlRet += '						<Percentage>'			+ CValToChar(POSICIONE("CD2",1,cChave+PADR("SOL",6),"CD2_ALIQ")) 	+ '</Percentage>'
			cXmlRet += '						<CodeTaxSituation>'	+ CValToChar(POSICIONE("CD2",1,cChave+PADR("SOL",6),"CD2_CST"))	+ '</CodeTaxSituation>'
			cXmlRet += '					</Tax>'			
			cXmlRet += '			</ListOfTaxes>'
			cXMLRet += '         </Item> '
			SD2->(dbSkip())
			cChave := ""
		End
	Endif    
	cXMLRet += '     </ListOfItens> '
	cXMLRet += ' </BusinessContent> '
EndIf

SD2->(DbSetOrder(1))
RestArea(aAreaSF2)
RestArea(aAreaSD2)            

Return { lRet, cXMLRet,"INVOICE" }                                                                    

//-------------------------------------------------------------------
/*{Protheus.doc} MATI461EAI
Funcao para chamada do MATI461 devido a alteracao do xsd Invoice 3.009
que envia a chave da NFe. A chamada desta funcao esta no autoNfeBusiness
na funcion monitorUpd.
@since 18//08/2017
@version P12.1.17
@param	cEmpant	- Empresa corrente.
@param	cFilAnt 	- Filial corrente.
@param	sf2doc 	- Número da Nota Fiscal Autorizada pela Sefaz
@param sf2serie 	- Serie da Nota Fiscal Autorizada pela Sefaz

*/
//-------------------------------------------------------------------

Function MATI461EAI (cEmpant,cFilAnt,sf2doc,sf2serie)

Local aAreaSD2		:= {}	

	//Inicia Ambiente
	RPCSetType(3)
	PREPARE ENVIRONMENT EMPRESA cEmpant  FILIAL cFilAnt Modulo "FAT"

	DbSelectArea("SF2")
	SF2->(DbSetOrder(1))
	
	If SF2->(DbSeek(xFilial("SF2")+sf2doc+sf2serie ) )
		DbSelectArea("SD2")
		SD2->(DbSetOrder(3)) //D2_FILIAL, D2_DOC, D2_SERIE
		If SD2->(DbSeek(xFilial("SD2")+sf2doc+sf2serie ) )
			aAreaSD2 := SD2->(GetArea())
			FwIntegDef("MATA461",,,, "MATA461")
			RestArea(aAreaSD2)
			
			DbSelectArea("SC5")
			SC5->(DbSetOrder(1)) //C5_FILIAL+C5_NUM
			If SC5->(DbSeek(xFilial("SC5")+SD2->D2_PEDIDO ) )
				
				If FWHasEAI("MATA410B",.T.,,.T.)//Envio rastreabilidade de pedidos 
					FwIntegDef("MATA410B")
				EndIf
			EndIf	
		EndIf
	EndIf
	
Return
