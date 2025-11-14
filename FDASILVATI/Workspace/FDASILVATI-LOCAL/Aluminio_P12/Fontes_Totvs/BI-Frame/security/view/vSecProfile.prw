// ######################################################################################
// Projeto: TOTVS BI Security
// Modulo : View
// Fonte  : vSecProfile
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 28.09.09 | 0000 - BI TEAM             | FNC 00000017644/2009
// --------------------------------------------------------------------------------------
#include "biSecIncs.ch"

// ======================================================================================
// view SECPROFILE
// ======================================================================================

register view SECPROFILE

  presentation grid automap
    title "PERFIL"
    center screen
    dimension 600, 400
    
    add browser
     
  end presentation

  presentation form type crud automap
    title "PERFIL"
    center screen
    dimension 350, 200
    layout default
    
  end presentation

  presentation panel automap
    dimension 350, 200
    align client

  end presentation

end view