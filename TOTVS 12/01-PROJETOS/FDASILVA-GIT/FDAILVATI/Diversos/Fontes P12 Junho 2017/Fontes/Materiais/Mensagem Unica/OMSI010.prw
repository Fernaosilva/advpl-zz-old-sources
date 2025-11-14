#Include 'PROTHEUS.CH'
#Include 'FWADAPTEREAI.CH'	//Include para rotinas de integração com EAI
#Include 'FWMVCDEF.CH' 		//Include para rotinas com MVC
#Include 'OMSI010.CH'

#Define MAX_FILE_LENGTH 600	//Tamanho maximo permitido para o XML gerado (em KB)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Funcao   ³ OMSI010     º Autor ³ Danilo Dias       º Data ³ 04/04/2012  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Desc.    ³ Funcao para processamento de mensagem unica.                 º±±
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
±±º Uso      ³ OSMA010 (IntegDef())                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
//-------------------------------------------------------------------
/*/{Protheus.doc} OMSI010
Função para processamento de mensagem única da Tabela de preços.
Uso: OMSA010

@sample 	OMSI010( cXML, nTypeTrans, cTypeMessage)
@param		cXML - Variavel com conteudo xml para envio/recebimento.
			nTypeTrans - Tipo de transacao. (Envio/Recebimento)
			cTypeMessage - Tipo de mensagem. (Business Type, WhoIs, Request)
@return	aRet - Array contendo o resultado da execução e o xml de retorno.
			aRet[1] - (boolean) Indica o resultado da execução da função.
			aRet[2] - (caracter) Mensagem Xml para envio.
@author	Danilo Dias
@since		11/04/2012
@version	P11 R6
/*/
//-------------------------------------------------------------------
Function OMSI010( cXML, nTypeTrans, cTypeMessage )

Local aArea		:= GetArea()			//Salva contexto do alias atual  
Local aAreaDA0		:= DA0->(GetArea())	//Salva contexto do alias DA0
Local aSaveLine	:= FWSaveRows()		//Salva contexto do model ativo

Local aRet 		:= {}				//Array de retorno da função
Local lRet 		:= .T.				//Indica o resultado da execução da função
Local cXMLRet		:= ''				//Xml que será enviado pela função
Local cError		:= ''				//Mensagem de erro do parse no xml recebido como parâmetro
Local cWarning		:= ''				//Mensagem de alerta do parse no xml recebido como parâmetro
Local cEvent		:= 'upsert'		//Operação realizada na master e na detail ( upsert ou delete )
Local cDataDe		:= ''				//Data inicial da tabela de preços
Local cDataAte		:= ''				//Data final da tabela de preços
Local cDataVig		:= ''				//Data de vigência do item na tabela de preços
Local nI			:= 0				//Contador de uso geral
Local nLen			:= 0				//Quantidade de itens da Tabela de Preço
Local nControl	:= 0
Local cCodTab		:= ''				//Codigo da tabela de preços
Local aHeader		:= {}				//Dados da Master
Local aItens		:= {}				//Dados da Detail
Local aMsgErro		:= {}				//Mensagem de erro na gravação do Model				
Local cLogErro		:= ''				//Log de erro da execução da rotina

Local oXML 		:= Nil				//Objeto com o conteúdo do arquivo Xml
Local oXMLEvent	:= Nil				//Objeto com o conteúdo da BusinessEvent apenas
Local oXMLContent	:= Nil				//Objeto com o conteúdo da BusinessContent apenas

Private oModel 	:= Nil 				//Objeto com o model da tabela de preços
Private oModelDA0	:= Nil				//Objeto com o model da master apenas
Private oModelDA1	:= Nil				//Objeto com o model da detail apenas                

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Trata o recebimento de mensagem                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( nTypeTrans == TRANS_RECEIVE )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Recebimento da Business Message                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ( cTypeMessage == EAI_MESSAGE_BUSINESS )
				
		oXML := XmlParser( cXML, '_', @cError, @cWarning )	
		
		If ( ( oXML <> Nil ) .And. ( Empty(cError) ) .And. ( Empty(cWarning) ) )
		
			oXMLEvent 		:= oXML:_TOTVSMessage:_BusinessMessage:_BusinessEvent
			oXMLContent 	:= oXML:_TOTVSMessage:_BusinessMessage:_BusinessContent
			
			//Guarda o código da tabela recebido na mensagem.
			//Para utilização com De/Para, altere o código aqui para pegar o codigo da tabela XX5
			If ( XmlChildEx( oXMLContent, '_CODE' ) != Nil )
				cCodTab := oXMLContent:_Code:Text
			EndIf
		
			//Carrega model com estrutura da Tabela de Preços
			oModel := FwLoadModel( 'OMSA010' )		
			
			//Posiciona tabela DA0
			dbSelectArea('DA0')
			DA0->( dbSetOrder(1) )	//Filial + Codigo da Tabela | DB0_FILIAL + DB0_CODTAB
			lRet := DA0->( dbSeek( xFilial('DA0') + cCodTab ) )
					
			//Verifica a operação realizada
			If ( Upper( oXMLEvent:_Event:Text ) == 'UPSERT' )
				
				If ( lRet )
					//Alteração
					oModel:SetOperation( MODEL_OPERATION_UPDATE )
				Else
					//Inclusão
					oModel:SetOperation( MODEL_OPERATION_INSERT )
				EndIf
				
			Else
				//Exclusão
				oModel:SetOperation( MODEL_OPERATION_DELETE )
				If ( !lRet )
					cXMLRet := EncodeUTF8(STR0001)	//'Registro não encontrado!'
				EndIf
			EndIf
					
			oModel:Activate()			
			oModelDA0 := oModel:GetModel('DA0MASTER')	//Model parcial Master (DA0)
			oModelDA1 := oModel:GetModel('DA1DETAIL')	//Model parcial Detail (DA1)
			
			If ( oModel:nOperation != MODEL_OPERATION_DELETE )
			
				//Monta array com dados da tabela Master
				aAdd( aHeader, {'DA0_CODTAB', cCodTab, Nil } )			
				aAdd( aHeader, {'DA0_DESCRI', oXmlContent:_Name:Text, Nil } )			
				aAdd( aHeader, {'DA0_DATDE', CToD( oXmlContent:_InitialDate:Text ), Nil } )			
				aAdd( aHeader, {'DA0_DATATE', CToD( oXmlContent:_FinalDate:Text ), Nil } )			
				aAdd( aHeader, {'DA0_HORADE', SubStr( oXmlContent:_InitialHour:Text, 1, 5 ), Nil } )			
				aAdd( aHeader, {'DA0_HORATE', SubStr( oXmlContent:_FinalHour:Text, 1, 5 ), Nil } )
				
				If ( ValType( oXmlContent:_ItensTablePrice:_Item  ) != 'A' )
					XmlNode2Arr( oXmlContent:_ItensTablePrice:_Item, '_ITEM' )
				EndIf
				
				nLen	:= Len( oXmlContent:_ItensTablePrice:_Item )
				aItens 	:= {}
				
				//Monta array com dados da tabela detail
				For nI := 1 To nLen
				
					aAdd( aItens, {} )	
					
					aAdd( aItens[nI], { 'DA1_CODPRO', oXmlContent:_ItensTablePrice:_Item[nI]:_ItemCode:Text, Nil } )
					aAdd( aItens[nI], { 'DA1_PRCVEN', Val( oXmlContent:_ItensTablePrice:_Item[nI]:_MinimumSalesPrice:Text ), Nil  } )
					aAdd( aItens[nI], { 'DA1_VLRDES', Val( oXmlContent:_ItensTablePrice:_Item[nI]:_DiscountValue:Text ), Nil} )
					aAdd( aItens[nI], { 'DA1_PERDES', Val( oXmlContent:_ItensTablePrice:_Item[nI]:_DiscountFactor:Text ), Nil } )
					aAdd( aItens[nI], { 'DA1_DATVIG', CToD( oXmlContent:_ItensTablePrice:_Item[nI]:_ItemValidity:Text ), Nil } )
					
					//Essa linha indica a operação do item e deve ser sempre a ultima
					aAdd( aItens[nI], { 'Event', oXmlContent:_ItensTablePrice:_Item[nI]:_Event:Text, Nil } )
								
				Next nI
			    
			    //Atualiza model com dados recebidos 
				lRet := UpdateData( aHeader, aItens )
				
			EndIf			
			
			If ( lRet )
			
				If oModel:VldData()
					//Grava o model
					oModel:CommitData()
				Else
					//Trata erro de gravação do model
					lRet := .F.
				    aMsgErro := oModel:GetErrorMessage()
				    cLogErro := ''
				    
				    For nI := 1 To Len(aMsgErro)
				    
				    	If ( ValType( aMsgErro[nI] ) == 'C' )
							cLogErro += aMsgErro[nI] + '|'
						EndIf 
						
					Next nI
					
					// Monta XML de Erro de execução da rotina automatica.
					cXMLRet := EncodeUTF8( cLogErro )
				EndIf
						
			EndIf
			
		Else
			//Tratamento no erro do parse Xml
			lRet := .F.
			cXMLRet := STR0002	//'Erro na manipulação do Xml recebido. '
			cXMLRet += IIf ( !Empty(cError), cError, cWarning )
			
			cXMLRet := EncodeUTF8(cXMLRet)
		EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Recebimento da Response Message                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
	ElseIf ( cTypeMessage == EAI_MESSAGE_RESPONSE )
		
		cXMLRet := '<Code>' + DA0->DA0_CODTAB + '</Code>'
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Recebimento da WhoIs                                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
	ElseIf ( cTypeMessage == EAI_MESSAGE_WHOIS )
			
		cXMLRet := '1.000'
	
	EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Trata o envio de mensagem                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
ElseIf ( nTypeTrans == TRANS_SEND )

	oModel 	:= FWModelActive()					//Instancia objeto com o model completo da tabela de preços
	oModelDA0	:= oModel:GetModel( 'DA0MASTER' )	//Instancia objeto com model da master apenas
	oModelDA1	:= oModel:GetModel( 'DA1DETAIL' )	//Instancia objeto com model da detail apenas

	//Verifica se a tabela está sendo excluída
	If ( oModel:nOperation == 5 )
		cEvent := 'delete'
	EndIf
	
	//Carrega os campos data, deixando em branco se não tiverem sido preenchidos
	cDataDe	:= IIf( !Empty( oModelDA0:GetValue('DA0_DATDE') ), cValToChar( oModelDA0:GetValue('DA0_DATDE') ), '' )
	cDataAte	:= IIf( !Empty( oModelDA0:GetValue('DA0_DATATE') ), cValToChar( oModelDA0:GetValue('DA0_DATATE') ), '' )
	
	//Monta Business Event
	cXMLRet := '<BusinessEvent>'
	cXMLRet +=     '<Entity>PriceListHeaderItem</Entity>'
	cXMLRet +=     '<Event>' + cEvent + '</Event>'
	cXMLRet +=     '<Identification>'
	cXMLRet +=         '<key name="InternalID">' + xFilial("DA0") + "|" + oModelDA0:GetValue('DA0_CODTAB') + '</key>'
	cXMLRet +=     '</Identification>'
	cXMLRet += '</BusinessEvent>'
	
	//Monta o cabeçalho da tabela de preços (DA0)
	cXMLRet += '<BusinessContent>'
	cXMLRet += 	'<Code>' + oModelDA0:GetValue('DA0_CODTAB') + '</Code>'
	cXMLRet += 	'<Name>' + oModelDA0:GetValue('DA0_DESCRI') + '</Name>'
	cXMLRet += 	'<InitialDate>' + cDataDe + '</InitialDate>'
	cXMLRet += 	'<FinalDate>' + cDataAte + '</FinalDate>'
	cXMLRet += 	'<InitialHour>' + oModelDA0:GetValue('DA0_HORADE') + ':00' + '</InitialHour>'
	cXMLRet += 	'<FinalHour>' + oModelDA0:GetValue('DA0_HORATE') + ':00'  +'</FinalHour>'
	cXMLRet += 	'<ItensTablePrice>'
	
	//Monta os itens da tabela de preços (DA1)
	For nI := nControl To oModelDA1:Length()
	
		nControl += 1
		oModelDA1:GoLine(nI)
		
		//Carrega o campo data, deixando em branco se não tiver sido preenchido
		cDataVig := IIf( !Empty( oModelDA1:GetValue('DA1_DATVIG') ), cValToChar( oModelDA1:GetValue('DA1_DATVIG') ), '' )
		
		//Somente adiciona o item na mensagem se ele sofreu alguma modificação
		//Se o item foi inserido e deletado não envia
		//No caso de exclusão da tabela de preços, os itens não serão enviados, pois não sofreram alterações
		//Se a rotina foi acionada pela carga inicial envia tudo
		If 	( oModelDA1:IsDeleted() .And. !oModelDA1:IsInserted() ) .Or.;
			( oModelDA1:IsUpdated() .And. !oModelDA1:IsDeleted() ) .Or.;
			( IsInCallStack( 'OMSM010' ) )
		
			cXMLRet += 		'<Item>'
			cXMLRet += 			'<ItemCode>' + oModelDA1:GetValue('DA1_CODPRO') + '</ItemCode>'
			cXMLRet += 			'<MinimumSalesPrice>' + cValToChar( oModelDA1:GetValue('DA1_PRCVEN') ) + '</MinimumSalesPrice>'
			cXMLRet += 			'<DiscountValue>' + cValToChar( oModelDA1:GetValue('DA1_VLRDES') ) + '</DiscountValue>'
			cXMLRet += 			'<DiscountFactor>' + cValToChar( oModelDA1:GetValue('DA1_PERDES') ) + '</DiscountFactor>'
			cXMLRet += 			'<ItemValidity>' + cDataVig + '</ItemValidity>'
			
			//Define a operação no item
			If ( oModelDA1:IsDeleted() )
				cXmlRet +=				'<Event>delete</Event>'
			Else
				cXmlRet +=				'<Event>upsert</Event>'
			EndIf
			
			cXMLRet += 		'</Item>'
			
		EndIf
	
		//Verifica se o Xml atingiu o tamanho maximo
		If ( ( Len(cXmlRet) / 1024 ) > MAX_FILE_LENGTH )
			Exit
		EndIf
		
	Next nI
	
	cXMLRet += 	'</ItensTablePrice>'
	cXMLRet += '</BusinessContent>'	
	
	If ( nControl > oModelDA1:Length() )
		nControl := -1
	EndIf
	
EndIf

//Carrega array de retorno
aRet := {lRet, cXmlRet}

//Restaura ambiente
FWRestRows( aSaveLine )     
RestArea(aAreaDA0)
RestArea(aArea)

Return aRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±º Funcao   ³ UpdateData  º Autor ³ Danilo Dias       º Data ³ 11/04/2012  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Desc.    ³ Funcao para atualizacao do model conforme dados recebidos.   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Param.   ³ oModel - Modelo de dados                                     º±±
±±º          ³ aHeader - Dados da Master (DA0)                              º±±
±±º          ³ aItens - Dados da Detail (DA1)                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Retorno  ³ lRet - Indica se execucao foi bem sucedida.                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º Uso      ³ OSMI010                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
//-------------------------------------------------------------------
/*/{Protheus.doc} UpdateData 
Função para atualização do model conforme dados recebidos via mensagem única.
Uso: OSMI010

@sample 	UpdateData( oModel, aHeader, aItens )
@param		oModel - Modelo de dados a ser alterado (Passado por referência).
			aHeader - Dados da master (DA0).
			aItens - Dados da detail (DA1).
@return	lRet - Inidica se a execução foi bem sucedida
@author	Danilo Dias
@since		11/04/2012
@version	P11 R6
/*/
//-------------------------------------------------------------------
Static Function UpdateData( aHeader, aItens )

//Variaveis de Proteção
Local aSaveLine	:= FWSaveRows()	//Salva contexto do model ativo

//Variáveis da função
Local lRet		:= .T.		//Retorno da função
Local nI		:= 0		//Contador de uso geral
Local nL		:= 0		//Contador de uso geral
Local nCodPro	:= 0		//Posição do Código de Produto no array de itens
Local aBusca	:= {}		//Array para busca do item no Model
Local cEvent	:= ''		//Evento do Item (upsert/delete)
Local lExiste	:= .F.		//Indica se existe o item no Model

//Atualiza Master (DA0)
For nI := 1 To Len(aHeader)
	oModelDA0:SetValue( aHeader[nI][1], aHeader[nI][2] )
Next nI
	
//Atualiza Detail (DA1)
For nI := 1 To Len(aItens)
   
	nCodPro 	:= aScan( aItens[nI], { |nLinha| nLinha[1] == 'DA1_CODPRO' } )	//Posicao do Cod. Produto no array
	cEvent		:= Upper(aItens[nI][Len(aItens[nI])][2])	//Operacao realizada no item
	
	//Monta array para busca do item no Model
	aBusca := {}
	aAdd( aBusca, { 'DA1_CODPRO', aItens[nI][nCodPro][2] } )	
	
	//Busca a linha na Detail de acordo com os dados do array aBusca	
	lExiste := oModelDA1:SeekLine( aBusca )
		
	//Verifica a operação sobre o item	
	If ( cEvent == 'DELETE' )
		If ( lExiste )
			//Se o item foi excluido na origem e existe no destino, exclui do model
			oModelDA1:DeleteLine()
		EndIf
	Else
		//Se não existir o registro na detail adiciona linha
		If ( !lExiste )
			//Verifica se já existe linha em branco na detail antes de incluir
			If ( !oModelDA1:IsEmpty() )
				nAux := oModelDA1:Length()
				If ( !oModelDA1:AddLine() == nAux + 1 )
				     Loop
				EndIf
			EndIf
		EndIf
		
		//Atualiza itens do model com os dados recebidos
		For nL := 1 To Len(aItens[nI])-1
			oModelDA1:SetValue( aItens[nI][nL][1], aItens[nI][nL][2] )
		Next nL			
	EndIf				
Next nI

FWRestRows( aSaveLine )

Return lRet