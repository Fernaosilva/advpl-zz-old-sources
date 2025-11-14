// ######################################################################################
// Projeto: TOTVS BI Security
// Modulo : Model
// Fonte  : modSecUsrGrp
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 28.09.09 | 0000 - BI TEAM             | FNC 00000017644/2009
// --------------------------------------------------------------------------------------
#include "biSecIncs.ch"

// ======================================================================================
// model SECUSRGRP
// ======================================================================================

register model SECUSRGRP 
  with dao SECUSRGRP
 
  add field ID label "Código"
    autoinc

  add field ID_USER label "Usuário"
    required
    exists in SECPROCESS(ID) as process
      custom message "*Usuário inválido."

  add field ID_GROUP label "Grupo"
    required
    exists in SECPROCESS(ID) as process
      custom message "*Processo inválido."

end model