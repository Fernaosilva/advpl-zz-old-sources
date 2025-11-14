// ######################################################################################
// Projeto: TOTVS BI Security
// Modulo : Model
// Fonte  : modSecProcess
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 28.09.09 | 0000 - BI TEAM             | FNC 00000017644/2009
// --------------------------------------------------------------------------------------
#include "biSecIncs.ch"

// ======================================================================================
// model SECPROCESS
// ======================================================================================
register model SECPROCESS 

  with dao SECPROCESS

  add field ID label "ID"
    required
    autoinc

  add field NAME label "Código"
    required

  add field DESCR label "Descrição"
    required

  add field ID_MODULE label "Módulo"
    required
    exists in SECMODULE(ID) as module
      custom message "*Módulo inválido."

  add field ID_PROCESS label "Processo pai"
    exists in SECPROCESS(ID) as process
      custom message "*Processo pai inválido."

end model