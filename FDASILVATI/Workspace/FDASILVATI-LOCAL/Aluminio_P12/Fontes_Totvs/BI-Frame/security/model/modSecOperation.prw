// ######################################################################################
// Projeto: TOTVS BI Security
// Modulo : Model
// Fonte  : modSecOperation
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 28.09.09 | 0000 - BI TEAM             | FNC 00000017644/2009
// --------------------------------------------------------------------------------------
#include "biSecIncs.ch"

// ======================================================================================
// model SECOPERATION
// ======================================================================================

register model SECOPERATION 
  with dao SECOPERATION

  add field ID label "ID"
    required
    autoinc

  add field NAME label "Código"
    required

  add field DESCR label "Descrição"
    required

  add field ID_PROCESS label "Processo"
    required
    exists in SECPROCESS(ID) as process
      custom message "*Processo inválido."

end model