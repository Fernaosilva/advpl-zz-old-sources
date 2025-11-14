#Include 'Protheus.ch'
#Include 'fwAdapterEAI.ch'
#Include 'FINI050.ch'

#Define CRLF Chr(10) + Chr(13)

//-------------------------------------------------------------------
/*/{Protheus.doc} FINI050
Funcao de integracao com o adapter EAI para envio e recebimento do
título a pagar (SE2/AFR/CV4) utilizando o conceito de mensagem unica
(AccountPayableDocument).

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
Function FINI050(cXml, nTypeTrans, cTypeMessage)
   Local cXmlRet          := ""
   Local lRet             := .T.
   Local nOpcx            := 0
   Local cAlias           := "SE2"
   Local cField           := "E2_NUM"
   Local nCount           := 0
   Local cError           := ""
   Local cWarning         := ""
   Local cValInt          := ""
   Local cValExt          := ""
   Local cProduct         := ""
   Local aRateio          := {}
   Local nI               := 0
   Local cEvent           := 'upsert'
   Local aDePara          := {}
   Local cMarca           := ""
   Local aTit             := {}
   Local aAux             := {}
   Local cNumDoc          := ""
   Local aRatCC           := {}
   Local aRatPrj          := {}
   Local nCont            := 0
   Local aRatAux          := {}
   Local cNaturez         := ""
   Local cTarefa          := ""
   Local cPrefixo         := ""
   Local cTipoDoc         := ""
   Local cParcela         := ""
   Local cFornec          := ""
   Local cLoja            := ""
   Local dVenc            := Nil
   Local dVencReal        := Nil
   Local aBcoDefault      := {}
   Local lLog             := FindFunction('AdpLogEAI')
   Local aRet             := {}
   Local cForBco 	:= ""
   Local cForAge 	:= ""
   Local cForCta 	:= ""
   Local cFAgeDv	:= ""
   Local cFCtaDv 	:= ""
   Local aRetPe		:= {}
	
   Private oXml           := Nil
   Private oXmlAux        := Nil
   Private lMsErroAuto    := .F.
   Private lAutoErrNoFile := .T.

   IIf(lLog, AdpLogEAI(1, "FINI050", nTypeTrans, cTypeMessage, cXML), ConOut(STR0033))

   //Mensagem de Entrada
   If nTypeTrans == TRANS_RECEIVE
      If cTypeMessage == EAI_MESSAGE_BUSINESS
         oXml := xmlParser(cXml, "_", @cError, @cWarning)

         If oXml != Nil .And. Empty(cError) .And. Empty(cWarning)//Verifica se a marca foi informada
            If Type("oXML:_TOTVSMessage:_MessageInformation:_Product:_name:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_MessageInformation:_Product:_name:Text)
               cMarca := oXML:_TOTVSMessage:_MessageInformation:_Product:_name:Text
            Else
               lRet := .F.
               cXmlRet := STR0012 //"Informe a Marca!"
               IIf(lLog, AdpLogEAI(5, "FINI050", cXMLRet, lRet), ConOut(STR0033))
               Return {lRet, cXmlRet}
            EndIf

            //Verifica se o InternalId foi informado
            If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_InternalId:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_InternalId:Text)
               cValExt := oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_InternalId:Text
            Else
               lRet := .F.
               cXmlRet := STR0013 //"O InternalId é obrigatório!"
               IIf(lLog, AdpLogEAI(5, "FINI050", cXMLRet, lRet), ConOut(STR0033))
               Return {lRet, cXmlRet}
            EndIf

            //Obtém o valor interno da tabela XXF (de/para)
            cValInt := RTrim(CFGA070INT(cMarca, cAlias, cField, cValExt))

            If Upper(oXML:_TOTVSMessage:_BusinessMessage:_BusinessEvent:_Event:Text) == "UPSERT"
               // Se o registro existe
               If !Empty(cValInt)
                  nOpcx := 4 // Update

                  cPrefixo := PadR(Separa(cValInt, '|')[3], TamSX3("E2_PREFIXO")[1])
                  cNumDoc  := PadR(Separa(cValInt, '|')[4], TamSX3("E2_NUM")[1])
                  cParcela := PadR(Separa(cValInt, '|')[5], TamSX3("E2_PARCELA")[1])
                  cTipoDoc := PadR(Separa(cValInt, '|')[6], TamSX3("E2_TIPO")[1])
                  cFornec  := PadR(Separa(cValInt, '|')[7], TamSX3("E2_FORNECE")[1])
                  cLoja    := PadR(Separa(cValInt, '|')[8], TamSX3("E2_LOJA")[1])
               Else
                  nOpcx := 3 // Insert

                  //Verifica se o Prefíxo do Título foi informado
                  If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_DocumentPrefix:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_DocumentPrefix:Text)
                     cPrefixo := PadR(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_DocumentPrefix:Text, TamSx3("E2_PREFIXO")[1])
                  ElseIf IsIntegTop() //Possui integração com o RM Solum
                     cPrefixo := PadR(GetNewPar("MV_SLMPREP", ""), TamSx3("E2_PREFIXO")[1])
                  EndIf

                  //Verifica se a parcela do Título foi informado
                  If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_DocumentParcel:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_DocumentParcel:Text)
                     cParcela := PadR(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_DocumentParcel:Text, TamSx3("E2_PARCELA")[1])
                  EndIf

                  //Verifica se o Tipo do Título foi informado
                  If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_DocumentTypeCode:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_DocumentTypeCode:Text)
                     cTipoDoc := PadR(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_DocumentTypeCode:Text, TamSx3("E2_TIPO")[1])
                  Else
                     lRet := .F.
                     cXmlRet := STR0015 //"Informe o Tipo do Título"
                     IIf(lLog, AdpLogEAI(5, "FINI050", cXMLRet, lRet), ConOut(STR0033))
                     Return {lRet, cXmlRet}
                  EndIf

                  //Obtém o Código Interno do Fornecedor
                  If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_VendorInternalId:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_VendorInternalId:Text)
                     aAux := IntForInt(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_VendorInternalId:Text, cMarca)
                     If !aAux[1]
                        lRet := aAux[1]
                        cXmlRet := aAux[2]
                        IIf(lLog, AdpLogEAI(5, "FINI050", cXMLRet, lRet), ConOut(STR0033))
                        Return {lRet, cXmlRet}
                     Else
                        cFornec := PadR(aAux[2][3], TamSx3("E2_FORNECE")[1])
                        cLoja := PadR(aAux[2][4], TamSx3("E2_LOJA")[1])
                     EndIf
                  EndIf

                  //Verifica se o Número do Título foi informado
                  If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_DocumentNumber:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_DocumentNumber:Text)
				  	  cNumDoc := Padr((AllTrim (oXml:_TOTVSMessage:_BusinessMessage:_BusinessContent:_DocumentNumber:Text)),(TamSX3("E2_NUM")[1]))

                     // Verifica se não possui numeração automática
                     If IsIntegTop() //Possui integração com o RM Solum
                        cNumDoc := GetNumSE2(cPrefixo, cFornec, cLoja)
                     EndIf
                  Else
                     lRet := .F.
                     cXmlRet := STR0014 //"Informe o Número do Título"
                     IIf(lLog, AdpLogEAI(5, "FINI050", cXMLRet, lRet), ConOut(STR0033))
                     Return {lRet, cXmlRet}
                  EndIf
               EndIf

               // Verifica se Natureza foi informada
               If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_FinancialNatureInternalId:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_FinancialNatureInternalId:Text)
                  cNatExt := oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_FinancialNatureInternalId:Text
                  aAux := F10GetInt(cNatExt, cMarca) //Adapter FINI010I

                  If aAux[1]
                     aAdd(aTit, {"E2_NATUREZ", PadR(aAux[2][3], TamSx3("E2_NATUREZ")[1]), Nil})
                  Else
                     lRet := .F.
                     cXmlRet := STR0016 + " -> " + cNatExt //"Natureza não encontrada no de/para."
                     IIf(lLog, AdpLogEAI(5, "FINI050", cXMLRet, lRet), ConOut(STR0033))
                     Return {lRet, cXmlRet}
                  EndIf
               Else // Utiliza o parâmetro MV_SLMNATP criado para a integração Protheus x RM Solum para
                    // as demais integrações quando o FinancialNatureInternalId não for informado
                  cNaturez := RTrim(GetNewPar("MV_SLMNATP", ""))

                  If !Empty(cNaturez)
                     aAdd(aTit, {"E2_NATUREZ", PadR(cNaturez, TamSx3("E2_NATUREZ")[1]), Nil})
                  Else
                     lRet := .F.
                     cXmlRet := STR0017 //"Natureza não informada. Verifique o parâmetro MV_SLMNATP."
                     IIf(lLog, AdpLogEAI(5, "FINI050", cXMLRet, lRet), ConOut(STR0033))
                     Return {lRet, cXmlRet}
                  EndIf
               EndIf

               //Verifica se a emissão do Título foi informada
               If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_IssueDate:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_IssueDate:Text)
                  aAdd(aTit, {"E2_EMISSAO", SToD(StrTran(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_IssueDate:Text,"-","")), Nil})
               EndIf

               //Verifica se o Vencimento do Título foi informado
               If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_DueDate:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_DueDate:Text)
                  dVenc := SToD(StrTran(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_DueDate:Text,"-",""))
                  aAdd(aTit, {"E2_VENCTO", dVenc, Nil})
               Else
                  lRet := .F.
                  cXmlRet := STR0019 //"Informe o Vencimento do Título."
                  IIf(lLog, AdpLogEAI(5, "FINI050", cXMLRet, lRet), ConOut(STR0033))
                  Return {lRet, cXmlRet}
               EndIf

               //Verifica se o Vencimento real do Título foi informado
               If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_RealDueDate:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_RealDueDate:Text)
                  dVencReal := Datavalida(SToD(StrTran(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_RealDueDate:Text,"-","")))
                  aAdd(aTit, {"E2_VENCREA", dVencReal, Nil})
               Else
                  dVencReal := Datavalida(SToD(StrTran(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_DueDate:Text,"-","")))
                  aAdd(aTit, {"E2_VENCREA", dVencReal, Nil})
               EndIf

               //Verifica se o Valor do Título foi informado
               If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_NetValue:Text") != "U" .And. If(Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_NetValue:Text), .F.,;
               			Val(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_NetValue:Text) > 0)	 
                  aAdd(aTit, {"E2_VALOR", Val(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_NetValue:Text), Nil})
                  aAdd(aTit, {"E2_VLCRUZ", Val(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_NetValue:Text), Nil})
               Else
                  lRet := .F.
                  cXmlRet := STR0020 //"Informe o Valor do Título."
                  IIf(lLog, AdpLogEAI(5, "FINI050", cXMLRet, lRet), ConOut(STR0033))
                  Return {lRet, cXmlRet}
               EndIf

               // Histórico
               If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Observation:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Observation:Text)
                  aAdd(aTit, {"E2_HIST", oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Observation:Text, NIL})
               Endif

               //Verifica se a origem foi informada
               If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Origin:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Origin:Text)
                  aAdd(aTit, {"E2_ORIGEM", oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Origin:Text, Nil})
               Else
                  aAdd(aTit, {"E2_ORIGEM", "FINI050", Nil})
               EndIf

               //Verifica se amoeda foi informada
               If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_CurrencyInternalId:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_CurrencyInternalId:Text)
                  aAux := IntMoeInt(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_CurrencyInternalId:Text, cMarca) //Adapter CTBI140
                  If !aAux[1]
                     lRet := aAux[1]
                     cXmlRet := aAux[2]
                     IIf(lLog, AdpLogEAI(5, "FINI040", cXMLRet, lRet), ConOut(STR0006))
                     Return {lRet, cXmlRet}
                  Else
                     aAdd(aTit, {"E2_MOEDA", Val(aAux[2][3]), Nil})
                  EndIf
               Else
                  aAdd(aTit, {"E2_MOEDA", 1, Nil})
               EndIf
               
              //Código do Banco do Fornecedor
				If XmlChildEx(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent, "_BANKCODE") <> Nil
			     	If SE2->( FieldPos("E2_FORBCO") ) > 0
			          	cForBco := PADL(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_BankCode:Text,TamSX3("E2_FORBCO")[1]," ")
			       	aAdd(aTit, {"E2_FORBCO", cForBco , Nil})
					EndIf
			   	EndIf
			   	
			   	//Agência Bancária do Fornecedor
				If XmlChildEx(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent, "_BANKBRANCH") <> Nil
					If SE2->(FieldPos("E2_FORAGE")) > 0
						cForAge := PADL(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_BankBranch:Text,TamSX3("E2_FORAGE")[1]," ")
						aAdd(aTit, {"E2_FORAGE", cForAge , Nil})
					EndIf	              
				EndIf
				
			   	//Conta Bancária do Fornecedor
				If XmlChildEx(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent, "_CHECKINGACCOUNTNUMBER") <> Nil
					If SE2->(FieldPos("E2_FORCTA")) > 0
						cForCta := PADL(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_CheckingAccountNumber:Text,TamSX3("E2_FORCTA")[1]," ")
						aAdd(aTit, {"E2_FORCTA", cForCta , Nil})
					EndIf
				EndIf
				
				//Dígito Verificador da Agência Bancária do Fornecedor
				If XmlChildEx(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent, "_BRANCHKEY") <> Nil
					If SE2->(FieldPos("E2_FAGEDV")) > 0
						cFAgeDv := PADL(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_BranchKey:Text,TamSX3("E2_FAGEDV")[1]," ")
						aAdd(aTit, {"E2_FAGEDV", cFAgeDv , Nil})
					EndIf
				EndIf
				
				//Dígito Verificador da Conta Bancária do Fornecedor
				If XmlChildEx(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent, "_CHECKINGACCOUNTNUMBERKEY") <> Nil
					If SE2->(FieldPos("E2_FCTADV")) > 0
						cFCtaDv := PADL(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_CheckingAccountNumberKey:Text, TamSX3("E2_FCTADV")[1], " ")
						aAdd(aTit, {"E2_FCTADV", cFCtaDv , Nil})
					EndIf
				EndIf            

               //Busca as informações bancárias do parâmetro MV_CXFIN quando for título antecipado
               If cTipoDoc $ MVPAGANT
                  // carrega o banco/agencia/conta padrão do parametro MV_CXFIN
                  aBcoDefault := xCxFina()

                  aAdd(aTit, {"AUTBANCO",   aBcoDefault[1], Nil})
                  aAdd(aTit, {"AUTAGENCIA", aBcoDefault[2], Nil})
                  aAdd(aTit, {"AUTCONTA",   aBcoDefault[3], Nil})

                  SA6->(DbSetOrder(1)) // A6_FILIAL+A6_COD+A6_AGENCIA+A6_NUMCON

                  If SA6->(dbSeek(xFilial("SA6") + PADR(aBcoDefault[1], TamSX3("A6_COD")[1]) + PADR(aBcoDefault[2], TamSX3("A6_AGENCIA")[1]) + PADR(aBcoDefault[3], TamSX3("A6_NUMCON")[1])))
                     //Caso tenha moeda no array de título substituir pela moeda do banco
                     nCount := aScan(aTit, {|x| x[1] == "E2_MOEDA"})
                     If nCount > 0
                        aTit[nCount][2] := SA6->A6_MOEDA
                     Else
                        aAdd(aTit, {"E2_MOEDA", SA6->A6_MOEDA, Nil})
                     EndIf
                  Else
                     lRet := .F.
                     cXmlRet := STR0021 //"Banco não encontrado. Verifique o parâmetro MV_CXFIN."
                     IIf(lLog, AdpLogEAI(5, "FINI050", cXMLRet, lRet), ConOut(STR0033))
                     Return {lRet, cXmlRet}
                  EndIf
               EndIf

               //Possui rateio
               If Type("oXml:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ApportionmentDistribution:_Apportionment") != "U"
                  //Se não for Array
                  If Type("oXml:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ApportionmentDistribution:_Apportionment") != "A"
                     //Transforma em array
                     XmlNode2Arr(oXml:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ApportionmentDistribution:_Apportionment,"_Apportionment")
                  EndIf

                  For nCount := 1 To Len(oXml:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ApportionmentDistribution:_Apportionment)
                     // Atualiza o objeto com a posição atual
                     oXmlAux := oXml:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ApportionmentDistribution:_Apportionment[nCount]

                     // Se possui Centro de Custo Informado
                     If Type("oXmlAux:_CostCenterInternalId:Text") != "U" .And. !Empty(oXmlAux:_CostCenterInternalId:Text)
                        // Obtém a chave interna do Centro de Custo
                        aAux := IntCusInt(oXmlAux:_CostCenterInternalId:Text, cMarca)
                        If !aAux[1]
                           lRet := .F.
                           cXmlRet := aAux[2] + STR0022 + cNumDoc + "." //" Título "
                           IIf(lLog, AdpLogEAI(5, "FINI050", cXMLRet, lRet), ConOut(STR0033))
                           Return {lRet, cXmlRet}
                        EndIf

                        // Se possui valor informado
                        If Type("oXmlAux:_Value:Text") != "U" .And. !Empty(oXmlAux:_Value:Text)
                           // Se já existe o centro de custo somar os valores
                           If (nCont := aScan(aRatCC, {|x| RTrim(x[3][2]) == RTrim(aAux[2][3])})) > 0
                              aRatCC[nCont][2][2] := aRatCC[nCont][2][2] + Val(oXmlAux:_Value:Text)
                              aRatCC[nCont][1][2] := Round(aRatCC[nCont][2][2] * 100 / Val(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_NetValue:Text), 2)
                           Else
                              aAdd(aRatAux, {"CTJ_PERCEN", Round(Val(oXmlAux:_Value:Text) * 100 / Val(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_NetValue:Text), 2), Nil})
                              aAdd(aRatAux, {"CTJ_VALOR",  Val(oXmlAux:_Value:Text),                                                                                            Nil})
                              aAdd(aRatAux, {"CTJ_CCD",    PadR(aAux[2][3], TamSX3("CTJ_CCD")[1]),                                                                              Nil})
                              aAdd(aRatAux, {"CTJ_DESC",   "TIT. A PAGAR " + cNumDoc,                                                                                           Nil})
                              aAdd(aRatCC, aRatAux)
                              aRatAux := {}
                           EndIf
                        Else
                           lRet := .F.
                           cXmlRet := STR0023 + cNumDoc //"Valor do rateio inválido para o título "
                           IIf(lLog, AdpLogEAI(5, "FINI050", cXMLRet, lRet), ConOut(STR0033))
                           Return {lRet, cXmlRet}
                        EndIf
                     EndIf

                     // Se possui projeto informado
                     If Type("oXmlAux:_ProjectInternalId:Text") != "U" .And. !Empty(oXmlAux:_ProjectInternalId:Text)
                        // Verifica se o código do projeto é válido (retorno .T. or .F.)
                        aAux := IntPrjInt(oXmlAux:_ProjectInternalId:Text, cMarca) //Empresa/Filial/Projeto
                        If !aAux[1]
                           lRet := .F.
                           cXmlRet := aAux[2] + STR0022 + cNumDoc //" Título "
                           IIf(lLog, AdpLogEAI(5, "FINI050", cXMLRet, lRet), ConOut(STR0033))
                           Return {lRet, cXmlRet}
                        Else
                           xAux := aAux[2][3]
                        EndIf

                        If Type("oXmlAux:_TaskInternalId:Text") != "U" .And. !Empty(oXmlAux:_TaskInternalId:Text)
                           aAux := IntTrfInt(oXmlAux:_TaskInternalId:Text, cMarca) //Empresa/Filial/Projeto/Revisao/Tarefa
                           If !aAux[1]
                              lRet := .F.
                              cXmlRet := aAux[2] + STR0022 + cNumDoc //" Título "
                              IIf(lLog, AdpLogEAI(5, "FINI050", cXMLRet, lRet), ConOut(STR0033))
                              Return {lRet, cXmlRet}
                           Else
                              cTarefa := PadR(aAux[2][5], TamSX3("AFR_TAREFA")[1])
                           EndIf
                        ElseIf cTipoDoc $ MVPAGANT
                           // No Adiantamento não é informada uma tarefa, só Projeto.
                           // Aqui se obtém a primeira Tarefa do Projeto informado.
                           AF9->(DbSetOrder(5)) // AF9_FILIAL + AF9_PROJET + AF9_TAREFA

                           If AF9->(dbSeek(xFilial("AF9") + PadR(xAux, TamSX3("AF9_PROJET")[1])))
                              cTarefa := AF9->AF9_TAREFA
                           Else
                              lRet := .F.
                              cXmlRet := STR0024 //"Não existe Tarefa para o Projeto informado."
                              IIf(lLog, AdpLogEAI(5, "FINI050", cXMLRet, lRet), ConOut(STR0033))
                              Return {lRet, cXmlRet}
                           EndIf
                        EndIf

                        // Se possui valor informado
                        If Type("oXmlAux:_Value:Text") != "U" .And. !Empty(oXmlAux:_Value:Text)
                           // Se já existe o projeto/tarefa somar os valores
                           If (nCont := aScan(aRatPrj, {|x| RTrim(x[1][2]) == RTrim(xAux) .And. RTrim(x[2][2]) == RTrim(cTarefa)})) > 0
                              aRatPrj[nCont][4][2] := aRatPrj[nCont][4][2] + Val(oXmlAux:_Value:Text)
                           Else
                              aAdd(aRatAux, {"AFR_PROJET", PadR(xAux, TamSX3("AF9_PROJET")[1]),  Nil})
                              aAdd(aRatAux, {"AFR_TAREFA", cTarefa,                              Nil})
                              aAdd(aRatAux, {"AFR_TIPOD",  PadR("0004", TamSx3("AFR_TIPOD")[1]), Nil})
                              aAdd(aRatAux, {"AFR_VALOR1", Val(oXmlAux:_Value:Text),             Nil})
                              aAdd(aRatAux, {"AFR_REVISA", StrZero(1, TamSX3("AFR_REVISA")[1]),  Nil})
                              aAdd(aRatAux, {"AFR_PREFIX", cPrefixo,                             Nil})
                              aAdd(aRatAux, {"AFR_NUM",    cNumDoc,                              Nil})
                              aAdd(aRatAux, {"AFR_PARCEL", cParcela,                             Nil})
                              aAdd(aRatAux, {"AFR_TIPO",   cTipoDoc,                             Nil})
                              aAdd(aRatAux, {"AFR_FORNEC", cFornec,                              Nil})
                              aAdd(aRatAux, {"AFR_LOJA",   cLoja,                                Nil})
                              aAdd(aRatAux, {"AFR_DATA",   dVenc,                                Nil})
                              aAdd(aRatAux, {"AFR_VENREA", dVencReal,                            Nil})
                              aAdd(aRatPrj, aRatAux)
                              aRatAux := {}
                           EndIf
                        Else
                           lRet := .F.
                           cXmlRet := STR0023 + cNumDoc //"Valor do rateio inválido para o título "
                           IIf(lLog, AdpLogEAI(5, "FINI050", cXMLRet, lRet), ConOut(STR0033))
                           Return {lRet, cXmlRet}
                        EndIf
                     EndIf
                  Next nCount
               EndIf

               aAdd(aTit, {"E2_PREFIXO", cPrefixo,  Nil})
               aAdd(aTit, {"E2_NUM",     cNumDoc,   Nil})
               aAdd(aTit, {"E2_PARCELA", cParcela,  Nil})
               aAdd(aTit, {"E2_TIPO",    cTipoDoc,  Nil})
               aAdd(aTit, {"E2_FORNECE", cFornec,   Nil})
               aAdd(aTit, {"E2_LOJA",    cLoja,     Nil})

               // Se há rateio por Centro de Custo
               If !Empty(aRatCC)
                  aAdd(aTit, {"E2_RATEIO", "S", Nil})
               EndIf

               // Inclui o array de rateio por Projeto/Tarefa no array do títulos
               If !Empty(aRatPrj)
                  aAdd(aTit, {"E2_PROJPMS", "2",     Nil})
                  aAdd(aTit, {"AUTRATAFR",  aRatPrj, Nil})
               EndIf
            ElseIf Upper(oXML:_TOTVSMessage:_BusinessMessage:_BusinessEvent:_Event:Text) == "DELETE"
               // Se o registro existe
               If !Empty(cValInt)
                  nOpcx := 5 // Delete
                  cPrefixo := PadR(Separa(cValInt, '|')[3], TamSX3("E2_PREFIXO")[1])
                  cNumDoc  := PadR(Separa(cValInt, '|')[4], TamSX3("E2_NUM")[1])
                  cParcela := PadR(Separa(cValInt, '|')[5], TamSX3("E2_PARCELA")[1])
                  cTipoDoc := PadR(Separa(cValInt, '|')[6], TamSX3("E2_TIPO")[1])
                  cFornec  := PadR(Separa(cValInt, '|')[7], TamSX3("E2_FORNECE")[1])
                  cLoja    := PadR(Separa(cValInt, '|')[8], TamSX3("E2_LOJA")[1])

                  aAdd(aTit, {"E2_PREFIXO", cPrefixo, Nil})
                  aAdd(aTit, {"E2_NUM",     cNumDoc,  Nil})
                  aAdd(aTit, {"E2_PARCELA", cParcela, Nil})
                  aAdd(aTit, {"E2_TIPO",    cTipoDoc, Nil})
                  aAdd(aTit, {"E2_FORNECE", cFornec,  Nil})
                  aAdd(aTit, {"E2_LOJA",    cLoja,    Nil})
               Else
                  lRet := .F.
                  cXmlRet := STR0025 //"O Título a ser excluído não foi encontrado na base Protheus!"
                  IIf(lLog, AdpLogEAI(5, "FINI050", cXMLRet, lRet), ConOut(STR0033))
                  Return {lRet, cXmlRet}
               EndIf
            Else
               lRet := .F.
               cXmlRet := STR0026 //"O evento informado é inválido."
               IIf(lLog, AdpLogEAI(5, "FINI050", cXMLRet, lRet), ConOut(STR0033))
               Return {lRet, cXmlRet}
            EndIf

            cValInt := cEmpAnt + '|' + RTrim(xFilial(cAlias)) + '|' + RTrim(cPrefixo) + '|' + RTrim(cNumDoc) + '|' + RTrim(cParcela) + '|' + RTrim(cTipoDoc) + '|' + RTrim(cFornec) + '|' + RTrim(cLoja)

            If lLog
               AdpLogEAI(3, "aTit: ", aTit)
               AdpLogEAI(3, "aRatCC: ", aRatCC)
               AdpLogEAI(3, "cValInt: ", cValInt)
               AdpLogEAI(3, "cValExt: ", cValExt)
               AdpLogEAI(4, nOpcx)
            Else
               ConOut(STR0033)
            EndIf

			If ExistBlock("F050E2")
				aRetPe := ExecBlock("F050E2",.F.,.F.,{aTit,aRatCC})
				If ValType(aRetPe) == "A" .And. Len(aRetPe) > 0
					If ValType(aRetPe[1]) == "A"
						aTit := aClone(aRetPe[1])
					EndIf
					If ValType(aRetPe[2]) == "A"
						aRatCC	:= aClone(aRetPe[2])
					EndIf
				EndIf
			EndIf

            MsExecAuto({|x,y,z,a,b,c,d,e,f| FINA050(x,y,z,a,b,c,d,e,f)}, aTit, nOpcx, nOpcx, /*bExecuta*/, /*aDadosBco*/, /*lExibeLanc*/, /*lOnline*/, aRatCC, /*aTitPrv*/)

            // Se houve erros no processamento do MSExecAuto
            If lMsErroAuto
               aErroAuto := GetAutoGRLog()

               cXMLRet := "<![CDATA["
               For nI := 1 To Len(aErroAuto)
                  cXMLRet += aErroAuto[nI] + CRLF
               Next nI
               cXMLRet += "]]>"

               lRet := .F.
            Else
               If nOpcx != 5 // Se o evento é diferente de delete
					// Grava o registro na tabela XXF (de/para)
					CFGA070Mnt(cMarca, cAlias, cField, cValExt, cValInt, .F., 1)
                  
					// Monta o XML de retorno
					cXMLRet := "<ListOfInternalId>"
					cXMLRet +=    "<InternalId>"
					cXMLRet +=       "<Name>AccountPayableDocumentInternalId</Name>"
					cXMLRet +=       "<Origin>" + cValExt + "</Origin>"
					cXmlRet +=       "<Destination>" + cValInt + "</Destination>"
					cXMLRet +=    "</InternalId>"
					cXMLRet += "</ListOfInternalId>"
               Else
                  // Exclui o registro na tabela XXF (de/para)
                  CFGA070Mnt(cMarca, cAlias, cField, cValExt, cValInt, .T., 1)
               EndIf

            EndIf
         Else
            lRet    := .F.
            cXmlRet := STR0007 //"Erro no parser!"
            Return {lRet, cXmlRet}
         EndIf
      ElseIf cTypeMessage == EAI_MESSAGE_RESPONSE
         //Faz o parser do XML de retorno em um objeto
         oXML := xmlParser(cXML, "_", @cError, @cWarning)

         // Se não houve erros na resposta
         If Upper(oXML:_TOTVSMessage:_ResponseMessage:_ProcessingInformation:_Status:Text) == "OK"
			if Upper(oXml:_TOTVSMessage:_ResponseMessage:_ReceivedMessage:_Event:Text) == "UPSERT"
	            // Verifica se a marca foi informada
	            If Type("oXML:_TOTVSMessage:_MessageInformation:_Product:_name:Text") != "U" .And. !Empty(oXml:_TOTVSMessage:_MessageInformation:_Product:_name:Text)
	               cProduct := oXml:_TOTVSMessage:_MessageInformation:_Product:_name:Text
	            Else
	               lRet := .F.
	               cXmlRet := STR0027 //"Erro no retorno. A tag Product é obrigatória!"
	               IIf(lLog, AdpLogEAI(5, "FINI050", cXMLRet, lRet), ConOut(STR0033))
	               Return {lRet, cXmlRet}
	            EndIf
	
	            // Se não for array
	            If Type("oXML:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId") != "A"
	               // Transforma em array
	               XmlNode2Arr(oXML:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId, "_InternalId")
	            EndIf
	
	            For nI := 1 To Len(oXML:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId)
	               //Array para armazenar os valores de retorno para gravar no de/para onde:
	               //[1] Armazena o Origin
	               //[2] Armazena o Destination
	               aAdd(aDePara,Array(2))
	
	               //Verifica se o InternalId foi informado
	               If Type("oXML:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId[" + Str(nI) + "]:_Origin:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId[nI]:_Origin:Text)
	                  aDePara[nI][1] := oXML:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId[nI]:_Origin:Text
	               Else
	                  lRet := .F.
	                  cXmlRet := STR0028 //"Erro no retorno. A tag Origin é obrigatório!"
	                  IIf(lLog, AdpLogEAI(5, "FINI050", cXMLRet, lRet), ConOut(STR0033))
	                  Return {lRet, cXmlRet}
	               EndIf
	
	               //Verifica se o código externo foi informado
	               If Type("oXML:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId[" + Str(nI) + "]:_Destination:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId[nI]:_Destination:Text)
	                  aDePara[nI][2] := oXML:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId[nI]:_Destination:Text
	               Else
	                  lRet := .F.
	                  cXmlRet := STR0029 //"Erro no retorno. A tag Destination é obrigatória!"
	                  IIf(lLog, AdpLogEAI(5, "FINI050", cXMLRet, lRet), ConOut(STR0033))
	                  Return {lRet, cXmlRet}
	               EndIf
	
	               //Envia os valores de InternalId e ExternalId para o Log
	               If lLog
	                  AdpLogEAI(3, "cValInt" + Str(nI) + ": ", aDePara[nI][1]) // InternalId
	                  AdpLogEAI(3, "cValExt" + Str(nI) + ": ", aDePara[nI][2]) // ExternalId
	               Else
	                  ConOut(STR0033)
	               EndIf
	
	               nCont++
	            Next nI
	
	            //Obtém a mensagem original enviada
	            If Type("oXML:_TOTVSMessage:_ResponseMessage:_ReceivedMessage:_MessageContent:Text") != "U" .And. !Empty(oXml:_TOTVSMessage:_ResponseMessage:_ReceivedMessage:_MessageContent:Text)
	               cXML := oXml:_TOTVSMessage:_ResponseMessage:_ReceivedMessage:_MessageContent:Text
	            Else
	               lRet := .F.
	               cXmlRet := STR0030 //"Conteúdo da tag MessageContent inválido ou vazio!"
	               IIf(lLog, AdpLogEAI(5, "FINI050", cXMLRet, lRet), ConOut(STR0033))
	               Return {lRet, cXmlRet}
	            EndIf
	
	            //Faz o parse do XML em um objeto
	            oXML := XmlParser(cXML, "_", @cError, @cWarning)
	
	            //Se não houve erros no parse
	            If oXML != Nil .And. Empty(cError) .And. Empty(cWarning)
	               //Loop para manipular os InternalId no de/para
	               For nI := 1 To nCont
	                  If Upper(oXML:_TOTVSMessage:_BusinessMessage:_BusinessEvent:_Event:Text) == "UPSERT"
	                     //Insere / Atualiza o registro na tabela XXF (de/para)
	                     CFGA070Mnt(cProduct, cAlias, cField, aDePara[nI][2], aDePara[nI][1], .F., 1)
	                  ElseIf Upper(oXML:_TOTVSMessage:_BusinessMessage:_BusinessEvent:_Event:Text) == "DELETE"
	                     //Exclui o registro na tabela XXF (de/para)
	                     CFGA070Mnt(cProduct, cAlias, cField, aDePara[nI][2], aDePara[nI][1], .T., 1)
	                  Else
	                     lRet := .F.
	                     cXmlRet := STR0031 //"Conteúdo da tag Event do retorno inválido!"
	                  EndIf
	               Next nI
	            Else
	               lRet := .F.
	               cXmlRet := STR0032 //"Erro no parser do retorno!"
	               IIf(lLog, AdpLogEAI(5, "FINI050", cXMLRet, lRet), ConOut(STR0033))
	               Return {lRet, cXmlRet}
	            EndIf
			EndIf
         Else
            //Se não for array
            If Type("oXML:_TOTVSMessage:_ResponseMessage:_ProcessingInformation:_ListOfMessages:_Message") != "A"
               //Transforma em array
               XmlNode2Arr(oXML:_TOTVSMessage:_ResponseMessage:_ProcessingInformation:_ListOfMessages:_Message, "_Message")
            EndIf

            //Percorre o array para obter os erros gerados
            For nI := 1 To Len(oXML:_TOTVSMessage:_ResponseMessage:_ProcessingInformation:_ListOfMessages:_Message)
               cError := oXML:_TOTVSMessage:_ResponseMessage:_ProcessingInformation:_ListOfMessages:_Message[nI]:Text + CRLF
            Next nI

            lRet := .F.
            cXmlRet := cError
         EndIf
      ElseIf cTypeMessage == EAI_MESSAGE_WHOIS
         cXMLRet += '1.000|2.000|2.001' //FINI050T
      Endif
   ElseIf nTypeTrans == TRANS_SEND
   
		cValInt := cEmpAnt + "|" + RTrim(xFilial('SE2')) + '|' + RTrim(SE2->E2_PREFIXO) + '|' + RTrim(SE2->E2_NUM) + '|' + RTrim(SE2->E2_PARCELA) + '|' + RTrim(SE2->E2_TIPO) + '|' + RTrim(SE2->E2_FORNECE) + '|' + RTrim(SE2->E2_LOJA)
   
      //Verica operação realizada
      If lLog
         Do Case
            Case Inclui
               AdpLogEAI(4, 3)
            Case Altera
               AdpLogEAI(4, 4)
            OtherWise
               AdpLogEAI(4, 5)
         EndCase
      Else
         ConOut(STR0033)
      EndIf

      If !Inclui .And. !Altera
         cEvent := 'delete' //Exclusão         
         CFGA070Mnt(, cAlias, cField,, cValInt, .T.) // excluindo da XXF        
      EndIf

      cXMLRet := '<BusinessEvent>'
      cXMLRet +=    '<Entity>AccountPayableDocument</Entity>'
      cXMLRet +=    '<Event>' + cEvent + '</Event>'
      cXMLRet +=    '<Identification>'
      cXMLRet +=       '<key name="InternalId">' + cValInt + '</key>'
      cXMLRet +=    '</Identification>'
      cXMLRet += '</BusinessEvent>'
      cXMLRet += '<BusinessContent>'
      cXMLRet +=    '<InternalId>' + cValInt + '</InternalId>'
      cXMLRet +=    '<CompanyId>' + cEmpAnt + '</CompanyId>'
      cXMLRet +=    '<BranchId>' + RTrim(xFilial('SE2')) + '</BranchId>'
      cXMLRet +=    '<CompanyInternalId>' + cEmpAnt + '|' + RTrim(xFilial('SE2')) + '</CompanyInternalId>'
      cXMLRet +=    '<DocumentPrefix>' + RTrim(SE2->E2_PREFIXO) + '</DocumentPrefix>'
      cXMLRet +=    '<DocumentNumber>' + RTrim(SE2->E2_NUM) + '</DocumentNumber>'
      cXMLRet +=    '<DocumentParcel>' + RTrim(SE2->E2_PARCELA) + '</DocumentParcel>'
      cXMLRet +=    '<DocumentTypeCode>' + RTrim(SE2->E2_TIPO) + '</DocumentTypeCode>'
      cXMLRet +=    '<IssueDate>' + Transform(DTOS(SE2->E2_EMISSAO),"@R 9999-99-99") + '</IssueDate>'
      cXMLRet +=    '<DueDate>' + Transform(DTOS(SE2->E2_VENCTO),"@R 9999-99-99") + '</DueDate>'
      cXMLRet +=    '<RealDueDate>' + Transform(DTOS(SE2->E2_VENCREA),"@R 9999-99-99") + '</RealDueDate>'
      If Empty(SE2->E2_FORNECE)
         cXMLRet += '<VendorCode/>'
         cXMLRet += '<StoreId/>'
         cXmlRet += '<VendorInternalId/>'
      Else
         cXMLRet += '<VendorCode>' + RTrim(SE2->E2_FORNECE) + '</VendorCode>'
         cXMLRet += '<StoreId>' + RTrim(SE2->E2_LOJA) + '</StoreId>'
         cXmlRet += '<VendorInternalId>' + IntForExt(, , SE2->E2_FORNECE, SE2->E2_LOJA, )[2] + '</VendorInternalId>' //Adapter MATI020
      EndIf
      cXMLRet +=    '<NetValue>' + RTrim(CValToChar(SE2->E2_VALOR)) + '</NetValue>'
      cXMLRet +=    '<GrossValue>' + RTrim(CValToChar(SE2->E2_VALOR)) + '</GrossValue>'//possui o valor original do titulo
      If Empty(SE2->E2_MOEDA)
         cXMLRet += '<CurrencyCode/>'
         cXmlRet += '<CurrencyInternalId/>'
      Else
         cXMLRet += '<CurrencyCode>' + PadL(SE2->E2_MOEDA, 2, '0') + '</CurrencyCode>'
         cXmlRet += '<CurrencyInternalId>' + IntMoeExt(, , PadL(SE2->E2_MOEDA, 2, '0'), )[2] + '</CurrencyInternalId>' //Adapter CTBI140
      EndIf
      If Empty(SE2->E2_TXMOEDA)
         cXMLRet += '<CurrencyRate/>'
      Else
         cXMLRet += '<CurrencyRate>' + RTrim(cValToChar(SE2->E2_TXMOEDA)) + '</CurrencyRate>'
      EndIf

      If Inclui .Or. Altera
         // Integração com o TOTVS Obras e Projetos
         If IsIntegTop() //Possui integração com o RM Solum
            aRateio := RatCAP(SE2->E2_FILIAL + SE2->E2_PREFIXO + SE2->E2_NUM + SE2->E2_PARCELA + SE2->E2_TIPO + SE2->E2_FORNECE + SE2->E2_LOJA)

            If !Empty(aRateio)
               cXMLRet += '<ApportionmentDistribution>'

               For nI := 1 To Len(aRateio)
                  cXMLRet +=   '<Apportionment>'
                  cXMLRet +=      '<CostCenterCode>' + RTrim(IIf(!Empty(AllTrim(aRateio[nI][1])), aRateio[nI][1], SE2->E2_CCD)) + '</CostCenterCode>'
                  cXMLRet +=      '<CostCenterInternalId>' + IIf(!Empty(AllTrim(aRateio[nI][1])), IntCusExt(, , aRateio[nI][1])[2], IntCusExt(, , SE2->E2_CCD)[2]) + '</CostCenterInternalId>' //Adapter CTBI030
                  cXMLRet +=      '<ProjectInternalId>' + IIf(!Empty(AllTrim(aRateio[nI][6])), IntPrjExt(, , aRateio[nI][6])[2], '') + '</ProjectInternalId>' //Adapter PMSI200
                  cXMLRet +=      '<TaskInternalId>' + IIf(!Empty(AllTrim(aRateio[nI][7])), IntTrfExt(, , aRateio[nI][6], '0001', aRateio[nI][7])[2], '') + '</TaskInternalId>' //Adapter PMSI203
                  If !Empty(aRateio[nI][8])
                     cXMLRet +=      '<Value>' + RTrim(cValToChar(aRateio[nI][8])) + '</Value>'
                  Else
                     cXMLRet +=      '<Value>' + RTrim(cValToChar(aRateio[nI][5] * SE2->E2_VALOR / 100)) + '</Value>'
                  EndIf
                  cXMLRet +=   '</Apportionment>'
               Next nI

               cXMLRet += '</ApportionmentDistribution>'
            EndIf
         Else
            //Rateio por Centro de Custo
            CV4->(dbSetOrder(1)) // CV4_FILIAL+DTOS(CV4_DTSEQ)+CV4_SEQUEN

            If CV4->(dbSeek(AllTrim(SE2->E2_ARQRAT)))
               cXmlRet += '<ApportionmentDistribution>'
               While CV4->(!Eof()) .And. CV4->CV4_FILIAL+DTOS(CV4->CV4_DTSEQ)+CV4->CV4_SEQUEN == AllTrim(SE2->E2_ARQRAT)
                  cXmlRet += '<Apportionment>'
                  cXmlRet +=    '<CostCenterCode>' + RTrim(CV4->CV4_CCD) + '</CostCenterCode>' //Adapter FINI010I
                  cXmlRet +=    '<CostCenterInternalId>' + IntCusExt(, , CV4->CV4_CCD)[2] + '</CostCenterInternalId>'
                  cXmlRet +=    '<Value>' + RTrim(cValToChar(CV4->CV4_VALOR)) + '</Value>'
                  cXmlRet += '</Apportionment>'
                  CV4->(DbSkip())
               EndDo
               cXmlRet += '</ApportionmentDistribution>'
            EndIf
         EndIf
      EndIf

      cXMLRet +=    '<Observation>' + RTrim(SE2->E2_HIST) + '</Observation>'
      cXMLRet +=    '<Origin>' + RTrim(SE2->E2_ORIGEM) + '</Origin>'
      If Empty(SE2->E2_NATUREZ)
         cXmlRet += '<FinancialNatureInternalId/>'
      Else
         cXMLRet += '<FinancialNatureInternalId>' + F10MontInt(, SE2->E2_NATUREZ) + '</FinancialNatureInternalId>' //Adapter FINI010I
      EndIf
      If SE2->(FieldPos("E2_FORBCO")) > 0
      	  cXMLRet += '<BankCode>'   + SE2->E2_FORBCO	+ '</BankCode>'
      Endif
      If SE2->(FieldPos("E2_FORAGE")) > 0
      	  cXMLRet += '<BankBranch>'	+ SE2->E2_FORAGE	+ '</BankBranch>'
      Endif
      If SE2->(FieldPos("E2_FAGEDV")) > 0
      	  cXMLRet += '<BranchKey>'	+ SE2->E2_FAGEDV	+ '</BranchKey>'
      Endif
      If SE2->(FieldPos("E2_FORCTA")) > 0
      	  cXMLRet += '<CheckingAccountNumber>'	+ SE2->E2_FORCTA	+ '</CheckingAccountNumber>'
      Endif
      If SE2->(FieldPos("E2_FCTADV")) > 0
      	  cXMLRet += '<CheckingAccountNumberKey>'	+ SE2->E2_FCTADV	+ '</CheckingAccountNumberKey>'
      Endif         
      cXMLRet += '</BusinessContent>'
   EndIf

   IIf(lLog, AdpLogEAI(5, "FINI050", cXMLRet, lRet), ConOut(STR0033))
Return {lRet, cXMLRet}

//-------------------------------------------------------------------
/*/{Protheus.doc} RatCAP
Recebe a chave de busca do Titulo à Pagar e monta o rateio.

@author  Leandro Luiz da Cruz
@version P11
@since   20/03/2013

@return aResult

@obs Alterar também o fonte FINI050T
/*/
//-------------------------------------------------------------------
Static Function RatCAP(cChave)
   Local aResult  := {}
   Local aPrjtTrf := {}
   Local aCntrCst := {}
   Local nI       := 0

   AFR->(dbSetOrder(2)) // Rateio por Projeto/Tarefa - AFR_FILIAL+AFR_PREFIX+AFR_NUM+AFR_PARCEL+AFR_TIPO+AFR_FORNEC+AFR_LOJA+AFR_PROJET+AFR_REVISA+AFR_TAREFA
   CV4->(dbSetOrder(1)) // Rateios por Centro de Custo - CV4_FILIAL+DTOS(CV4_DTSEQ)+CV4_SEQUEN

   //Povoa o array de Projeto
   If AFR->(dbSeek(cChave))
      While !AFR->(Eof()) .And. cChave == AFR->AFR_FILIAL + AFR->AFR_PREFIX + AFR->AFR_NUM + AFR->AFR_PARCEL + AFR->AFR_TIPO + AFR->AFR_FORNEC + AFR->AFR_LOJA
         aAdd(aPrjtTrf, Array(4))
         nI++
         aPrjtTrf[nI][1] := AFR->AFR_PROJET
         aPrjtTrf[nI][2] := Nil
         aPrjtTrf[nI][3] := AFR->AFR_TAREFA
         aPrjtTrf[nI][4] := AFR->AFR_VALOR1
         AFR->(dbSkip())
      EndDo
   EndIf

   nI := 0
   cChave := AllTrim(SE2->E2_ARQRAT)

   //Povoa o array de Centro de Custo
   If Upper(SE2->E2_RATEIO) == "S" //Possui rateio de centro de custo
      If CV4->(dbSeek(cChave))
         While CV4->(!Eof()) .And. CV4->CV4_FILIAL+DTOS(CV4->CV4_DTSEQ)+CV4->CV4_SEQUEN == cChave

            aAdd(aCntrCst, Array(5))
            nI++
            aCntrCst[nI][1] := CV4->CV4_CCD
            aCntrCst[nI][2] := CV4->CV4_DEBITO
            aCntrCst[nI][3] := CV4->CV4_ITEMD
            aCntrCst[nI][4] := Nil
            aCntrCst[nI][5] := CV4->CV4_PERCEN
            CV4->(dbSkip())
         EndDo
      EndIf
   EndIf

   aResult := IntRatPrjCC(aCntrCst, aPrjtTrf)
Return aResult

//-------------------------------------------------------------------
/*/{Protheus.doc} IntTPgInt
Recebe um InternalID e retorna o código do Título a Pagar.

@param   cInternalID InternalID recebido na mensagem.
@param   cRefer      Produto que enviou a mensagem
@param   cVersao     Versão da mensagem única (Default 2.000)

@author  Mateus Gustavo de Freitas e Silva
@version P11
@since   08/10/2013
@return  aResult Array contendo no primeiro parâmetro uma variável
lógica indicando se o registro foi encontrado no de/para.
No segundo parâmetro uma variável array com a empresa,
filial, prefixo, número do título, parcela, tipo, fornecedor
e loja.

@sample  IntTrInt("01|99", "RM") irá retornar
{.T., {'01', '01', 'TIT', '000000099', '01', 'NF', '00001', '01'}}
/*/
//-------------------------------------------------------------------
Function IntTPgInt(cInternalID, cRefer, cVersao)
   Local   aResult  := {}
   Local   aTemp    := {}
   Local   cTemp    := ''
   Local   cAlias   := 'SE2'
   Local   cField   := 'E2_NUM'
   Default cVersao  := '2.000'

   cTemp := CFGA070Int(cRefer, cAlias, cField, cInternalID)

   If Empty(cTemp)
      aAdd(aResult, .F.)
      aAdd(aResult, "Título a pagar "  + AllTrim(cInternalID) + " não encontrado no de/para")
   Else
      If cVersao == '2.000'
         aAdd(aResult, .T.)
         aTemp := Separa(cTemp, '|')
         aAdd(aResult, aTemp)
      Else
         aAdd(aResult, .F.)
         aAdd(aResult, "Versão do título a pagar não suportada." + CRLF + "A versão suportada é: 2.000")
      EndIf
   EndIf
Return aResult

//-------------------------------------------------------------------
/*/{Protheus.doc} IntTPgExt
Monta o InternalID do Título a Pagar com o código passado
no parâmetro.

@param   cEmpresa   Código da empresa (Default cEmpAnt)
@param   cFil       Código da Filial (Default xFilial(SE2))
@param   cPrefixo   Prefixo do Título
@param   cNumTit    Número do Título
@param   cParcela   Parcela do Título
@param   cTipo      Tipo do Título
@param   cVersao    Versão da mensagem única (Default 2.000)

@author  Leandro Luiz da Cruz
@version P11
@since   08/10/2013
@return  aResult Array contendo no primeiro parâmetro uma variável
lógica indicando se o registro foi encontrado.
No segundo parâmetro uma variável string com o InternalID
montado.

@sample  IntTrExt(, , 'TIT', '000000001', '01', 'DP', '00001', '01')
         irá retornar {.T., '01|01|TIT|000000001|01|DP|00001|01'}
/*/
//-------------------------------------------------------------------
Function IntTPgExt(cEmpresa, cFil, cPrefixo, cNumTit, cParcela, cTipo, cFornec, cLoja, cVersao)
   Local   aResult  := {}
   Default cEmpresa := cEmpAnt
   Default cFil     := xFilial('SE2')
   Default cVersao  := '2.000'

   If cVersao == '2.000'
      aAdd(aResult, .T.)
      aAdd(aResult, cEmpresa + '|' + RTrim(cFil) + '|' + RTrim(cPrefixo) + '|' + RTrim(cNumTit) + '|' + RTrim(cParcela) + '|' + RTrim(cTipo) + '|' + RTrim(cFornec) + '|' + RTrim(cLoja))
   Else
      aAdd(aResult, .F.)
      aAdd(aResult, STR0034 + CRLF + STR0035 + "2.000") //"Versão do título a pagar não suportada."-"A versão suportada é: "
   EndIf
Return aResult

//-------------------------------------------------------------------
/*/{Protheus.doc} GetNumSE2
Gera um número de título a pagar para os títulos vindos do TOTVS Obras
e Projetos.

@param   cPrefixo   Prefixo do Título
@param   cFornec    Código do Fornecedor
@param   cLoja      Loja do Fornecedor

@author  Mateus Gustavo de Freitas e Silva
@version P11
@since   12/11/2013
@return  cNumero    Número do título a ser gerado.
/*/
//-------------------------------------------------------------------
Static Function GetNumSE2(cPrefixo, cFornec, cLoja)
   Local cNumero   := ""
   Local cMay      := ""
   Local cQuery    := ""
   Local cAliasSE2 := "AliasSE2"

   #IFDEF TOP
      cQuery    := "SELECT MAX(E2_NUM) AS NUMERO "
      cQuery    += "FROM " + RetSqlName("SE2") + " "
      cQuery    += "WHERE E2_FILIAL = '" + xFilial("SE2") + "' "
      cQuery    += "AND E2_PREFIXO = '" + cPrefixo + "' "
      cQuery    += "AND E2_FORNECE = '" + cFornec + "' "
      cQuery    += "AND E2_LOJA = '" + cLoja + "' "
      cQuery    += "AND D_E_L_E_T_ != '*'"
      cQuery    := ChangeQuery(cQuery)

      dbUseArea(.T., "TOPCONN", TcGenQry(, , cQuery), cAliasSE2, .T., .T.)

      If (cAliasSE2)->(!Eof())
         cNumero := IIF(Empty((cAliasSE2)->NUMERO), StrZero(1, Len(SE2->E2_NUM)), Soma1((cAliasSE2)->NUMERO))
      EndIf

      If Empty(cNumero)
         cNumero := StrZero(1, Len(SE2->E2_NUM))
      EndIf

      (cAliasSE2)->(dbCloseArea())
      dbSelectArea("SE2")

      cMay := "SE2" + xFilial("SE2") + cNumero + cFornec + cLoja
      While !MayIUseCode(cMay)
         cNumero := Soma1(cNumero)
         cMay := "SE2" + xFilial("SE2") + cNumero + cFornec + cLoja
      EndDo
   #ENDIF
Return cNumero
