#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWADAPTEREAI.CH"
#INCLUDE "MATI430.CH"
#INCLUDE "TBICONN.CH"
#INCLUDE "TBICODE.ch"
#INCLUDE "TOPCONN.CH"
 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³IntegDef  ºAutor  ³ Alan S. R. Oliveira  º Data ³  07/03/18   º±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
±±º Desc.    ³ Funcao de integracao com o adapter EAI para recebimento e    º±±
±±º          ³ envio de informações de Reserva de Protdutos (ItemReserve)   º±±
±±º          ³ utilizando o conceito de mensagem unica.                     º±±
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
±±º Uso      ³ MATA430                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/   

Function LOJI704(cXML,nTypeTrans,cTypeMessage)
	Local lRet     	:= .T.
	Local cXMLRet  	:= ""
	Local cError	:= ""
	Local cWarning 	:= ""
	Local aRet		:= {}

	Private oXmlA704		:= Nil
	Private nCountA430		:= 0
	Private lMsErroAuto		:= .F.
	Private lAutoErrNoFile	:= .T.

	If nTypeTrans == TRANS_RECEIVE
		
		If cTypeMessage == EAI_MESSAGE_BUSINESS .OR. cTypeMessage == EAI_MESSAGE_RESPONSE
			oXmlA704 := XmlParser(cXml, "_", @cError, @cWarning)
	
			If oXmlA704 <> Nil .And. Empty(cError) .And. Empty(cWarning)
				// Versão da mensagem
				If Type("oXmlA704:_TOTVSMessage:_MessageInformation:_version:Text") != "U" .Or. !Empty(oXmlA704:_TOTVSMessage:_MessageInformation:_version:Text)
					cVersao := StrTokArr(oXmlA704:_TOTVSMessage:_MessageInformation:_version:Text, ".")[1]
				Else
					lRet    := .F.
					cXmlRet := STR0008 //"Versão da mensagem não informada!"//@@
				EndIf
			Else
				lRet := .F.
				cXMLRet := STR0001 //"Falha ao manipular o XML"
			EndIf
			
			IF lRet
				If cVersao == "1"
					aRet := v1000(cXml, nTypeTrans, cTypeMessage)
				Else
					lRet    := .F.
					cXmlRet := STR0005 //"A versão da mensagem informada não foi implementada!" //@@
				EndIf
			EndIf
	         
		ElseIf   cTypeMessage == EAI_MESSAGE_WHOIS
			aRet := v1000(cXml, nTypeTrans, cTypeMessage, oXmlA704)
		EndIf
		
	ElseIf nTypeTrans == TRANS_SEND
		dbSelectArea('XX4')
		aAreaXX4 := XX4->(GetArea())

		XX4->(dbSetOrder(1))
		IF XX4->(dbSeek(Xfilial('XX4') + PADR('LOJA704', Len(XX4_ROTINA)) + PADR('ITEMRESERVE', Len(XX4_MODEL))))
			If Empty(XX4->XX4_SNDVER)
				lRet    := .F.
				cXmlRet := STR0006 //"Versão não informada no cadastro do adapter." //@@
				Return {lRet, cXmlRet}
			Else
				cVersao := StrTokArr(XX4->XX4_SNDVER, ".")[1]
			EndIf
		Else
			lRet    := .F.
			cXmlRet := STR0007 //"Adapter não encontrado!"//@@
		EndIf

		If lRet
			If cVersao == "1"
				aRet := v1000(cXml, nTypeTrans, cTypeMessage)
			Else
				lRet    := .F.
				cXmlRet := STR0005 //"A versão da mensagem informada não foi implementada!"//@@
			EndIf
		EndIf

		RestArea(aAreaXX4)
	EndIf
	
	If lRet
		lRet    := aRet[1]
		cXMLRet := aRet[2]
	EndIf

Return {lRet,cXMLRet,"ITEMRESERVE"}

//-------------------------------------------------------------------
/*/{Protheus.doc} v1000
 Funcao de integracao com o adapter EAI para recebimento e envio de informações de Reserva de Produtos(SC0)
utilizando o conceito de mensagem unica. para Versão 1.000

@since 07/03/2018	
@version P12
@param	cTipoProd	- TYPE CHAR - tipo do produto selecionado
@return aDados		- ARRAY com os campos da tabela SX5, conforme 
					  sequência física do DB
/*/
//-------------------------------------------------------------------
Static Function v1000( cXML, nTypeTrans, cTypeMessage )
	Local dReserve      := CTOD("  /  /  ")
	Local dReservevld   := CTOD("  /  /  ")
	Local cLogErro		:= ""
	Local cXMLRet		:= ""
	Local cError		:= ""
	Local cWarning		:= ""
	Local cDocument 	:= ""
	Local cFornCli		:= ""
	Local cLojaFC		:= ""
	Local cEvent		:= ""
	Local cValInt		:= ""
	Local cMarca		:= ""
	Local cRequester    := ""
	Local cFilResp		:= ""
	Local cInternalId	:= ""
	Local cProd			:= ""
	Local cLocal 		:= ""
	Local cLote			:= ""
	Local cSubLote		:= ""
	Local cSerie		:= ""
	Local cLocaliz		:= ""
	Local cObs			:= ""
	Local cFilRes		:= ""
	Local cResult		:= ""
	Local cFilback      := ""
	Local cCompany		:= ""
	Local aDocument		:= {}
	Local aCab			:= {}
	Local aItens		:= {}
	Local aItem			:= {}
	Local aErroAuto		:= {}
	Local aDocReserv	:= {}
	Local aFiliais		:= {} //Filiais onde terão reserva
	Local aIteRes		:= {} //Itens da Reseserva na Filial
	Local aItFil 		:= {} //Array com os Itens que serão processados pelo ExecAuto.
	Local AitIndex		:= {} //Array auxiliar para tratamento de indice.
	Local aResult 		:= {}
	Local aProd			:= {}
	Local aC0Qtd		:= TamSx3("C0_QUANT")
	Local cPrdVer		:= RTrim(PmsMsgUVer('ITEM','MATA010M')) //Versão do Produto
	Local nCount		:= 0
	Local nX			:= 0
	Local nSC0Qtd		:= 0
	Local nSC0Qtori		:= 0
	Local lAlter		:= .F.
	Local lRet			:= .T.
	Local lDeleta 		:= .F.
	
	Private nOpcx		:= 1//inclusao - 2//alteracao 3//exclusao
	Private lMsErroAuto := .F.
	Private aSaveSC0	:= SC0->(GetArea())
	Private aSave		:= GetArea()
	Private cTipo		:= ""
	Private cDocRes		:= ""
	
	
	
	If nTypeTrans == TRANS_RECEIVE
		If cTypeMessage == EAI_MESSAGE_BUSINESS
			
			If lRet
				If Type("oXmlA704:_TotvsMessage:_MessageInformation:_Product:_Name:Text") <> "U" .AND. !Empty(oXmlA704:_TotvsMessage:_MessageInformation:_Product:_Name:Text)
					cMarca :=  oXmlA704:_TotvsMessage:_MessageInformation:_Product:_Name:Text
				Else
					lRet    := .F.
					cXMLRet := STR0010//"Marca nao integrada ao Protheus, verificar a marca da integracao"
				EndIf
			Endif
			
			If Type("oXmlA704:_TOTVSMessage:_BusinessMessage:_BusinessContent:_InternalID:Text") <> "U" .AND. !Empty(oXmlA704:_TOTVSMessage:_BusinessMessage:_BusinessContent:_InternalID:Text)
					cInternalID := oXmlA704:_TOTVSMessage:_BusinessMessage:_BusinessContent:_InternalID:Text
			Endif
			
			If Type("oXmlA704:_TOTVSMessage:_BusinessMessage:_BusinessContent:_CompanyID:Text") <> "U" .AND. !Empty(oXmlA704:_TOTVSMessage:_BusinessMessage:_BusinessContent:_CompanyID:Text)
				cCompany := oXmlA704:_TOTVSMessage:_BusinessMessage:_BusinessContent:_CompanyID:Text
			Endif
			
			SC0->( dbSetOrder( 1 ) )
			LjGrvLog("LOJI704","MONTAGEM CABEÇALHO","")
			IF lRet		
				If Type("oXmlA704:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ReserveType:Text") <> "U" .AND. !Empty(oXmlA704:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ReserveType:Text)
					cTipo := PADR(oXmlA704:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ReserveType:Text, TamSX3("C0_TIPO")[1])
					
					If cTipo $ ("VD|CL|PD|LB|NF|LJ")
						Aadd( aCab, { "C0_TIPO",   cTipo,  Nil })
					Else
						lRet    := .F.
						cXMLRet := STR0012//"Tipo de Reserva não esta na Lista das Possíveis: VD-Vendedor| CL-Cliente| PD-Pedido| LB-Liberação |NF-Nota Fiscal| LJ-Loja"
					Endif
				Else
					lRet    := .F.
					cXMLRet := STR0011//"Tipo de Reserva não informado."				
				EndIf
			Endif
			
			If lRet
				If Type("oXmlA704:_TOTVSMessage:_BusinessMessage:_BusinessContent:_DocumentReserve:Text") <> "U" .AND. !Empty(oXmlA704:_TOTVSMessage:_BusinessMessage:_BusinessContent:_DocumentReserve:Text)
					cDocRes := PADR( oXmlA704:_TOTVSMessage:_BusinessMessage:_BusinessContent:_DocumentReserve:Text, TamSX3("C0_DOCRES")[1])
					Aadd( aCab, { "C0_DOCRES", cDocRes , Nil })
				Else
					lRet    := .F.
					cXMLRet := STR0013//"Documento responsável pela reserva não informado."
				EndIf
			Endif
			
			If lRet
				If Type("oXmlA704:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Requester:Text") <> "U" .AND. !Empty(oXmlA704:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Requester:Text)
					cRequester := Padr(oXmlA704:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Requester:Text,TamSx3("C0_SOLICIT")[1])
					Aadd( aCab, { "C0_SOLICIT", cRequester , Nil })
				Else
					lRet    := .F.
					cXMLRet := STR0014//"Nome do Solicitante da Reserva não informado."
				EndIf
			Endif
			
			If lRet
				If Type("oXmlA704:_TOTVSMessage:_BusinessMessage:_BusinessContent:_RequestBranch:Text") <> "U" .AND. !Empty(oXmlA704:_TOTVSMessage:_BusinessMessage:_BusinessContent:_RequestBranch:Text)
					
					cFilResp:= FWEAIEMPFIL( cCompany, oXmlA704:_TOTVSMessage:_BusinessMessage:_BusinessContent:_RequestBranch:Text, cMarca )[2] 
					If !Empty(cFilResp) 
						Aadd( aCab, { "C0_FILRES", cFilResp , Nil })
					Else
						lRet    := .F.
						cXMLRet := "Filial Responsavel pela Reserva não existe no De/Para - Protheus."
					Endif
				Else
					lRet    := .F.
					cXMLRet := STR0015//"Filial responsável pela Reserva não informada."					
				EndIf
			Endif

			If lRet
				If Type("oXmlA704:_TOTVSMessage:_BusinessMessage:_BusinessEvent:_Event:Text") <> "U" .And. !Empty(oXmlA704:_TOTVSMessage:_BusinessMessage:_BusinessEvent:_Event:Text)
					If AllTrim(Upper(oXmlA704:_TOTVSMessage:_BusinessMessage:_BusinessEvent:_Event:Text)) == "DELETE"
						cResult:= CFGA070Int(cMarca, "SC0", "C0_DOCRES", cInternalID)
						If Empty(cResult)
							lRet    := .F.
							cXMLRet := STR0021 //#"Evento incorreto, para exclusao é necessário informar o ID de uma reserva já processada pelo Protheus."
						Else
							nOpcx   := 3
							aResult := Separa(cResult, "|")													
							If !ValType(aResult) == "A" .And. Len(aResult) > 0
								lRet    := .F.
								cXMLRet := STR0022 //#"ID da Reservão não localizado na tabela De/Para"
							Endif
						Endif 
					Elseif AllTrim(Upper(oXmlA704:_TOTVSMessage:_BusinessMessage:_BusinessEvent:_Event:Text)) == "UPSERT"
						cResult:= CFGA070Int(cMarca, "SC0", "C0_DOCRES", cInternalID)
						LjGrvLog(Nil, "Retorno da função CFGA070Int (DE/PARA) C0_DOCRES", cResult)
						aResult := Separa(cResult, "|")													
						If ValType(aResult) == "A" .And. Len(aResult) > 0 
							nOpcx := 2 //Update
						Else	
							nOpcx := 1 //Inclusão
						Endif
						LjGrvLog(Nil, "Conteudo da variavel nOpcx (Legenda: 1=Inclusao; 2=Alteracao; 3=Exclusao)", nOpcx)
					Else
						lRet    := .F.
						cXMLRet := STR0023 //#"Evento Informado incorreto, apenas as Opções de Upsert ou Delete estão disponíveis."
					EndIf
				Else
					lRet    := .F.
					cXMLRet := STR0024 //#"Evento nao informado!"
				EndIf
			EndIf
			
			If lRet
					
				If Type("oXmlA704:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ReserveItemType:_Item") <> "U"
						
					If ValType(oXmlA704:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ReserveItemType:_Item) <> "A"
						XmlNode2Arr(oXmlA704:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ReserveItemType:_Item, "_Item")
					EndIf
				
					If Len(oXmlA704:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ReserveItemType:_Item) < 1
						lRet    := .F.
						cXMLRet := STR0016//"Não foram informados Itens para Reserva."
					Endif
					
					If lRet
						For nCount:= 1 To Len(oXmlA704:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ReserveItemType:_Item)
							LjGrvLog("LOJI704","MONTAGEM ITENS","")
							If Type("oXmlA704:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ReserveItemType:_Item["+Str(nCount)+"]:_ItemInternalId:Text") <> "U"
		
								aProd := IntProInt(oXmlA704:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ReserveItemType:_Item[nCount]:_ItemInternalId:Text, cMarca)
							
								If aProd[1]
									If Len(aProd[2]) > 1
										cProd := Padr(aProd[2][3], TamSx3("C0_PRODUTO")[1])
									Else
										lRet    := .F.
										cXMLRet := "Produto: "+ Alltrim(oXmlA704:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ReserveItemType:_Item[nCount]:_ItemInternalId:Text) +" não configurado"+;
										           "corretamento no cadastro De / Para. - XXF_INTVAL - Empresa | Filial | Codigo produto"
									Endif  	
								Else
									If Type("oXmlA704:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ReserveItemType:_Item["+Str(nCount)+"]:_ItemCode:Text") <> "U" 
										cProd := Padr(oXmlA704:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ReserveItemType:_Item[nCount]:_ItemCode:Text, TamSx3("C0_PRODUTO")[1])
										DbSelectArea("SB1")
										SB1->(dBSetOrder(1))
										If !SB1->(dBSeek(XfILIAL("SB1")+cProd))
											cProd := ""
										Endif
									Endif
								Endif
							EndIf
							
							If !Empty(cProd)
								Aadd(aItem, {"C0_PRODUTO", cProd, Nil }) 
							Else
								lRet    := .F.
								cXMLRet := STR0017//"O produto não informado, ou código não foi integrado."
								Exit
							Endif
							
							If lRet					
								If Type("oXmlA704:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ReserveItemType:_Item["+Str(nCount)+"]:_WarehouseInternalId:Text") <> "U"
									cLocal := ""
									If Empty(cLocal)
										If Type("oXmlA704:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ReserveItemType:_Item["+Str(nCount)+"]:_WarehouseCode:Text") <> "U"
											cLocal := Padr(oXmlA704:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ReserveItemType:_Item[nCount]:_WareHouseCode:Text,TamSx3("C0_LOCAL")[1])
										Endif
									Endif
								 	
								 	If !Empty(cLocal)   
										Aadd(aItem, {"C0_LOCAL", cLocal, Nil } )
									Else
										lRet    := .F.
										cXMLRet := STR0018//"Armazém não informado ou código não foi integrado."
										Exit
									Endif
								EndIf
							Endif
							
							If lRet
								If Type("oXmlA704:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ReserveItemType:_Item["+Str(nCount)+"]:_Quantity") <> "U"
									nSC0Qtd := Val(StrTran(oXmlA704:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ReserveItemType:_Item[nCount]:_Quantity:Text,",",".") )
									
									If nSC0Qtd > 0 
										Aadd(aItem, {"C0_QUANT", nSC0Qtd   ,  Nil })
									Else
										lRet    := .F.
										cXMLRet := STR0019//"Quantidade informada para Reserva precisa ser maior que Zero."
										Exit
									Endif
								Else
									lRet    := .F.
									cXMLRet := STR0020//"A TAG Quantity não foi informada e ela é obrigatória.
									Exit
								EndIf
							Endif
							
							If Type("oXmlA704:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ReserveItemType:_Item["+Str(nCount)+"]:_ReserveExpiration") <> "U"
								dReservevld := CTOD(SubStr(oXmlA704:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ReserveItemType:_Item[nCount]:_ReserveExpiration:Text, 9, 2 ) + '/'+;
											   		SubStr(oXmlA704:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ReserveItemType:_Item[nCount]:_ReserveExpiration:Text, 6, 2 ) + '/'+;
											   		SubStr(oXmlA704:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ReserveItemType:_Item[nCount]:_ReserveExpiration:Text, 1, 4 ) )
							Else	
								dReservevld := dDataBase
							EndIf
							
							Aadd(aItem, {"C0_VALIDA", dReservevld   ,  Nil })
							
							If Type("oXmlA704:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ReserveItemType:_Item["+Str(nCount)+"]:_IssueDateReserve") <> "U"
								dReserve := CTOD(SubStr(oXmlA704:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ReserveItemType:_Item[nCount]:_IssueDateReserve:Text, 9, 2 ) + '/'+;
											   	 SubStr(oXmlA704:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ReserveItemType:_Item[nCount]:_IssueDateReserve:Text, 6, 2 ) + '/'+;
											   	 SubStr(oXmlA704:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ReserveItemType:_Item[nCount]:_IssueDateReserve:Text, 1, 4 ) )
							Else
								dReserve := dDataBase
							EndIf
							
							Aadd(aItem, {"C0_EMISSAO", dReserve   ,  Nil })
							
							If Type("oXmlA704:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ReserveItemType:_Item["+Str(nCount)+"]:_LotNumber") <> "U"
								cLote := Padr(oXmlA704:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ReserveItemType:_Item[nCount]:_LotNumber:Text,TamSx3("C0_LOTECTL")[1])
							Else
								cLote := ""
							EndIf
							
							Aadd(aItem, {"C0_LOTECTL", cLote   ,  Nil })
		
							If Type("oXmlA704:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ReserveItemType:_Item["+Str(nCount)+"]:_SubLotNumber") <> "U"
								cSubLote := Padr(oXmlA704:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ReserveItemType:_Item[nCount]:_SubLotNumber:Text,TamSx3("C0_NUMLOTE")[1])
							Else
								cSubLote := ""
							EndIf
							
							Aadd(aItem, {"C0_NUMLOTE", cSubLote   ,  Nil })
							
							If Type("oXmlA704:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ReserveItemType:_Item["+Str(nCount)+"]:_SeriesItem") <> "U"
								cSerie := Padr(oXmlA704:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ReserveItemType:_Item[nCount]:_SeriesItem:Text,TamSx3("C0_NUMSERI")[1])
							Else
								cSerie := ""
							EndIf
							
							Aadd(aItem, {"C0_NUMSERI", cSerie   ,  Nil })
							
							If Type("oXmlA704:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ReserveItemType:_Item["+Str(nCount)+"]:_AddressingItem") <> "U"
								cLocaliz := Padr(oXmlA704:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ReserveItemType:_Item[nCount]:_AddressingItem:Text,TamSx3("C0_LOCALIZ")[1])
							Else
								cLocaliz := ""
							EndIf
							
							Aadd(aItem, {"C0_LOCALIZ", cLocaliz   ,  Nil })
							
							If Type("oXmlA704:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ReserveItemType:_Item["+Str(nCount)+"]:_NoteReserveItem") <> "U"
								cObs := Padr(oXmlA704:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ReserveItemType:_Item[nCount]:_NoteReserveItem:Text,TamSx3("C0_OBS")[1])
							Else
								cObs := ""
							EndIf
		
							Aadd(aItem, {"C0_OBS", cObs   ,  Nil })
							
							If Type("oXmlA704:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ReserveItemType:_Item["+Str(nCount)+"]:_ReserveBranch") <> "U" .AND.;
							   !Empty(oXmlA704:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ReserveItemType:_Item[nCount]:_ReserveBranch:Text)
							   
							   	cFilRes:= FWEAIEMPFIL( cCompany, oXmlA704:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ReserveItemType:_Item[nCount]:_ReserveBranch:Text, cMarca )[2] 
								If !Empty(cFilRes) 
									Aadd( aItem, { "C0_FILIAL", cFilRes , Nil })
								Else
									lRet    := .F.
									cXMLRet := "Filial onde será Reservado o Produto não existe no De/Para - Protheus."
								Endif
							Else
									lRet    := .F.
									cXMLRet := "A TAG ReserveBranch não foi informada e ela é obrigatória."
									Exit
							EndIf

							aAdd(aItens,aItem )
							
							If AScan( AitIndex,{|x| x[1] == cFilRes+cProd} ) == 0 
								
								aadd(AitIndex, {cFilRes+cProd,;
												cProd+cLote+cSubLote+cSerie+cLocaliz} )
								
								If Len(aItFil) == 0	.OR. AScan( aItFil,{|x| x[1] == cFilRes } ) == 0			
									aadd(aItFil,{cFilRes, aItens } )
								Else
									aadd(aItFil[AScan( aItFil,{|x| x[1] == cFilRes } )][2],aClone(aItens[1])) 
								Endif
								
							Else
								If AScan( AitIndex,{|x| x[2] == cProd+cLote+cSubLote+cSerie+cLocaliz} ) == 0
									//Como estamos utilizando um array multi-dimensional para facilitar no desmembramento
									//das filiais, nos casos onde faço uma adição no segundo nível do array preciso
									//efetuar um clone para reduzir um nível, senão ao incluir no Array de Itens da
									//Filial é criada uma nova dimensão.
									//aadd(aItFil[AScan( aItFil,{|x| x[1] == cFilRes } )][2][Len(aItFil[AScan( aItFil,{|x| x[1] == cFilRes } )][2][2])+1],Aclone(aItens[1]) )
									aadd(AitIndex, {cFilRes+cProd,;
												cProd+cLote+cSubLote+cSerie+cLocaliz} )
												
									aadd(aItFil[AScan( aItFil,{|x| x[1] == cFilRes } )],aItens) 
									
								Else
									lRet    := .F.
									cXMLRet := "Não é possível reservar o mesmo produto mais de 1 vez."
									Exit
								Endif
							Endif
						
							aItem 		:= {}
							aItens		:= {}
							cProd		:= ""
							cLocal 		:= ""
							dReserve    := CTOD("  /  /  ")
							dReservevld := CTOD("  /  /  ")
							cLote		:= ""
							cSubLote	:= ""
							cSerie		:= ""
							cLocaliz	:= ""
							cObs		:= ""
							cFilRes		:= ""
						Next nCount
					Endif
				Endif
			Endif
			
			
			If lRet
				lRet := EAI704RES(aCab,aITfil,aResult,@cXMLRet,CINTERNALID,cDocRes)
			Endif
			
		ElseIf cTypeMessage == EAI_MESSAGE_RESPONSE

			cXmlRet := "EAI_MESSAGE_RESPONSE - NAO IMPLEMENTADO"

		//WhoIs Message
		ElseIf   cTypeMessage == EAI_MESSAGE_WHOIS
			cXMLRet := '1.000'
		EndIf
	ElseIf nTypeTrans == TRANS_SEND
		cXmlRet := "TRANS_SEND - NAO IMPLEMENTADO"
	EndIf
	
	RestArea(aSaveSC0)
	RestArea(aSave)
Return { lRet, cXMLRet,"ITEMRESERVE"}


//-------------------------------------------------------------------
/*/{Protheus.doc} ReserEai
 Funcao de retorno dos números de Reservas Gerados após a Integracao
@since 13/03/2018	
@version P12
@param	cTipoProd	- TYPE CHAR - tipo do produto selecionado
@return aDados		- ARRAY com os campos da tabela SX5, conforme 
					  sequência física do DB
/*/
//-------------------------------------------------------------------

Function ReserEai(cEmp, cFil,cReser)

Local aRet 	 := {}
Local cWhere := ""
Local cAliasTmp 	:= GetNextAlias() //Alias temporario

//Condicional para a query		
cWhere := "%"
cWhere += " C0_FILIAL      = '" + cFil + "'"
cWhere += " AND C0_DOCRES  = '" + cReser + "'"
cWhere += " AND D_E_L_E_T_ = ' '"
cWhere += "%"
		
//Executa a query
BeginSql alias cAliasTmp
	SELECT 
		C0_FILIAL, C0_NUM, COUNT(C0_NUM) QTDITEM
	FROM %table:SC0% (NOLOCK)
		WHERE %exp:cWhere%
	GROUP BY
		C0_FILIAL, C0_NUM
EndSql
		
(cAliasTmp)->(dbGoTop()) //Posiciona no inicio do arquivo temporario

Do While !(cAliasTmp)->(Eof())
	aAdd(aRet,{	(cAliasTmp)->C0_FILIAL,;
				(cAliasTmp)->C0_NUM,;
				(cAliasTmp)->QTDITEM} )
	(cAliasTmp)->(dbSkip()) 
Enddo

If Empty(aRet)
	aAdd(aRet,{	"",;
				"",;
				0} )
Endif
Return aRet



//-------------------------------------------------------------------
/*/{Protheus.doc} VerifItem
 Funcao de retorno a Incidência ou não do Item na Reserva
@since 13/03/2018	
@version P12
@param	cTipoProd	- TYPE CHAR - tipo do produto selecionado
@return aDados		- ARRAY com os campos da tabela SX5, conforme 
					  sequência física do DB
/*/
//-------------------------------------------------------------------

Function VerifItem(cEmp, cFil,cReser,cProd,cLote,cSubLote,cSerie,cLocali)

Local lRet 	 	:= .F.
Local cWhere 	:= ""
Local cAliasTmp := GetNextAlias() //Alias temporario

//Condicional para a query		
cWhere := "%"
cWhere += "     C0_FILRES  = '" + cFil 	 + "' "
cWhere += " AND C0_DOCRES  = '" + cReser + "' "
cWhere += " AND C0_PRODUTO = '" + cProd  +"' "
cWhere += " AND C0_LOTECTL = '" +cLote	 +"' "
cWhere += " AND C0_NUMLOTE = '" +cSubLote+"' "
cWhere += " AND C0_LOCALIZ = '" +cLocali +"' "
cWhere += " AND C0_NUMSERI = '" +cSerie	 +"' "
cWhere += " AND D_E_L_E_T_ = ' '"
cWhere += "%"
		
//Executa a query
BeginSql alias cAliasTmp
	SELECT DISTINCT  
		C0_FILIAL, C0_NUM
	FROM %table:SC0%
		WHERE %exp:cWhere%
EndSql
		
(cAliasTmp)->(dbGoTop()) //Posiciona no inicio do arquivo temporario
Do While !(cAliasTmp)->(Eof())
	lRet := .T. 
	(cAliasTmp)->(DbSkip())
Enddo

Return lRet

Function EAI704RES(aCab, aITfil,aResult,cXMLRet,CINTERNALID,cDocRes)

Local lRet 		:= .F.
Local cLogErro	:= ""
Local nCount		:= 0
Local nX			:= 0
Local nZ			:= 0
Local lAlter		:= .F.
Local lRet			:= .T.
Local lDeleta 		:= .F.
Local aItensNew		:= {}
Local aCabexc		:= {}
Local cReserve		:= ""
Private lMsErroAuto := .F.

cFilback := cFilAnt
nOpcBack := nOpcx
			
BEGIN TRANSACTION
	
	//Efetuo a Exclusão de Todos os Itens Antes 
	//de continuar o processo.
	If !nOpcx == 1
		LjGrvLog("LOJI704","EFETUA EXCLUSAO DAS RESERVAS - RESERVA RESP: "+cDocRes)
		lj704delet(cDocRes,@cXMLRet)
	Endif
	
	//Como Realizei a exclusão antes não é necessario 
	//passar por este processo.
	If nOpcBack != 3
		For nX:=1 To Len(aITfil)
			LjGrvLog("LOJI704","INICIA PROCESSAMENTO DAS RESERVSAS"+cDocRes)
			For nCount:=2 To Len(aITfil[nX])
				aItens   := AClone(aITfil[nX][nCount])
				cFilAnt	 := aITfil[nX][1]
				aCabexc  := aClone(aCab)
			
				cReserve := LOJA704(aCabexc, aItens, nOpcx,@cXMLRet)	
				If Empty(cReserve) .and. nOpcx == 1
					Return .F.
				Endif
			Next nCount
		Next nX
	Endif
	
cFilAnt := cFilback		
nOpcx   := nOpcBack
lRet	:= .T.  

END TRANSACTION
				
// Monta xml com status do processamento da rotina automatica OK.
cXMLRet := "<ListOfInternalId>"
cXMLRet +=    "<InternalId>"
cXMLRet +=       "<Name>ItemReserveInternalId</Name>"
cXMLRet +=       "<Origin>"+cInternalID+ "</Origin>"
cXMLRet +=       "<Destination>"+ cEmpAnt + "|" + xFilial('SC0') + "|" + cDocRes +"</Destination>"
cXMLRet +=    "</InternalId>"
cXMLRet += "</ListOfInternalId>" 							
										
//Grava Registro na Tabela De/Para.
//Registro de Update não Deve Ser Modificado.
if nOpcx == 3 //-->Exclusao
	lDeleta := .T.
Endif

If nOpcx <> 2
	CFGA070Mnt(	oXmlA704:_TotvsMessage:_MessageInformation:_Product:_Name:Text,;
				'SC0',;
				'C0_DOCRES',;
				cInternalID,;
				cEmpAnt + "|"+ xFilial('SC0') + "|" + cDocRes +"|"+ cTipo,;
				lDeleta)
Endif

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} ReserItEai
 Funcao de retorno das Reservas por produto gerados após a Integracao
@since 05/04/2018	
@version P12
@param	cFil	 - Filial da reserva
@param	cReserv	 - Documento da reserva
@param	cProduto - Codigo do produto reservado
@return aRet	 - Filial, código e quantidade da reserva 					  
/*/
//-------------------------------------------------------------------

Function ReserItEai(cFil, cReser, cProduto, cLote, cSubLote, cLocaliz, cNumseri)

Local aRet 	 	:= {}
Local cWhere 	:= ""
Local cAliasTmp := GetNextAlias() //Alias temporario

Default cReser   := ""
Default cProduto := ""
Default cLote	 := ""
Default cSubLote := ""
Default cLocaliz := ""
Default cNumseri := ""


//Condicional para a query		
cWhere := "%"	
cWhere += " C0_DOCRES 	   = '" + cReser   + "'"
cWhere += " AND C0_PRODUTO = '" + cProduto + "'"
cWhere += " AND C0_LOTECTL = '" + cLote    + "'"
cWhere += " AND C0_NUMLOTE = '" + cSubLote + "'"
cWhere += " AND C0_LOCALIZ = '" + cLocaliz + "'"
cWhere += " AND C0_NUMSERI = '" + cNumseri + "'"

If ValType(cFil) <> "U"
	cWhere += " AND C0_FILIAL = '" + cFil + "'"
EndIf
cWhere += " AND D_E_L_E_T_ = ' '"
cWhere += "%"
		
//Executa a query
BeginSql alias cAliasTmp
	SELECT 
		C0_FILIAL, C0_NUM, C0_QTDORIG
	FROM %table:SC0%
		WHERE %exp:cWhere%
	GROUP BY
		C0_FILIAL, C0_NUM, C0_QTDORIG
EndSql
		
(cAliasTmp)->(dbGoTop()) //Posiciona no inicio do arquivo temporario

Do While !(cAliasTmp)->(Eof())
	aAdd(aRet,{	(cAliasTmp)->C0_FILIAL,;
				(cAliasTmp)->C0_NUM,;
				(cAliasTmp)->C0_QTDORIG } )
	(cAliasTmp)->(dbSkip()) 
EndDo

If Empty(aRet)
	aAdd(aRet,{	"",;
				"",;
				0} )
EndIf

//Fecha arquivo temporario
If (Select(cAliasTmp) > 0)
	(cAliasTmp)->(dbCloseArea())
EndIf

Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º 	      ³ lj704delet º Autor ³ Alan Oliveira      º Data ³  08/03/18   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Descricao ³ Deleta Todas as Reservas vinculadas ao Documento Resposavel. º±±
±±º           ³ Param.: nPos1 - Numero do Documento Responsavel pela Reserva º±±
±±º           ³         nPos2 - xml de Retorno para o EAI                    º±±
±±º           ³         nPos3 - Filial onde efetuou a Reserva                 ±±
±±ÌÍÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Uso       ³ LOJA704                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function lj704delet(cDocRes,cXMLRet,cFilres)

Local cWhere 	:= ""
Local aItem  	:= {}
Local aReservas := {}
Local aCliente  := {}
Local cAliasTmp:= GetNextAlias() //Alias temporario
Local cRet		:= ""
Local aXXF      := {"","",.F.} //Chave para exclusão da Tabela XXF 1 - Valor Externo
							   //								   2 - Valor Interno
							   //								   3 - Exclusão Realizada .F. OU .T. 

Default cDocRes := ""
Default cXMLRet	:= ""
Default cFilres := ""


nOpcx := 3

//Condicional para a query		
cWhere := "%"	
cWhere += " C0_DOCRES 	   = '" + cDocRes  + "'"
cWhere += " AND D_E_L_E_T_ = ' '"
cWhere += "%"
			
//Executa a query
BeginSql alias cAliasTmp
	SELECT 
		C0_DOCRES , C0_SOLICIT,C0_FILRES,C0_NUM,C0_PRODUTO,
		C0_QUANT,C0_LOCAL,C0_NUMLOTE,C0_LOTECTL,C0_LOCALIZ,
		C0_NUMSERI,C0_FILIAL,C0_VALIDA
	FROM %table:SC0% 
		WHERE %exp:cWhere%
EndSql
		
(cAliasTmp)->(dbGoTop()) //Posiciona no inicio do arquivo temporario

Do While !(cAliasTmp)->(Eof())
	cFilAnt := (cAliasTmp)->C0_FILIAL
	
	aAdd(aCliente,{"EAILOJA704"	,.T.				 	 , Nil })
	AAdd(aCliente,{"C0_DOCRES" 	, (cAliasTmp)->C0_DOCRES , Nil })
	AAdd(aCliente,{"C0_SOLICIT"	, (cAliasTmp)->C0_SOLICIT, Nil })
	AAdd(aCliente,{"C0_FILRES"	, (cAliasTmp)->C0_FILRES , Nil })
	AAdd(aCliente,{"C0_NUM"		, (cAliasTmp)->C0_NUM	 , Nil })
	
	
	aadd(aItem ,"01")	  		//NÚMERO DO ITEM
	aadd(aItem ,(cAliasTmp)->C0_PRODUTO)	//CÓDIGO DO PRODUTO
	aadd(aItem ,(cAliasTmp)->C0_QUANT)	//QUANTIDADE
	aadd(aItem ,{(cAliasTmp)->C0_LOCAL,;	//LOCAL	
				0} )			//QUANTIDADE EM ESTOQUE
	aadd(aItem ,(cAliasTmp)->C0_LOCAL)	//LOCAL ONDE SERA FEITA A RESERVA
	aadd(aItem ,{(cAliasTmp)->C0_NUMLOTE,;//SUBLOTE
			     (cAliasTmp)->C0_LOTECTL,;//LOTE
			     (cAliasTmp)->C0_LOCALIZ,;//ENDERECO
			     (cAliasTmp)->C0_NUMSERI})//SERIE
	aadd(aReservas,aItem)
	
	dDtLimite := STOD((cAliasTmp)->C0_VALIDA)
	LjGrvLog("lj704delet","EXCLUINDO RESERVA"+(cAliasTmp)->C0_NUM)		   
	cRet := Lj7GeraSC0( aReservas,dDtLimite , aCliente, cFilAnt,.F.,.F.,,@cXMLRet)
	LjGrvLog(Nil, "Retorno da funcao Lj7GeraSC0 (Geracao da Reserva)", cRet)
	aItem  	 := {}
	aReservas:= {}
	aCliente := {}
	aXXF[1]  := (cAliasTmp)->C0_DOCRES
	aXXF[2]	 := cEmpAnt +"|"+ (cAliasTmp)->C0_FILRES +"|"+ (cAliasTmp)->C0_DOCRES + "|" + "LJ"
	(cAliasTmp)->(dbSkip()) 
EndDo

If Empty(cXMLRet) .AND. Empty(cRet)
	aXXF[3] := .T.
Endif 
//Depois de excluir eu seto a operação
//como inclusão.
LjGrvLog("lj704delet","RESERVAS EXCLUIDAS COM SUCESSO")	
nOpcx := 1

Return aXXF
