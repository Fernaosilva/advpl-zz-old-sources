#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBEX.CH"

Web Function PWSA340()
	Local cHtml := ""
	Local oWSArtifact
	Local nI
	Local nTam
	
	HttpCTType("text/html; charset=ISO-8859-1")	
	
	WEB EXTENDED INIT cHtml START "InSite"	
		fGetInfRotina("W_PWSA340.APW")
		GetMat()					
		oWSArtifact := WSRHArtifact():New()    
		WsChgURL(@oWSArtifact, "RHARTIFACT.APW")
		                     
		oWSArtifact:cRegistration	:= HttpSession->aUser[3] //Filial
		oWSArtifact:cBranch	 		:= HttpSession->aUser[2] //Matricula
	
		If oWSArtifact:BrowseArtifact()
			aArtifactList	:= oWSArtifact:oWSBrowseArtifactResult:oWSItens:oWStArtifactList
			nTam := Len(aArtifactList)
			For nI := 1 To nTam
			   	If !Empty(aArtifactList[nI]:cAlias) .AND. !Empty(aArtifactList[nI]:cCodeCriter)
					
					oWSArtifact:cAlias		:= aArtifactList[nI]:cAlias 
					oWSArtifact:cCodeCriter	:= aArtifactList[nI]:cCodeCriter
					
					If oWSArtifact:GetCriterArtifact()
						If ! oWSArtifact:lGetCriterArtifactResult 
							aArtifactList[nI]:cActionLink	:= ''
							aArtifactList[nI]:cCode			:= ''
							aArtifactList[nI]:cCodeCriter 	:= ''
							aArtifactList[nI]:cMessage    	:= ''
							aArtifactList[nI]:cTitleLink  	:= ''							
							aArtifactList[nI]:cTypeArtef  	:= ''
						EndIf
					EndIf 
				EndIf
			Next nI
			
			If oWSArtifact:GetConfigArtifact()
				aConfigList := oWSArtifact:OWSGetConfigArtifactResult:OWSItens:OWStConfigArtifactList
			Else
				HttpSession->_HTMLERRO := { "Erro", PWSGetWSError(), "W_PWSA000.APW" }
				Return ExecInPage("PWSAMSG" )
			EndIf
		Else
			HttpSession->_HTMLERRO := { "Erro", PWSGetWSError(), "W_PWSA000.APW" }
			Return ExecInPage("PWSAMSG" )
		EndIf

		cHtml := ExecInPage("PWSA340")
	WEB EXTENDED END

Return cHtml