// ######################################################################################
// Projeto: TOTVS Report
// Modulo : DAO
// Fonte  : daoRPTDD - DAO para Dicionário de dados para Totvs Report
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "rptIncs.ch"

// ======================================================================================
// Definicao do DAO RPTDD - Dicionário de dados para Totvs Report
// ======================================================================================

register dao RPTDD type memory
  description "RPTDD - Dicionário de dados"

  add char field ID_CONNECT  size 10
  add char field MASCARA     size 20
//  add char field SRCSEARCH   size 20
  add char field TARSEARCH   size 20
  
end dao