// ######################################################################################
// Projeto: TOTVS BI Security
// Modulo : DAO
// Fonte  : daoSecProfile
// ---------+-----------------------+----------------------------------------------------
// Data     | Autor                 | Descricao
// ---------+-----------------------+----------------------------------------------------
// 28.09.09 | 0000 - BI TEAM             | FNC 00000017644/2009
// --------------------------------------------------------------------------------------
#include "biSecIncs.ch"

// ======================================================================================
// dao SECPROFILE
// ======================================================================================

register dao SECPROFILE type table
  description "PROFILE - Informações de perfis de usuários"

  add char field ID      size 10
  add char field NAME    size 30
  add boolean field ACTIVE 
   
  paranoid mode
   
  primary key ID
  unique key NAME
  index NAME

  event after open doAfterOpen()

  command doAfterOpen()
    if !::seek(1, { "0000000001" })
      ::append( { { "ID", "0000000001" }, { "NAME", "PERFIL_PADRAO" }, { "ACTIVE", .T. } } )
    endif

  end command

end dao