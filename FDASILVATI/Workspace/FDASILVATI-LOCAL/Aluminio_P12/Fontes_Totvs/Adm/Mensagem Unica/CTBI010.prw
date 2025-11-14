#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWADAPTEREAI.CH'
#INCLUDE 'CTBI010.CH'

Static _cIniPer := ""
Static _cFimPer := ""

//-------------------------------------------------------------------
/*/{Protheus.doc} CTBI010
Funcao de integracao com o adapter EAI para envio e recebimento do
cadastro de calendário contábil utilizando o conceito de mensagem unica.

@param		cXml, Xml passado para a rotina
@param		nType, Determina se e uma mensagem a ser enviada/recebida (TRANS_SEND ou TRANS_RECEIVE)
@param		cTypeMessage, Tipo de mensagem ( EAI_MESSAGE_WHOIS, EAI_MESSAGE_RESPONSE, EAI_MESSAGE_BUSINESS )

@return	lRet, indica se a mensagem foi processada com sucesso
@return	cXmlRet, Xml de retorno da funcao

@author	Alvaro Camillo Neto
@since		09/09/2013
@version	MP11.90	
/*/
//-------------------------------------------------------------------
Function CTBI010( cXml, nType, cTypeMessage) 
Local cXmlRet			:= ''
Local cErroXml			:= ''
Local cWarnXml			:= ''
Local aErroAuto		:= {}
Local cLogErro			:= ''
Local nCount			:= 0
Local nPonto			:= 0
Local lRet				:= .T.
Local cValExt			:= ''
Local cEvent			:= 'upsert'
Local cMarca			:= ''
Local aCTGArea		:= {}
Local aCab				:= {}
Local aItens			:= {}
Local aItemAux		:= {}
Local nOpcExec		:= 0
Local cCTGValExt     := ""
Local cCTGValInt     := ""
Local aCTGValInt		:= {}
Local nX				:= 1
Local cFilCTG			:= ""
Local cCodCTG        := ""
Local cExercCTG		:= ""
Local cPeriodo		:= ""
Local dDataIni		:= STOD("")
Local dDataFim		:= STOD("")
Local cStatus			:= ""

Private lMsErroAuto		:= .F.
Private lMsHelpAuto		:= .T.
Private lAutoErrNoFile	:= .T.
Private oXmlCTB010		:= Nil

DbSelectArea("CTG")
aCTGArea := CTG->(GetArea())
CTG->(DbSetOrder(5)) // CTG_FILIAL + DTOS(CTG_DTINI) + DTOS(CTG_DTFIM) + CTG_CALEND

// verificação do tipo de transação recebimento ou envio
// trata o envio
If nType == TRANS_SEND
	
	/*
	 * InternalId do Cadastro de Calendario
	 */
	cCTGValInt := C010CalInt(cFilAnt,CTG->CTG_CALEND,CTG->CTG_EXERC)
	
	If !INCLUI .AND. !ALTERA
		cEvent := "DELETE"
		CFGA070Mnt(, "CTG", "CTG_CALEND", , cCTGValInt , .T. )//excluindo o de/para
	EndIf
			
	cXMLRet := '<BusinessEvent>'
	cXMLRet +=     '<Entity>AccountingCalendar</Entity>'
	cXMLRet +=     '<Event>' + cEvent + '</Event>'
	cXMLRet +=     '<Identification>'
	cXMLRet +=         '<key name="InternalId">'	+	cCTGValInt	+	'</key>'
	cXMLRet +=     '</Identification>'
	cXMLRet += '</BusinessEvent>'

	cXMLRet += '<BusinessContent>'
	cXMLRet +=	  '<CompanyId>'				+	cEmpAnt												+	'</CompanyId>'
	cXMLRet +=	  '<BranchId>'				+	cFilAnt												+	'</BranchId>'
	cXMLRet +=	  '<CompanyInternalId>'		+	cEmpAnt+"|"+cFilAnt									+	'</CompanyInternalId>'
	cXMLRet +=	  '<CalendarCode>'			+	CTG->CTG_CALEND										+	'</CalendarCode>'
	cXMLRet +=	  '<InternalId>'				+	cCTGValInt												+	'</InternalId>'
	cXMLRet +=	  '<FinancialYear>'			+	CTG->CTG_EXERC										+	'</FinancialYear>'
	CTG->(DbSetOrder(1)) //CTG_FILIAL+CTG_CALEND+CTG_EXERC+CTG_PERIOD
	cCodCtg    := CTG->CTG_CALEND
	cExercCTG  := CTG->CTG_EXERC
	If CTG->(dbSeek(xFilial("CTG") + cCodCtg + cExercCTG + _cIniPer ) )
		cXMLRet +=		' <ListOfAccountingPeriods>'
		
		While CTG->(!EOF()) .And. CTG->( CTG_FILIAL+CTG_CALEND+CTG_EXERC ) == xFilial("CTG") + cCodCtg + cExercCTG .And. CTG->CTG_PERIOD <= _cFimPer
			cXMLRet +=		' <PeriodOfAccount>'
			cXMLRet +=	  		'<PeriodCode>'				+	CTG->CTG_PERIOD											+	'</PeriodCode>'
			cXMLRet +=	  		'<InitialDate>'				+	Transform(dToS(CTG->CTG_DTINI),"@R 9999-99-99")		+	'</InitialDate>'
			cXMLRet +=	  		'<FinalDate>'					+	Transform(dToS(CTG->CTG_DTFIM),"@R 9999-99-99")		+	'</FinalDate>'
			cXMLRet +=	  		'<PeriodStatus>'				+	CTG->CTG_STATUS											+	'</PeriodStatus>'
			cXMLRet +=		' </PeriodOfAccount>'
			CTG->(dbSkip())
		EndDo
		
		cXMLRet +=		' </ListOfAccountingPeriods>'
	EndIf
	
	cXMLRet += '</BusinessContent>'
	
ElseIf nType == TRANS_RECEIVE

	If cTypeMessage == EAI_MESSAGE_BUSINESS
		
		oXmlCTB010 := XmlParser(cXml, "_", @cErroXml, @cWarnXml)
		
		If oXmlCTB010 <> Nil .And. Empty(cErroXml) .And. Empty(cWarnXml)
			If ( XmlChildEx( oXmlCTB010:_TOTVSMessage, '_BUSINESSMESSAGE' ) <> nil )
				/*
				 * Recebe Nome do Produto (ex: RM ou PROTHEUS) e guarda na variavel cMarca
				 */
				If XmlChildEx( oXmlCTB010:_TOTVSMessage:_MessageInformation:_Product, '_NAME') <> Nil
					cMarca :=  oXmlCTB010:_TOTVSMessage:_MessageInformation:_Product:_Name:Text
				EndIf
				
				/*
				 * Recebe o codigo da Conta no Cadastro externo e guarda na variavel cValExt
				 */
				If XmlChildEx( oXmlCTB010:_TOTVSMessage:_BusinessMessage, '_BUSINESSEVENT') <> Nil
			   					   		
					If XmlChildEx( oXmlCTB010:_TOTVSMessage:_BusinessMessage:_BusinessEvent, '_IDENTIFICATION') <> Nil
						cCTGValExt := oXmlCTB010:_TOTVSMessage:_BusinessMessage:_BusinessEvent:_Identification:_key:Text
			   			/*
						 * Apenas verifica se existe o Registro no XXF para saber se é Inclusão, Alteração ou ExclusaCTGValInt	 */	
						aCTGValInt := C010GetInt(cCTGValExt, cMarca)
						If aCTGValInt[1] // Registro encontrado na integração
							cFilCTG	:= aCTGValInt[2][2]
							cCodCTG	:= aCTGValInt[2][3]
							cExercCTG	:= aCTGValInt[2][4]
						EndIf
					EndIf
			   		
					cEvent  := Upper(oXmlCTB010:_TOTVSMessage:_BusinessMessage:_BusinessEvent:_Event:Text)
			   		
					If Upper(cEvent) == "UPSERT"
						CTG->(DbSetOrder(1)) //CTG_FILIAL+CTG_CALEND+CTG_EXERC+CTG_PERIOD
						If aCTGValInt[1] .And. CTG->(dbSeek(xFilial("CTG") + cCodCtg + cExercCTG ) )
							nOpcExec := 4
						Else
							nOpcExec := 3
						EndIf
					Else
						nOpcExec := 5
					EndIf
					 							
					/*
					 * Verificação da existência do conteúdo da mensagem de negócio
					 */
					If XmlChildEx( oXmlCTB010:_TOTVSMessage:_BusinessMessage, '_BUSINESSCONTENT') <> Nil
						
						/*
						 * Filial do Calendario Contábil
						 */
						If XmlChildEx( oXmlCTB010:_TOTVSMessage:_BusinessMessage:_BusinessContent, '_BRANCHID') <> Nil
							Aadd( aCab, { "CTG_FILIAL" ,xFilial("CTG" , oXmlCTB010:_TOTVSMessage:_BusinessMessage:_BusinessContent:_BRANCHID:Text ), Nil })
						ElseIf !Empty(cFilCTG)
							Aadd( aCab, { "CTG_FILIAL" ,cFilCTG, Nil} )
						EndIf
				
						/*
						 * Código Calendário Contábil
						 */
						If XmlChildEx( oXmlCTB010:_TOTVSMessage:_BusinessMessage:_BusinessContent, '_CALENDARCODE') <> Nil
							cCodCTG := oXmlCTB010:_TOTVSMessage:_BusinessMessage:_BusinessContent:_CalendarCode:Text
						EndIf
						
						If !Empty(cCodCTG)
							Aadd( aCab, { "CTG_CALEND" ,cCodCTG, Nil} )
						EndIf
						
						/*
						 * Exercício Contábil
						 */
						If XmlChildEx( oXmlCTB010:_TOTVSMessage:_BusinessMessage:_BusinessContent, '_FINANCIALYEAR') <> Nil
							cExercCTG := oXmlCTB010:_TOTVSMessage:_BusinessMessage:_BusinessContent:_FinancialYear:Text
						EndIf
						
						If !Empty(cExercCTG)
							Aadd( aCab, { "CTG_EXERC" ,cExercCTG, Nil} )
						EndIf
						
						oXmlItemCalendario:=oXmlCTB010:_TOTVSMessage:_BusinessMessage:_BusinessContent
						If XmlChildEx( oXmlItemCalendario,'_LISTOFACCOUNTINGPERIODS' ) <> Nil .And. XmlChildEx( oXmlItemCalendario:_ListOfAccountingPeriods, '_PERIODOFACCOUNT' ) <> Nil
							If Valtype(oXmlItemCalendario:_ListOfAccountingPeriods:_PeriodOfAccount ) <> 'A'
								XmlNode2Arr( oXmlItemCalendario:_ListOfAccountingPeriods:_PeriodOfAccount, '_PeriodOfAccount' )
							EndIf
							
							cPerAux := "00"
							
							For nX:=1 to Len (oXmlItemCalendario:_ListOfAccountingPeriods:_PeriodOfAccount)
								
								cPerAux := Soma1(	cPerAux )
								cPeriodo:= ""
																										
								If Empty(cPeriodo)
									IF XmlChildEx( oXmlItemCalendario:_ListOfAccountingPeriods:_PeriodOfAccount[nX],'_PERIODCODE' ) <> Nil
										cPeriodo   := oXmlItemCalendario:_ListOfAccountingPeriods:_PeriodOfAccount[nX]:_PeriodCode:Text
									EndIf
								EndIf
								
								IF XmlChildEx( oXmlItemCalendario:_ListOfAccountingPeriods:_PeriodOfAccount[nX],'_INITIALDATE' ) <> Nil
									dDataIni   := stod(StrTran(oXmlItemCalendario:_ListOfAccountingPeriods:_PeriodOfAccount[nX]:_InitialDate:Text, '-', '') )
								EndIf

								IF XmlChildEx( oXmlItemCalendario:_ListOfAccountingPeriods:_PeriodOfAccount[nX],'_FINALDATE' ) <> Nil
									dDataFim   := stod(StrTran(oXmlItemCalendario:_ListOfAccountingPeriods:_PeriodOfAccount[nX]:_FinalDate:Text, '-', '') )
								EndIf
							
								IF XmlChildEx( oXmlItemCalendario:_ListOfAccountingPeriods:_PeriodOfAccount[nX],'_PERIODSTATUS' ) <> Nil
									cStatus   := oXmlItemCalendario:_ListOfAccountingPeriods:_PeriodOfAccount[nX]:_PeriodStatus:Text
								EndIf
								
								//Busca o Periodo pela data
								If Empty(cPeriodo)
									CTG->(DbSetOrder(5)) // CTG_FILIAL + DTOS(CTG_DTINI) + DTOS(CTG_DTFIM) + CTG_CALEND
									If CTG->(dbSeek(xFilial("CTG") + DTOS(dDataIni) + DTOS(dDataFim) + cCodCTG ))
										cPeriodo := CTG->CTG_PERIOD
									EndIf
								EndIf
								
								//Para inclusao o periodo é incremental.
								If Empty(cPeriodo)
									cPeriodo := cPerAux
								EndIf
								
								aItemAux := {}
								//-- Preenche itens
								AAdd(aItemAux,{"CTG_PERIOD"	    , cPeriodo	     	,NIL})
								AAdd(aItemAux,{"CTG_DTINI"	    , dDataIni    	 	,NIL})
								AAdd(aItemAux,{"CTG_DTFIM"	    , dDataFim			,NIL})
								AAdd(aItemAux,{"CTG_STATUS"	    , cStatus	     	 	,NIL})
			
								aAdd(aItens,aItemAux)
								
							Next nX
						EndIf

						
					EndIf
					
					/*
					 * Inclusão de movimento a pagar ou a receber
					 */
					If lRet
					
						MSExecAuto({|x,y,z| CTBA010(x,y,z)},aCab,aItens,nOpcExec)
						
						cCTGValInt := C010CalInt(cFilAnt,cCodCTG,cExercCTG)
					
						If lMsErroAuto
							aErroAuto := GetAutoGRLog()
							For nCount := 1 To Len(aErroAuto)
								cLogErro += '<Message type="ERROR" code="c2">'+StrTran(StrTran(StrTran(aErroAuto[nCount],"<"," "),"-"," "),"/"," ")+" "+'</Message>'
							Next nCount
							// Monta XML de Erro de execução da rotina automatica.
							lRet := .F.
							cXMLRet := cLogErro
						Else
							If !Empty(cCTGValExt)	.And. !Empty(cCTGValInt)
								If CFGA070Mnt( cMarca, "CTG", "CTG_CALEND", cCTGValExt, cCTGValInt , nOpcExec == 5 )										
									If nOpcExec != 5 
										// Monta xml com status do processamento da rotina automatica OK.							
										cXmlRet +='<ListOfInternalId>'
										cXmlRet +=		'<InternalId>'
										cXmlRet +=			'<Name>AccountingCalendarInternalId</Name>'
										cXmlRet += 			'<Origin>' + cCTGValExt+ '</Origin>'
										cXmlRet += 			'<Destination>'+ cCTGValInt+ '</Destination>'
										cXmlRet +=		'</InternalId>'
										cXmlRet +='</ListOfInternalId>'
									Endif
								EndIf
							EndIf
						EndIf
					Else
						cXMLRet := cLogErro
					EndIf
				EndIf
			EndIf
		EndIf
	ElseIf   cTypeMessage == EAI_MESSAGE_WHOIS // Informação das versões compatíveis com a mensagem única.
		cXMLRet := '1.000'
	
	ElseIf cTypeMessage == EAI_MESSAGE_RESPONSE // EAI_MESSAGE_RESPONSE == resposta de uma BUSINESS_MESSAGE 
		oXmlCTB010 := XmlParser(cXml, "_", @cErroXml, @cWarnXml)
		If oXmlCTB010 <> Nil .And. Empty(cErroXml) .And. Empty(cWarnXml)
			CT010BResp( @lRet, @cXmlRet )
		Else
			lRet    := .F.
			cXMLRet :='<Message type="ERROR" code="c2">'+STR0001+" " + cErroXml + ' | ' + cWarnXml+'</Message>'//'Erro na leitura do XML |' 
		EndIf						
	EndIf
	
EndIf

RestArea(aCTGArea)

Return { lRet, cXmlRet }

//-------------------------------------------------------------------
/*/{Protheus.doc} CT010BResp
Grava a resposta de um envio no de/para  

@param		lStatus, indicação do status de processamento (.T.|.F.)
@param		cMsgStatus, mensagem de retorno para o status

@author	Alvaro Camillo Neto
@version	MP11.90
@since		18/09/13
/*/
//-------------------------------------------------------------------
Static Function CT010BResp( lStatus, cMsgStatus )

Local oXmlClone    := oXmlCTB010:_TotvsMessage:_ResponseMessage
Local cMarca       := oXmlCTB010:_TotvsMessage:_MessageInformation:_Product:_Name:Text
Local nX           := 0

DEFAULT lStatus    := .T.
DEFAULT cMsgstatus := ' '

lStatus := Upper( oXmlClone:_ProcessingInformation:_Status:Text)=='OK'

If lStatus
	oXmlClone := oXmlClone:_ReturnContent
	
	If XmlChildEx( oXmlClone, '_LISTOFINTERNALID' ) <> Nil .And. ;
		XmlChildEx( oXmlClone:_ListOfInternalId, '_INTERNALID' ) <> Nil 
		If Valtype( oXmlClone:_ListOfInternalId:_InternalId ) <> 'A'
			XmlNode2Arr( oXmlClone:_ListOfInternalId:_InternalId, '_InternalId' )
		EndIf
		For nX:=1 to Len (oXmlClone:_ListOfInternalId:_InternalId)
			CFGA070MNT( cMarca, "CTG", "CTG_CALEND" , ;
			oXmlClone:_ListOfInternalId:_InternalId[nX]:_Destination:Text, ; // Código da outra aplicação
			oXmlClone:_ListOfInternalId:_InternalId[nX]:_Origin:Text )  // código gerado pelo Protheus
		Next nX
	Endif
Else
	oXmlClone := oXmlClone:_ProcessingInformation
	If XmlChildEx( oXmlClone, '_LISTOFMESSAGES' ) <> Nil .And. ;
		XmlChildEx( oXmlClone:_ListOfMessages, '_MESSAGE' ) <> Nil 
		If Valtype( oXmlClone:_ListOfMessages:_Message ) <> 'A'
			XmlNode2Arr( oXmlClone:_ListOfMessages:_Message, '_Message' )
		EndIf
		
		For nX := 1 To Len( oXmlClone:_ListOfMessages:_Message )
			cMsgStatus += oXmlClone:_ListOfMessages:_Message[nX]:Text
		Next nX
	Else
		lStatus    := .F.
		cMsgStatus :='<Message type="ERROR" code="c2">'+STR0002+'</Message>'// 'Houve um erro na mensagem e este não pôde ser identificado.'
	EndIf
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} C010GetInt
Recebe um codigo, busca seu InternalId e faz a quebra da chave

@param		cCode,	InternalID recebido na mensagem.
@param		cMarca, Produto que enviou a mensagem
@param		lPeriodo, Será a chave do período.

@author	Alvaro Camillo Neto
@version	MP11.90
@since		28/08/13
@return	aRetorno Array contendo os campos da chave primaria da natureza e o seu internalid.
@sample	exemplo de retorno - {.T., {'Empresa', 'xFilial', 'Codigo' },InternalId}
/*/										//   01        02       03         
//-------------------------------------------------------------------
Static Function C010GetInt(cCodigo, cMarca , lPeriodo)
Local cValInt		:= ''
Local aRetorno		:= {}
Local aAux			:= {}
Local nX			:= 0
Local aCampos		:= {}

Default lPeriodo := .F.

If lPeriodo
	 aCampos		:= {cEmpAnt,'CTG_FILIAL','CTG_CALEND','CTG_EXERC','CTG_PERIOD'}
	 cValInt 		:= CFGA070Int(cMarca, 'CTG', 'CTG_PERIOD', cCodigo)
Else
	 aCampos		:= {cEmpAnt,'CTG_FILIAL','CTG_CALEND','CTG_EXERC'}
	 cValInt 		:= CFGA070Int(cMarca, 'CTG', 'CTG_CALEND', cCodigo)
EndIf


If !Empty(cValInt)
	aAux := Separa(cValInt,'|')
	
	aAdd(aRetorno, .T. )
	aAdd(aRetorno, aAux )
	aAdd(aRetorno, cValInt )
	
	aRetorno[2][1] := Padr(aRetorno[2][1],Len(cEmpAnt))
	
	For nX :=2 to Len(aRetorno[2]) //corrigindo  o tamanho dos campos
		aRetorno[2][nX] := Padr(aRetorno[2][nX],TamSX3(aCampos[nx])[1])
	Next nX
Else
	aAdd(aRetorno,.F.)
EndIf

Return aRetorno

//-------------------------------------------------------------------
/*/{Protheus.doc} C010CalInt
Recebe um registro no Protheus e gera o InternalId deste registro

@param		cFil, Filial do Registro
@Param		cCod, Codigo do calendario
@param		cExerc, Exercicio
@param		cPeriodo, Código do Periodo

@author  	Alvaro Camillo Neto
@version 	P11.9
@since   	09/09/13
@return  	cRetorno - Retorna o InternalId do registro

@sample  	exemplo de retorno - {'Empresa'|'xFilial'|'codigo'|'Exericio'}}
								//		01		02			03		04				
/*/			
//-------------------------------------------------------------------
Function C010CalInt(cFilX,cCod,cExerc)

Local cRetCode:=''

Default cFilX := cFilAnt

cFilX :=xFilial("CTG",cFilX)

cRetCode:=cEmpAnt+'|'+Alltrim(cFilX)+'|'+Alltrim(cCod)+'|'+Alltrim(cExerc)


Return cRetCode

//-------------------------------------------------------------------
/*/{Protheus.doc} CTI010Ini
Atribui o valor inicial dos periodos para exportação

@param		cIniPeriod, Periodo Inicial

@author 	Alvaro Camillo Neto
@version 	P11.9
@since 		09/09/13

/*/			
//-------------------------------------------------------------------
Function CTI010Ini(cIniPeriod)
	_cIniPer := cIniPeriod
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} CTI010Ini
Atribui o valor inicial dos periodos para exportação

@param		cFimPeriod, Periodo Final

@author 	Alvaro Camillo Neto
@version	P11.9
@since 		09/09/13
/*/			
//-------------------------------------------------------------------
Function CTI010Fim(cFimPeriod)
	_cFimPer := cFimPeriod
Return