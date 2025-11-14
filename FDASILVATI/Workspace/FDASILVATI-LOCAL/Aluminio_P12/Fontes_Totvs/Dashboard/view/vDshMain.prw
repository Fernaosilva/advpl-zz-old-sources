// ######################################################################################
// Projeto: DashBoard
// Modulo : View
// Fonte  : vDshMain - View Principal
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 03.12.09 | 0000-BI TEAM      | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"
#include "dshdash.ch"

// ======================================================================================
// Definicao da visão Principal
// ======================================================================================
              

extended view DshMain    
	data cDshId 
	
	method getDshID() 
	method setDshID() 

end extended view DshMain

method getDshID() view DshMain
return ::cDshId

method setDshID(cValue) view DshMain
	::cDshId := cValue
return 

register extended view DshMain


// ======================================== MAIN ============================================================
	presentation default type dialog no popup
		width 100%
		height 100%
		status bar off 
		message NC_DATA_ERROR process onError
	
		on activate loadTree(event)
		on activate loadDash(event)
	
		//LAYER
		begin layer
			align none
			width 100%
			height 100%
	
			//BOTTOM
			begin layer bottom size 43
				slidable .F.
				closable .F.
				open space 0
	
			 	add panel
					top 0
					bottom 0
					left 0
					right 0
					add style "main_footer"
	
					add panel
						add style "left"
						top 0
						bottom 0
						left 0
						width 87
					end panel
				
					add panel
						add style "center"
						top 0
						bottom 0
						left 87
						right 180
					end panel
				
					add panel
						add style "right"	
						top 0
						bottom 0
						right 0
						width 180
						
						add panel
							add style "users"
							top 0
							bottom 0
							left 0
							width 45
							on click userOnClick()
							tooltip STR0001 //"Cadastro de Usuários"
						end panel
						
						add panel
							add style "ajuda"
							top 0
							bottom 0
							left 45
							width 45
							on click ajudaOnClick()  
								exec in client doHelp("http://" + GetPvProfString(GetEnvServer(), "HELPSERVER", "ERROR", GetADV97()) + "/" + GetPvProfString(GetEnvServer(), "RPOLANGUAGE", "portuguese", GetADV97()))
							tooltip STR0003 //"Obtenha Ajuda"
						end panel

						add panel
							add style "about"	
							top 0
							bottom 0
							left 90
							width 45
							tooltip STR0004 //"Sobre"
							on click aboutOnClick()
						end panel
												
						add panel
							add style "security"	
							top 0
							bottom 0
							right 0
							left 135
							width 45
							tooltip STR0005 //"Sair do Sistema"
							on click logoutOnClick()
								exec in client logout(STR0029) //"Deseja realmente sair do sistema?"
	
						end panel
	
					end panel
	
				end panel	
	
			end layer bottom
	
			//LEFT
			begin layer left size 30%
				resizable 
				slidable .T.
				closable .T. 
				open space 5
	
				add panel
					top 5   
					bottom 2
					left 5
					right 0
	
					add widget WCabTitle 
						height 26
						width 100%
						caption STR0028 //"Menu"
					
					add panel 
						top 26
						left 0
						right 0
						bottom 0
						add style "leftPanel"
											
						add panel name MAIN
							add style "pnlTree"
							top 5
							bottom 30
							left 5
							right 5 
							scroll auto
			                
							add tree name TREE1
								top 0
								bottom 0
								left 0
								right 0   
		
						end panel 
						
						add panel
							add style "pnlTreeInstruction"
							bottom 0
							height 30
							left 5
							right 5 
			                
							add label
				            caption STR0006 //"'Clique' e 'Segure' no item da árvore e 'Arraste' para a área de Dashboard"
				            add style "dshInformation"
            				align top

						end panel
					end panel
				
				end panel
	
			end layer left
	
			//CENTER
			begin layer center
	
				add panel
					top 5   
					bottom 2
					left 0
					right 5
	
					add widget WCabTitle name DSHTITLE
						height 26
						width 100%
						caption STR0020 //"Dashboard"
				
				
					add panel name EDITOR
						add style "pnlEditor"
						top 26   
						bottom 31
						left 0
						right 0 
						scroll auto
						droppable scope "editor"
						on drop onDrop(event)
					
					end panel
				
					
					add panel name TOOLBAR	 
						add style "bi-linkpane"
						add style "bi-toolbar"
						bottom 0
						left 0
						right 0 
						height 30
						scroll none  
						
						add button
							top 5
							right 200
							width 70
							height 23                  
							caption STR0007 //"Apresentação"
							tooltip STR0008 //"Apresentação rápida deste Dashboard"
							on click dshRefresh_onClick()	
								exec in client showSlide()
						
						add button name DSH_SAVE
							add style "bi-button-default"
							top 5
							right 85
							width 70
							height 23                  
							caption STR0009 //"Salvar"
							tooltip STR0010 //"Salvar Dashboard"
							on click dshSave_onClick(event)	
								exec in client getWidPosistion()
						
						add button name DSH_REFRESH
							add style "bi-dsh-refresh-slide"
							top 5
							right 5
							width 70
							height 23
							caption STR0011 //"Atualizar"
							tooltip STR0012 //"Atualizar Dashboard"
							on click dshRefresh_onClick()               
						
					end panel

				end panel
	
			end layer center
	
		end layer
	
	end presentation
// ==============================================================================================================

	
	
	
		
	command loadTree(oEvent)
		local aData      
		local oTree      
		local nItem      := 0
	
		local oItGraph   := nil, oItGraph2   := nil
		local oItPlan    := nil, oItPlan2    := nil
		local oItWeb     := nil
	
		local oFdTotvs   := nil
		local oFdDshMain := nil
		local oFdGraf    := nil
		local oFdTab     := nil
		local oFdUrl     := nil
		local oFdDsh     := nil
		local oFdApre    := nil
		local oFdApoio   := nil
	
		local oNewGraf   := nil
		local oNewTab    := nil
		local oNewUrl    := nil
		local oNewDsh    := nil
		local oNewApre   := nil
		
		local oCadCon    := nil
		
		local oControl   := ::getController()
		
		aData      := call loadTree( self ) of oControl
		oTree      := presentation:getWidGet("TREE1")
	 	oWidMap := oTree:getWidMap()
	
		oTree:clearItems()
	
		oFdTotvs := oWidMap:newWidget("WItemTree", ,oControl)
		oFdTotvs:setCaption("TOTVS") 
		oFdTotvs:addIconStyle("ic_folder")
	
		
		//Visão
		oFdDshMain := oWidMap:newWidget("WItemTree", ,oControl)
		oFdDshMain:setCaption(STR0013) //"Visão"
		oFdDshMain:addIconStyle("ic_folder")
	
		
		//Gráfico	
		oFdGraf := oWidMap:newWidget("WItemTree", ,oControl)
		oFdGraf:setCaption(STR0014) //"Gráfico"
		oFdGraf:addIconStyle("ic_grafico")	
		
		oNewGraf := oWidMap:newWidget("WItemTree", ,oControl)
		oNewGraf:setCaption(STR0015) //"Adicionar Gráfico"
		oNewGraf:addIconStyle("ic_novo") 
		oNewGraf:addLabelStyle("bi-link")
		oNewGraf:addEvent(EV_MOUSE_CLICK, { |event, ctx| ctx:execCommand("OnClickTree", "GRAPH") }, self )
	
		//Tabela
		oFdTab := oWidMap:newWidget("WItemTree", ,oControl)
		oFdTab:setCaption(STR0016) //"Tabela"
		oFdTab:addIconStyle("ic_planilha")    
		
		oNewTab := oWidMap:newWidget("WItemTree", ,oControl)
		oNewTab:setCaption(STR0017) //"Adicionar Tabela"
		oNewTab:addIconStyle("ic_novo")	 
		oNewTab:addLabelStyle("bi-link")
	 	oNewTab:addEvent(EV_MOUSE_CLICK, { |event, ctx| ctx:execCommand("OnClickTree", "TABLE") }, self)
		
		//Url
		oFdUrl := oWidMap:newWidget("WItemTree", ,oControl)
		oFdUrl:setCaption(STR0018) //"Url"
		oFdUrl:addIconStyle("ic_web")
	
		oNewUrl := oWidMap:newWidget("WItemTree", ,oControl)
		oNewUrl:setCaption(STR0019) //"Adicionar URL"
		oNewUrl:addIconStyle("ic_novo")	
		oNewUrl:addLabelStyle("bi-link")
		oNewUrl:addEvent(EV_MOUSE_CLICK, { |event, ctx| ctx:execCommand("OnClickTree", "URL") }, self)
		
		//Dashboard
		oFdDsh := oWidMap:newWidget("WItemTree", ,oControl)
		oFdDsh:setCaption(STR0020) //"DashBoard"
		oFdDsh:addIconStyle("ic_folder")
	
		oNewDsh := oWidMap:newWidget("WItemTree", ,oControl)
		oNewDsh:setCaption(STR0021) //"Adicionar Dashboard"
		oNewDsh:addIconStyle("ic_novo")	
		oNewDsh:addLabelStyle("bi-link")
		oNewDsh:addEvent(EV_MOUSE_CLICK, { |event, ctx| ctx:execCommand("OnClickTree", "DASHBOARD") }, self) 
		
		//Apoio
		oFdApoio := oWidMap:newWidget("WItemTree", ,oControl)
		oFdApoio:setCaption(STR0022) //"Apoio"
		oFdApoio:addIconStyle("ic_folder")   

		oCadCon := oWidMap:newWidget("WItemTree", ,oControl)
		oCadCon:setCaption(STR0023) //"Gerenciar Conexões"
		oCadCon:addIconStyle("ic_tools")
		oCadCon:addLabelStyle("bi-link")
		oCadCon:addEvent(EV_MOUSE_CLICK, { |event, ctx| ctx:execCommand("OnClickTree", "APOIO_CONEXAO") }, self) 
				
		//Apresentação	
		//oFdApre := oWidMap:newWidget("WItemTree", ,oControl)
		//oFdApre:setCaption("Apresentação") 
		//oFdApre:addIconStyle("ic_folder")
		
		//oNewApre := oWidMap:newWidget("WItemTree", ,oControl)
		//oNewApre:setCaption("Adicionar Apresentação") 
		//oNewApre:addIconStyle("ic_novo")
		//oNewApre:addLabelStyle("bi-link")
	 	//oNewApre:addEvent(EV_MOUSE_CLICK, { |event, ctx| ctx:execCommand("OnClickTree", "SLIDESHOW") }, self)
		
		oTree:beginUpdate()                  
		// anId, acDesc, anIdPai, acImgOpen, acImgClose
	 
		oTree:addItem(1,  STR0020,   ,  , ,oFdTotvs) 	//"Dashboard"
		oTree:addItem(2,  STR0013,  1,  , ,oFdDshMain) 	//"Visão"
		oTree:addItem(3,  STR0014,  2,  , ,oFdGraf)		//"Gráfico"
		oTree:addItem(4,  STR0024,  3,  , ,oNewGraf)	//"Novo"
		oTree:addItem(5,  STR0016,  2,  , ,oFdTab)		//"Tabela"
		oTree:addItem(6,  STR0024,  5,  , ,oNewTab)		//"Novo"
		oTree:addItem(7,  STR0018,  2,  , ,oFdUrl)		//"Url"
		oTree:addItem(8,  STR0024,  7,  , ,oNewUrl) 	//"Novo"
		oTree:addItem(9,  STR0020,  1,  , ,oFdDsh)		//"Dashboard"
		oTree:addItem(10, STR0024,  9,  , ,oNewDsh) 	//"Novo"
		oTree:addItem(11, STR0025,  1,  , ,oFdApoio)	//"Apoio"
		oTree:addItem(12, STR0026,  11,  , ,oCadCon)	//"Gerenciar Conexões"

		//oTree:addItem(11, "Apresentação",  1,  , ,oFdApre)
		//oTree:addItem(12, "Novo"		, 11,  , ,oNewApre)
		
		for nItem := 1 to len(aData)     
			oItWeb := oWidMap:newWidget("WItemTree", ,oControl)
			oItWeb:setDraggable(.T.)
	      	oItWeb:addIconStyle("ic_del")
	      	oItWeb:setDragScope("editor")
			oItWeb:setCaption(alltrim(aData[nItem][1]))
			oItWeb:setIDWidget(aData[nItem][3])
			oItWeb:setIconClick(&('{ |event, ctx| ctx:execCommand("onDelete", "' + oItWeb:getUID() + '", "' + upper(allTrim(aData[nItem][2])) + '") }'), self, "msgConfirmation", STR0039) //##"Deseja realmente excluir?"
			oItWeb:setToolTipIcon(STR0027) //"Excluir"
	
			If upper(allTrim(aData[nItem][2])) == "URL"
				oTree:addItem((nItem+100), alltrim(aData[nItem][1])	,  7,  , ,oItWeb)
			ElseIf upper(allTrim(aData[nItem][2])) == "TABLE"
				oTree:addItem((nItem+100), alltrim(aData[nItem][1])	,  5,  , ,oItWeb)
			ElseIf upper(allTrim(aData[nItem][2])) == "GRAPH"
				oTree:addItem((nItem+100), alltrim(aData[nItem][1])	,  3,  , ,oItWeb)
			ElseIf upper(allTrim(aData[nItem][2])) == "DSH"
				oItWeb:setDraggable(.F.)
				oItWeb:setLabelClick(&('{ |event, ctx| ctx:execCommand("onClickDsh", "' + aData[nItem][3] + '") }'), self)
				oItWeb:addLabelStyle("bi-link")
				oTree:addItem((nItem+100), alltrim(aData[nItem][1])	,  9,  , ,oItWeb)			
				
			/*ElseIf upper(allTrim(aData[nItem][2])) == "SLD"
				oItWeb:setDraggable(.F.)
				oTree:addItem((nItem+100), alltrim(aData[nItem][1])	, 11,  , ,oItWeb) */
	  		EndIf
	  		
		next nItem
	
	  oTree:endUpdate()
	end command 

	
	command onDrop(oEvent)
		Local oParm		:= oEvent:getParam()
		Local oWidget	:= nil
		Local oPnlView	:= nil
		
		oWidget := biUID2Obj(oParm:getCValue("DRAG_ID")):getParent()
		oPnlView := call buildWidget(oWidget:getIDWidget()) of ::getController()
		
		if valtype(oPnlView) == "O"
			oPnlView:setTop(oParm:getNValue("POS_Y"))
			oPnlView:setLeft(oParm:getNValue("POS_X"))
			oPnlView:setWidth(200)
			oPnlView:setHeight(200)
	    	oPnlView:render()
		endif
	end command 

	             
	command onClickTree(tp)
		local oControl := nil
		
		if upper(tp) == "APOIO_CONEXAO"
			oControl := biGetController("connector")
			call showGrid() of oControl
		else
			call newWzd(tp) of ::getController()
		endif
	end command 


	command onDelete(cUId,tp)
		Local oWidget	:= nil
	    Local cId		:= ""
	    
		//Recupera o objeto		
		oWidget := biUID2Obj(cUId)
		cId := oWidget:getIDWidget()
		
		If tp == "DSH" 		//Dashboard
			call removeDash(cId) of ::getController()
			If cId == ::getDshID() 
				//Se estiver posicionado recarrega o dashboard
				::setDshID("")
				call closeAllWidGet() of ::getController()  
				call loadDash() of ::getController()  
			Endif
		/*ElseIf tp == "SLD" 	//Slideshow
			call removeSlide(cId) of ::getController()*/
		Else				//WidGet
			call removeWidget(cId) of ::getController()
		EndIf
	
		
		call reLoadTree() of ::getController()
		
	end command 


	command onClickDsh(cDshId)
		call closeAllWidGet() of ::getController()  
		call loadDash(self,cDshId) of ::getController()
		::getPresentation():getWidget("EDITOR"):getWidShow():render()
	end command 
	
	command ajudaOnClick()

	end command


	command aboutOnClick()
		local oControl := biGetController("dshabout")
		call show() of oControl
	end command

	
	command configOnClick()

	end command

	
	command userOnClick()
		local oControl := biGetController("secuser")
		call GRID() of oControl
	end command

	
	command logoutOnClick()
	end command

	
	command dshSave_onClick(event)
		call saveDshWidget(event) of ::getController()
	end command


	command loadDash(event)	
		call closeAllWidGet() of ::getController()  
		call loadDash() of ::getController()  
	end command 

        
	command dshRefresh_onClick(oView)
		Local cDshId := ::getDshID()
		
		call closeAllWidGet() of ::getController()  
		call loadDash(oView,cDshId) of ::getController()
		::getPresentation():getWidget("EDITOR"):getWidShow():render()
	end command 
	
	
	command OnError(aoNotify)
		bifwMsgStop( aoNotify:getParam() )
	end command 


end view