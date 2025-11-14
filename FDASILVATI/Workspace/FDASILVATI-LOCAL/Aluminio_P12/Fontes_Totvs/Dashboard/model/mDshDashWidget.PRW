#include "mvcIncs.ch"
#include "dshdash.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} DshDashWidget
Definição do modelo DshDashWidget

@author    2481 - Paulo R Vieira
@version   P11
@since     21/12/2009
/*/
//-------------------------------------------------------------------------------------
register model DshDashWidget
	with dao DshDashWidget
	
	add field ID 
   		autoinc
   		
	add field DASHBOARD
		required
	
  	add field WIDGET
  		required
  	
   	add field POS_X 
   		required
   	
   	add field POS_Y 
   		required
   	
   	add field WIDTH 
   		required
   	
   	add field HEIGHT 
   		required
   	

   	
	command getListByDsh(cDshId)
		Local aNodes := {}
		
		If ::Seek(2, {cDshID})
			::updFromDAO()
			While !::eof() .AND. (::getValue("DASHBOARD") == cDshID)
				aAdd(aNodes, { 	::getValue("ID"),;
								::getValue("DASHBOARD"),;
								::getValue("WIDGET"),;
								::getValue("POS_X"),;
								::getValue("POS_Y"),;
								::getValue("WIDTH"),;
								::getValue("HEIGHT") })
				::goNext()
				::updFromDAO()
			EndDo
		EndIf
	end command return (aNodes)
	

	command removeDshWid(cWidId)	
    	local lOk := .f.

		if ::seekByPk({ cWidId })                       
      		::deleteRecord()	
			lOk := ::doProcOper()
	    	if !(lOk)
	    		conout(STR0036) //"O processamento desta requisição gerou os seguintes erros"
	    		varinfo(STR0037, ::GetErrors()) //"ERRO"
	    	end
		endif
		    
	end command return (lOk)

	
end model