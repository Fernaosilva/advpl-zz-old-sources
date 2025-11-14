// ######################################################################################
// Projeto: TOTVS BI Security
// Modulo : Model
// Fonte  : modSecGroup
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 28.09.09 | 0000 - BI TEAM             | FNC 00000017644/2009
// --------------------------------------------------------------------------------------
#include "biSecIncs.ch"

// ======================================================================================
// model SECGROUP
// ======================================================================================

register model SECGROUP 
  with dao SECGROUP

  add field ID label "Código"
    autoinc

  add field NAME label "Nome"
    required

  add field ID_GROUP label "Grupo Pai"
    exists in SECGROUP(ID) as group
      custom message "*Grupo pai inválido."

  add field ACTIVE label "Ativo"

end model