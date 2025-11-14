// ######################################################################################
// Projeto: TOTVS Report
// Modulo : Model
// Fonte  : mCatalog - Modelo para leitura de catalogos em bases de dados
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "rptIncs.ch"

// ======================================================================================
// Definicao do model CATALOG - Catalogo de bases de dados
// ======================================================================================
register model CATALOG
  with dao custom
   
  add field ID_CONNECT 

  add field TYPE
    value list
      add option "T0"  text "Tabela"
      add option "T1"  text "Tabela - DBAccess"
      add option "T2"  text "Tabela - SX"
      add option "V0"  text "Visão"
      add option "V9"  text "Visão - TOTVS Report"

  add field NAME

end model