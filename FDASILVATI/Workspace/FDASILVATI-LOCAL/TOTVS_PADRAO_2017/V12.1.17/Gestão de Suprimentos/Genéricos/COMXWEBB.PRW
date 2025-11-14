#INCLUDE "PROTHEUS.CH"                                                                                        
#INCLUDE "XMLXFUN.CH"
#INCLUDE "COMXWEBB.CH"
#DEFINE HEADER 1
#DEFINE ORDERREQUESTHEADER 2
#DEFINE ITEMOUT 3
#DEFINE ITEMOUTDETAIL 4
#DEFINE REQUISITIONHEADER 5

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ Webb506  บAutor  ณBruno Sobieski      บ Data ณ  01/12/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Mensagem de envio de cotacoes para o portal ACC.           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ lReproc: Indica se esta sendo reprocessado.			  	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Integracao Protheus x ACC                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Webb506(cAlias,nAmarracao,cNumPed,lAltPed,cCompWebb)
Local cXml	     := ""
Local cFile	     := ""
Local cErro		 := ""
Local cQuebra	 := ""
Local aArea      := GetArea()
Local aXMLItens  := {}
Local aFornJa	 := {}
Local aCompUsr   := {}
Local nX 		 := 0      
Local cPrefixo   := If(cAlias == "SC7","C7_","C1_")

Default lAltPed	   := .F.
Default nAmarracao := 0
Default cCompWebb  := ""

Private SCPCAlias := cAlias

If lAltPed
	//-- Desabilita o filtro de deletados
	SET DELETED OFF
EndIf

//-- Prepara tabelas para processamento
If cAlias == "SC7"
	ProcRegua(1)
	(cAlias)->(dbSetOrder(1))
	(cAlias)->(dbSeek(xFilial("SC7")+cNumPed))
Else
	(cAlias)->(dbGoTop())
	ProcRegua((cAlias)->(LastRec()))
EndIf

SB1->(DbSetOrder(1))
SA2->(DbSetOrder(1))

Begin Transaction

SY1->(DbSetOrder(3))
If SY1->(DbSeek(xFilial("SY1")+cCompWebb))

	While !(cAlias)->(EOF()) .And. If(cAlias == "SC7",(cAlias)->(C7_FILIAL+C7_NUM) == xFilial("SC7")+cNumPed,.T.)
		IncProc()
	   
		If (cAlias == "SC7" .And. (cAlias)->C7_ACCPROC == "2") .Or.;
		   (cAlias # "SC7" .And. (cAlias)->C1_OK # cMarca)
			(cAlias)->(dbSkip())
			Loop
		EndIf
		
		cXml :=	'<?xml version="1.0" encoding="ISO-8859-1"?>'+CRLF
		cXml +=	'<cXML timestamp="'+WebbGetCpo("506",HEADER,'TIMESTAMP')+ '" payloadID="'+WebbGetCpo("506",HEADER,'TIMESTAMP')+'">'+CRLF
		cXml +=	'	<Header>'+CRLF
		cXml +=	'		<From>'+CRLF
		cXml +=	'			<Credential domain="Webb">'+CRLF
		cXml +=	'				<Identity>'+CRLF
		cXml +=	'					<Name xml:lang="pt-BR">'+WebbGetCpo("506",HEADER,"FROM/NAME")+'</Name>'+CRLF 
		cXml +=	'				</Identity>'+CRLF
		cXml +=	'			</Credential>'+CRLF
		cXml +=	'		</From>'+CRLF
		cXml +=	'		<To>'+CRLF
		cXml +=	'			<Credential domain="Webb">'+CRLF
		cXml +=	'				<Identity>'+CRLF
		cXml +=	'					<Name xml:lang="pt-BR">Webb</Name>'+CRLF
		cXml +=	'				</Identity>'+CRLF
		cXml +=	'			</Credential>'+CRLF
		cXml +=	'		</To>'+CRLF 
		cXml +=	'		<Sender>'+CRLF
		cXml +=	'			<Credential domain="Webb">'+CRLF
		cXml +=	'				<Identity>'+CRLF
		cXml +=	'					<Name xml:lang="pt-BR">'+WebbGetCpo("506",HEADER,"SENDER/NAME")+'</Name>'+CRLF
		cXml +=	'					<InternalID/>'+CRLF
		cXml +=	'					<WebbHeader cnpj="'+WebbGetCpo("506",HEADER,'CNPJ')+'" isvSequence="'+WebbGetCpo("506",HEADER,'ISVSEQUENCE')+'" isvid="'+WebbGetCpo("506",HEADER,'ISVID')+'" messageType="506" timestamp="'+WebbGetCpo("506",HEADER,'TIMESTAMP')+'"/>'+CRLF
		cXml +=	'				</Identity>'+CRLF
		cXml +=	'			</Credential>'+CRLF
		cXml +=	'			<UserAgent/>'+CRLF
		cXml +=	'		</Sender>'+CRLF
		cXml +=	'	</Header>    '+CRLF
		cXml +=	'	<Request>'+CRLF
		cXml +=	'		<OrderRequest>'+CRLF
		cXml +=	'			<OrderRequestHeader orderDate="'+WebbGetCpo("506",ORDERREQUESTHEADER,'ORDERDATE')+IIF((cAlias == "SC7" .And. lAltPed),'" type="change" requisitionID="','" type="New" requisitionID="')+WebbGetCpo("506",HEADER,'ISVSEQUENCE')+'">'+CRLF
		cXml +=	'				<Extrinsic name="documentType">'+WebbGetCpo("506",ORDERREQUESTHEADER,'DOCUMENTTYPE')+'</Extrinsic>'+CRLF
		cXml +=	'				<Extrinsic name="requestType">'+WebbGetCpo("506",ORDERREQUESTHEADER,'REQUESTTYPE')+'</Extrinsic>'+CRLF
		If (cAlias == "SC7" .And. lAltped)
			cXml +=	'				<Extrinsic name="OrderNumber">'+WebbGetCpo("506",ORDERREQUESTHEADER,'ORDERNUMBER')+'</Extrinsic>'+CRLF
		EndIf
		cXml +=	'				<ShipTo>'+CRLF
		cXml +=	'					<Address>'+CRLF
		cXml +=	'						<Name xml:lang="pt-BR">'+WebbGetCpo("506",ORDERREQUESTHEADER,"SHIPTO/NAME")+'</Name>'+CRLF 
		cXml +=	'					</Address>'+CRLF
		cXml +=	'				</ShipTo>'+CRLF
		cXml +=	'				<BillTo>'+CRLF
		cXml +=	'					<Address>'+CRLF
		cXml +=	'						<Name xml:lang="pt-BR">'+WebbGetCpo("506",ORDERREQUESTHEADER,"BILLTO/NAME")+'</Name>'+CRLF    //C๓digo ou descricao?
		cXml +=	'					</Address>'+CRLF
		cXml +=	'				</BillTo>'+CRLF 
		cXml +=	'				<Extrinsic name="PaymentMethodAux">'+CRLF       
		cXml +=	'					<Conteudo Codigo="'+WebbGetCpo("506",ORDERREQUESTHEADER,"CODIGO")+'">'+WebbGetCpo("506",ORDERREQUESTHEADER,"CONTEUDO")+'</Conteudo>'+CRLF
		cXml +=	'				</Extrinsic>'+CRLF
		cXml +=	'				<Extrinsic name="autosubmit">True</Extrinsic>'+CRLF      		
		cXml +=	'				<Comments>'+WebbGetCpo("506",ORDERREQUESTHEADER,"COMMENTS")+'</Comments>'+CRLF						
		cXml +=	'				<Extrinsic name="NomePedido">'+CRLF
		cXml +=	'					<Name xml:lang="pt-BR">'+WebbGetCpo("506",ORDERREQUESTHEADER,"EXTRINSIC/NAME")+'</Name>'+CRLF
		cXml +=	'				</Extrinsic>'+CRLF
		cXml +=	'			</OrderRequestHeader>'+CRLF
	
	    aXMLItens := {}
	   	cQuebra := (cAlias)->(&(cPrefixo+"FILIAL") + &(cPrefixo+"NUM"))
	   	    
		//Processa Itens da Solicitacao/Pedido de Compras
		While !(cAlias)->(EOF()) .And. (cAlias)->(&(cPrefixo+"FILIAL")+&(cPrefixo+"NUM")) == cQuebra
			If (cAlias == "SC7" .And. (cAlias)->C7_ACCPROC == "2") .Or.;
			   (cAlias # "SC7" .And. (cAlias)->C1_OK # cMarca) .And. SC7->(Deleted())
				(cAlias)->(dbSkip())
				Loop
			EndIf
			
			aFornJa := {}
			aAdd(aXMLItens,"")	
			SB1->(dbSeek(xFilial("SB1")+(cAlias)->&(cPrefixo +"PRODUTO")))
	
			aTail(aXMLItens) += '			<ItemOut quantity="'+WebbGetCpo("506",ITEMOUT,"QUANTITY" )+'">'+CRLF
			aTail(aXMLItens) += '				<ItemDetail>'+CRLF
			aTail(aXMLItens) += '					<UnitPrice>'+CRLF
			aTail(aXMLItens) += '						<Money currency="BRL">'+WebbGetCpo("506",ITEMOUTDETAIL,'MONEY')+'</Money>'+CRLF
			aTail(aXMLItens) += '					</UnitPrice>'+CRLF
			aTail(aXMLItens) += '					<Description xml:lang="pt-BR">'+WebbGetCpo("506",ITEMOUTDETAIL,'DESCRIPTION')+'</Description>'+CRLF
			aTail(aXMLItens) += '					<UnitOfMeasure>'+WebbGetCpo("506",ITEMOUTDETAIL,'UNITOFMEASURE')+'</UnitOfMeasure>'+CRLF
			aTail(aXMLItens) += '					<Classification domain="UNSPSC"/>'+CRLF
			aTail(aXMLItens) += '					<ManufacturerPartID>'+WebbGetCpo("506",ITEMOUTDETAIL,'MANUFACTURERPARTID')+'</ManufacturerPartID>'+CRLF
			aTail(aXMLItens) += '					<ManufacturerName>'+WebbGetCpo("506",ITEMOUTDETAIL,'MANUFACTURERNAME')+'</ManufacturerName>'+CRLF
			If cAlias == "SC7"
				aTail(aXMLItens) += '					<Extrinsic name="offCatalogSupplier">'+WebbGetCpo("506",ITEMOUTDETAIL,'OFFCATALOGSUPPLIER')+'</Extrinsic>'+CRLF
				aTail(aXMLItens) += '					<Extrinsic name="buyerCode">'+WebbGetCpo("506",ITEMOUTDETAIL,'BUYERCODE')+'</Extrinsic>'+CRLF
				aTail(aXMLItens) += '					<Extrinsic name="ERPLineKey">'+WebbGetCpo("506",ITEMOUTDETAIL,'ERPLINEKEY')+'</Extrinsic>'+CRLF
				aTail(aXMLItens) += '					<Extrinsic name="DeliveryDate">'+WebbGetCpo("506",ITEMOUTDETAIL,'DELIVERYDATE')+'</Extrinsic>'+CRLF
				If lAltPed
					aTail(aXMLItens) += '					<Extrinsic name="LineNumber">'+WebbGetCpo("506",ITEMOUTDETAIL,'LINENUMBER')+'</Extrinsic>'+CRLF
					aTail(aXMLItens) += '					<Extrinsic name="Status">'+WebbGetCpo("506",ITEMOUTDETAIL,'STATUS')+'</Extrinsic>'+CRLF
				EndIf
			Else
				aTail(aXMLItens) += '					<Extrinsic name="supplierCNPJ"/>'+CRLF
				aTail(aXMLItens) += '					<Extrinsic name="buyerCode">'+WebbGetCpo("506",ITEMOUTDETAIL,'BUYERCODE')+'</Extrinsic>'+CRLF
				aTail(aXMLItens) += '					<Extrinsic name="ERPLineKey">'+WebbGetCpo("506",ITEMOUTDETAIL,'ERPLINEKEY')+'</Extrinsic>'+CRLF
				aTail(aXMLItens) += '					<Extrinsic name="DeliveryDate">'+WebbGetCpo("506",ITEMOUTDETAIL,'DELIVERYDATE')+'</Extrinsic>'+CRLF
				aTail(aXMLItens) += '					<Extrinsic name="SupplierLogin">'+WebbGetCpo("506",ITEMOUTDETAIL,'SUPPLIERLOGIN')+'</Extrinsic>'+CRLF
				aTail(aXMLItens) += '			   		<Extrinsic name="InternalComments"></Extrinsic>'+CRLF
				aTail(aXMLItens) += '			   		<Extrinsic name="Comments">'+WebbGetCpo("506",ITEMOUTDETAIL,'COMMENTS')+'</Extrinsic>'+CRLF
			EndIf
			aTail(aXMLItens) += '			   		<Extrinsic name="LongDescription">'+WebbGetCpo("506",ITEMOUTDETAIL,'LONGDESCRIPTION')+'</Extrinsic>'+CRLF						
			aTail(aXMLItens) += '			   		<Extrinsic name="atrComplementar">'+CRLF                 
			aTail(aXMLItens) += '						<AtrComplementar codigo="EMPRESA" descricao="Empresa">'+CRLF
			aTail(aXMLItens) += '							<Conteudo>' + cEmpAnt + '</Conteudo>'+CRLF
			aTail(aXMLItens) += '						</AtrComplementar>'+CRLF
			aTail(aXMLItens) += '						<AtrComplementar codigo="FILIAL" descricao="Filial">'+CRLF
			aTail(aXMLItens) += '							<Conteudo>' + cFilAnt + '</Conteudo>'+CRLF
			aTail(aXMLItens) += '						</AtrComplementar>'+CRLF
			aTail(aXMLItens) += '						<AtrComplementar codigo="USUREQ" descricao="Usuario Protheus Requisitante">'+CRLF
			aTail(aXMLItens) += '							<Conteudo>' +WebbGetCpo("506",ITEMOUTDETAIL,'USUREQ') +'</Conteudo>'+CRLF
			aTail(aXMLItens) += '						</AtrComplementar>'+CRLF
			aTail(aXMLItens) += '						<AtrComplementar codigo="PRECO" descricao="Pre็o Sugerido">'+CRLF
			aTail(aXMLItens) += '							<Conteudo>' +WebbGetCpo("506",ITEMOUTDETAIL,'PRECO') +'</Conteudo>'+CRLF
			aTail(aXMLItens) += '						</AtrComplementar>'+CRLF
			aTail(aXMLItens) += '						<AtrComplementar codigo="CATCOMP" descricao="Categoria de Compra">'+CRLF
			aTail(aXMLItens) += '							<Conteudo>' +WebbGetCpo("506",ITEMOUTDETAIL,'CATCOMP') +'</Conteudo>'+CRLF
			aTail(aXMLItens) += '						</AtrComplementar>'+CRLF
			
			//-- Ponto de entrada para adicionar informacoes complementares
			If ExistBlock("ACC506CO")
				aCompUsr := ExecBlock("ACC506CO",.F.,.F.)
				If ValType(aCompUsr) == "A"
					For nX := 1 To Len(aCompUsr)
						aTail(aXMLItens) += '						<AtrComplementar codigo="' +aCompUsr[nX,1] +'" descricao="' +aCompUsr[nX,2] +'">'+CRLF
						aTail(aXMLItens) += '							<Conteudo>' +aCompUsr[nX,3] +'</Conteudo>'+CRLF
						aTail(aXMLItens) += '						</AtrComplementar>'+CRLF									
					Next nX
				EndIf
			EndIf
			aTail(aXMLItens) += '					</Extrinsic>'+CRLF
			aTail(aXMLItens) += '					<SuggestedSuppliers>'+CRLF
			
			If cAlias # "SC7"
				//Adiciona fornecedores de Produto X Fornecedores
				If nAmarracao == 1 .Or. nAmarracao == 3
					SA5->(dbSetOrder(2))
					If SA5->(dbSeek(xFilial("SA5")+(cAlias)->C1_PRODUTO))
						While !SA5->(EOF()) .And. SA5->(A5_FILIAL+A5_PRODUTO) == xFilial("SA5")+(cAlias)->C1_PRODUTO
							SA2->(MsSeek(xFilial("SA2")+SA5->(A5_FORNECE+A5_LOJA)))
							If !Empty(SA2->A2_CGC)
								aTail(aXMLItens) += '					<Supplier>'+CRLF
								aTail(aXMLItens) += '						<Name>' +WebbGetCpo("506",ITEMOUTDETAIL,'SUPPLIERNAME') +'</Name>'+CRLF
								aTail(aXMLItens) += '						<Identifier>' +WebbGetCpo("506",ITEMOUTDETAIL,'SUPPLIERIDENTIFIER') +'</Identifier>'+CRLF
								aTail(aXMLItens) += '					</Supplier>'+CRLF
								aAdd(aFornJa,SA2->A2_CGC)
							EndIf
							SA5->(dbSkip())
						End
					EndIf
				EndIf
	
				//Adiciona fornecedores de Grupos X Fornecedores
				If nAmarracao == 2 .Or. nAmarracao == 3
					SAD->(dbSetOrder(2))
					If SAD->(dbSeek(xFilial("SAD")+SB1->B1_GRUPO))
						While !SAD->(EOF()) .And. SAD->(AD_FILIAL+AD_GRUPO) == xFilial("SA5")+SB1->B1_GRUPO
							SA2->(MsSeek(xFilial("SA2")+SAD->(AD_FORNECE+AD_LOJA)))
							If !Empty(SA2->A2_CGC) .And. aScan(aFornJa,{|x| x == SA2->A2_CGC}) == 0
								aTail(aXMLItens) += '					<Supplier>'+CRLF
								aTail(aXMLItens) += '						<Name>' +WebbGetCpo("506",ITEMOUTDETAIL,'SUPPLIERNAME') +'</Name>'+CRLF
								aTail(aXMLItens) += '						<Identifier>' +WebbGetCpo("506",ITEMOUTDETAIL,'SUPPLIERIDENTIFIER') +'</Identifier>'+CRLF
								aTail(aXMLItens) += '					</Supplier>'+CRLF
							EndIf
							SAD->(dbSkip())
						End
					EndIf
				EndIf
				
				//-- Atualiza campo flag de processamento
				SC1->(dbGoTo((cAlias)->SC1RECNO))
				RecLock("SC1",.F.)		
				Replace SC1->C1_ACCPROC With "1" 
				MsUnLock()				
			EndIf
			
			aTail(aXMLItens) += '					</SuggestedSuppliers>'+CRLF
			aTail(aXMLItens) += '				</ItemDetail>'+CRLF
			aTail(aXMLItens) += '			</ItemOut>'+CRLF
			
			(cAlias)->(dbSkip())
		End	
			
		aAdd(aXMLItens,'		</OrderRequest>'+CRLF +'	</Request>'+CRLF +'</cXML>'+CRLF)
					
		cFile := WebbGerArq("506",cXml,aXMLItens)		
		cErro := WebbSend("506",cFile,.F.)
	
		WebbGerLog("506",cFile,cErro,.F.,cEmpAnt+cFilAnt+(cAlias)->&(cPrefixo+"NUM"))
	
		cXml 	  := ""
		aXMLItens := {}
	End
EndIf

End Transaction

If lAltPed
	//-- Habilita o filtro de deletados
	SET DELETED ON	
EndIf

RestArea(aArea)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ Webb511  บAutor  ณBruno Sobieski      บ Data ณ  01/12/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Mensagem de retorno da requisicao 506.	                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Integracao Protheus x ACC                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Webb511(oXml,cFile,lReproc)
Local cRet 	   := ""                                                         
Local cFilBack := cFilAnt
Local cNumReq  := Substr(oXML:_CXML:_HEADER:_SENDER:_CREDENTIAL:_IDENTITY:_WEBBHEADER:_ISVSEQUENCE:TEXT,5)
Local lErro	   := oXML:_CXML:_RESPONSE:_STATUS:_CODE:TEXT == "500"
Local cEmpArq  := Substr(oXML:_CXML:_HEADER:_SENDER:_CREDENTIAL:_IDENTITY:_WEBBHEADER:_ISVSEQUENCE:TEXT,1,2)
Local cFilArq  := Substr(oXML:_CXML:_HEADER:_SENDER:_CREDENTIAL:_IDENTITY:_WEBBHEADER:_ISVSEQUENCE:TEXT,3,2)
Local cLog     := ""

Default lReproc := .F.

If cEmpArq == cEmpAnt
	If cFilArq # cFilAnt
		cFilAnt := cFilArq
	EndIf
	
	Begin Transaction

	If lErro	
		//-- Grava SCZ		
		dbSelectArea("SCZ")
		dbSetOrder(2)
		If dbSeek(xFilial("SCZ")+cEmpAnt+cFilArq+cNumReq)
			cLog := STR0001+oXML:_CXML:_RESPONSE:_STATUS:_TEXT:TEXT +CRLF +CRLF //O portal ACC identificou o seguinte erro na sintaxe/conteudo da mensagem XML enviada: 
			cLog += STR0002 //"Se necessแrio, contate o suporte." 
			MSMM(CZ_CODLOG,,,cLog,1,,,'SCZ','CZ_CODLOG')	
			RecLock("SCZ",.F.)
			Replace CZ_STATUS With '2'
			MsUnLock()
		EndIf
	Else
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Se sucesso, remove registro gerado pela 506	|
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		dbSelectArea("SCZ")
		dbSetOrder(2)
		If dbSeek(xFilial("SCZ")+cEmpAnt+cFilArq+cNumReq)
			MSMM(CZ_CODLOG,,,,2,,,'SCZ','CZ_CODLOG')	
			RecLock("SCZ",.F.)
			Replace CZ_STATUS With '1'
			dbDelete()
			MsUnLock()
		EndIf
	EndIf

	End Transaction
	
	If !lReproc
		cRet := WebbAck("511",cNumReq,cNumReq)
	EndIf
	
	cFilAnt := cFilBack
EndIf

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ Webb530  บAutor  ณBruno Sobieski      บ Data ณ  01/12/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Mensagem de duplo sentido: primeira retorna codigos das    บฑฑ
ฑฑบ			 ณ cotacoes do portal e segunda retorna o vencedor da cotacao บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ oXml: objeto XML da mensagem.							  บฑฑ
ฑฑบ			 ณ cContent: mensagem XML									  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ cRet: log do processamento (preencher so em caso de erro). บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Integracao Protheus x ACC                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Webb530(oXml,cFile,lReproc)
Local cFilBack   := cFilAnt
Local cRet	     := ""
Local cNum       := ""
Local cItem	     := ""
Local cCompACC   := ""
Local cComprador := ""
Local aItens     := {}
Local aEndereco  := {"","",""} //1-Tipo; 2-Logra; 3-Numero
Local lVencedor  := .F.
Local nX 		 := 0
Local nY 		 := 0
Local cNumPed    := ""
Local lPedDir	 := .F.

//-- Variaveis da 530-1
Local cC1_ACCNUM  := ""
Local cC1_ACCITEM := ""

//-- Variaveis da 530-2
Local cC8_ACCNUM  := ""
Local cC8_ACCITEM := ""
Local cC7_ACCNUM  := ""                
Local cC7_ACCITEM := ""                

//-- Variaveis da ExecAuto 160
Local nIndItem := 0
Local aAutoCab := {}
Local aAutoItm := {}
Local aRecSC8  := {}
Local aErro    := {}
Local aAtuSC8  := {}

//-- Variaveis da ExecAuto 150
Local aHeader150 := {}
Local aItens150  := {}
Local aCabec     := {}
Local cFilEn     := ""
Local nPPreco	 := 0
Local nPItem	 := 0
LOcal nPQuant	 := 0
Local nPTotal	 := 0
Local nItem		 := 0
Local nPFilen    := 0

//-- Variaveis de navegacao                                     	
Local nPosCNPJ 	:= 0
Local nPosLine	:= 0
Local nPosArt   := 0
Local nPosIsVId := 0
Local nPosEmp   := 0
Local nPosFil   := 0
Local nPosCC    := 0
Local nPosIC    := 0

PRIVATE lIsACC := .T.

Default lReproc := .F.

aAdd(aCabec,"C8_NUM")
aAdd(aCabec,"C8_FORNECE")
aAdd(aCabec,"C8_LOJA")
aAdd(aCabec,"C8_COND")
aAdd(aCabec,"C8_CONTATO")
aAdd(aCabec,"C8_MOEDA")
aAdd(aCabec,"C8_EMISSAO")
aAdd(aCabec,"C8_TOTFRE")
aAdd(aCabec,"C8_VALDESC")
aAdd(aCabec,"C8_DESPESA")
aAdd(aCabec,"C8_SEGURO")
aAdd(aCabec,"C8_DESC1")
aAdd(aCabec,"C8_DESC2")
aAdd(aCabec,"C8_DESC3")

If ValType(oXML:_CXML:_REQUEST:_ORDERREQUEST:_ITEMOUT) == "A"
	aItens := oXML:_CXML:_REQUEST:_ORDERREQUEST:_ITEMOUT
Else
	aItens := {oXML:_CXML:_REQUEST:_ORDERREQUEST:_ITEMOUT}
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ lVencedor == .T. Trata-se da primeira 530 - Nro da requisicao ACC	|
//ณ lVencedor == .F. Trata-se da segunda 530 - Geracao do pedido 		|
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
nPosIsVId := aScan(aItens[1]:_ITEMDETAIL:_EXTRINSIC,{|x| Upper(x:_NAME:TEXT) == "SUPPLIERISVID"})
lVencedor := aItens[1]:_ITEMDETAIL:_EXTRINSIC[nPosIsVId]:TEXT # oXML:_CXML:_HEADER:_SENDER:_CREDENTIAL:_IDENTITY:_WEBBHEADER:_ISVID:TEXT

cFilEn   := Substr(oXML:_cXML:_REQUEST:_ORDERREQUEST:_ORDERREQUESTHEADER:_SHIPTO:_ADDRESS:_NAME:TEXT,3,2)
cCompACC := oXML:_cXML:_HEADER:_TO:_CREDENTIAL:_IDENTITY:_NAME:TEXT

If !lVencedor
	cNum := Substr(oXML:_CXML:_HEADER:_SENDER:_CREDENTIAL:_IDENTITY:_WEBBHEADER:_ISVSEQUENCE:TEXT,5)
	cC1_ACCNUM := oXML:_CXML:_REQUEST:_ORDERREQUEST:_ORDERREQUESTHEADER:_ORDERID:TEXT
Else
	nPosCC := aScan(oXML:_cXML:_REQUEST:_ORDERREQUEST:_ORDERREQUESTHEADER:_EXTRINSIC,{|x| ValType(x:_NAME) == "O" .And. Upper(x:_NAME:TEXT) == "RFQNUMBER"})	
	If Empty(nPosCC)
		lPedDir := .T.
		cNumPed := Right(oXML:_CXML:_HEADER:_SENDER:_CREDENTIAL:_IDENTITY:_WEBBHEADER:_ISVSEQUENCE:TEXT,TamSX3("C7_NUM")[1])
	Else		
		cC8_ACCNUM := PadR(oXML:_cXML:_REQUEST:_ORDERREQUEST:_ORDERREQUESTHEADER:_EXTRINSIC[nPosCC]:TEXT,TamSX3("C8_ACCNUM")[1])
	EndIf
	cC7_ACCNUM := oXML:_cXML:_REQUEST:_ORDERREQUEST:_ORDERREQUESTHEADER:_ORDERID:TEXT
EndIf

For nX := 1 To Len(aItens)              
	//-- Variaveis para navegacao no oXml
	nPosArt  := aScan(aItens[nX]:_ITEMDETAIL:_EXTRINSIC,{|x| Upper(x:_NAME:TEXT) == "ATRCOMPLEMENTAR"})
	nPosLine := aScan(aItens[nX]:_ITEMDETAIL:_EXTRINSIC,{|x| Upper(x:_NAME:TEXT) == "ERPLINEKEY"})
	nPosIC   := aScan(aItens[nX]:_ITEMDETAIL:_EXTRINSIC,{|x| Upper(x:_NAME:TEXT) == "RFQORIGINALKEY"})
	nPosCNPJ := aScan(aItens[nX]:_ITEMDETAIL:_EXTRINSIC,{|x| Upper(x:_NAME:TEXT) == "SUPPLIERCNPJ"})
	nPosEmp  := aScan(aItens[nX]:_ITEMDETAIL:_EXTRINSIC[nPosArt]:_ATRCOMPLEMENTAR,{|x| x:_CODIGO:TEXT == "EMPRESA"})
	nPosFil  := aScan(aItens[nX]:_ITEMDETAIL:_EXTRINSIC[nPosArt]:_ATRCOMPLEMENTAR,{|x| x:_CODIGO:TEXT == "FILIAL"})
	
	//-- Valida empresa
	If cEmpAnt # aItens[nX]:_ITEMDETAIL:_EXTRINSIC[nPosArt]:_ATRCOMPLEMENTAR[nPosEmp]:_CONTEUDO:TEXT
		Loop
	EndIf

	//-- Posiciona na filial
	If cFilAnt # aItens[nX]:_ITEMDETAIL:_EXTRINSIC[nPosArt]:_ATRCOMPLEMENTAR[nPosFil]:_CONTEUDO:TEXT
		cFilAnt := aItens[nX]:_ITEMDETAIL:_EXTRINSIC[nPosArt]:_ATRCOMPLEMENTAR[nPosFil]:_CONTEUDO:TEXT
	EndIf

	If lVencedor .And. lPedDir
		cItem := aItens[nX]:_ITEMDETAIL:_EXTRINSIC[nPosLine]:TEXT
		cC7_ACCITEM := PadR(aItens[nX]:_LINENUMBER:TEXT,TamSX3("C7_ACCITEM")[1])
		If SC7->(dbSeek(xFilial("SC7")+cNumPed+cItem))
			RecLock("SC7",.F.)
			Replace SC7->C7_ACCNUM  With cC7_ACCNUM
			Replace SC7->C7_ACCITEM With cC7_ACCITEM
			MsUnLock()

			//-- Se pedido aprovado, envia mensagem de aprovacao
			If SC7->C7_CONAPRO == "L"
				Webb533(SC7->C7_NUM)
			EndIf
		Else
			Webb533(cNumPed,.F.)
		EndIf
	Else
		If !lVencedor
			cItem := aItens[nX]:_ITEMDETAIL:_EXTRINSIC[nPosLine]:TEXT
			cC1_ACCITEM := aItens[nX]:_LINENUMBER:TEXT
			dbSelectArea("SC1")
			dbSetOrder(1)	
			If dbSeek(xFilial("SC1")+cNum+cItem)
				aAdd(aRecSC8,{SC1->(Recno()),cC1_ACCNUM,cC1_ACCITEM})
			Else
				cRet += STR0003+cFilAnt +"/" +cNum +"/" +cItem+STR0004 //"Um item deixou nใo pode ser processado pois a cota็ใo de filial/n๚mer/item "#" deixou de existir no sistema. "
				cRet += STR0005+CRLF+CRLF //"Caso este item tenha sido excluํdo propositalmente, ignore esta ocorr๊ncia."
				Exit
			Endif
		Else
			cC8_ACCITEM := PadR(aItens[nX]:_ITEMDETAIL:_EXTRINSIC[nPosIC]:TEXT,TamSX3("C8_ACCITEM")[1])
			cC7_ACCITEM := PadR(aItens[nX]:_LINENUMBER:TEXT,TamSX3("C7_ACCITEM")[1])
			SC8->(dbOrderNickname("ACC"))
			If SC8->(dbSeek(xFilial("SC8")+cC8_ACCNUM))
				cNum := SC8->C8_NUM
			Else
				cRet += STR0006+cC8_ACCNUM+STR0007 +CRLF+CRLF //"Cota็ใo ACC n๚mero "#" nใo foi encontrada."
				Exit
			EndIf
			
			If !Empty(cCompACC)
				SY1->(dbOrderNickname("ACC"))
				If SY1->(dbSeek(xFilial("SY1")+cCompACC))
					cComprador := SY1->Y1_USER
				EndIf
			EndIf
			
			dbSelectArea("SA2")
			dbSetOrder(3)
			If SA2->(dbSeek(xFilial("SA2")+aItens[nX]:_ITEMDETAIL:_EXTRINSIC[nPosCNPJ]:TEXT))
				If SC8->(dbSeek(xFilial("SC8")+cC8_ACCNUM+cC8_ACCITEM+SA2->(A2_COD+A2_LOJA)))
					If Empty(SC8->C8_NUMPED)
						aAdd(aRecSC8,{	SC8->(Recno()),;	// 1- Recno na tabela SC8
										cFilAnt,;			// 2- Filial
										SC8->C8_NUM,;		// 3- Cotacao Protheus
										SC8->C8_ITEM,;		// 4- Item da cotacao Protheus
										cC8_ACCNUM,;		// 5- Cotacao ACC
										cC8_ACCITEM,;		// 6- Item da cotacao ACC
										SA2->A2_COD,;		// 7- Fornecedor vencedor
										SA2->A2_LOJA,;		// 8- Loja do fornecedor vencedor
										cC7_ACCITEM,;		// 9- Item do pedido ACC
										VAL(StrTran(aItens[nX]:_QUANTITY:TEXT,",",".")),; // 10- Quantidade finalizada
										Val(StrTran(aItens[nX]:_ITEMDETAIL:_UNITPRICE:_MONEY:TEXT,",",".")),; // 11- Preco finalizado
										SC8->C8_NUMPRO}) // 12- Numero da Proposta
					EndIf
				Else
					cRet += STR0008+cC8_ACCNUM +"/item " +cC8_ACCITEM+STR0004 //"Um item nใo pode ser processado pois a cota็ใo ACC "#" deixou de existir no sistema. "
					cRet += STR0005+CRLF+CRLF //"Caso este item tenha sido excluํdo propositalmente, ignore esta ocorr๊ncia."
				EndIf
				
				//-- Atualiza cadastro do fornecedor com dados da mensagem
				RecLock("SA2",.F.)
				For nY := 1 To Len(aItens[nX]:_ITEMDETAIL:_EXTRINSIC)
					Do Case
						Case Upper(aItens[nX]:_ITEMDETAIL:_EXTRINSIC[nY]:_NAME:TEXT) == "SUPPLIERADDRESSSTATE" .And. Empty(SA2->A2_EST)
							SA2->A2_EST := aItens[nX]:_ITEMDETAIL:_EXTRINSIC[nY]:TEXT
						Case Upper(aItens[nX]:_ITEMDETAIL:_EXTRINSIC[nY]:_NAME:TEXT) == "SUPPLIERADDRESSCITY" .And. Empty(SA2->A2_MUN)
							SA2->A2_MUN := aItens[nX]:_ITEMDETAIL:_EXTRINSIC[nY]:TEXT
						Case Upper(aItens[nX]:_ITEMDETAIL:_EXTRINSIC[nY]:_NAME:TEXT) == "SUPPLIERADDRESSPOSTALCODE" .And. Empty(SA2->A2_CEP)
							SA2->A2_CEP := aItens[nX]:_ITEMDETAIL:_EXTRINSIC[nY]:TEXT
						Case Upper(aItens[nX]:_ITEMDETAIL:_EXTRINSIC[nY]:_NAME:TEXT) == "SUPPLIERADDRESSPOSTALCODE" .And. Empty(SA2->A2_CEP)
							SA2->A2_CEP := aItens[nX]:_ITEMDETAIL:_EXTRINSIC[nY]:TEXT
						Case Upper(aItens[nX]:_ITEMDETAIL:_EXTRINSIC[nY]:_NAME:TEXT) == "SUPPLIERNAME1" .And. Empty(SA2->A2_CONTATO)
							SA2->A2_CONTATO := aItens[nX]:_ITEMDETAIL:_EXTRINSIC[nY]:TEXT
						Case Upper(aItens[nX]:_ITEMDETAIL:_EXTRINSIC[nY]:_NAME:TEXT) == "SUPPLIERADDRESSTYPE"
							aEndereco[1] := aItens[nX]:_ITEMDETAIL:_EXTRINSIC[nY]:TEXT
						Case Upper(aItens[nX]:_ITEMDETAIL:_EXTRINSIC[nY]:_NAME:TEXT) == "SUPPLIERADDRESSSTREET"
							aEndereco[2] := aItens[nX]:_ITEMDETAIL:_EXTRINSIC[nY]:TEXT
						Case Upper(aItens[nX]:_ITEMDETAIL:_EXTRINSIC[nY]:_NAME:TEXT) == "SUPPLIERADDRESSNUMBER"
							aEndereco[3] := aItens[nX]:_ITEMDETAIL:_EXTRINSIC[nY]:TEXT
					EndCase
				Next nY
				If Empty(SA2->A2_END)
					SA2->A2_END := aEndereco[1] +" " +aEndereco[2] +", " +aEndereco[3]
				EndIf
				MsUnLock()
			Else
				cRet += STR0011 +aItens[nX]:_ITEMDETAIL:_EXTRINSIC[nPosCNPJ]:TEXT +STR0004 //"Um item nใo pode ser processado pois o fornecedor de CNPJ "#" deixou de existir no sistema. "
				cRet += STR0013 +CRLF+CRLF //"Caso este item tenha sido excluํdo propositalmente, ignore esta ocorr๊ncia."
			EndIf
		EndIf
	EndIf
Next nX

//-- Remove fornecedores invalidos
If lVencedor .And. !(lPedDir)
	SC8->(dbSetOrder(1))
	For nX := 1 To Len(aRecSC8)
		If !SC8->(dbSeek(xFilial("SC8")+aRecSC8[nX,3]+aRecSC8[nX,7]+aRecSC8[nX,8]+aRecSC8[nX,4]))
			cRet += STR0014+aRecSC8[nX,7] +"/" +aRecSC8[nX,8]+STR0015+xFilial("SC8") +"/" +aRecSC8[nX,3] +"/" +aRecSC8[nX,4] +". " //"Um item nใo pode ser processado pois o fornecedor/loja "#" nใo participa da filial/cota็ใo/item "
			cRet += STR0005+CRLF+CRLF //"Caso este item tenha sido excluํdo propositalmente, ignore esta ocorr๊ncia."
			aDel(aRecSC8,nX)
			aSize(aRecSC8,Len(aRecSC8)-1)
			nX--
		EndIf
	Next nX
EndIf

If !Empty(aRecSC8)
	If !lVencedor
		//-- Grava numero da cotacao ACC
		For nX:= 1 To Len(aRecSC8)
			SC1->(dbGoto(aRecSC8[nX,1]))
			RecLock("SC1",.F.)
			Replace SC1->C1_ACCNUM  With aRecSC8[nX,2]
			Replace SC1->C1_ACCITEM With aRecSC8[nX,3]
			MsUnLock()
		Next nX
	Else
		//Ordena por filial e numero de cotacao
		aSort(aRecSC8,,,{|x,y| y[2]+y[3]+y[4] > x[2]+x[3]+x[4]})
		nX := 1                              
		
		SX3->(dbSetOrder(1))
		SX3->(dbSeek("SC8"))
		While !SX3->(Eof()) .And. SX3->X3_ARQUIVO == "SC8"
			If X3Uso(SX3->X3_USADO) .And. SX3->X3_CONTEXT <> "V" .And. aScan(aCabec,{|x| x == AllTrim(SX3->X3_CAMPO)}) == 0
				aAdd(aHeader150,SX3->X3_CAMPO)
			Endif
			SX3->(dbSkip())
		End
		
		dbSelectArea("SC8")
		dbSetOrder(1)
		
		While nX <= Len(aRecSC8)
			cQuebra := aRecSC8[nX,2]+aRecSC8[nX,3]
			aAdd(aAutoCab,{"C8_NUM" ,aRecSC8[nX,3],NIL}) 
			aAdd(aAutoCab,{"COMPACC",cComprador,NIL}) 
			cFilAnt := aRecSC8[nX,2]
			While nX <= Len(aRecSC8) .And. cQuebra == aRecSC8[nX,2]+aRecSC8[nX,3]
				//-- Caso novo preco, atualiza via MATA150
				SC8->(dbGoTo(aRecSC8[nX,1]))
				If aRecSC8[nX,11] # SC8->C8_PRECO .Or. cFilEn # SC8->C8_FILENT				
					//-- Monta cabecalho para MATA150				
					Mt150Itens(aHeader150,aItens150,SC8->(C8_FILIAL+C8_NUM+aRecSC8[nX,7]+aRecSC8[nX,8]),@aCabec,SC8->C8_NUMPRO)
					nPPreco := aScan(aItens150[1],{|x| AllTrim(x[1]) == "C8_PRECO"})
					nPItem  := aScan(aItens150[1],{|x| AllTrim(x[1]) == "C8_ITEM"})						
					nPQuant := aScan(aItens150[1],{|x| AllTrim(x[1]) == "C8_QUANT"})						
					nPTotal := aScan(aItens150[1],{|x| AllTrim(x[1]) == "C8_TOTAL"})
					nPFilen := aScan(aItens150[1],{|x| AllTrim(x[1]) == "C8_FILENT"})
					
					nItem := aScan(aItens150,{|x| x[nPItem,2] == aRecSC8[nX,4]})				
					
					aItens150[nItem,nPPreco,2] := aRecSC8[nX,11]
					aItens150[nItem,nPTotal,2] := aItens150[nItem,nPQuant,2] * aRecSC8[nX,11]
					aItens150[nItem,nPFilen,2] := cFilEn
									
					lMSErroAuto	:= .F.
					lAutoErrNoFile := .T.
					MSExecAuto({|x,y,z| MATA150(x,y,z)},aCabec,aItens150,3)
					
					If lMsErroAuto
						aErro := GetAutoGRLog()
						For nY := 1 To Len(aErro)
							cRet += aErro[nY] +CRLF
						Next nY
						nX++
						Loop
					EndIf
				EndIf			
				SC8->(dbGoTo(aRecSC8[nX,1]))
				
				If !Empty(aAutoItm)
					nIndItem := aScan(aAutoItm,{|x| Trim(x[1,1,2]) == aRecSC8[nX,4]})
				EndIf
				
				If nIndItem == 0
					aAdd(aAutoItm,{})
					nIndItem := Len(aAutoItm)
				EndIf
				
				//-- Adiciona novo participante
				aAdd(aAutoItm[nIndItem],{})					
				aAdd(aTail(aAutoItm[nIndItem]),{"CE_ITEMCOT",aRecSC8[nX,4],NIL})
				aAdd(aTail(aAutoItm[nIndItem]),{"CE_FORNECE",aRecSC8[nX,7],NIL})
				aAdd(aTail(aAutoItm[nIndItem]),{"CE_LOJA",aRecSC8[nX,8],NIL})
				aAdd(aTail(aAutoItm[nIndItem]),{"CE_NUMCOT",cNum,NIL})
				aAdd(aTail(aAutoItm[nIndItem]),{"CE_NUMPRO",aRecSC8[nX,12],NIL})
				aAdd(aTail(aAutoItm[nIndItem]),{"CE_QUANT",aRecSC8[nX,10],NIL})
				aAdd(aTail(aAutoItm[nIndItem]),{"ACCNUM",cC7_ACCNUM,NIL})
				aAdd(aTail(aAutoItm[nIndItem]),{"ACCITEM",aRecSC8[nX,9],NIL})
				
				nX++
			End

			dbSeek(xFilial("SC8")+aAutoCab[1,2])
			lMSErroAuto	:=	.F.
			lAutoErrNoFile := .T.
			MSExecAuto({|x,y,z| MATA160(,x,,y,z)},6,aAutoCab,aAutoItm)
			
			If lMsErroAuto	
				aErro := GetAutoGRLog()
				For nY := 1 To Len(aErro)
					cRet += aErro[nY] +CRLF
				Next nY
			Endif
			aAutoCab := {}
			aAutoItm := {}         			
			aAtuSC8  := {}         
			nIndItem := 0
		End
	EndIf
EndIf

WebbGerLog("530",cFile,cRet,lReproc)

If !lReproc .And. Empty(cRet)
	cRet := WebbAck("530",If(lVencedor,cC8_ACCNUM,cC1_ACCNUM),cNum)
EndIf
cFilBack := cFilAnt

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ Webb533  บAutor  ณMicrosiga           บ Data ณ  28/04/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Mensagem de aprovacao/recusa de pedido.				 	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ cDoc: Numero do documento.								  บฑฑ
ฑฑบ			 ณ lReproc: Indica se e reprocessamento.					  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ cRet: log do processamento (preencher so em caso de erro). บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Integracao Protheus X ACC.                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Webb533(cDoc,lAprov)
Local aArea      := GetArea()
Local aAreaSC7   := SC7->(GetArea())
Local cXml	     := ""
Local cFile 	 := ""
Local cErro		 := ""
Default lAprov 	 := .T.

SC7->(dbSetOrder(1))
SC7->(dbSeek(xFilial("SC7")+cDoc))
cXml := '<?xml version="1.0" encoding="ISO-8859-1"?>'+CRLF
cXml += '<WebbXML ISVID="'+WebbGetCpo("533",HEADER,"ISVID")+'" MessageNumber="533" SequenceNumber="'+WebbGetCpo("533",HEADER,"SEQUENCENUMBER")+'" Timestamp="'+WebbGetCpo("533",HEADER,"TIMESTAMP")+'">'+CRLF
cXml += '	<Header>'+CRLF
cXml += '		<From>'+CRLF
cXml += '			<Credential domain="Webb">'+CRLF
cXml += '				<Identity>' +WebbGetCpo("533",HEADER,"IDENTITY") +'</Identity>'+CRLF
cXml += '			</Credential>'+CRLF
cXml += '		</From>'+CRLF
cXml += '		<To>'+CRLF
cXml += '			<Credential domain="Webb">'+CRLF
cXml += '				<Identity>Webb</Identity>'+CRLF
cXml += '			</Credential>'+CRLF
cXml += '		</To>'+CRLF
cXml += '	</Header>'+CRLF
cXml += '	<Body>'+CRLF
cXml += '		<Requisition action="' +If(!lAprov,"deny","approve") +'">'+CRLF
cXml += '			<RequisitionHeader>'+CRLF
cXml += '				<Id type="Marketplace">'+WebbGetCpo("533",REQUISITIONHEADER,"MARKETPLACE")+'</Id>'+CRLF
cXml += '				<Name/>'+CRLF
If !lAprov
	cXml += '				<Comments>'+WebbGetCpo("533",REQUISITIONHEADER,"COMMENTS")+'</Comments>'+CRLF
EndIf
cXml += '			</RequisitionHeader>'+CRLF
cXml += '			<Items>'+CRLF
While !SC7->(EOF()) .And. SC7->(C7_FILIAL+C7_NUM) == xFilial("SC7")+cDoc
	If (lAprov .And. SC7->C7_RESIDUO <> 'S' .And. !SC7->(Deleted()))
		cXml += '				<Item erpLineKey="'+WebbGetCpo("533",ITEMOUT,"ERPLINEKEY") +'" lineKey="'+WebbGetCpo("533",ITEMOUT,"LINEKEY")+'"/>'+CRLF
	EndIf
	SC7->(dbSkip())
End
cXml += '			</Items>'+CRLF
cXml += '		</Requisition>'+CRLF
cXml += '	</Body>'+CRLF
cXml += '</WebbXML>'

cFile := WebbGerArq("533",cXml)
cErro := WebbSend("533",cFile,.F.)

WebbGerLog("533",cFile,cErro,.F.)

RestArea(aAreaSC7)
RestArea(aArea)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ Webb582  บAutor  ณAndre Anjos		 บ Data ณ  27/04/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Mensagem de recebimento de pedido (NFE).					  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ cDoc: chave de pesquisa SD1 (Doc+Serie+Fornecedor+Loja).   บฑฑ
ฑฑบ			 ณ clExclui: exclusao do documento.							  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ cRet: log do processamento (preencher so em caso de erro). บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Integracao compras x ACC.                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Webb582(cDoc,lExclui)
Local aArea	    := GetArea()
Local aAreaSD1  := SD1->(GetArea())
Local nX 	    := 1
Local cXml      := ""
Local cFile     := ""
Local aItens    := {}                          
Local cQuebra   := "" 
Local nAcho     := 0

Default lExclui	:= .F.

SD1->(dbSetOrder(1))
SC7->(dbSetOrder(14))
SY1->(dbSetOrder(3))
 
//-- Desabilita o filtro de deletados
If lExclui
	SET DELETED OFF
EndIf

SD1->(dbSeek(xFilial("SD1")+cDoc))
While !SD1->(Eof()) .And. SD1->(D1_FILIAL+D1_DOC+D1_SERIE+D1_FORNECE+D1_LOJA) == xFilial("SD1")+cDoc
	If !Empty(SD1->D1_PEDIDO) .And. !Empty(SD1->D1_ITEMPC) .And. SC7->(dbSeek(xFilial("SD1")+SD1->(D1_PEDIDO+D1_ITEMPC))) .And. !Empty(SC7->C7_ACCNUM)
		If (nAcho := aScan(aItens, {|y| y[11] == SC7->(Recno())})) == 0
			aAdd(aItens,Array(11))
			nAcho := Len(aItens)
		EndIf
		
		aItens[nAcho,01] := WebbGetCpo("582",REQUISITIONHEADER,"ERPREQUISITIONNUMBER")	// Pedido Protheus
		aItens[nAcho,02] := WebbGetCpo("582",REQUISITIONHEADER,"REQUISITIONNUMBER")	// Pedido ACC
		aItens[nAcho,03] := WebbGetCpo("582",ITEMOUT,"ERPPARTNUMBER")					// Codigo do item
		aItens[nAcho,04] := WebbGetCpo("582",ITEMOUT,"QUANTITY") 						// Quantidade
		aItens[nAcho,05] := WebbGetCpo("582",ITEMOUT,"ACTION") 						// Parcial/Total/Cancellation
		aItens[nAcho,06] := WebbGetCpo("582",ITEMOUT,"ERPREQUISITIONLINEITEMNUMBER") 	// Item pedido Protheus
		aItens[nAcho,07] := WebbGetCpo("582",ITEMOUT,"REQUISITIONLINEITEMNUMBER")	 	// Item pedido ACC
		aItens[nAcho,08] := WebbGetCpo("582",ITEMOUT,"RECEIVEDDATE")	 				// Data
		aItens[nAcho,09] := WebbGetCpo("582",ITEMOUT,"RESPONSIBLE") 					// Responsavel
		aItens[nAcho,10] := WebbGetCpo("582",ITEMOUT,"COMMENTS")						// Comentarios
		aItens[nAcho,11] := SC7->(Recno())												// Recno SC7		
	EndIf
	SD1->(dbSkip())
End

aSort(aItens,,,{|x,y| x[2] < y[2]})
	
While nX <= Len(aItens)
	//-- Posiciona tabela
	SC7->(dbGoTo(aItens[nX,11]))
	cQuebra := aItens[nX,2]
	
	cXml := '<?xml version="1.0" encoding="ISO-8859-1"?>' +CRLF
	cXml += '<WebbXML IsvID="' +WebbGetCpo("582",HEADER,"ISVID") +'" MessageNumber="582" SequenceNumber="' +WebbGetCpo("582",HEADER,"SEQUENCENUMBER") +'" Timestamp="' +WebbGetCpo("582",HEADER,"TIMESTAMP") +'" CNPJ="' +WebbGetCpo("582",HEADER,"CNPJ") +'">' +CRLF
	cXml += '	<Header>' +CRLF
	cXml += '		<From>' +CRLF
	cXml += '			<Credential domain="Webb">' +CRLF
	cXml += '				<Identity>' + WebbGetCpo("582",HEADER,"FROM/IDENTITY") +'</Identity>' +CRLF
	cXml += '			</Credential>' +CRLF
	cXml += '		</From>' +CRLF
	cXml += '		<To>' +CRLF
	cXml += '			<Credential domain="Webb">' +CRLF
	cXml += '				<Identity>Webb</Identity>' +CRLF
	cXml += '			</Credential>' +CRLF
	cXml += '		</To>' +CRLF
	cXml += '	</Header>' +CRLF
	cXml += '	<Body>' +CRLF
	cXml += '		<Receiving>' +CRLF
	cXml += '			<ReceivingHeader>' +CRLF
	cXml += '				<ERPRequisitionNumber>' +WebbGetCpo("582",REQUISITIONHEADER,"ERPREQUISITIONNUMBER") +'</ERPRequisitionNumber>' +CRLF
	cXml += '				<RequisitionNumber>' +WebbGetCpo("582",REQUISITIONHEADER,"REQUISITIONNUMBER") +'</RequisitionNumber>' +CRLF
	cXml += '				<SerialNumber>' +WebbGetCpo("582",REQUISITIONHEADER,"SERIALNUMBER") +'</SerialNumber>' +CRLF
	cXml += '				<ControlNumber>' +WebbGetCpo("582",REQUISITIONHEADER,"CONTROLNUMBER") +'</ControlNumber>' +CRLF
	cXml += '			</ReceivingHeader>' +CRLF
	cXml += '			<Items>' +CRLF
	While nX <= Len(aItens) .And. aItens[nX,2] == cQuebra
		cXml += '				<Item erpPartNumber="' +aItens[nX,3] +'" quantity="' +aItens[nX,4] +'">' +CRLF
		cXml += '					<Action>' +aItens[nX,5] +'</Action>' +CRLF
		cXml += '					<ERPRequisitionLineItemNumber>' +aItens[nX,6] +'</ERPRequisitionLineItemNumber>' +CRLF
		cXml += '					<RequisitionItemNumber>' +aItens[nX,7] +'</RequisitionItemNumber>' +CRLF
		cXml += '					<ReceivedDate>' +aItens[nX,8] +'</ReceivedDate>' +CRLF
		cXml += '					<Responsible>' +aItens[nX,9] +'</Responsible>' +CRLF
		cXml += '					<Comments>' +aItens[nX,10] +'</Comments>' +CRLF
		cXml += '				</Item>' +CRLF
		nX++
	End
	cXml += '			</Items>' +CRLF
	cXml += '		</Receiving>' +CRLF
	cXml += '	</Body>' +CRLF
	cXml += '</WebbXML>' +CRLF

	cFile := WebbGerArq("582",cXml)
	cErro := WebbSend("582",cFile,.F.)

	WebbGerLog("582",cFile,cErro)
End

//-- Habilita o filtro de deletados
If lExclui
	SET DELETED ON
EndIf

RestArea(aArea)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  | Webb710  บAutor  ณAndre Anjos	     บ Data ณ  08/03/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Mensagem que indica novo participante na cotacao.          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ oXml: objeto com a estrutura XML.	  					  บฑฑ
ฑฑบ          ณ aNaoExiste: array p/ controlar inexistencia de fornecedoresบฑฑ
ฑฑบ          ณ lReproc: Indica se trata-se de reprocessamento.			  บฑฑ
ฑฑบ          ณ cFile: arquivo XML.										  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ cRet: log do processamento (preencher so em caso de erro). บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Integracao Protheus x ACC.								  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Webb710(oXml,cFile,lReproc,aNaoExiste)
Local aItens	 := Array(1)
Local aFornece   := {}
Local aSuppliers := {}
Local aNumSC8	 := {}
Local nX		 := 0
Local nY		 := 0
Local nPosFil	 := 0
Local nPosEmp	 := 0
Local nPosFor    := 0
Local cNumCot    := ""
Local cRet	 	 :=	""
Local cCompACC   := ""
Local cFilBack   := cFilAnt

//Variaveis para geracao da cotacao
Local cItem      := StrZero(1,TamSX3("C8_ITEM")[1])
Local cProduto   := ""
Local nQuant1    := 0
Local nQuant2    := 0
Local cObs		 := ""
Local cFilEnt    := ""
Local cGrupCom   := ""
Local cUM1		 := ""
Local cUM2		 := ""
Local cOrigem    := ""
Local cNumSC	 := ""
Local cItemSC	 := ""
Local dDatNec    := dDataBase
Local lConfirm   := .F.
Local nSaveSX8   := 0
Local lJaProc    := .F.
Local cNumProp	 := "01"
Default lReproc  := .F.

aNaoExiste := {}
If ValType(oXml:_WEBBXML:_BODY:_ERFQ:_ITEMS:_ITEM) == "A"
	aItens := aClone(oXML:_WEBBXML:_BODY:_ERFQ:_ITEMS:_ITEM)
Else
	aItens[1] := oXML:_WEBBXML:_BODY:_ERFQ:_ITEMS:_ITEM
EndIf

cCompACC := Substr(oXML:_WEBBXML:_HEADER:_TO:_CREDENTIAL:_IDENTITY:TEXT,4)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ aSuppliers: array com os fornecedores e suas ootacoes |
//ณ aSuppliers[x,1]: CNPJ				       		      |
//ณ aSuppliers[x,2]: Razao Social						  |
//ณ aSuppliers[x,3,j,1]: Empresa						  |
//ณ aSuppliers[x,3,j,2]: Filial							  |
//ณ aSuppliers[x,3,j,3]: Cotacao ACC					  |
//ณ aSuppliers[x,3,j,4]: Item da cotacao ACC		      |
//ณ aSuppliers[x,3,j,5]: Requisicao ACC					  |
//ณ aSuppliers[x,3,j,6]: Item da requisicao ACC			  |
//ณ aSuppliers[x,3,j,7]: Cotacao da SDC Original		  |
//ณ aSuppliers[x,3,j,8]: Item da SDC Original			  | 
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nX:= 1 To Len(aItens)
	If ValType(aItens[nX]:_SUPPLIERS:_SUPPLIER) == "A"
		aFornece := aClone(aItens[nX]:_SUPPLIERS:_SUPPLIER)
	Else
		aFornece := {aItens[nX]:_SUPPLIERS:_SUPPLIER}
	EndIf
	nPosEmp := aScan(aItens[nX]:_ATTRIBUTES:_ATTRIBUTE,{|x| x:_NAME:_CODE:TEXT == "EMPRESA"})
	nPosFil := aScan(aItens[nX]:_ATTRIBUTES:_ATTRIBUTE,{|x| x:_NAME:_CODE:TEXT == "FILIAL"})
	For nY:= 1 To Len(aFornece)
		If (nPosFor	:=	aScan(aSuppliers, {|x| x[1] == aFornece[nY]:_CNPJ:TEXT})) > 0
			aAdd(aSuppliers[nPosFor][3],{	PadR(aItens[nX]:_ATTRIBUTES:_ATTRIBUTE[nPosEmp]:_VALUES:_VALUE:TEXT,2),;
											PadR(aItens[nX]:_ATTRIBUTES:_ATTRIBUTE[nPosFil]:_VALUES:_VALUE:TEXT,2),;
											PadR(aItens[nX]:_RFQID:TEXT,TamSX3("C8_ACCNUM")[1]),;
											PadR(aItens[nX]:_LINEKEY:TEXT,TamSX3("C8_ACCITEM")[1]),;
											PadR(aItens[nX]:_ORIGINALREQKEY:TEXT,TamSX3("C1_ACCNUM")[1]),;
											PadR(aItens[nX]:_ERPLINEKEY:TEXT,TamSX3("C1_ACCITEM")[1]),;
											PadR(aItens[nX]:_RFQPARENTID:TEXT,TamSX3("C1_ACCNUM")[1]),;
											PadR(aItens[nX]:_RFQITEMPARENTID:TEXT,TamSX3("C1_ACCITEM")[1])})
		Else
			aAdd(aSuppliers,{aFornece[nY]:_CNPJ:TEXT,aFornece[nY]:_NAME:TEXT,Array(1,8)})
			aTail(aTail(aSuppliers)[3])[1] := PadR(aItens[nX]:_ATTRIBUTES:_ATTRIBUTE[nPosEmp]:_VALUES:_VALUE:TEXT,2)
			aTail(aTail(aSuppliers)[3])[2] := PadR(aItens[nX]:_ATTRIBUTES:_ATTRIBUTE[nPosFil]:_VALUES:_VALUE:TEXT,2)
			aTail(aTail(aSuppliers)[3])[3] := PadR(aItens[nX]:_RFQID:TEXT,TamSX3("C8_ACCNUM")[1])
			aTail(aTail(aSuppliers)[3])[4] := PadR(aItens[nX]:_LINEKEY:TEXT,TamSX3("C8_ACCITEM")[1])
			aTail(aTail(aSuppliers)[3])[5] := PadR(aItens[nX]:_ORIGINALREQKEY:TEXT,TamSX3("C1_ACCNUM")[1])
			aTail(aTail(aSuppliers)[3])[6] := PadR(aItens[nX]:_ERPLINEKEY:TEXT,TamSX3("C1_ACCITEM")[1])
			aTail(aTail(aSuppliers)[3])[7] := PadR(aItens[nX]:_RFQPARENTID:TEXT,TamSX3("C1_ACCNUM")[1]) 
			aTail(aTail(aSuppliers)[3])[8] := PadR(aItens[nX]:_RFQITEMPARENTID:TEXT,TamSX3("C1_ACCITEM")[1]) 
		Endif                                                             
	Next nY
Next nX			

dbSelectArea("SA2")
dbSetOrder(3)
aEval(aSuppliers,{|x| If(!dbSeek(xFilial("SA2")+Alltrim(x[1])),aAdd(aNaoExiste,{Alltrim(x[1]),Alltrim(x[2])}),NIL)})

Begin Transaction

If Empty(cRet) .And. Empty(aNaoExiste)
	SC1->(dbOrderNickname("ACC"))
	SC8->(dbOrderNickname("ACC"))
	SB1->(dbSetOrder(1))
	SY1->(dbOrderNickname("ACC"))
	
	For nY := 1 To Len(aSuppliers)
		For nX := 1 To Len(aSuppliers[nY,3])
			//-- Se for empresa diferente do Job, loop
			If cEmpAnt # aSuppliers[nY,3,nX,1]
				Loop
			EndIf
			
			//-- Ajusta filial
			If cFilAnt # aSuppliers[nY,3,nX,2]
				cFilAnt := aSuppliers[nY,3,nX,2]
			EndIf
			
			//-- Posiciona no comprador responsavel
			If !Empty(cCompACC)
				SY1->(dbSeek(xFilial("SY1")+cCompACC))
			EndIf
			
			nSaveSX8 := GetSX8Len()
			
			//-- Posiciona no fornecedor
			SA2->(dbSeek(xFilial("SA2")+Alltrim(aSuppliers[nY,1])))
                               
			nQuant1  := 0
			nQuant2  := 0
			cObs 	 := ""
			//-- Verificar se eh contra proposta
			If aSuppliers[nY,3,nX,4] # aSuppliers[nY,3,nX,8]
				If SC8->(dbSeek(xFilial("SC8")+aSuppliers[nY,3,nX,7]+aSuppliers[nY,3,nX,8]+SA2->(A2_COD+A2_LOJA)))
					cNumCot  := SC8->C8_NUM
					cItem    := SC8->C8_ITEM
					cProduto := SC8->C8_PRODUTO
					nQuant1  := SC8->C8_QUANT
					nQuant2  := SC8->C8_QTSEGUM
					cGrupCom := SC8->C8_GRUPCOM
					cUM1 	   := SC8->C8_UM
					cUM2 	   := SC8->C8_SEGUM
					dDatNec  := SC8->C8_DATPRF
					cOrigem  := SC8->C8_ORIGEM
					cNumSC   := SC8->C8_NUMSC
					cItemSC  := SC8->C8_ITEMSC
					cObs	   := SC8->C8_OBS
					cFilEnt  := SC8->C8_FILENT			
					cNumProp := SomaProp(SC8->C8_NUM+SC8->C8_FORNECE+SC8->C8_LOJA+SC8->C8_ITEM)
				ElseIF SC8->(dbSeek(xFilial("SC8")+aSuppliers[nY,3,nX,7]+aSuppliers[nY,3,nX,8]))					
					cNumCot  := SC8->C8_NUM
					cItem    := SC8->C8_ITEM
					cProduto := SC8->C8_PRODUTO
					nQuant1  := SC8->C8_QUANT
					nQuant2  := SC8->C8_QTSEGUM
					cGrupCom := SC8->C8_GRUPCOM
					cUM1 	   := SC8->C8_UM
					cUM2 	   := SC8->C8_SEGUM
					dDatNec  := SC8->C8_DATPRF
					cOrigem  := SC8->C8_ORIGEM
					cNumSC   := SC8->C8_NUMSC
					cItemSC  := SC8->C8_ITEMSC
					cObs	   := SC8->C8_OBS
					cFilEnt  := SC8->C8_FILENT
					cNumProp := "01"
				Endif
			ElseIf SC8->(dbSeek(xFilial("SC8")+aSuppliers[nY,3,nX,3]+aSuppliers[nY,3,nX,4]))
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณ Caso ja exista a cotacao utiliza mesmo numero	|
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				cNumCot  := SC8->C8_NUM
				cItem    := SC8->C8_ITEM
				cProduto := SC8->C8_PRODUTO
				nQuant1  := SC8->C8_QUANT
				nQuant2  := SC8->C8_QTSEGUM
				cGrupCom := SC8->C8_GRUPCOM
				cUM1 	 := SC8->C8_UM
				cUM2 	 := SC8->C8_SEGUM
				dDatNec  := SC8->C8_DATPRF
				cOrigem  := SC8->C8_ORIGEM
				cNumSC   := SC8->C8_NUMSC
				cItemSC  := SC8->C8_ITEMSC
				cObs	 := SC8->C8_OBS
				cFilEnt  := SC8->C8_FILENT

				//Se este fornecedor ja esta nesta cotacao da loop
				While !SC8->(EOF()) .And. SC8->(C8_FILIAL+C8_ACCNUM+C8_ACCITEM) == xFilial("SC8")+aSuppliers[nY,3,nX,3]+aSuppliers[nY,3,nX,4]
					If SC8->(C8_FORNECE+C8_LOJA) == SA2->(A2_COD+A2_LOJA)
						lJaProc := .T.
						Exit
					EndIf
					SC8->(dbSkip())
				End
				
				If lJaProc
					lJaProc := .F.
					Loop
				EndIf
			ElseIf SC1->(dbSeek(xFilial("SC1")+aSuppliers[nY,3,nX,5]+aSuppliers[nY,3,nX,6]))
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณ Caso nao encontre, criara uma cotacao ou item novo	|
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				cProduto := SC1->C1_PRODUTO
				cFilEnt  := SC1->C1_FILENT
				cGrupCom := SC1->C1_GRUPCOM
				cUM1	 := SC1->C1_UM
				cUM2	 := SC1->C1_SEGUM
				cOrigem  := SC1->C1_ORIGEM
				If SC8->(dbSeek(xFilial("SC8")+aSuppliers[nY,3,nX,3]))
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณ Novo item	|
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤู
					cNumCot := SC8->C8_NUM
					While !SC8->(EOF()) .And. SC8->(C8_FILIAL+C8_ACCNUM) == xFilial("SC8")+aSuppliers[nY,3,nX,3]
						If SC8->C8_ITEM == cItem
							cItem := Soma1(cItem)
						EndIf
						SC8->(dbSkip())
					End
				Else
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณ Nova cotacao|
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤู
					cNumCot  := GetNumSC8()
					lConfirm := .T.
				EndIf

								
				While !SC1->(EOF()) .And. SC1->(C1_FILIAL+C1_ACCNUM+C1_ACCITEM) == xFilial("SC1")+aSuppliers[nY,3,nX,5]+aSuppliers[nY,3,nX,6]
					If SC1->C1_DATPRF > dDataBase .And. SC1->C1_DATPRF > dDatNec
						dDatNec := SC1->C1_DATPRF
					EndIf
					cNumSC  := SC1->C1_NUM
					cItemSC := SC1->C1_ITEM
					nQuant1 += SC1->C1_QUANT
					nQuant2 += SC1->C1_QTSEGUM
					cObs    += SC1->C1_OBS +" "
					RecLock("SC1",.F.)
					SC1->C1_COTACAO := cNumCot
					SC1->C1_IDENT   := cItem
					MsUnLock()			
						
					SC1->(dbSkip())
				End
			Else
				cRet += STR0017+AllTrim(aSuppliers[nY,3,nX,5]) +"/item " +AllTrim(aSuppliers[nY,3,nX,6]) +STR0004 //"Um item nใo pode ser processado pois a solicita็ใo ACC "#" deixou de existir no sistema. "
				cRet += STR0005+CRLF+CRLF //"Caso este item tenha sido excluํdo propositalmente, ignore esta ocorr๊ncia."
			EndIf
			
			If Empty(cRet)		
				//-- Posiciona tabelas relacionadas
				SB1->(dbSeek(xFilial("SB1")+cProduto))
						
				RecLock("SC8",.T.)
				SC8->C8_FILIAL  := xFilial("SC8")
				SC8->C8_FILENT  := cFilEnt
				SC8->C8_NUM     := cNumCot
				SC8->C8_ITEM    := cItem
				SC8->C8_EMISSAO := dDataBase
				SC8->C8_GRUPCOM := cGrupCom
				SC8->C8_COND    := SA2->A2_COND
				SC8->C8_FORNECE := SA2->A2_COD
				SC8->C8_LOJA    := SA2->A2_LOJA
				SC8->C8_PRODUTO := cProduto
				SC8->C8_PRAZO   := RetFldProd(SB1->B1_COD,"B1_PE")
				SC8->C8_UM      := cUM1
				SC8->C8_VALIDA  := dDataBase + 30
				SC8->C8_QUANT   := nQuant1
				SC8->C8_NUMPRO  := cNumProp
				SC8->C8_DATPRF  := dDatNec
				SC8->C8_OBS     := PadR(cObs,Len(SC8->C8_OBS))
				SC8->C8_IDENT   := cItem
				SC8->C8_SEGUM	:= cUM2
				SC8->C8_QTSEGUM := nQuant2
				SC8->C8_ORIGEM  := cOrigem
				SC8->C8_NUMSC   := cNumSC
				SC8->C8_ITEMSC  := cItemSC
				SC8->C8_ACCNUM  := aSuppliers[nY,3,nX,3]
				SC8->C8_ACCITEM := aSuppliers[nY,3,nX,4]
		
				If cPaisLoc == "BRA"
					SC8->C8_PICM    := SB1->B1_PICM
					SC8->C8_ALIIPI  := SB1->B1_IPI				
				EndIf
				
				If ExistBlock("ACCGRCOT")
					Execblock("ACCGRCOT",.F.,.F.)
				EndIf
				
				MsUnLock()
				If aScan(aNumSC8,{|x|x==cNumCot}) == 0
					aAdd(aNumSC8,cNumCot)						
				EndIf
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณConfirma a utilizacao do SX8                                            ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				While lConfirm .And. (GetSX8Len() > nSaveSX8)
					ConfirmSx8()
				End
			EndIf
		Next nX
	Next nY	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณIntegracao com WF.                                            ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	IF Len(aNumSC8) > 0 .And. ExistBlock("MT130WF")
		ExecBlock("MT130WF",.F.,.F.,{aNumSC8[1],aNumSC8})	
	EndIf
ElseIf !Empty(aNaoExiste)
	cRet += STR0020+CRLF //"Novos fornecedores: reprocesse esta mensagem e confirme o cadastro dos mesmos."
	For nX:= 1 To Len(aNaoExiste)
		cRet += STR0021 +aNaoExiste[nX,1]+STR0022+aNaoExiste[nX,2] +CRLF //"CNPJ: "#". Razao Social: "
	Next nX
Endif

WebbGerLog("710",cFile,cRet,lReproc,,Len(aNaoExiste)>0)

End Transaction

If !lReproc .And. Empty(cRet)
	cRet := WebbAck("710",SC8->C8_ACCNUM,cNumCot)
EndIf
cFilAnt := cFilBack

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ Webb720  บAutor  ณBruno Sobieski      บ Data ณ  01/12/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Processa a atualizacao de cotacoes.                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ oXml: objeto com a estrutura XML.						  บฑฑ
ฑฑบ          ณ aNaoExiste: array p/ controlar inexistencia de fornecedoresบฑฑ
ฑฑบ          ณ lReproc: Indica se trata-se de reprocessamento.			  บฑฑ
ฑฑบ          ณ cFile: arquivo XML.										  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ cRet: log do processamento (preencher so em caso de erro). บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Integracao Protheus x ACC.								  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Webb720(oXml,cFile,lReproc,aNaoExiste)
Local aCabec 	 := {}
Local aHeader	 :=	{}
Local aItens	 := Array(1)
Local aItens150  := {}
Local aSuppliers := {}
Local cCondPgto  := ""
Local nX		 := 0
Local nY		 := 0
Local nW		 := 0
Local nPosFil	  := 0
Local nPosFor	  := 0
Local nPosCond   := 0
Local nItem	 	  := 0
Local cNumCot    := ""
Local cRet	 	  :=	""
Local cNumProp	  := ""
Local cFilBack   := cFilAnt
Local aCposCabec := {}
Local nPItem	  := 0
Local nPPreco    := 0
Local nPTotal    := 0
Local nPQuant	  := 0
Local nPPrazo    := 0

PRIVATE lIsACC   := .T.
Default lReproc  := .F.

aAdd(aCposCabec,"C8_NUM")
aAdd(aCposCabec,"C8_FORNECE")
aAdd(aCposCabec,"C8_LOJA")
aAdd(aCposCabec,"C8_COND")
aAdd(aCposCabec,"C8_CONTATO")
aAdd(aCposCabec,"C8_MOEDA")
aAdd(aCposCabec,"C8_EMISSAO")
aAdd(aCposCabec,"C8_TOTFRE")
aAdd(aCposCabec,"C8_VALDESC")
aAdd(aCposCabec,"C8_DESPESA")
aAdd(aCposCabec,"C8_SEGURO")
aAdd(aCposCabec,"C8_DESC1")
aAdd(aCposCabec,"C8_DESC2")
aAdd(aCposCabec,"C8_DESC3")

aNaoExiste := {}

If ValType(oXml:_WEBBXML:_BODY:_ERFQ:_ITEMS:_ITEM) == "A"
	aItens := aClone(oXML:_WEBBXML:_BODY:_ERFQ:_ITEMS:_ITEM)
Else
	aItens[1] := oXML:_WEBBXML:_BODY:_ERFQ:_ITEMS:_ITEM
EndIf

If ValType(oXml:_WEBBXML:_BODY:_ERFQ:_ERFQHEADER:_ATTRIBUTES:_ATTRIBUTE) == "A"
	If (nPosCond := aScan(oXml:_WEBBXML:_BODY:_ERFQ:_ERFQHEADER:_ATTRIBUTES:_ATTRIBUTE,{|x| "PAGAMENTO" $ Upper(x:_NAME:TEXT)})) > 0
		cCondPgto := PadR(oXml:_WEBBXML:_BODY:_ERFQ:_ERFQHEADER:_ATTRIBUTES:_ATTRIBUTE[nPosCond]:_VALUES:_VALUE:TEXT,TamSX3("E4_CODIGO")[1])	
	EndIf
ElseIf ValType(oXml:_WEBBXML:_BODY:_ERFQ:_ERFQHEADER:_ATTRIBUTES:_ATTRIBUTE) == "O" .And. "PAGAMENTO" $ Upper(oXml:_WEBBXML:_BODY:_ERFQ:_ERFQHEADER:_ATTRIBUTES:_ATTRIBUTE:_NAME:TEXT)
 	cCondPgto := PadR(oXml:_WEBBXML:_BODY:_ERFQ:_ERFQHEADER:_ATTRIBUTES:_ATTRIBUTE:_VALUES:_VALUE:TEXT,TamSX3("E4_CODIGO")[1])
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ aSuppliers: array com os fornecedores e suas ootacoes |
//ณ aSuppliers[x,1]: CNPJ								  |
//ณ aSuppliers[x,2]: Razao Social						  |
//ณ aSuppliers[x,3,j,1]: Empresa						  |
//ณ aSuppliers[x,3,j,2]: Filial							  |
//ณ aSuppliers[x,3,j,3]: Cotacao ACC					  |
//ณ aSuppliers[x,3,j,4]: Item ACC					  	  |
//ณ aSuppliers[x,3,j,5]: Preco							  |
//ณ aSuppliers[x,3,j,6]: Prazo de entrega			  	  |
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nX:= 1 To Len(aItens)
	nPosEmp := aScan(aItens[nX]:_ATTRIBUTES:_ATTRIBUTE,{|x| x:_NAME:_CODE:TEXT == "EMPRESA"})
	nPosFil := aScan(aItens[nX]:_ATTRIBUTES:_ATTRIBUTE,{|x| x:_NAME:_CODE:TEXT == "FILIAL"})

	If (nPosFor	:=	aScan(aSuppliers, {|x| x[1] == aItens[nX]:_SUPPLIERS:_SUPPLIER:_CNPJ:TEXT})) > 0
		aAdd(aSuppliers[nPosFor][3],{	PadR(aItens[nX]:_ATTRIBUTES:_ATTRIBUTE[nPosEmp]:_VALUES:_VALUE:TEXT,2),;
										PadR(aItens[nX]:_ATTRIBUTES:_ATTRIBUTE[nPosFil]:_VALUES:_VALUE:TEXT,2),;
										PadR(aItens[nX]:_RFQID:TEXT,TamSX3("C8_ACCNUM")[1]),;
										PadR(aItens[nX]:_LINEKEY:TEXT,TamSX3("C8_ACCITEM")[1]),;
										Val(StrTran(aItens[nX]:_UNITPRICE:_MONEY:TEXT,",",".")),;
										Val(aItens[nX]:_LEADTIME:TEXT)})
	Else
		aAdd(aSuppliers,{aItens[nX]:_SUPPLIERS:_SUPPLIER:_CNPJ:TEXT,aItens[nX]:_SUPPLIERS:_SUPPLIER:_NAME:TEXT,Array(1,6)})
		aTail(aTail(aSuppliers)[3])[1] := PadR(aItens[nX]:_ATTRIBUTES:_ATTRIBUTE[nPosEmp]:_VALUES:_VALUE:TEXT,2)
		aTail(aTail(aSuppliers)[3])[2] := PadR(aItens[nX]:_ATTRIBUTES:_ATTRIBUTE[nPosFil]:_VALUES:_VALUE:TEXT,2)
		aTail(aTail(aSuppliers)[3])[3] := PadR(aItens[nX]:_RFQID:TEXT,TamSX3("C8_ACCNUM")[1])
		aTail(aTail(aSuppliers)[3])[4] := PadR(aItens[nX]:_LINEKEY:TEXT,TamSX3("C8_ACCITEM")[1])
		aTail(aTail(aSuppliers)[3])[5] := Val(StrTran(aItens[nX]:_UNITPRICE:_MONEY:TEXT,",","."))
		aTail(aTail(aSuppliers)[3])[6] := Val(aItens[nX]:_LEADTIME:TEXT)
	Endif                                                             
Next nX

For nX:= 1 To Len(aSuppliers)
	dbSelectArea("SA2")
	dbSetOrder(3)
	If !dbSeek(xFilial("SA2")+Alltrim(aSuppliers[nX,1]))
		aAdd(aNaoExiste,{Alltrim(aSuppliers[nX,1]),Alltrim(aSuppliers[nX,2])})
	Endif
Next nX

If Empty(cRet) .And. Empty(aNaoExiste)
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Montagem do aHeader	ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	dbSelectArea("SX3")
	dbSetOrder(1)
	dbSeek("SC8")
	While !Eof() .And. SX3->X3_ARQUIVO == "SC8"
		If X3Uso(SX3->X3_USADO) .And. SX3->X3_CONTEXT <> "V" .And. aScan(aCposCabec,{|x| x == AllTrim(SX3->X3_CAMPO)}) == 0
			aAdd(aHeader,X3_CAMPO)
		Endif
		dbSkip()      	
	End
	
	dbSelectArea("SE4")
	dbSetOrder(1)
	dbSelectArea("SA2")
	dbSetOrder(3)
	dbSelectArea("SC8")
	dbOrderNickname("ACC")
	
	For nY := 1 To Len(aSuppliers)
		SA2->(dbSeek(xFilial("SA2")+Alltrim(aSuppliers[nY,1])))
		For nX := 1 To Len(aSuppliers[nY,3])		
			//-- Se for empresa diferente do Job, loop
			If cEmpAnt # aSuppliers[nY,3,nX,1]
				Loop
			EndIf
			
			//-- Ajusta filial
			If cFilAnt # aSuppliers[nY,3,nX,2]
				cFilAnt := aSuppliers[nY,3,nX,2]
			EndIf
						
			SC8->(dbOrderNickname("ACC"))
			If SC8->(dbSeek(xFilial("SC8")+aSuppliers[nY,3,nX,3]+aSuppliers[nY,3,nX,4]))
				cNumCot  := SC8->C8_NUM
				cItem    := SC8->C8_ITEM
				cNumProp := SC8->C8_NUMPRO
							
				//-- Carrega itens desta cotacao
				Mt150Itens(aHeader,aItens150,SC8->(C8_FILIAL+C8_NUM+SA2->(A2_COD+A2_LOJA)),@aCabec,SC8->C8_NUMPRO)
				
				If Empty(aItens150)
					Loop
				EndIf
						
				nPItem  := aScan(aItens150[1],{|x| AllTrim(x[1]) == "C8_ITEM"})
				nPPreco := aScan(aItens150[1],{|x| AllTrim(x[1]) == "C8_PRECO"})
				nPTotal := aScan(aItens150[1],{|x| AllTrim(x[1]) == "C8_TOTAL"})
				nPQuant := aScan(aItens150[1],{|x| AllTrim(x[1]) == "C8_QUANT"})
				nPPrazo := aScan(aItens150[1],{|x| AllTrim(x[1]) == "C8_PRAZO"})
				
				nItem := aScan(aItens150,{|x| x[nPItem,2] == cItem})
				
				If Empty(nItem)
					Loop
				EndIf
				
				aItens150[nItem,nPPreco,2] := aSuppliers[nY,3,nX,5]
				aItens150[nItem,nPTotal,2] := aItens150[nItem,nPQuant,2] * aSuppliers[nY,3,nX,5]
				aItens150[nItem,nPPrazo,2] := aSuppliers[nY,3,nX,6]
						
				SC8->(dbSetOrder(1))
				If SC8->(dbSeek(xFilial("SC8")+cNumCot+SA2->(A2_COD+A2_LOJA)+cItem+cNumProp))
					//Monta cabecalho para MATA150
					If !Empty(cCondPgto) .And. SE4->(DbSeek(xFilial("SE4")+cCondPgto))
						aCabec[aScan(aCabec,{|x| x[1] == "C8_COND"}),2] := cCondPgto
					ElseIf Empty(SA2->A2_COND)
						SE4->(DbSeek(xFilial("SE4")))
						aCabec[aScan(aCabec,{|x| x[1] == "C8_COND"}),2] := SE4->E4_CODIGO
					Else
						aCabec[aScan(aCabec,{|x| x[1] == "C8_COND"}),2] := SA2->A2_COND	
			      	EndIf
					aCabec[aScan(aCabec,{|x| x[1] == "C8_CONTATO"}),2] := SA2->A2_CONTATO
					
					lMSErroAuto	:= .F.
					lAutoErrNoFile := .T.
					MSExecAuto({|x,y,z| MATA150(x,y,z)},aCabec,aItens150,3)
				
					If lMsErroAuto
						aErro := GetAutoGRLog()
						For nW := 1 To Len(aErro)
							cRet += aErro[nW] +CRLF
						Next nW
					EndIf
				Else
					cRet += STR0014+SA2->A2_COD +"/" +SA2->A2_LOJA +STR0015+xFilial("SC8") +"/" +cNumCot +"/" +cItem +". " //"Um item nใo pode ser processado pois o fornecedor/loja "#" nใo participa da filial/cota็ใo/item "
					cRet += STR0005+CRLF+CRLF //"Caso este item tenha sido excluํdo propositalmente, ignore esta ocorr๊ncia."
				EndIf
			Else
				cRet += STR0008+aSuppliers[nY,3,nX,3] +"/item " +aSuppliers[nY,3,nX,4] +STR0004 //"Um item nใo pode ser processado pois a cota็ใo ACC "#" deixou de existir no sistema. "
				cRet += STR0013+CRLF+CRLF //"Caso este item tenha sido excluํdo propositalmente, ignore esta ocorr๊ncia."
			EndIf
		Next nX
	Next nY
ElseIf !Empty(aNaoExiste)
	cRet += STR0020+CRLF //"Novos fornecedores: reprocesse esta mensagem e confirme o cadastro dos mesmos."
	For nX:= 1 To Len(aNaoExiste)                                     
		cRet += STR0021+aNaoExiste[nX,1] +STR0022 +aNaoExiste[nX,2] +CRLF //"CNPJ: "#". Razใo Social: "
	Next nX
EndIf

WebbGerLog("720",cFile,cRet,lReproc,,Len(aNaoExiste)>0)

If !lReproc .And. Empty(cRet)
	cRet := WebbAck("720",SC8->C8_ACCNUM,cNumCot)
EndIf
cFilAnt := cFilBack

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณWebbAck   บAutor  ณAndre Anjos	     บ Data ณ  19/05/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Monta mensagem de acknowledgement para retorno dos metodos บฑฑ
ฑฑบ          ณ do Web Service.											  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ cMsg: codigo da mensagem.								  บฑฑ
ฑฑบ			 ณ cRefACC: referencia ACC.								  	  บฑฑ
ฑฑบ			 ณ cRefProt: referencia Protheus.						  	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno	 ณ cRet: XML com o codigo do acknowledgement.				  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Integracao Protheus X ACC.                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function WebbAck(cMsg,cRefACC,cRefProt)
Local cRet := ""

cRet += '<MessageAcknowledgement>' +CRLF
cRet += '	<AcknowledgementLocation>' +WebbGetCpo("ACK",HEADER,"LOCATION") +'</AcknowledgementLocation>' +CRLF
cRet += '	<AcknowledgementTimestamp>' +WebbGetCpo("ACK",HEADER,"TIMESTAMP") +'</AcknowledgementTimestamp>' +CRLF
cRet += '	<AcknowledgementType>' +cMsg +'</AcknowledgementType>' +CRLF
cRet += '	<AcknowledgementWebbReferenceNumber>' +cRefACC +'</AcknowledgementWebbReferenceNumber>' +CRLF
cRet += '	<AcknowledgementPartnerReferenceNumber>' +cRefProt +'</AcknowledgementPartnerReferenceNumber>' +CRLF
cRet += '	<AcknowledgementNote>' +WebbGetCpo("ACK",HEADER,"NOTE") +'</AcknowledgementNote>' +CRLF
cRet += '</MessageAcknowledgement>'

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณWebbGetCpoบAutor  ณAndre Anjos		 บ Data ณ  07/05/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Retorna valores de campos para a montagem do arquivo XML	  บฑฑ
ฑฑบ          ณ referente as mensagens 506, 533 e 582.				  	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ cMsg: Codigo da mensagem.								  บฑฑ
ฑฑบ			 | nType: Identificador do trecho da mensagem (ver defines).  บฑฑ
ฑฑบ			 | cField: Campo que sera preenchido no arquivo XML.  		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ cRet: Conteudo a ser preenchido no campo.				  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Integracao Protheus x ACC.                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function WebbGetCpo(cMsg,nType,cField) 
Local cRet	  := ""                      
Local cRetPE  := ""
Default cField := ""

cField := Upper(cField)
cMsg   := AllTrim(cMsg)

If cMsg == "506"
	If nType == HEADER
		Do Case	
			Case cField == "FROM/NAME" //Login do Requisitante
				cRet := If(SCPCAlias == "SC7",AllTrim(SY1->Y1_ACCID),"TOT"+AllTrim(SuperGetMV("MV_ACCISV",.F.,"")))
			Case cField == "SENDER/NAME" //Remetente
				cRet := DelAlpha(SM0->M0_CGC)
			Case cField == "CNPJ" //CNPJ
				cRet := DelAlpha(SM0->M0_CGC) //CNPJ Solu็ใo
			Case cField == "ISVSEQUENCE" //Numero da Requisi็ใo ERP Cliente
				cRet := If(SCPCAlias == "SC7",AllTrim(cEmpAnt+cFilAnt+(SCPCAlias)->C7_NUM),AllTrim(cEmpAnt+cFilAnt+(SCPCAlias)->C1_NUM))
			Case cField == "ISVID" //Identificador do cliente na integracao (ISVID)
				cRet := SuperGetMV("MV_ACCISV",.F.,"")
			Case cField == "TIMESTAMP" //Timestamp da mensagem
				cRet := Substr(Dtos(MsDate()),1,4)+"/"+Substr(Dtos(MsDate()),5,2)+"/"+Substr(Dtos(MsDate()),7,2)+" "+Time()+"00"
		EndCase
	ElseIf nType == ORDERREQUESTHEADER
		Do Case
			Case cField == "ORDERDATE" //Data da Libera็ใo ERP Cliente
				cRet := If(SCPCAlias == "SC7",DToC((SCPCAlias)->C7_EMISSAO,"ddmmyyyy"),DToC((SCPCAlias)->C1_EMISSAO,"ddmmyyyy"))
			Case cField == "REQUISITIONID" //Numero da Requisi็ใo ERP Cliente
				cRet := If(SCPCAlias == "SC7",AllTrim((SCPCAlias)->C7_NUM),AllTrim((SCPCAlias)->C1_NUM))
			Case cField == "SHIPTO/NAME" //Nome/Apelido do endereco de entrega
				cRet := cEmpAnt+If(SCPCAlias == "SC7",cFilAnt,((SCPCAlias)->C1_FILENT))+"E"
			Case cField == "BILLTO/NAME" //Nome/Apelido do endereco de faturamento
				cRet := cEmpAnt+cFilAnt+"F"				
			Case cField == "COMMENTS" //Comentแrios da requisi็ใo
				cRet := ""
			Case cField == "EXTRINSIC/NAME" //Titulo como serแ enzxergada a requisicao no Portal
				If SCPCAlias == "SC7"
					cRet := "Pedido de Compra " + AllTrim((SCPCAlias)->C7_NUM)
				Else
					cRet := "Solicita็ใo de Compra " + AllTrim((SCPCAlias)->C1_NUM)
				EndIf
			Case cField == "MONEY" //Total da cotacao
				cRet := ""
			Case cField == "DOCUMENTTYPE"
			    cRet := "PADRAOTOT"
			Case cField == "REQUESTTYPE"
			    cRet := If(SCPCAlias == "SC7","ORDER","REQUISITION")
			Case cField == "ORDERNUMBER"
				cRet := AllTrim(SC7->C7_ACCNUM)
		EndCase
		If cField == "CODIGO" .Or. cField == "CONTEUDO"  //Codigo e descricao da condi็ใo de pagamento
			cRet := ""
			If SCPCAlias == "SC7"
				SE4->(dbSetOrder(1))
				If SE4->(DbSeek(xFilial("SE4")+AllTrim((SCPCAlias)->C7_COND)))
					cRet := AllTrim((SCPCAlias)->C7_COND)+"-"+AllTrim(SE4->E4_DESCRI)
				EndIf										
			EndIf
		EndIf
	ElseIf nType == ITEMOUT
		Do Case
			Case cField == 'QUANTITY' //Quantidade
				cRet := If(SCPCAlias == "SC7",AllTrim(Str((SCPCAlias)->C7_QUANT,10,2)),AllTrim(Str((SCPCAlias)->C1_QUANT,10,2)))
		EndCase
	ElseIf nType == ITEMOUTDETAIL
		Do Case
			Case cField == "MONEY" //Preco unitario
				cRet := If(SCPCAlias == "SC7",AllTrim(Str((SCPCAlias)->C7_PRECO,10,2)), AllTrim(Str((SCPCAlias)->C1_VUNIT,10,2))) //Preco
			Case cField == "DESCRIPTION" //Descricao curta do item
				cRet := If(SCPCAlias == "SC7",AllTrim((SCPCAlias)->C7_PRODUTO),AllTrim((SCPCAlias)->C1_DESCRI))
				If Empty(cRet)
					cRet := AllTrim(SB1->B1_DESC)
				EndIf
			Case cField == "UNITOFMEASURE" //Unidade de medida
				cRet := If(SCPCAlias == "SC7",AllTrim((SCPCAlias)->C7_UM),AllTrim((SCPCAlias)->C1_UM))
			Case cField == "MANUFACTURERPARTID" //Codigo do item do fabricante
				cRet := ""
			Case cField == "MANUFACTURERNAME" //Nome do fabricante
				cRet :=	AllTrim(SB1->B1_FABRIC)
			Case cField == "BUYERCODE"	//Codigo do item
				cRet := If(SCPCAlias == "SC7",AllTrim((SCPCAlias)->C7_PRODUTO), AllTrim((SCPCAlias)->C1_PRODUTO))
			Case cField == "ERPLINEKEY" //Codigo da linha do item no ERP cliente
				cRet := If(SCPCAlias == "SC7",AllTrim((SCPCAlias)->C7_ITEM), AllTrim((SCPCAlias)->C1_ITEM))
			Case cField == "DELIVERYDATE" //Data da Entrega/Remessa
				cRet := If(SCPCAlias == "SC7",DtoC((SCPCAlias)->C7_DATPRF), DtoC((SCPCAlias)->C1_DATPRF))
			Case cField == "COMMENTS" //Comentarios para o fornecedor
				cRet := If(SCPCAlias == "SC7",AllTrim((SCPCAlias)->C7_OBS),AllTrim((SCPCAlias)->C1_OBS))
			Case cField == "LONGDESCRIPTION" //Descricao longa do item
				cRet := Posicione("SB5",1,xFilial("SB5")+SB1->B1_COD,"B5_CEME")
				If Empty(cRet)
					cRet := AllTrim(SB1->B1_DESC)
				EndIf
			Case cField == "SUPPLIERLOGIN" //Codigo do comprador
				cRet := AllTrim(SY1->Y1_ACCID)
			Case cField == "USUREQ" //Usuario requisitante
				cRet := If(SCPCAlias == "SC7",AllTrim(SC7->C7_USER), AllTrim(SC1->C1_SOLICIT))
			Case cField ==  "PRECO" //Preco Sugerido
				cRet := If(SCPCAlias == "SC7",Str(SC7->C7_PRECO,10,2),Str(SC1->C1_VUNIT,10,2))
			Case cField ==  "CATCOMP" //Preco Sugerido
				cRet := If(Empty(SB1->B1_GRUPO),"N/A", Posicione("SBM",1,xFilial("SBM")+SB1->B1_GRUPO,"BM_DESC"))
			Case cField ==  "SUPPLIERNAME" //Nome do fornecedor
				cRet := AllTrim(SA2->A2_NOME)
			Case cField ==  "OFFCATALOGSUPPLIER" //CNPJ do fornecedor
				cRet := SA2->A2_CGC
			Case cField == "LINENUMBER"
				cRet := AllTrim(SC7->C7_ACCITEM)
			Case cField == "STATUS"
				cRet := If(SC7->(Deleted()),"canceled", "active")
		EndCase
	Endif
ElseIf cMsg == "533"
	If nType == HEADER
		Do Case
			Case cField == "SEQUENCENUMBER"//Numero do pedido no ERP
				cRet :=	AllTrim(cEmpAnt+cFilAnt+SC7->C7_NUM)
			Case cField == "ISVID"//Identificador do cliente na integra็ใo (ISVID)
				cRet := SuperGetMV("MV_ACCISV",.F.,"")
			Case cField == "TIMESTAMP"	//TimeStamp da Mensagem
				cRet := Substr(Dtos(MsDate()),1,4)+"/"+Substr(Dtos(MsDate()),5,2)+"/"+Substr(Dtos(MsDate()),7,2)+" "+Time()+"00"
			Case cField == "IDENTITY" //Login do aprovador
				cRet := "TOT"+SuperGetMV("MV_ACCISV",.F.,"")
		EndCase
	ElseIf nType == REQUISITIONHEADER	
		Do Case
			Case cField == "MARKETPLACE" //Numero do pedido ACC
				cRet := AllTrim(SC7->C7_ACCNUM)
			Case cField == "COMMENTS"
				cRet := "O pedido/item foi excluํdo no sistema ERP."
		EndCase
	ElseIf nType == ITEMOUT
		Do Case
			Case cField == "ERPLINEKEY" //Codigo do item no protheus
				cRet := AllTrim(SC7->C7_ITEM)
			Case cField == "LINEKEY" //Item do pedido no ACC
				cRet := AllTrim(SC7->C7_ACCITEM)
		EndCase
	Endif
ElseIf cMsg == "582"
	If nType == HEADER
		Do Case
			Case cField == "ISVID" //Identificador do cliente na Integra็ใo (ISVID)
				cRet := SuperGetMV("MV_ACCISV",.F.,"")
			Case cField == "SEQUENCENUMBER" //Sequencial da mensagem 
				cRet := cEmpAnt+cFilAnt+SC7->C7_NUM
			Case cField == "TIMESTAMP" //Timestamp da mensagem
				cRet := Substr(Dtos(MsDate()),1,4)+"/"+Substr(Dtos(MsDate()),5,2)+"/"+Substr(Dtos(MsDate()),7,2)+" "+Time()+"00" //(AAAA/MM/DD HH:MM:SSSS)
			Case cField == "CNPJ" //CNPJ
				cRet := DelAlpha(SM0->M0_CGC)
			Case cField == "FROM/IDENTITY" //Login do Comprador 
				If SY1->(DbSeek(xFilial("SY1")+SC7->C7_USER))
					cRet :=	AllTrim(SY1->Y1_ACCID)
				EndIf
		EndCase
	ElseIf nType == REQUISITIONHEADER
		Do Case
			Case cField == "ERPREQUISITIONNUMBER" //Numero do Pedido no ERP Cliente
				cRet :=	AllTrim(SC7->C7_NUM)
			Case cField == "REQUISITIONNUMBER" //Numero do Pedido no Portal
				cRet := AllTrim(SC7->C7_ACCNUM)
			Case cField == "SERIALNUMBER" //Numero Serial
				cRet := AllTrim(DToS(MsDate()))
			Case cField == "CONTROLNUMBER" //Numero de Controle
				cRet := AllTrim(StrTran(Time(),":",""))
		EndCase
	ElseIf nType == ITEMOUT
		Do Case
			Case cField == "ERPPARTNUMBER" //Codigo do produto
				cRet := AllTrim(SC7->C7_PRODUTO)
			Case cField == "QUANTITY" //Quantidade
				cRet := AllTrim(Str(SD1->D1_QUANT,TamSX3("D1_QUANT")[1],TamSX3("D1_QUANT")[2]))
			Case cField == "ACTION" //Acao (total, partial ou cancellation)
				If SD1->(Deleted())
					cRet := "cancellation"
				ElseIf SC7->C7_QUJE >= SC7->C7_QUANT
					cRet := "total"
				Else
					cRet := "partial"
				EndIf
			Case cField == "ERPREQUISITIONLINEITEMNUMBER" //Codigo da linha do item no ERP cliente
				cRet := AllTrim(SC7->C7_ITEM)
			Case cField == "REQUISITIONLINEITEMNUMBER" //Codigo da linha do pedido no portal
				cRet := AllTrim(SC7->C7_ACCITEM)
			Case cField == "RECEIVEDDATE" //Data de Recebimento DD/MM/AAAA
				cRet :=	Right(DtoS(dDataBase),2)+"/"+SubStr(DtoS(dDataBase),5,2)+"/"+Left(DtoS(dDataBase),4)
			Case cField == "RESPONSIBLE" //Responsavel pelo recebimento
				If SY1->(DbSeek(xFilial("SY1")+SC7->C7_USER))
					cRet :=	AllTrim(SY1->Y1_ACCID)				
				EndIf
			Case cField == "COMMENTS" //Comentarios
				cRet := ""
		EndCase
	Endif
ElseIf cMsg == "ACK"
	If nType == HEADER
		Do Case
			Case cField == "LOCATION" //Identificador do cliente na integracao (ISVID)
				cRet := SuperGetMV("MV_ACCISV",.F.,"")
			Case cField == "TIMESTAMP" // Time stamp da mensagem
				cRet := Substr(Dtos(MsDate()),1,4)+"/"+Substr(Dtos(MsDate()),5,2)+"/"+Substr(Dtos(MsDate()),7,2)+" "+Time()+"00" //(AAAA/MM/DD HH:MM:SSSS)
			Case cField == "NOTE" //Sequencial unico que identifica o ack
				cRet := StrZero(SCZ->(Recno()),7)
		EndCase
	EndIf
EndIf

If ExistBlock("ACCCAMPO")
	cRetPE := ExecBlock("ACCCAMPO",.F.,.F.,{cMsg,nType,cField,cRet})
	If ValType(cRetPE) == "C"
		cRet := cRetPE
	EndIf
EndIf

//Transforma caracteres reservados da sintaxe XML
cRet := StrTran(cRet,"&","&amp;")
cRet := StrTran(cRet,"<","&lt;")
cRet := StrTran(cRet,">","%&gt;")
cRet := StrTran(cRet,"'","&apos;")
cRet := StrTran(cRet,'"','&quot;')

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณWebbSend  บAutor  ณBruno Sobieski      บ Data ณ  01/12/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Transmite a mensagem (arquivo XML) para o servidor ACC.    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ cMsg: identificacao da mensagem.							  บฑฑ
ฑฑบ			 ณ cFile: Caminho do arquivo XML.							  บฑฑ
ฑฑบ			 ณ lWs: Indica se o servidor ACC trabalha com interface 	  บฑฑ
ฑฑบ			 ณ 		WebService.							  				  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ cRet: retorno do envio (log).							  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Integracao compras x ACC.                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ 
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function WebbSend(cMsg,cFile,lWs)
Local oWS		 := Nil
Local nHdl 		 :=	0
Local nTamArq 	 :=	0
Local cXMLSend	 := ""
Local cXMLHead	 := ""
Local cRet	    :=	""
Local aHeadOut  := {}
Local XMLHeadRet:= ""                
Local cServer	 := SuperGetMV("MV_ACCSERV",.F.,"")

DEFAULT lWs := .T.

If lWs
	oWS := WSProcessarMensagemTotvs():New()
	oWS:cMsgCode := cMsg
	
	nHdl :=	FOpen(cFile)
	nTamArq	:=	FSeek(nHdl,0,2)
	cXMLSend := Space(nTamArq)
	FSeek(nHdl,0,0)
	FRead(nHdl,@cXMLSend,nTamArq)
	FClose(nHdl)
	
	oWS:cMessage :=	cXMLSend
	
	If !oWs:ProcessarMensagem()
		cRet := GetWscError(3)
	Endif     
	Conout(cRet)
Else
	nHdl := FOpen(cFile)
	nTamArq := FSeek(nHdl,0,2)
	cXMLSend := Space(nTamArq)
	FSeek(nHdl,0,0)
	FRead(nHdl,@cXMLSend,nTamArq)
	FClose(nHdl)

	cXMLSend := cXMLHead + cXMLSend
	                
	// Acrescenta Informa็๕es adicionais no Header da requisi็ใo
	aAdd(aHeadOut,'Content-Type: text/xml; charset=ISO-8859-1' )

	// Acrescenta o UserAgent na requisi็ใo...
	aAdd(aHeadOut,'User-Agent: Mozilla/4.0 (compatible; Protheus '+GetBuild()+')')
	
	cRet := Httppost(cServer,"",cXMLSend,,aHeadOut,@XMLHeadRet)
EndIf

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณWebbGerArqบAutor  ณAndre Anjos         บ Data ณ  05/05/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Cria o arquivo XML que sera enviado ao portal ACC.         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ cMsg: Codigo da mensagem.        						  บฑฑ
ฑฑบ			 ณ cContent: C๓digo XML.        						  	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   | cRet: Arquivo gerado.        						  	  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Integracao Protheus X ACC.                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function WebbGerArq(cMsg,cContent,aXMLItens)
Local nHdl  := 0
Local cFile := "XMLACC\" +cMsg +"\" +Dtos(MsDate()) +StrTran(Substr(Time(),1,8),":","") +".XML"

//-- Garante existe do diretorio de mensagem
If !ExistDir("\xmlacc")
	MakeDir("\xmlacc")
Endif 
MakeDir("xmlacc\" +cMsg +"\")

nHdl := FCreate(cFile)
If nHdl == -1
	Final(STR0010) //"Falha na gera็ใo de arquivos de mensagens ACC. Entre em contato com o suporte."
Else
	FWrite(nHdl,cContent)
	If !Empty(aXMLItens)
		aEval(aXMLItens, {|x| FWrite(nHdl,x)})
	EndIf
	FClose(nHdl)
EndIf

Return If(nHdl#-1,cFile,"")

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณWebbGerLogบAutor  ณAndre Anjos         บ Data ณ  06/05/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Cria o registro de log sobre a mensagem gerada             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Integracao Protheus X ACC.                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function WebbGerLog(cMsg,cFile,cLog,lReproc,cDoc506,lNewFor)
Local aArea   := GetArea()
Local cStatus := '2'
Default cDoc506 := ""
Default lNewFor := .F.
Default lReproc := .F.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Tratamento diferenciado |
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
If cMsg $ "506*533*582"
	If !Empty(cLog) .And. !('<HTML>' $ cLog)
		If cMsg == "506"
			cLog := STR0016 //"Comunica็ใo estabelecida com sucesso. Aguardando retorno do ACC confirmando o processamento da mensagem."
			cStatus := '1'
		Else
			cLog := ""
		EndIf
	ElseIf Empty(cLog)
		cLog := STR0019+CRLF+CRLF //"Nใo houve resposta do servidor informado no parโmetro MV_ACCSERV."
		cLog += STR0023+CRLF //"Verifique:"
		cLog += STR0024+CRLF //"1) Se o servidor Protheus estแ conectado a Internet."
		cLog += STR0025+CRLF //"2) Se hแ restri็๕es a conexใo por firewall ou proxy."
		cLog += STR0026+CRLF+CRLF //"3) Se a URL informada no parโmetro MV_ACCSERV ้ vแlida."
		cLog += STR0027
	EndIf
EndIf

dbSelectArea("SCZ")
If !Empty(cLog)
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Em caso de erro armazena no monitor de msg	|
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
	RecLock("SCZ",!lReproc)
	If !lReproc
		Replace CZ_ARQUIVO With cFile
		Replace CZ_MSG	   With cMsg
		Replace CZ_DATA	   With MsDate()
		Replace CZ_HORA    With Time()
		Replace CZ_STATUS  With cStatus
		If !Empty(cDoc506)
			Replace CZ_DOC506 With cDoc506
		EndIf
	ElseIf !lNewFor
		Aviso(STR0028,STR0029,{"Ok"}) //"ACC"#"Falha no reprocessamento. Maiores detalhes no log deste registro."
	EndIf
	MsUnLock()
	MSMM(CZ_CODLOG,,,cLog,1,,,'SCZ','CZ_CODLOG')	
ElseIf lReproc
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Em caso de sucesso em reprocessamento, |
	//| apaga registro da SCZ.				   |
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
	MSMM(CZ_CODLOG,,,,2,,,'SCZ','CZ_CODLOG')
	RecLock("SCZ",.F.)
	dbDelete()
	MsUnLock()
	Aviso(STR0028,STR0030,{"Ok"}) //"ACC"#"Reprocessada com sucesso."
EndIf

RestArea(aArea)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณProgram   ณGetNumSC8 ณ Autor ณEduardo Riera          ณ Data ณ 19.05.99 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณInicializa o Numero das Cotacoes de Compra                  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณlConfirma : Confirma a utilizacao do Numero                 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณRetorno   ณNumero da Cotacao de Compra                                 ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function GetNumSC8()
Local aArea	   := GetArea()
Local aAreaSC8 := SC8->(GetArea())
Local cNumCot  := GetSx8Num("SC8","C8_NUM")
Local nSaveSX8 := GetSX8Len()

dbSelectArea("SC8")
dbSetOrder(1)
While SC8->(MsSeek(xFilial("SC8")+cNumCot))
	While ( GetSX8Len() > nSaveSX8 )
		ConfirmSX8()
	EndDo
	cNumCot := GetSx8Num("SC8","C8_NUM")
EndDo

RestArea(aAreaSC8)
RestArea(aArea)
Return(cNumCot)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณDelAlpha  บAutor  ณBruno Sobieski      บ Data ณ  01/12/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Remove caracteres nao alfanumericos de uma string          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ cCod: string a ser processada.					          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ cRet: string sem os caracteres.							  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Integracao compras x ACC.                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function DelAlpha(cCod)
Local cRet := ""
Local nX   := 1

For nX := 1 To Len(cCod)
	If isAlpha(Substr(cCod,nX,1)) .Or. isDigit(Substr(cCod,nX,1))
		cRet += Substr(cCod,nX,1)
	Endif
Next nX

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณWebbConfigบAutor  ณAndre Anjos         บ Data ณ  08/05/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Verifica se os parametros relacionados a integracao estao  บฑฑ
ฑฑบ          ณ configurados e se os campos estao no dicionario.           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ lHelp: Indica se exibe helps de alerta.					  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณ lRet: Indica se a configuracao esta correta ou nao.		  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Integracao Protheus X ACC.                                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function WebbConfig(lHelp)
Local lRet    := .T.
Local cHelp   := ""
Local aMsgs   := {"506","511","530","533","582","710","720","CSV"}
Local nX	  	  := 0

Default lHelp := .F.

//-- Garante existencia dos diretorio de mensagens para evitar erro
For nX := 1 To Len(aMsgs)
	MakeDir("xmlacc\" +aMsgs[nX] +"\")
Next nX

Do Case
	Case !AliasInDic("SCZ")
		cHelp := STR0009 //"O compatibilizador UPDCOM11 nใo foi executado."
		lRet := .F.
	Case Empty(SuperGetMV("MV_ACCSERV",.F.,""))
		cHelp := STR0018 //"Parโmetro MV_ACCSERV nใo foi configurado."
		lRet := .F.
	Case Empty(SuperGetMV("MV_ACCISV",.F.,""))
		cHelp := STR0031 //"Parโmetro MV_ACCISV nใo foi configurado."
		lRet := .F.
EndCase

If !lRet .And. lHelp
	Aviso(STR0028,cHelp,{"Ok"})
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMt150ItensบAutor  ณAndre Anjos		 บ Data ณ  19/03/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Funcao para montagem do array a ser passado para a rotina  บฑฑ
ฑฑบ          ณ automatica do MATA150 na funcao Webb720.                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ aHeader: Campos ativos para cabecalho da rotina.			  บฑฑ
ฑฑบ			 ณ aItens: Array que sera alimentado com os itens da cotacao. บฑฑ
ฑฑบ			 ณ cChave: Chave para busca da cotacao (Filial+Num+Forn+Loja).บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Webb720                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Mt150Itens(aHeader,aItens,cChave,aCabec,cPropost)
Local aArea    := GetArea()
Local aAreaSC8 := SC8->(GetArea())
Local nX	      := 0
			
aItens := {}
aCabec := {}

dbSelectArea("SC8")
dbSetOrder(1)
dbSeek(cChave)
While !EOF() .And. C8_FILIAL+C8_NUM+C8_FORNECE+C8_LOJA == cChave
	If Empty(C8_NUMPED) .And. C8_NUMPRO == cPropost
		aAdd(aItens,{})
		
		For nX := 1 To Len(aHeader)
			aAdd(aItens[Len(aItens)],{aHeader[nX],&(aHeader[nX]),Nil})
		Next nX
	EndIf
	dbSkip()
End
dbSkip(-1)

//-- Monta cabecalho
aAdd(aCabec,{"C8_NUM"    ,C8_NUM	 ,Nil})
aAdd(aCabec,{"C8_FORNECE",C8_FORNECE,Nil})
aAdd(aCabec,{"C8_LOJA"	 ,C8_LOJA	,Nil})
aAdd(aCabec,{"C8_COND"	 ,C8_COND   ,Nil})
aAdd(aCabec,{"C8_CONTATO",C8_CONTATO,Nil})
aAdd(aCabec,{"C8_MOEDA"  ,C8_MOEDA  ,Nil})
aAdd(aCabec,{"C8_EMISSAO",C8_EMISSAO,Nil})

RestArea(aAreaSC8)
RestArea(aArea)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSomaProp  บAutor  ณRodrigo Toledo		 บ Data ณ  01/10/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Funcao para adicionar uma nova proposta na cotacao atual   บฑฑ
ฑฑบ          ณ da funcao Webb710.                                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ cChave: Chave p busca da cotacao(Filial+Num+Forn+Loja+Item)บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Webb710                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function SomaProp(cChave)
Local aArea    := GetArea()
Local aAreaSC8 := SC8->(GetArea())
Local cNumProp := ""

dbSelectArea("SC8")
dbSetOrder(1)  
While !SC8->(EOF()) .And. SC8->(C8_FILIAL+C8_NUM+C8_FORNECE+C8_LOJA+C8_ITEM) == xFilial("SC8")+cChave
	cNumProp := Soma1(SC8->C8_NUMPRO,Len(SC8->C8_NUMPRO))
	SC8->(dbSkip())
End
RestArea(aAreaSC8)
RestArea(aArea)
Return(cNumProp)
