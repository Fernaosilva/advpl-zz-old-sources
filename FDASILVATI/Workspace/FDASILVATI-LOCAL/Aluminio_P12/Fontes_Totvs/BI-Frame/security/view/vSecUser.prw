// ######################################################################################
// Projeto: TOTVS BI Security
// Modulo : View
// Fonte  : vSecUser
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 28.09.09 | 0000 - BI TEAM             | FNC 00000017644/2009
// --------------------------------------------------------------------------------------
#include "biSecIncs.ch"
#include "bifsecuser.ch"

// ======================================================================================
// view SECUSER
// ======================================================================================

register view SECUSER

  presentation grid type dialog
    title STR0008			//###"USUÁRIO"
    center screen
    dimension 600, 400  
    
    add presentation pnlgrid
      align client

  end presentation

  presentation form type dialog
    title STR0008			//###"USUÁRIO"
    center screen
    dimension 600, 400

    add presentation pnlform
		align client
		
  end presentation

  presentation pnlgrid automap noshow

    add browser
        
  end presentation

  presentation pnlform type crud automap
    layout default

    settings of password
      password
    
  end presentation

end view
