#INCLUDE "PROTHEUS.CH"
#INCLUDE "FINA080.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "FWADAPTEREAI.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³INTEGDEF  ºAutor  ³Wilson de Godoi      º Data ³ 07/03/2012 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Descri‡„o ³ M.U Baixa de Contas a Pagar    		                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ FINI080()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ºDesc.     ³Função para a interação com EAI                             º±±
±±º          ³envio e recebimento                                         º±±
±±º          ³                                                            º±±
±±º          ³                                                            º±±
±±º          ³ Contas a Pagar                                             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FINI080( cXml, nType, cTypeMsg )

Local lRet := .T.
Local cXmlRet := ''
Local cEvent := 'upsert'
Local cErroXml := ""
Local cWarnXml := ""
Local aArea := GetArea()
Local aAreaSE2 := {}
Local aAreaSE5 := {}
local aAreaXX4 := {}
Local nTaxa := 0.0
Local nX
Local nI		:= 0
Local aImposto	:= {"IRRF"}
Local cValorImp := "0" //valor do imposto em caracter para concatenar
Local cImpBase	:= "0.0"
Local cCmpImp	:= ""
Local aCab := {}
Local nOpcExec
Local aStrut
Local cFili 	:= CriaVar("E5_FILIAL")
Local cPrefix 	:= CriaVar("E5_PREFIXO")
Local cNum 		:= CriaVar("E5_NUMERO")
Local cParcel 	:= CriaVar("E5_PARCELA")
Local cTipo 	:= CriaVar("E5_TIPO")
Local cCliFor   := CriaVar("E5_CLIFOR")
Local cLoja 	:= CriaVar("E5_LOJA") 	// variaveis utilizadas para melhor visualização do seek
Local cSeq  	:= Criavar("E5_SEQ") 	// Sequencia de Baixas Parciais
Local cLogErro:= ""
Local aErroAuto:= {}
Local lVarMem:= .F.
Local cRequest :=""
Local cMuFornVer:='1.000' // variavel para controlar a versão da mensagem unica de fornecedor.

Private lMsErroAuto := .F.
Private lMsHelpAuto := .T.
Private lAutoErrNoFile := .T.
Private oXmlFinA080 :=nil

dbSelectArea("SE2")
aAreaSE2:= SE2->(GetArea())

dbSelectArea("SE5")
aAreaSE5:= SE5->(GetArea())

Do Case
	
	// verificação do tipo de transação recebimento ou envio
	// trata o envio
	Case ( nType == TRANS_SEND )
		//conout ( 'inicio TRANS_SEND' +' '  + cValtoChar( Time() ) )
		
		If !ALTERA
			aStrut := SE5->(dbStruct())
			For nX:= 1 To Len(aStrut)
				M->&(aStrut[nX][1]) := SE5->&(aStrut[nX][1])
			Next nX        
			
			cRequest:= "ReversalOfAccountPayableDocumentDischarge"
			cXMLRet +='<BusinessRequest>'
			cXMLRet +=	'<Operation>'+cRequest+'</Operation>'
			cXMLRet +='</BusinessRequest>'
			cXMLRet +='<BusinessContent>'
			cXMLRet +=      '<InternalId>'+F80MontInt(,SE2->E2_PREFIXO ,SE2->E2_NUM,SE2->E2_PARCELA,SE2->E2_TIPO,SE2->E2_FORNECE,SE2->E2_LOJA,SE5->E5_SEQ)+'</InternalId>'
			cXMLRet +=		'<CancelDate>' 	+ Transform(dToS(dDataBase),"@R 9999-99-99") + '</CancelDate>'	// Data de Cancelamento da Baixa
			cXMLRet +='</BusinessContent>'
		Else
			cRequest:= "AccountPayableDocumentDischarge"
			cXMLRet +='<BusinessRequest>'
			cXMLRet +=	'<Operation>'+cRequest+'</Operation>'
			cXMLRet +='</BusinessRequest>'
			cXMLRet +='<BusinessContent>'
			If FindFunction('F55MontInt')
				cXMLRet +=		'<AccountPayableDocumentInternalId>'+F55MontInt(,SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,SE2->E2_TIPO, SE2->E2_FORNECE,SE2->E2_LOJA,'SE2')+'</AccountPayableDocumentInternalId>'
			Else
				cXMLRet +=		'<AccountPayableDocumentInternalId>'+SE2->E2_FILIAL + SE2->E2_PREFIXO +  SE2->E2_NUM + SE2->E2_PARCELA + SE2->E2_TIPO + SE2->E2_FORNECE+ SE2->E2_LOJA+'</AccountPayableDocumentInternalId>'
			Endif
			cXMLRet +=      '<InternalId>'+F80MontInt(,SE2->E2_PREFIXO ,SE2->E2_NUM,SE2->E2_PARCELA,SE2->E2_TIPO,SE2->E2_FORNECE,SE2->E2_LOJA,SE5->E5_SEQ)+'</InternalId>'
			cXMLRet +=		'<CompanyId>'  	 	+ cEmpAnt + '</CompanyId>'
			cXMLRet +=		'<BranchId>' 		+ cFilAnt		+ '</BranchId>'
			cXMLRet +=		'<PaymentDate>' 	+ Transform(dToS(SE5->E5_DATA),"@R 9999-99-99") + '</PaymentDate>'	// Data em que o Cliente Efetuou o Pagamento do Título
			cXMLRet +=		'<PaymentValue>'	+ CValToChar(SE5->E5_VALOR) + '</PaymentValue>'	  		//Valor do Pagamento
			
			//Envia valor do imposto do IRRF
			cXMLRet +=		'<TAXES>'
			
			aAreaXX4:= XX4->(GetArea())
			
			SA2->(dbSetOrder(1)) 
			SA2->(DbSeek(xFilial("SA2") + SE5->E5_CLIFOR + SE5->E5_LOJA))
			
			RestArea(aAreaXX4)
			
			dbSelectArea("SE5")
			
			For nI := 1 to Len(aImposto)
				cImposto := aImposto[nI]
					
				if cImposto == "IRRF"
					//verifica o tipo do cliente
					If AllTrim(SA2->A2_TIPO) == "J"
						cImposto += "-PJ"
					Elseif AllTrim(SA2->A2_TIPO) == "F"
						cImposto += "-PF"
					endif
					
					//verifica  se é gerado na emissão ou na baixa
					If AllTrim(SA2->A2_CALCIRF) == "1"
						//verifica se é primeira baixa
						If SE2->E2_SALDO + SE5->E5_VALOR + SE5->E5_VLDESCO - SE5->E5_VLJUROS - SE5->E5_VLMULTA  == SE2->E2_VALOR
							cImpBase	:= IIf(SE5->(FieldPos("E2_BASEIRF")) > 0, CValToChar(SE2->E2_BASEIRF), '0.0')
							cValorImp 	:= CValToChar(SE2->E2_IRRF)
						Else
							cImpBase 	:= "0"
							cValorImp 	:= "0"
						EndIf
						
					ElseIf AllTrim(SA2->A2_CALCIRF) == "2"
						cImpBase := IIf(SE5->(FieldPos("E5_BASEIRF")) > 0, CValToChar(SE5->E5_BASEIRF), '0.0')
						cValorImp := CValToChar(SE5->E5_VRETIRF)
						
					EndIF
					
				endIf
			Next nI
			cXMLRet += 		'<Tax CalculationBasis="' + cImpBase +'" CityCode="' + SA2->A2_COD_MUN + '"  CountryCode="' + SA2->A2_PAIS 
			cXMLRet += 			'" Percentage="0.0" Reason="003" Recalculate="true" ReductionBasedPercent="0.0" StateCode="' + SA2->A2_ESTADO 
			cXMLRet += 			'" Taxe="' + cImposto + '" Value="' + cValorImp + '"/>'
			cXMLRet +=		'</TAXES>'
			
			//Envia outros valores (desconto,Juros e Multas)
			cXMLRet +=		'<OtherValues>'	//@@		
			cXMLRet +=			'<DiscountValue>'	+ CValToChar(SE5->E5_VLDESCO) + '</DiscountValue>'	 	//Valor de Desconto Concedido
			cXMLRet +=			'<InterestValue>'	+ CValToChar(SE5->E5_VLJUROS) + '</InterestValue>'     	//Valor de Juros Pagos
			cXMLRet +=			'<FineValue>'	  	+ CValToChar(SE5->E5_VLMULTA) + '</FineValue>'			//Valor da Multa Paga
			cXMLRet +=		'</OtherValues>'
						
			If FindFunction ('C40MontInt')
				cXMLRet += 		'<CurrencyInternalId>'	+ C40MontInt(,Iif((SE2->E2_MOEDA<10),STrZero(SE2->E2_MOEDA,TAMSx3("CTO_MOEDA")[1],0),cValtoChar(SE2->E2_MOEDA))) +'</CurrencyInternalId>'
			Else
				cXMLRet += 		'<CurrencyInternalId>'	+ Iif((SE2->E2_MOEDA<10),xFilial("CTO")+STrZero(SE2->E2_MOEDA,TAMSx3("CTO_MOEDA")[1],0),xFilial("CTO")+cValtoChar(SE2->E2_MOEDA)) +'</CurrencyInternalId>'
			Endif
			cXMLRet += 	 	'<CurrencyRate>' 	+ cValToChar(SE5->E5_TXMOEDA) + '</CurrencyRate>'
			cMuFornVer:=AllTrim(MSgUVer('CUSTOMERVENDOR','MATA020'))
			If cMuFornVer=='1.000'
				cXMLRet +=		'<VendorInternalId>' 	+ SE2->E2_FORNECE+SE2->E2_LOJA +'</VendorInternalId>'
			ElseIf cMuFornVer=='2.000'
				cXMLRet +=		'<VendorInternalId>' 	+IntForExt(, , SE2->E2_FORNECE, SE2->E2_LOJA, cMuFornVer)[2]+ '</VendorInternalId>'
			Endif			
			cXMLRet +=		'<StoreId>' 		+ SE2->E2_LOJA + '</StoreId>'
			cXMLRet +=		'<PaymentMethodCode>'	+ SE5->E5_MOTBX + '</PaymentMethodCode>' 					//Forma de Baixa
			cXMLRet +=		'<PaymentMeans>'	+ '</PaymentMeans>'    									//Não Temos   Meio de Pagamento (Dinheiro, Cheque, Cartão...)
			If FindFunction ('M70MontInt')
				cXMLRet +=		'<BankInternalId>'   		+ M70MontInt(,SE5->E5_BANCO,SE5->E5_AGENCIA,SE5->E5_CONTA) + '</BankInternalId>'	//banco da baixa
			Else
				cXMLRet +=		'<BankInternalId>'   		+ xFilial("SA6")+SE5->E5_BANCO+SE5->E5_AGENCIA+SE5->E5_CONTA + '</BankInternalId>'	//banco da baixa
			Endif
			//cXMLRet +=		'<BankAgency>'   	+ SE5->E5_AGENCIA + '</BankAgency>'	  					//Portador da Baixa
			//cXMLRet +=		'<BankAccount>'   	+ SE5->E5_CONTA + '</BankAccount>'	  					//Portador da Baixa
			If FindFunction('F10MontInt')
				cXMLRet +=		'<FinancialNatureInternalId>' 	+ F10MontInt(,SE2->E2_NATUREZ) + '</FinancialNatureInternalId>'
			Else
				cXMLRet +=		'<FinancialNatureInternalId>' 	+xFilial('SED')+ SE2->E2_NATUREZ + '</FinancialNatureInternalId>'
			Endif
			cXMLRet +=		'<HistoryText>'		+ SE5->E5_HISTOR + '</HistoryText>'
			cXMLRet += 	'<DischargeSequence>'	+ SE5->E5_SEQ + '</DischargeSequence>'					//Sequência da Baixa. Utilizado para estornar a baixa
			cXMLRet +='</BusinessContent>'
		Endif
		
	Case ( nType == TRANS_RECEIVE )
		//conout ( 'inicio TRANS_RECEIVE' + ' ' + cValtoChar( Time() ) )
		
		Do Case
			//EAI_MESSAGE_WHOIS == retorno da versão do XML para o solicitante
			//condição tratada pelo FrameWork
			Case (cTypeMsg == EAI_MESSAGE_WHOIS )
				cXmlRet := '2.000|2.003'
				
				//EAI_MESSAGE_RESPONSE == resposta de uma BUSINESS_MESSAGE
			Case (cTypeMsg == EAI_MESSAGE_RESPONSE )
				cXmlRet := '<TAGX>RECEPCAO RESPONSE MESSAGE</TAGX>'
				//EAI_MESSAGE_RECEIPT == aviso do recebimento do XML
				//nos casos assíncronos, onde o processamento só é realizado dps
			Case (cTypeMsg == EAI_MESSAGE_RECEIPT )
				cXmlRet := '<TAGX>RECEPCAO RECEIPT MESSAGE</TAGX>'
				
			Case ( cTypeMsg == EAI_MESSAGE_BUSINESS )
			cXmlRet := '<TAGX>RECEPCAO MESSAGE_BUSINESS</TAGX>'
				
		EndCase
		//conout ( 'fim TRANS_RECEIVE' + ' ' +  cValtoChar( Time() ) )
EndCase

RestArea(aAreaSE5) 
RestArea(aAreaSE2)
RestArea( aArea )
//conout ( 'Fim da INTEGDEF' + ' ' +  cValtoChar( Time() ) )
cXmlRet:=EncodeUTF8(cXmlRet)
Return { lRet, cXmlRet }


//-------------------------------------------------------------------
/*{Protheus.doc} F80MontInt
Recebe um registro no Protheus e gera o InternalId deste registro

@param		cFil		Filial do Registro
@Param		cPrefix	Prefixo do titulo
@param		cNum		Numeo do titulo
@param		cparcel	parcela do titulo
@param		cTipo		Tipo do titulo
@param		cFornece	Fornecedor do titulo
@param		cLoja		Loja do título		
@param   cSequencia  Sequencia da baixa do titulo

@author  Jandir Deodato
@version P11.8
@since   30/04/13
@return  cRetorno - Retorna o InternalId do registro

@sample  exemplo de retorno - {'Empresa'|'xFilial'|'Prefixo'|'Numero'|'Parcela'|'Tipo'|'Fornecedor'|'Loja'|'Sequencia}}
								//		01		02				03		04			05		06			07		08			09
*/			
//-------------------------------------------------------------------
Function F80MontInt(cFil,cPrefix,cNum,cParcel,cTipo,cFornece,cLoja,cSequencia)

Local cRetCode:=''

Default cFil:=xFilial('SE2')

cFil:=xFilial("SE2",cFil)

cRetCode:=cEmpAnt+'|'+rTrim(cFil)+'|'+rTrim(cPrefix)+'|'+rTrim(cNum)+'|'+rTrim(cParcel)+'|'+rTrim(cTipo)+'|'+rTrim(cFornece)+'|'+rTrim(cLoja)+'|'+rTrim(cSequencia)


Return cRetCode

//-------------------------------------------------------------------
/*{Protheus.doc} F80GetInt
Recebe um codigo, busca seu internalId e faz a quebra da chave

@param   cCode		 InternalID recebido na mensagem.
@param   cMarca      Produto que enviou a mensagem


@author  Jandir Deodato
@version P11.8
@since   30/04/13
@return  aRetorno Array contendo os campos da chave primaria do titulo a receber,a sequencia da baixa  e o seu internalid.

@sample  exemplo de retorno - {.T., {'Empresa', 'xFilial', 'Prefixo', 'Numero', 'Parcela','Tipo','cFornece','Loja',Sequecia},InternalId}
*/										//   01          02         03        04          05      06     07         08    09
//-------------------------------------------------------------------


Function F80GetInt(cCode, cMarca)
//a função já esta implementada para a ocasiao de implementar a recepção da baixa.
Local cValInt:=''
Local aRetorno:={}
Local aAux:={}
Local nX:=0
Local aCampos:={cEmpAnt,'E2_FILIAL','E2_PREFIXO','E2_NUM','E2_PARCELA','E2_TIPO','E2_FORNECE','E2_LOJA','E5_SEQ'}



cValInt:= CFGA070Int(cMarca, 'SE2', 'E2_BAIXA', cCode)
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

Local aArea:=GetArea()
Local aAreaXX4:={}
Local cVersion:='1.000'
If FindFunction("GETROTINTEG") 
	dbSelectArea('XX4')
	aAreaXX4:=XX4->(GetArea())
	XX4->(dbSetOrder(1))
	cRotina:=Padr(cRotina,Len(XX4_ROTINA))
	IF XX4->(DbSeek(Xfilial('XX4')+cRotina+PADR(cMensagem,Len(XX4_MODEL))))
		If  XX4->(FieldPos('XX4_SNDVER'))> 0 .and. ! Empty(XX4->XX4_SNDVER)
			cVersion:=XX4->XX4_SNDVER
		Endif
	Endif
	RestArea(aAreaXX4)
Endif

RestArea(aArea)
Return cVersion
