#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} DshSlideshow
Definição do modelo DshSlideshow

@author    2481 - Paulo R Vieira
@version   P11
@since     21/12/2009
/*/
//-------------------------------------------------------------------------------------
register controller DshDashSlide
   	model DshDashSlide
   	view DshDashSlide
	
	command removeChildsOfSlideshow(cSlideShowID)
		
		Local lRet := call removeChildsOfSlideshow(cSlideShowID) of ::getModel()
		
	end command return (lRet)
	
	command getEffects()
		
		Local aRet := call getEffects() of ::getModel()
		
	end command return ( aRet )
	
end controller