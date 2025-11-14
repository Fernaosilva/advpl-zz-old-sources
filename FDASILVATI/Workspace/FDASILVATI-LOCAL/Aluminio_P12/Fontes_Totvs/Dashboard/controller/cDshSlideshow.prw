#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} DshSlideshow
Definição do modelo DshSlideshow

@author    2481 - Paulo R Vieira
@version   P11
@since     21/12/2009
/*/
//-------------------------------------------------------------------------------------
register controller DshSlideshow
   	model DshSlideshow
   	view DshSlideshow
	
	command show(cSlideShowID)
		
    	::setCrudName("SLIDESHOW")
	    
	    If empty(cSlideShowID)
	    	::dispatch(self, EV_NEW_RECORD, {cSlideShowID})
	    Else
	    	::dispatch(self, EV_EDIT_RECORD, {cSlideShowID})
	    EndIf
		
	end command
	
	command remove(cSlideShowID)
		
		Local lRet := call remove(cSlideShowID) of ::getModel()
		
		If lRet
			// deleta os filhos
			lRet := call removeChildsOfSlideshow(cSlideshowID) of biGetController("DshParameter")
		EndIf
		
	end command return (lRet)
	
	command getDashboards()
		Local aRet := call getDashboards() of biGetController("DshMain")
	end command return ( aRet )
	
	command getEffects()
		Local aRet := call getEffects() of biGetController("DshDashSlide")
	end command return ( aRet )
	
	command saveDashboards()
		Local aRet := call getDashboards() of biGetController("DshgetEffects")
	end command
	
end controller