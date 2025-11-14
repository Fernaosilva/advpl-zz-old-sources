#Include 'PROTHEUS.CH'
#Include 'FWADAPTEREAI.CH'	//Include para rotinas de integração com EAI
#Include 'FWMVCDEF.CH' 	//Include para rotinas com MVC
#Include 'FATI140.CH'

//-------------------------------------------------------------------
/*/{Protheus.doc} FATI140
Função para processamento de mensagem única do cadastro de categoria
Uso: FATA140

@sample 	FAT140( cXML, nTypeTrans, cTypeMessage)
@param		cXML - Variavel com conteudo xml para envio/recebimento.
			nTypeTrans - Tipo de transacao. (0-Envio/1-Recebimento)
			cTypeMessage - Tipo de mensagem. (20-EAI_MESSAGE_BUSINESS, 21-EAI_MESSAGE_RESPONSE, 22-EAI_MESSAGE_RECEIPT, 23-EAI_MESSAGE_WHOIS)
@return	aRet - Array contendo o resultado da execução e o xml de retorno.
			aRet[1] - (boolean) Indica o resultado da execução da função.
			aRet[2] - (caracter) Mensagem Xml para envio.
@author	Fábio S. dos Santos
@since		08/01/2018
@version	P12.1.17
/*/
//-------------------------------------------------------------------
Function FATI140( cXML, nTypeTrans, cTypeMessage )
Local lRet 		:= .T.				//Indica o resultado da execução da função
Local cXMLRet	:= ''				//Xml que será enviado pela função
Local cError	:= ''				//Mensagem de erro do parse no xml recebido como parâmetro
Local cWarning	:= ''				//Mensagem de alerta do parse no xml recebido como parâmetro
Local nI		:= 0				//Contador de uso geral	
Local oXML 		:= Nil				//Objeto com o conteúdo do arquivo Xml 
Local aRet		:= {.T.,""} 		//Array de retorno da execucao da versao

Default cXML			:= ""            
Default nTypeTrans		:= "3"
Default cTypeMessage	:= ""

If ( nTypeTrans == TRANS_RECEIVE )

	If ( cTypeMessage == EAI_MESSAGE_BUSINESS ) .Or. ( cTypeMessage == EAI_MESSAGE_RESPONSE )
				
		oXML := XmlParser( cXML, '_', @cError, @cWarning )	
		
		If ( ( oXML <> Nil ) .And. ( Empty(cError) ) .And. ( Empty(cWarning) ) )
				
			// Versão da mensagem
	        If Type("oXML:_TOTVSMessage:_MessageInformation:_version:Text") != "U" .Or. !Empty(oXML:_TOTVSMessage:_MessageInformation:_version:Text)
	        	cVersao := StrTokArr(oXML:_TOTVSMessage:_MessageInformation:_version:Text, ".")[1]
	           
	            //Faz chamada da versão especifica   
	           If cVersao == "2"
		            aRet := v2000(cXml, nTypeTrans, cTypeMessage, oXML)
		        Else
		            lRet    := .F.
		            cXmlRet := STR0009 //"A versão da mensagem informada não foi implementada!" 
		            aRet := { lRet , cXMLRet }
		        EndIf
	           
	        Else
	           lRet := .F.
	           cXmlRet := STR0010 //"Versão da mensagem não informada!"
	           aRet := { lRet , cXMLRet }
	        EndIf			
		EndIf
	
	//Recebimento da WhoIs 
	ElseIf ( cTypeMessage == EAI_MESSAGE_WHOIS )		
		cXMLRet := '2.000'
		aRet := { lRet , cXMLRet }
	EndIf								

//Trata o envio de mensagem                                    	
ElseIf ( nTypeTrans == TRANS_SEND )

	cVersao := StrTokArr(RTrim(PmsMsgUVer('COMMERCIALFAMILY','FATA140')), ".")[1]
	
    //Faz chamada da versão especifica   
   	If cVersao == "2"
        aRet := v2000(cXml, nTypeTrans, cTypeMessage, oXML)
    Else
        lRet    := .F.
        cXmlRet := STR0011 //"A versão da mensagem não foi informada ou não foi implementada!" 
        aRet := { lRet , cXMLRet }
    EndIf

EndIf

Return {aRet[1], aRet[2],"COMMERCIALFAMILY"}

//-------------------------------------------------------------------
/*/{Protheus.doc} V2000
Funcao de integracao com o adapter EAI para envio e recebimento do
cadastro de categoria utilizando o conceito de mensagem unica.
@type function
@param Caracter, cXML, Variavel com conteudo xml para envio/recebimento.
@param Numérico, nTypeTrans, Tipo de transacao. (Envio/Recebimento)
@param Caracter, cTypeMessage, Tipo de mensagem. (Business Type, WhoIs, etc)
@param Objeto, oXml, Objeto xml com a mensagem recebida.

@author fabio.santos
@version P12
@since 14/03/2018
@return Array, Array contendo o resultado da execucao e a mensagem Xml de retorno.
		aRet[1] - (boolean) Indica o resultado da execução da função
		aRet[2] - (caracter) Mensagem Xml para envio
/*/
//-------------------------------------------------------------------
Static Function v2000(cXml, nTypeTrans, cTypeMessage, oXml)
Local aArea		:= GetArea()		//Salva contexto do alias atual  
Local aSaveLine	:= FWSaveRows()		//Salva contexto do model ativo
Local aRet 		:= {}				//Array de retorno da função
Local lRet 		:= .T.				//Indica o resultado da execução da função
Local oModel	:= Nil 				//Objeto com o model da categoria
Local oModelACU	:= Nil				//Objeto com o model da master apenas 
Local cVersao	:=	""				//Indica a versao da mensagem  
Local cEvent	:= 'upsert'			//Operação realizada na master e na detail ( upsert ou delete )
Local cXmlRet	:= "" 
Local cError	:= ""
Local cWarning	:= ""       
Local nI		:= 0
Local cValExt		:= ""
Local cValInt		:= ""
Local cMarca		:= ""

Default cXml 			:= ""
Default nTypeTrans 		:= "3"
Default cTypeMessage 	:= ""
Default oXml 			:= ""

// Trata o recebimento de mensagem 
If ( nTypeTrans == TRANS_RECEIVE )
	
	// Recebimento da Business Message
	If ( cTypeMessage == EAI_MESSAGE_BUSINESS )
	
		lRet    := .F.
		cXmlRet := STR0004 //"Esta operação não é suportada por esta integração."
		aRet := { lRet , cXMLRet }	

	//Recebimento da Response Message 
	ElseIf ( cTypeMessage == EAI_MESSAGE_RESPONSE )
		
		//Gravacao do De/Para Codigo Interno X Codigo Externo  
		oXml := XmlParser(cXML, "_", @cError, @cWarning)
		
		If oXml <> Nil .And. Empty(cError) .And. Empty(cWarning)
			If Upper(oXml:_TOTVSMessage:_ResponseMessage:_ProcessingInformation:_Status:Text) == "OK"
				If oXml:_TotvsMessage:_MessageInformation:_Product:_Name:Text <> Nil .And.	!Empty(oXml:_TotvsMessage:_MessageInformation:_Product:_Name:Text)
					cMarca := oXml:_TotvsMessage:_MessageInformation:_Product:_Name:Text
				EndIf
			   	
				If oXml:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId:_Origin:Text <> Nil .And.;
						!Empty(oXml:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId:_Origin:Text)
				
					cValInt := oXml:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId:_Origin:Text
				EndIf
			   	
				If oXml:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId:_Destination:Text <> Nil .And.;
						!Empty(oXml:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId:_Destination:Text)
				
					cValExt := oXml:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId:_Destination:Text
				EndIf
	
				If !Empty(cValExt) .And. !Empty(cValInt)
					If (!CFGA070Mnt(cMarca, "ACU", "ACU_COD", cValExt, cValInt),(lRet := .F.,cXmlRet := STR0006),)//"Não foi possível gravar na tabela De/Para."
				Else
					cXmlRet := STR0008 //"Valor Interno ou Externo em branco, não será possível gravar na tabela De/Para."
					lRet := .F.
				EndIf
			Else //Erro
				If oXml:_TOTVSMessage:_ResponseMessage:_ProcessingInformation:_ListOfMessages:_Message <> Nil
       				//Se não for array
					If ValType(oXml:_TOTVSMessage:_ResponseMessage:_ProcessingInformation:_ListOfMessages:_Message) <> "A"
              			//Transforma em array
						XmlNode2Arr(oXml:_TOTVSMessage:_ResponseMessage:_ProcessingInformation:_ListOfMessages:_Message, "_Message")
					EndIf
	
	          		//Percorre o array para obter os erros gerados
					For nI := 1 To Len(oXml:_TOTVSMessage:_ResponseMessage:_ProcessingInformation:_ListOfMessages:_Message)
						cError := oXml:_TOTVSMessage:_ResponseMessage:_ProcessingInformation:_ListOfMessages:_Message[nI]:Text + CRLF
					Next nI
	
					lRet 	 := .F.
					cXmlRet := cError
				EndIf
			EndIf
	   	EndIf	
	EndIf
// Trata o envio de mensagem             
ElseIf ( nTypeTrans == TRANS_SEND )
	oModel 		:= FWModelActive()					//Instancia objeto com o model completo da tabela de preços
	oModelACU	:= oModel:GetModel( 'ACUMASTER' )	//Instancia objeto com model da master apenas

	//Verifica se a tabela está sendo excluída
	If( ( oModel:GetOperation() == MODEL_OPERATION_DELETE ),cEvent := 'delete',)
	
	//Monta Business Event
	cXMLRet := '<BusinessEvent>'
	cXMLRet +=     '<Entity>CommercialFamily</Entity>'
	cXMLRet +=     '<Event>' + cEvent + '</Event>'
	cXMLRet +=     '<Identification>'
	cXMLRet +=         '<key name="InternalID">' + IntCatExt(, , RTrim(oModelACU:GetValue('ACU_COD')))[2] + '</key>'
	cXMLRet +=     '</Identification>'
	cXMLRet += '</BusinessEvent>'
	
	//Monta a msg do cadastro de categoria
	cXMLRet += '<BusinessContent>'
	
	cXMLRet +=		'<CompanyId>' + cEmpAnt + '</CompanyId>'
	cXMLRet +=		'<BranchId>' + cFilAnt + '</BranchId>'
	cXMLRet +=		'<CompanyInternalId>' + cEmpAnt + '|' + cFilAnt + '</CompanyInternalId>'
	cXMLRet +=		'<Code>' + oModelACU:GetValue('ACU_COD') + '</Code>'
	cXMLRet +=		'<InternalId>' + IntCatExt(, , RTrim(oModelACU:GetValue('ACU_COD')))[2] + '</InternalId>'
	cXMLRet +=		'<Description>' + _NoTags(AllTrim(oModelACU:GetValue('ACU_DESC'))) + '</Description>'
	cXMLRet +=		'<UnitOfMeasureCode/>' 
	cXMLRet +=		'<SuperiorCode>' + AllTrim(oModelACU:GetValue('ACU_CODPAI')) + '</SuperiorCode>'
	//cXMLRet +=		'<CompleteDescription>' + oModelACU:GetValue('ACU_DESC') + '</CompleteDescription>' //IMPLEMENTAÇÃO FUTURA DE CAMPO NOVO
	//cXMLRet +=		'<SortOrder>' + oModelACU:GetValue('') + '</SortOrder>' //IMPLEMENTAÇÃO FUTURA DE CAMPO NOVO
	//cXMLRet +=		'<RegisterSituation>' + oModelACU:GetValue('ACU_MSBLQL') + '</RegisterSituation>' //NÃO SERÁ MAIS UTILIZADO
	cXMLRet +=		'<HideSection>' + oModelACU:GetValue('ACU_MSBLQL') + '</HideSection>'
	
	cXMLRet += '</BusinessContent>'	
			
EndIf
//Restaura ambiente
FWRestRows( aSaveLine )     
RestArea(aArea)

Return {lRet, cXmlRet}

//-------------------------------------------------------------------
/*/{Protheus.doc} IntCatExt
Monta o InternalID da categoria de acordo com o código passado no parâmetro.

@param   cEmpresa   Código da empresa (Default cEmpAnt)
@param   cFil       Código da Filial (Default cFilAnt)
@param   cLocalEst  Código da Categoria
@param   cVersao    Versão da mensagem única (Default 1.000)

@author  Fábio S. dos Santos
@version P12.1.17
@since   08/01/2017
@return  aResult Array contendo no primeiro parâmetro uma variável
         lógica indicando se o registro foi encontrado.
         No segundo parâmetro uma variável string com o InternalID
         montado.

@sample  IntCatExt(,,'01') irá retornar {.T.,'01|01|01'}
/*/
//-------------------------------------------------------------------
Function IntCatExt(cEmpresa, cFil, cCodCat, cVersao)
Local aResult		:= {}
Default cEmpresa	:= cEmpAnt
Default cFil		:= xFilial('ACU')
Default cCodCat		:= ""
Default cVersao		:= '2.000'

aAdd(aResult, .F.)
aAdd(aResult, STR0005 + Chr(10) + STR0001 + " " + STR0002) //"Versão não suportada."#"As versões suportadas são:" "STR0002" "1.000|2.000"

If cVersao == '2.000'
	aResult := {}
	aAdd(aResult, .T.)
	aAdd(aResult, cEmpresa + '|' + RTrim(cFil) + '|' + RTrim(cCodCat))
Endif
	   
Return aResult