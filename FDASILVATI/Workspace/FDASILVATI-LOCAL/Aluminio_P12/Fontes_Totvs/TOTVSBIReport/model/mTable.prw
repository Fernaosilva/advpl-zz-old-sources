// ######################################################################################
// Projeto: TOTVS Report
// Modulo : Model
// Fonte  : mTable- Modelo Tabela
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "rptIncs.ch"
#include "defConnector.ch"

// ======================================================================================
// Definicao do model TABLE - Tabelas
// ======================================================================================

register model TABLE
  with dao TABLE
  
  add field ID        label "Identificador"
    autoinc
  
  add field TYPE      label "Tipo"
    required
    value list
      add option "T0" text "Tabela"
      add option "V0" text "Visão"
    
  add field NAME      label "Nome"
    required
  
  add field DESCR     label "Descrição"
    required
  
  add field LNG_TITLE label "Titulo (longo)"
    required
  
  add field SHR_TITLE label "Titulo (Curto)"
    required
         
end model