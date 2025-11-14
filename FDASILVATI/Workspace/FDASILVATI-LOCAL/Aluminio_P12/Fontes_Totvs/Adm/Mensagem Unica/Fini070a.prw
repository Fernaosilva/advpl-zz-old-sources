#Include 'Protheus.ch'
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "FWADAPTEREAI.CH"
#INCLUDE "FINI070a.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFini070A   บAutor  ณJandir Deodato      บ Data ณ 20/09/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑณDescrio ณ M.U Mensagem unica de atualiz็ใo de financiamento          ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ Fini070A(                     )                            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑบDesc.     ณFun็ใo para a intera็ใo com EAI                             บฑฑ
ฑฑบ          ณMensagem de atualiza็ใo de financiamento                    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Fini070A()
Local aIntegDef
Local lRet 		:= .T.
Local oFWEAI

Private cMsgVer	:= ""

If FindFunction( "GETROTINTEG" ) 
	aIntegDef := FWIntegDef( "FINI070A",,,, "FINI070A", .T. )
	
	oFWEAI:= FWEAI():New()
	oFWEAI:SetFuncCode( "UPDATECONTRACTPARCEL" )
	oFWEAI:SetFuncDescription( "UpdateContractParcel" ) 
	oFWEAI:SetDocType( PROC_SYNC ) //< PROC_SYNC = Sincrono, PROC_ASYNC = Assincrono > ) // olhar a configura็ใo do ADAPTER
	oFWEAI:AddLayout( "FINI070A", cMsgVer, "FINI070A", aIntegDef[2] )
	oFWEAI:SetTypeMessage( EAI_MESSAGE_BUSINESS ) // olhar a configura็ใo do ADAPTER para ver se ้ Mensagem ฺNICA ou MVC
	oFWEAI:SetSendChannel( EAI_CHANNEL_EAI )//< EAI_CHANNEL_ESB = ESB, EAI_CHANNEL_EAI = EAI > ) // olhar a configura็ใo do ADAPTER para ver se ้ Mensagem ฺNICA ou MVC
	oFWEAI:Activate()
	
	If !( lRet := oFWEAI:Save() ) // Gera a mensagem EAI
		// NAO GRAVOU A MENSAGEM
		//Self:AtualizarS("O")
	Endif
Endif
Return {lRet,oFWEAI:cResult}

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณINTEGDEF  บAutor  ณJandir Deodato       บ Data ณ 20/09/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFun็ใo para a intera็ใo com EAI                             บฑฑ
ฑฑบ          ณMensagem unica de pesquisa de valor presente do titulo       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/ 
Static Function IntegDef( cXml, nType, cTypeMsg, cVersion)  
Local lRet			:= .T.
Local cxmlRet		:= ""
Local cRequest		:= "UpdateContractParcel"
Local cNewXml		:= ""
Local cExternalId	:= ""
Local cVlBolsa		:= ""
Local cVlDesconto	:= ""
Local nCount		:= 0
Local cErroXml		:= ''
Local cWarnXml		:= ''
Local aTitulo		:= {}
Local cMarca		:= ""
Local cFil			:= ""
Local cPrefixo		:= ""
Local cNumero		:= ""
Local cParcela		:= ""
Local cTipo			:= ""
Local cMsgVersion	:= AllTrim(MsgUVer('UPDATECONTRACTPARCEL','FINI070A'))
//Recupero a versใo do adapter para poder utilizar no m้todo AddLayout
cMsgVer := cVersion

Do Case
	Case (nType ==TRANS_SEND )
		cXMLRet := '<BusinessRequest>'
		cXMLRet +=     '<Operation>'+cRequest+'</Operation>'
		cXMLRet += '</BusinessRequest>'
		cXmlRet += '<BusinessContent>'
		If cMsgVersion == "1.000"
			cXMLRet +='<CompanyInternalId>' + cEmpAnt + '</CompanyInternalId>'			
		ElseIf cMsgVersion == "1.001" .OR. cMsgVersion == "1.002" 
			cXMLRet +='<CompanyInternalId>' + cEmpAnt + '|' + cFilAnt + '</CompanyInternalId>'
		EndIf

		If IsInCallStack("FINA080") .or. IsInCallStack("FINA090") .or. IsInCallStack("FINA091")
			If FindFunction('F55MontInt')
				cXmlRet += '<AccountDocumentInternalId>'+F55MontInt(,SE2->E2_PREFIXO,SE2->E2_NUM,SE2->E2_PARCELA,SE2->E2_TIPO,SE2->E2_FORNECE,SE2->E2_LOJA,"SE2")+'</AccountDocumentInternalId>'
			Else
				cXmlRet += '<AccountDocumentInternalId>'+xFilial("SE2")+SE2->E2_PREFIXO+SE2->E2_NUM+SE2->E2_PARCELA+SE2->E2_TIPO+SE2->E2_FORNECE+SE2->E2_LOJA+'</AccountDocumentInternalId>'
			Endif
		Else	
			If FindFunction('F55MontInt')
				cXmlRet += '<AccountDocumentInternalId>'+F55MontInt(,SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_TIPO,,,"SE1")+'</AccountDocumentInternalId>'
			Else
				cXmlRet += '<AccountDocumentInternalId>'+xFilial("SE1")+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO+'</AccountDocumentInternalId>'
			Endif
		Endif
		
		If IsInCallStack("FINA200")
			cXmlRet +=		'<Date>'+Transform(dToS(dBaixa),"@R 9999-99-99")+'</Date>'
		Else			
			cXmlRet +=		'<Date>'+Transform(dToS(dDataBase),"@R 9999-99-99")+'</Date>'
		EndIf
				
		If cMsgVersion == "1.001" .OR. cMsgVersion == "1.002" 
			cXmlRet	+=		'<BranchId>' + cFilAnt + '</BranchId>'
		EndIf
		cXmlRet +=	'</BusinessContent>'
	Case ( nType == TRANS_RECEIVE )
		Do Case
			Case (cTypeMsg == EAI_MESSAGE_WHOIS )
				cXmlRet := '1.000|1.001|1.002'
			Case (cTypeMsg == EAI_MESSAGE_RESPONSE )
				If cMsgVersion == "1.001" .OR. cMsgVersion == "1.002" 
					//Tratamento para evitar que o XML sejแ manipulado com condifica็ใo UTF8
					If (cNewXml := DecodeUtf8(cXml)) <> Nil
						cXml := cNewXml
					EndIf
									
					oXml := XmlParser(cXml, "_", @cErroXml, @cWarnXml)
					If oXml <> Nil .And. Empty(cErroXml) .And. Empty(cWarnXml)					
						If XmlChildEx(oXml:_TOTVSMessage:_ResponseMessage:_ProcessingInformation:_Status,'TEXT') != Nil .And.;
							XmlChildEx(oXml:_TOTVSMessage:_ResponseMessage:_ProcessingInformation:_Status,'TEXT') == "ERROR"
							If ValType(oXml:_TOTVSMessage:_ResponseMessage:_ProcessingInformation:_ListOfMessages:_Message) != "A"
								// Transforma em array
								XmlNode2Arr(oXml:_TOTVSMessage:_ResponseMessage:_ProcessingInformation:_ListOfMessages:_Message, "_Message")
							EndIf		
							
							For nCount := 1 To Len(oXml:_TOTVSMessage:_ResponseMessage:_ProcessingInformation:_ListOfMessages:_Message)
								cXmlRet += oXml:_TOTVSMessage:_ResponseMessage:_ProcessingInformation:_ListOfMessages:_Message[nCount]:Text + Chr(10)
							Next nCount
							
							lRet := .F.					
						EndIf
						
						If Type("oXML:_TOTVSMessage:_ResponseMessage:_ReceivedMessage:_MessageContent:_TOTVSMessage:_BusinessMessage:_BusinessRequest:_Operation:Text") <> "U" .And.;
							!Empty(oXML:_TOTVSMessage:_ResponseMessage:_ReceivedMessage:_MessageContent:_TOTVSMessage:_BusinessMessage:_BusinessRequest:_Operation:Text) .And. lRet
							cRequest := oXML:_TOTVSMessage:_ResponseMessage:_ReceivedMessage:_MessageContent:_TOTVSMessage:_BusinessMessage:_BusinessRequest:_Operation:Text
						
							If Upper(Alltrim(cRequest)) != 'UPDATECONTRACTPARCEL'
								lRet := .F.
								cXmlRet += STR0001 + " " //'O conte๚do  da tag Request ้ invแlido ou nใo foi enviado.'						
							EndIf
						EndIf
	
						If XmlChildEx(oXml:_TotvsMessage:_MessageInformation,'_PRODUCT') <> nil .and. XmlChildEx(oXml:_TotvsMessage:_MessageInformation:_Product,'_NAME') <> NIL
							cMarca := oXml:_TotvsMessage:_MessageInformation:_Product:_Name:Text
						Else
							lRet:=.F.
							cXmlRet += STR0002 + " "//'Nใo foi encontrada a tag que identifica a marca integrada.' 
						Endif
											
						If Type("oXML:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ReturnItem:_AccountDocumentInternalId:Text") <> "U" .And.;
							!Empty(oXML:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ReturnItem:_AccountDocumentInternalId:Text) .And. lRet
							
							cExternalId := oXML:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ReturnItem:_AccountDocumentInternalId:Text
							
							aTitulo := IntTRcInt(cExternalId, cMarca)
	
						Else
							lRet := .F.
							cXmlRet := STR0003 //'A tag DocumentInternalId nใo foi encontrada na mensagem.'								
						EndIf
						
						If Type("oXML:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ReturnItem:_DiscountValue:Text") <> "U" .And.;
							!Empty(oXML:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ReturnItem:_DiscountValue:Text) .And. lRet
							
							cVlDesconto := oXML:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ReturnItem:_DiscountValue:Text
						EndIf																		
										
						If Type("oXML:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ReturnItem:_ScholarshipValue:Text") <> "U" .And.;
							!Empty(oXML:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ReturnItem:_ScholarshipValue:Text) .And. lRet
							
							cVlBolsa := oXML:_TOTVSMessage:_ResponseMessage:_ReturnContent:_ReturnItem:_ScholarshipValue:Text						
						EndIf
						
						DbSelectArea('SE1')
						DbSetOrder(1)
						If aTitulo[1] 
							cFil := PadR(aTitulo[2][2],TamSX3("E1_FILIAL")[1])
							cPrefixo := PadR(aTitulo[2][3],TamSX3("E1_PREFIXO")[1])
							cNumero := PadR(aTitulo[2][4],TamSX3("E1_NUM")[1])
							cParcela := PadR(aTitulo[2][5],TamSX3("E1_PARCELA")[1])
							cTipo := PadR(aTitulo[2][6],TamSX3("E1_TIPO")[1])
							If DbSeek(cFil + cPrefixo + cNumero + cParcela + cTipo)
								RecLock('SE1',.F.)
									SE1->E1_VLBOLSA := Val(StrTran(cVlBolsa,",","."))
									SE1->E1_DESCONT := Val(StrTran(cVlDesconto,",","."))
								MsUnlock()	
								
								IF ExistBlock("FI70POSATU")
									ExecBlock( "FI70POSATU", .f., .f., {oXML } ) 
		    					Endif			
							Else
								lRet := .F.
								cXmlRet := STR0004 //'Nใo foi encontrado o tํtulo para atualiza็ใo do valor!'						
							EndIf
						EndIf
					Else
						lRet := .F.
						cXmlRet := STR0005 //'Erro no xml recebido.'
					Endif				
				EndIf
			Case (cTypeMsg == EAI_MESSAGE_RECEIPT )
			
			Case ( cTypeMsg == EAI_MESSAGE_BUSINESS )
		EndCase
EndCase

Return { lRet, cXmlRet }

//-------------------------------------------------------------------
/*/{Protheus.doc} MsgUVer(cMensagem,cRotina)
Fun็ใo que verifica a versใo de uma mensagem ๚nica cadastrada no adapter EAI
		
@param	cMensagem Nome da Mensagem ๚nica a ser pesquisada
@param cRotina	 Rotina que possui a IntegDef da Mensagem Unica
@return cVersion Versใo da mensagem ๚nica cadastrada no Configurador.
	
@author Pedro Lima
@version P11
@since	03/06/2015											
/*/
//-------------------------------------------------------------------
Static Function MsgUVer(cMensagem,cRotina)
Local aArea:= GetArea()
Local aAreaXX4:={}
Local cVersion:='1.000'
 
dbSelectArea('XX4')
aAreaXX4 := XX4->( GetArea() )
XX4->( dbSetOrder(1) )

cRotina := Padr( Upper(cRotina), Len(XX4_ROTINA) )		
If XX4->( MsSeek( Xfilial('XX4') + cRotina + PADR( Upper(cMensagem), Len(XX4_MODEL) ) ) )
	If  XX4->( FieldPos('XX4_SNDVER') ) > 0 .AND. !Empty( XX4->XX4_SNDVER )
		cVersion := XX4->XX4_SNDVER
	Endif
Endif
XX4->( RestArea(aAreaXX4) )

RestArea(aArea)

Return cVersion
