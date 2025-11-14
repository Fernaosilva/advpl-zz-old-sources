// ######################################################################################
// Projeto: TOTVS Report
// Modulo : Model
// Fonte  : mRPTDD - Modelo para Dicionário de dados para Totvs Report
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "rptIncs.ch"

// ======================================================================================
// Definicao do model RPTDD - Dicionário de dados para Totvs Report
// ======================================================================================

register model RPTDD
  with dao RPTDD

  add field ID_CONNECT label "Conector"
    required
    lookup CONNECTOR(NAME, DESCR) as lkConnector

  add field MASCARA label "Máscara"

  add field TARSEARCH label "Pesquisa"

  add collection CATALOG(ID_CONNECT) as tableTarget

  add collection TABLE(ID_BDV) as tables

end model