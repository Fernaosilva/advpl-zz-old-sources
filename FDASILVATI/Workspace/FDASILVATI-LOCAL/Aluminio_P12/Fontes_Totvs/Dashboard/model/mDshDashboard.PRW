#include "mvcIncs.ch"
#include "dshdash.ch"

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} DshDashboard
Definição do modelo DshDashboard

@author    2481 - Paulo R Vieira
@version   P11
@since     21/12/2009
/*/
//-------------------------------------------------------------------------------------
register model DshDashboard
	with dao DshDashboard
	
	add field ID label STR0030 //"Identificador"
    	autoinc   
	
   	add field NAME label STR0031 //"Nome"
    	required
	
   	add field DESCRIPT label STR0032 //"Descrição"
   	
   	
	command getList()
		local aNodes := {}
		::goFirst()
		
		while !::eof()
			::updFromDAO() 
			aAdd(aNodes, { ::getValue("NAME"), "DSH", ::getValue("ID")})
			::goNext()
		enddo
	    
	end command return ( aNodes )
	
	
	
	command remove(cID)
	   	Local lOk 			:= .T.
	   	Local oModDshWid 	:= nil 
	   	Local oModSlide		:= nil
	   	
		if ::seekByPk({ cID }) 
			//Verifica se existe registros sendo utilizado no SlideShow
			oModSlide := biGetModel("DshDashSlide")
			If !oModSlide:Seek(2, {cID}) 
				//Exclui em cascata os DashWidgets
				oModDshWid := biGetModel("DshDashwidget")
				If oModDshWid:Seek(2, {cID})
					oModDshWid:updFromDAO()
					While !oModDshWid:eof() .AND. (oModDshWid:getValue("DASHBOARD") == cID)
						oModDshWid:deleteRecord()
						lOk := lOk .and. oModDshWid:doProcOper()
						oModDshWid:goNext()
						oModDshWid:updFromDAO()
					EndDo                      
				Endif
	            
				//Excluindo Dashboard
				if lOk
	      			::deleteRecord()
					lOk := lOk .and. ::doProcOper()
				else
					aadd(::FErrors,STR0033) //"Erro ao excluir registros filhos."
				endif	
		    	
		    else	 
				lOk := .F.
				aadd(::FErrors,STR0034 + CRLF + STR0035) //"Não foi possível excluir o registro." + CRLF + "Registro está sendo utilizado no SlideShow."
			endif
		endif
		
		if !(lOk)
    		conout(STR0036) //"O processamento desta requisição gerou os seguintes erros"
    		varinfo(STR0037, ::GetErrors()) //"ERRO"
    	endif
		    
	end command return (lOk)
	
end model