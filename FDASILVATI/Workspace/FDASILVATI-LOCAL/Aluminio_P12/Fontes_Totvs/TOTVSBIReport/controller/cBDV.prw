// ######################################################################################
// Projeto: TOTVS Report
// Modulo : Controller
// Fonte  : cBDV - Controle para BDV
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "rptIncs.ch"

// ======================================================================================
register controller BDV
   model BDV
    view BDV
    crud FORM
//  wizard WIZARD

config view

   lookup bdvPai using controller BDV:lkBdvPai()
   collection tables using controller TABLE:showGrid()

end config view

command show()
  local oView := ::getPresentation()

  oView:activate()

return

command getRootBDV(aoEvent)
  local aNodes := {}
  
  aSize(aNodes, len(aNodes)+1)
  aIns(aNodes, 1)
  aNodes[1] := { ID_ROOT_BDV, "BDV", nil, nil, nil }

  if !(aoEvent:getSourceObject():getView():instanceOf("MVCDLGLOOKUP"))   //TODO: Tratar se tem ou não <novo>
    aSize(aNodes, len(aNodes)+1)
    aIns(aNodes, 2)
    aNodes[2] := { "_new", "<novo>", ID_ROOT_BDV, nil, nil }
  endif

end command return (aNodes)

command getBDVList(aoEvent)
  local oRet := call getBDVList(aoEvent:getParam()) of ::getModel()

end command return (oRet)

command newBDV()
  local oView := ::getPresentation("form")

  oView:activate()

end command

command lkBdvPai(aoTarget)
  local oView := ::getPresentation("lkBdvPai")

  oView:setTargetLk(aoTarget)
  oView:activate()

end command

command doImpTables(aoEvent)
  local oDD := biGetController("RPTDD")

  call impTables() of oDD
  
return

command getTables(aoEvent)
  local oRet := call getTables(aoEvent:getParam()) of ::getModel()
end command return (oRet)	

end controller
