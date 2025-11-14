#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBEX.CH" 
#INCLUDE "PWSA140.CH"

#DEFINE cCodUser "MSALPHA"

/*******************************************************************
* Funcao: PWSA140
* Autor: Alex Adriano de Oliveira
* Data: 07/12/2009
* Solicitacao de Transferencia 
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Uso       ³ RH/Portais                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Atualizacoes sofridas desde a Construcao Inicial.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Analista     ³ Data   ³FNC:            ³  	Motivo da Alteracao         ³±± 
±±³Marcelo Faria |08/02/11|00000023759/2010|Padronizacao do serviço de soli-³±±
±±³              |        |Chamado:        |citacao de transferencia, como  ³±±
±±³              |        |SCYFFV          |outros serviços de solicitacao  ³±±
±±³              |        |                |disponibilizados no Portal.     ³±±
±±³Allyson M     |30/07/13|THOMM9          |-Ajusta na busca do superior do ³±±
±±³              |        |                |funcionario p/ aprovacao da     ³±±
±±³              |        |                |transferencia			        ³±±
±±³              |        |                |-Ajuste na aprovacao da transfe-³±±
±±³              |        |                |rencia , p/ respeitar a         ³±±
±±³              |        |                |hierarquia corretamente         ³±±
±±³              |        |                |-Ajuste na reprovacao da trans- ³±±
±±³              |        |                |ferencia, p/ respeitar a        ³±±
±±³              |        |                |hierarquia corretamente         ³±±
±±³Allyson M     |26/11/13|TIA106          |-Ajusta na gravacao do conteudo ³±±
±±³              |        |                |do campo departamento, que esta ³±±
±±³              |        |                |disponivel para o Brasil        ³±±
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
Web Function PWSA140()

	Local cHtml   	:= ""
	
	WEB EXTENDED INIT cHtml START "InSite"	              
		HttpSession->cTypeRequest 	:= "4"		// Transferencia
		HttpGet->titulo           	:= STR0002 	//"Solicitacao de Transferencia"
		HttpSession->aStructure	   	:= {}
		HttpSession->cHierarquia	:= ""
		
		If HTTPSession->lExecCompat		
			RHALERT( "", STR0006, STR0007, "W_PWSA00C.APW" )	//"Atenção"###"Contate o administrador para aplicar o compatibilizador 05 - Criação do índice de rotina na tabela AI8 do compatibilizador do módulo SIGATCF."
		Else
			fGetInfRotina("W_PWSA140.APW")
			GetMat()								//Pega a Matricula e a filial do participante logado
	
			//cHtml := ExecInPage("PWSA140A")
			cHtml := ExecInPage("PWSA120A")
		EndIf
	WEB EXTENDED END
Return cHtml

/*******************************************************************
* Funcao: PWSA141
* Autor: Alex Adriano de Oliveira
* Data: 07/12/2009
* Solicitacao de transferencia - interacao
********************************************************************/
Web Function PWSA141()

Local cHtml   	:= ""
Local nIndice 	:= 0
Local oRequest

HttpCTType("text/html; charset=ISO-8859-1")

if(valtype(HttpGet->nIndice) != "U")
   nIndice := val(HttpGet->nIndice) 
endif


WEB EXTENDED INIT cHtml START "InSite"  
  	
	 //Pega filial e matricula do participante
    GetMat()
     	
    nIndice 		:=  val(HttpGet->nIndice) 
   	If (HttpGet->nOperacao == "1")  
   		HttpSession->DadosFunc := HttpSession->aStructure[nIndice]
   	ElseIf (HttpGet->nOperacao == "3") .Or. (HttpGet->nOperacao == "4")

		oRequest := HttpSession->oRequests[val(HttpGet->nIndiceSolic)]
		oTransf  := WSClassNew("RHREQUEST_TTransfer")
		
		oTransf:cCompany    := PegaValores(oRequest,"RE_EMPP")
		oTransf:cBranch     := PegaValores(oRequest,"RE_FILIALP")
		oTransf:cCostCenter := PegaValores(oRequest,"RE_CCP")
		HttpPost->cDescCC	:= PegaValores(oRequest,"TMP_DCCP")
		oTransf:cDepartment := PegaValores(oRequest,"RE_DEPTOP")
		HttpPost->cDescDepto:= PegaValores(oRequest,"TMP_DDEPTO")
		oTransf:cProcess	:= PegaValores(oRequest,"RE_PROCESS")
		HttpPost->cDescProc := PegaValores(oRequest,"TMP_DPROCP")
		oTransf:cPost		:= PegaValores(oRequest,"RE_POSTOP")
		HttpPost->Transf    := oTransf
	EndIf
    
    cHtml := ExecInPage( "PWSA141" )  
	
WEB EXTENDED END
Return cHtml
 
 
/*******************************************************************
* Funcao: PWSA142
* Autor: Alex Adriano de Oliveira
* Data: 08/12/2009
* Solicitacao de transferencia - Gravacao
********************************************************************/
Web Function PWSA142()
Local cHtml   	:= ""
Local oOrg    
Local cRetorno	:= "" 
Local nOperacao := HttpSession->nOperacao

HttpCTType("text/html; charset=ISO-8859-1")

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
	    //Pega filial e matricula do participante
	    GetMat() 
	
		oOrg:oWSREQUEST:cApproverBranch		   		:= oOrg2:OWSGETSTRUCTURERESULT:oWSLISTOFEMPLOYEE:OWSDATAEMPLOYEE[1]:cSupFilial
		oOrg:oWSREQUEST:cApproverRegistration  		:= oOrg2:OWSGETSTRUCTURERESULT:oWSLISTOFEMPLOYEE:OWSDATAEMPLOYEE[1]:cSupRegistration
		oOrg:oWSREQUEST:nApproverLevel		   		:= oOrg2:OWSGETSTRUCTURERESULT:oWSLISTOFEMPLOYEE:OWSDATAEMPLOYEE[1]:nLevelSup

		oOrg:oWSREQUEST:cSTARTERREGISTRATION	 	:= HttpSession->aUser[3]	//Matricula do solicitante
		oOrg:oWSREQUEST:cStarterBranch				:= HttpSession->aUser[2] 	//Filial do solicitante
		oOrg:oWSREQUEST:cBRANCH 					:= HttpPost->cFilFun 		//filial 
		oOrg:oWSREQUEST:cREGISTRATION 				:= HttpPost->cMatFun 		//matricula 
		oOrg:oWSREQUEST:cVISION 					:= HttpSession->aInfRotina:cVisao
		oOrg:oWSREQUEST:cOBSERVATION    			:= Alltrim(HttpPost->txtobs)
	
		If (HttpSession->lGestaoCorp)
			oOrg:oWSTRANSFERREQUEST:cCOMPANY		:= HttpPost->txtgrpemp
		else
			oOrg:oWSTRANSFERREQUEST:cCOMPANY		:= ""
	    EndIf
	    
	    if (ValType(HttpPost->txtfilial) == "C")
			oOrg:oWSTRANSFERREQUEST:cBRANCH			:= HttpPost->txtfilial
		else
			oOrg:oWSTRANSFERREQUEST:cBRANCH			:= ""
		Endif	
	
		oOrg:oWSTRANSFERREQUEST:cREGISTRATION   	:= HttpPost->cMatFun
		oOrg:oWSTRANSFERREQUEST:cNAME           	:= HttpPost->cNome
		oOrg:oWSTRANSFERREQUEST:cCOSTCENTER			:= HttpPost->txtcc
		
		If (HttpSession->lFase4) .Or. cPaisLoc == "BRA" 
			oOrg:oWSTRANSFERREQUEST:cDEPARTMENT		:= HttpPost->txtdepto
		Else
			oOrg:oWSTRANSFERREQUEST:cDEPARTMENT		:= ""		
		EndIf
		If (HttpSession->lFase4)
			oOrg:oWSTRANSFERREQUEST:cPROCESS		:= HttpPost->txtprocesso
		else
			oOrg:oWSTRANSFERREQUEST:cPROCESS		:= ""
	    EndIf
	
		If (HttpSession->cOrgCfg == "1")
			oOrg:oWSTRANSFERREQUEST:cPOST	  		:= HttpPost->txtposto
		else
			oOrg:oWSTRANSFERREQUEST:cPOST	  		:= ""
	    EndIf
	
		If oOrg:ADDTRANSFERREQUEST()
			cRetorno := oOrg:cADDTRANSFERREQUESTRESULT
			HttpGet->msg := STR0003 // "operacao realizada com sucesso"
			
			If(nOperacao == "4")
			    W_PWSA115()
			Else 
		        W_PWSA140()
		    EndIf
		Else
			HttpSession->_HTMLERRO := { STR0001, PWSGetWSError(), "W_PWSA000.APW" }	//"Erro"
			Return ExecInPage("PWSAMSG" )
		EndIf
	Else
		HttpSession->_HTMLERRO := { STR0001, PWSGetWSError(), "W_PWSA000.APW" }	//"Erro"
		Return ExecInPage("PWSAMSG" )
	EndIf	

WEB EXTENDED END

Return cHtml   


/*******************************************************************
* Funcao: PWSA143
* Autor: Alex Adriano Oliveira
* Data: 08/12/09
* Aprovacao de transferencia
********************************************************************/
Web Function PWSA143()

Local cHtml   	:= ""
Local nIndice 	:= HttpSession->nIndiceSolic
Local nOperacao := HttpSession->nOperacao
Local Cod     	:= HttpPost->txtcod
Local lOk       := .T.
Local cErro     := ""
Local oObj    
Local oOrg        

WEB EXTENDED INIT cHtml START "InSite"
	//busca filial e matricula do paritipante logado
	GetMat()

	oOrg := WSORGSTRUCTURE():New()
   	WsChgURL(@oOrg,"ORGSTRUCTURE.APW")
   	                  
	oOrg:cVision         := HttpSession->oRequests[val(nIndice)]:CVISION
	oOrg:cEmployeeFil    := HttpSession->oRequests[val(nIndice)]:CBRANCH
   	If HttpSession->lR7 .Or. ( ValType(HttpSession->RHMat) != "U" .And. !Empty(HttpSession->RHMat) )
		oOrg:cRegistration   := HttpSession->oRequests[val(nIndice)]:CREGISTRATION
	EndIf   
	oOrg:cEmployeeSolFil := HttpSession->aUser[2]
	oOrg:cRegistSolic	 := HttpSession->aUser[3]
	oOrg:cRequestType	 := HttpSession->cTypeRequest 

	If (lOk:= oOrg:GetStructure())
		If HttpPost->lPontoRH == ".T."
			aRetorno := ExecBlock("PontoRH",.F.,.F.,{"3", HttpSession->oRequests[1]:CBRANCH, Cod, HttpPost->txtvisao,nil,nil,HttpPost->txtobs,HttpSession->aUser[2],HttpSession->aUser[3]})
			If !aRetorno[1]
				lOk   := .F.
				cErro := aRetorno[2]
			EndIf
		Else
	
	        oObj := WsRhRequest():New()
			WsChgURL(@oObj, "RHREQUEST.APW")   
			
			//busca filial e matricula do paritipante logado
			GetMat()
	        
			oObj:oWsRequest	             			:= RHREQUEST_TREQUEST():New()
			oObj:oWsRequest:cBranch      			:= HttpSession->aUser[2]
			oObj:oWsRequest:cRegistration			:= HttpSession->aUser[3]
			oObj:oWsRequest:cCode        			:= HttpSession->oRequests[val(nIndice)]:cCode
			oObj:oWsRequest:cObservation 			:= Alltrim(HttpPost->txtobs)
			oObj:oWsRequest:cApproverBranch		   	:= oOrg:OWSGETSTRUCTURERESULT:oWSLISTOFEMPLOYEE:OWSDATAEMPLOYEE[1]:cSupFilial
			oObj:oWsRequest:cApproverRegistration  	:= oOrg:OWSGETSTRUCTURERESULT:oWSLISTOFEMPLOYEE:OWSDATAEMPLOYEE[1]:cSupRegistration
			oObj:oWsRequest:nApproverLevel		   	:= oOrg:OWSGETSTRUCTURERESULT:oWSLISTOFEMPLOYEE:OWSDATAEMPLOYEE[1]:nLevelSup
					
			If oObj:ApproveRequest()
		   		lOk := .T.
		 	Else
		    	cErro := PWSGetWSError()
		    	lOk := .F.
		  	EndIf
		EndIf    
	EndIf    
	If lOk
    	HttpGet->nIndice := nIndice
        HttpGet->msg := STR0004 // "Aprovacao Gravada com sucesso"

        If(nOperacao == "4")
		    W_PWSA115()
		Else 
	        W_PWSA140()
	    EndIf
	Else
		HttpSession->_HTMLERRO := {STR0001, PWSGetWSError(), "W_PWSA00C.APW"} //"Erro" 
		Return ExecInPage("PWSAMSG" )
	EndIf 

WEB EXTENDED END

Return cHtml 


/*******************************************************************
* Funcao: PWSA144
* Autor: Alex Adriano Oliveira
* Data: 08/12/09
* Reprovacao de transferencia
********************************************************************/
Web Function PWSA144()

Local cHtml   	:= ""
Local oObj    
Local oOrg    
Local nIndice 	:= HttpSession->nIndiceSolic
Local nOperacao := HttpSession->nOperacao

WEB EXTENDED INIT cHtml START "InSite"

        oObj := WsRhRequest():New()
		WsChgURL(@oObj, "RHREQUEST.APW")   
		
		oOrg := WSORGSTRUCTURE():New()
	    WsChgURL(@oOrg,"ORGSTRUCTURE.APW")
	     	
	    oOrg:cParticipantID 	:= HttpSession->cParticipantID
	    oOrg:cVision			:= HttpSession->aInfRotina:cVisao                       	
	    If HttpSession->lR7 .Or. ( ValType(HttpSession->RHMat) != "U" .And. !Empty(HttpSession->RHMat) )
	        oOrg:cRegistration := HttpSession->RHMat
	    EndIf   

		If oOrg:GetStructure() 
			//busca filial e matricula do paritipante logado
			GetMat()
	        
			oObj:oWsRequest	             			:= RHREQUEST_TREQUEST():New()
			oObj:oWsRequest:cBranch      			:= HttpSession->aUser[2]
			oObj:oWsRequest:cRegistration			:= HttpSession->aUser[3]
			oObj:oWsRequest:cCode   	    		:= HttpSession->oRequests[val(nIndice)]:cCode
			oObj:oWsRequest:cObservation 			:= Alltrim(HttpPost->txtobs)
			oObj:oWsRequest:cApproverBranch		   	:= oOrg:OWSGETSTRUCTURERESULT:oWSLISTOFEMPLOYEE:OWSDATAEMPLOYEE[1]:cSupFilial
			oObj:oWsRequest:cApproverRegistration  	:= oOrg:OWSGETSTRUCTURERESULT:oWSLISTOFEMPLOYEE:OWSDATAEMPLOYEE[1]:cSupRegistration
			oObj:oWsRequest:nApproverLevel		   	:= oOrg:OWSGETSTRUCTURERESULT:oWSLISTOFEMPLOYEE:OWSDATAEMPLOYEE[1]:nLevelSup
					
			If oObj:ReproveRequest()
			    	HttpGet->nIndice := nIndice
		        	HttpGet->msg := STR0005 //"Reprovacao Gravada com sucesso"
		    
			    If(nOperacao == "4")
				    W_PWSA115()
				Else 
			        W_PWSA140()
			    EndIf
			Else
				HttpSession->_HTMLERRO := {STR0001, PWSGetWSError(), "W_PWSA00C.APW"} //"Erro" 
				Return ExecInPage("PWSAMSG" )
			EndIf 
		Else
			HttpSession->_HTMLERRO := {STR0001, PWSGetWSError(), "W_PWSA00C.APW"}		//"Erro" 
			Return ExecInPage("PWSAMSG" )
		EndIf 		

WEB EXTENDED END

Return cHtml 