// ######################################################################################
// Projeto: TOTVS Report
// Modulo : Controller
// Fonte  : cTables - Controle para tabelas
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "rptIncs.ch"

// ======================================================================================
// Definicao da visão TABLES - Tabelas
// ======================================================================================
register controller TABLE
   model TABLE
    view TABLE
    crud FORM
//  wizard WIZARD

command showGrid()
  local oView := call getGrid() of self

  oView:activate()

end command

command getGrid()

end command return (::getPresentation("pnlGrid"))

end controller
