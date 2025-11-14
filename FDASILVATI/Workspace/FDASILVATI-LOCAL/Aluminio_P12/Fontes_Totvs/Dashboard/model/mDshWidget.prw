// ######################################################################################
// Projeto: TOTVS Report
// Modulo : Model
// Fonte  : mDshWidget - Modelo Login
// ---------+---------------------+------------------------------------------------------
// Data     | Autor               | Descricao
// ---------+---------------------+------------------------------------------------------
// 15.07.09 | 2516-Lucio Pelinson | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "mvcIncs.ch"
#include "dshwidget.ch"

// ======================================================================================
// Definicao do model Dashboard - WIDGET
// ======================================================================================

register model DshWidget
	with dao DshWidget 
   	
   	add field ID label STR0016			//###"Código" 
   		autoinc
	
   	add field NAME label STR0017		//###"Nome"
    	required
	
	add field OBS  label STR0018			//###"Observação"
	
   	add field URL label STR0019		//###"Url"
   		required
    
    add field TIPO label STR0020			//###"Tipo" 
    	required
    
	add field ID_CONNECT label STR0021	//###"Conexão utilizada"
		required
	
	add field SERV_NAME label STR0022	//###"Nome Serviço utilizado"
		required
   	
   	add field SERV_ENTRY label STR0023	//###"Ponto de Entrada do Serviço utilizado"
   		required
   	
	command getList()
		
		local aNodes := {}
		::goFirst()
		
		while !::eof()
			::updFromDAO()
			aAdd(aNodes, { ::getValue("NAME"), ::getValue("TIPO"), ::getValue("ID")})
			::goNext()
		enddo
	    
	end command return ( aNodes )

	command remove(cID)
    	Local lOk 			:= .F.
    	Local oModDshWid	:= nil 
    	Local oModParam		:= nil

		oModDshWid := biGetModel("DshDashwidget")    	
		If !oModDshWid:Seek(3, {cID})
			If ::seekByPk({ cID })                       
	      		::deleteRecord()	
				lOk := ::doProcOper()
			Else                     
				aadd(::FErrors, STR0024) //###"Registro não Localizado"
				lOk := .F.
			Endif
			
			If lOk .AND. !(::getValue("TIPO") == "URL")
				oModParam := biGetModel("DshParameter")
				lOk := oModParam:execCommand("removeChildsOfWidget",cID)
				If !lOk            
					aEval(oModParam:GetErrors(), {|x| aadd(::FErrors,x) })				
				Endif
			EndIf
		Else                       
			lOk := .F.
			aadd(::FErrors, STR0025 + CRLF + STR0026) //###"Não foi possível excluir o registro." ###"Registro está sendo utilizado em um ou mais DashBoards."
		Endif

		If !(lOk)
    		conout(STR0027)	//###"O processamento desta requisição gerou os seguintes erros"
    		varinfo("ERROR", ::GetErrors())
		End
		    
	end command return (lOk)	
	
end model