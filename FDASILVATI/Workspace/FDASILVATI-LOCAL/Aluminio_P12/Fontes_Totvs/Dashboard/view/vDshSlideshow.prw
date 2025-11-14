#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} DshSlideshow
Definição do modelo DshSlideshow

@author    2481 - Paulo R Vieira
@version   P11
@since     17/12/2009
/*/
//-------------------------------------------------------------------------------------
register view DshSlideshow
	
	presentation SLIDESHOW type dialog
		title "Cadastro de Apresentações"
		center screen
		dimension 450, 400
		status bar off
		message NC_DATA_OK process BIncDataOK
    	
		add presentation slidwForm
			align client
			
	end presentation
	
	presentation slidwForm type crud automap no show
		dimension 100%, 100%
		on activate fillComboboxs()
		
		show name
			top 0
			left 5
			width 150
		
		show descript
			top 40
			left 5
			width 180
		
		add combobox name Dashboards
			caption "Dashboards disponíveis"
			top 80
			left 5
			width 120
			
		add combobox name Effects
			caption "Efeitos disponíveis"
			top 80
			left 130
			width 120
			
		add combobox name TimeEffect
			caption "Tempo de Transição"
			top 80
			left 255
			width 120
			
		add button name ADD2SLIDESHOW
			caption "Adicionar"
			tooltip "Adicionar o dashboard à lista de apresentação"
			on click add2Slideshow()
			top 90
			left 380
			width 60
			height 23
			
		add listbox name Slideshow
			caption "Ordem dos Dashboards na Apresentação"
			top 140
			left 5
			width 350
		
	end presentation
	
	command BIncDataError(aoEvent)
		bifwMsgStop( aoEvent:getParam() )
	end command

	
	command BIncDataChange(aoEvent)
		::getWidMap():values2Widgets()
	end command

	
	command BIncDataOK(aoNotify)
	    local oContMain := biGetControl("dshMain")
		presentation:dispatch( EV_CLOSE_VIEW, RC_OK )
		oContMain:execCommand("reLoadTree")
		
		call saveDashboards() of ::getController()
	end command
	
	command fillComboboxs()
		
		Local oWidSlide
		
		call getDashboards() of self
		call getTimes() of self
		call getEffects() of self
		
		oWidSlide := presentation:getWidget("Slideshow")
		oWidSlide:SetItems({})
		oWidSlide:refresh()
		
	end command
	
	command getDashboards()
		Local aDashboards := call getdashboards() of ::getController()
		Local oWidget := presentation:getWidget("Dashboards")
		
		oWidget:setItems({})
		aEval(aDashboards, {|x| oWidget:add({x[3], allTrim(x[1])})})
		oWidget:refresh()
	end command 
	
	command getTimes()
		Local aEffects := {{"1", "Rápido"}, {"5", "Moderado"}, {"10", "Lento"}} //call getEffects() of ::getController()
		Local oWidget := presentation:getWidget("TimeEffect")
		
		oWidget:setItems({})
		aEval(aEffects, {|x| oWidget:add({x[1], allTrim(x[2])})})
		oWidget:refresh()
	end command
	
	command getEffects()
		Local aEffects := call getEffects() of ::getController()
		Local oWidget := presentation:getWidget("Effects")
		
		oWidget:setItems({})
		aEval(aEffects, {|x| oWidget:add({x[1], allTrim(x[2])})})
		oWidget:refresh()
	end command
	
	command add2Slideshow()
		Local oWidDash 	:= presentation:getWidget("Dashboards")
		Local oWidEfts 	:= presentation:getWidget("Effects")
		Local oWidTime	:= presentation:getWidget("TimeEffect")
		Local oWidSlide	:= presentation:getWidget("Slideshow")
		Local nInd, lAlreadyHasItem
		Local cKey, cValue
		
		cKey 	:= oWidDash:getValue()
		nPos 	:= aScan(oWidDash:getItems(), {|x| x[1] == cKey})
		cValue 	:= oWidDash:getItems()[nPos][2] + " [Efeito: " + oWidEfts:getValue() + " Tempo: " + oWidTime:getValue() + "]"
		
		lAlreadyHasItem := aScan(oWidSlide:getItems(), {|x| x[1] == cKey}) > 0
		
		If !lAlreadyHasItem
			oWidSlide:add({cKey, cValue})
		EndIf
		oWidSlide:refresh()
	end command
	
end view