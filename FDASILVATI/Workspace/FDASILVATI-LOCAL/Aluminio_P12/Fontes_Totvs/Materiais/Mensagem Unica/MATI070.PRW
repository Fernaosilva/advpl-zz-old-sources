#INCLUDE "PROTHEUS.CH"       
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "FWADAPTEREAI.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³INTEGDEF  ºAutor  ³Wilson.Godoi         º Data ³ 08/03/2012 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Descri‡„o ³ M.U Cadastramento de Banco          			              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MATI070()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ºDesc.     ³Função para a interação com EAI                             º±±
±±º          ³envio e recebimento                                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/   
Function MATI070( cXml, nType, cTypeMsg )  

Local lRet				:= .T.
Local cXmlRet			:= ''
Local aSave				:= GetArea()
Local aSaveSA6			:= {} 
Local aRet				:= {} 

Private lMsErroAuto		:= .F.
Private lMsHelpAuto		:= .T.
Private lAutoErrNoFile	:= .T.
Private oXmlA070		:= Nil 
Private oXmlBusMsg		:= Nil

dbSelectArea('XX4')
aAreaXX4 := XX4->(GetArea())

If XX4->(FieldPos("XX4_SNDVER")) > 0
	XX4->(dbSetOrder(1))
	If XX4->(dbSeek(Xfilial('XX4') + PADR('MATA070', Len(XX4_ROTINA)) + PADR('BANK', Len(XX4_MODEL))))
		If Empty(XX4->XX4_SNDVER)
			lRet    := .F.
			cXmlRet := "Versão não informada no cadastro do adapter."
			Return {lRet, cXmlRet}
		Else
			cVersao := Separa(XX4->XX4_SNDVER, ".")[1]
		EndIf
	Endif
Endif
RestArea(aAreaXX4)

dbSelectArea( 'SA6' )
aSaveSA6 := SA6->( GetArea() )
SA6->( dbSetOrder(1)) 

Do Case 
	// verificação do tipo de transação recebimento ou envio
	// trata o envio
	Case ( nType == TRANS_SEND )
		If cVersao == "1"
            aRet := v1000(cXml, nType, cTypeMsg)
         ElseIf cVersao == "2"
            aRet := v2000(cXml, nType, cTypeMsg)
         Else
            lRet    := .F.
            cXmlRet :=  "A versão da mensagem informada não foi implementada!"
            Return {lRet, cXmlRet}
         EndIf
	Case ( nType == TRANS_RECEIVE )
	Do Case 
	
		//EAI_MESSAGE_WHOIS == retorno da versão do XML para o solicitante
		//condição tratada pelo FrameWork
		Case ( cTypeMsg == EAI_MESSAGE_WHOIS ) 
			cXmlRet := '1.000|2.000|2.001'
         	
		Case ( cTypeMsg == EAI_MESSAGE_RESPONSE )
			If cVersao == "1"
          		aRet := v1000(cXml, nType, cTypeMsg)
         	ElseIf cVersao == "2"
          		aRet := v2000(cXml, nType, cTypeMsg)
         	Else
          		lRet    := .F.
            	cXmlRet :=  "A versão da mensagem informada não foi implementada!"
            	Return {lRet, cXmlRet}
         	EndIf
		
		 
		Case ( cTypeMsg == EAI_MESSAGE_RECEIPT )         
			cXmlRet := '<TAGX>RECEPCAO RECEIPT MESSAGE</TAGX>'

		//EAI_MESSAGE_BUSINESS == necessário tratar o xml
		//e realizar a operação
		Case ( cTypeMsg == EAI_MESSAGE_BUSINESS )
			If cVersao == "1"
          		aRet := v1000(cXml, nType, cTypeMsg)
         	ElseIf cVersao == "2"
          		aRet := v2000(cXml, nType, cTypeMsg)
         	Else
          		lRet    := .F.
            	cXmlRet :=  "A versão da mensagem informada não foi implementada!"
            	Return {lRet, cXmlRet}
         	EndIf
	End Case	
End Case

RestArea(aSaveSA6)
RestArea( aSave )

if LEN(aRet)<=0
	cXmlRet:=EncodeUTF8(cXmlRet)
else
   lRet    := aRet[1]
   cXMLRet := aRet[2]
endif

Return { lRet, cXmlRet } 
//-------------------------------------------------------------------
/*{Protheus.doc} M70MontInt
Recebe um registro no Protheus e gera o InternalId deste registro

@param		cFil		Filial do Registro
@Param		cCod	Codigo do banco
@param		cAgencia	Numero da agencia
@param		cConta		Numeo da conta

@author  Jandir Deodato
@version P11.8
@since   30/04/13
@return  cRetorno - Retorna o InternalId do registro

@sample  exemplo de retorno - {'Empresa'|'xFilial'|'codigo'|'Agencia'|'Conta}}
								//		01		02				03		04			05		
*/			
//-------------------------------------------------------------------
Function M70MontInt(cFil,cCod,cAgencia,cConta)

Local cRetCode:=''

Default cFil:=xFilial('SA6')

cFil:=xFilial("SA6",cFil)

cRetCode:=cEmpAnt+'|'+rTrim(cFil)+'|'+rTrim(cCod)+'|'+rTrim(cAgencia)+'|'+rTrim(cConta)


Return cRetCode

//-------------------------------------------------------------------
/*{Protheus.doc} M70GetInt
Recebe um codigo, busca seu internalId e faz a quebra da chave

@param   cCode		 InternalID recebido na mensagem.
@param   cMarca      Produto que enviou a mensagem


@author  Jandir Deodato
@version P11.8
@since   30/04/13
@return  aRetorno Array contendo os campos da chave primaria do titulo a receber,a sequencia da baixa  e o seu internalid.

@sample  exemplo de retorno - {.T., {'Empresa', 'xFilial', 'Codigo', 'Agencia', 'Conta},InternalId}
*/										//   01          02         03        04       05     
//-------------------------------------------------------------------


Function M70GetInt(cCode, cMarca)
//a função já esta implementada para a ocasiao de implementar a recepção da baixa.
Local cValInt	:= ''
Local aRetorno	:= {}
Local aAux		:= {}
Local nX		:= 0
Local aCampos	:= {cEmpAnt,'A6_FILIAL','A6_COD','A6_AGENCIA','A6_NUMCON'}

cValInt := CFGA070Int(cMarca,'SA6','A6_COD',cCode)

If !Empty(cValInt)
	aadd(aRetorno,.T.)
	aAux := Separa(cValInt,'|')
	aadd(aRetorno,aAux)
	aadd(aRetorno,cValInt)
	aRetorno[2][1] := Padr(aRetorno[2][1],Len(cEmpAnt))
	For nX := 2 To Len(aRetorno[2]) //corrigindo  o tamanho dos campos
		aRetorno[2][nX] := Padr(aRetorno[2][nX],TamSX3(aCampos[nx])[1])
	Next nX
Else
	aAdd(aRetorno,.F.)
Endif
Return aRetorno


static function v1000( cXml, nType, cTypeMsg )
Local lRet				:= .T.
Local cXmlRet			:= ''
Local cEvent			:= 'upsert'
Local cErroXml			:= ""
Local cWarnXml			:= ""
Local lTagEvent			:= .F.
Local lVarMem			:= .F.
Local lRequest			:= .F.
Local aSA6proc			:= {}
Local aSave				:= GetArea()
Local aSaveSA6			:= {}
local cError			:= ""
Local aErrorlog			:= {}  
Local cCod				:= ''
Local cAgencia			:= ''
Local cConta			:= '' 
Local aValInt			:= {} 
Local cLogErro			:= ""    
Local nCount			:= 0 
Local aCab				:= {}
Local nOpcExec			:= 3
Local cMarca			:= ''
Local cAlias			:= 'SA6'
Local cField			:= 'A6_COD'
Local cValInt			:= ''
Local cValExt			:= ''
Local cWarning			:= ''
Local oModel			:= FwModelActive()

Do Case 
// verificação do tipo de transação recebimento ou envio
// trata o envio
Case ( nType == TRANS_SEND )
	//	Tratar o envio inserindo as informações
	
	If (Type("INCLUI")<>"U" .and. TYPE("ALTERA")<>"U" .and. ( !INCLUI .AND. !ALTERA )) .or. Valtype(oModel)=="O" .and. AllTrim(oModel:GetId())=="MATA070" .and. oModel:GetOperation()==MODEL_OPERATION_DELETE 
		cEvent := 'delete' 
		cValInt := M70MontInt(,SA6->A6_COD,SA6->A6_AGENCIA,SA6->A6_NUMCON)// xFilial('SA6') + SA6->A6_COD + SA6->A6_AGENCIA + SA6->A6_NUMCON
		If FindFunction('CFGA070Mnt')
			If !Empty(cValInt) 
				//Exclui quando vem de outro ERP
				CFGA070Mnt(, cAlias, cField,, cValInt, .T. )  // Deleta o XXF
			Endif			  	
		Endif			
	EndIf
	
	M->A6_COD 		:= SA6->A6_COD
	M->A6_NUMBCO	:= SA6->A6_NUMBCO
	M->A6_NOME 		:= SA6->A6_NOME
	M->A6_NREDUZ	:= SA6->A6_NREDUZ
	M->A6_AGENCIA	:= SA6->A6_AGENCIA
	M->A6_NOMEAGE	:= SA6->A6_NOMEAGE
	M->A6_END		:= SA6->A6_END
	M->A6_MUN 		:= SA6->A6_MUN
	M->A6_BAIRRO	:= SA6->A6_BAIRRO
	M->A6_EST		:= SA6->A6_EST
	M->A6_PAISBCO	:= SA6->A6_PAISBCO
	M->A6_CEP		:= SA6->A6_CEP
	M->A6_CXPOSTA	:= SA6->A6_CXPOSTA
	M->A6_CONTATO	:= SA6->A6_CONTATO
	M->A6_TEL		:= SA6->A6_TEL
	M->A6_FAX       := SA6->A6_FAX
	M->A6_NUMCON	:= SA6->A6_NUMCON
	M->A6_CONTA		:= SA6->A6_CONTA
	
	cXMLRet := '<BusinessEvent>'
	cXMLRet +=     '<Entity>BANK</Entity>'
	cXMLRet +=     '<Event>' + cEvent + '</Event>'	//variável upsert para atualização ou 
	cXMLRet +=		'<Identification>'
	cXMLRet +=         '<key name="InternalId">' +M70MontInt(, M->A6_COD,M->A6_AGENCIA,M->A6_NUMCON)/* xFilial('SA6') + M->A6_COD + M->A6_AGENCIA + M->A6_NUMCON*/ +'</key>'
	cXMLRet +=     '</Identification>'			
	cXMLRet += '</BusinessEvent>'    
	cXMLRet += '<BusinessContent>'      
	cXMLRet +=	  '<Code>'  					+ M->A6_COD + '</Code>'
	cXMLRet +=	  '<Febraban>'  				+ M->A6_NUMBCO + '</Febraban>'
	cXMLRet +=    '<Name>' 						+ M->A6_NOME + '</Name>'
	cXMLRet +=	  '<ShortName>'  				+ M->A6_NREDUZ + '</ShortName>'
	cXMLRet +=    '<ListOfAgency>'
	cXMLRet += 		 '<Agency>'    
	cXMLRet +=    		'<Number>' 	  			+ M->A6_AGENCIA + '</Number>'  	//Número da Agência
	cXMLRet +=    		'<Name>' 				+ M->A6_NOMEAGE + '</Name>'		//Nome da Agência  
	cXMLRet +=   		'<Address>'		 
	cXMLRet +=    			'<Address>'  		+ M->A6_END + '</Address>'  //Rua/AV.
	cXMLRet +=    			'<Number>' 	 		+ '</Number>'   			//Numero Endereço // Não tem no Protheus
	cXMLRet +=    			'<Complement>' 		+ '</Complement>'  			//complemento Endereço // Não tem no Protheus
	cXMLRet +=   			'<City>'  
	cXMLRet +=    				'<Code>'   		+ '</Code>'   					//Código da Cidade
	cXMLRet +=    				'<Description>' + M->A6_MUN + '</Description>'  //Cidade Endereço
	cXMLRet +=   			'</City>'
	cXMLRet +=    			'<District>' 		+ M->A6_BAIRRO + '</District>'	//Distrito 				 
	cXMLRet +=   			'<State>'  
	cXMLRet +=    				'<Code>'   		+ M->A6_EST + '</Code>'			//Sigla Estado Endereço
	cXMLRet +=    				'<Description>' + Posicione("SX5",1,xFilial("SX5")+ "12" + Alltrim(SA6->A6_EST),"X5DESCRI()","") + '</Description>'  	//Nome  Estado //SX5
	cXMLRet +=   			'</State>'
	cXMLRet +=   			'<Country>'  
	cXMLRet +=    				'<Code>'   		+ '</Code>'   					  //Codigo Pais 
	cXMLRet +=    				'<Description>' + M->A6_PAISBCO + '</Description>'  //Nome do Pais 
	cXMLRet +=   			'</Country>'
	cXMLRet +=    			'<ZIPCode>' 		+ M->A6_CEP + '</ZIPCode>'		  //CEP
	cXMLRet +=    			'<Region>' 			+  '</Region>'					  //Região 				 
	cXMLRet +=    			'<POBox>' 			+ M->A6_CXPOSTA + '</POBox>'		  //Caixa Postal
	cXMLRet +=   		'</Address>'								
	cXMLRet +=   		'<ContactInformation>'   
	cXMLRet +=    			'<Code>' 			+  '</Code>'					  //Codigo do Contato
	cXMLRet +=    			'<Title>' 			+  '</Title>'					  //Titulo
	cXMLRet +=    			'<Name>' 			+ M->A6_CONTATO + '</Name>'		  //Nome do Contato				
	cXMLRet +=    			'<Department>' 		+  '</Department>'				  //Depto. do Contato
	cXMLRet +=   			'<CommunicationInformation>'
	cXMLRet +=    				'<PhoneNumber>' 		+ M->A6_TEL + '</PhoneNumber>'	// Numero Telefone
	cXMLRet +=    				'<PhoneExtension>' 		+  '</PhoneExtension>'			// Numero DDD
	cXMLRet +=    				'<FaxNumber>' 	   		+ M->A6_FAX + '</FaxNumber>'  	// Numero fax
	cXMLRet +=    				'<FaxNumberExtension>' 	+  '</FaxNumberExtension>'		// Numero DDD fax
	cXMLRet +=    				'<HomePage>' 			+  '</HomePage>'				// Numero HomePage
	cXMLRet +=    				'<Email>' 				+  '</Email>' 					// Numero Email																				
	cXMLRet +=   			'</CommunicationInformation>'
	cXMLRet +=   			'<Address>'		 
	cXMLRet +=    				'<Address>'  		+ '</Address>'  	//Rua/AV.
	cXMLRet +=    				'<Number>' 	 		+ '</Number>'   	//Numero Endereço // Não tem no Protheus
	cXMLRet +=    				'<Complement>' 		+ '</Complement>'  	//complemento Endereço // Não tem no Protheus
	cXMLRet +=   				'<City>'  
	cXMLRet +=    					'<Code>'   		+ '</Code>'   		//Codigo da Cidade
	cXMLRet +=    					'<Description>' + '</Description>'  //Nome da Cidade 
	cXMLRet +=   				'</City>'
	cXMLRet +=    				'<District>' 		+ '</District>'		//Distrito 				 
	cXMLRet +=   				'<State>'  
	cXMLRet +=    					'<Code>'   		+ '</Code>'			//Sigla Estado Endereço
	cXMLRet +=    					'<Description>' + '</Description>'  //Nome  Estado //SX5
	cXMLRet +=   				'</State>'
	cXMLRet +=   				'<Country>'  
	cXMLRet +=    					'<Code>'   		+ '</Code>'   		//Codigo Pais 
	cXMLRet +=    					'<Description>' + '</Description>'  //Nome do Pais 
	cXMLRet +=   				'</Country>'
	cXMLRet +=    				'<ZIPCode>' 		+ '</ZIPCode>'		//CEP
	cXMLRet +=    				'<Region>' 			+ '</Region>'					//Região 				 
	cXMLRet +=    				'<POBox>' 			+ '</POBox>'		//Caixa Postal
	cXMLRet +=   			'</Address>'								
	cXMLRet +=   		'</ContactInformation>'
	cXMLRet +=    		'<ListOfAccount>'
	cXMLRet += 		 		'<Account>' 
	cXMLRet +=					'<CompanyId>'  	   		 + cEmpAnt + '</CompanyId>'
	cXMLRet +=    				'<Number>' 	  			 + M->A6_NUMCON + '</Number>'  	//Número da conta
	cXMLRet +=    				'<Name>' 	  			 + '</Name>'   			    	//Nome da Conta
	cXMLRet +=    				'<AccountantAccountCode>'+ M->A6_CONTA + '</AccountantAccountCode>'  	//Codigo da Conta Contabil
	cXMLRet +=   	 		'</Account>'								
	cXMLRet +=    		'</ListOfAccount>' 												
	cXMLRet +=   	 '</Agency>'								
	cXMLRet +=    '</ListOfAgency>'								
	cXMLRet += '</BusinessContent>'					

// verificação do tipo de transação recebimento ou envio		
// trata o recebimento
Case ( nType == TRANS_RECEIVE )
	Do Case 
	//EAI_MESSAGE_WHOIS == retorno da versão do XML para o solicitante
	//condição tratada pelo FrameWork
		
		
	//-- Quando Recebemos de Fora então fazemos a Gravacao do De/Para Codigo Interno X Codigo Externo	
	Case ( cTypeMsg == EAI_MESSAGE_RESPONSE )
		 
  		If FindFunction("CFGA070Mnt")
			oXmlA070 := XmlParser(cXml, "_", @cError, @cWarning) 

			If oXmlA070 <> Nil .And. Empty(cError) .And. Empty(cWarning)
				If Type("oXmlA070:_TotvsMessage:_MessageInformation:_Product:_Name:Text") <> "U" 					
					cMarca :=  oXmlA070:_TotvsMessage:_MessageInformation:_Product:_Name:Text
				EndIf
   				If Type("oXmlA070:_TOTVSMessage:_ResponseMessage:_ReturnContent:_OriginInternalID:Text") <> "U"	
   					cValInt := oXmlA070:_TOTVSMessage:_ResponseMessage:_ReturnContent:_OriginInternalID:Text
   				EndIf
   				If Type("oXmlA070:_TOTVSMessage:_ResponseMessage:_ReturnContent:_DestinationInternalID:Text") <> "U"	
   	   				cValExt := oXmlA070:_TOTVSMessage:_ResponseMessage:_ReturnContent:_DestinationInternalID:Text
   				EndIf 
   	  
				If !Empty(cValExt) .And. !Empty(cValInt)
    				//Inclui ou Altera a Devolução do Envio para Outro ERP
    				If !CFGA070Mnt( cMarca, cAlias, cField, cValExt, cValInt )
						lRet    := .F. 
					Else
						lRet    := .T. 
					Endif
				Else
					lRet    := .F. 
				Endif			   	
   			EndIf	
    	EndIf
    	
    //EAI_MESSAGE_BUSINESS == necessário tratar o xml
	//e realizar a operação
    Case ( cTypeMsg == EAI_MESSAGE_BUSINESS )
		oXmlA070 := XmlParser(cXml, "_", @cErroXml, @cWarnXml)

		// testando a existência de BusinessEvent
		If oXmlA070 <> Nil .And. Empty(cErroXml) .And. Empty(cWarnXml)
			// atalho para acesso aos dados
			If ( XmlChildEx( oXmlA070:_TOTVSMessage, '_BUSINESSMESSAGE' ) <> nil )
				oXmlBusMsg := oXmlA070:_TOTVSMessage:_BusinessMessage
 					
 					// Recebe Nome do Produto (ex: RM ou PROTHEUS) e guarda na variavel cMarca
				If Type("oXmlA070:_TotvsMessage:_MessageInformation:_Product:_Name:Text") <> "U" 					
					cMarca :=  oXmlA070:_TOTVSMessage:_MessageInformation:_Product:_Name:Text
				EndIf
				
				// Recebe o codigo da Conta no Cadastro externo e guarda na variavel cValExt
   					If Type("oXmla070:_TOTVSMessage:_BusinessMessage:_BusinessEvent:_Identification:_key:Text") <> "U"	
   	    				cValExt := oXmla070:_TOTVSMessage:_BusinessMessage:_BusinessEvent:_Identification:_key:Text
   					EndIf
                  
				//----------------------------------------------------------------------------------------
				//-- procura a Marca,Alias,Codigo na Tabela XXF de De/Para para ver se Existe o Código
				//----------------------------------------------------------------------------------------
   				If FindFunction("CFGA070INT")
					//Apens verifica se existe o Registro no XXF para saber se é Inclusão, Alteração ou Exclusão	
   					aValInt := M70GetInt(cValExt, cMarca)//CFGA070INT( cMarca,  cAlias , cField, cValExt )  
   					If aValInt[1]
   						cValInt:=aValInt[3]
   					Endif
				Endif 
				
				SA6->( dbSetOrder(1))         
   				If Upper(oXmla070:_TOTVSMessage:_BusinessMessage:_BusinessEvent:_Event:Text) == "UPSERT"                                                             
					If !Empty( cValInt )
						SA6->(dbSeek(aValint[2][2]+aValint[2][3]+aValint[2][4]+aValint[2][5]))
						nOpcExec:= 4
 	   				Else
   						nOpcExec:= 3			   			   
					Endif
  				Else
  					nOpcExec:= 5  
   				Endif  

				If nOpcExec==3
					
					If Type("oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Code:Text") <> "U"
						cCod:=Padr(oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Code:Text,TamSX3("A6_COD")[1])
					Endif
					
					If Type("oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfAgency:_Agency:_Number:Text") <> "U"
  						cAgencia:=Padr(oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfAgency:_Agency:_Number:Text,TamSX3("A6_AGENCIA")[1])
   					Endif               

					If Type("oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfAgency:_Agency:_ListOfAccount:_Account:_Number:Text") <> "U"
						cConta:=Padr(oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfAgency:_Agency:_ListOfAccount:_Account:_Number:Text,TamSX3("A6_NUMCON")[1])
					EndIf
					
					If SA6->(DbSeek(xFilial('SA6')+cCod+cAgencia+cConta))
						While .T.
							cCod:=GetSXENum('SA6','A6_COD')
							If !SA6->(DbSeek(xFilial('SA6')+cCod+cAgencia+cConta))
								Exit
							Else
								ConfirmSx8()
							Endif
						EndDo
					Endif

				ElseIf !Empty(cValInt)
					cCod:=aValint[2][3]
					cAgencia:=aValint[2][4]
					cConta:=aValint[2][5]
				Endif

				Aadd( aCab, { "A6_COD", cCod, Nil })
				Aadd( aCab, { "A6_AGENCIA", cAgencia, Nil })
				Aadd( aCab, { "A6_NUMCON",cConta, Nil })
				
				If Type("oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Name:Text") <> "U"
					Aadd( aCab, { "A6_NOME", oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Name:Text, Nil })
   				Endif                                                                                           
				
				If Type("oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Febraban:Text") <> "U"
					Aadd( aCab, { "A6_NUMBCO", oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Febraban:Text, Nil })
   	 			Endif					    
				
				If Type("oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ShortName:Text") <> "U"
					Aadd( aCab, { "A6_NREDUZ", oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ShortName:Text, Nil })
   				Endif                                
   	
   				//ListOfAgency:_Agency                                                           
				If Type("oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfAgency:_Agency:_Name:Text") <> "U"
  					Aadd( aCab, { "A6_NOMEAGE", oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfAgency:_Agency:_Name:Text, Nil })
   				Endif
   				
   				//Address					   	
				If Type("oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfAgency:_Agency:_Address:_Address:Text") <> "U"
  					Aadd( aCab, { "A6_END", oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfAgency:_Agency:_Address:_Address:Text, Nil })
   				Endif    
   				
   				//City              
				If Type("oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfAgency:_Agency:_Address:_City:_Description:Text") <> "U"
  					Aadd( aCab, { "A6_MUN", oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfAgency:_Agency:_Address:_City:_Description:Text, Nil })
   				Endif                  

				If Type("oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfAgency:_Agency:_Address:_District:Text") <> "U"
  					Aadd( aCab, { "A6_BAIRRO", oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfAgency:_Agency:_Address:_District:Text, Nil })
   				Endif
				
				//State
				If Type("oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfAgency:_Agency:_Address:_State:_Code:Text") <> "U"
  					Aadd( aCab, { "A6_EST", oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfAgency:_Agency:_Address:_State:_Code:Text, Nil })
   				Endif   	
   				
   				//Country
				If Type("oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfAgency:_Agency:_Address:_Country:_Description:Text") <> "U"
  					Aadd( aCab, { "A6_PAISBCO", oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfAgency:_Agency:_Address:_Country:_Description:Text, Nil })
   				Endif


				If Type("oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfAgency:_Agency:_Address:_ZIPCode:Text") <> "U"
  					Aadd( aCab, { "A6_CEP", oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfAgency:_Agency:_Address:_ZIPCode:Text, Nil })
   				Endif

				If Type("oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfAgency:_Agency:_Address:_POBox:Text") <> "U"
  					Aadd( aCab, { "A6_CXPOSTA", oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfAgency:_Agency:_Address:_POBox:Text, Nil })
   				Endif

				//ContactInformation				   	                                                                                         
				If Type("oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfAgency:_Agency:_ContactInformation:_Name:Text") <> "U"
  					Aadd( aCab, { "A6_CONTATO", oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfAgency:_Agency:_ContactInformation:_Name:Text, Nil })
   				Endif  
   				
   				//CommunicationInformation
				If Type("oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfAgency:_Agency:_ContactInformation:_CommunicationInformation:_PhoneNumber:Text") <> "U"
					Aadd( aCab, { "A6_TEL", oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfAgency:_Agency:_ContactInformation:_CommunicationInformation:_PhoneNumber:Text, Nil })
   				Endif 					   	

				If Type("oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfAgency:_Agency:_ContactInformation:_CommunicationInformation:_FaxNumber:Text") <> "U"
  					Aadd( aCab, { "A6_FAX", oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfAgency:_Agency:_ContactInformation:_CommunicationInformation:_FaxNumber:Text, Nil })
   				Endif 
   	
   				//ListOfAccount:_Account
				If Type("oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent::_ListOfAgency:_Agency:_ListOfAccount:_Account:_CompanyId:Text") <> "U"
					Aadd( aCab, { "cEmpAnt",oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfAgency:_Agency:_ListOfAccount:_Account:_CompanyId:Text, Nil })
				EndIf	  

				If Type("oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfAgency:_Agency:_ListOfAccount:_Account:_AccountantAccountCode:Text") <> "U"
					Aadd( aCab, { "A6_CONTA",oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfAgency:_Agency:_ListOfAccount:_Account:_AccountantAccountCode:Text, Nil })
				EndIf						
               
				                                  
				MSExecAuto({|x,y| MATA070(x,y)},aCab,nOpcExec)
                
				If lMsErroAuto
					cLogErro:=""
					aErroAuto := GetAutoGRLog()
					For nCount := 1 To Len(aErroAuto)		
						cLogErro += '<Message type="ERROR" code="c2">'+StrTran(StrTran(StrTran(aErroAuto[nCount],"<"," "),"-"," "),"/"," ")+" "+'</Message>'
					Next nCount
					//Monta XML de Erro de execução da rotina automatica.
 					lRet:=.F.                          
					cXmlRet:=cLogErro
				Else
					If nOpcExec # 5
						If FindFunction('CFGA070Mnt') 
							cValInt:=M70MontInt(,cCod,cAgencia,cConta)//+ SA6->A6_COD + SA6->A6_AGENCIA + SA6->A6_NUMCON
	    					//Inclui ou Altera quando vem de Outro ERP e devolve para o ERP
							CFGA070Mnt( cMarca, cAlias, cField, cValExt, cValInt ) //Grava na Tabela XXF
							lRet:= .T.
							cXMLRet := "<DestinationInternalID>"+ cValInt +"</DestinationInternalID>"  
							cXMLRet += "<OriginInternalID>"     + cValExt +"</OriginInternalID>"       
						Endif
					ElseIf nOpcExec == 5
						If !Empty( cValInt )             
	  		    			If FindFunction('CFGA070Mnt')  
	    						//Exclui quando vem de outro ERP
	   							CFGA070Mnt(, cAlias, cField,, cValInt, .T. )  // Deleta o XXF
							Endif
	    				Endif
					EndIf
				EndIf
			EndIf
		Else
			lRet := .F.
		EndIf
	End Case	
End Case

return {lRet,cXMLRet}


static function v2000( cXml, nType, cTypeMsg , oXml)
Local lRet				:= .T.
Local cXmlRet			:= ''
Local cEvent			:= 'upsert'
Local cErroXml			:= ""
Local cWarnXml			:= ""
Local lTagEvent			:= .F.
Local lVarMem			:= .F.
Local lRequest			:= .F.
Local aSA6proc			:= {}
Local aSave				:= GetArea()
Local aSaveSA6			:= {} 
local cError			:= ""
Local aErrorlog			:= {}  
Local cCod				:= ''
Local cAgencia			:= ''
Local cConta			:= '' 
Local aValInt			:= {} 
Local cLogErro			:= ""    
Local nCount			:= 0 
Local aCab				:= {}
Local nOpcExec			:= 3
Local cMarca			:= ''
Local cAlias			:= 'SA6'
Local cField			:= 'A6_COD'
Local cValInt			:= ''
Local cValExt			:= ''
Local cWarning			:= ''
Local oModel			:= FwModelActive()
Local cBookType			:= ''
Local cBookCode			:= ''
Local cChargeType		:= ''
Local cContractNumber	:= ''
Local cTransName		:= ''
Local cTransCode		:= ''
Local lBankParam		:= IsInCallStack("FINA130")
Local lUpsert			:= .F.

//Se a Inclusão/Alteração estiver partindo do FINA130, passo os dados adicionais já gravados na tabela SEE
If lBankParam
	cContractNumber	:= AllTrim(SEE->EE_NUMCTR)
	cBookType		:= AllTrim(SEE->EE_TIPCART)
	cBookCode		:= AllTrim(SEE->EE_CODCART)
	cChargeType		:= AllTrim(SEE->EE_TPCOBRA)
EndIf

//Posiciono o SM0 (SIGAMAT) para obter o nome do cedente
SM0->(DbSetOrder(1))
SM0->(DbSeek(cEmpAnt+cFilAnt))

Do Case 
// verificação do tipo de transação recebimento ou envio
// trata o envio
Case ( nType == TRANS_SEND )
	//	Tratar o envio inserindo as informações
	
	If (Type("INCLUI")<>"U" .and. TYPE("ALTERA")<>"U" .and. ( !INCLUI .AND. !ALTERA )) .or. Valtype(oModel)=="O" .and. AllTrim(oModel:GetId())=="MATA070" .and. oModel:GetOperation()==MODEL_OPERATION_DELETE 
		cEvent := 'delete' 
		cValInt :=M70MontInt(,SA6->A6_COD,SA6->A6_AGENCIA,SA6->A6_NUMCON)// xFilial('SA6') + SA6->A6_COD + SA6->A6_AGENCIA + SA6->A6_NUMCON
		If FindFunction('CFGA070Mnt')
			If !Empty(cValInt) 
				//Exclui quando vem de outro ERP
				CFGA070Mnt(, cAlias, cField,, cValInt, .T. )  // Deleta o XXF
			Endif			  	
		Endif			
	EndIf   
	
	If lBankParam .And. (Inclui .Or. Altera .Or. Exclui) 	//Mesmo na exclusão do registro na tabela SEE, posiciono a SA6 para ser feito o UPSERT
		DbSelectArea("SA6")									//desta forma, a mensagem será enviada de forma completa, atualizando apenas os dados
		DbSetOrder(1)										//referentes aos parâmetros de banco
		DbSeek(xFilial("SA6")+SEE->(EE_CODIGO+EE_AGENCIA+EE_CONTA))
		RegToMemory("SA6",.F.)
	EndIf
	
	M->A6_COD 		:= SA6->A6_COD
	M->A6_NUMBCO	:= SA6->A6_NUMBCO
	M->A6_NOME 		:= SA6->A6_NOME
	M->A6_NREDUZ	:= SA6->A6_NREDUZ
	M->A6_AGENCIA	:= SA6->A6_AGENCIA
	M->A6_NOMEAGE	:= SA6->A6_NOMEAGE
	M->A6_END		:= SA6->A6_END
	M->A6_MUN 		:= SA6->A6_MUN
	M->A6_BAIRRO	:= SA6->A6_BAIRRO
	M->A6_EST		:= SA6->A6_EST
	M->A6_PAISBCO	:= SA6->A6_PAISBCO
	M->A6_CEP		:= SA6->A6_CEP
	M->A6_CXPOSTA	:= SA6->A6_CXPOSTA
	M->A6_CONTATO	:= SA6->A6_CONTATO
	M->A6_TEL		:= SA6->A6_TEL
	M->A6_FAX       := SA6->A6_FAX
	M->A6_NUMCON	:= SA6->A6_NUMCON
	M->A6_CONTA		:= SA6->A6_CONTA
	M->A6_CODCED	:= SA6->A6_CODCED
	M->A6_DVCTA		:= SA6->A6_DVCTA
	
	If lBankParam
		cTransName	:= SubStr(SM0->M0_NOMECOM,1,40)
		cTransCode	:= M->A6_CODCED	  
	EndIf
		
	cXMLRet := '<BusinessEvent>'
	cXMLRet +=     '<Entity>BANK</Entity>'
	cXMLRet +=     '<Event>' + cEvent + '</Event>'	//variável upsert para atualização ou 
	cXMLRet +=		'<Identification>'
	cXMLRet +=         '<key name="InternalId">' +M70MontInt(, M->A6_COD,M->A6_AGENCIA,M->A6_NUMCON)/* xFilial('SA6') + M->A6_COD + M->A6_AGENCIA + M->A6_NUMCON*/ +'</key>'
	cXMLRet +=     '</Identification>'			
	cXMLRet += '</BusinessEvent>'    
	cXMLRet += '<BusinessContent>'
	cXMLRet += 	'<CompanyId>'+cEmpAnt+ '</CompanyId>'
	cXMLRet += 	'<BranchId>' +cFilAnt+ '</BranchId>'
	cXMLRet += 	'<CompanyinternalId>' + cEmpAnt + '|' + cFilAnt+'</CompanyinternalId>'
	cXMLRet +=		'<Code>'  					+ M->A6_COD + '</Code>'
	cXMLRet += 	'<InternalId>'+ M70MontInt(, M->A6_COD,M->A6_AGENCIA,M->A6_NUMCON)/* xFilial('SA6') + M->A6_COD + M->A6_AGENCIA + M->A6_NUMCON*/+'</InternalId>'
	cXMLRet +=	 	'<Febraban>'  				+ M->A6_NUMBCO + '</Febraban>'
	cXMLRet +=		'<Name>' 						+ M->A6_NOME + '</Name>'
	cXMLRet +=		'<ShortName>'  				+ M->A6_NREDUZ + '</ShortName>'
	cXMLRet +=    '<ListOfAgency>'
	cXMLRet += 		 '<Agency>'    
	cXMLRet +=    		'<Number>' 	  			+ M->A6_AGENCIA + '</Number>'  	//Número da Agência
	cXMLRet +=    		'<Name>' 				+ M->A6_NOMEAGE + '</Name>'		//Nome da Agência  
	cXMLRet +=   		'<Address>'		 
	cXMLRet +=    			'<Address>'  		+ M->A6_END + '</Address>'  //Rua/AV.
	cXMLRet +=    			'<Number>' 	 		+ '</Number>'   			//Numero Endereço // Não tem no Protheus
	cXMLRet +=    			'<Complement>' 		+ '</Complement>'  			//complemento Endereço // Não tem no Protheus
	cXMLRet +=   			'<City>'  
	cXMLRet +=    				'<Code>'   		+ '</Code>'   					//Código da Cidade
	cXMLRet +=    				'<Description>' + M->A6_MUN + '</Description>'  //Cidade Endereço
	cXMLRet +=   			'</City>'
	cXMLRet +=    			'<District>' 		+ M->A6_BAIRRO + '</District>'	//Distrito 				 
	cXMLRet +=   			'<State>'  
	cXMLRet +=    				'<Code>'   		+ M->A6_EST + '</Code>'			//Sigla Estado Endereço
	cXMLRet +=    				'<Description>' + Posicione("SX5",1,xFilial("SX5")+ "12" + Alltrim(SA6->A6_EST),"X5DESCRI()","") + '</Description>'  	//Nome  Estado //SX5
	cXMLRet +=   			'</State>'
	cXMLRet +=   			'<Country>'  
	cXMLRet +=    				'<Code>'   		+ '</Code>'   					  //Codigo Pais 
	cXMLRet +=    				'<Description>' + M->A6_PAISBCO + '</Description>'  //Nome do Pais 
	cXMLRet +=   			'</Country>'
	cXMLRet +=    			'<ZIPCode>' 		+ M->A6_CEP + '</ZIPCode>'		  //CEP
	cXMLRet +=    			'<Region>' 			+  '</Region>'					  //Região 				 
	cXMLRet +=    			'<POBox>' 			+ M->A6_CXPOSTA + '</POBox>'		  //Caixa Postal
	cXMLRet +=   		'</Address>'								
	cXMLRet +=   		'<ContactInformation>'   
	cXMLRet +=    			'<Code>' 			+  '</Code>'					  //Codigo do Contato
	cXMLRet +=    			'<Title>' 			+  '</Title>'					  //Titulo
	cXMLRet +=    			'<Name>' 			+ M->A6_CONTATO + '</Name>'		  //Nome do Contato				
	cXMLRet +=    			'<Department>' 		+  '</Department>'				  //Depto. do Contato
	cXMLRet +=   			'<CommunicationInformation>'
	cXMLRet +=    				'<PhoneNumber>' 		+ M->A6_TEL + '</PhoneNumber>'	// Numero Telefone
	cXMLRet +=    				'<PhoneExtension>' 		+  '</PhoneExtension>'			// Numero DDD
	cXMLRet +=    				'<FaxNumber>' 	   		+ M->A6_FAX + '</FaxNumber>'  	// Numero fax
	cXMLRet +=    				'<FaxNumberExtension>' 	+  '</FaxNumberExtension>'		// Numero DDD fax
	cXMLRet +=    				'<HomePage>' 			+  '</HomePage>'				// Numero HomePage
	cXMLRet +=    				'<Email>' 				+  '</Email>' 					// Numero Email																				
	cXMLRet +=   			'</CommunicationInformation>'
	cXMLRet +=   			'<Address>'		 
	cXMLRet +=    				'<Address>'  		+ '</Address>'  	//Rua/AV.
	cXMLRet +=    				'<Number>' 	 		+ '</Number>'   	//Numero Endereço // Não tem no Protheus
	cXMLRet +=    				'<Complement>' 		+ '</Complement>'  	//complemento Endereço // Não tem no Protheus
	cXMLRet +=   				'<City>'  
	cXMLRet +=    					'<Code>'   		+ '</Code>'   		//Codigo da Cidade
	cXMLRet +=    					'<Description>' + '</Description>'  //Nome da Cidade 
	cXMLRet +=   				'</City>'
	cXMLRet +=    				'<District>' 		+ '</District>'		//Distrito 				 
	cXMLRet +=   				'<State>'  
	cXMLRet +=    					'<Code>'   		+ '</Code>'			//Sigla Estado Endereço
	cXMLRet +=    					'<Description>' + '</Description>'  //Nome  Estado //SX5
	cXMLRet +=   				'</State>'
	cXMLRet +=   				'<Country>'  
	cXMLRet +=    					'<Code>'   		+ '</Code>'   		//Codigo Pais 
	cXMLRet +=    					'<Description>' + '</Description>'  //Nome do Pais 
	cXMLRet +=   				'</Country>'
	cXMLRet +=    				'<ZIPCode>' 		+ '</ZIPCode>'		//CEP
	cXMLRet +=    				'<Region>' 			+ '</Region>'					//Região 				 
	cXMLRet +=    				'<POBox>' 			+ '</POBox>'		//Caixa Postal
	cXMLRet +=   			'</Address>'								
	cXMLRet +=   		'</ContactInformation>'
	cXMLRet +=    		'<ListOfAccount>'
	cXMLRet += 		 		'<Account>' 
	cXMLRet +=					'<CompanyId>'  	   		 + cEmpAnt + '</CompanyId>'
	cXMLRet +=    				'<Number>' 	  			 + M->A6_NUMCON + '</Number>'  	//Número da conta
	cXMLRet +=    				'<Name>' 	  			 + '</Name>'   			    	//Nome da Conta
	cXMLRet +=    				'<AccountantAccountCode>'+ M->A6_CONTA + '</AccountantAccountCode>'  	//Codigo da Conta Contabil
	cXMLRet +=					'<DigitAccount>' + M->A6_DVCTA + '</DigitAccount>'
	cXMLRet +=   	 		'</Account>'
	cXMLRet +=				'<Contract>'
	cXMLRet +=					'<ContractNumber>' + cContractNumber + '</ContractNumber>'
	cXMLRet +=					'<TransferorName>' + cTransName + '</TransferorName>'
	cXMLRet +=					'<TransferorCode>' + cTransCode + '</TransferorCode>'
	cXMLRet +=					'<BookType>' + cBooktype + '</BookType>'
	cXMLRet +=					'<BookCode>' + cBookCode + '</BookCode>'
	cXMLRet +=					'<ChargeType>' + cChargeType + '</ChargeType>' 		
	cXMLRet +=				'</Contract>'						
	cXMLRet +=    		'</ListOfAccount>' 												
	cXMLRet +=   	 '</Agency>'								
	cXMLRet +=    '</ListOfAgency>'											
	cXMLRet += '</BusinessContent>'		

// verificação do tipo de transação recebimento ou envio		
// trata o recebimento
Case ( nType == TRANS_RECEIVE )
	Do Case 
	//EAI_MESSAGE_WHOIS == retorno da versão do XML para o solicitante
	//condição tratada pelo FrameWork
		
		
	//-- Quando Recebemos de Fora então fazemos a Gravacao do De/Para Codigo Interno X Codigo Externo	
	Case ( cTypeMsg == EAI_MESSAGE_RESPONSE )
		If FindFunction("CFGA070Mnt")
			oXmlA070 := XmlParser(cXml, "_", @cError, @cWarning) 

			If oXmlA070 <> Nil .And. Empty(cError) .And. Empty(cWarning)
				If Type("oXmlA070:_TotvsMessage:_MessageInformation:_Product:_Name:Text") <> "U" 					
					cMarca :=  oXmlA070:_TotvsMessage:_MessageInformation:_Product:_Name:Text
				EndIf

				cEvent := Type("oXmlA070:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId")
				If cEvent <> "U" .And. cEvent <> "A"				
					// Transforma em array
					XmlNode2Arr(oXmlA070:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId, "_InternalId")
            			// Verifica se o código interno foi informado
            			If Type("oXmlA070:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId[1]:_Origin:Text") != "U" .And. ;
            	 			!Empty(oXmlA070:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId[1]:_Origin:Text)
						cValInt := oXmlA070:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId[1]:_Origin:Text
					Else
						lRet    := .F.
						cXmlRet := /*STR0015*/ "Erro no retorno. O OriginalInternalId é obrigatório!"
						//Return {lRet, cXmlRet}
					EndIf

					// Verifica se o código externo foi informado
					If Type("oXmlA070:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId[1]:_Destination:Text") != "U" .And. ;
						!Empty(oXmlA070:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId[1]:_Destination:Text) .and. lRet
						cValExt := oXmlA070:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_InternalId[1]:_Destination:Text
					Else
						lRet    := .F.
						cXmlRet := /*STR0016*/ "Erro no retorno. O DestinationInternalId é obrigatório"
						//Return {lRet, cXmlRet}
					EndIf

					If Type("INCLUI") <> "U" .And. INCLUI   	  					
						lUpsert := .T.
					ElseIf TYPE("ALTERA") <> "U" .And. ALTERA
						lUpsert := .T.
					EndIf
					
					If Valtype(oModel) == "O" .And. AllTrim(oModel:GetId()) == "MATA070" .And. oModel:GetOperation() != MODEL_OPERATION_DELETE
						lUpsert := .T.
					EndIf
					
					If Type("oXmlA070:_TOTVSMessage:_MessageInformation:_DeliveryType:Text") != "U" .And. !Empty(oXmlA070:_TOTVSMessage:_MessageInformation:_DeliveryType:Text)
						If Upper(AllTrim(oXmlA070:_TOTVSMessage:_MessageInformation:_DeliveryType:Text)) == "ASYNC"
							lUpsert := .T.
						EndIf
					EndIf
										
					If lUpsert
						If !Empty(cValExt) .And. !Empty(cValInt) .And. lRet
							//Inclui ou Altera a Devolução do Envio para Outro ERP
							If !CFGA070Mnt( cMarca, cAlias, cField, cValExt, cValInt )
								lRet    := .F. 
							Else
								lRet    := .T. 
							Endif
						Else
							lRet    := .F. 
						Endif
					Endif			   	
   				EndIf
   			EndIf
    	EndIf
    	
    //EAI_MESSAGE_BUSINESS == necessário tratar o xml
	//e realizar a operação
    Case ( cTypeMsg == EAI_MESSAGE_BUSINESS )
		oXmlA070 := XmlParser(cXml, "_", @cErroXml, @cWarnXml)

		// testando a existência de BusinessEvent
		If oXmlA070 <> Nil .And. Empty(cErroXml) .And. Empty(cWarnXml)
			// atalho para acesso aos dados
			If ( XmlChildEx( oXmlA070:_TOTVSMessage, '_BUSINESSMESSAGE' ) <> nil )
				oXmlBusMsg := oXmlA070:_TOTVSMessage:_BusinessMessage
 					
 					// Recebe Nome do Produto (ex: RM ou PROTHEUS) e guarda na variavel cMarca
				If Type("oXmlA070:_TotvsMessage:_MessageInformation:_Product:_Name:Text") <> "U" 					
					cMarca :=  oXmlA070:_TOTVSMessage:_MessageInformation:_Product:_Name:Text
				EndIf
				
				// Recebe o codigo da Conta no Cadastro externo e guarda na variavel cValExt
   					If Type("oXmla070:_TOTVSMessage:_BusinessMessage:_BusinessEvent:_Identification:_key:Text") <> "U"	
   	    				cValExt := oXmla070:_TOTVSMessage:_BusinessMessage:_BusinessEvent:_Identification:_key:Text
   					EndIf
                  
				//----------------------------------------------------------------------------------------
				//-- procura a Marca,Alias,Codigo na Tabela XXF de De/Para para ver se Existe o Código
				//----------------------------------------------------------------------------------------
   				If FindFunction("CFGA070INT")
					//Apens verifica se existe o Registro no XXF para saber se é Inclusão, Alteração ou Exclusão	
   					aValInt := M70GetInt(cValExt, cMarca)//CFGA070INT( cMarca,  cAlias , cField, cValExt )  
   					If aValInt[1]
   						cValInt:=aValInt[3]
   					Endif
				Endif 
				
				SA6->( dbSetOrder(1))         
   				If Upper(oXmla070:_TOTVSMessage:_BusinessMessage:_BusinessEvent:_Event:Text) == "UPSERT"                                                             
					If !Empty( cValInt )
						SA6->(dbSeek(aValint[2][2]+aValint[2][3]+aValint[2][4]+aValint[2][5]))
						nOpcExec:= 4
 	   				Else
   						nOpcExec:= 3			   			   
					Endif
  				Else
  					nOpcExec:= 5  
   				Endif  

				If nOpcExec==3
					
					If Type("oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Code:Text") <> "U"
						cCod:=Padr(oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Code:Text,TamSX3("A6_COD")[1])
					Endif
					
					If Type("oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfAgency:_Agency:_Number:Text") <> "U"
  						cAgencia:=Padr(oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfAgency:_Agency:_Number:Text,TamSX3("A6_AGENCIA")[1])
   					Endif               

					If Type("oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfAgency:_Agency:_ListOfAccount:_Account:_Number:Text") <> "U"
						cConta:=Padr(oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfAgency:_Agency:_ListOfAccount:_Account:_Number:Text,TamSX3("A6_NUMCON")[1])
					EndIf
					
					If SA6->(DbSeek(xFilial('SA6')+cCod+cAgencia+cConta))
						While .T.
							cCod:=GetSXENum('SA6','A6_COD')
							If !SA6->(DbSeek(xFilial('SA6')+cCod+cAgencia+cConta))
								Exit
							Else
								ConfirmSx8()
							Endif
						EndDo
					Endif

				ElseIf !Empty(cValInt)
					cCod:=aValint[2][3]
					cAgencia:=aValint[2][4]
					cConta:=aValint[2][5]
				Endif

				Aadd( aCab, { "A6_COD", cCod, Nil })
				Aadd( aCab, { "A6_AGENCIA", cAgencia, Nil })
				Aadd( aCab, { "A6_NUMCON",cConta, Nil })
				
				If Type("oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Name:Text") <> "U"
					Aadd( aCab, { "A6_NOME", oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Name:Text, Nil })
   				Endif                                                                                           
				
				If Type("oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Febraban:Text") <> "U"
					Aadd( aCab, { "A6_NUMBCO", oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Febraban:Text, Nil })
   	 			Endif					    
				
				If Type("oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ShortName:Text") <> "U"
					Aadd( aCab, { "A6_NREDUZ", oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ShortName:Text, Nil })
   				Endif                                
   	
   				//ListOfAgency:_Agency                                                           
				If Type("oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfAgency:_Agency:_Name:Text") <> "U"
  					Aadd( aCab, { "A6_NOMEAGE", oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfAgency:_Agency:_Name:Text, Nil })
   				Endif
   				
   				//Address					   	
				If Type("oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfAgency:_Agency:_Address:_Address:Text") <> "U"
  					Aadd( aCab, { "A6_END", oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfAgency:_Agency:_Address:_Address:Text, Nil })
   				Endif    
   				
   				//City              
				If Type("oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfAgency:_Agency:_Address:_City:_Description:Text") <> "U"
  					Aadd( aCab, { "A6_MUN", oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfAgency:_Agency:_Address:_City:_Description:Text, Nil })
   				Endif                  

				If Type("oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfAgency:_Agency:_Address:_District:Text") <> "U"
  					Aadd( aCab, { "A6_BAIRRO", oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfAgency:_Agency:_Address:_District:Text, Nil })
   				Endif
				
				//State
				If Type("oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfAgency:_Agency:_Address:_State:_Code:Text") <> "U"
  					Aadd( aCab, { "A6_EST", oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfAgency:_Agency:_Address:_State:_Code:Text, Nil })
   				Endif   	
   				
   				//Country
				If Type("oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfAgency:_Agency:_Address:_Country:_Description:Text") <> "U"
  					Aadd( aCab, { "A6_PAISBCO", oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfAgency:_Agency:_Address:_Country:_Description:Text, Nil })
   				Endif


				If Type("oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfAgency:_Agency:_Address:_ZIPCode:Text") <> "U"
  					Aadd( aCab, { "A6_CEP", oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfAgency:_Agency:_Address:_ZIPCode:Text, Nil })
   				Endif

				If Type("oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfAgency:_Agency:_Address:_POBox:Text") <> "U"
  					Aadd( aCab, { "A6_CXPOSTA", oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfAgency:_Agency:_Address:_POBox:Text, Nil })
   				Endif

				//ContactInformation				   	                                                                                         
				If Type("oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfAgency:_Agency:_ContactInformation:_Name:Text") <> "U"
  					Aadd( aCab, { "A6_CONTATO", oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfAgency:_Agency:_ContactInformation:_Name:Text, Nil })
   				Endif  
   				
   				//CommunicationInformation
				If Type("oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfAgency:_Agency:_ContactInformation:_CommunicationInformation:_PhoneNumber:Text") <> "U"
					Aadd( aCab, { "A6_TEL", oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfAgency:_Agency:_ContactInformation:_CommunicationInformation:_PhoneNumber:Text, Nil })
   				Endif 					   	

				If Type("oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfAgency:_Agency:_ContactInformation:_CommunicationInformation:_FaxNumber:Text") <> "U"
  					Aadd( aCab, { "A6_FAX", oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfAgency:_Agency:_ContactInformation:_CommunicationInformation:_FaxNumber:Text, Nil })
   				Endif 
   	
   				//ListOfAccount:_Account
				If Type("oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent::_ListOfAgency:_Agency:_ListOfAccount:_Account:_CompanyId:Text") <> "U"
					Aadd( aCab, { "cEmpAnt",oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfAgency:_Agency:_ListOfAccount:_Account:_CompanyId:Text, Nil })
				EndIf	  

				If Type("oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfAgency:_Agency:_ListOfAccount:_Account:_AccountantAccountCode:Text") <> "U"
					Aadd( aCab, { "A6_CONTA",oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfAgency:_Agency:_ListOfAccount:_Account:_AccountantAccountCode:Text, Nil })
				EndIf						
	               
				//Digito da Conta				
				If Type("oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfAgency:_Agency:_ListOfAccount:_Account:_DigitAccount:Text") <> "U"
					Aadd( aCab, { "A6_DVCTA",oXmlA070:_TOTVSMessage:_BusinessMessage:_AccountType:_DigitAccount:Text, Nil })
				EndIf
								
   				//Número do Contrato
				If Type("oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfAgency:_Agency:_ListOfAccount:_Contract:_ContractNumber:Text") <> "U"
					cContractNumber := oXmlA070:_TOTVSMessage:_BusinessMessage:_ContractType:_ContractNumber:Text
				EndIf				

				//Nome do Cedente					
				If Type("oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfAgency:_Agency:_ListOfAccount:_Contract:_TransferorName:Text") <> "U"
					cTransferorName := oXmlA070:_TOTVSMessage:_BusinessMessage:_ContractType:_TransferorName:Text
				EndIf

				//Código do Cedente				
				If Type("oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfAgency:_Agency:_ListOfAccount:_Contract:_TransferorCode:Text") <> "U"
					Aadd( aCab, { "A6_CODCED",oXmlA070:_TOTVSMessage:_BusinessMessage:_ContractType:_TransferorCode:Text, Nil })
				EndIf				

				//Tipo da Carteira Bancária				
				If Type("oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfAgency:_Agency:_ListOfAccount:_Contract:_BookType:Text") <> "U"
					cBookType := oXmlA070:_TOTVSMessage:_BusinessMessage:_ContractType:_BookType:Text
				EndIf			
				
				//Carteira Bancária				
				If Type("oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfAgency:_Agency:_ListOfAccount:_Contract:_BookCode:Text") <> "U"
					cBookCode := oXmlA070:_TOTVSMessage:_BusinessMessage:_ContractType:_BookCode:Text
				EndIf					
				
				//Tipo de Cobrança				
				If Type("oXmlA070:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ListOfAgency:_Agency:_ListOfAccount:_Contract:_ChargeType:Text") <> "U"
					cChargeType := oXmlA070:_TOTVSMessage:_BusinessMessage:_ContractType:_ChargeType:Text
				EndIf								
				
				//Função para manutenção do cadastro de parâmetros de bancos
				//Caso o registro na SEE não exista, o mesmo será criado
				FA130Receive(IIf(nOpcExec <> 5,'upsert','delete'),cCod,cAgencia,cConta,cContractNumber,;
							{cContractNumber,cBooktype,cBookCode,cChargeType})	               
	                    
				MSExecAuto({|x,y| MATA070(x,y)},aCab,nOpcExec)
                
				If lMsErroAuto
					cLogErro:=""
					aErroAuto := GetAutoGRLog()
					For nCount := 1 To Len(aErroAuto)		
						cLogErro += '<Message type="ERROR" code="c2">'+StrTran(StrTran(StrTran(aErroAuto[nCount],"<"," "),"-"," "),"/"," ")+" "+'</Message>'
					Next nCount
					//Monta XML de Erro de execução da rotina automatica.
 					lRet:=.F.                          
					cXmlRet:=cLogErro
				Else
					If nOpcExec # 5
						If FindFunction('CFGA070Mnt') 
							cValInt:=M70MontInt(,cCod,cAgencia,cConta)//+ SA6->A6_COD + SA6->A6_AGENCIA + SA6->A6_NUMCON
	    					//Inclui ou Altera quando vem de Outro ERP e devolve para o ERP
							CFGA070Mnt( cMarca, cAlias, cField, cValExt, cValInt ) //Grava na Tabela XXF
							lRet:= .T.

				            // Monta o XML de retorno
				            cXMLRet := "<ListOfInternalId>"
				            cXMLRet +=     "<InternalId>"
				            cXMLRet +=         "<Name>Bank</Name>"
				            cXMLRet +=         "<Origin>" + cValExt + "</Origin>" // Valor recebido na tag
				            cXMLRet +=         "<Destination>" + cValInt + "</Destination>" // Valor XXF gerado
				            cXMLRet +=     "</InternalId>"
				            cXMLRet += "</ListOfInternalId>"

						Endif
					ElseIf nOpcExec == 5
						If !Empty( cValInt )             
	  		    			If FindFunction('CFGA070Mnt')  
	    						//Exclui quando vem de outro ERP
	   							CFGA070Mnt(, cAlias, cField,, cValInt, .T. )  // Deleta o XXF
							Endif
	    				Endif
					EndIf
				EndIf
			EndIf
		Else
			lRet := .F.
		EndIf
	End Case	
End Case

Return {lRet,cXMLRet}
