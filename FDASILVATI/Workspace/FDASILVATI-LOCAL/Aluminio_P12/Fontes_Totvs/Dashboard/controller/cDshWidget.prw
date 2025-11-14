#include "mvcIncs.ch"
#include "BIDshProtocol.ch"
#include "defConnector.ch"
#include "dshwidget.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} cDshWidget
Definição do controler Widget Frame

@author    2481 - Paulo R Vieira
@version   P11
@since     06/01/2010
/*/
//-------------------------------------------------------------------------------------
register controller DshWidget
   	model DshWidget
   	view DshWidget
   	config view
   	/*
   	config view
		lookup lkConnector using controller CONNECTOR:lookup()
	end config view
	*/
	

	command buildWidget(cWidgetID,oControl)
		Local oModel 		:= ::getModel()
		Local cViewType 	:= ""
		Local oPnlView      := nil
		Local oConnector	:= nil
		Local oService		:= nil
		Local oOrch			:= nil
		Local oProps		:= nil
		Local oPnlEdit		:= nil
		Local nInd
		
		default cWidgetID := ""
		
		oPnlEdit := oControl:getPresentation():getWidget("EDITOR")

		If ! oModel:seekByPk( { cWidgetID } )
			conout("Não achou Widget com ID: " + cWidgetID)
		EndIf
		oModel:refresh()
		
		cViewType := allTrim(oModel:getValue("TIPO"))
		If cViewType == "URL"

			oPnlView := oPnlEdit:getWidMap():newWidget("DSHURL",,oControl)  
			oPnlView:setCaption( allTrim(oModel:getValue("NAME")) )
			oPnlView:setURL( allTrim(oModel:getValue("URL")) ) 
			
		ElseIf cViewType == "TABLE" .OR. cViewType == "GRAPH"
			oConnector := call getConnector(oModel:getValue("ID_CONNECT")) of biGetController("CONNECTOR")
			aParams := call getParameters(cWidgetID) of biGetController("DshParameter")
			
			// criação do serviço utilizado no protocolo dashboard e suas propriedades
			oService := BIDshService():BIDshService()
			oService:cName 			:= allTrim(oModel:getValue("SERV_NAME"))
			oService:cServiceEntry 	:= allTrim(oModel:getValue("SERV_ENTRY"))
			oService:cUsername 		:= allTrim(oConnector:getUsername())
			oService:cPassword 		:= allTrim(oConnector:getPassword())
			oService:cType 			:= cViewType
			
			If GetClassName(oConnector) == "TDBUDFCONN"
				// parâmetros da conexão do serviço
				oService:addConnParameter("SERVERNAME", allTrim(oConnector:getServer()))
				oService:addConnParameter("PORT", cBIStr(oConnector:getPort()))
				oService:addConnParameter("EMPRESA", allTrim(oConnector:getEmp()))
				oService:addConnParameter("FILIAL", allTrim(oConnector:getFil()))
				oService:addConnParameter("ENVIRONMENT", allTrim(oConnector:getEnviron()))
				oService:addConnParameter("CONN_TYPE", "UDF")
				
			ElseIf GetClassName(oConnector) == "TDBWSCONN"
				// parâmetros da conexão do serviço
				oService:addConnParameter("CLIENT_WS", allTrim(oConnector:getClient()))
				oService:addConnParameter("CONN_TYPE", "WS")
				
			EndIf
			
			// parâmetros necessários pela Aplicação Externa e que devem estar cadastrados pelo model DshParameter
			For nInd := 1 to len(aParams)
				aParams[nInd] := BIDshParameter():BIDshParameter(allTrim(aParams[nInd, 2]),,,,, "", allTrim(aParams[nInd, 3]))
			Next
			oService:aParameters := aParams
			
			// CRIAÇÃO DA CLASSE PRINICPAL DE ORQUESTRAÇÃO DO PROTOCOLO DASHBOARD
			oOrch 	:= BIDshOrchProtocol():BIDshOrchProtocol()
			
			// CRIAÇÃO DE UM OBJETO PARA UMA REQUISIÇÃO
			oProps	:= BIDshOperation():BIDshOperation(oModel:getValue("ID"), cViewType)
			oProps:oService := oService
			oProps:addCommand(LOAD)
			
			// REALIZA A REQUISIÇÃO PARA A APLICAÇÃO EXTERNA, RECUPERANDO O OBJETO DO TIPO BIBIDshView
			IF cViewType == "TABLE"
				oPnlView := oPnlEdit:getWidMap():newWidget("DSHTABLE",,oControl) 
				oPnlView:setTableView( oOrch:sendRequest(oProps) ) 
			ElseIf cViewType == "GRAPH"
				oPnlView := oPnlEdit:getWidMap():newWidget("DSHGRAPH",,oControl) 
				oPnlView:setGraphView( oOrch:sendRequest(oProps) ) 
			EndIf
			
		EndIf
        
		oPnlView:getWidget("CABTITLE"):setShowClose(.T.)
    	oPnlView:getWidget("CABTITLE"):setShowMaximize(.T.)

		oPnlView:setTop(0)
		oPnlView:setLeft(0)
		oPnlView:setWidth(200)
		oPnlView:setHeight(200)
		oPnlView:setWidID(cWidgetID)
		oPnlView:setDshWidID("")
		oPnlView:setParent(oPnlEdit)

	end command return (oPnlView)

	
	command getList()
		Local oRet
		oRet := call getList() of ::getModel()
	end command return (oRet)         
	

	command show(cViewType, cWidgetID)
		
		Local aDefults
		
	    if cViewType == "URL"
	    	::setCrudName("WIZARD_URL")
	    	aDefults := { {"TIPO", cViewType}, {"ID_CONNECT", "0"}, {"SERV_NAME", "NULL"}, {"SERV_ENTRY", "NULL"} }
	    else
	    	::setCrudName("WIZARD")
	    	aDefults := { {"TIPO", cViewType}, {"URL", "NULL"} }
	    endif
	    
	    If empty(cWidgetID)
	    	::dispatch(self, EV_NEW_RECORD, { aDefults, "#ID" })
	    Else
	    	::dispatch(self, EV_EDIT_RECORD, { cWidgetID })
	    EndIf
	    
	end command 
	
	command nextWizard(acViewSource)
		Local oControl
		Local oPnlView
		
		oControl := biGetControl("DshParameter")
		oPnlView := oControl:execCommand("buildWizard")
	end command

	
	command prevWizard()
	end command


	command showConnector()
		Local oControl := biGetController("CONNECTOR")
		
		callback populateConnectors() message NC_DATA_OK from oControl
		
		call showWizard() of oControl
	end command
	
	command populateConnectors()
		call fillConnectors() of ::getView()
	end command
	
	command getConnectors()
		
		Local aConcts 	:= call getList({CON_UDF, CON_WEB_SERVICE}) of biGetController("CONNECTOR")
		Local aRet		:= {}
		
		aEval(aConcts, { |x| aAdd(aRet, {x[1], x[4] + " [" + x[3] + "]"}) } ) // [1] ID, [3] Nome
		
	end command return (aRet)
	
	command getServices(nIDConnect)
		
		Local aServices, oService, oOrch, oProps, oConnector
		
		oConnector := call getConnector(nIDConnect) of biGetController("CONNECTOR")
		
		// criação do serviço utilizado no protocolo dashboard e suas propriedades
		oService := BIDshService():BIDshService()
		oService:cServiceEntry 	:= iif(!empty(oConnector:getCatalog()), allTrim(oConnector:getCatalog()), "getDashboardServices")
		oService:cUsername 		:= allTrim(oConnector:getUsername())
		oService:cPassword 		:= allTrim(oConnector:getPassword())
		
		If GetClassName(oConnector) == "TDBUDFCONN"	
			// parâmetros da conexão do serviço
			oService:addConnParameter("SERVERNAME", allTrim(oConnector:getServer()))
			oService:addConnParameter("PORT", cBIStr(oConnector:getPort()))
			oService:addConnParameter("EMPRESA", allTrim(oConnector:getEmp()))
			oService:addConnParameter("FILIAL", allTrim(oConnector:getFil()))
			oService:addConnParameter("ENVIRONMENT", allTrim(oConnector:getEnviron()))
			oService:addConnParameter("CONN_TYPE", "UDF")
			
		ElseIf GetClassName(oConnector) == "TDBWSCONN"
			// parâmetros da conexão do serviço
			oService:addConnParameter("CLIENT_WS", allTrim(oConnector:getClient()))
			oService:addConnParameter("CONN_TYPE", "WS")
			
		EndIf
		
		// CRIAÇÃO DA CLASSE PRINICPAL DE ORQUESTRAÇÃO DO PROTOCOLO DASHBOARD
		oOrch 	:= BIDshOrchProtocol():BIDshOrchProtocol()
		
		// CRIAÇÃO DE UM OBJETO PARA UMA REQUISIÇÃO
		oProps	:= BIDshOperation():BIDshOperation()
		oProps:oService := oService
		oProps:addCommand(LOAD)
		
		// REALIZA A REQUISIÇÃO PARA A APLICAÇÃO EXTERNA, RECUPERANDO O OBJETO DO TIPO BIBIDshView
		aServices 	:= oOrch:getDashboardServices(oService)
		
	end command return (aServices)

	
	command saveParameter(cName, cValue)
		
		Local oModel := ::getModel()
		Local lRet
		
		lRet := call save(oModel:getValue("ID"), cName, cValue) of biGetController("DshParameter")
		
	end command return (lRet)
	
end controller