#INCLUDE "PWSTMS30.ch"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBEX.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºWebFunction  ³PWSTMS3X  ºAutor  ³Gustavo Almeida  º Data ³  01/03/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.        ³ WebRotina com layout de Tracking.                       º±±
±±º             ³                                                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso          ³ Portal TMS - Gestão de Transportes                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±ºWEBFUNC.     ³ DESCRIÇÃO                                               º±± 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ºPWSTMS30     ³ Página inicial.                                         º±±
±±ºPWSTMS31     ³ Visualização de Tracking.                               º±±
±±ºPWSTMS32     ³ Param. de Listagem de Documentos/Notas de Tracking.     º±±
±±ºPWSTMS33     ³ Listagem de Documentos/Notas de Tracking.               º±±        
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºWebFunction  ³PWSTMS30  ºAutor  ³Gustavo Almeida  º Data ³  01/03/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.        ³ WebRotina Página Inicial de Tracking.                   º±±
±±º             ³                                                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso          ³ Portal TMS - Gestão de Transportes                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Web Function PWSTMS30()

Local cHtml := ""
Local oObj


WEB EXTENDED INIT cHtml START "InSite"

oObj := WSTMSCFGUSER():NEW()
WsChgUrl(@oObj,"TMSCFGUSER.APW")

HttpSession->APWSTMS30INFO:= {STR0001,STR0002} //"Nota Fiscal"###"Docto. Transporte"

cHtml += ExecInPage( "PWSTMS30" )

WEB EXTENDED END

Return cHtml

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºWebFunction  ³PWSTMS31  ºAutor  ³Gustavo Almeida  º Data ³  01/03/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.        ³ WebRotina Página Visualização de Tracking.              º±±
±±º             ³                                                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso          ³ Portal TMS - Gestão de Transportes                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Web Function PWSTMS31()

Local cHtml    := ""
Local nI       := 0
Local cFilDoc  := ""
Local cDoc     := ""
Local cSerieDoc:= ""
Local cDocType := ""
Local cRecNo   := ""
Local oObj,oTrack,oDoc 

WEB EXTENDED INIT cHtml START "InSite"

oObj := WSTMSCFGUSER():NEW()
WsChgUrl(@oObj,"TMSCFGUSER.APW")

oTrack := WSTMSTRACKING():NEW()
WsChgUrl(@oTrack,"TMSTRACKING.APW")

HttpSession->APWSTMS31HEADER:= {}
HttpSession->APWSTMS31INFO  := {}

//-- Cabeçalho de Tracking
aAdd( HttpSession->APWSTMS31HEADER,{STR0003} ) //"Data"
aAdd( HttpSession->APWSTMS31HEADER,{STR0004} ) //"Hora"
aAdd( HttpSession->APWSTMS31HEADER,{STR0005} ) //"Operacao/Ocorrencia"
aAdd( HttpSession->APWSTMS31HEADER,{STR0006} ) //"Filial"
aAdd( HttpSession->APWSTMS31HEADER,{STR0007} ) //"Viagem"
aAdd( HttpSession->APWSTMS31HEADER,{STR0008} ) //"Serv. Transporte"

//-- Itens de Tracking
If !Empty(HttpPost->cDoc)
	cFilDoc   := HttpPost->cFilDoc
	cDoc      := HttpPost->cDoc
	cSerieDoc := HttpPost->cSerieDoc
	cDocType  := HttpPost->cTipoDoc
	cRecNo    := HttpPost->cRecNo
Else
	cFilDoc   := HttpGet->cFilDoc
	cDoc      := HttpGet->cDoc
	cSerieDoc := HttpGet->cSerieDoc
	cDocType  := HttpGet->cTipoDoc
	cRecNo    := HttpGet->cRecNo	
EndIf

HttpSession->CPWSTMS33DOCBK  := HttpGet->cDoc
HttpSession->TMS33_DateFrom  := HttpGet->dDatPoFrom
HttpSession->TMS33_DateTo    := HttpGet->dDatPoTo

// Objeto criado para passar por parâmetro em GetTrackingView (apenas campos de cahve são necessários)
oDoc:= oTrack:oWSDOCINFORMATION
oDoc:cTdBranch    := cFilDoc 
oDoc:cTdDocNumber := cDoc
oDoc:cTdDocSeries := cSerieDoc
oDoc:cTdRecNo 	  := cRecNo

If oTrack:GETTRACKINGVIEW(GetUsrCode(), cDocType, oDoc)
	For nI:=1 to Len(oTrack:oWSGETTRACKINGVIEWRESULT:oWSTRACKINGVIEW)
		aAdd( HttpSession->APWSTMS31INFO,{oTrack:oWSGETTRACKINGVIEWRESULT:oWSTRACKINGVIEW[nI]:dTVDATE,;
												    oTrack:oWSGETTRACKINGVIEWRESULT:oWSTRACKINGVIEW[nI]:cTVTIME,;
									  			 	 oTrack:oWSGETTRACKINGVIEWRESULT:oWSTRACKINGVIEW[nI]:cTVOPEROCCUR,;
												 	 oTrack:oWSGETTRACKINGVIEWRESULT:oWSTRACKINGVIEW[nI]:cTVBRANCH,;
													 oTrack:oWSGETTRACKINGVIEWRESULT:oWSTRACKINGVIEW[nI]:cTVTRIP,;
												 	 oTrack:oWSGETTRACKINGVIEWRESULT:oWSTRACKINGVIEW[nI]:cTVTRANSSERV})
	Next nI
	
	oTrack:GetBrwTracking(GetUsrCode(), cDocType, "", "", "", cRecNo)

	// Informações de detalhes do documento
	HttpSession->DocInfo := oTrack:oWSGetBrwTrackingResult:OWSTrackingDoc[1]
EndIf

cHtml += ExecInPage( "PWSTMS31" )

WEB EXTENDED END

Return cHtml

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºWebFunction  ³PWSTMS32  ºAutor  ³Gustavo Almeida  º Data ³  01/03/2011 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.        ³ WebRotina Página de parametros para Tracking.           º±±
±±º             ³                                                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso          ³ Portal TMS - Gestão de Transportes                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Web Function PWSTMS32()

Local cHtml := ""
Local oObj

WEB EXTENDED INIT cHtml START "InSite"

If HttpPost->cTipoDoc == "1"
	HttpSession->APWSTMS32INFO:= {HttpSession->APWSTMS30INFO[1],HttpSession->APWSTMS30INFO[2]}
Else
	HttpSession->APWSTMS32INFO:= {HttpSession->APWSTMS30INFO[2],HttpSession->APWSTMS30INFO[1]}
EndIf

oObj := WSTMSCFGUSER():NEW()
WsChgUrl(@oObj,"TMSCFGUSER.APW")

cHtml += ExecInPage( "PWSTMS32" )

WEB EXTENDED END

Return cHtml

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºWebFunction  ³PWSTMS33 ºAutor  ³Gustavo Almeida  º Data ³ 01/03/11    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.        ³ WebRotina Página de Listagem de Tracking.               º±±
±±º             ³                                                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso          ³ Portal TMS - Gestão de Transportes                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Web Function PWSTMS33()
	Local cHtml      := ""
	Local cDatFrom   := ""
	Local dDatLim    := ""
	Local dDatPreFrom:= ""
	Local cDatTo     := ""
	Local aStaCorDTC := {"bt_amarelo.gif" , "bt_verde.gif"  , "bt_azul.gif"  ,;
						 "bt_vermelho.gif", "bt_laranja.gif", "bt_marrom.gif",;
						 "bt_pink.gif"}
	Local aStaCorDT6 := {"bt_verde.gif"  ,"bt_vermelho.gif","bt_amarelo.gif",;
	                     "bt_laranja.gif","bt_azul.gif"    ,"bt_cinza.gif"  ,;
	                     "bt_marrom.gif" ,"bt_pink.gif"    ,"bt_preto.gif"   }
	                     
	Local aSatusDTC	 := {"Aberto", "Digitado", "Calculado", "Bloqueado", "Erro de Gravação", "Bloqueado p. conferência", "Bloqueado para falha"}
	Local aSatusDT6	 := {}
	Local nI         := 0
	Local nX         := 0
	Local oObj, oTrack
	Local cStatus
	Local cStatusCTE
	
	WEB EXTENDED INIT cHtml START "InSite"
	
	//-- Session com { Título do erro/informação,Descrição do erro/informação, Título do cabeçalho, Voltar/Fechar}
	HttpSession->PWSTMS19INFO    := {Nil, Nil, Nil, Nil}
	HttpSession->PWSTMS19INFO[1] := STR0009 //"Tracking"
	
	HttpSession->APWSTMS31STA    := {}
	
	HttpSession->APWSTMS33INFO   := {}
	HttpSession->CPWSTMS33TOTAL  := "0"
	HttpSession->CPWSTMS33DOCTYPE:= HttpPost->cTipoDoc
	HttpSession->CPWSTMS33DOCBK  := HttpPost->cDoc
	HttpSession->TMS33_DateFrom  := HttpPost->dDatPoFrom
	HttpSession->TMS33_DateTo    := HttpPost->dDatPoTo
	HttpSession->TMS33_TipoDoc   := HttpPost->cTipoDoc
	
	//-- Descrição : Cabeçalho	
	HttpSession->APWSTMS33HEADER := {}
	
	oObj := WSTMSCFGUSER():NEW()
	WsChgUrl(@oObj,"TMSCFGUSER.APW")
		
	oTrack := WSTMSTRACKING():NEW()
	WsChgUrl(@oTrack,"TMSTRACKING.APW")
				
	If oObj:GETHEADER("TRACKINGBRW_" + cValToChar(HttpPost->cTipoDoc))
		For nI:=1 to Len(oObj:oWSGETHEADERRESULT:oWSBRWHEADER)
			
			aAdd( HttpSession->APWSTMS33HEADER,{oObj:oWSGETHEADERRESULT:oWSBRWHEADER[nI]:cHEADERTITLE})
			
		Next nI
	EndIf 
	
	
	If Empty(HttpPost->cDoc) .And. !Empty(HttpPost->dDatPoTo)
		//-- Tratamento de Datas
		cDatTo  := Dtos(Ctod(HttpPost->dDatPoTo))
		
		If !Empty(cDatTo)
			dDatLim := Ctod(HttpPost->dDatPoTo)-90
		Else
			HttpSession->PWSTMS19INFO[2] := "<center>"+STR0010+"<br/>"+STR0011+"</center>" //"'Data de' e/ou 'Data até' inválida" ### "Informe uma data válida"
			HttpSession->PWSTMS19INFO[3] := STR0012 //"Erro"
			HttpSession->PWSTMS19INFO[4] := STR0013 //"voltar"
			cHtml := ExecInPage( "PWSTMS19" )
		EndIf
		
		If Empty(HttpPost->dDatPoFrom)
			cDatFrom:= Dtos(dDatLim)
		Else
		   //-- Verifica se o periodo é maior que 90 dias
			dDatPreFrom:= Ctod(HttpPost->dDatPoFrom)
			If dDatPreFrom >= dDatLim 
				cDatFrom:= Dtos(Ctod(HttpPost->dDatPoFrom))
			Else
				HttpSession->PWSTMS19INFO[2] := "<center>"+STR0014+"<br/>"+STR0015+"</center>" //"<center>Periodo inválido" ### "Informe periodos com 3 meses de diferença"
				HttpSession->PWSTMS19INFO[3] := STR0012 //"Erro"
				HttpSession->PWSTMS19INFO[4] := STR0013 //"voltar"
				cHtml := ExecInPage( "PWSTMS19" )
			EndIf 
		EndIf
		
	EndIf
	
	If cHtml == ""
		HttpSession->DocTipoDescricao := ""
		If HttpPost->cTipoDoc == "1"
			HttpSession->DocTipoDescricao := "Nota Fiscal"
		ElseIf HttpPost->cTipoDoc == "2"
			HttpSession->DocTipoDescricao := "Documento de transporte"
		EndIF
		
		//-- Status
		oObj:GETSX3BOX("DT6_STATUS")

		// Atualiza a descrição do status do documento de transporte para se adequar a CTRC e Coleta		
		For nX:= 1 To Len(oObj:oWSGETSX3BOXRESULT:oWSSX3BOX)
			Aadd(aSatusDT6, AllTrim(oObj:oWSGETSX3BOXRESULT:oWSSX3BOX[nX]:cSBDESCRIPTION))
		Next
		
		aSatusDT6[2] := "Carregado / Indicado para Coleta"
		aSatusDT6[4] := "Chegada Parcial / Documento Informado"
		aSatusDT6[5] := "Chegada Final / Coleta Encerrada"
		                                                          
		If !Empty(cDatFrom) .And. !Empty(cDatTo)
			oTrack:GETBRWTRACKING(GetUsrCode(), HttpPost->cTipoDoc,"",cDatFrom,cDatTo)
		Else
			oTrack:GETBRWTRACKING(GetUsrCode(), HttpPost->cTipoDoc,HttpPost->cDoc,"","")
		EndIf
			
		If !Empty(oTrack:oWSGETBRWTRACKINGRESULT:OWSTRACKINGDOC)
		   For nI:= 1 To Len(oTrack:oWSGETBRWTRACKINGRESULT:OWSTRACKINGDOC)
				cStatus := AllTrim(oTrack:oWSGETBRWTRACKINGRESULT:OWSTRACKINGDOC[nI]:cTDSTATUS)
				
			   	//-- Status
			   	If HttpPost->cTipoDoc == "1"
			   		If Empty(cStatus) .OR. cStatus == "0"
			   			aAdd(HttpSession->APWSTMS31STA, {"bt_branco.gif", "Status desconhecido"})
			   		Else
			   			aAdd(HttpSession->APWSTMS31STA, {aStaCorDTC[Val(cStatus)], aSatusDTC[Val(cStatus)]})
			   		EndIf
			   		
			   		cStatusCTE := AllTrim(oTrack:oWSGETBRWTRACKINGRESULT:OWSTRACKINGDOC[nI]:cStatusCTE)
				
					If !Empty(cStatusCTE)
					   	For nX:= 1 To Len(oObj:oWSGETSX3BOXRESULT:oWSSX3BOX)
					   	
					   		If oObj:oWSGETSX3BOXRESULT:oWSSX3BOX[nX]:cSBVALUE01 == cStatusCTE
					   			cStatusCTE := aSatusDT6[nX]
					   	   ElseIf cStatus == "0"
								cStatusCTE := "Nota sem CT-e"
					   	   EndIf
					   	NexT nX
					Else
						cStatusCTE := "Nota sem CT-e"
					EndIf
			   	Else
			   		cStatus := AllTrim(oTrack:oWSGETBRWTRACKINGRESULT:OWSTRACKINGDOC[nI]:cTDSTATUS)
			   		
				   	For nX:= 1 To Len(oObj:oWSGETSX3BOXRESULT:oWSSX3BOX)
				   	
				   		If oObj:oWSGETSX3BOXRESULT:oWSSX3BOX[nX]:cSBVALUE01 == cStatus
				   			aAdd(HttpSession->APWSTMS31STA,{aStaCorDT6[VAL(oObj:oWSGETSX3BOXRESULT:oWSSX3BOX[nX]:cSBVALUE01)], aSatusDT6[nX]})
				   	   ElseIf cStatus == "0"  //-- Sem Documento de Transporte
							aAdd(HttpSession->APWSTMS31STA,{"bt_branco.gif","Não há documento de transporte com status disponível para visualização"})
				   	   EndIf
				   	NexT nX
				EndIf
				
				aAdd( HttpSession->APWSTMS33INFO,{oTrack:oWSGETBRWTRACKINGRESULT:OWSTRACKINGDOC[nI]:cTDBRANCH,;
										          AllTrim(oTrack:oWSGETBRWTRACKINGRESULT:OWSTRACKINGDOC[nI]:cTDDOCNUMBER),;
										          AllTrim(oTrack:oWSGETBRWTRACKINGRESULT:OWSTRACKINGDOC[nI]:cTDDOCSERIES),;
										          oTrack:oWSGETBRWTRACKINGRESULT:OWSTRACKINGDOC[nI]:dTDDATE,;
										          AllTrim(oTrack:oWSGETBRWTRACKINGRESULT:OWSTRACKINGDOC[nI]:cNomeRemet),;
										          AllTrim(oTrack:oWSGETBRWTRACKINGRESULT:OWSTRACKINGDOC[nI]:cCNPJRemet),;
										          AllTrim(oTrack:oWSGETBRWTRACKINGRESULT:OWSTRACKINGDOC[nI]:cNomeDest),;
										          AllTrim(oTrack:oWSGETBRWTRACKINGRESULT:OWSTRACKINGDOC[nI]:cCNPJDest),;
										          AllTrim(oTrack:oWSGETBRWTRACKINGRESULT:OWSTRACKINGDOC[nI]:cNumCTE),;
										          cStatusCTE,;
										          oTrack:oWSGETBRWTRACKINGRESULT:OWSTRACKINGDOC[nI]:cTdRecNo})
										          
		   Next nI
		   
			
			HttpSession->CPWSTMS33TOTAL := Str(Len(oTrack:oWSGETBRWTRACKINGRESULT:OWSTRACKINGDOC))
			
			cHtml += ExecInPage( "PWSTMS33" )
			
		Else
			If !Empty(cDatFrom) .And. !Empty(cDatTo)
				If HttpPost->cTipoDoc == "1"
					HttpSession->PWSTMS19INFO[2] := "<center>"+STR0017+"<br/>"+STR0018+"</center>" //"<center>Nenhuma Nota Fiscal encontrada no periodo informado" ### "Verifique o periodo"
				Else 
					HttpSession->PWSTMS19INFO[2] := "<center>"+STR0019+"<br/>"+STR0018+"</center>" //"<center>Nenhum Docto. Transporte encontrado no periodo informado" ### "Verifique o periodo"
				EndIf
			Else
				If HttpPost->cTipoDoc == "1"
					HttpSession->PWSTMS19INFO[2] := "<center>"+STR0020+"<br/>"+STR0021+"</center>" //"Nota Fiscal não encontrada" ### "Verifique a nota fiscal informada"
				Else 
					HttpSession->PWSTMS19INFO[2] := "<center>"+STR0022+"<br/>"+STR0023+"</center>" //"Docto. Transporte não encontrado" ### "Verifique o docto. transporte informado"
				EndIf
			EndIf
			
			HttpSession->PWSTMS19INFO[3] := STR0012 //"Erro"
			HttpSession->PWSTMS19INFO[4] := STR0013 //"voltar"
			cHtml := ExecInPage( "PWSTMS19" )
		EndIf
	EndIf
	
	WEB EXTENDED END

Return cHtml