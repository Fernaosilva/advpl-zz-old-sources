#Include "PROTHEUS.ch"
#Include "FWADAPTEREAI.ch"
#Include "FWMVCDEF.ch"
#Include "FINI035LST.ch"

Static __nTamVA := 0

/*/{Protheus.doc} IntegDef
Função para chamada para processar a mensagem única

@param cXml, XML recebido pelo EAI Protheus
@param nType, Tipo de transação ("0" = TRANS_RECEIVE, "1" = TRANS_SEND)
@param cTypeMsg, Tipo da mensagem do EAI ("20" = EAI_MESSAGE_BUSINESS, "21" = EAI_MESSAGE_RESPONSE
                 "22" = EAI_MESSAGE_RECEIPT, "23" = EAI_MESSAGE_WHOIS)
@param cVersion, Versão da Mensagem Única TOTVS

@author Pedro Alencar
@since 21/09/2016	
@version 12
/*/
Static Function IntegDef( cXml, nType, cTypeMsg, cVersion )  
	Local aRet := {}
	
	aRet := FINI035LST( cXml, nType, cTypeMsg, cVersion )
Return aRet

/*/{Protheus.doc} FINI035LST
Adapter da rotina de cadastro de valores acessórios (mensagem única em formato de lista)

@param cXml, XML da mensagem
@param nType, Determina se é uma mensagem a ser enviada ou recebida (TRANS_SEND ou TRANS_RECEIVE)
@param cTypeMsg, Tipo de mensagem (EAI_MESSAGE_WHOIS, EAI_MESSAGE_RESPONSE ou EAI_MESSAGE_BUSINESS)
@param cVersion, Versão da Mensagem Única TOTVS

@return lRet, Indica se a mensagem foi processada com sucesso
@return cXmlRet, XML de retorno do adapter

@author Pedro Alencar
@since 21/09/2016
@version 12
/*/
Function FINI035LST( cXml, nType, cTypeMessage, cVersion  )
	Local aArea := GetArea()
	Local lRet := .T.
	Local cXMLRet := ""

	If ( nType == TRANS_RECEIVE )

		If ( cTypeMessage == EAI_MESSAGE_WHOIS )

			cXmlRet := "1.000"

		ElseIf ( cTypeMessage == EAI_MESSAGE_BUSINESS )
		
			lRet := RecBusXML( cXml, @cXMLRet )
		
		EndIf
		
	Endif

	RestArea( aArea )

Return {lRet, cXmlRet, "LISTOFCOMPLEMENTARYVALUE"}

/*/{Protheus.doc} RecBusXML
Função para tratar o XML recebido na mensagem de Business Content

@param cXml, XML recebido
@param cXMLRet, Variável com a mensagem de resposta. Passada por referência.
@return lRet, Indica se processou a mensagem recebida com sucesso

@author Pedro Alencar
@since 21/09/2016
@version 12
/*/
Static Function RecBusXML( cXml, cXMLRet )
	Local lRet := .T.
	Local oXML := Nil
	Local cEvent := ""
	Local cMarca := ""
	Local cPathBC := "/TOTVSMessage/BusinessMessage/BusinessContent/"
	Local cVAExt := ""
	Local cVAInt := ""
	Local nOperation := 0
	Local cChaveVA := ""
	Local oModelVA := Nil
	Local oModelFKC := Nil
	Local cDescVA := ""
	Local cEnabled := ""
	Local cAction := ""
	Local cValType := ""
	Local cApplic := ""
	Local cPeriodo := ""
	Local cCarteira := ""
	Local cFatorDia := ""
	Local cCodVA := ""
	Local cCodVAAux := ""
	Local cVarCTB := ""
	Local aLstVA := {}
	Local aAuxList := {}
	Local nX := 0
	Local nY := 0
	Local cTag := ""
	Local cVarAux := ""
	Local nLenFKC := 0
	Local nLinhaFKC := 0
	Local aErroFKC := {}
	Local aDePara := {}
	
	oXML := tXMLManager():New()
	lRet := oXML:Parse( cXml )

	If lRet
		__nTamVA := TamSX3("FKC_CODIGO")[1]
		
		//Carrega o modelo de dados
		oModelVA := FWLoadModel( "FINI035LST" )				
		oModelVA:SetOperation( MODEL_OPERATION_UPDATE ) //Sempre define a operação como alteração, pois será feito um tratamento por item da grid, visto que o master nesse caso é fake
		oModelVA:Activate()
	
		cEvent := Upper( oXml:XPathGetNodeValue( "/TOTVSMessage/BusinessMessage/BusinessEvent/Event" ) )
		cMarca := oXml:XPathGetAtt( "/TOTVSMessage/MessageInformation/Product", "name" )
		
		//Loop na tag de lista de valores acessórios
		aLstVA := oXml:XPathGetChildArray( cPathBC + "ListOfComplementaryValues" )
		For nX := 1 to Len( aLstVA )
			aAuxList := oXml:XPathGetChildArray( aLstVA[nX][2] )
			
			//Loop nas tags de cada item da lista de valores acessórios
			For nY := 1 to Len( aAuxList )
			
				//Pega o nome da tag e o valor da mesma
				cTag := AllTrim( aAuxList[nY][1] )
				cVarAux := aAuxList[nY][3]
				
				//Se for exclusão de valor acessório, só lê a tag de internalId
				If cEvent == "DELETE"
				
					If cTag == "InternalId"
						
						cVAExt := cVarAux
						If !Empty( cVAExt )
							lRet := TrataIdVA( cVAExt, cEvent, cMarca, @nOperation, @cVAInt, @cCodVA, @cXmlRet )
							Exit
						Else
							lRet := .F.
							cXmlRet := STR0001 + "InternalId" //"Tag obrigatória não informada: "
						Endif
						
					Endif					
				
				Else //Se for inclusão de valor acessório, lê todas as tags do XML
				
					//Verifica qual é a tag e faz os tratamentos necessários para guardar o valor de cada uma delas
					Do Case
						
						Case cTag == "InternalId"
							
							cVAExt := cVarAux
							If !Empty( cVAExt )
								lRet := TrataIdVA( cVAExt, cEvent, cMarca, @nOperation,, @cCodVA, @cXmlRet )
							Else
								lRet := .F.
								cXmlRet := STR0001 + "InternalId" //"Tag obrigatória não informada: "
							Endif														
							
						Case cTag == "Description"
							
							cDescVA := cVarAux
							If Empty( Alltrim( cDescVA ) )						
								lRet := .F.
								cXmlRet := STR0002 //"A descrição do valor acessório não foi informada."
							Endif														
							
						Case cTag == "Enabled"
						
							//Indica se o VA está ativo ou não
							cEnabled := cVarAux
							cEnabled := Iif( cEnabled == "false", "2", "1" )
						
						Case cTag == "Code"
							
							//Código do VA - Se não houver valor na tag, então define um sequencial automaticamente
							If nOperation <> MODEL_OPERATION_UPDATE 
								cCodVAAux := cVarAux
								If Empty( Alltrim( cCodVAAux ) )
									cCodVAAux := ProxCodVA()
								Endif							
							Endif
							
						Case cTag == "Action"
							
							//Ação (Soma ou Subtrai)
							cAction := cVarAux
							If ! Empty( Alltrim( cAction ) )
								cAction := Iif( cAction == "add", "1", "2" )							
							Else
								lRet := .F.
								cXmlRet := STR0001 + "Action" //"Tag obrigatória não informada: "
							Endif
						
						Case cTag == "ValueType"
						
							//Tipo de Valor (Valor ou Percentual)
							cValType := cVarAux
							If ! Empty( Alltrim( cValType ) )
								cValType := Iif( cValType == "percentage", "1", "2" )							
							Else
								lRet := .F.
								cXmlRet := STR0001 + "ValueType" //"Tag obrigatória não informada: "
							Endif
						
						Case cTag == "Application"
						
							//Aplicação do valor acessório (Antes/Depois da data de vencimento ou fixo)
							cApplic := cVarAux
							If ! Empty( Alltrim( cApplic ) )
								cApplic := Iif( cApplic == "before", "1", Iif( cApplic == "after", "2", "3" ) )							
							Else
								lRet := .F.
								cXmlRet := STR0001 + "Application" //"Tag obrigatória não informada: "
							Endif
						
						Case cTag == "Periodicity"
						
							//Período de aplicação do valor acessório (Único, Diário, Mensal ou Anual)
							cPeriodo := cVarAux
							If ! Empty( Alltrim( cPeriodo ) )							
								//Verifica se é um dos valores aceitos pelo Protheus
								If cPeriodo $ ( "single|daily|monthly|yearly" ) 
									If cPeriodo == "single"
										cPeriodo := "1" //ùnico
									ElseIf cPeriodo == "daily"
										cPeriodo := "2" //Diário
									Elseif cPeriodo == "monthly" 
										cPeriodo := "3" //Mensal
									Else
										cPeriodo := "4" //Anual
									Endif																						
								Else
									lRet := .F.
									cXmlRet := STR0003 + "Periodicity." + STR0004 + cPeriodo + ". " + STR0005 + "single|daily|monthly|yearly." //"Valor da tag incompatível com o Protheus: ", " Valor informado: ", "Valores aceitos: "
								Endif														
							Else
								lRet := .F.
								cXmlRet := STR0001 + "Periodicity" //"Tag obrigatória não informada: "
							Endif	
						
						Case cTag == "Portfolio"
						
							//Carteira (Pagar, Receber ou Ambas)
							cCarteira := cVarAux
							If Empty( Alltrim( cCarteira ) )
								lRet := .F.
								cXmlRet := STR0001 + "Portfolio" //"Tag obrigatória não informada: "
							Endif
						
						Case cTag == "DayFactor"
						
							//Fator Dia
							cFatorDia := cVarAux
							If Empty( Alltrim( cFatorDia ) )
								cFatorDia := "0"							
							Endif																				
											
					End Case
				
				Endif
				
				If !lRet
					Exit
				Endif
				
			Next nY
			
			If lRet
				oModelFKC := oModelVA:GetModel( "FKCDETAIL" )
				
				If cEvent == "DELETE" //Se for exclusão
					If oModelFKC:SeekLine( { { "FKC_CODIGO", cCodVA } } )
						oModelFKC:DeleteLine( )
						aAdd( aDePara, cVAInt ) //Adiciona o InternalId para exclusão da XXF após gravação do model
					Else
						lRet := .F. 
						cXmlRet := STR0006 + cCodVA //"Erro ao excluir valor acessório. O valor informado não foi encontrado no Protheus: "
					Endif
				Else
				
					If nOperation == MODEL_OPERATION_UPDATE //Se for alteração
						If !oModelFKC:SeekLine( { { "FKC_CODIGO", cCodVA } } )
							lRet := .F. 
							cXmlRet := STR0007 + cCodVA //"Erro ao alterar valor acessório. O valor informado não foi encontrado no Protheus: "
						Endif
					Else //Se for inclusão
						If !oModelFKC:IsEmpty()
							
							nLenFKC := oModelFKC:Length()
							nLinhaFKC := oModelFKC:AddLine()
							If nLinhaFKC == nLenFKC + 1
								oModelFKC:GoLine( nLinhaFKC )
							Else
								lRet := .F.					
								aErroFKC := oModel:GetErrorMessage()
								cXmlRet :=	_NoTags( STR0008 + aErroFKC[4] + " - " + aErroFKC[6] ) //"Erro ao incluir valor acessório:"
																
								aSize ( aErroFKC, 0 )
								aErroFKC := Nil
								Exit
							Endif														
							
						Endif
						
						If lRet
							cCodVA := cCodVAAux							
							//Campos que só serão informados na inclusão (não podem ser alterados) 
							oModelFKC:SetValue( "FKC_CODIGO", cCodVA )
							oModelFKC:SetValue( "FKC_ACAO", cAction )
							oModelFKC:SetValue( "FKC_TPVAL", cValType )
							oModelFKC:SetValue( "FKC_APLIC", cApplic )
							oModelFKC:SetValue( "FKC_PERIOD", cPeriodo )
							oModelFKC:SetValue( "FKC_RECPAG", cCarteira )
							oModelFKC:SetValue( "FKC_NDIAS", Val( cFatorDia ) )
							cVarCTB := ProxVarCTB()
							oModelFKC:SetValue( "FKC_VARCTB", cVarCTB )							
						Endif
						
					Endif
					
					If lRet
						//Campos que podem ser alterados
						oModelFKC:SetValue( "FKC_DESC", cDescVA )
						oModelFKC:SetValue( "FKC_ATIVO", cEnabled )
						
						//Adiciona o InternalId para gravação da XXF após gravação do model
						cVAInt := F035MntInt( FWxFilial( "FKC" ), cCodVA )
						aAdd( aDePara, { cVAInt, cVAExt } )
					Endif				
					
					//Limpa as variáveis para não dar problema no próximo loop
					cCodVAAux := ""
					cCodVA := ""
					cAction := ""
					cValType := ""
					cApplic := ""
					cPeriodo := ""
					cCarteira := ""
					cFatorDia := ""
					cVarCTB := ""
				Endif
																
			Else
				Exit
			Endif
						
		Next nX
		
		If lRet
			
			lRet := oModelVA:VldData()
			If !lRet
				cXmlRet := cValToChar(oModelVA:GetErrorMessage()[4]) + ' - '
				cXmlRet += cValToChar(oModelVA:GetErrorMessage()[5]) + ' - '
				cXmlRet += cValToChar(oModelVA:GetErrorMessage()[6])
				cXmlRet := _NoTags( cXmlRet )
				
				If nOperation == MODEL_OPERATION_INSERT
					RollBackSX8()
				Endif
			Else
				oModelVA:CommitData()											
				If nOperation == MODEL_OPERATION_INSERT
					ConfirmSX8()
				Endif
				
				If cEvent == "UPSERT"
				
					cXMLRet := "<ListOfInternalId>"			
					For nX := 1 to Len( aDePara )															
						//Inclui o registro de de/para (XXF)
						CFGA070Mnt( cMarca, "FKC", "FKC_CODIGO", aDePara[nX][2], aDePara[nX][1], .F. )
						
						cXMLRet += "<InternalId>"
						cXMLRet +=     "<Name>ComplementaryValueInternalId</Name>"
						cXMLRet +=     "<Origin>" + aDePara[nX][2] + "</Origin>" //Valor recebido da outra marca
						cXMLRet +=     "<Destination>" + aDePara[nX][1] + "</Destination>" //Valor interno gerado no Protheus
						cXMLRet += "</InternalId>"
					Next nX 				
					cXMLRet += "</ListOfInternalId>"
					
				ElseIf cEvent == "DELETE"
				
					For nX := 1 to Len( aDePara )					
						//Exclui o registro de de/para (XXF)
						CFGA070Mnt( cMarca, "FKC", "FKC_CODIGO",, aDePara[nX], .T. )
					Next nX
					
				Endif			
			EndIf
			
		Endif
		
		oModelFKC := Nil
		oModelVA:DeActivate()
		oModelVA := Nil
										
	Else
		cXmlRet := STR0009 //"Houve um erro no tratamento do XML. Verifique se o mesmo está sendo informado corretamente."
	EndIf
	
	aSize ( aLstVA, 0 )
	aLstVA := Nil
	aSize ( aAuxList, 0 )
	aAuxList := Nil
	aSize ( aDePara, 0 )
	aDePara := Nil
	oXML := Nil
	DelClassIntF()
	
Return lRet

/*/{Protheus.doc} F035GetInt
Função para pegar o código Protheus do valor acessório a partir do código externo

@param cCodigo, InternalID recebido na mensagem
@param cMarca, Produto que enviou a mensagem
@return aRet, Vetor contendo os campos da chave primaria do valor acessório
@sample Exemplo de retorno: { .T., { "T1", "D MG 01", "000001" }, "T1|D MG 01|000001" }

@author Pedro Alencar
@since 21/09/2016
@version 12
/*/
Function F035GetInt( cCodigo, cMarca )
	Local cValInt := ""
	Local aRet := {}
	Local aAux := {}
	Local nX := 0
	Local aCampos := {cEmpAnt, "FKC_FILIAL", "FKC_CODIGO"}

	cValInt := CFGA070Int( cMarca, "FKC", "FKC_CODIGO", cCodigo )
	If Empty( cValInt )
		aAdd( aRet, .F. )
	Else
		aAux := Separa( cValInt, "|" )

		aAdd( aRet, .T. )
		aAdd( aRet, aAux )
		aAdd( aRet, cValInt )

		aRet[2][1] := Padr( aRet[2][1], Len(cEmpAnt) )

		//Garante que o tamanho dos campos esteja correto
		For nX := 2 To Len( aRet[2] )
			aRet[2][nX] := Padr( aRet[2][nX], TamSX3(aCampos[nx])[1] )
		Next nX
	EndIf

Return aRet

/*/{Protheus.doc} F035MntInt
Função para montar a chave interna do valor acessório no Protheus

@param cFilVA, Filial da tabela de valores acessórios
@param cCodVA, Código do valor acessório 

@author Pedro Alencar
@since 21/09/2016
@version 12
/*/
Function F035MntInt( cFilVA, cCodVA )
	Local cRet := ""
	Default cFilVA := FWxFilial( "FKC" )

	cRet := cEmpAnt + "|" + RTrim(cFilVA) + "|" + RTrim(cCodVA)
Return cRet

/*/{Protheus.doc} ProxCodVA
Rotina para retornar o Proximo numero para gravação de código

@return cRet, Código sequêncial válido

@author Pedro Alencar
@since 21/09/2016
@version 12
/*/
Static Function ProxCodVA()
	Local aAreaFKC := {}
	Local cRet := ""
	Local lLivre := .F.
	
	aAreaFKC := FKC->( GetArea() )
	cRet := GetSxeNum( "FKC", "FKC_CODIGO" )
	FKC->( dbSetOrder( 1 ) ) //FKC_FILIAL + FKC_CODIGO
	
	While !lLivre
		If FKC->( msSeek( FWxFilial("FKC") + cRet ) )
			ConfirmSX8()
			cRet := GetSxeNum( "FKC", "FKC_CODIGO" )
		Else
			lLivre := .T.
		Endif
	Enddo
	
	FKC->( RestArea( aAreaFKC ) )
Return cRet

/*/{Protheus.doc} ProxVarCTB
Rotina para retornar o Proximo código válido para variável contábil
do cadastro de valores acessórios

@return cRet, Código sequêncial válido

@author Pedro Alencar
@since 21/09/2016
@version 12
/*/
Static Function ProxVarCTB()
	Local cRet := ""
	Local cVarCTB := GetMV( "MV_VARCVA", , "VACTB001" )
	Local lValido := .F.
	
	//Loop para encontrar o próximo codigo sequencial disponível
	While !lValido
		//Valida se o código já não está em uso
		lValido := F035VldVar( cVarCTB )
		
		//Se o código já estiver em uso, incrementa e tenta validar novamente 
		If !lValido
			cVarCTB := Soma1( cVarCTB )
		Endif
	EndDo
	
	//Pega o código válido para retornar para a gravação dos campos
	cRet := cVarCTB
	
	//Atualiza o parâmetro com o próximo código a ser utilizado
	cVarCTB := Soma1( cVarCTB )
	PutMV( "MV_VARCVA", cVarCTB )
Return cRet

/*/{Protheus.doc} ModelDef
Modelo de dados em grid (para gravação de lista em uma única transação)

@author Pedro Alencar 	
@since 21/09/2016
@version 12
/*/	
Static Function ModelDef()
	Local oModel := MPFormModel():New( "FINI035LST" )
	Local oStruModel := FWFormModelStruct():New()
	Local oFKC := FWFormStruct( 1, "FKC" )
	Local aRelation := { { "FKC_FILIAL", "FWxFilial('FKC')" }, { "FKC_FILIAL", "FILIAL" } }
	Local bLoad := {|oFieldModel, lCopy| loadField(oFieldModel, lCopy)}
	
	oStruModel:AddField( "Filial", "Filial", "FILIAL", "C", Len(cFilAnt), 0, { || .T. }, { || .F. },,.F., {|| FWBuildFeature( STRUCT_FEATURE_INIPAD,"xFilial('FKC')") } )
	
	oModel:AddFields( "FAKEMASTER",, oStruModel,,,bLoad )
	oModel:AddGrid( "FKCDETAIL", "FAKEMASTER", oFKC )
	
	oModel:SetRelation( "FKCDETAIL", aRelation, FKC->( IndexKey( 1 ) ) ) //FKC_FILIAL+FKC_CODIGO
	
	oModel:GetModel("FKCDETAIL"):SetUniqueLine( {"FKC_CODIGO"} )
	oModel:GetModel("FKCDETAIL"):SetOptional( .T. )

	oModel:SetDescription( STR0010 ) //"Valores Acessórios"
	oModel:GetModel("FAKEMASTER"):SetDescription( STR0010 ) //"Valores Acessórios"
	oModel:GetModel("FKCDETAIL"):SetDescription( STR0010 ) //"Valores Acessórios"
	
	oModel:SetPrimaryKey({})
Return oModel

/*/{Protheus.doc} TrataIdVA
Função para tratar o InternalId recebido no valor acessório e definir a operação que será executada

@param cVAExt, ExternalId do valor acessório recebido no XMl.
@param cEvent, Evento da mensagem (UPSERT ou DELETE).
@param cMarca, Marca que está enviando a mensagem.
@param nOperation, Operação que será executada no processamento (inclusão ou exclusão). Passada por referência.
@param cVAInt, Retorna o InternalId encontrado no de/para Protheus. Passado por referência.
@param cXMLRet, Variável com a mensagem de resposta. Passada por referência.
@return lRet, Indica se a operação foi definida com sucesso.

@author Pedro Alencar
@since 21/09/2016
@version 12
/*/
Static Function TrataIdVA( cVAExt, cEvent, cMarca, nOperation, cVAInt, cCodVA, cXmlRet )
	Local lRet := .T.
	Local aRetVA := {}
	Default cVAExt := ""
	Default cEvent := ""
	Default cMarca := ""
	Default nOperation := 0	
	Default cVAInt := ""
	Default cCodVA := ""
	Default cXmlRet := ""
	
	aRetVA := F035GetInt( cVAExt, cMarca )
	
	If aRetVA[1]		
		If cEvent == "UPSERT"
			nOperation := MODEL_OPERATION_UPDATE
			
			cVAInt := aRetVA[3]
			
			If Len( aRetVA[2] ) >= 3
				cCodVA :=  PadR( aRetVA[2][3], __nTamVA ) 
			Else
				lRet := .F.
				cXmlRet := STR0011 //"Houve um problema no de/para do internalId do valor acessório. Verifique se o de/para está cadastrado corretamente no Protheus."
			Endif
		ElseIf cEvent == "DELETE"
			nOperation := MODEL_OPERATION_DELETE
			cVAInt := aRetVA[3]
			
			If Len( aRetVA[2] ) >= 3
				cCodVA :=  PadR( aRetVA[2][3], __nTamVA ) 
			Else
				lRet := .F.
				cXmlRet := STR0011 //"Houve um problema no de/para do internalId do valor acessório. Verifique se o de/para está cadastrado corretamente no Protheus."
			Endif
		Endif										 
	Else			
		If cEvent == "UPSERT"
			nOperation := MODEL_OPERATION_INSERT
		ElseIf cEvent == "DELETE"
			lRet := .F.
			cXmlRet := STR0012 + cVAExt //"Não foi possível encontrar o valor acessório para realizar a exclusão: "
		Endif			
	Endif
	
	aSize ( aRetVA, 0 )
	aRetVA := Nil	
Return lRet

/*/{Protheus.doc} loadField
Função para carregar valores no formfield fake do modelo

@author Pedro Alencar
@since 21/09/2016
@version 12
/*/
Static Function loadField( oFieldModel, lCopy )
	Local aLoad := {}

	aAdd(aLoad, {xFilial("FKC")})
	aAdd(aLoad, 1)
Return aLoad