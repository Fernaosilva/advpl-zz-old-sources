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
Local lIntegPPI := PCPIntgPPI()

//Verifica o tipo de transacao (Envio/Recebimento)
Do Case
	// Trata o envio de mensagem
	Case ( nTypeTrans == TRANS_SEND )
		if lIntegPPI
			aRet    := MATI225SND()
		Else
			cVersao := StrTokArr(PmsMsgUVer('STOCKLEVEL','MATA225'), ".")[1]
			
			If Empty(cVersao)
				lRet    := .F.
				cXmlRet := "Adapter não encontrado!"
				Return {lRet, cXmlRet}
			EndIf
		
			If cVersao $ "3"
				aRet := v3000(cXml, nTypeTrans, cTypeMessage)
			Else
				lRet    := .F.
				cXmlRet := "A versão da mensagem informada não foi implementada!"
				Return {lRet, cXmlRet}
			EndIf			
		EndIf
		
		lRet    := aRet[1]
		cXMLRet := aRet[2]				
	
	// Trata recebimento de mensagens
	Case ( nTypeTrans == TRANS_RECEIVE )
		Do Case
			// Recebimento da WhoIs
			Case ( cTypeMessage == EAI_MESSAGE_WHOIS )
				cXmlRet := '1.000|2.000|3.000'
		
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
		If !lEntrou .And. !Empty(aProdutos[nI,nPosProd])
			nPos := aScan(aInfXml,{|x| AllTrim(x[1]) == AllTrim(aProdutos[nI,nPosProd]) })
			If nPos == 0
				aAdd(aInfXml,{aProdutos[nI,nPosProd], {} })
				nPos := Len(aInfXml)
			EndIf
			aAdd(aInfXml[nPos,2],{aProdutos[nI,nPosProd],;
					              aProdutos[nI,nPosLocal],;
					              aProdutos[nI,nPosLote],;
					              aProdutos[nI,nPosDtVld],;
					              aProdutos[nI,nPosSerie],;
					              aProdutos[nI,nPosSbLote],;
					              aProdutos[nI,nPosEnder],;
					              0,;
					              0,;
					              0})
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
	
			cXMLmeio += 	'<LotCode>'      + AllTrim(SBF->BF_LOTECTL) + '</LotCode>'
			cXMLmeio += 	'<SubLotCode>'   + AllTrim(SBF->BF_NUMLOTE) + '</SubLotCode>'
			cXMLmeio += 	'<NumberSeries>' + AllTrim(SBF->BF_NUMSERI) + '</NumberSeries>'
			cXMLmeio += 	'<AddressCode>'  + AllTrim(SBF->BF_LOCALIZ) + '</AddressCode>'
			cXMLmeio += 	'<LotDueDate>' + getVldLote(SBF->BF_PRODUTO,SBF->BF_LOCAL,SBF->BF_LOTECTL,SBF->BF_NUMLOTE) + '</LotDueDate>'
			cXMLmeio += 	'<CurrentStockAmount>'   + AllTrim(STR(SBF->BF_QUANT)) + '</CurrentStockAmount>'
			cXMLmeio +=		'<BookedStockAmount>'    + AllTrim(STR(SBF->BF_EMPENHO)) + '</BookedStockAmount>'
			cXMLmeio += 	'<AvailableStockAmount>' + AllTrim(STR(SBF->BF_QUANT - SBF->BF_EMPENHO)) + '</AvailableStockAmount>'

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
	
				cXMLmeio += 	'<LotCode>'      + AllTrim((cAliasTop)->BF_LOTECTL) + '</LotCode>'
				cXMLmeio += 	'<SubLotCode>'   + AllTrim((cAliasTop)->BF_NUMLOTE) + '</SubLotCode>'
				cXMLmeio += 	'<NumberSeries>' + AllTrim((cAliasTop)->BF_NUMSERI) + '</NumberSeries>'
				cXMLmeio += 	'<AddressCode>'  + AllTrim((cAliasTop)->BF_LOCALIZ) + '</AddressCode>'
				cXMLmeio += 	'<LotDueDate>' + getVldLote(SBF->BF_PRODUTO,SBF->BF_LOCAL,SBF->BF_LOTECTL,SBF->BF_NUMLOTE) + '</LotDueDate>'
				cXMLmeio += 	'<CurrentStockAmount>'   + AllTrim(STR((cAliasTop)->BF_QUANT)) + '</CurrentStockAmount>'
				cXMLmeio +=		'<BookedStockAmount>'    + AllTrim(STR((cAliasTop)->BF_EMPENHO)) + '</BookedStockAmount>'
				cXMLmeio += 	'<AvailableStockAmount>' + AllTrim(STR((cAliasTop)->BF_QUANT - SBF->BF_EMPENHO)) + '</AvailableStockAmount>'
				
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

			cXMLmeio += 	'<LotCode>'      + AllTrim(SB8->B8_LOTECTL) + '</LotCode>'
			cXMLmeio += 	'<SubLotCode>'   + AllTrim(SB8->B8_NUMLOTE) + '</SubLotCode>'
			cXMLmeio += 	'<NumberSeries></NumberSeries>'
			cXMLmeio += 	'<AddressCode></AddressCode>'
			cXMLmeio += 	'<LotDueDate>' + Substr(DTOS(SB8->B8_DTVALID),1,4) + '-' + Substr(DTOS(SB8->B8_DTVALID),5,2) + '-' + Substr(DTOS(SB8->B8_DTVALID),7,2) + 'T00:00:00</LotDueDate>'
			cXMLmeio += 	'<CurrentStockAmount>'   + AllTrim(STR(SB8->B8_SALDO)) + '</CurrentStockAmount>'
			cXMLmeio += 	'<BookedStockAmount>'    + AllTrim(STR(SB8->B8_EMPENHO)) + '</BookedStockAmount>'
			cXMLmeio += 	'<AvailableStockAmount>' + AllTrim(STR(SB8->B8_SALDO - SB8->B8_EMPENHO)) + '</AvailableStockAmount>'
			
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
	
				cXMLmeio += 	'<LotCode>'      + AllTrim((cAliasTop)->B8_LOTECTL) + '</LotCode>'
				cXMLmeio += 	'<SubLotCode>'   + AllTrim((cAliasTop)->B8_NUMLOTE) + '</SubLotCode>'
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
			cXMLmeio += 	'<CurrentStockAmount>'   + AllTrim(STR(SB2->B2_QATU)) + '</CurrentStockAmount>'
			cXMLmeio += 	'<BookedStockAmount>'    + AllTrim(STR(SB2->B2_RESERVA)) + '</BookedStockAmount>'
			cXMLmeio += 	'<AvailableStockAmount>' + AllTrim(STR(SB2->B2_QATU - SB2->B2_RESERVA)) + '</AvailableStockAmount>'
			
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
	cXMLini +=       '<key name="InternalID">' + AllTrim(cProdPPI) + '</key>'
	cXMLini +=    '</Identification>'
	cXMLini += '</BusinessEvent>'
	cXMLini += '<BusinessContent>'
	cXMLini +=    '<CompanyId>' + cEmpAnt + '</CompanyId>'
	cXMLini +=    '<BranchId>' + RTrim(cFilAnt) + '</BranchId>'
	cXMLini +=    '<CompanyInternalId>' + cEmpAnt + '|' + RTrim(cFilAnt) + '</CompanyInternalId>'
	cXMLini +=    '<ItemCode>' + AllTrim(cProdPPI) + '</ItemCode>'
	cXMLini +=    '<ItemDescription>' + AllTrim(Posicione('SB1',1,xFilial('SB1')+cProdPPI,'B1_DESC')) + '</ItemDescription>'
	cXMLini +=    '<ListOfStock>'	
	cXMLini +=      '<Stock>'
	cXMLini +=        '<ReferenceCode></ReferenceCode>'
	cXMLini +=        '<WarehouseCode>' + AllTrim(cArmPPI) + '</WarehouseCode>'
	
	cXMLRet := cXMLini + cXMLmeio
	
	cXMLRet +=        '<QuantityUpdated>' + AllTrim(STR(nQuantPPI)) + '</QuantityUpdated>'
	cXMLRet +=        '<InputOutput>'     + Alltrim(cAcaoPPI) + '</InputOutput>'
	cXmlRet +=      '</Stock>'
	cXMLRet +=    '</ListOfStock>'
	cXMLRet += '</BusinessContent>'

	completXml(@cXMLRet)
Endif
   
Return {lRet, cXmlRet}

//-------------------------------------------------------------------
/*/{Protheus.doc} getVldLote()
Busca a data de validade do lote.

@param	cProduto	- Código do produto
@param	cLocal		- Código do local de estoque
@param	cLoteCTL	- Número do Lote
@param	cNumLote	- Número do Sub-lote

@author  Lucas Konrad França
@version P12
@since   22/12/2017
@return  cVldLote - Data de validade do lote, no formato AAAA-MM-DDT00:00:00
/*/
//-------------------------------------------------------------------
Static Function getVldLote(cProduto,cLocal,cLoteCTL,cNumLote)
	Local cVldLote := ""
	Local aAreaB8 := SB8->(GetArea())
	
	SB8->(dbSetOrder(3))
	If SB8->(dbSeek(xFilial("SB8")+cProduto+cLocal+cLoteCTL+cNumLote))
		//Se encontrar registro do lote, monta a string com a data de validade
		cDtLote := DtOs(SB8->B8_DTVALID)
		cVldLote := Substr(cDtLote,1,4) + '-' + Substr(cDtLote,5,2) + '-' + Substr(cDtLote,7,2) + 'T00:00:00'
	EndIf
	SB8->(RestArea(aAreaB8))
Return cVldLote
//-------------------------------------------------------------------
/*/{Protheus.doc} v3000
Consulta de StockLevel da versão 3.

@param		cXml Xml passado para a rotina
@param		nTypeTrans Determina se e uma mensagem a ser enviada/recebida (TRANS_SEND ou TRANS_RECEIVE)
@param		cTypeMessage Tipo de mensagem ( EAI_MESSAGE_WHOIS, EAI_MESSAGE_RESPONSE, EAI_MESSAGE_BUSINESS )

@return	 lRet  indica se a mensagem foi processada com sucesso
@return	 cXMLRet  Xml de retorno da funcao 
				
@author	Paulo Henrique Santos de Moura
@since		09/03/2018
@version	P12.14
/*/
//-------------------------------------------------------------------
Static Function v3000(cXml, nTypeTrans, cTypeMessage)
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

Local aRet		 := {.F.,""}

Private oXmlM225 := NIL
Private aXmlProd := {}

If nTypeTrans == TRANS_RECEIVE
	//não possui tratamento para receive, porém, rotina está preparada
		
ElseIf nTypeTrans == TRANS_SEND
	//Solicita estoque do produto com base no movimento da SB2, o retorno sempre será por armazem e não passa demais parametros permitidos quando o retorno é por mensagem de Request
	//O modo TRANS_SEND é chamado na rotina SCHEDESTMG(), que pode ser configurada no Schedule para o envio de atualizações de estoque
	//Não é permitido chamar o IntegDef dentro da rotina B2AtuComD1,B2AtuComD2,B2AtuComD3 devido a impacto na performance da gravação das notas(entrada/saída)	 
	If FwEaiInSinc()	//quando carga inicial, envia a mensagem por item(SB1) sem filtro por armazém
		cProduto 	:= SB1->B1_COD
		Conout("Iniciou Integração via Sincronização. Prod:"+cProduto)
	Else
		cProduto 	:= SB2->B2_COD
		cLocal		:= SB2->B2_LOCAL
		Conout("Iniciou Integração via SCHEDULE. Prod:"+cProduto)
	EndIf		
	aAdd(aProdutos,{cProduto,;
					cLocal,;
					cLote,;
					cSubLote,;
					cNumSeri,;
					cAddress,;
					dDatVld})

	aRet := getXml3000(aProdutos, nTypeTrans, cMarca)	
EndIf	

Return aRet


//-------------------------------------------------------------------
/*/{Protheus.doc} getXml3000()
Monta XML de retorno, mensagem do tipo Request, utiliza o mesmo XML 
para TRANS_SEND ou para TRANS_RECEIVE

@param	aProdutos	- Array de Produto contendo:
		{	cProduto,
			cLocal,
			cLote,
			cSubLote,
			cNumSeri,
			cAddress,
			dDatVld
		}
	
@author  Paulo Henrique Santos de Moura
@version P12
@since   28/12/2017
@return  aInfXml - Array com retorno contendo o XML e se houve sucesso 
/*/
//-------------------------------------------------------------------
Static Function getXml3000(aProdutos, nTypeTrans, cMarca)

Local nI			:= 0
Local nX			:= 0
Local cAliasBase	:= ""
Local cAliasSB2		:= ""
Local cAliasSB8		:= ""
Local cQuery		:= ""
Local nPosProd   	:= 1
Local nPosLocal  	:= 2
Local aInfXml		:= {}
Local aInfTotais	:= {}
Local aInfWareHouse	:= {}
Local aInfLot		:= {}
Local aInfAddress	:= {}
Local ainfSeries	:= {}
Local cXMLRet		:= ""
Local cLocal		:= "" 
Local aAux			:= {}
Local cLocInt		:= ""  //InternalId do local de estoque
Local cEvento		:= "upsert"
Local nSldAvailable	:= 0
Local nTotAvailable	:= 0

//Parei aqui, falta alimentar os dados dos arrays aInf... e alimentar aInfXml com esses totais, depois disso realizar For para montar o XML de retorno

Default aProdutos	:= {}
Default nTypeTrans	:= 0
Default cMarca		:= ""

For nI := 1 To Len(aProdutos)
	cLocal := aProdutos[nI,nPosLocal] //PHSM -> Tratar tamanho do campo código para manter o padrão mesmo quando receber sem os espaços	
	//Monta query para processamento dos dados com base na SB2 agrupado/totalizado por Produto, caso não seja enviado o armazém, o produto será totalizado em todos os armazens
	cQuery := " SELECT SB2.B2_FILIAL, SB2.B2_COD, SUM(SB2.B2_QATU) B2_QATU, SUM(SB2.B2_RESERVA) B2_RESERVA, SUM(SB2.B2_SALPEDI) B2_SALPEDI, SUM(SB2.B2_CM1) B2_CM1, SUM(SB2.B2_VATU1) B2_VATU1, SUM(SB2.B2_QACLASS) B2_QACLASS, SUM(SB2.B2_QPEDVEN) B2_QPEDVEN " 
	cQuery += " FROM " + RetSqlName("SB2") + " SB2 "
	cQuery += " WHERE SB2.B2_FILIAL  = '" + xFilial("SB2") + "' "	
	If !Empty(aProdutos[nI,nPosProd])
		cQuery += " AND SB2.B2_COD = '"+aProdutos[nI,nPosProd]+"' "
	EndIf		
	If !Empty(cLocal)
		cQuery += " AND SB2.B2_LOCAL = '"+aProdutos[nI,nPosLocal]+"' "
	EndIf
	cQuery += " AND SB2.D_E_L_E_T_ = ' ' "
	cQuery += " GROUP BY SB2.B2_FILIAL, SB2.B2_COD "
	cQuery := ChangeQuery(cQuery)	
	cAliasBase := GetNextAlias()
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasBase,.T.,.T.)
	While (cAliasBase)->(!Eof())				
		aInfTotais		:= {}
		aInfWareHouse	:= {}
		aInfLot			:= {}
		aInfAddress		:= {}
		ainfSeries		:= {}
		nTotAvailable	:= 0					 								
		
		aInfTotais := {	AllTrim(cValToChar((cAliasBase)->B2_QATU)), ;								//01-CurrentStockAmount
						AllTrim(cValToChar(0)), ;													//02-AvailableStockAmount -> Saldo disponível, valor(nTotAvailable) será totalizado após a totalização do saldo por armazem. Motivo: rotina SaldoSB2() retorna o saldo do registro posicionado
						AllTrim(cValToChar((cAliasBase)->B2_RESERVA)),;								//03-BookedStockAmount
						AllTrim(cValToChar(MTSldTrFil((cAliasBase)->B2_COD)[1])),;					//04-TransitStockAmount  
						AllTrim(cValToChar((cAliasBase)->B2_SALPEDI+(cAliasBase)->B2_QACLASS)),;	//05-FutureStockAmount						
						AllTrim(cValToChar((cAliasBase)->B2_CM1)),;									//06-UnitItemCost
						AllTrim(cValToChar((cAliasBase)->B2_VATU1)),;								//07-AverageUnitItemCost
						AllTrim(cValToChar((cAliasBase)->B2_VATU1)),;								//08-ValueOfCurrentStockAmount
						AllTrim(cValToChar((cAliasBase)->B2_QPEDVEN - MIN(nTotAvailable, (cAliasBase)->B2_QPEDVEN)))} //09-RequestStockAmount -> Saldo encomenda
		
		//********** ListOfWarehouseStock **********//
		//Insere dados agrupados por Armazem, quando possui filtro por armazem e produto, os valores serão os mesmos que os apresentados dentro de aInfTotais, sendo assim não faz query		
		If Empty(aProdutos[nI,nPosLocal]) .OR. Empty(aProdutos[nI,nPosProd])   
			cQuery := " SELECT SB2.B2_FILIAL, SB2.B2_COD, SB2.B2_LOCAL, SUM(SB2.B2_QATU) B2_QATU, SUM(SB2.B2_RESERVA) B2_RESERVA, SUM(SB2.B2_SALPEDI) B2_SALPEDI, SUM(SB2.B2_CM1) B2_CM1, SUM(SB2.B2_VATU1) B2_VATU1, SUM(SB2.B2_QPEDVEN) B2_QPEDVEN "
			cQuery += " FROM " + RetSqlName("SB2") + " SB2 "
			cQuery += " WHERE SB2.B2_FILIAL  = '" + xFilial("SB2") + "' "			
			cQuery += " AND SB2.B2_COD = '"+(cAliasBase)->B2_COD+"' "
			If !Empty(aProdutos[nI,nPosLocal])
				cQuery += " AND SB2.B2_LOCAL = '"+aProdutos[nI,nPosLocal]+"' "
			EndIf					
			cQuery += " AND SB2.D_E_L_E_T_ = ' ' "
			cQuery += " GROUP BY SB2.B2_FILIAL, SB2.B2_COD, SB2.B2_LOCAL "
			cQuery := ChangeQuery(cQuery)			
			cAliasSB2 := GetNextAlias()
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSB2,.T.,.T.)
			While (cAliasSB2)->(!Eof())
				cLocInt 	:= IntLocExt(/*Empresa*/, /*Filial*/, (cAliasSB2)->B2_LOCAL, /*Versão*/)[2]
				
				DbSelectArea( "SB2" )
				SB2->(dbSetOrder(1)) //B2_FILIAL+B2_COD+B2_LOCAL
				If SB2->(dbSeek(xFilial("SB2") + (cAliasSB2)->B2_COD + (cAliasSB2)->B2_LOCAL))	//posiciona SB2 para calculo de estoque disponível pela rotina SaldoSB2()
					nSldAvailable	:= SaldoSB2()
					nTotAvailable	+= nSldAvailable
				EndIf 
			
				aAdd(aInfWareHouse,{AllTrim(cValToChar((cAliasSB2)->B2_QATU)), ;			//01-CurrentStockAmount
									AllTrim(cValToChar(nSldAvailable)),;					//02-AvailableStockAmount
									AllTrim(cValToChar((cAliasSB2)->B2_RESERVA)),;			//03-BookedStockAmount
									AllTrim(cValToChar(MTSldTrFil((cAliasBase)->B2_COD)[1])),; //04-TransitStockAmount  
									AllTrim(cValToChar((cAliasSB2)->B2_SALPEDI)),;			//05-FutureStockAmount
									cLocInt,;												//06-WarehouseInternalId
									AllTrim(cValToChar((cAliasSB2)->B2_CM1)),;				//07-UnitItemCost
									AllTrim(cValToChar((cAliasSB2)->B2_VATU1)),;			//08-AverageUnitItemCost
									AllTrim(cValToChar((cAliasSB2)->B2_VATU1)),;			//09-ValueOfCurrentStockAmount
									AllTrim(cValToChar((cAliasSB2)->B2_QPEDVEN - MIN(nSldAvailable,(cAliasSB2)->B2_QPEDVEN)))}) //10-RequestStockAmount																														

				(cAliasSB2)->(dbSkip())
			EndDo
			(cAliasSB2)->(dbCloseArea())
		Else
			cLocInt := IntLocExt(/*Empresa*/, /*Filial*/, cLocal, /*Versão*/)[2] 

			DbSelectArea("SB2")
			SB2->(dbSetOrder(1)) //B2_FILIAL+B2_COD+B2_LOCAL
			If SB2->(dbSeek(xFilial("SB2") + (cAliasBase)->B2_COD + cLocal ))	//posiciona SB2 para calculo de estoque disponível pela rotina SaldoSB2()
				nSldAvailable	:= SaldoSB2()
				nTotAvailable	+= nSldAvailable
			EndIf 

			aAdd(aInfWareHouse,{AllTrim(cValToChar((cAliasBase)->B2_QATU)), ;				//01-CurrentStockAmount
								AllTrim(cValToChar(nSldAvailable)),;						//02-AvailableStockAmount
								AllTrim(cValToChar((cAliasBase)->B2_RESERVA)),;				//03-BookedStockAmount
								AllTrim(cValToChar(MTSldTrFil((cAliasBase)->B2_COD)[1])),;	//04-TransitStockAmount  
								AllTrim(cValToChar((cAliasBase)->B2_SALPEDI)),;				//05-FutureStockAmount
								cLocInt,;													//06-WarehouseInternalId
								AllTrim(cValToChar((cAliasBase)->B2_CM1)),;					//07-UnitItemCost
								AllTrim(cValToChar((cAliasBase)->B2_VATU1)),;				//08-AverageUnitItemCost
								AllTrim(cValToChar((cAliasBase)->B2_VATU1)),;				//09-ValueOfCurrentStockAmount					
								AllTrim(cValToChar((cAliasBase)->B2_QPEDVEN - MIN(nSldAvailable,(cAliasBase)->B2_QPEDVEN)))}) //10-RequestStockAmount
		EndIf
		
		//02-AvailableStockAmount -> Atualiza Saldo disponível após calcular saldo de cada armazem
		aInfTotais[02] := AllTrim(cValToChar(nTotAvailable)) 
		
		//********** ListOfLotStock **********//
		cQuery := " SELECT SB8.B8_FILIAL, SB8.B8_PRODUTO, SB8.B8_LOCAL, SB8.B8_LOTECTL, SB8.B8_NUMLOTE, SB8.B8_DTVALID, SB8.B8_SALDO, SB8.B8_EMPENHO "
		cQuery += " FROM " + RetSqlName("SB8") + " SB8 "
		cQuery += " WHERE SB8.B8_FILIAL  = '" + xFilial("SB8") + "' "			
		cQuery += " AND SB8.B8_PRODUTO = '"+(cAliasBase)->B2_COD+"' "					
		If !Empty(aProdutos[nI,nPosLocal])
			cQuery += " AND SB8.B8_LOCAL = '"+aProdutos[nI,nPosLocal]+"' "
		EndIf					
		cQuery += " AND SB8.D_E_L_E_T_ = ' ' "		
		cQuery := ChangeQuery(cQuery)			
		cAliasSB8 := GetNextAlias()
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSB8,.T.,.T.)
		While (cAliasSB8)->(!Eof())
			cLocInt := IntLocExt(/*Empresa*/, /*Filial*/, (cAliasSB8)->B8_LOCAL, /*Versão*/)[2]	
			aAdd(aInfLot,{	AllTrim(cValToChar((cAliasSB8)->B8_SALDO)), ;							//01-CurrentStockAmount
							AllTrim(cValToChar((cAliasSB8)->B8_SALDO - (cAliasSB8)->B8_EMPENHO )),;	//02-AvailableStockAmount
							AllTrim(cValToChar((cAliasSB8)->B8_EMPENHO)),;							//03-BookedStockAmount
							cLocInt,;																//04-WarehouseInternalId
							AllTrim((cAliasSB8)->B8_LOTECTL),;										//05-LotNumber
							AllTrim((cAliasSB8)->B8_NUMLOTE),;										//06-SubLotCode
							Transform((cAliasSB8)->B8_DTVALID,"@R 9999-99-99")})					//07-LotExpirationDate																
			(cAliasSB8)->(dbSkip())
		EndDo
		(cAliasSB8)->(dbCloseArea())
				
		//********** ListOfAddressStock **********//
		cQuery := " SELECT SBF.BF_FILIAL, SBF.BF_PRODUTO, SBF.BF_LOCAL, SBF.BF_LOCALIZ, SBF.BF_LOTECTL, SBF.BF_NUMLOTE, Sum(SBF.BF_QUANT) BF_QUANT, Sum(SBF.BF_EMPENHO) BF_EMPENHO "
		cQuery += " FROM " + RetSqlName("SBF") + " SBF "
		cQuery += " WHERE SBF.BF_FILIAL  = '" + xFilial("SBF") + "' "			
		cQuery += " AND SBF.BF_PRODUTO = '"+(cAliasBase)->B2_COD+"' "					
		If !Empty(aProdutos[nI,nPosLocal])
			cQuery += " AND SBF.BF_LOCAL = '"+aProdutos[nI,nPosLocal]+"' "
		EndIf					
		cQuery += " AND SBF.D_E_L_E_T_ = ' ' "
		cQuery += " GROUP BY SBF.BF_FILIAL, SBF.BF_PRODUTO, SBF.BF_LOCAL, SBF.BF_LOCALIZ, SBF.BF_LOTECTL, SBF.BF_NUMLOTE "		
		cQuery := ChangeQuery(cQuery)			
		cAliasSBF := GetNextAlias()
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSBF,.T.,.T.)
		While (cAliasSBF)->(!Eof())
			cLocInt := IntLocExt(/*Empresa*/, /*Filial*/, (cAliasSBF)->BF_LOCAL, /*Versão*/)[2]
			aAdd(aInfAddress,{	AllTrim(cValToChar((cAliasSBF)->BF_QUANT)), ;							//CurrentStockAmount
								AllTrim(cValToChar((cAliasSBF)->BF_QUANT - (cAliasSBF)->BF_EMPENHO )),;	//AvailableStockAmount
								AllTrim(cValToChar((cAliasSBF)->BF_EMPENHO)),;							//BookedStockAmount
								cLocInt,;																//WarehouseInternalId
								AllTrim((cAliasSBF)->BF_LOCALIZ),;										//Address
								AllTrim((cAliasSBF)->BF_LOTECTL),;										//LotNumber
								AllTrim((cAliasSBF)->BF_NUMLOTE)}) 										//SubLotCode																					
			(cAliasSBF)->(dbSkip())
		EndDo 
		(cAliasSBF)->(dbCloseArea())
		
		//********** ListOfSeriesStock **********//
		cQuery := " SELECT SBF.BF_FILIAL, SBF.BF_PRODUTO, SBF.BF_LOCAL, SBF.BF_LOCALIZ, SBF.BF_NUMSERI, SBF.BF_LOTECTL, SBF.BF_NUMLOTE, SBF.BF_QUANT, SBF.BF_EMPENHO "
		cQuery += " FROM " + RetSqlName("SBF") + " SBF "
		cQuery += " WHERE SBF.BF_FILIAL  = '" + xFilial("SBF") + "' "			
		cQuery += " AND SBF.BF_PRODUTO = '"+(cAliasBase)->B2_COD+"' "					
		If !Empty(aProdutos[nI,nPosLocal])
			cQuery += " AND SBF.BF_LOCAL = '"+aProdutos[nI,nPosLocal]+"' "
		EndIf					
		cQuery += " AND SBF.D_E_L_E_T_ = ' ' "	
		cQuery := ChangeQuery(cQuery)			
		cAliasSBF := GetNextAlias()
		dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSBF,.T.,.T.)
		While (cAliasSBF)->(!Eof())
			cLocInt := IntLocExt(/*Empresa*/, /*Filial*/, (cAliasSBF)->BF_LOCAL, /*Versão*/)[2]			
			aAdd(ainfSeries,{	AllTrim(cValToChar((cAliasSBF)->BF_QUANT)), ;							//CurrentStockAmount
								AllTrim(cValToChar((cAliasSBF)->BF_QUANT - (cAliasSBF)->BF_EMPENHO )),;	//AvailableStockAmount
								AllTrim(cValToChar((cAliasSBF)->BF_EMPENHO)),;							//BookedStockAmount
								cLocInt,;																//WarehouseInternalId
								AllTrim((cAliasSBF)->BF_LOCALIZ),;										//Address
								AllTrim((cAliasSBF)->BF_LOTECTL),;										//LotNumber
								AllTrim((cAliasSBF)->BF_NUMLOTE),; 										//SubLotCode																					
								AllTrim((cAliasSBF)->BF_NUMSERI)}) 										//SerialNumber
			(cAliasSBF)->(dbSkip())
		EndDo 
		(cAliasSBF)->(dbCloseArea())
				
		//Atualiza Array principal
		aAdd(aInfXml,{ IntProExt(/*cEmpresa*/, /*cFil*/, (cAliasBase)->B2_COD, /*cVersao*/)[2] ,aInfTotais,aInfWareHouse,aInfLot,aInfAddress,ainfSeries})		
		(cAliasBase)->(dbSkip())
	EndDo
	(cAliasBase)->(dbCloseArea())	
Next nI

If Len(aInfXml) < 1
	Return {.F., "Item não possui saldo para envio(verifique se possui registro do item na tabela SB2)."}
EndIf

If nTypeTrans == TRANS_SEND
	cXMLRet += '<BusinessEvent>'
	cXMLRet +=    '<Entity>StockLevel</Entity>'
	cXMLRet +=    '<Event>' + cEvento + '</Event>'
	cXMLRet +=    '<Identification>'
	cXMLRet +=       '<key name="InternalID">' + cEmpAnt + "|" + cFilAnt + '</key>'
	cXMLRet +=    '</Identification>'
	cXMLRet += '</BusinessEvent>'
	
	cXMLRet += '<BusinessContent>'
EndIf

cXMLRet += '<ListOfReturnItem>'

For nI := 1 To Len(aInfXml)
	cXMLRet  += '<ReturnItem>'
	cXMLRet  +=    '<CompanyId>' + cEmpAnt + '</CompanyId>'
	cXMLRet  +=    '<BranchId>' + cFilAnt + '</BranchId>'
	cXMLRet  +=    '<CompanyInternalId>' + cEmpAnt + "|" + cFilAnt + '</CompanyInternalId>'
	cXMLRet  +=    '<ItemInternalId>' + aInfXml[nI,1] + '</ItemInternalId>'
	
	//Totalizadores por produto	
	cXMLRet  +=    '<CurrentStockAmount>' 	+ aInfXml[nI,02,01] + '</CurrentStockAmount>'
	cXMLRet  +=    '<AvailableStockAmount>' + aInfXml[nI,02,02] + '</AvailableStockAmount>'
	cXMLRet  +=    '<BookedStockAmount>' 	+ aInfXml[nI,02,03] + '</BookedStockAmount>'
	cXMLRet  +=    '<TransitStockAmount>' 	+ aInfXml[nI,02,04] + '</TransitStockAmount>'
	cXMLRet  +=    '<FutureStockAmount>' 	+ aInfXml[nI,02,05] + '</FutureStockAmount>'
	
	
	cXMLRet  +=    '<UnitItemCost>' 		+ aInfXml[nI,02,06] + '</UnitItemCost>'
	cXMLRet  +=    '<AverageUnitItemCost>' 	+ aInfXml[nI,02,07] +	'</AverageUnitItemCost>'
	cXMLRet  +=    '<ValueOfCurrentStockAmount>' + aInfXml[nI,02,08] + '</ValueOfCurrentStockAmount>'	
	
	//Totalizadores por Armazem(WareHouse)
	cXmlRet  +=    '<ListOfWarehouseStock>'
	For nX := 1 To Len(aInfXml[nI,3])
		cXmlRet  +=		'<WarehouseStock>'		
		cXMLRet  +=			'<WarehouseInternalId>'		+ aInfXml[nI,03,nX,06] + 	'</WarehouseInternalId>'
		cXMLRet  +=			'<CurrentStockAmount>'		+ aInfXml[nI,03,nX,01] +	'</CurrentStockAmount>'
		cXMLRet  +=			'<AvailableStockAmount>'	+ aInfXml[nI,03,nX,02] +	'</AvailableStockAmount>'
		cXMLRet  +=			'<BookedStockAmount>'		+ aInfXml[nI,03,nX,03] +	'</BookedStockAmount>'
		cXMLRet  +=			'<TransitStockAmount>'		+ aInfXml[nI,03,nX,04] +	'</TransitStockAmount>'
		cXMLRet  +=			'<FutureStockAmount>'		+ aInfXml[nI,03,nX,05] +	'</FutureStockAmount>'		
		cXMLRet  +=    		'<UnitItemCost>' 			+ aInfXml[nI,03,nX,07] + 	'</UnitItemCost>'
		cXMLRet  +=    		'<AverageUnitItemCost>' 	+ aInfXml[nI,03,nX,08] + 	'</AverageUnitItemCost>'
		cXMLRet  +=    		'<ValueOfCurrentStockAmount>' + aInfXml[nI,03,nX,09] + '</ValueOfCurrentStockAmount>'							
		cXmlRet  +=		'</WarehouseStock>'
	Next nX
	cXmlRet  +=    '</ListOfWarehouseStock>'
	
	//Totalizadores por Lote(Lot)
	cXmlRet  +=    '<ListOfLotStock>'
	For nX := 1 To Len(aInfXml[nI,4])
		cXmlRet  +=		'<LotStock>'		
		cXMLRet  +=			'<WarehouseInternalId>'		+ aInfXml[nI,04,nX,04] + 	'</WarehouseInternalId>'	
		cXMLRet  +=			'<LotNumber>'				+ aInfXml[nI,04,nX,05] + 	'</LotNumber>'
		cXMLRet  +=			'<SubLotCode>'				+ aInfXml[nI,04,nX,06] + 	'</SubLotCode>'
		cXMLRet  +=			'<LotExpirationDate>'		+ aInfXml[nI,04,nX,07] + 	'</LotExpirationDate>'
		cXMLRet  +=			'<CurrentStockAmount>'		+ aInfXml[nI,04,nX,01] +	'</CurrentStockAmount>'
		cXMLRet  +=			'<AvailableStockAmount>'	+ aInfXml[nI,04,nX,02] +	'</AvailableStockAmount>'
		cXMLRet  +=			'<BookedStockAmount>'		+ aInfXml[nI,04,nX,03] +	'</BookedStockAmount>'
		cXmlRet  +=		'</LotStock>'
	Next nX
	cXmlRet  +=    '</ListOfLotStock>'
	
	//Totalizadores por Endereço(Address)
	cXmlRet  +=    '<ListOfAddressStock>'
	For nX := 1 To Len(aInfXml[nI,5])
		cXmlRet  +=		'<AddressStock>'		
		cXMLRet  +=			'<WarehouseInternalId>'		+ aInfXml[nI,05,nX,04] + 	'</WarehouseInternalId>'
		cXMLRet  +=			'<Address>'					+ aInfXml[nI,05,nX,05] + 	'</Address>'	
		cXMLRet  +=			'<LotNumber>'				+ aInfXml[nI,05,nX,06] + 	'</LotNumber>'
		cXMLRet  +=			'<SubLotCode>'				+ aInfXml[nI,05,nX,07] + 	'</SubLotCode>'
		cXMLRet  +=			'<CurrentStockAmount>'		+ aInfXml[nI,05,nX,01] +	'</CurrentStockAmount>'
		cXMLRet  +=			'<AvailableStockAmount>'	+ aInfXml[nI,05,nX,02] +	'</AvailableStockAmount>'
		cXMLRet  +=			'<BookedStockAmount>'		+ aInfXml[nI,05,nX,03] +	'</BookedStockAmount>'
		cXmlRet  +=		'</AddressStock>'
	Next nX
	cXmlRet  +=    '</ListOfAddressStock>'
	
	//Totalizadores por Serial(SerialNumber)
	cXmlRet  +=    '<ListOfSeriesStock>'
	For nX := 1 To Len(aInfXml[nI,6])
		cXmlRet  +=		'<SeriesStock>'		
		cXMLRet  +=			'<WarehouseInternalId>'		+ aInfXml[nI,06,nX,04] + 	'</WarehouseInternalId>'
		cXMLRet  +=			'<Address>'					+ aInfXml[nI,06,nX,05] + 	'</Address>'	
		cXMLRet  +=			'<LotNumber>'				+ aInfXml[nI,06,nX,06] + 	'</LotNumber>'
		cXMLRet  +=			'<SubLotCode>'				+ aInfXml[nI,06,nX,07] + 	'</SubLotCode>'
		cXMLRet  +=			'<SerialNumber>'			+ aInfXml[nI,06,nX,08] + 	'</SerialNumber>'
		cXMLRet  +=			'<CurrentStockAmount>'		+ aInfXml[nI,06,nX,01] +	'</CurrentStockAmount>'
		cXMLRet  +=			'<AvailableStockAmount>'	+ aInfXml[nI,06,nX,02] +	'</AvailableStockAmount>'
		cXMLRet  +=			'<BookedStockAmount>'		+ aInfXml[nI,06,nX,03] +	'</BookedStockAmount>'
		cXmlRet  +=		'</SeriesStock>'
	Next nX
	cXmlRet  +=    '</ListOfSeriesStock>'
	cXMLRet  += '</ReturnItem>'
Next nI
cXMLRet += '</ListOfReturnItem>'

If nTypeTrans == TRANS_SEND
	cXMLRet += '</BusinessContent>'
EndIf

Return {.T.,cXMLRet}
