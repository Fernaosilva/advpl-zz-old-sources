// ######################################################################################
// Projeto: TOTVS BI Security
// Modulo : View
// Fonte  : vSecPolicy
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 28.09.09 | 0000 - BI TEAM             | FNC 00000017644/2009
// --------------------------------------------------------------------------------------
#include "biSecIncs.ch"

// ======================================================================================
// view SECPOLICY
// ======================================================================================

register view SECPOLICY

  presentation form type crud automap
    title "REGRAS DE SEGURANÇA"
    center screen
    dimension 600, 450
    layout default

  end presentation

  presentation panel automap
    dimension 600, 450    
    align client
  end presentation

end view