// ######################################################################################
// Projeto: TOTVS BI Security
// Modulo : View
// Fonte  : vSecUsrGrp
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 28.09.09 | 0000 - BI TEAM             | FNC 00000017644/2009
// --------------------------------------------------------------------------------------
#include "biSecIncs.ch"

// ======================================================================================
// view SECUSRGRP
// ======================================================================================

register view SECUSRGRP

  presentation gridusr automap
    dimension 600, 400
    
    add browser
         
  end presentation

  presentation gridgrp automap
    dimension 600, 400
    
    add browser

  end presentation

  presentation gridusrgrp automap
    dimension 600, 400
                          
    add browser
     
  end presentation

  presentation form type crud automap
    title "USUÁRIO - GRUPOS"
    center screen
    dimension 350, 200
    layout default
    
  end presentation

  presentation panel automap
    dimension 350, 200
    
//   align client //TODO: Se carregado via add collection e estiver com align ocorre erro type mismatch
  end presentation

end view