#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWADAPTEREAI.CH'
#INCLUDE 'PCOI100.CH'


//-------------------------------------------------------------------
/*/{Protheus.doc} PCOI100
Funcao de integracao com o adapter EAI para recebimento dos itens da Planilha Orcamentaria
utilizando o conceito de mensagem unica.
@param	cXml Xml passado para a rotina.
@param	Type Determina se e uma mensagem a ser enviada/recebida (TRANS_SEND ou TRANS_RECEIVE)
@param	cTypeMsg Tipo de mensagem ( EAI_MESSAGE_WHOIS, EAI_MESSAGE_RESPONSE, EAI_MESSAGE_BUSINESS )

@return	lRet indica se a mensagem foi processada com sucesso@return	cXmlRet Xml de retorno da funcao

@author	    Alexandre. Circenis
@since		15/04/2014
@version	MP11.90
@obs		Nenhuma observação

/*/
//-------------------------------------------------------------------

Function PCOI100( cXml, nType, cTypeMessage)
	Local cXmlRet		:= ''
	Local cErroXml		:= ''
	Local cWarnXml		:= ''
	Local aErroAuto		:= {}
	Local cLogErro		:= ''
	Local nCountConta		:= 0
	Local nCountPeri    	:= 0
	Local nCountItem    	:= 0
	Local lRet				:= .T.
	Local cAK2ValInt		:= ''
	Local cAK2ValExt		:= ''
	Local aAK2ValInt		:= {}
	Local aAK2ValExt		:= {}
	Local cValExt			:= ''
	Local cValInt			:= ''
	Local cEvent			:= 'upsert'
	Local cMarca			:= ''
	Local aAK1Area		:= {}
	Local aAK2Area		:= {}
	Local aAK3Area		:= {}
	Local aLinhas			:= {}
	Local nOpcExec		:= 0
	Local aXX4Area		:= {}
	Local cOperation		:= ''
	
	Local aAux				:= {}
	Local cVersao			:= ''
	Local cContaOrca		:= ''
	Local cVersaoPla 		:= ''
	Local cOrcame    		:= ''
	
	Local oListConta		:= Nil
	Local oListItem		:= Nil
	Local oListaPeri		:= Nil
	
	Local cCCusto			:= ''
	Local cItemConta		:= ''
	Local cClasVal		:= ''
	Local cEnt05			:= ''
	Local cEnt06			:= ''
	Local cEnt07			:= ''
	Local cEnt08			:= ''
	Local cEnt09			:= ''
	Local cClaOrc			:= ''
	Local cDescri			:= ''
	Local cOperacao		:= ''
	Local nMoeda			:= 0
	Local cUnidOrca		:= ''
	Local cDeletado		:= ''
	Local nCountP100		:= 0
	Local aAuxCab			:= {}
	Local aAuxItens 		:= {}
	Local aCab				:= {}
	Local aCabAux			:= {}
	Local aItens			:= {}
	Local aItensAux		:= {}
	Local nCount			:= 0
	Local aPeriodo		:= {} 
	Local aPer				:= {}
	Local lGrav			:= .F.
	Local dPerAux
	Local nPos				:= 0
	Local cValPer			:= ""
	Local aItem			:= {}
	Local nBudgetItem		:= 0
	Local oBudgetItem		:= Nil
	
	Private lMsErroAuto  := .F.
	Private lMsHelpAuto  := .T.
	Private lMostraErro  := .F.
	Private lAutoErrNoFile := .T.
	Private oXmlPCO100	:= Nil
	Private cErro			:= ""
	
	DbSelectArea("AK1")
	aAK1Area := AK1->(GetArea())
	AK1->(DbSetOrder(1)) // Filial + Data de Movimento + Lote + SubLote + Documento
	
	DbSelectArea("AK2")
	aAK2Area := AK2->(GetArea())
	AK2->(DbSetOrder(1)) // Filial + Data de Movimento + Lote + SubLote + Documento
	
	DbSelectArea("AK3")
	aAK3Area := AK3->(GetArea())
	AK3->(DbSetOrder(1)) // Filial + Data de Movimento + Lote + SubLote + Documento
	
	DbSelectArea("XX4")
	
	Do Case
		// verificação do tipo de transação recebimento ou envio
		// trata o envio
	Case  nType == TRANS_SEND // Não havera neste momento do envio de informacoes
		
	Case  nType == TRANS_RECEIVE
		If cTypeMessage == EAI_MESSAGE_BUSINESS
			oXmlPCO100 := XmlParser(cXml, "_", @cErroXml, @cWarnXml)
			
			If oXmlPCO100 <> Nil .And. Empty(cErroXml) .And. Empty(cWarnXml)
				If ( XmlChildEx( oXmlPCO100:_TOTVSMessage, '_BUSINESSMESSAGE' ) <> nil )
					
					/*
					* Versão da Mensagem Única
					*/
					If XmlChildEx( oXmlPCO100:_TOTVSMessage:_MessageInformation, '_VERSION') <> Nil
						cVersao := StrTokArr(oXmlPCO100:_TOTVSMessage:_MessageInformation:_Version:Text, ".")[1]
					Else
						lRet    := .F.
						cXmlRet := "Versão da mensagem não informada!"
					EndIf
					
					/*
					* Recebe Nome do Produto (ex: RM ou PROTHEUS) e guarda na variavel cMarca
					*/
					If XmlChildEx( oXmlPCO100:_TOTVSMessage:_MessageInformation:_Product, '_NAME') <> Nil
						cMarca :=  oXmlPCO100:_TOTVSMessage:_MessageInformation:_Product:_Name:Text
					EndIf
					
					/*
					* Recebe o codigo da Conta no Cadastro externo e guarda na variavel cValExt
					*/
					If XmlChildEx( oXmlPCO100:_TOTVSMessage:_BusinessMessage, '_BUSINESSEVENT') <> Nil
						
						If XmlChildEx( oXmlPCO100:_TOTVSMessage:_BusinessMessage:_BusinessEvent, '_IDENTIFICATION') <> Nil
							cAK2ValExt := oXmlPCO100:_TOTVSMessage:_BusinessMessage:_BusinessEvent:_Identification:_key:Text
							
							/*
							* Apenas verifica se existe o Registro no XXF para saber se é Inclusão, Alteração ou Exclusão
							*/
							aAK2ValInt := P100GetInt(cAK2ValExt, cMarca)
							If aAK2ValInt[1] // Registro encontrado na integração
								cAK2ValInt := aAK2ValInt[3]
							EndIf
						EndIf
						
						If Upper(oXmlPCO100:_TOTVSMessage:_BusinessMessage:_BusinessEvent:_Event:Text) == "UPSERT"
							If XmlChildEx( oXmlPCO100:_TOTVSMessage:_BusinessMessage:_BusinessContent, '_OPERATIONTYPE') <> Nil
								nOpcExec := Val(oXmlPCO100:_TOTVSMessage:_BusinessMessage:_BusinessContent:_OperationType:Text)
							EndIf
						EndIf
						
						/*
						* Verificação da existência do conteudo da mensagem de negócio
						*/
						If XmlChildEx( oXmlPCO100:_TOTVSMessage:_BusinessMessage, '_BUSINESSCONTENT') <> Nil
							/*
							* Filial da Planilha Orcamentaria
							*/
							If XmlChildEx( oXmlPCO100:_TOTVSMessage:_BusinessMessage:_BusinessContent, '_BRANCHID') <> Nil
								Aadd( aAux, { "AK2_FILIAL" ,xFilial("AK2"), Nil })
							EndIf
							
							/*
							* Planilha Orcamentaria
							*/
							If XmlChildEx( oXmlPCO100:_TOTVSMessage:_BusinessMessage:_BusinessContent, '_BUDGETWORKSHEET') <> Nil
								cOrcame := oXmlPCO100:_TOTVSMessage:_BusinessMessage:_BusinessContent:_BudgetWorksheet:Text
								
								Aadd(aCabAux ,{"AK2_ORCAME",cOrcame, NIL})
								If Empty(cOrcame) .OR. !ExistCpo( "AK1", cOrcame )
									cErro += '<Message type="ERROR" code="c2">'+ STR0009 +" "+'</Message>'
								Endif
										/*
								* Versao da Planilha Orcamentaria
								*/
								If XmlChildEx( oXmlPCO100:_TOTVSMessage:_BusinessMessage:_BusinessContent,'_WORKSHEETVERSION') <> Nil
									cVersaoPla := oXmlPCO100:_TOTVSMessage:_BusinessMessage:_BusinessContent:_WorksheetVersion:Text
									
									Aadd(aCabAux ,{"AK2_VERSAO",cVersaoPla,Nil})
									If Empty(cVersaoPla) .OR. !ExistCpo( "AK1", PadR(cOrcame, Len(AK1->AK1_CODIGO))+cVersaoPla )
										cErro += '<Message type="ERROR" code="c2">'+ STR0010 +" "+'</Message>'
									Endif
								EndIf
								
							EndIf
							
					
							aPeriodo:= P100Period(aCabAux)
							/*
							* Laco para processamento das contas do orcamento
							*/
							If XmlChildEx(oXmlPCO100:_TOTVSMessage:_BusinessMessage:_BusinessContent, "_LISTOFBUDGETACCOUNT") <> Nil
								If XmlChildEx(oXmlPCO100:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfBudgetAccount, "_BUDGETACCOUNT") <> Nil
									
									If ValType(oXmlPCO100:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfBudgetAccount:_BudgetAccount) <> 'A'
										oListConta := {oXmlPCO100:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfBudgetAccount:_BudgetAccount}
									Else
										oListConta := oXmlPCO100:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfBudgetAccount:_BudgetAccount
									EndIf
									
									For nCountConta:= 1 To Len(oListConta)
										aCab	:= Aclone(aCabAux)
										aItens := {}
										lGrav:= .F.
										
										/*
										* Conta Orcamentaria
										*/
										If XmlChildEx( oListConta[nCountConta],'_ACCOUNTID') <> Nil
											cContaOrca := oListConta[nCountConta]:_AccountID:Text
											Aadd(aCab ,{"AK2_CO",cContaOrca,Nil})							
											If Empty(cContaOrca) .OR. !ExistCpo( "AK5", cContaOrca) .OR. !P100ValSint("AK5", cContaOrca)
												cErro += '<Message type="ERROR" code="c2">'+ STR0011 +"'"+ cContaOrca+"'"+" "+'</Message>'
											Endif
										EndIf
										
										If XmlChildEx( oListConta[nCountConta],'_LISTOFBUDGETITEM') <> Nil
											If ValType(oListConta[nCountConta]:_ListOfBudgetItem) <> 'A'
												oListItem := {oListConta[nCountConta]:_ListOfBudgetItem}
											Else
												oListItem := oListConta[nCountConta]:_ListOfBudgetItem
											EndIf
											For nCountItem:= 1 To Len(oListItem)
												
												If XmlChildEx( oListItem[nCountItem],'_BUDGETITEM') <> Nil
													If ValType(oListItem[nCountItem]:_BudgetItem) <> 'A'
														oBudgetItem := {oListItem[nCountItem]:_BudgetItem}
													Else
														oBudgetItem := oListItem[nCountItem]:_BudgetItem
													EndIf
													
													For nBudgetItem := 1 To Len( oBudgetItem )
														aItensAux := {}
														/*
														* Centro de Custo
														*/
														If XmlChildEx( oBudgetItem[nBudgetItem],'_COSTCENTER') <> Nil
															cCCusto := oBudgetItem[nBudgetItem]:_CostCenter:Text
															Aadd(aItensAux, {"AK2_CC",cCCusto, NIL})
															If !ExistCpo( "CTT", cCCusto ) .OR. !P100ValSint("CTT", cCCusto)
																cErro += '<Message type="ERROR" code="c2">'+ STR0012 +"'"+ cCCusto+"'"+" "+'</Message>'
															Endif
														EndIf
														
														/*
														* Item Contabil
														*/
														If XmlChildEx( oBudgetItem[nBudgetItem],'_ACCOUNTINGITEM') <> Nil
															cItemConta := oBudgetItem[nBudgetItem]:_AccountingItem:Text
															Aadd(aItensAux, {"AK2_ITCTB",cItemConta, NIL})
															
															If !ExistCpo( "CTD", cItemConta ).OR. !P100ValSint("CTD", cItemConta)
																cErro += '<Message type="ERROR" code="c2">'+ STR0013 +"'"+ cItemConta+"'"+" "+'</Message>'
															Endif
														EndIf
														
														/*
														* Classe de Valor
														*/
														If XmlChildEx( oBudgetItem[nBudgetItem],'_CLASSVALUE') <> Nil
															cClasVal := oBudgetItem[nBudgetItem]:_ClassValue:Text
																Aadd(aItensAux, {"AK2_CLVLR",cClasVal, NIL})
															If !ExistCpo( "CTH", cClasVal ).OR. !P100ValSint("CTH", cClasVal)
																cErro += '<Message type="ERROR" code="c2">'+ STR0014 +"'"+ cClasVal+"'"+" "+'</Message>'
															Endif
															
														EndIf
														
														/*
														* Classe Orcamentaria
														*/
														If XmlChildEx( oBudgetItem[nBudgetItem],'_CLASSBUDGET') <> Nil
															cClaOrc := oBudgetItem[nBudgetItem]:_ClassBudget:Text
															
															Aadd(aItensAux, {"AK2_CLASSE",cClaOrc, NIL})
															
															If Empty(cClaOrc) .OR. !ExistCpo( "AK6", cClaOrc )
																cErro += '<Message type="ERROR" code="c2">'+ STR0015 +"'"+ cClaOrc+"'"+" "+'</Message>'
															Endif
														EndIf
														
														/*
														* Descricao do Item
														*/
														If XmlChildEx( oBudgetItem[nBudgetItem],'_DESCRIPTION') <> Nil
															cDescri := oBudgetItem[nBudgetItem]:_Description:Text
															Aadd(aItensAux, {"AK2_DESCRI",cDescri, NIL})
														EndIf
														
														/*
														* Operacao do Item
														*/
														If XmlChildEx( oBudgetItem[nBudgetItem],'_OPERATION') <> Nil
															cOperacao := oBudgetItem[nBudgetItem]:_Operation:Text
															
															Aadd(aItensAux, {"AK2_OPER",cOperacao, NIL})
															If !ExistCpo( "AKF", cOperacao )
																cErro += '<Message type="ERROR" code="c2">'+"Operação Inválido"+"'"+ cOperacao+"'"+" "+'</Message>'
															Endif
														EndIf
														
														/*
														* Moeda do item
														*/
														If XmlChildEx( oBudgetItem[nBudgetItem],'_CURRENCY') <> Nil
															nMoeda := Val(oBudgetItem[nBudgetItem]:_Currency:Text)
															Aadd(aItensAux, {"AK2_MOEDA",nMoeda, NIL})
																																													
															If !ExistCpo( "CTO", cValtoChar(PadL(nMoeda, TamSX3("CTO_MOEDA")[1],"0" )))
																cErro += '<Message type="ERROR" code="c2">'+ STR0017 +"'"+ cValtoChar(PadL(nMoeda, TamSX3("CTO_MOEDA")[1],"0" ))+"'"+" "+'</Message>'
															Endif
														EndIf
														
														/*
														* Unidade Orcamentaria
														*/
														If XmlChildEx( oBudgetItem[nBudgetItem],'_BUDGETUNIT') <> Nil
															cUnidOrca := oBudgetItem[nBudgetItem]:_BudgetUnit:Text
															If !EMPTY(cUnidOrca)
																Aadd(aItensAux, {"AK2_UNIORC",cUnidOrca, NIL})
																If !ExistCpo( "AMF", cUnidOrca )
																	cErro += '<Message type="ERROR" code="c2">'+ STR0018 +"'"+ cUnidOrca+"'"+" "+'</Message>'
																Endif
																
															EndIf
														EndIf
														
														/*
														* Entidade Contabil 05
														*/
														If XmlChildEx( oBudgetItem[nBudgetItem],'_ACCOUNTENT05') <> Nil
															cEnt05 := oBudgetItem[nBudgetItem]:_AccountEnt05:Text
															Aadd(aItensAux, {"AK2_ENT05",cEnt05, NIL})
															If !(CTB105EntC(/*cPlano*/,cEnt05,.F.,"05"))
																cErro += '<Message type="ERROR" code="c2">'+ STR0019 +"'"+ cEnt05+"'"+" "+'</Message>'
															Endif
														EndIf
														
														/*
														* Entidade Contabil 06
														*/
														If XmlChildEx( oBudgetItem[nBudgetItem],'_ACCOUNTENT06') <> Nil
															cEnt06 := oBudgetItem[nBudgetItem]:_AccountEnt06:Text
															Aadd(aItensAux, {"AK2_ENT06",cEnt06, NIL})
															If !(CTB105EntC(/*cPlano*/,cEnt06,.F.,"06"))
																cErro += '<Message type="ERROR" code="c2">'+ STR0020 +"'"+ cEnt06+"'"+" "+'</Message>'
															Endif
														EndIf
														
														/*
														* Entidade Contabil 07
														*/
														If XmlChildEx( oBudgetItem[nBudgetItem],'_ACCOUNTENT07') <> Nil
															cEnt07 := oBudgetItem[nBudgetItem]:_AccountEnt07:Text
															Aadd(aItensAux, {"AK2_ENT07",cEnt07, NIL})
															If !(CTB105EntC(/*cPlano*/,cEnt07,.F.,"07"))
																cErro += '<Message type="ERROR" code="c2">'+ STR0021 +"'"+ cEnt07+"'"+" "+'</Message>'
															Endif
															
														Endif
														
														/*
														* Entidade Contabil 08
														*/
														If XmlChildEx( oBudgetItem[nBudgetItem],'_ACCOUNTENT08') <> Nil
															cEnt08 := oBudgetItem[nBudgetItem]:_AccountEnt08:Text
															Aadd(aItensAux, {"AK2_ENT08",cEnt08, NIL})
															If !(CTB105EntC(/*cPlano*/,cEnt08,.F.,"08"))
																cErro += '<Message type="ERROR" code="c2">'+ STR0022 +"'"+ cEnt08+"'"+" "+'</Message>'
															Endif
															
														Endif
														
														/*
														* Entidade Contabil 09
														*/
														If XmlChildEx( oBudgetItem[nBudgetItem],'_ACCOUNTENT09') <> Nil
															cEnt09 := oBudgetItem[nBudgetItem]:_AccountEnt09:Text
															Aadd(aItensAux, {"AK2_ENT09",cEnt09, NIL})
															If !(CTB105EntC(/*cPlano*/,cEnt09,.F.,"09"))
																cErro += '<Message type="ERROR" code="c2">'+ STR0023 +"'"+ cEnt09+"'"+" "+'</Message>'
															Endif
														Endif
														
														/*
														* Item Deletado
														*/
														/*If XmlChildEx( oBudgetItem[nBudgetItem],'_IITEMDELETED') <> Nil
															cDeletado := oBudgetItem[nBudgetItem]:_ItemDeleted:Text
															If cDeletado == "1"
																Aadd(aItensAux,{"AUTDELETA","S",Nil})
															EndIf
														EndIf*/
														
														cId := P100GetId(aCab, aItensAux)
														Aadd(aItensAux, {"AK2_ID",cId, NIL})
														if cId <> "*"
														
															Aadd(aItensAux, {"LINPOS","AK2_ID", cId})
													
														endif
														
														
														/*
														* Lista de Periodos e Valores do Orcamento
														*/
														If XmlChildEx( oBudgetItem[nBudgetItem],'_LISTOFBUDGETEDAMOUNT') <> Nil
															If ValType(oBudgetItem[nBudgetItem]:_ListOfBudgetedAmount:_BudgetedAmount) <> 'A'
																oListaPeri := {oBudgetItem[nBudgetItem]:_ListOfBudgetedAmount:_BudgetedAmount}
															Else
																oListaPeri := oBudgetItem[nBudgetItem]:_ListOfBudgetedAmount:_BudgetedAmount
															EndIf
															aPer:={}
															For nCountPeri := 1 To Len(oListaPeri)
																cValPer := oListaPeri[nCountPeri]:_amount:Text
																cValPer := StrTran(cValPer, ".", ",")
																dPerAux := SToD(StrTran(oListaPeri[nCountPeri]:_dateperiod:Text,"-",""))
																nPos:= AScan( aPeriodo, { |x| x[1] == dPerAux } )
																
																If nPos>0
																	
																	Aadd(aPer, {aPeriodo[nPos][1],aPeriodo[nPos][2] ,cValPer, NIL})
																Endif
															Next nCountPeri
															
															If Len(aPer)>0
																Aadd(aItensAux, {"Periodo", aClone(aPer)})
															Endif
															Aadd(aItens, aClone(aItensAux))
														EndIf
													Next
												EndIf
											Next nCountItem
										EndIf
									
										
										If Empty(cErro)
											P100Grav(aCab, aItens)
											lGrav:= .T.
										Endif
										
										If !lGrav 
											
											lRet := .F.
											cXMLRet += cErro
										Else
											cAK2ValInt := P100MntInt(cFilAnt,AK2->AK2_ORCAME,AK2->AK2_VERSAO,AK2->AK2_CO,AK2->AK2_CC,AK2->AK2_CLASSE,DTOS(AK2->AK2_PERIOD))
											
											If !Empty(cAK2ValExt) .And. !Empty(cAK2ValInt)
												CFGA070Mnt( cMarca, "AK2", "AK2_ORCAME", cAK2ValExt, cAK2ValInt )
												// Monta xml com status do processamento da rotina automatica OK.
												cXMLRet := "<ListOfInternalId>"
												cXMLRet +=     "<InternalId>"
												cXMLRet +=         "<Name>AccountingEntry</Name>"
												cXMLRet +=         "<Origin>" 			+ cAK2ValExt + "</Origin>" // Valor recebido na tag
												cXMLRet +=         "<Destination>" 	+ cAK2ValInt + "</Destination>" // Valor XXF gerado
												cXMLRet +=     "</InternalId>"
												cXMLRet += "</ListOfInternalId>"
											EndIf
										EndIf
									next nCountConta
								EndIf
							EndIf
						else
							lRet    := .F.
							cXmlRet := "Bussines CONTENT não informado!"
							
						endif
					EndIf
				EndIf
			EndIf
		ElseIf cTypeMessage == EAI_MESSAGE_RESPONSE
			
		ElseIf  cTypeMessage == EAI_MESSAGE_WHOIS // Informação das versões compatíveis com a mensagem única.
			cXMLRet := '1.000'
		EndIf
	EndCase
	
Return { lRet, cXmlRet }


//-------------------------------------------------------------------
/*{Protheus.doc} P100MntInt
Recebe um registro no Protheus e gera o InternalId deste registro

@param		cIntFil	Filial do Registro
@param		cOrcame	Codigo do Orcamento
@param		cVersao	Codigo da Versao do Orcamento
@param		cCO 	Codigo da Conta Orcamentaria
@param		cItem	Codigo do Item do Orcamento.

@author	marylly.araujo
@version	MP11.90
@since		12/11/13
@return	cRetorno - Retorna o InternalId do registro
@sample	exemplo de retorno - {'Empresa'|'xFilial'|'Planilha'|'Versão'|'Conta Orçamentária'|'Centro de Custo'|'Classe de Orçamentária'|'Período'
//		01		02				03			04		05			06
*/
//-------------------------------------------------------------------
Function P100MntInt(cIntFil,cOrcame, cVersao, cCO, cCC, cClasse, dData )
	Local cRetCode	:= ''
	Default cIntFil	:= xFilial('AK2')
	
	cIntFil	:= xFilial("AK2",cIntFil)
	
	cRetCode	:= cEmpAnt + '|' + RTrim(cIntFil) + '|' + RTrim(cOrcame) + '|' + RTrim(cVersao)  + '|' + RTrim(cCO) + '|' + RTrim(cCC) + '|' +  RTrim(cClasse) + '|' +  RTrim(dData)
	
Return cRetCode

//-------------------------------------------------------------------
/*{Protheus.doc} P100GetInt
Recebe um codigo, busca seu InternalId e faz a quebra da chave

@param		cCode	InternalID recebido na mensagem.
@param		cMarca	Produto que enviou a mensagem

@author	marylly.araujo
@version	MP11.90
@since		15/04/2014
@return	aRetorno Array contendo os campos da chave primaria da natureza e o seu internalid.
@sample	exemplo de retorno - {.T., {'Empresa', 'xFilial', 'Planilha','Versão','Conta Orçamentária','Centro de Custo','Classe Orçamentária','Período' },InternalId}
*/										//   01          02         03
//-------------------------------------------------------------------
Function P100GetInt(cCodigo, cMarca)
	Local cValInt		:= ''
	Local aRetorno	:= {}
	Local aAux			:= {}
	Local nX			:= 0
	Local aCampos		:= {cEmpAnt,'AK2_FILIAL','AK2_ORCAME','AK2_VERSAO','AK2_CO','AK2_CC','AK2_CLASSE','AK2_PERIOD'}
	
	cValInt := CFGA070Int(cMarca, 'AK2', 'AK2_ORCAME', cCodigo)
	If !Empty(cValInt)
		aAux := Separa(cValInt,'|')
		
		aAdd(aRetorno, .T. )
		aAdd(aRetorno, aAux )
		aAdd(aRetorno, cValInt )
		
		aRetorno[2][1] := Padr(aRetorno[2][1],Len(cEmpAnt))
		
		For nX :=2 to 	Len(aRetorno[2]) //corrigindo  o tamanho dos campos
			aRetorno[2][nX] := Padr(aRetorno[2][nX],TamSX3(aCampos[nx])[1])
		Next nX
	Else
		aAdd(aRetorno,.F.)
	EndIf
	
Return aRetorno

//-------------------------------------------------------------------
/*{Protheus.doc} P100GETID
Recebe um codigo, busca seu InternalId e faz a quebra da chave

@param		aItem  Linha que está sendo Inserida ou Alterada

@author	marylly.araujo
@version	MP11.90
@since		15/04/2014
@return	 	cId    Se linha já existe retorna o ID da Linha se não existe retorna "*"
@sample	exemplo de retorno - 0001
*/										//   01          02         03
//-------------------------------------------------------------------
Function P100GetId(aCab, aItem)
	Local aArea 	:= GetArea()
	Local cCC 		:= Criavar("AK2_CC",.T.) // Centro de Custo
	Local cIC 		:= Criavar("AK2_ITCTB", .T.) // Item Contabil
	Local cCV 		:= Criavar("AK2_CLVLR", .T.) // Classe de Valor
	Local cOP 		:= Criavar("AK2_OPER", .T.) // Operação
	Local cCL 		:= Criavar("AK2_CLASSE", .T.) // Classe orçamentária
	Local cMO 		:= Criavar("AK2_MOEDA", .T.) // Moeda
	Local cE5 		:= NIL
	Local cE6 		:= NIL
	Local cE7 		:= NIL
	Local cE8 		:= NIL
	Local cE9 		:= NIL
	
	Local cQuery := ""
	Local cRet := "*"

	If Len (aCab) > 0
		if aScan(aItem, {|x| x[1] = "AK2_CC"}) >0
			cCC := aItem[aScan(aItem, {|x| x[1] = "AK2_CC"})][2]
		endif
		if aScan(aItem, {|x| x[1] = "AK2_ITCTB"}) >0
			cIC := aItem[aScan(aItem, {|x| x[1] = "AK2_ITCTB"})][2]
		endif
		if aScan(aItem, {|x| x[1] = "AK2_CLVLR"}) >0
			cCV := aItem[aScan(aItem, {|x| x[1] = "AK2_CLVLR"})][2]
		endif
		if aScan(aItem, {|x| x[1] = "AK2_OPER"}) >0
			cOP := aItem[aScan(aItem, {|x| x[1] = "AK2_OPER"})][2]
		endif
		if aScan(aItem, {|x| x[1] = "AK2_CLASSE"}) >0
			cCL := aItem[aScan(aItem, {|x| x[1] = "AK2_CLASSE"})][2]
		endif
		if aScan(aItem, {|x| x[1] = "AK2_MOEDA"}) >0
			cMO := aItem[aScan(aItem, {|x| x[1] = "AK2_MOEDA"})][2]
		endif
		if AK2->(FieldPos("AK2_ENT05")) > 0
			cE5 := Criavar("AK2_ENT05", .T.) // Moeda
			
			if aScan(aItem, {|x| x[1] = "AK2_ENT05"}) >0
				cE5 := aItem[aScan(aItem, {|x| x[1] = "AK2_ENT05"})][2]
			endif
		endif
		if AK2->(FieldPos("AK2_ENT06")) > 0
			cE6 := Criavar("AK2_ENT06", .T.) // Moeda
			if aScan(aItem, {|x| x[1] = "AK2_ENT06"}) >0
				cE6 := aItem[aScan(aItem, {|x| x[1] = "AK2_ENT06"})][2]
			endif
		endif
		if AK2->(FieldPos("AK2_ENT07")) > 0
			cE7 := Criavar("AK2_ENT07", .T.) // Moeda
			if aScan(aItem, {|x| x[1] = "AK2_ENT07"}) >0
				cE7 := aItem[aScan(aItem, {|x| x[1] = "AK2_ENT07"})][2]
			endif
		endif
		if AK2->(FieldPos("AK2_ENT08")) > 0
			cE8 := Criavar("AK2_ENT08", .T.) // Moeda
			if aScan(aItem, {|x| x[1] = "AK2_ENT08"}) >0
				cE8 := aItem[aScan(aItem, {|x| x[1] = "AK2_ENT08"})][2]
			endif
		endif
		if AK2->(FieldPos("AK2_ENT09")) > 0
			cE9 := Criavar("AK2_ENT09", .T.) // Moeda
			if aScan(aItem, {|x| x[1] = "AK2_ENT09"}) >0
				cE9 := aItem[aScan(aItem, {|x| x[1] = "AK2_ENT09"})][2]
			endif
		endif
		
		
		cQuery := "select AK2_ID"
		cQuery += " from "+RetSQLName("AK2")
		cQuery += " where AK2_FILIAL = '"+XFilial("AK2")+"'"
		cQuery += " and AK2_ORCAME = '"+aCab[aScan(aCab, {|x| x[1] = "AK2_ORCAME"})][2] +"'"
		cQuery += " and AK2_VERSAO = '"+aCab[aScan(aCab, {|x| x[1] = "AK2_VERSAO"})][2] +"'"
		cQuery += " and AK2_CO = '"+aCab[aScan(aCab, {|x| x[1] = "AK2_CO"})][2] +"'"
		cQuery += " and AK2_CLASSE ='"+ cCL +"'" // classe orçamentária
		cQuery += " and AK2_CC ='"+ cCC +"'" // Centro de Custo
		cQuery += " and AK2_ITCTB ='"+ cIC +"'" // Item Contabil
		cQuery += " and AK2_CLVLR  ='"+ cCV +"'" // Classe de Valor
		cQuery += " and AK2_OPER  ='"+ cOP +"'" // Operação
		cQuery += " and AK2_MOEDA  = "+ AllTrim(Str(cMO))  // Moeda
		if cE5 <> NIL // Há Campo AK2_ENT05
			cQuery += " and AK2_ENT05  ='"+ cE5 +"'" // Entidade05
		endif
		if cE6 <> NIL // Há Campo AK2_ENT06
			cQuery += " and AK2_ENT06  ='"+ cE6 +"'" // Entidade06
		endif
		if cE7 <> NIL // Há Campo AK2_ENT07
			cQuery += " and AK2_ENT07  ='"+ cE7 +"'" // Entidade07
		endif
		if cE8 <> NIL // Há Campo AK2_ENT08
			cQuery += " and AK2_ENT08  ='"+ cE8 +"'" // Entidade08
		endif
		if cE9 <> NIL // Há Campo AK2_ENT09
			cQuery += " and AK2_ENT09  ='"+ cE9 +"'" // Entidade09
		endif
		cQuery += " and D_E_L_E_T_  = ' '" // Não Deletados
		
		cQuery	:= ChangeQuery(cQuery)
		dbUseArea( .T., "TOPCONN", TcGenQry(,,cQuery), "TMPAK2", .T., .T. )
		
		if !Eof()
			cRet := TMPAK2->AK2_ID
		endif
	Endif	
	dbcloseArea()
	tcDelFile("TMPAK2")
	
	RestArea(aArea)
	
Return cRet

//-------------------------------------------------------------------
/*{Protheus.doc} P100Period
Retorna os periodos da planilha

@param		aPlan  array com os dados da planilha.

@author	TOTVS
@version	MP11.90
@since		02/07/2014
@return	Os periodos da planilha orçamentária
@sample	exemplo de retorno - 0001
*/										//   01          02         03
//-------------------------------------------------------------------

Function P100Period(aPlan)
	
	Local aArea	:= GetArea()
	Local aPeraux	:= {}
	Local aRetPer := {}
	local nx		:= 0
	Local dAux1
	Local dAux2
	Local nTamAK1	:= Len(AK1->AK1_CODIGO)
	
	
	Default aPlan:= {}
	
	DbSelectArea("AK1")
	AK1->(DbSetOrder(1)) // Filial + Codigo + versão
	
	If Len(aPlan) >0
		If AK1->(dbSeek(xFilial("AK1")+PadR(aPlan[1][2], nTamAK1)+aPlan[2][2]))
			
			aPeraux := PcoRetPer()
			For nx:=1 to len(aPeraux)
				dAux1:= CTOD(Substr(aPeraux[nx],1,10))
				dAux2:= CTOD(Substr(aPeraux[nx],14,16)) 
				Aadd(aRetPer, {dAux1, dAux2})
			Next
		Endif
	Endif
	
	RestArea(aArea)
	
Return aRetPer


//-------------------------------------------------------------------
/*{Protheus.doc} P100Grav
Grava os itens da planilha

@param		aPlan  array com os dados da planilha.
@param		aItens  array com os itens da planilha.

@author	TOTVS
@version	MP11.90
@since		28/07/2014
@return	Log de erros.
@sample	exemplo de retorno - 0001
*/										//   01          02         03
//-------------------------------------------------------------------

Function P100Grav(aPlan, aItens)

	Local nItem		:= 0
	Local nX			:= 0
	Local nY			:= 0
	Local nW			:= 0
	Local nAlt			:= 0
	Local nPosCl		:= 0
	Local cChaveAK2	:= ""
	Local nPeriodos	:= 0
	Local nPosPer		:= 0
	Local nID			:= ""
	Local nTamAK1		:= Len(AK1->AK1_CODIGO)
	Local nTamAK2		:= Len(AK2->AK2_CO)
	Local nPosMoeda	:= 0
	
	Default aPlan 	:= {}
	Default aItens 	:= {}
	
	
	Begin Transaction
		nID		 := PcoAK2NextID(aPlan)
		PcoIniLan("000252")
		For nX := 1 To Len(aItens)
			
			nAlt    := (aScan(aItens[nX], {|x| x[1] = "LINPOS"}))
			nPosCl  := (aScan(aItens[nX], {|x| x[1] = "AK2_CLASSE"}))
			nPosPer := Len(aItens[nX])//ultima posição do array sempre será o array de periodos
			nPeriodo:= Len(aItens[nX][nPosPer][2])//tamanho do ultimo array
			nPosMoeda := (aScan(aItens[nX], {|x| x[1] = "AK2_MOEDA"}))
			
			For nY := 1 To nPeriodo
					If nAlt> 0
						cChaveAK2 := (xFilial("AK2")+PadR(aPlan[1][2], nTamAK1)+aPlan[2][2]+Padr(aPlan[3][2], nTamAK2) + DTOS(aItens[nX][nPosPer][2][nY][1])+ aItens [nX][nAlt][3])
					Else
						cChaveAK2:= ""
					Endif
					dbSelectArea("AK2")
					dbSetOrder(1)//AK2_FILIAL+AK2_ORCAME+AK2_VERSAO+AK2_CO+DTOS(AK2_PERIOD)+AK2_ID
					If AK2->(dbSeek(cChaveAK2)) .and. !Empty(cChaveAK2) .And. AllTrim(ValType(aItens[nX][nPosPer][2])) == "A"  
						RecLock("AK2",.F.)	
						For nW := 1 To (Len(aItens[nX])-2)
							&( aItens[nX][nW][1] ) := aItens[nX][nW][2] 
						Next nW
						AK2->AK2_VALOR	:= PcoPlanVal(aItens[nX][nPosPer][2][nY][3], aItens[nX][nPosCl][2])//adicionar classe
						
						AK2->(MsUnlock())
					Else
						If AllTrim(ValType(aItens[nX][nPosPer][2])) == "A" //vld se existe um array nessa posição, p/ ñ gerar error log
							RecLock("AK2",.T.)	
							If !Empty(aItens[nX][nPosPer][2][nY][3])
								AK2->AK2_FILIAL	:= xFilial("AK2")
								AK2->AK2_ORCAME 	:= aPlan[1][2]
								AK2->AK2_VERSAO 	:= aPlan[2][2]
								AK2->AK2_CO 	  	:= aPlan[3][2] 
								AK2->AK2_PERIOD	:= aItens[nX][nPosPer][2][nY][1]
								AK2->AK2_DATAI	:= aItens[nX][nPosPer][2][nY][1]
								AK2->AK2_DATAF	:= aItens[nX][nPosPer][2][nY][2]
								AK2->AK2_VALOR	:= PcoPlanVal(aItens[nX][nPosPer][2][nY][3], aItens[nX][nPosCl][2])//adicionar classe
								AK2->AK2_ID		:= StrZero(nID, Len(AK2->AK2_ID))
								If nPosMoeda == 0
									AK2->AK2_MOEDA := 1
								Endif
								
								For nW := 1 to (Len(aItens[nX])-2)
									&( aItens[nX][nW][1] ) := aItens[nX][nW][2]
								Next nW
							Endif
							AK2->(MsUnlock())
						EndIf
					Endif
						
						PcoDetLan("000252","01","PCOA100",,,, .F.)
						
				Next nY
				nID:= PcoAK2NextID(aPlan)
			Next nX
		PcoFinLan("000252")
	End Transaction

Return 


//-------------------------------------------------------------------
/*{Protheus.doc} P100ValSint
Valida se a entidade é sintetica ou analitica

@param		cAlias  Alias da tabela
@param		cConta  Numero da conta

@author	TOTVS
@version	MP11.90
@since		28/07/2014
@return	

*/										


Static Function P100ValSint(cAliasEnt, cCampo)
	Local lRet  := .T.
	
	
	dbSelectArea(cAliasEnt)
	dbSetOrder(1)
	
	If dbSeek(xFilial(cAliasEnt)+cCampo)
		If cAliasEnt== "AK5"
			lRet := (AK5->AK5_TIPO == "2")
		Else
			lRet := ((cAliasEnt)->&((cAliasEnt)+"_CLASSE")) == "2"
		Endif
	Endif

Return lRet


//-------------------------------------------------------------------
/*{Protheus.doc} PcoAK2NextID
Novo ID do Item

@param		aPlan  array com os dados da planilha.
@param		aItens  array com os itens da planilha.

@author	TOTVS
@version	MP11.90
@since		28/07/2014
@return	Log de erros.
@sample	exemplo de retorno - 0001
*/										//   01          02         03
//-------------------------------------------------------------------


Static Function PcoAK2NextID(aPlan)

	Local nItAK2 		:= 0
	Local aArea 		:= AK2->(GetArea())
	Local aAreaAK3 	:= AK3->(GetArea())
	Local nTamAK1		:= Len(AK1->AK1_CODIGO)
	Local nTamAK2		:= Len(AK2->AK2_CO)
	
	dbSelectArea("AK3")
	dbSetOrder(1)
	AK3->(dbSeek(xFilial("AK3")+PadR(aPlan[1][2], nTamAK1)+aPlan[2][2]))
	
	dbSelectArea("AK2")
	dbSetOrder(5)
	If dbSeek((xFilial("AK2")+PadR(aPlan[1][2], nTamAK1)+aPlan[2][2]+Padr(aPlan[3][2], nTamAK2)))
		While AK2->(!Eof().And.(AK2_FILIAL+AK2_ORCAME+AK2_VERSAO+AK2_CO == ;
						xFilial("AK2")+PadR(aPlan[1][2], nTamAK1)+aPlan[2][2]+Padr(aPlan[3][2], nTamAK2)))
			
			nItAK2 := VAL(AK2->AK2_ID)
		
			AK2->(dbSkip())
		End
	EndIf
	
	nItAK2++
	
	RestArea(aAreaAK3)
	RestArea(aArea)

Return(nItAK2)