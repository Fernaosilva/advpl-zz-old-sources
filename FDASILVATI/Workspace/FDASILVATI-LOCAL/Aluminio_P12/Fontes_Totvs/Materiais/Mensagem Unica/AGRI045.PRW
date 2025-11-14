#Include 'Protheus.ch'
#Include 'fwAdapterEAI.ch' 
#Include 'FWMVCDEF.CH'
#Include 'AGRI045.CH'

//-------------------------------------------------------------------
/*/{Protheus.doc} AGRI045
Funcao de integracao com o adapter EAI para envio e recebimento do
cadastro de locais de estoque (ANN) utilizando o conceito de mensagem unica.

@param   cXML          Variavel com conteudo xml para envio/recebimento.
@param   nTypeTrans    Tipo de transacao. (Envio/Recebimento)
@param   cTypeMessage  Tipo de mensagem. (Business Type, WhoIs, etc)

@author  Mateus Gustavo de Freitas e Silva
@version P11
@since   17/07/2012
@return  aRet - Array contendo o resultado da execucao e a mensagem Xml de retorno.
         aRet[1] - (boolean) Indica o resultado da execução da função
         aRet[2] - (caracter) Mensagem Xml para envio

@obs     O método irá retornar um objeto do tipo TOTVSBusinessEvent caso
         o tipo da mensagem seja EAI_BUSINESS_EVENT ou um tipo
         TOTVSBusinessRequest caso a mensagem seja do tipo TOTVSBusinessRequest.
         O tipo da classe pode ser definido com a função EAI_BUSINESS_REQUEST.
/*/
//-------------------------------------------------------------------
Function AGRI045(cXML, nTypeTrans, cTypeMessage)

Local cError   := ""
Local cWarning := ""
Local cVersao  := ""
Local lRet     := .T.
Local cXmlRet  := ""
Local aRet     := {}

Private nRelease 	:= 0
Private oXML   	:= Nil

   Private lIntegPPI := .F.

   //Verifica se está sendo executado para realizar a integração com o PPI.
   //Se a variável lRunPPI estiver definida, e for .T., assume que é para o PPI.
   //Variável é criada no fonte mata010.prx, na função MATA010PPI().
   If Type("lRunPPI") == "L" .And. lRunPPI
      lIntegPPI := .T.
   EndIf

If nTypeTrans == TRANS_RECEIVE
	If cTypeMessage == EAI_MESSAGE_BUSINESS
		oXml := xmlParser(cXml, "_", @cError, @cWarning)

		If oXml != Nil .And. Empty(cError) .And. Empty(cWarning)
			If Type("oXml:_TOTVSMessage:_MessageInformation:_version:Text") != "U" .Or. !Empty(oXml:_TOTVSMessage:_MessageInformation:_version:Text)
				cVersao	:= Separa(oXml:_TOTVSMessage:_MessageInformation:_version:Text, ".")[1]
				nRelease	:= Val(Separa(oXml:_TOTVSMessage:_MessageInformation:_version:Text, ".")[2])
			Else
				lRet := .F.
				cXmlRet := STR0033 //"Versão do local de estoque não suportada."
			EndIf
		Else
			lRet := .F.
			cXmlRet := STR0008 //"Erro no parser!"
		EndIf

		If cVersao == "1"
			aRet := v1000(cXml, nTypeTrans, cTypeMessage)
		Else
			lRet := .F.
			cXmlRet := STR0033 //"Versão do local de estoque não suportada."
		EndIf
	
	ElseIf cTypeMessage == EAI_MESSAGE_RESPONSE
		oXml := xmlParser(cXml, "_", @cError, @cWarning)
	
		If oXml != Nil .And. Empty(cError) .And. Empty(cWarning)
			If Type("oXml:_TOTVSMessage:_MessageInformation:_version:Text") != "U" .Or. !Empty(oXml:_TOTVSMessage:_MessageInformation:_version:Text)
				cVersao 	:= Separa(oXml:_TOTVSMessage:_MessageInformation:_version:Text, ".")[1]
				nRelease	:= Val(Separa(oXml:_TOTVSMessage:_MessageInformation:_version:Text, ".")[2])
			EndIf
		Else
			lRet := .F.
			cXmlRet := STR0014 //"Erro no parser do retorno!"
		EndIf
	
		If cVersao == "1"
			aRet := v1000(cXml, nTypeTrans, cTypeMessage)
		Else
			lRet    := .F.
			cXmlRet := STR0033 //"Versão do local de estoque não suportada."
		EndIf
	ElseIf cTypeMessage == EAI_MESSAGE_WHOIS
		cXMLRet := "1.000|1.001|1.002"
	Endif

ElseIf nTypeTrans == TRANS_SEND

	If lIntegPPI
			aRet := v1000(cXml, nTypeTrans, cTypeMessage)
	Else
	dbSelectArea('XX4')
	aAreaXX4 := XX4->(GetArea())

	If XX4->(FieldPos("XX4_SNDVER")) > 0
		XX4->(dbSetOrder(1))
		IF XX4->(dbSeek(xFilial('XX4') + PadR('AGRA045', Len(XX4_ROTINA)) + PadR('WAREHOUSE', Len(XX4_MODEL))))
			If Empty(XX4->XX4_SNDVER)
				lRet := .F.
				cXmlRet := STR0033 //"Versão do local de estoque não suportada."
			Else
				cVersao 	:= Separa(XX4->XX4_SNDVER, ".")[1]
				nRelease	:= Val(Separa(XX4->XX4_SNDVER, ".")[2])
			EndIf
		Else
			lRet := .F.
			cXmlRet := STR0037 //"Adapter não encontrado!"
		EndIf

		If cVersao == "1"
			aRet := v1000(cXml, nTypeTrans, cTypeMessage)
		Else
			lRet := .F.
			cXmlRet := STR0033 //"Versão do local de estoque não suportada."
		EndIf
	Endif
	
	RestArea(aAreaXX4)
	EndIf
EndIf

If Len(aRet) > 0
	lRet := aRet[1]
	cXmlRet := aRet[2]
Endif

Return {lRet, cXMLRet}

Static Function V1000(cXml, nTypeTrans, cTypeMessage)
   Local cXmlRet     := ""
   Local cEntity     := "Warehouse"
   Local cEvent      := ""
   Local lRet        := .T.
   Local nOpcx       := 0
   Local cAlias      := "NNR"
   Local cField      := "NNR_CODIGO"
   Local nCount      := 0
   Local cError      := ""
   Local cWarning    := ""
   Local cValInt     := ""
   Local cValExt     := ""
   Local cProduct    := ""
   Local cCode       := ""
   Local nI          := 0
   Local aLocalEst   := {}
   Local aAux        := {}
   //Local oModel      := Nil
   //Local oModelNNR   := Nil
   Local aErro       := {}
   Local lLog      := FindFunction("AdpLogEAI")
   Local nTamChave := TamSx3('NNR_FILIAL')[1]+TamSx3('NNR_CODIGO')[1]
   Private oXML      := Nil
   Private lIntegPPI := .F.

   //Verifica se está sendo executado para realizar a integração com o PPI.
   //Se a variável lRunPPI estiver definida, e for .T., assume que é para o PPI.
   //Variável é criada no fonte AGRA045.prw, na função AGRA045PPI().
   If Type("lRunPPI") == "L" .And. lRunPPI
      lIntegPPI := .T.
   EndIf

   If !lIntegPPI
      AdpLogEAI(1, "AGRI045", nTypeTrans, cTypeMessage, cXML)
   EndIf

   //Mensagem de Entrada
   If nTypeTrans == TRANS_RECEIVE
      If cTypeMessage == EAI_MESSAGE_BUSINESS
         // Faz o parser do xml em um objeto
         oXML := xmlParser(cXML, "_", @cError, @cWarning)

         // Se não houve erros no parser
         If oXML != Nil .And. Empty(cError) .And. Empty(cWarning)
            // Verifica se a marca foi informada
            If Type("oXML:_TOTVSMessage:_MessageInformation:_Product:_name:Text") != "U" .And. !Empty(oXML:_TotvsMessage:_MessageInformation:_Product:_Name:Text)
               cProduct := oXML:_TOTVSMessage:_MessageInformation:_Product:_name:Text
            Else
               lRet := .F.
               cXmlRet := STR0001 // "A marca é obrigatória"
               IIf(lLog, IIf(lLog, AdpLogEAI(5, "AGRI045", cXMLRet, lRet), ConOut(STR0036)), ConOut(STR0036))
               Return {lRet, cXmlRet}
            EndIf

            // Verifica se a filial atual é a mesma filial de inclusão do cadastro
            If FindFunction("IntChcEmp")
               aAux := IntChcEmp(oXML, cAlias, cProduct)
               If !aAux[1]
                  lRet := aAux[1]
                  cXmlRet := aAux[2]
                  IIf(lLog, AdpLogEAI(5, "AGRI045", cXMLRet, lRet), ConOut(STR0036))
                  Return {lRet, cXmlRet}
               EndIf
            EndIf

            // Verifica se o InternalId foi informado
            If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_InternalId:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_InternalId:Text)
               cValExt := oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_InternalId:Text
            Else
               lRet := .F.
               cXmlRet := STR0002 // "O InternalId é obrigatório!"
               IIf(lLog, AdpLogEAI(5, "AGRI045", cXMLRet, lRet), ConOut(STR0036))
               Return {lRet, cXmlRet}
            EndIf
            
            If Empty(Posicione("SX3", 2, PADR("NNR_CODIGO", 10), "X3_RELACAO"))
               // Verifica se o código do local foi informado
               If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Code:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Code:Text)
                  If Len(AllTrim(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Code:Text)) > TamSX3('NNR_CODIGO')[1]
                     lRet := .F.
                     cXmlRet := STR0020 // "O Code deve conter dois caracteres!"
                     IIf(lLog, AdpLogEAI(5, "AGRI045", cXMLRet, lRet), ConOut(STR0036))
                     Return {lRet, cXmlRet}
                  Else
                     cCode := oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Code:Text
                  EndIf
               Else
                  lRet := .F.
                  cXmlRet := STR0003 // "O Code é obrigatório!"
                  IIf(lLog, AdpLogEAI(5, "AGRI045", cXMLRet, lRet), ConOut(STR0036))
                  Return {lRet, cXmlRet}
               EndIf
               aAdd(aLocalEst, {"NNR_CODIGO", cCode, Nil}) // Código do Local            
            EndIf             

            // Obtém o valor interno da tabela XXF (de/para)
			cValInt := RTrim(CFGA070INT(cProduct, cAlias , cField, cValExt))

            oModel := FWLoadModel('AGRA045')

            // Se o evento é UPSERT
            If Upper(oXml:_TOTVSMessage:_BusinessMessage:_BusinessEvent:_Event:Text) == "UPSERT"
               // Se o registro existe
               If !Empty(cValInt)
                  dbSelectArea("NNR")
				  dbSetOrder(1)                  
                  If AT('|', cValInt) == 0 
                  	cValInt := SubStr( CFGA070INT( cProduct, cAlias, cField, cValExt ), 1, nTamChave )	  
                  	NNR->(MsSeek(cValInt))	
                  Else
                  	NNR->(dbSeek(PadR(Separa(cValInt, '|')[2], TamSX3("NNR_FILIAL")[1]) + PadR(Separa(cValInt, '|')[3], TamSX3("NNR_CODIGO")[1])))
                  Endif

                  nOpcx := 4 // Update
                  oModel:SetOperation(MODEL_OPERATION_UPDATE)
               Else
                  nOpcx := 3 // Insert
                  oModel:SetOperation(MODEL_OPERATION_INSERT)
               EndIf

               // Verifica se a descrição do local foi informada
               If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Description:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Description:Text)
                  If Len(AllTrim(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Description:Text)) > TamSX3('NNR_DESCRI')[1]
                     lRet := .F.
                     cXmlRet := STR0021 // "A Descrição do Local não pode ser maior que 20 caracteres!"
                     IIf(lLog, AdpLogEAI(5, "AGRI045", cXMLRet, lRet), ConOut(STR0036))
                     Return {lRet, cXmlRet}
                  Else
                     aAdd(aLocalEst, {"NNR_DESCRI", oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Description:Text, Nil}) // Descricao do Local
                  EndIf
               Else
                  lRet := .F.
                  cXmlRet := STR0004 // "A Descrição do Local é obrigatória!"
                  IIf(lLog, AdpLogEAI(5, "AGRI045", cXMLRet, lRet), ConOut(STR0036))
                  Return {lRet, cXmlRet}
               EndIf

               // Obtém o Tipo do Local
               
	           If NNR->(FieldPos("NNR_TIPO")) > 0
				   If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Type:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Type:Text)
	            		aAdd(aLocalEst, {"NNR_TIPO", oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Type:Text, Nil}) // Tipo do Local
	               EndIf
			   EndIf	               
				
            // Se o evento é DELETE
            ElseIf Upper(oXml:_TOTVSMessage:_BusinessMessage:_BusinessEvent:_Event:Text) == "DELETE"
               // Se o registro existe
               If !Empty(cValInt)
                  dbSelectArea("NNR")
                  dbSetOrder(1)
				  If AT('|', cValInt) == 0 
                  	cValInt := SubStr( CFGA070INT( cProduct, cAlias, cField, cValExt ), 1, nTamChave )	
                  	NNR->( MsSeek(cValInt) )	
                  Else
                  	NNR->(dbSeek(PadR(Separa(cValInt, '|')[2], TamSX3("NNR_FILIAL")[1]) + PadR(Separa(cValInt, '|')[3], TamSX3("NNR_CODIGO")[1])))
                  Endif

                  nOpcx := 5 // Delete
                  oModel:SetOperation(MODEL_OPERATION_DELETE)
               Else
                  lRet := .F.
                  cXmlRet := STR0005 // "O registro a ser excluído não existe na base Protheus"
                  IIf(lLog, AdpLogEAI(5, "AGRI045", cXMLRet, lRet), ConOut(STR0036))
                  Return {lRet, cXmlRet}
               EndIf
            Else
               lRet := .F.
               cXmlRet := STR0006 // "O evento informado é inválido"
               IIf(lLog, AdpLogEAI(5, "AGRI045", cXMLRet, lRet), ConOut(STR0036))
               Return {lRet, cXmlRet}
            EndIf

            If lLog
               AdpLogEAI(4, nOpcx)
               AdpLogEAI(3, "aLocalEst: ", aLocalEst)
               AdpLogEAI(3, "cValInt: ", cValInt)
               AdpLogEAI(3, "cValExt: ", cValExt)
            Else
               ConOut(STR0036)
            EndIf

            oModel:Activate()

            // Obtém a estrutura de dados
            aAux := oModel:GetModel('NNRMASTER'):GetStruct():GetFields()

            If oModel:nOperation != MODEL_OPERATION_DELETE
               For nI := 1 To Len(aLocalEst)
                  // Verifica se os campos passados existem na estrutura do modelo
                  // Não enviar a filial e o código ao alterar
                  If aScan(aAux, {|x| AllTrim(x[3]) == AllTrim(aLocalEst[nI][1])}) > 0 .And. (aLocalEst[nI][1] != "NNR_CODIGO" .Or. nOpcx != 4)
                     // É feita a atribuição do dado ao campo do Model
                     If !oModel:SetValue('NNRMASTER', aLocalEst[nI][1], aLocalEst[nI][2])
                        lRet := .F.
                        cXmlRet := STR0022 /*"Não foi possível atribuir o valor "*/ + AllToChar(aLocalEst[nI][2]) + STR0023 /*" ao campo "*/ + aLocalEst[nI][1] + "."
                        IIf(lLog, AdpLogEAI(5, "AGRI045", cXMLRet, lRet), ConOut(STR0036))
                        Return {lRet, cXmlRet}
                     EndIf
                  EndIf
               Next nI
            EndIf

            // Se os dados não são válidos
            If !oModel:VldData()
               // Obtém o log de erros
               aErro := oModel:GetErrorMessage()

               cXmlRet := "<![CDATA["
               cXmlRet += STR0024 + AllToChar(aErro[6]) + CRLF // "Mensagem do erro: " 
               cXmlRet += STR0025 + AllToChar(aErro[7]) + CRLF // "Mensagem da solução: " 
               cXmlRet += STR0026 + AllToChar(aErro[8]) + CRLF // "Valor atribuído: " 
               cXmlRet += STR0027 + AllToChar(aErro[9]) + CRLF // "Valor anterior: " 
               cXmlRet += STR0028 + AllToChar(aErro[1]) + CRLF // "Id do formulário de origem: " 
               cXmlRet += STR0029 + AllToChar(aErro[2]) + CRLF // "Id do campo de origem: " 
               cXmlRet += STR0030 + AllToChar(aErro[3]) + CRLF // "Id do formulário de erro: " 
               cXmlRet += STR0031 + AllToChar(aErro[4]) + CRLF // "Id do campo de erro: " 
               cXmlRet += STR0032 + AllToChar(aErro[5])        // "Id do erro: " 
               cXmlRet += "]]>"

               lRet := .F.
            Else
               // Se o dados foram validados faz-se a gravação efetiva dos dados (commit)
               oModel:CommitData()

               // Se o evento é diferente de DELETE
               If oModel:nOperation != MODEL_OPERATION_DELETE
                  // Grava o registro na tabela XXF (de/para)
                  If !(AT('|', cValInt) == 0  .And. !Empty(cValInt))
                  	cValInt := IntLocExt(, , NNR->NNR_CODIGO)[2]
                  Endif
                  CFGA070Mnt(cProduct, cAlias, cField, cValExt, cValInt, .F.)
               Else
                  // Exclui o registro na tabela XXF (de/para)
                  CFGA070Mnt(cProduct, cAlias, cField, cValExt, cValInt, .T.)
               EndIf

               // Monta o XML de Retorno
               cXmlRet := "<ListOfInternalId>"
               cXmlRet +=    "<InternalId>"
               cXmlRet +=       "<Name>" + cEntity + "</Name>"
               cXmlRet +=       "<Origin>" + cValExt + "</Origin>"
               cXmlRet +=       "<Destination>" + cValInt + "</Destination>"
               cXmlRet +=    "</InternalId>"
               cXmlRet += "</ListOfInternalId>"
            EndIf

            oModel:DeActivate()
         Else
            lRet := .F.
            cXmlRet := STR0008 // "Erro no parser!"
         EndIf
      ElseIf cTypeMessage == EAI_MESSAGE_RESPONSE
         // Faz o parser do XML de retorno em um objeto
         oXML := xmlParser(cXML, "_", @cError, @cWarning)

         // Se não houve erros na resposta
         If Upper(oXML:_TOTVSMessage:_ResponseMessage:_ProcessingInformation:_Status:Text) == "OK"
            // Verifica se a marca foi informada
            If Type("oXML:_TOTVSMessage:_MessageInformation:_Product:_name:Text") != "U" .And. !Empty(oXml:_TOTVSMessage:_MessageInformation:_Product:_name:Text)
               cProduct := oXml:_TOTVSMessage:_MessageInformation:_Product:_name:Text
            Else
               lRet    := .F.
               cXmlRet := STR0009 // "Erro no retorno. O Product é obrigatório!"
               IIf(lLog, AdpLogEAI(5, "AGRI045", cXMLRet, lRet), ConOut(STR0036))
               Return {Ret, cXmlRet}
            EndIf

            // Verifica se o código interno foi informado
            If Type("oXML:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId:_Origin:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId:_Origin:Text)
               cValInt := oXML:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId:_Origin:Text
            Else
               lRet    := .F.
               cXmlRet := STR0010 // "Erro no retorno. O OriginalInternalId é obrigatório!"
               IIf(lLog, AdpLogEAI(5, "AGRI045", cXMLRet, lRet), ConOut(STR0036))
               Return {lRet, cXmlRet}
            EndIf

            // Verifica se o código externo foi informado
            If Type("oXML:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId:_Destination:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId:_Destination:Text)
               cValExt := oXML:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId:_Destination:Text
            Else
               lRet    := .F.
               cXmlRet := STR0011 // "Erro no retorno. O DestinationInternalId é obrigatório"
               IIf(lLog, AdpLogEAI(5, "AGRI045", cXMLRet, lRet), ConOut(STR0036))
               Return {lRet, cXmlRet}
            EndIf

            // Obtém a mensagem original enviada
            If Type("oXML:_TOTVSMessage:_ResponseMessage:_ReceivedMessage:_MessageContent:Text") != "U" .And. !Empty(oXml:_TOTVSMessage:_ResponseMessage:_ReceivedMessage:_MessageContent:Text)
               cXML := oXml:_TOTVSMessage:_ResponseMessage:_ReceivedMessage:_MessageContent:Text
            Else
               lRet    := .F.
               cXmlRet := STR0012 // "Conteúdo do MessageContent vazio!"
               IIf(lLog, AdpLogEAI(5, "AGRI045", cXMLRet, lRet), ConOut(STR0036))
               Return {lRet, cXmlRet}
            EndIf

            If lLog
               AdpLogEAI(3, "cValInt: ", cValInt)
               AdpLogEAI(3, "cValExt: ", cValExt)
            Else
               ConOut(STR0036)
            EndIf

            // Faz o parse do XML em um objeto
            oXML := XmlParser(cXML, "_", @cError, @cWarning)

            // Se não houve erros no parse
            If oXML <> Nil .And. Empty(cError) .And. Empty(cWarning)
               If Upper(oXML:_TOTVSMessage:_BusinessMessage:_BusinessEvent:_Event:Text) == "UPSERT"
                  // Insere / Atualiza o registro na tabela XXF (de/para)
				  CFGA070Mnt(cProduct, cAlias, cField, cValExt, cValInt, .F.)
               ElseIf Upper(oXML:_TOTVSMessage:_BusinessMessage:_BusinessEvent:_Event:Text) == "DELETE"
                  // Exclui o registro na tabela XXF (de/para)
				  CFGA070Mnt(cProduct, cAlias, cField, cValExt, cValInt, .T.)
               Else
                  lRet := .F.
                  cXmlRet := STR0013 // "Evento do retorno inválido!"
               EndIf
            Else
               lRet := .F.
               cXmlRet := STR0014 // "Erro no parser do retorno!"
               IIf(lLog, AdpLogEAI(5, "AGRI045", cXMLRet, lRet), ConOut(STR0036))
               Return {lRet, cXmlRet}
            EndIf
         Else
            // Se não for array
            If Type("oXML:_TOTVSMessage:_ResponseMessage:_ProcessingInformation:_ListOfMessages:_Message") != "A"
               // Transforma em array
               XmlNode2Arr(oXML:_TOTVSMessage:_ResponseMessage:_ProcessingInformation:_ListOfMessages:_Message, "_Message")
            EndIf

            // Percorre o array para obter os erros gerados
            For nCount := 1 To Len(oXML:_TOTVSMessage:_ResponseMessage:_ProcessingInformation:_ListOfMessages:_Message)
               cError := oXML:_TOTVSMessage:_ResponseMessage:_ProcessingInformation:_ListOfMessages:_Message[nCount]:Text + Chr(10)
            Next nCount

            lRet := .F.
            cXmlRet := cError
         EndIf
      ElseIf cTypeMessage == EAI_MESSAGE_WHOIS
         cXMLRet := "1.000|1.001|1.002"
      Endif
   ElseIf nTypeTrans == TRANS_SEND
      //Carrega Model do cadastro de Condição de Pagamento
      If Type('oModelNNR') == "U"
         oModel    := FWModelActive()
         oModelNNR := oModel:GetModel('NNRMASTER')
      EndIf

      //Verica operação realizada
      Do Case
         Case oModel:nOperation == MODEL_OPERATION_INSERT
            If !lIntegPPI
            IIf(lLog, AdpLogEAI(4, 3), ConOut(STR0036))
            EndIf
            cEvent := 'upsert' //Inclusão
         Case oModel:nOperation == MODEL_OPERATION_UPDATE
            If !lIntegPPI
            IIf(lLog, AdpLogEAI(4, 4), ConOut(STR0036))
            EndIf
            cEvent := 'upsert' //Alteração
         Case oModel:nOperation == MODEL_OPERATION_DELETE
            If !lIntegPPI
            IIf(lLog, AdpLogEAI(4, 5), ConOut(STR0036))
            EndIf
            cEvent := 'delete' //Exclusão
      EndCase

      cXMLRet := '<BusinessEvent>'
      cXMLRet +=    '<Entity>' + cEntity + '</Entity>'
      cXMLRet +=    '<Event>' + cEvent + '</Event>'
      cXMLRet +=    '<Identification>'
      cXMLRet +=       '<key name="InternalID">' + IntLocExt(, , RTrim(oModelNNR:GetValue('NNR_CODIGO')))[2] + '</key>'
      cXMLRet +=    '</Identification>'
      cXMLRet += '</BusinessEvent>'
      cXMLRet += '<BusinessContent>'
      cXMLRet +=    '<CompanyId>' + cEmpAnt + '</CompanyId>'
      cXMLRet +=    '<BranchId>' + cFilAnt + '</BranchId>'
      cXMLRet +=    '<CompanyInternalId>' + cEmpAnt + '|' + cFilAnt + '</CompanyInternalId>'
      cXMLRet +=    '<Code>' + RTrim(oModelNNR:GetValue('NNR_CODIGO')) + '</Code>'
      cXMLRet +=    '<InternalId>' + IntLocExt(, , RTrim(oModelNNR:GetValue('NNR_CODIGO')))[2] + '</InternalId>'
      cXMLRet +=    '<Description>' + _NoTags(RTrim(oModelNNR:GetValue('NNR_DESCRI'))) + '</Description>'
      cXMLRet +=    '<Active>' + 'true' + '</Active>'
      If nRelease >= 1
      		cXMLRet +=    '<WarehouseClassification>' + oModelNNR:GetValue('NNR_INTP') + '</WarehouseClassification>'
      Endif
      If nRelease >= 2
      		cXMLRet +=    '<WorkCenterCode>' + oModelNNR:GetValue('NNR_CTRAB') + '</WorkCenterCode>'
      Endif
      If NNR->(FieldPos("NNR_TIPO")) > 0
  		cXMLRet +=    '<Type>' + oModelNNR:GetValue('NNR_TIPO') + '</Type>'
  	  EndIf
      cXMLRet +=    '<IsFinalItem/>'
      cXMLRet +=    '<IsQualityControl/>'
      cXMLRet +=    '<IsProcess/>'
      cXMLRet +=    '<IsWaste/>'
      cXMLRet +=    '<IsRecycled/>'
      cXMLRet +=    '<IsBalanceAvailable/>'
      cXMLRet += '</BusinessContent>'

      If lIntegPPI
         completXml(@cXMLRet)
      EndIf
   EndIf

   If !lIntegPPI
   IIf(lLog, AdpLogEAI(5, "AGRI045", cXMLRet, lRet), ConOut(STR0036))
   EndIf
Return {lRet, cXMLRet}

//-------------------------------------------------------------------
/*/{Protheus.doc} IntLocExt
Monta o InternalID do Local de Estoque de acordo com o código passado
no parâmetro.

@param   cEmpresa   Código da empresa (Default cEmpAnt)
@param   cFil       Código da Filial (Default cFilAnt)
@param   cLocalEst  Código do Local de Estoque
@param   cVersao    Versão da mensagem única (Default 1.000)

@author  Leandro Luiz da Cruz
@version P11
@since   08/02/2013
@return  aResult Array contendo no primeiro parâmetro uma variável
         lógica indicando se o registro foi encontrado.
         No segundo parâmetro uma variável string com o InternalID
         montado.

@sample  IntLocExt(,,'01') irá retornar {.T.,'01|01|01'}
/*/
//-------------------------------------------------------------------
Function IntLocExt(cEmpresa, cFil, cLocalEst, cVersao)
   Local aResult    := {}
   Default cEmpresa := cEmpAnt
   Default cFil     := xFilial('NNR')
   Default cVersao  := '1.000'

   If cVersao == '1.000'
      aAdd(aResult, .T.)
      aAdd(aResult, cEmpresa + '|' + RTrim(cFil) + '|' + RTrim(cLocalEst))
   Else
      aAdd(aResult, .F.)
      aAdd(aResult, STR0033 + Chr(10) + STR0035) // "Versão do local de estoque não suportada." "As versões suportadas são: 1.000"
   EndIf   
Return aResult

//-------------------------------------------------------------------
/*/{Protheus.doc} IntLocInt
Recebe um InternalID e retorna o código do Local de Estoque.

@param   cInternalID InternalID recebido na mensagem.
@param   cRefer      Produto que enviou a mensagem
@param   cVersao     Versão da mensagem única (Default 1.000)

@author  Leandro Luiz da Cruz
@version P11
@since   08/02/2013
@return  aResult Array contendo no primeiro parâmetro uma variável
         lógica indicando se o registro foi encontrado no de/para.
         No segundo parâmetro uma variável array com a empresa,
         filial e o Código do Local de Estoque.

@sample  IntLocInt('01|01|01') irá retornar {.T., {'01', '01', '01'}}
/*/
//-------------------------------------------------------------------
Function IntLocInt(cInternalID, cRefer, cVersao)
   Local   aResult  := {}
   Local   aTemp    := {}
   Local   cTemp    := ''
   Local   cAlias   := 'NNR'
   Local   cField   := 'NNR_CODIGO'
   Default cVersao  := '1.000'

   cTemp := CFGA070Int(cRefer, cAlias, cField, cInternalID)

   If Empty(cTemp)
      aAdd(aResult, .F.)
      aAdd(aResult, STR0034 + " -> " + cInternalID ) // "Local de Estoque não encontrado no de/para!"
   Else
      If cVersao == '1.000' .Or. cVersao == '1.001'
         aAdd(aResult, .T.)
         aTemp := Separa(cTemp, '|')
         aAdd(aResult, aTemp)
      Else
         aAdd(aResult, .F.)
         aAdd(aResult, STR0033 + Chr(10) + STR0035) // "Versão do local de estoque não suportada." "As versões suportadas são: 1.000"
      EndIf   
   EndIf
Return aResult

//-------------------------------------------------------------------
/*/{Protheus.doc} completXml()
Adiciona o cabeçalho da mensagem quando utilizado integração com o PPI.

@param   cXML  - XML gerado pelo adapter. Parâmetro recebido por referência.

@author  Lucas Konrad França
@version P12
@since   17/08/2015
@return  Nil
/*/
//-------------------------------------------------------------------
Static Function completXml(cXML)
   Local cCabec     := ""
   Local cCloseTags := ""
   Local cGenerated := ""

   cGenerated := SubStr(DTOS(Date()), 1, 4) + '-' + SubStr(DTOS(Date()), 5, 2) + '-' + SubStr(DTOS(Date()), 7, 2) + 'T' + Time()

   cCabec := '<?xml version="1.0" encoding="UTF-8" ?>'
   cCabec += '<TOTVSMessage xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:noNamespaceSchemaLocation="xmlschema/general/events/Warehouse_1_001.xsd">'
   cCabec +=     '<MessageInformation version="1.001">'
   cCabec +=         '<UUID>1</UUID>'
   cCabec +=         '<Type>BusinessMessage</Type>'
   cCabec +=         '<Transaction>Warehouse</Transaction>'
   cCabec +=         '<StandardVersion>1.0</StandardVersion>'
   cCabec +=         '<SourceApplication>SIGAPCP</SourceApplication>'
   cCabec +=         '<CompanyId>'+cEmpAnt+'</CompanyId>'
   cCabec +=         '<BranchId>'+cFilAnt+'</BranchId>'
   cCabec +=         '<UserId>'+__cUserId+'</UserId>'
   cCabec +=         '<Product name="'+FunName()+'" version="'+GetRPORelease()+'"/>'
   cCabec +=         '<ContextName>PROTHEUS</ContextName>'
   cCabec +=         '<GeneratedOn>' + cGenerated +'</GeneratedOn>'
   cCabec +=         '<DeliveryType>Sync</DeliveryType>'
   cCabec +=     '</MessageInformation>'
   cCabec +=     '<BusinessMessage>'

   cCloseTags := '</BusinessMessage>'
   cCloseTags += '</TOTVSMessage>'
   
   cXML := cCabec + cXML + cCloseTags

Return Nil
