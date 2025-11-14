// ######################################################################################
// Projeto: TOTVS BI Security
// Modulo : DAO
// Fonte  : daoSecGroup
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 28.09.09 | 0000 - BI TEAM             | FNC 00000017644/2009
// --------------------------------------------------------------------------------------
#include "biSecIncs.ch"

// ======================================================================================
// dao SECGROUP
// ======================================================================================

register dao SECGROUP type table
  description "GROUP - Informações de grupos de usuários"

  add char field ID       size 10
  add char field NAME     size 30
  add char field ID_GROUP size 10
  add boolean field ACTIVE   
   
  paranoid mode 
   
  primary key ID
  unique key NAME
  index NAME
  index ID_GROUP

  event after open doAfterOpen()

  command doAfterOpen()

    if !::seek(1, { "0000000001" })
      ::append( { { "ID", "0000000001" }, { "NAME", "GRUPO_PADRAO" }, { "ACTIVE", .T. } } )
    endif

  end command

end dao