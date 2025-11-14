#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBEX.CH"

/*************************************************************/
/* Apresenta formulario para inclusao 						 */
/*************************************************************/
Web Function PWSR010A()	//GetCurriculum

Local cHtml := ""
Local oObj

WEB EXTENDED INIT cHtml //START "InSite"

	oObj := WSRHCURRICULUM():New()
	WsChgURL(@oObj,"RHCURRICULUM.APW")

	HttpSession->cCurricCpf 	:= HttpGet->cCurricCpf
	HttpSession->cCurricPass 	:= HttpGet->cCurricPass
	
	If !Empty( HttpSession->cCurricCpf ) //.And. !Empty( HttpSession->cCurricPass ) //Vem do PWSR000
		If oObj:GETCURRICULUM( "MSALPHA", HttpSession->cCurricCpf, HttpSession->cCurricPass, 1 )       

			HttpSession->GETCURRICULUM 	:= {oObj:oWSGETCURRICULUMRESULT:oWSCURRIC1}
			HttpSession->GETTABLES 		:= {oObj:oWSGETCURRICULUMRESULT:oWSCURRIC2}
			
			If AllTrim(HttpSession->cCurricPass) == "654321"
	           HttpPost->cScript := "<script>alert('Troque sua senha de acesso.')</script>"
    	    EndIf

			cHtml += ExecInPage( "PWSR010" )
		
		Else
			Return RHALERT( "", "Portal Candidato", "CPF ou Senha invalido.", "W_PWSR000.APW" ) 

		EndIf
	Else
		Return RHALERT( "", "Portal Candidato", "CPF deve ser informado.", "W_PWSR000.APW" )

	EndIf

WEB EXTENDED END

Return cHtml

/*************************************************************/
/* Apresenta formulario para atualizacao					 */
/*************************************************************/
Web Function PWSR010B()	//GetCurriculum

Local cHtml := ""
Local oObj       


WEB EXTENDED INIT cHtml //START "InSite"

	oObj := WSRHCURRICULUM():New()
	WsChgURL(@oObj,"RHCURRICULUM.APW")

	If !Empty(HttpGet->cCurricCpf)
		HttpSession->cCurricCpf 	:= HttpGet->cCurricCpf
		HttpSession->cCurricPass 	:= HttpGet->cCurricPass
	EndIf
	
	If !Empty( HttpSession->cCurricCpf ) //.And. !Empty( HttpSession->cCurricPass ) //Vem do PWSR000
		If oObj:GETCURRICULUM( "MSALPHA", HttpSession->cCurricCpf, HttpSession->cCurricPass, 2 )       

			HttpSession->GETCURRICULUM 	:= {oObj:oWSGETCURRICULUMRESULT:oWSCURRIC1}
			HttpSession->GETTABLES 		:= {oObj:oWSGETCURRICULUMRESULT:oWSCURRIC2}
                                            
			If AllTrim(HttpSession->cCurricPass) == "654321"
	           HttpPost->cScript := "<script>alert('Troque sua senha de acesso.')</script>"
    	    EndIf
           
			cHtml += ExecInPage( "PWSR010" )
		
		Else
			Return RHALERT( "", "Portal Candidato", "CPF ou Senha invalido.", "W_PWSR00D.APW" ) 

		EndIf
	Else
		Return RHALERT( " ", "Portal Candidato", "CPF deve ser informado.", "W_PWSR00D.APW" )

	EndIf

WEB EXTENDED END

Return cHtml
              

//************************************************************/
// Gravacao do Curriculo (Todos os dados) - Grava e Sai
//************************************************************/
Web Function PWSR011()

Local cHtml 		:= "W_PWSR010"
Local oObj

WEB EXTENDED INIT cHtml //START "InSite"


	oObj := WSRHCURRICULUM():New()
	WsChgURL(@oObj,"RHCURRICULUM.APW")

	oObj:oWSCURRIC1:oWSUSERFIELDS 			:= RHCURRICULUM_ARRAYOFUSERFIELD():New() 

	Pwsr010Atu( @oObj:oWsCurric1 ) 	//Atualiza Objeto com dados Pessoais
    
	oObj:oWsCurric1:oWsListOfHistory 		:= HTTPSESSION->GETCURRICULUM[1]:OWSLISTOFHISTORY 
	oObj:oWsCurric1:oWsListOfCourses 		:= HTTPSESSION->GETCURRICULUM[1]:OWSLISTOFCOURSES 
	oObj:oWsCurric1:oWsListOfGraduation 	:= HTTPSESSION->GETCURRICULUM[1]:OWSLISTOFGRADUATION 
	oObj:oWsCurric1:oWsListOfLanguages 		:= HTTPSESSION->GETCURRICULUM[1]:OWSLISTOFLANGUAGES 
	oObj:oWsCurric1:oWsListOfCertification 	:= HTTPSESSION->GETCURRICULUM[1]:OWSLISTOFCERTIFICATION
		
	If oObj:SETCURRICULUM( "MSALPHA", oObj:oWSCURRIC1 )	//Dados Pessoais 

//		Return RHALERT( "", "Curriculo", "Agradecemos seu interesse e confirmamos seu cadastramento em nosso banco de curriculos!, "W_PWSR00C.APW")

		cLinha1 := "Confirmamos o cadastramento de seu curriculum!" +chr(10)+chr(13)
		cLinha2 := "Informamos que seus dados profissionais serão considerados para nossas oportunidades em aberto."+chr(10)+chr(13)
		cLinha3 := "A Microsiga agradece seu interesse."+chr(10)+chr(13)
		cLinha4 := "Relações Humanas"		     
		
//		Return RHALERT( "", "Junte-se a Nós", cLinha1 + cLinha2 + cLinha3 + cLinha4, "W_PWSR00C.APW")
		cHtml := ExecInPage( "PWSRFECHAR.APW" )
        Return cHtml
	Else
		Return RHALERT( "", "Erro", "Falha na gravação", "W_PWSR010.APW" )
	EndIf

WEB EXTENDED END          

//************************************************************/
// Gravacao do Curriculo (Todos os dados) - Grava e Continua
//************************************************************/
Web Function PWSR011A()

Local cHtml 		:= "W_PWSR010"
Local oObj

WEB EXTENDED INIT cHtml //START "InSite"


	oObj := WSRHCURRICULUM():New()
	WsChgURL(@oObj,"RHCURRICULUM.APW")

	oObj:oWSCURRIC1:oWSUSERFIELDS 			:= RHCURRICULUM_ARRAYOFUSERFIELD():New() 

	Pwsr010Atu( @oObj:oWsCurric1 ) 	//Atualiza Objeto com dados Pessoais
    
	oObj:oWsCurric1:oWsListOfHistory 		:= HTTPSESSION->GETCURRICULUM[1]:OWSLISTOFHISTORY 
	oObj:oWsCurric1:oWsListOfCourses 		:= HTTPSESSION->GETCURRICULUM[1]:OWSLISTOFCOURSES 
	oObj:oWsCurric1:oWsListOfGraduation 	:= HTTPSESSION->GETCURRICULUM[1]:OWSLISTOFGRADUATION 
	oObj:oWsCurric1:oWsListOfLanguages 		:= HTTPSESSION->GETCURRICULUM[1]:OWSLISTOFLANGUAGES 
	oObj:oWsCurric1:oWsListOfCertification 	:= HTTPSESSION->GETCURRICULUM[1]:OWSLISTOFCERTIFICATION
		
	If oObj:SETCURRICULUM( "MSALPHA", oObj:oWSCURRIC1 )	//Dados Pessoais 

		Return RHALERT( "", "Curriculo", "Gravacao realizada com sucesso.", "W_PWSR010B.APW")
		
	Else
		Return RHALERT( "", "Erro", "Falha na gravação", "W_PWSR010.APW" )
	EndIf

WEB EXTENDED END          


/*************************************************************/
/* Manutencao de Item de Historico na HttpSession / Oobj     */
/*************************************************************/
Web Function PWSR012()

Local cHtml := ""
Local oObj
Local nx	:= 0           
Local cTipo	:= HttpPost->cTipo
Local nI	:= Val(HttpPost->nI)

WEB EXTENDED INIT cHtml //START "InSite"

	oObj := WSRHCURRICULUM():New()
	WsChgURL(@oObj,"RHCURRICULUM.APW")
		
    oObj:oWsCurric1:oWsListOfHistory := HTTPSESSION->GETCURRICULUM[1]:OWSLISTOFHISTORY 
	
	If cTipo == "1"	//Inclusao
		aAdd( oObj:oWsCurric1:oWsListOfHistory:oWSHISTORY, RHCURRICULUM_HISTORY():New() )
		nx := Len( oObj:oWsCurric1:oWsListOfHistory:oWSHISTORY )
	
		oObj:oWsCurric1:oWsListOfHistory:oWSHISTORY[nx]:cCompany  		:= HttpPost->cCompany
		oObj:oWsCurric1:oWsListOfHistory:oWSHISTORY[nx]:cFunctionCode	:= HttpPost->cFunctionCode
		oObj:oWsCurric1:oWsListOfHistory:oWSHISTORY[nx]:dAdmissionDate 	:= Ctod(HttpPost->dAdmissionDate)
		oObj:oWsCurric1:oWsListOfHistory:oWSHISTORY[nx]:dDismissalDate	:= Ctod(HttpPost->dDismissalDate)
		oObj:oWsCurric1:oWsListOfHistory:oWSHISTORY[nx]:cActivity		:= HttpPost->cActivity
        
        //Limpa variaveis
		HttpPost->cCompany			:= ""
		HttpPost->cFunctionCode		:= ""
		HttpPost->dAdmissionDate	:= ""
		HttpPost->dDismissalDate	:= ""
		HttpPost->cActivity			:= ""
  
		Pwsr010Atu( @oObj:oWsCurric1 )

		//Reposiciona o foco no Botao incluir apos clicar
		HttpPost->cScript := "<script>form10.Incluir_Historico.focus();</script>"
							
		Return ExecInPage( "PWSR010" )
		
    ElseIf cTipo == "2"	//Alteracao
      
	    Pwsr010Atu( @oObj:oWsCurric1 )
	    
    	If Len( oObj:oWsCurric1:oWsListOfHistory:oWSHISTORY ) > 0
    	
			HttpPost->cCompany 			:= oObj:oWsCurric1:oWsListOfHistory:oWSHISTORY[ni]:cCompany
			HttpPost->cFunctionCode 	:= oObj:oWsCurric1:oWsListOfHistory:oWSHISTORY[ni]:cFunctionCode
			HttpPost->dAdmissionDate 	:= Dtoc(oObj:oWsCurric1:oWsListOfHistory:oWSHISTORY[ni]:dAdmissionDate)
			HttpPost->dDismissalDate 	:= Dtoc(oObj:oWsCurric1:oWsListOfHistory:oWSHISTORY[ni]:dDismissalDate)
			HttpPost->cActivity 		:= oObj:oWsCurric1:oWsListOfHistory:oWSHISTORY[ni]:cActivity    	

	        aDel( oObj:oWsCurric1:oWsListOfHistory:oWSHISTORY, nI )
	        aSize( oObj:oWsCurric1:oWsListOfHistory:oWSHISTORY, len( oObj:oWsCurric1:oWsListOfHistory:oWSHISTORY ) - 1 )
	        
	    EndIf
	    
   		//Reposiciona o foco no Botao incluir apos clicar
		HttpPost->cScript := "<script>form10.Incluir_Historico.focus();</script>"
		
	    Return ExecInPage( "PWSR010" )
                      
    ElseIf cTipo == "3"	//Exclusao
    	If Len( oObj:oWsCurric1:oWsListOfHistory:oWSHISTORY ) > 0
	        aDel( oObj:oWsCurric1:oWsListOfHistory:oWSHISTORY, nI )
	        aSize( oObj:oWsCurric1:oWsListOfHistory:oWSHISTORY, len( oObj:oWsCurric1:oWsListOfHistory:oWSHISTORY ) - 1 )
	    EndIf
	    
	    Pwsr010Atu( @oObj:oWsCurric1 ) 
	    
   		//Reposiciona o foco no Botao incluir apos clicar
		HttpPost->cScript := "<script>form10.Incluir_Historico.focus();</script>"
	                           
	    Return ExecInPage( "PWSR010" )
    EndIf
    
WEB EXTENDED END


/*************************************************************/
/* Manutencao de Item de Curso na HttpSession / Oobj         */
/*************************************************************/
Web Function PWSR013()

Local cHtml := ""
Local oObj
Local nx	:= 0
Local cTipo	:= HttpPost->cTipo
Local nI	:= Val(HttpPost->nI)

WEB EXTENDED INIT cHtml //START "InSite"

	oObj := WSRHCURRICULUM():New()
	WsChgURL(@oObj,"RHCURRICULUM.APW")
		
    oObj:oWsCurric1:oWsListOfCourses := HTTPSESSION->GETCURRICULUM[1]:OWSLISTOFCOURSES 
	                          
	If cTipo == "1"	//Inclusao
		aAdd( oObj:oWsCurric1:oWsListOfCourses:oWSCOURSES, RHCURRICULUM_COURSES():New() )
		nx := Len( oObj:oWsCurric1:oWsListOfCourses:oWSCOURSES )
		
		oObj:oWsCurric1:oWsListOfCourses:oWSCOURSES[nx]:DGRADUATIONDATE  		:= Ctod(HttpPost->dGraduationDate3)
		oObj:oWsCurric1:oWsListOfCourses:oWSCOURSES[nx]:CTYPE		 			:= "4"
		oObj:oWsCurric1:oWsListOfCourses:oWSCOURSES[nx]:CCOURSECODE 			:= HttpPost->cCourseCode3
		oObj:oWsCurric1:oWsListOfCourses:oWSCOURSES[nx]:CENTITY 				:= HttpPost->cEntity3
		oObj:oWsCurric1:oWsListOfCourses:oWSCOURSES[nx]:CCOURSEDESCR			:= ""
		oObj:oWsCurric1:oWsListOfCourses:oWSCOURSES[nx]:CEMPLOYCOURSE			:= ""
		oObj:oWsCurric1:oWsListOfCourses:oWSCOURSES[nx]:CEMPLOYDESCCOURSE		:= ""
		oObj:oWsCurric1:oWsListOfCourses:oWSCOURSES[nx]:CEMPLOYENTITY			:= ""
		oObj:oWsCurric1:oWsListOfCourses:oWSCOURSES[nx]:CEMPLOYDESCENTITY		:= ""
	     
	 	//Limpar Variaveis
	 	HttpPost->dGraduationDate3	:= ""
	 	HttpPost->cCourseCode3      := ""
	 	HttpPost->cEntity3          := ""
	 	
		Pwsr010Atu( @oObj:oWsCurric1 )

		//Reposiciona o foco no Botao incluir apos clicar
		HttpPost->cScript := "<script>form10.Incluir_Curso.focus();</script>"
									
    	Return ExecInPage( "PWSR010" )
	
	ElseIf cTipo == "2"	//Alteracao
        
        Pwsr010Atu( @oObj:oWsCurric1 )     
        
    	If Len( oObj:oWsCurric1:oWsListOfCourses:oWSCOURSES ) > 0
    	
            HttpPost->dGraduationDate3	:= Dtoc(oObj:oWsCurric1:oWsListOfCourses:oWSCOURSES[ni]:DGRADUATIONDATE)
			HttpPost->cCourseCode3 		:= oObj:oWsCurric1:oWsListOfCourses:oWSCOURSES[ni]:CCOURSECODE 		
			HttpPost->cEntity3 			:= oObj:oWsCurric1:oWsListOfCourses:oWSCOURSES[ni]:CENTITY 				

	        aDel( oObj:oWsCurric1:oWsListOfCourses:oWSCOURSES, nI )
	        aSize( oObj:oWsCurric1:oWsListOfCourses:oWSCOURSES, len( oObj:oWsCurric1:oWsListOfCourses:oWSCOURSES ) - 1 )
	    EndIf
        
   		//Reposiciona o foco no Botao incluir apos clicar
		HttpPost->cScript := "<script>form10.Incluir_Curso.focus();</script>"
		             
    	Return ExecInPage( "PWSR010" )
    
    ElseIf cTipo == "3"	//Exclusao
    	If Len( oObj:oWsCurric1:oWsListOfCourses:oWSCOURSES ) > 0
	        aDel( oObj:oWsCurric1:oWsListOfCourses:oWSCOURSES, nI )
	        aSize( oObj:oWsCurric1:oWsListOfCourses:oWSCOURSES, len( oObj:oWsCurric1:oWsListOfCourses:oWSCOURSES ) - 1 )
	    EndIf
	    
	    Pwsr010Atu( @oObj:oWsCurric1 )
	    
	    //Reposiciona o foco no Botao incluir apos clicar
		HttpPost->cScript := "<script>form10.Incluir_Curso.focus();</script>"
		
	    Return ExecInPage( "PWSR010" )
    EndIf

WEB EXTENDED END 

 
/*************************************************************/
/* Manutencao de Item de Qualificacao na HttpSession / Oobj  */
/*************************************************************/
Web Function PWSR014()

Local cHtml := ""
Local oObj
Local nx	:= 0                
Local cTipo	:= HttpPost->cTipo
Local nI	:= Val(HttpPost->nI)

WEB EXTENDED INIT cHtml //START "InSite"

	oObj := WSRHCURRICULUM():New()
	WsChgURL(@oObj,"RHCURRICULUM.APW")
		
	oObj:oWsCurric1:oWsListOfQualification := HTTPSESSION->GETCURRICULUM[1]:OWSLISTOFQualification

	If cTipo == "1"	//Inclusao	
		aAdd( oObj:oWsCurric1:oWsListOfQualification:oWSQualification, RHCURRICULUM_Qualification():New() )
		nx := Len( oObj:oWsCurric1:oWsListOfHistory:oWSHISTORY )
		 
		oObj:oWsCurric1:oWsListOfQualification:oWSQualification[nx]:cFactor  	:= HttpPost->cFactor1
		oObj:oWsCurric1:oWsListOfQualification:oWSQualification[nx]:cDegree 	:= HttpPost->cDegree1
		                  
		//Limpar Variaveis
		HttpPost->cFactor1 := ""
		HttpPost->cDegree1 := ""
		
		Pwsr010Atu( @oObj:oWsCurric1 )			          
		
		//Reposiciona o foco no Botao incluir apos clicar
		HttpPost->cScript := "<script>form10.Incluir_Qualification.focus();</script>"
		
		Return ExecInPage( "PWSR010" )
		
	ElseIf cTipo == "2"	//Alteracao
             
 		Pwsr010Atu( @oObj:oWsCurric1 )
        
    	If Len( oObj:oWsCurric1:oWsListOfQualification:oWSQualification ) > 0
    	
    		HttpPost->cFactor1 	:=	oObj:oWsCurric1:oWsListOfQualification:oWSQualification[ni]:cFactor  	
		 	HttpPost->cDegree1 	:=	oObj:oWsCurric1:oWsListOfQualification:oWSQualification[ni]:cDegree 

	        aDel( oObj:oWsCurric1:oWsListOfQualification:oWSQualification, nI )
	        aSize( oObj:oWsCurric1:oWsListOfQualification:oWSQualification, len( oObj:oWsCurric1:oWsListOfQualification:oWSQualification ) - 1 )
	    EndIf
		
		//Reposiciona o foco no Botao incluir apos clicar
		HttpPost->cScript := "<script>form10.Incluir_Qualification.focus();</script>"
		             
	    Return ExecInPage( "PWSR010" )
    
    ElseIf cTipo == "3"	//Exclusao
    	If Len( oObj:oWsCurric1:oWsListOfQualification:oWSQualification ) > 0
	        aDel( oObj:oWsCurric1:oWsListOfQualification:oWSQualification, nI )
	        aSize( oObj:oWsCurric1:oWsListOfQualification:oWSQualification, len( oObj:oWsCurric1:oWsListOfQualification:oWSQualification ) - 1 )
	    EndIf
	    
	    Pwsr010Atu( @oObj:oWsCurric1 )
	    
   		//Reposiciona o foco no Botao incluir apos clicar
		HttpPost->cScript := "<script>form10.Incluir_Qualification.focus();</script>"
		
	    Return ExecInPage( "PWSR010" )
    EndIf

WEB EXTENDED END


/*************************************************************/
/* Manutencao de Item de Formacao na HttpSession / Oobj      */
/*************************************************************/
Web Function PWSR015()

Local cHtml := ""
Local oObj
Local nx	:= 0               
Local cTipo	:= HttpPost->cTipo
Local nI	:= Val(HttpPost->nI)

WEB EXTENDED INIT cHtml //START "InSite"

	oObj := WSRHCURRICULUM():New()
	WsChgURL(@oObj,"RHCURRICULUM.APW")
		
	oObj:oWsCurric1:oWsListOfGraduation := HTTPSESSION->GETCURRICULUM[1]:OWSLISTOFGraduation

	If cTipo == "1"	//Inclusao	
		aAdd( oObj:oWsCurric1:oWsListOfGraduation:oWSGraduation, RHCURRICULUM_Graduation():New() )
		nx := Len( oObj:oWsCurric1:oWsListOfGraduation:oWSGraduation )
		
		oObj:oWsCurric1:oWsListOfGraduation:oWSGraduation[nx]:DGRADUATIONDATE  	:= Ctod(HttpPost->dGraduationDate1)
		oObj:oWsCurric1:oWsListOfGraduation:oWSGraduation[nx]:CTYPE	 			:= "1"
		oObj:oWsCurric1:oWsListOfGraduation:oWSGraduation[nx]:CCOURSECODE 		:= HttpPost->cCourseCode1
		oObj:oWsCurric1:oWsListOfGraduation:oWSGraduation[nx]:CENTITY 			:= HttpPost->cEntity1
		oObj:oWsCurric1:oWsListOfGraduation:oWSGraduation[nx]:CGRADE 			:= HttpPost->cGrade1
		oObj:oWsCurric1:oWsListOfGraduation:oWSGraduation[nx]:CCOURSEDESCR		:= ""
		oObj:oWsCurric1:oWsListOfGraduation:oWSGraduation[nx]:CEMPLOYCOURSE		:= ""
		oObj:oWsCurric1:oWsListOfGraduation:oWSGraduation[nx]:CEMPLOYDESCCOURSE	:= ""
		oObj:oWsCurric1:oWsListOfGraduation:oWSGraduation[nx]:CEMPLOYENTITY		:= ""
		oObj:oWsCurric1:oWsListOfGraduation:oWSGraduation[nx]:CEMPLOYDESCENTITY	:= ""
		
		//Limpar Variaveis
		HttpPost->dGraduationDate1 	:= ""
		HttpPost->cCourseCode1		:= ""
		HttpPost->cEntity1			:= ""
		HttpPost->cGrade1			:= ""
		
		Pwsr010Atu( @oObj:oWsCurric1 )			             
		
		//Reposiciona o foco no Botao incluir apos clicar
		HttpPost->cScript := "<script>form10.Incluir_Formacao.focus();</script>"
		
		Return ExecInPage( "PWSR010" )
	
	ElseIf cTipo == "2"	//Alteracao
        
        Pwsr010Atu( @oObj:oWsCurric1 )

    	If Len( oObj:oWsCurric1:oWsListOfGraduation:oWSGraduation ) > 0
    	
   	       	HttpPost->dGraduationDate1 	:= Dtoc(oObj:oWsCurric1:oWsListOfGraduation:oWSGraduation[ni]:DGRADUATIONDATE)
			HttpPost->cCourseCode1 		:= oObj:oWsCurric1:oWsListOfGraduation:oWSGraduation[ni]:CCOURSECODE 		
			HttpPost->cEntity1 			:= oObj:oWsCurric1:oWsListOfGraduation:oWSGraduation[ni]:CENTITY 			
			HttpPost->cGrade1 			:= oObj:oWsCurric1:oWsListOfGraduation:oWSGraduation[ni]:CGRADE 						

	        aDel( oObj:oWsCurric1:oWsListOfGraduation:oWSGraduation, nI )
	        aSize( oObj:oWsCurric1:oWsListOfGraduation:oWSGraduation, len( oObj:oWsCurric1:oWsListOfGraduation:oWSGraduation ) - 1 )
	    EndIf
	              
		//Reposiciona o foco no Botao incluir apos clicar
		HttpPost->cScript := "<script>form10.Incluir_Formacao.focus();</script>"
			              
		Return ExecInPage( "PWSR010" )
    
    ElseIf cTipo == "3"	//Exclusao
    	If Len( oObj:oWsCurric1:oWsListOfGraduation:oWSGraduation ) > 0
	        aDel( oObj:oWsCurric1:oWsListOfGraduation:oWSGraduation, nI )
	        aSize( oObj:oWsCurric1:oWsListOfGraduation:oWSGraduation, len( oObj:oWsCurric1:oWsListOfGraduation:oWSGraduation ) - 1 )
	    EndIf
	    
	    Pwsr010Atu( @oObj:oWsCurric1 )
	                    
   		//Reposiciona o foco no Botao incluir apos clicar
		HttpPost->cScript := "<script>form10.Incluir_Formacao.focus();</script>"
		
	    Return ExecInPage( "PWSR010" )
    EndIf

WEB EXTENDED END


/*************************************************************/
/* Manutencao de Item de Idioma na HttpSession / Oobj        */
/*************************************************************/
Web Function PWSR016()

Local cHtml := ""
Local oObj
Local nx	:= 0                
Local cTipo	:= HttpPost->cTipo
Local nI	:= Val(HttpPost->nI)

WEB EXTENDED INIT cHtml //START "InSite"

	oObj := WSRHCURRICULUM():New()
	WsChgURL(@oObj,"RHCURRICULUM.APW")
		
	oObj:oWsCurric1:oWsListOfLanguages := HTTPSESSION->GETCURRICULUM[1]:OWSLISTOFLanguages
	                          
	If cTipo == "1"	//Inclusao
		aAdd( oObj:oWsCurric1:oWsListOfLanguages:oWSLanguages, RHCURRICULUM_Languages():New() )
		nx := Len( oObj:oWsCurric1:oWsListOfLanguages:oWSLanguages )
		
		oObj:oWsCurric1:oWsListOfLanguages:oWSLanguages[nx]:DGRADUATIONDATE  	:= Ctod(HttpPost->dGraduationDate4)
		oObj:oWsCurric1:oWsListOfLanguages:oWSLanguages[nx]:CTYPE	 			:= "3"
		oObj:oWsCurric1:oWsListOfLanguages:oWSLanguages[nx]:CCOURSECODE 		:= HttpPost->cCourseCode4
		oObj:oWsCurric1:oWsListOfLanguages:oWSLanguages[nx]:CENTITY 			:= HttpPost->cEntity4
		oObj:oWsCurric1:oWsListOfLanguages:oWSLanguages[nx]:CGRADE	 			:= HttpPost->cGrade4		
		oObj:oWsCurric1:oWsListOfLanguages:oWSLanguages[nx]:CCOURSEDESCR		:= ""
		oObj:oWsCurric1:oWsListOfLanguages:oWSLanguages[nx]:CEMPLOYCOURSE		:= ""
		oObj:oWsCurric1:oWsListOfLanguages:oWSLanguages[nx]:CEMPLOYDESCCOURSE	:= ""
		oObj:oWsCurric1:oWsListOfLanguages:oWSLanguages[nx]:CEMPLOYENTITY		:= ""
		oObj:oWsCurric1:oWsListOfLanguages:oWSLanguages[nx]:CEMPLOYDESCENTITY	:= ""
		                  
		//Limpar Variaveis
		HttpPost->dGraduationDate4 	:= ""
		HttpPost->cCourseCode4		:= ""
		HttpPost->cEntity4			:= ""
		HttpPost->cGrade4			:= ""
		
		Pwsr010Atu( @oObj:oWsCurric1 )

		//Reposiciona o foco no Botao incluir apos clicar
		HttpPost->cScript := "<script>form10.Incluir_Idioma.focus();</script>"
						
		Return ExecInPage( "PWSR010" )
         

ElseIf cTipo == "2"	//Alteracao
        
        Pwsr010Atu( @oObj:oWsCurric1 )
        
		If Len( oObj:oWsCurric1:oWsListOfLanguages:oWSLanguages ) > 0
		
	        HttpPost->dGraduationDate4 			:= Dtoc(oObj:oWsCurric1:oWsListOfLanguages:oWSLanguages[nI]:DGRADUATIONDATE)
			HttpPost->cCourseCode4 				:= oObj:oWsCurric1:oWsListOfLanguages:oWSLanguages[nI]:CCOURSECODE 		
			HttpPost->cEntity4 					:= oObj:oWsCurric1:oWsListOfLanguages:oWSLanguages[nI]:CENTITY 			
			HttpPost->cGrade4 					:= oObj:oWsCurric1:oWsListOfLanguages:oWSLanguages[nI]:CGRADE						

	        aDel( oObj:oWsCurric1:oWsListOfLanguages:oWSLanguages, nI )
	        aSize( oObj:oWsCurric1:oWsListOfLanguages:oWSLanguages, len( oObj:oWsCurric1:oWsListOfLanguages:oWSLanguages ) - 1 )
	    EndIf
	     
		//Reposiciona o foco no Botao incluir apos clicar
		HttpPost->cScript := "<script>form10.Incluir_Idioma.focus();</script>"
				              
    	Return ExecInPage( "PWSR010" )
    
    ElseIf cTipo == "3"	//Exclusao
    	If Len( oObj:oWsCurric1:oWsListOfLanguages:oWSLanguages ) > 0
	        aDel( oObj:oWsCurric1:oWsListOfLanguages:oWSLanguages, nI )
	        aSize( oObj:oWsCurric1:oWsListOfLanguages:oWSLanguages, len( oObj:oWsCurric1:oWsListOfLanguages:oWSLanguages ) - 1 )
	    EndIf
	    
	    Pwsr010Atu( @oObj:oWsCurric1 )
	    
   		//Reposiciona o foco no Botao incluir apos clicar
		HttpPost->cScript := "<script>form10.Incluir_Idioma.focus();</script>"
		
	    Return ExecInPage( "PWSR010" )
    EndIf
    
WEB EXTENDED END


/*************************************************************/
/* Manutencao de Item de Certificacao na HttpSession / Oobj  */
/*************************************************************/
Web Function PWSR017()

Local cHtml := ""
Local oObj
Local nx	:= 0                
Local cTipo	:= HttpPost->cTipo
Local nI	:= Val(HttpPost->nI)

WEB EXTENDED INIT cHtml //START "InSite"

	oObj := WSRHCURRICULUM():New()
	WsChgURL(@oObj,"RHCURRICULUM.APW")
		
	oObj:oWsCurric1:oWsListOfCertification := HTTPSESSION->GETCURRICULUM[1]:OWSLISTOFCertification

	If cTipo == "1"	//Inclusao	
		aAdd( oObj:oWsCurric1:oWsListOfCertification:oWSCertification, RHCURRICULUM_Certification():New() )
		nx := Len( oObj:oWsCurric1:oWsListOfCertification:oWSCertification )
		
		oObj:oWsCurric1:oWsListOfCertification:oWSCertification[nx]:DGRADUATIONDATE  	:= Ctod(HttpPost->dGraduationDate2)
		oObj:oWsCurric1:oWsListOfCertification:oWSCertification[nx]:CTYPE	 			:= "2"
		oObj:oWsCurric1:oWsListOfCertification:oWSCertification[nx]:CCOURSECODE 		:= HttpPost->cCourseCode2
		oObj:oWsCurric1:oWsListOfCertification:oWSCertification[nx]:CENTITY 			:= HttpPost->cEntity2
		oObj:oWsCurric1:oWsListOfCertification:oWSCertification[nx]:CCOURSEDESCR		:= ""
		oObj:oWsCurric1:oWsListOfCertification:oWSCertification[nx]:CEMPLOYCOURSE		:= ""
		oObj:oWsCurric1:oWsListOfCertification:oWSCertification[nx]:CEMPLOYDESCCOURSE	:= ""
		oObj:oWsCurric1:oWsListOfCertification:oWSCertification[nx]:CEMPLOYENTITY		:= ""
		oObj:oWsCurric1:oWsListOfCertification:oWSCertification[nx]:CEMPLOYDESCENTITY	:= ""
	                      
		//Limpar Variaveis
		HttpPost->dGraduationDate2 	:= "" 
		HttpPost->cCourseCode2 		:= ""
		HttpPost->cEntity2 			:= ""
		
		Pwsr010Atu( @oObj:oWsCurric1 )                     
		
		//Reposiciona o foco no Botao incluir apos clicar
		HttpPost->cScript := "<script>form10.Incluir_Certificacao.focus();</script>"
						
		Return ExecInPage( "PWSR010" )
    

ElseIf cTipo == "2"	//Alteracao
        
        Pwsr010Atu( @oObj:oWsCurric1 )
        
		If Len( oObj:oWsCurric1:oWsListOfCertification:oWSCertification ) > 0
		
	        HttpPost->dGraduationDate2 	:= Dtoc(oObj:oWsCurric1:oWsListOfCertification:oWSCertification[ni]:DGRADUATIONDATE)
			HttpPost->cCourseCode2 		:= oObj:oWsCurric1:oWsListOfCertification:oWSCertification[ni]:CCOURSECODE 		
			HttpPost->cEntity2 			:= oObj:oWsCurric1:oWsListOfCertification:oWSCertification[ni]:CENTITY 			
		
	        aDel( oObj:oWsCurric1:oWsListOfCertification:oWSCertification, nI )
	        aSize( oObj:oWsCurric1:oWsListOfCertification:oWSCertification, len( oObj:oWsCurric1:oWsListOfCertification:oWSCertification ) - 1 )
	    EndIf
	       
 		//Reposiciona o foco no Botao incluir apos clicar
		HttpPost->cScript := "<script>form10.Incluir_Certificacao.focus();</script>"
				              
    	Return ExecInPage( "PWSR010" )
    
    ElseIf cTipo == "3"	//Exclusao
    	If Len( oObj:oWsCurric1:oWsListOfCertification:oWSCertification ) > 0
	        aDel( oObj:oWsCurric1:oWsListOfCertification:oWSCertification, nI )
	        aSize( oObj:oWsCurric1:oWsListOfCertification:oWSCertification, len( oObj:oWsCurric1:oWsListOfCertification:oWSCertification ) - 1 )
	    EndIf
	    
	    Pwsr010Atu( @oObj:oWsCurric1 )
	                          
   		//Reposiciona o foco no Botao incluir apos clicar
		HttpPost->cScript := "<script>form10.Incluir_Certificacao.focus();</script>"
		
	    Return ExecInPage( "PWSR010" )
    EndIf
    
WEB EXTENDED END


/*************************************************************/
/* Atualiza Dados Pessoais da Session com Post 		         */
/*************************************************************/
Static Function Pwsr010Atu( oObj )

Local nx 			:= 0
Local ny 			:= 0
Local aCurricClass 	:= {}

aCurricClass 	:= ClassDataArr(oObj)	//Seta ponteiro do array no objeto

For nx := 1 To Len(httpPost->aPost)
	ny := Ascan(aCurricClass, {|x| x[1] == httpPost->aPost[nx] }) 
	If ny > 0

		If Left(httpPost->aPost[nx],1) == "D"  
			aCurricClass[ny][2] := Ctod(&("httpPost->"+httpPost->aPost[nx]))
			&("HTTPSESSION->GetCurriculum[1]:"+httpPost->aPost[nx]) := Ctod(&("httpPost->"+httpPost->aPost[nx])) 
		ElseIf Left(httpPost->aPost[nx],1) == "N"
			aCurricClass[ny][2] := Val(&("httpPost->"+httpPost->aPost[nx])	)
			&("HTTPSESSION->GetCurriculum[1]:"+httpPost->aPost[nx]) := Val(&("httpPost->"+httpPost->aPost[nx]))
		Else
			aCurricClass[ny][2] := &("httpPost->"+httpPost->aPost[nx]) 
			&("HTTPSESSION->GetCurriculum[1]:"+httpPost->aPost[nx]) := &("httpPost->"+httpPost->aPost[nx]) 
		EndIf 

	EndIf
Next nx

Return Nil
