#Include "PROTHEUS.CH"    
#Include "FWADAPTEREAI.CH"
#Include "FWMVCDEF.CH"
#Include "MATI035.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MATI035   ºAutor  ³Microsiga           º Data ³  11/07/12   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao de integracao com o adapter EAI para recebimento e  º±±
±±º          ³ envio de informações do cadastro de grupo de produtos (SBM)º±±
±±º          ³ utilizando o conceito de mensagem unica.                   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MATA035                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function MATI035( cXML, nTypeTrans, cTypeMessage ) 

Local aAreaXX4	:= XX4->(GetArea())
Local aArea		:= GetArea()
Local lRet			:= .T. 
Local cXmlRet		:= ""  
Local oXmlGrp		:= Nil
Local cXmlErro	:= ""
Local cXmlWarn	:= "" 
Local lEAIOk    	:= FindFunction("CFGA070MNT")
Local cVersao		:= "1"

If lEAIOk
	If nTypeTrans == TRANS_RECEIVE
		If cTypeMessage == EAI_MESSAGE_BUSINESS .Or. cTypeMessage == EAI_MESSAGE_RESPONSE
			oXmlGrp:= XmlParser( cXml, '_', @cXmlErro, @cXmlWarn)
			If oXmlGrp <> Nil .And. Empty(cXmlErro) .And. Empty(cXmlWarn)
            // Versão da mensagem
            If ValType("oXmlGrp:_TOTVSMessage:_MessageInformation:_version:Text") != "U" .Or. !Empty(oXmlGrp:_TOTVSMessage:_MessageInformation:_version:Text)
               cVersao := Separa(oXmlGrp:_TOTVSMessage:_MessageInformation:_version:Text, ".")[1]
            Else
               lRet    := .F.
               cXmlRet := STR0008 //"Versão da mensagem não informada!"
               Return {lRet, cXmlRet}
            EndIf
         Else
            lRet    := .F.
            cXmlRet := STR0009 //"Erro no parser!"
            Return {lRet, cXmlRet}
         EndIf

         If cVersao == "1"
            aRet := v1000(cXml, nTypeTrans, cTypeMessage)
         ElseIf cVersao == "2"
            aRet := v2000(cXml, nTypeTrans, cTypeMessage, oXmlGrp)
         Else
            lRet    := .F.
            cXmlRet := STR0010 //"A versão da mensagem informada não foi implementada!"
            Return {lRet, cXmlRet}
         EndIf
      ElseIf cTypeMessage == EAI_MESSAGE_WHOIS
         aRet := v2000(cXml, nTypeTrans, cTypeMessage, oXmlGrp)
      Endif
	ElseIf nTypeTrans == TRANS_SEND //Tratamento do envio de mensagens
		aAreak4 := XX4->(GetArea())
		If XX4->(FieldPos("XX4_SNDVER")) > 0
			XX4->(dbSetOrder(1))
			If XX4->(dbSeek(xFilial('XX4') + PADR('MATA035', Len(XX4_ROTINA)) + PADR('FAMILY', Len(XX4_MODEL))))
				If Empty(XX4->XX4_SNDVER)
					lRet    := .F.
					cXmlRet := STR0011 //"Versão não informada no cadastro do adapter."
					Return {lRet, cXmlRet}
				Else
					cVersao := Separa(XX4->XX4_SNDVER, ".")[1]
				EndIf
			Else
				lRet    := .F.
				cXmlRet := STR0012 //"Adapter não encontrado!"
				Return {lRet, cXmlRet}
			EndIf
			If cVersao == "1"
				aRet := v1000(cXml, nTypeTrans, cTypeMessage)
			ElseIf cVersao == "2"
				aRet := v2000(cXml, nTypeTrans, cTypeMessage, oXmlGrp)
			Else
				lRet    := .F.
				cXmlRet := STR0010 //"A versão da mensagem informada não foi implementada!"
				Return {lRet, cXmlRet}
			EndIf
		Else
			aRet := v1000(cXml, nTypeTrans, cTypeMessage) //Se o campo versão não existir chamar a versão 1
		EndIf
		RestArea(aAreaXX4)
	EndIf
	RestArea(aArea)  
Else	
	lRet    := .F.
	cXmlRet := STR0002 // Atualize EAI
EndIf
cXMLRet := EncodeUTF8(cXMLRet)

lRet    := aRet[1]
cXMLRet := aRet[2]

Return { lRet, cXMLRet } 

//-------------------------------------------------------------------
/*/{Protheus.doc} I035Oper
Rotina para integração por EAI 

@since 05/11/2012
@version P11
@params	lStatus    - indicação do status do processamento [Referencia]
@params	cXmlStatus - conteúdo de retorno [Referencia]
@params	oMdlOper   - modelo de dados para rotina automática [Referencia]
@params	oXmlOper   - conteúdo para processamento
@params	cMarca     - sistema com o qual a integração está sendo realizada
@params	cValExtern - chave do registro na aplicação de origem da mensagem
@return	Posicao 1  - LOGICAL - indica o status do processamento
@return	Posicao 2  - CHAR    - Xml/Conteúdo de retorno do processamento
/*/
//-------------------------------------------------------------------
Static Function I035Oper( lStatus, cXmlStatus, oMdlOper, oXmlOper, cMarca, cValExtern, cVersao ) 

Local oMdlCab   := oMdlOper:GetModel('MATA035_SBM')
Local lDeleta   := oMdlOper:GetOperation()==MODEL_OPERATION_DELETE
Local cIntVal   := ""
Local aRet		  := {}

Default cVersao := "001"
                     
If Inclui
	cIntVal := GetSXENum('SBM','BM_GRUPO')
Else
	If cVersao == "001"
		cIntVal := IntFamInt(cValExtern, cMarca, "1.000")
	Else
		cIntVal := IntFamInt(cValExtern, cMarca, "2.000")[2,3]
	Endif
EndIf

If !lDeleta

	If XmlChildEx(oXmlOper, '_BUSINESSCONTENT') <> Nil
	    
		If lStatus 
			lStatus := oMdlCab:SetValue('BM_LENREL', 1)
		EndIf

		If lStatus .And. Inclui .And. !Empty(cIntVal) .And. !Empty(cValExtern)
			lStatus := oMdlCab:SetValue('BM_GRUPO', cIntVal )   
		EndIf
		
		If lStatus .And. XmlChildEx(oXmlOper:_BusinessContent, '_DESCRIPTION') <> Nil 
			lStatus := oMdlCab:SetValue('BM_DESC', oXmlOper:_BusinessContent:_Description:Text)
		EndIf
		
		If lStatus .And. XmlChildEx(oXmlOper:_BusinessContent, '_FAMILYCLASSIFICATIONCODE') <> Nil
			lStatus := oMdlCab:SetValue('BM_TIPGRU', oXmlOper:_BusinessContent:_FamilyClassificationCode:Text)
		EndIf
		
	Else
		lStatus := .F.
		cXmlStatus := STR0007 //'Estrutura invalida, tag "BusinessContent" não existe'
	EndIf

EndIf

lStatus := lStatus .And. oMdlOper:VldData()

If cVersao == "001"
	aRet := IntFamExt(cEmpAnt,xFilial("SBM"),cIntVal,"1.000")
Else
	aRet := IntFamExt(cEmpAnt,xFilial("SBM"),cIntVal,"2.000")
Endif

If aRet[1]
	cIntVal := aRet[2]
Else
	lStatus := .F.
Endif		

If lStatus

	oMdlOper:CommitData()                         
		
	If cVersao <> "001"
		cXmlStatus := '<ListOfInternalId>'
		cXmlStatus += 	'<InternalId>'
		cXmlStatus += 		'<Name>Family</Name>'
		cXmlStatus += 		'<Origin>'+ cValExtern +'</Origin>'
		cXmlStatus += 		'<Destination>'+ cIntVal +'</Destination>'
		cXmlStatus += 	'</InternalId>'
		cXmlStatus += '</ListOfInternalId>'
	Elseif cVersao == "001"
		cXmlStatus := '<ListOfInternalId>'
		cXmlStatus += 	'<Family>'
		cXmlStatus += 		'<Origin>'+ cValExtern +'</Origin>'
		cXmlStatus += 		'<Destination>'+ cIntVal +'</Destination>'
		cXmlStatus += 	'</Family>'
		cXmlStatus += '</ListOfInternalId>'
	EndIf
		
	//De/Para
	If lDeleta
		CFGA070Mnt(    Nil, 'SBM', 'BM_GRUPO', Nil, cIntVal, .T. ) // remove do de/para
	ElseIf Inclui
		CFGA070Mnt( cMarca, 'SBM', 'BM_GRUPO', cValExtern, cIntVal )
	EndIf
	
Else
	If !aRet[1]
		cXmlStatus := aRet[2]
	Else
		//  Identificar erro do modelo para retorno
		cXmlStatus := ApErroMvc( oMdlOper )
	Endif
EndIf

Return { lStatus, cXmlStatus} 

//-------------------------------------------------------------------
/*/{Protheus.doc} ApErroMvc
Apura o erro do mvc retornando uma string 

@since 06/11/2012
@version P11
@params	oModel     - modelo de dados para rotina automática
@return	cErro      - erro apurado no modelo
/*/
//-------------------------------------------------------------------
Static Function ApErroMvc( oModel )

Local cErro  := ' '
Local aErros := oModel:GetErrorMessage()
Local nX     := 0 

For nX := 1 To Len(aErros)
	If Valtype(aErros[nX])=='C'
		cErro += StrTran(StrTran(StrTran(StrTran(aErros[nX],"<",""),"-",""),">",""),"/", "") + ("|")
	EndIf
Next nX

Return cErro

//-------------------------------------------------------------------
/*/{Protheus.doc} v1000
Versão 1 para mensagem Family

@since 16/12/2013
@version P11
/*/
//-------------------------------------------------------------------
Static Function v1000( cXML, nTypeTrans, cTypeMessage )
Local aArea		:= GetArea()
Local lRet			:= .T. 
Local oXmlGrp		:= Nil
Local oModel		:= Nil
Local oXmlBusin	:= Nil
Local cXMLRet		:= ""  
Local cEvento		:= "upsert" 
Local cXmlErro	:= ""
Local cXmlWarn	:= "" 
Local cExtVal		:= ""
Local cMarca		:= ""
Local cAlias		:= "SBM"
Local cCampo		:= "BM_GRUPO"
Local cGrupo		:= ""
Local aRet			:= {}

If ( Type("Inclui") == "U" )
	Private Inclui := .F.
EndIf
If ( Type("Altera") == "U" )
	Private Altera := .F.
EndIf

If ( nTypeTrans == TRANS_RECEIVE ) //Tratamento do recebimento de mensagens
	If ( cTypeMessage == EAI_MESSAGE_BUSINESS ) //Business Message
		oXmlGrp	:= XmlParser( cXML, '_', @cXmlErro, @cXmlWarn)
		If oXmlGrp <> Nil .And. Empty(cXmlErro) .And. Empty(cXmlWarn) //Valida se houve erro no parser	
			cMarca := oXmlGrp:_TotvsMessage:_MessageInformation:_Product:_Name:Text
	    	oModel 	:= FwLoadModel('MATA035')
	    	oXmlBusin	:=oXMlGrp:_TotvsMessage:_BusinessMessage
			If XmlChildEx(oXmlBusin, '_BUSINESSEVENT') <> Nil .And. XmlChildEx(oXmlBusin:_BusinessEvent, '_EVENT' ) <> Nil
				cEvento := oXmlBusin:_BusinessEvent:_Event:Text
				If XmlChildEx(oXmlBusin:_BusinessEvent, '_IDENTIFICATION') <> Nil .And. XmlChildEx(oXmlBusin:_BusinessEvent:_Identification, '_KEY') <> Nil 
					cExtVal := oXmlBusin:_BusinessEvent:_Identification:_Key:Text
				EndIf
				If !Empty(cExtVal)
					DbSelectArea("SBM")
					DbSetOrder(1)
					
					aRet := IntFamInt(cExtVal, cMarca, "1.000")
					
					If !aRet[1] .And. Upper(cEvento) == "UPSERT"
						oModel:SetOperation( MODEL_OPERATION_INSERT )
           	    	Inclui := .T.
           	    	Altera := .F.
           	   Elseif aRet[1] .AND. upper(cEvento) == "UPSERT" .AND. SBM->(DbSeek(xFilial("SBM") + Padr(aRet[2],TamSx3("BM_GRUPO")[1])))
						oModel:SetOperation( MODEL_OPERATION_UPDATE )
						Altera := .T.
						Inclui := .F.
				   Elseif aRet[1] .AND. upper(cEvento) == "DELETE" .AND. SBM->(DbSeek(xFilial("SBM") + Padr(aRet[2],TamSx3("BM_GRUPO")[1])))
						Inclui := .F.
						Altera := .F.
						oModel:SetOperation( MODEL_OPERATION_DELETE )
				   Elseif !aRet[1]
				   		lRet := .F.
				   		cXMLRet := aRet[2]
				   Endif
				   
				   If lRet
				   		lRet := oModel:Activate()
						If lRet
							I035Oper( @lRet, @cXmlRet, @oModel, oXmlBusin, cMarca, cExtVal )
						Else
							cXmlRet := ApErroMvc( oModel )
						EndIf
				   Endif
				Else
					lRet := .F.
					cXMLRet := STR0004 //"Chave do registro não enviada, é necessária para cadastrar o de-para"			
	           EndIf
	        Else
	        	lRet := .F.
	        	cXmlRet := STR0005 //'Tag de operação "Event" inexistente'
	        EndIf
	    Else
	    	lRet := .F.
	    	cXMLRet := 	STR0006 + ' | ' + cXmlErro + ' | ' + cXmlWarn //'Xml mal formatado '
	    EndIf
	ElseIf cTypeMessage == EAI_MESSAGE_RESPONSE //Response Message
		If FindFunction("CFGA070Mnt") //Gravacao do De/Para Codigo Interno X Codigo Externo
			oXmlGrp := XmlParser(cXml, "_", @cXmlErro, @cXmlWarn)
			If oXmlGrp <> Nil .And. Empty(cXmlErro) .And. Empty(cXmlWarn)
				If ValType("oXmlGrp:_TotvsMessage:_MessageInformation:_Product:_Name:Text") <> "U" 					
					cMarca :=  oXmlGrp:_TotvsMessage:_MessageInformation:_Product:_Name:Text
				EndIf
				If ValType("oXmlGrp:_TOTVSMessage:_BusinessMessage:_BusinessEvent:_Identification:_Key:Text") <> "U"
					cExtVal := oXmlGrp:_TOTVSMessage:_BusinessMessage:_BusinessEvent:_Identification:_Key:Text
				EndIf   
				CFGA070INT( cMarca,  cAlias ,cCampo, cExtVal )
			Else
				lRet := .F.
		   	EndIf
		Else
			lRet := .F.
			ConOut(STR0002)	//"Atualize EAI"
		EndIf	
  	ElseIf cTypeMessage == EAI_MESSAGE_WHOIS //WhoIs Message
		cXMLRet := '1.000|2.000|2.001|2.002'
	EndIf
ElseIf nTypeTrans == TRANS_SEND //Tratamento do envio de mensagens	
	cGrupo := SBM->BM_GRUPO
	If Inclui .Or. Altera //-- Inclusao ou Alteracao
		//Monta XML de envio de mensagem unica
		cXMLRet += '<BusinessEvent>'
		cXMLRet +=     '<Entity>Family</Entity>'
		cXMLRet +=     '<Event>' + cEvento + '</Event>'
		cXMLRet +=     '<Identification>'
		cXMLRet +=         '<key name="InternalId">' + xFilial('SBM') + cGrupo + '</key>'
		cXMLRet +=     '</Identification>'	
		cXMLRet += '</BusinessEvent>'

		cXMLRet += '<BusinessContent>'                             
		cXMLRet += 	'<Code>' + cGrupo + '</Code>'
		cXMLRet += 	'<Description>' + SBM->BM_DESC + '</Description>'
		cXMLRet += '</BusinessContent>'
	Else //-- Exclusao
		cEvento := 'delete'
		cXMLRet := '<BusinessEvent>' 
		cXMLRet +=     '<Entity>Family</Entity>'
		cXMLRet +=     '<Event>' + cEvento + '</Event>'
		cXMLRet +=     '<Identification>'
		cXMLRet +=         '<key name="InternalId">' + xFilial('SBM') + cGrupo + '</key>'
		cXMLRet +=     '</Identification>'	
		cXMLRet += '</BusinessEvent>'

		cXMLRet +='<BusinessContent>'
		cXMLRet += 	'<Code>' + cGrupo + '</Code>'
		cXMLRet += 	'<Description>' + SBM->BM_DESC + '</Description>'
		cXMLRet +='</BusinessContent>'

		If FindFunction("CFGA070Mnt")
			CFGA070Mnt(,cAlias,cCampo,, xFilial('SBM')+cGrupo, .T. )
		Endif
	EndIf
EndIf
RestArea(aArea)
Return { lRet, cXMLRet }

//-------------------------------------------------------------------
/*/{Protheus.doc} v2000
Versão 2 para mensagem Family

@since 16/12/2013
@version P11
/*/
//-------------------------------------------------------------------
Static Function v2000( cXML, nTypeTrans, cTypeMessage, oXmlGrp )
Local lRet 		:= .T.
Local lLog			:= FindFunction("AdpLogEAI")
Local cXMLRet		:= ""
Local cEvento		:= "upsert"
Local cXmlErro	:= ""
Local cXmlWarn	:= "" 
Local oXmlBusin	:= NIL
Local cValExt		:= "" //Codigo externo utilizada no De/Para de codigos - Tabela XXF
Local cValInt		:= "" //Codigo interno utilizado no De/Para de codigos - Tabela XXF
Local cAlias		:= "SBM"
Local cCampo		:= 'BM_GRUPO'
Local cMarca		:= ""
Local cError		:= ""
Local nCount		:= 0
Local aRet			:= {}

If ( Type("Inclui") == "U" )
	Private Inclui := .F.
EndIf
If ( Type("Altera") == "U" )
	Private Altera := .F.
EndIf

If ( nTypeTrans == TRANS_RECEIVE ) //Tratamento do recebimento de mensagens

	If ( cTypeMessage == EAI_MESSAGE_BUSINESS ) //Business Message
		cMarca := oXmlGrp:_TotvsMessage:_MessageInformation:_Product:_Name:Text
    	oModel 	:= FwLoadModel('MATA035')
		oXmlBusin	:= oXMlGrp:_TotvsMessage:_BusinessMessage
	 	If XmlChildEx(oXmlBusin, '_BUSINESSEVENT') <> Nil .And. XmlChildEx(oXmlBusin:_BusinessEvent, '_EVENT' ) <> Nil
	 		cEvento := oXmlBusin:_BusinessEvent:_Event:Text		
		 	// InternalId
			If ValType("oXmlGrp:_TOTVSMESSAGE:_BUSINESSMESSAGE:_BUSINESSCONTENT:_INTERNALID:Text") == "C" .And. !Empty(oXmlGrp:_TOTVSMessage:_BusinessMessage:_BusinessContent:_InternalId:Text)
				cValExt := oXmlGrp:_TOTVSMessage:_BusinessMessage:_BusinessContent:_InternalId:Text
       		
	   			aRet := IntFamInt(cValExt, cMarca, "2.000")
	   			
	   			If !aRet[1] .And. Upper(cEvento) == "UPSERT"
	   				Inclui := .T.
       	    	Altera := .F.
       	    	oModel:SetOperation( MODEL_OPERATION_INSERT )
       	    Elseif aRet[1] .And.	Upper(cEvento) == "UPSERT" .AND. SBM->(DbSeek(xFilial("SBM") + Padr(aRet[2,3],TamSx3("BM_GRUPO")[1])))
       	    	Altera := .T.
					Inclui := .F.
					oModel:SetOperation( MODEL_OPERATION_UPDATE )
				Elseif aRet[1] .AND. Upper(cEvento) == "DELETE" .AND. SBM->(DbSeek(xFilial("SBM") + Padr(aRet[2,3],TamSx3("BM_GRUPO")[1])))
       	   		Inclui := .F.
					Altera := .F.
					oModel:SetOperation( MODEL_OPERATION_DELETE )
			   Elseif !aRet[1]
					lRet := .F.
					cXMLRet := aRet[2]
       	   Endif
       	   
       	   If lRet
       	   		lRet := oModel:Activate()
					If lRet
						I035Oper( @lRet, @cXmlRet, @oModel, oXmlBusin, cMarca, cValExt, "002" )
					Else
						cXmlRet := ApErroMvc( oModel )
					EndIf
				Endif
										
	 		Else
	 			lRet := .F.
				cXMLRet := STR0013 //"O código do InternalId é obrigatório!"	
	 		EndIf
	 	Else
        	lRet := .F.
			cXmlRet := STR0005 //"Tag de operação "Event" inexistente"		 	
	 	EndIf
	ElseIf cTypeMessage == EAI_MESSAGE_RESPONSE //Response Message
		oXML	:= XmlParser( cXML, '_', @cXmlErro, @cXmlWarn)
		If oXML <> Nil .And. Empty(cXmlErro) .And. Empty(cXmlWarn)
			// Se não houve erros na resposta
			If Upper(oXML:_TOTVSMessage:_ResponseMessage:_ProcessingInformation:_Status:Text) == "OK"
				// Verifica se a marca foi informada
				If Type("oXML:_TOTVSMessage:_MessageInformation:_Product:_name:Text") != "U" .And. !Empty(oXml:_TOTVSMessage:_MessageInformation:_Product:_name:Text)
					cProduct := oXml:_TOTVSMessage:_MessageInformation:_Product:_name:Text
				Else
					lRet    := .F.
					cXmlRet := STR0014 //"Erro no retorno. O Product é obrigatório!"
					Return {lRet, cXmlRet}
				EndIf
				
				If Type("oXML:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId") != "U"
					// Se não for array
					If Type("oXML:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId") != "A"
						// Transforma em array
						XmlNode2Arr(oXML:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId, "_InternalId")
					EndIf
		
					// Verifica se o código interno foi informado
					If Type("oXML:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId[1]:_Origin:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId[1]:_Origin:Text)
						cValInt := oXML:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId[1]:_Origin:Text
					Else
						lRet    := .F.
						cXmlRet := STR0015 //"Erro no retorno. O OriginalInternalId é obrigatório!"
						Return {lRet, cXmlRet}
					EndIf
					// Verifica se o código externo foi informado
					If Type("oXML:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId[1]:_Destination:Text") != "U" .And. !Empty(oXML:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId[1]:_Destination:Text)
						cValExt := oXML:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId[1]:_Destination:Text
					Else
						lRet    := .F.
						cXmlRet := STR0016 //"Erro no retorno. O DestinationInternalId é obrigatório!"
						Return {lRet, cXmlRet}
					EndIf
					// Obtém a mensagem original enviada
	            	If Type("oXML:_TOTVSMessage:_ResponseMessage:_ReceivedMessage:_MessageContent:Text") != "U" .And. !Empty(oXml:_TOTVSMessage:_ResponseMessage:_ReceivedMessage:_MessageContent:Text)
	              	cXML := Alltrim(oXml:_TOTVSMessage:_ResponseMessage:_ReceivedMessage:_MessageContent:Text)
	            	Else
	              	lRet    := .F.
	               	cXmlRet := STR0017 //"Conteúdo do MessageContent vazio!"
	               	Return {lRet, cXmlRet}
	            	EndIf
					If lLog
						AdpLogEAI(3, "cValInt: ", cValInt)
	               	AdpLogEAI(3, "cValExt: ", cValExt)
	            	EndIf
					oXML := XmlParser( cXML, '_', @cXmlErro, @cXmlWarn) // Faz o parse do XML em um objeto
					If oXML != Nil .And. Empty(cXmlErro) .And. Empty(cXmlWarn) // Se não houve erros no parse
						If Upper(oXML:_TOTVSMessage:_BusinessMessage:_BusinessEvent:_Event:Text) == "UPSERT"
							CFGA070Mnt(cProduct, cAlias, cCampo, cValExt, cValInt, .F.)// Insere / Atualiza o registro na tabela XXF (de/para)
						ElseIf Upper(oXML:_TOTVSMessage:_BusinessMessage:_BusinessEvent:_Event:Text) == "DELETE"
							CFGA070Mnt(cProduct, cAlias, cCampo, cValExt, cValInt, .T.)// Exclui o registro na tabela XXF (de/para)
						Else
						lRet := .F.
						cXmlRet := STR0018 //"Evento do retorno inválido!"
					EndIf
				Endif
			Else
				lRet := .F.
				cXmlRet := STR0018 //"Erro no parser do retorno!"
				Return {lRet, cXmlRet}
			EndIf
		Else
			// Se não for array
			If ValType("oXML:_TOTVSMessage:_ResponseMessage:_ProcessingInformation:_ListOfMessages:_Message") != "A"
				// Transforma em array
				XmlNode2Arr(oXML:_TOTVSMessage:_ResponseMessage:_ProcessingInformation:_ListOfMessages:_Message, "_Message")
			EndIf
            // Percorre o array para obter os erros gerados
			For nCount := 1 To Len(oXML:_TOTVSMessage:_ResponseMessage:_ProcessingInformation:_ListOfMessages:_Message)	
				cError := oXML:_TOTVSMessage:_ResponseMessage:_ProcessingInformation:_ListOfMessages:_Message[nCount]:Text + Chr(10)
			Next nCount
			lRet := .F.
			cXmlRet := cError
		EndIf
	EndIf	
ElseIf cTypeMessage == EAI_MESSAGE_WHOIS //WhoIs Message
	cXMLRet := '1.000|2.000|2.001|2.002'
EndIf

ElseIf nTypeTrans == TRANS_SEND //Tratamento do envio de mensagens	
	//Verifica se é uma exclusão
	cGrupo := SBM->BM_GRUPO
	
	If !Inclui .And. !Altera
		cEvento := 'delete'
		
		//Exclui de/para
		CFGA070Mnt(,"SBM","BM_GRUPO",,cEmpAnt + '|' + xFilial("SBM")+ "|" + cGrupo,.T.)
	EndIf
	
	//Monta XML de envio de mensagem unica
	cXMLRet := '<BusinessEvent>'
	cXMLRet +=     '<Entity>Family</Entity>'
	cXMLRet +=     '<Event>' + cEvento + '</Event>'
	cXMLRet +=     '<Identification>'
	cXMLRet +=         '<key name="Code">' + cGrupo + '</key>'
	cXMLRet +=     '</Identification>'	
	cXMLRet += '</BusinessEvent>'
	
	cXMLRet += '<BusinessContent>'
	cXMLRet += 	'<CompanyId>' + cEmpAnt + '</CompanyId>'
	cXMLRet += 	'<BranchId>' + xFilial("SBM") + '</BranchId>'       
	cXMLRet +=    '<CompanyInternalId>' + cEmpAnt + '|' + xFilial("SBM") + '</CompanyInternalId>'                
	cXMLRet +=    '<Code>' + cGrupo + '</Code>'
	cXMLRet +=    '<InternalId>' + cEmpAnt + '|' + xFilial("SBM")+ "|" + cGrupo + '</InternalId>'
	cXMLRet +=    '<Description>' + _NoTags(AllTrim(SBM->BM_DESC)) + '</Description>'
	cXMLRet +=    '<FamilyType>' + SBM->BM_TIPGRU + '</FamilyType>'
	cXMLRet +=    '<FamilyClassificationCode>' + SBM->BM_CLASGRU + '</FamilyClassificationCode>'
	cXMLRet += '</BusinessContent>'

EndIf

Return { lRet, cXMLRet }

/*/{Protheus.doc} IntFamExt
Monta o internalId do Family 

@since 19/09/14
@version P11

@params	cEmpresa	- Empresa utilizado na integração
@params	cFil		- Filial utilizada na integração
@params	cFamily	- Código do grupo de produto
@params	cVersao	- Versão da mensagem utilizada

@return	Posicao 1  - LOGICAL - indica o status do processamento
@return	Posicao 2  - CHAR    - Xml/Conteúdo de retorno do processamento
/*/

Function IntFamExt(cEmpresa,cFil,cFamily,cVersao)

Local   aResult  := {}

Default cEmpresa := cEmpAnt
Default cFil     := xFilial('SBM')
Default cVersao  := '2.000'

If cVersao == '1.000'
	aAdd(aResult, .T.)
	aAdd(aResult, cFil + cFamily)
ElseIf cVersao == '2.000' .Or. cVersao == '2.001' .Or. cVersao == '2.002'
	aAdd(aResult, .T.)
	aAdd(aResult, cEmpresa + '|' + RTrim(cFil) + '|' + RTrim(cFamily))
Else
	aAdd(aResult, .F.)
	aAdd(aResult, STR0019 + Chr(10) + STR0020 + " 1.000,2.000,2.001,2.002") //"Versão do grupo de produto não suportada." --- "As versões suportadas são:" 
EndIf
Return aResult

/*/{Protheus.doc} IntFamInt
Busca o internalId do Family 

@since 19/09/14
@version P11

@params	cInternalId	- InternalId a ser pesquisado
@params	cRefer			- Marca
@params	cVersao		- Versão da mensagem utilizada

@return	Posicao 1  - LOGICAL - indica o status do processamento
@return	Posicao 2  - CHAR    - Xml/Conteúdo de retorno do processamento
/*/

Function IntFamInt(cInternalID, cRefer, cVersao)

Local   aResult  := {}
Local   aTemp    := {}
Local   cTemp    := ''
Local   cAlias   := 'SBM'
Local   cField   := 'BM_GRUPO'

Default cVersao  := '2.000'

cTemp := CFGA070Int(cRefer, cAlias, cField, cInternalID)
   
If Empty(cTemp)
	aAdd(aResult, .F.)
	aAdd(aResult, STR0021 + " -> " + cInternalID) //"Grupo de produto não encontrado no de/para!"
Else
	If cVersao == '1.000'
		aAdd(aResult, .T.)
		aAdd(aTemp,SubStr(cTemp,TamSx3("BM_FILIAL")[1]+1,TamSX3('BM_GRUPO')[1]))
		aAdd(aResult,aTemp)
	ElseIf cVersao == '2.000' .Or. cVersao == '2.001' .Or. cVersao == '2.002'
		aAdd(aResult, .T.)
		aTemp := Separa(cTemp, '|')
		aAdd(aResult,aTemp)
	Else
		aAdd(aResult,.F.)
		aAdd(aResult,STR0019 + Chr(10) + STR0020 + " 1.000,2.000,2.001,2.002") //"Versão do grupo de produto não suportada." --- "As versões suportadas são:" 
	EndIf
EndIf

Return aResult