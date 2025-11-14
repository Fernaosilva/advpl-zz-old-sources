#INCLUDE "PROTHEUS.CH" 
#INCLUDE "FWADAPTEREAI.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} MATI225
Consulta de StockLevel

@param		cXml Xml passado para a rotina
@param		nTypeTrans Determina se e uma mensagem a ser enviada/recebida (TRANS_SEND ou TRANS_RECEIVE)
@param		cTypeMessage Tipo de mensagem ( EAI_MESSAGE_WHOIS, EAI_MESSAGE_RESPONSE, EAI_MESSAGE_BUSINESS )

@return	 lRet  indica se a mensagem foi processada com sucesso
@return	 cXMLRet  Xml de retorno da funcao 
				
@author	Flavio Lopes Rasta
@since		23/12/2013
@version	P12.00
/*/
//-------------------------------------------------------------------
Function MATI225( cXML	, nTypeTrans, cTypeMessage )
Local cError		:= ""
Local cWarning	:= ""
Local cXMLRet 	:= ""
Local cVersao   := ""
Local lRet      := .T.
Local aRet      := {}
Local aArea     := GetArea()
Local lIntegPPI := FindFunction("PCPIntgPPI") .And. PCPIntgPPI()

//Verifica o tipo de transacao (Envio/Recebimento)
Do Case
	// Trata o envio de mensagem
	Case ( nTypeTrans == TRANS_SEND )
		if lIntegPPI
			aRet    := MATI225SND()
			lRet    := aRet[1]
			cXmlRet := aRet[2] 
		Endif
	
	// Trata recebimento de mensagens
	Case ( nTypeTrans == TRANS_RECEIVE )
		Do Case
			// Recebimento da WhoIs
			Case ( cTypeMessage == EAI_MESSAGE_WHOIS )
				cXmlRet := '1.000'
		
			// Recebimento da Response Message
			Case ( cTypeMessage == EAI_MESSAGE_RESPONSE )
				cXmlRet := 'Mensagem processada'
		
			// Receipt Message (Aviso de receb. em transmissoes assincronas)
			Case ( cTypeMessage == EAI_MESSAGE_RECEIPT )
				cXmlRet := 'Mensagem recebida'
		
			// Recebimento da Business Message
			Case ( cTypeMessage == EAI_MESSAGE_BUSINESS )
				oXml := xmlParser(cXml, "_", @cError, @cWarning)
				If oXml != Nil .And. Empty(cError) .And. Empty(cWarning)
					// Versão da mensagem
					If Type("oXml:_TOTVSMessage:_MessageInformation:_version:Text") != "U" .And. !Empty(oXml:_TOTVSMessage:_MessageInformation:_version:Text)
						cVersao := StrTokArr(oXml:_TOTVSMessage:_MessageInformation:_version:Text, ".")[1]
					Else
						If Type("oXml:_TOTVSMessage:_MessageInformation:_StandardVersion:Text") != "U" .And. !Empty(oXml:_TOTVSMessage:_MessageInformation:_StandardVersion:Text)
							cVersao := StrTokArr(oXml:_TOTVSMessage:_MessageInformation:_StandardVersion:Text, ".")[1]
						Else
							lRet    := .F.
							cXmlRet := "Versão da mensagem não informada!" //"Versão da mensagem não informada!"
							Return {lRet, cXmlRet}
						Endif
					EndIf
				Else
					lRet    := .F.
					cXmlRet := "Erro no parser!" //"Erro no parser!"
					Return {lRet, cXmlRet}
				EndIf

				If cVersao == "1"
					aRet := v1000(cXml, nTypeTrans, cTypeMessage)
					lRet := aRet[1]
					cXmlRet := aRet[2]
				ElseIf cVersao == "2"
					aRet := v2000(cXml, nTypeTrans, cTypeMessage, oXml)
					lRet := aRet[1]
					cXmlRet := aRet[2]
				Else
					lRet    := .F.
					cXmlRet := "A versão da mensagem informada não foi implementada!" //"A versão da mensagem informada não foi implementada!"
					Return {lRet, cXmlRet}
				Endif
		End Case
End Case
RestArea(aArea)
Return { lRet, cXmlRet } 

//-------------------------------------------------------------------
/*/{Protheus.doc} v1000
Consulta de StockLevel da versão 1.

@param		cXml Xml passado para a rotina
@param		nTypeTrans Determina se e uma mensagem a ser enviada/recebida (TRANS_SEND ou TRANS_RECEIVE)
@param		cTypeMessage Tipo de mensagem ( EAI_MESSAGE_WHOIS, EAI_MESSAGE_RESPONSE, EAI_MESSAGE_BUSINESS )

@return	 lRet  indica se a mensagem foi processada com sucesso
@return	 cXMLRet  Xml de retorno da funcao 
				
@author	Flavio Lopes Rasta
@since		23/12/2013
@version	P12.00
/*/
//-------------------------------------------------------------------
Static Function v1000(cXml, nTypeTrans, cTypeMessage)
Local oXmlM225	:= NIL
Local oBMessage	:= NIL
Local oBContent	:= NIL
Local aProd		:= {}
Local cError		:= ""
Local cWarning	:= ""
Local cProduto	:= ""
Local cArmazem	:= ""
Local cMarca		:= ""
Local cXMLRet 	:= ""
Local nX			:= 0
Local lRet 		:= .T.
Local lLocaliza	:= .F.
Local lRastro		:= .F.

oXmlM225 := XmlParser(cXml, "_", @cError, @cWarning)
oBMessage  := oXmlM225:_TOTVSMessage:_BusinessMessage
oBContent  := oBMessage:_BusinessContent
If ( oXmlM225 <> Nil ) .And. ( Empty(cError) ) .And. ( Empty(cWarning) )
	cMarca := oXmlM225:_TOTVSMESSAGE:_MESSAGEINFORMATION:_PRODUCT:_NAME:TEXT
	aProd := IIF(ValType(oXmlM225:_TOTVSMESSAGE:_BUSINESSMESSAGE:_BUSINESSCONTENT:_REQUESTITEM) == "O",;
		{oXmlM225:_TOTVSMESSAGE:_BUSINESSMESSAGE:_BUSINESSCONTENT:_REQUESTITEM},;
		oXmlM225:_TOTVSMESSAGE:_BUSINESSMESSAGE:_BUSINESSCONTENT:_REQUESTITEM)
	For nX:=1 To Len(aProd)
		cFilQry:= ""
		cFilSB8:= ""
		cFilSBF:= ""
		If aProd[nX]:_ItemInternalId == NiL .And. aProd[nX]:_WarehouseInternalId == Nil
			lRet := .F.
			cXMLRet := 'Valor inválido para produto e/ou armazém'
		Endif
		If lRet
			//-Produto
			cProduto:= aProd[nX]:_ItemInternalId:Text
			cProduto:= CFGA070INT( cMarca, 'SB1', 'B1_COD', cProduto )
			cProduto:= MTIGetCod(cProduto)
			If SB1->(DbSeek(xFilial('SB1')+cProduto))
				cFilQry += " SB2.B2_COD = '"+cProduto+"' "
				cFilSB8 += " SB8.B8_PRODUTO = '"+cProduto+"' "
				cFilSBF += " SBF.BF_PRODUTO = '"+cProduto+"' "
			EndIf
			//-Armazem
			cArmazem:= aProd[nX]:_WarehouseInternalId:Text
			cArmazem:= CFGA070INT( cMarca, 'NNR', 'NNR_CODIGO', cArmazem )
			cArmazem:= MTIGetCod(cArmazem)
			If NNR->(DbSeek(xFilial('NNR')+cArmazem))
				If !Empty(cProduto)
					cFilQry += ' AND '
					cFilSB8 += ' AND '
					cFilSBF += ' AND '
				Endif
				cFilQry += " SB2.B2_LOCAL = '"+cArmazem+"' "
				cFilSB8 += " SB8.B8_LOCAL = '"+cArmazem+"' "
				cFilSBF += " SBF.BF_LOCAL = '"+cArmazem+"' "
			EndIf

			If Empty(cProduto) .And. Empty(cArmazem)
				lRet:= .F.
				cXMLRet := "Não encontrado o Produto: " + cProduto + " e o Armazém: " + cArmazem
			Endif
		Endif
		cFilQry := '%'+cFilQry+'%'
		cFilSB8 := '%'+cFilSB8+'%'
		cFilSBF := '%'+cFilSBF+'%'
		If lRet
			BeginSQL Alias "TMPSB2"
				SELECT *
				FROM 	%Table:SB2% SB2
				WHERE 	SB2.%NotDel% AND
				%Exp:cFilQry%
				ORDER BY SB2.B2_COD, SB2.B2_LOCAL
			EndSQL
			While TMPSB2->(!Eof())
				SB2->(dbSeek(xFilial("SB2")+TMPSB2->B2_COD))
				lLocaliza  := Localiza(TMPSB2->B2_COD)
				lRastro    := Rastro(TMPSB2->B2_COD)
				cXMLRet  += '<RequestItem>'
				cXMLRet  += 		'<CompanyId>'+ cEmpAnt +'</CompanyId>'
				cXMLRet  += 		'<BranchId>' + RTrim(xFilial("SB2")) +'</BranchId>'
				cXMLRet  += 		'<CompanyInternalId>' + cEmpAnt + "|" + RTrim(xFilial("SB2")) + '</CompanyInternalId>'
				cXMLRet  += 		'<ItemInternalId>' + cEmpAnt + "|" + RTrim(xFilial("SB1")) + "|" + RTrim(TMPSB2->B2_COD) +	'</ItemInternalId>'
				cXMLRet  += 		'<WarehouseInternalId>' + cEmpAnt + "|" + RTrim(xFilial("NNR")) + "|" + RTrim(TMPSB2->B2_LOCAL) +'</WarehouseInternalId>'
				cXMLRet  += 		'<UnitItemCost>' + AllTrim(cValToChar(TMPSB2->B2_CM1)) + '</UnitItemCost>'
				cXMLRet  += 		'<AverageUnitItemCost>' + AllTrim(cValToChar(TMPSB2->B2_VATU1)) + '</AverageUnitItemCost>'
				cXMLRet  += 		'<CurrentStockAmount>' + AllTrim(cValToChar(TMPSB2->B2_QATU)) + '</CurrentStockAmount>'
				cXMLRet  += 		'<AvailableStockAmount>' + AllTrim(cValToChar(SaldoSB2())) + '</AvailableStockAmount>'
				cXMLRet  += 		'<BookedStockAmount>' + AllTrim(cValToChar(TMPSB2->B2_RESERVA)) + '</BookedStockAmount>'
				cXMLRet  += 		'<ValueOfCurrentStockAmount>' + AllTrim(cValToChar(TMPSB2->B2_VATU1)) + '</ValueOfCurrentStockAmount>'
				If lRastro  //Realiza query de busca de Lotes
					cXMLRet  +=		'<ListOfLotStock>'
					BeginSQL Alias "TMPSB8"
						SELECT *
						FROM 	%Table:SB8% SB8
						WHERE 	SB8.%NotDel% AND
						%Exp:cFilSB8%
						ORDER BY SB8.B8_LOTECTL
					EndSQL
					While TMPSB8->(!Eof())
						cXMLRet  +=			'<LotStock>'
						cXMLRet  +=				'<LotNumber>' + TMPSB8->B8_LOTECTL + '</LotNumber>'
						cXMLRet  +=				'<LotExpirationDate>' + Transform(TMPSB8->B8_DTVALID,"@R 9999-99-99") + '</LotExpirationDate>'
						cXMLRet  +=				'<CurrentStockAmount>' + AllTrim(cValToChar(TMPSB8->B8_SALDO)) + '</CurrentStockAmount>'
						cXMLRet  +=				'<BookedStockAmount>' + AllTrim(cValToChar(TMPSB8->B8_EMPENHO)) + '</BookedStockAmount>'
						cXMLRet  +=				'<AvailableStockAmount>' + AllTrim(cValToChar(TMPSB8->B8_SALDO - TMPSB8->B8_EMPENHO)) + '</AvailableStockAmount>'
						cXMLRet  +=			'</LotStock>'
						TMPSB8->(dbSkip())
					EndDo
					cXMLRet  +=		'</ListOfLotStock>'
				EndIf
				If lLocaliza //Realiza query de busca de Endereços
					cXMLRet  +=		'<ListOfAddressStock>'
					BeginSQL Alias "TMPSBF"
						SELECT *
						FROM 	%Table:SBF% SBF
						WHERE 	SBF.%NotDel% AND
						%Exp:cFilSBF%
						ORDER BY SBF.BF_LOCALIZ
					EndSQL
					While TMPSBF->(!Eof())
						cXMLRet  +=			'<AddressStock>'
						cXMLRet  +=				'<Address>' + TMPSBF->BF_LOCALIZ + '</Address>'
						cXMLRet  +=				'<CurrentStockAmount>' + AllTrim(cValToChar(TMPSBF->BF_QUANT)) + '</CurrentStockAmount>'
						cXMLRet  +=				'<BookedStockAmount>' + AllTrim(cValToChar(TMPSBF->BF_EMPENHO)) + '</BookedStockAmount>'
						cXMLRet  +=				'<AvailableStockAmount>' + AllTrim(cValToChar(TMPSBF->BF_QUANT-TMPSBF->BF_EMPENHO)) + '</AvailableStockAmount>'
						cXMLRet  +=			'</AddressStock>'
						TMPSBF->(dbSkip())
					EndDo
					cXMLRet  +=		'</ListOfAddressStock>'
				EndIf
				If lLocaliza //Realiza query de Endereços e Numero de Serie
					TMPSBF->(dbCloseArea())
					cXMLRet  +=		'<ListOfSeriesStock>'
					BeginSQL Alias "TMPSBF"
						SELECT *
						FROM 	%Table:SBF% SBF
						WHERE 	SBF.%NotDel% AND
						SBF.BF_NUMSERI != ' ' AND
						%Exp:cFilSBF%
						ORDER BY SBF.BF_LOCALIZ,SBF.BF_NUMSERI
					EndSQL
					While TMPSBF->(!Eof())
						cXMLRet  +=			'<SeriesStock>'
						cXMLRet  +=				'<SerialNumber>' + TMPSBF->BF_NUMSERI + '</SerialNumber>'
						cXMLRet  +=				'<CurrentStockAmount>' + AllTrim(cValToChar(TMPSBF->BF_QUANT)) + '</CurrentStockAmount>'
						cXMLRet  +=				'<BookedStockAmount>' + AllTrim(cValToChar(TMPSBF->BF_EMPENHO)) + '</BookedStockAmount>'
						cXMLRet  +=				'<AvailableStockAmount>' + AllTrim(cValToChar(TMPSBF->BF_QUANT-TMPSBF->BF_EMPENHO)) + '</AvailableStockAmount>'
						cXMLRet  +=			'</SeriesStock>'
						TMPSBF->(dbSkip())
					EndDo
					cXMLRet  +=		'</ListOfSeriesStock>'
				EndIf
				cXMLRet  += '</RequestItem>'
				TMPSB2->(dbSkip())
			EndDo
			TMPSB2->(dbCloseArea())
		Else
			Loop
		Endif
	Next nX
Endif
//TMPSB2->(dbCloseArea())
If lRastro
	TMPSB8->(dbCloseArea())
EndIf
If lLocaliza
	TMPSBF->(dbCloseArea())
EndIf

Return { lRet, cXmlRet }

//-------------------------------------------------------------------
/*/{Protheus.doc} v2000
Consulta de StockLevel da versão 2.

@param		cXml Xml passado para a rotina
@param		nTypeTrans Determina se e uma mensagem a ser enviada/recebida (TRANS_SEND ou TRANS_RECEIVE)
@param		cTypeMessage Tipo de mensagem ( EAI_MESSAGE_WHOIS, EAI_MESSAGE_RESPONSE, EAI_MESSAGE_BUSINESS )

@return	 lRet  indica se a mensagem foi processada com sucesso
@return	 cXMLRet  Xml de retorno da funcao 
				
@author	Lucas Konrad França
@since		02/05/2016
@version	P11.80
/*/
//-------------------------------------------------------------------
Static Function v2000(cXml, nTypeTrans, cTypeMessage)
Local cAliasSld := ""
Local cQuery    := ""
Local cFilQry   := ""
Local cFilSB8   := ""
Local cFilSBF   := ""
Local cError    := ""
Local cWarning  := ""
Local cMarca    := ""
Local cXMLRet   := ""
Local cProduto  := ""
Local cLocal    := ""
Local cLote     := ""
Local cSubLote  := ""
Local cNumSeri  := ""
Local cAddress  := ""
Local dDatVld   := CtoD("  /  /    ")
Local dValid    := CtoD("  /  /    ")
Local nI        := 0
Local nX        := 0
Local lRet      := .T.
Local nPos      := 0
Local cAllProd  := ""

Local aProdutos  := {}
Local nPosProd   := 1
Local nPosLocal  := 2
Local nPosLote   := 3
Local nPosSbLote := 4
Local nPosSerie  := 5
Local nPosEnder  := 6
Local nPosDtVld  := 7

Local aInfXml    := {}
Local lEntrou    := .F.
Local lPesqB2    := .T. 

Private oXmlM225 := NIL
Private aXmlProd := {}

oXmlM225 := XmlParser(cXml, "_", @cError, @cWarning)
If ( oXmlM225 <> Nil ) .And. ( Empty(cError) ) .And. ( Empty(cWarning) )
	If Type("oXmlM225:_TotvsMessage:_MessageInformation:_Product:_Name:Text") <> "U" .And. ;
	   !Empty(oXmlM225:_TotvsMessage:_MessageInformation:_Product:_Name:Text)
		cMarca := oXmlM225:_TOTVSMESSAGE:_MESSAGEINFORMATION:_PRODUCT:_NAME:TEXT
	Else
		lRet := .F.
		cXMLRet := 'Product:Name é obrigatório.'
		Return {lRet, cXmlRet}
	EndIf
	If Upper(AllTrim(cMarca)) == "PPI"
		//Verifica se a integração com o PPI está ativa. Se não estiver, não permite prosseguir com a integração.
		If !PCPIntgPPI()
			lRet := .F.
			cXmlRet := "Integração com o TOTVS MES desativada. Processamento não permitido." //"Integração com o TOTVS MES desativada. Processamento não permitido."
			Return {lRet, cXMLRet}
		EndIf
	EndIf
	
	If Type("oXmlM225:_TotvsMessage:_BusinessMessage:_BusinessContent:_ListOfRequest:_Request") == "O"
		aXmlProd := {oXmlM225:_TotvsMessage:_BusinessMessage:_BusinessContent:_ListOfRequest:_Request}
	Else
		If Type("oXmlM225:_TotvsMessage:_BusinessMessage:_BusinessContent:_ListOfRequest:_Request") == "A"
			aXmlProd := oXmlM225:_TotvsMessage:_BusinessMessage:_BusinessContent:_ListOfRequest:_Request
		Else
			lRet := .F.
			cXmlRet := "Request inválido."
			Return {lRet, cXMLRet}
		EndIf
	EndIf 
	
	
	For nI := 1 To Len(aXmlProd)
		cProduto  := ""
		cLocal    := ""
		cLote     := ""
		cSubLote  := ""
		cNumSeri  := ""
		cAddress  := ""
		dDatVld   := CtoD("  /  /    ")
		
		If Type("aXmlProd["+cValToChar(nI)+"]:_ItemInternalId:Text") <> "U" .And. ;
		   !Empty(aXmlProd[nI]:_ItemInternalId:Text)
			cProduto := aXmlProd[nI]:_ItemInternalId:Text
		EndIf
		
		If Type("aXmlProd["+cValToChar(nI)+"]:_WarehouseInternalId:Text") <> "U" .And. ;
		   !Empty(aXmlProd[nI]:_WarehouseInternalId:Text)
			cLocal := aXmlProd[nI]:_WarehouseInternalId:Text
		EndIf
		
		If Type("aXmlProd["+cValToChar(nI)+"]:_LotNumber:Text") <> "U" .And. ;
		   !Empty(aXmlProd[nI]:_LotNumber:Text)
			cLote := aXmlProd[nI]:_LotNumber:Text
		EndIf
		
		If Type("aXmlProd["+cValToChar(nI)+"]:_SubLotCode:Text") <> "U" .And. ;
		   !Empty(aXmlProd[nI]:_SubLotCode:Text)
			cSubLote := aXmlProd[nI]:_SubLotCode:Text
		EndIf
		
		If Type("aXmlProd["+cValToChar(nI)+"]:_SerialNumber:Text") <> "U" .And. ;
		   !Empty(aXmlProd[nI]:_SerialNumber:Text)
			cNumSeri := aXmlProd[nI]:_SerialNumber:Text
		EndIf
		
		If Type("aXmlProd["+cValToChar(nI)+"]:_Address:Text") <> "U" .And. ;
		   !Empty(aXmlProd[nI]:_Address:Text)
			cAddress := aXmlProd[nI]:_Address:Text
		EndIf
		
		If Type("aXmlProd["+cValToChar(nI)+"]:_LotExpirationDate:Text") <> "U" .And. ;
		   !Empty(aXmlProd[nI]:_LotExpirationDate:Text)
			dDatVld := StoD(getDate(aXmlProd[nI]:_LotExpirationDate:Text))
		EndIf
		
		If Empty(cProduto) .And. Empty(cLocal)
			lRet := .F.
			cXmlRet := "Obrigatório informar o ItemInternalId e/ou WarehouseInternalId."
			Return {lRet, cXmlRet}
		EndIf
		
		If Empty(cProduto)
			If !Empty(cLote)
				lRet := .F.
				cXmlRet := "LotNumber permitido apenas quando o ItemInternalId for informado."
				Return {lRet, cXmlRet}
			EndIf
			If !Empty(cSubLote)
				lRet := .F.
				cXmlRet := "SubLotCode permitido apenas quando o ItemInternalId for informado."
				Return {lRet, cXmlRet}
			EndIf
			If !Empty(cNumSeri)
				lRet := .F.
				cXmlRet := "SerialNumber permitido apenas quando o ItemInternalId for informado."
				Return {lRet, cXmlRet}
			EndIf
			If !Empty(cAddress)
				lRet := .F.
				cXmlRet := "Address permitido apenas quando o ItemInternalId for informado."
				Return {lRet, cXmlRet}
			EndIf
			If !Empty(dDatVld)
				lRet := .F.
				cXmlRet := "LotExpirationDate permitido apenas quando o ItemInternalId for informado."
				Return {lRet, cXmlRet}
			EndIf
		EndIf
		//nPosProd   := 1
		//nPosLocal  := 2
		//nPosLote   := 3
		//nPosSbLote := 4
		//nPosSerie  := 5
		//nPosEnder  := 6
		//nPosDtVld  := 7
		aAdd(aProdutos,{cProduto,;
								cLocal,;
								cLote,;
								cSubLote,;
								cNumSeri,;
								cAddress,;
								dDatVld})
	Next nI
	
	If Len(aProdutos) < 1
		lRet := .F.
		cXmlRet := "RequestItem informado não possui nenhum filtro válido para realização da consulta de saldo."
		Return {lRet, cXmlRet}
	EndIf
	aInfXml := {}
	For nI := 1 To Len(aProdutos)
		cFilQry  := ""
		cFilSB8  := ""
		cFilSBF  := ""
		cAllProd := ""
		lEntrou  := .F.
		lPesqB2  := .T.
		//-Produto
		If Upper(AllTrim(cMarca)) != "PPI"
			aProdutos[nI,nPosProd] := CFGA070INT( cMarca, 'SB1', 'B1_COD', aProdutos[nI,nPosProd] )
			aProdutos[nI,nPosProd] := MTIGetCod(aProdutos[nI,nPosProd])
		EndIf
		If !Empty(aProdutos[nI,nPosProd])
			cFilQry += " SB2.B2_COD = '"+aProdutos[nI,nPosProd]+"' "
			cFilSB8 += " SB8.B8_PRODUTO = '"+aProdutos[nI,nPosProd]+"' "
			cFilSBF += " SBF.BF_PRODUTO = '"+aProdutos[nI,nPosProd]+"' "
		EndIf
		//-Armazem
		If Upper(AllTrim(cMarca)) != "PPI"
			aProdutos[nI,nPosLocal] := CFGA070INT( cMarca, 'NNR', 'NNR_CODIGO', aProdutos[nI,nPosLocal] )
			aProdutos[nI,nPosLocal] := MTIGetCod(aProdutos[nI,nPosLocal])
		EndIf
		If !Empty(aProdutos[nI,nPosLocal])
			If !Empty(cFilQry)
				cFilQry += ' AND '
				cFilSB8 += ' AND '
				cFilSBF += ' AND '
			Endif
			cFilQry += " SB2.B2_LOCAL = '"+aProdutos[nI,nPosLocal]+"' "
			cFilSB8 += " SB8.B8_LOCAL = '"+aProdutos[nI,nPosLocal]+"' "
			cFilSBF += " SBF.BF_LOCAL = '"+aProdutos[nI,nPosLocal]+"' "
		EndIf
		
		If !Empty(aProdutos[nI,nPosLote])
			If !Empty(cFilSB8)
				cFilSB8 += " AND "
			EndIf
			If !Empty(cFilSBF)
				cFilSBF += " AND "
			EndIf
			cFilSB8 += " SB8.B8_LOTECTL = '" + aProdutos[nI,nPosLote] + "' "
			cFilSBF += " SBF.BF_LOTECTL = '" + aProdutos[nI,nPosLote] + "' "
			lPesqB2 := .F.
		EndIf
		
		If !Empty(aProdutos[nI,nPosSbLote])
			If !Empty(cFilSB8)
				cFilSB8 += " AND "
			EndIf
			If !Empty(cFilSBF)
				cFilSBF += " AND "
			EndIf
			cFilSB8 += " SB8.B8_NUMLOTE = '" + aProdutos[nI,nPosSbLote] + "' "
			cFilSBF += " SBF.BF_NUMLOTE = '" + aProdutos[nI,nPosSbLote] + "' "
			lPesqB2 := .F.
		EndIf
		
		If !Empty(aProdutos[nI,nPosSerie])
			If !Empty(cFilSBF)
				cFilSBF += " AND "
			EndIf
			cFilSBF += " SBF.BF_NUMSERI = '" + aProdutos[nI,nPosSerie] + "' "
			lPesqB2 := .F.
		EndIf
		
		If !Empty(aProdutos[nI,nPosEnder])
			If !Empty(cFilSBF)
				cFilSBF += " AND "
			EndIf
			cFilSBF += " SBF.BF_LOCALIZ = '" + aProdutos[nI,nPosEnder] + "' "
			lPesqB2 := .F. 
		EndIf
		
		If !Empty(aProdutos[nI,nPosDtVld])
			If !Empty(cFilSB8)
				cFilSB8 += " AND "
			EndIf
			//If !Empty(cFilSBF)
			//	cFilSBF += " AND "
			//EndIf
			cFilSB8 += " SB8.B8_DTVALID = '" + DtoS(aProdutos[nI,nPosDtVld]) + "' "
			//cFilSBF += " SBF.BF_DATAVEN = '" + DtoS(aProdutos[nI,nPosDtVld]) + "' "
			lPesqB2 := .F.
		EndIf
		
		cAliasSld := GetNextAlias()
		cQuery := " SELECT SBF.R_E_C_N_O_ RECSBF "
		cQuery +=   " FROM " + RetSqlName("SBF") + " SBF "
		cQuery +=  " WHERE SBF.BF_FILIAL  = '" + xFilial("SBF") + "' "
		cQuery +=    " AND SBF.D_E_L_E_T_ = ' ' "
		If !Empty(cFilSBF)
			cQuery += " AND " + cFilSBF
		EndIf
		
		SB8->(dbSetOrder(2))
		
		cQuery := ChangeQuery(cQuery)
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSld,.T.,.T.)
		While (cAliasSld)->(!Eof())
			lEntrou := .T.
			SBF->(dbGoTo((cAliasSld)->(RECSBF)))

			dValid := CtoD("  /  /    ")
			If Empty(aProdutos[nI,nPosDtVld])
				//Não tem filtro por data de validade, apenas busca na SB8 a data de validade do lote.
				If SB8->(dbSeek(xFilial("SB8")+SBF->BF_NUMLOTE+SBF->BF_LOTECTL+SBF->BF_PRODUTO+SBF->BF_LOCAL))
					dValid := SB8->(B8_DTVALID)
				EndIf
			Else
				//Fez filtro por data de validade, verifica se existe saldo nesta data na SB8.
				If SB8->(dbSeek(xFilial("SB8")+SBF->BF_NUMLOTE+SBF->BF_LOTECTL+SBF->BF_PRODUTO+SBF->BF_LOCAL+DtoS(aProdutos[nI,nPosDtVld])))
					dValid := SB8->(B8_DTVALID)
				Else
					(cAliasSld)->(dbSkip())
					Loop
				EndIf
			EndIf

			nPos := aScan(aInfXml,{|x| AllTrim(x[1]) == AllTrim(SBF->BF_PRODUTO) })
			
			If nPos == 0
				aAdd(aInfXml,{SBF->BF_PRODUTO, {} })
				nPos := Len(aInfXml)
			EndIf
			If AT("'"+AllTrim(SBF->BF_PRODUTO)+"'",cAllProd) <= 0
				cAllProd += Iif(!Empty(cAllProd),","," ") + " '" + AllTrim(SBF->BF_PRODUTO) + "' "
			EndIf
			aAdd(aInfXml[nPos,2],{SBF->BF_PRODUTO,;
			              SBF->BF_LOCAL,;
			              SBF->BF_LOTECTL,;
			              dValid,;
			              SBF->BF_NUMSERI,;
			              SBF->BF_NUMLOTE,;
			              SBF->BF_LOCALIZ,;
			              SBF->BF_QUANT,;
			              SBF->BF_EMPENHO,;
			              SBF->BF_QUANT - SBF->BF_EMPENHO})
			(cAliasSld)->(dbSkip())
		EndDo
		(cAliasSld)->(dbCloseArea())
		If !lEntrou .Or. (Empty(aProdutos[nI,nPosProd]) .And. !Empty(aProdutos[nI,nPosLocal]) )
			cAliasSld := GetNextAlias()
			cQuery := " SELECT SB8.R_E_C_N_O_ RECSB8 "
			cQuery +=   " FROM " + RetSqlName("SB8") + " SB8 "
			cQuery +=  " WHERE SB8.B8_FILIAL  = '" + xFilial("SB8") + "' "
			cQuery +=    " AND SB8.D_E_L_E_T_ = ' ' "
			If !Empty(cFilSB8)
				cQuery += " AND " + cFilSB8
			EndIf
			// Se pesquisou somente pelo Local de estoque, busca os produtos que não foram encontrados
			// na tabela SBF.
			If Empty(aProdutos[nI,nPosProd]) .And. !Empty(aProdutos[nI,nPosLocal]) .And. !Empty(cAllProd)
				cQuery += " AND SB8.B8_PRODUTO NOT IN (" + cAllProd + ")"
			EndIf
			
			cQuery := ChangeQuery(cQuery)
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSld,.T.,.T.)
			While (cAliasSld)->(!Eof())
				lEntrou := .T.
				SB8->(dbGoTo((cAliasSld)->(RECSB8)))
				
				nPos := aScan(aInfXml,{|x| AllTrim(x[1]) == AllTrim(SB8->B8_PRODUTO) })
			
				If nPos == 0
					aAdd(aInfXml,{SB8->B8_PRODUTO, {} })
					nPos := Len(aInfXml)
					cAllProd += Iif(!Empty(cAllProd),","," ") + " '" + AllTrim(SB8->B8_PRODUTO) + "' "
				EndIf
				If AT("'"+AllTrim(SB8->B8_PRODUTO)+"'",cAllProd) <= 0
					cAllProd += Iif(!Empty(cAllProd),","," ") + " '" + AllTrim(SB8->B8_PRODUTO) + "' "
				EndIf
				aAdd(aInfXml[nPos,2],{SB8->B8_PRODUTO,;
				              SB8->B8_LOCAL,;
				              SB8->B8_LOTECTL,;
				              SB8->B8_DTVALID,;
				              "",;
				              SB8->B8_NUMLOTE,;
				              "",;
				              SB8->B8_SALDO,;
				              SB8->B8_EMPENHO,;
				              SB8->B8_SALDO - SB8->B8_EMPENHO})
				(cAliasSld)->(dbSkip())
			EndDo
			(cAliasSld)->(dbCloseArea())
			If !lEntrou .And. lPesqB2  .Or. ( lPesqB2 .And. Empty(aProdutos[nI,nPosProd]) .And. !Empty(aProdutos[nI,nPosLocal]) )
				cAliasSld := GetNextAlias()
				cQuery := " SELECT SB2.R_E_C_N_O_ RECSB2 "
				cQuery +=   " FROM " + RetSqlName("SB2") + " SB2 "
				cQuery +=  " WHERE SB2.B2_FILIAL  = '" + xFilial("SB2") + "' "
				cQuery +=    " AND SB2.D_E_L_E_T_ = ' ' "
				If !Empty(cFilQry)
					cQuery += " AND " + cFilQry
				EndIf
				// Se pesquisou somente pelo Local de estoque, busca os produtos que não foram encontrados
				// nas tabelas SBF e SB8.
				If Empty(aProdutos[nI,nPosProd]) .And. !Empty(aProdutos[nI,nPosLocal]) .And. !Empty(cAllProd)
					cQuery += " AND SB2.B2_COD NOT IN (" + cAllProd + ")"
				EndIf
				
				cQuery := ChangeQuery(cQuery)
				dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSld,.T.,.T.)
				While (cAliasSld)->(!Eof())
					lEntrou := .T.
					SB2->(dbGoTo((cAliasSld)->(RECSB2)))
					
					nPos := aScan(aInfXml,{|x| AllTrim(x[1]) == AllTrim(SB2->B2_COD) })
			
					If nPos == 0
						aAdd(aInfXml,{SB2->B2_COD, {} })
						nPos := Len(aInfXml)
					EndIf
					
					aAdd(aInfXml[nPos,2],{SB2->B2_COD,;
					              SB2->B2_LOCAL,;
					              "",;
					              "",;
					              "",;
					              "",;
					              "",;
					              SB2->B2_QATU,;
					              SB2->B2_RESERVA,;
					              SB2->B2_QATU - SB2->B2_RESERVA})
					(cAliasSld)->(dbSkip())
				EndDo
				(cAliasSld)->(dbCloseArea())
			EndIf
		EndIf
	Next nI
	
	If Len(aInfXml) < 1
		lRet := .F.
		cXmlRet := "Saldo não encontrado."
		Return {lRet, cXmlRet}
	EndIf
	cXMLRet += '<ListOfReturnItem>'
	For nI := 1 To Len(aInfXml)
		cXMLRet  += '<ReturnItem>'
		cXMLRet  +=    '<CompanyId>' + cEmpAnt + '</CompanyId>'
		cXMLRet  +=    '<BranchId>' + cFilAnt + '</BranchId>'
		cXMLRet  +=    '<CompanyInternalId>' + cEmpAnt + "|" + cFilAnt + '</CompanyInternalId>'
		cXMLRet  +=    '<ItemInternalId>' + aInfXml[nI,1] + '</ItemInternalId>'
		cXmlRet  +=    '<ListOfStockBalance>'
		For nX := 1 To Len(aInfXml[nI,2])
			cXmlRet  +=          '<StockBalance>'
			cXmlRet  +=             '<WarehouseInternalId>'+aInfXml[nI,2,nX,2]+'</WarehouseInternalId>'
			cXmlRet  +=             '<LotNumber>'+aInfXml[nI,2,nX,3]+'</LotNumber>'
			cXmlRet  +=             '<LotExpirationDate>'+getDateStr(aInfXml[nI,2,nX,4])+'</LotExpirationDate>'
			cXmlRet  +=             '<SerialNumber>'+aInfXml[nI,2,nX,5]+'</SerialNumber>'
			cXmlRet  +=             '<SubLotCode>'+aInfXml[nI,2,nX,6]+'</SubLotCode>'
			cXmlRet  +=             '<Address>'+aInfXml[nI,2,nX,7]+'</Address>'
			cXmlRet  +=             '<CurrentStockAmount>'+cValToChar(aInfXml[nI,2,nX,8])+'</CurrentStockAmount>'
			cXmlRet  +=             '<BookedStockAmount>'+cValToChar(aInfXml[nI,2,nX,9])+'</BookedStockAmount>'
			cXmlRet  +=             '<AvailableStockAmount>'+cValToChar(aInfXml[nI,2,nX,10])+'</AvailableStockAmount>'
			cXmlRet  +=          '</StockBalance>'
		Next nX
		cXmlRet  +=    '</ListOfStockBalance>'
		cXMLRet  += '</ReturnItem>'
	Next nI
	cXMLRet += '</ListOfReturnItem>'
Else
	lRet    := .F.
	cXmlRet := "Erro ao realizar o parse do XML."
	Return {lRet, cXmlRet}
Endif
Return { lRet, cXmlRet }

//-------------------------------------------------------------------
/*/{Protheus.doc} MTICalPrd()
Obtem o codigo do produto
@author Flavio Lopes Rasta
@since 26/12/2013
@version 1.0
@return NIL
/*/
//-------------------------------------------------------------------
Static Function MTIGetCod(cCodigo)

While At('|',cCodigo) > 0
	cCodigo:= Substr(cCodigo,At('|',cCodigo)+1)
EndDo

Return cCodigo

//-------------------------------------------------------------------
/*/{Protheus.doc} getDateStr()
Formata uma data e uma hora para o formato DateTime

@param   dDate  - Data que será transformada para String
@param   cHora  - Hora

@author  Lucas Konrad França
@version P12
@since   03/09/2015
@return  cDataHora
/*/
//-------------------------------------------------------------------
Static Function getDateStr(dDate)
   Local cDate     := ""
   
   If !Empty(dDate)
      cDate := DtoS(dDate)
   
      cDate := SubStr(cDate, 1, 4) + '-' + SubStr(cDate, 5, 2) + '-' + SubStr(cDate, 7, 2)
   EndIf
Return cDate

//-------------------------------------------------------------------------------------------------
/*/{Protheus.doc} getDate

Retorna somente a data de uma variável datetime

@param dDateTime - Variável DateTime

@return dDate - Retorna a data.

@author  Lucas Konrad França
@version P12
@since   24/09/2015
/*/
//-------------------------------------------------------------------------------------------------
Static Function getDate(dDateTime)
   Local dDate := Nil
   If AT("T",dDateTime) > 0
      dDate := StrTokArr(dDateTime,"T")[1]
   Else
      dDate := StrTokArr(AllTrim(dDateTime)," ")[1]
   EndIf
   dDate := SubStr(dDate,1,4)+SubStr(dDate,6,2)+SubStr(dDate,9,2)
Return dDate

//-------------------------------------------------------------------
/*/{Protheus.doc} completXml()
Adiciona o cabeçalho da mensagem quando utilizado integração com o PPI.

@param   cXML  - XML gerado pelo adapter. Parâmetro recebido por referência.

@author  Lucas Konrad França
@version P12
@since   13/08/2015
@return  Nil
/*/
//-------------------------------------------------------------------
Static Function completXml(cXML)
   Local cCabec     := ""
   Local cCloseTags := ""
   Local cGenerated := ""

   cGenerated := SubStr(DTOS(Date()), 1, 4) + '-' + SubStr(DTOS(Date()), 5, 2) + '-' + SubStr(DTOS(Date()), 7, 2) + 'T' + Time()

   cCabec := '<?xml version="1.0" encoding="UTF-8" ?>'
   cCabec += '<TOTVSMessage xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xsi:noNamespaceSchemaLocation="xmlschema/general/events/ItemStockLevel_1_000.xsd">'
   cCabec +=     '<MessageInformation version="1.000">'
   cCabec +=         '<UUID>1</UUID>'
   cCabec +=         '<Type>BusinessMessage</Type>'
   cCabec +=         '<Transaction>ItemStockLevel</Transaction>'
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

Return cXML

//-------------------------------------------------------------------
/*/{Protheus.doc} MATI225SND()
Send de mensagem de movimentação de estoque PPI

@param   cXML  - XML gerado pelo adapter. Parâmetro recebido por referência.

@author  Samantha Preima
@version P12
@since   02/05/2015
@return  Nil
/*/
//-------------------------------------------------------------------
Function MATI225SND()
Local cXMLRet
Local lRet   := .T.
Local cXMLini   := ''
Local cXMLmeio  := ''

Private cAliasTop := GetNextAlias()
		
if Localiza(cProdPPI)

	dbSelectArea('SBF')
	SBF->(dbSetOrder(1))
	If SBF->(dbSeek(xFilial('SBF')+cArmPPI+cLocaliPPI+cProdPPI+cNumserPPI+cLotctlPPI+cNumlotPPI))
	
		if PCPFiltPPI('SBF', cProdPPI, 'SBF')
	
			cXMLmeio += 	'<LotCode>'      + SBF->BF_LOTECTL + '</LotCode>'
			cXMLmeio += 	'<SubLotCode>'   + SBF->BF_NUMLOTE + '</SubLotCode>'
			cXMLmeio += 	'<NumberSeries>' + SBF->BF_NUMSERI + '</NumberSeries>'
			cXMLmeio += 	'<AddressCode>'  + SBF->BF_LOCALIZ + '</AddressCode>'
			cXMLmeio += 	'<LotDueDate></LotDueDate>'
			cXMLmeio += 	'<CurrentStockAmount>'   + STR(SBF->BF_QUANT) + '</CurrentStockAmount>'
			cXMLmeio +=   '<BookedStockAmount>'    + STR(SBF->BF_EMPENHO) + '</BookedStockAmount>'
			cXMLmeio += 	'<AvailableStockAmount>' + STR(SBF->BF_QUANT - SBF->BF_EMPENHO) + '</AvailableStockAmount>'
			
			cChavePPI += '+' + Alltrim(STR(SBF->(Recno()))) + '+SBF'
		
		Else
			cXMLRet := ''
			lRet    := .F.
		Endif
	Else
		// Se não encontrar, registro pode ter sido eliminado
		IF Type('aDelPPI') == 'A' .AND. Len(aDelPPI) > 0
			BeginSql Alias cAliasTop
			
				SELECT *, D_E_L_E_T_ AS DELETED FROM %Table:SBF% SBF
					WHERE SBF.R_E_C_N_O_ = %Exp:aDelPPI[1]%
			
			EndSql
			
			if PCPFiltPPI('SBF', cProdPPI, '(cAliasTop)')
			
				if (cAliasTop)->DELETED == '*'
					cEventPPI = 'delete'
				Endif
	
				cXMLmeio += 	'<LotCode>'      + (cAliasTop)->BF_LOTECTL + '</LotCode>'
				cXMLmeio += 	'<SubLotCode>'   + (cAliasTop)->BF_NUMLOTE + '</SubLotCode>'
				cXMLmeio += 	'<NumberSeries>' + (cAliasTop)->BF_NUMSERI + '</NumberSeries>'
				cXMLmeio += 	'<AddressCode>'  + (cAliasTop)->BF_LOCALIZ + '</AddressCode>'
				cXMLmeio += 	'<LotDueDate></LotDueDate>'
				cXMLmeio += 	'<CurrentStockAmount>'   + STR((cAliasTop)->BF_QUANT) + '</CurrentStockAmount>'
				cXMLmeio +=   '<BookedStockAmount>'    + STR((cAliasTop)->BF_EMPENHO) + '</BookedStockAmount>'
				cXMLmeio += 	'<AvailableStockAmount>' + STR((cAliasTop)->BF_QUANT - SBF->BF_EMPENHO) + '</AvailableStockAmount>'
				
				cChavePPI += '+' + Alltrim(STR(aDelPPI[1])) + '+SBF'
			
			Else
				cXMLRet := ''
				lRet    := .F.
			Endif
			
			(cAliasTop)->(dbCloseArea())
		Else
			cXMLRet := ''
			lRet    := .F.
		Endif 		
	Endif	
	
ElseIf Rastro(cProdPPI)
	dbSelectArea('SB8')
	SB8->(dbSetOrder(1))	
	if SB8->(dbSeek(xFilial('SB8')+cProdPPI+cArmPPI+DTOS(dValidPPI)+cLotctlPPI+cNumlotPPI))
	
		if PCPFiltPPI('SB8', cProdPPI, 'SB8')

			cXMLmeio += 	'<LotCode>'      + SB8->B8_LOTECTL + '</LotCode>'
			cXMLmeio += 	'<SubLotCode>'   + SB8->B8_NUMLOTE + '</SubLotCode>'
			cXMLmeio += 	'<NumberSeries></NumberSeries>'
			cXMLmeio += 	'<AddressCode></AddressCode>'
			cXMLmeio += 	'<LotDueDate>' + Substr(DTOS(SB8->B8_DTVALID),1,4) + '-' + Substr(DTOS(SB8->B8_DTVALID),5,2) + '-' + Substr(DTOS(SB8->B8_DTVALID),7,2) + 'T00:00:00</LotDueDate>'
			cXMLmeio += 	'<CurrentStockAmount>'   + STR(SB8->B8_SALDO) + '</CurrentStockAmount>'
			cXMLmeio += 	'<BookedStockAmount>'    + STR(SB8->B8_EMPENHO) + '</BookedStockAmount>'
			cXMLmeio += 	'<AvailableStockAmount>' + STR(SB8->B8_SALDO - SB8->B8_EMPENHO) + '</AvailableStockAmount>'
			
			cChavePPI += '+' + Alltrim(STR(SB8->(Recno()))) + '+SB8'
			
		Else
			cXMLRet := ''
			lRet    := .F.
		Endif	
	Else
		IF Type('aDelPPI') == 'A' .AND. Len(aDelPPI) > 0
			BeginSql Alias cAliasTop
			
				SELECT *, D_E_L_E_T_ AS DELETED FROM %Table:SB8% SB8
					WHERE SB8.R_E_C_N_O_ = %Exp:aDelPPI[1]%
			
			EndSql
			
			if PCPFiltPPI('SB8', cProdPPI, '(cAliasTop)')
			
				if (cAliasTop)->DELETED == '*'
					cEventPPI = 'delete'
				Endif
	
				cXMLmeio += 	'<LotCode>'      + (cAliasTop)->B8_LOTECTL + '</LotCode>'
				cXMLmeio += 	'<SubLotCode>'   + (cAliasTop)->B8_NUMLOTE + '</SubLotCode>'
				cXMLmeio += 	'<NumberSeries></NumberSeries>'
				cXMLmeio += 	'<AddressCode></AddressCode>'
				cXMLmeio += 	'<LotDueDate>' + Substr((cAliasTop)->B8_DTVALID,1,4) + '-' + Substr((cAliasTop)->B8_DTVALID,5,2) + '-' + Substr((cAliasTop)->B8_DTVALID,7,2) + 'T00:00:00</LotDueDate>'
				cXMLmeio += 	'<CurrentStockAmount>0</CurrentStockAmount>'
				cXMLmeio += 	'<BookedStockAmount>0</BookedStockAmount>'
				cXMLmeio += 	'<AvailableStockAmount>0</AvailableStockAmount>'
				
				cChavePPI += '+' + Alltrim(STR(aDelPPI[1])) + '+SB8'
			
			Else
				cXMLRet := ''
				lRet    := .F.
			Endif
			
			(cAliasTop)->(dbCloseArea())
		Else
			cXMLRet := ''
			lRet    := .F.
		Endif
	Endif
Else
	dbSelectArea('SB2')
	SB2->(dbSetOrder(1))	
	if SB2->(dbSeek(xFilial('SB2')+cProdPPI+cArmPPI))
		if PCPFiltPPI('SB2', cProdPPI, 'SB2')
	
			cXMLmeio += 	'<LotCode></LotCode>'
			cXMLmeio += 	'<SubLotCode></SubLotCode>'
			cXMLmeio += 	'<NumberSeries></NumberSeries>'
			cXMLmeio += 	'<AddressCode></AddressCode>'
			cXMLmeio += 	'<LotDueDate></LotDueDate>'
			cXMLmeio += 	'<CurrentStockAmount>'   + STR(SB2->B2_QATU) + '</CurrentStockAmount>'
			cXMLmeio += 	'<BookedStockAmount>'    + STR(SB2->B2_RESERVA) + '</BookedStockAmount>'
			cXMLmeio += 	'<AvailableStockAmount>' + STR(SB2->B2_QATU - SB2->B2_RESERVA) + '</AvailableStockAmount>'
			
			cChavePPI += '+' + Alltrim(STR(SB2->(Recno()))) + '+SB2'
			
		Else
			cXMLRet := ''
			lRet    := .F.			
		Endif
	ElseIf cEventPPI == 'delete'
	
		IF Type('aDelPPI') == 'A' .AND. Len(aDelPPI) > 0
			BeginSql Alias cAliasTop
			
				SELECT *, D_E_L_E_T_ AS DELETED FROM %Table:SB2% SB2
					WHERE SB2.R_E_C_N_O_ = %Exp:aDelPPI[1]%
			
			EndSql
			
			if PCPFiltPPI('SB2', cProdPPI, '(cAliasTop)')
			
				if (cAliasTop)->DELETED == '*'
					cEventPPI = 'delete'
				Endif
	
				cXMLmeio += 	'<LotCode></LotCode>'
				cXMLmeio += 	'<SubLotCode></SubLotCode>'
				cXMLmeio += 	'<NumberSeries></NumberSeries>'
				cXMLmeio += 	'<AddressCode></AddressCode>'
				cXMLmeio += 	'<LotDueDate></LotDueDate>'
				cXMLmeio += 	'<CurrentStockAmount>0</CurrentStockAmount>'
				cXMLmeio += 	'<BookedStockAmount>0</BookedStockAmount>'
				cXMLmeio += 	'<AvailableStockAmount>0</AvailableStockAmount>'
				
				cChavePPI += '+' + Alltrim(STR(aDelPPI[1])) + '+SB2'
			
			Else
				cXMLRet := ''
				lRet    := .F.
			Endif
			
			(cAliasTop)->(dbCloseArea())
		Else
			cXMLRet := ''
			lRet    := .F.
		Endif
	Endif	
Endif

IF lRet
	// Monta XML de envio de mensagem unica
	cXMLini := '<BusinessEvent>'
	cXMLini +=    '<Entity>ItemStockLevel</Entity>'
	cXMLini +=    '<Event>' + cEventPPI + '</Event>'
	cXMLini +=    '<Identification>'
	cXMLini +=       '<key name="InternalID">' + cProdPPI + '</key>'
	cXMLini +=    '</Identification>'
	cXMLini += '</BusinessEvent>'
	cXMLini += '<BusinessContent>'
	cXMLini +=    '<CompanyId>' + cEmpAnt + '</CompanyId>'
	cXMLini +=    '<BranchId>' + RTrim(cFilAnt) + '</BranchId>'
	cXMLini +=    '<CompanyInternalId>' + cEmpAnt + '|' + RTrim(cFilAnt) + '</CompanyInternalId>'
	cXMLini +=    '<ItemCode>' + cProdPPI + '</ItemCode>'
	cXMLini +=    '<ItemDescription>' + Posicione('SB1',1,xFilial('SB1')+cProdPPI,'B1_DESC') + '</ItemDescription>'
	cXMLini +=    '<ListOfStock>'	
	cXMLini +=      '<Stock>'
	cXMLini +=        '<ReferenceCode></ReferenceCode>'
	cXMLini +=        '<WarehouseCode>' + cArmPPI + '</WarehouseCode>'
	
	cXMLRet := cXMLini + cXMLmeio
	
	cXMLRet +=        '<QuantityUpdated>' + STR(nQuantPPI) + '</QuantityUpdated>'
	cXMLRet +=        '<InputOutput>'     + Alltrim(cAcaoPPI) + '</InputOutput>'
	cXmlRet +=      '</Stock>'
	cXMLRet +=    '</ListOfStock>'
	cXMLRet += '</BusinessContent>'

	completXml(@cXMLRet)
Endif
   
Return {lRet, cXmlRet}