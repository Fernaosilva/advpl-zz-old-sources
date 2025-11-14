// ######################################################################################
// Projeto: TOTVS Report
// Modulo : Controller
// Fonte  : cConnector - Controlle para conectores
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "rptIncs.ch"
#include "rptconnect.ch"

// ======================================================================================
// Definicao da visão LOGIN - Login
// ======================================================================================
register controller CONNECTOR
   model CONNECTOR
    view CONNECTOR
    crud FORM
  wizard WIZARD

command showGrid()
  local oView := ::getPresentation("grid")

  oView:activate()

end command

command showWizard()

  ::dispatch(self, EV_NEW_RECORD)

end command

command showWizWeb(acTarget)

  httpSession->_TARGET_LOOKUP := acTarget
  ::dispatch(self, EV_NEW_RECORD)

end command

command updData()

  conout(httpSession->_TARGET_LOOKUP)

end command

command lookup(aoTarget)
  local oView := ::getPresentation("lookup")

  oView:setTargetLk(aoTarget)

  oView:activate()

end command

command getConnector(anIDConnector)
	local oConnector := call getConnector(anIDConnector) of ::getModel()

end command return (oConnector)

command getList(aLstTypes)
	local oRet := call getList(aLstTypes) of ::getModel()
	
end command return ( oRet )

command doTestConn()
//	local oConnector := call getConnector() of ::getModel()
//  msgStop("getConnector executado")
//  varInfo("oConnector", oConnector)

//  callback execCB() message NC_DATA_OK from biGetController("xxxxx")

end controller
