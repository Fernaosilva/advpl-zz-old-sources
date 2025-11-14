#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBEX.CH"  
#INCLUDE "PWSA220.CH"
/*******************************************************************
* Funcao: PWSA220
* Treinamentos
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Uso       ³ RH/Portais                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Atualizacoes sofridas desde a Construcao Inicial.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Analista     ³ Data   ³Chamado:        ³  	Motivo da Alteracao         ³±± 
±±³Marcelo Faria |17/06/11|	SCYE93		   |Padronizacao do serviço de soli-³±±
±±³              |        |			       |citacao de treinamento, como    ³±±
±±³              |        |         	   |outros serviços de solicitacao  ³±±
±±³              |        |                |disponibilizados no Portal.     ³±±
±±³Allyson M     |25/03/14|TPBAFB          |-Ajusta na busca do superior do ³±±
±±³              |        |                |funcionario p/ aprovacao de     ³±±
±±³              |        |                |reserva de treinamento.         ³±±
±±³              |        |                |-Ajuste na aprovacao da solici- ³±±
±±³              |        |                |tacao p/ respeitar a hierarquia ³±±
±±³              |        |                |corretamente         			³±±
±±³              |        |                |-Ajuste na reprovacao da solici-³±±
±±³              |        |                |tacao p/ respeitar a hierarquia ³±±
±±³              |        |                |corretamente         			³±±
±±³              ³        ³                ³-Ajuste p/ aprovacao de solici- ³±±
±±³              ³        ³                ³tacao respeitar a qtde de niveis³±±
±±³              ³        ³                ³de fluxo de aprovacao.   		  ³±±
±±³Emerson Campos|09/07/14|	TPWQVJ		    |Interesse em treinamento        ³±±
±±³Renan Borges  ³30/04/15³TSAHW4          ³Ajuste para verificar se compat.³±±
±±³              ³        ³                ³referente ao índice na AI8 foi  ³±±
±±³              ³        ³                ³executado.                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Web Function PWSA220()
	Local cHtml   	:= ""
	HttpSession->FilterField    := ""
	HttpSession->FilterValue    := ""
	HttpSession->FilterField2   := ""
	HttpSession->FilterValue2   := ""
		
	WEB EXTENDED INIT cHtml START "InSite"	
	
		oObj := WSRHCURRICULUM():New()
		WsChgURL(@oObj,"RHCURRICULUM.APW") 
		
		oObj:ValidFieldPos("RA1", "RA1_QTDMIN")
		If !oObj:LVALIDFIELDPOSRESULT			
			RHALERT( PWSGetWSError(), STR0008, STR0009, "W_PWSA00C.APW" )	//"Atenção"###"Campo RA1_QTDMIN inexistente, favor aplicar o compatibilizador: <br> SIGATRM - 07-Novo Parametro MV_INTTREI e campos RA1_QTDMIN e RA3_MEMINT para interesse em treinamento"
			//HttpSession->_HTMLERRO := { "Erro", PWSGetWSError(), "W_PWSA00C.APW" }
			//Return ExecInPage("PWSAMSG" )
		ElseIf HTTPSession->lExecCompat		
			RHALERT( "", STR0008, STR0010, "W_PWSA00C.APW" )	//"Atenção"###"Contate o administrador para aplicar o compatibilizador 05 - Criação do índice de rotina na tabela AI8 do compatibilizador do módulo SIGATCF."
		Else			              
			HttpSession->cTypeRequest 	:= "A"		// Treinamentos
			HttpGet->titulo           	:= STR0002 	//"Solicitacao de Transferencia"
			HttpSession->aStructure	   	:= {}
			HttpSession->cHierarquia	:= ""
			
			fGetInfRotina("W_PWSA220.APW")
			GetMat()								//Pega a Matricula e a filial do participante logado
	
			cHtml := ExecInPage("PWSA120A") 
		EndIf
	WEB EXTENDED END
Return cHtml

/*******************************************************************
* Funcao: PWSA221
* Carrega treinamentos
********************************************************************/
Web Function PWSA221()
	Local cHtml   	:= ""
	Local oWSTraining
	Private nCurrentPage
	Private nPageTotal
	Private aOtherTrainings := {}
	Private nCurrentPg
	Private nPgTotal
	Private cIndice       := ""
	Private lOtherTrainings	:= .F. 

	HttpCTType("text/html; charset=ISO-8859-1")	
	
	WEB EXTENDED INIT cHtml START "InSite"
	 	Default HttpGet->Page           := "1"
		Default HttpGet->FilterField    := ""
		Default HttpGet->FilterValue    := ""
		Default HttpGet->FilterField2   := ""
		Default HttpGet->FilterValue2   := ""
	 	nCurrentPage := Val(HttpGet->Page)
	 	
	 	//Controla o filtro dos treinamentos
	 	If (HttpSession->FilterField <> HttpGet->FilterField .OR. HttpSession->FilterValue <> HttpGet->FilterValue) .AND. HttpGet->cFilFie2 <> Nil 
	 		HttpSession->FilterField 	:= HttpGet->FilterField
	 		HttpSession->FilterValue 	:= HttpGet->FilterValue
	 	Else	 	
		 	//Controla o filtro dos treinamentos fechados
		 	If ValType(HttpGet->FilterField2) <> 'U' .AND. (HttpSession->FilterField2 <> HttpGet->FilterField2 .OR. HttpSession->FilterValue2 <> HttpGet->FilterValue2)
		 		HttpSession->FilterField2 	:= HttpGet->FilterField2
		 		HttpSession->FilterValue2 	:= HttpGet->FilterValue2
		 	EndIf
		 	
		 	If !Empty(HttpGet->cFilVal)
		 		HttpSession->FilterField  	:= HttpGet->cFilFie
		 		HttpSession->FilterValue  	:= HttpGet->cFilVal
		 	EndIf
		EndIf	
		
		If ! ValType(HttpGet->cFilVal2) <>'U' 
			If ! Empty(HttpGet->cFilVal2)				 		
	 			HttpSession->FilterField2  	:= HttpGet->cFilFie2
	 			HttpSession->FilterValue2  	:= HttpGet->cFilVal2
	 		EndIf
	 	EndIf
	 	
	 	Default HttpGet->OutPage           := "1"
	 	nCurrentPg := Val(HttpGet->OutPage)
	 	
		oWSTraining := WSRHTrainings():New()
		WsChgURL(@oWSTraining, "RHTRAININGS.APW")
		cIndice						:= HttpGet->nIndice
   		HttpSession->DadosFunc 		:= HttpSession->aStructure[val(HttpGet->nIndice)]
		oWSTraining:cBranch	 		:= HttpSession->DadosFunc:cEmployeeFilial
		oWSTraining:cFilterField		:= HttpSession->FilterField
		oWSTraining:cFilterValue		:= HttpSession->FilterValue	
		oWSTraining:nPage		 		:= nCurrentPage
		If oWSTraining:BrowseTrainings()
			aTrainings 	:= oWSTraining:oWSBrowseTrainingsResult:oWSListOfTrainings:oWSDataTrainings
			nPageTotal	:= oWSTraining:OWSBROWSETRAININGSRESULT:NPAGESTOTAL
				
			oWSTraining:nPage		 		:= nCurrentPg
			//Busca outros treinamentos
			oWSTraining:cFilterField		:= HttpSession->FilterField2
			oWSTraining:cFilterValue		:= HttpSession->FilterValue2
			oWSTraining:cRegistration	:= HttpSession->DadosFunc:cRegistration
			
			If oWSTraining:OtherTrainings()
				aOtherTrainings 	:= oWSTraining:oWSOtherTrainingsResult:oWSListOfTrainings:oWSDataTrainings
				nPgTotal			:= oWSTraining:oWSOtherTrainingsResult:nPagesTotal
				lOtherTrainings	:= oWSTraining:oWSOtherTrainingsResult:lParameterMVINTTREI
			Else
				HttpSession->_HTMLERRO := { "Erro", PWSGetWSError(), "W_PWSA000.APW" }
				Return ExecInPage("PWSAMSG" )
			EndIf
		Else
			HttpSession->_HTMLERRO := { "Erro", PWSGetWSError(), "W_PWSA000.APW" }
			Return ExecInPage("PWSAMSG" )
		EndIf

		cHtml := ExecInPage( "PWSA221" )	
	WEB EXTENDED END
Return cHtml


/*******************************************************************
* Funcao: PWSA221a
* Busca dados do treinamento
********************************************************************/
Web Function PWSA221a()
	Local cHtml   	:= ""
	Local oWSTraining
	Private oTraining
	Private aDisciplines := {}
	Private nCurrentPage
	Private nPageTotal

	HttpCTType("text/html; charset=ISO-8859-1")	
	
	WEB EXTENDED INIT cHtml START "InSite"
		oWSTraining := WSRHTrainings():New()
		WsChgURL(@oWSTraining, "RHTRAININGS.APW")
		
		If (HttpGet->nOperacao == "1")
	   		HttpSession->DadosFunc 		:= HttpSession->aStructure[val(HttpGet->nIndice)]

			oWSTraining:cBranch	 		:= HttpSession->DadosFunc:cEmployeeFilial
			oWSTraining:cRegistration	:= HttpSession->DadosFunc:cRegistration
			oWSTraining:cCalendarCode	:= HttpGet->CalendarCode
			oWSTraining:cCourseCode		:= HttpGet->CourseCode
			oWSTraining:cCourseClass	:= HttpGet->CourseClass	
			If oWSTraining:GetTraining()
				oTraining 	:= oWSTraining:oWSGetTrainingResult
			Else
				HttpSession->_HTMLERRO := {"Erro", PWSGetWSError(), "W_PWSA220.APW"}
				Return ExecInPage("PWSAMSG" )
			EndIf

			oWSDiscipline := WSRHTrainings():New()
			WsChgURL(@oWSDiscipline, "RHTRAININGS.APW")
			oWSDiscipline:cBranch	 	:= HttpSession->DadosFunc:cEmployeeFilial
			oWSDiscipline:cCourseCode	:= HttpGet->CourseCode
			If oWSDiscipline:GetDiscipline()
				aDisciplines := oWSDiscipline:oWSGetDisciplineResult:oWSListOfDisciplines:oWSDataDisciplines
			Else
				HttpSession->_HTMLERRO := { "Erro", PWSGetWSError(), "W_PWSA000.APW" }
				Return ExecInPage("PWSAMSG" )
			EndIf
		EndIf
		
		if (HttpGet->nOperacao == "3" .or. HttpGet->nOperacao == "4")
			fGetInfRotina("W_PWSA220.APW")
			oRequest					:= HttpSession->oRequests[val(HttpGet->nIndiceSolic)]

			oWSTraining:cBranch	 		:= HttpSession->aUser[2]
			oWSTraining:cRegistration	:= ''
			oWSTraining:cCalendarCode	:= PegaValores(oRequest, "RA3_CALEND")
			oWSTraining:cCourseCode		:= PegaValores(oRequest, "RA3_CURSO")
			oWSTraining:cCourseClass	:= PegaValores(oRequest, "RA3_TURMA")	
	
			If oWSTraining:GetTraining()
				oTraining 	:= oWSTraining:oWSGetTrainingResult
			Else
				HttpSession->_HTMLERRO := {"Erro", PWSGetWSError(), "W_PWSA220.APW"}
				Return ExecInPage("PWSAMSG" )
			EndIf				
	
	   	Endif	

	   	cHtml := ExecInPage("PWSA223")	
	
	WEB EXTENDED END
Return cHtml

/*******************************************************************
* Funcao: PWSA221b
* Interesse por treinamento
********************************************************************/
Web Function PWSA221b()
	Local cHtml   		:= ""
	Local oWSTraining
	Private oTraining
	Private aDisciplines := {}
	Private nCurrentPage
	Private nPageTotal
	Private lHasRequest	:= .T.

	HttpCTType("text/html; charset=ISO-8859-1")	
	
	WEB EXTENDED INIT cHtml START "InSite"
		oWSRequest := WSRHREQUEST():New()
		WsChgURL(@oWSRequest, "RHREQUEST.APW")
		
		oWSRequest:oWSTrainingReservationRequest:cBranch			:= HttpSession->DadosFunc:cEmployeeFilial
		oWSRequest:oWSTrainingReservationRequest:cRegistration	:= HttpSession->DadosFunc:cRegistration
		oWSRequest:oWSTrainingReservationRequest:cCalendarCode	:= ''
		oWSRequest:oWSTrainingReservationRequest:cCourseCode		:= HttpGet->CourseCode
		oWSRequest:oWSTrainingReservationRequest:cCourseClass	:= ''
		
		If oWSRequest:ValidRequestTraining()
			lHasRequest := oWSRequest:lValidRequestTrainingResult
			
			oWSTraining := WSRHTrainings():New()
			WsChgURL(@oWSTraining, "RHTRAININGS.APW")
			
			If (HttpGet->nOperacao == "1")
		   		HttpSession->DadosFunc 		:= HttpSession->aStructure[val(HttpGet->nIndice)]
				oWSTraining:cBranch	 		:= HttpSession->DadosFunc:cEmployeeFilial
				oWSTraining:cRegistration	:= HttpSession->DadosFunc:cRegistration
				oWSTraining:cCourseCode		:= HttpGet->CourseCode
				If oWSTraining:GetOutherTraining()
					oTraining 	:= oWSTraining:oWSGetOutherTrainingResult
				Else
					HttpSession->_HTMLERRO := {"Erro", PWSGetWSError(), "W_PWSA220.APW"}
					Return ExecInPage("PWSAMSG" )
				EndIf
		
				oWSDiscipline := WSRHTrainings():New()
				WsChgURL(@oWSDiscipline, "RHTRAININGS.APW")
				oWSDiscipline:cBranch	 	:= HttpSession->DadosFunc:cEmployeeFilial
				oWSDiscipline:cCourseCode	:= HttpGet->CourseCode
				If oWSDiscipline:GetDiscipline()
					aDisciplines := oWSDiscipline:oWSGetDisciplineResult:oWSListOfDisciplines:oWSDataDisciplines
				Else
					HttpSession->_HTMLERRO := { "Erro", PWSGetWSError(), "W_PWSA000.APW" }
					Return ExecInPage("PWSAMSG" )
				EndIf
			EndIf
				
			if (HttpGet->nOperacao == "3" .or. HttpGet->nOperacao == "4")
				fGetInfRotina("W_PWSA220.APW")
				oRequest						:= HttpSession->oRequests[val(HttpGet->nIndiceSolic)]
	
				oWSTraining:cBranch	 		:= HttpSession->aUser[2]
				oWSTraining:cRegistration	:= ''
				oWSTraining:cCourseCode		:= PegaValores(oRequest, "RA3_CURSO")
		
				If oWSTraining:GetTraining()
					oTraining 	:= oWSTraining:oWSGetTrainingResult
				Else
					HttpSession->_HTMLERRO := {"Erro", PWSGetWSError(), "W_PWSA220.APW"}
					Return ExecInPage("PWSAMSG" )
				EndIf
	   		EndIf
		Else
			HttpSession->_HTMLERRO := {"Erro", PWSGetWSError(), "W_PWSA220.APW"}	//"Erro"
			Return ExecInPage("PWSAMSG" )
		EndIf
		cHtml := ExecInPage("PWSA224")	
		
	WEB EXTENDED END
Return cHtml


/*******************************************************************
* Funcao: PWSA222
* Grava solicitacao do treinamento
********************************************************************/
Web Function PWSA222()
	Local cHtml:= ""
	Local oOrg
	Local oWSRequest
	Private cMessage

	HttpCTType("text/html; charset=ISO-8859-1")	
	
	WEB EXTENDED INIT cHtml START "InSite"
		oWSRequest := WSRHREQUEST():New()
		WsChgURL(@oWSRequest, "RHREQUEST.APW")
	
	    oOrg := WSORGSTRUCTURE():New()
		WsChgURL(@oOrg,"ORGSTRUCTURE.APW")
	     
		oOrg:cParticipantID 	:= HttpSession->cParticipantID
		oOrg:cTypeOrg       	:= ""
		oOrg:cVision        	:= HttpSession->aInfRotina:cVisao
		If HttpSession->lR7 .Or. ( ValType(HttpSession->RHMat) != "U" .And. !Empty(HttpSession->RHMat) )
			oOrg:cRegistration	:= HttpSession->RHMat
		EndIf	

		If oOrg:GetStructure()
		    //Pega filial e matricula do participante
		    GetMat() 

			oWSRequest:oWSRequest:cApproverBranch	   	:= oOrg:OWSGETSTRUCTURERESULT:oWSLISTOFEMPLOYEE:OWSDATAEMPLOYEE[1]:cSupFilial
			oWSRequest:oWSRequest:cApproverRegistration := oOrg:OWSGETSTRUCTURERESULT:oWSLISTOFEMPLOYEE:OWSDATAEMPLOYEE[1]:cSupRegistration
			oWSRequest:oWSRequest:nApproverLevel		:= oOrg:OWSGETSTRUCTURERESULT:oWSLISTOFEMPLOYEE:OWSDATAEMPLOYEE[1]:nLevelSup

			oWSRequest:oWSRequest:cStarterBranch		:= HttpSession->aUser[2]
			oWSRequest:oWSRequest:cStarterRegistration 	:= HttpSession->aUser[3]
			oWSRequest:oWSRequest:cBranch 				:= HttpSession->DadosFunc:cEmployeeFilial
			oWSRequest:oWSRequest:cRegistration 		:= HttpSession->DadosFunc:cRegistration
			oWSRequest:oWSRequest:cVision 				:= HttpSession->aInfRotina:cVisao
			oWSRequest:oWSRequest:cObservation    		:= Alltrim(HttpPost->txtObservacao)
			
			oWSRequest:oWSTrainingReservationRequest:cBranch		:= HttpSession->DadosFunc:cEmployeeFilial
			oWSRequest:oWSTrainingReservationRequest:cRegistration	:= HttpSession->DadosFunc:cRegistration
			oWSRequest:oWSTrainingReservationRequest:cCalendarCode	:= HttpPost->txtCalendario
			oWSRequest:oWSTrainingReservationRequest:cCourseCode	:= HttpPost->txtCurso
			oWSRequest:oWSTrainingReservationRequest:cCourseClass	:= HttpPost->txtTurma
		
			If oWSRequest:AddTrainingReservationRequest()
				HttpGet->msg := STR0003 // "Operacao realizada com sucesso"
				
		        W_PWSA220()
			Else
				HttpSession->_HTMLERRO := {"Erro", PWSGetWSError(), "W_PWSA220.APW"}	//"Erro"
				Return ExecInPage("PWSAMSG" )
			EndIf
		Else
			HttpSession->_HTMLERRO := {"Erro", PWSGetWSError(), "W_PWSA220.APW"}	//"Erro"
			Return ExecInPage("PWSAMSG" )
		EndIf	
	WEB EXTENDED END

Return cHtml   


/*******************************************************************
* Funcao: PWSA223
* Busca solicitacoes
********************************************************************/
Web Function PWSA223()
	Local cHtml    	:= ""
	Local oWSTraining
	Private oTraining
	Private oRequest
	
	HttpCTType("text/html; charset=ISO-8859-1")	
	
	WEB EXTENDED INIT cHtml START "InSite"
       	oOrg := WSORGSTRUCTURE():New()
		WsChgURL(@oOrg,"ORGSTRUCTURE.APW")                             

       	If oOrg:GetStructure()
			HttpSession->DadosFunc 	:= oOrg:oWSGetStructureResult:OWSDATAEMPLOYEE[val(HttpGet->nIndiceSolic)]
		Endif
			
		oWSTraining := WSRHTrainings():New()
		WsChgURL(@oWSTraining, "RHTRAININGS.APW")

		oRequest					:= HttpSession->oRequests[val(HttpGet->nIndiceSolic)]
		oWSTraining 				:= WSClassNew("RHREQUEST_TTrainingReservation")
	    	
		oWSTraining:cBranch			:= HttpSession->aUser[2]
		oWSTraining:cRegistration	:= PegaValores(oRequest, "RA3_MAT")
		oWSTraining:cCalendarCode	:= PegaValores(oRequest, "RA3_CALEND") 
		oWSTraining:cCourseCode		:= PegaValores(oRequest, "RA3_CURSO")
		oWSTraining:cCourseClass	:= PegaValores(oRequest, "RA3_TURMA") 

		If oWSTraining:GetTraining()
			oTraining:= oWSTraining:oWSGetTrainingResult
		EndIf

	   	cHtml := ExecInPage("PWSA223")
	WEB EXTENDED END	
Return cHtml 


/*******************************************************************
* Funcao: PWSA224
* Aprova solicitacao do treinamento (Superior)
********************************************************************/
Web Function PWSA224()
	Local cHtml    	:= ""
	Local oOrg    
	Local oWSRequest
	Private cMessage
	
	HttpCTType("text/html; charset=ISO-8859-1")	
	
	WEB EXTENDED INIT cHtml START "InSite"
        oWSRequest := WsRhRequest():New()
		WsChgURL(@oWSRequest, "RHREQUEST.APW")   
        
		oOrg := WSORGSTRUCTURE():New()
	   	WsChgURL(@oOrg,"ORGSTRUCTURE.APW")
	   	                  
		oOrg:cParticipantID	  := HttpSession->cParticipantID
		oOrg:cVision          := HttpSession->oRequests[1]:CVISION 
		If HttpSession->lR7 .Or. ( ValType(HttpSession->RHMat) != "U" .And. !Empty(HttpSession->RHMat) )
	    	oOrg:cRegistration  := HttpSession->RHMat
		EndIf   

		If oOrg:GetStructure()
			oWSRequest:oWsRequest				:= RHREQUEST_TREQUEST():New()

			oWSRequest:oWSREQUEST:cApproverBranch		   	:= oOrg:OWSGETSTRUCTURERESULT:oWSLISTOFEMPLOYEE:OWSDATAEMPLOYEE[1]:cSupFilial
			oWSRequest:oWSREQUEST:cApproverRegistration  	:= oOrg:OWSGETSTRUCTURERESULT:oWSLISTOFEMPLOYEE:OWSDATAEMPLOYEE[1]:cSupRegistration
			oWSRequest:oWSREQUEST:nApproverLevel		   	:= oOrg:OWSGETSTRUCTURERESULT:oWSLISTOFEMPLOYEE:OWSDATAEMPLOYEE[1]:nLevelSup

			oWSRequest:oWsRequest:cBranch      	:= HttpSession->aUser[2]
			oWSRequest:oWsRequest:cRegistration	:= HttpSession->aUser[3]
			oWSRequest:oWsRequest:cCode        	:= HttpPost->txtCodigo
			oWSRequest:oWsRequest:cObservation 	:= HttpPost->txtObservacao
					
			If oWSRequest:ApproveRequest()
				HttpGet->msg := STR0004 // "Aprovacao realizada com sucesso"
	
		   		W_PWSA115()
			Else
				HttpSession->_HTMLERRO := {"Erro", PWSGetWSError(), "W_PWSA220.APW"}
				Return ExecInPage("PWSAMSG")
			EndIf 
		Else
			HttpSession->_HTMLERRO := {"Erro", PWSGetWSError(), "W_PWSA220.APW"}
			Return ExecInPage("PWSAMSG")
		EndIf
	WEB EXTENDED END

Return cHtml 

/*******************************************************************
* Funcao: PWSA225
* Reprova solicitacao do treinamento (Superior)
********************************************************************/
Web Function PWSA225()
	Local cHtml    	:= ""
	Local oOrg    
	Local oWSRequest
	Private cMessage
	
	HttpCTType("text/html; charset=ISO-8859-1")	
	
	WEB EXTENDED INIT cHtml START "InSite"
        oWSRequest := WsRhRequest():New()
		WsChgURL(@oWSRequest, "RHREQUEST.APW")   
        
		oOrg := WSORGSTRUCTURE():New()
	   	WsChgURL(@oOrg,"ORGSTRUCTURE.APW")
	   	                  
		oOrg:cParticipantID	  := HttpSession->cParticipantID
		oOrg:cVision          := HttpSession->oRequests[1]:CVISION 
		If HttpSession->lR7 .Or. ( ValType(HttpSession->RHMat) != "U" .And. !Empty(HttpSession->RHMat) )
	    	oOrg:cRegistration  := HttpSession->RHMat
		EndIf   

		If oOrg:GetStructure()
			oWSRequest:oWsRequest				:= RHREQUEST_TREQUEST():New()

			oWSRequest:oWsRequest:cApproverBranch		   	:= oOrg:OWSGETSTRUCTURERESULT:oWSLISTOFEMPLOYEE:OWSDATAEMPLOYEE[1]:cSupFilial
			oWSRequest:oWsRequest:cApproverRegistration  	:= oOrg:OWSGETSTRUCTURERESULT:oWSLISTOFEMPLOYEE:OWSDATAEMPLOYEE[1]:cSupRegistration
			oWSRequest:oWsRequest:nApproverLevel		   	:= oOrg:OWSGETSTRUCTURERESULT:oWSLISTOFEMPLOYEE:OWSDATAEMPLOYEE[1]:nLevelSup

			oWSRequest:oWsRequest:cBranch      	:= HttpSession->aUser[2]
			oWSRequest:oWsRequest:cRegistration	:= HttpSession->aUser[3]
			oWSRequest:oWsRequest:cCode        	:= HttpPost->txtCodigo
			oWSRequest:oWsRequest:cObservation 	:= HttpPost->txtObservacao
					
			If oWSRequest:ReproveRequest()
				HttpGet->msg := STR0005 // "Reprovacao realizada com sucesso"
	
		   		W_PWSA115()
			Else
				HttpSession->_HTMLERRO := {"Erro", PWSGetWSError(), "W_PWSA220.APW"}
				Return ExecInPage("PWSAMSG")
			EndIf
		Else
			HttpSession->_HTMLERRO := {"Erro", PWSGetWSError(), "W_PWSA220.APW"}
			Return ExecInPage("PWSAMSG")
		EndIf  
	WEB EXTENDED END
Return cHtml 

/*******************************************************************
* Funcao: PWSA226
* Grava interesse em treinamento
********************************************************************/
Web Function PWSA226()
	Local cHtml:= ""
	Local oOrg
	Local oWSRequest
	Private cMessage

	HttpCTType("text/html; charset=ISO-8859-1")	
	
	WEB EXTENDED INIT cHtml START "InSite"
		oWSRequest := WSRHREQUEST():New()
		WsChgURL(@oWSRequest, "RHREQUEST.APW")
	
	    oOrg := WSORGSTRUCTURE():New()
		WsChgURL(@oOrg,"ORGSTRUCTURE.APW")
	     
		oOrg:cParticipantID 	:= HttpSession->cParticipantID
		oOrg:cTypeOrg       	:= ""
		oOrg:cVision        	:= HttpSession->aInfRotina:cVisao
		If ( ValType(HttpSession->RHMat) != "U" .And. !Empty(HttpSession->RHMat) )
			oOrg:cRegistration	:= HttpSession->RHMat
		EndIf	

		If oOrg:GetStructure()
		    //Pega filial e matricula do participante
		    GetMat() 

			oWSRequest:oWSRequest:cApproverBranch	   		:= oOrg:OWSGETSTRUCTURERESULT:oWSLISTOFEMPLOYEE:OWSDATAEMPLOYEE[1]:cSupFilial
			oWSRequest:oWSRequest:cApproverRegistration 	:= oOrg:OWSGETSTRUCTURERESULT:oWSLISTOFEMPLOYEE:OWSDATAEMPLOYEE[1]:cSupRegistration
			oWSRequest:oWSRequest:nApproverLevel			:= oOrg:OWSGETSTRUCTURERESULT:oWSLISTOFEMPLOYEE:OWSDATAEMPLOYEE[1]:nLevelSup

			oWSRequest:oWSRequest:cStarterBranch			:= HttpSession->aUser[2]
			oWSRequest:oWSRequest:cStarterRegistration 	:= HttpSession->aUser[3]
			oWSRequest:oWSRequest:cBranch 					:= HttpSession->DadosFunc:cEmployeeFilial
			oWSRequest:oWSRequest:cRegistration 			:= HttpSession->DadosFunc:cRegistration
			oWSRequest:oWSRequest:cVision 					:= HttpSession->aInfRotina:cVisao
			oWSRequest:oWSRequest:cObservation    			:= Alltrim(HttpPost->txtObservacao)
			
			oWSRequest:oWSTrainingReservationRequest:cBranch			:= HttpSession->DadosFunc:cEmployeeFilial
			oWSRequest:oWSTrainingReservationRequest:cRegistration	:= HttpSession->DadosFunc:cRegistration
			oWSRequest:oWSTrainingReservationRequest:cCalendarCode	:= ''
			oWSRequest:oWSTrainingReservationRequest:cCourseCode		:= HttpPost->txtCurso
			oWSRequest:oWSTrainingReservationRequest:cCourseClass	:= ''
		
			If oWSRequest:RequestTraining()
				HttpGet->msg := STR0003 // "Operacao realizada com sucesso"				
		       W_PWSA220()		        
			Else
				HttpSession->_HTMLERRO := {"Erro", PWSGetWSError(), "W_PWSA220.APW"}	//"Erro"
				Return ExecInPage("PWSAMSG" )
			EndIf
		Else
			HttpSession->_HTMLERRO := {"Erro", PWSGetWSError(), "W_PWSA220.APW"}	//"Erro"
			Return ExecInPage("PWSAMSG" )
		EndIf	
	WEB EXTENDED END

Return cHtml

/*******************************************************************
* Funcao: PWSA227
* Exclui interesse por treinamento
********************************************************************/
Web Function PWSA227()
	Local cHtml   		:= ""
	Local oWSRequest

	HttpCTType("text/html; charset=ISO-8859-1")	
	
	WEB EXTENDED INIT cHtml START "InSite"
		oWSRequest := WSRHREQUEST():New()
		WsChgURL(@oWSRequest, "RHREQUEST.APW")
		
		oWSRequest:oWSTrainingReservationRequest:cBranch			:= HttpSession->DadosFunc:cEmployeeFilial
		oWSRequest:oWSTrainingReservationRequest:cRegistration	:= HttpSession->DadosFunc:cRegistration
		oWSRequest:oWSTrainingReservationRequest:cCalendarCode	:= ''
		oWSRequest:oWSTrainingReservationRequest:cCourseCode		:= HttpGet->CourseCode
		oWSRequest:oWSTrainingReservationRequest:cCourseClass	:= ''
		
		If oWSRequest:DelRequestTraining()
			If oWSRequest:lDelRequestTrainingResult
				HttpGet->msg := STR0006 // "Exclusão realizada com sucesso!"	
		    Else
				HttpGet->msg := STR0007 // "Não foi possível realizar a exclusão!"
		    EndIf
		    W_PWSA220()		        
		Else
			HttpSession->_HTMLERRO := {"Erro", PWSGetWSError(), "W_PWSA220.APW"}	//"Erro"
			Return ExecInPage("PWSAMSG" )
		EndIf
	WEB EXTENDED END

Return cHtml