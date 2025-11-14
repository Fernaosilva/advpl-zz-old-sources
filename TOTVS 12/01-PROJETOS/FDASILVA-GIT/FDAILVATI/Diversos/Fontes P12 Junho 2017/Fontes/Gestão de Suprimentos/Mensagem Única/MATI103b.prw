#Include "Protheus.ch" 
#Include "fwAdapterEAI.ch"
#Include "MATI103b.ch"

//-------------------------------------------------------------------
/*/{Protheus.doc} MATI103b
Funcao de integracao com o adapter EAI para envio e recebimento da
nota fiscal de entrada (SF1/SD1/SDE/AFN) utilizando o conceito de
mensagem unica (Invoice).

@param   cXML          Variavel com conteudo xml para envio/recebimento.
@param   nTypeTrans    Tipo de transacao. (Envio/Recebimento)
@param   cTypeMessage  Tipo de mensagem. (Business Type, WhoIs, etc)

@author  Mateus Gustavo de Freitas e Silva
@version P11
@since   23/02/2013
@return  aRet - Array contendo o resultado da execucao e a mensagem Xml de retorno.
         aRet[1] - (boolean) Indica o resultado da execução da função
         aRet[2] - (caracter) Mensagem Xml para envio

@obs     O método irá retornar um objeto do tipo TOTVSBusinessEvent caso
         o tipo da mensagem seja EAI_BUSINESS_EVENT ou um tipo
         TOTVSBusinessRequest caso a mensagem seja do tipo TOTVSBusinessRequest.
         O tipo da classe pode ser definido com a função EAI_BUSINESS_REQUEST.
/*/
//-------------------------------------------------------------------
Function MATI103b(cXML, nTypeTrans, cTypeMessage)
   Local cXmlRet   := ""
   Local lRet      := .T.
   Local cEntity   := "Invoice"
   Local cEvent    := "upsert"
   Local cAlias    := "SF1"
   Local cField    := "F1_DOC"
   Local nI        := 0
   Local cError    := ""
   Local cWarning  := ""
   Local cValInt   := ""
   Local cValExt   := ""
   Local cProduct  := ""
   Local aRestSD1  := {}
   Local aRestAFN  := {}
   Local aRestSDE  := {}
   Local aRestCTO  := {}
   Local aRateio   := {}
   Local nCont     := 0
   Local aDePara   := {}
   Local cRegSf1   := ""
   Local cIntSd1   := ""
   Local cMoedaDoc := ""
   Local cMoedaInt := ""

   Private oXML    := Nil

   AdpLogEAI(1, "MATI103b", nTypeTrans, cTypeMessage, cXML)

   //Mensagem de Entrada
   If nTypeTrans == TRANS_RECEIVE
      If cTypeMessage == EAI_MESSAGE_BUSINESS
         lRet := .F.
         cXmlRet := "Recebimento não implementado!"
      ElseIf cTypeMessage == EAI_MESSAGE_RESPONSE
         // Faz o parser do XML de retorno em um objeto
         oXML := xmlParser(cXML, "_", @cError, @cWarning)

         If Empty(oXML) .And. "UTF-8" $ Upper(cXML)
            oXML := xmlParser(EncodeUTF8(cXML), "_", @cError, @cWarning)
         EndIf

         // Se não houve erros na resposta
         If Upper(oXML:_TOTVSMessage:_ResponseMessage:_ProcessingInformation:_Status:Text) == "OK"
            // Verifica se a marca foi informada
            If Type("oXML:_TOTVSMessage:_MessageInformation:_Product:_name:Text") != "U" .And. !Empty(oXml:_TOTVSMessage:_MessageInformation:_Product:_name:Text)
               cProduct := oXml:_TOTVSMessage:_MessageInformation:_Product:_name:Text
            Else
               lRet    := .F.
               cXmlRet := STR0002 //"Erro no retorno. O Product é obrigatório!"
               AdpLogEAI(5, "MATI103b", cXMLRet, lRet)
               Return {lRet, cXmlRet}
            EndIf

            // Obtém a mensagem da resposta
            If Type("oXML:_TOTVSMessage:_ResponseMessage:_ReceivedMessage:_MessageContent:Text") != "U" .And. !Empty(oXml:_TOTVSMessage:_ResponseMessage:_ReceivedMessage:_MessageContent:Text)
               cXML := oXml:_TOTVSMessage:_ResponseMessage:_ReceivedMessage:_MessageContent:Text
            Else
               lRet    := .F.
               cXmlRet := STR0003 //"Conteúdo do MessageContent vazio!"
               AdpLogEAI(5, "MATI103b", cXMLRet, lRet)
               Return {lRet, cXmlRet}
            EndIf

            // Se não houve erros no parse
            If oXML <> Nil .And. Empty(cError) .And. Empty(cWarning)
               // Prepara array com Interna Id´s dos Itens Atualizar a tabela XXF
               //Se não for array
               
               If Type("oXML:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId") != "U"
               
	               If Type("oXML:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId") != "A"
	                  //Transforma em array 
	                  XmlNode2Arr(oXML:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId, "_InternalId")
	               EndIf
	
	               For nI := 1 To Len(oXML:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId)
	                  //Verifica se o InternalId foi informado
	                  If Type("oXML:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId[" + Str(nI) + "]:_Origin:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId[nI]:_Origin:Text)
	                     //Não armazena Capa e Rateio
	                     If Upper(oXML:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId[nI]:_Name:Text) == 'INVOICEITEM'
	                        //[1] Internal ID
	                        //[2] Codigo Externo
	                        aAdd(aDePara, Array(4))
	                        nCont++
	                        aDePara[nCont][1] := oXML:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId[nI]:_Origin:Text
	                        aDePara[nCont][3] := "SD1"
	                        aDePara[nCont][4] := "D1_ITEM"
	                     ElseIf Upper(oXML:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId[nI]:_Name:Text) == 'APPORTIONINVOICEITEM'
	                        //[1] Internal ID
	                        //[2] Codigo Externo
	                        aAdd(aDePara, Array(4))
	                        nCont++
	                        aDePara[nCont][1] := oXML:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId[nI]:_Origin:Text
	                        aDePara[nCont][3] := "SDE"
	                        aDePara[nCont][4] := "DE_CC"
	                     ElseIf Upper(oXML:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId[nI]:_Name:Text) == 'INVOICE'
	                        cValInt := oXML:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId[nI]:_Origin:Text
	                     EndIf
	                  Else
	                     lRet    := .F.
	                     cXmlRet := STR0004 //"Erro no retorno. O OriginalInternalId do Item é obrigatório!"
	                     AdpLogEAI(5, "MATI103b", cXMLRet, lRet)
	                     Return {lRet, cXmlRet}
	                  EndIf
	
	                  //Verifica se o código externo foi informado
	                  If Type("oXML:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId[" + Str(nI) + "]:_Destination:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId[nI]:_Destination:Text)
	                     //Não armazena Capa e Rateio
	                     If Upper(oXML:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId[nI]:_Name:Text) == 'INVOICEITEM'
	                        aDePara[nCont][2] := oXML:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId[nI]:_Destination:Text
	
	                        AdpLogEAI(3, "cValInt: ", cValInt)
	                        AdpLogEAI(3, "cValExt: ", cValExt)
	                     ElseIf Upper(oXML:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId[nI]:_Name:Text) == 'APPORTIONINVOICEITEM'
	                        aDePara[nCont][2] := oXML:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId[nI]:_Destination:Text
	                        
	                     ElseIf Upper(oXML:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId[nI]:_Name:Text) == 'INVOICE'
	                        cValExt := oXML:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId[nI]:_Destination:Text
	
	                        AdpLogEAI(3, "cValInt: ", cValInt)
	                        AdpLogEAI(3, "cValExt: ", cValExt)
	                     EndIf
	                  Else
	                     lRet    := .F.
	                     cXmlRet := STR0005 //"Erro no retorno. O DestinationInternalId é obrigatório!"
	                     AdpLogEAI(5, "MATI103b", cXMLRet, lRet)
	                     Return {lRet, cXmlRet}
	                  EndIf
	               Next nI
	
	               // Faz o parse do XML da mensagem original enviada em um objeto
	               oXML := XmlParser(cXML, "_", @cError, @cWarning)
	
	               If Empty(oXML) .And. "UTF-8" $ Upper(cXML)
	                  oXML := xmlParser(EncodeUTF8(cXML), "_", @cError, @cWarning)
	               EndIf
	
	               If Upper(oXML:_TOTVSMessage:_BusinessMessage:_BusinessEvent:_Event:Text) == "UPSERT"
	                  // Insere / Atualiza o registro na tabela XXF (de/para) - Capa
	                  If !Empty(cValExt) .And. !Empty(cValInt)
	                  	CFGA070Mnt(cProduct, cAlias, cField, cValExt, cValInt)
	                  Endif 
	
	                  If !Empty(aDePara)
	                     For nI := 1 To Len(aDePara)
	                        cAlias  := aDePara[nI][3]
	                        cField  := aDePara[nI][4]
	                        cValInt := aDePara[nI][1]
	                        cValExt := aDePara[nI][2]
	                        //Atualiza o registro na tabela XXF (de/para) - Itens
	                        CFGA070Mnt(cProduct, cAlias, cField, cValExt, cValInt)
	                     Next nI
	                  EndIf
	               ElseIf Upper(oXML:_TOTVSMessage:_BusinessMessage:_BusinessEvent:_Event:Text) == "DELETE"
	                  // Exclui o registro na tabela XXF (de/para) - Capa
	                  If !Empty(cValExt) .And. !Empty(cValInt)
	                  	CFGA070Mnt(cProduct, cAlias, cField, cValExt, cValInt, .T.)
	                  Endif
	
	                  If !Empty(aDePara)
	                     For nI := 1 To Len(aDePara)
	                        cAlias  := aDePara[nI][3]
	                        cField  := aDePara[nI][4]
	                        cValInt := aDePara[nI][1]
	                        cValExt := aDePara[nI][2]
	                        // Exclui o registro na tabela XXF (de/para) - Itens
	                        CFGA070Mnt(cProduct, cAlias, cField, cValExt, cValInt, .T.)
	                     Next nI
	                  EndIf
	               Else
	                  lRet := .F.
	                  cXmlRet := STR0006 //"Evento do retorno inválido!"
	               EndIf
	           Else
                  lRet := .F.
                  cXmlRet := STR0006 //"Evento do retorno inválido!"
			    Endif
            Else
               lRet := .F.
               cXmlRet := STR0007 //"Erro no parser do retorno!"
               AdpLogEAI(5, "MATI103b", cXMLRet, lRet)
               Return {lRet, cXmlRet}
            EndIf
         Else
            // Se não for array
            If Type("oXML:_TOTVSMessage:_ResponseMessage:_ProcessingInformation:_ListOfMessages:_Message") != "A"
               // Transforma em array
               XmlNode2Arr(oXML:_TOTVSMessage:_ResponseMessage:_ProcessingInformation:_ListOfMessages:_Message, "_Message")
            EndIf

            // Percorre o array para obter os erros gerados
            For nI := 1 To Len(oXML:_TOTVSMessage:_ResponseMessage:_ProcessingInformation:_ListOfMessages:_Message)
               cXmlRet += oXML:_TOTVSMessage:_ResponseMessage:_ProcessingInformation:_ListOfMessages:_Message[nI]:Text + Chr(10)
            Next nI

            lRet := .F.
         EndIf
      ElseIf cTypeMessage == EAI_MESSAGE_WHOIS
         cXMLRet := "3.001|3.006|3.007"
      Endif
   ElseIf nTypeTrans == TRANS_SEND
      //Verica operação realizada
      Do Case
         Case Inclui
            AdpLogEAI(4, 3)
         Case Altera
            AdpLogEAI(4, 4)
         OtherWise
            AdpLogEAI(4, 5)
      EndCase

      If !Inclui .And. !Altera
         cEvent := 'delete' //Exclusão
      EndIf

      //Abre as tabelas utilizadas
      aRestSD1 := SD1->(GetArea())
      SD1->(dbSetOrder(1)) //D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD+D1_ITEM
      aRestAFN := AFN->(GetArea())
      AFN->(dbSetOrder(2)) //AFN_FILIAL+AFN_DOC+AFN_SERIE+AFN_FORNEC+AFN_LOJA+AFN_ITEM+AFN_PROJET+AFN_REVISA+AFN_TAREFA
      aRestSDE := SDE->(GetArea())
      SDE->(dbSetOrder(1))//DE_FILIAL+DE_DOC+DE_SERIE+DE_FORNECE+DE_LOJA+DE_ITEMNF+DE_ITEM
      aRestCTO := CTO->(GetArea())
      CTO->(dbSetOrder(1)) //CTO_FILIAL+CTO_MOEDA

      cMoedaDoc := AllTrim(cValToChar(SF1->F1_MOEDA))
      If !CTO->(MsSeek(xFilial("CTO")+cMoedaDoc))
         If CTO->(MsSeek(xFilial("CTO")+ StrZero(SF1->F1_MOEDA,TamSX3("CTO_MOEDA")[1]) ))
            cMoedaDoc := StrZero(SF1->F1_MOEDA,TamSX3("CTO_MOEDA")[1])
         EndIf
      EndIf
      cMoedaInt := IntMoeExt(,,cMoedaDoc)[2]

      cXMLRet := '<BusinessEvent>'
      cXMLRet +=    '<Entity>' + cEntity + '</Entity>'
      cXMLRet +=    '<Event>' + cEvent + '</Event>'
      cXMLRet +=    '<Identification>'
      cXMLRet +=       '<key name="InternalID">' + IntInvExt(/*cEmpresa*/, SF1->F1_FILIAL, SF1->F1_DOC, SF1->F1_SERIE, SF1->F1_FORNECE, SF1->F1_LOJA)[2] + '</key>'
      cXMLRet +=    '</Identification>'
      cXMLRet += '</BusinessEvent>'
      cXMLRet += '<BusinessContent>'
      cXMLRet +=    '<CompanyId>' + cEmpAnt + '</CompanyId>'
      cXMLRet +=    '<BranchId>' + xFilial("SF1") + '</BranchId>'
      cXMLRet +=    '<CompanyInternalId>' + cEmpAnt + '|' + xFilial("SF1") + '</CompanyInternalId>'
      cXMLRet +=    '<InternalId>' + IntInvExt(/*cEmpresa*/, SF1->F1_FILIAL, SF1->F1_DOC, SF1->F1_SERIE, SF1->F1_FORNECE, SF1->F1_LOJA)[2] + '</InternalId>'
      cXMLRet +=    '<InvoiceNumber>' + RTrim(SF1->F1_DOC) + '</InvoiceNumber>'
      cXMLRet +=    '<InvoiceSerie>' + RTrim(SF1->F1_SERIE) + '</InvoiceSerie>'
      cXMLRet +=    '<InvoiceSubSerie/>'
      cXMLRet +=    '<InvoiceModel/>'
      cXMLRet +=    '<InvoiceSituation>' + IIf(SF1->F1_STATUS $ "BC", "2", "1") + '</InvoiceSituation>'
      cXMLRet +=    '<TypeOfDocument>' + TipDocExt(SF1->F1_TIPO) + '</TypeOfDocument>'
      cXMLRet +=    '<VendorCode>' + RTrim(SF1->F1_FORNECE) + '</VendorCode>'
      cXMLRet +=    '<VendorInternalId>' + RTrim(IntForExt(/*cEmpresa*/, /*cFilial*/, SF1->F1_FORNECE, SF1->F1_LOJA)[2]) + '</VendorInternalId>'
      cXMLRet +=    '<IssueDate>' + SubStr(DToC(SF1->F1_EMISSAO), 7, 4) + '-' + SubStr(DToC(SF1->F1_EMISSAO), 4, 2) + '-' + SubStr(DToC(SF1->F1_EMISSAO), 1, 2) + '</IssueDate>'
      cXMLRet +=    '<InputDate>' + SubStr(DToC(SF1->F1_DTDIGIT), 7, 4) + '-' + SubStr(DToC(SF1->F1_DTDIGIT), 4, 2) + '-' + SubStr(DToC(SF1->F1_DTDIGIT), 1, 2) + '</InputDate>'
      cXMLRet +=    '<InvoiceAmount>' + AllTrim(cValToChar(SF1->F1_VALBRUT)) + '</InvoiceAmount>'
      cXMLRet +=    '<ValueofGoods>' + AllTrim(cValToChar(SF1->F1_VALMERC)) + '</ValueofGoods>'
      cXMLRet +=    '<FreightAmount>' + AllTrim(cValToChar(SF1->F1_FRETE)) + '</FreightAmount>'
      cXMLRet +=    '<InsuranceAmount>' + AllTrim(cValToChar(SF1->F1_SEGURO)) + '</InsuranceAmount>'
      cXMLRet +=    '<DiscountAmount>' + AllTrim(cValToChar(SF1->F1_DESCONT)) + '</DiscountAmount>'
      cXMLRet +=    '<CurrencyRate>' + AllTrim(cValToChar(SF1->F1_TXMOEDA)) + '</CurrencyRate>'
      cXMLRet +=    '<CurrencyInternalId>' + cMoedaInt + '</CurrencyInternalId>'
      cXMLRet +=    '<PaymentConditionCode>' + RTrim(SF1->F1_COND) + '</PaymentConditionCode>'
      cXMLRet +=    '<PaymentConditionInternalId>' + RTrim(IntConExt(/*cEmpresa*/, /*cFilial*/, SF1->F1_COND)[2]) + '</PaymentConditionInternalId>'
      cXMLRet +=    '<CustomerCode/>'
      cXMLRet +=    '<CustomerInternalId/>'
      cXMLRet +=    '<StoreCode/>'
      cXMLRet +=    '<ListOfItens>'

      cRegSf1 := SF1->F1_FILIAL + SF1->F1_DOC + SF1->F1_SERIE + SF1->F1_FORNECE + SF1->F1_LOJA

      If Inclui .Or. Altera
         If SD1->(dbSeek(SF1->F1_FILIAL + SF1->F1_DOC + SF1->F1_SERIE + SF1->F1_FORNECE + SF1->F1_LOJA))
            While SF1->F1_FILIAL + SF1->F1_DOC + SF1->F1_SERIE + SF1->F1_FORNECE + SF1->F1_LOJA == SD1->D1_FILIAL + SD1->D1_DOC + SD1->D1_SERIE + SD1->D1_FORNECE + SD1->D1_LOJA .And. !SD1->(Eof())
               cIntSd1 := IntInvExt(cEmpAnt, SD1->D1_FILIAL, SD1->D1_DOC, SD1->D1_SERIE, SD1->D1_FORNECE, SD1->D1_LOJA, SD1->D1_COD, SD1->D1_ITEM)[2]

               cXMLRet += '<Item>'
               cXMLRet +=    '<InternalId>' + cIntSd1 + '</InternalId>'
               cXMLRet +=    '<InvoiceSequence>' + SD1->D1_ITEM + '</InvoiceSequence>'
               cXMLRet +=    '<OrderNumber>' + SD1->D1_PEDIDO + '</OrderNumber>'
               cXMLRet +=    '<OrderInternalId>' + IntPdCExt(,,SD1->D1_PEDIDO,,)[2] + '</OrderInternalId>'
               cXMLRet +=    '<OrdemItem>' + SD1->D1_ITEMPC + '</OrdemItem>'
               cXMLRet +=    '<OrderItemInternalId>' + IntPdCExt(,,SD1->D1_PEDIDO,SD1->D1_ITEMPC,)[2] + '</OrderItemInternalId>'
               cXMLRet +=    A103REQIT(SD1->D1_PEDIDO,SD1->D1_ITEMPC)
               cXMLRet +=    '<ItemCode>' + RTrim(SD1->D1_COD) + '</ItemCode>'
               cXMLRet +=    '<ItemInternalId>' + RTrim(IntProExt(/*cEmpresa*/, /*cFilial*/, SD1->D1_COD)[2]) + '</ItemInternalId>'
               cXMLRet +=    '<Quantity>' + AllTrim(cValToChar(SD1->D1_QUANT)) + '</Quantity>'
               cXMLRet +=    '<UnitofMeasureCode>' + RTrim(SD1->D1_UM) + '</UnitofMeasureCode>'
               cXMLRet +=    '<UnitofMeasureInternalId>' + RTrim(IntUndExt(/*cEmpresa*/, /*cFilial*/, SD1->D1_UM)[2]) + '</UnitofMeasureInternalId>'
               cXMLRet +=    '<UnityPrice>' + AllTrim(cValToChar(SD1->D1_VUNIT)) + '</UnityPrice>'
               cXMLRet +=    '<GrossValue>' + AllTrim(cValToChar(SD1->D1_QUANT * SD1->D1_VUNIT)) + '</GrossValue>'
               cXMLRet +=    '<FreightValue>' + AllTrim(cValToChar(SD1->D1_VALFRE)) + '</FreightValue>'
               cXMLRet +=    '<InsuranceValue>' + AllTrim(cValToChar(SD1->D1_SEGURO)) + '</InsuranceValue>'
               cXMLRet +=    '<DiscountValue>' + AllTrim(cValToChar(SD1->D1_VALDESC)) + '</DiscountValue>'
               cXMLRet +=    '<NetValue>' + AllTrim(cValToChar(SD1->D1_TOTAL)) + '</NetValue>'
               cXMLRet +=    '<AreAndLineOfBusinessCode/>'
               cXMLRet +=    '<WarehouseCode>' + RTrim(SD1->D1_LOCAL) + '</WarehouseCode>'
               cXMLRet +=    '<WarehouseInternalId>' + RTrim(IntLocExt(/*cEmpresa*/, /*cFilial*/, SD1->D1_LOCAL)[2]) + '</WarehouseInternalId>'
               cXMLRet +=    '<LotNumber>' + RTrim(SD1->D1_LOTECTL) + '</LotNumber>'
               cXMLRet +=    '<SubLotNumber>' + RTrim(SD1->D1_NUMLOTE) + '</SubLotNumber>'

               nQtdPrd:= MTICalPrd(SD1->(D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD))//Considera a quantidade do produto se estiver repetido na nota fiscal.
             
               If SB2->(dbSeek(xFilial("SB2")+SD1->D1_COD+SD1->D1_LOCAL))
               	cXMLRet +=    '<TotalStock>' + AllTrim(cValToChar(SB2->B2_QATU - nQtdPrd ) ) + '</TotalStock>'
               EndIf
               If !Empty(SD1->D1_LOTECTL)
               	nQtdPrd:= MTICalPrd(SD1->(D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA+D1_COD),SD1->D1_LOTECTL)//Considera a quantidade do produto se estiver repetido na nota fiscal considerando o lote
               	cXMLRet +=    '<LotStock>' + AllTrim(cValToChar(SaldoLote(SD1->D1_COD,SD1->D1_LOCAL,SD1->D1_LOTECTL,NIL,.T.,.T.,NIL,dDataBase)- nQtdPrd )) + '</LotStock>'
               EndIf
               If SF4->(dbSeek(xFilial("SF4")+SD1->D1_TES))
               	cXMLRet +=    '<UpdateStock>' + If(SF4->F4_ESTOQUE == 'S','True','False') + '</UpdateStock>'
               EndIf
               If !Empty(SD1->D1_DTVALID)
                  cXMLRet +=    '<LotExpirationDate>' + SubStr(DToC(SD1->D1_DTVALID), 7, 4) + '-' + SubStr(DToC(SD1->D1_DTVALID), 4, 2) + '-' + SubStr(DToC(SD1->D1_DTVALID), 1, 2) + '</LotExpirationDate>'
               EndIf
               If !Empty(AFN->AFN_CONTRA)
                  cXMLRet +=    '<ContractInternalID>' + IntCntExt(/*Empresa*/, xFilial("AFN"), AFN->AFN_PROJET, AFN->AFN_REVISA, AFN->AFN_CONTRA)[2] + '</ContractInternalID>' //Criar função
               EndIf
               
               cXMLRet +=  GetTaxes()
				 				 
               aRateio := RatNFE(SD1->D1_FILIAL + SD1->D1_DOC + SD1->D1_SERIE + SD1->D1_FORNECE + SD1->D1_LOJA + SD1->D1_ITEM)

               cXMLRet +=    '<ListOfApportionInvoiceItem>'

               //Bloco de XML do Rateio
               For nCont := 1 To Len(aRateio)
                  cXMLRet += '<ApportionInvoiceItem>'
                  cXMLRet +=    '<InternalId>' + cIntSd1 + '|' + cValToChar(nCont) + '</InternalId>'
                  cXMLRet +=    '<DepartamentCode/>'
                  cXMLRet +=    '<DepartamentInternalId/>'
                  cXMLRet +=    IIf(!Empty(aRateio[nCont][1]), '<CostCenterInternalId>' + IntCusExt(/*cEmpresa*/, /*cFilial*/, aRateio[nCont][1])[2] + '</CostCenterInternalId>', '<CostCenterInternalId/>')
                  cXMLRet +=    IIf(!Empty(aRateio[nCont][2]), '<AccountantAcountInternalId>' + aRateio[nCont][2] + '</AccountantAcountInternalId>', '<AccountantAcountInternalId/>')

                  //Se não for informado Projeto
                  cXMLRet +=    IIf(Empty(aRateio[nCont][6]),'<ProjectInternalId/>', '<ProjectInternalId>' + IntPrjExt(/*cEmpresa*/, /*cFilial*/, aRateio[nCont][6])[2] + '</ProjectInternalId>')
                  cXMLRet +=    '<SubProjectInternalId/>'
                  cXMLRet +=    IIf(Empty(aRateio[nCont][6]),  '<TaskInternalId/>', '<TaskInternalId>' + Alltrim(IntTrfExt(/*cEmpresa*/, /*cFilial*/, aRateio[nCont][6], '0001', aRateio[nCont][7])[2]) + '</TaskInternalId>')
                  cXMLRet +=    IIf(Empty(aRateio[nCont][8]), '<Value/>', '<Value>' + cValToChar(aRateio[nCont][8] * SD1->D1_VUNIT) + '</Value>')
                  cXMLRet +=    '<Percentual>' + cValToChar(aRateio[nCont][5]) + '</Percentual>'
                  cXMLRet +=    '<Quantity>' + cValToChar(aRateio[nCont][8]) + '</Quantity>'
                  cXMLRet +=    '<Observation/>'
                  cXMLRet +=    '<Event>upsert</Event>'
                  cXMLRet += '</ApportionInvoiceItem>'
               Next nCont
   
               cXMLRet +=    '</ListOfApportionInvoiceItem>'
               cXMLRet += '</Item>'
               SD1->(dbSkip())
            EndDo
         EndIf
      Else
         cXMLRet += GetItens(cRegSf1)
      EndIf

      cXMLRet +=    '</ListOfItens>'
      cXMLRet += '</BusinessContent>'

      SD1->(RestArea(aRestSD1))
      AFN->(RestArea(aRestAFN))
      SDE->(RestArea(aRestSDE))
      CTO->(RestArea(aRestCTO))
   EndIf

   AdpLogEAI(5, "MATI103b", cXMLRet, lRet)
Return {lRet, cXMLRet}

//-------------------------------------------------------------------
/*/{Protheus.doc} A103REQIT
Busca as Solicitações de Compras amarrada a NF (Pedido)

@param   cPedido Numero de pedido de compra amarrado a NF
@param   cItemPC Item do pedido de compra amarrado a NF

@author  Rodrigo Machado Pontes
@version P11
@since   12/01/2016
@return  cResult - Lista de SCs
/*/
//-------------------------------------------------------------------

Static Function A103REQIT(cPedido,cItemPC)

Local aArea		:= GetArea()
Local cRet		:= ""
Local cQry		:= ""
Local aSCs		:= {}
Local nI		:= 0

If Select("SCNF") > 0
	SCNF->(DbCloseArea())
Endif

cQry := " SELECT C1_NUM,"
cQry += "        C1_ITEM"
cQry += " FROM " + RetSqlName("SC1")
cQry += " WHERE D_E_L_E_T_ = ''"
cQry += " AND C1_PEDIDO = '" + cPedido + "'"
cQry += " AND C1_ITEMPED = '" + cItemPC + "'"
cQry += " GROUP BY C1_NUM,"
cQry += "          C1_ITEM"

cQry := ChangeQuery(cQry)

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"SCNF",.T.,.T.)

DbSelectArea("SCNF")
While SCNF->(!EOF())
	aAdd(aSCs,{SCNF->C1_NUM,SCNF->C1_ITEM})
	SCNF->(DbSkip())
Enddo

If Len(aSCs) > 0 .And. !Empty(cPedido)
	cRet := "<ListOfRequests>"
	
	For nI := 1 To Len(aSCs)
		cRet += "	<Requests>"	
		cRet += "		<RequestItemInternalId>" + IntSCoExt(,,aSCs[nI,1],aSCs[nI,2],)[2] + "</RequestItemInternalId>"
		cRet += "	</Requests>"
	Next nI
	
	cRet += "</ListOfRequests>"
Else
	cRet := "<ListOfRequests/>"
Endif

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} TipDocInt
Funcao que recebe o tipo de documento da mensagem Invoice e retorna o
tipo de documento do Protheus.

@param   cValue Variavel com conteudo xml para envio/recebimento.

@author  Mateus Gustavo de Freitas e Silva
@version P11
@since   23/02/2013
@return  cResult - String com o tipo de documento do Protheus
/*/
//-------------------------------------------------------------------
Static Function TipDocInt(cValue)
   Local cResult := ""

   Do Case
      Case cValue == "01"
         cResult := "N" //NF Normal
      Case cValue == "02"
         cResult := "C" //Compl. Preço
      Case cValue == "03"
         cResult := "D" //Devolução
      Case cValue == "04"
         cResult := "I" //NF Compl. ICMS
      Case cValue == "05"
         cResult := "P" //NF Compl. IPI
      Case cValue == "06"
         cResult := "B" //NF Beneficiamento
   EndCase
Return cResult

//-------------------------------------------------------------------
/*/{Protheus.doc} TipDocExt
Funcao que recebe o tipo de documento do Protheus e retorna o tipo de
documento da mensagem Invoice.

@param   cValue Variavel com conteudo xml para envio/recebimento.

@author  Mateus Gustavo de Freitas e Silva
@version P11
@since   23/02/2013
@return  cResult - String com o tipo de documento do Protheus
/*/
//-------------------------------------------------------------------
Static Function TipDocExt(cValue)
   Local cResult := ""

   Do Case
      Case cValue == "N"
         cResult := "01" //NF Normal
      Case cValue == "C"
         cResult := "02" //Compl. Preço
      Case cValue == "D"
         cResult := "03" //Devolução
      Case cValue == "I"
         cResult := "04" //NF Compl. ICMS
      Case cValue == "P"
         cResult := "05" //NF Compl. IPI
      Case cValue == "B"
         cResult := "06" //NF Beneficiamento
   EndCase
Return cResult

//-------------------------------------------------------------------
/*/{Protheus.doc} RatNFE
Recebe a chave de busca do Documento de Entrada e monta o rateio de
acordo com a estrutura do RM Solum (TOTVS Obras e Projetos).

@author  Leandro Luiz da Cruz
@version P11
@since   12/03/2013

@return aResult
/*/
//-------------------------------------------------------------------
Static Function RatNFE(chaveSD1)
   Local aResult  := {}
   Local aPrjtTrf := {}
   Local aCntrCst := {}
   Local nI       := 0

   AFN->(dbSetOrder(2))
   SDE->(dbSetOrder(1))

   //Povoa o array de Projeto
   If AFN->(dbSeek(chaveSD1))
      While !AFN->(Eof()) .And. chaveSD1 == AFN->AFN_FILIAL + AFN->AFN_DOC + AFN->AFN_SERIE + AFN->AFN_FORNEC + AFN->AFN_LOJA + AFN->AFN_ITEM
         aAdd(aPrjtTrf, Array(4))
         nI++
         aPrjtTrf[nI][1] := AFN->AFN_PROJET
         aPrjtTrf[nI][2] := AFN->AFN_REVISA
         aPrjtTrf[nI][3] := AFN->AFN_TAREFA
         aPrjtTrf[nI][4] := AFN->AFN_QUANT
         AFN->(dbSkip())
      EndDo
   EndIf

   nI := 0

   //Povoa o array de Centro de Custo
   If SD1->D1_RATEIO == '1' //Possui rateio de centro de custo
      If SDE->(dbSeek(chaveSD1))
         While !SDE->(Eof()) .And. chaveSD1 == SDE->DE_FILIAL + SDE->DE_DOC + SDE->DE_SERIE + SDE->DE_FORNECE + SDE->DE_LOJA + SDE->DE_ITEMNF
            aAdd(aCntrCst, Array(5))
            nI++
            aCntrCst[nI][1] := SDE->DE_CC
            aCntrCst[nI][2] := SDE->DE_CONTA
            aCntrCst[nI][3] := SDE->DE_ITEMCTA
            aCntrCst[nI][4] := SDE->DE_CLVL
            aCntrCst[nI][5] := SDE->DE_PERC
            SDE->(dbSkip())
         EndDo
      EndIf
   EndIf

   If Len(aCntrCst) == 0
      aAdd(aCntrCst,{SD1->D1_CC, SD1->D1_CONTA, SD1->D1_ITEMCTA, SD1->D1_CLVL, 100})
   EndIf

   aResult := IntRatPrjCC(aCntrCst, aPrjtTrf)
Return aResult

//-------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} IntInvExt
Monta o InternalID da Invoice ou dos itens de acordo com o código
passado no parâmetro.

@param   cEmpresa Código da empresa (Default cEmpAnt)
@param   cFil     Código da Filial (Default xFilial(SD1))
@param   cDoc     Número do documento/nota
@param   cSerie   Série da Nota Fiscal
@param   cFornec  Código do Fornecedor/Cliente
@param   cLoja    Loja do Fornecedor/Cliente
@param   cCod     Código do produto
@param   cItem    Item da Nota Fiscal
@param   cVersao  Versão da mensagem única (Default 3.001)

@author  Leandro Luiz da Cruz
@version P11
@since   01/07/2013
@return  aResult Array contendo no primeiro parâmetro uma variável
         lógica indicando se o registro foi encontrado.
         No segundo parâmetro uma variável string com o InternalID
         montado.

@sample  IntInvExt(,,'0001','01','01','01','01','0001') irá retornar {.T.,'01|01|0001|01|01|01|01|0001'}
/*/
//-------------------------------------------------------------------------------------------------------
Function IntInvExt(cEmpresa, cFil, cDoc, cSerie, cFornec, cLoja, cCod, cItem, cVersao)
   Local   aResult  := {}
   Local   cTemp    := ""
   Default cEmpresa := cEmpAnt
   Default cFil     := xFilial('SF1')
   Default cVersao  := '3.001'

   If cVersao == '3.001'
      If Empty(cCod)
         // Montagem do InternalId de cabeçalho (SF1)
         cTemp := cEmpresa + '|' + RTrim(cFil) + '|' + RTrim(cDoc)+ '|' + RTrim(cSerie) + "|" + RTrim(cFornec) + "|" + RTrim(cLoja)
      Else
         // Montagem do InternalId do item (SD1)
         cTemp := cEmpresa + '|' + RTrim(xFilial('SD1')) + '|' + RTrim(cDoc)+ '|' + RTrim(cSerie) + "|" + RTrim(cFornec) + "|" + RTrim(cLoja) + "|" + RTrim(cCod) + "|" + RTrim(cItem) 
      EndIf
      aAdd(aResult, .T.)
      aAdd(aResult, cTemp)
   Else
      aAdd(aResult, .F.)
      aAdd(aResult, STR0008 + Chr(10) + STR0009) //"Versão da Nota Fiscal não suportada." "As versões suportadas são: 3.001"
   EndIf
Return aResult

//-------------------------------------------------------------------
/*/{Protheus.doc} GetItens
Recebe o número da Invoice de Compra e monta o bloco de XML
contendo a ListOfRequestItens.

@param   cChave Registro SF1
@author  Leandro Luiz da Cruz
@version P11
@since   02/07/2013

@return aResult
/*/
//-------------------------------------------------------------------
Static Function GetItens(cChave)
   Local cResult  := ""
   Local aAreaAnt := GetArea()
   Local aRatExc		:= {}
   Local nI			:= 0

   DbSelectArea("SD1")
   SD1->(DbSetOrder(1))

   If SD1->(DbSeek(cChave))
      While SD1->(!EOF()) .And. SD1->D1_FILIAL + SD1->D1_DOC + SD1->D1_SERIE + SD1->D1_FORNECE + SD1->D1_LOJA == cChave
         cResult += "<Item>"
         cResult +=    "<InternalId>"
         cResult +=       IntInvExt(/*Empresa*/, xFilial("SD1"), SD1->D1_DOC, SD1->D1_SERIE, SD1->D1_FORNECE, SD1->D1_LOJA, SD1->D1_COD, SD1->D1_ITEM, /*Versão*/)[2]
         cResult +=    "</InternalId>"
         cResult +=    '<OrderInternalId>' + IntPdCExt(,,SD1->D1_PEDIDO,,)[2] + '</OrderInternalId>'
         cResult +=    '<OrderItemInternalId>' + IntPdCExt(,,SD1->D1_PEDIDO,SD1->D1_ITEMPC,)[2] + '</OrderItemInternalId>'
         cResult +=    A103REQIT(SD1->D1_PEDIDO,SD1->D1_ITEMPC)
         
         aRatExc := RatNFE(SD1->D1_FILIAL + SD1->D1_DOC + SD1->D1_SERIE + SD1->D1_FORNECE + SD1->D1_LOJA + SD1->D1_ITEM)
         
         If Len(aRatExc) > 0
         		cResult += '<ListOfApportionInvoiceItem>'
         		For nI := 1 To Len(aRatExc)
         			cResult += 	'<ApportionInvoiceItem>'
	         		cResult +=    	'<InternalId>'
	         		cResult += 			IntInvExt(cEmpAnt, SD1->D1_FILIAL, SD1->D1_DOC, SD1->D1_SERIE, SD1->D1_FORNECE, SD1->D1_LOJA, SD1->D1_COD, SD1->D1_ITEM)[2] + "|" + cValToChar(nI)
	         		cResult += 		'</InternalId>'
	         		cResult +=    IIf(!Empty(aRatExc[nI][1]), '<CostCenterInternalId>' + IntCusExt(/*cEmpresa*/, /*cFilial*/, aRatExc[nI][1])[2] + '</CostCenterInternalId>', '<CostCenterInternalId/>')
	         		cResult +=    IIf(Empty(aRatExc[nI][6]),  '<ProjectInternalId/>', '<ProjectInternalId>' + IntPrjExt(/*cEmpresa*/, /*cFilial*/, aRatExc[nI][6])[2] + '</ProjectInternalId>')
	         		cResult +=    IIf(Empty(aRatExc[nI][6]),  '<TaskInternalId/>', '<TaskInternalId>' + Alltrim(IntTrfExt(/*cEmpresa*/, /*cFilial*/, aRatExc[nI][6], '0001', aRatExc[nI][7])[2]) + '</TaskInternalId>')
	         		cResult +=    '<Percentual>' + cValToChar(aRatExc[nI][5]) + '</Percentual>'
                  	cResult +=    '<Quantity>' + cValToChar(aRatExc[nI][8]) + '</Quantity>'
	         		cResult += 	'</ApportionInvoiceItem>' 
	         	Next nI
	         	cResult += '</ListOfApportionInvoiceItem>'
         Endif
         
         cResult += "</Item>"
         SD1->(DbSkip())
      EndDo
   EndIf
   
   RestArea(aAreaAnt)
Return cResult

//-------------------------------------------------------------------
/*/{Protheus.doc} GetTaxes
Monta o xml com os impostos da nota fiscal.

@author      Mateus Gustavo de Freitas e Silva
@version     P11
@since       01/08/2013

@return cXML Variável com o xml gerado.
/*/
//-------------------------------------------------------------------
Static Function GetTaxes()
Local cXML      := ""
Local aImpostos := {}
Local nI        := 1

	If cPaisLoc == "BRA"
	   aImpostos := {{"IPI",     "SD1->D1_VALIPI", "SD1->D1_IPI",     "SD1->D1_BASEIPI"},; // {Imposto, Valor, Aliquota, Base de Cálculo}
	                 {"ICMS",    "SD1->D1_VALICM", "SD1->D1_PICM",    "SD1->D1_BASEICM"},;
	                 {"IRRF",    "SD1->D1_VALIRR", "SD1->D1_ALIQIRR", "SD1->D1_BASEIRR"},;
	                 {"ISS",     "SD1->D1_VALISS", "SD1->D1_ALIQISS", "SD1->D1_BASEISS"},;
	                 {"INSS",    "SD1->D1_VALINS", "SD1->D1_ALIQINS", "SD1->D1_BASEINS"},;
	                 {"PIS",     "SD1->D1_VALPIS", "SD1->D1_ALQPIS",  "SD1->D1_BASEPIS"},;
	                 {"CONFINS", "SD1->D1_VALCOF", "SD1->D1_ALQCOF",  "SD1->D1_BASECOF"},;
	                 {"CSLL",    "SD1->D1_VALCSL", "SD1->D1_ALQCSL",  "SD1->D1_BASECSL"}}
	Else
		//-- Onde: ExpC1 := Código do TES    Ex:"001", "501" 
		//-- ExpA1[n][1] := Código do Imposto Ex: "IVA" 
		//-- ExpA1[n][2] := Identifica em qual campos sera gravado o valor do imposto Ex: "VALIMP1"  
		//-- ExpA1[n][3] := Define se o Imposto ser  somado ao total da Nota Fiscal. Ex: "S,N"
       //-- ExpA1[n][4] := Define se o Imposto ser  somado ao valor base das duplicatas. Ex: "S,N" 
		//-- ExpA1[n][5] := Define se o Imposto ser  creditado ao custo. Ex: "S,N"
		//-- ExpA1[n][6] := Define se o Imposto ser  calculado com base no total dos itens ou no total das mercadorias. Ex: "S,N" 
		//-- ExpA1[n][7] := Identifica em qual campo sera gravado a Base do  imposto Ex: "BASIMP1"   
		//-- ExpA1[n][8] := Identifica em qual campo sera gravado a Aliquota do imposto Ex: "ALQIMP1

		aImpLoc 	:= DefImposto(SD1->D1_TES)
		For nI:= 1 To Len(aImpLoc)
			aAdd(aImpostos,{aImpLoc[nI,1],("SD1->D1_"+aImpLoc[nI,2]),("SD1->D1_"+aImpLoc[nI,8]),("SD1->D1_"+aImpLoc[nI,7])})
		Next nI
	EndIf
	
   cXML := '<ListOfTaxes>'

   For nI := 1 To Len(aImpostos)
      If &(aImpostos[Ni][2]) > 0
         cXML += '<Taxes>'
         cXML +=    '<Taxe>' + aImpostos[Ni][1] + '</Taxe>'
         cXML +=    '<CountryCode/>'
         cXML +=    '<CountryInternalId/>'
         cXML +=    '<StateCode>' + RTrim(SF1->F1_EST) + '</StateCode>'
         cXML +=    '<StateInternalId>' + RTrim(SF1->F1_EST) + '</StateInternalId>'
         cXML +=    '<CityCode/>'
         cXML +=    '<CityInternalId/>'
         cXML +=    '<CalculationBasis>' + AllTrim(cValToChar(&(aImpostos[Ni][4]))) + '</CalculationBasis>'
         cXML +=    '<Percentage>' + AllTrim(cValToChar(&(aImpostos[Ni][3]))) + '</Percentage>'
         cXML +=    '<ReductionBasedPercent>0.00</ReductionBasedPercent>'
         cXML +=    '<Value>' + AllTrim(cValToChar(&(aImpostos[Ni][2]))) + '</Value>'
         cXML +=    '<Reason/>'
         cXML +=    '<Recalculate>false</Recalculate>'
         cXML += '</Taxes>'
      EndIf
   Next nI

   cXML += '</ListOfTaxes>'
Return cXML

//-------------------------------------------------------------------
/*/{Protheus.doc} MTICalPrd()
Soma a quantidade de produtos iguais e do mesmo lote 
para considerar no calculo do saldo anterior
@author Leonardo Quintania
@since 11/12/2013
@version 1.0
@return NIL
/*/
//-------------------------------------------------------------------
Static Function MTICalPrd(cChave,cLote)
Local nRet		:= 0
Local aRestSD1:= SD1->(GetArea())

Default cLote:= ""

If SD1->(DbSeek(cChave)) //D1_FILIAL + D1_DOC + D1_SERIE + D1_FORNECE + D1_LOJA + D1_COD
	While SD1->(!EOF()) .And. SD1->(D1_FILIAL + D1_DOC + D1_SERIE + D1_FORNECE + D1_LOJA + D1_COD) == cChave
		If Empty(cLote) .Or. SD1->D1_LOTECTL == cLote
			nRet+=	SD1->D1_QUANT
		EndIf
		SD1->(DbSkip())
	EndDo
EndIf

SD1->(RestArea(aRestSD1))

Return nRet
