#INCLUDE "PROTHEUS.CH"
#INCLUDE 'FWADAPTEREAI.CH'

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณIntegDef  บAutor  ณ Leandro Paulino  บ Data ณ  01/02/12       บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Desc.    ณ Funcao de integracao com o adapter EAI para recebimento e    บฑฑ
ฑฑบ          ณ envio de informa็๕es do inventแrio   (SB7)                   บฑฑ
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
ฑฑบ Uso      ณ MATA270                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function MATI270( cXML, nTypeTrans, cTypeMessage )

Local lRet     := .T.
Local lAtuSaldo:= .T.
Local cXMLRet  := ""
Local cError	:= ""
Local cWarning := "" 
Local cLogErro := ""  
Local cNumDoc	:= "" 
Local cValInt 	:= "" 
Local cEvent   := "upsert" 
Local nCount   := 0
Local nOpcx		:= 3
Local aErroAuto:= {} 
Local aAuto		:= {}
Local dData 	:= Ctod( "" )             

Private oXmlA270	 		:= Nil
Private lMsErroAuto   	:= .F.
Private lAutoErrNoFile	:= .T.

If nTypeTrans == TRANS_RECEIVE
	If cTypeMessage == EAI_MESSAGE_BUSINESS
		oXmlA270 := XmlParser(cXml, "_", @cError, @cWarning)
		
		If oXmlA270 <> Nil .And. Empty(cError) .And. Empty(cWarning)
			
			If Type("oXmlA270:_TOTVSMessage:_BusinessMessage:_BusinessContent:_DocumentNumber:Text") <> "U"
				cNumDoc	:= oXmlA270:_TOTVSMessage:_BusinessMessage:_BusinessContent:_DocumentNumber:Text
			Else
				cNumDoc	:= ''	
			EndIf	  
			
			If Upper(oXmlA270:_TOTVSMessage:_BusinessMessage:_BusinessEvent:_Event:Text) == "DELETE"
				nOpcx := 5
			EndIf
			
			If Type("oXmlA270:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ItemCode:Text") <> "U"                      
			   // De Para de c๓digos - Tabela XXF
				cValInt :=  CFGA070INT( oXmlA270:_TotvsMessage:_MessageInformation:_Product:_Name:Text         ,;
                                    "SB1", "B1_COD"                                                        ,; 
                                    oXmlA270:_TOTVSMessage:_BusinessMessage:_BusinessContent:_ItemCode:Text )				
				
				Aadd(aAuto,{"B7_COD", PadR( cValInt ,TamSx3("B7_COD")[1]), Nil })
			EndIf					
			If Type("oXmlA270:_TOTVSMessage:_BusinessMessage:_BusinessContent:_WarehouseCode:Text") <> "U"
				Aadd(aAuto,{"B7_LOCAL", Padr(oXmlA270:_TOTVSMessage:_BusinessMessage:_BusinessContent:_WarehouseCode:Text, TamSX3("B7_LOCAL")[1] )  , Nil })
			EndIf										
			Aadd(aAuto,{"B7_DOC", IIf(!Empty(cNumDoc),cNumDoc,cNumDoc:=NextNumero('SB7',3,'B7_DOC',.T.)), Nil })							
			If Type("oXmlA270:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Quantity:Text") <> "U"
				Aadd(aAuto,{"B7_QUANT", VAl(oXmlA270:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Quantity:Text), Nil })
			EndIf
			If Type("oXmlA270:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Quantity2UnitMeasure:Text") <> "U"
				Aadd(aAuto,{"B7_QTSEGUM", Val(oXmlA270:_TOTVSMessage:_BusinessMessage:_BusinessContent:_Quantity2UnitMeasure:Text), Nil })
			EndIf
			If Type("oXmlA270:_TOTVSMessage:_BusinessMessage:_BusinessContent:_DateInventory:Text") <> "U"
				dData := Ctod( SubStr( oXmlA270:_TOTVSMessage:_BusinessMessage:_BusinessContent:_DateInventory:Text, 9, 2 ) + '/' + ;
				               SubStr( oXmlA270:_TOTVSMessage:_BusinessMessage:_BusinessContent:_DateInventory:Text, 6, 2 ) + '/' + ;
				               SubStr( oXmlA270:_TOTVSMessage:_BusinessMessage:_BusinessContent:_DateInventory:Text, 1, 4 ) )
				
				Aadd(aAuto,{"B7_DATA", dData , Nil })
			EndIf
			If Type("oXmlA270:_TotvsMessage:_MessageInformation:_Product:_Name:Text") <> "U" .And. SB7->(FieldPos("B7_ORIGEM")) <> 0
	          Aadd(aAuto,{"B7_ORIGEM", oXmlA270:_TotvsMessage:_MessageInformation:_Product:_Name:Text, Nil })
        	EndIf
			
			If nOpcx == 5
				lMsErroAuto := .F. 
				lAtuSaldo	:= .F.
			Else
				MSExecAuto({|x,y| mata270(x,y)},aAuto,.T.)
			EndIf	
							
			If lMsErroAuto
				aErroAuto := GetAutoGRLog()
				For nCount := 1 To Len(aErroAuto)
					cLogErro += StrTran(StrTran(aErroAuto[nCount],"<",""),"-","") + (" ")
				Next nCount
				// Monta XML de Erro de execu็ใo da rotina automatica.
				lRet 		:= .F.
				cXMLRet 	:= cLogErro
			ElseIf lAtuSaldo
				//--Chamar rotina de atualiza็ใo estoque
				MATA340(.T.,cNumDoc,.T.)
				// Monta xml com status do processamento da rotina autmotica OK.
				cXMLRet := "<OrderId>"+dTos(SB7->B7_DATA)+SB7->(B7_COD+B7_LOCAL)+"</OrderId>"
			Else 	
				// Monta xml com status do processamento da rotina autmotica OK.
				cXMLRet := "<OrderId>"+dTos(SB7->B7_DATA)+SB7->(B7_COD+B7_LOCAL)+"</OrderId>"
			EndIf
			
		Else
			// "Falha ao gerar o objeto XML"
			lRet := .F.
			cXMLRet := "Falha ao manipular o XML"
		EndIf

	ElseIf cTypeMessage == EAI_MESSAGE_RESPONSE
		cXMLRet := '<TAGX>TESTE DE RECEPCAO RESPONSE MESSAGE</TAGX>'
	ElseIf   cTypeMessage == EAI_MESSAGE_WHOIS
		cXMLRet := '1.000'
	EndIf
	
ElseIf nTypeTrans == TRANS_SEND

	If !Inclui .And. !Altera
		cEvent := 'delete'		
		DbSelectArea("SB7")
		DbSetOrder  ( 1 ) 
		If dbSeek(xFilial("SB7")+DTOS(SB7->B7_DATA)+SB7->B7_COD+SB7->B7_LOCAL)			
			M->B7_COD	 	:= SB7->B7_COD
			M->B7_LOCAL 	:= SB7->B7_LOCAL
			M->B7_DOC    	:= SB7->B7_DOC
			M->B7_QUANT  	:= SB7->B7_QUANT
			M->B7_QTSEGUM 	:= SB7->B7_QTSEGUM
			M->B7_DATA 		:= SB7->B7_DATA
		EndIf
	EndIf

	cXMLRet := '<BusinessEvent>'
	cXMLRet +=     '<Entity>INVENTORY</Entity>'
	cXMLRet +=     '<Event>' + cEvent + '</Event>'
	cXMLRet +=     '<Identification>'
	cXMLRet +=         '<key name="DateInventory">'  	+ DTos(M->B7_DATA)	+ '</key>'
	cXMLRet +=         '<key name="ItemCode">' 			+ M->B7_COD			+ '</key>'
	cXMLRet +=         '<key name="WareHouseCode">'		+ M->B7_LOCAL 		+ '</key>'
	cXMLRet +=     '</Identification>'
	cXMLRet += '</BusinessEvent>'
	
	cXMLRet += '<BusinessContent>'
	cXMLRet +=	  '<ItemCode>'  			+ AllTrim(M->B7_COD)						+ '</ItemCode>'
	cXMLRet +=	  '<WarehouseCode>' 		+ AllTrim(M->B7_LOCAL)						+ '</WarehouseCode>'
	cXMLRet +=    '<DocumentNumber>'		+ AllTrim(M->B7_DOC)						+ '</DocumentNumber>'
	cXMLRet +=    '<Quantity>' 				+ AllTrim(STR(M->B7_QUANT,14,2))			+ '</Quantity>'
	cXMLRet +=    '<Quantity2UnitMeasure>'	+ AllTrim(STR(M->B7_QTSEGUM,14,2))			+ '</Quantity2UnitMeasure>'
	cXMLRet +=    '<DateInventory>' 		+ FWTimeStamp( 3, M->B7_DATA, "00:00:00" )	+ '</DateInventory>'

	cXMLRet += '</BusinessContent>'				                     	
	
EndIf

Return { lRet, cXMLRet }