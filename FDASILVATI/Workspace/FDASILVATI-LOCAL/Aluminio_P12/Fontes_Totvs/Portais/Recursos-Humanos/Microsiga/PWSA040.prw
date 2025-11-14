#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBEX.CH"   
#INCLUDE "PWSA040PRW.CH"


#DEFINE cCodUser "MSALPHA"

/*************************************************************      
* Autor...: Thiago dos Reis                   Data: 06/12/04 *
* Objetivo: Chama pagina principal para inclusao / consulta  *
*			/ verificacao de itens pendentes do plano        *
* Modificado: Juliana Barros				Data: 11/04/05	 *
* Motivo	: Inclusao de texto inicial do objetivo atraves  *
* 			  de parametro									 *
* Este fonte e valido para plano de desenvolvimento e metas  *
**************************************************************/
Web Function PWSA040()

Local cHtml		:= ""                                            
Local oParam	:= ""
Local oMsg		:= ""

WEB EXTENDED INIT cHtml START "InSite"

oParam	:= WSCFGDICTIONARY():NEW()
oMsg	:= WSRHPERSONALDESENVPLAN():NEW()
WsChgURL(@oParam,"CFGDICTIONARY.APW") 
WsChgURL(@oMsg,"RHPERSONALDESENVPLAN.APW") 

HttpPost->cMsg := STR0001 + "<br>" //- Entender e endere&ccedil;ar os pontos levantados durante as avalia&ccedil;&otilde;es de performance do ano anterior;
HttpPost->cMsg += STR0002 + "<br>" //- Garantir auto-conhecimento, desenvolvimento e aprimoramento profissional e pessoal constantes;
HttpPost->cMsg += STR0003 			//"- Formalizar e acompanhar o planejamento individual."

HttpSession->cUser := HttpSession->cParticipantID

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ SESSION PARA VERIFICAR QUAL O TIPO DE TELA QUE SERA MOSTRADA  |
//³ PDP=PLANO DE DESENVOLVIMENTO PESSOAL; PM=PLANO DE METAS		  |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
HttpSession->cTipoPlano := "PDP"

//RESGATA PARAMETRO CONTENDO CODIGO DA MENSAGEM
//SE EM QUALQUER SITUACAO MSG NAUM ESTIVER CADASTRADA OU ESTIVER EM BRANCO, VALE MSG DEFAULT
If oParam:GETPARAM( cCodUser, "MV_MSGPDP" )
	If !Empty(oParam:cGETPARAMRESULT) 
		If oMsg:GETMESSAGE( cCodUser, oParam:cGETPARAMRESULT )
			If !Empty(oMsg:cGETMESSAGERESULT)
				HttpPost->cMsg := StrTran( oMsg:cGETMESSAGERESULT, Chr( 10 ), "<br>" )
			EndIf		
		EndIf
	EndIf
EndIf 


//PARAMETRO QUE VERIFICA SE APROVACAO DE VERSAO PODE FUNCIONAR OU NAO
//SE RETORNO DO PARAMETRO VIER EM BRANCO, FUNCIONA NORMALMENTE A VERSAO
//CASO CONTRARIO, NAO EXISTIRAO APROVACOES DE VERSAO.
If oParam:GETPARAM( cCodUser, "MV_APRVPDP" )
	HttpSession->cAprvPdp := oParam:cGETPARAMRESULT
Else                     
	HttpSession->cAprvPdp := ""
EndIf  
 

cHtml := ExecInPage( "PWSA040" )

WEB EXTENDED END

Return cHtml


/*************************************************************
* Autor...: Juliana Barros                   Data: 07/04/05  *
* Objetivo: Retorna os tipos de objetivos cadastrados        *
*************************************************************/
Web Function PWSA040A()

Local cHtml := ""
Local cTipo	:= ""
Local oObj

WEB EXTENDED INIT cHtml START "InSite"

oObj := WSRHPERSONALDESENVPLAN():New()
WsChgURL(@oObj,"RHPERSONALDESENVPLAN.APW")

HttpSession->MyPlans := ""    
HttpSession->MyTeamPlans := ""
HttpSession->DescrParticipant := ""

If !Empty( HttpSession->cParticipantID )

	HttpSession->cUser := HttpSession->cParticipantID
	
	If HttpSession->cTipoPlano == "PDP"
		cTipo := "1"	//PLANO DE DESENVOLVIMENTO PESSOAL
	Else
		cTipo := "2"	//PLANO DE METAS
	EndIf
	
	//retorna todos os Planos de Desenvolvimento Pessoal do participante
	If oObj:MYOBJECTIVES( cCodUser, HttpSession->cUser, cTipo , "F")  //T=retorna todos - F=retorna somente os nao finalizados
		HttpSession->MyPlans := oObj:oWSMYOBJECTIVESRESULT:oWSOBJECTIVE
	Else
		conout( GetWsCError( 3 ) )
	EndIf

	//retorna todos os Planos de Desenvolvimento Pessoal da equipe	
	If oObj:MYTEAMOBJECTIVES( cCodUser, HttpSession->cUser, cTipo, "2" ) //Cod Usuario, Cod Avaliador, Tipo de Objetivo(1=Plano,2=Meta), Tipo de Status(1=Avaliado,2=Avaliador)
		HttpSession->MyTeamPlans := oObj:oWSMYTEAMOBJECTIVESRESULT:oWSOBJECTIVE
	Else
		conout( GetWsCError( 3 ) )
	EndIf
EndIf  

cHtml := ExecInPage( "PWSA045" )

WEB EXTENDED END

Return cHtml                                                 


/*******************************************************************/
/* Autor...: Thiago dos Reis       			        Data: 08/12/04 */  
/* Objetivo: Retorna os itens RDJ de um Topico RDW de um Plano RDV */
/*******************************************************************/
Web Function PWSA041()

Local cHtml := ""
Local oObj

WEB EXTENDED INIT cHtml START "InSite"

oObj := WSRHPERSONALDESENVPLAN():New()
WsChgURL(@oObj,"RHPERSONALDESENVPLAN.APW")

HttpSession->ItemList 		:= {}
HttpSession->PercentList  	:= ""
HttpSession->RelevanceList	:= ""
HttpSession->CourseList		:= ""
If Empty(HttpSession->TypeCourseList)
	HttpSession->TypeCourseList	:= ""
EndIf

If Empty(HttpGet->cTipoCurso)
	HttpGet->cTipoCurso := ""
EndiF

If !Empty(HttpSession->cUser) .and. !Empty(HttpGet->cCodPlano) .and. !Empty(HttpGet->cCodTopic) .and. !empty(HttpGet->cCodPeriod)
	If oObj:TOPICITENS( cCodUser, HttpGet->cCodPlano, HttpGet->cCodPeriod, HttpSession->cUser, HttpSession->EvaluatorId, HttpSession->PlanVersion, HttpGet->cCodTopic, HttpGet->cTipoCurso )
		HttpSession->ItemList 		:= oObj:oWSTOPICITENSRESULT:oWSITEMLIST:oWSITEM
		HttpSession->PercentList 	:= oObj:oWSTOPICITENSRESULT:oWSPERCENTLIST:oWSALTERNATIVE
		HttpSession->RelevanceList 	:= oObj:oWSTOPICITENSRESULT:oWSRELEVANCELIST:oWSALTERNATIVE
		//SE FOR TELA DE CAPACITACAO OU CERTIFICACAO
		If HttpGet->nTipo == "2" .Or. HttpGet->nTipo == "4"
			//GRAVA LISTA DE CURSOS
			If Empty(HttpGet->cTipoCurso) .And. len(oObj:oWSTOPICITENSRESULT:oWSCOURSELIST:oWSCOURSE) > 0
				HttpSession->CourseList 	:= oObj:oWSTOPICITENSRESULT:oWSCOURSELIST:oWSCOURSE
				HttpSession->TypeCourseList	:= oObj:oWSTOPICITENSRESULT:oWSTYPECOURSELIST:oWSCOURSE
				HttpGet->cTipoCurso := HttpSession->TypeCourseList[1]:cCourseId
			ElseIf Empty(HttpGet->cTipoCurso) //SE NAO FOR RETORNO DE CONSULTA POR TIPO DE CURSO, RETORNA TIPOS DE CURSO
				HttpSession->TypeCourseList	:= oObj:oWSTOPICITENSRESULT:oWSTYPECOURSELIST:oWSCOURSE
			Else                                                                               
				HttpSession->CourseList 	:= oObj:oWSTOPICITENSRESULT:oWSCOURSELIST:oWSCOURSE			
			EndIf
		EndIf
	Else
		HttpSession->_HTMLERRO := { STR0004, GetWsCError( 3 ) , "W_PWSA040.APW" } //"Erro
		Return ExecInPage("PWSAMSG")
	EndIf   
Else
	conout("PWSA041 - Faltando parâmetro de entrada na funcao.")	
EndIf
//varinfo("HttpSession->ItemList",HttpSession->ItemList)
If HttpGet->nTipo == "2"
	cHtml := ExecInPage("PWSA041A")
ElseIf HttpGet->nTipo == "3"
	cHtml := ExecInPage("PWSA041B")
ElseIf HttpGet->nTipo == "4"
	cHtml := ExecInPage("PWSA041C")
Else
	cHtml := ExecInPage("PWSA041")
Endif

WEB EXTENDED END

Return cHtml

/***********************************************************************/
/* Autor...: Thiago dos Reis                        Data: 26/01/05     */
/* Alterado...: Juliana Barros Mariano              Ult Alt.: 05/06/05 */
/* Objetivo: Monta a tela de inclusao de novos Planos para o usuário   */    
/***********************************************************************/
Web Function PWSA042()
Local cHtml	:= ""       
Local cTipo	:= ""
Local oObj

WEB EXTENDED INIT cHtml START "InSite"

oObj := WSRHPERSONALDESENVPLAN():New()
WsChgURL(@oObj,"RHPERSONALDESENVPLAN.APW")         

HttpSession->ListPlan 	:= ""
HttpSession->ListPartic	:= ""
HttpSession->ListPeriod	:= ""

If HttpSession->cTipoPlano == "PDP"
	cTipo := "1"	//PLANO DE DESENVOLVIMENTO PESSOAL
Else
	cTipo := "2"	//PLANO DE METAS
EndIf

If !Empty(HttpSession->cUser)
	If oObj:ShowAllPlans( cCodUser, cTipo ) 
		HttpSession->ListPlan 	:= oObj:oWSSHOWALLPLANSRESULT:oWSOBJ
		If oObj:ShowAllParticipant(cCodUser, HttpSession->cUser) 
			HttpSession->ListPartic	:= oObj:oWSSHOWALLPARTICIPANTRESULT:oWSUSER
			If oObj:ShowAllPeriod(cCodUser)
				HttpSession->ListPeriod	:= oObj:oWSSHOWALLPERIODRESULT:oWSPERIOD
				cHtml := ExecInPage("PWSA044")
			Else
				HttpSession->_HTMLERRO := { STR0004, GetWsCError( 3 ) , "W_PWSA040.APW" }
				cHtml := ExecInPage("PWSAMSG")
			EndIf
		Else
			HttpSession->_HTMLERRO := { STR0004, GetWsCError( 3 ) , "W_PWSA040.APW" }
			cHtml := ExecInPage("PWSAMSG")
		EndIf
	Else
		HttpSession->_HTMLERRO := { STR0004, GetWsCError( 3 ) , "W_PWSA040.APW" }
		cHtml := ExecInPage("PWSAMSG")
	EndIf
Else
	HttpSession->_HTMLERRO := { STR0004, STR0005, "W_PWSA040.APW" } //"Dados enviados para Web Function Inválidos"
	cHtml := ExecInPage("PWSAMSG")
EndIf     

WEB EXTENDED END

Return cHtml          


/***********************************************************************/
/* Autor...: Thiago dos Reis                        Data: 26/01/05     */
/* Objetivo: Executa a Inclusao de novos Planos para o usuário         */    
/***********************************************************************/
Web Function PWSA042A()
Local cHtml   := ""
Local oObj

WEB EXTENDED INIT cHtml START "InSite"

oObj := WSRHPERSONALDESENVPLAN():New()
WsChgURL(@oObj,"RHPERSONALDESENVPLAN.APW")         

If !Empty(HttpSession->cUser) .and. !Empty(HttpPost->Plan) .and. !Empty(HttpPost->Part) .and. !Empty(HttpPost->Period)
	If !oObj:InsertObjetive(cCodUser,HttpSession->cUser,HttpPost->Part,HttpPost->Plan,HttpPost->Period)
		cHtml := "<script>alert('"+GetWsCError( 3 )+"');</script>"		
	EndIf
	
	If HttpSession->cTipoPlano == "PDP" //PLANO DE DESENV PESSOAL
		cHtml += W_PWSA040()
	Else	//PLANO DE METAS
		cHtml += W_PWSA001()
	EndIf
Else
	HttpSession->_HTMLERRO := { STR0004, STR0005, "W_PWSA042A.APW" } //"Dados enviados para Web Function Inválidos"
	Return ExecInPage("PWSAMSG")
EndIf     

WEB EXTENDED END

Return cHtml


/***********************************************************************/
/* Autor...: Thiago dos Reis                        Data: 07/12/04     */
/* Alterado: Juliana Barros                         Data: 03/10/05     */
/* Objetivo: Retorna os topicos de um PDP para o avaliado              */    
/***********************************************************************/
Web Function PWSA043()

Local cHtml := ""
Local oObj	:= ""
Local ni 	:= 0    

WEB EXTENDED INIT cHtml START "InSite"

oObj := WSRHPERSONALDESENVPLAN():New()
WsChgURL(@oObj,"RHPERSONALDESENVPLAN.APW")         

HttpSession->ObjectiveTopics := {}

//Se nao tiver avaliador cadastrado, envia para pagina de cadastro
If Empty(HttpGet->cCodAvaliador) .And. Empty(HttpGet->cParticipant)                                                                              

	//CONSULTA TODOS OS PARTICIPANTES PARA ESCOLHA DE AVALIADOR
	If oObj:SHOWALLPARTICIPANT( cCodUser,HttpSession->cParticipantID )
	    HttpPost->aAvaliador := oObj:oWSSHOWALLPARTICIPANTRESULT:oWSUSER 
		cHtml := ExecInPage( "PWSA040A" )
	Else
		HttpSession->_HTMLERRO := { STR0004, GetWsCError( 3 ), "W_PWSA040A.APW" } //"Erro"
 		cHtml :=  ExecInPage("PWSAMSG")	
	EndIf

Else
	If !Empty(HttpSession->cUser) .and. !Empty(HttpGet->cCodPlano) .and. !Empty(HttpGet->cCodPeriod) .and. (!Empty(HttpGet->cCodAvaliador) .Or. !Empty(HttpGet->cParticipant))
		//atribuicao de Sessoes para o usuário logado
		If Empty(HttpGet->cCodAvaliador) .and. !Empty(HttpGet->cParticipant) 		//indica que e Meu Time
			HttpSession->EvaluatorId 	:= HttpSession->cParticipantID		  		//o Avaliador sera quem esta logado
			HttpSession->cUser 			:= HttpGet->cParticipant			  		//o Avaliado sera eviado por Get
			HttpSession->cAuthor		:= "2"								  		//o Autor sera o Avaliador=2
		ElseIf !Empty(HttpGet->cCodAvaliador) .and. Empty(HttpGet->cParticipant) 	//indica que e Meus Planos
			HttpSession->EvaluatorId 	:= HttpGet->cCodAvaliador					//o Avaliador sera enviado por Get
			HttpSession->cUser 			:= HttpSession->cParticipantID				//o Avaliado sera quem esta logado
			HttpSession->cAuthor		:= "1"										//o Autor sera o Avaliado=1
		Else
			HttpSession->_HTMLERRO := { STR0004, STR0006, "W_PWSA040.APW" } //"Erro inesperado favor contactar o suporte"
			Return ExecInPage("PWSAMSG")
		Endif
	
		If oObj:ObjectiveTopics(cCodUser, HttpGet->cCodPlano, HttpGet->cCodPeriod, HttpSession->cUser, HttpSession->EvaluatorId)
			HttpSession->DescrObjective		:= oObj:oWSOBJECTIVETOPICSRESULT:cDESCROBJECTIVIES
			HttpSession->PermissonStatus	:= oObj:oWSOBJECTIVETOPICSRESULT:cSTATUS
			Httpsession->PeriodDescr		:= oObj:oWSOBJECTIVETOPICSRESULT:cPERIODDESCR
			HttpSession->PeriodDtIni		:= oObj:oWSOBJECTIVETOPICSRESULT:dPERIODDTINI
			HttpSession->PeriodDtFin		:= oObj:oWSOBJECTIVETOPICSRESULT:dPERIODDTFIN		
			HttpSession->ParticipantName  	:= oObj:oWSOBJECTIVETOPICSRESULT:cNAMEAVALIADO
			HttpSession->EvaluatorName		:= oObj:oWSOBJECTIVETOPICSRESULT:cNAMEAVALIADOR		
			HttpSession->DescrParticipant	:= oObj:oWSOBJECTIVETOPICSRESULT:cDESCRPARTICIPANT
			HttpSession->PlanVersion		:= oObj:oWSOBJECTIVETOPICSRESULT:cPlanVersion
			HttpSession->PermissionFinal	:= oObj:oWSOBJECTIVETOPICSRESULT:lPERMISSIONFINAL
			HttpSession->PlanRevision		:= oObj:oWSOBJECTIVETOPICSRESULT:oWSPLANREVISION:cSTRING
			HttpPost->UltAprovacao			:= oObj:oWSOBJECTIVETOPICSRESULT:dLASTAPPROVE
			HttpPost->UltAlteracao			:= oObj:oWSOBJECTIVETOPICSRESULT:dLASTUPDATE		
		
			for nI := 1 to len(oObj:oWSOBJECTIVETOPICSRESULT:oWSSUBPLAN:oWSSUBPLANS)
				aadd(HttpSession->ObjectiveTopics, {oObj:oWSOBJECTIVETOPICSRESULT:oWSSUBPLAN:oWSSUBPLANS[nI]:cDESCRITEM, oObj:oWSOBJECTIVETOPICSRESULT:oWSSUBPLAN:oWSSUBPLANS[nI]:cITEMID, oObj:oWSOBJECTIVETOPICSRESULT:oWSSUBPLAN:oWSSUBPLANS[nI]:cPANID, oObj:oWSOBJECTIVETOPICSRESULT:oWSSUBPLAN:oWSSUBPLANS[nI]:cTIPOITEM, oObj:oWSOBJECTIVETOPICSRESULT:oWSSUBPLAN:oWSSUBPLANS[nI]:cTPCURSO, oObj:oWSOBJECTIVETOPICSRESULT:oWSSUBPLAN:oWSSUBPLANS[nI]:cPANSTATUS })	
			next                      
		Else
			conout( GetWsCError( 3 ) )
		EndIf
	
		cHtml := H_PWSA043()
	Else
		HttpSession->_HTMLERRO := { STR0004, STR0007, "W_PWSA040.APW" } //"Dados Inválidos"
		Return ExecInPage("PWSAMSG")
	EndIf     
EndIf


WEB EXTENDED END

Return cHtml



/*************************************************************/
/* Autor...: Juliana Barros          		  Data: 03/10/05 */
/* Objetivo: Incluir o avaliador     				         */
/*************************************************************/
Web Function PWSA043A()

Local cHtml := ""
Local oObj	:= ""

WEB EXTENDED INIT cHtml START "InSite"

	oObj := WSRHPERFORMANCEEVALUATE():New()
	WsChgURL(@oObj,"RHPERFORMANCEEVALUATE.APW")

	If oObj:setEvaluator( cCodUser, HttpSession->cParticipantId, HttpPost->cAvaliador, , HttpGet->cCodPlano, HttpGet->cCodPeriod )
	
		HttpGet->cCodAvaliador := HttpPost->cAvaliador
	
		cHtml += W_PWSA043()
	Else
		HttpSession->_HTMLERRO := { STR0004, GetWsCError( 3 ), "W_PWSA040A.APW" }
		Return ExecInPage("PWSAMSG" )
	EndIf
			
WEB EXTENDED END

Return cHtml



/***********************************************************************/
/* Autor...: Thiago dos Reis             			Data: 22/12/04     */
/* Objetivo: Libera o plano para o outro usuário					   */
/***********************************************************************/
Web Function PWSA044()

Local cHtml := ""
Local oObj

WEB EXTENDED INIT cHtml START "InSite"

oObj := WSRHPERSONALDESENVPLAN():New()
WsChgURL(@oObj,"RHPERSONALDESENVPLAN.APW")  

If oObj:SetStatus( cCodUser, HttpGet->cCodPlano, HttpGet->cCodPeriod, HttpSession->cUser, HttpSession->EvaluatorId, HttpSession->PlanVersion, HttpPost->Status)
	cHtml := "<script>alert('" + STR0008 + "!');</script>" //Plano liberado com sucesso
Else
	cHtml := "<script>alert('" + STR0009 + "');</script>" //Erro! Plano não foi liberado.
EndIf
conout( GetWsCError( 3 ) )
cHtml += W_PWSA040A()

WEB EXTENDED END

Return cHtml       

/*************************************************************/
/* Autor...: Thiago dos Reis       			  Data: 14/12/04 */
/* Objetivo: Inclui / Altera item do objetivo do participante*/       
/*************************************************************/
Web Function PWSA045()

Local cHtml := ""
Local oObj	:= nil

WEB EXTENDED INIT cHtml START "InSite"

oObj := WSRHPERSONALDESENVPLAN():New()
WsChgURL(@oObj,"RHPERSONALDESENVPLAN.APW")

//DATA INICIAL NAO PODE SER MAIOR QUE A DATA FINAL
If val(DToS(CToD(HttpPost->dDataInicial))) > val(DToS(CToD(HttpPost->dDataFinal)))
	HttpPost->cScript := "<script>alert('" + STR0010 + ".');" +;
						"</script>"      //Data Inicial não pode ser maior que data Final

	//GRAVA VARIAVEIS NECESSARIAS PARA A PARA A FUNCAO 41()
	HttpGet->cCodPlano := HttpPost->cCodPlano                    
	HttpGet->cCodTopic := HttpPost->cCodTopic 
	HttpGet->cCodPeriod := HttpPost->cCodPeriod
	HttpGet->nTipo 		:= HttpPost->nTipo
	
	Return W_PWSA041()
EndIf                 

oObj:oWSLISTOFITEMPROP := RHPERSONALDESENVPLAN_ITEMPROPRETIES():New()

oObj:oWSLISTOFITEMPROP:cChange				:= HttpPost->cAlterar   // .T. = altera / .F. = inclui
oObj:oWSLISTOFITEMPROP:cObjectiveId			:= HttpPost->cCodPlano
oObj:oWSLISTOFITEMPROP:cEvaluatedId			:= HttpSession->cUser
oObj:oWSLISTOFITEMPROP:cEVALUATORID 		:= HttpSession->EvaluatorId
oObj:oWSLISTOFITEMPROP:cStatus      		:= HttpPost->cStatus
oObj:oWSLISTOFITEMPROP:cPeriod      		:= HttpPost->cCodPeriod
oObj:oWSLISTOFITEMPROP:dInitialDate 		:= ctod(HttpPost->dDataInicial)
oObj:oWSLISTOFITEMPROP:dFinalDate   		:= ctod(HttpPost->dDataFinal)
oObj:oWSLISTOFITEMPROP:cRelevance   		:= HttpSession->RelevanceList[1]:CESCALEID
oObj:oWSLISTOFITEMPROP:cRelevanceItem		:= HttpPost->cbRelevancia
oObj:oWSLISTOFITEMPROP:cAchieveScale 		:= HttpSession->PercentList[1]:CESCALEID
oObj:oWSLISTOFITEMPROP:cAchieveScaleItem 	:= HttpPost->cbAtingido
oObj:oWSLISTOFITEMPROP:cItem 				:= HttpPost->cItem
oObj:oWSLISTOFITEMPROP:cSubPlanID 			:= HttpPost->cCodTopic
oObj:oWSLISTOFITEMPROP:cAuthor				:= HttpSession->cAuthor
oObj:oWSLISTOFITEMPROP:cItemPlanVersion	    := HttpSession->PlanVersion

If !Empty(HttpGet->dDatItm)
	oObj:oWSLISTOFITEMPROP:dItemDate := ctod(HttpGet->dDatItm)
Else
	oObj:oWSLISTOFITEMPROP:dItemDate := date()
EndIf

oObj:oWSLISTOFITEMPROP:cObservation := httpPost->cMeta

If !Empty(HttpPost->cbCurso)
	oObj:oWSLISTOFITEMPROP:cTypeCourseId 	:= HttpPost->cbTpCurso
	oObj:oWSLISTOFITEMPROP:cCourseId 		:= HttpPost->cbCurso
EndIf
If !Empty(HttpPost->valor) 
	oObj:oWSLISTOFITEMPROP:cCourseValue		:= replace(HttpPost->valor,".","")
EndIf	
If !Empty(HttpPost->duracao)
	oObj:oWSLISTOFITEMPROP:nCourseDuration	:= val(AllTrim(strTran(HttpPost->duracao,":",".")))
EndIf

If oObj:INSERTUPDATEITEM( cCodUser, oObj:oWSLISTOFITEMPROP )
	//VERSAO PODE SER DIFERENTE POR CAUSA DA TROCA DE 1.0 PARA 1.01 NA ALTERACAO POR EXEMPLO
	HttpSession->PlanVersion := oObj:cINSERTUPDATEITEMRESULT            
	
	HttpGet->cCodPlano	:= HttpPost->cCodPlano
	HttpGet->cCodTopic 	:= HttpPost->cCodTopic
	HttpGet->cCodPeriod	:= HttpPost->cCodPeriod
	HttpGet->nTipo		:= HttpPost->nTipo
	HttpGet->cAct		:= HttpPost->cAct
  	cHtml :=  W_PWSA041()
Else
	Return PWSHTMLALERT( "", IIf( HttpSession->cTipoPlano == "PDP", STR0011, STR0012 ), STR0013, "W_PWSA041.APW" ) //"Erro na gravação!"
EndIf

WEB EXTENDED END

Return cHtml

/*************************************************************/
/* Autor...: Thiago dos Reis     			  Data: 18/01/05 */
/* Objetivo: Aprovar Objetivo e apagar versoes intermediárias*/
/*************************************************************/
Web Function PWSA046()
Local cHtml := ""

WEB EXTENDED INIT cHtml START "InSite"

oObj := WSRHPERSONALDESENVPLAN():New()
WsChgURL(@oObj,"RHPERSONALDESENVPLAN.APW")

//UserCode,ObjID,PeriodID,ParticipantId,EvaluatorId,PlanVersion
If oObj:AproveObjetive( cCodUser, HttpGet->cCodPlano, HttpGet->cCodPeriod, HttpSession->cUser, HttpSession->EvaluatorId, HttpSession->PlanVersion, HttpGet->cAct )
	cHtml := "<script>alert('" + STR0014 + " "	//Plano
	If HttpGet->cAct == "3"
		cHtml += STR0015	//"Finalizado"
	Else
		cHtml += STR0016	//"Aprovado"	
	EndIf   
	cHtml += " " + STR0017 + "!');</script>" //com sucesso
Else
	conout( GetWsCError( 3 ) )
	cHtml := "<script>alert('" + STR0018 + " "
	If HttpGet->cAct == "3"
		cHtml += STR0015	//"Finalizado"
	Else
		cHtml += STR0016	//"Aprovado"	
	EndIf
	cHtml += ".');</script>"
EndIf

If HttpSession->cTipoPlano == "PDP"
	cHtml += W_PWSA040()
Else
	cHtml += W_PWSA001()
EndIf
	
		
WEB EXTENDED END
Return cHtml

/*************************************************************/
/* Autor...: Thiago dos Reis       			  Data: 20/12/04 */
/* Objetivo: Exclui item do objetivo do participante         */
/*************************************************************/
Web Function PWSA047()

Local cHtml := ""
Local oObj

WEB EXTENDED INIT cHtml START "InSite"

oObj := WSRHPERSONALDESENVPLAN():New()
WsChgURL(@oObj,"RHPERSONALDESENVPLAN.APW")
oObj:oWSLISTOFITEMPROP := RHPERSONALDESENVPLAN_ITEMPROPRETIES():New()

oObj:oWSLISTOFITEMPROP:cObjectiveId			:= HttpGet->cCodPlano
oObj:oWSLISTOFITEMPROP:cPeriod      		:= HttpGet->cCodPeriod
oObj:oWSLISTOFITEMPROP:cEvaluatedId			:= HttpSession->cUser
oObj:oWSLISTOFITEMPROP:cEvaluatorId 		:= HttpSession->EvaluatorId
oObj:oWSLISTOFITEMPROP:cITEM 				:= HttpGet->cItem
oObj:oWSLISTOFITEMPROP:cSubPlanID 			:= HttpGet->cCodTopic
oObj:oWSLISTOFITEMPROP:cStatus      		:= HttpGet->cStatus
oObj:oWSLISTOFITEMPROP:cItemPlanVersion		:= HttpSession->PlanVersion

If !oObj:DELETEITEM( cCodUser, oObj:oWSLISTOFITEMPROP )  
	conout( GetWsCError( 3 ) )
EndIf

cHtml :=  W_PWSA041()	

WEB EXTENDED END

Return cHtml

/*************************************************************/
/* Autor...: Thiago dos Reis         		  Data: 20/12/04 */
/* Objetivo: Pop Up para selecionar o avaliador              */
/*************************************************************/
Web Function PWSA048()
Local cHtml := ""
Local cNome := ""

WEB EXTENDED INIT cHtml START "InSite"

oObj := WSRHPERFORMANCEEVALUATE():New()
WsChgURL(@oObj,"RHPERFORMANCEEVALUATE.APW")
		
if empty(HttpPost->cNome)
	cNome := "" 
else
	cNome := HttpPost->cNome
endif

If oObj:brwEvaluator( cCodUser, cNome )
	httpPost->aAvaliadores 	:= 	oObj:oWSBRWEVALUATORRESULT:OWSEVALUATORS  
	cHtml := H_PWSAPDPopAval()
Else
	HttpSession->_HTMLERRO := { STR0004, GetWsCError( 3 ), "W_PWSA040.APW" }
 	Return ExecInPage("PWSAMSG" )
EndIf
		
WEB EXTENDED END

Return cHtml

/*************************************************************/
/* Autor...: Thiago dos Reis         		  Data: 20/12/04 */
/* Objetivo: Alterar o avaliador     				         */
/*************************************************************/
Web Function PWSA049()
Local cHtml := ""

WEB EXTENDED INIT cHtml START "InSite"

oObj := WSRHPERFORMANCEEVALUATE():New()
WsChgURL(@oObj,"RHPERFORMANCEEVALUATE.APW")

If oObj:setEvaluator( cCodUser, HttpSession->cUser, HttpGet->cAvaliador, HttpSession->EvaluatorId, HttpGet->cCodPlano, HttpGet->cCodPeriod )
	HttpSession->EvaluatorName	:= HttpGet->cNomeAvaliador
	HttpSession->EvaluatorId	:= HttpGet->cAvaliador

	HttpGet->cCodAvaliador := HttpGet->cAvaliador
	cHtml := "<script>alert('" + STR0019 + "!');</script>" //Avaliador alterado com sucesso
	cHtml += W_PWSA043()
Else
	HttpSession->_HTMLERRO := { STR0004, GetWsCError( 3 ), "W_PWSA040.APW" }
	Return ExecInPage("PWSAMSG" )
EndIf
		
WEB EXTENDED END
Return cHtml

/*************************************************************/
/* Autor...: Thiago dos Reis     			  Data: 21/12/04 */
/* Objetivo: Alterar a descricao do papel do participante    */
/* em um determinado objetivo       				         */
/*************************************************************/
Web Function PWSA04A()
Local cHtml := ""

WEB EXTENDED INIT cHtml START "InSite"

oObj := WSRHPERSONALDESENVPLAN():New()
WsChgURL(@oObj,"RHPERSONALDESENVPLAN.APW")

If oObj:SETUSEROBJPAPER( cCodUser, HttpGet->cCodPlano, HttpGet->cCodPeriod, HttpSession->EvaluatorId, HttpSession->cUser, HttpPost->cDescr )
	If HttpSession->cAuthor == "1" //AVALIADO
		HttpGet->cCodAvaliador	:= HttpSession->EvaluatorId
	ElseIf HttpSession->cAuthor == "2" //AVALIADOR
		HttpGet->cParticipant	:= HttpSession->cUser
	EndIf
	cHtml := "<script>alert('" + STR0020 + "!');</script>" //Descrição gravada com sucesso
	cHtml += W_PWSA043()
Else
	HttpSession->_HTMLERRO := { STR0004, GetWsCError( 3 ), "W_PWSA040.APW" }
	Return ExecInPage("PWSAMSG")
EndIf
		
WEB EXTENDED END
Return cHtml

/*************************************************************/
/* Autor...: Thiago dos Reis     			  Data: 11/01/05 */
/* Objetivo: Aprova ou Reprova um item 						 */
/* em um determinado objetivo       				         */
/*************************************************************/
Web Function PWSA04B()
Local cHtml := "" 
Local nz := 0
Local lResult := .F.

WEB EXTENDED INIT cHtml START "InSite"

oObj := WSRHPERSONALDESENVPLAN():New()
WsChgURL(@oObj,"RHPERSONALDESENVPLAN.APW")

For nz := 1 to Len(HttpPost->aPost) //o comando HttpPost->aPost retorna um array de todos os inputs postados
	If Substr( HttpPost->aPost[nz], 1, 3 ) == "CHK"
		If !oObj:ApproveFailItem( cCodUser, HttpPost->cCodPlano, HttpPost->cCodPeriod, HttpSession->cUser, HttpSession->EvaluatorId, HttpSession->PlanVersion, HttpPost->cCodTopic, &("HttpPost->"+HttpPost->aPost[nz]), HttpSession->cAuthor, HttpPost->cStatus )
			HttpSession->_HTMLERRO := { STR0004, GetWsCError( 3 ), "W_PWSA04B.APW" }
			Return ExecInPage("PWSAMSG")
		EndIf
	EndIf
next

HttpGet->cCodPlano	:= HttpPost->cCodPlano
HttpGet->cCodTopic 	:= HttpPost->cCodTopic
HttpGet->cCodPeriod	:= HttpPost->cCodPeriod
HttpGet->nTipo		:= HttpPost->nTipo
HttpGet->cAct		:= HttpPost->cAct
cHtml :=  W_PWSA041()	

		
WEB EXTENDED END
Return cHtml

/*************************************************************/
/* Autor...: Thiago dos Reis     			  Data: 11/01/05 */
/* Objetivo: Lista todas as versoes do historico 			 */
/*************************************************************/
Web Function PWSA04C()
Local cHtml 	:= ""
Local cVersao 	:= ""
Local cAval 	:= ""
Local cPart		:= ""
Local cPlan 	:= ""
Local cPeri 	:= "" 
Local cType		:= ""
Local oObj		:= ""
Local oObj1		:= ""

WEB EXTENDED INIT cHtml START "InSite"

oObj := WSRHPERSONALDESENVPLAN():New()
oObj1 := WSRHPERSONALDESENVPLAN():New()
WsChgURL(@oObj,"RHPERSONALDESENVPLAN.APW")
WsChgURL(@oObj1,"RHPERSONALDESENVPLAN.APW")

HttpSession->HistVersion	:= {}
HttpSession->HistTopicItens	:= {} 
HttpSession->HistMyPlans	:= {}
HttpSession->HistMyEquipPlans	:= {}
		
If !Empty(HttpGet->cCodPlano)
	cPlan := HttpGet->cCodPlano
EndIf
If !Empty(HttpGet->cCodPeriod)
	cPeri := HttpGet->cCodPeriod
EndIf
If !Empty(HttpGet->cCodVersao)
	cVersao := HttpGet->cCodVersao
EndIf
If !Empty(HttpGet->cTipo)
	cType := HttpGet->cTipo
EndIf

If Empty(HttpGet->cParticipant) .and. !Empty(HttpGet->cCodAvaliador) //Meus Planos Correntes
	cAval := HttpGet->cCodAvaliador
	cPart := HttpSession->cParticipantID
ElseIf Empty(HttpGet->cCodAvaliador) .and. !Empty(HttpGet->cParticipant) //Planos Correntes da Minha equipe 
	cAval := HttpSession->cParticipantID
	cPart := HttpGet->cParticipant
EndIf


If !Empty(cType)
	//CONSULTA MEU PLANO
	If oObj:ShowHistory( cCodUser, cType, cPlan, cPeri, HttpSession->cParticipantID, cAval, cVersao ) //UserCode,TypeId,ObjID,PeriodID,ParticipantId,EvaluatorId,PlanVersion
		HttpSession->HistMyPlans	:= oObj:oWSSHOWHISTORYRESULT:oWSLISTOFOBJECTIVE:oWSOBJECTIVE
	EndIf
	
	//CONSULTA PLANO DE MINHA EQUIPE
	If oObj1:ShowHistory( cCodUser, cType, cPlan, cPeri, cPart, HttpSession->cParticipantID, cVersao ) //UserCode,TypeId,ObjID,PeriodID,ParticipantId,EvaluatorId,PlanVersion	
		HttpSession->HistMyEquipPlans	:= oObj1:oWSSHOWHISTORYRESULT:oWSLISTOFOBJECTIVE:oWSOBJECTIVE
	EndIf                                                                           
	cHtml := H_PWSA040PopHist()	
Else
	If oObj:ShowHistory( cCodUser, cType, cPlan, cPeri, cPart, cAval, cVersao ) //UserCode,TypeId,ObjID,PeriodID,ParticipantId,EvaluatorId,PlanVersion
		HttpSession->HistVersion	:= oObj:oWSSHOWHISTORYRESULT:oWSHISTVERSION:nFLOAT
		HttpSession->HistTopicItens	:= oObj:oWSSHOWHISTORYRESULT:oWSHISTSUBPLANS:oWSSUBPLANS
		cHtml := H_PWSA04PopHist()
	EndIf
EndIf



WEB EXTENDED END
Return cHtml



/*************************************************************      
* Autor...: Juliana Barros                    Data: 29/04/05 *
* Objetivo: Chama pagina com desenho do processo do plano    *
**************************************************************/
Web Function PWSA040PROC()

Local cHtml		:= ""                                            

WEB EXTENDED INIT cHtml START "InSite"

cHtml := ExecInPage("PWSA046")

WEB EXTENDED END            

Return cHtml