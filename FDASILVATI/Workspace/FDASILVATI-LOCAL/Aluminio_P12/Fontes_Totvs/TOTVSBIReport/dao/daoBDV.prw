// ######################################################################################
// Projeto: TOTVS Report
// Modulo : DAO
// Fonte  : daoBDV - DAO Banco de Dados Virtual (BDV)
// ---------+-------------------+--------------------------------------------------------
// Data     | Autor             | Descricao
// ---------+-------------------+--------------------------------------------------------
// 15.07.09 | 0548-Alan Candido | FNC ???????????/2009
// --------------------------------------------------------------------------------------
#include "rptIncs.ch"

// ======================================================================================
// Definicao do DAO BDV - Banco de Dados Virtual
// ======================================================================================

register dao BDV type table
  tablename  HN120000
  description "BDV - Banco de Dados Virtual"

  add char field ID     size 10 label "Identificador"
  add char field NAME   size 15 label "Nome"
  add char field DESCR  size 30 label "Descrição"
  add char field ID_BDV size 10 label "BDV Superior"
  
  paranoid mode
  
  primary key ID
  unique key NAME
  index ID_BDV, NAME
  
  event after open doAfterOpen()

  command doAfterOpen( )

    if !::seek(1, { ID_ROOT_BDV })
      ::append( { { "ID", ID_ROOT_BDV },  {"NAME", "BDV" }, { "DESCR", "Banco de dados Virtual" }, { "ID_BDV", "" } } )
    endif
  end command

end dao
