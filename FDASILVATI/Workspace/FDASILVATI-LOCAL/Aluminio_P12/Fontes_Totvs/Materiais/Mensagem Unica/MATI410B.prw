#Include "Protheus.ch"
#Include "RwMake.ch"
#Include "TopConn.ch"
#Include "FWAdapterEAI.ch"
#Include "MATI410B.CH"

/*
{Protheus.doc} MATI410A(cXML,nTypeTrans,cTypeMessage,cVersion)
	Rastreabilidade de pedidos de compra e venda                                
		
	@param	cXML      		Conteudo xml para envio/recebimento
	@param nTypeTrans		Tipo de transacao. (Envio/Recebimento)              
	@param	cTypeMessage  Tipo de mensagem. (Business Type, WhoIs, etc)
	@param	cVersion		Versão em uso
	
	@retorno aRet			Array contendo o resultado da execucao e a mensagem Xml de retorno.
				aRet[1]	(boolean) Indica o resultado da execução da função
				aRet[2]	(caracter) Mensagem Xml para envio                             
	
	@author	Rodrigo Machado Pontes
	@version	P11
	@since	17/03/2013
*/

Function MATI410B( cXML, nTypeTrans, cTypeMessage, cVersion) 

Local cError		:= ""
Local cWarning	:= ""
Local cNumero		:= ""
Local cTipoRast	:= ""
Local cXMLRet		:= ""
Local cFilRast	:= ""
Local cMarca		:= ""
Local cValExt		:= ""
Local cValInt		:= ""
Local nI			:= 0
Local aItens		:= {}
Local aRatCC		:= {}
Local aRatPrj		:= {}
Local lRet			:= .T.
Local aNota		:= {}
Local aPedido		:= {}
Local aArea		:= GetArea()

Private oXmlOrder	:= Nil

If ( nTypeTrans == TRANS_SEND )

	cXMLRet += '<BusinessRequest>'
	cXMLRet += 	'<Operation>MATI410B</Operation>'						
	cXMLRet += '</BusinessRequest>'
	
	cXMLRet += '<BusinessContent>'
	
	If AllTrim(FunName()) == "MATA410" //Pedido de Venda
		cXMLRet += 	'<InternalId>' + cEmpAnt + '|' + xFilial("SC5") + '|' + SC5->C5_NUM + '</InternalId>'
		cXMLRet += 	'<CompanyInternalId>' + cEmpAnt + '|' + xFilial("SC5") + '</CompanyInternalId>'
		cXMLRet += 	'<CompanyId>' + cEmpAnt + '</CompanyId>'
		cXMLRet += 	'<BranchId>' + xFilial("SC5") + '</BranchId>'
		cXMLRet += 	'<Type>001</Type>'
	Elseif AllTrim(FunName()) == "MATA120" .Or. AllTrim(FunName()) == "MATA121" //Pedido de Compra
		cXMLRet += 	'<InternalId>' + cEmpAnt + '|' + xFilial("SC7") + '|' + SC7->C7_NUM + '</InternalId>'
		cXMLRet += 	'<CompanyInternalId>' + cEmpAnt + '|' + xFilial("SC7") + '</CompanyInternalId>'
		cXMLRet += 	'<CompanyId>' + cEmpAnt + '</CompanyId>'
		cXMLRet += 	'<BranchId>' + xFilial("SC7") + '</BranchId>'
		cXMLRet += 	'<Type>000</Type>'
	Endif
	
	cXMLRet += '</BusinessContent>'
	

Elseif ( nTypeTrans == TRANS_RECEIVE )

	If	( cTypeMessage == EAI_MESSAGE_WHOIS )
		
		cXMLRet := '1.000'
	
	//-- Recebimento da Business Message
	ElseIf ( cTypeMessage == EAI_MESSAGE_BUSINESS )
		
		oXmlOrder := XmlParser( cXml, "_", @cError, @cWarning )
		
		//Valida se houve erro no parser
		If ( oXmlOrder <> Nil ) .And. ( Empty(cError) ) .And. ( Empty(cWarning) )
			
			If Type("oXmlOrder:_TotvsMessage:_MessageInformation:_Product:_Name:Text") <> "U" 					
				cMarca :=  oXmlOrder:_TotvsMessage:_MessageInformation:_Product:_Name:Text
			Endif
			
			If Type("oXmlOrder:_TOTVSMessage:_BusinessMessage:_BusinessContent:_InternalId:Text") <> "U"
				cValExt := oXmlOrder:_TOTVSMessage:_BusinessMessage:_BusinessContent:_InternalId:Text
			Endif
			
			If Type("oXmlOrder:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Type:Text") <> "U"
				cTipoRast	:= AllTrim(oXmlOrder:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Type:Text)
			Endif
			
			If cTipoRast == "000" //Pedido de Compra
				cValInt:= CFGA070Int(cMarca,"SC7","C7_NUM",cValExt)
				If !Empty(cValInt)
					cNumero	:= AllTrim(Separa(cValInt,"|")[3])
					cFilRast	:= AllTrim(Separa(cValInt,"|")[2])
					
					aPedido	:= FTDadosPed(cNumero,cFilRast,"PC")
					aNota		:= FTDadosNota(cNumero,cFilRast,"E")
				Endif
			Elseif cTipoRast == "001" //Pedido de Venda
				cValInt:= CFGA070Int(cMarca,"SC5","C5_NUM",cValExt)
				If !Empty(cValInt)
					cNumero	:= AllTrim(Separa(cValInt,"|")[3])
					cFilRast	:= AllTrim(Separa(cValInt,"|")[2])
					
					aPedido	:= FTDadosPed(cNumero,cFilRast,"PV")
					aNota		:= FTDadosNota(cNumero,cFilRast,"S")
				Endif
			Endif
						
			If Len(aPedido) > 0
				cXMLRet += '<ReturnTraceability>'
				
				For nI	:= 1 To Len(aPedido)
					aItens		:= aPedido[nI,7]
					aRatCC		:= aPedido[nI,8]
					aRatPrj	:= aPedido[nI,9]
					//Dados do Pedido
					cXMLRet += 	'<InternalId>' + AllTrim(cEmpAnt) + '|' + AllTrim(cFilRast) + '|' + AllTrim(aPedido[nI,1]) + '</InternalId>'
					cXMLRet += 	'<CompanyInternalId>' + AllTrim(cEmpAnt) + '|' + AllTrim(cFilRast) + '</CompanyInternalId>'
					cXMLRet += 	'<CompanyId>' + AllTrim(cEmpAnt) + '</CompanyId>'
					cXMLRet += 	'<BranchId>' + AllTrim(cFilRast) + '</BranchId>'
					cXMLRet += 	'<Number>' + AllTrim(aPedido[nI,1]) + '</Number>'
					cXMLRet += 	'<Status>' + AllTrim(aPedido[nI,6]) + '</Status>'
					cXMLRet += 	'<RegisterDate>' + AllTrim(Transform(aPedido[nI,2],"@R 9999-99-99")) + '</RegisterDate>'
					cXMLRet += 	'<DeliveryDate>' + AllTrim(Transform(aPedido[nI,3],"@R 9999-99-99")) + '</DeliveryDate>'
					cXMLRet += 	'<CustomerVendorInternalId>' + AllTrim(cEmpAnt) + '|' + AllTrim(cFilRast) + '|' + AllTrim(aPedido[nI,4]) + '</CustomerVendorInternalId>'
					cXMLRet += 	'<Value>' + cValToChar(aPedido[nI,5]) + '</Value>'
					cXMLRet += 	'<Type>' + cTipoRast + '</Type>'
					cXMLRet += INTXMLITENS(aItens,aRatCC,aRatPrj,cFilRast)
				Next nI
				
				If Len(aNota) > 0
					cXMLRet += 	'<ListOfTraceability>'
					
					//Dados da rastreabilidade
					For nI := 1 To Len(aNota)
						aItens		:= aNota[nI,08]
						aRatCC		:= aNota[nI,09]
						aRatPrj	:= aNota[nI,10]
						
						cXMLRet += 		'<Invoice>' //Dados da Nota
						If aNota[nI,12] == "PC" //Pedido de compra
							cXMLRet += 			'<InternalId>' + AllTrim(cEmpAnt) + '|' + AllTrim(cFilRast) + '|' + AllTrim(aNota[nI,1]) + '|' + AllTrim(aNota[nI,2]) + '|' + AllTrim(aNota[nI,4]) + '</InternalId>'
						Elseif aNota[nI,12] == "PV" //Pedido de venda
							cXMLRet += 			'<InternalId>' + AllTrim(cEmpAnt) + '|' + AllTrim(cFilRast) + '|' + AllTrim(aNota[nI,1]) + '|' + AllTrim(aNota[nI,2]) + '</InternalId>'
						Endif
						cXMLRet += 			'<CompanyInternalId>' + AllTrim(cEmpAnt) + '|' + AllTrim(cFilRast) + '</CompanyInternalId>'
						cXMLRet += 			'<CompanyId>' + AllTrim(cEmpAnt) + '</CompanyId>'
						cXMLRet += 			'<BranchId>' + AllTrim(cFilRast) + '</BranchId>'
						cXMLRet += 			'<Number>' + AllTrim(aNota[nI,1]) + '</Number>'
						cXMLRet += 			'<Serie>' + AllTrim(aNota[nI,2]) + '</Serie>'
						cXMLRet += 			'<TypeOfDocument>' + AllTrim(aNota[nI,5]) + '</TypeOfDocument>'
						cXMLRet += 			'<Status>' + AllTrim(aNota[nI,7]) + '</Status>'
						cXMLRet += 			'<IssueDate>' + AllTrim(Transform(aNota[nI,3],"@R 9999-99-99")) + '</IssueDate>'
						cXMLRet += 			'<CustomerVendorInternalId>' + AllTrim(cEmpAnt) + '|' + AllTrim(cFilRast) + '|' + AllTrim(aNota[nI,4]) + '</CustomerVendorInternalId>'
						cXMLRet += 			'<Value>' + AllTrim(cValToChar(aNota[nI,6])) + '</Value>'
						cXMLRet += 			'<Type>' + AllTrim(cTipoRast) + '</Type>'
						cXMLRet += INTXMLITENS(aItens,aRatCC,aRatPrj,cFilRast)
						//Amarração
						cXMLRet += 			'<ListOfParentInternalId>'
						cXMLRet += 				'<ParentInternalId>'
						cXMLRet += 					'<InternalId>' + AllTrim(cEmpAnt) + '|' + AllTrim(cFilRast) + '|' + AllTrim(aNota[nI,11]) + '</InternalId>'
						If aNota[nI,12] == "PC" //Pedido de compra
							cXMLRet += 					'<TypeCode>000</TypeCode>'
						Elseif aNota[nI,12] == "PV" //Pedido de venda
							cXMLRet += 					'<TypeCode>001</TypeCode>'
						Endif
						cXMLRet += 				'</ParentInternalId>'
						cXMLRet += 			'</ListOfParentInternalId>'
						cXMLRet += 		'</Invoice>'
					Next nI
					cXMLRet += 	'</ListOfTraceability>'
				Endif
				cXMLRet +=	'</ReturnTraceability>'
			Else
				cXMLRet := EncodeUTF8(STR0001) //"Nenhuma informação a ser visualizada!."
			Endif
		Endif
	Endif
Endif		
			
RestArea(aArea)

Return {lRet,cXMLRet}

/*
{Protheus.doc} FTDadosPed(cNumero,cFilRast,cTipo)
	Dados do pedido de compra ou venda                                          
		
	@param	cNumero		Numero do pedido                   
	@param cFilRast   	Filial para rastrear                                
	@param	cTipo         Tipo de pedido ("PC" - Pedido de compra, "PV" - Pedido de venda)
	
	@retorno aRet			Array contendo o resultado do rastreio.
				aRet[1]	(caracter) Numero do pedido                       
				aRet[2]	(date)     Data de emissão                                     
				aRet[3]	(date)     Data de entrega        
				aRet[4]	(caracter) Numero do cliente/fornecedor
				aRet[5]	(float)    Valor total do pedido  
				aRet[6]	(caracter) Situação do pedido     
				aRet[7]	(array)    Array contendo os itens do pedido
				aRet[8]	(array)    Array contendo o rateio por centro de custo
				aRet[9]	(array)    Array contendo o rateio por projeto
	
	@author	Rodrigo Machado Pontes
	@version	P11
	@since	19/03/2013
*/

Static Function FTDadosPed(cNumero,cFilRast,cTipo)

Local cQry			:= ""
Local aItens		:= {}
Local aRatCC		:= {}
Local aRatPrj		:= {}
Local aRet			:= {}
//Pedido de venda
Local aAreaSC5	:= {}
Local aAreaSC6	:= {}
Local aAreaAGG	:= {}
//Pedido de compra
Local aAreaSC7	:= {}
Local aAreaSCH	:= {}
Local aAreaAJ7	:= {}
			
If cTipo == "PV"
	
	aAreaSC5	:= SC5->(GetArea())
	aAreaSC6	:= SC6->(GetArea())
	aAreaAGG	:= AGG->(GetArea())

	cQry := " SELECT C5_EMISSAO,"
	cQry += "        C5_CLIENTE,"
	cQry += "        C5_LIBEROK,"
	cQry += "        C5_NOTA,"
	cQry += "        C5_BLQ,"
	cQry += "        C6_ENTREG,"
	cQry += "        Round(Sum(C6_VALOR), 2) AS C6_VALOR"
	cQry += " FROM " + RetSqlName("SC5") + " C5,"
	cQry += RetSqlName("SC6") + " C6"
	cQry += " WHERE  C5.D_E_L_E_T_ = ''"
	cQry += "        AND C6.D_E_L_E_T_ = ''"
	cQry += "        AND C5.C5_NUM = C6.C6_NUM"
	cQry += "        AND C5.C5_NUM = '" + cNumero + "'"
	If CFGTabExclus("SC5")
		cQry += "    AND C5.C5_FILIAL = C6.C6_FILIAL"
		cQry += "    AND C5.C5_FILIAL = '" + cFilRast + "'"
	Endif
	cQry += " GROUP  BY C5_EMISSAO,"
	cQry += "           C5_CLIENTE,"
	cQry += "           C5_LIBEROK,"
	cQry += "           C5_NOTA,"
	cQry += "           C5_BLQ,"
	cQry += "           C6_ENTREG"
	
	cQry := ChangeQuery(cQry)
		
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"CAB",.T.,.T.)
	
	DbSelectArea("CAB")
	CAB->(DbGotop())
	While CAB->(!EOF())
		If Empty(CAB->C5_LIBEROK) .And. Empty(CAB->C5_NOTA) .And. Empty(CAB->C5_BLQ)
			cSituacao := STR0002 //"Pedido em aberto"
		Elseif !Empty(CAB->C5_NOTA) .Or. CAB->C5_LIBEROK == "E" .And. Empty(CAB->C5_BLQ)
			cSituacao := STR0003 //"Pedido encerrado"
		Elseif !Empty(CAB->C5_LIBEROK) .And. Empty(CAB->C5_NOTA) .And. Empty(CAB->C5_BLQ)
			cSituacao := STR0004 //"Pedido liberado"
		Elseif CAB->C5_BLQ == "1"
			cSituacao := STR0005 //"Pedido bloqueado por regra"
		Elseif CAB->C5_BLQ == "2"
			cSituacao := STR0006 //"Pedido bloqueado por verba"
		Endif
		
		//Itens da NF Saida
		cQry := " SELECT C6_ITEM,"
		cQry += "        C6_PRODUTO,"
		cQry += "        C6_UM,"
		cQry += "        C6_QTDVEN,"
		cQry += "        C6_PRCVEN,"
		cQry += "        Round(C6_VALOR, 2) AS C6_VALOR,"
		cQry += "        C6_LOCAL,"
		cQry += "        C6_PROJPMS,"
		cQry += "        C6_TASKPMS"
		cQry += " FROM " + RetSqlName("SC6") + " C6"
		cQry += " WHERE  C6.D_E_L_E_T_ = ''"
		cQry += "        AND C6.C6_NUM = '" + cNumero + "'"
		If CFGTabExclus("SC6")
			cQry += "    AND C6.C6_FILIAL = '" + cFilRast + "'"
		Endif
		
		cQry := ChangeQuery(cQry)
		
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"ITENS",.T.,.T.)
		
		DbSelectArea("ITENS")
		ITENS->(DbGotop())
		While ITENS->(!EOF())
			aAdd(aItens,{ITENS->C6_ITEM,ITENS->C6_PRODUTO,ITENS->C6_UM,ITENS->C6_QTDVEN,ITENS->C6_PRCVEN,ITENS->C6_VALOR,ITENS->C6_LOCAL})

			//Verifica se possui projeto e tarefa
			If !Empty(ITENS->C6_PROJPMS) .And. !Empty(ITENS->C6_TASKPMS)
				aAdd(aRatPrj,{ITENS->C6_PROJPMS,ITENS->C6_TASKPMS,ITENS->C6_QTDVEN,ITENS->C6_PRODUTO,"0001"})
			Endif
			ITENS->(DbSkip())
		Enddo
	
		ITENS->(DbCloseArea())
		
		//Rateio Centro de Custo
		cQry := " SELECT AGG_ITEMPD,"
		cQry += "        AGG_CC,"
		cQry += "        Sum(AGG_PERC) AS PERC"
		cQry += " FROM " + RetSqlName("AGG") + " AGG"
		cQry += " WHERE  AGG.D_E_L_E_T_ = ''"
		cQry += "        AND AGG.AGG_PEDIDO = '" + cNumero + "'"
		If CFGTabExclus("AGG")
			cQry += "    AND AGG.AGG_FILIAL = '" + cFilRast + "'"
		Endif
		cQry += " GROUP  BY AGG.AGG_ITEMPD,"
		cQry += "           AGG.AGG_CC"
		
		cQry := ChangeQuery(cQry)
		
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"RATCC",.T.,.T.)
		
		DbSelectArea("RATCC")
		RATCC->(DbGotop())
		While RATCC->(!EOF())
			aAdd(aRatCC,{RATCC->AGG_CC,RATCC->PERC,RATCC->AGG_ITEMPD})
			RATCC->(DbSkip())
		Enddo
		
		RATCC->(DbCloseArea())
		
		aAdd(aRet,{cNumero,CAB->C5_EMISSAO,CAB->C6_ENTREG,CAB->C5_CLIENTE,CAB->C6_VALOR,cSituacao,aItens,aRatCC,aRatPrj})
		
		aItens		:= {}
		aRatCC		:= {}
		aRatPrj	:= {}

		CAB->(DbSkip())
	Enddo
	
	CAB->(DbCloseArea())
	
	RestArea(aAreaSC5)
	RestArea(aAreaSC6)
	RestArea(aAreaAGG)
	
Elseif cTipo == "PC"
	
	aAreaSC7	:= SC7->(GetArea())
	aAreaSCH	:= SCH->(GetArea())
	aAreaAJ7	:= AJ7->(GetArea())
	
	cQry := " SELECT C7_EMISSAO,"
	cQry += "        C7_DATPRF,"
	cQry += "        C7_FORNECE,"
	cQry += "        Round(Sum(C7_TOTAL),2) AS VALOR"
	cQry += " FROM " + RetSqlName("SC7") + " C7"
	cQry += " WHERE  C7.D_E_L_E_T_ = ''"
	cQry += "        AND C7.C7_NUM = '" + cNumero + "'"
	If CFGTabExclus("SC7")
		cQry += "    AND C7.C7_FILIAL = '" + cFilRast + "'"
	Endif
	cQry += " GROUP  BY C7.C7_NUM,"
	cQry += "           C7.C7_EMISSAO,"
	cQry += "           C7.C7_DATPRF,"
	cQry += "           C7.C7_FORNECE"
	
	cQry := ChangeQuery(cQry)
		
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"CAB",.T.,.T.)
		
	DbSelectArea("CAB")
	CAB->(DbGotop())
	While CAB->(!EOF())
		cSituacao	:= MP410BSitRast("PC",cNumero,cFilRast)
		
		//Itens do Pedido de compra
		cQry := " SELECT C7_ITEM,"
		cQry += "        C7_PRODUTO,"
		cQry += "        C7_UM,"
		cQry += "        C7_QUANT,"
		cQry += "        Round(C7_PRECO,2) as C7_PRECO,"
		cQry += "        Round(C7_TOTAL,2) as C7_TOTAL,"
		cQry += "        C7_LOCAL"
		cQry += " FROM " + RetSqlName("SC7") + " C7"
		cQry += " WHERE  C7.D_E_L_E_T_ = ''
		cQry += "        AND C7.C7_NUM = '" + cNumero + "'"
		If CFGTabExclus("SC7")
			cQry += "    AND C7.C7_FILIAL = '" + cFilRast + "'"
		Endif
		
		cQry := ChangeQuery(cQry)
		
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"ITENS",.T.,.T.)
	
		DbSelectArea("ITENS")
		ITENS->(DbGotop())
		While ITENS->(!EOF())
			aAdd(aItens,{ITENS->C7_ITEM,ITENS->C7_PRODUTO,ITENS->C7_UM,ITENS->C7_QUANT,ITENS->C7_PRECO,ITENS->C7_TOTAL,ITENS->C7_LOCAL})
			ITENS->(DbSkip())
		Enddo
		
		ITENS->(DbCloseArea())
		
		//Rateio por Centro de custo
		cQry := " SELECT CH_ITEMPD,"
		cQry += "        CH_CC,"
		cQry += "        Sum(CH_PERC) AS PERC"
		cQry += " FROM " + RetSqlName("SCH") + " CH"
		cQry += " WHERE  CH.D_E_L_E_T_ = ''"
		cQry += "        AND CH.CH_PEDIDO = '" + cNumero + "'"
		If CFGTabExclus("SCH")
			cQry += "    AND CH.CH_FILIAL = '" + cFilRast + "'"
		Endif
		cQry += " GROUP  BY CH_ITEMPD,"
		cQry += "           CH_CC"
		
		cQry := ChangeQuery(cQry)
		
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"RATCC",.T.,.T.)
		
		DbSelectArea("RATCC")
		RATCC->(DbGotop())
		While RATCC->(!EOF())
			aAdd(aRatCC,{RATCC->CH_CC,RATCC->PERC,RATCC->CH_ITEMPD})
			RATCC->(DbSkip())
		Enddo
		
		RATCC->(DbCloseArea())
		
		//Rateio Projeto
		cQry := " SELECT AJ7_COD,"
		cQry += "        AJ7_PROJET,"
		cQry += "        AJ7_TAREFA,"
		cQry += "        AJ7_QUANT,"
		cQry += "        AJ7_REVISA"
		cQry += " FROM " + RetSqlName("AJ7") + " AJ7"
		cQry += " WHERE  AJ7.D_E_L_E_T_ = ''"
		cQry += "        AND AJ7.AJ7_NUMPC = '" + cNumero + "'"
		If CFGTabExclus("AJ7")
			cQry += "    AND AJ7.AJ7_FILIAL = '" + cFilRast + "'"
		Endif
		cQry += " GROUP BY AJ7_COD,"
		cQry += "          AJ7_PROJET,"
		cQry += "          AJ7_TAREFA,"
		cQry += "          AJ7_QUANT,"
		cQry += "          AJ7_REVISA"
		
		cQry := ChangeQuery(cQry)
		
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"RATPRJ",.T.,.T.)
		
		DbSelectArea("RATPRJ")
		RATPRJ->(DbGotop())
		While RATPRJ->(!EOF())
			aAdd(aRatPrj,{RATPRJ->AJ7_PROJET,RATPRJ->AJ7_TAREFA,RATPRJ->AJ7_QUANT,RATPRJ->AJ7_COD,RATPRJ->AJ7_REVISA})
			RATPRJ->(DbSkip())
		Enddo
		
		RATPRJ->(DbCloseArea())
		
		aAdd(aRet,{cNumero,CAB->C7_EMISSAO,CAB->C7_DATPRF,CAB->C7_FORNECE,CAB->VALOR,cSituacao,aItens,aRatCC,aRatPrj})
				
		aItens		:= {}
		aRatCC		:= {}
		aRatPrj	:= {}
	
		CAB->(DbSkip())
	Enddo
	
	CAB->(DbCloseArea())
	
	RestArea(aAreaSC7)
	RestArea(aAreaSCH)
	RestArea(aAreaAJ7)
	
Endif

Return aRet

/*
{Protheus.doc} FTDadosNota(cNumero,cFilRast,cTipo)
	Dados do pedido de compra ou venda                                          
		
	@param	cNumero		Numero do pedido                   
	@param cFilRast   	Filial para rastrear                                
	@param	cTipo         Tipo de pedido ("E" - Nota de entrada, "S" - Nota de saida)
	
	@retorno aRet			Array contendo o resultado do rastreio.
				aRet[01]	(caracter) Numero da nota                         
				aRet[02]	(caracter) Serie da nota                                       
				aRet[03]	(date)     Data de emissão        
				aRet[04]	(caracter) Numero do cliente/fornecedor
				aRet[05]	(caracter) Tipo da notado pedido  
				aRet[06]	(float)    Valor total da nota    
				aRet[07]	(caracter) Situação da nota                 
				aRet[08]	(array)    Array contendo os itens da nota            
				aRet[09]	(array)    Array contendo o rateio por centro de custo
				aRet[10]	(array)    Array contendo o rateio por projeto
				aRet[11]	(caracter) Numero do pedido original da nota   
				aRet[12]	(caracter) originado por "PC" - Pedido de compra, "PV" - Pedido de venda
	
	@author	Rodrigo Machado Pontes
	@version	P11
	@since	19/03/2013
*/

Static Function FTDadosNota(cNumero,cFilRast,cTipo)

Local aRet			:= {}
Local cQry			:= ""
Local cSituacao	:= ""
Local aItens		:= {}
Local aRatCC		:= {}
Local aRatPrj		:= {}
//Nota de saida
Local aAreaSF2	:= {}
Local aAreaSD2	:= {}
Local aAreaAGH	:= {}
Local aAreaAFS	:= {}
//Nota de entrada
Local aAreaSF1	:= {}
Local aAreaSD1	:= {}
Local aAreaSDE	:= {}
Local aAreaAFN	:= {}

If cTipo == "S" //NFS
	
	aAreaSF2	:= SF2->(GetArea())
	aAreaSD2	:= SD2->(GetArea())
	aAreaAGH	:= AGH->(GetArea())
	aAreaAFS	:= AFS->(GetArea())
	
	//Cabeçalho da NF Saida
	cQry := " SELECT F2_DOC,"
	cQry += "        F2_SERIE,"
	cQry += "        F2_EMISSAO,"
	cQry += "        F2_CLIENTE,"
	cQry += "        F2_TIPO,"
	cQry += "        Round(F2_VALBRUT, 2) AS F2_VALBRUT,"
	cQry += "        F2_CHVNFE"
	cQry += " FROM " + RetSqlName("SF2" ) + " F2,"
	cQry += RetSqlName("SD2") + " D2"
	cQry += " WHERE  F2.D_E_L_E_T_ = ''"
	cQry += "        AND D2.D_E_L_E_T_ = ''"
	cQry += "        AND F2.F2_DOC = D2.D2_DOC"
	cQry += "        AND F2.F2_SERIE = D2.D2_SERIE"
	cQry += "        AND F2.F2_CLIENTE = D2.D2_CLIENTE"
	cQry += "        AND D2.D2_PEDIDO = '" + cNumero + "'"
	If CFGTabExclus("SF2")
		cQry += "    AND D2.D2_FILIAL = '" + cFilRast + "'"
	Endif
	cQry += " GROUP  BY F2.F2_DOC,"
	cQry += "           F2.F2_SERIE,"
	cQry += "           F2.F2_EMISSAO,"
	cQry += "           F2.F2_CLIENTE,"
	cQry += "           F2.F2_TIPO,"
	cQry += "           F2.F2_VALBRUT,"
	cQry += "           F2.F2_CHVNFE"

	cQry := ChangeQuery(cQry)
		
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"CAB",.T.,.T.)
		
	DbSelectArea("CAB")
	CAB->(DbGotop())
	While CAB->(!EOF())
		If Empty(CAB->F2_CHVNFE)
			cSituacao := STR0007 //"Não Transmitida"
		Elseif !Empty(CAB->F2_CHVNFE)
			cSituacao := STR0008 //"Transmitida"
		Endif
		
		//Itens da NF Saida
		cQry := " SELECT D2_ITEM,"
		cQry += "        D2_COD,"
		cQry += "        D2_UM,"
		cQry += "        D2_QUANT,"
		cQry += "        D2_PRCVEN,"
		cQry += "        D2_TOTAL,"
		cQry += "        D2_LOCAL"
		cQry += " FROM " + RetSqlName("SD2") + " D2"
		cQry += " WHERE  D2.D_E_L_E_T_ = ''"
		cQry += "        AND D2.D2_DOC = '" + CAB->F2_DOC + "'"
		cQry += "        AND D2.D2_SERIE = '" + CAB->F2_SERIE + "'"
		If CFGTabExclus("SD2")
			cQry += "    AND D2.D2_FILIAL = '" + cFilRast + "'"
		Endif
		
		cQry := ChangeQuery(cQry)
		
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"ITENS",.T.,.T.)
	
		DbSelectArea("ITENS")
		ITENS->(DbGotop())
		While ITENS->(!EOF())
			aAdd(aItens,{ITENS->D2_ITEM,ITENS->D2_COD,ITENS->D2_UM,ITENS->D2_QUANT,ITENS->D2_PRCVEN,ITENS->D2_TOTAL,ITENS->D2_LOCAL})
			ITENS->(DbSkip())
		Enddo
	
		ITENS->(DbCloseArea())
		
		//Rateio Centro de Custo
		cQry := " SELECT AGH_ITEMPD,"
		cQry += "        AGH_CC,"
		cQry += "        Sum(AGH_PERC) AS PERC"
		cQry += " FROM " + RetSqlName("AGH") + " AGH"
		cQry += " WHERE  AGH.D_E_L_E_T_ = ''"
		cQry += "        AND AGH.AGH_NUM = '" + CAB->F2_DOC + "'"
		cQry += "        AND AGH.AGH_SERIE = '" + CAB->F2_SERIE + "'"
		If CFGTabExclus("AGH")
			cQry += "    AND AGH.AGH_FILIAL = '" + cFilRast + "'"
		Endif
		cQry += " GROUP  BY AGH.AGH_ITEMPD,"
		cQry += "           AGH.AGH_CC"
		
		cQry := ChangeQuery(cQry)
		
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"RATCC",.T.,.T.)
		
		DbSelectArea("RATCC")
		RATCC->(DbGotop())
		While RATCC->(!EOF())
			aAdd(aRatCC,{RATCC->AGH_CC,RATCC->PERC,RATCC->AGH_ITEMPD})
			RATCC->(DbSkip())
		Enddo
		
		RATCC->(DbCloseArea())
		
		//Rateio Projeto
		cQry := " SELECT AFS_COD,"
		cQry += "        AFS_PROJET,"
		cQry += "        AFS_TAREFA,"
		cQry += "        AFS_QUANT,"
		cQry += "        AFS_REVISA"
		cQry += " FROM " + RetSqlName("AFS") + " AFS"
		cQry += " WHERE  AFS.D_E_L_E_T_ = ''"
		cQry += "        AND AFS.AFS_DOC = '" + CAB->F2_DOC + "'"
		cQry += "        AND AFS.AFS_SERIE = '" + CAB->F2_SERIE + "'"
		If CFGTabExclus("AFS")
			cQry += "    AND AFS.AFS_FILIAL = '" + cFilRast + "'"
		Endif
		cQry += " GROUP BY AFS_COD,"
		cQry += "        AFS_PROJET,"
		cQry += "        AFS_TAREFA,"
		cQry += "        AFS_QUANT,"
		cQry += "        AFS_REVISA"
		
		cQry := ChangeQuery(cQry)
		
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"RATPRJ",.T.,.T.)
	
		DbSelectArea("RATPRJ")
		RATPRJ->(DbGotop())
		While RATPRJ->(!EOF())
			aAdd(aRatPrj,{RATPRJ->AFS_PROJET,RATPRJ->AFS_TAREFA,RATPRJ->AFS_QUANT,RATPRJ->AFS_COD,RATPRJ->AFS_REVISA})
			RATPRJ->(DbSkip())
		Enddo
		
		RATPRJ->(DbCloseArea())
		
		aAdd(aRet,{CAB->F2_DOC,CAB->F2_SERIE,CAB->F2_EMISSAO,CAB->F2_CLIENTE,CAB->F2_TIPO,CAB->F2_VALBRUT,cSituacao,aItens,aRatCC,aRatPrj,cNumero,"PV"})
		
		aItens		:= {}
		aRatCC		:= {}
		aRatPrj	:= {}
		
		CAB->(DbSkip())
	Enddo
	
	CAB->(DbCloseArea())
		
	RestArea(aAreaSF2)
	RestArea(aAreaSD2)
	RestArea(aAreaAGH)
	RestArea(aAreaAFS)

Elseif cTipo == "E" //NFE

	aAreaSF1	:= SF1->(GetArea())
	aAreaSD1	:= SD1->(GetArea())
	aAreaSDE	:= SDE->(GetArea())
	aAreaAFN	:= AFN->(GetArea())
	
	cQry := " SELECT F1_DOC,"
	cQry += "        F1_SERIE,"
	cQry += "        F1_STATUS,"
	cQry += "        F1_EMISSAO,"
	cQry += "        F1_FORNECE,"
	cQry += "        F1_TIPO,"
	cQry += "        Round(F1_VALBRUT, 2) AS F1_VALBRUT"
	cQry += " FROM " + RetSqlName("SF1" ) + " F1,"
	cQry += RetSqlName("SD1") + " D1"
	cQry += " WHERE  F1.D_E_L_E_T_ = ''"
	cQry += "        AND D1.D_E_L_E_T_ = ''"
	cQry += "        AND F1.F1_DOC = D1.D1_DOC"
	cQry += "        AND F1.F1_SERIE = D1.D1_SERIE"
	cQry += "        AND F1.F1_FORNECE = D1.D1_FORNECE"
	cQry += "        AND D1.D1_PEDIDO = '" + cNumero + "'"
	If CFGTabExclus("SF1")
		cQry += "    AND D1.D1_FILIAL = '" + cFilRast + "'"
	Endif
	cQry += " GROUP  BY F1.F1_DOC,"
	cQry += "           F1.F1_SERIE,"
	cQry += "           F1.F1_STATUS,"
	cQry += "           F1.F1_EMISSAO,"
	cQry += "           F1.F1_FORNECE,"
	cQry += "           F1.F1_TIPO,"
	cQry += "           F1.F1_VALBRUT"
	
	cQry := ChangeQuery(cQry)
		
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"CAB",.T.,.T.)
		
	DbSelectArea("CAB")
	CAB->(DbGotop())
	While CAB->(!EOF())
		If Empty(CAB->F1_STATUS)
			cSituacao := STR0009 //"NF Não Classificada"
		Elseif AllTrim(CAB->F1_STATUS) == "B"
			cSituacao := STR0010 //"NF Bloqueada"
		Elseif AllTrim(CAB->F1_STATUS) == "C"
			cSituacao := STR0011 //"NF Bloqueada s/classf."
		Elseif AllTrim(CAB->F1_TIPO) == "N"
		 	cSituacao := STR0012 //"NF Normal"
		Elseif AllTrim(CAB->F1_TIPO) == "P"
		 	cSituacao := STR0013 //"NF de Compl. IPI"
		Elseif AllTrim(CAB->F1_TIPO) == "I"
			cSituacao := STR0014 //"NF de Compl. ICMS"
		Elseif AllTrim(CAB->F1_TIPO) == "C"
			cSituacao := STR0015 //"NF de Compl. Preco/Frete"
		Elseif AllTrim(CAB->F1_TIPO) == "B"
			cSituacao := STR0016 //"NF de Beneficiamento"
		Elseif AllTrim(CAB->F1_TIPO) == "D"
			cSituacao := STR0017 //"NF de Devolucao"
		Endif
		
		//Itens da NF Entrada
		cQry := " SELECT D1_ITEM,"
		cQry += "        D1_COD,"
		cQry += "        D1_UM,"
		cQry += "        D1_QUANT,"
		cQry += "        D1_VUNIT,"
		cQry += "        D1_TOTAL,"
		cQry += "        D1_LOCAL"
		cQry += " FROM " + RetSqlName("SD1") + " D1"
		cQry += " WHERE  D1.D_E_L_E_T_ = ''"
		cQry += "        AND D1.D1_DOC = '" + CAB->F1_DOC + "'"
		cQry += "        AND D1.D1_SERIE = '" + CAB->F1_SERIE + "'"
		If CFGTabExclus("SD1")
			cQry += "    AND D1.D1_FILIAL = '" + cFilRast + "'"
		Endif
		
		cQry := ChangeQuery(cQry)
		
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"ITENS",.T.,.T.)
	
		DbSelectArea("ITENS")
		ITENS->(DbGotop())
		While ITENS->(!EOF())
			aAdd(aItens,{ITENS->D1_ITEM,ITENS->D1_COD,ITENS->D1_UM,ITENS->D1_QUANT,ITENS->D1_VUNIT,ITENS->D1_TOTAL,ITENS->D1_LOCAL})
			ITENS->(DbSkip())
		Enddo
		
		ITENS->(DbCloseArea())
		
		//Rateio Centro de Custo
		cQry := " SELECT DE_ITEMNF,"
		cQry += "        DE_CC,"
		cQry += "        Sum(DE_PERC) AS PERC"
		cQry += " FROM " + RetSqlName("SDE") + " DE"
		cQry += " WHERE  DE.D_E_L_E_T_ = ''"
		cQry += "        AND DE.DE_DOC = '" + CAB->F1_DOC + "'"
		cQry += "        AND DE.DE_SERIE = '" + CAB->F1_SERIE + "'"
		If CFGTabExclus("SDE")
			cQry += "    AND DE.DE_FILIAL = '" + cFilRast + "'"
		Endif
		cQry += " GROUP  BY DE.DE_ITEMNF,"
		cQry += "           DE.DE_CC"
		
		cQry := ChangeQuery(cQry)
		
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"RATCC",.T.,.T.)
		
		DbSelectArea("RATCC")
		RATCC->(DbGotop())
		While RATCC->(!EOF())
			aAdd(aRatCC,{RATCC->DE_CC,RATCC->PERC,RATCC->DE_ITEMNF})
			RATCC->(DbSkip())
		Enddo
		
		RATCC->(DbCloseArea())
		
		//Rateio Projeto
		cQry := " SELECT AFN_COD,"
		cQry += "        AFN_PROJET,"
		cQry += "        AFN_TAREFA,"
		cQry += "        AFN_QUANT,"
		cQry += "        AFN_REVISA"
		cQry += " FROM " + RetSqlName("AFN") + " AFN"
		cQry += " WHERE  AFN.D_E_L_E_T_ = ''"
		cQry += "        AND AFN.AFN_DOC = '" + CAB->F1_DOC + "'"
		cQry += "        AND AFN.AFN_SERIE = '" + CAB->F1_SERIE + "'"
		If CFGTabExclus("AFN")
			cQry += "    AND AFN.AFN_FILIAL = '" + cFilRast + "'"
		Endif
		cQry += " GROUP BY AFN_COD,"
		cQry += "          AFN_PROJET,"
		cQry += "          AFN_TAREFA,"
		cQry += "          AFN_QUANT,"
		cQry += "          AFN_REVISA"
		
		cQry := ChangeQuery(cQry)
		
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"RATPRJ",.T.,.T.)
		
		DbSelectArea("RATPRJ")
		RATPRJ->(DbGotop())
		While RATPRJ->(!EOF())
			aAdd(aRatPrj,{RATPRJ->AFN_PROJET,RATPRJ->AFN_TAREFA,RATPRJ->AFN_QUANT,RATPRJ->AFN_COD,RATPRJ->AFN_REVISA})
			RATPRJ->(DbSkip())
		Enddo
		
		RATPRJ->(DbCloseArea())
	
		aAdd(aRet,{CAB->F1_DOC,CAB->F1_SERIE,CAB->F1_EMISSAO,CAB->F1_FORNECE,CAB->F1_TIPO,CAB->F1_VALBRUT,cSituacao,aItens,aRatCC,aRatPrj,cNumero,"PC"})
		
		aItens		:= {}
		aRatCC		:= {}
		aRatPrj	:= {}
		
		CAB->(DbSkip())
	Enddo
	
	CAB->(DbCloseArea())
	
	RestArea(aAreaSF1)
	RestArea(aAreaSD1)
	RestArea(aAreaSDE)
	RestArea(aAreaAFN)
	
Endif
	
Return aRet

/*
{Protheus.doc} CFGTabExclus(cTab)
	Dados do pedido de compra ou venda                                          
		
	@param	cTab		Alias da tabela                  
	
	@retorno lRet		.T. - Se for exclusiva, .F. - compartilhado
	
	@author	Rodrigo Machado Pontes
	@version	P11
	@since	19/03/2013
*/

Function CFGTabExclus(cTab)

Local lRet	:= .F.

DbSelectArea("SX2")
SX2->(DbGotop())
SX2->(DbSetOrder(1))
If SX2->(DbSeek(cTab))
	If SX2->X2_MODO == "E" .Or. SX2->X2_MODOUN == "E" .Or. SX2->X2_MODOEMP == "E"
		lRet := .T.
	Endif
Endif		

Return lRet

/*
{Protheus.doc} INTXMLITENS(aItens,aRatCC,aRatPrj,cFilRast)
	Dados da solicitação de armazem (ou baixa) ou compra                                          
		
	@param	aItens		Itens a serem informados             
	@param aRatCC   	Rateio por centro de custo a ser informado        
	@param	aRatPrj   	Rateio por projeto a ser informado
	@param	cFilRast  	Filial para rastrear
	
	@retorno cRet		XML formatado
				
	@author	Rodrigo Machado Pontes
	@version	P11
	@since	24/03/2013
*/

Function INTXMLITENS(aItens,aRatCC,aRatPrj,cFilRast)

Local cRet		:= ""
Local nK		:= 0
Local nY		:= 0

If Len(aItens) > 0
	cRet += 	'<ListOfItem>'
	For nK	:= 1 To Len(aItens)
    	cRet += 		'<Item>'
    	cRet += 			'<InternalId>' + AllTrim(cEmpAnt) + '|' + AllTrim(cFilRast) + '|' + AllTrim(aItens[nK,1]) + '</InternalId>'
    	cRet += 			'<Number>' + AllTrim(aItens[nK,1]) + '</Number>'
    	cRet += 			'<ItemInternalId>' + AllTrim(cEmpAnt) + '|' + AllTrim(cFilRast) + '|' + AllTrim(aItens[nK,2]) + '</ItemInternalId>'
    	cRet += 			'<UnitofMeasureInternalId>' + AllTrim(cEmpAnt) + '|' + AllTrim(cFilRast) + '|' + AllTrim(aItens[nK,3]) + '</UnitofMeasureInternalId>'
    	cRet += 			'<Quantity>' + AllTrim(cValToChar(aItens[nK,4])) + '</Quantity>'
    	cRet += 			'<UnitPrice>' + AllTrim(cValToChar(aItens[nK,5])) + '</UnitPrice>'
    	cRet += 			'<TotalPrice>' + AllTrim(cValToChar(aItens[nK,6])) + '</TotalPrice>'
    	cRet += 			'<WarehouseInternalId>' + AllTrim(cEmpAnt) + '|' + AllTrim(cFilRast) + '|' + AllTrim(aItens[nK,7]) + '</WarehouseInternalId>'
    	If Len(aRatCC) > 0
    		cRet += 			'<ListOfApportionCost>'
    		For nY := 1 to Len(aRatCC)
    			If AllTrim(aItens[nK,1]) == AllTrim(aRatCC[nY,3])
    				cRet += 			'<ApportionCost>'
    				cRet += 				'<InternalId>' + AllTrim(cEmpAnt) + '|' + AllTrim(cFilRast) + '|' + AllTrim(aRatCC[nY,3]) + '</InternalId>'
      				cRet += 				'<CostCenterInternalId>' + AllTrim(cEmpAnt) + '|' + AllTrim(cFilRast) + '|' + AllTrim(aRatCC[nY,1]) + '</CostCenterInternalId>'
      				cRet += 				'<Percentual>' + AllTrim(cValToChar(aRatCC[nY,2])) + '</Percentual>'
      				cRet += 			'</ApportionCost>'
      			Endif
      		Next nY
      		cRet += 			'</ListOfApportionCost>'
      	Else
      		cRet += 			'<ListOfApportionCost/>'
      	Endif
      	If Len(aRatPrj) > 0
      		cRet += 			'<ListOfApportionTask>'
      		For nY := 1 to Len(aRatPrj)
      			If AllTrim(aItens[nK,2]) == AllTrim(aRatPrj[nY,4])
      				cRet += 			'<ApportionTask>'
      				cRet += 				'<InternalId>' + AllTrim(cEmpAnt) + '|' + AllTrim(cFilRast) + '|' + AllTrim(aRatPrj[nY,4]) + '</InternalId>'
      				cRet += 				'<ProjectInternalId>' + AllTrim(cEmpAnt) + '|' + AllTrim(cFilRast) + '|' + AllTrim(aRatPrj[nY,1]) + '</ProjectInternalId>'
      				cRet += 				'<SubProjectInternalId></SubProjectInternalId>'
      				cRet += 				'<TaskInternalId>' + AllTrim(cEmpAnt) + '|' + AllTrim(cFilRast) + '|' + AllTrim(aRatPrj[nY,1]) + '|' + AllTrim(aRatPrj[nY,5]) + '|' + AllTrim(aRatPrj[nY,2]) + '</TaskInternalId>'
      				cRet += 				'<Quantity>' + AllTrim(cValToChar(aRatPrj[nY,3])) + '</Quantity>'
      				cRet += 			'</ApportionTask>'
      			Endif
      		Next nY
      		cRet += 			'</ListOfApportionTask>'
   		Else
   			cRet += 			'<ListOfApportionTask/>'
   		Endif
		cRet += 		'</Item>'
    Next nK
  	cRet += 	'</ListOfItem>'
Else
	cRet += 	'<ListOfItem/>'
Endif

Return cRet

/*
{Protheus.doc} MP410BSitRast(cTipo,xVal1,xVal2)
	Dados da solicitação de armazem (ou baixa) ou compra                                          
		
	@param	cTipo			"PC" - Pedido de compra                  
	@param xVal1   		Valor a ser filtrado                                
	@param xVal2   		Valor a ser filtrado
	
	@retorno cRet			Retorna da situação do (Pedido)
	
	@author	Rodrigo Machado Pontes
	@version	P11
	@since	21/03/2013
*/

Static Function MP410BSitRast(cTipo,xVal1,xVal2)

Local lCpoC7	:= Iif(SC7->(FieldPos("C7_ACCPROC"))>0,.T.,.F.)
Local cRet		:= ""
Local cQry		:= ""

If cTipo == "PC" //Pedido de Compras
	cQry := " SELECT C7_TIPO,"
	cQry += "        C7_RESIDUO,"
	If lCpoC7
		cQry += "        C7_ACCPROC,"
	Endif
	cQry += "        C7_CONAPRO,"
	cQry += "        Sum(C7_QUJE)  AS C7_QUJE,"
	cQry += "        Sum(C7_QUANT) AS C7_QUANT,"
	cQry += "        C7_CONTRA,"
	cQry += "        C7_QTDACLA"
	cQry += " FROM " + RetSqlName("SC7")
	cQry += " WHERE  D_E_L_E_T_ = ''"
	cQry += "        AND C7_NUM = '" + xVal1 + "'"
	If CFGTabExclus("SC7")
		cQry += "    AND C7_FILIAL = '" + xVal2 + "'"
	Endif
	cQry += " GROUP  BY C7_TIPO,"
	cQry += "           C7_RESIDUO,"
	If lCpoC7
		cQry += "        C7_ACCPROC,"
	Endif
	cQry += "           C7_CONAPRO,
	cQry += "           C7_CONTRA,
	cQry += "           C7_QTDACLA
	
	cQry := ChangeQuery(cQry)
		
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQry),"SIT",.T.,.T.)
		
	DbSelectArea("SIT")
	SIT->(DbGotop())
	If SIT->(!EOF())
		If SIT->C7_TIPO <> 1
			cRet := STR0018 //"Autorizacao de Entrega ou Pedido"
		Elseif !Empty(SIT->C7_RESIDUO)
			cRet := STR0019 //"Eliminado por Residuo"
		Elseif lCpoC7 .And. SIT->C7_ACCPROC <> "1" .And. SIT->C7_CONAPRO == "B" .And. SIT->C7_QUJE < SIT->C7_QUANT
			cRet := STR0020 //"Bloqueado"
		Elseif !lCpoC7 .And. SIT->C7_CONAPRO == "B" .And. SIT->C7_QUJE < SIT->C7_QUANT
			cRet := STR0020 //"Bloqueado"
		Elseif !Empty(SIT->C7_CONTRA) .And. Empty(SIT->C7_RESIDUO)
			cRet := STR0021 //"Integracao com o Modulo de Gestao de Contratos"
		Elseif lCpoC7 .And. SuperGetMv("MV_MKPLACE",.F.,.F.)
			cRet := STR0022 //"Integracao com o portal marketplace"
		Elseif SIT->C7_QUJE == 0 .And. SIT->C7_QTDACLA == 0
			cRet := STR0023 //"Pendente"
		Elseif SIT->C7_QUJE <> 0 .And. SIT->C7_QUJE < SIT->C7_QUANT
			cRet := STR0024 //"Pedido Parcialmente Atendido"
		Elseif SIT->C7_QUJE >= SIT->C7_QUANT
			cRet := STR0025 //"Pedido Atendido"
		Elseif SIT->C7_QTDACLA > 0
			cRet := STR0026 //"Pedido Usado em Pre-Nota"
		Endif
	Endif
	
	SIT->(DbCloseArea())
Endif

Return cRet