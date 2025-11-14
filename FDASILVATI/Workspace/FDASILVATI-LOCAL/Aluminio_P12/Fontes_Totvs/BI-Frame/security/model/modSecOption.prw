// ######################################################################################
// Projeto: TOTVS BI Security
// Modulo : Model
// Fonte  : modSecOption
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 28.09.09 | 0000 - BI TEAM             | FNC 00000017644/2009
// --------------------------------------------------------------------------------------
#include "biSecIncs.ch"

// ======================================================================================
// model SECOPTION
// ======================================================================================

register model SECOPTION 
  with dao SECOPTION

  add field ID label "ID"
    required
    autoinc

  add field NAME label "Código"
    required

  add field ID_OPERATI label "Operação"
    required
    exists in SECOPERATION(ID) as operation
      custom message "*Operação inválida."

end model