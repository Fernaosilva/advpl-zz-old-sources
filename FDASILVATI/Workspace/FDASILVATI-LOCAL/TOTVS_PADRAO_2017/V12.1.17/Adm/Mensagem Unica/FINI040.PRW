#Include 'Protheus.ch'
#Include 'fwAdapterEAI.ch'
#Include 'FINI040.CH'

//----------------------------------------------------------------------------------
/*/{Protheus.doc} FINI040
Funcao de integracao com o adapter EAI para envio e recebimento do
título a receber (SE1) utilizando o conceito de mensagem unica
(AccountReceivableDocument).

@param   cXML          Variavel com conteudo xml para envio/recebimento.
@param   nTypeTrans    Tipo de transacao. (Envio/Recebimento)
@param   cTypeMessage  Tipo de mensagem. (Business Type, WhoIs, etc)

@author  Leandro Luiz da Cruz
@version P11
@since   17/04/2013
@return  aRet - Array contendo o resultado da execucao e a mensagem Xml de retorno.
         aRet[1] - (boolean) Indica o resultado da execução da função
         aRet[2] - (caractere) Mensagem Xml para envio
 		 aRet[3] - (caractere) Nome da mensagem para retorno no WHOIS

@obs     O método irá retornar um objeto do tipo TOTVSBusinessEvent caso
         o tipo da mensagem seja EAI_BUSINESS_EVENT ou um tipo
         TOTVSBusinessRequest caso a mensagem seja do tipo TOTVSBusinessRequest.
         O tipo da classe pode ser definido com a função EAI_BUSINESS_REQUEST.
/*/
//----------------------------------------------------------------------------------
Function FINI040(cXml, nTypeTrans, cTypeMessage)
Local lRet             := .T.
Local nOpcx            := 0
Local lLog             := .T.
Local cEvent           := "upsert"
Local cAlias           := "SE1"
Local cField           := "E1_NUM"
Local cBase            := "E1_BASE"
Local cImpBase         := "0.0"
Local cXmlRet          := ""
Local cErroXml         := ""
Local cWarnXml         := ""
Local cMarca           := ""
Local cValInt          := ""
Local cValExt          := ""
Local cCliente         := ""
Local cPrefixo         := ""
Local cParcela         := ""
Local cNumDoc          := ""
Local cTipoDoc         := ""
Local cNaturez         := ""
Local cSE1             := ""
Local cSE1b            := ""
Local cE1              := ""
Local cImposto         := ""
Local cError           := ""
Local cWarning         := ""
Local nI               := 0
Local aTit             := {}
Local aAux             := {}
Local aRatAux          := {}
Local aImposto         := {"ISS", "IRRF", "INSS", "COFINS", "PIS", "CSLL"}
Local aTitPrv          := {}
Local aRateio          := {}
Local nCont			   := 0
Local dVenc            := Nil
Local cLoja            := ""
Local cTarefa          := ""
Local aRatPrj          := {}
Local xAux             := Nil
Local aIntPrj          := {}
Local cValIntRat       := ""
Local cValExtRat       := ""
Local cRelacao		   := ""
Local lNumDoc		   := .T.
Local cInternoId       := ""
Local aAuxVA           := {}
Local nLaco            := 0
Local aValorVA         := {}
Local cChaveFK7        := ""
Local lFI040SE1			:= ExistBlock("FI040SE1")
Local aAuxInc			:= {}
Local nK				:= 0
Local lHotel		   := SuperGetMV( "MV_INTHTL", , .F. )
Local cCustRat		   := SuperGetMV( "MV_HTLCCRT", , "" )
Local dDataAux		   := dDataBase
Local lRatNat 		   := .F.
Local aRatNat 		   := {}
Local aNat             := {}
Local aNatCC		   := {}
Local aAuxSEZ          := {}
Local nJ 			   := 0
Local aAuxEnt 		   := {}
Local nValTit 		   := 0
Local cChaveTit		   := ""
Local lFKD 				:= TableInDic("FKD")
Local cCodVA 			:= ""
Local cValAcess 		:= ""
Local lCposVA			:= SE1->(ColumnPos("E1_CONHTL")) > 0 .And. SE1->(ColumnPos("E1_TCONHTL")) > 0
Local lV2005 			:= Iif( MsgUVer("ACCOUNTRECEIVABLEDOCUMENT","FINA040") >= 2005, .T., .F. )  

Private oXmlAux        := Nil
Private lMsErroAuto    := .F.
Private lAutoErrNoFile := .T.

IIf(lLog, AdpLogEAI(1, "FINI040", nTypeTrans, cTypeMessage, cXML), ConOut(STR0006))

If nTypeTrans == TRANS_RECEIVE

	If cTypeMessage == EAI_MESSAGE_BUSINESS
		oXml := xmlParser(cXml, "_", @cError, @cWarning)

		If oXml != Nil .And. Empty(cError) .And. Empty(cWarning)

			//Verifica se a marca foi informada
			If Type("oXML:_TOTVSMessage:_MessageInformation:_Product:_name:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_MessageInformation:_Product:_name:Text)
				cMarca := oXML:_TOTVSMessage:_MessageInformation:_Product:_name:Text
			Else
				lRet := .F.
				cXmlRet := STR0007 //"Informe a Marca!"
				IIf(lLog, AdpLogEAI(5, "FINI040", cXMLRet, lRet), ConOut(STR0006))
				Return {lRet, cXmlRet}
			EndIf

			//Verifica se o InternalId foi informado
			If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_InternalId:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_InternalId:Text)
				cValExt := oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_InternalId:Text
			Else
				lRet := .F.
				cXmlRet := STR0008 //"O InternalId é obrigatório!"
				IIf(lLog, AdpLogEAI(5, "FINI040", cXMLRet, lRet), ConOut(STR0006))
				Return {lRet, cXmlRet}
			EndIf

			//Obtém o valor interno
			aAux := IntTRcInt(cValExt, cMarca)

			// Obtém dados utilizado somente no UPSERT
			If Upper(oXML:_TOTVSMessage:_BusinessMessage:_BusinessEvent:_Event:Text) == "UPSERT"
				// Se o registro existe
				If aAux[1]
					nOpcx := 4 // Update

					cPrefixo := PadR(aAux[2][3],TamSX3("E1_PREFIXO")[1])
					cNumDoc  := PadR(aAux[2][4],TamSX3("E1_NUM")[1])
					cParcela := PadR(aAux[2][5],TamSX3("E1_PARCELA")[1])
					cTipoDoc := PadR(aAux[2][6],TamSX3("E1_TIPO")[1])
										
					cChaveTit := FWxFilial("SE1") + cPrefixo + cNumDoc + cParcela + cTipoDoc
					
					dbSelectArea( "SE1" )
					SE1->( dbSetOrder( 1 ) ) //E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO

					If SE1->( ! msSeek( cChaveTit ) )
						lRet := .F.
						cXmlRet := STR0044 + AllTrim( cChaveTit ) //"O de/para do título a ser alterado foi encontrado, porém o registro de título no contas a receber não foi encontrado no Protheus. Verifique se o mesmo não foi excluído manualmente. Chave do título: " 
						Return {lRet, cXmlRet}
					Endif
					
				Else
					nOpcx := 3 // Insert

					//Prefixo
					If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_DocumentPrefix:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_DocumentPrefix:Text)
						cPrefixo := PadR(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_DocumentPrefix:Text, TamSX3("E1_PREFIXO")[1])
					ElseIf lHotel
						cPrefixo := SuperGetMV( "MV_HTLPREF", , "" ) //Prefixo para hotelaria
					ElseIf IsIntegTop() //Possui integração com o RM Solum
						cPrefixo := PadR(GetNewPar("MV_SLMPRER", ""), TamSX3("E1_PREFIXO")[1])
					EndIf										
					
					//Pega o inicializador padrão do campo de número do título
					cRelacao := Posicione('SX3', 2, Padr('E1_NUM', 10), 'X3_RELACAO')
					//Verifica se não possui numeração automática
					If Empty(&cRelacao)					
						//Verifica se o Número do Título foi informado
						If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_DocumentNumber:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_DocumentNumber:Text)							                     
							cNumDoc := AllTrim(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_DocumentNumber:Text)
						Else 
							lRet := .F.
							cXmlRet := STR0009 //"Informe o Número do Título"
							IIf(lLog, AdpLogEAI(5, "FINI040", cXMLRet, lRet), ConOut(STR0006))
							Return {lRet, cXmlRet}
						EndIf
					Else
						lNumDoc := .F.
					Endif
					//Parcela
					If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_DocumentParcel:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_DocumentParcel:Text)
						cParcela := AllTrim(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_DocumentParcel:Text)
					EndIf

					//Verifica se o Tipo do Título foi informado
					If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_DocumentTypeCode:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_DocumentTypeCode:Text)
						cTipoDoc := AllTrim(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_DocumentTypeCode:Text)
					Else
						lRet := .F.
						cXmlRet := STR0010 //"Informe o Tipo do Título"
						IIf(lLog, AdpLogEAI(5, "FINI040", cXMLRet, lRet), ConOut(STR0006))
						Return {lRet, cXmlRet}
					EndIf
				EndIf

				If lNumDoc
					aAdd(aTit, {"E1_NUM",     PadR(cNumDoc, TamSX3("E1_NUM")[1]),      Nil})
				EndIf

				aAdd(aTit, {"E1_PREFIXO", cPrefixo,                                Nil})
				aAdd(aTit, {"E1_PARCELA", PadR(cParcela, TamSX3("E1_PARCELA")[1]), Nil})
				aAdd(aTit, {"E1_TIPO",    PadR(cTipoDoc, TamSX3("E1_TIPO")[1]),    Nil})

				// Verifica se Natureza foi informada
				If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_FinancialNatureInternalId:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_FinancialNatureInternalId:Text)
					cNatExt := oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_FinancialNatureInternalId:Text
					aAux := F10GetInt(cNatExt, cMarca) //Adapter FINI010I
										
					If aAux[1]
						cNaturez := aAux[2][3]
						aAdd(aTit, {"E1_NATUREZ", PadR(cNaturez, TamSX3("E1_NATUREZ")[1]), Nil})
					Else
						lRet := .F.
						cXmlRet := STR0037 + " -> " + cNatExt //"Natureza não encontrada no de/para."
						IIf(lLog, AdpLogEAI(5, "FINI040", cXMLRet, lRet), ConOut(STR0006))
						Return {lRet, cXmlRet}
					EndIf
				Else
					//Se for integração com hotelaria, pega a natureza do parâmetro
					If lHotel
						If AllTrim( cTipoDoc ) == "RA"
							cNaturez := SuperGetMV( "MV_HTLNARA", , "" ) //Natureza pra RA
						ElseIf AllTrim( cTipoDoc ) == "PR"
							cNaturez := SuperGetMV( "MV_HTLNAPR", , "" ) //Natureza pra PR
						ElseIf AllTrim( cTipoDoc ) == "CC"
							cNaturez := SuperGetMV( "MV_HTLNACC", , "" ) //Natureza pra CC
						ElseIf AllTrim( cTipoDoc ) == "CD"
							cNaturez := SuperGetMV( "MV_HTLNACD", , "" ) //Natureza pra CD
						ElseIf AllTrim( cTipoDoc ) == "NCC"
							cNaturez := SuperGetMV( "MV_HTLNANC", , "" ) //Natureza pra NCC
						ElseIf AllTrim( cTipoDoc ) == "R$"
							cNaturez := SuperGetMV( "MV_HTLNADH", , "" ) //Natureza pra R$
						Endif
					Else
						// Utiliza o parâmetro MV_SLMNATR criado para a integração Protheus x RM Solum para
						// as demais integrações quando o FinancialNatureInternalId não for informado
						cNaturez := RTrim(GetNewPar("MV_SLMNATR", ""))
					Endif

					If !Empty(cNaturez)
						aAdd(aTit, {"E1_NATUREZ", PadR(cNaturez, TamSX3("E1_NATUREZ")[1]), Nil})
					Else
						lRet := .F.
						If lHotel
							cXmlRet := STR0038 + "MV_HTLNARA | MV_HTLNAPR | MV_HTLNACC | MV_HTLNACD | MV_HTLNANC | MV_HTLNADH" //"Natureza não informada. Verifique os parâmetros: "
						Else
							cXmlRet := STR0039 //"Natureza não informada. Verifique o parâmetro MV_SLMNATR."
							IIf(lLog, AdpLogEAI(5, "FINI050", cXMLRet, lRet), ConOut(STR0006))
						Endif
						Return {lRet, cXmlRet}
					EndIf
							
				EndIf

				//Obtém o Código Interno do Cliente
				If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_CustomerInternalId:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_CustomerInternalId:Text)
					aAux := IntCliInt(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_CustomerInternalId:Text, cMarca) //Adapter MATI030
					If !aAux[1]
						lRet := aAux[1]
						cXmlRet := aAux[2]
						IIf(lLog, AdpLogEAI(5, "FINI040", cXMLRet, lRet), ConOut(STR0006))
						Return {lRet, cXmlRet}
					Else
						cCliente := aAux[2][3]
						cLoja := aAux[2][4]
						aAdd(aTit, {"E1_CLIENTE", PadR(cCliente, TamSX3("E1_CLIENTE")[1]), Nil})
						aAdd(aTit, {"E1_LOJA", PadR(cLoja, TamSX3("E1_LOJA")[1]), Nil})
					EndIf
				Else //Se já for o código Protheus do Cliente (tags CustomerCode e StoreId)
					If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_CustomerCode:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_CustomerCode:Text)
						cCliente := AllTrim( oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_CustomerCode:Text )
						aAdd(aTit, {"E1_CLIENTE", PadR(cCliente, TamSX3("E1_CLIENTE")[1]), Nil})
					EndIf
					If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_StoreId:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_StoreId:Text)
						cLoja := AllTrim( oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_StoreId:Text )
						aAdd(aTit, {"E1_LOJA", PadR(cLoja, TamSX3("E1_LOJA")[1]), Nil})
					EndIf
				EndIf
				
				If Empty( cCliente ) .OR. Empty ( cLoja )					
					cXmlRet := STR0043 //"Código de cliente não informado."
					Return {.F., cXmlRet}
				Endif
				
				//Verifica se a data de emissão do título foi informada
				If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_IssueDate:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_IssueDate:Text)
					aAdd(aTit, {"E1_EMISSAO", SToD(StrTran(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_IssueDate:Text,"-","")), Nil})
				Else
					lRet := .F.
					cXmlRet := STR0014 //"Informe a data de emissão do título."
					IIf(lLog, AdpLogEAI(5, "FINI040", cXMLRet, lRet), ConOut(STR0006))
					Return {lRet, cXmlRet}
				EndIf

				//Verifica se o Vencimento do Título foi informado
				If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_DueDate:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_DueDate:Text)
					aAdd(aTit, {"E1_VENCTO", SToD(StrTran(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_DueDate:Text,"-","")), Nil})
					aAdd(aTit, {"E1_VENCREA", SToD(StrTran(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_DueDate:Text,"-","")), Nil})
				Else
					lRet := .F.
					cXmlRet := STR0015 //"Informe o Vencimento do Título"
					IIf(lLog, AdpLogEAI(5, "FINI040", cXMLRet, lRet), ConOut(STR0006))
					Return {lRet, cXmlRet}
				EndIf

				// Verifica se o Valor do Título foi informado
				If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_NetValue:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_NetValue:Text)
					nValTit := Val(StrTran(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_NetValue:Text,",","."))
					aAdd(aTit, {"E1_VALOR", nValTit, Nil})
					aAdd(aTit, {"E1_VLCRUZ", nValTit, Nil})
				Else
					lRet := .F.
					cXmlRet := STR0016 //"Informe o Valor do Título"
					IIf(lLog, AdpLogEAI(5, "FINI040", cXMLRet, lRet), ConOut(STR0006))
					Return {lRet, cXmlRet}
				EndIf
					
				//Desconto financeiro (%)
				If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_DiscountPercentage:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_DiscountPercentage:Text)
					aAdd(aTit, {"E1_DESCFIN", Val(StrTran(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_DiscountPercentage:Text,",",".")), Nil})
				EndIf				

				// Histórico
				If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Observation:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Observation:Text)
					aAdd(aTit, {"E1_HIST", oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Observation:Text, NIL})
				Endif

				//Origem
				If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Origin:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Origin:Text)
					aAdd(aTit, {"E1_ORIGEM", oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Origin:Text, Nil})
				Else
					aAdd(aTit, {"E1_ORIGEM", "FINI040", Nil})
				EndIf
					
				//Moeda
				If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_CurrencyInternalId:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_CurrencyInternalId:Text)
					aAux := IntMoeInt(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_CurrencyInternalId:Text, cMarca) //Adapter CTBI140
					If !aAux[1]
						lRet := aAux[1]
						cXmlRet := aAux[2]
						IIf(lLog, AdpLogEAI(5, "FINI040", cXMLRet, lRet), ConOut(STR0006))
						Return {lRet, cXmlRet}
					Else
						aAdd(aTit, {"E1_MOEDA", Val(aAux[2][3]), Nil})
					EndIf
				Else
					aAdd(aTit, {"E1_MOEDA", 1, Nil})
				EndIf

				//Caso a tag HolderCode venha preenchida, alimento os dados do portador, agencia e conta com base nesses dados
				If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_HolderCode:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_HolderCode:Text)
					aAdd(aTit, {"E1_PORTADO", PadR(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_HolderCode:Text,TamSX3("E1_PORTADO")[1]), Nil})
				EndIf
					
				//Valor Real do Título
				If( XmlChildEx( oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent, "_REALVALUE" ) <> Nil )
					If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_RealValue:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_RealValue:Text)
						aAdd(aTit, {"E1_VLRREAL", Val(StrTran(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_RealValue:Text,",",".")), NIL})
					Endif
				Endif
					
				//Número NSU (transação com cartão)
				If( XmlChildEx( oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent, "_UNIQUESERIALNUMBER" ) <> Nil )
					If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_UniqueSerialNumber:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_UniqueSerialNumber:Text)
						aAdd(aTit, {"E1_NSUTEF", oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_UniqueSerialNumber:Text, NIL})
					Endif
				Endif
					
				//Possui rateio
				If Type("oXml:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ApportionmentDistribution:_Apportionment") != "U"
					//Se não for Array
					If Type("oXml:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ApportionmentDistribution:_Apportionment") != "A"
						//Transforma em array
						XmlNode2Arr(oXml:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ApportionmentDistribution:_Apportionment,"_Apportionment")
					EndIf

					For nI := 1 To Len(oXml:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ApportionmentDistribution:_Apportionment)
						// Atualiza o objeto com a posição atual
						oXmlAux := oXml:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ApportionmentDistribution:_Apportionment[nI]
						// Se possui projeto informado
						If Type("oXmlAux:_ProjectInternalId:Text") != "U" .And. !Empty(oXmlAux:_ProjectInternalId:Text)
							// Verifica se o código do projeto é válido
							aAux := IntPrjInt(oXmlAux:_ProjectInternalId:Text, cMarca) //Empresa/Filial/Projeto
							If !aAux[1]
								lRet := .F.
								cXmlRet := aAux[2] + " Título " + cNumDoc //" Título "
								IIf(lLog, AdpLogEAI(5, "FINI040", cXMLRet, lRet), ConOut(STR0006))
								Return {lRet, cXmlRet}
							Else
								xAux := aAux[2][3]
							EndIf

							If Type("oXmlAux:_TaskInternalId:Text") != "U" .And. !Empty(oXmlAux:_TaskInternalId:Text)
								aAux := IntTrfInt(oXmlAux:_TaskInternalId:Text, cMarca) //Empresa/Filial/Projeto/Revisao/Tarefa
								If !aAux[1]
									lRet := .F.
									cXmlRet := aAux[2] + " Título " + cNumDoc //" Título "
									IIf(lLog, AdpLogEAI(5, "FINI040", cXMLRet, lRet), ConOut(STR0006))
									Return {lRet, cXmlRet}
								Else
									cTarefa := PadR(aAux[2][5], TamSX3("AFT_TAREFA")[1])
								EndIf
							ElseIf cTipoDoc $ MVRECANT
								// No Adiantamento não é informada uma tarefa, só Projeto.
								// Aqui se obtém a primeira Tarefa do Projeto informado.
								AF9->(DbSetOrder(5)) // AF9_FILIAL + AF9_PROJET + AF9_TAREFA

								If AF9->(dbSeek(xFilial("AF9") + PadR(xAux, TamSX3("AF9_PROJET")[1])))
									cTarefa := AF9->AF9_TAREFA
								Else
									lRet := .F.
										cXmlRet := STR0040 //"Não existe Tarefa para o Projeto informado."
									IIf(lLog, AdpLogEAI(5, "FINI040", cXMLRet, lRet), ConOut(STR0006))
									Return {lRet, cXmlRet}
								EndIf
							EndIf

							// Se possui valor informado
							If Type("oXmlAux:_Value:Text") != "U" .And. !Empty(oXmlAux:_Value:Text)
									// Se já existe o projeto/tarefa somar os valores
								If (nCont := aScan(aRatPrj, {|x| RTrim(x[1][2]) == RTrim(xAux) .And. RTrim(x[3][2]) == RTrim(cTarefa)})) > 0
									aRatPrj[nCont][10][2] := aRatPrj[nCont][10][2] + Val(oXmlAux:_Value:Text)
								Else
									aAdd(aRatAux, {"AFT_PROJET", PadR(xAux, TamSX3("AFT_PROJET")[1]),  Nil})
									aAdd(aRatAux, {"AFT_REVISA", StrZero(1, TamSX3("AFT_REVISA")[1]),  Nil})
									aAdd(aRatAux, {"AFT_TAREFA", cTarefa,                              Nil})
									aAdd(aRatAux, {"AFT_PREFIX", cPrefixo,                             Nil})
									aAdd(aRatAux, {"AFT_NUM",    cNumDoc,                              Nil})
									aAdd(aRatAux, {"AFT_PARCEL", cParcela,                             Nil})
									aAdd(aRatAux, {"AFT_TIPO",   cTipoDoc,                             Nil})
									aAdd(aRatAux, {"AFT_CLIENT", cCliente,                             Nil})
									aAdd(aRatAux, {"AFT_LOJA",   cLoja,                                Nil})
									aAdd(aRatAux, {"AFT_VALOR1", Val(oXmlAux:_Value:Text),             Nil})
									aAdd(aRatAux, {"AFT_DATA",   dVenc,                                Nil})
									aAdd(aRatAux, {"AFT_VENREA", dVenc,                                Nil})
									aAdd(aRatPrj, aRatAux)
									aRatAux := {}

									//De/Para do rateio de projeto
									cValIntRat := IntTRcExt(, , cPrefixo, cNumDoc, cParcela, cTipoDoc)[2] + "|" + AllTrim(cCliente) + "|" + AllTrim(cLoja) + "|" + AllTrim(xAux) + "|" + StrZero(1, TamSX3("AFT_REVISA")[1]) + "|" + AllTrim(cTarefa)

									If Type("oXmlAux:_InternalId:Text") != "U" .And. !Empty(oXmlAux:_InternalId:Text)
										cValExtRat := oXmlAux:_InternalId:Text
									Else
										cValExtRat := oXmlAux:_TaskInternalId:Text
									EndIf

									aAdd(aIntPrj, {"AFT", "AFT_TAREFA", cValIntRat, cValExtRat})
								EndIf
							Else
								lRet := .F.
								cXmlRet := STR0041 + cNumDoc //"Valor do rateio inválido para o título "
								IIf(lLog, AdpLogEAI(5, "FINI040", cXMLRet, lRet), ConOut(STR0006))
								Return {lRet, cXmlRet}
							EndIf
						EndIf
					Next nI
				EndIf
				
				//Código da Agência
				If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_AgencyNumber:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_AgencyNumber:Text)
					aAdd(aTit, {"E1_AGEDEP", PadR(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_AgencyNumber:Text,TamSX3("E1_AGEDEP")[1]), NIL})
				Endif

				//Número da Conta
				If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_AccountNumber:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_AccountNumber:Text)
					aAdd(aTit, {"E1_CONTA", PadR(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_AccountNumber:Text,TamSX3("E1_CONTA")[1]), NIL})
				Endif

				//Nosso Número
				If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_OurNumberBanking:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_OurNumberBanking:Text)
					aAdd(aTit, {"E1_NUMBCO", oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_OurNumberBanking:Text, NIL})
				Endif

				//Código de Barra
				If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Barcode:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Barcode:Text)
					aAdd(aTit, {"E1_CODBAR", oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Barcode:Text, NIL})
				Endif

				//Nr. Contrato
				If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ContractNumber:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ContractNumber:Text)
					aAdd(aTit, {"E1_CONTRAT", oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ContractNumber:Text, NIL})
				Endif

				//Percentual de Juros Diária
				If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_InterestPercentage:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_InterestPercentage:Text)
					aAdd(aTit, {"E1_PORCJUR", Val(StrTran(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_InterestPercentage:Text,",",".")), NIL})
				EndIf

				//Valor de Multa Diária (Taxa de Permanência)
				If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_AssessmentValue:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_AssessmentValue:Text)
					aAdd(aTit, {"E1_VALJUR", Val(StrTran(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_AssessmentValue:Text,",",".")), NIL})
				EndIf
				
				If lFKD					
					//////////////////////
					//VALORES ACESSORIOS//
					//////////////////////
					If(Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfComplementaryValues") == "O")
						If(Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfComplementaryValues:_ComplementaryValue") == "A")
							For nLaco := 1 to Len(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfComplementaryValues:_ComplementaryValue)
								If(Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfComplementaryValues:_ComplementaryValue[" + cValtoChar(nLaco) + "]") != "U")
									If(Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfComplementaryValues:_ComplementaryValue[" + cValToChar(nLaco) + "]:_ComplementaryValueInternalId:Text") != "U" .And. ! Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfComplementaryValues:_ComplementaryValue[nLaco]:_ComplementaryValueInternalId:Text))
										cInternoId := oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfComplementaryValues:_ComplementaryValue[nLaco]:_ComplementaryValueInternalId:Text
										aAuxVA := F035GETINT(cInternoId,cMarca)
										If(aAuxVa[1])
											If(Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfComplementaryValues:_ComplementaryValue["+ cValToChar(nLaco) +"]:_InformedValue:Text") != "U" .And. ! Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfComplementaryValues:_ComplementaryValue[nLaco]:_InformedValue:Text))
												//adicionar em modo vetor
												cCodVA := aAuxVa[2,3]
												cValAcess := oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfComplementaryValues:_ComplementaryValue[nLaco]:_InformedValue:Text
												aAdd(aValorVA , {cCodVA, cValAcess} )
											EndIf
										Else
										
											lRet := .F.
											cXmlRet := STR0042 + cInternoId //"Erro ao encontrar o valor acessorio"
											Exit
										EndIf
									EndIf
								EndIf
							Next nLaco
						ElseIf(Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfComplementaryValues:_ComplementaryValue") == "O")
							If(Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfComplementaryValues:_ComplementaryValue:_ComplementaryValueInternalId:Text") != "U" .And.;
							   ! Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfComplementaryValues:_ComplementaryValue:_ComplementaryValueInternalId:Text))
								cInternoId := oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfComplementaryValues:_ComplementaryValue:_ComplementaryValueInternalId:Text
								aAuxVA := F035GETINT(cInternoId,cMarca)
								If(aAuxVa[1])
									If(Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfComplementaryValues:_ComplementaryValue:_InformedValue:Text") != "U" .And.;
									  ! Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfComplementaryValues:_ComplementaryValue:_InformedValue:Text))
										//adicionar em modo vetor
										cCodVA := aAuxVa[2,3]
										cValAcess := oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfComplementaryValues:_ComplementaryValue:_InformedValue:Text
										aAdd(aValorVA , {cCodVA, cValAcess} )
									EndIf
								Else
										
									lRet := .F.
									cXmlRet := STR0042 + cInternoId //"Erro ao encontrar o valor acessorio"
									
								EndIf
							EndIf
						EndIf
					EndIf					
				Endif
				
				//Registro Acadêmico do Aluno
				If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Other:_AcademicRecord:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Other:_AcademicRecord:Text)
					aAdd(aTit, {"E1_NUMRA", oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Other:_AcademicRecord:Text, NIL})
				EndIf

				//Período Letivo
				If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Other:_AcademicPeriod:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Other:_AcademicPeriod:Text)
					aAdd(aTit, {"E1_PERLET", oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Other:_AcademicPeriod:Text, NIL})
				EndIf

				//Matriz Aplicada
				If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Other:_AppliedMatrix:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Other:_AppliedMatrix:Text)
					aAdd(aTit, {"E1_IDAPLIC", Val(StrTran(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Other:_AppliedMatrix:Text,",",".")), NIL})
				EndIf

				//Identificador Interno do Produto
				If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Other:_ItemInternalId:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Other:_ItemInternalId:Text)
					cCodProd := oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Other:_ItemInternalId:Text
						
					aAuxRet := IntProInt(cCodProd, cMarca, /*Versão*/)
						
					If aAuxRet[1]
						aAdd(aTit, { "E1_PRODUTO", aAuxRet[2][3] , NIL})
					EndIf
				EndIf

				//Turma (Classe)
				If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Other:_Class:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Other:_Class:Text)
					aAdd(aTit, {"E1_TURMA", oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Other:_Class:Text, NIL})
				EndIf
					
				//Tag com o número de conta hoteleira a qual o título estará associado
				If( XmlChildEx( oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Other, "_HOTELACCOUNTCODE" ) <> Nil )
					If Type( "oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Other:_HotelAccountCode:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Other:_HotelAccountCode:Text )
						aAdd( aTit, {"E1_CONHTL", oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Other:_HotelAccountCode:Text, NIL} )
					EndIf
				Endif
					
				//Tag com o tipo de conta hoteleira a qual o título estará associado (1=Evento; 2=Grupo; 3=Individual; 4=Avulsa)
				If( XmlChildEx( oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Other, "_HOTELACCOUNTTYPE" ) <> Nil )
					If Type( "oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Other:_HotelAccountType:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Other:_HotelAccountType:Text )
						aAdd( aTit, {"E1_TCONHTL", oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Other:_HotelAccountType:Text, NIL} )
					EndIf
				Endif
				//Código da Conta Contábil - Débito
				If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Accounting:_AccountingCodeDebit:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Accounting:_AccountingCodeDebit:Text)
					cContaD := CFGA070INT( cMarca, "CT1", "CT1_CONTA", oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Accounting:_AccountingCodeDebit:Text)
					If !Empty(cContaD)
						aAdd(aTit, {"E1_DEBITO", oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Accounting:_AccountingCodeDebit:Text, NIL})
					EndIf
				EndIf

				//Código da Conta Contábil - Crédito
				If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Accounting:_AccountingCodeCredit:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Accounting:_AccountingCodeCredit:Text)
					cContaC := CFGA070INT( cMarca, "CT1", "CT1_CONTA", oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Accounting:_AccountingCodeCredit:Text)
					If !Empty(cContaC)
						aAdd(aTit, {"E1_CREDIT", oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Accounting:_AccountingCodeCredit:Text, NIL})
					EndIf
				EndIf

				//Código do Centro de Custo - Débito
				If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Accounting:_CostCenterDebit:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Accounting:_CostCenterDebit:Text)
					aAuxRet := IntCusInt(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Accounting:_CostCenterDebit:Text,cMarca)
					If !aAuxRet[1]
						lRet := aAuxRet[1]
						cXmlRet := STR0035 //"Centro de custo não encontrado no De/Para"
						IIf(lLog,AdpLogEAI(5, "FINI040", cXmlRet, lRet),Conout("Centro de custo não encontrado no De/Para"))
						Return{lRet, cXmlRet}
					Else
						aAdd(aTit, {"E1_CCD", aAuxRet[2][3], NIL})
					EndIf
				EndIf

				//Código do Centro de Custo - Crédito
				If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Accounting:_CostCenterCredit:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Accounting:_CostCenterCredit:Text)
					aAuxRet := IntCusInt(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Accounting:_CostCenterCredit:Text,cMarca)
					If !aAuxRet[1]
						lRet := aAuxRet[1]
						cXmlRet := STR0035 //"Centro de custo não encontrado no De/Para"
						IIf(lLog,AdpLogEAI(5, "FINI040", cXmlRet, lRet),Conout("Centro de custo não encontrado no De/Para"))
						Return{lRet, cXmlRet}
					Else
						aAdd(aTit, {"E1_CCC", aAuxRet[2][3], NIL})
					EndIf
				EndIf

				//Código do Item Contábil - Débito
				If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Accounting:_DepartamentDebit:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Accounting:_DepartamentDebit:Text)
					aItemCtb := C040GetInt(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Accounting:_DepartamentDebit:Text,cMarca)
					If aItemCtb[1]
						aAdd(aTit, {"E1_ITEMD",aItemCtb[2][3], Nil})
					EndIf
				EndIf

				//Código do Item Contábil - Crédito
				If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Accounting:_DepartamentCredit:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Accounting:_DepartamentCredit:Text)
					aItemCtb := C040GetInt(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Accounting:_DepartamentCredit:Text,cMarca)
					If aItemCtb[1]
						aAdd(aTit, {"E1_ITEMC",aItemCtb[2][3], Nil})
					EndIf
				EndIf

				//Código da Classe de Valor - Débito
				If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Accounting:_ClassValueDebit:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Accounting:_ClassValueDebit:Text)
					aAuxRet := C060GetInt(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Accounting:_ClassValueDebit:Text,cMarca) //Adapter CTBI060
					If !aAuxRet[1]
						lRet := aAux[1]
						cXmlRet := STR0036 //"Classe de valor não encontrada no De/Para"
						IIf(lLog, AdpLogEAI(5, "FINI040", cXMLRet, lRet), ConOut("Classe de valor não encontrada no De/Para"))
						Return {lRet, cXmlRet}
					Else
						aAdd(aTit, {"E1_CLVLDB", aAuxRet[2][3], Nil})
					EndIf
				EndIf

				//Código da Classe de Valor - Crédito
				If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Accounting:_ClassValueCredit:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Accounting:_ClassValueCredit:Text)
					aAuxRet := C060GetInt(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Accounting:_ClassValueCredit:Text,cMarca) //Adapter CTBI060
					If !aAuxRet[1]
						lRet := aAux[1]
						cXmlRet := STR0036 //"Classe de valor não encontrada no De/Para"
						IIf(lLog, AdpLogEAI(5, "FINI040", cXMLRet, lRet), ConOut("Classe de valor não encontrada no De/Para"))
						Return {lRet, cXmlRet}
					Else
						aAdd(aTit, {"E1_CLVLCR",aAuxRet[2][3], Nil})
					EndIf
				EndIf
               
				//Tratamento específico para integração com RM Classis
				If Upper(AllTrim(cMarca)) == "RM"
					aAdd(aTit, {"E1_IDLAN", 1, Nil})
				EndIf
				
				//Rateio por natureza e centro de custos
				If Type("oXml:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfFinancialNatureApportionment:_FinancialNatureApportionment") != "U"
					//Se não for Array
					If Type("oXml:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfFinancialNatureApportionment:_FinancialNatureApportionment") != "A"
						//Transforma em array
						XmlNode2Arr(oXml:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfFinancialNatureApportionment:_FinancialNatureApportionment,"_FinancialNatureApportionment")
					EndIf
					
					lRatNat := .T.
					aAdd( aTit, { "E1_MULTNAT", "1", Nil } ) //Rateio multinaturezs = sim
					
					For nI := 1 To Len(oXml:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfFinancialNatureApportionment:_FinancialNatureApportionment)
						//Atualiza o objeto com a posição atual
						oXmlAux := oXml:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfFinancialNatureApportionment:_FinancialNatureApportionment[nI]												
												
						//Código da Natureza
						If Type("oXmlAux:_FinancialNatureInternalId:Text") != "U" .And. !Empty(oXmlAux:_FinancialNatureInternalId:Text)
							//Fazer de/para
						Else
							//Natureza definida no parâmetro MV_HTLNART							
							aAdd( aNat, { "EV_NATUREZ", PADR( cNaturez, TamSx3("EV_NATUREZ")[1] ), Nil } )																																								
						EndIf
						
						//Valor distribuido para a natureza em questão
						If Type("oXmlAux:_Value:Text") != "U" .And. !Empty(oXmlAux:_Value:Text)
							aAdd( aNat, { "EV_VALOR", Val( oXmlAux:_Value:Text ), Nil } )							
						Else
							If lHotel //Remover esse tratamento após tratar a execauto para calcular EV com base no percentual e vice-versa (assim como já foi feito na SEZ)
								aAdd( aNat, { "EV_VALOR", nValTit, Nil } )
							Else					
								aAdd( aNat, { "EV_VALOR", 0, Nil } )
							Endif
						EndIf
						
						//Percentual distribuido para a natureza em questão
						If Type("oXmlAux:_Percentage:Text") != "U" .And. !Empty(oXmlAux:_Percentage:Text)
							aAdd( aNat, { "EV_PERC", Val( oXmlAux:_Percentage:Text ), Nil } )
						Else
							aAdd( aNat, { "EV_PERC", 0, Nil } )
						EndIf
						
						//Rateio por centro de custos
						If Type("oXml:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfFinancialNatureApportionment:_FinancialNatureApportionment[" + cValToChar(nI) + "]:_ListOfCostCenterApportionment:_CostCenterApportionment") != "U"
							//Se não for Array
							If Type("oXml:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfFinancialNatureApportionment:_FinancialNatureApportionment[" + cValToChar(nI) + "]:_ListOfCostCenterApportionment:_CostCenterApportionment") != "A"
								//Transforma em array								
								XmlNode2Arr(oXml:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfFinancialNatureApportionment:_FinancialNatureApportionment[nI]:_ListOfCostCenterApportionment:_CostCenterApportionment,"_CostCenterApportionment")
							EndIf
							
							aAdd( aNat, { "EV_RATEICC", "1", Nil } ) //indica que há rateio por centro de custo
																											
							For nJ := 1 To Len(oXml:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfFinancialNatureApportionment:_FinancialNatureApportionment[nI]:_ListOfCostCenterApportionment:_CostCenterApportionment)
								//Atualiza o objeto com a posição atual
								oXmlAux := oXml:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfFinancialNatureApportionment:_FinancialNatureApportionment[nI]:_ListOfCostCenterApportionment:_CostCenterApportionment[nJ]
								
								//Código do Centro de custos
								If Type("oXmlAux:_CostCenterInternalId:Text") != "U" .And. !Empty(oXmlAux:_CostCenterInternalId:Text)
									//Fazer de/para
								Else
									//Centro de Custo definido no parâmetro MV_HTLCCRT
									aAdd( aAuxSEZ, { "EZ_CCUSTO", cCustRat, Nil } )
								EndIf
								
								//Entidade adicional (05, 06, 07, 08 ou 09) - Código da conta
								If Type("oXmlAux:_GenericEntityInternalId:Text") != "U" .And. !Empty(oXmlAux:_GenericEntityInternalId:Text)
									
									//Obtém o valor interno da tabela XXF (de/para)
									aAuxEnt := IntGerInt( oXmlAux:_GenericEntityInternalId:Text, cMarca, "1.000")
									If aAuxEnt[1]
										aAdd( aAuxSEZ, { "EZ_EC05DB", aAuxEnt[2][4], Nil } )
									Endif
									
								Else
									aAdd( aAuxSEZ, Nil )
								EndIf
								
								//Valor distribuido para o centro de custo em questão
								If Type("oXmlAux:_Value:Text") != "U" .And. !Empty(oXmlAux:_Value:Text)
									aAdd( aAuxSEZ, { "EZ_VALOR", Val( oXmlAux:_Value:Text ), Nil } )
								Else
									aAdd( aAuxSEZ, { "EZ_VALOR", 0, Nil } )
								EndIf
								
								//Percentual distribuido para o centro de custo em questão
								If Type("oXmlAux:_Percentage:Text") != "U" .And. !Empty(oXmlAux:_Percentage:Text)
									aAdd( aAuxSEZ, { "EZ_PERC", Val( oXmlAux:_Percentage:Text ), Nil } )
								Else
									aAdd( aAuxSEZ, { "EZ_PERC", 0, Nil } )
								EndIf

								aAdd( aNatCC, aClone( aAuxSEZ ) )
								aSize ( aAuxSEZ, 0 )
							Next nJ
						Endif
						
						aAdd( aNat, { "AUTRATEICC", aClone( aNatCC ), Nil } ) //Adiciona o array de multiplos centros de custos no array da natureza
						aSize ( aNatCC, 0 )
						
						aAdd( aRatNat, aClone( aNat ) ) //Adiciona o array de natureza no array de rateio por multiplas naturezas
						aSize ( aNat, 0 )
					Next nI
				EndIf
                              
			ElseIf Upper(oXML:_TOTVSMessage:_BusinessMessage:_BusinessEvent:_Event:Text) == "DELETE"
					
				//Data de Exclusão
				If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_DeletionDate:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_DeletionDate:Text)
					dDataDel := SToD(StrTran(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_DeletionDate:Text ,"-",""))
					If !Empty(dDataDel)
						dDataBase:= dDataDel
					Endif
				EndIf
				// Se o registro existe
				If aAux[1]
					nOpcx := 5 // Delete

					cPrefixo := aAux[2][3]
					cNumDoc  := aAux[2][4]
					cParcela := aAux[2][5]
					cTipoDoc := aAux[2][6]

					dbSelectArea("SE1")
					SE1->(dbSetOrder(1)) //E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO

					If SE1->(dbSeek(xFilial("SE1") + cPrefixo + cNumDoc + cParcela + cTipoDoc))
						cCliente := SE1->E1_CLIENTE
						cLoja    := SE1->E1_LOJA
					Else
						cCliente := ""
						cLoja    := ""
					EndIf

					aAdd(aTit, {"E1_PREFIXO", PadR(cPrefixo, TamSX3("E1_PREFIXO")[1]), Nil})
					aAdd(aTit, {"E1_NUM",     PadR(cNumDoc,  TamSX3("E1_NUM")[1]),     Nil})
					aAdd(aTit, {"E1_PARCELA", PadR(cParcela, TamSX3("E1_PARCELA")[1]), Nil})
					aAdd(aTit, {"E1_TIPO",    PadR(cTipoDoc, TamSX3("E1_TIPO")[1]),    Nil})

					//Rateio
					aAdd(aRatAux, {"AFT_PREFIX", PadR(cPrefixo, TamSX3("AFT_PREFIX")[1]), Nil})
					aAdd(aRatAux, {"AFT_NUM",    PadR(cNumDoc,  TamSX3("AFT_NUM")[1]),    Nil})
					aAdd(aRatAux, {"AFT_PARCEL", PadR(cParcela, TamSX3("AFT_PARCEL")[1]), Nil})
					aAdd(aRatAux, {"AFT_TIPO",   PadR(cTipoDoc, TamSX3("AFT_TIPO")[1]),   Nil})
					aAdd(aRatAux, {"AFT_CLIENT", PadR(cCliente, TamSX3("AFT_CLIENT")[1]), Nil})
					aAdd(aRatAux, {"AFT_LOJA",   PadR(cLoja,    TamSX3("AFT_LOJA")[1]),   Nil})
					aAdd(aRatPrj, aRatAux)
					aRatAux := {}

					//De/Para do rateio
					aRatAux := RatCAR(SE1->E1_FILIAL + cPrefixo + cNumDoc + cParcela + cTipoDoc + cCliente + cLoja)

					for nI := 1 To Len(aRatAux)
						cValIntRat := IntTRcExt(, , cPrefixo, cNumDoc, cParcela, cTipoDoc)[2] + "|" + AllTrim(cCliente) + "|" + AllTrim(cLoja) + "|" + AllTrim(aRatAux[nI][6]) + "|" + StrZero(1, TamSX3("AFT_REVISA")[1]) + "|" + AllTrim(aRatAux[nI][7])
						cValExtRat := AllTrim(CFGA070Ext(cMarca, "AFT", "AFT_TAREFA", cValIntRat))

						aAdd(aIntPrj, {"AFT", "AFT_TAREFA", cValIntRat, cValExtRat})
					Next nI
				Else
					lRet := .F.
					dDataBase := dDataAux
					cXmlRet := STR0017 //"O Título a ser excluído não foi encontrado na base Protheus"
					Return {lRet, cXmlRet}
				EndIf
			Else
				lRet := .F.
				dDataBase := dDataAux
				cXmlRet := STR0018 //"O evento informado é inválido"
				Return {lRet, cXmlRet}
			EndIf

			If lRet
				cValInt := IntTRcExt(, , cPrefixo, cNumDoc, cParcela, cTipoDoc)[2]

	 			// Ponto de Entrada para tratamento do Array de campos enviado na MSExecAuto
	            If lFI040SE1
	            	aAuxInc := ExecBlock("FI040SE1",.F.,.F.,{aTit,nOpcx})
	            	If ValType(aAuxInc) == "A" .And. Len(aAuxInc) > 0
	            		aTit := aClone(aAuxInc)
	            	EndIf
	            EndIf

				//LOG
				If lLog
					AdpLogEAI(3, "aTit: ", aTit)
					AdpLogEAI(3, "cValInt: ", cValInt)
					AdpLogEAI(3, "cValExt: ", cValExt)
					AdpLogEAI(3, "aRatPrj: ", aRatPrj)
					AdpLogEAI(3, "aIntPrj: ", aIntPrj)
					AdpLogEAI(4, nOpcx)
				Else
					ConOut(STR0006)
				EndIf

				BEGIN TRANSACTION
								
				MSExecAuto({|x,y,z,a| FINA040(x,y,z,a)}, aTit, nOpcx, /*aTitPrv*/, Iif( lRatNat, aRatNat, Nil )  )

				// Se houve erros no processamento do MSExecAuto
				If lMsErroAuto
					aErroAuto := GetAutoGRLog()

					cXMLRet := "<![CDATA["
					For nI := 1 To Len(aErroAuto)
						cXMLRet += aErroAuto[nI] + Chr(10)
					Next nI
					cXMLRet += "]]>"

					lRet := .F.
					
					DisarmTransaction()
					MsUnLockAll()
				Else
					//Grava o rateio de projeto fora da rotina automatica
					//A pedido da equipe de Controladoria
					If Len(aRatPrj) > 0
						pmsWsCR(cValToChar(nOpcx) ,aRatPrj)
					EndIf

					If nOpcx != 5 // Se o evento é diferente de delete
						// Grava o registro na tabela XXF (de/para)
						CFGA070Mnt(cMarca, cAlias, cField, cValExt, cValInt, .F., 1)

						//De/Para do rateio
						For nI := 1 To Len(aIntPrj)
							CFGA070Mnt(cMarca, aIntPrj[nI][1], aIntPrj[nI][2], aIntPrj[nI][4], aIntPrj[nI][3], .F., 1)
						Next nI
						
						// Monta o XML de retorno
						cXMLRet := "<ListOfInternalId>"
						cXMLRet +=    "<InternalId>"
						cXMLRet +=       "<Name>AccountReceivableDocumentInternalId</Name>"
						cXMLRet +=       "<Origin>" + cValExt + "</Origin>"
						cXmlRet +=       "<Destination>" + cValInt + "</Destination>"
						cXMLRet +=    "</InternalId>"
						For nI := 1 To Len(aIntPrj)
							cXMLRet += "<InternalId>"
							cXMLRet +=    "<Name>ApportionmentInternalId</Name>"
							cXMLRet +=    "<Origin>" + aIntPrj[nI][4] + "</Origin>"
							cXmlRet +=    "<Destination>" + aIntPrj[nI][3] + "</Destination>"
							cXMLRet += "</InternalId>"
						Next nI
						cXMLRet += "</ListOfInternalId>"
												
						If lFKD
							////////////////////////////////////////////////
							//Gravando os Valores acessorios na tabela FKD//
							////////////////////////////////////////////////
							cChaveTit := xFilial("SE1") + "|" + SE1->E1_PREFIXO + "|" + SE1->E1_NUM + "|" + SE1->E1_PARCELA + "|" + SE1->E1_TIPO + "|" + SE1->E1_CLIENTE + "|" + SE1->E1_LOJA
							cChaveFK7 := FINGRVFK7("SE1", cChaveTit)
	
							FINGRVFKD(cChaveFK7,aValorVA)
						Endif
						
					Else
						// Exclui o registro na tabela XXF (de/para)
						CFGA070Mnt(cMarca, cAlias, cField, cValExt, cValInt, .T., 1)
						
						If lFKD
							//Excluindo a FK7 e a FKD
							cChaveTit := xFilial("SE1") + "|" + SE1->E1_PREFIXO + "|" + SE1->E1_NUM + "|" + SE1->E1_PARCELA + "|" + SE1->E1_TIPO + "|" + SE1->E1_CLIENTE + "|" + SE1->E1_LOJA
							FinDelFKS(cChaveTit,"SE1")
						Endif
						
						//De/Para do rateio
						For nI := 1 To Len(aIntPrj)
							CFGA070Mnt(cMarca, aIntPrj[nI][1], aIntPrj[nI][2], aIntPrj[nI][4], aIntPrj[nI][3], .T., 1)
						Next nI
					EndIf

				Endif
				
				END TRANSACTION
				
				aSize( aRatNat, 0 )
				aRatNat := Nil
				aSize( aNat, 0 )
				aNat := Nil
				aSize( aNatCC, 0 )
				aNatCC := Nil
				aSize( aAuxSEZ, 0 )
				aAuxSEZ := Nil
				aSize( aAuxEnt, 0 )
				aAuxEnt := Nil
			Endif
		Else
			lRet    := .F.
			cXmlRet := STR0019 //"Erro no parser!"
			Return {lRet, cXmlRet}
		EndIf
	ElseIf cTypeMessage == EAI_MESSAGE_RESPONSE
		//Faz o parser do XML de retorno em um objeto
		oXML := xmlParser(cXML, "_", @cError, @cWarning)

		//Se não houve erros na resposta
		If Upper(oXML:_TOTVSMessage:_ResponseMessage:_ProcessingInformation:_Status:Text) == "OK"
			
			//Verifica se a marca foi informada
			If Type("oXML:_TOTVSMessage:_MessageInformation:_Product:_name:Text") != "U" .And. !Empty(oXml:_TOTVSMessage:_MessageInformation:_Product:_name:Text)
				cMarca := oXml:_TOTVSMessage:_MessageInformation:_Product:_name:Text
			Else
				lRet := .F.
				cXmlRet := STR0020 //"Erro no retorno. O Product é obrigatório!"
				Return {lRet, cXmlRet}
			EndIf
	
			//Se não for array
			If Type("oXML:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId") != "A"
				// Transforma em array
				XmlNode2Arr(oXML:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId, "_InternalId")
			EndIf
	
			For nI := 1 To Len(oXML:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId)							
				cValInt := ""
				cValExt := ""
				
				//Verifica se o InternalId foi informado
				If Type("oXML:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId[" + Str(nI) + "]:_Origin:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId[nI]:_Origin:Text)
					cValInt := oXML:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId[nI]:_Origin:Text
				Else
					lRet := .F.
					cXmlRet := STR0021 //"Erro no retorno. O OriginalInternalId é obrigatório!"
					IIf(lLog, AdpLogEAI(5, "FINI040", cXMLRet, lRet), ConOut(STR0006))
					Return {lRet, cXmlRet}
				EndIf

				//Verifica se o código externo foi informado
				If Type("oXML:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId[" + Str(nI) + "]:_Destination:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId[nI]:_Destination:Text)
					cValExt := oXML:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId[nI]:_Destination:Text
				Else
					lRet := .F.
					cXmlRet := STR0022 //"Erro no retorno. O DestinationInternalId é obrigatório!"
					IIf(lLog, AdpLogEAI(5, "FINI040", cXMLRet, lRet), ConOut(STR0006))
					Return {lRet, cXmlRet}
				EndIf
				
				CFGA070Mnt( cMarca, cAlias, cField, cValExt, cValInt, .F., 1 )
				
				//Envia os valores de InternalId e ExternalId para o Log
				If lLog
					AdpLogEAI(3, "cValInt" + Str(nI) + ": ", cValInt) // InternalId
					AdpLogEAI(3, "cValExt" + Str(nI) + ": ", cValExt) // ExternalId
				Else
					ConOut(STR0006)
				EndIf

			Next nI
			
		Else
			//Se não for array
			If Type("oXML:_TOTVSMessage:_ResponseMessage:_ProcessingInformation:_ListOfMessages:_Message") != "A"
				//Transforma em array
				XmlNode2Arr(oXML:_TOTVSMessage:_ResponseMessage:_ProcessingInformation:_ListOfMessages:_Message, "_Message")
			EndIf

			//Percorre o array para obter os erros gerados
			For nI := 1 To Len(oXML:_TOTVSMessage:_ResponseMessage:_ProcessingInformation:_ListOfMessages:_Message)
				cError := oXML:_TOTVSMessage:_ResponseMessage:_ProcessingInformation:_ListOfMessages:_Message[nI]:Text + Chr(10)
			Next nI

			lRet := .F.
			cXmlRet := cError
		EndIf
	ElseIf cTypeMessage == EAI_MESSAGE_WHOIS
		cXmlRet := '1.000|2.000|2.002|2.003|2.004|2.005|2.006|3.000'
	EndIf

//Mensagem de saída
ElseIf nTypeTrans == TRANS_SEND
		
	cValInt := IntTRcExt(, SE1->E1_FILIAL, SE1->E1_PREFIXO, SE1->E1_NUM, SE1->E1_PARCELA, SE1->E1_TIPO)[2]
	
	// Verica operação realizada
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
		ConOut(STR0006)
	EndIf

	If !Inclui .And. !Altera
		cEvent := 'delete'
		CFGA070Mnt(, cAlias, cField,, cValInt, .T.) // excluindo da XXF
	EndIf

	cXMLRet :=	'<BusinessEvent>'
	cXMLRet +=		'<Entity>AccountReceivableDocument</Entity>'
	cXMLRet +=    '<Event>' + cEvent + '</Event>'
	cXMLRet +=    '<Identification>'
	cXMLRet +=			'<key name="InternalId">' + cValInt + '</key>'
	cXMLRet +=    '</Identification>'
	cXMLRet +=	'</BusinessEvent>'
	cXMLRet +=	'<BusinessContent>'
	cXMLRet +=		'<InternalId>' + cValInt + '</InternalId>'
	cXMLRet +=    '<CompanyId>' + cEmpAnt + '</CompanyId>'
	cXMLRet +=    '<BranchId>' + cFilAnt + '</BranchId>'
	cXMLRet +=    '<CompanyInternalId>' + cEmpAnt + '|' + cFilAnt + '</CompanyInternalId>'
	cXMLRet +=    '<DocumentPrefix>' + RTrim(SE1->E1_PREFIXO) + '</DocumentPrefix>'
	cXMLRet +=    '<DocumentNumber>' + RTrim(SE1->E1_NUM) + '</DocumentNumber>'
	cXMLRet +=    '<DocumentParcel>' + RTrim(SE1->E1_PARCELA) + '</DocumentParcel>'
	cXMLRet +=    '<DocumentTypeCode>' + RTrim(SE1->E1_TIPO) + '</DocumentTypeCode>'
	cXMLRet +=    '<ListOfSourceDocument/>'
	cXMLRet +=    '<IssueDate>' + Transform(DToS(SE1->E1_EMISSAO), "@R 9999-99-99") + '</IssueDate>'
	cXMLRet +=    '<DueDate>' + Transform(DToS(SE1->E1_VENCTO), "@R 9999-99-99") + '</DueDate>'
	cXMLRet +=    '<RealDueDate>' + Transform(DTOS(SE1->E1_VENCREA),"@R 9999-99-99") + '</RealDueDate>'
	If Empty(SE1->E1_CLIENTE)
		cXMLRet += '<CustomerCode/>'
		cXmlRet += '<StoreId/>'
		cXmlRet += '<CustomerInternalId/>'
	Else
		cXMLRet += '<CustomerCode>' + RTrim(SE1->E1_CLIENTE) + '</CustomerCode>'
		cXmlRet += '<StoreId>' + RTrim(SE1->E1_LOJA) + '</StoreId>'
		cXmlRet += '<CustomerInternalId>' + IntCliExt(, , SE1->E1_CLIENTE, SE1->E1_LOJA, )[2] + '</CustomerInternalId>' //Adapter MATI030
	EndIf
	cXMLRet +=    '<NetValue>' + AllTrim(CValToChar(SE1->E1_VALOR)) + '</NetValue>'
	cXMLRet +=    '<GrossValue>' + AllTrim(CValToChar(SE1->E1_VALOR)) + '</GrossValue>'
	If Empty(SE1->E1_MOEDA)
		cXMLRet += '<CurrencyCode/>'
		cXmlRet += '<CurrencyInternalId/>'
	Else
		cXMLRet += '<CurrencyCode>' + PadL(SE1->E1_MOEDA, 2, '0') +'</CurrencyCode>'
		cXmlRet += '<CurrencyInternalId>' + IntMoeExt(, , PadL(SE1->E1_MOEDA, 2, '0'), )[2] + '</CurrencyInternalId>' //Adapter CTBI140
	EndIf
	If Empty(SE1->E1_TXMOEDA)
		cXMLRet += '<CurrencyRate/>'
	Else
		cXMLRet += '<CurrencyRate>' + AllTrim(cValToChar(SE1->E1_TXMOEDA)) + '</CurrencyRate>'
	EndIf
	If Empty(SE1->E1_NATUREZ)
		cXmlRet += '<FinancialNatureInternalId/>'
	Else
		cXmlRet += '<FinancialNatureInternalId>' + F10MontInt(, SE1->E1_NATUREZ) + '</FinancialNatureInternalId>' //Adapter FINI010I
	EndIf
	//Accounting
	cXMLRet +=    '<Accounting>'
	cXMLRet +=       '<AccountingCodeDebit>' + AllTrim(SE1->E1_DEBITO) + '</AccountingCodeDebit>'
	cXMLRet +=       '<AccountingCodeCredit>' + AllTrim(SE1->E1_CREDIT) + '</AccountingCodeCredit>'
	cXMLRet +=       '<CostCenterDebit>' + AllTrim(SE1->E1_CCD) + '</CostCenterDebit>'
	cXMLRet +=       '<CostCenterCredit>' + AllTrim(SE1->E1_CCC) + '</CostCenterCredit>'
	cXMLRet +=       '<DepartamentDebit>' + AllTrim(SE1->E1_ITEMD) + '</DepartamentDebit>'
	cXMLRet +=       '<DepartamentCredit>' + AllTrim(SE1->E1_ITEMC) + '</DepartamentCredit>'
	cXMLRet +=       '<ClassValueDebit>' + AllTrim(SE1->E1_CLVLDB) + '</ClassValueDebit>'
	cXMLRet +=       '<ClassValueCredit>' + AllTrim(SE1->E1_CLVLCR) + '</ClassValueCredit>'
	cXMLRet +=    '</Accounting>'
	//Accounting
	//Other
	cXMLRet +=    '<Other>'
	cXMLRet +=       '<AcademicRecord>' + AllTrim(SE1->E1_NUMRA) + '</AcademicRecord>'
	cXMLRet +=       '<AcademicPeriod>' + AllTrim(SE1->E1_PERLET) + '</AcademicPeriod>'
	cXMLRet +=       '<AppliedMatrix>' + AllTrim(Str(SE1->E1_IDAPLIC)) + '</AppliedMatrix>'
	cXMLRet +=       '<ItemInternalId>' + AllTrim(SE1->E1_PRODUTO) + '</ItemInternalId>'
	cXMLRet +=       '<Class>' + AllTrim(SE1->E1_TURMA) + '</Class>'
	If lCposVA .And. lV2005
		cXMLRet +=       '<HotelAccountCode>' + AllTrim(SE1->E1_CONHTL) + '</HotelAccountCode>'
		cXMLRet +=       '<HotelAccountType>' + AllTrim(SE1->E1_TCONHTL) + '</HotelAccountType>'
	EndIf
	cXMLRet +=    '</Other>'
	//Other
	If Inclui .Or. Altera
		cXMLRet +=    '<Taxes>'
		SA1->(DbSeek(xFilial("SA1") + SE1->E1_CLIENTE + SE1->E1_LOJA))
		For nI := 1 to Len(aImposto)
			cSE1 := (cE1 + aImposto[nI])
			IF SE1->(FieldPos(cSE1)) > 0 // indica de o imposto existe no localizado ou não. cSE1 é o nome do campo do imposto
				cSE1b := (cBase + aImposto[nI])
				cImpBase := '0.0'
				If nI == 2 .Or. nI == 3
					If AllTrim(SA1->A1_PESSOA) == "J"
						cImposto := aImposto[nI]+"-PJ"
					Elseif AllTrim(SA1->A1_PESSOA) == "F"
						cImposto := aImposto[nI] + "-PF"
					Else
						cImposto := aImposto[nI]
					Endif
				Else
					cImposto:= aImposto[nI]
				Endif

				If nI == 4
					cImpBase := CValToChar(SE1->E1_BASECOF)
				ElseIf nI == 2
					cImpBase := IIf(cPaisLoc == "BRA", CValToChar(SE1->E1_BASEIRF), '0.0')
				ElseIf nI == 3
					cImpBase := IIf(cPaisLoc == "BRA", CValToChar(SE1->E1_BASEINS), '0.0')
				Else
					cImpBase := IIf(SE1->(FieldPos(cSE1b)) > 0, CValToChar(SE1->&(cSE1b)), '0.0')
				Endif
				cXMLRet += '<Tax CalculationBasis="' + cImpBase +'" CityCode="' + SA1->A1_COD_MUN + '"  CountryCode="' + SA1->A1_PAIS + '" Percentage="0.0" Reason="003" Recalculate="true" ReductionBasedPercent="0.0" StateCode="' + SA1->A1_ESTADO + '" Taxe="' + cImposto + '" Value="' + CValToChar(SE1->&(cSE1)) + '"/>'
			Endif
		Next nI
		cXMLRet +=    '</Taxes>'

		If IsIntegTop() //Possui integração com o RM Solum
			aRateio := RatCAR(SE1->E1_FILIAL + SE1->E1_PREFIXO + SE1->E1_NUM + SE1->E1_PARCELA + SE1->E1_TIPO + SE1->E1_CLIENTE + SE1->E1_LOJA)
		EndIf

		IIf(!Empty(aRateio), cXMLRet += '<ApportionmentDistribution>', '')

		For nI := 1 To Len(aRateio)
			cXMLRet +=  '<Apportionment>'
			cXMLRet +=     '<CostCenterInternalId/>'
			cXMLRet +=     '<ProjectInternalId>' + IIf(!Empty(AllTrim(aRateio[nI][6])), AllTrim(IntPrjExt(, , aRateio[nI][6])[2]), '') + '</ProjectInternalId>' //Adapter PMSI200
			cXMLRet +=     '<TaskInternalId>' + IIf(!Empty(AllTrim(aRateio[nI][7])), IntTrfExt(, , aRateio[nI][6], '0001', aRateio[nI][7])[2], '') + '</TaskInternalId>' //Adapter PMSI203
			cXMLRet +=     '<Value>' + cValToChar(IIf(!Empty(aRateio[nI][8]), aRateio[nI][8], 0)) + '</Value>'
			cXMLRet +=     '<Percent>' + cValToChar(IIf(!Empty(aRateio[nI][5]), aRateio[nI][5], 0)) + '</Percent>'
			cXMLRet +=  '</Apportionment>'
		Next nI

		IIf(!Empty(aRateio), cXMLRet += '</ApportionmentDistribution>', '<ApportionmentDistribution/>')
	EndIf

	cXMLRet +=    '<Observation>' + AllTrim(SE1->E1_HIST) + '</Observation>'
	cXMLRet +=    '<Origin>' + AllTrim(SE1->E1_ORIGEM) + '</Origin>'
	cXMLRet +=    '<HolderCode>' + AllTrim(SE1->E1_PORTADO) + '</HolderCode>'
	cXMLRet +=    '<AgencyNumber>' + AllTrim(SE1->E1_AGEDEP) + '</AgencyNumber>'
	cXMLRet +=    '<AccountNumber>' + AllTrim(SE1->E1_CONTA) + '</AccountNumber>'
	cXMLRet +=    '<OurNumberBanking>' + AllTrim(SE1->E1_NUMBCO) + '</OurNumberBanking>'
	cXMLRet +=    '<ContractNumber>' + AllTrim(SE1->E1_CONTRAT) + '</ContractNumber>'
	cXMLRet +=    '<InterestPercentage>' + AllTrim(Str(SE1->E1_PORCJUR)) + '</InterestPercentage>'
	cXMLRet +=    '<AssessmentValue>' + AllTrim(Str(SE1->E1_VALJUR)) + '</AssessmentValue>'

	cXMLRet += '</BusinessContent>'
EndIf

IIf(lLog, AdpLogEAI(5, "FINI040", cXMLRet, lRet), ConOut(STR0006))
dDataBase := dDataAux
Return {lRet, cXmlRet, "ACCOUNTRECEIVABLEDOCUMENT"}

//-------------------------------------------------------------------
/*/{Protheus.doc} RatCAR
Recebe a chave de busca do Titulo à Receber e monta o rateio.

@author  Leandro Luiz da Cruz
@version P11
@since   18/04/2013

@return aResult
/*/
//-------------------------------------------------------------------
Static Function RatCAR(cChave)
   
Local aResult  := {}
Local aPrjtTrf := {}
Local aCntrCst := {}
Local nI       := 0
Local aAreaAnt := GetArea()

dbSelectArea("AFT")
AFT->(dbSetOrder(2)) // AFT_FILIAL+AFT_PREFIX+AFT_NUM+AFT_PARCEL+AFT_TIPO+AFT_CLIENT+AFT_LOJA+AFT_PROJET+AFT_REVISA+AFT_TAREFA

//Povoa o array de Projeto
If AFT->(dbSeek(cChave))
	While AFT->(!Eof()) .And. cChave == AFT->AFT_FILIAL + AFT->AFT_PREFIX + AFT->AFT_NUM + AFT->AFT_PARCEL + AFT->AFT_TIPO + AFT->AFT_CLIENT + AFT->AFT_LOJA
		aAdd(aPrjtTrf, Array(4))
		nI++
		aPrjtTrf[nI][1] := AFT->AFT_PROJET
		aPrjtTrf[nI][2] := AFT->AFT_REVISA
		APrjtTrf[nI][3] := AFT->AFT_TAREFA
		APrjtTrf[nI][4] := AFT->AFT_VALOR1
		AFT->(dbSkip())
	EndDo
EndIf

aResult := IntRatPrjCC(aCntrCst, aPrjtTrf)

RestArea(aAreaAnt)
Return aResult

//-------------------------------------------------------------------
/*/{Protheus.doc} IntTRcInt
Recebe um InternalID e retorna o código do Título a Receber.

@param   cInternalID InternalID recebido na mensagem.
@param   cRefer      Produto que enviou a mensagem
@param   cVersao     Versão da mensagem única (Default 2.000)

@author  Leandro Luiz da Cruz
@version P11
@since   15/07/2013
@return  aResult Array contendo no primeiro parâmetro uma variável
         lógica indicando se o registro foi encontrado no de/para.
         No segundo parâmetro uma variável array com a empresa,
         filial, prefixo, número do título, parcela e tipo.

@sample  IntTRcInt('01|99') irá retornar
{.T., {'01', '01', 'PHT', '99', '1', '1'}}
/*/
//-------------------------------------------------------------------
Function IntTRcInt(cInternalID, cRefer, cVersao)

Local   aResult  := {}
Local   aTemp    := {}
Local   cTemp    := ''
Local   cAlias   := 'SE1'
Local   cField   := 'E1_NUM'

Default cVersao  := '2.000'

cTemp := CFGA070Int(cRefer, cAlias, cField, cInternalID)

If Empty(cTemp)
	aAdd(aResult, .F.)
	aAdd(aResult, STR0031  + AllTrim(cInternalID) + STR0032 ) //"Título a receber " " não encontrado no de/para"
Else
	If AllTrim(cVersao) $ '2.000|2.002|2.003|2.004|2.005|2.006'
		aAdd(aResult, .T.)
		aTemp := Separa(cTemp, '|')
		aAdd(aResult, aTemp)
	Else
		aAdd(aResult, .F.)
		aAdd(aResult, STR0033 + Chr(10) + STR0034) //"Versão do título a receber não suportada." "As versões suportadas são: 2.000 e 3.000"
	EndIf
EndIf
Return aResult

//-------------------------------------------------------------------
/*/{Protheus.doc} IntTRcExt
Monta o InternalID do Título a Receber com o código passado
no parâmetro.

@param   cEmpresa   Código da empresa (Default cEmpAnt)
@param   cFil       Código da Filial (Default xFilial(SE1))
@param   cPrefixo   Prefixo do Título
@param   cNumTit    Número do Título
@param   cParcela   Parcela do Título
@param   cTipo      Tipo do Título
@param   cVersao    Versão da mensagem única (Default 2.000)

@author  Leandro Luiz da Cruz
@version P11
@since   15/07/2013
@return  aResult Array contendo no primeiro parâmetro uma variável
         lógica indicando se o registro foi encontrado.
         No segundo parâmetro uma variável string com o InternalID
         montado.

@sample  IntTRcExt(, , 'PHT', '001', '1', 'RA')
         irá retornar {.T., '01|01|PHT|001|1|RA'}
/*/
//-------------------------------------------------------------------
Function IntTRcExt(cEmpresa, cFil, cPrefixo, cNumTit, cParcela, cTipo, cVersao)

Local   aResult  := {}

Default cEmpresa := cEmpAnt
Default cFil     := xFilial('SE1')
Default cVersao  := '2.000'

If AllTrim(cVersao) $ '2.000|2.002|2.003|2.004|2.005|2.006'
	aAdd(aResult, .T.)
	aAdd(aResult, cEmpresa + '|' + RTrim(cFil) + '|' + RTrim(cPrefixo) + '|' + RTrim(cNumTit) + '|' + RTrim(cParcela) + '|' + RTrim(cTipo))
Else
	aAdd(aResult, .F.)
	aAdd(aResult, STR0033 + Chr(10) + STR0034) //"Versão do título a receber não suportada." "As versões suportadas são: 2.000 e 3.000"
EndIf
Return aResult

//-------------------------------------------------------------------
/*/{Protheus.doc} MsgUVer(cMensagem,cRotina)
Função que verifica a versão de uma mensagem única cadastrada no adapter EAI
		
@param	cMensagem Nome da Mensagem única a ser pesquisada
@param cRotina	 Rotina que possui a IntegDef da Mensagem Unica
@return nVersion Versão da mensagem única cadastrada no Configurador.
	
@author Rodrigo Oliveira
@version P11
@since	19/09/2017									
/*/
//-------------------------------------------------------------------
Static Function MsgUVer(cMensagem,cRotina)
Local aArea:= GetArea()
Local aAreaXX4:={}
Local nVersion:=1000
 
dbSelectArea('XX4')
aAreaXX4 := XX4->( GetArea() )
XX4->( dbSetOrder(1) )

cRotina := Padr( Upper(cRotina), Len(XX4_ROTINA) )		
If XX4->( MsSeek( Xfilial('XX4') + cRotina + PADR( Upper(cMensagem), Len(XX4_MODEL) ) ) )
	If  XX4->( FieldPos('XX4_SNDVER') ) > 0 .AND. !Empty( XX4->XX4_SNDVER )
		nVersion := Val(StrTran(XX4->XX4_SNDVER,".",""))
	Endif
Endif
XX4->( RestArea(aAreaXX4) )

RestArea(aArea)

Return nVersion