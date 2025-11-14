#include "mvcIncs.ch"
#include "dshparm.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} DshParmOpts
Definição do modelo DshParmOpts

@author    2481 - Paulo R Vieira
@version   P11
@since     17/12/2009
/*/
//-------------------------------------------------------------------------------------
register model DshParmOpts
	with dao DshParmOpts
	
	add field ID label STR0005 //###"Identificador"
    	autoinc   
	
   	add field PARAMETER 
    	required
    	
   	add field OPT_LABEL label STR0006 //###"Nome"
   		required
   	
   	add field OPT_VALUE label STR0007 //###"Valor"
   		required
   	
	command getList()
		
		Local aNodes := {}
		
		::goFirst()
		while !::eof()
			::updFromDAO()
			aAdd(aNodes, { ::getValue("OPT_LABEL"), ::getValue("OPT_VALUE") })
			::goNext()
		enddo
	    
	end command return (aNodes)
	
end model