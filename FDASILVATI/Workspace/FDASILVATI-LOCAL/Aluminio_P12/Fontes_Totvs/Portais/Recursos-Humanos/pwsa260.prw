#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBEX.CH"
#INCLUDE "PWSA260.CH"

/*******************************************************************
* Funcao: PWSA260
* Autor: Marcelo Faria
* Data: 27/03/2012
* Portal RH de Dados Cadastrais (Projeto P12 - Requisito 126)
********************************************************************/
Web Function PWSA260()

	Local cHtml   	:= ""

	WEB EXTENDED INIT cHtml START "InSite"	              
		HttpSession->cTypeRequest 	:= "CAD"		// Dados Cadastrais
		HttpGet->titulo           := STR0001 	//"Solicitacao de Acao Salarial"
		HttpGet->objetivo           := STR0002
		HttpSession->aStructure   	:= {}
		HttpSession->cHierarquia  	:= ""
		
		fGetInfRotina("W_PWSA260.APW")   		//Retorno HttpSession->aInfRotina
		GetMat()								//Pega a Matricula e a filial do participante logado

		cHtml := ExecInPage("PWSA260A")
	WEB EXTENDED END

Return cHtml

/*******************************************************************
* Funcao: PWSA261
* Autor: Marcelo Faria
* Data: 27/03/2012
* Manutenção de Dados Cadastrais - interacao
********************************************************************/
Web Function PWSA261()
Local cHtml   	:= ""
Local nIndice 	:= 0
Local oWSFunc

Private aFiledsEmp	

if(valtype(HttpGet->nIndice) != "U")
   nIndice := val(HttpGet->nIndice) 
endif

WEB EXTENDED INIT cHtml START "InSite"  
	 //Pega filial e matricula do participante
    GetMat() 

   	If (HttpGet->nOperacao == "1")  
   		HttpSession->DadosFunc := HttpSession->aStructure[val(HttpGet->nIndice)]

		//Busca dados do funcionario
		oWSFunc := WsRHEMPLOYEEREGISTRATION():New()
		WsChgURL(@oWSFunc, "RHEMPLOYEEREGISTRATION.apw")

		oWSFunc:cEmployeeFil 	:= HttpSession->DadosFunc:cEmployeeFilial
		oWSFunc:cRegistration	:= HttpSession->DadosFunc:cRegistration

		If oWSFunc:GetRegEmployee()
			aFieldsEmp		:= oWSFunc:oWSGetRegEmployeeResult
			If "foto.gif" $(aFieldsEmp:cEmployeeImg)
				HttpSession->_IMG_INST := ""
			Else					
				HttpSession->_IMG_INST := aFieldsEmp:cEmployeeImg
			EndIf	
		Else
			HttpSession->_HTMLERRO := { "Erro", PWSGetWSError(), "W_PWSA000.APW" }
			Return ExecInPage("PWSAMSG" )
		EndIf
	EndIf

    cHtml := ExecInPage( "PWSA261" )
	
WEB EXTENDED END
Return cHtml