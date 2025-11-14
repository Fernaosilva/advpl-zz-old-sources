#include "PROTHEUS.CH"                            
#INCLUDE "FWADAPTEREAI.CH" 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออัออออออออออหอออออออัออออออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Funcao ณ IntegDef บ Autor ณ 					   บ Data ณ 25/03/2012บฑฑ
ฑฑฬออออออออออุอออออออออออออสอออออออฯอออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Desc.    ณ Funcao de integracao com o adapter EAI para recebimento e    บฑฑ
ฑฑบ          ณ envio de informa็๕es do cadastro de Verbas (SRV)			บฑฑ
ฑฑบ          ณ utilizando o conceito de mensagem unica.                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ Param.   ณ cXML - Variavel com conteudo xml para envio/recebimento.     บฑฑ
ฑฑบ          ณ nTypeTrans - Tipo de transacao. (Envio/Recebimento)          บฑฑ
ฑฑบ          ณ cTypeMessage - Tipo de mensagem. (Business Type, WhoIs, etc) บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ Retorno  ณ aRet - Array contendo o resultado da execucao e a mensagem   บฑฑ
ฑฑบ          ณ        Xml de retorno.                                       บฑฑ
ฑฑบ          ณ aRet[1] - (boolean) Indica o resultado da execu็ใo da fun็ใo บฑฑ
ฑฑบ          ณ aRet[2] - (caracter) Mensagem Xml para envio                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ Uso      ณ GPEA040                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/ 
Function GPEI040( cXML, nTypeTrans, cTypeMessage )

Local lRet     		:= .T.			//Status de retorno da IntegDef()
Local lExecAuto		:= .T.
Local cXMLRet  		:= ""			//Xml de retorno da IntegDef()
Local cError			:= ""			//Mensagem de Erro no Parse do Xml recebido
Local cWarning	 	:= ""			//Mensagem de Warning no Parse do Xml recebido
Local cLogErro 		:= ""			//Descricao do erro na MsExecAuto
Local cLogErro 		:= ""			//Descricao do erro na MsExecAuto
Local cEvent      	:= "upsert"		//Evento da mensagem (upsert ou delete)
Local cTipo			:= ""
Local aCab			:= {}			//Array com os campos e os dados que serใo gravados na MsExecAuto
Local aErroAuto		:= {}			//Array com erro da MsExecAuto
Local nCount        	:= 0				//Variavel numerica para uso em contadores
Local nOpcx	 		:= 0				//Operacao realizado pelo usuario ( 3-Inclusao | 4-Alteracao | 5-Exclusao )
Local oXmlBusMsg				   		//Objeto com o conteudo apenas da BusinessMessage do Xml recebido

//-- Variaveis utilizadas no De/Para de c๓digos

Local cValInt			:= "" 	   		//-- Codigo interno utilizado no De/Para de codigos - Tabela XXF
Local cValExt			:= ""       		//-- Codigo externo utilizada no De/Para de codigos - Tabela XXF
Local cMarca			:= "" 	  		//-- Armazena a Marca (LOGIX,PROTHEUS,RM...) que enviou o XML
Local cAlias			:= "SRV"   	 	//-- Alias usado como refer๊ncia no De/Para
Local cCampo			:= "RV_COD" 		//-- Campo usado como refer๊ncia no De/Para

Private oXmlG040  	:= Nil 			//Objeto que recebe o parse do Xml recebido
Private nCountG040	:= 0
Private lMsErroAuto	:= .F.			//Armazena o status da execucao da MsExecAuto
Private lAutoErrNoFile	:= .T.	

//Tratamento do recebimento de mensagens
If ( nTypeTrans == TRANS_RECEIVE )
	
	//Recebimento da mensagem de negocios
	If ( cTypeMessage == EAI_MESSAGE_BUSINESS )
		
		//Cria objeto com os dados do Xml
		oXmlG040 := XmlParser( cXml, "_", @cError, @cWarning )
		
		If ( oXmlG040 <> Nil ) .And. ( Empty(cError) ) .And. ( Empty(cWarning) )
			
			oXmlBusMsg := oXmlG040:_TOTVSMessage:_BusinessMessage
			
			If ( XmlChildEx ( oXmlG040:_TOTVSMessage:_MessageInformation:_Product,"_NAME") <> Nil )
				cMarca := oXmlG040:_TotvsMessage:_MessageInformation:_Product:_Name:Text
			EndIf
		
			//Codigo da transportadora
			If ( XmlChildEx( oXmlBusMsg:_BusinessContent, "_CODE" ) <> Nil )
				
				cValExt := oXmlG040:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Code:Text
				//--------------------------------------------------------------------------------------
				//-- Tratamento utilizando a tabela XXF com um De/Para de codigos   
				//--------------------------------------------------------------------------------------
				
				If ( FindFunction("CFGA070INT") )	
				   
					cValInt := AllTrim( CFGA070INT( cMarca , cAlias , cCampo, cValExt ) )
					
					If Empty(cValInt)
						
						If Empty(Posicione("SX3",2,Padr("RV_COD" ,10),"X3_RELACAO"))
							cValInt := Substr( cValExt, 1, TamSX3("RV_COD")[1] ) 
							aAdd( aCab, { "RV_COD" , cValInt , Nil } )
				 		EndIf
					
					EndIf
				   
		  			SRV->(DbSetOrder(1))	//RV_FILIAL + RV_COD
				   
  					//Verifica o tipo de transacao (Upsert/Delete)
					If ( Upper( oXmlBusMsg:_BusinessEvent:_Event:Text ) == "UPSERT" )
				
						If ( !Empty(cValInt) .And. SRV->( MsSeek( xFilial("SRV") + cValInt ) ) ) 
							aAdd( aCab, { "RV_COD", SRV->RV_COD, Nil } )
							nOpcx := 4
						Else			
							nOpcx := 3
						EndIf    
					Else
						nOpcx := 5
						If ( !Empty(cValInt) .And. SRV->(MsSeek( xFilial("SRV") + cValInt ) ) )
			  				aAdd( aCab, { "RV_COD", SRV->RV_COD, Nil } )						
						Else
							lExecAuto	:= .F.
						EndIf					
					EndIf
					
				EndIF
				
			EndIf			
					
			If ( XmlChildEx( oXmlBusMsg, "_BUSINESSCONTENT" ) <> Nil )
						
				//Descri็ใo
				If ( XmlChildEx( oXmlBusMsg:_BusinessContent, "_DESCRIPTION" ) <> Nil )		
					aAdd( aCab, { "RV_DESC", oXmlBusMsg:_BusinessContent:_Description:Text, Nil } )
				EndIf
				
				//Tipo
				If ( XmlChildEx( oXmlBusMsg:_BusinessContent, "_FUNDINGAMOUNTTYPE" ) <> Nil )
					aAdd( aCab, { "RV_TIPO", oXmlBusMsg:_BusinessContent:_FundingAmountType:Text, Nil } )
				EndIf
				
				//Tipo do codigo
				If ( XmlChildEx( oXmlBusMsg:_BusinessContent, "_CODETYPE" ) <> Nil )
					aAdd( aCab, { "RV_TIPOCOD",  oXmlBusMsg:_BusinessContent:_CodeType:Text, Nil } )
				EndIf 
				
			EndIf       	        	
			
				If lExecAuto 
				
					//-- Exclui o De/Para tabela XXF
					If nOpcx == 5
						cValInt := SRV->RV_COD
						CFGA070Mnt( , cAlias, cCampo, , cValInt, .T. )
					EndIf
		 			MSExecAuto({|x,y|GPEA040(x,y)},aCab,nOpcx) 
		 		Else
			 		MSExecAuto({|x,y|GPEA040(x,y)},aCab,nOpcx) 
				EndIf
			   
				If ( lMsErroAuto )
					aErroAuto := GetAutoGRLog()
					
					For nCount := 1 To Len(aErroAuto)
						cLogErro += StrTran( StrTran( aErroAuto[nCount], "<", "" ), "-", "" ) + (" ") 
					Next nCount
					
					//Monta XML de Erro de execu็ใo da rotina automatica.
					lRet := .F.
					cXMLRet := EncodeUTF8( cLogErro )
					
				Else
					
					cValInt := SRV->RV_COD	
								
					If ( nOpcx <> 5 ) .And. ( !Empty(cValExt) ) .And. ( !Empty(cValInt) )	
					
						If CFGA070Mnt( cMarca, cAlias, cCampo, cValExt, cValInt ) 				
							// Monta xml com status do processamento da rotina automatica OK.
							cXmlRet += "<ListOfInternalId>"
							cXmlRet += 	"<PayrollAmountInternalId>"
							cXMLRet += 		"<PayrollAmountCode>" 	+ cValExt + "</PayrollAmountCode>"  //Valor recebido na tag "BusinessMessage:BusinessContent:Code"
							cXMLRet += 		"<ExternalCode>" 		+ cValInt + "</ExternalCode>" 		//Valor gerado
							cXmlRet += 	"</PayrollAmountInternalId>"
							cXmlRet += "</ListOfInternalId>"   								
						EndIf 
					EndIf
									
				EndIf
							
		Else
			// "Falha ao gerar o objeto XML"
			lRet := .F.
			cXMLRet := "Falha ao manipular o XML"
		EndIf

	//Message Response
	ElseIf ( cTypeMessage == EAI_MESSAGE_RESPONSE )
			//Gravacao do De/Para Codigo Interno X Codigo Externo  
	  	If FindFunction("CFGA070Mnt")
			
			oXmlG040 := XmlParser(cXml, "_", @cError, @cWarning)
			
			If oXmlG040 <> Nil .And. Empty(cError) .And. Empty(cWarning)
				If Type("oXmlG040:_TotvsMessage:_MessageInformation:_Product:_Name:Text") <> "U" 					
					cMarca := oXmlG040:_TotvsMessage:_MessageInformation:_Product:_Name:Text
				EndIf
		   		If Type("oXmlG040:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_PayrollAmountInternalId:_PayrollAmountCode:Text") <> "U"	
		   			cValInt := 	oXmlG040:_TOTVSMessage:_ResponseMessage:_ReturnContent:_PayrollAmountInternalId:_ListOfInternalId:_PayrollAmountCode:Text
		   		EndIf
		   		If Type("oXmlG040:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_PayrollAmountInternalId:_ExternalCode:Text") <> "U"	
		   		  	cValExt := 	oXmlG040:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ListOfInternalId:_PayrollAmountInternalId:_ExternalCode:Text
		   		EndIf 
		   	  
				If  !Empty(cValExt) .And.!Empty(cValInt) 
					If CFGA070Mnt( cMarca, cAlias, cCampo, cValExt, cValInt )
				  		lRet    := .T.  
				 	EndIf
	         	Else
	         		lRet    := .F.
	         	EndIf	
	         		   	
		   	EndIf	
		EndIf
		
	//WhoIs
	ElseIf ( cTypeMessage == EAI_MESSAGE_WHOIS )
		cXMLRet := '1.000'		
	EndIf

//Tratamento do envio de mensagem	
ElseIf ( nTypeTrans == TRANS_SEND )
	
	//Verifica se ้ uma exclusใo
	If ( !Inclui ) .And. ( !Altera )
		cEvent := 'delete'
	EndIf
	
	//Todas as marcas utilizam como numerico e a totvs com caracter, sendo assim foi acordado que trataremos no envio
	If SRV->RV_TIPO == 'H'
		cTipo	:= "1" 
	ElseIf SRV->RV_TIPO == 'D'	
		cTipo	:= "2"  
	ElseIf SRV->RV_TIPO = 'V'		
		cTipo	:= "3" 
	EndIf
	     
	cXMLRet := '<BusinessEvent>'
	cXMLRet +=     '<Entity>PayrollAmount</Entity>'
	cXMLRet +=     '<Event>'				+ cEvent +					'</Event>'
	cXMLRet +=     '<Identification>'
	cXMLRet +=         '<key name="Code">' 	+ SRV->RV_COD + 				'</key>'
	cXMLRet +=     '</Identification>'
	cXMLRet += '</BusinessEvent>'

	cXMLRet +='<BusinessContent>'
	cXMLRet +=     '<CompanyId>'			+ cEmpAnt +					'</CompanyId>'
	cXMLRet +=     '<BranchId>'			+ SRV->RV_FILIAL + 			'</BranchId>'
	cXMLRet +=     '<Code>' 				+ SRV->RV_COD + 				'</Code>'
	cXMLRet +=     '<InternalId>' 			+ xFilial('SRV')+SRV->RV_COD + 	'</InternalId>'
	cXMLRet +=     '<Description>' 			+ SRV->RV_DESC + 				'</Description>'
	cXMLRet +=     '<FundingAmountType>' 	+ cTipo + 					'</FundingAmountType>'
	cXMLRet +=     '<CodeType>' 			+ SRV->RV_TIPOCOD + 			'</CodeType>'
	cXMLRet += '</BusinessContent>'	

EndIf

Return { lRet, cXMLRet }  