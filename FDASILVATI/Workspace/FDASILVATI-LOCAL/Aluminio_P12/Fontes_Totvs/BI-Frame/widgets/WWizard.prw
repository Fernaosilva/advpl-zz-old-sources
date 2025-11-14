// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : Widgets
// Fonte  : WWizard - Definição do widget para criação de assistentes
// ---------+-----------------------+----------------------------------------------------
// Data		| Autor						| Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0548-Alan Cândido		| FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"
#include "bifwwizard.ch"

#define OP_SKIP		1
#define OP_COMPLETE	2
#define OP_CLOSE		3

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} WWizard
Criação de assistentes

@author		0548 - Alan Cândido
@version	P11
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------
extended widget WWizard
	data FCancel
	data FEnd
	data FBack
	data FNext
	data FComplete
	data FDesc
	data FFinish
	data FIntroduction
	data FFirstPage
	data FLastPage
	data FTitle
	data FOldCaption
  data FMinSteps
  data FMaxSteps

	method setFinish()
	method getFinish()
	method setIntroduction()
	method getIntroduction()

	method doAfterConstructor()
	method afterInit()
	method addPage()
	method doRefresh()
  method setMinSteps()
  method getMinSteps()
  method setMaxSteps()
  method getMaxSteps()

end extended widget WWizard

method setMinSteps(anValue) widget WWizard

  ::FMinSteps := anValue
  
return

method getMinSteps() widget WWizard
             
return ::FMinSteps

method setMaxSteps(anValue) widget WWizard

  ::FMaxSteps := anValue
  
method getMaxSteps() widget WWizard

return ::FMaxSteps

method doRefresh() widget WWizard
	local aPages := ::getPropValue("Pages")

	_Super:doRefresh()

	::FCancel:refresh()
	::FEnd:refresh()
	::FBack:refresh()
	::FNext:refresh()
	::FComplete:refresh()
	::FDesc:refresh()

	aEval(aPages, { |x, i| x:refresh() } )

return

method doAfterConstructor() widget WWizard

	::FFirstPage := 0
	::FLastPage := 0
  ::FMinSteps := 0
  ::FMaxSteps := 0

return

method addPage(acName, anPos) widget WWizard
	local oPage, oWidMap := ::getWidMap()
	local oParent := oWidMap:childByPos(1):enableLayer( LAYER_LAYOUT_CENTER )
	local aPages := ::getPropValue("Pages")

	oPage := oWidMap:newPage(acName)
	oPage:setParent(oParent)

	if !isNull(anPos)
		aSize(aPages, len(aPages) + 1)
		aIns(aPages, anPos)
		aPages[anPos] := oPage
	else
		aAdd(aPages, oPage)
	endif

	::FLastPage := len(aPages)

return oPage

method setFinish(acValue) widget WWizard

	if valType(acValue) == "C"
		::FFinish := iif(empty(acValue), STR0001, acValue)		//###"Processo concluido com sucesso"
	else
		::FFinish := acValue
	endif

return

method getFinish() widget WWizard

return ::FFinish

method setIntroduction(acValue) widget WWizard

	::FIntroduction := acValue

return

method getIntroduction() widget WWizard

return ::FIntroduction

method afterInit() widget WWizard
	local oWidMap := ::getWidMap()
	local oParent := oWidMap:childByPos(1):enableLayer( LAYER_LAYOUT_NORTH )

	::FFirstPage := 0
	::FLastPage := 0

	::FTitle := oWidMap:newTitle()
	::FTitle:setCaption("")
	::FTitle:setParent(oParent)
	
	::FTitle:setLeft(100)
	::FTitle:setTop(5)
	::FTitle:setRight(5)
	::FTitle:setHeight(50)
	
	::FCancel := oWidMap:getWidget("btCancel")
	::FEnd := oWidMap:getWidget("btEnd")
	::FBack := oWidMap:getWidget("btBack")
	::FNext := oWidMap:getWidget("btNext")
	::FComplete := oWidMap:getWidget("btComplete")
	::FDesc := oWidMap:getWidget("lbDesc")

return

register extended widget WWizard

	presentation widget
	
		message NC_DATA_OK process ncDataOk
		message NC_DATA_ERROR process ncDataError
	
		property Pages			 as array	 default {}
		property CurrentPage as numeric default 0 on change procChangePage(old, new)
	
		before activate prepPages()
	
		begin layer
	
			begin layer top size 90
				add style "bi-wizard-top"

				/*
		      add image
		        align top
		        width 80
		        height 80
		        left 15
		        resource name "biWizard.png"
		        options transparent stretch
				*/

				//TODO: usar componente de imagem
				add panel
					top 5
					left 5
					width 80
					height 80
					add style "bi-wizard-image"
				end panel
	
				add label name lbDesc
					top 50
					left 100
					right 5
					bottom 5
					caption STR0002				//###"Descrição"
	
			end layer top
			
			begin layer center
				add style "bi-wizard-center"
			end layer center
			
			begin layer bottom size 35
				add style "bi-wizard-bottom"
	
		      add custom panel name pnlButton
		
		        add button name btCancel
						  caption STR0003		//###"Cancelar"
							width 80
							align right
							on click doButton(event, -OP_CLOSE)
		
						add vspacer name spcCancel
							width 5
							align right
				
						add button name btEnd
							caption STR0004		//###"Finalizar"
							width 80
							align right
							on click doButton(event, OP_CLOSE)
		
						add vspacer name spcEnd
							width 5
							align right
				
						add button name btBack
							caption STR0005		//###"Voltar"
							width 80
							align right
							on click doButton(event, (-OP_SKIP))
		
						add vspacer name spcBack
							width 5
							align right
				
						add button name btNext
							caption STR0006		//###"Avançar"
							width 80
							align right
							on click doButton(event, OP_SKIP)
		
						add vspacer name spcNext
							width 5
							align right
				
						add button name btComplete
							caption STR0007		//###"Concluir"
							width 80
							align right
							on click doButton(event, OP_COMPLETE)
			
					end custom panel
		
			end layer bottom
	
		end layer

	end presentation

end widget

command doButton(oEvent, anSkip)
	local aPages := ::getPropValue("Pages")
	local nNewPage, aPage

	if abs(anSkip) == OP_CLOSE
		::getPresentation():dispatch(EV_CLOSE_VIEW, iif(anSkip == OP_CLOSE, RC_OK, RC_CANCEL))
	else
		// valida se pode sair da página atual
		if !(anSkip == -OP_SKIP)
			aPage := aPages[::getPropValue("CurrentPage")]
			if isBlock(aPage:getValid())
				if !eval(aPage:getValid(), nil, aPage)
					anSkip := 0
				endif
			endif
		endif

		// verifica se é possivel entrar na página ou em qual delas
		if !(anSkip == OP_COMPLETE)
			nNewPage := ::getPropValue("CurrentPage") + anSkip
		elseif isBlock(aPage:getExecute())
			anSkip := 0
			eval(aPage:getExecute(), nil, aPage)
			nNewPage := ::getPropValue("CurrentPage")
		endif

		aPage := aPages[nNewPage]
		while !isNull(aPage:getWhen())
			if !eval(aPage:getWhen(), nil, aPage)
				nNewPage := nNewPage + anSkip
				if nNewPage < 0 .or. nNewPage > ::FLastPage
					nNewPage := ::getPropValue("CurrentPage")
					exit
				endif
				aPage := aPages[nNewPage]
			else
				exit
			endif
		enddo

		::setPropValue("CurrentPage", nNewPage)
	endif

end command

command procChangePage(xOld, xNew)
	local aPages := ::getPropValue("Pages")
	local nInd := 0
	local oPnlButton := nil
	local oWidMap := ::getWidMap()

	if ::FLastPage == 0
	elseif !xOld == xNew
		if xNew < 1
			::setPropValue("CurrentPage", 1)
		elseif xNew > ::FLastPage
			::setPropValue("CurrentPage", ::FLastPage)
		else
			cAux := aPages[xNew]:getDescription()
			if isNull(cAux)
				cAux := ""
			endif
			::FDesc:setCaption(cAux)

			::FTitle:setCaption( aPages[xNew]:getCaption() )

      if aPages[xNew]:getUpdModel()
		    //presentation:dispatch(EV_UPD_MODEL)
		    ::getPresentation():dispatch(EV_UPD_MODEL)
      endif
      
			aEval(aPages, { |x, i| x:setVisible(i == xNew) } )

			lConf := aPages[xNew]:getName() == "_COMPLETE"

			::FCancel:setEnabled( !( xNew == ::FLastPage ) )
			::FCancel:setVisible( !( xNew == ::FLastPage ) )
			oWidMap:getWidget("spcCancel"):setVisible( !( xNew == ::FLastPage ) )

			::FBack:setEnabled( xNew > 1 .and. xNew < ::FLastPage )
			::FBack:setVisible( xNew < ::FLastPage )
			oWidMap:getWidget("spcBack"):setVisible( xNew < ::FLastPage )
			
			::FNext:setEnabled( !lConf .and. xNew <> ::FLastPage )
			::FNext:setVisible( !lConf .and. xNew <> ::FLastPage )
			oWidMap:getWidget("spcNext"):setVisible( !lConf .and. xNew <> ::FLastPage )

			::FComplete:setEnabled( lConf )
			::FComplete:setVisible( lConf )

			::FEnd:setEnabled( xNew == ::FLastPage )
			::FEnd:setVisible( xNew == ::FLastPage )
			oWidMap:getWidget("spcEnd"):setVisible( xNew == ::FLastPage )
			
			oPnlButton := ::getWidMap():getWidget("pnlButton")

			oPnlButton:AlignAll()

			if ::FEnd:getEnabled()
				if !::FEnd:hasStyle("bi-button-default")
					::FEnd:addStyle("bi-button-default")
				endif

				if ::FComplete:hasStyle("bi-button-default")
					::FComplete:removeStyle("bi-button-default")
				endif

				if ::FNext:hasStyle("bi-button-default")
					::FNext:removeStyle("bi-button-default")
				endif

			elseif ::FComplete:getEnabled()
				if !::FComplete:hasStyle("bi-button-default")
					::FComplete:addStyle("bi-button-default")
				endif

				if ::FEnd:hasStyle("bi-button-default")
					::FEnd:removeStyle("bi-button-default")
				endif

				if ::FNext:hasStyle("bi-button-default")
					::FNext:removeStyle("bi-button-default")
				endif

			elseif ::FNext:getEnabled()
				if !::FNext:hasStyle("bi-button-default")
					::FNext:addStyle("bi-button-default")
				endif

				if ::FComplete:hasStyle("bi-button-default")
					::FComplete:removeStyle("bi-button-default")
				endif

				if ::FEnd:hasStyle("bi-button-default")
					::FEnd:removeStyle("bi-button-default")
				endif
			endif

			oPnlButton:refreshAll()

			if !(left(aPages[xNew]:getName(),1) == "_")
			  //presentation:dispatch(EV_UPD_MODEL)
				::getPresentation():dispatch(EV_UPD_MODEL)
			endif  

			::refresh()
		endif
	endif

end command

command prepPages(oEvent)
	local oWidMap := ::getWidMap()
	local cAux, oParent, aPages
	local oAux

	oParent := oWidMap:childByPos(1):enableLayer( LAYER_LAYOUT_CENTER )
	aPages := ::getPropValue("Pages")

	cAux := ::getIntroduction()
	if !empty(cAux)
		oPage := ::addPage("_introduction", 1)
		oAux := oWidMap:newLabel()
		oAux:setCaption(cAux)
		oAux:setParent(oPage)
		oAux:setAlign(VW_ALIGN_TOP)

		if ::FMinSteps > 0
  			oAux := oWidMap:newLabel()

	      if ::FMaxSteps == 0
			    oAux:setCaption( strtran( STR0008, "[XXX]", bifwStr(::FMinSteps) ) ) //###"Este processo possui [XXX] etapas"
	      else  
		  	  oAux:setCaption( strtran( strtran( STR0009, "[XXX]", bifwStr(::FMinSteps) ) , "[YYY]", biStr(::FMaxSteps) ) ) //###"Este processo, dependendo das dados informados, terá de [XXX] a [YYY] etapas"
	      endif

		  	oAux:setParent(oPage)
	  		oAux:setAlign(VW_ALIGN_BOTTOM)
	  	endif	
	endif

	cAux := ::getFinish()
	if !empty(cAux)
		oPage := ::addPage("_finish")

		oAux := oWidMap:newLabel()
		oAux:setCaption(cAux)
		oAux:setParent(oPage)
		oAux:setAlign(VW_ALIGN_TOP)

	endif

	::FFirstPage := 1 //TODO: ignorar a pagina de abertura na volta, indicando a 2a como FirstPage

	if isNull(::FOldCaption)
		::FOldCaption := ::getPresentation():getCaption()
	endif
	::FTitle:setCaption(::FOldCaption)
	::getPresentation():setCaption(STR0010 + ::FOldCaption)	//###"Assistente: "
	::setPropValue("CurrentPage", 1)

return

command ncDataError(aoNotify)

	bifwMsgStop( aoNotify:getParam() )

end command

command ncDataOK(aoNotify)

	::setPropValue("CurrentPage", ::getPropValue("CurrentPage") + 1)

end command

end widget

