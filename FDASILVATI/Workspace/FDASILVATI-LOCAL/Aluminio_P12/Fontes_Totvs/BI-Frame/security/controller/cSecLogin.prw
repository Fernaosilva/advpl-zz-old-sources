// ######################################################################################
// Projeto: TOTVS Report
// Modulo : Controller
// Fonte  : cSecLogin - Controle para login
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "biSecIncs.ch"

// ======================================================================================
// Definicao da visão LOGIN - Login
// ======================================================================================
register controller SECLOGIN

	model SECURITY
	view SECLOGIN

  message EV_CLOSE_VIEW process doCloseView
  
	command login()
		local oLogin

		oLogin := ::getPresentation()

		oLogin:activate()
          
	end command return (oLogin:getReturnCode())
              
  command doCloseView(aoEvent)
    local lRet := .t.
    local oLoginApp := nil
    
    if aoEvent:getParam() == RC_OK
		oLoginApp := biGetApp()
		oLoginApp:reload()
    endif    

  end command return (lRet)
  
end controller