#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWADAPTEREAI.CH"
#INCLUDE "NGMUCH.CH"

#DEFINE _nVERSAO 07 //Versao do fonte

#DEFINE __WHOIS__ '1.000|1.001' //Versão mensagem suportada pelo adapter
#DEFINE __ADAPT__ 'NGMUSTOLVL' //Adapter
#DEFINE __DESCR__ 'StockLevel' //Nome da mensagem unica

//Declara versões das mensagens utilizadas nos InternalId's
Static cVersao	 := RTrim(PmsMsgUVer('STOCKLEVEL'	, 'NGMUSTOLVL')) //Consulta Saldo
Static cVersaoLoc := RTrim(PmsMsgUVer('WAREHOUSE'	, 'AGRA045')) //Local
Static cVersaoPro := RTrim(PmsMsgUVer('ITEM'		, 'MATA010')) //Produto

//---------------------------------------------------------------------
/*/{Protheus.doc} NGMUStoLvl
Realiza chamada para a funcao responsavel pela integracao com mensagem 
unica (IntegDef) para Consulta de Saldo. 

@param cProduto	codigo do produto
@param cArmazem	codigo do armazem (local estoque)
@param lEmpenho	indica se deve substrair quantidade empenhada do total
@author Hugo R. Pereira
@author Felipe Nathan Welter
@since 18/07/12
@version MP11
@return nRetSaldo *
/*/
//---------------------------------------------------------------------
Function NGMUStoLvl(cProduto, cArmazem, lEmpenho)
	
	Local nRetSaldo := 0
	Default lEmpenho := .F.
	
	dbSelectArea("SB2")
	dbSetOrder(1)
	If dbSeek(xFilial("SB2") + cProduto + cArmazem)
	
		//chamada do integdef
		MsgRun(STR0023,__DESCR__,; //'Aguarde integração com backoffice...'
				{|| FWIntegDef(__ADAPT__, EAI_MESSAGE_BUSINESS, TRANS_SEND, Nil, __ADAPT__) })
		
		nRetSaldo := SB2->B2_QATU
		If lEmpenho
			nRetSaldo -= SB2->B2_QEMP  //B2_QEMPN
		EndIf
		
	EndIf
	
	//*o retorno e' o saldo, porem recomenda-se utilizar funcoes de leitura
	//de saldo em estoque pois a tabela SB2 foi atualizada no integdef
	
Return nRetSaldo

//---------------------------------------------------------------------
/*/{Protheus.doc} IntegDef
Integracao com Mensagem Unica.
- Consulta de Saldo. [SB2]

@author Hugo R. Pereira
@author Felipe Nathan Welter
@since 18/07/12
@version MP11
@return aRet  [1] lRet - Define se o envio foi realizado com sucesso. [.T. = True; .F. = False]
			  [2] cXMLRet - String do conteudo do xml.
/*/
//---------------------------------------------------------------------
Static Function IntegDef( cXML, nTypeTrans, cTypeMessage )
	
	Local lRet := .F.
	Local cXMLRet := ""
	Local aRetXML := {}
	
	//Recebimento de mensagem XML de outro sistema
	If nTypeTrans == TRANS_RECEIVE
		
		//Mensagem enviada de outro sistema
		If cTypeMessage == EAI_MESSAGE_BUSINESS
			lRet    := .T.
			cXMLRet := ''	
		
		//Retorno da mensagem XML enviada para outro sistema	
		ElseIf cTypeMessage == EAI_MESSAGE_RESPONSE
			aRetXML := fRespXML(cXML, nTypeTrans, cTypeMessage)
			lRet	 := aRetXML[1]
			cXMLRet := aRetXML[2]
			
		//Versão da mensagem suportada pelo Adapter		
		ElseIf cTypeMessage == EAI_MESSAGE_WHOIS
			lRet    := .T.
			cXMLRet += __WHOIS__
		Endif
	
	//Envio de mensagem XML para outro sistema	
	ElseIf nTypeTrans == TRANS_SEND
		aRetXML := fSendXML()	
		lRet	 := aRetXML[1]	
		cXMLRet := aRetXML[2]
	EndIf
	
	//ajusta o XML pois com o caracter < o parser espera uma tag XML
	cXmlRet := StrTran(cXmlRet,'< --',':::')
	
	//Ponto de entrada para alteração do XML
	If ExistBlock("NGMUPE01")
   		cXMLRet := ExecBlock("NGMUPE01",.F.,.F.,{cXmlRet, lRet, __ADAPT__ ,1})
	Endif	

Return { lRet, cXMLRet }

//-------------------------------------------------------------------
/*/{Protheus.doc} fSendXML
Mensagem de envio

@author  Lucas Guszak
@version P11
@since   21/05/2014
/*/
//-------------------------------------------------------------------
Static Function fSendXML()
	
	Local lRet := .T.
	Local cXMLSend := ""
	Local cInternalId := ""
	Local cLocalEstoq := ""
	
	If cVersao == '1.000'
		cInternalId := xFilial("SB1") + '|' + SB2->B2_COD
		cLocalEstoq := xFilial("NNR")+"|"+SB2->B2_LOCAL
	Else
		cInternalId := IntProExt(/*cEmpresa*/,/*cFilial*/,SB2->B2_COD	,cVersaoPro)[2]
		cLocalEstoq := IntLocExt(/*cEmpresa*/,/*cFilial*/,SB2->B2_LOCAL	,cVersaoLoc)[2]
	EndIf
		
	cXMLSend += FWEAIBusRequest( Upper(__DESCR__) )
			
	cXMLSend += '<BusinessContent>'
	cXMLSend += '	<RequestItem>'
	cXMLSend += '		<ItemInternalId>'		 + cInternalId	 + '</ItemInternalId>'
	cXMLSend += '		<WarehouseInternalId>'+ cLocalEstoq + '</WarehouseInternalId>'
	cXMLSend += '	</RequestItem>'
	cXMLSend += '</BusinessContent>'
			
	atualizaSB2() //zera o saldo. caso a consulta online nao esteja operando, a rotina
	//utiliza como procedimento padrao a consulta sobre saldo 0, o que forca a geracao de
	//solicitacao de compra/armazem. e' preferivel que haja solicitacao desnecessãria a ser
	//administrada do que a falta de produto em estoque sem solicitacao de compra
	
Return {lRet, cXMLSend}

//-------------------------------------------------------------------
/*/{Protheus.doc} fRespXML
Mensagem de retorno

@author  Lucas Guszak
@version P11
@since   21/05/2014
/*/
//-------------------------------------------------------------------
Static Function fRespXML(cXML, nTypeTrans, cTypeMessage)
		
	Local lRet := .F.
	Local cError := ""
	Local cWarning := ""
	Local cXMLResp := ""
	Local aRetXML := {}
	
	oXmlMU := XmlParser(cXML, "_", @cError, @cWarning)
				
	If oXmlMU <> Nil .And. Empty(cError) .And. Empty(cWarning)
		
		//Retorno da mensagem XML não apresenta problemas, possui cosistencia em outro ambiente integrado		
		If Upper(oXmlMU:_TOTVSMessage:_ResponseMessage:_ProcessingInformation:_Status:Text) == "OK"
			aRetXML	:= fOkRet(oXmlMU, cXML, nTypeTrans, cTypeMessage)
			lRet		:= aRetXML[1]	
			cXMLResp	:= aRetXML[2]	
		
		//Retorno da mensagem XML apresenta problemas, não possui cosistencia em outro ambiente integrado						
		ElseIf Upper(oXmlMU:_TOTVSMESSAGE:_RESPONSEMESSAGE:_PROCESSINGINFORMATION:_STATUS:Text) == "ERROR"
			aRetXML	:= fErrorRet(oXmlMU, cXML, nTypeTrans, cTypeMessage)
			lRet		:= aRetXML[1]	
			cXMLResp	:= aRetXML[2]			
		EndIf			
	EndIf

Return {lRet, cXMLResp}

//-------------------------------------------------------------------
/*/{Protheus.doc} fOkRet
Atualiza o estoque com as informacoes do retorno da mensagem, mas se o
retorno for incosistente com o SigaMNT, apresenta erro

@author  Lucas Guszak
@version P11
@since   21/05/2014
/*/
//-------------------------------------------------------------------
Static Function fOkRet(oXmlMU, cXML, nTypeTrans, cTypeMessage)
	
	Local aAux := {}
	Local lRet := .T.
	Local cObs := ""
	Local cXMLOk := ""
	
	//Valida e instancia a atualizacao de estoque
	aAux := atualizaSB2(oXmlMU)
	If !aAux[1]
		lRet := aAux[1]
		cXMLOk := aAux[2]
		cObs := STR0015+AllTrim(SB2->B2_COD)+"."+CRLF  //"Problema com o backoffice na consulta de saldo online para o produto "
		cObs += STR0005+cXMLOk  //'Motivo: '
		MsgAlert(cObs+CRLF+STR0007,STR0008)  //"Para mais detalhes consulte o log do EAI."##"Integração BackOffice"
		NGIntMULog(__ADAPT__,cValToChar(nTypeTrans)+"|"+cTypeMessage,cXML)
	Else
		lRet := aAux[1]
	EndIf

Return {lRet, cXMLOk}

//-------------------------------------------------------------------
/*/{Protheus.doc} fErrorRet
Apresenta erro no retorno

@author  Lucas Guszak
@version P11
@since   21/05/2014
/*/
//-------------------------------------------------------------------
Static Function fErrorRet(oXmlMU, cXML, nTypeTrans, cTypeMessage)

	Local xObj
	Local nX := 0
	Local cObs := ""
	Local cXMLError := ""
	
	cObs := STR0015+AllTrim(SB2->B2_COD)+"."+CRLF  //"Problema com o backoffice na consulta de saldo online para o produto "
	cObs += STR0005  //'Motivo: '
	xObj := oXmlMU:_TOTVSMessage:_ResponseMessage:_ProcessingInformation:_ListOfMessages:_Message
	cObs += NGMUError( xObj )
	
	cXMLError := cObs	
							
	MsgAlert(cObs+CRLF+STR0007,STR0008)  //"Para mais detalhes consulte o log do EAI."##"Integração BackOffice"		
	NGIntMULog(__ADAPT__,cValToChar(nTypeTrans)+"|"+cTypeMessage,cXML)

Return {.F., cXMLError}

//---------------------------------------------------------------------
/*/{Protheus.doc} atualizaSB2
Atualiza o saldo da tabela SB2.

@param oXmlMU	XML recebido no layout StockTurnOver, atualiza saldo com base no arquivo,
            	ou zera saldo no caso de nao passar parametro
@author Felipe Nathan Welter
@author Hugo R. Pereira
@since 18/07/12
@version MP11
@return cError descricao do erro (se houver)
/*/
//---------------------------------------------------------------------
Static Function atualizaSB2(oXmlMU)
	
	Local cProdIntId	:= '' //Id de integração do Produto
	Local cLocalIntId	:= '' //Id de integração do Local
	Local nCurrent		:= 0  //Saldo (quantidade) total em estoque
	Local nAvailable	:= 0  //Saldo (quantidade) disponível em estoque
	Local nBooked		:= 0  //Saldo (quantidade) reservado em estoque
	Local nValueOfCSA	:= 0
	Local nAverageUIC	:= 0
	Local cCloseDate
	
	Local cFilProd := ''
	Local cProduto := ''
	Local cLocal	 := ''
	Local cRetObs  := ''
	Local aAux := {}
	Local lRet := .T.
	
	If oXmlMU <> Nil
		
		//Código do produto de integração RM/DataSul...
		cRefer	:= oXmlMU:_TOTVSMessage:_MessageInformation:_Product:_Name:Text 
	
		//-------------------------------------------			
		// Tratamento do retorno da mensagem
		//-------------------------------------------
		cProdIntId		:= fConverte(oXmlMU,"C",.T.,"ItemInternalId") 
		cLocalIntId	:= fConverte(oXmlMU,"C",.T.,"WarehouseInternalId") 
		nCurrent		:= fConverte(oXmlMU,"N",.T.,"CurrentStockAmount") 	
		nAvailable		:= fConverte(oXmlMU,"N",.T.,"AvailableStockAmount") 
		nBooked		:= fConverte(oXmlMU,"N",.T.,"BookedStockAmount") 
		nValueOfCSA	:= fConverte(oXmlMU,"N",.T.,"ValueOfCurrentStockAmount") 
		nAverageUIC	:= fConverte(oXmlMU,"N",.T.,"AverageUnitItemCost")
		cCloseDate		:= fConverte(oXmlMU,"D",.F.,"ClosingStockDate")
			
		//ATUALIZACAO DOS SALDOS E CUSTOS DO PRODUTO
		If cProdIntId <> nil .And. !Empty(cProdIntId) .And. cLocalIntId <> nil .And. !Empty(cLocalIntId)
			
			//-------------------------------------------			
			// Pesquisa e valida De/Para de Produto
			//-------------------------------------------
			aAux := IntProInt( cProdIntId, cRefer, cVersaoPro)
			If !aAux[1]
				lRet	 := aAux[1]
				cRetObs := aAux[2]
			Else
				cFilProd := Padr(aAux[2,2],FWSizeFilial())
				cProduto := Padr(aAux[2,3],TamSx3("B2_COD")[1])
			EndIf
			
			//-------------------------------------------			
			// Pesquisa e valida De/Para de Local
			//-------------------------------------------
			aAux := IntLocInt( cLocalIntId, cRefer, cVersaoLoc)
			If !aAux[1]
				lRet	 := aAux[1]
				cRetObs := aAux[2]
			Else
				cLocal	:= Padr(aAux[2,3],TamSx3("NNR_CODIGO")[1])
			EndIf			
			
			//-------------------------------------------			
			// Atualização de  saldos dos produtos
			//-------------------------------------------			
			If lRet			
				//Cria saldo do produto, caso nao haja
				dbSelectArea("SB2")
				dbSetOrder(01)
				If !dbSeek(NGTROCAFILI("SB2",cFilProd)+cProduto+cLocal)
					CriaSB2(cProduto,cLocal)
				EndIf
										
				//Atualiza manualmente valores de saldo na tabela SB2
				RecLock("SB2",.F.)
				SB2->B2_QEMP    := nBooked		//quantidade empenhada
				SB2->B2_QATU    := nAvailable	//saldo atual
				SB2->B2_VATU1   := nValueOfCSA	//ValueOfCurrentStockAmount
				SB2->B2_CM1     := nAverageUIC	//AverageUnitItemCost # UnitItemCost
				MsUnLock("SB2")
			EndIf
		EndIf
		
		//-------------------------------------------	
		//ATUALIZACAO DA DATA DE FECHAMENTO DE ESTOQUE
		//-------------------------------------------	
		If cVersao <> '1.000' .And. cCloseDate <> nil .And. !Empty(cCloseDate)
			//Atualiza data do ultimo fechamento de estoque
			NGALTSX6("MV_ULMES","X6_CONTEUD",cCloseDate)
		EndIf	
		
	EndIf
	
	If !lRet .Or. oXmlMU == Nil
		//Cria saldo do produto (que esta posicionado), caso nao haja
		dbSelectArea("SB2")
		dbSetOrder(01)
		If !dbSeek(NGTROCAFILI("SB2",SB2->B2_FILIAL)+SB2->B2_COD+SB2->B2_LOCAL)
			CriaSB2(SB2->B2_COD,SB2->B2_LOCAL)
		EndIf
		
		RecLock("SB2",.F.)
		SB2->B2_QEMP    := 0 //quantidade empenhada
		SB2->B2_QATU    := 0 //saldo atual
		SB2->B2_SALPEDI := 0 //saldo previsto para entrar
		SB2->B2_VATU1   := 0 //ValueOfCurrentStockAmount
		SB2->B2_CM1     := 0 //AverageUnitItemCost # UnitItemCost
		MsUnLock("SB2")
	EndIf
	
Return {lRet, cRetObs}

//-------------------------------------------------------------------
/*/{Protheus.doc} fConverte
Converte os valores provenientes do XML

@param   oXml XML recebido no layout ValidateCustomerVendor
@param   cTipoRet Tipo do retorno
@param   cElement Elemento da mensagem.

@author  Lucas Guszak
@version P11
@since   20/05/2014
/*/
//-------------------------------------------------------------------
Static Function fConverte(oXmlMU, cTipoRet, lItem, cElement)
   
	Local xValor	:= If(cTipoRet == "N",0,nil)
	Local cItem	:= If(lItem, "ReturnItem:_","")
	Local cContent	:= "oXmlMU:_TOTVSMessage:_ResponseMessage:_ReturnContent:_"+cItem+cElement+":Text"
   
	If Type(cContent) != "U" .And. !Empty(&(cContent))
		Do Case
			Case cTipoRet == "C"
				xValor := &(cContent)
			Case cTipoRet == "N"
				xValor := Val(&(cContent))	
			Case cTipoRet == "D"
				xValor := StrTran(SubStr(&(cContent),1,10),'-','')
			Case cTipoRet == "L"
				xValor := If(&(cContent)=="true",.T.,.F.)
		EndCase
	EndIf
	
Return xValor