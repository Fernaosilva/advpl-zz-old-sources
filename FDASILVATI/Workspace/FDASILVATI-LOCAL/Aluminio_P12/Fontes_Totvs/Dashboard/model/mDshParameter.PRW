#include "mvcIncs.ch"
#include "dshparm.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} DshParameter
Definição do modelo DshParameter

@author    2481 - Paulo R Vieira
@version   P11
@since     17/12/2009
/*/
//-------------------------------------------------------------------------------------
register model DshParameter
	with dao DshParameter
	
	add field ID label STR0005 //###"Identificador"
    	autoinc   
	
   	add field WIDGET
    	required
    
   	add field NAME label STR0006 //###"Nome"
   		required
   	
   	add field PVALUE label STR0007 //###"Valor"
   		required
   		
   	command save(cWidgetID, cName, cValue)
		
		Local lOk
		
		::newRecord()
		::beginEdit()
		
		::setValue( "WIDGET", cWidgetID )
      	::setValue( "NAME", cName )
      	::setValue( "PVALUE", cValue )
      	
		lOk := ::endEdit()
		lOk := lOk .and. ::doProcOper()
		
	end command return (lOk)
	
	command removeChildsOfWidget(cWidgetID)
		Local lOk := .T.
		
		::setFilter( "WIDGET=='" + cWidgetID + "'" )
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

	
	command getParameters(cWidgetID)
		Local aRet := {}
		
		::setFilter( "WIDGET=='" + cWidgetID + "'" )
		while !::EoF()
			aAdd(aRet, { ::getValue("ID"), ::getValue("NAME"), ::getValue("PVALUE") })
		    ::_next()
		enddo
		::clearFilter()
	end command return (aRet)
	
end model