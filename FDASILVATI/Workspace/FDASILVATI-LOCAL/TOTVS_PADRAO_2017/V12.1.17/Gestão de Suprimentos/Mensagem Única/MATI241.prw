#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWADAPTEREAI.CH"
#Include "MATI240.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Function  ³ MATI241  º Autor ³ Alex Egydio          º Data ³  27/12/12  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Desc.    ³ Funcao de integracao com o adapter EAI para baixa da         º±±
±±º          ³ movimentacao de estoque (Stockturnover) utilizando o conceitoº±±
±±º          ³ de mensagem unica.                                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Param.   ³ cXML - Variavel com conteudo xml para envio/recebimento.     º±±
±±º          ³ nTypeTrans - Tipo de transacao. (Envio/Recebimento)          º±±
±±º          ³ cTypeMessage - Tipo de mensagem. (Business Type, WhoIs, etc) º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Retorno  ³ aRet - Array contendo o resultado da execucao e a mensagem   º±±
±±º          ³        Xml de retorno.                                       º±±
±±º          ³ aRet[1] - (boolean) Indica o resultado da execução da função º±±
±±º          ³ aRet[2] - (caracter) Mensagem Xml para envio                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Uso      ³ MATA241                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MATI241( cXML, nTypeTrans, cTypeMessage, a241ISD3 )

Local aArea		:= GetArea()
Local aAreaSD3	:= SD3->(GetArea())
Local aCab			:= {}
Local aItens		:= {}
Local atotitem	:={}
Local aErroAuto	:= {}
Local aRateio		:= {}
Local aMatRet		:= {}
Local lRet			:= .T.
Local lUnitPrice	:= .F.
Local cXMLRet		:= ""
Local cLogErro	:= ""
Local cEvent		:= "upsert"
Local cXmlErro	:= ""
Local cXmlWarn	:= ""
Local cTpMov		:= ""
Local cProd		:= ""
Local cUnMed		:= ""
Local cArmzm		:= ""
Local cLote		:= ""
Local cSubLote	:= ""
Local cEnd			:= ""
Local cCostCenter	:= ""
Local cNumSer		:= ""
Local cProdExt	:= ""
Local cArmzmExt	:= ""
Local cUnMedExt	:= ""
Local nCount		:= 0
Local nOpcx		:= 0
Local nQuant		:= 0
Local nX1			:= 1
Local nCont		:= 0
Local dtEmiss		:= CToD("")
Local dtValLot	:= CToD("")
Local dtEmiCab   := CToD("")

//Variaveis utilizadas no De/Para de Codigo Interno X Codigo Externo
Local cMarca		:= "" //Armazena a Marca (LOGIX,PROTHEUS,RM...) que enviou o XML
Local cValExt		:= "" //Codigo externo utilizada no De/Para de codigos - Tabela XXF
Local cValInt		:= "" //Codigo interno utilizado no De/Para de codigos - Tabela XXF

Local cCusVer		:= RTrim(PmsMsgUVer('COSTCENTER',		'CTBA030')) //Versão do Centro de Custo
Local cUndVer		:= RTrim(PmsMsgUVer('UNITOFMEASURE',	'QIEA030')) //Versão da Unidade de Medida
Local cLocVer		:= RTrim(PmsMsgUVer('WAREHOUSE',		'AGRA045')) //Versão do Local de Estoque
Local cPrdVer		:= RTrim(PmsMsgUVer('ITEM',				'MATA010')) //Versão do Produto
Local cPrjVer		:= RTrim(PmsMsgUVer('PROJECT',			'PMSA200')) //Versão do Projeto
Local cTrfVer		:= RTrim(PmsMsgUVer('TASKPROJECT',		'PMSA203')) //Versão da Tarefa

Private oXmlM241		:= Nil
Private lMsErroAuto		:= .F.
Private lAutoErrNoFile	:= .T.
Private lMsHelpAuto		:= .T.

AdpLogEAI(1, "MATI241", nTypeTrans, cTypeMessage, cXML)

If ( Type("Inclui") == "U" )
	Private Inclui := .F.
EndIf

If ( Type("Altera") == "U" )
	Private Altera := .F.
EndIf

//Tratamento do recebimento de mensagens
If ( nTypeTrans == TRANS_RECEIVE )
	
	If cTypeMessage == EAI_MESSAGE_BUSINESS
		oXmlM241	:= XmlParser( cXML, '_', @cXmlErro, @cXmlWarn)
		
		If oXmlM241 <> Nil .And. Empty(cXmlErro) .And. Empty(cXmlWarn)
			If Type("oXmlM241:_TotvsMessage:_MessageInformation:_Product:_Name:Text") <> "U" 					
				cMarca :=  oXmlM241:_TotvsMessage:_MessageInformation:_Product:_Name:Text
			EndIf
			
			oXmlBusin := oXmlM241:_TotvsMessage:_BusinessMessage
			
			If XmlChildEx(oXmlBusin, '_BUSINESSEVENT') <> Nil .And. XmlChildEx(oXmlBusin:_BusinessEvent, '_EVENT' ) <> Nil
				
				If XmlChildEx(oXmlM241:_TOTVSMESSAGE:_BUSINESSMESSAGE:_BUSINESSCONTENT, '_INTERNALID') <> Nil
					cValExt := oXmlM241:_TOTVSMESSAGE:_BUSINESSMESSAGE:_BUSINESSCONTENT:_INTERNALID:Text
				EndIf
				
				oXmlBusinItem :=  oXmlM241:_TOTVSMESSAGE:_BUSINESSMESSAGE:_BUSINESSCONTENT:_LISTOFSTOCKTURNOVERITEM
				
				If ValType(oXmlM241:_TOTVSMESSAGE:_BUSINESSMESSAGE:_BUSINESSCONTENT:_LISTOFSTOCKTURNOVERITEM:_STOCKTURNOVERITEM) <> "A"
					XmlNode2Arr(oXmlM241:_TOTVSMESSAGE:_BUSINESSMESSAGE:_BUSINESSCONTENT:_LISTOFSTOCKTURNOVERITEM:_STOCKTURNOVERITEM,"_STOCKTURNOVERITEM")
				EndIf
				
				If Type ('oXmlM241:_TOTVSMESSAGE:_BUSINESSMESSAGE:_BUSINESSCONTENT:_MovementTypeCode') <> 'O' .Or. Empty(oXmlM241:_TOTVSMESSAGE:_BUSINESSMESSAGE:_BUSINESSCONTENT:_MovementTypeCode:Text)
					If AllTrim(oXmlM241:_TOTVSMESSAGE:_BUSINESSMESSAGE:_BUSINESSCONTENT:_TYPE:Text) $ "E/001"   //Entrada - Conforme definido no XSD
						cTpMov	:= SuperGetMv('MV_MTI241E',.F.,"")
					ElseIf AllTrim(oXmlM241:_TOTVSMESSAGE:_BUSINESSMESSAGE:_BUSINESSCONTENT:_TYPE:Text) $ "S/000"  //Saída - Conforme definido no XSD
						cTpMov	:= SuperGetMv('MV_MTI241S',.F.,"")
					EndIf
				Else
					cTpMov	:= oXmlM241:_TOTVSMESSAGE:_BUSINESSMESSAGE:_BUSINESSCONTENT:_MovementTypeCode:Text
				EndIf
					
				SF5->(dbSetOrder(1))
				
				If Valtype(cTpMov) <> 'C' .Or. Empty(cTpMov) .Or. !SF5->(dbSeek(xFilial("SF5")+cTpMov))
					lRet    := .F.
					// "O Tipo de movimentação não foi cadastrado nos parâmetros"
					cXmlRet := STR0018 + "MV_MTI241E | MV_MTI241S ou o tipo de movimentação: " + RTrim(cTpMov) + " não foi cadastrado."  
				Else
					AADD(aCab ,{'D3_TM' 		,cTpMov					,Nil} )
				EndIf
			
				If Type ('oXmlM241:_TOTVSMESSAGE:_BUSINESSMESSAGE:_BUSINESSCONTENT:_RegisterDateTime') <> NIL  
					dtEmiCab :=  StrTran(oXmlM241:_TOTVSMESSAGE:_BUSINESSMESSAGE:_BUSINESSCONTENT:_RegisterDateTime:Text, '-', '')
					dtEmiCab := STOD( dtEmiCab )
					aAdd(aCab,{"D3_EMISSAO",dtEmiCab,Nil})
				Else
					aAdd(aCab,{"D3_EMISSAO",dDataBase,Nil})
				EndIf
				
				For nX1 := 1 To  len(oXmlM241:_TOTVSMESSAGE:_BUSINESSMESSAGE:_BUSINESSCONTENT:_LISTOFSTOCKTURNOVERITEM:_STOCKTURNOVERITEM)
					
					lUnitPrice := .F.
					If lRet
						cValInt := CFGA070INT(cMarca,'SD3','D3_NUMSEQ',cValExt)
						
						If lRet
							If XmlChildEx(oXmlBusinItem:_STOCKTURNOVERITEM[1], '_ITEMINTERNALID') <> NIL
								cProdExt := oXmlBusinItem:_STOCKTURNOVERITEM[nX1]:_ItemInternalId:Text
								
								cProd := CFGA070INT( cMarca, 'SB1', 'B1_COD', cProdExt )
								cProd:= MTIGetCod(cProd)
								If SB1->(DbSeek(xFilial('SB1')+cProd))
									aAdd(aItens,{"D3_COD",cProd,})
								Else
									lRet := .F.
									cXMLRet := STR0002 + " " + RTrim(cProd) //'Não encontrado o Produto'
								EndIf								
							ElseIf XmlChildEx(oXmlBusinItem:_STOCKTURNOVERITEM[1], '_ITEMCODE') <> NIL
								cProd := oXmlBusinItem:_STOCKTURNOVERITEM[nX1]:_ItemCode:Text
								aAdd(aItens,{"D3_COD",cProd,})
							Else
								lRet := .F.
								cXMLRet := STR0003 //'Não existe a Tag ItemCode'
							EndIf
						EndIf
						
						If lRet
							If XmlChildEx(oXmlBusinItem:_STOCKTURNOVERITEM[nX1], '_UNITOFMEASUREINTERNALID') <> NIL
								cUnMedExt := oXmlBusinItem:_STOCKTURNOVERITEM[nX1]:_UNITOFMEASUREINTERNALID:Text
								
								cUnMed := CFGA070INT( cMarca, 'SAH', 'AH_UNIMED', cUnMedExt )
								cUnMed	:= MTIGetCod(cUnMed)
								If SAH->(DbSeek(xFilial("SAH")+cUnMed))
									aAdd(aItens,{"D3_UM",cUnMed,})
								Else
									lRet := .F.
									cXMLRet := 'Não encontrado o unidade de medida ' + cUnMed
								EndIf
							ElseIf XmlChildEx(oXmlBusinItem:_STOCKTURNOVERITEM[nX1], '_UNITOFMEASURECODE') <> NIL
								cUnMed := oXmlBusinItem:_STOCKTURNOVERITEM[nX1]:_UnitOfMeasureCode:Text
								aAdd(aItens,{"D3_UM",cUnMed,})
							Else
								lRet := .F.
								cXMLRet := STR0004 //'Não existe a Tag UnitOfMeasure'
							EndIf
						EndIf
						
						If lRet
							If XmlChildEx(oXmlBusinItem:_STOCKTURNOVERITEM[nX1], '_WAREHOUSEINTERNALID') <> NIL
								cArmzmExt := oXmlBusinItem:_STOCKTURNOVERITEM[nX1]:_WarehouseInternalId:Text
								
								cArmzm := CFGA070INT( cMarca, 'NNR', 'NNR_CODIGO', cArmzmExt )
								cArmzm	:= MTIGetCod(cArmzm)
								If !Empty(cArmzm) .And. NNR->(DbSeek(xFilial("NNR")+cArmzm))
									aAdd(aItens,{"D3_LOCAL",cArmzm,})
								Else
									lRet := .F.
									cXMLRet := STR0005 + " " + RTrim(cArmzm) //'Não encontrado o Armazem'
								EndIf
							ElseIf XmlChildEx(oXmlBusinItem:_STOCKTURNOVERITEM[nX1], '_WAREHOUSECODE') <> NIL
								cArmzm := oXmlBusinItem:_STOCKTURNOVERITEM[nX1]:_WarehouseCode:Text
								aAdd(aItens,{"D3_LOCAL",cArmzm,})
							Else
								lRet := .F.
								cXMLRet := STR0006 //'Não existe a Tag "WarehouseCode"'
							EndIf
						EndIf
						
						If lRet
							If XmlChildEx(oXmlBusinItem:_STOCKTURNOVERITEM[nX1], '_UNITPRICE') <> NIL
								aAdd(aItens,{"D3_CUSTO1",VAL(oXmlBusinItem:_STOCKTURNOVERITEM[nX1]:_UnitPrice:Text),})
								lUnitPrice := .T.
							EndIf
						EndIf
						
						If lRet
							If XmlChildEx(oXmlBusinItem:_STOCKTURNOVERITEM[nX1], '_QUANTITY') <> NIL
								nQuant := VAL(oXmlBusinItem:_STOCKTURNOVERITEM[nX1]:_Quantity:Text)
								aAdd(aItens,{"D3_QUANT",nQuant,})
							Else
								lRet := .F.
								cXMLRet := STR0007 //'Não exite a Tag "Quantity"'
							EndIf
						EndIf
						
						If lRet .And. lUnitPrice
							If XmlChildEx(oXmlBusinItem:_STOCKTURNOVERITEM[nX1], '_TOTALPRICE') <> NIL
								aAdd(aItens,{"D3_TOTAL",Round(VAL(oXmlBusinItem:_STOCKTURNOVERITEM[nX1]:_UnitPrice:Text),2),})
							EndIf
						EndIf
						
						If lRet
							If XmlChildEx(oXmlBusinItem:_STOCKTURNOVERITEM[nX1], '_EMISSIONDATE') <> NIL    ///EmissionDate
								dtEmiss := StrTran(oXmlBusinItem:_STOCKTURNOVERITEM[nX1]:_EmissionDate:Text, '-', '')
								dtEmiss := STOD( dtEmiss )
								aAdd(aItens,{"D3_EMISSAO",dtEmiss,})
							Else
								lRet := .F.
								cXMLRet := STR0008 //'Não existe a Tag "Date"'
							EndIf
						EndIf
						
						If lRet
							If XmlChildEx(oXmlBusinItem:_STOCKTURNOVERITEM[nX1], '_REQUESTITEMINTERNALID') <> NIL  //Solicitação de armazem
								cSA := CFGA070INT(cMarca,'SCP','CP_ITEM', oXmlBusinItem:_STOCKTURNOVERITEM[nX1]:_RequestItemInternalId:Text)
								If !Empty(cSA)
									aSA := Separa(cSA,"|")
									If Len(aSA) > 0
										aAdd(aItens,{"D3_NUMSA",aSA[1,3],})
										aAdd(aItens,{"D3_ITEMSA",aSA[1,4],})
									Endif
								Endif
							Endif
						EndIf
						
						
						If lRet
							If XmlChildEx(oXmlBusinItem:_STOCKTURNOVERITEM[nX1], '_REQUESTITEMINTERNALID') <> NIL  //Solicitação de armazem
								cSA := CFGA070INT(cMarca,'SCP','CP_ITEM', oXmlBusinItem:_STOCKTURNOVERITEM[nX1]:_RequestItemInternalId:Text)
								If !Empty(cSA)
									aSA := Separa(cSA,"|")
									If Len(aSA) > 0
										aAdd(aItens,{"D3_NUMSA",aSA[1,3],})
										aAdd(aItens,{"D3_ITEMSA",aSA[1,4],})
									Endif
								Endif
							Endif
						EndIf
						
						If lRet .And. Rastro(cProd)
							If XmlChildEx(oXmlBusinItem:_STOCKTURNOVERITEM[nX1], '_LOTORSERIALNUMBER') <> NIL
								cLote		:= oXmlBusinItem:_STOCKTURNOVERITEM[nX1]:_LotOrSerialNumber:Text
								aAdd(aItens,{"D3_LOTECTL",cLote,})
							Else
								lRet := .F.
								cXMLRet := STR0009 //'Não existe a Tag "LotNumber"'
							EndIf
							
							If lRet
								If XmlChildEx(oXmlBusinItem:_STOCKTURNOVERITEM[nX1], '_LOTEXPIRATIONDATE') <> NIL
									dtValLot 	:= StrTran(oXmlBusinItem:_STOCKTURNOVERITEM[nX1]:_LotExpirationDate:Text, '-', '')
									dtValLot	:= STOD( dtValLot )
									aAdd(aItens,{"D3_DTVALID",dtValLot,})
								Else
									lRet := .F.
									cXMLRet := STR0011 //'Não existe a Tag "LotExpirationDate"'
								EndIf
							EndIf
							
							If lRet .And. Rastro(cProd,"S")
								If XmlChildEx(oXmlBusinItem:_STOCKTURNOVERITEM[nX1], '_SUBLOTNUMBER') <> NIL
									If dbSeek(xFilial("SD5")+cProd+cArmzm+cLote+oXmlM241:_TotvsMessage:_BusinessMessage:_BusinessContent:_SubLotNumber:Text)
										cSubLote	:= oXmlM241:_TotvsMessage:_BusinessMessage:_BusinessContent:_SubLotNumber:Text
										aAdd(aItens,{"D3_NUMLOTE",cSubLote,})
									EndIf
								Else
									lRet := .F.
									cXMLRet := STR0010 //'Não existe a Tag "SubLotNumber"'
								EndIf
							EndIf
						EndIf
						
						If lRet .And. Localiza(cProd)
							If XmlChildEx(oXmlBusinItem:_STOCKTURNOVERITEM[nX1], '_BINLOCATION') <> NIL       // BinLocation
								cEnd	:= oXmlBusinItem:_STOCKTURNOVERITEM[nX1]:_BINLOCATION:Text
								aAdd(aItens,{"D3_LOCALIZ",cEnd,})
							Elseif cTpMov > "500"
								lRet := .F.
								cXMLRet := "BinLocation não informado corretamente" //'Não existe a Tag "Address"'
							EndIf
							
							If lRet .And. XmlChildEx(oXmlBusinItem:_STOCKTURNOVERITEM[nX1], '_NUMBERSERIES') <> NIL
								cNumSer	:= oXmlBusinItem:_STOCKTURNOVERITEM[nX1]:_NumberSeries:Text
								aAdd(aItens,{"D3_NUMSERI",cNumSer,})
							EndIf
						EndIf
						
						If lRet
							If XmlChildEx(oXmlBusinItem:_STOCKTURNOVERITEM[nX1], '_COSTCENTERINTERNALID') <> NIL
								cCostCenter := oXmlBusinItem:_STOCKTURNOVERITEM[nX1]:_CostCenterInternalID:Text
								cCostCenter := CFGA070INT(cMarca,'CTT','CTT_CUSTO',cCostCenter)
								cCostCenter := MTIGetCod(cCostCenter)
								If !Empty(cCostCenter) .And. CTT->(DbSeek(xFilial("CTT")+cCostCenter))
									aAdd(aItens,{"D3_CC",cCostCenter,NIL})
								Else
									lRet := .F.
									cXMLRet := STR0020 + " " + RTrim(cCostCenter) //"Centro de custo inválido/não encontrado."
								EndIf
							EndIf
						EndIf
						
						If Upper(oXmlM241:_TOTVSMessage:_BusinessMessage:_BusinessEvent:_Event:Text) == "UPSERT"
							Inclui	:= .T.
							nOpcx	:= 3	// Inclusao
						Else
							nOpcx	:= 6	// Estorno
							aAdd(aItens,{"D3_NUMSEQ",MTIGetCod(cValInt)})
							aAdd(aItens,{"INDEX",7,})
						EndIf
						
						If lRet .And. XmlChildEx(oXmlM241:_TOTVSMESSAGE:_BUSINESSMESSAGE:_BUSINESSCONTENT, '_CODE') <> NIL .And.;
											!Empty(oXmlM241:_TOTVSMESSAGE:_BUSINESSMESSAGE:_BUSINESSCONTENT:_CODE:Text)
							AADD(aItens ,{'D3_NRBPIMS' 		,oXmlM241:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Code:Text					,Nil} )
						EndIf
						
						If lRet .And. XmlChildEx(oXmlBusinItem:_STOCKTURNOVERITEM[nX1], '_MAINORDERCODE') <> NIL .And.;
											!Empty(oXmlBusinItem:_STOCKTURNOVERITEM[nX1]:_MAINORDERCODE:Text)
							AADD(aItens ,{'D3_OP',oXmlBusinItem:_STOCKTURNOVERITEM[nX1]:_MAINORDERCODE:Text	,Nil} )
						EndIf
					Else
						If lRet
							lRet   := .F.
							cXMLRet := STR0016 //"Atualize EAI"
						EndIf
					EndIf
					aadd(atotitem,aItens)
					aItens := {}
				Next nX1
			EndIf
			
			// ponto de entrada inserido para controlar dados especificos do cliente
			If lRet .And. ExistBlock("MT241EAI")
		       
		       aMatRet := ExecBlock("MT241EAI", .F., .F. , {aCab, atotitem })
		       If ValType(aMatRet) == "A"
		          aCab := aClone(aMatRet[1]) 
		          atotitem := aClone(aMatRet[2])
		       EndIf
		       
		    EndIf 
			
			If lRet
				//-----------------------------
				// Executa rotina a automatica
				//-----------------------------
				SD3->(dbSetOrder(4)) 
				SD3->(dbSeek( xFilial("SD3") + AllTrim(MTIGetCod(cValInt)) )) 
				
				MSExecAuto({|x,y,z| MATA241(x,y,z)},aCab,atotitem, nOpcx)
				
				If lMsErroAuto
					aErroAuto := GetAutoGRLog()
					
					For nCount := 1 To Len(aErroAuto)	
						cLogErro += StrTran( StrTran( aErroAuto[nCount], "<", "" ), "-", "" ) + (" | ")
					Next nCount
					
					lRet	 := .F.
					cXMLRet := cLogErro
				Else
					If nOpcx == 3
						cValInt := cEmpAnt + '|' + RTrim(xFilial('SD3')) + '|' + RTrim(SD3->D3_DOC) + '|' + RTrim(SD3->D3_NUMSEQ)
						CFGA070Mnt(cMarca,"SD3","D3_NUMSEQ",cValExt,cValInt)
					Else
						CFGA070Mnt(NIL,"SD3"  ,"D3_NUMSEQ", NIL , cValInt ,.T.) // remove do de/para
					EndIf
					
					//-- Dados ok para gravação
					cXMLRet := '<ListOfInternalId>'
					cXMLRet += 	'<InternalId>'
					cXMLRet += 		'<Name>StockTurnover</Name>'
					cXMLRet += 		'<Origin>'     + cValExt +'</Origin>'
					cXMLRet += 		'<Destination>'+ cValInt +'</Destination>'
					cXMLRet += 	'</InternalId>'					
					cXMLRet += '</ListOfInternalId>'
				EndIf
			EndIf
		Else
			lRet    := .F.
			cXMLRet := 	STR0017 + ' | ' +cXmlErro + ' | ' + cXmlWarn //"Xml mal formatado "
		EndIf
	
	ElseIf   cTypeMessage == EAI_MESSAGE_RESPONSE
		oXmlM241 := XmlParser(cXml, "_", @cXmlErro, @cXmlWarn)
		
		If oXmlM241 <> Nil .And. Empty(cXmlErro) .And. Empty(cXmlWarn)
			If Type("oXmlM241:_TotvsMessage:_MessageInformation:_Product:_Name:Text") <> "U" 					
				cMarca  := oXmlM241:_TotvsMessage:_MessageInformation:_Product:_Name:Text
			EndIf
			
			oXmlM241 := oXmlM241:_TotvsMessage

			//-- Identifica se o processamento pelo parceiro ocorreu com sucesso
			If XmlChildEx(oXmlM241:_ResponseMessage:_ProcessingInformation, '_STATUS' ) <> Nil .And. ;
					Upper(oXmlM241:_ResponseMessage:_ProcessingInformation:_Status:Text)=='OK'
					
				// Se não for array, faz a transformação
				If Type("oXmlM241:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId") != "A"
					XmlNode2Arr(oXmlM241:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId, "_InternalId")
				EndIf

				For nCount := 1 To Len(oXmlM241:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId)
					cValInt := oXmlM241:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId[nCount]:_Destination:Text
					cValExt := oXmlM241:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId[nCount]:_Origin:Text

					
					AdpLogEAI(3, "Origin[" + Str(nCount) + "]: ", cValInt)
					AdpLogEAI(3, "Destination[" + Str(nCount) + "]: ", cValExt)

					
					If !Empty(cValExt) .And.!Empty(cValInt)
						If Type("l185") <> "U" .And. l185 .And. ValType(a241ISD3) == "A" //delete
							CFGA070Mnt(cMarca, "SD3", "D3_NUMSEQ", cValExt, cValInt, .F.)
						Else //upsert
							CFGA070Mnt(cMarca, "SD3", "D3_NUMSEQ", cValExt, cValInt)
						EndIf

						lRet := .T.
					Else
						lRet := .F.
					EndIf
				Next nCount
			Else
				lRet    := .F.
				cXmlRet := "Processamento pela outra aplicação não teve sucesso" //-- Processamento pela outra aplicação não teve sucesso
				//-- Transforma estrutura das mensagens de erro em array para concatenar com a mensagem de retorno
				
				If XmlChildEx( oXmlM241:_ResponseMessage:_ProcessingInformation, '_LISTOFMESSAGES' ) <> Nil .And. ;
						ValType(oXmlM241:_ResponseMessage:_ProcessingInformation:_ListOfMessages)<>'A'
					XmlNode2Arr(oXmlM241:_ResponseMessage:_ProcessingInformation:_ListOfMessages, "_ListOfMessages")
				EndIf
				
				For nCount := 1 To Len( oXmlM241:_ResponseMessage:_ProcessingInformation:_ListOfMessages )
					If XmlChildEx( oXmlM241:_ResponseMessage:_ProcessingInformation:_ListOfMessages[nCount], '_MESSAGE' ) <> Nil
						cXmlRet += ' | ' + oXmlM241:_ResponseMessage:_ProcessingInformation:_ListOfMessages[nCount]:_Message:Text
					EndIf
				Next nCount
				
				If InTransact()
					DisarmTransaction()
				EndIf
			EndIf
		Else
			lRet    := .F.
			cXMLRet := 	STR0017 + ' | ' +cXmlErro + ' | ' + cXmlWarn //"Xml mal formatado "
		EndIf
	
	ElseIf   cTypeMessage == EAI_MESSAGE_WHOIS
		cXMLRet := '1.000|1.001|1.002|1.003|1.004|1.005'
	EndIf

//Tratamento do envio de mensagens
ElseIf nTypeTrans == TRANS_SEND
	If	Type("l185")<>"U" .And. l185 .And. ValType(a241ISD3)=="A"
		If !Empty(AllTrim(SD3->D3_ESTORNO))
			cEvent := 'delete'
		Endif
	Elseif Type("l241") <> "U" .And. !Empty(AllTrim(SD3->D3_ESTORNO))
		cEvent := "delete"
	EndIf
		
	cNumDoc := SD3->D3_DOC
	cNumSeq := SD3->D3_NUMSEQ
	//Monta XML de envio de mensagem unica
	cXMLRet := '<BusinessEvent>'
	cXMLRet +=     '<Entity>StockTurnover</Entity>'
	cXMLRet +=     '<Event>' + cEvent + '</Event>'
	cXMLRet +=     '<Identification>'
	cXMLRet +=         '<key name="InternalId">' + cEmpAnt + '|' + RTrim(xFilial('SD3')) + '|' + RTrim(cNumDoc) + '</key>'
	cXMLRet +=     '</Identification>'
	cXMLRet += '</BusinessEvent>'

	cXMLRet += '<BusinessContent>'

	cXMLRet += 	'<Code>' + RTrim(cNumDoc) + '</Code>'
	cXMLRet += 	'<InternalId>' + cEmpAnt + '|' + RTrim(xFilial('SD3')) + '|' + RTrim(cNumDoc) + '|' + RTrim(cNumSeq) + '</InternalId>'
	cXMLRet += 	'<CompanyId>' + cEmpAnt + '</CompanyId>'
	cXMLRet += 	'<BranchId>' + RTrim(xFilial("SD3")) + '</BranchId>'
	cXMLRet += 	'<CompanyInternalId>' + cEmpAnt + '|' + RTrim(xFilial('SD3')) + '</CompanyInternalId>'
	cXMLRet += 	'<Number/>'
	If SD3->D3_TM <= "500"
		cXMLRet += 	'<Type>' + "E" + '</Type>'
	Else
		cXMLRet += 	'<Type>' + "S" + '</Type>'
	EndIf
	cXMLRet += 	'<MovementTypeCode>' + RTrim(SD3->D3_TM) + '</MovementTypeCode>'
	If SF5->(dbSeek(xFilial("SF5")+SD3->D3_TM))
		cXMLRet += 	'<DocumentType>' + RTrim(SF5->F5_TIPO) + '</DocumentType>'
	Else
		cXMLRet += 	'<DocumentType/>'
	EndIf
	cXMLRet += 	'<Series>' + Space(8) + '</Series>'
	cXMLRet += 	'<RegisterDateTime>' + Transform(DToS(SD3->D3_EMISSAO),"@R 9999-99-99") + '</RegisterDateTime>'
	cXMLRet += 	'<DeliveryDateTime>' + Transform(DToS(dDataBase),"@R 9999-99-99") + '</DeliveryDateTime>'
	cXMLRet += 	'<AbatementDateTime>' + Transform(DToS(dDataBase),"@R 9999-99-99") + '</AbatementDateTime>'
	
	//-- Item da movimentacao
	cXMLRet += '<ListOfStockTurnoverItem>'
	SD3->(DbSetOrder(2))
	If	SD3->(DbSeek(xFilial("SD3")+cNumDoc))
		While SD3->( !Eof() .And. SD3->D3_FILIAL + SD3->D3_DOC == xFilial("SD3")+cNumDoc )
			If cEvent == "delete" .And. Empty(AllTrim(SD3->D3_ESTORNO))
				SD3->(DbSkip())
			Endif
			
			If	(ValType(a241ISD3)=="A" .And. Ascan(a241ISD3,SD3->(Recno()))>0) .Or. ((ValType(a241ISD3)<> "A" .And. Ascan(a241ISD3,SD3->(Recno()))==0) .And.  (cEvent == "upsert" .Or. cEvent == "delete" )) 
				cXMLRet += '<StockTurnoverItem>'
				cXMLRet += 	'<Code>' + RTrim(cNumDoc) + '</Code>'
				cXMLRet += 	'<InternalId>' + cEmpAnt + '|' + RTrim(xFilial('SD3')) + '|' + RTrim(SD3->D3_DOC) + '|' + RTrim(SD3->D3_NUMSEQ) + '</InternalId>'
				cXMLRet += 	'<EmissionDate>' + Transform(DToS(SD3->D3_EMISSAO),"@R 9999-99-99") + '</EmissionDate>'
				cXMLRet += 	'<ItemCode>' + RTrim(SD3->D3_COD) + '</ItemCode>'
				cXMLRet += 	'<ItemInternalId>' + IntProExt(/*cEmpresa*/, /*cFilial*/, SD3->D3_COD, cPrdVer)[2] + '</ItemInternalId>'
				cXMLRet += 	'<ItemReferenceCode>' + RTrim(SD3->D3_COD) + '</ItemReferenceCode>'
				cXMLRet += 	'<UnitPrice>' + RTrim(cValToChar(SD3->D3_CUSTO1/SD3->D3_QUANT)) + '</UnitPrice>'
				cXMLRet += 	'<TotalPrice>' + RTrim(cValToChar(SD3->D3_CUSTO1)) + '</TotalPrice>'
				cXMLRet += 	'<Quantity>' + RTrim(cValToChar(SD3->D3_QUANT)) + '</Quantity>'
				cXMLRet += 	'<UnitOfMeasureInternalId>' + IntUndExt(/*cEmpresa*/, /*cFilial*/, SD3->D3_UM, cUndVer)[2] + '</UnitOfMeasureInternalId>'
				cXMLRet += 	'<UnitOfMeasureCode>' + RTrim(SD3->D3_UM) + '</UnitOfMeasureCode>'
				cXMLRet += 	'<WarehouseInternalId>' + IntLocExt(/*cEmpresa*/, /*cFilial*/, SD3->D3_LOCAL, cLocVer)[2] + '</WarehouseInternalId>'
				cXMLRet += 	'<WarehouseCode>' + RTrim(SD3->D3_LOCAL) + '</WarehouseCode>'
				cXMLRet += 	'<DeliveryDateTime>' + Transform(DToS(dDataBase),"@R 9999-99-99") + '</DeliveryDateTime>'
				
				If Empty(SD3->D3_CC)
					cXMLRet += 	'<CostCenterInternalId/>'
					cXMLRet += 	'<CostCenterCode/>'
				Else
					cXMLRet += 	'<CostCenterInternalId>' + IntCusExt(/*cEmpresa*/, /*cFilial*/, SD3->D3_CC, cCusVer)[2] + '</CostCenterInternalId>'
					cXMLRet += 	'<CostCenterCode>' + RTrim(SD3->D3_CC) + '</CostCenterCode>' 
				EndIf
				
				If Empty(SD3->D3_CONTA)
					cXMLRet += 	'<AccountantAcountInternalId/>'
				Else
					cXMLRet += 	'<AccountantAcountInternalId>' + cEmpAnt + '|' + RTrim(xFilial('SD3')) + '|' + RTrim(SD3->D3_CONTA) + '</AccountantAcountInternalId>'
				EndIf
				cXMLRet += 	'<MainOrderCode>' + RTrim(SD3->D3_OP) + '</MainOrderCode>'
				
				If Empty(SD3->D3_PROJPMS)
					cXMLRet += 	'<ProjectInternalId/>'
					cXMLRet += 	'<TaskInternalId/>'
				Else
					cXMLRet += 	'<ProjectInternalId>' + IntPrjExt(/*cEmpresa*/, /*cFilial*/, SD3->D3_PROJPMS, cPrjVer)[2] + '</ProjectInternalId>'
					cXMLRet += 	'<TaskInternalId>' + IntTrfExt(/*cEmpresa*/, /*cFilial*/, SD3->D3_PROJPMS, '0001', SD3->D3_TASKPMS, cTrfVer)[2] + '</TaskInternalId>'
				EndIf
				
				If !Empty(SD3->D3_NUMSA) .And. !Empty(SD3->D3_ITEMSA)
					cXMLRet += 	'<RequestItemInternalId>' + cEmpAnt + "|" + RTrim(xFilial("SD3")) + "|" + RTrim(SD3->D3_NUMSA) + "|" + RTrim(SD3->D3_ITEMSA) + '</RequestItemInternalId>'
				Else
					cXMLRet += 	'<RequestItemInternalId/>'
				Endif
				
				cXMLRet +=	'<Observation>' + " " + '</Observation>'
				cXMLRet +=	'<LotOrSerialNumber>' + RTrim(SD3->D3_LOTECTL) + '</LotOrSerialNumber>'
				
				If Empty(SD3->D3_DTVALID)
					cXMLRet +=	'<LotExpirationDate/>'
				Else
					cXMLRet +=	'<LotExpirationDate>' + Transform(DToS(SD3->D3_DTVALID),"@R 9999-99-99") + '</LotExpirationDate>'
				EndIf
				
				cXMLRet +=	'<BinLocation>' + RTrim(SD3->D3_LOCALIZ) + '</BinLocation>'
				cXMLRet +=	'<NumberSeries>' + RTrim(SD3->D3_NUMSERI) + '</NumberSeries>'
				
				SB2->(dbSeek(xFilial("SB2")+SD3->D3_COD+SD3->D3_LOCAL))
			 	If SD3->D3_TM <= "500"
					cXMLRet += 	'<TotalStock>'  + AllTrim(cValToChar(SB2->B2_QATU - MTICalPrd(SD3->(D3_FILIAL+D3_DOC+D3_COD),SD3->D3_LOCAL))) + '</TotalStock>'
				Else
					cXMLRet += 	'<TotalStock>'  + AllTrim(cValToChar(SB2->B2_QATU + MTICalPrd(SD3->(D3_FILIAL+D3_DOC+D3_COD),SD3->D3_LOCAL))) + '</TotalStock>'				
				EndIf
				
				If !Empty(SD3->D3_LOTECTL)
					If SD3->D3_TM <= "500"
						cXMLRet +=	'<LotStock>' + AllTrim(cValToChar(SaldoLote(SD3->D3_COD,SD3->D3_LOCAL,SD3->D3_LOTECTL,NIL,.T.,.T.,NIL,dDataBase)- MTICalPrd(SD3->(D3_FILIAL+D3_DOC+D3_COD),SD3->D3_LOCAL,SD3->D3_LOTECTL))) + '</LotStock>'
					Else
						cXMLRet +=	'<LotStock>' + AllTrim(cValToChar(SaldoLote(SD3->D3_COD,SD3->D3_LOCAL,SD3->D3_LOTECTL,NIL,.T.,.T.,NIL,dDataBase)+ MTICalPrd(SD3->(D3_FILIAL+D3_DOC+D3_COD),SD3->D3_LOCAL,SD3->D3_LOTECTL))) + '</LotStock>'					
					EndIf						
				EndIf
				
				If !Empty(SD3->D3_LOCALIZ)
					If SD3->D3_TM <= "500"
						cXMLRet +=	'<BinStock>' + AllTrim(cValToChar(SaldoSBF(SD3->D3_LOCAL,SD3->D3_LOCALIZ,SD3->D3_COD,NIL,SD3->D3_LOTECTL,NIL,.T.)- MTICalPrd(SD3->(D3_FILIAL+D3_DOC+D3_COD),SD3->D3_LOCAL,SD3->D3_LOTECTL,SD3->D3_LOCALIZ))) + '</BinStock>'
					Else
						cXMLRet +=	'<BinStock>' + AllTrim(cValToChar(SaldoSBF(SD3->D3_LOCAL,SD3->D3_LOCALIZ,SD3->D3_COD,NIL,SD3->D3_LOTECTL,NIL,.T.)+ MTICalPrd(SD3->(D3_FILIAL+D3_DOC+D3_COD),SD3->D3_LOCAL,SD3->D3_LOTECTL,SD3->D3_LOCALIZ))) + '</BinStock>'					
					EndIf						
				EndIf
				
				If !Empty(SD3->D3_NUMSERI)
					If SD3->D3_TM <= "500"
						cXMLRet +=	'<SeriesStock>' + AllTrim(cValToChar(SaldoSBF(SD3->D3_LOCAL,SD3->D3_LOCALIZ,SD3->D3_COD,SD3->D3_NUMSERI,SD3->D3_LOTECTL,NIL,.T.)- MTICalPrd(SD3->(D3_FILIAL+D3_DOC+D3_COD),SD3->D3_LOCAL,SD3->D3_LOTECTL,SD3->D3_LOCALIZ,SD3->D3_NUMSERI))) + '</SeriesStock>'
					Else
						cXMLRet +=	'<SeriesStock>' + AllTrim(cValToChar(SaldoSBF(SD3->D3_LOCAL,SD3->D3_LOCALIZ,SD3->D3_COD,SD3->D3_NUMSERI,SD3->D3_LOTECTL,NIL,.T.)+ MTICalPrd(SD3->(D3_FILIAL+D3_DOC+D3_COD),SD3->D3_LOCAL,SD3->D3_LOTECTL,SD3->D3_LOCALIZ,SD3->D3_NUMSERI))) + '</SeriesStock>'
					EndIf								
				EndIf	

				If IsIntegTop() //Possui integração com o RM Solum
					aRateio := RatEst(SD3->D3_FILIAL + SD3->D3_COD + SD3->D3_LOCAL + DTOS(SD3->D3_EMISSAO) + SD3->D3_NUMSEQ)

					cXMLRet +=	'<ListOfApportionStockTurnoverItem>'
					//-- Rateio da movimentação
					For nCont := 1 To Len(aRateio)
						cXMLRet +=	'<ApportionStockTurnoverItem>'
						cXMLRet +=		'<InternalId>' + cEmpAnt + '|' + RTrim(xFilial('SD3')) + '|' + RTrim(cNumDoc) + '|' + RTrim(SD3->D3_NUMSEQ)+ '|' + RTrim(cValToChar(nCont)) + '</InternalId>'
						cXMLRet +=		'<DepartamentCode/>'
						cXMLRet +=		'<DepartamentInternalId/>'
						cXMLRet +=		'<CostCenterInternalId>' + IntCusExt(/*cEmpresa*/, /*cFilial*/, aRateio[nCont][1])[2] + '</CostCenterInternalId>'
						cXMLRet +=		'<AccountantAcountInternalId>' + RTrim(aRateio[nCont][2]) + '</AccountantAcountInternalId>'
						cXMLRet +=		'<ProjectInternalId>' + IIf(!Empty(aRateio[nCont][6]), IntPrjExt(/*cEmpresa*/, /*cFilial*/, aRateio[nCont][6])[2], '') + '</ProjectInternalId>'
						cXMLRet +=		'<SubProjectInternalId/>'
						cXMLRet +=		'<TaskInternalId>' + IIf(!Empty(aRateio[nCont][7]), IntTrfExt(/*cEmpresa*/, /*cFilial*/, aRateio[nCont][6], '0001', aRateio[nCont][7])[2], '')  + '</TaskInternalId>'
						cXMLRet +=		'<Value>' + RTrim(cValToChar(0.00)) + '</Value>'
						cXMLRet +=		'<Percentual>' + RTrim(cValToChar(aRateio[nCont][5])) + '</Percentual>'
						cXMLRet +=		'<Quantity>' + RTrim(cValToChar(aRateio[nCont][8])) + '</Quantity>'
						cXMLRet +=		'<Observation/>'
						cXMLRet +=	'</ApportionStockTurnoverItem>'
					Next nCont

					cXMLRet +=	'</ListOfApportionStockTurnoverItem>'
				EndIf

				cXMLRet += '</StockTurnoverItem>'
			EndIf
			SD3->(DbSkip())
		EndDo
	EndIf
	cXMLRet += '</ListOfStockTurnoverItem>'
	cXMLRet += '</BusinessContent>'
EndIf
RestArea(aAreaSD3)
RestArea(aArea)

AdpLogEAI(5, "MATI241", cXmlRet, lRet)

Return { lRet, cXMLRet }
	
//-------------------------------------------------------------------
/*/{Protheus.doc} MTICalPrd()
Soma a quantidade de produtos iguais do mesmo lote ou endereço
para considerar no calculo do saldo anterior
@author Leonardo Quintania
@since 11/12/2013
@version 1.0
@return NIL
/*/
//-------------------------------------------------------------------
Static Function MTICalPrd(cChave,cArmazem,cLote,cEndereco,cNumSerie)
Local nRet			:= 0
Local aRestSD3		:= SD3->(GetArea())

Default cLote		:= ""
Default cEndereco	:= ""
Default cNumSerie	:= ""

SD3->(DbSetOrder(2))
If	SD3->(DbSeek(cChave))
	While SD3->(!EOF()) .And. SD3->(D3_FILIAL+D3_DOC+D3_COD) == cChave
		If cArmazem == SD3->D3_LOCAL
			If Empty(cLote+cEndereco+cNumSerie) .Or. SD3->D3_LOTECTL == cLote .Or. SD3->D3_LOCALIZ == cEndereco .Or. SD3->D3_NUMSERI == cNumSerie
				nRet+=	SD3->D3_QUANT
			EndIf
		Endif
		SD3->(DbSkip())
	EndDo
EndIf
SD3->(RestArea(aRestSD3))

Return nRet

//-------------------------------------------------------------------
/*/{Protheus.doc} MTICalPrd()
Soma a quantidade de produtos iguais do mesmo lote ou endereço
para considerar no calculo do saldo anterior
@author Leonardo Quintania
@since 11/12/2013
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
/*/{Protheus.doc} RatEst
Recebe a chave de busca da movimentação de estoque e monta o rateio

@author  Leandro Luiz da Cruz
@version P11
@since   19/03/2013

@return aResult
/*/
//-------------------------------------------------------------------
Static Function RatEst(chaveSD3)
   Local aResult  := {}
   Local aPrjtTrf := {}
   Local aCntrCst := {}
   Local nI       := 0
   Local aAreaAFI := AFI->(GetArea())

   AFI->(dbSetOrder(2))//AFI_FILIAL + AFI_COD + AFI_LOCAL + DTOS(AFI_EMISSA) + AFI_NUMSEQ + AFI_PROJET + AFI_REVISA + AFI_TAREFA

   //Povoa o array de Projeto
   If AFI->(dbSeek(chaveSD3))
      While !AFI->(Eof()) .And. chaveSD3 == AFI->AFI_FILIAL + AFI->AFI_COD + AFI->AFI_LOCAL + DTOS(AFI->AFI_EMISSA) + AFI->AFI_NUMSEQ
         aAdd(aPrjtTrf, Array(4))
         nI++
         aPrjtTrf[nI][1] := AFI->AFI_PROJET
         aPrjtTrf[nI][2] := AFI->AFI_REVISA
         aPrjtTrf[nI][3] := AFI->AFI_TAREFA
         aPrjtTrf[nI][4] := AFI->AFI_QUANT
         AFI->(dbSkip())
      EndDo
   EndIf

   If Len(aPrjtTrf) > 0
      aAdd(aCntrCst, {SD3->D3_CC, SD3->D3_CONTA, SD3->D3_ITEMCTA, SD3->D3_CLVL, 100})

      aResult := IntRatPrjCC(aCntrCst, aPrjtTrf)
   EndIf

   RestArea(aAreaAFI)
Return aResult