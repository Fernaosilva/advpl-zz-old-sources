// ######################################################################################
// Projeto: TOTVS BI Security
// Modulo : View
// Fonte  : vSecGroup
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 28.09.09 | 0000 - BI TEAM             | FNC 00000017644/2009
// --------------------------------------------------------------------------------------
#include "biSecIncs.ch"

// ======================================================================================
// view SECGROUP
// ======================================================================================

register view SECGROUP

  presentation grid automap
    title "GRUPO"
    center screen
    dimension 600, 400
    
    add browser
      
  end presentation

  presentation form type crud automap
    title "GRUPO"
    center screen
    dimension 350, 200
    layout default
    
  end presentation

  presentation panel automap
    
    align client

  end presentation

end view