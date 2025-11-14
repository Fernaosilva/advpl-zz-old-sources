#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBEX.CH"

/*************************************************************/


/*************************************************************/
/* Visualizacao de Vagas									 */
/*************************************************************/
Web Function PWSR020()	//ShowVacancy

Local cHtml := ""
Local oObj

WEB EXTENDED INIT cHtml //START "InSite"

	oObj := WSRHVACANCY():New()
	WsChgURL(@oObj,"RHVACANCY.APW")

	If oObj:GetVacancy( "MSALPHA" )
		HttpSession->GetVacancy := {oObj:oWSGETVACANCYRESULT:oWSVACANCYCHOICE}
		
		cHtml += ExecInPage( "PWSR020" )

	Else
		conout( GetWsCError( 3 ) )
	EndIf

WEB EXTENDED END

Return cHtml
              

/*************************************************************/
/* Visualizacao de Vagas									 */
/*************************************************************/
Web Function PWSR021()	//GetVacancy

Local cHtml := ""
Local oObj  
//Local oObj2
Local cVacancyCode := HttpPost->cVacancyCode


WEB EXTENDED INIT cHtml //START "InSite"

	oObj := WSRHVACANCY():New()
	WsChgURL(@oObj,"RHVACANCY.APW")
                     
	HttpSession->cVacancyCode 	:= cVacancyCode
	 	                                  
	If !Empty( HttpSession->cVacancyCode )  				
					
		If oObj:ShowVacancy( "MSALPHA", HttpSession->cVacancyCode )
			HttpSession->ShowVacancy := {oObj:oWSSHOWVACANCYRESULT:oWSVACANCYVIEW}
			    
			oObj2 := WSRHFACTORS():New()
			WsChgURL(@oObj2,"RHFACTORS.APW") 
			 	                     
			HttpSession->cPositionCode  	:= HttpSession->ShowVacancy[1][1]:cPositionCode
			HttpSession->cCostCenterCode	:= HttpSession->ShowVacancy[1][1]:cCostCenterCode
			
			If !Empty( HttpSession->cPositionCode )  						

				If oObj2:BrwFactors( "MSALPHA", HttpSession->cPositionCode, HttpSession->cCostCenterCode )
					HttpSession->BrwFactors 	:= {oObj2:oWSBRWFACTORSRESULT:oWSFACTORSVIEW}
				Else
					HttpSession->BrwFactors 	:= {{}}
			    EndIf
				
				If oObj2:BrwHability( "MSALPHA", HttpSession->cPositionCode, HttpSession->cCostCenterCode )
					HttpSession->BrwHability 	:= {oObj2:oWSBRWHABILITYRESULT:oWSHABILITYVIEW}
				Else
					HttpSession->BrwHability 	:= {{}}
			    EndIf 
			    
		    	cHtml += ExecInPage( "PWSR021" )
			    
			Else
			 	conout( GetWsCError( 3 ) )   
			EndIf			
		Else
			conout( GetWsCError( 3 ) )
		EndIf
	Else
		conout( GetWsCError( 3 ) )	
	EndIf

WEB EXTENDED END

Return cHtml
