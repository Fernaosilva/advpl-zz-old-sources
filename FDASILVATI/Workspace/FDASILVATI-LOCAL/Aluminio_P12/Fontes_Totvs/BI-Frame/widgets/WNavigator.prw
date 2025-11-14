// ######################################################################################
// Projeto: MVC - Framework para MVC
// Modulo : Widgets
// Fonte  : WNavigator - Definição do widget para navegação
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 05.08.09 | 0548-Alan Cândido     | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"
#include "bifWNaviga.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} WNavigator
Monta uma "toolbar" de navegação

@author		0548 - Alan Cândido
@version	P11
@since		05/08/2009
/*/
//-------------------------------------------------------------------------------------

register widget WNavigator

	presentation widget
		align top
		dimension 1, 33
		add style "bi-linkpane"
				
		before activate befActivate(event)

		add panel
			top 5
			left 5
			right 5
			bottom 5

			add button 
				caption STR0001 //"Primeiro"
				dimension 70, 1
				align left
				on click doNavig(event, DAO_FIRST, 0)
		
			add button 
				caption STR0002 //"Anterior"
				dimension 70, 1
				align left
				on click doNavig(event, DAO_SKIP, -1)
		
			add button 
				caption STR0003 //"Próximo"
				dimension 70, 1
				align left
				on click doNavig(event, DAO_SKIP, 1)
		
			add button 
				caption STR0004 //"Último"
				dimension 70, 1
				align left
				on click doNavig(event, DAO_LAST, 0)

			add vspacer
				width 5

			add button 
				caption STR0005 //"Atualizar"
				dimension 70, 1
				align left
				on click doNavig(event, DAO_FIRST, 0) //TODO: Implementar DAO_REFRESH
	
			add vspacer
				width 5

			add button 
				caption STR0006 //"Novo"
				dimension 70, 1
				align left
				add style "bi-button-default"
				on click doNewRec(event) 

	end panel
	    
	/*
		add combobox name cbFilter
			align right
			caption "Filtro"
			dimension 220, 20                
			label align VW_ALIGN_LEFT
			label width 70
			add item "__0", "<nenhum>"
			add item "__1", "<personalizar>"
			on change appFilter(event)
	*/    
	
	end presentation
	
	command befActivate()
		local oFilter, nInd, cbFilter, oFilterList, nLen
	
		cbFilter := ::getWidMap():getWidget("cbFilter")
		oFilterList := ::getController():getModel():getFilterList()
		nLen := oFilterList:childCount()
	
		for nInd := 1 to nLen
			oFilter := oFilterList:childByPos(nInd)
	//		cbFilter:add({ oFilter:getName(), oFilter:getTitle() })
		next  
	
	end command
	
	command appFilter(oEvent)
		local cValue := oEvent:getSourceObject():getValue()
	  
		::dispatch(EV_APPLY_FILTER, cValue)
	
	end command
	
	command doNavig(oEvent, anDir, anSkip)
	
		::dispatch(EV_NAVIGATION, { anDir, anSkip, 10 } )
	
	end command
	
	command doNewRec(oEvent)
	
	  ::dispatch(EV_NEW_RECORD)
	
	end command
	
end widget


