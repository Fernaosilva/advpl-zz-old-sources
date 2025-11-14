#Include 'Protheus.ch'
#INCLUDE 'FWADAPTEREAI.CH'
#Include "FINA404.CH" 

/*/{Protheus.doc} FINA404
Funcao de integracao com o adapter EAI para envio de informações dos fornecedores autonomos.
@author	William Matos
@since		17/06/2015
/*/
Function FINA404()
Local oProcesso := Nil
Local bProcess 	:= { |oObj|, FN404EnvioXML(oObj) } 

oProcesso := tNewProcess():New("FINA404",; //Nome da função
									STR0001,; //"Integraçao de Fornecedores Autonomos
									bProcess,; //Bloco de execução
									STR0002,; //Descrição da rotina
									"FINA404",;// Pergunte
									{},; //Informações adicionais
									.T.,; //Se cria um novo painel auxiliar
									5,; //Tamanho do painel
									'',; //"Descrição do painel Auxiliar"
									.T.) //Se cria uma regua de processamento

Return

/*/{Protheus.doc} FN404EnvioXML
Envio do XML com os dados dos fornecedores autonomos.
@author	William Matos
@since		17/06/2015
/*/
Function FN404EnvioXML(oProcess)
Local cQuery 		:= ""
Local cAliasXML 	:= GetNextAlias()
Local lIntFN404 	:= FWHasEAI("FINA404",.T.,.F.,.T.)
Local cLog			:= ""

If lIntFN404 .AND. FN404Cpos()//Integração configurada no EAI

	Pergunte("FINA404", .F. )
	//MV_PAR01 - Data Inicial
	//MV_PAR02 - Data Final
	//MV_PAR03 - Fornecedor Inicialadmin
	//MV_PAR04 - Loja Inicial
	//MV_PAR05 - Fornecedor Final
	//MV_PAR06 - Loja Final
	
	//Monta query.
	cQuery := " SELECT E2_BASEINS, E2_INSS, E2_EMISSAO, E2_VENCTO, E2_FORNECE, E2_LOJA, A2_NOME, A2_CGC, A2_NUMDEP," + CRLF
	cQuery += " E2_PREFIXO, E2_NUM, E2_PARCELA, E2_TIPO, A2_DTNASC, A2_INDRUR, A2_CODNIT, A2_CBO, A2_CATEG, A2_OCORREN, SE2.R_E_C_N_O_" + CRLF
	cQuery += " FROM " + RetSQLName("SE2") + ' SE2 ' + CRLF
	cQuery += " INNER JOIN " + RetSQLName("SA2") + " SA2 ON A2_COD = E2_FORNECE " + CRLF
	cQuery += " AND A2_LOJA = E2_LOJA " + CRLF
	cQuery += " WHERE " + CRLF
	cQuery += " E2_SEFIP = ' ' AND " + CRLF //Apenas registros que não foram integrados.  
	cQuery += " E2_EMISSAO BETWEEN '" + DTOS(MV_PAR01) + "' AND '" + DTOS(MV_PAR02) + "' AND " + CRLF
	cQuery += " E2_FORNECE BETWEEN '"+ MV_PAR03 + "' AND '"+ MV_PAR05 + "' AND " + CRLF
	cQuery += " E2_LOJA    BETWEEN '"+ MV_PAR04 + "' AND '"+ MV_PAR06 + "' AND " + CRLF
	cQuery += " SA2.D_E_L_E_T_ = '' AND SE2.D_E_L_E_T_ = '' "
	cQuery := ChangeQuery(cQuery)
	//
	dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasXML,.T.,.T.)
	dbSelectArea(cAliasXML)
	
	//Processa o XML
	(cAliasXML)->(dbGoTop())
	If (cAliasXML)->( !Eof() )
		cLog := FN040Struct( (cAliasXML) )
		(cAliasXML)->(dbCloseArea())
		FErase((cAliasXML) + GetDbExtension())
	Else
		cLog := STR0004//"Não existem dados para serem processados."
	EndIf	
	//Salva log de processamento do XML.
	If cLog <> "" 
		oProcess:SaveLog( cLog )
	EndIf

Else

oProcess:SaveLog(STR0003 )

EndIf

Return 

/*/{Protheus.doc} FN404EnvioXML
Função que preenche o xml para envio.
@author	William Matos
@since 17/06/2015
@param cAlias - Entidade temporaria com os dados que serão enviados pela mensagem unica
/*/
Function FN040Struct(cAliasXML)
Local cEvent 		:= "UPSERT"
Local cXMLRet		:= ""
Local cXMLCab		:= ""
Local cInternalID	:= ""
Local cCEITomador	:= {}
Local cCGCTomador	:= ""
Local cTpTomador	:= ""
Local cNatService	:= "1" //Urbano
Local cLog			:= ""
Local aResult		:= {}
Local nX			:= 0
(cAliasXML)->(DbGoTop())

//Pesquisa dados na SM0
dbSelectArea("SM0")
If SM0->(dbSeek(cEmpAnt))
	cCEITomador  := SM0->M0_CEI
	cCGCTomador  := SM0->M0_CGC
	cTpTomador   := '0'  //Default como serviço para o segmento.
EndIf
//
cXMLCab := '<BusinessEvent>'
cXMLCab += '	<Entity>ExternalAutonomousPayment</Entity>'
cXMLCab += '	<Event>' + cEvent + '</Event>'
cXMLCab += '</BusinessEvent>'
cXMLCab += '<BusinessContent>'
cXMLCab += 	'<ListOfAutonomous>'
//
(cAliasXML)->(dbGoTop())
While (cAliasXML)->( !Eof() ) .AND. nX <= 50 .AND. Empty(cLog)
	//
	If (cAliasXML)->A2_INDRUR == '0' //Não é Produtor rural.
		cNatService := '1' //Urbano 
	Else
		cNatService := '2' //Rural
	EndIf
	cInternalID := cValToChar((cAliasXML)->E2_PREFIXO) +;
					 cValToChar((cAliasXML)->E2_NUM)     +;
					 cValToChar((cAliasXML)->E2_PARCELA) +;
					 cValToChar((cAliasXML)->E2_TIPO)    +;
					 cValToChar((cAliasXML)->E2_FORNECE) +;
					 cValToChar((cAliasXML)->E2_LOJA)
	//
	cXMLRet +=	'<Autonomous>'
	cXMLRet +=	'<CompanyId>' 						+ AllTrim(cEmpAnt)  	 + '</CompanyId>'
	cXMLRet +=	'<BranchId>'  						+ AllTrim(cFilAnt) 	 + '</BranchId>'
	cXMLRet +=	'<InternalId>'						+ cInternalID 		 + '</InternalId>'
	cXMLRet +='<CompanyInternalId>' 				+ AllTrim(cEmpAnt 	 + "|" + cFilAnt) + '</CompanyInternalId>'
	cXMLRet +=	'<TakerId>'   						+ cCGCTomador 		 + '</TakerId>'
	cXMLRet +=	'<TakerSpecificId>' 					+ cCEITomador 		 + '</TakerSpecificId>'
	cXMLRet +=	'<TakerType>'							+ cTpTomador 			 + '</TakerType>'
	cXMLRet +=	'<AutonomousName>'					+ _NoTags((cAliasXML)->A2_NOME)	+ '</AutonomousName>'
	cXMLRet +=	'<DateOfBirth>'						+ Transform((cAliasXML)->A2_DTNASC,"@R 9999-99-99")			+ '</DateOfBirth>'
	cXMLRet +=	'<AutonomousId>'						+ AllTrim((cAliasXML)->A2_CGC)	+ '</AutonomousId>'
	cXMLRet +=	'<RegistrationNumber>'				+ (cAliasXML)->A2_CODNIT			+ '</RegistrationNumber>'
	cXMLRet +=	'<AutonomousOcupationNationalCode>'+ (cAliasXML)->A2_CBO 			+ '</AutonomousOcupationNationalCode>'
	cXMLRet +=	'<AutonomousCategory>'				+ (cAliasXML)->A2_CATEG 			+ '</AutonomousCategory>'
	cXMLRet +=	'<SefipEventCode>' 					+ (cAliasXML)->A2_OCORREN		+ '</SefipEventCode>'
	cXMLRet +=	'<IssueDate>'	  	  					+ Transform((cAliasXML)->E2_EMISSAO, "@R 9999-99-99") 		+ '</IssueDate>'
	cXMLRet +=	'<DueDate>'		  					+ Transform((cAliasXML)->E2_VENCTO,"@R 9999-99-99" )  		+ '</DueDate>'
	cXMLRet +=	'<InitiationDate>' 					+ Transform((cAliasXML)->E2_EMISSAO,"@R 9999-99-99") 		+ '</InitiationDate>'
	cXMLRet +=	'<ServiceNature>'  					+ _NoTags(cNatService)			+ '</ServiceNature>'
	cXMLRet +=	'<DependentsNumber>'    				+ cValToChar((cAliasXML)->A2_NUMDEP) 	+ '</DependentsNumber>'
	cXMLRet +=	'<IRRFDependentsNumber>'				+ cValToChar((cAliasXML)->A2_NUMDEP) 	+ '</IRRFDependentsNumber>'
	cXMLRet +=	'<PaymentValue>'        				+ cValtoChar(ABS((cAliasXML)->E2_BASEINS))	+ '</PaymentValue>'
	cXMLRet +=	'<INSSValue>'           				+ cValtoChar(ABS((cAliasXML)->E2_INSS))   	+ '</INSSValue>'
	cXMLRet +=	'</Autonomous>'	
	nX++
	(cAliasXML)->(dbSkip())
	If nX == 50
		
		cXMLRet += 	'	</ListOfAutonomous>'
		cXMLRet += 	'</BusinessContent>'
		cXmlRet := EncodeUTF8(cXMLCab + cXmlRet)
		//Envia os dados.
		aResult := FwIntegDef( 'FINA404', EAI_MESSAGE_BUSINESS , TRANS_SEND , cXMLRet ) 
		If !aResult[1]
			cLog := cValToChar(aResult[2])	
		Else
			cXMLRet := ""
			nX 		 := 0 		
		EndIf
						
	EndIf
	//
EndDo

If nX > 0

	cXMLRet += 	'	</ListOfAutonomous>'
	cXMLRet += 	'</BusinessContent>'
	cXmlRet := EncodeUTF8(cXMLCab + cXmlRet)
	//Envia os dados.
	aResult := FwIntegDef( 'FINA404', EAI_MESSAGE_BUSINESS , TRANS_SEND , cXMLRet ) 
	If !aResult[1]
		cLog := cValToChar(aResult[2])	
	Else	
		//Atualizar os registros.
		(cAliasXML)->(dbGoTop())
		While (cAliasXML)->( !Eof() )
			SE2->(dbGoTo((cAliasXML)->R_E_C_N_O_))
			RecLock('SE2',.F.)
			SE2->E2_SEFIP := "X"
			MsUnLock()
			(cAliasXML)->(dbSkip())
		EndDo
	EndIf
EndIf	

Return cLog

/*/{Protheus.doc}IntegDef
Mensagem unica de integração com RM, envio de dados dos fornecedores autonomos.
@param cXml	  Xml passado para a rotina
@param nType 	  Determina se e uma mensagem a ser enviada/recebida ( TRANS_SEND ou TRANS_RECEIVE)
@param cTypeMessage Tipo de mensagem ( EAI_MESSAGE_WHOIS, EAI_MESSAGE_RESPONSE, EAI_MESSAGE_BUSINESS)
@author William Matos
@since  19/06/15
/*/
Static Function IntegDef( cXml, nType, cTypeMessage )  
Local aRet := {}
	
aRet := FINI404( cXml, nType, cTypeMessage )

Return aRet

/*/{Protheus.doc}FN404Cpos
Verifica se todos os campos necessarios estão no ambiente.
@author William Matos
@since  19/06/15
/*/
Function FN404Cpos()
Local lRet	:= .F.

lRet := SA2->(FieldPos("A2_INDRUR")) > 0 .AND.;
		 SA2->(FieldPos("A2_DTNASC")) > 0 .AND.;
		 SA2->(FieldPos("A2_CODNIT")) > 0 .AND.;
		 SA2->(FieldPos("A2_CBO")) 	  > 0 .AND.;
		 SA2->(FieldPos("A2_CATEG"))  > 0 .AND.;
		 SA2->(FieldPos("A2_OCORREN"))> 0 .AND.;
		 SA2->(FieldPos("A2_NUMDEP")) > 0 .AND.;
		 SE2->(FieldPos("E2_SEFIP"))  > 0 	

Return lRet