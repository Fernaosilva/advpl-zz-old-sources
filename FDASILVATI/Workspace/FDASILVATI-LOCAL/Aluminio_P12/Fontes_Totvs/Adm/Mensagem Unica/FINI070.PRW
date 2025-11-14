#INCLUDE "PROTHEUS.CH"
#INCLUDE "FINI070.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "FWADAPTEREAI.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³INTEGDEF  ºAutor  ³Wilson de Godoi      º Data ³ 07/03/2012 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Descri‡„o ³ M.U Baixa de Contas a Receber  		                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FINI070()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ºDesc.     ³Função para a interação com EAI                             º±±
±±º          ³envio e recebimento                                         º±±
±±º          ³                                                            º±±
±±º          ³                                                            º±±
±±º          ³ Contas a Receber                                           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FINI070( cXml, nType, cTypeMsg )

Local lRet				:= .T.
Local cXmlRet			:= ''
Local cErroXml			:= ""
Local cWarnXml			:= ""
Local aArea				:= GetArea()
Local aAreaSE1			:= {}
Local aAreaSE5			:= {}
Local nTaxa				:= 0.0
Local nX
Local aCab				:= {}
Local nOpcExec
Local aStrut
Local cFili				:= CriaVar("E5_FILIAL")
Local cPrefix			:= CriaVar("E5_PREFIXO")
Local cNum				:= CriaVar("E5_NUMERO")
Local cParcel			:= CriaVar("E5_PARCELA")
Local cTipo				:= CriaVar("E5_TIPO")
Local cCliFor			:= CriaVar("E5_CLIFOR")
Local cLoja				:= CriaVar("E5_LOJA") 	// variaveis utilizadas para melhor visualização do seek
Local cSeq				:= Criavar("E5_SEQ") 	// Sequencia de Baixas Parciais
Local cLogErro			:= ""
Local aErroAuto			:= {}
Local lVarMem			:= .F.
Local cRequest			:= ""
Local cSequencia		:= ""
Local cMUCliVers		:= '1.000'//indica a versão da mensagem de cliente/fornecedor
Local nValJuros			:= 0
Local aImposto := { 	{"PIS", SE1->E1_BASEPIS, SE1->E1_PIS},; 
						{"COFINS", SE1->E1_BASECOF, SE1->E1_COFINS},; 
						{"CSLL", SE1->E1_BASECSL, SE1->E1_CSLL},;
						{"IRRF–PF", SE1->E1_BASEIRF, SE1->E1_IRRF},;
						{"ISS", SE1->E1_BASEISS, SE1->E1_ISS} }
Local nImp := 1
Local aAreaXX4 := {}
Local aAreaAt := {}

Private lMsErroAuto		:= .F.
Private lMsHelpAuto		:= .T.
Private lAutoErrNoFile	:= .T.
Private oXmlFinA070		:= Nil

dbSelectArea("SE5")
aAreaSE5:= SE5->(GetArea())

dbSelectArea("SE1")
aAreaSE1:= SE1->(GetArea())

Do Case
	// verificação do tipo de transação recebimento ou envio
	// trata o envio
	Case ( nType == TRANS_SEND )	
		If !ALTERA
			If Type("cIntegSeq") <> "U"
				cSequencia:=cIntegSeq
			Endif
			aStrut := SE1->(dbStruct())
			For nX:= 1 To Len(aStrut)
				M->&(aStrut[nX][1]) := SE1->&(aStrut[nX][1])
			Next nX
			cRequest:= "ReversalOfAccountReceivableDocumentDischarge"
			cXMLRet +='<BusinessRequest>'
			cXMLRet +=	'<Operation>'+cRequest+'</Operation>'
			cXMLRet +='</BusinessRequest>'
			cXMLRet +='<BusinessContent>'
			cXMLRet +=		'<CompanyId>'  	 	+ cEmpAnt + '</CompanyId>'
			cXMLRet +=		'<BranchId>' 		+ cFilAnt + '</BranchId>'
			cXMLRet +=		'<CompanyInternalId>'+ cEmpAnt + '|' + cFilAnt + '</CompanyInternalId>'
			cXMLRet +=      '<InternalId>'+F70MontInt(,SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_TIPO,SE1->E1_CLIENTE,SE1->E1_LOJA,cSequencia)+'</InternalId>'
			cXMLRet +=		'<CancelDate>' 	+ Transform(dToS(dDataBase),"@R 9999-99-99")+ '</CancelDate>'   	// Data de Cancelamento da Baixa
			cXMLRet +='</BusinessContent>'
		Else
			cRequest:= "AccountReceivableDocumentDischarge"
			cXMLRet +='<BusinessRequest>'
			cXMLRet +=	'<Operation>'+cRequest+'</Operation>'
			cXMLRet +='</BusinessRequest>'
			cXMLRet +='<BusinessContent>'
			cXMLRet +=		'<CompanyId>'  	 	+ cEmpAnt + '</CompanyId>'
			cXMLRet +=		'<BranchId>' 		+ cFilAnt + '</BranchId>'
			cXMLRet +=		'<CompanyInternalId>'+ cEmpAnt + '|' + cFilAnt + '</CompanyInternalId>'
			cXMLRet +=      '<InternalId>'+F70MontInt(,SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_TIPO,SE1->E1_CLIENTE,SE1->E1_LOJA,SE5->E5_SEQ)+'</InternalId>'
			
			If FindFunction('F55MontInt')
				cXMLRet +=		'<AccountReceivableDocumentInternalId>'+F55MontInt(,SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_TIPO,,,'SE1')+'</AccountReceivableDocumentInternalId>'
			Else
				cXMLRet +=		'<AccountReceivableDocumentInternalId>'+cEmpAnt+'|'+SE1->E1_FILIAL+'|'+SE1->E1_PREFIXO+'|'+SE1->E1_NUM+'|'+SE1->E1_PARCELA+'|'+SE1->E1_TIPO+'</AccountReceivableDocumentInternalId>'
			Endif
			
			cXMLRet +=		'<PaymentDate>' 	+ Transform(dToS(SE5->E5_DATA),"@R 9999-99-99")+ '</PaymentDate>'      	// Data em que o Cliente Efetuou o Pagamento do Título
			cXMLRet +=		'<CreditDate>' 		+ Transform(dToS(SE5->E5_DTDISPO),"@R 9999-99-99") + '</CreditDate>'    // Data em que o Valor foi Crédito na Conta da Empresa
			cXMLRet +=		'<EntryDate>' 	  	+ Transform(dToS(SE5->E5_DTDIGIT),"@R 9999-99-99") + '</EntryDate>'		// Data de Lançamento da Baixa no Sistema
			cXMLRet +=		'<PaymentValue>'	+ CValToChar(SE5->E5_VALOR) + '</PaymentValue>'	  						//Valor do Pagamento
			cXMLRet +=	'<OtherValues>'
			
			If SE5->E5_VLJUROS > 0 .And. SE5->E5_VLACRES > 0
				nValJuros := SE5->E5_VLJUROS - SE5->E5_VLACRES
			Else
				nValJuros := SE5->E5_VLJUROS
			Endif					 
			
			If SE5->E5_VLDESCO > 0 .And. SE1->E1_VLBOLSA > 0 
				nDesconto := SE5->E5_VLDESCO - SE1->E1_VLBOLSA
			Else
				nDesconto := SE5->E5_VLDESCO
			EndIf
			
			nDesconto -= SE5->E5_VLDECRE
							
			cXMLRet +=		'<DiscountValue>'	+ CValToChar(nDesconto) + '</DiscountValue>'		//Valor de Desconto Concedido
			cXMLRet +=		'<InterestValue>'	+ CValToChar(nValJuros) + '</InterestValue>'     	//Valor de Juros Pagos
			cXMLRet +=		'<AbatementValue>'	+ CValToChar(SE5->E5_VLDECRE) + '</AbatementValue>'	//Valor de Abatimento
			cXMLRet +=		'<ExpensesValue>'	+ CValToChar(SE5->E5_VLACRES) + '</ExpensesValue>'	//Valor de Despesas Financeiras
			cXMLRet +=		'<NotaryCostsValue>'+ '</NotaryCostsValue>'		 					 	//Não temos  - Valor de Despesas de Cartório
			cXMLRet +=		'<FineValue>'	  	+ CValToChar(SE5->E5_VLMULTA) + '</FineValue>'		//Valor da Multa Paga
			cXMLRet +=	'</OtherValues>'
			
			//Novas Tag para envio do pcc na baixa total do título			
			cXMLRet +=	'<Taxes>'
			aAreaAt := GetArea()
			aAreaXX4 := XX4->(GetArea())	
			DbSelectArea("SA1")
			SA1->(dbSetOrder(1)) 
			SA1->(DbSeek(xFilial("SA1")+SE1->(E1_CLIENTE+E1_LOJA)))
			
			If AllTrim(SA1->A1_PESSOA) == "J"
				aImposto[4,1] := "IRRF–PJ"
			EndIf
						
			For nImp := 1 to Len(aImposto)
				cXMLRet += '<Tax' 
				cXMLRet += ' CountryCode="' + SA1->A1_PAIS + '" StateCode="' + SA1-> A1_ESTADO + '" CityCode="' + SA1->A1_CODMUN + '"'
				cXMLRet += ' CalculationBasis="' + CValToChar(Iif(SE1->E1_SALDO == 0, aImposto[nImp,2], 0)) + '"' 
				cXMLRet += ' Percentage="0.0" ReductionBasedPercent = "0.0"'								
				cXMLRet += ' Taxe="' + aImposto[nImp,1] + '" Value="' + CValToChar(Iif(SE1->E1_SALDO == 0, aImposto[nImp,3], 0)) + '" Reason="003"/>'
			Next nImp						
				
			RestArea(aAreaXX4)
			RestArea(aAreaAt)			
			cXMLRet += '</Taxes>'
			
			If FindFunction ('C40MontInt')
				cXMLRet += 		'<CurrencyInternalId>'	+C40MontInt(,Iif((SE1->E1_MOEDA<10),STrZero(SE1->E1_MOEDA,TAMSx3("CTO_MOEDA")[1],0),cValtoChar(SE1->E1_MOEDA))) +'</CurrencyInternalId>'
			Else
				cXMLRet += 		'<CurrencyInternalId>'	+ Iif((SE1->E1_MOEDA<10),xFilial("CTO")+STrZero(SE1->E1_MOEDA,TAMSx3("CTO_MOEDA")[1],0),xFilial("CTO")+cValtoChar(SE1->E1_MOEDA)) +'</CurrencyInternalId>'
			Endif
			cXMLRet += 	 	'<CurrencyRate>' 	+ cValToChar(SE1->E1_TXMOEDA) + '</CurrencyRate>'
			cMuCliVers:=AllTrim(MsgUVer('CUSTOMERVENDOR','MATA030'))
			If cMuCliVers=='1.000'
				cXMLRet +=		'<CustomerInternalId>' 	+ SE1->E1_CLIENTE + SE1->E1_LOJA+ '</CustomerInternalId>'           
			ElseIF cMuCliVers=='2.000'
				cXMLRet +=		'<CustomerInternalId>' 	+ IntCliExt(, , SE1->E1_CLIENTE, SE1->E1_LOJA, cMuCliVers)[2] + '</CustomerInternalId>'
			Endif
			cXMLRet +=		'<StoreId>'	   		+ SE5->E5_HISTOR + '</StoreId>'
			cXMLRet +=		'<PaymentMethod>'	+ SE5->E5_MOTBX + '</PaymentMethod>' 					//Forma de Baixa
			cXMLRet +=		'<PaymentMeans>'	+ '</PaymentMeans>'    									//Não Temos   Meio de Pagamento (Dinheiro, Cheque, Cartão...)
			If FindFunction ('M70MontInt')
			cXMLRet +=		'<HolderCode>'+M70MontInt(,SE5->E5_BANCO,SE5->E5_AGENCIA,SE5->E5_CONTA)+'</HolderCode>'		//Portador da Baixa
			Else
				cXMLRet +=		'<HolderCode>'+xFilial("SA6")+SE5->E5_BANCO+SE5->E5_AGENCIA+SE5->E5_CONTA+'</HolderCode>'		//Portador da Baixa
			Endif
			cXMLRet +=		'<HolderType>'   	+  '</HolderType>'	 									//Não Temos	 Tipo de Portador da Baixa
			If FindFunction('F10MontInt')
				cXMLRet +=		'<FinancialInternalId>' 	+ F10MontInt(,SE1->E1_NATUREZ)+  '</FinancialInternalId>'//deve ser mandado como o de/para
			Else
				cXMLRet +=		'<FinancialInternalId>' 	+ xFilial("SED")+SE1->E1_NATUREZ + '</FinancialInternalId>'//deve ser mandado como o de/para
			Endif
			cXMLRet +=		'<HistoryText>'		+ SE5->E5_HISTOR + '</HistoryText>'
			cXMLRet +=	'<DischargeSequence>'	+ SE5->E5_SEQ + '</DischargeSequence>'					//Sequência da Baixa. Utilizado para estornar a baixa
			cXMLRet +='</BusinessContent>'
		EndIf
		
	Case ( nType == TRANS_RECEIVE )	
		Do Case
			//EAI_MESSAGE_WHOIS == retorno da versão do XML para o solicitante
			//condição tratada pelo FrameWork
			Case (cTypeMsg == EAI_MESSAGE_WHOIS )
				cXmlRet := '2.000|2.001|2.002'

				//EAI_MESSAGE_RESPONSE == resposta de uma BUSINESS_MESSAGE
			Case (cTypeMsg == EAI_MESSAGE_RESPONSE )
				If lRet
					oXml := XmlParser(cXml, "_", @cErroXml, @cWarnXml)
					If oXml <> Nil .And. Empty(cErroXml) .And. Empty(cWarnXml)
						lRet := Fi070Respo(@oXml,@cXmlRet)
						oXml:=nil
						DelClassIntF()
					Else
						lRet:=.F.
						cXmlRet:=STR0001//'Erro no xml recebido.'
					Endif
				Endif
			Case (cTypeMsg == EAI_MESSAGE_RECEIPT )
				cXmlRet := '<TAGX>RECEPCAO RECEIPT MESSAGE</TAGX>'
				
			Case ( cTypeMsg == EAI_MESSAGE_BUSINESS )
				If lRet
					oXml := XmlParser(cXml, "_", @cErroXml, @cWarnXml)
					If oXml <> Nil .And. Empty(cErroXml) .And. Empty(cWarnXml)
						aRet:=Fi070Rece(@oXml)
						lRet:=aRet[1]
						cXmlRet:=aRet[2]
						DellArray(@aRet)
						oXml:=nil
						DelClassIntF()
					Else
						lRet:=.F.
						cXmlRet:=STR0001//'Erro no xml recebido.'
					Endif
				Endif
				
		EndCase
		//conout ( 'fim TRANS_RECEIVE' + ' ' +  cValtoChar( Time() ) )
	EndCase

RestArea(aAreaSE1)
RestArea(aAreaSE5)
RestArea( aArea )
//conout ( 'Fim da INTEGDEF' + ' ' +  cValtoChar( Time() ) )
cXmlRet:=EncodeUTF8(cXmlRet)
Return { lRet, cXmlRet }
/*
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³INTEGDEF  ºAutor  ³Wilson de Godoi      º Data ³ 07/03/2012 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Descri‡„o ³ M.U Baixa de Contas a Receber  		                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ BAIXA()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ºDesc.     ³Função para a interação com EAI                             º±±
±±º          ³envio e recebimento                                         º±±
±±º          ³                                                            º±±
±±º          ³                                                            º±±
±±º          ³ Contas a Receber                                           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function BAIXA()
Local lRet := .T.

If !ALTERA   // Se for Cancelamento
	lRet:= .F.
Endif

Return lRet

/*
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³INTEGDEF  ºAutor  ³Wilson de Godoi      º Data ³ 07/03/2012 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Descri‡„o ³ M.U Baixa de Contas a Receber  		                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CANCELA( )                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ºDesc.     ³Função para a interação com EAI                             º±±
±±º          ³envio e recebimento                                         º±±
±±º          ³                                                            º±±
±±º          ³                                                            º±±
±±º          ³ Contas a Receber                                           º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CANCELA()
Local lRet := .T.

If ALTERA   // Se for Baixa
	lRet:= .F.
Endif

Return lRet

//-------------------------------------------------------------------
/*{Protheus.doc} F70MontInt
Recebe um registro no Protheus e gera o InternalId deste registro

@param		cFil		Filial do Registro
@Param		cPrefix	Prefixo do titulo
@param		cNum		Numeo do titulo
@param		cparcel	parcela do titulo
@param		cTipo		Tipo do titulo
@param		Cliente	Cliente do titulo
@param		cLoja		Loja do título		
@param   cSequencia  Sequencia da baixa do titulo

@author  Jandir Deodato
@version P11.8
@since   30/04/13
@return  cRetorno - Retorna o InternalId do registro

@sample  exemplo de retorno - {'Empresa'|'xFilial'|'Prefixo'|'Numero'|'Parcela'|'Tipo'|'Cliente'|'Loja'|'Sequencia}}
								//		01		02				03		04			05		06			07		08			09
*/			
//-------------------------------------------------------------------
Function F70MontInt(cFil,cPrefix,cNum,cParcel,cTipo,cCliente,cLoja,cSequencia)

Local cRetCode:=''

Default cFil:=xFilial('SE1')

cFil:=xFilial("SE1",cFil)

cRetCode:=cEmpAnt+'|'+rTrim(cFil)+'|'+Trim(cPrefix)+'|'+rTrim(cNum)+'|'+RTrim(cParcel)+'|'+RTrim(cTipo)+'|'+RTrim(cCliente)+'|'+RTrim(cLoja)+'|'+rTrim(cSequencia)


Return cRetCode

//-------------------------------------------------------------------
/*{Protheus.doc} F70GetInt
Recebe um codigo, busca seu internalId e faz a quebra da chave

@param   cCode		 InternalID recebido na mensagem.
@param   cMarca      Produto que enviou a mensagem


@author  Jandir Deodato
@version P11.8
@since   30/04/13
@return  aRetorno Array contendo os campos da chave primaria do titulo a receber,a sequencia da baixa  e o seu internalid.

@sample  exemplo de retorno - {.T., {'Empresa', 'xFilial', 'Prefixo', 'Numero', 'Parcela','Tipo','Cliente','Loja',Sequecia},InternalId}
*/										//   01          02         03        04          05      06     07         08    09
//-------------------------------------------------------------------
Function F70GetInt(cCode, cMarca)
//a função já esta implementada para a ocasiao de implementar a recepção da baixa.
Local cValInt	:= ''
Local aRetorno	:= {}
Local aAux		:= {}
Local nX		:= 0
Local aCampos	:= {cEmpAnt,'E1_FILIAL','E1_PREFIXO','E1_NUM','E1_PARCELA','E1_TIPO','E1_CLIENTE','E1_LOJA','E5_SEQ'}

cValInt := CFGA070Int(cMarca, 'SE1', 'E1_BAIXA', cCode)

If !Empty(cValInt)
	aadd(aRetorno,.T.)
	aAux:=Separa(cValInt,'|')
	aadd(aRetorno,aAux)
	aadd(aRetorno,cValInt)
	aRetorno[2][1]:=Padr(aRetorno[2][1],Len(cEmpAnt))
	For nx:=2 to len (aRetorno[2])//corrigindo  o tamanho dos campos
		aRetorno[2][nX]:=Padr(aRetorno[2][nX],TamSX3(aCampos[nx])[1])
	Next
Else
	aadd(aRetorno,.F.)
Endif

Return aRetorno

//-------------------------------------------------------------------
/*{Protheus.doc} MsgUVer(cMensagem,cRotina)
	Função que verifica a versão de uma mensagem única cadastrada no adapter EAI
	
	
	@param	cMensagem		Nome da Mensagem única a ser pesquisada
	@param cRotina		Rotina que possui a IntegDef da Mensagem Unica
	
	@author	Jandir Deodato
	@version	P11
	@since	24/04/2013
	@return	cVersion Versão da mensagem única cadastrada no Configurador.
							
				
*/
//-------------------------------------------------------------------
Static Function MsgUVer(cMensagem,cRotina)
Local aArea		:= GetArea()
Local aAreaXX4	:= {}
Local cVersion	:= '1.000'

If FindFunction("GETROTINTEG") 
	dbSelectArea('XX4')
	aAreaXX4 := XX4->(GetArea())
	XX4->(dbSetOrder(1))
	cRotina := Padr(cRotina,Len(XX4_ROTINA))
	IF XX4->(DbSeek(Xfilial('XX4') + cRotina + PADR(cMensagem,Len(XX4_MODEL))))
		If  XX4->(FieldPos('XX4_SNDVER')) > 0 .And. !Empty(XX4->XX4_SNDVER)
			cVersion := XX4->XX4_SNDVER
		Endif
	Endif
Endif

RestArea(aAreaXX4)
DellArray(@aAreaXX4)

RestArea(aArea)
DellArray(@aArea)
Return cVersion

//-------------------------------------------------------------------
/*/{Protheus.doc} Fi070Rece(oXml)
	Função de processamento do recebimento da baixa a receber - Via mensagem única 
	
	@param	oXml		Objeto Xml ja parseado
	
	@author	Jandir Deodato
	@version	P11
	@since	03/07/2013
	@return	lRet	- Indica se o processamento ocorreu com sucesso ou não
	@Return	cXmlRet - Mensagem Xml gerada no processamento
/*/
//-------------------------------------------------------------------
Function Fi070Rece(oXml)
Local lRet			:= .T.
Local cXmlRet		:= ''
Local cExternalId	:= ''
Local cTitInter		:= ''
Local cMarca		:= ''
Local cRequest		:= ''
Local cPrefix		:= ''
Local cNum			:= ''
Local cParcel		:= ''
Local cTipo			:= ''
Local aArea			:= GetArea()
Local aTitulo		:= {}		
Local aInterBx		:= {}
Local aRet			:= {}
Local nOpc			:= 0

If XmlChildEx(oXml:_TotvsMessage:_BusinessMessage,'_BUSINESSREQUEST') <> nil .and. XmlChildEx(oXml:_TotvsMessage:_BusinessMessage:_BusinessRequest,'_OPERATION') <> NIL
	cRequest := oXml:_TotvsMessage:_BusinessMessage:_BusinessRequest:_Operation:Text
Endif

IF	 Upper(Alltrim(cRequest))=='ACCOUNTRECEIVABLEDOCUMENTDISCHARGE'
	nOpc := 3
ElseIf Upper(Alltrim(cRequest))=='REVERSALOFACCOUNTRECEIVABLEDOCUMENTDISCHARGE'
	nOpc:=5
Else
	lRet := .F.
	cXmlRet += STR0003+ " " //'O conteúdo  da tag Request é inválido ou não foi enviado.'
Endif

If XmlChildEx(oXml:_TotvsMessage:_MessageInformation,'_PRODUCT') <> nil .and. XmlChildEx(oXml:_TotvsMessage:_MessageInformation:_Product,'_NAME') <> NIL
	cMarca := oXml:_TotvsMessage:_MessageInformation:_Product:_Name:Text
Else
	lRet := .F.
	cXmlRet += STR0004 + " "//'Não foi encontrada a tag que identifica a marca integrada.' 
Endif

If(oXml := XmlChildEx(oXml:_TOTVSMessage:_BusinessMessage,'_BUSINESSCONTENT')) == nil //a partir deste ponto, utilizo somente informações da business
	lRet := .F.
	cXmlRet+=STR0005//'BusinessContent não encontrada na mensagem.'	
Endif

If 	lRet
	 cExternalId := Fi070Parse(@oXml,"_InternalId")
	If !Empty (cExternalId)
		aInterBx := F70GetInt(cExternalId, cMarca)
		If (nOpc == 3 .and. !aInterBx[1]) //se inclusão, nao deve achar correspondente. Se estorno, obrigatório ter 
			cTitInter := Fi070Parse(@oXml,'_AccountReceivableDocumentInternalId')
			//aTitulo:=F55GetInt(cTitInter, cMarca,cAlias)//Resgatando os dados do título pelo InternalId
			aTitulo := IntTRcInt(cTitInter,cMarca)//Resgatando os dados do título pelo InternalId
			If aTitulo[1]
				cPrefix := PadR(aTitulo[2][3],TamSX3("E1_PREFIXO")[1])
				cNum := PadR(aTitulo[2][4],TamSX3("E1_NUM")[1])
				cParcel := PadR(aTitulo[2][5],TamSX3("E1_PARCELA")[1])
				cTipo := PadR(aTitulo[2][6],TamSX3("E1_TIPO")[1])
			Else
				lRet := .F.
				cXmlRet := STR0006//'Não foi encontrado o título para baixa.'
			Endif
			DellArray(@aTitulo)			
		ElseIf (nOpc == 5 .and. aInterBx[1])
			cPrefix := PadR(aInterBx[2][3],TamSX3("E1_PREFIXO")[1])
			cNum := PadR(aInterBx[2][4],TamSX3("E1_NUM")[1])
			cParcel := PadR(aInterBx[2][5],TamSX3("E1_PARCELA")[1])
			cTipo := PadR(aInterBx[2][6],TamSX3("E1_TIPO")[1])
		Else 
			lRet := .F.
			If nOpc == 3
				cXmlRet := STR0007//'Já existe movimento de baixa com este InternalId.'
				cXmlRet += " "+STR0008//"Caso deseje modificar esta baixa, é necessário realizar o estorno da baixa e baixar o título novamente."
			Else
				cXmlRet := STR0009//'Não foi encontrada a baixa para realizar o estorno.'
			Endif				
		EndIf
		
		If lRet
			aRet := Fi070Baixa(@oXml,nOpc,cMarca,cPrefix,cNum,cParcel,cTipo,iif(aInterBx[1],aInterBx[2][9],'');
			,cExternalId,iif(aInterBx[1],aInterBx[3],''))//prefixo, num, parcela, tipo
			lRet := aRet[1]
			cXmlRet := aRet[2]
			DellArray(@aRet)
		Endif
		DellArray(@aInterBx)
	Else
		lRet := .F.
		cXmlRet := STR0010//'A tag InternalId não foi encontrada na mensagem.'	
	Endif
Endif		
			
RestArea(aARea)
DellArray(@aArea)

Return {lRet,cXmlRet}

//-------------------------------------------------------------------
/*/{Protheus.doc} Fi070Parse(oXml,cXml)
	Função que parseia o objeto xml e verifica se o nó existe
	
	@param	oXml		Objeto xml a ser parseado
	@param cXml		String a ser verificada no xml
	
	@author	Jandir Deodato
	@version	P11
	@since	03/07/2013
	@return	cRet	conteúdo do no encontrado
/*/
//-------------------------------------------------------------------
Static Function Fi070Parse(oXml,cXml)
Local cRet		:= ''
Local oXmlAux	:= nil

oXmlAux := XmlChildEx( oXml, Upper(cXml) )

If oXmlAux != nil
	cRet := oXmlAux:Text
	oXmlAux := nil
Endif

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} DellArray(aArray)
	Função para liberar a memória de arrays
	
	@param	aArray		Array que será destruido
	
	@author	Jandir Deodato
	@version	P11
	@since	03/07/2013
	@return	nil
/*/
//-------------------------------------------------------------------
Static function DellArray(aArray)

If Valtype(aArray) == 'A'
	aSize(aArray,0)
	aArray := Nil
Else
	aArray := Nil
Endif

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} Fi070Baixa(oXml,nOpc,cMarca,cPrefix,cNum,cParcel,cTipo,cSeq,cExternalId,cInternalId)
	Função de processamento da baixa a receber 
	
	@param	oXml		Objeto Xml ja parseado
	@Param nOpc		Opção da baixa - 3: baixa, 5 - estorno da baixa
	@Param cMarca		Marca integrada
	@param	cPrefix	Prefixo do título
	@param	cNum		Numeo do titulo
	@param cParcel	Parcela do titulo
	@param	cTipo		Tipo do titulo
	@Param cSeq		Sequencia da baixa
	@param cExternalId Codigo externo recebico
	@param	cInternalId	Código Interno
	
	@author	Jandir Deodato
	@version	P11
	@since	03/07/2013
	@return	lRet	- Indica se o processamento ocorreu com sucesso ou não
	@Return	cXmlRet - Mensagem Xml gerada no processamento
							
/*/
//-------------------------------------------------------------------

Function Fi070Baixa(oXml,nOpc,cMarca,cPrefix,cNum,cParcel,cTipo,cSeq,cExternalId,cInternalId)
Local aArea			:= GetArea()
Local aAreaSE1		:= {}
Local aCab			:= {}
Local aBanco	
Local aBaixa
Local aErroAuto		:= {}
Local lRet			:= .T.
Local cXmlRet		:= ''
Local cCliente		:= ''
Local cLoja			:= ''
Local cMotBaixa		:= ''
Local cBanco		:= ''
Local cAgencia		:= ''
Local cNumConta		:= ''
Local cHist			:= ''
Local cLogErro		:= ''
Local cAlias		:= "SE1"
Local cCampo		:= "E1_BAIXA"
Local nBaixa		:= 1
Local nX			:= 0
Local nJuros		:= 0
Local nDespesas		:= 0
Local nMulta		:= 0
Local nDesconto		:= 0
Local nAbat			:= 0
Local nTaxa			:= 0
Local nOpBaixa		:= 1
Local dDtBaixa
Local dDtEntrada
Local aCurrency		:= {}

Private lMsErroAuto		:= .F.
Private lMsHelpAuto		:= .T.
Private lAutoErrNoFile	:= .T.
DEFAULT cIntegSeq		:= '' //variável dentro da fina070. Necessário para garantir a correta sequencia de baixa.

If nOpc==5
	Private aBaixaSE5	:= {}//utilizado para capturar a sequencia de baixa no E5
Endif

DbSelectArea('SE1')
aAreaSE1:=SE1->(GetArea())
SE1->(dbSetOrder(1))//E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO+E1_CLIENTE+E1_LOJA

AADD(aCab,{"E1_PREFIXO",cPrefix,NIL})
AADD(aCab,{"E1_NUM",cNum,NIL})
AADD(aCab,{"E1_PARCELA",cParcel,NIL})
AADD(aCab,{"E1_TIPO",cTipo,NIL})
IF SE1->(dbSeek(xFilial('SE1')+cPrefix+cNum+cParcel+cTipo))
	cCliente:=SE1->E1_CLIENTE
	cLoja:=SE1->E1_LOJA
	AADD(aCab,{"E1_CLIENTE",cCliente,NIL})
	AADD(aCab,{"E1_LOJA",cLoja,NIL})
	If nOpc==3 //inclusão da baixa
		dDtBaixa:=StoD(StrTran(Fi070Parse(@oXml,'_PaymentDate'),"-"))
		If !Empty(dDtBaixa)
			AADD(aCab,{"AUTDTBAIXA",dDtBaixa,NIL}) // Data de Lançamento da Baixa no Sistema (AUTDTBAIXA)
		Endif
		dDtEntrada:=StoD(StrTran(Fi070Parse(@oXml,'_CreditDate'),"-"))
		If !Empty(dDtEntrada)
			AADD(aCab,{"AUTDTCREDITO",dDtEntrada,NIL}) // Data em que o Valor foi Crédito na Conta da Empresa
		Endif
		AADD(aCab,{"AUTVALREC",Val(Fi070Parse(@oXml,'_PaymentValue')),NIL}) // Valor do Pagamento (AUTVALREC)
		nTaxa:=Val(Fi070Parse(@oXml,'_CurrencyRate'))
		If nTaxa > 0
			AADD(aCab,{"AUTTXMOEDA",nTaxa,NIL})
		Else
			aCurrency := IntMoeInt(Fi070Parse(@oXml,'_CurrencyInternalId'),cMarca)
			If aCurrency[1]
				nTaxa := RecMoeda(dDtBaixa,Val(aCurrency[2][3]))
				If nTaxa > 0
					AADD(aCab,{"AUTTXMOEDA",nTaxa,NIL})
				EndIf
			EndIf		
		EndIf
		cMotBaixa:=Fi070Parse(@oXml,"_PaymentMethod")
		cMotBaixa:=RetMotBx(1,cMotBaixa)	
		If !Empty(cMotBaixa)	
			AADD(aCab,{"AUTMOTBX",cMotBaixa,NIL}) //Forma de Baixa
		Endif
		//Dados do banco
		cBanco:=Fi070Parse(@oXml,"_HolderCode")
		If !Empty (cBanco)
			aBanco:=M70GetInt(cBanco,cMarca)
			If aBanco[1]
				AADD(aCab,{"AUTBANCO",aBanco[2][3],NIL}) //Portador
				AADD(aCab,{"AUTAGENCIA",aBanco[2][4],NIL}) //Portador
				AADD(aCab,{"AUTCONTA",aBanco[2][5],NIL}) //Portador
			Else
				cXmlRet:=STR0011//'O banco da baixa não foi encontrado. Verifique.'
				lRet:=.F.
			Endif
			DellArray(@aBanco)
		Endif
		If lRet
			cHist:=Fi070Parse(@oXml,"_HistoryText")
			If !Empty(cHist)
				AADD(aCab,{"AUTHIST",cHist,NIL})
			EndIf
	
			//OtherValues
				iF(oXml:=XmlChildEx(oXml,'_OTHERVALUES')) <> NIL
					nJuros:=Val(Fi070Parse(@oXml,'_InterestValue'))
					If nJuros>0
						AADD(aCab,{"AUTJUROS",nJuros,NIL}) 	//Valor de Juros Pagos (AUTJUROS)
					EndIf
					nDesconto:=Val(Fi070Parse(@oXml,'_DiscountValue'))
					If nDesconto > 0
						AADD(aCab,{"AUTDESCONT",nDesconto,NIL}) 	//Valor de Desconto Concedido (AUTDESCONT)
					EndIf
					nAbat:=Val(Fi070Parse(@oXml,'_AbatementValue'))
					If nAbat > 0
						AADD(aCab,{"AUTDECRESC",nAbat,NIL}) //Valor de Abatimento (AUTDECRESC)
					EndIf
					nDespesa:=Val(Fi070Parse(@oXml,'_ExpensesValue'))
					If nDespesa >0
						AADD(aCab,{"AUTACRESC",nDespesa,NIL})  //Valor de Despesas Financeiras
					EndIf
					nMulta:=Val(Fi070Parse(@oXml,'_FineValue'))
					If nMulta >0 
						AADD(aCab,{"AUTMULTA",nMulta,NIL})      //Valor da Multa Paga  (AUTMULTA)
					EndIf
				Endif
		//OtherValues
		Endif
	Else//mensagem de estorno de baixa. 
		Sel070Baixa( "VL /V2 /BA /RA /CP /LJ /"+MV_CRNEG,cPrefix, cNum, cParcel,cTipo,,,cCliente,cLoja)
		// baixas na ordem que foram feitas
		aSort(aBaixaSE5,,, {|x,y| x[9] < y[9] } )
		nOpBaixa:=aScan(aBaixaSE5,{|x|rTrim(x[9])==rTrim(cSeq)})
		If nOpBaixa==0
			nOpBaixa:=1
		Endif
		aSize(aBaixaSE5,0)//zerando o array, pois o mesmo é usado também dentro da fina070
	Endif
	If lRet
		BEGIN TRANSACTION
			MSExecAuto({|x,y,z,a| FINA070(x,y,z,a)},aCab,nOpc,,nOpbaixa)
			//FINA070(aCab,nOpc,,nOpbaixa)
			If lMsErroAuto
				aErroAuto := GetAutoGRLog()
				For nX := 1 To Len(aErroAuto)
					cLogErro += StrTran(StrTran(StrTran(aErroAuto[nX],"<"," "),"-"," "),"/"," ")+" "
				Next nX
				// Monta XML de Erro de execução da rotina automatica.
				lRet:=.F.
				cXMLRet:= cLogErro
				DellArray(@aErroauto)
			Else
				If nOpc==3 // inclusão da baixa
					If Empty(cIntegSeq) .And. Empty(SE5->E5_SEQ) // não carregou a variavel e o campo E5_SEQ, efetuo o rollback
						DisarmTransaction()
						lRet:=.F.
						cXmlRet:=STR0013//'Para utilizar corretamente esta funcionalidade, é necessário atualizar a rotina Baixas a Receber (FINA070)'
					Else
						If Empty(cIntegSeq)
							cIntegSeq := SE5->E5_SEQ
						EndIf
						cInternalId:=F70MontInt(,cPrefix,cNum,cParcel,cTipo,cCliente,cLoja,cIntegSeq)
						CFGA070Mnt( cMarca, cAlias,cCampo, cExternalId, cInternalId ) 
						cXmlRet:='<OriginInternalID>'+cExternalId+'</OriginInternalID>'
		 				cXmlRet+=' <DestinationInternalID>'+cInternalId+'</DestinationInternalID>'
		 			Endif
				Else//estorno da baixa
					CFGA070Mnt( , cAlias,cCampo, , cInternalId,.T. ) //excluindo o de-para
					cXmlRet:='<OriginInternalID>'+cExternalId+'</OriginInternalID>'
		 			cXmlRet+=' <DestinationInternalID>'+cInternalId+'</DestinationInternalID>'
				Endif
			Endif
		END TRANSACTION
	Endif
Else
	lRet:=.F.
	cXmlRet:=STR0006//'Não foi encontrado o título para baixa.'
Endif

RestArea(aAReaSE1)
RestArea(aARea)
DellArray(@aArea)
DellArray(@aAReaSE1)
DellArray(@aCab)

Return{lRet,cXmlRet}

//-------------------------------------------------------------------
/*/{Protheus.doc} RetMotBx
  Resgata o motivo de baixa a partir dos codigos da mensagem unica

@since 05/07/13
@version P11
@param
	nTipo - NUM - Identificação da coluna de retorno
		1 - códigos numéricos - XML
		2 - códigos alfa - PROTHEUS
	cCod - CHAR - Código da Enumeração do XML
@return 
	cRet - CHAR - informação conforme o processo
/*/
//-------------------------------------------------------------------
Static Function RetMotBx( nTipo, cCod )

Local aEnumBxas := { { '001', 'AD' },{ '002', 'AB' },{ '003', 'DEV' },{ '004', 'NC' },;
					   { '005', 'NP' },{ '006', 'BX' },{ '007', 'NOR' },{ '008', 'DAC' },;
					   { '009', 'DEB' },{ '010', 'VEN' }, { '011', 'LIQ' },{ '012', 'FAT' },;
					   { '013', 'CRD' },{ '014', 'CEC' }, {'015','BOL'}}//relacionamento entre motivos de baixa e codigos a serem trafegados
Local nValIdent := 0
Local cMotBxa   := ' '
Local xRet

Default nTipo := 1

If ExistBlock("FI070MOTBX")
	XRet:= 	ExecBlock("FI070MOTBX",.F.,.F.,{aEnumBxas})
	
	if valtype(xRet) = "A"
		aEnumBxas:= XRet
	endIf	
Endif


nValIdent := aScan( aEnumBxas, { |x| x[nTipo]==Alltrim(Upper(cCod)) } )
	
cMotBxa := If( nValIdent > 0, Padr(aEnumBxas[nValIdent][ Iif(nTipo==1,2,1)],TamSX3('E5_MOTBX')[1]), Space(TamSX3('E5_MOTBX')[1] ) )

DellArray(@aEnumBxas)
Return cMotBxa

//-------------------------------------------------------------------
/*/{Protheus.doc} Fi070Respo(oXml)
	Trata a response da mensagem única
	
	@param	oXml		Objeto xml recebico
	
	
	@author	Jandir Deodato
	@version	P11
	@since	03/07/2013
	@return	nil
/*/
//-------------------------------------------------------------------
Function Fi070Respo(oXml)
Local cMarca	:= ''
Local cValInt	:= ''
Local cValExt	:= ''
Local lEstorno	:= .F.
Local lRet		:= .T.
Local nCount	:= 0
Local cXmlRet	:= ''


If XmlChildEx(oXml:_TotvsMessage:_MessageInformation,'_TRANSACTION') != NIL
	If Alltrim(Upper(oXml:_TotvsMessage:_MessageInformation:_Transaction:Text))== 'REVERSALOFACCOUNTRECEIVABLEDOCUMENTDISCHARGE'
		lEstorno:=.T.
	Endif
Endif

If XmlChildEx(oXml:_TOTVSMessage:_ResponseMessage:_ProcessingInformation:_Status,'TEXT') != Nil
	If AllTrim(Upper(oXml:_TOTVSMessage:_ResponseMessage:_ProcessingInformation:_Status:Text)) == "ERROR" //Retorno da mensagem com erro
		If ValType(oXml:_TOTVSMessage:_ResponseMessage:_ProcessingInformation:_ListOfMessages:_Message) != "A"
			// Transforma em array
			XmlNode2Arr(oXml:_TOTVSMessage:_ResponseMessage:_ProcessingInformation:_ListOfMessages:_Message, "_Message")
		EndIf		
		
		For nCount := 1 To Len(oXml:_TOTVSMessage:_ResponseMessage:_ProcessingInformation:_ListOfMessages:_Message)
			cXmlRet += oXml:_TOTVSMessage:_ResponseMessage:_ProcessingInformation:_ListOfMessages:_Message[nCount]:Text + Chr(10)
		Next nCount
		
		lRet := .F.
	EndIf
EndIf

If FindFunction("CFGA070Mnt") .And. !lEstorno .And. lRet //no estorno, já excluiu a relação de de-para
	If XmlChildEx(oXml:_TotvsMessage:_MessageInformation:_Product,'_NAME') != nil 					
		cMarca :=  oXml:_TotvsMessage:_MessageInformation:_Product:_Name:Text
	EndIf
   	If XmlChildEx(oXml:_TOTVSMessage:_ResponseMessage:_ReturnContent,'_ORIGININTERNALID') != NIL
   		cValInt := oXml:_TOTVSMessage:_ResponseMessage:_ReturnContent:_OriginInternalID:Text
   	EndIf
   	If XmlChildEx(oXml:_TOTVSMessage:_ResponseMessage:_ReturnContent,'_DESTINATIONINTERNALID') != nil
   	   cValExt := oXml:_TOTVSMessage:_ResponseMessage:_ReturnContent:_DestinationInternalID:Text
   	EndIf 
	If !Empty(cValExt) .And. !Empty(cValInt)
	   CFGA070Mnt( cMarca, "SE1", "E1_BAIXA", cValExt, cValInt )
 	Endif
Endif

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} Fi070Depen(cXml)
	Avalia as dependencias da mensagem de baixa
	
	@param	cXml		Xml que será devolvido
	
	
	@author	Jandir Deodato
	@version	P11
	@since	03/07/2013
	@return	boolean
/*/
//-------------------------------------------------------------------
Function Fi070Depen(cXml)
Local lRet	:= .T.

Default cXml := ''

If !FindFunction('F55MontInt') .or. !FindFunction ('M70GetInt') .or. !FindFunction('F10MontInt') .or. !FindFunction ('C40MontInt')
	lRet:=.F.
	cXml+=STR0014//"Para utilizar esta funcionalidade, é necessário atualizar os adapters FINI055, MATI070, FINI010I e CTBI140. Entre em contato com o Suporte Totvs."
Endif

Return lRet