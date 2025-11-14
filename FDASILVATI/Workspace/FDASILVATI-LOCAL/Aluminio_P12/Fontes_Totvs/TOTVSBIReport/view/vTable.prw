// ######################################################################################
// Projeto: TOTVS Report
// Modulo : View
// Fonte  : vTables - Definição de views para tabelas
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "rptIncs.ch"

// ======================================================================================
// Definicao da visão TABLES - Tabelas
// ======================================================================================
register view TABLES

  presentation grid type dialog
    title "Tabelas"
    center screen
    dimension 600, 400

    add presentation pnlGrid
      align client

  end presentation

  presentation form type dialog
    title "Tabela"
    center screen
    dimension 650, 600

    add presentation pnlForm
      align client

  end presentation

  presentation pnlGrid automap
    dimension 600, 400 
    
    add browser

  end presentation    

  presentation pnlForm type crud automap
    dimension 600, 480
      
  end presentation

end view