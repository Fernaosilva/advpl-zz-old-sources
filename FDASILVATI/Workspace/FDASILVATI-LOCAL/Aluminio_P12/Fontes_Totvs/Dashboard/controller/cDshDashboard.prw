#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} DshDashboard
Definição do modelo DshDashboard

@author    2481 - Paulo R Vieira
@version   P11
@since     21/12/2009
/*/
//-------------------------------------------------------------------------------------
register controller DshDashboard
   	model DshDashboard
   	view DshDashboard
   	crud NEW_DSH
	
	command show()

		::dispatch(self, EV_NEW_RECORD,,"#ID")
			
	end command

end controller