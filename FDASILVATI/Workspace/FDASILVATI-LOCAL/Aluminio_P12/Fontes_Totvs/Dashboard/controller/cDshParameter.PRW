#include "mvcIncs.ch"
#include "dshparm.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} cDshParameter
Definição do controler para os parâmetros necessários para a conexão entre um widget e
uma aplicação externa

@author    2481 - Paulo R Vieira
@version   P11
@since     06/01/2010
/*/
//-------------------------------------------------------------------------------------
register controller DshParameter
   	model DshParameter
   	view DshParameter
	
	command save(cWidgetID, cName, cValue)
		
		Local lRet := call save(cWidgetID, cName, cValue) of ::getModel()
		
	end command return (lRet)
	
	command removeChildsOfWidget(cWidgetID)
	
		Local lRet := call removeChildsOfWidget(cWidgetID) of ::getModel()
		
	end command return (lRet)
	
	command getParameters(cWidgetID)
		
		Local aRet := call getParameters(cWidgetID) of ::getModel()
		
	end command return (aRet)
	
end controller