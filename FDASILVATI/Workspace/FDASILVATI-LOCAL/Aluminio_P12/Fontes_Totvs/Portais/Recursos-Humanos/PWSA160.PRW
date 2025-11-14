#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBEX.CH" 
#INCLUDE "PWSA160.CH"


/*******************************************************************
* Funcao: PWSA160
* Autor: Alex Adriano de Oliveira
* Data: 28/12/2009
* Justificativa de horarios
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Uso       ³ RH/Portais                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Atualizacoes sofridas desde a Construcao Inicial.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Analista     ³ Data   ³FNC:            ³  	Motivo da Alteracao         ³±± 
±±³Marcelo Faria |14/03/11|00000026540/2010|Padronizacao do serviço de soli-³±±
±±³              |        |Chamado:        |citacao de justificativa, como  ³±±
±±³              |        |SD6986          |outros serviços de solicitacao  ³±±
±±³              |        |                |disponibilizados no Portal.     ³±±
±±³Allyson M     |29/05/13|THH279          |Ajusta na busca do superior do  ³±±
±±³              |        |                |funcionario p/ aprovacao da     ³±±
±±³              |        |                |justificativa de horario        ³±±
±±³Allyson M     |28/06/13|THNICL          |-Ajuste na aprovacao da solici- ³±±
±±³              |        |                |tacao do horario, p/ respeitar a³±±
±±³              |        |                |hierarquia corretamente         ³±±
±±³              |        |                |-Ajuste na reprovacao da solici-³±±
±±³              |        |                |tacao do horario, p/ respeitar a³±±
±±³              |        |                |hierarquia corretamente         ³±±
±±³Allyson M     |15/07/13|THNONT          |Ajustes diveros p/ permitir o   ³±±
±±³              |        |                |login de multiplos vinculos (CPF³±±
±±³              |        |                |igual) se release for menor que ³±±
±±³              |        |                |11.80.                          ³±±
±±³Allyson M     |15/07/13|THO154          |Ajuste p/ guardar a data inicial³±±
±±³              |        |                |do periodo em aberto.		    ³±±
±±³Allyson M     |07/10/14|TQEYT6          |Ajuste p/ validar o periodo de  ³±±
±±³              |        |                |apontamento pela filial do 	    ³±±
±±³              |        |                |funcionario. 	    			³±±
±±³Renan Borges  ³30/04/15³TSAHW4          ³Ajuste para verificar se compat.³±±
±±³              ³        ³                ³referente ao índice na AI8 foi  ³±±
±±³              ³        ³                ³executado.                      ³±±
±±³Renan Borges  ³21/11/16³TVCQB0          ³Ajuste ao utilizar Visão por    ³±±
±±³              ³        ³                ³ Departamento e realizar a soli-³±±
±±³              ³        ³                ³tação para um membro da equipe, ³±±
±±³              ³        ³                ³seja carregado o aprovador cor- ³±± 
±±³              ³        ³                ³retamente, quando o responsável ³±± 
±±³              ³        ³                ³pelo departamento estiver em um ³±± 
±±³              ³        ³                ³departamento diferente ao do so-³±± 
±±³              ³        ³                ³licitante.                      ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Web Function PWSA160()

	Local cHtml   	:= ""

	WEB EXTENDED INIT cHtml START "InSite"	              
		HttpSession->cTypeRequest 	:= "8"		// Justificativa de Horarios
		HttpGet->titulo           	:= STR0002 	//"Solicitacao de Transferencia"
		HttpSession->aStructure	   	:= {}
		HttpSession->cHierarquia	:= ""
		
		If HTTPSession->lExecCompat		
			RHALERT( "", STR0006, STR0006, "W_PWSA00C.APW" )	//"Atenção"###"Contate o administrador para aplicar o compatibilizador 05 - Criação do índice de rotina na tabela AI8 do compatibilizador do módulo SIGATCF."
		Else
			fGetInfRotina("W_PWSA160.APW")
			GetMat()								//Pega a Matricula e a filial do participante logado
	
			//cHtml := ExecInPage("PWSA160A")
			cHtml := ExecInPage("PWSA120A")
		EndIf
	WEB EXTENDED END
Return cHtml  

/*******************************************************************
* Funcao: PWSA161
* Autor: Alex Adriano de Oliveira
* Data: 28/12/2009
* Justificativa de horarios
********************************************************************/
Web Function PWSA161()

Local cFilBusca	:= ""
Local lSPOComp	:= .T.
Local oOrg
Local oParam  	:= Nil
Local oRequest
Local cHtml   	:= ""
Local nIndice 	:= 0

if(valtype(HttpGet->nIndice) != "U")
   nIndice := val(HttpGet->nIndice) 
endif


WEB EXTENDED INIT cHtml START "InSite"  
	HttpSession->cDataIni	:= ""
	 //Pega filial e matricula do participante
    GetMat() 

    nIndice :=  val(HttpGet->nIndice)
   	If (HttpGet->nOperacao == "1")  
   		HttpSession->DadosFunc := HttpSession->aStructure[nIndice]

		oParam	:= WSCFGDICTIONARY():NEW()
		WsChgURL(@oParam,"CFGDICTIONARY.APW") 
		
		If oParam:GetAccessMode( "SPO" ) 
			lSPOComp := oParam:lGetAccessModeResult
		Endif		
		
		//Caso a tabela de periodo de apontamento seja compartilhado, nao passa filial para busca,
		//caso contrario, passa a filial do funcionario que sera incluido a solicitacao.
		If lSPOComp
			cFilBusca := ""
		Else
			cFilBusca := HttpSession->DadosFunc:cEmployeeFilial
		EndIf
		
		If oParam:GETPARAM( "MSALPHA", "MV_PONMES", cFilBusca ) 
			// Verifica se existe o parametro
			If oParam:cGETPARAMRESULT <> ".F."
				HttpSession->cDataIni := SubStr(oParam:cGETPARAMRESULT,7,2) + "/" + SubStr(oParam:cGETPARAMRESULT,5,2) + "/" + SubStr(oParam:cGETPARAMRESULT,1,4)
			Endif
		Endif
   	ElseIf (HttpGet->nOperacao == "3") .Or. (HttpGet->nOperacao == "4")
       	oOrg := WSORGSTRUCTURE():New()
		WsChgURL(@oOrg,"ORGSTRUCTURE.APW")                             

       	If oOrg:GetStructure()
			HttpSession->DadosFunc 	:= oOrg:oWSGetStructureResult:oWSLISTOFEMPLOYEE:OWSDATAEMPLOYEE[val(HttpGet->nIndiceSolic)]
		Endif
			
		oRequest					:= HttpSession->oRequests[val(HttpGet->nIndiceSolic)]
		oJustificativa				:= WSClassNew("RHREQUEST_TScheduleJustification")
		
		oJustificativa:dInitialDate := PegaValores(oRequest,"RF0_DTPREI")
		oJustificativa:dFinalDate	:= PegaValores(oRequest,"RF0_DTPREF")
		oJustificativa:nInitialTime	:= PegaValores(oRequest,"RF0_HORINI")
		oJustificativa:nFinalTime	:= PegaValores(oRequest,"RF0_HORFIM")
		oJustificativa:cReason		:= PegaValores(oRequest,"RF0_CODABO")
		HttpPost->cDescReason		:= PegaValores(oRequest,"TMP_ABOND")
		HttpPost->Justificativa		:= oJustificativa
	EndIf
    cHtml := ExecInPage( "PWSA161" )  
	
WEB EXTENDED END
Return cHtml


/*******************************************************************
* Funcao: PWSA162
* Autor: Alex Adriano de Oliveira
* Data: 30/12/2009
* Justificativa de horarios - Gravacao
********************************************************************/
Web Function PWSA162()
Local cHtml   	:= ""
Local oOrg    
Local cRetorno	:= "" 
Local nOperacao := HttpPost->nOperacao

WEB EXTENDED INIT cHtml START "InSite"
              
	oOrg := WSRHREQUEST():New()
	WsChgURL(@oOrg,"RHREQUEST.APW")
    
    oOrg2 := WSORGSTRUCTURE():New()
	WsChgURL(@oOrg2,"ORGSTRUCTURE.APW")
     
	oOrg2:cParticipantID 	:= HttpSession->aStructure[val(HttpPost->nIndice)]:cParticipantID
	oOrg2:cTypeOrg       	:= ""
	oOrg2:cVision        	:= HttpSession->aInfRotina:cVisao
	If HttpSession->lR7
		oOrg2:cRegistration		:= HttpSession->aStructure[val(HttpPost->nIndice)]:cRegistration
	EndIf	
	oOrg2:cEmployeeSolFil	:= HttpSession->aUser[2]
	oOrg2:cRegistSolic		:= HttpSession->aUser[3]	

    If oOrg2:GetStructure()
		oOrg:oWSREQUEST:cApproverBranch		   	:= oOrg2:OWSGETSTRUCTURERESULT:oWSLISTOFEMPLOYEE:OWSDATAEMPLOYEE[1]:cSupFilial
		oOrg:oWSREQUEST:cApproverRegistration  	:= oOrg2:OWSGETSTRUCTURERESULT:oWSLISTOFEMPLOYEE:OWSDATAEMPLOYEE[1]:cSupRegistration
		oOrg:oWSREQUEST:nApproverLevel		   	:= oOrg2:OWSGETSTRUCTURERESULT:oWSLISTOFEMPLOYEE:OWSDATAEMPLOYEE[1]:nLevelSup

	    //Pega filial e matricula do participante
	    GetMat() 
	
		oOrg:oWSREQUEST:cSTARTERREGISTRATION 	:= HttpSession->aUser[3] //Filial do solicitante
		oOrg:oWSREQUEST:cStarterBranch			:= HttpSession->aUser[2] //matricula do solicitante
		oOrg:oWSREQUEST:cBRANCH 				:= HttpPost->cFilFun //filial do sortudo
		oOrg:oWSREQUEST:cREGISTRATION 			:= HttpPost->cMatFun //matricula do sortudo
		oOrg:oWSREQUEST:cVISION 				:= HttpSession->aInfRotina:cVisao
		oOrg:oWSREQUEST:cOBSERVATION    		:= Alltrim(HttpPost->txtobs)
		
		oOrg:oWSSCHEDULEJUSTIFICATIONREQUEST:dINITIALDATE 		:= CTod(HttpPost->txtdataini)
		oOrg:oWSSCHEDULEJUSTIFICATIONREQUEST:dFINALDATE   		:= CTod(HttpPost->txtdatafim)
	
		if (HttpPost->txthorarioi != "")
			oOrg:oWSSCHEDULEJUSTIFICATIONREQUEST:nINITIALTIME 	:= TimeToFloat(HttpPost->txthorarioi)
		else
			oOrg:oWSSCHEDULEJUSTIFICATIONREQUEST:nINITIALTIME 	:= 0	
	    Endif
		if (HttpPost->txthorariof != "")    
			oOrg:oWSSCHEDULEJUSTIFICATIONREQUEST:nFINALTIME	  	:= TimeToFloat(HttpPost->txthorariof)	
		else
			oOrg:oWSSCHEDULEJUSTIFICATIONREQUEST:nFINALTIME 	:= 0	
	    Endif
	
		oOrg:oWSSCHEDULEJUSTIFICATIONREQUEST:cREASON	  		:= HttpPost->txtmotivo
	
		If oOrg:ADDSCHEDULEJUSTIFICATIONREQUEST()
			cRetorno := oOrg:cADDSCHEDULEJUSTIFICATIONREQUESTRESULT
			HttpGet->msg :=  STR0003  //"operacao realizada com sucesso"
			
			If(nOperacao == "4")
			    W_PWSA115()
			Else 
		        W_PWSA160()
		    EndIf
		Else
			HttpSession->_HTMLERRO := { STR0002, PWSGetWSError(), "W_PWSA000.APW" }	//"Erro"
			Return ExecInPage("PWSAMSG" )
		EndIf
	Else
		HttpSession->_HTMLERRO := { STR0001, PWSGetWSError(), "W_PWSA000.APW" }	//"Erro"
		Return ExecInPage("PWSAMSG" )
	EndIf
WEB EXTENDED END

Return cHtml   


/*******************************************************************
* Funcao: PWSA163
* Autor: Alex Adriano Oliveira
* Data: 30/12/09
* Aprovacao de justificativa de horarios
********************************************************************/
Web Function PWSA163()

Local cHtml    	:= ""
Local nIndice   := HttpSession->nIndiceSolic
Local nOperacao := HttpSession->nOperacao
Local oObj    
Local oOrg    
Local lOk       := .T.
Local cErro     := ""
Local Cod     := HttpPost->txtcod

WEB EXTENDED INIT cHtml START "InSite"
	//busca filial e matricula do paritipante logado
	GetMat()

	oOrg := WSORGSTRUCTURE():New()
   	WsChgURL(@oOrg,"ORGSTRUCTURE.APW")
   	                  
	oOrg:cVision         := HttpSession->oRequests[val(nIndice)]:CVISION
	oOrg:cEmployeeFil    := HttpSession->oRequests[val(nIndice)]:CBRANCH
   	If HttpSession->lR7
		oOrg:cRegistration   := HttpSession->oRequests[val(nIndice)]:CREGISTRATION
	EndIf   
	oOrg:cEmployeeSolFil := HttpSession->aUser[2]
	oOrg:cRegistSolic	 := HttpSession->aUser[3]
	oOrg:cRequestType	 := HttpSession->cTypeRequest 

	If (lOk:= oOrg:GetStructure())
		If HttpPost->lPontoRH == ".T."
			aRetorno := ExecBlock("PontoRH",.F.,.F.,{"3", HttpSession->oRequests[1]:CBRANCH, Cod, HttpPost->txtvisao,nil,nil,HttpPost->txtobs,oOrg:OWSGETSTRUCTURERESULT:oWSLISTOFEMPLOYEE:OWSDATAEMPLOYEE[1]:cEmployeeFilial,oOrg:OWSGETSTRUCTURERESULT:oWSLISTOFEMPLOYEE:OWSDATAEMPLOYEE[1]:cRegistration})
			If !aRetorno[1]
				lOk   := .F.
				cErro := aRetorno[2]
			EndIf
		Else
		    oObj := WsRhRequest():New()
			WsChgURL(@oObj, "RHREQUEST.APW")   
		
			oObj:oWsRequest                        := RHREQUEST_TREQUEST():New()
			oObj:oWsRequest:cBranch                := HttpSession->oRequests[val(nIndice)]:cBranch
			oObj:oWsRequest:cRegistration          := oOrg:OWSGETSTRUCTURERESULT:oWSLISTOFEMPLOYEE:OWSDATAEMPLOYEE[1]:cRegistration
			oObj:oWsRequest:cCode                  := HttpSession->oRequests[val(nIndice)]:cCode
			oObj:oWsRequest:cObservation           := HttpPost->txtobs
			oObj:oWsRequest:cApproverBranch		   := oOrg:OWSGETSTRUCTURERESULT:oWSLISTOFEMPLOYEE:OWSDATAEMPLOYEE[1]:cSupFilial
			oObj:oWsRequest:cApproverRegistration  := oOrg:OWSGETSTRUCTURERESULT:oWSLISTOFEMPLOYEE:OWSDATAEMPLOYEE[1]:cSupRegistration
			oObj:oWsRequest:nApproverLevel		   := oOrg:OWSGETSTRUCTURERESULT:oWSLISTOFEMPLOYEE:OWSDATAEMPLOYEE[1]:nLevelSup
					
			If oObj:ApproveRequest()
	    		lOk := .T.
	    	Else
	    		cErro := PWSGetWSError()
	    		lOk := .F.
	    	EndIf
		EndIf
	EndIf
		
	If lOk
	   	HttpGet->msg := STR0004 //"Aprovacao Gravada com sucesso"
	      	
	    If(nOperacao == "4")
		    W_PWSA115()
		Else 
	        W_PWSA160()
	    EndIf
	Else
		HttpSession->_HTMLERRO := {STR0003, cErro, "W_PWSA00C.APW"}		//"Erro" 
		Return ExecInPage("PWSAMSG" )
	EndIf 
	
WEB EXTENDED END

Return cHtml 



/*******************************************************************
* Funcao: PWSA164
* Autor: Alex Adriano Oliveira
* Data: 30/12/09
* Reprovacao de justificativa de horario
********************************************************************/
Web Function PWSA164()

Local cHtml   	:= ""
Local oObj    
Local oOrg    
Local nIndice 	:= HttpSession->nIndiceSolic
Local nOperacao	:= HttpSession->nOperacao

WEB EXTENDED INIT cHtml START "InSite"
	//busca filial e matricula do paritipante logado
	GetMat()

	oOrg := WSORGSTRUCTURE():New()
    WsChgURL(@oOrg,"ORGSTRUCTURE.APW")
     	
    oOrg:cParticipantID 	:= HttpSession->cParticipantID
    oOrg:cVision				:= HttpSession->aInfRotina:cVisao                       	
    If HttpSession->lR7 .Or. ( ValType(HttpSession->RHMat) != "U" .And. !Empty(HttpSession->RHMat) )
        oOrg:cRegistration := HttpSession->RHMat
    EndIf   

    If oOrg:GetStructure()       
		oObj := WsRhRequest():New()
		WsChgURL(@oObj, "RHREQUEST.APW")   

		oObj:oWsRequest	                    	:= RHREQUEST_TREQUEST():New()
		oObj:oWsRequest:cBranch              	:= HttpSession->oRequests[val(nIndice)]:cBranch
		oObj:oWsRequest:cRegistration         	:= oOrg:OWSGETSTRUCTURERESULT:oWSLISTOFEMPLOYEE:OWSDATAEMPLOYEE[1]:cRegistration
		oObj:oWsRequest:cCode               	:= HttpSession->oRequests[val(nIndice)]:cCode
		oObj:oWsRequest:cObservation          	:= HttpPost->txtobs
		oObj:oWsRequest:cApproverBranch		   	:= oOrg:OWSGETSTRUCTURERESULT:oWSLISTOFEMPLOYEE:OWSDATAEMPLOYEE[1]:cSupFilial
		oObj:oWsRequest:cApproverRegistration  	:= oOrg:OWSGETSTRUCTURERESULT:oWSLISTOFEMPLOYEE:OWSDATAEMPLOYEE[1]:cSupRegistration
		oObj:oWsRequest:nApproverLevel		   	:= oOrg:OWSGETSTRUCTURERESULT:oWSLISTOFEMPLOYEE:OWSDATAEMPLOYEE[1]:nLevelSup
				
		If oObj:ReproveRequest()
        	HttpGet->msg := STR0005 //"Reprovacao Gravada com sucesso"	    

		    If(nOperacao == "4")
			    W_PWSA115()
			Else 
		        W_PWSA160()
		    EndIf 
		    
		Else
			HttpSession->_HTMLERRO := {STR0003, PWSGetWSError(), "W_PWSA00C.APW"}		//"Erro" 
			Return ExecInPage("PWSAMSG" )
		EndIf 
	Else
		HttpSession->_HTMLERRO := {STR0003, PWSGetWSError(), "W_PWSA00C.APW"}		//"Erro" 
		Return ExecInPage("PWSAMSG" )
	EndIf 			

WEB EXTENDED END

Return cHtml 
