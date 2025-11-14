#include "mvcIncs.ch"
#include "dshwidget.ch"

// --------------------------------------------------------------------------------------------------------------
/*/{Protheus.doc} vDshWidget
WIDGET

@author    BI TEAM
@version   P11
@since     06/01/2010
/*/
// --------------------------------------------------------------------------------------------------------------
extended view DshWidget
	data aParms2Save
	data aDshServices
end extended view DshWidget

register extended view DshWidget

// ======================================== Presentation WIZARD =================================================		
	presentation WIZARD type dialog automap no show  
		width 600
		height 400
		title STR0002	//###"Cadastro de Visão"
		message NC_DATA_OK process WzdBIncDataOK
		
		add wizard
			with introduction STR0003	//###"Neste processo, você será auxiliado na definição de uma nova visão"
      		with thanks
      		with steps 4
      		
			pages
				
				add page
					caption STR0004				//###"Configuração Básica"
					description page STR0005	//###"Informe os pârametros básicos dessa visão"
					
					show name
					show obs
				end page
				
				add page valid selectConnect()
					layout free
					caption STR0006				//###"Conexão utilizada"
					description page STR0007	//###"Selecione uma conexão para ser utilizada pelo Widget, ou crie uma nova"
					on show fillConnectors(event)
					
					add combobox name Conectores
						top 10
						left 5
						right 170
						caption STR0008			//###"Conexões disponíveis"
						
					add button name WZD_CONNECTION
						top 20
						right 10
						width 150
						height 23
						caption STR0009			//###"Nova Conexão"
						on click manageConnection()
				end page
				
				add page valid selectService()
					caption STR0010				//###"Serviços da Conexão de Origem"
					description page STR0011	//###"Selecione um Serviço ao qual esta nova visão estarár vinculada"
					on show getServices(event)
					
					add combobox name Services
						top 10
						left 5
						width 120
						caption STR0012			//###"Serviços disponíveis na aplicação externa (Conexão)"
						
				end page
				
				add complete page valid prepareParametersSave() execute saveData()
					layout free
					caption STR0013				//###"Parâmetros da Aplicação Externa"
					description page STR0014	//###"Informe os parâmetros necessários na conexão com a aplicação externa"
					on show getParameters(event)
					
					add panel name servPanel
						layout default
						top 0
						left 0
						right 0
						bottom 0
					
					end panel
					
				end page
				
			end pages
			
		end wizard                 	
		
	end presentation


// ======================================== Presentation WIZARD_URL =============================================			
	presentation WIZARD_URL type dialog
		title "URL"
		center screen
		dimension 450, 400
		status bar off
		message NC_DATA_OK process BIncDataOK
    
		add presentation urlForm
			align client

	end presentation

	presentation urlForm type crud automap no show
		dimension 100%, 100%
		layout default 

		show name
		show url

	end presentation
// ==============================================================================================================	



// ======================================== Comandos presentaion WIZARD ==========================================
	command saveData()
		presentation:dispatch(EV_SAVE_DATA)
	end command
	
	command closeView()
	  	presentation:dispatch(EV_CLOSE_VIEW, RC_CANCEL)
	end command
	
	command nextWizard()
		call saveData() of self
		call nextWizard("DshWidget") of ::getController()
	end command
	
	command prevWizard()
		call saveData() of self
		call prevWizard("DshWidget") of ::getController()
	end command
	
	command defineConection()
		call prevWizard("DshWidget") of ::getController()
	end command
	
	command manageConnection()
		call showConnector() of ::getController()
	end command
	
	command fillConnectors(event)
		
		Local aConcts
		Local oWidConcts
		
		aConcts := call getConnectors() of ::getController()
		oWidConcts := presentation:getWidget("Conectores")
		
		oWidConcts:setItems(aConcts)
		oWidConcts:refresh()
		
	end command return (.T.)
	
	command getServices(event)
		
		Local lRet := .F., nInd
		Local aServices
		Local aConcts, oWidServices
		Local nIDConnect := ::getPresentation():getValue("ID_CONNECT")
		Local aServices := {}
		
		If event:getParam()
			aServices := call getServices(nIDConnect) of ::getController()
			
			if valType(aServices) == "A" .And. len(aServices) > 0
				lRet := .T.
				oWidServices := presentation:getWidget("Services")
				
				oWidServices:setItems({})
				If len(aServices) > 0
				    For nInd := 1 to len(aServices)
						If aServices[nInd]:cType == ::getPresentation():getValue("TIPO")
							oWidServices:add( {aServices[nInd]:cName, aServices[nInd]:cDescription + " [" + aServices[nInd]:cName + "]"} )
						EndIf
						aAdd(aServices, {aServices[nInd]:cName, aServices[nInd]:cServiceEntry, aServices[nInd]:aParameters})
					Next
				Else
					oWidServices:add({"",STR0015}) //###"Nenhum serviço encontrado"
				EndIf
				
			    oWidServices:refresh()

			    ::aDshServices := aClone( aServices )
			Endif
		EndIf
		
	end command return (lRet)
	
	command getParameters(event)
		
		Local cServName	:= ::getPresentation():getValue("SERV_NAME")
		Local oWidPanel	:= ::getPresentation():getWidget("servPanel")
		Local nPos, aServices := aClone( ::aDshServices ), aSrvFields := {}
		Local aParams
		Local oWidMap := ::getPresentation():getWidMap()
		Local cType, nLen, nDec := 0, aOptions, cParamName, aParms := {}
		
		If event:getParam()		
			If (nPos := aScan(aServices, {|x| x:cName == cServName})) > 0
				aParms := aServices[nPos]:aParameters //Parameters
				
				nLen := oWidPanel:getWidShow():widgetCount()
				For nPos := 1 to nLen
					oWidget := oWidPanel:childByPos( nPos )
					oWidMap:removeWidget( oWidget )
					oWidget:dispose()
				Next

				oWidPanel:getWidShow():removeAll()

				For nPos := 1 to len(aParms)
					aOptions := aParms[nPos]:aOptions
					cParamName := aParms[nPos]:Name
					
					If valType(aOptions) == "A" .and. len(aOptions) > 0
						oWidget := oWidMap:newCombobox(cParamName, .T.)
						aEval(aOptions, {|x| oWidget:add({x[2], x[1]})})
						aAdd(aSrvFields, {cParamName, xBIConvTo("L", aParms[nPos]:Required), "_CBO_"+upper(cParamName)})
					Else
						cType := aParms[nPos]:Type
						If cType == "Date"
							cType := "D"
							nLen := 10
						ElseIf cType == "String"
							cType := "C"
							nLen := 250
						ElseIf cType == "Integer"
							cType := "N"
							nLen := 17
							nDec := 2
						ElseIf cType == "Boolean"
							cType := "L"
							nLen := 1
						Else
							cType := NIL
						EndIf
						oWidget := oWidMap:newTextBox(cParamName, cType, nLen, nDec, .T.)
						aAdd(aSrvFields, {cParamName, xBIConvTo("L", aParms[nPos]:Required), "_TXT_"+upper(cParamName)})
					EndIf
					oWidget:setCaption(  aParms[nPos]:Description )
					oWidget:setParent(oWidPanel)
				Next

				oWidPanel:applyLayout()
				oWidPanel:getWidShow():applyAlign()
				oWidPanel:getWidShow():render()

				::aParms2Save := aClone( aSrvFields )
				::aDshServices := NIL
			EndIf
		EndIf
		
	end command
	
	command selectConnect()
		
		Local lRet := .T.
		Local oWidConcts := presentation:getWidget("Conectores")
		
		::getPresentation():setValue("ID_CONNECT", oWidConcts:getValue())
		
		If Empty( oWidConcts:getValue() )
			lRet := .F.
		EndIf
		
	end command return (lRet)
	
	command selectService()
		
		Local lRet := .T., nPos
		Local oWidServ := ::getPresentation():getWidget("Services")
		Local cServName, aServices := aClone( ::aDshServices )
		
		cServName := oWidServ:getValue()
		If !empty(cServName) .and. (nPos := aScan(aServices, {|x| x:cName == cServName})) > 0
			::getPresentation():setValue("SERV_NAME", cServName)
			::getPresentation():setValue("SERV_ENTRY", aServices[nPos]:cServiceEntry) //Service Entry
		Else
			lRet := .F.
		EndIf
		
	end command return (lRet)
	
	command prepareParametersSave()
		
		Local lRet := .T., nInd, oWidget
		Local aParms := aClone( ::aParms2Save ), aParameter, cValue, cName
		Local oControl := biGetController("DshParameter")

		For nInd := 1 to len(aParms)
			aParameter := aParms[nInd]
			
			cName  	:= aParameter[1] // nome do parâmetro
			oWidget := ::getPresentation():getWidget(aParameter[1]) // [1] nome do campo na tela
			cValue 	:= oWidget:getValue()
			If empty(cValue)
				varinfo("PARAMETER", aParameter)
				If aParameter[2] // [2] Required
					lRet := .F.
					break
				EndIf
			EndIf
			aAdd(aParameter, cValue)
		Next

		::aParms2Save := aClone( aParms )
		
	end command return (lRet)
	
	command saveParameters()
		
		Local lRet := .T., nInd, oWidget
		Local aParms := aClone( ::aParms2Save ), cName, cValue
		Local oControl := biGetController("DshWidget")
		
		For nInd := 1 to len(aParms)
			cName  := aParms[nInd, 1]
			cValue := aParms[nInd, 4]
			lRet := call saveParameter(cName, cValue) of oControl
			if !lRet
				break
			EndIf
		Next
		::aParms2Save := NIL
		
	end command return (lRet)

// ===============================================================================================================



// ======================================== Comandos genéricos ===================================================
	command BIncDataError(aoEvent)
		bifwMsgStop( aoEvent:getParam() )
	end command

	
	command BIncDataChange(aoEvent)
		::getWidMap():values2Widgets()
	end command

    command WzdBIncDataOK(aoNotify)
    	call BIncDataOK() of self
    	
    	call saveParameters() of self
    end command
	
	
	command BIncDataOK(aoNotify)
	    local oContMain := biGetControl("dshMain")
	    
	    presentation:dispatch( EV_CLOSE_VIEW, RC_OK )
		oContMain:execCommand("reLoadTree")
	return
// ===============================================================================================================

	
end view