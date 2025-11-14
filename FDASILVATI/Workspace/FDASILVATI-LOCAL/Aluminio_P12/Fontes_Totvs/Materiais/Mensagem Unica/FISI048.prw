#Include 'PROTHEUS.CH'
#Include 'FWADAPTEREAI.CH'   //Include para rotinas de integração com EAI
#Include 'FWMVCDEF.CH'       //Include para rotinas com MVC
//#Include 'FISI048.CH'

Static lRelease := GetRpoRelease() >= "R7"

Function FISI048(cXml, nTypeTrans, cTypeMessage, cVersion)
   
Local cError   := ""
Local cWarning := ""
Local cVersao  := ""
Local lRet     := .T.
Local cXmlRet  := ""
Local aRet     := {}

Private oXML   := Nil

//Mensagem de Entrada
If nTypeTrans == TRANS_RECEIVE
	If cTypeMessage == EAI_MESSAGE_BUSINESS .Or. cTypeMessage == EAI_MESSAGE_RESPONSE
		oXml := xmlParser(cXml, "_", @cError, @cWarning)
		
		If oXml != Nil .And. Empty(cError) .And. Empty(cWarning)
			// Versão da mensagem
			If Type("oXml:_TOTVSMessage:_MessageInformation:_version:Text") != "U" .Or. !Empty(oXml:_TOTVSMessage:_MessageInformation:_version:Text)
				cVersao := Separa(oXml:_TOTVSMessage:_MessageInformation:_version:Text, ".")[1]
			Else
				lRet := .F.
				cXmlRet := "Versão da mensagem não informada!"
				Return {lRet, cXmlRet}
			EndIf
		Else
			lRet := .F.
			cXmlRet := "Erro no parser!"
			Return {lRet, cXmlRet}
		EndIf
		
		If cVersao == "1"
			aRet := v1000(cXml, nTypeTrans, cTypeMessage, oXml)
		Else
			lRet    := .F.
			cXmlRet := "A versão da mensagem informada não foi implementada!"
			Return {lRet, cXmlRet}
		EndIf
	ElseIf cTypeMessage == EAI_MESSAGE_WHOIS
		aRet := v1000(cXml, nTypeTrans, cTypeMessage, oXml)
	Endif
EndIf

lRet    := aRet[1]
cXMLRet := aRet[2]

Return {lRet, cXmlRet}

//-------------------------------------------------------------------
/*/{Protheus.doc} v1000
Funcao de integracao com o adapter EAI para envio e recebimento do
cadastro de outros documentos (F100 - EFD Contribuicoes) 
utilizando o conceito de mensagem unica.

@param Caracter, cXML, Variavel com conteudo xml para envio/recebimento.
@param Numérico, nTypeTrans, Tipo de transacao. (Envio/Recebimento)
@param Caracter, cTypeMessage, Tipo de mensagem. (Business Type, WhoIs, etc)
@param Objeto, oXml, Objeto xml com a mensagem recebida.

@author Fabio V Santana
@version P11
@since 01/01/2015
@return Array, Array contendo o resultado da execucao e a mensagem Xml de retorno.
aRet[1] - (boolean) Indica o resultado da execução da função
aRet[2] - (caracter) Mensagem Xml para envio

@obs
O método irá retornar um objeto do tipo TOTVSBusinessEvent caso o tipo
da mensagem seja EAI_BUSINESS_EVENT ou um tipo TOTVSBusinessRequest
caso a mensagem seja do tipo TOTVSBusinessRequest.
O tipo da classe pode ser definido com a função EAI_BUSINESS_REQUEST.
/*/
//-------------------------------------------------------------------
Static Function v1000(cXml, nTypeTrans, cTypeMessage, oXml)
Local lRet          := .T.                       // Retorna se a execucao foi bem sucedida ou nao
Local cXmlRet       := ""                        // Xml de retorno da IntegDef
Local cError        := ""                        // Mensagem de erro do parse
Local cWarning      := ""                        // Mensagem de warning do parse
Local nOpc          := 0                         // Operacao executada
Local aMsgErro      := {}                        // Array com erro na validação do Model
Local nI            := 1                         // Contadores de uso geral
Local nX            := 1                         // Contadores de uso geral
Local cProduct      := ""                        // Marca, Referência (RM, PROTHEUS, DATASUL etc)
Local cValInt       := ""                        // Valor interno no Protheus
Local cValExt       := ""                        // Valor externo
Local cAlias       := "CF8"                     // Alias da tabela no Protheus
Local cField       	:= "CF8_CODIGO"               // Campo identificador no Protheus
Local oModel        := Nil                       // Model completo do fisa048
Local oModelCF8     := Nil                       // Model com a master apenas
Local oModelCF0     := Nil                       // Model com a master apenas
Local aDoc     		:= {}                        // Array com os valores recebidos
Local aItens     	:= {}                        // Posicao do Item
Local nPos			:= 0

Local aAux          := {}                        // Array de uso geral
Local aAuxCF0       := {}                        // Array de uso geral
Local nOpcx         := 0                         // Operação realizada

//Variaveis de Tags
Local cCode			:= ""
Local cOper     		:= "1"
Local cCliSupp 		:= ""
Local cItemCode 		:= ""
Local dOperDate 		:= CToD ("//")
Local dDataFim 		:= CToD ("//")
Local dDataCF0		:= CToD ("//")
Local cPisTax 		:= ""
Local cCofinsTax 	:= ""
Local cBCCode 		:= ""
Local cLedgerAcc		:= ""
Local cCostCenter 	:= ""
Local cClTable		:= ""
Local cProject		:= ""
Local cCnatre			:=	""
Local cGrpNc			:=	""
Local cDtFim			:= ""
Local cCliExt			:= ""
Local cCliInt			:= ""
Local cIteExt			:= ""
Local cIteInt			:= ""

//Arrays de Tags
Local aCliSupp		:= {}
Local aLedgerAcc		:= {}
Local aItemCode		:= {}
Local aClTable		:= {}

Private lMsErroAuto := .F.

//Recebimento
If nTypeTrans == TRANS_RECEIVE
	If cTypeMessage == EAI_MESSAGE_BUSINESS
		// Verifica se o InternalId foi informado
		If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_InternalId:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_InternalId:Text)
			cValExt := oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_InternalId:Text
		Else
			lRet := .F.
			cXmlRet := "O código do InternalId é obrigatório!" 		
			Return {lRet, cXmlRet}
		EndIf
		
		// Verifica se a marca foi informada
		If Type("oXML:_TotvsMessage:_MessageInformation:_Product:_Name:Text") != "U" .And. !Empty(oXML:_TotvsMessage:_MessageInformation:_Product:_Name:Text)
			cProduct := oXML:_TotvsMessage:_MessageInformation:_Product:_Name:Text
		Else
			lRet := .F.
			cXmlRet := "O Produto é obrigatório!"
			Return {lRet, cXmlRet}
		EndIf
		
		// Verifica se a filial atual é a mesma filial de inclusão do cadastro
		If FindFunction("IntChcEmp")
			aAux := IntChcEmp(oXml, cAlias, cProduct)
			If !aAux[1]
				lRet := aAux[1]
				cXmlRet := aAux[2]				
				Return {lRet, cXmlRet}
			EndIf
		EndIf
		
		// Verifica se o código da Movimentacao foi informado
		If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Code:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Code:Text)
			cCode := oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Code:Text
		Else
			lRet := .F.
			cXmlRet := "O Código da Movimentação é obrigatório!"			
			Return {lRet, cXmlRet}
		EndIf
		
		// Posiciona tabela CF8
		dbSelectArea(cAlias)
		CF8->(DbSetOrder(1)) // Filial + Codigo (CF8_FILIAL + CF8_CODIGO)
		
		// Carrega model com estrutura da tabela CF8
		If lRelease
			oModel := FwLoadModel("FISA048")
		EndIf
		
		// Obtém o valor interno da tabela XXF (de/para)
		aAux := IntConInt(cValExt, cProduct, /*Versão*/)				
		
		// Se o evento é UPSERT
		If Upper(oXML:_TOTVSMessage:_BusinessMessage:_BusinessEvent:_Event:Text) == "UPSERT"
			If !aAux[1]
				// Inclusão
				If lRelease
					oModel:SetOperation(MODEL_OPERATION_INSERT)
				EndIf
				
				nOpcx := 3				
				cCode := GetSx8Num("CF8", "CF8_CODIGO")								
			Else				
				// Posiciona no registro encontrado
				cCode := aAux[2][3]

				If !CF8->(dbSeek(xFilial("CF8") + cCode))
					lRet := .F.
					cXMLRet := ("Registro não encontrado!" + " -> " + cCode)				
					Return {lRet, cXmlRet}
				EndIF
			
				// Alteração
				If lRelease
					oModel:SetOperation(MODEL_OPERATION_UPDATE)
				EndIf
				
				nOpcx := 4
			EndIf
		
		ElseIf Upper(oXML:_TOTVSMessage:_BusinessMessage:_BusinessEvent:_Event:Text) == "DELETE"
			
			If aAux[1]
			
				// Posiciona no registro encontrado
				cCode := aAux[2][3]			

				If !CF8->(dbSeek(xFilial("CF8") + cCode))
					lRet := .F.
					cXMLRet := ("Registro não encontrado!" + " -> " + cCode)				
					Return {lRet, cXmlRet}
				EndIF
				
				// Exclusão
				If lRelease
					oModel:SetOperation(MODEL_OPERATION_DELETE)
				EndIf
				
				nOpcx := 5			
			Else
				
				lRet := .F.
				cXMLRet := ("Registro não encontrado!" + " -> " + cValExt)				
				Return {lRet, cXmlRet}
			
			EndIf
		Else
			lRet := .F.
			cXmlRet := "O evento informado é inválido"  			
			Return {lRet, cXmlRet}
		EndIf
		
		If iIf(lRelease, oModel:nOperation != MODEL_OPERATION_DELETE, nOpcx != 5)
			// Recebimento dos dados
			aAdd(aDoc, {"CF8_CODIGO", cCode, Nil})
			aAdd(aDoc, {"CF8_FILIAL", xFilial("CF8"), Nil})

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Tag Tipo de Regime   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
			If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Regime:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Regime:Text)
				If Len(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Regime:Text) > TamSX3("CF8_TPREG")[1]
					lRet := .F.
					cXmlRet := "O campo Tipo de Regime (CF8_TPREG) suporta" + AllTrim(cValToChar(TamSX3("CF8_TPREG")[1])) + " caracteres" 					
					Return {lRet, cXmlRet}
				EndIf
				
				aAdd(aDoc, {"CF8_TPREG", oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Regime:Text, Nil})
			Else
				lRet := .F.
				cXmlRet := "Campo obrigatório não informado - Tipo de Regime (CF8_TPREG)"				
				Return {lRet, cXmlRet}
			EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Tag Indicador de Operacao  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
			If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_OperIndicator:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_OperIndicator:Text)
				If Len(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_OperIndicator:Text) > TamSX3("CF8_INDOPE")[1]
					lRet := .F.
					cXmlRet := "O campo Indicador de Operação (CF8_INDOPE) suporta" + AllTrim(cValToChar(TamSX3("CF8_INDOPE")[1])) + " caracteres"  
					Return {lRet, cXmlRet}
				EndIf
				
				cOper := oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_OperIndicator:Text
				
				aAdd(aDoc, {"CF8_INDOPE", cOper , Nil})
			Else
				lRet := .F.
				cXmlRet := "Campo obrigatório não informado - Indicador de Operação (CF8_INDOPE)"				
				Return {lRet, cXmlRet}
			EndIf
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Tag Data de Operacao       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			 
			If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_OperDate:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_OperDate:Text)
				If Len(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_OperDate:Text) > (TamSX3("CF8_DTOPER")[1]) + 2 
					lRet := .F.
					cXmlRet := "O campo Data de Operação (CF8_DTOPER) suporta" + AllTrim(cValToChar(TamSX3("CF8_DTOPER")[1])) + " caracteres" 					
					Return {lRet, cXmlRet}
				EndIf

				dOperDate := oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_OperDate:Text
            	dOperDate := CToD(SubStr(dOperDate, 9, 2) + "-" + SubStr(dOperDate, 6, 2) + "-" + SubStr(dOperDate, 1, 4))
			
				aAdd(aDoc, {"CF8_DTOPER", dOperDate , Nil})
			Else
				lRet := .F.
				cXmlRet := "Campo obrigatório não informado - Data de Operação (CF8_DTOPER)"  				
				Return {lRet, cXmlRet}
			EndIf			
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Tag CST de PIS  		     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
			If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_PisTax:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_PisTax:Text)
				If Len(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_PisTax:Text) > TamSX3("CF8_CSTPIS")[1]
					lRet := .F.
					cXmlRet := "O campo CST Pis (CF8_CSTPIS) suporta" + AllTrim(cValToChar(TamSX3("CF8_CSTPIS")[1])) + " caracteres"					
					Return {lRet, cXmlRet}
				EndIf
				
				cPisTax := oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_PisTax:Text				
				cPisTax := Padr(SubStr(cPisTax,1,TamSx3("CF8_CSTPIS")[1]),TamSx3("CF8_CSTPIS")[1])
												
			 	SX5->(DbSetOrder(1) )
		    	If SX5->(MsSeek(xFilial("SX5") + "SX" + cPisTax ) )
		    		aAdd(aDoc, {"CF8_CSTPIS", cPisTax , Nil})	
		    	Else		    	
		    		lRet := .F.
					cXmlRet := "CST de PIS: " + cPisTax + " Não encontrado na base de dados da Filial: '" + xFilial("SX5") + " '"  					
					Return {lRet, cXmlRet}		    			    	
		    	EndIf															
			Else
				lRet := .F.
				cXmlRet := "Campo obrigatório não informado - CST Pis (CF8_CSTPIS)"				
				Return {lRet, cXmlRet}
			EndIf			

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Tag CST de COFINS ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
			If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_CofinsTax:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_CofinsTax:Text)
				If Len(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_CofinsTax:Text) > TamSX3("CF8_CSTCOF")[1]
					lRet := .F.
					cXmlRet := "O campo CST Cofins (CF8_CSTCOF) suporta" + AllTrim(cValToChar(TamSX3("CF8_CSTCOF")[1])) + " caracteres"
					Return {lRet, cXmlRet}
				EndIf
																
				cCofinsTax := oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_CofinsTax:Text				
				cCofinsTax := Padr(SubStr(cCofinsTax,1,TamSx3("CF8_CSTPIS")[1]),TamSx3("CF8_CSTPIS")[1])
												
			 	SX5->(DbSetOrder(1) )
		    	If SX5->(MsSeek(xFilial("SX5") + "SX" + cCofinsTax ) )
		    		aAdd(aDoc, {"CF8_CSTCOF", cCofinsTax , Nil})	
		    	Else		    	
		    		lRet := .F.
					cXmlRet := "CST de Cofins: " + cCofinsTax + " Não encontrado na base de dados da Filial: '" + xFilial("SX5") + " '"  
					Return {lRet, cXmlRet}		    			    	
		    	EndIf						
			Else
				lRet := .F.
				cXmlRet := "Campo obrigatório não informado - CST Cofins (CF8_CSTCOF)"
				Return {lRet, cXmlRet}
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Tags nao obrigatorias  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Tag Cliente / Fornecedor   ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
			
			If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_CliSuppInternalId:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_CliSuppInternalId:Text)

				cCliExt := oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_CliSuppInternalId:Text

				If cOper == "1"
					cCliInt := CFGA070INT( cProduct, 'SA2', 'A2_COD', cCliExt )
				Else
					cCliInt := CFGA070INT( cProduct, 'SA1', 'A1_COD', cCliExt )
				EndIf

				If Empty(cCliInt)
					cCliInt := cCliExt
				EndIf

				aCliSupp := Separa(cCliInt, '|')

				If Len(AllTrim(aCliSupp[3])) + Len(AllTrim(aCliSupp[4])) > TamSX3("CF8_CLIFOR")[1] + TamSX3("CF8_LOJA")[1]
					lRet := .F.
					cXmlRet := "O campo do Protheus suporta" + AllTrim(cValToChar(TamSX3("CF8_CLIFOR")[1]+ TamSX3("CF8_LOJA")[1] )) + " caracteres" 
					Return {lRet, cXmlRet}
				EndIf				
						
				cCliSupp := 	Padr(SubStr(aCliSupp[3],1,TamSx3("CF8_CLIFOR")[1]),TamSx3("CF8_CLIFOR")[1]) + ;
								Padr(SubStr(aCliSupp[4],1,TamSx3("CF8_LOJA")[1]),TamSx3("CF8_LOJA")[1])
				
				If cOper == "1"
					dbSelectArea("SA2")
					SA2->(dbSetOrder(1))	

					If 	SA2->(MsSeek(xFilial("SA2")+cCliSupp))					
						aAdd(aDoc, {"CF8_CLIFOR", aCliSupp[3], Nil})
						aAdd(aDoc, {"CF8_LOJA", aCliSupp[4], Nil})					
					Else					
						lRet := .F.
						cXmlRet := "Fornecedor: " + aCliSupp[3] + " não foi encontrado na base de dados da Filial: " + aCliSupp[1] + "Verifique o tipo de operação, ou o conteúdo da Tag CliSupp" 						
						Return {lRet, cXmlRet}										
					EndIf												
				Else
					dbSelectArea("SA1")
					SA1->(dbSetOrder(1))
					
					If 	SA1->(MsSeek(xFilial("SA1")+cCliSupp))					
						aAdd(aDoc, {"CF8_CLIFOR", aCliSupp[3], Nil})
						aAdd(aDoc, {"CF8_LOJA", aCliSupp[4], Nil})						
					Else					
						lRet := .F.
						cXmlRet := "Cliente " + aCliSupp[3] + " não foi encontrado na base de dados da Filial: " + aCliSupp[1] + "Verifique o tipo de operação, ou o conteúdo da Tag CliSupp" 						
						Return {lRet, cXmlRet}															
					EndIf																
				EndIf												

			ElseIF Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_CliSupp:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_CliSupp:Text)

				aCliSupp := Separa(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_CliSupp:Text, '|')

				If Len(aCliSupp[1]) + Len(aCliSupp[2]) > TamSX3("CF8_CLIFOR")[1] + TamSX3("CF8_LOJA")[1]
					lRet := .F.
					cXmlRet := "O campo do Protheus suporta" + AllTrim(cValToChar(TamSX3("CF8_CLIFOR")[1]+ TamSX3("CF8_LOJA")[1] )) + " caracteres" 
					Return {lRet, cXmlRet}
				EndIf				
						
				cCliSupp := 	Padr(SubStr(aCliSupp[1],1,TamSx3("CF8_CLIFOR")[1]),TamSx3("CF8_CLIFOR")[1]) + ;
								Padr(SubStr(aCliSupp[2],1,TamSx3("CF8_LOJA")[1]),TamSx3("CF8_LOJA")[1])
				
				If cOper == "1"
					dbSelectArea("SA2")
					SA2->(dbSetOrder(1))	

					If 	SA2->(MsSeek(xFilial("SA2")+cCliSupp))					
						aAdd(aDoc, {"CF8_CLIFOR", aCliSupp[1], Nil})
						aAdd(aDoc, {"CF8_LOJA", aCliSupp[2], Nil})					
					Else					
						lRet := .F.
						cXmlRet := "Fornecedor: " + aCliSupp[1] + " não foi encontrado na base de dados da Filial: " + xFilial("SA2") + "Verifique o tipo de operação, ou o conteúdo da Tag CliSupp" 						
						Return {lRet, cXmlRet}										
					EndIf												
				Else
					dbSelectArea("SA1")
					SA1->(dbSetOrder(1))
					
					If 	SA1->(MsSeek(xFilial("SA1")+cCliSupp))					
						aAdd(aDoc, {"CF8_CLIFOR", aCliSupp[1], Nil})
						aAdd(aDoc, {"CF8_LOJA", aCliSupp[2], Nil})						
					Else					
						lRet := .F.
						cXmlRet := "Cliente " + aCliSupp[1] + " não foi encontrado na base de dados da Filial: " + xFilial("SA1") + "Verifique o tipo de operação, ou o conteúdo da Tag CliSupp" 						
						Return {lRet, cXmlRet}															
					EndIf																
				EndIf												
			EndIf	
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Tag Codigo do Item         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
			If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ItemCodeInternalId:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ItemCodeInternalId:Text)
								
				cIteExt := oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ItemCodeInternalId:Text

				cIteInt := CFGA070INT( cProduct, 'SB1', 'B1_CODIGO', cIteExt )

				If Empty(cIteInt)
					cIteInt := cIteExt
				EndIf

				aItemCode := Separa(cIteInt, '|')
				
				If Len(AllTrim(aItemCode[3])) > TamSX3("CF8_ITEM")[1]
					lRet := .F.
					cXmlRet := "O campo do Protheus suporta" + AllTrim(cValToChar(TamSX3("CF8_ITEM")[1])) + " caracteres"					
					Return {lRet, cXmlRet}
				EndIf		
								
				cItemCode := 	Padr(SubStr(aItemCode[3],1,TamSx3("CF8_ITEM")[1]),TamSx3("CF8_ITEM")[1])
				
				dbSelectArea("SB1")
				SB1->(dbSetOrder(1))	

				If 	SB1->(MsSeek(xFilial("SB1")+cItemCode))					
					aAdd(aDoc, {"CF8_ITEM", aItemCode[3], Nil})					
				Else					
					lRet := .F.
					cXmlRet := "Item: " + aItemCode[3] + " não foi encontrado na base de dados da Filial: " + aItemCode[1] + "Verifique o conteúdo da Tag ItemCode" 					
					Return {lRet, cXmlRet}										
				EndIf												

			ElseIF Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ItemCode:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ItemCode:Text)
								
				aItemCode := Separa(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ItemCode:Text, '|')
				
				If Len(aItemCode[1]) > TamSX3("CF8_ITEM")[1]
					lRet := .F.
					cXmlRet := "O campo do Protheus suporta" + AllTrim(cValToChar(TamSX3("CF8_ITEM")[1])) + " caracteres"					
					Return {lRet, cXmlRet}
				EndIf		
								
				cItemCode := 	Padr(SubStr(aItemCode[1],1,TamSx3("CF8_ITEM")[1]),TamSx3("CF8_ITEM")[1])
				
				dbSelectArea("SB1")
				SB1->(dbSetOrder(1))	

				If 	SB1->(MsSeek(xFilial("SB1")+cItemCode))					
					aAdd(aDoc, {"CF8_ITEM", aItemCode[1], Nil})					
				Else					
					lRet := .F.
					cXmlRet := "Item: " + aItemCode[1] + " não foi encontrado na base de dados da Filial: " + xFilial("SB1") + "Verifique o conteúdo da Tag ItemCode" 					
					Return {lRet, cXmlRet}										
				EndIf												

			EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Tag Valor de Operacao      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_OperValue:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_OperValue:Text)
				If Len(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_OperValue:Text) > TamSX3("CF8_VLOPER")[1]
					lRet := .F.
					cXmlRet := "O campo do Protheus suporta" + AllTrim(cValToChar(TamSX3("CF8_VLOPER")[1])) + " caracteres" 					
					Return {lRet, cXmlRet}
				EndIf
				
				aAdd(aDoc, {"CF8_VLOPER", Val(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_OperValue:Text), Nil})
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Tag Valor do Saldo	      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Balance:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Balance:Text)
				If Len(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Balance:Text) > TamSX3("CF8_SALDO")[1]
					lRet := .F.
					cXmlRet := "O campo do Protheus suporta" + AllTrim(cValToChar(TamSX3("CF8_SALDO")[1])) + " caracteres" 					
					Return {lRet, cXmlRet}
				EndIf
				
				aAdd(aDoc, {"CF8_SALDO", Val(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Balance:Text), Nil})
			EndIf			

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Tag Base de Pis            ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
			If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_PisBase:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_PisBase:Text)
				If Len(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_PisBase:Text) > TamSX3("CF8_BASPIS")[1]
					lRet := .F.
					cXmlRet := "O campo do Protheus suporta" + AllTrim(cValToChar(TamSX3("CF8_BASPIS")[1])) + " caracteres" 
					Return {lRet, cXmlRet}
				EndIf
				
				aAdd(aDoc, {"CF8_BASPIS", Val(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_PisBase:Text), Nil})
			EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Tag Base de Cofins         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
			If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_PisAliquot:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_PisAliquot:Text)
				If Len(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_PisAliquot:Text) > TamSX3("CF8_ALQPIS")[1]
					lRet := .F.
					cXmlRet := "O campo do Protheus suporta" + AllTrim(cValToChar(TamSX3("CF8_ALQPIS")[1])) + " caracteres" 					
					Return {lRet, cXmlRet}
				EndIf
				
				aAdd(aDoc, {"CF8_ALQPIS", Val(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_PisAliquot:Text), Nil})
			EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Tag Valor de Pis           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
			If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_PisValue:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_PisValue:Text)
				If Len(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_PisValue:Text) > TamSX3("CF8_VALPIS")[1]
					lRet := .F.
					cXmlRet := "O campo do Protheus suporta" + AllTrim(cValToChar(TamSX3("CF8_VALPIS")[1])) + " caracteres" 
					Return {lRet, cXmlRet}
				EndIf
				
				aAdd(aDoc, {"CF8_VALPIS", Val(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_PisValue:Text), Nil})
			EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Tag Base de Cofins         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ						
			If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_CofinsBase:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_CofinsBase:Text)
				If Len(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_CofinsBase:Text) > TamSX3("CF8_BASCOF")[1]
					lRet := .F.
					cXmlRet := "O campo do Protheus suporta" + AllTrim(cValToChar(TamSX3("CF8_BASCOF")[1])) + " caracteres" 
					Return {lRet, cXmlRet}
				EndIf
				
				aAdd(aDoc, {"CF8_BASCOF", Val(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_CofinsBase:Text), Nil})
			EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Tag Aliquota de Cofins     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
			If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_CofinsAliquot:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_CofinsAliquot:Text)
				If Len(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_CofinsAliquot:Text) > TamSX3("CF8_ALQCOF")[1]
					lRet := .F.
					cXmlRet := "O campo do Protheus suporta" + AllTrim(cValToChar(TamSX3("CF8_ALQCOF")[1])) + " caracteres"
					Return {lRet, cXmlRet}
				EndIf
				
				aAdd(aDoc, {"CF8_ALQCOF", Val(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_CofinsAliquot:Text), Nil})
			EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Tag Valor de Cofins        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
			If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_CofinsValue:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_CofinsValue:Text)
				If Len(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_CofinsValue:Text) > TamSX3("CF8_VALCOF")[1]
					lRet := .F.
					cXmlRet := "O campo do Protheus suporta" + AllTrim(cValToChar(TamSX3("CF8_VALCOF")[1])) + " caracteres"  
					Return {lRet, cXmlRet}
				EndIf
				
				aAdd(aDoc, {"CF8_VALCOF", Val(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_CofinsValue:Text), Nil})
			EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Tag Cod BC Credito         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
			If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_BCCode:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_BCCode:Text)
				If Len(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_BCCode:Text) > TamSX3("CF8_CODBCC")[1]
					lRet := .F.
					cXmlRet := "O campo do Protheus suporta" + AllTrim(cValToChar(TamSX3("CF8_CODBCC")[1])) + " caracteres" 
					Return {lRet, cXmlRet}
				EndIf
								
				cBCCode := oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_BCCode:Text
				cBCCode := Padr(SubStr(cBCCode,1,TamSx3("CF8_CODBCC")[1]),TamSx3("CF8_CODBCC")[1])											
												
			 	SX5->(DbSetOrder(1) )
		    	If SX5->(MsSeek(xFilial("SX5") + "MZ" + cBCCode ) )
		    		aAdd(aDoc, {"CF8_CODBCC", cBCCode , Nil})	
		    	Else		    	
		    		lRet := .F.
					cXmlRet := "Codigo BC credito: " + cBCCode + " Não encontrado na base de dados da Filial: '" + xFilial("SX5") + " '"  
					Return {lRet, cXmlRet}		    			    	
		    	EndIf					

			EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Tag Origem do Credito      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
			If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_CredOrigin:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_CredOrigin:Text)
				If Len(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_CredOrigin:Text) > TamSX3("CF8_INDORI")[1]
					lRet := .F.
					cXmlRet := "O campo do Protheus suporta" + AllTrim(cValToChar(TamSX3("CF8_INDORI")[1])) + " caracteres"
					Return {lRet, cXmlRet}
				EndIf
				
				aAdd(aDoc, {"CF8_INDORI", oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_CredOrigin:Text, Nil})
			EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Tag Conta Contabil         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
			If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_LedgerAccountInternalId:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_LedgerAccountInternalId:Text)
				
				cLedExt := oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_LedgerAccountInternalId:Text
				cLedInt := CFGA070INT( cProduct, 'CT1', 'CT1_CONTA', cLedExt )

				If Empty(cLedInt)
					cLedInt := cLedExt
				EndIf

				aLedgerAcc := Separa(cLedInt, '|')

				If Len(AllTrim(aLedgerAcc[3])) > TamSX3("CF8_CODCTA")[1]
					lRet := .F.
					cXmlRet := "O campo do Protheus suporta" + AllTrim(cValToChar(TamSX3("CF8_CODCTA")[1])) + " caracteres"  
					Return {lRet, cXmlRet}
				EndIf
														
				cLedgerAcc := 	Padr(SubStr(aLedgerAcc[3],1,TamSx3("CF8_CODCTA")[1]),TamSx3("CF8_CODCTA")[1])
				
				dbSelectArea("CT1")
				CT1->(dbSetOrder(1))	

				If 	CT1->(MsSeek(xFilial("CT1")+cLedgerAcc))					
					aAdd(aDoc, {"CF8_CODCTA", cLedgerAcc , Nil})				
				Else					
					lRet := .F.
					cXmlRet := "Conta Contábil: " + aLedgerAcc[3] + " não foi encontrada na base de dados da Filial: " + aLedgerAcc[1] + "Verifique o conteúdo da Tag LedgerAccount" 
					Return {lRet, cXmlRet}										
				EndIf
					
			ElseIf Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_LedgerAccount:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_LedgerAccount:Text)

				aLedgerAcc := Separa(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_LedgerAccount:Text, '|')

				If Len(aLedgerAcc[1]) > TamSX3("CF8_CODCTA")[1]
					lRet := .F.
					cXmlRet := "O campo do Protheus suporta" + AllTrim(cValToChar(TamSX3("CF8_CODCTA")[1])) + " caracteres"  
					Return {lRet, cXmlRet}
				EndIf
														
				cLedgerAcc := 	Padr(SubStr(aLedgerAcc[1],1,TamSx3("CF8_CODCTA")[1]),TamSx3("CF8_CODCTA")[1])
				
				dbSelectArea("CT1")
				CT1->(dbSetOrder(1))	

				If 	CT1->(MsSeek(xFilial("CT1")+cLedgerAcc))					
					aAdd(aDoc, {"CF8_CODCTA", cLedgerAcc , Nil})				
				Else					
					lRet := .F.
					cXmlRet := "Conta Contábil: " + aLedgerAcc[1] + " não foi encontrada na base de dados da Filial: " + xFilial("CT1") + "Verifique o conteúdo da Tag LedgerAccount" 
					Return {lRet, cXmlRet}										
				EndIf	

			EndIf			
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Tag Centro de Custo        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
			If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_CostCenter:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_CostCenter:Text)

				If Len(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_CostCenter:Text) > TamSX3("CF8_CODCCS")[1]
					lRet := .F.
					cXmlRet := "O campo do Protheus suporta" + AllTrim(cValToChar(TamSX3("CF8_CODCCS")[1])) + " caracteres"  
					Return {lRet, cXmlRet}
				EndIf

				cCostCenter := oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_CostCenter:Text
				cCostCenter := Padr(SubStr(cCostCenter,1,TamSx3("CF8_CODCCS")[1]),TamSx3("CF8_CODCCS")[1])
				
				dbSelectArea("CTT")
				CTT->(dbSetOrder(1))	

				If 	CTT->(MsSeek(xFilial("CTT")+cCostCenter))					
					aAdd(aDoc, {"CF8_CODCCS", cCostCenter , Nil})				
				Else					
					lRet := .F.
					cXmlRet := "Centro de Custo: " + cCostCenter + " não foi encontrado na base de dados da Filial: " + xFilial("CTT") + "Verifique o conteúdo da Tag CostCenter" 
					Return {lRet, cXmlRet}										
				EndIf	

			EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Tag Descricao da Operacao  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
			If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_OperDescription:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_OperDescription:Text)
				If Len(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_OperDescription:Text) > TamSX3("CF8_DESCPR")[1]
					lRet := .F.
					cXmlRet := "O campo do Protheus suporta" + AllTrim(cValToChar(TamSX3("CF8_DESCPR")[1])) + " caracteres" 
					Return {lRet, cXmlRet}
				EndIf
				
				aAdd(aDoc, {"CF8_DESCPR", oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_OperDescription:Text, Nil})
			EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Tag Tab Natureza de Receita³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
			If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ClTable:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ClTable:Text)

				aClTable := Separa(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ClTable:Text, '|')

				If Len(aClTable) >= 1
					If Len(aClTable[1]) > TamSX3("CF8_TNATRE")[1]
						lRet := .F.
						cXmlRet := "O campo do Protheus suporta" + AllTrim(cValToChar(TamSX3("CF8_TNATRE")[1])) + " caracteres"  
						Return {lRet, cXmlRet}
					EndIf
				
					cClTable := Padr(SubStr(aClTable[1],1,TamSx3("CF8_TNATRE")[1]),TamSx3("CF8_TNATRE")[1])
				Else				
					cClTable := Space(TamSx3("CF8_TNATRE")[1])				
				EndIf
				
				If Len(aClTable) >= 2				
					If Len(aClTable[2]) > TamSX3("CF8_CNATRE")[1]
						lRet := .F.
						cXmlRet := "O campo do Protheus suporta" + AllTrim(cValToChar(TamSX3("CF8_CNATRE")[1])) + " caracteres" 
						Return {lRet, cXmlRet}
					EndIf
										
					cCnatre := Padr(SubStr(aClTable[2],1,TamSx3("CF8_CNATRE")[1]),TamSx3("CF8_CNATRE")[1])
				Else
					cCnatre := Space(TamSx3("CF8_CNATRE")[1])
				EndIf

				If Len(aClTable) >= 3	
					If Len(aClTable[3]) > TamSX3("CF8_GRPNC")[1]
						lRet := .F.
						cXmlRet := "O campo do Protheus suporta" + AllTrim(cValToChar(TamSX3("CF8_GRPNC")[1])) + " caracteres"
						Return {lRet, cXmlRet}
					EndIf
	
					cGrpNc := Padr(SubStr(aClTable[3],1,TamSx3("CF8_GRPNC")[1]),TamSx3("CF8_GRPNC")[1])
				Else
					cGrpNc := Space(TamSx3("CF8_GRPNC")[1])
				EndIf

				If Len(aClTable) >= 4	
					If Len(aClTable[4]) > TamSX3("CF8_DTFIMN")[1] + 2
						lRet := .F.
						cXmlRet := "O campo do Protheus suporta" + AllTrim(cValToChar(TamSX3("CF8_DTFIMN")[1])) + " caracteres"  
						Return {lRet, cXmlRet}
					EndIf									
	
					aClTable[4] := CToD(SubStr(aClTable[4], 9, 2) + "-" + SubStr(aClTable[4], 6, 2) + "-" + SubStr(aClTable[4], 1, 4))
					cDtFim := Padr(SubStr(DtoS(aClTable[4]),1,TamSx3("CF8_DTFIMN")[1]),TamSx3("CF8_DTFIMN")[1])

				EndIF
				
				dbSelectArea("CCZ")
				CCZ->(dbSetOrder(1))	

				If 	CCZ->(MsSeek(xFilial("CCZ")+cClTable+cCnatre+cGrpNc+cDtFim))					
					aAdd(aDoc, {"CF8_TNATRE", cClTable , Nil})
					aAdd(aDoc, {"CF8_CNATRE", cCnatre , Nil})
					aAdd(aDoc, {"CF8_GRPNC", cGrpNc , Nil})			
					aAdd(aDoc, {"CF8_DTFIMN", If (Len(aClTable) >= 4 , aClTable[4],CToD ("//")) , Nil})				
				Else					
					lRet := .F.
					cXmlRet := "Tabela de Natureza de Receitas: " + aClTable[1] + " não foi encontrado na base de dados da Filial: " + xFilial("CCZ") + "Verifique o conteúdo da Tag ClTable" 
					Return {lRet, cXmlRet}										
				EndIf		
	
			EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Tag Pis Cof Org Publico    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
			If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Calculate:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Calculate:Text)
				If Len(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Calculate:Text) > TamSX3("CF8_SCORGP")[1]
					lRet := .F.
					cXmlRet := "O campo do Protheus suporta" + AllTrim(cValToChar(TamSX3("CF8_SCORGP")[1])) + " caracteres" 
					Return {lRet, cXmlRet}
				EndIf
				
				aAdd(aDoc, {"CF8_SCORGP", oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Calculate:Text, Nil})
			EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Tag Projeto                ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
			If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ProjectCode:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ProjectCode:Text)

				If Len(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ProjectCode:Text) > TamSX3("CF8_PROJ")[1]
					lRet := .F.
					cXmlRet := "O campo do Protheus suporta" + AllTrim(cValToChar(TamSX3("CF8_PROJ")[1])) + " caracteres" 
					Return {lRet, cXmlRet}
				EndIf
				
				cProject := 	oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ProjectCode:Text
				cProject := 	Padr(SubStr(cProject,1,TamSx3("CF8_PROJ")[1]),TamSx3("CF8_PROJ")[1])
				
				dbSelectArea("AF8")
				AF8->(dbSetOrder(1))	

				If 	AF8->(MsSeek(xFilial("AF8")+cProject))					
					aAdd(aDoc, {"CF8_PROJ", cProject , Nil})				
				Else					
					lRet := .F.
					cXmlRet := "Código do projeto: " + cProject + " não foi encontrado na base de dados da Filial: " + xFilial("AF8") + "Verifique o conteúdo da Tag ProjectCode" 
					Return {lRet, cXmlRet}										
				EndIf	

			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Tag Cons Receita Bruto     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
			If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_GrossIncome:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_GrossIncome:Text)
				If Len(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_GrossIncome:Text) > TamSX3("CF8_RECBRU")[1]
					lRet := .F.
					cXmlRet := "O campo do Protheus suporta" + AllTrim(cValToChar(TamSX3("CF8_RECBRU")[1])) + " caracteres"  
					Return {lRet, cXmlRet}
				EndIf
				
				aAdd(aDoc, {"CF8_RECBRU", oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_GrossIncome:Text, Nil})
			EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Tag Participante           ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
			If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Participator:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Participator:Text)
				If Len(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Participator:Text) > TamSX3("CF8_PART")[1]
					lRet := .F.
					cXmlRet := "O campo do Protheus suporta" + AllTrim(cValToChar(TamSX3("CF8_PART")[1])) + " caracteres" 
					Return {lRet, cXmlRet}
				EndIf
				aAdd(aDoc, {"CF8_PART", oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Participator:Text, Nil})
			EndIf
		EndIf
		
		If iIf(lRelease, oModel:nOperation != MODEL_OPERATION_DELETE, nOpcx != 5)

		// Trata os itens recebidos
			If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Movement") != "U" .And. Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Movement:_ListOfItens") != "U"
	
				If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Movement:_ListOfItens") != "A"
					XmlNode2Arr(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Movement:_ListOfItens, "_ListOfItens")
				EndIf
				
				For nI := 1 To Len(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Movement:_ListOfItens)
	
					aAdd(aItens, {})
					nPos	:=	Len (aItens)

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Tag Data da Baixa          ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	         	
	          	If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Movement:_ListOfItens["+cValToChar(nI)+"]:_Writeoffdate:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Movement:_ListOfItens[nI]:_Writeoffdate:Text)
						If Len(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Movement:_ListOfItens[nI]:_Writeoffdate:Text) > TamSX3("CF0_DATA")[1]+2
							lRet := .F.
							cXmlRet := "O campo do Protheus suporta" + AllTrim(cValToChar(TamSX3("CF0_DATA")[1])) + " caracteres" 
							Return {lRet, cXmlRet}
						EndIf
	
						dDataCF0 := oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Movement:_ListOfItens[nI]:_Writeoffdate:Text
	            		dDataCF0 := CToD(SubStr(dDataCF0, 9, 2) + "-" + SubStr(dDataCF0, 6, 2) + "-" + SubStr(dDataCF0, 1, 4))
	
						aAdd(aItens[nPos], {"CF0_DATA", dDataCF0 , Nil})
	
					EndIf
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Tag Valor Recebido         ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ					
	          	If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Movement:_ListOfItens["+cValToChar(nI)+"]:_ReceiptValue:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Movement:_ListOfItens[nI]:_ReceiptValue:Text)
						If Len(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Movement:_ListOfItens[nI]:_ReceiptValue:Text) > TamSX3("CF0_RECVLR")[1]
							lRet := .F.
							cXmlRet := "O campo do Protheus suporta" + AllTrim(cValToChar(TamSX3("CF0_RECVLR")[1])) + " caracteres" 
							Return {lRet, cXmlRet}
						EndIf
				
						aAdd(aItens[nPos], {"CF0_RECVLR", Val(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Movement:_ListOfItens[nI]:_ReceiptValue:Text), Nil})
	
					EndIf					
	
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Tag Valor Recebido BC      ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	          	If Type("oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Movement:_ListOfItens["+cValToChar(nI)+"]:_CBReceiptValue:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Movement:_ListOfItens[nI]:_CBReceiptValue:Text)
						If Len(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Movement:_ListOfItens[nI]:_CBReceiptValue:Text) > TamSX3("CF0_RECBAS")[1]
							lRet := .F.
							cXmlRet := "O campo do Protheus suporta" + AllTrim(cValToChar(TamSX3("CF0_RECBAS")[1])) + " caracteres"
							Return {lRet, cXmlRet}
						EndIf
				
						aAdd(aItens[nPos], {"CF0_RECBAS", Val(oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Movement:_ListOfItens[nI]:_CBReceiptValue:Text), Nil})
	
					EndIf              	
	
					If lRet
						aAdd(aItens[nPos], {"CF0_CODIGO", cCode ,Nil})	
						aAdd(aItens[nPos], {"CF0_SEQ",STRZERO(nI,2),Nil})				
					EndIf
											
				Next nI
				
			EndIf			
		EndIf
		// Obtém o InternalId
		cValInt := IntConExt(/*Empresa*/, /*Filial*/, cCode, /*Versão*/)[2]
				
		If lRelease
			oModel:Activate()
			oModelCF8 := oModel:GetModel("MODEL_CF8") // Model parcial da Master (CF8)
			oModelCF0 := oModel:GetModel("MODEL_CF0") // Model parcial da Master (CF0)
			
			// Obtém a estrutura de dados
			aAux := oModelCF8:GetStruct():GetFields()
			aAuxCF0 := oModelCF0:GetStruct():GetFields()
						
			For nI := 1 To Len(aDoc)
				// Verifica se os campos passados existem na estrutura do modelo
				If aScan(aAux, {|x| AllTrim(x[3]) == AllTrim(aDoc[nI][1])}) > 0
					// É feita a atribuição do dado ao campo do Model
					If !oModel:SetValue('MODEL_CF8', aDoc[nI][1], aDoc[nI][2])  .And. ( oModel:nOperation != MODEL_OPERATION_UPDATE)
						lRet := .F.
						cXmlRet := "Não foi possível atribuir o valor " + AllToChar(aDoc[nI][2]) + " ao campo: " + aDoc[nI][1] + "." //"Não foi possível atribuir o valor " " ao campo "
						Return {lRet, cXmlRet}				
					EndIf
				EndIf
			Next nI
	
			//Deleta as linhas existentes se for alteracao
			If nOpcx == 4 
				For nI := 1 to oModel:GetModel( 'MODEL_CF0' ):Length()
					oModel:GetModel( 'MODEL_CF0' ):GoLine(nI)
					oModel:GetModel( 'MODEL_CF0' ):DeleteLine()
				Next nI
			EndIf
	
			nI := 0				
			For nI := 1 To Len(aItens)
				
				If nI > 1 .Or. nOpcx == 4 
					oModel:GetModel( "MODEL_CF0" ):AddLine()
				EndIf
							
				For nX := 1 To Len(aItens[nI]) 
					// Verifica se os campos passados existem na estrutura do modelo
					If aScan(aAuxCF0, {|x| AllTrim(x[3]) == AllTrim(aItens[nI][nX][1])}) > 0
						// É feita a atribuição do dado ao campo do Model
						If !oModel:SetValue('MODEL_CF0', aItens[nI][nX][1], aItens[nI][nX][2]) .And. ( oModel:nOperation != MODEL_OPERATION_UPDATE)
							lRet := .F.
							cXmlRet := "Não foi possível atribuir o valor " + AllToChar(aItens[nI][nX][2]) + " ao campo: " + aItens[nI][nX][1] + "." //"Não foi possível atribuir o valor " " ao campo "
							Return {lRet, cXmlRet}				
						EndIf
					EndIf
				Next nX	
			Next nI			
			
			// Se os dados não são válidos
			If !oModel:VldData()
				// Obtém o log de erros
				aMsgErro := oModel:GetErrorMessage()
				
				cXmlRet := "Mensagem do erro: " + AllToChar(aMsgErro[6]) + CRLF
				cXmlRet += "Mensagem da solução: " + AllToChar(aMsgErro[7]) + CRLF
				cXmlRet += "Valor atribuído: " + AllToChar(aMsgErro[8]) + CRLF
				cXmlRet += "Valor anterior: " + AllToChar(aMsgErro[9]) + CRLF
				cXmlRet += "Id do formulário de origem: "+ AllToChar(aMsgErro[1]) + CRLF
				cXmlRet += "Id do campo de origem: " + AllToChar(aMsgErro[2]) + CRLF
				cXmlRet += "Id do formulário de erro: "+ AllToChar(aMsgErro[3]) + CRLF
				cXmlRet += "Id do campo de erro: "+ AllToChar(aMsgErro[4]) + CRLF
				cXmlRet += "Id do erro: " + AllToChar(aMsgErro[5])
				
				lRet := .F.
				Return {lRet, cXmlRet}
			Else
				// Se o dados foram validados faz-se a gravação efetiva dos dados (commit)
				oModel:CommitData()
			EndIf
			
		EndIf
		
		// Se o evento é diferente de delete
		If iIf(lRelease, oModel:nOperation != MODEL_OPERATION_DELETE, nOpcx != 5)
			// Grava o registro na tabela XXF (de/para)
			CFGA070Mnt(cProduct, cAlias, cField, cValExt, cValInt, .F.)
			ConfirmSX8()
		Else
			// Exclui o registro na tabela XXF (de/para)
			CFGA070Mnt(cProduct, cAlias, cField, cValExt, cValInt, .T.)
		EndIf
		
		// Monta o XML de retorno
		cXMLRet := "<ListOfInternalId>"
		cXMLRet +=     "<InternalId>"
		cXMLRet +=         "<Name>" + 'OtherDocumentsF100' + "</Name>"
		cXMLRet +=         "<Origin>" + cValExt + "</Origin>"
		cXMLRet +=         "<Destination>" + cValInt + "</Destination>"
		cXMLRet +=     "</InternalId>"
		cXMLRet += "</ListOfInternalId>"

	ElseIf cTypeMessage == EAI_MESSAGE_WHOIS // Recebimento da WhoIs
		cXmlRet := "1.000"
	EndIf
	
EndIf

Return {lRet, cXmlRet}

//-------------------------------------------------------------------
/*/{Protheus.doc} IntConExt
Monta o InternalID da Movimentação de acordo com o código
passado no parâmetro.

@param Caracter, cEmpresa, Código da empresa (Default cEmpAnt)
@param Caracter, cFil, Código da Filial (Default cFilAnt)
@param Caracter, cCodigo, Código da Movimentação
@param Caracter, cVersao, Versão da mensagem única (Default 2.000)

@author Fabio V Santana
@version P11
@since 05/01/2015
@return  Array, Array contendo no primeiro parâmetro uma variável
lógica indicando se o registro foi encontrado.
No segundo parâmetro uma variável string com o InternalID
montado.

@sample
IntConExt(, , '001') irá retornar {.T., '01|01|001'}
/*/
//-------------------------------------------------------------------
Static Function IntConExt(cEmpresa, cFil, cCodigo, cVersao)
   Local   aResult  := {}
   Default cEmpresa := cEmpAnt
   Default cFil     := xFilial('CF8')
   Default cVersao  := '1.000'

   If cVersao == '1.000'
      aAdd(aResult, .T.)
      aAdd(aResult, cEmpresa + '|' + RTrim(cFil) + '|' + RTrim(cCodigo))
   Else
      aAdd(aResult, .F.)
      aAdd(aResult, "Versão da rotina não suportada." + Chr(10) + "As versões suportadas são: 1.000" )
   EndIf
Return aResult

//-------------------------------------------------------------------
/*/{Protheus.doc} IntConInt
Recebe um InternalID e retorna o código da Movimentação.

@param Caracter, cInternalID, InternalID recebido na mensagem.
@param Caracter, cRefer, Produto que enviou a mensagem
@param Caracter, cVersao, Versão da mensagem única (Default 2.000)

@author Fabio V Santana
@version P11
@since 05/01/2015
@return Array, Array contendo no primeiro parâmetro uma variável
lógica indicando se o registro foi encontrado no de/para.
No segundo parâmetro uma variável array com a empresa,
filial e o Código da Movimentação.

@sample
IntConInt('01|01|001') irá retornar {.T., {'01', '01', '001'}}
/*/
//-------------------------------------------------------------------
Static Function IntConInt(cInternalID, cRefer, cVersao)
   Local   aResult  := {}
   Local   aTemp    := {}
   Local   cTemp    := ''
   Local   cAlias   := 'CF8'
   Local   cField   := 'CF8_CODIGO'
   Default cVersao  := '1.000'

   cTemp := CFGA070Int(cRefer, cAlias, cField, cInternalID)
   
   If Empty(cTemp)
      aAdd(aResult, .F.)
      aAdd(aResult, "Registro não encontrado no de/para!" + " -> " + cInternalID)
   Else
      If cVersao == '1.000'
         aAdd(aResult, .T.)
         aTemp := Separa(cTemp, '|')
         aAdd(aResult, aTemp)
      Else
         aAdd(aResult, .F.)
         aAdd(aResult, "Versão da rotina não suportada." + Chr(10) + "As versões suportadas são: 1.000")
      EndIf
   EndIf
Return aResult
