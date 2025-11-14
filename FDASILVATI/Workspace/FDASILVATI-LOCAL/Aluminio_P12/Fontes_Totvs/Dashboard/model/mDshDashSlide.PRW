#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} DshDashSlide
Definição do modelo DshDashSlide

@author    2481 - Paulo R Vieira
@version   P11
@since     21/12/2009
/*/
//-------------------------------------------------------------------------------------
register model DshDashSlide
	with dao DshDashSlide
		
	add field DASHBOARD
		required
	
  	add field SLIDESHOW
  		required

   	add field SLIDEORDER label "Ordem de apresentação"
   		required
   		  	
   	add field TIMER label "Tempo de refresh"
   		required
   	
   	add field EFFECT label "Efeito aplicado"
   		required
   	
	command getList(acParentID)
		
		Local aNodes := {}, oList
		
		If ::getByPk({ acIDPai })
			oList := ::getCollection("child"):getModel()
		
			oList:goFirst()
			While !oList:eof()
				::updFromDAO()
				aAdd(aNodes, { oList:getValue("SLIDEORDER"), oList:getValue("TIMER"), oList:getValue("EFFECT") })
				oList:goNext()
			EndDo
		EndIf
	    
	end command return (aNodes)
	
	command removeChildsOfSlideshow(cSlideshowID)
		
		Local lOk := .F.
		
		::setFilter( "SLIDESHOW=='" + cSlideshowID + "'" )
		while !::EoF()
		    ::deleteRecord()
            lOk := ::doProcOper() 
            If !lOk
            	break
            EndIf
			::_next()
		enddo
		::clearFilter()
  		
	end command return (lOk)
	
	command getEffects()
		
		Local aRet := {}
		
		aAdd(aRet, {"blindX", "blindX"})
		aAdd(aRet, {"blindY", "blindY"})
		aAdd(aRet, {"blindZ", "blindZ"})
		aAdd(aRet, {"cover", "cover"})
		aAdd(aRet, {"curtainX", "curtainY"})
		aAdd(aRet, {"fade", "fade"})
		aAdd(aRet, {"fadeZoom", "fadeZoom"})
		aAdd(aRet, {"growX", "growX"})
		aAdd(aRet, {"growY", "growY"})
		aAdd(aRet, {"scrollUp", "scrollUp"})
		aAdd(aRet, {"scrollDown", "scrollDown"})
		aAdd(aRet, {"scrollLeft", "scrollLeft"})
		aAdd(aRet, {"scrollRight", "scrollRight"})
		aAdd(aRet, {"scrollHorz", "scrollHorz"})
		aAdd(aRet, {"scrollVert", "scrollVert"})
		aAdd(aRet, {"shuffle", "shuffle"})
		aAdd(aRet, {"slideX", "slideX"})
		aAdd(aRet, {"slideY", "slideY"})
		aAdd(aRet, {"toss", "toss"})
		aAdd(aRet, {"turnUp", "turnUp"})
		aAdd(aRet, {"turnDown", "turnDown"})
		aAdd(aRet, {"turnLeft", "turnLeft"})
		aAdd(aRet, {"turnRight", "turnRight"})
		aAdd(aRet, {"uncover", "uncover"})
		aAdd(aRet, {"wipe", "wipe"})
		aAdd(aRet, {"zoom", "zoom"})		
		
	end command return (aRet)
	
end view
