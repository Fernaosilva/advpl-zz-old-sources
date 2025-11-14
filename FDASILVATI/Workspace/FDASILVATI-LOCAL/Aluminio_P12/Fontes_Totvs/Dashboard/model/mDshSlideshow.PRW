#include "mvcIncs.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} DshSlideshow
Definição do modelo DshSlideshow

@author    2481 - Paulo R Vieira
@version   P11
@since     21/12/2009
/*/
//-------------------------------------------------------------------------------------
register model DshSlideshow
	with dao DshSlideshow
	
	add field ID label "Identificador"
    	autoinc   
	
   	add field NAME label "Nome"
    	required
	
   	add field DESCRIPT label "Descrição"
   	
	command getList()
		
		local aNodes := {}
		::goFirst()
		
		while !::eof()
			::updFromDAO() 
			aAdd(aNodes, { ::getValue("NAME"), "SLD", ::getValue("ID")})
			::goNext()
		enddo
	    
	end command return ( aNodes )
	
	command remove(cID)
    	
    	local lOk := .f.
		
		if ::seekByPk({ cID })
      		::deleteRecord()	
			lOk := ::doProcOper()
	    	if !(lOk)
	    		conout("O processamento desta requisição gerou os seguintes erros")
	    		varinfo("ERROR", ::GetErrors())
	    	end
		endif
		
	end command return (lOk)
	
end model