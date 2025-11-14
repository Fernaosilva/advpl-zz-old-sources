#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBEX.CH"   
#include "PWSA130.CH"

/*******************************************************************
* Funcao: PWSA130
* Autor: Alex Adriano de Oliveira
* Data: 07/12/2009
* Solicitacao de Desligamento
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Uso       ³ RH/Portais                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Atualizacoes sofridas desde a Construcao Inicial.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Analista     ³ Data   ³FNC:            ³  	Motivo da Alteracao         ³±± 
±±³Marcelo Faria |16/02/11|00000023761/2010|Padronizacao do serviço de soli-³±±
±±³              |        |Chamado:        |citacao de desligamento, como   ³±±
±±³              |        |SCYFGD          |outros serviços de solicitacao  ³±±
±±³              |        |                |disponibilizados no Portal.     ³±±
±±³Allyson M     |25/03/14|TPBAFB          |-Ajusta na busca do superior do ³±±
±±³              |        |                |funcionario p/ aprovacao do     ³±±
±±³              |        |                |desligamento.                   ³±±
±±³Renan Borges  ³30/04/15³TSAHW4          ³Ajuste para verificar se compat.³±±
±±³              ³        ³                ³referente ao índice na AI8 foi  ³±±
±±³              ³        ³                ³executado.                      ³±±
±±³Renan Borges  ³22/06/15³TSJIVG          ³Ajuste para apenas carregar a pa³±±
±±³              ³        ³                ³gina se não houver erro na carga³±±
±±³              ³        ³                ³da estrutura organizacional.    ³±±
±±³Renan Borges  ³21/11/16³TVCQB0          ³Ajuste ao utilizar Visão por    ³±±
±±³              ³        ³                ³ Departamento e realizar a soli-³±±
±±³              ³        ³                ³tação para um membro da equipe, ³±±
±±³              ³        ³                ³seja carregado o aprovador cor- ³±± 
±±³              ³        ³                ³retamente, quando o responsável ³±± 
±±³              ³        ³                ³pelo departamento estiver em um ³±± 
±±³              ³        ³                ³departamento diferente ao do so-³±± 
±±³              ³        ³                ³licitante.                      ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Web Function PWSA130()

	Local cHtml   	:= ""

	WEB EXTENDED INIT cHtml START "InSite"	              
		HttpSession->cTypeRequest := "6"		// Demissao - Desligamento
		HttpGet->titulo           := STR0002 	//"Solicitacao de Desligamento"
		HttpSession->aStructure   := {}
		HttpSession->cHierarquia  := ""
		
		If HTTPSession->lExecCompat		
			RHALERT( "", STR0006, STR0007, "W_PWSA00C.APW" )	//"Atenção"###"Contate o administrador para aplicar o compatibilizador 05 - Criação do índice de rotina na tabela AI8 do compatibilizador do módulo SIGATCF."
		Else
			fGetInfRotina("W_PWSA130.APW")
			GetMat()								//Pega a Matricula e a filial do participante logado
	
			//cHtml := ExecInPage("PWSA130A")
			cHtml := ExecInPage("PWSA120A")
		EndIf
	WEB EXTENDED END
Return cHtml


/*******************************************************************
* Funcao: PWSA131
* Autor: Alex Adriano de Oliveira
* Data: 07/12/2009
* Solicitacao de desligamento - interacao
********************************************************************/
Web Function PWSA131()

Local cHtml   	:= ""
Local nIndice 	:= 0
Local oDeslig
Local oRequest

if(valtype(HttpGet->nIndice) != "U")
   nIndice := val(HttpGet->nIndice) 
endif

WEB EXTENDED INIT cHtml START "InSite"  
	If Empty( HttpSession->_HTMLERRO )
		// Seleciona Tipo de consulta padrao para tipo de desligamento
		if (cPaisLoc == "BRA") 
			HttpSession->cConsPadrao := "X32" 					//Brasil (padrao ou fase4)
		else
			if (HttpSession->lFase4)							// Fase4
				DO CASE
					CASE cPaisLoc == "ARG" 
							HttpSession->cConsPadrao := "S12ARG" //Argentina
					CASE cPaisLoc == "MEX" 
							HttpSession->cConsPadrao := "X61MEX" //Mexico
					CASE cPaisLoc == "PTG" 
							HttpSession->cConsPadrao := "S21PTG" //Portugal
					CASE cPaisLoc == "VEN" 
							HttpSession->cConsPadrao := "S05VEN" //Venezuela
					CASE cPaisLoc == "ANG" 
							HttpSession->cConsPadrao := "S15ANG" //Angola						
					CASE cPaisLoc == "HAI" 
							HttpSession->cConsPadrao := "S02HAI" //Haiti
					CASE cPaisLoc == "PER" 
							HttpSession->cConsPadrao := "S25PER" //Peru
					CASE cPaisLoc == "COL" 
							HttpSession->cConsPadrao := "S24COL" //Colombia						
				ENDCASE
	        else
				if (cPaisLoc == "ARG")		                    // Padrao
					HttpSession->cConsPadrao := "X68"			// Argentina
				else			
					HttpSession->cConsPadrao := "X61"           // Outros paises
				Endif
			Endif		
		Endif
	
		 //Pega filial e matricula do participante
	    GetMat() 
	
	   	If (HttpGet->nOperacao == "1")  
	   		HttpSession->DadosFunc := HttpSession->aStructure[val(HttpGet->nIndice)]
	   	ElseIf (HttpGet->nOperacao == "3") .Or. (HttpGet->nOperacao == "4")
			oRequest := HttpSession->oRequests[val(HttpGet->nIndiceSolic)]
			oDeslig  := WSClassNew("RHREQUEST_TTermination")
			
			oDeslig:cType    	:= PegaValores(oRequest,"RX_COD")
			HttpPost->cDType	:= PegaValores(oRequest,"RX_TXT")
			oDeslig:cNewHire 	:= PegaValores(oRequest,"TMP_NOVAC")
			HttpPost->Deslig    := oDeslig
		EndIf
	
	    cHtml := ExecInPage( "PWSA131" )  
	EndIf
	
WEB EXTENDED END
Return cHtml
 
 
/*******************************************************************
* Funcao: PWSA132
* Autor: Alex Adriano de Oliveira
* Data: 08/12/2009
* Solicitacao de desligamento - Gravacao
********************************************************************/
Web Function PWSA132()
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
	    //Pega filial e matricula do participante
	    GetMat() 
	
		oOrg:oWSREQUEST:cApproverBranch		   	:= oOrg2:OWSGETSTRUCTURERESULT:oWSLISTOFEMPLOYEE:OWSDATAEMPLOYEE[1]:cSupFilial
		oOrg:oWSREQUEST:cApproverRegistration  	:= oOrg2:OWSGETSTRUCTURERESULT:oWSLISTOFEMPLOYEE:OWSDATAEMPLOYEE[1]:cSupRegistration
		oOrg:oWSREQUEST:nApproverLevel		   	:= oOrg2:OWSGETSTRUCTURERESULT:oWSLISTOFEMPLOYEE:OWSDATAEMPLOYEE[1]:nLevelSup

		oOrg:oWSREQUEST:cSTARTERREGISTRATION 	:= HttpSession->aUser[3] //Filial do solicitante
		oOrg:oWSREQUEST:cStarterBranch			:= HttpSession->aUser[2] //matricula do solicitante
		oOrg:oWSREQUEST:cBRANCH 				:= HttpPost->cFilFun 	 //filial do participante
		oOrg:oWSREQUEST:cREGISTRATION 			:= HttpPost->cMatFun 	 //matricula do participante
		oOrg:oWSREQUEST:cVISION 				:= HttpSession->aInfRotina:cVisao
		oOrg:oWSREQUEST:cOBSERVATION    		:= Alltrim(HttpPost->txtobs)

		oOrg:oWSTERMINATIONREQUEST:cNEWHIRE		:= HttpPost->ddlgera 	 //gera nova?
		oOrg:oWSTERMINATIONREQUEST:cTYPE		:= HttpPost->txttipo	 //tipo

		If oOrg:ADDTERMINATIONREQUEST()
			cRetorno := oOrg:cADDTERMINATIONREQUESTRESULT
			HttpGet->msg := STR0003 //"Operacao realizada com sucesso"
			
			If(nOperacao == "4")
			    W_PWSA115()
			Else 
		        W_PWSA130()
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


/****************************************************************************
* Funcao: PWSA135
* Autor: Marcelo M Faria
* Data: 24/02/11
* Solicitacao de Desligamento - Busca descricao do tipo de desligamento
* As consultas padroes referentes ao tipo, nao foram alteradas para incluir
* o retorno da descricao, pois poderia afetar o resultado de telas no remote
*****************************************************************************/
Web Function PWSA135()
	Local cHtml := ""
	Local cKey	:= ""
	
	WEB EXTENDED INIT cHtml	
		oObj := WSRHRequest():New()
		WsChgURL(@oObj,"RHREQUEST.APW")  

		cKey := HttpGet->cTip
		cKey += HttpGet->cChav

		oObj:cTableSearch   := HttpGet->cTab
		oObj:cTableIndex    := HttpGet->cInd
		oObj:cKeyField      := cKey
		oObj:cFieldResponse := HttpGet->cRet
		
		If oObj:GetDescription()
    	   cHtml := oObj:cGetDescriptionResult
		EndIf

	WEB EXTENDED END
RETURN cHtml