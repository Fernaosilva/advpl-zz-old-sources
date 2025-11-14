// ######################################################################################
// Projeto: TOTVS Report
// Modulo : DAO
// Fonte  : daoTable - DAO Definição de tabelas
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "rptIncs.ch"

// ======================================================================================
// Definicao do DAO Table - Tabelas
// ======================================================================================

register dao TABLE type table
  tablename   HN121000
  description "Tabelas"

  add char field ID         size 10
  add char field TYPE       size 02
  add char field NAME       size 15
  add char field DESCR      size 30
  add char field LNG_TITLE  size 80
  add char field SHR_TITLE  size 20
  
  paranoid mode
  
  primary key ID
  unique key TYPE, NAME
  
end dao